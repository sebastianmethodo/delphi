unit DBChLsBx;
{

  Data-aware CheckListBox component

  Use this component to limit the fields that can be entered by the user in a
  DataSet.

  How to use:
  DataSource:
  Data source with one record by each check in the data list.

  ListSource:
  Data source with the possible values of the records in the DataSource.

  if ListSource has configured the MasterSource property, then:
  DataSource.DataSet.IndexFieldName := DataSource.DataSet.MasterFields
    + ';' + DataField + AnyThing;
  ListSource.DataSet.IndexFieldName := KeyField + AnyThing;

  Limitations:
  Datasource can't be connected to a DBGrid with the dgEditing option.
}

{
  Componente de datos CheckListBox
  Use este componente para limitar los campos que puede ingresar un usuario en
  un conjunto de datos.
  Modo de uso:

  DataSource:
  Fuente de datos en la que hay un registro por cada visto en la lista de datos.

  ListSource:
  Fuente de datos en la que se leen los posibles valores de las tuplas del
  DataSource.

  Si ListSource tiene configurado el MasterSource, entonces:
  DataSource.DataSet.IndexFieldName := DataSource.DataSet.MasterFields
    + ';' + DataField + CualquierCosa;
  ListSource.DataSet.IndexFieldName := KeyField + CualquierCosa;

  Limitaciones:
  El datasource no debe estar conectado a un DBGrid que permita edición.
}

interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, CheckLst, Db, DbCtrls,variants;

type

  TDBCheckListBox = class(TCheckListBox)
  private
    { Private declarations }
    FDataLink: TFieldDataLink;
    FDataList: TFieldDataLink;
    FListField: string;
    FLocked: Boolean;
    FValue: Variant;
    FChecked: Boolean;
    procedure ActiveChanged;
    procedure RecordChanged;
    procedure ListRecordChanged;

    function ItemOf(AValue: Variant): Integer;
    function GetField: TField;
    function GetDataField: string;
    function GetReadOnly: Boolean;
    function GetDataSource: TDataSource;
    function GetListSource: TDataSource;
    function GetKeyField: string;
    function GetListField: string;
    function Active: Boolean;
    procedure SetDataField(const Value: string);
    procedure SetDataSource(Value: TDataSource);
    procedure SetReadOnly(Value: Boolean);
    procedure LoadData;
    procedure LoadList;
    procedure SetListSource(Value: TDataSource);
    procedure SetKeyField(const Value: string);
    procedure SetListField(const Value: string);
  protected
    { Protected declarations }
    procedure ClickCheck; override;
    procedure Lock;
    procedure UnLock;
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Field: TField read GetField;
  published
    { Published declarations }
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property ReadOnly: Boolean read GetReadOnly write SetReadOnly;
    property DataField: string read GetDataField write SetDataField;
    property ListSource: TDataSource read GetListSource write SetListSource;
    property ListField: string read GetListField write SetListField;
    property KeyField: string read GetKeyField write SetKeyField;
    property Items stored False;
  end;

implementation

uses
  DBTables;
type
  TChkDataLink = class(TFieldDataLink)
  private
  protected
    procedure ActiveChanged; override;
    procedure RecordChanged(Field: TField); override;
    procedure DataSetScrolled(Distance: Integer); override;
  public
    constructor Create(AChk: TDBCheckListBox);
  end;

  TChkDataList = class(TFieldDataLink)
  private
  protected
    procedure RecordChanged(Field: TField); override;
    procedure DataSetScrolled(Distance: Integer); override;
  public
    constructor Create(AChk: TDBCheckListBox);
  end;

constructor TChkDataLink.Create(AChk: TDBCheckListBox);
begin
  inherited Create;
  Control := AChk;
{$IFNDEF VER100} {Borland Delphi 4.0 or later}
  VisualControl := True;
{$ENDIF}
end;

procedure TChkDataLink.ActiveChanged;
begin
  inherited ActiveChanged;
  (Control as TDBCheckListBox).ActiveChanged;
end;

procedure TChkDataLink.RecordChanged;
begin
  inherited RecordChanged(Field);
  (Control as TDBCheckListBox).RecordChanged;
end;

procedure TChkDataLink.DataSetScrolled;
begin
  //Nothing to do
  (Control as TDBCheckListBox).FValue := 'Null';
