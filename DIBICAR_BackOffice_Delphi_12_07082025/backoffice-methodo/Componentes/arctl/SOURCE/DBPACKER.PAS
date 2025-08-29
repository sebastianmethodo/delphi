unit DBPacker;
{
  Paradox Database structure and data packer
  This object can perform the next functions:
  1. Save the database structure in a flat format.
  2. Save the database data in a flat format.
  3. Compress data and structure.
  4. Read and write from a Stream to a database.

  Note:
  This component is useful for database backup (copying data, use under your
  own risk) and deploy database desktop applications (copying structure).
  By default this component don't save the information in compressed format.
}

{
  Empacador de la estructura y los datos de bases Paradox.
  El presente Objeto puede realizar las siguientes funciones:
  1. Guardado de la estructura de la base en un formato plano.
  2. Guardado de los datos de la base en un formato plano.
  3. Compresión de dichos datos y estructura.
  4. Escritura y lectura de un Stream a una base de datos.

  Nota:
  Este componente es útil para respaldar bases de datos (copiando datos, úselo
  bajo su propio riesgo) e instalación de aplicaciones de bases de datos
  personales (copiando estructura).
  Por defecto no guarda la información en formato comprimido.
}

{ $DEFINE COMPRESSDATA}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DbTables, ArDBUtls;

type
  EDBPackerError = class(Exception);
  TPackerOption = (poStructure, poData, poCompress);
  TPackerOptions = set of TPackerOption;
  TPackerFileHeader = packed record
    GenHeader: array[1..4] of Char;
    VersionNumber: Integer;
    Options: TPackerOptions;
  end;
  TDBPacker = class(TComponent)
  private
    { Private declarations }
    FDatabase: TDatabase;
    FPackerFileHeader: TPackerFileHeader;
    FExtraFiles: string;
    FFastLoad: boolean;
    procedure LoadExtraFiles(Stream: TStream);
    procedure SaveExtraFiles(Stream: TStream);
    procedure SaveUncompToStream(Stream: TStream);
    procedure LoadUncompFromStream(Stream: TStream);
{$IFDEF COMPRESSDATA}
    procedure SaveCompToStream(Stream: TStream);
    procedure LoadCompFromStream(Stream: TStream);
{$ENDIF}
  protected
    { Protected declarations }
    procedure Notification(AComponent: TComponent; Operation: TOperation);
      override;
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    procedure SaveToFile(const FileName: string);
    procedure LoadFromFile(const FileName: string);
    procedure SaveToStream(Stream: TStream);
    procedure LoadFromStream(Stream: TStream);
  published
    { Published declarations }
    property Database: TDatabase read FDatabase write FDatabase;
    property Options: TPackerOptions read FPackerFileHeader.Options
      write FPackerFileHeader.Options default [poStructure];
    property ExtraFiles: string read FExtraFiles write FExtraFiles;
    property FastLoad: Boolean read FFastLoad write FFastLoad default False;
  end;

implementation

uses
  BDE, Db{$IFDEF COMPRESSDATA}, Zlib{$ENDIF}, ARCConst;

const
  pfhVersionNumber = $00000200;

constructor TDBPacker.Create;
begin
  inherited;
  FExtraFiles := '*.sql;*.qbe;*.ini;*.txt';
{$IFDEF COMPRESSDATA}
  FPackerFileHeader.Options := [poStructure, poCompress];
{$ELSE}
  FPackerFileHeader.Options := [poStructure];
{$ENDIF}
  FastLoad := False;
end;

procedure TDBPacker.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (AComponent = FDatabase) and (Operation = opRemove) then
    FDatabase := nil;
end;

procedure TDBPacker.SaveToFile(const FileName: string);
var
  Stream: TStream;
