{
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

{$R GridViewRes.res}

unit GridView;

interface

uses
  Windows, Classes, Messages, Controls, Graphics, CustomGridViewControl,
  CustomGridView, Columns, Displays, ThemesSupport, Cells, Rows;

type
  TCellFormatingEvent = procedure(Sender: TObject; ACol, ARow: Integer; var TextColor: TColor;
    var FontStyle: TFontStyles; CellState: TCellState) of object;

  TGridView = class(TCustomGridView)
	private
    FCells: TCells;
    FHintWindow: THintWindow;
    FRows: TRows;
    FOnCellFormating: TCellFormatingEvent;
    function GetCellByName(ACol, ARow: Variant): TCell;
    procedure SetRowHeight(Index: Integer; const Value: Integer);
  protected
    function GetCell(ACol, ARow: Integer): TCell; virtual;
    function GetCellColor(ACol, ARow: Integer): TColor; override;
    function GetCells(ACol, ARow: Integer): WideString; override;
    function GetRowHeight(Index: Integer): Integer; override;
    function GetRowCount: Integer; override;
    function GetSelected(Index: Integer): Boolean; override;
    function DrawCellData(ACol, ARow: Integer; CellState: TCellState): Boolean; override;
    procedure ApplyAdditionalFormating(ACol, ARow: Integer; CellState: TCellState); override;
    procedure ColumnsChange(ChangeOpearation: TColumnsOperation;
      Value1: Integer = -1; Value2: Integer = -1); override;
  	procedure DoCellChange(Sender: TObject; ACol, ARow: Integer);
    procedure DoColumnPlayChange(Sender: TObject); override;
    procedure DoCellFormating(ACol, ARow: Integer; var TextColor: TColor; var FontStyle: TFontStyles;
      CellState: TCellState); dynamic;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure RegisterColumnsIntoDesigner; override;
    procedure SetCells(ACol, ARow: Integer; const Value: WideString); override;
    procedure SetColumnPlayAttributes(ColumnPlay: TColumnPlay); override;
    procedure SetSelected(Index: Integer; const Value: Boolean); override;
    procedure SortColumn(AColumn: TCustomColumn; Asending: Boolean); override;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure AddRow(Count: Integer = 1); override;
    procedure CalculateFooter; override;
    procedure ClearRows; override;
    procedure DeleteRow(Index: Integer); override;
    procedure InsertRow(Pos: Integer); override;
    procedure MoveRow(FromPos, ToPos: Integer); override;
    procedure ReserveRows(Count: Integer); virtual;
    procedure ShowCellHint(ACol, ARow: Integer);
    procedure SwapRows(FromPos, ToPos: Integer); override;
    property CellByName[ACol, ARow: Variant]: TCell read GetCellByName;
    property Cell[ACol, ARow: Integer]: TCell read GetCell;
    property RowHeight[Index: Integer]: Integer read GetRowHeight write SetRowHeight;
  published    
    property OnCellFormating: TCellFormatingEvent read FOnCellFormating write FOnCellFormating;
	end;

implementation

uses
  ColumnClasses, GridCommon, SysUtils, ScrollView;

{ TGridView }

constructor TGridView.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FCells := TCells.Create(Self, Columns);
  FCells.OnCellChange := DoCellChange;
  FRows := TRows.Create;
  FHintWindow := THintWindow.Create(Self);
end;

destructor TGridView.Destroy;
begin
  FCells.Free;
  FRows.Free;
  FHintWindow.Free;
  inherited;
end;

function TGridView.GetCellByName(ACol, ARow: Variant): TCell;
begin
  with GetCellByVariant(ACol, ARow) do Result := GetCell(X, Y);
end;

procedure TGridView.SetRowHeight(Index: Integer; const Value: Integer);
var
  DeltaY: Integer;
  RepaintRect: TRect;
begin
  if RowHeight[Index] <> Value then
  begin
    DeltaY := Value - GetRowHeight(Index);                  
    FRows[Index].RowHeight := Value;
    RefreshRow(Index);
    RepaintRect := GetBodyRect;
    RepaintRect.Left := 0;
    RepaintRect.Top := GetRowTop(Index) + Value;
    ScrollWindowEx(Handle, 0, DeltaY, nil, @RepaintRect, 0, @RepaintRect, SW_INVALIDATE);
    UpdateVertScrollBar;
  end;
end;

procedure TGridView.ApplyAdditionalFormating(ACol, ARow: Integer;
  CellState: TCellState);
var
  TextColor: TColor;
  FontStyle: TFontStyles;
begin
  with Canvas do
  begin
    Font.Style := Cell[ACol, ARow].FontStyle;
    TextColor := Font.Color;
    FontStyle := Font.Style;
    DoCellFormating(ACol, ARow, TextColor, FontStyle, CellState);
    Font.Color := TextColor;
    Font.Style := FontStyle;
  end;
end;

procedure TGridView.CMMouseLeave(var Message: TMessage);
begin
	inherited;
  FHintWindow.ReleaseHandle;
end;

procedure TGridView.DoCellChange(Sender: TObject; ACol, ARow: Integer);
begin
	if not IsUpdating then
  begin
    RefreshCell(ACol, ARow);
    DoChange(ACol, ARow);
  end;
end;

procedure TGridView.DoCellFormating(ACol, ARow: Integer;
  var TextColor: TColor; var FontStyle: TFontStyles;
  CellState: TCellState);
begin
  if Assigned(FOnCellFormating) then FOnCellFormating(Self, ACol, ARow, TextColor, FontStyle, CellState);
end;

procedure TGridView.ColumnsChange(ChangeOpearation: TColumnsOperation;
  Value1, Value2: Integer);
begin
  FCells.ColumnsChange(ChangeOpearation, Value1, Value2);
end;

procedure TGridView.DoColumnPlayChange(Sender: TObject);
var
  Accept: Boolean;
begin
  Accept := True;
  with Sender as TColumnPlay do
  begin
    DoEditAccept(Col, Row, AsString, Accept);
    if Accept then
    begin
      case Column.ColumnType of
        ctBoolean: Cell[Col, Row].AsBoolean := AsBoolean;
      end;
      DoAfterEdit(Col, Row, AsString);
    end;
  end;
end;

function TGridView.DrawCellData(ACol, ARow: Integer; CellState: TCellState): Boolean;
begin
	inherited DrawCellData(ACol, ARow, CellState);
  with Columns[ACol] do
  begin
    case ColumnType of
      ctAutoInc: Display.AsInteger := Cell[ACol, ARow].AsInteger;
      ctBoolean: Display.AsBoolean := Cell[ACol, ARow].AsBoolean;
      ctDate: Display.AsDateTime := Cell[ACol, ARow].AsDateTime;
      ctFloat: Display.AsFloat := Cell[ACol, ARow].AsFloat;
      ctInteger: Display.AsInteger := Cell[ACol, ARow].AsInteger;
      ctString: Display.AsString := Cell[ACol, ARow].AsString;
      ctGraphic: Display.ObjectReference := Cell[ACol, ARow].ObjectReference;
    end;
  end;
  if (Cell[ACol, ARow].Hint <> '') and (aoHintMarks in AppearanceOptions) then Columns[ACol].Display.DrawHintMark;
  Result := True;
end;

function TGridView.GetCell(ACol, ARow: Integer): TCell;
begin
  Result := FCells.Cell[ACol, ARow];
end;

function TGridView.GetCellColor(ACol, ARow: Integer): TColor;
begin
  Result := FCells[ACol, ARow].Color;
end;

procedure TGridView.SetCells(ACol, ARow: Integer; const Value: WideString);
begin
  try
    if (ARow < 0) or (ARow > RowCount - 1) or (ACol < 0)
      or (ACol > Columns.Count - 1) then raise Exception.Create(exCellOut + ' (' + IntToStr(ACol) + ', ' + IntToStr(ARow) + ')');
  except
    Exit;      
  end;
  {if Value <> Cell[ACol, ARow].AsString then} Cell[ACol, ARow].AsString := Value;
end;

procedure TGridView.SetColumnPlayAttributes(ColumnPlay: TColumnPlay);
begin
  case ColumnPlay.Column.ColumnType of
    ctBoolean:  ColumnPlay.AsBoolean := Cell[ColumnPlay.Col, ColumnPlay.Row].AsBoolean;
  end;
end;

procedure TGridView.SetSelected(Index: Integer; const Value: Boolean);
begin
  if (RowExist(Index)) and (Selected[Index] <> Value) then
  begin
    FRows[Index].Selected := Value;
    RefreshRow(Index);
  end
end;

procedure TGridView.SortColumn(AColumn: TCustomColumn; Asending: Boolean);
var
	ASortKind: TSortKind;
begin
  inherited;
  if coCanSort in AColumn.Options then
  begin
  	if Asending then ASortKind := skAscending else ASortKind := skDescending;
    FCells.SortColumn(AColumn.Index, AColumn.SortType, ASortKind);
    RefreshArea(gaBody);
  end;
end;

function TGridView.GetCells(ACol, ARow: Integer): WideString;
begin
  try
    if (ARow < 0) or (ARow > RowCount - 1) or (ACol < 0) or (ACol > Columns.Count - 1)
      then raise Exception.Create(exCellOut + ' (' + IntToStr(ACol) + ', ' + IntToStr(ARow) + ')');
  except
    Exit;
  end;
  Result := Cell[ACol, ARow].AsString;
end;

function TGridView.GetRowCount: Integer;
begin
  Result := FCells.RowCount;
end;

function TGridView.GetRowHeight(Index: Integer): Integer;
begin
  Result := FRows[Index].RowHeight;
  DoMeasuringRowHeight(Index, Result); { event }
end;

function TGridView.GetSelected(Index: Integer): Boolean;
begin
  Result := FRows[Index].Selected;
end;

procedure TGridView.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if (FMouseOverCell.X >= 0) and (FMouseOverCell.X < Columns.Count)
   	and (FMouseOverCell.Y >= 0)	and (FMouseOverCell.Y < RowCount)
     	and (Cell[FMouseOverCell.X, FMouseOverCell.Y].Hint <> '')
				then ShowCellHint(FMouseOverCell.X, FMouseOverCell.Y)
         	else FHintWindow.ReleaseHandle;
end;

procedure TGridView.AddRow(Count: Integer = 1);
var
  i, j: Integer;
begin
  FCells.AddRow(Count);
  FRows.Add(Count, RowSize);

	if goUseDefaultValues in Options then { using default values may slow down adding rows }
  begin
	  for i := RowCount - Count to RowCount - 1 do
			for j := 0 to Columns.Count - 1 do
	    	if Columns[j].DefaultValue <> '' then Cells[j, i] := Columns[j].DefaultValue;
  end;

  { refresh added items }
  if UpdateCount = 0 then RefreshVisibleRows(RowCount - Count, RowCount - 1);

	if (goGrid in Options) and ((RowCount - Count) - 1 >= 0) then RefreshRow((RowCount - Count) - 1);
  UpdateVertScrollBar;
end;

procedure TGridView.CalculateFooter;
var
  i: Integer;
  function CalculateColumn(Index: Integer; FormulaKind: TFormulaKind): Double;
  var
    i: Integer;
    FormulaSum: Double;
  begin
    if FormulaKind <> fkCount then FormulaSum := Cell[Index, 0].AsFloat else FormulaSum := 0;
    case FormulaKind of
      fkSum: for i := 1 to RowCount - 1 do FormulaSum := FormulaSum + Cell[Index, i].AsFloat;
      fkAverage:  begin
                    for i := 1 to RowCount - 1 do FormulaSum := FormulaSum + Cell[Index, i].AsFloat;
                    FormulaSum := FormulaSum / RowCount;
                  end;
      fkMaximum: for i := 1 to RowCount - 1 do if Cell[Index, i].AsFloat > FormulaSum then FormulaSum := Cell[Index, i].AsFloat;
      fkMinimum: for i := 1 to RowCount - 1 do if Cell[Index, i].AsFloat < FormulaSum then FormulaSum := Cell[Index, i].AsFloat;
      fkCount: FormulaSum := RowCount;
    end;
    Result := FormulaSum;
  end;
begin
  for i := 0 to Columns.Count - 1 do
    if Columns[i].Footer.FormulaKind <> fkNone then
      if RowCount = 0 then Columns[i].Footer.Caption := '0'
        else Columns[i].Footer.Caption := Columns[i].GetDisplayText(FloatToStr(CalculateColumn(i, Columns[i].Footer.FormulaKind)));
end;

procedure TGridView.ClearRows;
begin
  inherited ClearRows;
  FCells.ClearRows;
  FRows.Clear;
  RefreshArea(gaBody);
  RefreshArea(gaIndicator);
  UpdateHorzScrollBar;
  UpdateVertScrollBar;
end;

procedure TGridView.DeleteRow(Index: Integer);
var
  r: TRect;
  dy: Integer;
begin
  inherited DeleteRow(Index);
  dy := GetRowHeight(Index) + GetGridSpace;
  FCells.DeleteRow(Index);
  FRows.DeleteRow(Index);
  { refresh below deleted row }
  r := Rect(GetBodyRect.Left, GetRowTop(Index), GetBodyRect.Right, GetBodyRect.Bottom);
  ScrollWindowEx(Handle, 0, -dy, nil, @r, 0, @r, SW_INVALIDATE);
  RefreshSelectedCells;
end;

procedure TGridView.InsertRow(Pos: Integer);
var
  r: TRect;
  dy: Integer;
begin
  inherited InsertRow(Pos);
  FCells.InsertRow(Pos);
  FRows.InsertRow(Pos, RowSize);
  SelectedRow := SelectedRow + 1;
  { refresh below inserted row }
  r := Rect(GetBodyRect.Left, GetRowTop(Pos), GetBodyRect.Right, GetBodyRect.Bottom);
  dy := GetRowHeight(Pos) + GetGridSpace;
  ScrollWindowEx(Handle, 0, dy, nil, @r, 0, @r, SW_INVALIDATE);
end;

procedure TGridView.MoveRow(FromPos, ToPos: Integer);
begin
  inherited MoveRow(FromPos, ToPos);
  FCells.MoveRow(FromPos, ToPos);
  FRows.MoveRow(FromPos, ToPos);
end;

procedure TGridView.ReserveRows(Count: Integer);
begin
  FCells.AddRow(Count);

  Invalidate;
  RefreshCellEditor;
end;

procedure TGridView.ShowCellHint(ACol, ARow: Integer);
var
	HintRect: TRect;
  APoint: TPoint;
begin
  if not(FTextFitHintWindow.HandleAllocated) then
  begin
    HintRect := GetCellRect(ACol, ARow);
    APoint := ClientToScreen(Point(HintRect.Left + Columns[ACol].Width, HintRect.Top - 20));
    FHintWindow.Color := clInfoBk;
    HintRect := FHintWindow.CalcHintRect(250, Cell[ACol, ARow].Hint, nil);
    HintRect.Left := APoint.X;
    HintRect.Right := HintRect.Right + APoint.X;
    HintRect.Top := APoint.Y;
    HintRect.Bottom := HintRect.Bottom + APoint.Y;
    FHintWindow.ActivateHint(HintRect, Cell[ACol, ARow].Hint);
  end;
end;

procedure TGridView.RegisterColumnsIntoDesigner;
begin
  inherited;
  RegisterClasses([TGraphicColumn, TCheckBoxColumn, TDateColumn, THtmlColumn,
    TImageColumn, TComboBoxColumn, TNumericColumn, TProgressColumn, TRateColumn,
    TTextualColumn]);
end;

procedure TGridView.SwapRows(FromPos, ToPos: Integer);
begin
  FCells.SwapRows(FromPos, ToPos);
end;

end.