end;

constructor TDBCheckListBox.Create(AOwner: TComponent);
begin
  inherited;
  FDataLink := TChkDataLink.Create(Self);
  FDataList := TChkDataList.Create(Self);
end;

destructor TDBCheckListBox.Destroy;
begin
  FDataLink.Free;
  FDataLink := nil;
  FDataList.Free;
  FDataList := nil;
  inherited Destroy;
end;

procedure TDBCheckListBox.RecordChanged;
begin
  if not FLocked then
  begin
    if Active then LoadData;
    if Field = nil then FValue := 'Null';
  end;
end;

function TDBCheckListBox.Active: Boolean;
begin
  with FDataList do
    Result := FDataLink.Active and Active and Assigned(FDataLink.Field)
      and Assigned(Field) and Assigned(DataSet.FindField(FListField));
end;

procedure TDBCheckListBox.LoadList;
var
  VBookmark: TBookmark;
  i: Integer;
  VField: TField;
begin
  Lock;
  with Items, FDataList, DataSet do
  begin
    Clear;
    BeginUpdate;
    DisableControls;
    VBookmark := GetBookmark;
    try
      Active := True;
      First;
      Capacity := RecordCount;
      if RecordCount <> 0 then
        BufferCount := RecordCount
      else
        BufferCount := 1;
      VField := FieldByName(ListField);
      for i := 0 to RecordCount - 1 do
      begin
        ActiveRecord := i;
        Add(VField.AsString);
      end;
      GotoBookmark(VBookmark);
    finally
      FreeBookmark(VBookmark);
      EnableControls;
      EndUpdate;
    end;
  end;
  UnLock;
  LoadData;
end;

procedure TDBCheckListBox.ActiveChanged;
begin
  if not FLocked then
    if Active then
      LoadList else
      Items.Clear;
end;

procedure TDBCheckListBox.Lock;
begin
  FLocked := True;
end;

procedure TDBCheckListBox.UnLock;
begin
  FLocked := False;
end;

procedure TDBCheckListBox.ClickCheck;
var
  i, a, b: Integer;
begin
  inherited;
  if Active then
  begin
    Lock;
    FDataLink.DataSet.DisableControls;
    FDataList.DataSet.DisableControls;
    b := FDataList.ActiveRecord;
    try
      FDataList.ActiveRecord := ItemIndex;
      if Checked[ItemIndex] then
      begin
        try
          if (FDataLink.DataSet is TTable) then
          with FDataLink.DataSet as TTable do
          begin
            if Assigned(MasterSource)
              and (MasterSource.State in [dsInsert, dsEdit]) then
              MasterSource.DataSet.CheckBrowseMode;
          end;
          FDataLink.DataSet.Insert;
          FDataLink.Field.Value := FDataList.Field.Value;
          FDataLink.DataSet.Post;
        except
          FDataLink.DataSet.Cancel;
          Checked[ItemIndex] := false;
          raise;
        end;
      end
      else
      begin
        try
          FDataLink.DataSet.CheckBrowseMode;
          a := FDataLink.ActiveRecord;
          for i := 0 to FDataLink.RecordCount - 1 do
          begin
            FDataLink.ActiveRecord := i;
            if FDataLink.Field.Value = FDataList.Field.Value then
            begin
              FDataLink.ActiveRecord := a;
              FDataLink.DataSet.MoveBy(i - a);
              FDataLink.DataSet.Delete;
              Break;
            end;
          end;
        except
          Checked[ItemIndex] := true;
          raise;
        end;
      end;
    finally
      FDataList.ActiveRecord := b;
      if FDataLink.RecordCount <> 0 then
        FDataLink.BufferCount := FDataLink.DataSet.RecordCount
      else
        FDataLink.BufferCount := 1;
      FDataLink.DataSet.EnableControls;
      FDataList.DataSet.EnableControls;
      UnLock;
    end;
  end;
end;

procedure TDBCheckListBox.LoadData;
type
  PBooleanArray = ^BooleanArray;
  BooleanArray = array[0..0] of Boolean;
var
  a, i, j, k, l, n: Integer;
  B: PBooleanArray;
