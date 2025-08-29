{
  GridView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit CustomGridViewControl;

interface

uses
  Classes, Windows, Controls, Graphics, ScrollView, Columns, ColumnClasses,
  Displays, SharedCommon, GridCommon, CellEditors, IniFiles, ColumnDragBox,
  CellClasses, Forms;

type
  TCellState = set of (csBoldTextSelection, csFocused, csSelected);

  TGridState = set of (gtColumnResizing, gtColumnHeaderDown, gtColumnMoving,
  	gtEdit, gtEditorMoving,	gtIndicatorMouseDown, gtInput, gtMultiSelect, gtRolling,
    gtHorzScrolling, gtUpdating);

  TGridStyle = (gsReport, gsSlides);
  TGridLinesStyle = (lsNormal, lsFramed, lsHorizontalOnly);
  TSelectionMoveDirection = (mdNone, mdUp, mdDown, mdLeft, mdRight);

  TEncodingKind = (ekUnicode, ekUnicodeBigEndian);

  TAppearanceOptions = set of (aoAlphaBlendedSelection, aoBoldTextSelection,
    aoHideFocus, aoHideSelection, aoHintMarks, aoIndicateSelectedCell, aoIndicateSortedColumn);

  TGridOptions = set of (goCanHideColumn, goDissableColumnMoving,
  	goFooter,	goGrid, goHeader, goIndicator, goInput, goMultiSelect,
    goSelectFullRow, goUseDefaultValues);

  THeaderStyle = (hsAuto, hsFlatBorders, hsOldStyle);
  TRowOperation = (roAdd, roClear, roDelete, roInsert, roMove, roReserve, roRowHeight);

  TApplyCellEvent = procedure (Sender: TObject; ACol, ARow: Integer; var Value: WideString) of object;
  TBeforeEditEvent = procedure (Sender: TObject; ACol, ARow: Integer; var Accept: Boolean) of object;
  TCellEvent = procedure (Sender: TObject; ACol, ARow: Integer) of object;
  TCellColoringEvent = procedure (Sender: TObject; ACol, ARow: Integer; var CellColor, GridColor: TColor; CellState: TCellState) of object;
  TChangeEvent = procedure (Sender: TObject; ACol, ARow: Integer) of object;
  TCustomDrawCellEvent = procedure (Sender: TObject; ACol, ARow: Integer; CellRect: TRect; CellState: TCellState) of object;
  TDrawCellBackgroundEvent = procedure (Sender: TObject; ACol, ARow: Integer; CellRect: TRect; CellState: TCellState; var DefaultDrawing: Boolean) of object;
  TEditAcceptEvent = procedure (Sender: TObject; ACol, ARow: Integer; Value: WideString; var Accept: Boolean) of object;
  TEditEvent = procedure (Sender: TObject; ACol, ARow: Integer; Value: WideString) of object;
  THeaderClickEvent = procedure (Sender: TObject; ACol: Integer) of object;
  TInputAcceptEvent = procedure (Sender: TObject; var Accept: Boolean) of object;
  TMeasuringRowHeightEvent = procedure (Sender: TObject; Index: Integer; var RowHeight: Integer) of object;
  TSortColumnEvent = procedure (Sender: TObject; ACol: Integer; Ascending: Boolean) of object;
  TColumnResizeEvent = procedure (Sender: TObject; ACol: Integer) of object;

  TWideFile = file of WideChar;

  TCustomGridViewControl = class(TScrollView)
  private
    FAppearanceOptions: TAppearanceOptions;
    FAutoScroll: Boolean;
    FBorderStyle: TBorderStyle;
    FCaption: TCaption;
    FCurrentStyleDisplay: TStyleDisplay;
    FDefaultStyleDisplay: TStyleDisplay;
    FEditingCell: TPoint;
    FEditingDisplay: TColumnDisplay;
    FEnableVisualStyles: Boolean;
    FFlatStyleDisplay: TStyleDisplay;
    FFromSelected: Integer;
    FGridLinesColor: TColor;
    FGridLinesStyle: TGridLinesStyle;
    FGridState: TGridState;
    FGridStyle: TGridStyle;
    FHeaderSize: Integer;
    FHeaderStyle: THeaderStyle;
    FHideScrollBar: Boolean;
    FHighlightedTextColor: TColor;
    FInplaceEditor: TCellEditor;
    FInputingColumn: Integer;
    FInputSelected: Boolean;
    FInputSize: Integer;
    FOldStyleDisplay: TStyleDisplay;
    FOptions: TGridOptions;
    FRowSize: Integer;
    FSelectedColumn: Integer;
    FSelectedRow: Integer;
		FSelectionMoveDirection: TSelectionMoveDirection;
    FSlideSize: Integer;
    FUpdateCount: Integer;

    FOnAfterEdit: TEditEvent;
    FOnApplyCell: TApplyCellEvent;
    FOnBeforeEdit: TBeforeEditEvent;
		FOnCellClick: TCellEvent;
    FOnCellColoring: TCellColoringEvent;
    FOnChange: TChangeEvent;
    FOnColumnResize: TColumnResizeEvent;
    FOnCustomDrawCell: TCustomDrawCellEvent;
    FOnDeselectCell: TCellEvent;
    FOnDrawCellBackground: TDrawCellBackgroundEvent;
    FOnPostDraw: TNotifyEvent;
		FOnEdit: TEditEvent;
    FOnEditAccept: TEditAcceptEvent;
    FOnFooterClick: THeaderClickEvent;
    FOnHeaderClick: THeaderClickEvent;
    FOnInputAccept: TInputAcceptEvent;
    FOnInputAdded: TNotifyEvent;
    FOnMeasuringRowHeight: TMeasuringRowHeightEvent;
    FOnSelectCell: TCellEvent;
    FOnSortColumn: TSortColumnEvent;
    FOnUpdateColumns: TNotifyEvent;
    function GetCellsByName(ACol, ARow: Variant): WideString;
    function GetColumnByName(Value: string): TCustomColumn;
    function GetInnerWidth: Integer;
    function GetSelectedCount: Integer;
    procedure SetAppearanceOptions(const Value: TAppearanceOptions);
    procedure SetAutoScroll(const Value: Boolean);
    procedure SetBorderStyle(const Value: TBorderStyle);
    procedure SetCaption(const Value: TCaption);
    procedure SetCellsByName(ACol, ARow: Variant; const Value: WideString);
    procedure SetEditingCell(const Value: TPoint);
    procedure SetEnableVisualStyles(const Value: Boolean);
    procedure SetGridLinesColor(const Value: TColor);
    procedure SetGridLinesStyle(const Value: TGridLinesStyle);
    procedure SetGridState(const Value: TGridState);
    procedure SetGridStyle(const Value: TGridStyle);
    procedure SetHeaderSize(const Value: Integer);
    procedure SetHeaderStyle(const Value: THeaderStyle);
    procedure SetHideScrollBar(const Value: Boolean);
    procedure SetHighlightedTextColor(const Value: TColor);
    procedure SetInputSelected(const Value: Boolean);
    procedure SetInputSize(const Value: Integer);
    procedure SetOptions(const Value: TGridOptions);
    procedure SetRowSize(const Value: Integer);
    procedure SetSelectedColumn(const Value: Integer);
    procedure SetSlideSize(const Value: Integer);
  protected
    FColumns: TColumns;
    FFocusedColumn: TCustomColumn;
    FHoverColumn: TCustomColumn;
    FMouseDownCell: TPoint;
    procedure CreateParams(var Params: TCreateParams); override;
    function DrawCellData(ACol, ARow: Integer; CellState: TCellState): Boolean; virtual;
    function GetCells(ACol, ARow: Integer): WideString; virtual; abstract;
    function GetCellColor(ACol, ARow: Integer): TColor; virtual; abstract;
    function GetColumnsClass: TColumnsClass; virtual;
    function GetGridSpace: Integer;
    function GetEditingRect(IncludeGrid: Boolean = False): TRect;
    function GetHorzMax: Integer; virtual;
    function GetHorzOffset(FromPos, ToPos: Integer): Integer; override;
    function GetRowCount: Integer; virtual; abstract;
    function GetRowHeight(Index: Integer): Integer; virtual;
    function GetSelected(Index: Integer): Boolean; virtual; abstract;
    function GetSelectedRow: Integer; virtual;
    function GetSizeGripAtPos(Point: TPoint): TCustomColumn;
    function GetCellByVariant(ACol, ARow: Variant): TPoint;
    function GetVertMax: Integer; virtual;
    function GetVertOffset(FromPos, ToPos: Integer): Integer; override;

    function IntegralHeight: Boolean; virtual;
    function IsUpdating: Boolean;
    procedure ApplyAdditionalFormating(ACol, ARow: Integer; CellState: TCellState); virtual;
    procedure ColumnsChange(ChangeOpearation: TColumnsOperation; Value1: Integer = -1;
      Value2: Integer = -1); virtual;
    procedure DoAfterEdit(ACol, ARow: Integer; Value: WideString); dynamic;
    procedure DoApplyCell(ACol, ARow: Integer; var Value: WideString); dynamic;
    procedure DoBeforeEdit(ACol, ARow: Integer; var Accept: Boolean); dynamic;
    procedure DoCellClick(ACol, ARow: Integer); dynamic;
    procedure DoCellColoring(ACol, ARow: Integer; var CellColor, GridColor: TColor; CellState: TCellState); dynamic;
    procedure DoChange(ACol, ARow: Integer); dynamic;
    procedure DoColumnResize(ACol: Integer); dynamic;
    procedure DoCustomDrawCell(ACol, ARow: Integer; CellRect: TRect; CellState: TCellState); dynamic;
    procedure DoDeselectCell(ACol, ARow: Integer); dynamic;
		procedure DoDrawCellBackground(ACol, ARow: Integer; CellRect: TRect; CellState: TCellState; var DefaultDrawing: Boolean); dynamic;
    procedure DoEdit(ACol, ARow: Integer; Value: WideString); dynamic;
    procedure DoEditAccept(ACol, ARow: Integer; Value: WideString; var Accept: Boolean); dynamic;
    procedure DoFooterClick(ACol: Integer); dynamic;
    procedure DoHeaderClick(ACol: Integer); dynamic;
    procedure DoInputAccept(var Accept: Boolean); dynamic;
    procedure DoInputAdded; dynamic;
    procedure DoMeasuringRowHeight(Index: Integer; var RowHeight: Integer); dynamic;
    procedure DoPostDraw; dynamic;
    procedure DoSelectCell(ACol, ARow: Integer); dynamic;
    procedure DoSortColumn(ACol: Integer; Ascending: Boolean); dynamic;
    procedure DoColumnChange(Sender: TObject; AColumn: TCustomColumn;
    	ChangeKind: TColumnChangeKind); virtual;
    procedure DoColumnsRepaint(Sender: TObject; ChangeOpearation: TColumnsOperation;
    	Value1: Integer = -1; Value2: Integer = -1); virtual;
    procedure DoUpdateColumns; dynamic;
		procedure DoCellEditorChange(Sender: TObject);
		procedure DoCellEditorExit(Sender: TObject);
		procedure DoCellEditorEnter(Sender: TObject);
    procedure DoCellEditorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DoColumnsChange(Sender: TObject; ChangeOpearation: TColumnsOperation;
	    Value1: Integer = -1; Value2: Integer = -1);
    procedure DblClick; override;
    procedure DoEnter; override;
    procedure DoExit; override;
    procedure GetChildren(Proc: TGetChildProc; Root: TComponent); override;
    procedure DrawCell(ACol, ARow: Integer); virtual;
    procedure DrawEmptyCell(ACol, ARow: Integer);
		procedure DrawFocusCell;
    procedure DrawGrid(ACol, ARow: Integer;
    	ARect: TRect; LineColor: TColor);
    procedure DrawRowIndicator(Index: Integer; Selected, Highlighted: Boolean); virtual;
    procedure SetCells(ACol, ARow: Integer; const Value: WideString); virtual; abstract;
    procedure SetSelected(Index: Integer; const Value: Boolean); virtual; abstract;
    procedure SetSelectedRow(const Value: Integer); virtual;
    procedure SortColumn(AColumn: TCustomColumn; Asending: Boolean); virtual;
    procedure ReadState(Reader: TReader); override;
    procedure RedrawBorder;
    procedure Paint; override;
    procedure PaintReport; virtual;
    procedure PaintReportRows; virtual;
    procedure PaintSlidesRows(ARect: TRect); virtual;
    procedure RecreateStyleDisplay;
		procedure RefreshRect(ARect: TRect);
    procedure RefreshSelectedCells;
    procedure RefreshArea(Area: TGridArea);
    procedure RefreshCell(ACol, ARow: Integer); virtual;
    procedure RefreshCellEditor(FullUpdate: Boolean = True);
    procedure RefreshFromColumn(FromColumn: TCustomColumn);
    procedure RefreshIndicator(Index: Integer);
    procedure RefreshRow(Index: Integer; BorderOnly: Boolean = False);
    procedure RefreshSlide(Index: Integer);
    procedure RefreshVisibleRows(FromPos, ToPos: Integer);
    procedure ScrollRows(FromRow, ToRow: Integer);
    procedure SetClipCellRect(ARect: TRect);
    procedure UpdateHorzScrollBar; virtual;
    procedure UpdateVertScrollBar; virtual;
    property InputingColumn: Integer read FInputingColumn;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
	  function ApplyEditing: Boolean; virtual;
    function GetActualCellColor(ACol, ARow: Integer): TColor; virtual;
    function GetActualCellFontColor(ACol, ARow: Integer): TColor; virtual;
    function GetBodyRect: TRect;
    function GetCellRect(ACol, ARow: Integer; GridArea:
    	TGridArea = gaBody): TRect; virtual;
    function GetCellTop(ACol, ARow: Integer): Integer;
    function GetFooterRect: TRect;
    function GetHeaderRect: TRect;
    function GetIndicatorRect: TRect;
    function GetInputRect: TRect;
    function GetRowRect(Index: Integer): TRect;
    function GetRowTop(Index: Integer): Integer;
    function GetVisibleCount: Integer;
    function Focused: Boolean; override;
    function IsCellHighlighted(ACol, ARow: Integer): Boolean;
    function RowExist(Index: Integer): Boolean;
    procedure AddRow(Count: Integer = 1); virtual; abstract;
    procedure AddRowFromInput; virtual;
    procedure BeginUpdate;
    procedure CalculateFooter; virtual; abstract;
    procedure ClearRows; virtual;
    procedure DeleteRow(Index: Integer); virtual;
    procedure EndEditing;
    procedure EditCell(ACol, ARow: Integer; AText: WideString = ''); virtual;
    procedure EndUpdate;
    procedure FitToLargest(Column: TCustomColumn);
    procedure InputColumn(Column: TCustomColumn; Value: WideString = '');
    procedure InsertRow(Pos: Integer); virtual;
    procedure LoadFromIni(const FileName: WideString);
    procedure LoadFromTextFile(const FileName: WideString; Separator: WideChar = ',');
    procedure MoveRow(FromPos, ToPos: Integer); virtual;
    procedure MoveSelectionLeft;
    procedure MoveSelectionRight;
    procedure NoSelection;
    procedure RefreshColumn(Column: TCustomColumn; Area: TGridArea = gaNone); virtual;
    procedure SaveToHTML(const FileName: WideString);
    procedure SaveToTextFile(const FileName: WideString; Separator: WideChar = ','; EncodingKind: TEncodingKind = ekUnicode);
    procedure SaveToIni(const FileName: WideString);
    procedure ScrollToColumn(AColumn: TCustomColumn);
    procedure ScrollToRow(Index: Integer);
    procedure SelectAll;
    procedure SelectCell(ACol, ARow: Integer; Shift: TShiftState = []); virtual;
    procedure SelectLastRow;
    procedure SwapRows(FromPos, ToPos: Integer); virtual; abstract;

    property AppearanceOptions: TAppearanceOptions read FAppearanceOptions write SetAppearanceOptions;
    property AutoScroll: Boolean read FAutoScroll write SetAutoScroll;
    property BorderStyle: TBorderStyle read FBorderStyle write SetBorderStyle;
    property Caption: TCaption read FCaption write SetCaption;
    property Cells[ACol, ARow: Integer]: WideString read GetCells write SetCells; default;
    property CellsByName[ACol, ARow: Variant]: WideString read GetCellsByName write SetCellsByName;
    property ColumnByName[Value: string]: TCustomColumn read GetColumnByName;
    property Columns: TColumns read FColumns;
    property CurrentStyleDisplay: TStyleDisplay read FCurrentStyleDisplay;
    property EditingCell: TPoint read FEditingCell write SetEditingCell;
    property EnableVisualStyles: Boolean read FEnableVisualStyles write SetEnableVisualStyles;
    property FocusedColumn: TCustomColumn read FFocusedColumn;
    property HoverColumn: TCustomColumn read FHoverColumn;
    property GridLinesColor: TColor read FGridLinesColor write SetGridLinesColor;
    property GridLinesStyle: TGridLinesStyle read FGridLinesStyle write SetGridLinesStyle;
    property GridState: TGridState read FGridState write SetGridState;
    property GridStyle: TGridStyle read FGridStyle write SetGridStyle;
    property HeaderSize: Integer read FHeaderSize write SetHeaderSize;
    property HeaderStyle: THeaderStyle read FHeaderStyle write SetHeaderStyle;
		property HideScrollBar: Boolean read FHideScrollBar write SetHideScrollBar;
    property HighlightedTextColor: TColor read FHighlightedTextColor write SetHighlightedTextColor;
    property InnerWidth: Integer read GetInnerWidth;
    property InplaceEditor: TCellEditor read FInplaceEditor write FInplaceEditor;
    property InputSelected: Boolean read FInputSelected write SetInputSelected;
    property InputSize: Integer read FInputSize write SetInputSize;
    property Options: TGridOptions read FOptions write SetOptions;
    property RowCount: Integer read GetRowCount;
    property RowSize: Integer read FRowSize write SetRowSize;
    property Selected[Index: Integer]: Boolean read GetSelected write SetSelected;
    property SelectedColumn: Integer read FSelectedColumn write SetSelectedColumn;
    property SelectedCount: Integer read GetSelectedCount;
    property SelectedRow: Integer read GetSelectedRow write SetSelectedRow;
    property SelectionMoveDirection: TSelectionMoveDirection read FSelectionMoveDirection write FSelectionMoveDirection;
    property SlideSize: Integer read FSlideSize write SetSlideSize;
    property UpdateCount: Integer read FUpdateCount;
    
    property OnAfterEdit: TEditEvent read FOnAfterEdit write FOnAfterEdit;
		property OnBeforeEdit: TBeforeEditEvent read FOnBeforeEdit write FOnBeforeEdit;
		property OnCellClick: TCellEvent read FOnCellClick write FOnCellClick;
    property OnCellColoring: TCellColoringEvent read FOnCellColoring write FOnCellColoring;
    property OnChange: TChangeEvent read FOnChange write FOnChange;
    property OnColumnResize: TColumnResizeEvent read FOnColumnResize write FOnColumnResize;
    property OnCustomDrawCell: TCustomDrawCellEvent read FOnCustomDrawCell write FOnCustomDrawCell;
    property OnDeselectCell: TCellEvent read FOnDeselectCell write FOnDeselectCell;
		property OnDrawCellBackground: TDrawCellBackgroundEvent read FOnDrawCellBackground write FOnDrawCellBackground;
    property OnEdit: TEditEvent read FOnEdit write FOnEdit;
    property OnEditAccept: TEditAcceptEvent read FOnEditAccept write FOnEditAccept;
    property OnFooterClick: THeaderClickEvent read FOnFooterClick write FOnFooterClick;
    property OnHeaderClick: THeaderClickEvent read FOnHeaderClick write FOnHeaderClick;
    property OnInputAccept: TInputAcceptEvent read FOnInputAccept write FOnInputAccept;
    property OnInputAdded: TNotifyEvent read FOnInputAdded write FOnInputAdded;
    property OnMeasuringRowHeight: TMeasuringRowHeightEvent read FOnMeasuringRowHeight write FOnMeasuringRowHeight;
    property OnPostDraw: TNotifyEvent read FOnPostDraw write FOnPostDraw;
    property OnSelectCell: TCellEvent read FOnSelectCell write FOnSelectCell;
    property OnSortColumn: TSortColumnEvent read FOnSortColumn write FOnSortColumn;
    property OnUpdateColumns: TNotifyEvent read FOnUpdateColumns write FOnUpdateColumns;
  end;

implementation

uses
  SysUtils, StdCtrls, Dialogs, ThemesSupport, Types, Math;

{ TCustomGridViewControl }

constructor TCustomGridViewControl.Create(AOwner: TComponent);
begin
  inherited;
  FAppearanceOptions := [aoHideSelection, aoHintMarks];
  FAutoScroll := False;
  FBorderStyle := bsSingle;
  FColumns := GetColumnsClass.Create(Self);
  FColumns.OnRepaint := DoColumnsRepaint;
  FColumns.OnColumnChange := DoColumnChange;
  FColumns.OnChange := DoColumnsChange;
  FDefaultStyleDisplay := TDefaultStyleDisplay.Create(Self);
  FCurrentStyleDisplay := FDefaultStyleDisplay;
  FCurrentStyleDisplay.Canvas := Canvas;
  FEditingCell := Point(-1, -1);
  FEditingDisplay := nil;
  FEnableVisualStyles := True;
  FFlatStyleDisplay := TFlatStyleDisplay.Create(Self);
  FFocusedColumn := nil;
  FFromSelected := -1;
  FGridState := [];
  FGridStyle := gsReport;
  FGridLinesColor := clBtnFace;
  FHeaderSize := 18;
  FHeaderStyle := hsAuto;
  FHideScrollBar := True;
  FHighlightedTextColor := clHighlightText;
  FHoverColumn := nil;
  FInplaceEditor := nil;
  FInputingColumn := -1;
  FInputSelected := False;
  FInputSize := 16;
  FOldStyleDisplay := TOldStyleDisplay.Create(Self);
  FOptions := [goHeader];
  FRowSize := 16;
  FSelectedColumn := 0;
  FSelectedRow := 0;
  FSelectionMoveDirection := mdDown;
  FSlideSize := 80;
  FUpdateCount := 0;
  TabStop := True;
  Width := 250;
  Height := 150;
end;

destructor TCustomGridViewControl.Destroy;
begin
  FColumns.Free;
  FColumns := nil;
  FCurrentStyleDisplay := nil;
  FDefaultStyleDisplay.Free;
  FFlatStyleDisplay.Free;
  FOldStyleDisplay.Free;
  FInplaceEditor := nil;
  inherited;
end;

procedure TCustomGridViewControl.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  with Params do
  begin
    case BorderStyle of
      bsNone: ExStyle := ExStyle and not WS_EX_STATICEDGE;
      bsSingle: ExStyle := ExStyle or WS_EX_STATICEDGE;
    end;
		with WindowClass do Style := Style and not(CS_HREDRAW or CS_VREDRAW);
  end;
end;

function TCustomGridViewControl.GetColumnsClass: TColumnsClass;
begin
  Result := TColumns;
end;

function TCustomGridViewControl.GetHorzOffset(FromPos, ToPos: Integer): Integer;
begin
  Result := FromPos - ToPos;
end;

function TCustomGridViewControl.GetVertOffset(FromPos, ToPos: Integer): Integer;
var
  i: Integer;
begin
  // to-do: optimize for large steps
  Result := 0;
  if FromPos < ToPos then
  begin
    for i := FromPos to ToPos - 1 do Dec(Result, GetRowHeight(i) + GetGridSpace);
  end;
  if FromPos > ToPos then
  begin
    for i := ToPos to FromPos - 1 do Inc(Result, GetRowHeight(i) + GetGridSpace);
  end;
end;

procedure TCustomGridViewControl.ApplyAdditionalFormating(ACol,
  ARow: Integer; CellState: TCellState);
begin

end;

procedure TCustomGridViewControl.ColumnsChange(
  ChangeOpearation: TColumnsOperation; Value1, Value2: Integer);
begin
 	if (ChangeOpearation = opClear)	or (ChangeOpearation = opDelete) then EndEditing;
end;

procedure TCustomGridViewControl.ClearRows;
begin
  EndEditing;
  NoSelection;
end;

procedure TCustomGridViewControl.GetChildren(Proc: TGetChildProc;
  Root: TComponent);
var
  i: Integer;
begin
	{ this will save columns as childrens into dfm }
  for i := 0 to Columns.Count - 1 do Proc(Columns[i]);
end;

function TCustomGridViewControl.GetCellsByName(ACol,
  ARow: Variant): WideString;
begin
  with GetCellByVariant(ACol, ARow) do Result := GetCells(X, Y);
end;

function TCustomGridViewControl.GetColumnByName(
  Value: string): TCustomColumn;
begin
  Result := FColumns.Column[Value];
end;

function TCustomGridViewControl.GetInnerWidth: Integer;
begin
  case GridStyle of
    gsReport: if goIndicator in Options
                then Result := ClientWidth - sizIndicator
                else Result := ClientWidth;
    else Result := ClientWidth;
  end;
end;

function TCustomGridViewControl.GetRowHeight(Index: Integer): Integer;
begin
  Result := RowSize;
end;

function TCustomGridViewControl.GetSelectedCount: Integer;
var
	i: Integer;
begin                                 
  Result := 0;
	for i := 0 to RowCount - 1 do if Selected[i] then Inc(Result);
end;

procedure TCustomGridViewControl.SetAppearanceOptions(
  const Value: TAppearanceOptions);
begin
  FAppearanceOptions := Value;
  Invalidate;
  RedrawBorder;
end;

procedure TCustomGridViewControl.SetAutoScroll(const Value: Boolean);
begin
  FAutoScroll := Value;
end;

function TCustomGridViewControl.GetSelectedRow: Integer;
begin
	Result := FSelectedRow;
end;

function TCustomGridViewControl.GetSizeGripAtPos(
  Point: TPoint): TCustomColumn;
var
  i, coltotal: Integer;
  CurColumn: TCustomColumn;
begin
  Result := nil;
  if not (goHeader in Options) then Exit;
  for i := 0 to Columns.Count - 1 do
  begin
    CurColumn := Columns.PositionItem[i];
    coltotal := (CurColumn.Left - HorzScrollBar.Position) + CurColumn.Width;
    if (Point.X >= (coltotal) - 2)
      and (Point.X <= (coltotal) + 2)
        and (Point.Y < HeaderSize)
          and (not (coFixedSize in CurColumn.Options))
            and (CurColumn.Visible) then
    begin
      Result := CurColumn;
      Break;
    end;
  end;
end;

procedure TCustomGridViewControl.SetBorderStyle(const Value: TBorderStyle);
begin
  FBorderStyle := Value;
  RecreateWnd;
end;

procedure TCustomGridViewControl.SetCaption(const Value: TCaption);
var
	r: TRect;
begin
  FCaption := Value;
  r := GetBodyRect;
  r.Right := ClientWidth;
  RedrawWindow(Handle, @r, 0, RDW_INVALIDATE);
end;

procedure TCustomGridViewControl.SetCellsByName(ACol, ARow: Variant;
  const Value: WideString);
begin
  with GetCellByVariant(ACol, ARow) do SetCells(X, Y, Value);
end;

procedure TCustomGridViewControl.SetEditingCell(const Value: TPoint);
begin
  EditCell(Value.X, Value.Y);
end;

procedure TCustomGridViewControl.SetEnableVisualStyles(
  const Value: Boolean);
begin
  FEnableVisualStyles := Value;
  Invalidate;
  RedrawBorder;
end;

procedure TCustomGridViewControl.SetGridLinesColor(const Value: TColor);
begin
  FGridLinesColor := Value;
  Invalidate;
end;

procedure TCustomGridViewControl.SetGridLinesStyle(
  const Value: TGridLinesStyle);
begin
  FGridLinesStyle := Value;
  Invalidate;
end;

procedure TCustomGridViewControl.SetGridStyle(const Value: TGridStyle);
begin
  FGridStyle := Value;
  case GridStyle of
    gsSlides:
    begin
  		EndEditing;
			InputSelected := False;
    end;
  end;
  Invalidate;
  RefreshCellEditor;
  UpdateVertScrollBar;
end;

procedure TCustomGridViewControl.SetHeaderSize(const Value: Integer);
begin
  FHeaderSize := Value;
  Invalidate;
  RefreshCellEditor;
end;

procedure TCustomGridViewControl.SetHeaderStyle(const Value: THeaderStyle);
begin
  if Value <> FHeaderStyle then
  begin
    FHeaderStyle := Value;
    RecreateStyleDisplay;
  end;
end;

procedure TCustomGridViewControl.SetHideScrollBar(const Value: Boolean);
begin
  FHideScrollBar := Value;
  Invalidate;
end;

procedure TCustomGridViewControl.SetHighlightedTextColor(
  const Value: TColor);
begin
  FHighlightedTextColor := Value;
  RefreshSelectedCells;
end;

procedure TCustomGridViewControl.SetInputSelected(const Value: Boolean);
begin
  if Value <> FInputSelected then
  begin
    FInputSelected := Value;
    Selected[FSelectedRow] := False;
    RefreshArea(gaInput);
    RefreshArea(gaIndicator);
    RefreshSelectedCells;
  end;
end;

procedure TCustomGridViewControl.SetInputSize(const Value: Integer);
begin
  FInputSize := Value;
  Invalidate;
end;

procedure TCustomGridViewControl.SetOptions(const Value: TGridOptions);
var
	FOldOptions: TGridOptions;
begin
  FOldOptions := FOptions;
  FOptions := Value;
  if (goIndicator in Value) <> (goIndicator in FOldOptions) then DoUpdateColumns;
  Invalidate;
	RefreshCellEditor;
  UpdateHorzScrollBar;
end;

procedure TCustomGridViewControl.SetRowSize(const Value: Integer);
begin
  if Value < 1 then Exit;
  FRowSize := Value;
  RefreshArea(gaBody);
  RefreshArea(gaInput);
  RefreshArea(gaIndicator);
  RefreshCellEditor;
end;

procedure TCustomGridViewControl.SetSelectedColumn(const Value: Integer);
begin
  SelectCell(Value, FSelectedRow);
end;

procedure TCustomGridViewControl.SetSelectedRow(const Value: Integer);
begin
	if Value < GetRowCount then
  begin
	  SelectCell(FSelectedColumn, Value);
	  FInputSelected := False;
  end;
end;

procedure TCustomGridViewControl.SortColumn(AColumn: TCustomColumn;
  Asending: Boolean);
begin
  if coCanSort in AColumn.Options then EndEditing;
end;

procedure TCustomGridViewControl.SetSlideSize(const Value: Integer);
begin
  FSlideSize := Value;
  Invalidate;
end;

function TCustomGridViewControl.GetActualCellColor(ACol, ARow: Integer): TColor;
begin
	Result := GetCellColor(ACol, ARow);
  if IsCellHighlighted(ACol, ARow) then
    if Focused then
    begin
      if aoAlphaBlendedSelection in AppearanceOptions
        then Result := TGraphicsProvider.BlendColor(Self.Color, GetSysColor(COLOR_HIGHLIGHT), 0.25)
        else Result := clHighlight
    end else Result := clBtnFace;
end;

function TCustomGridViewControl.GetActualCellFontColor(ACol,
  ARow: Integer): TColor;
begin
  Result := FColumns[ACol].Font.Color;
 	if IsCellHighlighted(ACol, ARow) and (Focused) then Result := FHighlightedTextColor;
end;

function TCustomGridViewControl.GetBodyRect: TRect;
begin
  with Result do
    case GridStyle of
      gsReport:
      begin
		    if goIndicator in Options then Left := sizIndicator else Left := 0;
        Top := 0;
        if goHeader in Options then Inc(Top, FHeaderSize);
        if goInput in Options then
        begin
          Inc(Top, FInputSize + 6);
          if goGrid in Options then Top := Top + 1;
        end;
        Right := (Columns.ClientWidth - HorzScrollBar.Position) + Left;
        if Right > ClientWidth then Right := ClientWidth;
        if goFooter in Options then
        begin
          Bottom := ClientHeight - FHeaderSize - 4;
          if goGrid in Options then Bottom := Bottom - 1;
        end else Bottom := ClientHeight;
      end;
      gsSlides: Result := ClientRect;
    end;
end;

function TCustomGridViewControl.GetCellRect(ACol, ARow: Integer;
	GridArea: TGridArea): TRect;
var
  Pos: Integer;
  CurColumn: TCustomColumn;
begin
  with Result do
    case GridStyle of
      gsReport:
      begin
        Pos := Columns[ACol].Position;
        CurColumn := Columns.PositionItem[Pos];
        case GridArea of
          gaInput: Top := GetInputRect.Top;
          else Top := GetRowTop(ARow);
        end;
        Left := CurColumn.Left - HorzScrollBar.Position;
        if (goGrid in Options) and (not (GridLinesStyle = lsHorizontalOnly)) { exlude grid }
          then Right := (Left + CurColumn.Width) - 1
            else Right := Left + CurColumn.Width;
        case GridArea of
          gaInput: Bottom := Top + InputSize;
          else if ARow < RowCount
                then Bottom := Top + GetRowHeight(ARow)
                else Bottom := Top + RowSize;
        end;
        
        { note: input is a real col and row, but output is
                a rect for position of col
        }
      end;
      gsSlides:
        begin
          Left := Columns[ACol].SlideBounds.Left;
          Right := Left + Columns[ACol].SlideBounds.Width;
          Top := GetCellTop(ACol, ARow);
          Bottom := Top + Columns[ACol].SlideBounds.Height;
        end;
    end;
end;

function TCustomGridViewControl.GetCellTop(ACol, ARow: Integer): Integer;
begin
  case GridStyle of
    gsReport: Result := GetRowTop(ARow);
    gsSlides: begin
                Result := (ARow - VertScrollBar.Position) * (SlideSize + GetGridSpace);
                Result := Result + Columns[ACol].SlideBounds.Top;
              end;
    else Result := -1;
  end;
end;

function TCustomGridViewControl.GetFooterRect: TRect;
begin
  with Result do
    case GridStyle of
      gsReport:
      begin
		    if goIndicator in Options then Left := sizIndicator else Left := 0;
		    Top := ClientHeight - (HeaderSize + 4);
		    if goGrid in Options then Top := Top - 1;
		    Right := (Columns.ClientWidth - HorzScrollBar.Position) + Left;
		    Bottom := ClientHeight;
		  end;
      gsSlides: Result := Rect(0, 0, 0, 0);
  end;
end;

function TCustomGridViewControl.GetEditingRect(
  IncludeGrid: Boolean): TRect;
begin
  if gtEdit in GridState then Result := GetCellRect(FEditingCell.X, FEditingCell.Y, gaBody);
	if gtInput in GridState	then Result := GetCellRect(FInputingColumn, 0, gaInput);
end;

function TCustomGridViewControl.GetGridSpace: Integer;
begin
  if goGrid in Options then Result := 1 else Result := 0;
end;

function TCustomGridViewControl.GetHeaderRect: TRect;
begin
  with Result do
  begin
    if goIndicator in Options then Left := sizIndicator else Left := 0;
    Top := 0;
    Right := (Columns.ClientWidth - HorzScrollBar.Position) + Left;
    Bottom := HeaderSize;
  end;
end;

function TCustomGridViewControl.GetIndicatorRect: TRect;
begin
  with Result do
  begin
    Left := 0;
    Right := sizIndicator;
    Top := 0;
    Bottom := ClientHeight;
  end;
end;

function TCustomGridViewControl.GetHorzMax: Integer;
var
	e: Integer;
begin
	if goIndicator in Options then e := sizIndicator else e := 0;
  if Columns.ClientWidth > ClientWidth - e
    then Result := Columns.ClientWidth - (ClientWidth - e)
      else Result := 0;
end;

function TCustomGridViewControl.GetInputRect: TRect;
begin
  with Result do
  begin
    if goIndicator in Options then Left := sizIndicator else Left := 0;
    if goHeader in Options then Top := HeaderSize else Top := 0;
    Right := (Columns.ClientWidth - HorzScrollBar.Position) + Left;
    Bottom := Top + FInputSize + 6;
    if goGrid in Options then Bottom := Bottom + 1;
  end;
end;

function TCustomGridViewControl.GetRowRect(Index: Integer): TRect;
var
  ARowHeight: Integer;
begin
  with Result do
  begin
    Top := GetRowTop(Index);
    Left := 0;
    Right := GetBodyRect.Right;
    if Index < RowCount then ARowHeight := GetRowHeight(Index) else ARowHeight := RowSize;
    Bottom := Top + ARowHeight + GetGridSpace;
  end;
end;

function TCustomGridViewControl.GetRowTop(Index: Integer): Integer;
var
  i, Delta: Integer;
begin
  Result := GetBodyRect.Top;
  for i := VertScrollBar.Position to Index - 1 do
  begin
    if i < RowCount then Delta := GetRowHeight(i) else Delta := RowSize;
    Inc(Result, Delta + GetGridSpace);
  end;
end;

function TCustomGridViewControl.GetVisibleCount: Integer;
var
  i, Pos, VisibleHeight: Integer;
begin
  Result := 0;
  Pos := 0;
  VisibleHeight := GetBodyRect.Bottom - GetBodyRect.Top;
  i := VertScrollBar.Position;
  while i < RowCount do
  begin
    Inc(Pos, GetRowHeight(i));
    if goGrid in Options then Inc(Pos);
    if Pos > VisibleHeight then Exit;
    Inc(i);          
    Inc(Result);
  end;
end;

function TCustomGridViewControl.GetCellByVariant(ACol,
  ARow: Variant): TPoint;
begin
  if CompareText(ARow, 'First') = 0 then Result.Y := 0
  else if CompareText(ARow, 'Last') = 0 then Result.Y := Pred(RowCount)
  else if CompareText(ARow, 'Selected') = 0 then Result.Y := SelectedRow
  else Result.Y := ARow;

  if CompareText(ACol, 'First') = 0 then Result.X := 0
  else if CompareText(ACol, 'Last') = 0 then Result.X := Pred(Columns.Count)
  else if CompareText(ACol, 'Selected') = 0 then Result.X := SelectedColumn
  else if Columns.Column[ACol] <> nil then Result.X := Columns.Column[ACol].Index
  else Result.X := ACol;
end;

function TCustomGridViewControl.GetVertMax: Integer;
begin
  Result := GetRowCount - GetVisibleCount;
  if Result < 0 then Result := 0;
  if Columns.Count = 0 then Result := 0;
end;

{ events }

procedure TCustomGridViewControl.DoCellColoring(ACol, ARow: Integer;
	var CellColor, GridColor: TColor; CellState: TCellState);
begin
  if Assigned(FOnCellColoring) then FOnCellColoring(Self, ACol, ARow, CellColor, GridColor, CellState);
end;

procedure TCustomGridViewControl.DoChange(ACol, ARow: Integer);
begin
	if Assigned(FOnChange) then FOnChange(Self, ACol, ARow);
end;

procedure TCustomGridViewControl.DoSelectCell(ACol, ARow: Integer);
begin
  if Assigned(FOnSelectCell) then FOnSelectCell(Self, ACol, ARow);
end;

procedure TCustomGridViewControl.DoSortColumn(ACol: Integer; Ascending: Boolean);
begin
  if Assigned(FOnSortColumn) then FOnSortColumn(Self, ACol, Ascending);
end;

procedure TCustomGridViewControl.DoUpdateColumns;
begin
	if Assigned(FOnUpdateColumns) then FOnUpdateColumns(Self);
end;

procedure TCustomGridViewControl.DoCustomDrawCell(ACol, ARow: Integer;
	CellRect: TRect; CellState: TCellState);
begin
  if Assigned(FOnCustomDrawCell) then FOnCustomDrawCell(Self, ACol, ARow, CellRect, CellState);
end;

procedure TCustomGridViewControl.DoDeselectCell(ACol, ARow: Integer);
begin
  if Assigned(FOnDeselectCell) then FOnDeselectCell(Self, ACol, ARow);
end;

procedure TCustomGridViewControl.DoDrawCellBackground(ACol, ARow: Integer;
  CellRect: TRect; CellState: TCellState; var DefaultDrawing: Boolean);
begin
  if Assigned(FOnDrawCellBackground) then FOnDrawCellBackground(Self, ACol, ARow, CellRect, CellState, DefaultDrawing);
end;

procedure TCustomGridViewControl.DoPostDraw;
begin
  if Assigned(FOnPostDraw) then FOnPostDraw(Self);
end;

procedure TCustomGridViewControl.DoEdit(ACol, ARow: Integer;
	Value: WideString);
begin
  if Assigned(FOnEdit) then FOnEdit(Self, ACol, ARow, Value);
end;

procedure TCustomGridViewControl.DoEditAccept(ACol, ARow: Integer;
  Value: WideString; var Accept: Boolean);
begin
  if Assigned(FOnEditAccept) then FOnEditAccept(Self, ACol, ARow, Value, Accept);
end;

procedure TCustomGridViewControl.DoEnter;
begin
  inherited;
  RefreshArea(gaIndicator);
end;

procedure TCustomGridViewControl.DoExit;
begin
  if (gtEdit in GridState) or (gtInput in GridState) then
  begin
    ApplyEditing;
    EndEditing;
  end;
  inherited;
end;

procedure TCustomGridViewControl.DoFooterClick(ACol: Integer);
begin
  if Assigned(FOnFooterClick) then FOnFooterClick(Self, ACol);
end;

procedure TCustomGridViewControl.DoHeaderClick(ACol: Integer);
begin
  if Assigned(FOnHeaderClick) then FOnHeaderClick(Self, ACol);
end;

procedure TCustomGridViewControl.DoCellEditorChange(Sender: TObject);
begin
 	DoEdit(FEditingCell.X, FEditingCell.Y, InplaceEditor.Text);
end;

procedure TCustomGridViewControl.DoCellEditorEnter(Sender: TObject);
begin
	if not Focused then Invalidate;
end;

procedure TCustomGridViewControl.DoCellEditorExit(Sender: TObject);
begin
	if not Focused then Invalidate;
end;

procedure TCustomGridViewControl.DoCellEditorKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
	case Key of
  	VK_RETURN:
    	begin
	      if gtEdit in GridState then
        begin
          ApplyEditing;
          EndEditing;
          SetFocus;
          case SelectionMoveDirection of
            mdDown: SelectedRow := SelectedRow + 1;
            mdUp: SelectedRow := SelectedRow - 1;
            mdLeft: MoveSelectionLeft;
            mdRight: MoveSelectionRight;
          end;
        end;
        if gtInput in GridState then
				begin
          ApplyEditing;
          InplaceEditor.ClearValue;
	        AddRowFromInput;
          InplaceEditor.AsString := Columns[FInputingColumn].InputValue;
          InplaceEditor.SelectAll;
				end;
      end;
    VK_ESCAPE: 	begin
									EndEditing;
                  SetFocus;
	              end;
    VK_LEFT, VK_RIGHT, VK_UP, VK_DOWN:
    	if InplaceEditor is TCheckBoxEditor then
      begin
        EndEditing;
        KeyDown(Key, Shift);
      end;
  end;
end;

procedure TCustomGridViewControl.DblClick;
var
  CursorPoint: TPoint;
begin
  GetCursorPos(CursorPoint);
  CursorPoint := ScreenToClient(CursorPoint);
  if PtInRect(GetBodyRect, CursorPoint) then inherited DblClick;
end;

procedure TCustomGridViewControl.DoInputAccept(var Accept: Boolean);
begin
  if Assigned(FOnInputAccept) then FOnInputAccept(Self, Accept);
end;

procedure TCustomGridViewControl.DoInputAdded;
begin
  if Assigned(FOnInputAdded) then FOnInputAdded(Self);
end;

procedure TCustomGridViewControl.DoMeasuringRowHeight(Index: Integer;
  var RowHeight: Integer);
begin
  if Assigned(FOnMeasuringRowHeight) then FOnMeasuringRowHeight(Self, Index, RowHeight);
end;

procedure TCustomGridViewControl.DoApplyCell(ACol, ARow: Integer;
  var Value: WideString);
begin
  if Assigned(FOnApplyCell) then FOnApplyCell(Self, ACol, ARow, Value);
end;

procedure TCustomGridViewControl.DoAfterEdit(ACol, ARow: Integer;
  Value: WideString);
begin
  if Assigned(FOnAfterEdit) then FOnAfterEdit(Self, ACol, ARow, Value);
end;

procedure TCustomGridViewControl.DoBeforeEdit(ACol, ARow: Integer;
  var Accept: Boolean);
begin
  if Assigned(FOnBeforeEdit) then FOnBeforeEdit(Self, ACol, ARow, Accept);
end;

procedure TCustomGridViewControl.DoCellClick(ACol, ARow: Integer);
begin
  if Assigned(FOnCellClick) then FOnCellClick(Self, ACol, ARow);
end;

procedure TCustomGridViewControl.DrawCell(ACol, ARow: Integer);
var
  DrawRect, UpdRect: TRect;
  CellColor, GridColor: TColor;
  CellState: TCellState;
  DefaultDraw: Boolean;
begin
  if not Columns[ACol].Visible then Exit;
  CellState := [];
  GridColor := FGridLinesColor;
  DefaultDraw := True;

  DrawRect := GetCellRect(Columns[ACol].Index, ARow);
  GetClipBox(Canvas.Handle, UpdRect);

  if (DrawRect.Right < UpdRect.Left) or (DrawRect.Left > UpdRect.Right)
		or (DrawRect.Bottom < UpdRect.Top) or (DrawRect.Top > UpdRect.Bottom) then Exit;

  Canvas.Font.Assign(Columns[ACol].Font);
  CellColor := GetActualCellColor(ACol, ARow);
  if IsCellHighlighted(ACol, ARow) then
  begin
    Include(CellState, csSelected);
    Columns[ACol].Display.Highlighted := True;
    if aoBoldTextSelection in AppearanceOptions then Include(CellState, csBoldTextSelection);
  end else Columns[ACol].Display.Highlighted := False;
  if (Focused) and (not(aoHideFocus in AppearanceOptions)) then Include(CellState, csFocused);

  DoCellColoring(ACol, ARow, CellColor, GridColor, CellState); { event }

  if (aoIndicateSortedColumn in AppearanceOptions)
  	and (Columns[ACol].Sorted) and (not (csSelected in CellState))
    	then CellColor := TGraphicsProvider.BlendColor(clBlack, CellColor, 10);

  SetClipCellRect(DrawRect);

  if (goGrid in Options) and (GridStyle = gsReport)
  	then DrawGrid(ACol, ARow, DrawRect, GridColor);

  DoDrawCellBackground(ACol, ARow, DrawRect, CellState, DefaultDraw);

  with Columns[ACol].Display do
  begin
    Handle := Handle;
    Canvas := Self.Canvas;
    BiDiMode := Self.BiDiMode;
    ClientRect := GetCellRect(ACol, ARow);
    HighlightedTextColor := Self.HighlightedTextColor;
    if DefaultDraw then PaintBackground(CellColor, not((gtEdit in GridState) and (FEditingCell.X = ACol) and (FEditingCell.Y = ARow)));
    Selected := (ACol = SelectedColumn) and (ARow = SelectedRow);
    { call virtual method for drawing data }
    if (Columns[ACol].DrawingOptions = doNormal)
    	or (Columns[ACol].DrawingOptions = doCustom) then
    begin
      if DrawCellData(ACol, ARow, CellState) then Paint;
    end;
  end;
  if Columns[ACol].DrawingOptions <> doNormal then DoCustomDrawCell(Columns[ACol].Index, ARow, DrawRect, CellState); { Event method }
  if (not(goSelectFullRow in Options)) and (SelectedColumn = ACol) and (SelectedRow = ARow) then DrawFocusCell;
  TGraphicsProvider.SetClipingRect(Canvas, ClientRect);

end;

function TCustomGridViewControl.DrawCellData(ACol, ARow: Integer;
  CellState: TCellState): Boolean;
begin
  Result := False;
  with Canvas do
  begin
    Font.Assign(Columns[ACol].Font);
    Font.Color := GetActualCellFontColor(ACol, ARow);
    ApplyAdditionalFormating(ACol, ARow, CellState);
    if csBoldTextSelection in CellState then Font.Style := Font.Style + [fsBold];
  end;
end;

procedure TCustomGridViewControl.DrawGrid(ACol, ARow: Integer;
	ARect: TRect; LineColor: TColor);
begin
  with Canvas do
  begin
    if (ARow = RowCount - 1) and (GridLinesStyle = lsFramed)
    	then Pen.Color := clBlack else Pen.Color := LineColor;
    PolyLine([Point(ARect.Left, ARect.Bottom), Point(ARect.Right + 1, ARect.Bottom)]);
    if not (GridLinesStyle = lsHorizontalOnly) then
    begin
	    if (Columns[ACol].Location = clRightSide) and (ARow < RowCount)
	      and (GridLinesStyle = lsFramed) then Pen.Color := clBlack else Pen.Color := LineColor;
      PolyLine([Point(ARect.Right, ARect.Top), Point(ARect.Right, ARect.Bottom)]);
    end;
  end;
end;

procedure TCustomGridViewControl.SetClipCellRect(ARect: TRect);
var
	cr: TRect;
begin
	with ARect do
  begin
    cr := Rect(Left, Top, Right + GetGridSpace, Bottom + GetGridSpace);
    if cr.Bottom > GetBodyRect.Bottom then cr.Bottom := GetBodyRect.Bottom;
    TGraphicsProvider.SetClipingRect(Canvas, cr);
  end;
end;

procedure TCustomGridViewControl.RefreshArea(Area: TGridArea);
var
  ARect: TRect;
  function GridAreaVisible: Boolean;
  begin
    case Area of
    	gaBody: Result := True;
    	gaFooter: Result := goFooter in Options;
    	gaHeader: Result := goHeader in Options;
    	gaIndicator: Result := goIndicator in Options;
    	gaInput: Result := goInput in Options;
      else Result := False;
    end;
  end;
begin
  case Area of
    gaBody: ARect := GetBodyRect;
    gaFooter: ARect := GetFooterRect;
    gaHeader: ARect := GetHeaderRect;
    gaIndicator: ARect := GetIndicatorRect;
    gaInput: ARect := GetInputRect;
  end;
  if GridAreaVisible then RedrawWindow(Handle, @ARect, 0, RDW_INVALIDATE);
end;

procedure TCustomGridViewControl.RefreshCell(ACol, ARow: Integer);
var
	ARect: TRect;
begin
  ARect := GetCellRect(ACol, ARow);
  ARect.Right := ARect.Right + GetGridSpace;
  ARect.Bottom := ARect.Bottom + GetGridSpace;
  RedrawWindow(Handle, @ARect, 0, RDW_INVALIDATE);
end;

procedure TCustomGridViewControl.RefreshColumn(Column: TCustomColumn;
  Area: TGridArea);
var
	ARect: TRect;
begin
  case Area of
    gaBody: ARect := GetBodyRect;
    gaFooter: ARect := GetFooterRect;
    gaHeader: ARect := GetHeaderRect;
    gaIndicator: ARect := GetIndicatorRect;
    gaInput: ARect := GetInputRect
    else ARect := ClientRect;
  end;
  ARect.Left := Column.Left - HorzScrollBar.Position;
  ARect.Right := ARect.Left + Column.Width;
  RedrawWindow(Handle, @ARect, 0, RDW_INVALIDATE);
end;

procedure TCustomGridViewControl.UpdateHorzScrollBar;
begin
	case GridStyle of
 	  gsReport: begin
                HorzScrollBar.Max := GetHorzMax;
 	              HorzScrollBar.PageSize := 1;
                HorzScrollBar.Visible := HorzScrollBar.Max > 0;
                HorzScrollBar.LargeChange := Round(ClientWidth * 0.05);
              end;
    else HorzScrollBar.Visible := False;
  end;
end;

procedure TCustomGridViewControl.RefreshCellEditor(FullUpdate: Boolean = True);
var
  r: TRect;
begin
	{ Editor Bounds }
  if gtEdit in GridState then
	begin
	  if (FEditingCell.X >= 0) and (FEditingCell.Y >= 0) then
		begin
	    r := GetCellRect(FEditingCell.X, FEditingCell.Y, gaBody);
		  if r.Top < GetBodyRect.Top then
			begin
		    InplaceEditor.Visible := False;
			  Exit;
			end;
		end;
	end else
	begin
	  if gtInput in GridState then r := GetCellRect(FInputingColumn, 0, gaInput) else Exit;
	end;

  InflateRect(r, -1, -1);

//  if r.Right > ClientWidth then r.Right := ClientWidth;
  if r.Left < 0 then r.Left := 0;

//  if r.Right > GetBodyRect.Right then r.Right := GetBodyRect.Right;
  if r.Left < GetBodyRect.Left then r.Right := GetBodyRect.Left;

  with InplaceEditor do
  begin
		SetWindowPos(Handle, HWND_TOP, r.Left, r.Top,
    	r.Right - r.Left, r.Bottom - r.Top,
	    SWP_SHOWWINDOW or SWP_NOREDRAW);
    Windows.SetFocus(Self.InplaceEditor.Handle);
  end;
end;

procedure TCustomGridViewControl.RefreshFromColumn(
  FromColumn: TCustomColumn);
var
  r: TRect;
begin
  r := Rect(FromColumn.Left, 0, ClientWidth, ClientHeight);
  InvalidateRect(Handle, @r, False);
end;

procedure TCustomGridViewControl.RefreshIndicator(Index: Integer);
var
  r: TRect;
begin
  r := GetRowRect(Index);
  r.Right := sizIndicator;
  InvalidateRect(Handle, @r, False);
end;

procedure TCustomGridViewControl.RefreshRow(Index: Integer; BorderOnly: Boolean);
var
  r: TRect;
begin
  if (RowCount = 0) or (Index > RowCount) then Exit;
	r := GetRowRect(Index);
  r := Rect(0, r.Top, GetBodyRect.Right, r.Bottom);
  InvalidateRect(Handle, @r, False);
  if BorderOnly then
  begin
    InflateRect(r, -1, -1);
    ValidateRect(Handle, @r);
  end;
end;

procedure TCustomGridViewControl.UpdateVertScrollBar;
begin
  case FGridStyle of
    gsReport: begin
//                if GetRowCount > 0 then VertScrollOffset := GetRowHeight(VertScrollBar.Position) + GetGridSpace;
                VertScrollBar.SetValues(VertScrollBar.Position, 0, GetVertMax, 1, GetVertMax > 0, (not HideScrollBar) or (GetVertMax > 0));
              end;
    gsSlides:	begin
					      VertScrollBar.Max := RowCount - (ClientHeight div (SlideSize + GetGridSpace));
					      VertScrollBar.Visible := True;
					      VertScrollBar.Enabled := VertScrollBar.Max <> 0;
              end;
  end;
end;

procedure TCustomGridViewControl.SetGridState(const Value: TGridState);
begin
  FGridState := Value;
end;

procedure TCustomGridViewControl.AddRowFromInput;
var
  i: Integer;
  Accept: Boolean;
  NewText: WideString;
begin
  Accept := True;
  DoInputAccept(Accept); { event }
  if Accept then
  begin
    AddRow;
    for i := 0 to Columns.Count - 1 do
    begin
      NewText := Columns[i].InputValue;
      if NewText = '' then NewText := Columns[i].DefaultValue;
      if NewText <> '' then Cells[i, RowCount - 1] := NewText;
      Columns[i].InputValue := Columns[i].DefaultValue;
    end;
    DoInputAdded; { event }
  end;
end;

function TCustomGridViewControl.ApplyEditing: Boolean;
var
	Accept: Boolean;
begin
  Result := True;
  if (gtEdit in GridState) then
	begin
	  Accept := True;
    if InplaceEditor.AsString = Cells[FEditingCell.X, FEditingCell.Y] then
		begin
	    Result := False;
      Exit;
		end;
    DoEditAccept(FEditingCell.X, FEditingCell.Y, InplaceEditor.AsString, Accept);
    { first we need to check that cell still exist }
    if (RowCount = 0) or (FEditingCell.Y > RowCount) then
		begin
	    Result := False;
      Exit;
		end;
		if (Accept) then
    begin
      Cells[FEditingCell.X, FEditingCell.Y] := InplaceEditor.AsString;
      DoAfterEdit(FEditingCell.X, FEditingCell.Y, InplaceEditor.AsString);
    end else Result := False;
  end;
  if (gtInput in GridState)	then
  begin
    Columns[FInputingColumn].InputValue := InplaceEditor.AsString;
    Columns[FInputingColumn].Input := False;
  end;
end;

procedure TCustomGridViewControl.BeginUpdate;
begin
  Inc(FUpdateCount);
end;

procedure TCustomGridViewControl.DeleteRow(Index: Integer);
begin
  EndEditing;
  UpdateVertScrollBar;
end;

procedure TCustomGridViewControl.EndUpdate;
begin
  Dec(FUpdateCount);
  if FUpdateCount = 0 then
  begin
    RefreshArea(gaBody);
    UpdateVertScrollBar;
  end;
end;

procedure TCustomGridViewControl.FitToLargest(Column: TCustomColumn);
var
  i, w, b: Integer;
begin
  b := 0;
  for i := 0 to RowCount - 1 do
  begin
    w := Canvas.TextWidth(Column.GetDisplayText(Cells[Column.Index, i]));
    if w > b then b := w;
  end;
  if Column.Width <> b + 6 then Column.Width := b + 6;
end;

function TCustomGridViewControl.Focused: Boolean;
begin
  Result := (inherited Focused) or ((Assigned(InplaceEditor))
  	and (InplaceEditor.Focused));
end;

procedure TCustomGridViewControl.EndEditing;
begin
	if (Assigned(InplaceEditor)) then
	begin
    ShowWindow(InplaceEditor.Handle, SW_HIDE);
//  SetWindowPos(InplaceEditor.Handle, 0, 0, 0, 0, 0, SWP_HIDEWINDOW or SWP_NOREDRAW);
    if gtEdit in GridState then RefreshCell(FEditingCell.X, FEditingCell.Y);
    if gtInput in GridState then RefreshColumn(Columns[FInputingColumn], gaInput);
    TGraphicsProvider.SetClipingRect(Canvas, ClientRect);
	end;
	GridState := GridState - [gtEdit, gtInput];
  FEditingCell := Point(-1, -1);
  if FInputingColumn <> -1 then
  begin
    Columns[FInputingColumn].Input := False;
    FInputingColumn := -1;
  end;
  InplaceEditor := nil; { important }
end;

procedure TCustomGridViewControl.EditCell(ACol, ARow: Integer;
  AText: WideString);
var
	ContinueEditing: Boolean;
begin
  if (ACol = FEditingCell.X) and (ARow = FEditingCell.Y)
    or (not Columns[ACol].IsEditable) then Exit;

  if (ARow >= RowCount) or (ARow < 0) or (ACol >= Columns.Count) or (ACol < 0) then Exit;

  ContinueEditing := True;
  DoBeforeEdit(ACol, ARow, ContinueEditing);
  if not ContinueEditing then Exit;

  ApplyEditing;
  EndEditing;

  InplaceEditor := Columns[ACol].Editor;

  GridState := GridState + [gtEdit];
  with InplaceEditor do
  begin
    BorderStyle := bsNone;
    Parent := Self;
    Alignment := Columns[ACol].Alignment;
    Margin := -1;
    VerticalAlignment := Columns[ACol].VerticalAlignment;
    BiDiMode := Self.BiDiMode;
    OnChange := DoCellEditorChange;
    OnExit := DoCellEditorExit;
    OnEnter := DoCellEditorEnter;
    OnKeyDown := DoCellEditorKeyDown;
    Color := GetCellColor(ACol, ARow);
    Columns[ACol].BeginEditing;
    Font.Color := Columns[ACol].Font.Color;
  end;
  FEditingCell := Point(ACol, ARow);
  if AText <> '' then InplaceEditor.AsString := AText else InplaceEditor.AsString := Cells[ACol, ARow];
  RefreshCellEditor(False);
  InplaceEditor.BeginEditing;
  if coEditorAutoSelect in Columns[ACol].Options then InplaceEditor.SelectAll;
end;

procedure TCustomGridViewControl.InputColumn(Column: TCustomColumn;
  Value: WideString);
begin
  InputSelected := True;
  SelectedColumn := Column.Index;
  if (gtEdit in GridState) or (gtInput in GridState) then
  begin
    ApplyEditing;
    EndEditing;
  end;

  if (not(coCanInput in Column.Options)) or (not Assigned(Column.Editor)) then Exit;
  InplaceEditor := Column.Editor;
  GridState := GridState + [gtInput];
  with InplaceEditor do
  begin
    Parent := Self;
    Column.BeginEditing;
    Alignment := Column.Alignment;
    Margin := 0;
    BorderStyle := bsNone;
    Color := Column.Color;
    VerticalAlignment := Column.VerticalAlignment;
    OnChange := DoCellEditorChange;
    OnKeyDown := DoCellEditorKeyDown;
    OnEnter := DoCellEditorEnter;
    OnExit := DoCellEditorExit;
    Font.Color := Column.Font.Color;
  end;
  { event }
  FInputingColumn := Column.Index;
  Column.Input := True;

  if Value <> '' then InplaceEditor.AsString := Value else InplaceEditor.AsString := Column.InputValue;
  FEditingCell := Point(-1, -1);
  RefreshCellEditor(False);
  InplaceEditor.BeginEditing;
  if coEditorAutoSelect in Column.Options then InplaceEditor.SelectAll;
end;

procedure TCustomGridViewControl.InsertRow(Pos: Integer);
begin
  EndEditing;
  UpdateVertScrollBar;
end;

function TCustomGridViewControl.IsCellHighlighted(ACol, ARow: Integer): Boolean;
begin
  Result := False;
  if (InputSelected) then Exit;
  if (coDontHighlight in Columns[ACol].Options) then Exit;
  if (not Focused) and (aoHideSelection in AppearanceOptions) then Exit;
  if goSelectFullRow in Options then
  begin
    if Selected[ARow] then
      if (SelectedColumn = ACol) and (SelectedRow = ARow) then
      begin
      	Result := not((aoIndicateSelectedCell in AppearanceOptions) or
        	((ACol = FEditingCell.X) and (ARow = FEditingCell.Y)))
      end else Result := True;
  end else
  begin
    Result := ((SelectedColumn = ACol) and (SelectedRow = ARow))
     	and (not ((ACol = FEditingCell.X) and (ARow = FEditingCell.Y)));
  end;
end;

procedure TCustomGridViewControl.LoadFromIni(const FileName: WideString);
var
  IniFile: TIniFile;
  i: Integer;
begin
  IniFile := TIniFile.Create(FileName);
  for i := 0 to Columns.Count - 1 do
  begin
    if IniFile.ReadString('Columns Sort Kind', 'Column' + IntToStr(i), 'Ascendig') = 'Ascending'
	    then Columns[i].SortKind := skAscending else Columns[i].SortKind := skDescending;
    Columns[i].Visible := IniFile.ReadBool('Visible Columns', 'Column' + IntToStr(i), True);
    Columns[i].Sorted := IniFile.ReadBool('Sorted', 'Column' + IntToStr(i), False);
    Columns[i].Position := IniFile.ReadInteger('Positions', 'Column' + IntToStr(i), i);
    Columns[i].Width := IniFile.ReadInteger('Columns Sizes', 'Column' + IntToStr(i), 80);
  end;
end;

{
  July 15. 2004. LoadFromTextFile
  added: unicode support
}

procedure TCustomGridViewControl.LoadFromTextFile(const FileName: WideString;
	Separator: WideChar = ',');
var
  b: Byte;
  w: Word;
  fw: File of WideChar;
  f: File of Byte;
  fa: File of Char;
  QChar, wc: WideChar;
  Ch: Char;
  QNo: Integer;
  Value: WideString;
  UnicodeFile, UnicodeBigEndian, AddValue, NewRow, EofF: Boolean;
  ColumnIndex, RowIndex: Integer;
begin
  QChar := '"';
  ClearRows;
  ColumnIndex := -1;
  RowIndex := -1;
  UnicodeFile := False;
  UnicodeBigEndian := False;

  { check file encoding }
  AssignFile(f, FileName);
  FileMode := 0;
  Reset(F);
  if FileSize(F) >= 2 then
  begin
    Read(f, b); { read first byte }
    if b = 255 then
    begin
      Read(f, b);
      if b = 254 then UnicodeFile := True;
    end
    else if b = 254 then
    begin
      Read(f, b);
      if b = 255 then
      begin
        UnicodeBigEndian := True;
        UnicodeFile := True;
      end;
    end;
  end;
  Close(F);

  { open file for reading }
  if UnicodeFile then
  begin
    AssignFile(fw, Filename);
    FileMode := 0;
    Reset(fw);
    { ignore first widechar }
    Read(fw,wc);
    EofF := Eof(fw);
  end else
  begin
    AssignFile(fa, Filename);
    FileMode := 0;
    Reset(fa);
    EofF := Eof(fa);
  end;

  AddValue := False;
  NewRow := True;
  QNo := 0;
  while not EofF do
  begin
    if UnicodeFile then
    begin
      Read(fw, wc);
      if UnicodeBigEndian then
      begin
        w := Ord(wc);
        wc := Widechar(((w and $255) shl 8) + (w  shr 8)); { rotate bytes }
      end;
      EofF := Eof(fw);
    end else
    begin
      Read(fa, ch);
      wc := WideChar(ch);
      EofF := Eof(fa);
    end;
    if wc = Separator then
    begin
      if (QNo mod 2 = 0) then AddValue := True else Value := Value + wc;
    end
    else if wc = QChar then
    begin
      Inc(QNo);
      if (QNo mod 2 = 1) and ((Value <> '') or (QNo = 3)) then Value := Value + QChar;
    end
    else if wc = #13 then
    begin
    end
    else if wc = #10 then AddValue := True else Value := Value + wc;

    if AddValue then
    begin
      QNo := 0;
      AddValue := False;
      if NewRow then
      begin
        NewRow := False;
        AddRow;
        Inc(RowIndex);
        ColumnIndex := -1;
      end;
      Inc(ColumnIndex);
      Cells[ColumnIndex, RowIndex] := Value;
      Value := '';
      if wc = #10 then NewRow := true;
    end;
  end; { while }

  if Value <> '' then
  begin
    Inc(ColumnIndex);
    Cells[ColumnIndex,RowIndex] := Value;
  end;
  if UnicodeFile then Close(fw) else Close(fa);
end;

procedure TCustomGridViewControl.MoveRow(FromPos, ToPos: Integer);
begin
  Invalidate;
  EndEditing;
end;

procedure TCustomGridViewControl.MoveSelectionLeft;
var
  p, i: Integer;
begin
  p := Columns[SelectedColumn].Position;
  if p > 0 then
    for i := p - 1 downto 0 do
      if Columns.PositionItem[i].Visible then
      begin
        SelectCell(Columns.PositionItem[i].Index, SelectedRow);
        Exit;
      end;
end;

procedure TCustomGridViewControl.MoveSelectionRight;
var
  p, i: Integer;
begin
  p := Columns[SelectedColumn].Position;
  if p < Columns.Count - 1 then
    for i := p + 1 to Columns.Count - 1 do
      if Columns.PositionItem[i].Visible then
      begin
        SelectCell(Columns.PositionItem[i].Index, SelectedRow);
        Exit;
      end;
end;

procedure TCustomGridViewControl.SaveToIni(const FileName: WideString);
var
  IniFile: TIniFile;
  i: Integer;
begin
  IniFile := TIniFile.Create(FileName);
  IniFile.WriteInteger('Common', 'ColumnsCount', Columns.Count);
  for i := 0 to Columns.Count - 1 do
  begin
  	if Columns[i].SortKind = skAscending then IniFile.WriteString('Columns Sort Kind', 'Column' + IntToStr(i), 'Ascending')
	 		else IniFile.WriteString('Columns Sort Kind', 'Column' + IntToStr(i), 'Descending');
    IniFile.WriteBool('Visible Columns', 'Column' + IntToStr(i), Columns[i].Visible);
    IniFile.WriteBool('Sorted', 'Column' + IntToStr(i), Columns[i].Sorted);
    IniFile.WriteInteger('Positions', 'Column' + IntToStr(i), Columns[i].Position);
    IniFile.WriteInteger('Columns Sizes', 'Column' + IntToStr(i), Columns[i].Width);
  end;
  IniFile.UpdateFile;
end;

function TCustomGridViewControl.RowExist(Index: Integer): Boolean;
begin
  Result := (Index >= 0) and (RowCount > 0) and (Index < RowCount);
end;

procedure TCustomGridViewControl.SaveToHTML(const FileName: WideString);
var
	i, j: Integer;
  Html: TStringList;
  HtmlFile: TextFile;
  AlignStr: WideString;
begin
  Html := TStringList.Create;
  Html.Add('<html><body><table width="100%" cellspacing="0" cellpading="1" border="1" style="border-collapse: collapse; border: 1px solid #666666">');
  Html.Add('<tr>');
  for i := 0 to Columns.VisibleCount - 1 do
  	if Columns.PositionItem[i].Visible then
	  begin
		  Html.Add('<td bgcolor="#ffffff" width="' + IntToStr(Columns.PositionItem[i].Width) + '">');
		  Html.Add('<font color="#000000" face="Verdana, Tahoma, Arial, Helvetica, sans-serif" style="font-size: 10px">');
			Html.Add('<b>');
  	  Html.Add(Columns.PositionItem[i].Header.Caption);
			Html.Add('</b>');
	  	Html.Add('</td>');
		  Html.Add('</font>');
	  end;
  Html.Add('</tr>');
  for j := 0 to RowCount - 1 do
  begin
	  Html.Add('<tr>');
    for i := 0 to Columns.VisibleCount - 1 do
	  	if Columns.PositionItem[i].Visible then
	    begin
	    	case Columns.PositionItem[i].Alignment of
  	      taLeftJustify: AlignStr := 'left';
    	    taCenter: AlignStr := 'center';
	        taRightJustify: AlignStr := 'right';
	      end;
	      Html.Add('<td bgcolor="#ffffff" align="' + AlignStr + '" width="' + IntToStr(Columns.PositionItem[i].Width) + '">');
  	    Html.Add('<font color="#000000" face="Verdana, Tahoma, Arial, Helvetica, sans-serif" style="font-size: 10px">');
        case Columns.PositionItem[i].ColumnType of
          ctAutoInc: Html.Add(IntToStr(j + 1));
          else Html.Add(Cells[Columns.PositionItem[i].Index, j]);
        end;
	      Html.Add('</td>');
  	    Html.Add('</font>');
	    end;
		  Html.Add('</tr>');
	  end;
  Html.Add('</tr>');
  Html.Add('</body></html>');
  try
	  AssignFile(HtmlFile, FileName);
    Rewrite(HtmlFile);
    Writeln(HtmlFile, Html.text);
  finally
    CloseFile(HtmlFile);
    Html.Free;
  end;
end;

{
  July 14. 2004. SaveToTextFile
  added: unicode support
  added: excel format save
}

procedure TCustomGridViewControl.SaveToTextFile(const FileName: WideString;
	Separator: WideChar = ','; EncodingKind: TEncodingKind = ekUnicode);
var
	i, j, z: Integer;
  f: TWideFile;
  q: WideString;
  wchr: WideChar;
  function GetValid(s: WideString): WideString;
	var
    i: Integer;
  begin
  	Result := '';
		for i := 1 to Length(s) do
      if s[i] = '"'	then
      begin
        if (i = 1) or (i = Length(s)) then Result := Result + '"' + s[i] else Result := Result + s[i] + '"';
      end else Result := Result + s[i];
    if (Pos(Separator, s) <> 0) or (Pos('"', s) <> 0) then Result := '"' + Result + '"';
  end;
begin
  AssignFile(f, FileName);
  Rewrite(f);
  case EncodingKind of
    ekUnicode: wchr := #65279;
  end;
  Write(f, wchr);        
  for i := 0 to RowCount - 1 do
		for j := 0 to Columns.Count - 1 do
	  begin
      q := GetValid(Cells[j, i]);
      for z := 1 to Length(q) do Write(f, q[z]);
	    if not(j = Columns.Count - 1) then Write(f, Separator);
      { add new row }
      if j = Columns.Count - 1 then
      begin
        wchr := #13;
	      Write(f, wchr);
        wchr := #10;
	      Write(f, wchr);
      end;
	  end;
  CloseFile(f);
end;

procedure TCustomGridViewControl.ScrollToColumn(AColumn: TCustomColumn);
var
  ColLeft, Space, Diff, PullBack: Integer;
begin
  ColLeft :=  AColumn.Left - HorzScrollBar.Position;
  Space := GetBodyRect.Right - GetBodyRect.Left;
  Diff := (Space - (ColLeft + AColumn.Width));
  if ColLeft = 0 then Exit;
  if ColLeft < 0 then
  begin
    HorzScrollBar.Position := AColumn.Left;
    Exit;
  end;
  PullBack := HorzScrollBar.Position - Diff;
  if ColLeft - PullBack < 0 then PullBack := 0;
  if ColLeft + AColumn.Width > Space then HorzScrollBar.Position := PullBack;
end;

procedure TCustomGridViewControl.ScrollToRow(Index: Integer);
begin
	if (Index >= VertScrollBar.Position + GetVisibleCount) or
  	(Index < VertScrollBar.Position) then VertScrollBar.Position := Index;
end;

procedure TCustomGridViewControl.SelectAll;
var
	i: Integer;
begin
  if (goMultiSelect in Options) and (goSelectFullRow in Options) then
  begin
  	for i := 0 to RowCount - 1 do Selected[i] := True;
    GridState := GridState + [gtMultiSelect]
  end;
end;

procedure TCustomGridViewControl.SelectCell(ACol, ARow: Integer;
	Shift: TShiftState = []);
var
  i: Integer;
  OldCol, OldRow: Integer;
begin
  if gtMultiSelect in GridState then
  begin
  	if not((ssShift in Shift) or (ssCtrl in Shift))     
      then NoSelection; { stop with multi select }
  end;
  OldCol := FSelectedColumn;
  OldRow := FSelectedRow;
  FSelectedColumn := ACol;
  FSelectedRow := ARow;
  if (OldCol <> ACol) or (OldRow <> ARow) then DoDeselectCell(OldCol, OldRow);
  if AutoScroll then ScrollToRow(ARow);
  if (InputSelected) then { input line }
  begin
    if (ACol <> OldCol) then
    begin
      RefreshColumn(Columns[ACol], gaInput);
      RefreshColumn(Columns[OldCol], gaInput);
    end;
    Exit;
  end;
  if GetRowCount = 0 then Exit;
  if goSelectFullRow in Options then
  begin
    if goMultiSelect in Options then
    begin
      if ssCtrl in Shift then
      begin
        FFromSelected := ARow;
        FGridState := FGridState + [gtMultiSelect];
        Selected[ARow] := not Selected[ARow]; { first set selected then DoSelectEvent! }
        if OldRow <> ARow then
        begin
          RefreshRow(ARow);
          RefreshRow(OldRow);
        end;
        DoSelectCell(ACol, ARow);
        Exit;
      end;
      if ssShift in Shift then
      begin
        FGridState := FGridState + [gtMultiSelect];
        if FFromSelected < ARow then
        begin
          for i := 0 to FFromSelected - 1 do Selected[i] := False;
          for i := ARow + 1 to RowCount - 1 do Selected[i] := False;
          for i := FFromSelected to ARow do Selected[i] := True;
        end else
        begin
          for i := 0 to ARow - 1 do Selected[i] := False;
          for i := FFromSelected + 1 to RowCount - 1 do Selected[i] := False;
          for i := ARow to FFromSelected do Selected[i] := True;
        end;
        if OldRow <> ARow then
        begin
          RefreshRow(ARow);
          RefreshRow(OldRow);
        end;
        DoSelectCell(ACol, ARow);
        Exit;
      end;
    end;
    if OldRow <> ARow then
    begin
      if not(gtMultiSelect in GridState) then Selected[OldRow] := False
    end else
    begin
      if (aoIndicateSelectedCell in AppearanceOptions) and (OldCol <> ACol) then
      begin
        RefreshCell(OldCol, OldRow);
        RefreshCell(ACol, ARow);
      end;
    end;
    Selected[ARow] := True;
    FFromSelected := ARow;
    DoSelectCell(ACol, ARow);
  end else
  begin { single cell select }
    if (OldCol <> ACol) or (OldRow <> ARow) then
    begin
      RefreshCell(ACol, ARow);
      RefreshCell(OldCol, OldRow);
      if OldRow <> ARow then
      begin
        RefreshIndicator(ARow);
        RefreshIndicator(OldRow);
      end;
    end;
    DoSelectCell(ACol, ARow);
  end;
end;

procedure TCustomGridViewControl.SelectLastRow;
begin
  SelectedRow := RowCount - 1;
  ScrollToRow(SelectedRow);
end;

procedure TCustomGridViewControl.NoSelection;
var
	i: Integer;
begin
	for i := 0 to RowCount - 1 do Selected[i] := False;
  Exclude(FGridState, gtMultiSelect);
end;

procedure TCustomGridViewControl.PaintReport;
  procedure PaintReportParts;
  var
    col, pos: Integer;
    Column: TCustomColumn;
  begin
    col := 0;
    pos := GetBodyRect.Left - HorzScrollBar.Position;
    while (col < Columns.Count) and (pos < ClientWidth) do
    begin
      if Columns.PositionItem[col].Visible then
      begin
	      pos := pos + Columns.PositionItem[col].Width;
        if pos + Columns.PositionItem[col].Width >= 0 then
        begin
          FCurrentStyleDisplay.EnableThemes := EnableVisualStyles and IsThemed;
          FCurrentStyleDisplay.Canvas := Canvas;
          FCurrentStyleDisplay.Canvas.Font := Font;
          Column := Columns.PositionItem[col];
          if goHeader in Options then
          begin
            FCurrentStyleDisplay.DrawHeader(Column, Column.GetMemberRect(ckHeader));
          end;
          if goInput in Options then
          begin
            FCurrentStyleDisplay.DrawInput(Column, Column.GetMemberRect(ckInput), goGrid in Options, InputSelected, Focused);
          end;
          if goFooter in Options then
          begin
            FCurrentStyleDisplay.DrawFooter(Column, Column.GetMemberRect(ckFooter), goGrid in Options);
          end;
        end;
      end; { if visible }
	    Inc(col);
    end;
    if goInput in Options then
		begin
      FCurrentStyleDisplay.DrawAreaSplitter(Rect(GetFooterRect.Left - HorzScrollBar.Position, GetInputRect.Bottom - 6, GetInputRect.Right, GetInputRect.Bottom));
		end;
    if goFooter in Options then
		begin
      FCurrentStyleDisplay.DrawAreaSplitter(Rect(GetFooterRect.Left - HorzScrollBar.Position, GetFooterRect.Top, GetFooterRect.Right, GetFooterRect.Top + 4));
    end;
    if goIndicator in Options then
    begin
      if goInput in Options then FCurrentStyleDisplay.DrawCornerBox(Rect(0, GetInputRect.Top, sizIndicator, GetInputRect.Bottom));
      if goFooter in Options then FCurrentStyleDisplay.DrawCornerBox(Rect(0, GetFooterRect.Top, sizIndicator, GetFooterRect.Bottom));
      if goHeader in Options then FCurrentStyleDisplay.DrawCornerBox(Rect(0, 0, sizIndicator, HeaderSize));
    end;
  end;
begin
  PaintReportParts;
  PaintReportRows;
end;

procedure TCustomGridViewControl.PaintSlidesRows(ARect: TRect);
var
  i, col, DrawY: Integer;
  SlideRect, ClipingSlideRect: TRect;
begin
  with ARect, Canvas do
  begin
    DrawY := Top;
    for i := VertScrollBar.Position to GetRowCount - 1 do
    begin
      SlideRect := Rect(0, DrawY, ClientWidth, DrawY + SlideSize);
      ClipingSlideRect := SlideRect;
      ClipingSlideRect.Bottom := ClipingSlideRect.Bottom + GetGridSpace;
		  TGraphicsProvider.SetClipingRect(Canvas, ClipingSlideRect);

      Font.Color := Self.Font.Color;
      Brush.Color := Self.Color;

      FillRect(SlideRect);

      for col := 0 to Columns.Count - 1 do
        if Columns[col].Visible then DrawCell(col, i);

      if SelectedRow = i then
      begin
        Brush.Color := clHighlight;
        FrameRect(TCalcProvider.ResizeRect(SlideRect, 1, 1, -1, -1));
        FrameRect(TCalcProvider.ResizeRect(SlideRect, 2, 2, -2, -2));
      end;

      Inc(DrawY, SlideSize + GetGridSpace);
      if DrawY > Bottom then Break;
      Pen.Color := clBtnFace;
      if goGrid in Options then Polyline([Point(0, DrawY - 1), Point(ClientWidth, DrawY - 1)]);

    end;
    if DrawY < Bottom then
    begin
      Brush.Color := Color;
      FillRect(Rect(Left, DrawY, Right, Bottom));
    end;
  end;
end;

procedure TCustomGridViewControl.ReadState(Reader: TReader);
begin
  Columns.Clear; { occur when control is loaded from stream (dfm) }
  inherited ReadState(Reader);
end;

procedure TCustomGridViewControl.RecreateStyleDisplay;
begin
  case FHeaderStyle of
    hsAuto: FCurrentStyleDisplay := FDefaultStyleDisplay;
    hsFlatBorders: FCurrentStyleDisplay := FFlatStyleDisplay;
    hsOldStyle: FCurrentStyleDisplay := FOldStyleDisplay;
  end;
  FCurrentStyleDisplay.Canvas := Canvas;
  Invalidate;
  RedrawBorder;
end;

procedure TCustomGridViewControl.RedrawBorder;
const
  DataName: PWideChar = 'listview';
var
  Theme: THandle;
  DC: HDC;
  R, R1: TRect;
begin
  if (IsThemed) and (BorderStyle <> bsNone) and (EnableVisualStyles) then
	begin
    BorderWidth := 1;
	  Theme := OpenThemeData(Handle, DataName);
	  R := Rect(0, 0, Width, Height);
	  DC := GetWindowDC(Handle);
	  GetWindowRect(Handle, R);
	  OffsetRect(R, -R.Left, -R.Top);
	  R1 := R;
	  InflateRect(R1, -2, -2);
	  ExcludeClipRect(DC, r1.Left, r1.Top, r1.Right, r1.Bottom);
	  DrawThemeBackground(Theme, DC, 1, 0, R, @R);
	  CloseThemeData(Theme);
	  ReleaseDC(Handle, DC);
	end else BorderWidth := 0;
end;

procedure TCustomGridViewControl.RefreshRect(ARect: TRect);
begin
  RedrawWindow(Handle, @ARect, 0, RDW_INVALIDATE);
end;

procedure TCustomGridViewControl.RefreshSelectedCells;
var
	i: Integer;
begin
	if InputSelected then RefreshArea(gaInput);
	if (Columns.Count > 0) and (RowCount > 0) then
    case goSelectFullRow in Options of
      True: begin
              for i := VertScrollBar.Position to RowCount - 1 do
              begin
                if Selected[i] then RefreshRow(i);
                if i > VertScrollBar.Position + GetVisibleCount then Break;
              end;
            end;
      False: RefreshCell(SelectedColumn, SelectedRow);
    end;
end;

procedure TCustomGridViewControl.RefreshSlide(Index: Integer);
var
  t: Integer;
  r: TRect;
begin
  t := (Index - VertScrollBar.Position) * (SlideSize + GetGridSpace);
  r := Rect(0, t, ClientWidth, t + SlideSize);
  InvalidateRect(Handle, @r, False);
end;

procedure TCustomGridViewControl.RefreshVisibleRows(FromPos, ToPos: Integer);
var
  i, b: Integer;
  r: TRect;
begin
  { refresh only visible rows on screen }
  r := GetRowRect(FromPos);
  b := GetBodyRect.Bottom;
  for i := FromPos to ToPos - 1 do
  begin
    if r.Bottom < b then r.Bottom := r.Bottom + GetRowHeight(i) + GetGridSpace else Break;
  end;
  InvalidateRect(Handle, @r, False);
end;

procedure TCustomGridViewControl.ScrollRows(FromRow, ToRow: Integer);
var
  i, Delta: Integer;
  RepaintRect: TRect;
begin
  Delta := 0;
  if FromRow > ToRow then for i := ToRow to FromRow - 1 do Inc(Delta, GetRowHeight(i) + GetGridSpace);
  if FromRow < ToRow then for i := FromRow to ToRow - 1 do Dec(Delta, GetRowHeight(i) + GetGridSpace);
  RepaintRect := GetBodyRect;
  RepaintRect.Left := 0;
  ScrollWindowEx(Handle, 0, Delta, nil, @RepaintRect, 0, @RepaintRect, SW_INVALIDATE);
end;

procedure TCustomGridViewControl.DrawEmptyCell(ACol, ARow: Integer);
var
  ARect: TRect;
  CellColor, GridColor: TColor;
  CellState: TCellState;
begin
  CellColor := Color;
  if (aoIndicateSortedColumn in AppearanceOptions) and (Columns[ACol].Sorted)
   	then CellColor := TGraphicsProvider.BlendColor(clBlack, CellColor, 10);
  GridColor := FGridLinesColor;
  CellState := [];
  ARect := GetCellRect(ACol, ARow);
  SetClipCellRect(ARect);
  with Canvas do
  begin
    DoCellColoring(ACol, ARow, CellColor, GridColor, CellState); { event }
    Canvas.Brush.Color := CellColor;
    if goGrid in Options then DrawGrid(ACol, ARow, ARect, GridColor);
    FillRect(ARect);
  end;
  TGraphicsProvider.SetClipingRect(Canvas, ClientRect);
end;

procedure TCustomGridViewControl.DrawFocusCell;
var
	r: TRect;
begin
	if (SelectedColumn < 0) or (SelectedRow < 0)
	  or (SelectedColumn >= Columns.Count)
      or (SelectedRow >= RowCount)
        or (SelectedRow < VertScrollBar.Position) then Exit;

	case goSelectFullRow in Options of
    False: r := GetCellRect(SelectedColumn, SelectedRow);
    True:
      begin
		    r := GetRowRect(SelectedRow);         
        r.Left := GetBodyRect.Left;
        r.Right := (Columns.ClientWidth - HorzScrollBar.Position) + r.Left;
        r.Right := r.Right - GetGridSpace;
        r.Left := r.Left - HorzScrollBar.Position;
        if r.Left < GetBodyRect.Left then r.Left := GetBodyRect.Left;
        r.Bottom := r.Bottom - GetGridSpace;
      end;
  end;
  if (not InputSelected) and (RowCount > 0) and (Focused) and (TCalcProvider.IsRectInRect(r, GetBodyRect))
	  and (not InputSelected) and (not (aoHideFocus in AppearanceOptions))
			then TGraphicsProvider.DrawFocused(Canvas, r, aoAlphaBlendedSelection in AppearanceOptions);
end;

procedure TCustomGridViewControl.DrawRowIndicator(Index: Integer; Selected, Highlighted: Boolean);
var
  IndicatorRect: TRect;
  IndicatorTop, IndicatorHeight: Integer;
begin
  IndicatorTop := GetRowTop(Index);
  if Index < RowCount then IndicatorHeight := GetRowHeight(Index) else IndicatorHeight := RowSize;
  IndicatorRect := Rect(0, IndicatorTop, sizIndicator, IndicatorTop + IndicatorHeight + GetGridSpace);
  FCurrentStyleDisplay.DrawIndicator(IndicatorRect, Selected, Highlighted);
  FCurrentStyleDisplay.DrawIndicatorState(IndicatorRect, Selected, Highlighted);
end;

procedure TCustomGridViewControl.PaintReportRows;
var
  i, limit: Integer;
  done: Boolean;
  indent, currow: Integer;
  CurColumn: TCustomColumn;
  ARect: TRect;
begin
  ARect := GetBodyRect;
  if goIndicator in Options then ARect.Left := 0;
  TGraphicsProvider.SetClipingRect(Canvas, ARect);

  limit := GetBodyRect.Top;
  currow := VertScrollBar.Position;
  indent := HorzScrollBar.Position;
  done := False;

  while not done do { rows }
  begin
    for i := 0 to Columns.Count - 1 do { columns }
    begin
      CurColumn := Columns.PositionItem[i];
      if (CurColumn.Left - indent <= ClientWidth)
        and (CurColumn.Visible)
          and (CurColumn.Left + CurColumn.Width - indent >= 0) then
      begin
        
        if (currow < RowCount) then
        begin
          if (IntegralHeight) and (limit + GetRowHeight(currow) + GetGridSpace > GetBodyRect.Bottom)
            then DrawEmptyCell(CurColumn.Index, currow) else DrawCell(CurColumn.Index, currow);
        end else DrawEmptyCell(CurColumn.Index, currow);

      end;
    end; { for }
    if goIndicator in Options then
    begin
      DrawRowIndicator(currow, (currow = SelectedRow) and (RowCount > 0) and (not InputSelected), (RowCount > 0)
       	and (currow < RowCount) and (not InputSelected) and ((Selected[currow]) or (currow = SelectedRow)));
    end;
    if currow < RowCount                       
      then Inc(limit, GetRowHeight(currow) + GetGridSpace)
      else Inc(limit, RowSize + GetGridSpace); { empty cell }
    Inc(currow);
    if limit > GetBodyRect.Bottom then done := True;
  end; { while loop }
  if goSelectFullRow in Options then DrawFocusCell;
  TGraphicsProvider.SetClipingRect(Canvas, ClientRect);
end;

procedure TCustomGridViewControl.DoColumnChange(Sender: TObject;
  AColumn: TCustomColumn; ChangeKind: TColumnChangeKind);
begin
  if not HandleAllocated then Exit;
  if ChangeKind = ccInputChange then
  begin
    RefreshColumn(AColumn, gaInput);
    Exit;
  end;
  if (gtEdit in GridState) or (gtInput in GridState) then
  begin
		if (ChangeKind = ccVisible) or (ChangeKind = ccSorted)
     	or (ChangeKind = ccWidth) or (ChangeKind = ccPosition)
        then RefreshCellEditor(True);
  end;
  if ChangeKind = ccPosition then Invalidate;
  if ChangeKind = ccVisible then
  begin
    UpdateHorzScrollBar;
    Invalidate;
  end;
  if ChangeKind = ccUndefined then RefreshColumn(AColumn);
  if ChangeKind = ccUnsorted then RefreshColumn(AColumn, gaHeader);
  if ChangeKind = ccWidth then
  begin
    RefreshFromColumn(AColumn);
    DoColumnResize(AColumn.Index);
  end;

  if ((ChangeKind = ccSorted) or (ChangeKind = ccSortTypeChange))
    and (AColumn.Sorted) then
	begin
		SortColumn(AColumn, AColumn.SortKind = skAscending);
	  DoSortColumn(AColumn.Index, AColumn.SortKind = skAscending);
	end;
end;

procedure TCustomGridViewControl.DoColumnResize(ACol: Integer);
begin
  if Assigned(FOnColumnResize) then FOnColumnResize(Self, ACol);
end;

procedure TCustomGridViewControl.DoColumnsChange(Sender: TObject;
  ChangeOpearation: TColumnsOperation; Value1, Value2: Integer);
begin
  ColumnsChange(ChangeOpearation, Value1, Value2);
end;

procedure TCustomGridViewControl.DoColumnsRepaint(Sender: TObject;
  ChangeOpearation: TColumnsOperation; Value1, Value2: Integer);
begin
	case ChangeOpearation of
    opClear: 
    else RefreshCellEditor(True);
  end;
  Invalidate;
end;

function TCustomGridViewControl.IntegralHeight: Boolean;
begin
	Result := False;
end;

function TCustomGridViewControl.IsUpdating: Boolean;
begin
  Result := FUpdateCount > 0;
end;

procedure TCustomGridViewControl.Paint;
var
  CaptionRect: TRect;
  CaptionTop: Integer;
begin
  inherited;
  if gtColumnResizing in GridState then Exit;
  { 05/07/03: moving inplace editor
              causes Invalidate! }
  case GridStyle of
    gsReport:
    begin
      HorzScrollClipRect := Rect(GetBodyRect.Left, 0, ClientWidth, ClientHeight);
      VertScrollClipRect := Rect(0, GetBodyRect.Top, ClientWidth, GetBodyRect.Bottom);
      PaintReport;

      with Canvas do
      begin
        if Columns.ClientWidth - HorzScrollBar.Position < ClientWidth then
        begin
          Brush.Color := Color;
          if (IsThemed) and (HeaderStyle = hsAuto) then
          begin
            FCurrentStyleDisplay.DrawInactiveHeader(Rect(GetBodyRect.Right, 0, ClientWidth, GetHeaderRect.Bottom));
            FillRect(Rect(GetBodyRect.Right, GetInputRect.Top, ClientWidth, ClientHeight));
            FillRect(Rect(GetBodyRect.Right, GetBodyRect.Bottom, ClientWidth, ClientHeight));
          end else
          begin
	          FillRect(Rect(GetBodyRect.Right, 0, ClientWidth, ClientHeight));
          end;
        end;
        if RowCount = 0 then
        begin
        	CaptionTop := GetBodyRect.Top + 4;
          Font.Assign(Self.Font);
          CaptionRect := Rect(0, CaptionTop, ClientWidth, CaptionTop + TextHeight(Caption));
          TGraphicsProvider.DrawTextRect(Canvas, CaptionRect, taCenter, Caption);
        end;
      end;
      UpdateHorzScrollBar;
    end;
    gsSlides:
    begin
      HorzScrollClipRect := ClientRect;
      VertScrollClipRect := ClientRect;
      PaintSlidesRows(ClientRect);
    end;
  end;
  DoPostDraw;
end;

end.

