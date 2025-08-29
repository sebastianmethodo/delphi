unit ArDBUtls;

interface
uses
  SysUtils, Classes, BDE, DB, DbTables;
type
  pFLDDescArray = ^FLDDescArray;
  FLDDescArray = array[0..0] of FLDDesc;
  pIDXDescArray = ^IDXDescArray;
  IDXDescArray = array[0..0] of IDXDesc;
  pRINTDescArray = ^RINTDescArray;
  RINTDescArray = array[0..0] of RINTDesc;
  pVCHKDescArray = ^VCHKDescArray;
  VCHKDescArray = array[0..0] of VCHKDesc;
  pCURPropsArray = ^CURPropsArray;
  CURPropsArray = array[0..0] of CURProps;
  pFLDDescArrayArray = ^FLDDescArrayArray;
  FLDDescArrayArray = array[0..0] of pFLDDescArray;
  pIDXDescArrayArray = ^IDXDescArrayArray;
  IDXDescArrayArray = array[0..0] of pIDXDescArray;
  pVCHKDescArrayArray = ^VCHKDescArrayArray;
  VCHKDescArrayArray = array[0..0] of pVCHKDescArray;
  pRINTDescArrayArray = ^RINTDescArrayArray;
  RINTDescArrayArray = array[0..0] of pRINTDescArray;

function DbiGetVchkDescs(hCursor: hDBICur; var j: Word;
  var pvalDesc: array of VCHKDesc): DBIResult stdcall;
function DbiGetRintDescs(hCursor: hDBICur; var j: Word;
  var pRINTDesc: array of RINTDesc): DBIResult;
procedure ReadCURPropsFromStream(Stream: TStream; n: Integer;
  var ApCURProps: array of CURProps);
procedure WriteCURPropsToStream(Stream: TStream; n: Integer;
  var ApCURProps: array of CURProps);
procedure ReadFLDDescsFromStream(Stream: TStream; n: Integer;
  var ApFLDDesc: array of FLDDesc);
procedure WriteFLDDescsToStream(Stream: TStream; n: Integer;
  var ApFLDDesc: array of FLDDesc);
procedure ReadIDXDescsFromStream(Stream: TStream; n: Integer;
  var ApIDXDesc: array of IDXDesc);
procedure WriteIDXDescsToStream(Stream: TStream; n: Integer;
  var ApIDXDesc: array of IDXDesc);
procedure ReadVCHKDescsFromStream(Stream: TStream; n: Integer;
  var ApVCHKDesc: array of VCHKDesc);
procedure WriteVCHKDescsToStream(Stream: TStream; n: Integer;
  var ApVCHKDesc: array of VCHKDesc);
procedure ReadRINTDescsFromStream(Stream: TStream; n: Integer;
  var ApRINTDesc: array of RINTDesc);
procedure WriteRINTDescsToStream(Stream: TStream; n: Integer;
  var ApRINTDesc: array of RINTDesc);

procedure EmptyDatabase(Database: TDatabase; OnProgress: TDatasetNotifyEvent);
procedure GetPdxTableNamesByRefIntOrder(Database: TDatabase; List: TStrings);
{procedure GenerateCrossDataSet(ASource, ADestination, APivot: TDataSet;
  const PivotField, TransformField: string);}

implementation

