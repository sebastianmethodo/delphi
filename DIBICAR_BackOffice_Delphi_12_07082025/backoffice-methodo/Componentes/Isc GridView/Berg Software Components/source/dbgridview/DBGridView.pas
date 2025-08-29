{
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

{$DEFINE _TRIAL}

unit DBGridView;

interface

uses
	Classes, Graphics, Messages, CustomGridViewControl, CustomGridView, DB, Columns,
  DBColumns, Dialogs, SysUtils, DateUtils, GridCommon, Windows, ScrollView,
  ColumnClasses, Jpeg;

type
	TDataAwareOptions = set of (doAddIncrementColumn, doAutoAssignFieldName, doBufferRecords, doClearColumnsOnDeactivate, doRetrieveRecords, doSetColumnWidth);
	TDBGridView = class;

	TGridDataLink = class(TDataLink)
  private
    FCurrentRecord: Integer;
  	FGrid: TDBGridView;
    FOldActiveRecord: Integer;
	protected
    function CalculateBufferCount: Integer;
  	procedure ActiveChanged; override;
    procedure DataEvent(Event: TDataEvent; Info: Longint); override;
    procedure DataSetChanged; override;
    procedure DataSetScrolled(Distance: Integer); override;
    procedure RecordChanged(Field: TField); override;
    procedure UpdateData; override;
  public
    constructor Create;
  end;

  TDBCellFormatingEvent = procedure (Sender: TObject; ACol, ARow: Integer; Value: WideString;
    var TextColor: TColor; var FontStyle: TFontStyles; CellState: TCellState) of object;
  TColumnFormatingEvent = procedure (Sender: TObject; Column: TCustomColumn; Field: TField) of object;

  TDBGridView = class(TCustomGridView)
  private
   // FCurrentRecord: Integer;
    FDataAwareOptions: TDataAwareOptions;
  	FDataLink: TGridDataLink;
    FDataSource: TDataSource;
    FUpdating: Boolean;
    FOnCellFormating: TDBCellFormatingEvent;
    function GetVisibleRecordsCount: Integer;
    function IsDataSetAvailable: Boolean;
    procedure AssignFieldNames;
    procedure SetDataAwareOptions(const Value: TDataAwareOptions);
    procedure SetDataSource(const Value: TDataSource);
  protected
    function DrawCellData(ACol, ARow: Integer; CellState: TCellState): Boolean; override;
    function GetCellColor(ACol, ARow: Integer): TColor; override;
    function GetCells(ACol, ARow: Integer): WideString; override;
    function GetColumns: TDBColumns;
    function GetColumnsClass: TColumnsClass; override;
    function GetRowHeight(Index: Integer): Integer; override;
    function GetRowCount: Integer; override;
    function GetSelected(Index: Integer): Boolean; override;
    function GetSelectedRow: Integer; override;
    function GetVertMax: Integer; override;
    function IntegralHeight: Boolean; override;
		procedure CreateWnd; override;
    procedure DoColumnsChange(Sender: TObject; ChangeOpearation: TColumnsOperation;
	    Value1: Integer = -1; Value2: Integer = -1);
    procedure DoColumnPlayChange(Sender: TObject); override;
    procedure DoCellFormating(ACol, ARow: Integer; Value: WideString; var TextColor: TColor;
      var FontStyle: TFontStyles; CellState: TCellState); dynamic;
    procedure DrawCell(ACol, ARow: Integer); override;
    procedure FillDefaultValues;
    procedure GetActiveCell(Field: TField; var ACol, ARow: Integer); virtual;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure MoveToRecord(RowIndex: Integer);
    procedure Paint; override;
    procedure RegisterColumnsIntoDesigner; override;
    procedure RecordChanged(Field: TField);
    procedure SetFieldObjects;
    procedure SetCells(ACol, ARow: Integer; const Value: WideString); override;
    procedure SetColumnPlayAttributes(ColumnPlay: TColumnPlay); override;
    procedure SetSelected(Index: Integer; const Value: Boolean); override;
    procedure WMSize(var Message: TWMSize); message WM_SIZE;
    procedure WMVScroll(var Message: TWMVScroll); message WM_VSCROLL;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
	  function ApplyEditing: Boolean; override;
    procedure AddRow(Count: Integer = 1); override;
    procedure CalculateFooter; override;
    procedure ClearRows; override;
    procedure CreateColumns;
    procedure DeleteRow(ARow: Integer); override;
    procedure InsertRow(Pos: Integer); override;
    procedure MoveRow(FromPos, ToPos: Integer); override;
    procedure SelectCell(ACol, ARow: Integer; Shift: TShiftState); override;
    procedure SortColumn(AColumn: TCustomColumn; Asending: Boolean); override;
    property DataLink: TGridDataLink read FDataLink;
    property RowHeight[Index: Integer]: Integer read GetRowHeight;
  published
    property Columns: TDBColumns read GetColumns;
  	property DataAwareOptions: TDataAwareOptions read FDataAwareOptions write SetDataAwareOptions;
  	property DataSource: TDataSource read FDataSource write SetDataSource;
    property OnCellFormating: TDBCellFormatingEvent read FOnCellFormating write FOnCellFormating;
  end;

implementation

uses DBConsts, Controls, Variants;

{ TGridDataLink }

constructor TGridDataLink.Create;
begin
	inherited;

end;

procedure TGridDataLink.ActiveChanged;
begin
  inherited;
  if Active then
  begin
    if FGrid.Columns.Count = 0 then FGrid.CreateColumns else FGrid.SetFieldObjects;
    if doAutoAssignFieldName in FGrid.DataAwareOptions then FGrid.AssignFieldNames;
    if doRetrieveRecords in FGrid.DataAwareOptions then DataSet.Last;
    BufferCount := CalculateBufferCount;
    DataSet.First;
    ActiveRecord := 0;
    FGrid.Refresh;
    FGrid.UpdateVertScrollBar;
  end else
  begin
    BufferCount := 0;
    FGrid.EndEditing;
    FGrid.ClearRows;
    FGrid.UpdateVertScrollBar;
	  if (doClearColumnsOnDeactivate in FGrid.DataAwareOptions) then FGrid.Columns.Clear else FGrid.Refresh;
  end;
end;

function TGridDataLink.CalculateBufferCount: Integer;
begin
  Result := 0;
  if Active then
  begin
    case doBufferRecords in FGrid.DataAwareOptions of
      True: Result := DataSet.RecordCount;
      False:  begin
                Result := FGrid.GetVisibleRecordsCount;
                if Result > DataSet.RecordCount then Result := DataSet.RecordCount;
              end;
    end;
  end;
end;

procedure TGridDataLink.DataEvent(Event: TDataEvent; Info: Integer);
begin
  inherited;

end;

procedure TGridDataLink.DataSetChanged;
begin
  { delphi help:  Anything that changes the contents of the dataset,
                  whether it is editing the data, inserting or deleting records,
                  or changing the key triggers this method }
  inherited;
  FCurrentRecord := ActiveRecord;
  if not FGrid.FUpdating then
  begin
    if FGrid.AutoScroll then FGrid.ScrollToRow(FGrid.SelectedRow);
    FGrid.Refresh;
    FGrid.UpdateVertScrollBar;
  end;
end;

procedure TGridDataLink.UpdateData;
begin
  inherited;

end;

procedure TGridDataLink.DataSetScrolled(Distance: Integer);
begin
  inherited;
  { note: doesn't occur when first and last buttons
          on navigator are clicked. Distance parameter is empty }
  FCurrentRecord := ActiveRecord;
end;

procedure TGridDataLink.RecordChanged(Field: TField);
begin
  inherited;
  { note: occur when you call Fields[n].AsString := ... }
  if Field <> nil then FGrid.RecordChanged(Field);
end;

{ TDBGridView }

constructor TDBGridView.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Columns.OnChange := DoColumnsChange;
  FDataAwareOptions := [doBufferRecords];
  FDataLink := TGridDataLink.Create;
  FDataLink.FGrid := Self;
end;

destructor TDBGridView.Destroy;
begin
  FDataLink.Free;
  FDataLink := nil;
  inherited;
end;

procedure TDBGridView.CreateWnd;
begin
  inherited;
	{$IFDEF TRIAL}
  if not(FindWindow('TAppBuilder', nil) > 0) then
	begin
  	if MessageDlg('This version of DBGridView Component work only while IDE is runnig. ' + #10#13 +
                  'Do you want to order component now?', mtInformation, [mbYes, mbNo], 0) = mrYes then
    begin
		  ShellExecute(Handle, 'open', PChar('http://www.BergSoftware.net/order/dbgrid.htm'), '', '', SW_NORMAL);
    end;
    Halt;
	end;
  {$ENDIF}
end;

function TDBGridView.GetColumns: TDBColumns;
begin
  Result := TDBColumns(FColumns);
end;

function TDBGridView.GetColumnsClass: TColumnsClass;
begin
  Result := TDBColumns;
end;

function TDBGridView.GetVisibleRecordsCount: Integer;
var
  i, Pos, Delta, VisibleHeight: Integer;
begin
  Result := 0;
  if FDataLink.Active then
  begin
    VisibleHeight := GetBodyRect.Bottom - GetBodyRect.Top;
    Pos := 0;
    i := VertScrollBar.Position;
    while i < FDataLink.DataSet.RecordCount do
    begin
      if i < FDataLink.DataSet.RecordCount then Delta := GetRowHeight(i) else Delta := RowSize;
      Inc(Delta, GetGridSpace);
      Inc(Pos, Delta);
      if Pos > VisibleHeight then Exit;
      Inc(i);
      Inc(Result);
    end;
  end;
end;

function TDBGridView.IsDataSetAvailable: Boolean;
begin
  Result := (Assigned(DataSource))
  	and (Assigned(DataSource.DataSet))
    and (FDataLink.Active)
		and (not DataSource.DataSet.IsUniDirectional);
end;

procedure TDBGridView.AssignFieldNames;
var
  CurrFld, CurrCol: Integer;
begin
  CurrCol := 0;
  CurrFld := 0;
  while (CurrCol < Columns.Count) and (CurrFld < FDataLink.DataSet.FieldCount) do
  begin
    while not (coPublicUsing in Columns[CurrCol].Options) do
    begin
      Inc(CurrCol);
      if CurrCol >= Columns.Count then Break;
    end;
    Columns[CurrCol].Field := FDataLink.DataSet.Fields[CurrFld];
    Inc(CurrFld);
    Inc(CurrCol);
  end;
end;

function TDBGridView.GetCells(ACol, ARow: Integer): WideString;
var
	ColFldName: WideString;
  AField: TField;
begin
  Result := '';
	with FDataLink do
  begin
    ColFldName := TDBCustomColumn(Columns[ACol]).FieldName;
    FOldActiveRecord := ActiveRecord;
    
    if DataSet.FieldDefs.IndexOf(ColFldName) > -1 then
    begin
      AField := DataSet.FieldByName(ColFldName);
      { set active record }
      if doBufferRecords in DataAwareOptions then ActiveRecord := ARow else ActiveRecord := ARow - VertScrollBar.Position;

      case Columns[ACol].ColumnType of
        ctLookup: with Columns[ACol] as TLookupColumn do
                    if Assigned(ListDataSource)
                      then Result := VarToStr(ListDataSource.DataSet.Lookup(KeyFieldName, AField.AsInteger, ListFieldName));
        ctString:
          case AField.DataType of
            ftWideString: Result := TWideStringField(AField).Value;
            ftMemo: Result := AField.AsString { Memo Blob }
            else Result := AField.DisplayText;
          end;
        else Result := AField.DisplayText;
      end;
      ActiveRecord := FOldActiveRecord;
    end else
    begin
      case Columns[ACol].ColumnType of
        ctAutoInc: Result := IntToStr(ARow + 1);
        else Result := '';
      end;
    end;
  end;
end;

procedure TDBGridView.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited;
  if not(doBufferRecords in DataAwareOptions) then
	  case Key of
	    VK_PRIOR:	SendMessage(Handle, WM_VSCROLL, SB_PAGEUP, 0);
	    VK_NEXT: SendMessage(Handle, WM_VSCROLL, SB_PAGEDOWN, 0);
  	end;
end;

procedure TDBGridView.MoveToRecord(RowIndex: Integer);
begin
  if InputSelected then Exit;
  case doBufferRecords in DataAwareOptions of
    True: begin
            FDataLink.MoveBy(RowIndex - FDataLink.ActiveRecord);
            FDataLink.ActiveRecord := RowIndex;
          end;
    False: begin
            FDataLink.MoveBy((RowIndex - FDataLink.ActiveRecord) -  VertScrollBar.Position);
	          FDataLink.ActiveRecord := RowIndex - VertScrollBar.Position;
           end;
  end;
end;

procedure TDBGridView.RecordChanged(Field: TField);
var
  ACol, ARow: Integer;
begin
  { find currently active cell in data set }
  ACol := -1;
  ARow := -1;
  GetActiveCell(Field, ACol, ARow);
  if (ACol >= 0) and (ARow >= 0) then RefreshCell(ACol, ARow);
end;

procedure TDBGridView.SetFieldObjects;
var
  i: Integer;
begin
  for i := 0 to Columns.Count - 1 do
  begin
    if Columns[i] is TDBCustomColumn then
      with Columns[i] as TDBCustomColumn do
      begin
        if Length(FieldName) > 0 then Field := FDataLink.DataSet.FindField(FieldName);
      end;
  end;
end;

procedure TDBGridView.RegisterColumnsIntoDesigner;
begin
  inherited;
  RegisterClasses([TDBGraphicColumn, TDBTextualColumn, TDBDateColumn,
    TDBNumericColumn, TDBComboBoxColumn, TDBIncrementColumn, TDBImageColumn,
    TDBCheckBoxColumn, TDBProgressColumn, TDBRateColumn, TDBHtmlColumn,
    TLookupColumn]);
end;

procedure TDBGridView.SetCells(ACol, ARow: Integer; const Value: WideString);
begin
  with FDataLink do
  begin
		FUpdating := True;
  	FOldActiveRecord := ActiveRecord;
    try
      case doBufferRecords in DataAwareOptions of
        True: ActiveRecord := ARow;
        False: ActiveRecord := ARow - VertScrollBar.Position;
      end;
	    DataSet.Edit;
      Columns[ACol].ApplyField(Value);
    	DataSet.Post;
      RefreshCell(ACol, ARow);
			DoChange(ACol, ARow); { event }
    finally
	    ActiveRecord := FOldActiveRecord;
			FUpdating := False;
    end;
  end;
end;

procedure TDBGridView.SetColumnPlayAttributes(ColumnPlay: TColumnPlay);
begin
  case ColumnPlay.Column.ColumnType of
    ctBoolean: ColumnPlay.AsBoolean := Columns[ColumnPlay.Col].Field.AsString = TDBCheckBoxColumn(ColumnPlay.Column).ValueChecked;
  end;
end;

procedure TDBGridView.SetSelected(Index: Integer; const Value: Boolean);
begin
  RefreshRow(Index);
end;

procedure TDBGridView.WMSize(var Message: TWMSize);
begin
  FDataLink.BufferCount := FDataLink.CalculateBufferCount;
  if not(doBufferRecords in DataAwareOptions) then RefreshArea(gaBody);
	inherited;
end;

procedure TDBGridView.WMVScroll(var Message: TWMVScroll);
var
	i: Integer;
begin
  if (IsDataSetAvailable) and (not(doBufferRecords in FDataAwareOptions)) then
  begin
    FUpdating := True;
    with Message, FDataLink do
      case ScrollCode of
        SB_LINEDOWN:
          begin
            MoveBy(RecordCount - ActiveRecord);
          end;
        SB_PAGEDOWN:
          begin
            ActiveRecord := 0;
            MoveBy(RecordCount + (VertScrollBar.LargeChange - 1));
          end;
        SB_LINEUP:
          begin
            ActiveRecord := FDataLink.RecordCount - 1;
            MoveBy(-RecordCount);
          end;
        SB_PAGEUP:
          begin
            ActiveRecord := 0;
            MoveBy(-VertScrollBar.LargeChange);
          end;
        SB_THUMBTRACK, SB_THUMBPOSITION:
          begin
            if DataSet.IsSequenced then
            begin
            	i := GetRealScrollPosition(VertScrollBar);
              if i >= VertScrollBar.Position then
              begin
			          ActiveRecord := 0;
							  MoveBy(RecordCount + ((i - VertScrollBar.Position) - 1));
              end else
              begin
			          ActiveRecord := 0;
							  MoveBy(-(VertScrollBar.Position - i));
              end;
            end else
            begin
	            case Pos of
  	            0: DataSet.First;
	              1: FDataLink.MoveBy(-CalculateBufferCount);
    	          2: Exit;
      	        3: FDataLink.MoveBy(CalculateBufferCount);
	              4: DataSet.Last;
	            end;
            end;
          end;     
        SB_BOTTOM: DataSet.Last;
        SB_TOP: DataSet.First;
        else Exit;
      end;
      FUpdating := True;
  end;
	inherited;
end;

procedure TDBGridView.SelectCell(ACol, ARow: Integer; Shift: TShiftState);
begin
  inherited SelectCell(ACol, ARow, Shift);
  if InputSelected = False then
  begin
    FUpdating := True;
    MoveToRecord(ARow); { move record to new row }
    FUpdating := False;
  end;
end;

procedure TDBGridView.SetDataAwareOptions(const Value: TDataAwareOptions);
begin
  FDataAwareOptions := Value;
end;

function TDBGridView.ApplyEditing: Boolean;
begin
  Result := inherited ApplyEditing;
  if Result and (gtEdit in GridState) then
  begin
    Cells[EditingCell.X, EditingCell.Y] := InplaceEditor.AsString;
  end;
end;

procedure TDBGridView.CalculateFooter;
var
  i: Integer;
  function CalculateColumn(Index: Integer; FormulaKind: TFormulaKind): Double;
  var
    i: Integer;
    FormulaSum: Double;
  begin
    if FormulaKind <> fkCount then FormulaSum := StrToFloat(Cells[Index, 0]) else FormulaSum := 0;
    case FormulaKind of
      fkSum: for i := 1 to RowCount - 1 do FormulaSum := FormulaSum + StrToFloat(Cells[Index, i]);
      fkAverage:  begin
                    for i := 1 to RowCount - 1 do FormulaSum := FormulaSum + StrToFloat(Cells[Index, i]);
                    FormulaSum := FormulaSum / RowCount;
                  end;
      fkMaximum: for i := 1 to RowCount - 1 do if StrToFloat(Cells[Index, i]) > FormulaSum then FormulaSum := StrToFloat(Cells[Index, i]);
      fkMinimum: for i := 1 to RowCount - 1 do if StrToFloat(Cells[Index, i]) < FormulaSum then FormulaSum := StrToFloat(Cells[Index, i]);
      fkCount: FormulaSum := RowCount;
    end;
    Result := FormulaSum;
  end;
begin
  if doBufferRecords in DataAwareOptions then
  begin
    for i := 0 to Columns.Count - 1 do
      if Columns[i].Footer.FormulaKind <> fkNone then
        if RowCount = 0 then Columns[i].Footer.Caption := '0'
          else Columns[i].Footer.Caption := Columns[i].GetDisplayText(FloatToStr(CalculateColumn(i, Columns[i].Footer.FormulaKind)));
  end;
end;

function TDBGridView.GetRowCount: Integer;
begin
  Result := 0;
  try
    if (FDataLink.Active) and (Columns.Count > 0) then
    begin
      Result := FDataLink.DataSet.RecordCount;
      if FDataLink.DataSet.State = dsInsert then
      begin
        Inc(Result); { get one more row for insert record }
      end;
    end;
  finally
  
  end;
end;

function TDBGridView.GetRowHeight(Index: Integer): Integer;
begin
  Result := RowSize;
  DoMeasuringRowHeight(Index, Result); { event }
end;

function TDBGridView.GetSelected(Index: Integer): Boolean;
begin
  Result := SelectedRow = Index;
end;

function TDBGridView.GetSelectedRow: Integer;
begin
  case doBufferRecords in DataAwareOptions of
    True: Result := FDataLink.FCurrentRecord;
    else Result := VertScrollBar.Position + FDataLink.FCurrentRecord;
  end;
end;

function TDBGridView.GetVertMax: Integer;
begin
	if not IsDataSetAvailable then Result := 0 else Result := inherited GetVertMax;
end;

function TDBGridView.IntegralHeight: Boolean;
begin
  Result := not(doBufferRecords in DataAwareOptions);
end;

procedure TDBGridView.SetDataSource(const Value: TDataSource);
begin
  FDataLink.BufferCount := 0;
  EndEditing;
	if (doClearColumnsOnDeactivate in DataAwareOptions) then Columns.Clear;
  { set datasource and datalink }
  FDataSource := Value;
  FDataLink.DataSource := Value;
  FDataLink.ActiveChanged;
end;

procedure TDBGridView.DoCellFormating(ACol, ARow: Integer;
  Value: WideString; var TextColor: TColor; var FontStyle: TFontStyles;
  CellState: TCellState);
begin
  if Assigned(FOnCellFormating) then FOnCellFormating(Self, ACol, ARow, Value, TextColor, FontStyle, CellState);
end;

procedure TDBGridView.DrawCell(ACol, ARow: Integer);
begin
  with FDataLink do
  begin
    FOldActiveRecord := ActiveRecord; { remember active record }
    case doBufferRecords in DataAwareOptions of
      True: ActiveRecord := ARow;
      False: ActiveRecord := ARow - VertScrollBar.Position;
    end;
    { note: calling inherited method will
            call DrawCellData() method }
    inherited;
    ActiveRecord := FOldActiveRecord;
  end;
end;

procedure TDBGridView.DoColumnPlayChange(Sender: TObject);
var
  Accept: Boolean;
begin
  Accept := True;
  with Sender as TColumnPlay do
  begin
    DoEditAccept(Col, Row, AsString, Accept);
    if Accept then
    begin
      //      case Column.ColumnType of
        {ctBoolean:} Cells[Col, Row] := BoolToStr(AsBoolean, True);
//      end;
      DoAfterEdit(Col, Row, AsString);
    end;
  end;
end;

procedure TDBGridView.DoColumnsChange(Sender: TObject;
  ChangeOpearation: TColumnsOperation; Value1, Value2: Integer);
begin
	if (ChangeOpearation = opClear)	or (ChangeOpearation = opDelete) then EndEditing;
end;

function TDBGridView.DrawCellData(ACol, ARow: Integer; CellState: TCellState): Boolean;
var
  AField: TField;
  DrawPict: TPicture;
  JPEGImage: TJPEGImage;
  MemStream: TMemoryStream;
  TextColor: TColor;
  FontStyle: TFontStyles;
begin                                
	Result := inherited DrawCellData(ACol, ARow, CellState);
  with FDataLink do
  begin
    AField := nil;
    if Columns[ACol] is TDBCustomColumn then AField := Columns[ACol].Field; 

    Columns[ACol].Display.Canvas := Self.Canvas;

    if Assigned(AField) then
    begin
      if AField.IsNull then Exit;
      
      with Canvas do
      begin
        TextColor := Font.Color;
        FontStyle := Font.Style;
        DoCellFormating(ACol, ARow, AField.DisplayText, TextColor, FontStyle, CellState);
        Font.Color := TextColor;
        Font.Style := FontStyle;
      end;

      case Columns[ACol].ColumnType of
        ctDate, ctFloat, ctInteger: Columns[ACol].Display.AsString := AField.DisplayText; 
        ctBoolean:  with Columns[ACol] as TDBCheckBoxColumn do
                    begin
                      if AField.DisplayText = ValueChecked then Display.AsBoolean := True
                      else if AField.DisplayText = ValueUnchecked then Display.AsBoolean := False
                      else Exit;
                    end;
        ctString:
          case AField.DataType of                                                 
            ftWideString: Columns[ACol].Display.AsString := TWideStringField(AField).Value;
            ftMemo: Columns[ACol].Display.AsString := AField.AsString { Memo Blob }
            else Columns[ACol].Display.AsString := AField.DisplayText;
          end;
        ctGraphic:
          if AField.IsBlob then
            if Pos('JFIF', Copy(TBlobField(AField).Value, 1, 10)) = 7 then { jpeg? }
            begin
              MemStream := TMemoryStream.Create;
              TBlobField(AField).SaveToStream(MemStream);
              MemStream.Seek(soFromBeginning, 0);
              JPEGImage := TJPEGImage.Create;
              try
                JPEGImage.LoadFromStream(MemStream);
                DrawPict := TPicture.Create;
                DrawPict.Assign(JPEGImage);
                Columns[ACol].Display.ObjectReference := DrawPict.Graphic;
              finally
                JPEGImage.Free;
              end;
            end else
            begin
              DrawPict := TPicture.Create;
              DrawPict.Assign(TBlobField(AField));
              Columns[ACol].Display.ObjectReference := DrawPict.Graphic;
            end;
          ctLookup:
            with Columns[ACol] as TLookupColumn do
            begin
              if Assigned(ListDataSource) then
              begin
                Columns[ACol].Display.AsString := VarToStr(ListDataSource.DataSet.Lookup(KeyFieldName, AField.AsInteger, ListFieldName));
              end;
            end;
      end; { case }
    end else
    begin { not assigned }
      case Columns[ACol].ColumnType of
        ctAutoInc: Columns[ACol].Display.AsInteger := ARow + 1;
      end;
    end;
    Result := True;
  end;
end;

procedure TDBGridView.FillDefaultValues;
var
	i: Integer;
begin
  FDataLink.DataSet.Edit; { set DataSet in edit state }
 	for i := 0 to Columns.Count - 1 do
  begin
    Columns[i].Field.AsString := Columns[i].DefaultValue;
  end;
  FDataLink.DataSet.Post;
end;

procedure TDBGridView.GetActiveCell(Field: TField; var ACol,
  ARow: Integer);
var
  i: Integer;
begin
  for i := 0 to Columns.Count - 1 do
    if Columns[i].Field = Field then
    begin
      ACol := i;
      Break;
    end;
  case doBufferRecords in DataAwareOptions of
    True: ARow := FDataLink.ActiveRecord;
    False: ARow := VertScrollBar.Position - FDataLink.ActiveRecord;
  end;
end;

function TDBGridView.GetCellColor(ACol, ARow: Integer): TColor;
begin
  Result := Columns[ACol].Color;
end;

procedure TDBGridView.AddRow(Count: Integer);
var
	i: Integer;
begin
  FDataLink.DataSet.DisableControls;
  for i := RowCount - Count to RowCount - 1 do
  begin
    FDataLink.DataSet.Append;
    if goUseDefaultValues in Options then FillDefaultValues;
    FDataLink.DataSet.Post;
  end;
  FDataLink.DataSet.EnableControls;
end;

procedure TDBGridView.ClearRows;
var
	i: Integer;
begin
  inherited ClearRows;
  if FDataLink.Active then
  begin
    FUpdating := True;
		if doBufferRecords in DataAwareOptions then
    begin
	  	FDataLink.DataSet.DisableControls;
  		FDataLink.ActiveRecord := 0;
	  	for i := 0 to FDataLink.RecordCount - 1 do FDataLink.DataSet.Delete;
  		FDataLink.BufferCount := 0;
	  	FDataLink.DataSet.EnableControls;
    	RefreshArea(gaBody);
    end else
    begin

    end;
    FUpdating := False;
  end;
end;

procedure TDBGridView.CreateColumns;
var
	i: Integer;
begin
  { add increment column }
  if doAddIncrementColumn in DataAwareOptions then Columns.Add(TDBIncrementColumn, 'No');
	for i := Columns.Count to FDataLink.DataSet.FieldCount - 1 do
  begin
    // to-do: add support for lookup column
    case FDataLink.DataSet.Fields[i].DataType of
      ftString, ftUnknown, ftTime, ftWideString, ftGuid, ftFixedChar: Columns.Add(TDBTextualColumn);
      ftFloat, ftInteger, ftSmallint, ftWord, ftCurrency, ftAutoInc, ftLargeint, ftBCD:
      begin
				Columns.Add(TDBNumericColumn);
        if FDataLink.DataSet.Fields[i].DataType = ftFloat then TDBNumericColumn(Columns[i]).FormatMask := '#,##0.00';
			end;
      ftMemo, ftFmtMemo:
      begin
				Columns.Add(TDBTextualColumn);
        Columns[i].WrapKind := wkWordWrap;
      end;
      ftBoolean: Columns.Add(TDBCheckBoxColumn);
      ftDate, ftDateTime: Columns.Add(TDBDateColumn);
      ftGraphic, ftBytes, ftBlob, ftVarBytes: Columns.Add(TDBGraphicColumn);
      else Columns.Add(TDBTextualColumn);                               
    end;
    Columns[i].Header.Caption := FDataLink.DataSet.Fields[i].DisplayName;
    Columns[i].Alignment := FDataLink.DataSet.Fields[i].Alignment;
    Columns[i].Visible := FDataLink.DataSet.Fields[i].Visible;
    TDBCustomColumn(Columns[i]).Field := FDataLink.DataSet.Fields[i];
    if doSetColumnWidth in DataAwareOptions then
      Columns[i].Width := FDataLink.DataSet.Fields[i].DisplayWidth;
  end;
end;

procedure TDBGridView.DeleteRow(ARow: Integer);
begin
  if doBufferRecords in DataAwareOptions then FDataLink.ActiveRecord := ARow
    else FDataLink.ActiveRecord := ARow - VertScrollBar.Position;
  FDataLink.DataSet.Delete;
end;

procedure TDBGridView.InsertRow(Pos: Integer);
var
	InsRect: TRect;
begin
	with FDataLink do
  begin
    FUpdating := True;
		if doBufferRecords in DataAwareOptions then
    begin
			InsRect := GetRowRect(Pos);
    	InsRect.Bottom := GetBodyRect.Bottom;
		  ActiveRecord := Pos;
		  DataSet.Insert;
		  FillDefaultValues;
      RefreshRect(InsRect);
    end else
    begin

    end;
		FUpdating := False;
  end;
end;

procedure TDBGridView.MoveRow(FromPos, ToPos: Integer);
begin

end;

procedure TDBGridView.SortColumn(AColumn: TCustomColumn;
  Asending: Boolean);
begin

end;

procedure TDBGridView.Paint;
var
	ABottom: Integer;
begin
  inherited Paint;
  if not (doBufferRecords in DataAwareOptions) then
  begin
	  ABottom := VertScrollClipRect.Top + (GetVisibleCount * (RowSize + GetGridSpace));
	  VertScrollClipRect := Rect(0, GetBodyRect.Top, GetBodyRect.Right, ABottom);
  end;
end;

end.