begin
  Stream := TFileStream.Create(FileName, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TDBPacker.LoadFromFile(const FileName: string);
var
  Stream: TStream;
begin
  Stream := TFileStream.Create(FileName, fmOpenRead + fmShareDenyNone);
  try
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

{$IFDEF COMPRESSDATA}

procedure TDBPacker.SaveCompToStream(Stream: TStream);
var
  Source: TStream;
  CompressionStream: TStream;
begin
  Source := TMemoryStream.Create;
  try
    SaveUncompToStream(Source);
    CompressionStream := TCompressionStream.Create(clMax, Stream); // Stream: Datos descomprimidos
    try
      CompressionStream.CopyFrom(Source, 0);
    finally
      CompressionStream.Free;
    end;
  finally
    Source.Free;
  end;
end;
{$ENDIF}

procedure TDBPacker.SaveToStream(Stream: TStream);
begin
  FPackerFileHeader.GenHeader := 'DBP' + ^Z;
  FPackerFileHeader.VersionNumber := pfhVersionNumber;
{$IFDEF COMPRESSDATA}
  Stream.Write(FPackerFileHeader, sizeof(FPackerFileHeader));
  if poCompress in FPackerFileHeader.Options then
    SaveCompToStream(Stream)
  else
    SaveUncompToStream(Stream);
{$ELSE}
  FPackerFileHeader.Options := FPackerFileHeader.Options - [poCompress];
  Stream.Write(FPackerFileHeader, sizeof(FPackerFileHeader));
  SaveUncompToStream(Stream);
{$ENDIF}
end;

procedure TDBPacker.SaveUncompToStream(Stream: TStream);
var
  VList: TStrings;
  i, j, l, d: Integer;
  k, n: Longint;
  w: Word;
  s: string;
  aw: PWordArray;
  Buffer: array[Word] of Byte;
  TbSource: TTable;
  VpCURPropsArray: pCURPropsArray;
  VpFLDDescArrayArray: pFLDDescArrayArray;
  VpIDXDescArrayArray: pIDXDescArrayArray;
  VpVCHKDescArrayArray: pVCHKDescArrayArray;
  VpRINTDescArrayArray: pRINTDescArrayArray;
begin
  VList := TStringList.Create;
  TbSource := TTable.Create(Self);
  with VList do
  try
    TbSource.DatabaseName := Database.DatabaseName;
    //Reordenar la lista en orden de integridad referencial
    GetPdxTableNamesByRefIntOrder(Database, VList);
    l := Count;
    Stream.Write(l, sizeof(l));
    if poStructure in FPackerFileHeader.Options then
    begin
      GetMem(VpCURPropsArray, l * sizeof(VpCURPropsArray^));
      GetMem(VpFLDDescArrayArray, l * sizeof(VpFLDDescArrayArray^));
      GetMem(VpIDXDescArrayArray, l * sizeof(VpIDXDescArrayArray^));
      GetMem(VpVCHKDescArrayArray, l * sizeof(VpVCHKDescArrayArray^));
      GetMem(VpRINTDescArrayArray, l * sizeof(VpRINTDescArrayArray^));
      try
        FillChar(VpCURPropsArray^, l * sizeof(VpCURPropsArray^), #0);
        for i := 0 to l - 1 do
          with VpCURPropsArray[i] do
          begin
            TbSource.TableName := Strings[i];
            TbSource.Open;
            try
              // En este momento, se puede copiar la estructura y los datos de la
              // tabla TbSource
              Check(DbiGetCursorProps(TbSource.Handle, VpCURPropsArray[i]));
              GetMem(VpFLDDescArrayArray[i], iFields * sizeof(FLDDesc));
              GetMem(VpIDXDescArrayArray[i], iIndexes * sizeof(IDXDesc));
              GetMem(VpVCHKDescArrayArray[i], iValChecks * sizeof(VCHKDesc));
              GetMem(VpRINTDescArrayArray[i], iRefIntChecks * sizeof(RINTDesc));
              FillChar(VpFLDDescArrayArray[i]^, iFields * sizeof(FLDDesc), #0);
              FillChar(VpIDXDescArrayArray[i]^, iIndexes * sizeof(IDXDesc), #0);
              FillChar(VpVCHKDescArrayArray[i]^, iValChecks * sizeof(VCHKDesc), #0);
              FillChar(VpRINTDescArrayArray[i]^, iRefIntChecks * sizeof(RINTDesc), #0);
              if iFields <> 0 then
                Check(DbiGetFieldDescs(TbSource.Handle, @VpFLDDescArrayArray[i][0]));
              if iIndexes <> 0 then
                Check(DbiGetIndexDescs(TbSource.Handle, @VpIDXDescArrayArray[i][0]));
              if iValChecks <> 0 then
                Check(DbiGetVchkDescs(TbSource.Handle, iValChecks, VpVCHKDescArrayArray[i]^));
              if VpCURPropsArray[i].iRefIntChecks <> 0 then
                Check(DbiGetRintDescs(TbSource.Handle, iRefIntChecks, VpRINTDescArrayArray[i]^));
            finally
              TbSource.Close;
            end;
          end;
        WriteCURPropsToStream(Stream, l, VpCURPropsArray^);
        for i := 0 to l - 1 do
          with VpCURPropsArray[i] do
          begin
            if iFields <> 0 then
              WriteFLDDescsToStream(Stream, iFields, VpFLDDescArrayArray[i]^);
            if iIndexes <> 0 then
              WriteIDXDescsToStream(Stream, iIndexes, VpIDXDescArrayArray[i]^);
            if iValChecks <> 0 then
              WriteVCHKDescsToStream(Stream, iValChecks, VpVCHKDescArrayArray[i]^);
            if iRefIntChecks <> 0 then
              WriteRINTDescsToStream(Stream, iRefIntChecks, VpRINTDescArrayArray[i]^);
            FreeMem(VpFLDDescArrayArray[i]);
            FreeMem(VpIDXDescArrayArray[i]);
            FreeMem(VpVCHKDescArrayArray[i]);
            FreeMem(VpRINTDescArrayArray[i]);
          end;
      finally
        FreeMem(VpCURPropsArray);
        FreeMem(VpFLDDescArrayArray);
        FreeMem(VpIDXDescArrayArray);
        FreeMem(VpVCHKDescArrayArray);
        FreeMem(VpRINTDescArrayArray);
      end;
    end
    else //if not (poStructure in FPackerFileHeader.Options) then
    begin
      GetMem(aw, sizeof(aw^) * Count);
      try
        for i := 0 to Count - 1 do
          aw[i] := Length(Strings[i]);
        Stream.Write(aw^, sizeof(aw^) * Count);
        for i := 0 to Count - 1 do
        begin
          s := Strings[i];
          Stream.Write(s[1], aw[i]);
        end;
      finally
        FreeMem(aw);
      end;
    end;
    if poData in FPackerFileHeader.Options then
    begin
      for i := 0 to Count - 1 do
      begin
        TbSource.TableName := Strings[i];
        TbSource.Open;
        try
          with TbSource do
          begin
            n := TbSource.RecordCount;
            Stream.Write(n, sizeof(n));
            for k := 1 to n do
            begin
              for j := 0 to FieldCount - 1 do
                if Fields[j] is TBlobField then
                begin
                  if Fields[j].IsNull then
                    d := 0
                  else
                    d := (Fields[j] as TBlobField).BlobSize;
                  Stream.Write(d, sizeof(d));
                  if d <> 0 then
                    (Fields[j] as TBlobField).SaveToStream(Stream);
                end
                else
                begin
                  if Fields[j].IsNull then
                    w := 0
                  else
                    w := Fields[j].DataSize;
                  Stream.Write(w, sizeof(w));
                  if w <> 0 then
                  begin
                    Fields[j].GetData(@Buffer);
                    Stream.Write(Buffer, w);
                  end;
                end;
              Next;
            end;
          end;
        finally
          TbSource.Close;
        end;
      end; // for
    end;
  finally
    Free;
    TbSource.Free;
  end;
  // Save Extra Files:
  SaveExtraFiles(Stream);
end;

{$IFDEF COMPRESSDATA}

procedure TDBPacker.LoadCompFromStream(Stream: TStream);
const
  BufferSize = 65536;
var
  DecompressionStream: TStream;
  Dest: TStream;
  Count: Integer;
  Buffer: array[0..BufferSize - 1] of Byte;
begin
  Dest := TMemoryStream.Create;
  try
    DecompressionStream := TDecompressionStream.Create(Stream);
    try
      while True do
      begin
        Count := DecompressionStream.Read(Buffer, BufferSize);
        if Count <> 0 then Dest.WriteBuffer(Buffer, Count) else Break;
      end;
    finally
      DecompressionStream.Free;
    end;
    Dest.Position := 0;
    LoadUncompFromStream(Dest);
  finally
    Dest.Free;
  end;
end;

{$ENDIF}

procedure TDBPacker.LoadFromStream(Stream: TStream);
var
  VPackerFileHeader: TPackerFileHeader;
begin
  try
    VPackerFileHeader := FPackerFileHeader;
    Stream.Read(FPackerFileHeader, sizeof(FPackerFileHeader));
    if FPackerFileHeader.GenHeader <> 'DBP' + ^Z then
      raise EDBPackerError.Create(SNotDBPackerFile);
    if FPackerFileHeader.VersionNumber <> pfhVersionNumber then
      raise EDBPackerError.Create(SInvalidDBPackerVersion);
    if poCompress in FPackerFileHeader.Options then
    begin
{$IFDEF COMPRESSDATA}
      LoadCompFromStream(Stream);
{$ELSE}
      EDBPackerError.Create(SInvalidDBPackerFile);
{$ENDIF}
    end
    else
    begin
      LoadUncompFromStream(Stream);
    end;
  except
    FPackerFileHeader := VPackerFileHeader;
    raise;
  end;
end;

procedure TDBPacker.LoadUncompFromStream(Stream: TStream);
const
  {OpMODIFY: CROpType = crMODIFY;}
  {Up to 256 descriptors}
  Op: array[Byte] of CROpType = (
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD,
    crADD, crADD, crADD, crADD, crADD, crADD, crADD, crADD
    );
{type
  TFLDDescRec = record
    FTable: Integer;
    FFLDDesc: FLDDesc;
  end;}
var
  {FLDDescRec: TFLDDescRec;}
  i, j, l, d: Integer;
  k, n: Longint;
  {TmpStream: TStream;}
  {ab: array[Word, 0..1] of Word;}
  aw: PWordArray;
  w: Word;
  s: string;
  Buffer: array[Word] of Byte;
  VFLDDesc: FLDDesc;
  VpFLDDescArrayArray: pFLDDescArrayArray;
  VpCURPropsArray: pCURPropsArray;
  VpIDXDescArrayArray: pIDXDescArrayArray;
  VpVCHKDescArrayArray: pVCHKDescArrayArray;
  VpRINTDescArrayArray: pRINTDescArrayArray;
  VCRTblDesc: CRTblDesc;
  LvlFLDDesc: FLDDesc;
  Level: DBINAME;
  TbDest: TTable;
  VList: TStrings;
begin
  Stream.Read(l, sizeof(l));
  FillChar(LvlFLDDesc, sizeof(FLDDesc), #0);
  StrCopy(@Level, PChar(IntToStr(prvINSERT)));
  StrCopy(LvlFLDDesc.szName, szCFGDRVLEVEL);
  LvlFldDesc.iLen := StrLen(Level);
  LvlFldDesc.iOffset := 0;
  Database.Connected := True;
  VList := TStringList.Create;
  TbDest := TTable.Create(Self);
  GetMem(VpCURPropsArray, sizeof(VpCURPropsArray^) * l);
  {TmpStream := TMemoryStream.Create;}
  with VList do
  try
    TbDest.DatabaseName := Database.DatabaseName;
    Capacity := l;
    // Creación de las tablas
    FillChar(VpCURPropsArray^, sizeof(VpCURPropsArray^) * l, #0);
    {a := 0;}
    try
      if poStructure in FPackerFileHeader.Options then
      begin
        GetMem(VpFLDDescArrayArray, l * sizeof(VpFLDDescArrayArray^));
        GetMem(VpIDXDescArrayArray, l * sizeof(VpIDXDescArrayArray^));
        GetMem(VpVCHKDescArrayArray, l * sizeof(VpVCHKDescArrayArray^));
        GetMem(VpRINTDescArrayArray, l * sizeof(VpRINTDescArrayArray^));
        ReadCURPropsFromStream(Stream, l, VpCURPropsArray^);
        for i := 0 to l - 1 do
        begin
          with VpCURPropsArray[i] do
          begin
            GetMem(VpFLDDescArrayArray[i], VpCURPropsArray[i].iFields * sizeof(FLDDesc));
            GetMem(VpIDXDescArrayArray[i], iIndexes * sizeof(IDXDesc));
            GetMem(VpVCHKDescArrayArray[i], iValChecks * sizeof(VCHKDesc));
            GetMem(VpRINTDescArrayArray[i], iRefIntChecks * sizeof(RINTDesc));
            FillChar(VpFLDDescArrayArray[i]^, VpCURPropsArray[i].iFields * sizeof(FLDDesc), #0);
            FillChar(VpIDXDescArrayArray[i]^, iIndexes * sizeof(IDXDesc), #0);
            FIllChar(VpVCHKDescArrayArray[i]^, iValChecks * sizeof(VCHKDesc), #0);
            FillChar(VpRINTDescArrayArray[i]^, iRefIntChecks * sizeof(RINTDesc), #0);
            if VpCURPropsArray[i].iFields <> 0 then
            begin
              ReadFLDDescsFromStream(Stream, VpCURPropsArray[i].iFields, VpFLDDescArrayArray[i]^);
              for j := 0 to VpCURPropsArray[i].iFields - 1 do
              begin
                if (VpFLDDescArrayArray[i][j].iSubType = fldstAUTOINC)
                  and (poData in FPackerFileHeader.Options) then
                begin
                (*
                FLDDescRec.FTable := i;
                FLDDescRec.FFLDDesc := VpFLDDescArray[j];
                TmpStream.Write(FLDDescRec, sizeof(FLDDescRec));
                Inc(a);
                *)
                  VpFLDDescArrayArray[i][j].iSubType := 0;
                end;
              end;
            end;
            if iIndexes <> 0 then
              ReadIDXDescsFromStream(Stream, iIndexes, VpIDXDescArrayArray[i]^);
            if iValChecks <> 0 then
              ReadVCHKDescsFromStream(Stream, iValChecks, VpVCHKDescArrayArray[i]^);
            if iRefIntChecks <> 0 then
              ReadRINTDescsFromStream(Stream, iRefIntChecks, VpRINTDescArrayArray[i]^);
            Add(VpCURPropsArray[i].szName);
          end;
        end;
        if FFastLoad then
        begin
          for i := 0 to l - 1 do
          begin
            FillChar(VCRTblDesc, sizeof(CRTblDesc), #0);
            with VCRTblDesc do
            begin
              StrPCopy(szTblName, VpCURPropsArray[i].szName);
              StrCopy(szTblType, szPARADOX);
              iFldCount := VpCURPropsArray[i].iFields;
              if iFldCount <> 0 then pfldDesc := Pointer(VpFLDDescArrayArray[i]);
              //ReadSECDescFromStream_(Stream, iSecRecCount, VpSECDesc^);
              //psecRecCount = VpSECDesc;
              //bPack := True;
              iOptParams := 1;
              pOptData := @Level;
              pfldOptParams := @LvlFldDesc;
            end;
            Check(DbiCreateTable(Database.Handle, True, VCRTblDesc));
          end;
        end
        else
        begin
          for i := 0 to l - 1 do
          begin
            FillChar(VCRTblDesc, sizeof(CRTblDesc), #0);
            with VCRTblDesc, VpCURPropsArray[i] do
            begin
              StrPCopy(szTblName, VpCURPropsArray[i].szName);
              StrCopy(szTblType, szPARADOX);
              iFldCount := VpCURPropsArray[i].iFields;
              if iFldCount <> 0 then pfldDesc := Pointer(VpFLDDescArrayArray[i]);
              iIdxCount := iIndexes;
              if iIdxCount <> 0 then pidxDesc := Pointer(VpIDXDescArrayArray[i]);
              iValChkCount := iValChecks;
              if iValChkCount <> 0 then pvchkDesc := Pointer(VpVCHKDescArrayArray[i]);
              iRintCount := iRefIntChecks;
              if iRintCount <> 0 then printDesc := Pointer(VpRINTDescArrayArray[i]);
              bPack := True;
              iOptParams := 1;
              pOptData := @Level;
              pfldOptParams := @LvlFldDesc;
            end;
            Check(DbiCreateTable(Database.Handle, True, VCRTblDesc));
          end;
        end;
      end
      else //if not(poStructure in FPackerFileHeader.Options) then
      begin
        GetMem(aw, sizeof(aw^) * l);
        try
          Stream.Read(aw^, sizeof(aw^) * l);
          for i := 0 to l - 1 do
          begin
            SetLength(s, aw[i]);
            Stream.Read(s[1], aw[i]);
            Add(s);
          end;
        finally
          FreeMem(aw);
        end;
        // vaciado de la base de datos
        for i := l - 1 downto 0 do
        begin
          TbDest.TableName := Strings[i];
          TbDest.EmptyTable;
        end;
      end;
    // llenado de los datos
      if poData in FPackerFileHeader.Options then
      begin
        for i := 0 to l - 1 do
        begin
          TbDest.TableName := Strings[i];
          TbDest.Open;
          try
            with TbDest do
            begin
              Stream.Read(n, sizeof(n));
              for k := 1 to n do
              begin
                Append;
                try
                for j := 0 to FieldCount - 1 do
                  if Fields[j] is TBlobField then
                  begin
                    Stream.Read(d, sizeof(d));
                    if d <> 0 then
                      with CreateBlobStream(Fields[j] as TBlobField, bmWrite) do
                      try
                        CopyFrom(Stream, d);
                      finally
                        Free;
                      end;
                  end
                  else
                  begin
                    Stream.Read(w, sizeof(w));
                    if w <> 0 then
                    begin
                      Stream.Read(Buffer, w);
                      Fields[j].SetData(@Buffer);
                    end;
                  end;
                Post;
                except
                  if State in [dsInsert, dsEdit] then
                    Cancel;
                end;
              end;
            end;
          finally
            TbDest.Close;
          end;
        end;
      end; // for
    (*
    // Cambio de los campos integer a autoinc, si lo son:
    if Options = [poData, poStructure] then
    begin
      TmpStream.Position := 0;
      FillChar(VFLDDesc, sizeof(FLDDesc), #0);
      FillChar(VCRTblDesc, sizeof(CRTblDesc), #0);
      with VCRTblDesc do
      begin
        StrCopy(szTblType, szPARADOX);
        iFldCount := 1;
        VFLDDesc.iSubType := fldstAUTOINC;
        pfldDesc := @FLDDescREc.FFLDDesc;
        pecrFldOp := @OpMODIFY;
      end;
      for i := 0 to a - 1 do
      begin
        TmpStream.Read(FLDDescRec, sizeof(FLDDescRec));
        StrPCopy(VCRTblDesc.szTblName, Strings[FLDDescRec.FTable]);
        Check(DbiDoRestructure(Database.Handle, 1, @VCRTblDesc, nil, nil, nil, False));
      end;
    end;
    *)
      // Creación de Propiedades de tablas (indices, relaciones, validación)
      if (poStructure in FPackerFileHeader.Options) and (FFastLoad) then
      begin
        for i := 0 to l - 1 do
        begin
          FillChar(VCRTblDesc, sizeof(CRTblDesc), #0);
          with VCRTblDesc, VpCURPropsArray[i] do
          begin
            StrPCopy(szTblName, VpCURPropsArray[i].szName);
            StrCopy(szTblType, szPARADOX);
            iIdxCount := iIndexes;
            if iIdxCount <> 0 then pidxDesc := Pointer(VpIDXDescArrayArray[i]);
            pecrIdxOp := @Op;
            iValChkCount := iValChecks;
            if iValChkCount <> 0 then pvchkDesc := Pointer(VpVCHKDescArrayArray[i]);
            pecrValChkOp := @Op;
            iRintCount := iRefIntChecks;
            if iRintCount <> 0 then printDesc := Pointer(VpRINTDescArrayArray[i]);
            pecrRintOp := @Op;
              //ReadSECDescFromStream_(Stream, iSecRecCount, VpSECDesc^);
              //psecRecCount = VpSECDesc;
            bPack := True;
          end;
          Check(DbiDoRestructure(Database.Handle, 1, @VCRTblDesc, nil, nil, nil, False));
        end;
      end;
    finally
      if poStructure in FPackerFileHeader.Options then
      begin
        for i := l - 1 downto 0 do
        begin
          FreeMem(VpFLDDescArrayArray[i]);
          FreeMem(VpIDXDescArrayArray[i]);
          FreeMem(VpVCHKDescArrayArray[i]);
          FreeMem(VpRINTDescArrayArray[i]);
        end;
        FreeMem(VpFLDDescArrayArray);
        FreeMem(VpIDXDescArrayArray);
        FreeMem(VpVCHKDescArrayArray);
        FreeMem(VpRINTDescArrayArray);
      end;
    end;
  finally
    TbDest.Free;
    Free;
    FreeMem(VpCURPropsArray);
    {TmpStream.Free;}
  end; // if
  LoadExtraFiles(Stream);
end;

procedure TDBPacker.SaveExtraFiles(Stream: TStream);
var
  p0, p1, a, i, c: Integer;
  Path: string;
  procedure SaveExtraFile(const s: string);
  var
    F: TSearchRec;
    d: Integer;
    FS: TStream;
    n: Byte;
  begin
    d := FindFirst(PATH + s, faArchive, F);
    try
      while d = 0 do
      begin
        n := Length(F.Name);
        Stream.Write(n, sizeof(n));
        Stream.Write(F.Name[1], n);
        Stream.Write(F.Size, sizeof(F.Size));
        FS := TFileStream.Create(Path + F.Name, fmOpenRead or fmShareDenyWrite);
        with FS do
        try
          Stream.CopyFrom(FS, F.Size);
          Inc(c);
        finally
          Free;
        end;
        d := FindNext(F);
      end;
    finally
      FindClose(F);
    end;
  end;
begin
  if Length(FExtraFiles) <> 0 then
    with Stream do
    begin
      p0 := Position;
      Path := Database.Directory;
      Position := Position + Sizeof(c);
      a := 1;
      c := 0;
      for i := 1 to Length(FExtraFiles) do
      begin
        if FExtraFiles[i] = ';' then
        begin
          SaveExtraFile(Copy(FExtraFiles, a, i - a));
          a := i + 1;
        end;
      end;
      SaveExtraFile(Copy(FExtraFiles, a, Length(FExtraFiles) + 1 - a));
      P1 := Position;
      Position := P0;
      Write(c, sizeof(c));
      Position := P1;
    end;
end;

procedure TDBPacker.LoadExtraFiles(Stream: TStream);
var
  c, i: Integer;
  n: Byte;
  Name: TFileName;
  VSize: Integer;
  s: string;
begin
  with Stream do
  begin
    Read(c, sizeof(c));
    if c <> 0 then
    begin
      s := Database.Directory;
      for i := 1 to c do
      begin
        Stream.Read(n, sizeof(n));
        SetLength(Name, n);
        Stream.Read(Name[1], n);
        Stream.Read(VSize, sizeof(VSize));
        with TFileStream.Create(s + Name, fmCreate) do
        try
          CopyFrom(Stream, VSize);
        finally
          Free;
        end;
      end;
    end;
  end;
end;

end.