type

  PValDescPack = ^TValDescPack;
  TValDescPack = packed record
    iFldNum: Word; { Field number }
    bRequired: WordBool; { If True, value is required }
    bHasMinVal: WordBool; { If True, has min value }
    bHasMaxVal: WordBool; { If True, has max value }
    bHasDefVal: WordBool; { If True, has default value }
    aMinVal: DBIVCHK; { Min Value }
    aMaxVal: DBIVCHK; { Max Value }
    aDefVal: DBIVCHK; { Default value }
    szPict: DBIPICT; { Picture string }
    elkupType: LKUPType; { Lookup/Fill type }
    szLkupTblName: DBIPATH; { Lookup Table name }
  end;

  PCURPropsPack = ^TCURPropsPack;
  TCURPropsPack = packed record
    iNameSize: Word; { table name size }
    iNameOffs: Integer; { table name position }
    iFields: Word; { No of fields in Table }
    iIndexes: Word; { Number of indexes }
    iValChecks: Word; { Number of val checks }
    iRefIntChecks: Word; { Number of Ref Integrity constraints }
  end;
  PCURPropsPackArray = ^TCURPropsPackArray;
  TCURPropsPackArray = array[0..0] of TCURPropsPack;

  PFLDDescPack = ^TFLDDescPack;
  TFLDDescPack = packed record
    iFldNum: Word; { Field number (1..n) }
    iNameSize: Byte;
    iNameOffs: Integer;
    iFldType: Word; { Field type }
    iSubType: Word; { Field subtype (if applicable) }
    iUnits1: SmallInt; { Number of Chars, digits etc }
    iUnits2: SmallInt; { Decimal places etc. }
    efldvVchk: FLDVchk; { Field Has vcheck (computed) }
    efldrRights: FLDRights; { Field Rights (computed) }
    bCalcField: ByteBool; { Is Calculated field (computed) }
  end;
  PFLDDescPackArray = ^TFLDDescPackArray;
  TFLDDescPackArray = array[0..0] of TFLDDescPack;

  TIDXDescPack = packed record
    iNameSize: Word;
    iNameOffs: Integer;
    iIndexId: Word; { Index number }
    //iTagNameSize: Byte; { Tag name (for dBASE) }
    //szFormat: DBINAME; { Optional format (BTREE, HASH etc) }
    bPrimary: ByteBool; { True, if primary index }
    bUnique: ByteBool; { True, if unique keys (TRI-STATE for dBASE) }
    bDescending: ByteBool; { True, for descending index }
    bMaintained: ByteBool; { True, if maintained index }
    bSubset: ByteBool; { True, if subset index }
    //bExpIdx: ByteBool; { True, if expression index }
    iFldsInKey: Word; { Fields in the key (1 for Exp) }
    aiKeyFld: DBIKEY; { Array of field numbers in key }
    bCaseInsensitive: ByteBool; { True, if case insensitive index }
    abDescending: Longint;
    //abDescending: packed array[0..DBIMAXFLDSINKEY-1] of ByteBool;
    //abDescending: packed array[0..DBIMAXFLDSINKEY - 1] of WordBool; { TRUE }
    //iUnUsed: packed array[0..15] of Word;
  end;
  PIDXDescPackArray = ^TIDXDescPackArray;
  TIDXDescPackArray = array[0..0] of TIDXDescPack;

  TVCHKDescPack = packed record
    iFldNum: Word; { Field number }
    bRequired: ByteBool; { If True, value is required }
    bHasMinVal: ByteBool; { If True, has min value }
    bHasMaxVal: ByteBool; { If True, has max value }
    bHasDefVal: ByteBool; { If True, has default value }
    iMinValSize: Byte; { Min Value }
    iMinValOffs: Integer;
    iMaxValSize: Byte; { Max Value }
    iMaxValOffs: Integer;
    iDefValSize: Byte; { Default value }
    iDefValOffs: Integer;
    iPictSize: Byte; { Picture string }
    iPictOffs: Integer;
    elkupType: LKUPType; { Lookup/Fill type }
    iLkupTblNameSize: Word; { Lookup Table name }
    iLkupTblNameOffs: Integer;
  end;
  PVCHKDescPackArray = ^TVCHKDescPackArray;
  TVCHKDescPackArray = array[0..0] of TVCHKDescPack;

  TRINTDescPack = packed record
    iRintNum: Word; { Ref integrity number }
    iRintNameSize: Byte; { A name to tag this integegrity constraint }
    iRintNameOffs: Integer;
    eType: RINTType; { Whether master/dependent }
    iTblNameSize: Byte; { Other table name }
    iTblNameOffs: Integer;
    eModOp: RINTQual; { Modify qualifier }
    eDelOp: RINTQual; { Delete qualifier }
    iFldCount: Word; { Fields in foreign key }
    aiThisTabFld: DBIKEY; { Fields in this table }
    aiOthTabFld: DBIKEY; { Fields in other table }
  end;
  PRINTDescPackArray = ^TRINTDescPackArray;
  TRINTDescPackArray = array[0..0] of TRINTDescPack;