begin
  Lock;
  if (Items.Count = FDataList.DataSet.RecordCount) then
  begin
    if FDataLink.DataSet.State = dsEdit then
    begin
      if FValue <> FDataLink.Field.Value then
      begin
        k := ItemOf(FValue);
        FValue := FDataLink.Field.Value;
        l := ItemOf(FValue);
        if (k >= 0) then
        begin
          Checked[k] := FChecked;
        end;
        if (l >= 0) then
        begin
          FChecked := Checked[l] and (k >= 0);
          Checked[l] := True;
        end;
      end;
    end
    else
    begin
      if FDataLink.DataSet.RecordCount <> 0 then
        FDataLink.BufferCount := FDataLink.DataSet.RecordCount
      else
        FDataLink.BufferCount := 1;
      a := FDataLink.ActiveRecord;
      FDataLink.ActiveRecord := 0;
      k := ItemOf(FDataLink.Field.Value);
      n := Items.Count;
      GetMem(B, n * sizeof(B^));
      try
        FillChar(B^, n * sizeof(B^), 0);
        if k >= 0 then
        begin
          j := k;
          for i := 1 to FDataLink.RecordCount - 1 do
          begin
            if (j >= 0) then
              B[j] := True;
            if i <> a then
            begin
              FDataLink.ActiveRecord := i;
              j := ItemOf(FDataLink.Field.Value);
            end;
          end;
          if j >= 0 then
            B[j] := True;
          //l := k;
        end;
        for i := 0 to n - 1 do
          Checked[i] := B[i];
        FDataLink.ActiveRecord := a;
        k := ItemOf(FDataLink.Field.Value);
        if k >= 0 then Checked[k] := True;
      finally
        FreeMem(B);
      end;
    end;
  end;
  UnLock;
end;

function TDBCheckListBox.ItemOf(AValue: Variant): Integer;
var
  i, a: Integer;
begin
  Result := -1;
  if not VarIsNull(AValue) and Active then
  begin
    a := FDataList.ActiveRecord;
    try
      for i := 0 to FDataList.RecordCount - 1 do
      begin
        FDataList.ActiveRecord := i;
        if FDataList.Field.Value = AValue then
        begin
          Result := i;
          Break;
        end;
      end;
    finally
      FDataList.ActiveRecord := a;
    end;
  end;
end;

function TDBCheckListBox.GetReadOnly: Boolean;
begin
  Result := FDataLink.ReadOnly;
end;

procedure TDBCheckListBox.SetReadOnly(Value: Boolean);
begin
  FDataLink.ReadOnly := Value;
end;

procedure TDBCheckListBox.SetDataSource(Value: TDataSource);
begin
  FDataLink.DataSource := Value;
end;

procedure TDBCheckListBox.SetKeyField(const Value: string);
begin
  FDataList.FieldName := Value;
end;

procedure TDBCheckListBox.SetListSource(Value: TDataSource);
begin
  FDataList.DataSource := Value;
end;

function TDBCheckListBox.GetDataSource;
begin
  Result := FDataLink.DataSource;
end;

function TDBCheckListBox.GetListSource;
begin
  Result := FDataList.DataSource;
end;

function TDBCheckListBox.GetField: TField;
begin
  Result := FDataLink.Field;
end;

function TDBCheckListBox.GetKeyField;
begin
  Result := FDataList.FieldName;
end;

function TDBCheckListBox.GetListField;
begin
  Result := FListField;
end;

function TDBCheckListBox.GetDataField: string;
begin
  Result := FDataLink.FieldName;
end;

procedure TDBCheckListBox.SetDataField(const Value: string);
begin
  FDataLink.FieldName := Value;
end;

procedure TDBCheckListBox.SetListField(const Value: string);
begin
  FListField := Value;
end;

{ TChkDataList }

constructor TChkDataList.Create(AChk: TDBCheckListBox);
begin
  inherited Create;
  Control := AChk;
{$IFNDEF VER100} {Borland Delphi 3.0 }
  VisualControl := False;
{$ENDIF}
end;

procedure TChkDataList.DataSetScrolled(Distance: Integer);
begin
  // Nothing to do
end;

procedure TDBCheckListBox.ListRecordChanged;
begin
  if not FLocked and Active and (FDataList.DataSet.State = dsBrowse) then
    LoadList;
end;

procedure TChkDataList.RecordChanged(Field: TField);
begin
  inherited RecordChanged(Field);
  (Control as TDBCheckListBox).ListRecordChanged;
end;

end.