function DbiGetVchkDescs(hCursor: hDBICur; var j: Word;
  var pvalDesc: array of VCHKDesc): DBIResult; stdcall;
var
  i, n: Word;
begin
  n := j;
  j := 0;
  Result := DBIERR_NONE;
  for i := 1 to n do begin
    Result := DbiGetVchkDesc(hCursor, i, @pValDesc[j]);
    if Result <> DBIERR_NONE then Exit;
    Inc(j);
  end;
end;

function DbiGetRintDescs(hCursor: hDBICur; var j: Word;
  var pRINTDesc: array of RINTDesc): DBIResult;
var
  i, n: Word;
begin
  n := j;
  j := 0;
  Result := DBIERR_NONE;
  for i := 1 to n do begin
    Result := DbiGetRintDesc(hCursor, i, @printDesc[j]);
    if Result <> DBIERR_NONE then Break;
    if printDesc[j].eType = rintDEPENDENT then begin
      StrPCopy(printDesc[j].szTblName, ExtractFileName(printDesc[j].szTblName));
      Inc(j);
    end
    else
      FillChar(printDesc[j], sizeof(RINTDesc), #0);
  end;
end;

procedure ReadCURPropsFromStream(Stream: TStream; n: Integer;
  var ApCURProps: array of CURProps);
var
  i: Integer;
  VCURPropsPack: PCURPropsPackArray;
begin
  GetMem(VCURPropsPack, n * sizeof(TCURPropsPack));
  try
    with Stream do
    begin
      Read(VCURPropsPack^, n * sizeof(VCURPropsPack^));
      for i := 0 to n - 1 do
      begin
        with ApCURProps[i] do
        begin
          iFields := VCURPropsPack[i].iFields;
          iIndexes := VCURPropsPack[i].iIndexes;
          iValChecks := VCURPropsPack[i].iValChecks;
          iRefIntChecks := VCURPropsPack[i].iRefIntChecks;
          Read(szName, VCURPropsPack[i].iNameSize);
          szName[VCURPropsPack[i].iNameSize] := #0;
        end;
      end;
    end;
  finally
    FreeMem(VCURPropsPack);
  end;
end;

procedure WriteCURPropsToStream(Stream: TStream; n: Integer;
  var ApCURProps: array of CURProps);
var
  VCURPropsPack: PCURPropsPackArray;
  Offs, i: Integer;
begin
  GetMem(VCURPropsPack, n * sizeof(TFLDDescPack));
  try
    with Stream do
    begin
      Offs := Position + n * sizeof(TFLDDescPack);
      for i := 0 to n - 1 do
      begin
        with VCURPropsPack[i] do
        begin
          iFields := ApCURProps[i].iFields;
          iIndexes := ApCURProps[i].iIndexes;
          iValChecks := ApCURProps[i].iValChecks;
          iRefIntChecks := ApCURProps[i].iRefIntChecks;
          iNameSize := StrLen(ApCURProps[i].szName);
          iNameOffs := Offs;
          Inc(Offs, iNameSize);
        end;
      end;
      Write(VCURPropsPack^, n * sizeof(TCURPropsPack));
      for i := 0 to n - 1 do
        Write(ApCURProps[i].szName, VCURPropsPack[i].iNameSize);
    end;
  finally
    FreeMem(VCURPropsPack);
  end;
end;

procedure ReadFLDDescsFromStream(Stream: TStream; n: Integer;
  var ApFLDDesc: array of FLDDesc);
var
  i: Integer;
  VFLDDescPack: PFLDDescPackArray;
begin
  GetMem(VFLDDescPack, n * sizeof(TFLDDescPack));
  try
    with Stream do
    begin
      Read(VFLDDescPack^, n * sizeof(TFLDDescPack));
      for i := 0 to n - 1 do
      begin
        with ApFLDDesc[i] do
        begin
          iFldNum := VFLDDescPack[i].iFldNum;
          iFldType := VFLDDescPack[i].iFldType;
          iSubType := VFLDDescPack[i].iSubType;
          iUnits1 := VFLDDescPack[i].iUnits1;
          iUnits2 := VFLDDescPack[i].iUnits2;
          efldvVchk := VFLDDescPack[i].efldvVchk;
          efldrRights := VFLDDescPack[i].efldrRights;
          bCalcField := VFLDDescPack[i].bCalcField;
          Read(szName, VFLDDescPack[i].iNameSize);
          szName[VFLDDescPack[i].iNameSize] := #0;
        end;
      end;
    end;
  finally
    FreeMem(VFLDDescPack);
  end;
end;

procedure WriteFLDDescsToStream(Stream: TStream; n: Integer;
  var ApFLDDesc: array of FLDDesc);
var
  i: Integer;
  VFLDDescPack: PFLDDescPackArray;
  Offs: Integer;
begin
  GetMem(VFLDDescPack, n * sizeof(TFLDDescPack));
  try
    with Stream do
    begin
      Offs := Position + n * sizeof(TFLDDescPack);
      for i := 0 to n - 1 do
      begin
        with VFLDDescPack[i] do
        begin
          iFldNum := ApFLDDesc[i].iFldNum;
          iFldType := ApFLDDesc[i].iFldType;
          iSubType := ApFLDDesc[i].iSubType;
          iUnits1 := ApFLDDesc[i].iUnits1;
          iUnits2 := ApFLDDesc[i].iUnits2;
          efldvVchk := ApFLDDesc[i].efldvVchk;
          efldrRights := ApFLDDesc[i].efldrRights;
          bCalcField := ApFLDDesc[i].bCalcField;
          iNameSize := StrLen(ApFLDDesc[i].szName);
          iNameOffs := Offs;
          Inc(Offs, iNameSize);
        end;
      end;
      Write(VFLDDescPack^, n * sizeof(TFLDDescPack));
      for i := 0 to n - 1 do
      begin
        Write(ApFLDDesc[i].szName, VFLDDescPack[i].iNameSize);
      end;
    end;
  finally
    FreeMem(VFLDDescPack);
  end;
end;

procedure ReadIDXDescsFromStream(Stream: TStream; n: Integer;
  var ApIDXDesc: array of IDXDesc);
var
  i, j: Integer;
  VIDXDescPack: PIDXDescPackArray;
begin
  GetMem(VIDXDescPack, n * sizeof(TIDXDescPack));
  try
    with Stream do
    begin
      Read(VIDXDescPack^, n * sizeof(TIDXDescPack));
      for i := 0 to n - 1 do
      begin
        with ApIDXDesc[i] do
        begin
          iIndexId := VIDXDescPack[i].iIndexId;
          bPrimary := VIDXDescPack[i].bPrimary;
          bUnique := VIDXDescPack[i].bUnique;
          bDescending := VIDXDescPack[i].bDescending;
          bMaintained := VIDXDescPack[i].bMaintained;
          bSubset := VIDXDescPack[i].bSubset;
          //bExpIdx := VIDXDescPack[i].bExpIdx;
          iFldsInKey := VIDXDescPack[i].iFldsInKey;
          aiKeyFld := VIDXDescPack[i].aiKeyFld;
          bCaseInsensitive := VIDXDescPack[i].bCaseInsensitive;
          //iBlockSize := VIDXDescPack[i].iBlockSize;
          for j := 0 to iFldsInKey - 1 do
          begin
            abDescending[j] :=
              ((VIDXDescPack[i].abDescending and (1 shl j)) <> 0)
          end;
          Read(szName, VIDXDescPack[i].iNameSize);
          szName[VIDXDescPack[i].iNameSize] := #0;
        end;
      end;
    end;
  finally
    FreeMem(VIDXDescPack);
  end;
end;

procedure WriteIDXDescsToStream(Stream: TStream; n: Integer;
  var ApIDXDesc: array of IDXDesc);
var
  VIDXDescPack: PIDXDescPackArray;
  i, j, Offs: Integer;
begin
  GetMem(VIDXDescPack, n * sizeof(TIDXDescPack));
  try
    with Stream do
    begin
      Offs := Position + n * sizeof(TIDXDescPack);
      for i := 0 to n - 1 do
      begin
        with VIDXDescPack[i] do
        begin
          iIndexId := ApIDXDesc[i].iIndexId;
          bPrimary := ApIDXDesc[i].bPrimary;
          bUnique := ApIDXDesc[i].bUnique;
          bDescending := ApIDXDesc[i].bDescending;
          bMaintained := ApIDXDesc[i].bMaintained;
          bSubset := ApIDXDesc[i].bSubset;
          //bExpIdx := ApIDXDesc[i].bExpIdx;
          iFldsInKey := ApIDXDesc[i].iFldsInKey;
          aiKeyFld := ApIDXDesc[i].aiKeyFld;
          bCaseInsensitive := ApIDXDesc[i].bCaseInsensitive;
          // iBlockSize not needed
          //iBlockSize := ApIDXDesc[i].iBlockSize;
          abDescending := 0;
          for j := 0 to iFldsInKey - 1 do
          begin
            Inc(abDescending, Integer(ApIDXDesc[i].abDescending[j]) shl j);
          end;
          iNameSize := StrLen(ApIDXDesc[i].szName);
          iNameOffs := Offs;
          Inc(Offs, iNameSize);
        end
      end;
      Write(VIDXDescPack^, n * sizeof(TIDXDescPack));
      for i := 0 to n - 1 do
        Write(ApIDXDesc[i].szName, VIDXDescPack[i].iNameSize);
    end;
  finally
    FreeMem(VIDXDescPack);
  end;
end;

procedure ReadVCHKDescsFromStream(Stream: TStream; n: Integer;
  var ApVCHKDesc: array of VCHKDesc);
var
  i: Integer;
  VVCHKDescPack: PVCHKDescPackArray;
begin
  GetMem(VVCHKDescPack, n * sizeof(TVCHKDescPack));
  try
    with Stream do
    begin
      Read(VVCHKDescPack^, n * sizeof(TVCHKDescPack));
      for i := 0 to n - 1 do
      begin
        with ApVCHKDesc[i] do
        begin
          iFldNum := VVCHKDescPack[i].iFldNum;
          bRequired := VVCHKDescPack[i].bRequired;
          bHasMinVal := VVCHKDescPack[i].bHasMinVal;
          bHasMaxVal := VVCHKDescPack[i].bHasMaxVal;
          bHasDefVal := VVCHKDescPack[i].bHasDefVal;
          elkupType := VVCHKDescPack[i].elkupType;
          Read(aMinVal, VVCHKDescPack[i].iMinValSize);
          Read(aMaxVal, VVCHKDescPack[i].iMaxValSize);
          Read(aDefVal, VVCHKDescPack[i].iDefValSize);
          Read(szPict, VVCHKDescPack[i].iPictSize);
          Read(szLkupTblName, VVCHKDescPack[i].iLkupTblNameSize);
          szPict[VVCHKDescPack[i].iPictSize] := #0;
          szLkupTblName[VVCHKDescPack[i].iLkupTblNameSize] := #0;
        end;
      end;
    end;
  finally
    FreeMem(VVCHKDescPack);
  end;
end;

procedure WriteVCHKDescsToStream(Stream: TStream; n: Integer;
  var ApVCHKDesc: array of VCHKDesc);
  function GetLastZeroPos(const s: array of Byte): Byte;
  var
    i: Byte;
  begin
    Result := 0;
    for i := High(s) downto 0 do
    begin
      if s[i] <> 0 then
      begin
        Result := i + 1;
        Exit;
      end;
    end;
  end;
var
  i: Integer;
  Offs: Integer;
  VVCHKDescPack: PVCHKDescPackArray;
begin
  GetMem(VVCHKDescPack, n * sizeof(TVCHKDescPack));
  try
    with Stream do
    begin
      Offs := Position + n * sizeof(TVCHKDescPack);
      for i := 0 to n - 1 do
      begin
        with VVCHKDescPack[i] do
        begin
          iFldNum := ApVCHKDesc[i].iFldNum;
          bRequired := ApVCHKDesc[i].bRequired;
          bHasMinVal := ApVCHKDesc[i].bHasMinVal;
          bHasMaxVal := ApVCHKDesc[i].bHasMaxVal;
          bHasDefVal := ApVCHKDesc[i].bHasDefVal;
          elkupType := ApVCHKDesc[i].elkupType;
          iMinValSize := GetLastZeroPos(ApVCHKDesc[i].aMinVal);
          iMaxValSize := GetLastZeroPos(ApVCHKDesc[i].aMaxVal);
          iDefValSize := GetLastZeroPos(ApVCHKDesc[i].aDefVal);
          iPictSize := StrLen(ApVCHKDesc[i].szPict);
          iLkupTblNameSize := StrLen(ApVCHKDesc[i].szLkupTblName);
          iMinValOffs := Offs;
          Inc(Offs, iMinValSize);
          iMaxValOffs := Offs;
          Inc(Offs, iMaxValSize);
          iDefValOffs := Offs;
          Inc(Offs, iDefValSize);
          iPictOffs := Offs;
          Inc(Offs, iPictSize);
          iLkupTblNameOffs := Offs;
          Inc(Offs, iLkupTblNameSize);
        end;
      end;
      Write(VVCHKDescPack^, n * sizeof(TVCHKDescPack));
      for i := 0 to n - 1 do
      begin
        with VVCHKDescPack[i], ApVCHKDesc[i] do
        begin
          Write(aMinVal, iMinValSize);
          Write(aMaxVal, iMaxValSize);
          Write(aDefVal, iDefValSize);
          Write(szPict, iPictSize);
          Write(szLkupTblName, iLkupTblNameSize);
        end;
      end;
    end;
  finally
    FreeMem(VVCHKDescPack);
  end;
end;

procedure ReadRINTDescsFromStream(Stream: TStream; n: Integer;
  var ApRINTDesc: array of RINTDesc);
var
  i: Integer;
  VRINTDescPack: PRINTDescPackArray;
begin
  GetMem(VRINTDescPack, n * sizeof(TRINTDescPack));
  try
    with Stream do
    begin
      Read(VRINTDescPack^, n * sizeof(TRINTDescPack));
      for i := 0 to n - 1 do
      begin
        with ApRINTDesc[i] do
        begin
          iRintNum := VRINTDescPack[i].iRintNum;
          eType := VRINTDescPack[i].eType;
          eModOp := VRINTDescPack[i].eModOp;
          eDelOp := VRINTDescPack[i].eDelOp;
          iFldCount := VRINTDescPack[i].iFldCount;
          aiThisTabFld := VRINTDescPack[i].aiThisTabFld;
          aiOthTabFld := VRINTDescPack[i].aiOthTabFld;
          Read(szRintName, VRINTDescPack[i].iRintNameSize);
          Read(szTblName, VRINTDescPack[i].iTblNameSize);
          szRintName[VRINTDescPack[i].iRintNameSize] := #0;
          szTblName[VRINTDescPack[i].iTblNameSize] := #0;
        end;
      end;
    end;
  finally
    FreeMem(VRINTDescPack);
  end;
end;

procedure WriteRINTDescsToStream(Stream: TStream; n: Integer;
  var ApRINTDesc: array of RINTDesc);
var
  i: Integer;
  Offs: Integer;
  VRINTDescPack: PRINTDescPackArray;
begin
  GetMem(VRINTDescPack, n * sizeof(TRINTDescPack));
  try
    with Stream do
    begin
      Offs := Position + n * sizeof(TRINTDescPack);
      for i := 0 to n - 1 do
      begin
        with VRINTDescPack[i] do
        begin
          iRintNum := ApRINTDesc[i].iRintNum;
          eType := ApRINTDesc[i].eType;
          eModOp := ApRINTDesc[i].eModOp;
          eDelOp := ApRINTDesc[i].eDelOp;
          iFldCount := ApRINTDesc[i].iFldCount;
          aiThisTabFld := ApRINTDesc[i].aiThisTabFld;
          aiOthTabFld := ApRINTDesc[i].aiOthTabFld;
          iRintNameSize := StrLen(ApRINTDesc[i].szRintName);
          iTblNameSize := StrLen(ApRINTDesc[i].szTblName);
          iRintNameOffs := Offs;
          Inc(Offs, iRintNameSize);
          iTblNameOffs := Offs;
          Inc(Offs, iTblNameSize);
        end;
      end;
      Write(VRINTDescPack^, n * sizeof(TRINTDescPack));
      for i := 0 to n - 1 do
      begin
        with VRINTDescPack[i], ApRINTDesc[i] do
        begin
          Write(szRintName, iRintNameSize);
          Write(szTblName, iTblNameSize);
        end;
      end;
    end;
  finally
    FreeMem(VRINTDescPack);
  end;
end;

procedure EmptyDatabase(Database: TDatabase; OnProgress: TDatasetNotifyEvent);
var
  List: TStrings;
  TbSource: TTable;
  i: Integer;
begin
  List := TStringList.Create;
  GetPdxTableNamesByRefIntOrder(Database, List);
  TbSource := TTable.Create(Database);
  with List do
  try
    TbSource.DatabaseName := Database.DatabaseName;
    BeginUpdate;
    TbSource.Exclusive := true;
    for i := Count - 1 downto 0 do
    begin
      TbSource.TableName := Strings[i];
      TbSource.Open;
      try
        TbSource.EmptyTable;
      finally
        TbSource.Close;
      end;
      if Assigned(OnProgress) then
        OnProgress(TbSource);
    end;
  finally
    EndUpdate;
    Free;
    TbSource.Free;
  end;
end;

procedure GetPdxTableNamesByRefIntOrder(Database: TDatabase; List: TStrings);
var
  TbSource: TTable;
  i, j: Integer;
  VRINTDesc: RINTDesc;
begin
  Database.Session.GetTableNames(Database.DatabaseName, '', False, False, List);
  TbSource := TTable.Create(Database);
  TbSource.DatabaseName := Database.DatabaseName;
  with List do
  try
    BeginUpdate;
    for i := 0 to Count - 1 do
    begin
      Objects[i] := TStringList.Create;
      TbSource.TableName := Strings[i];
      TbSource.Open;
      try
        j := 0;
        while True do
        begin
          FillChar(VRINTDesc, sizeof(VRINTDesc), #0);
          if DbiGetRintDesc(TbSource.Handle, j + 1, @VRINTDesc) = DBIERR_NONE then
          begin
            if (VRINTDesc.eType = rintDEPENDENT) then
              TStrings(Objects[i]).Add(ChangeFileExt(ExtractFileName(VRINTDesc.szTblName), ''));
            Inc(j);
          end
          else
            Break;
        end;
      finally
        TbSource.Close;
      end;
    end;
    for i := 0 to Count - 1 do
    begin
      j := 0;
      while j < TStrings(Objects[i]).Count do
      begin
        if i < IndexOf(TStrings(Objects[i])[j]) then
        begin
          Exchange(i, IndexOf(TStrings(Objects[i])[j]));
          j := 0;
        end
        else
          Inc(j);
      end;
    end;
  finally
    for i := 0 to Count - 1 do
      Objects[i].Free;
    EndUpdate;
    TbSource.Free;
  end;
end;
{
procedure GenerateCrossDataSet(ASource, ADestination: TDataSet;
  const PivotField, TransformField: string);
begin
  // Generar un dataset cruzado:

end;
}
end.

