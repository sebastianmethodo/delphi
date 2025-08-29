{
  GridView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit CustomGridView;

interface

uses
  Types, StrUtils, Windows, ShellApi, Messages, Controls, Classes, SysUtils,
  Dialogs, Forms, Graphics, ExtCtrls, ImgList, ColumnDragBox, Columns,
  CustomGridViewControl, GridCommon, SharedCommon, Displays;

type
  TCustomGridView = class(TCustomGridViewControl)
  private
    FColumnDragBox: TColumnDragBox;
    FDownDragArrow: TDragArrow;
    FDragDropColumn: TCustomColumn;
    FLeftResizingGuide: Integer;
    FMouseDownColumn: TCustomColumn;
    FMouseDownPoint: TPoint;
    FOldHeight: Integer;
    FOldWidth: Integer;
    FRightResizingGuide: Integer;
    FSearchBuffer: WideString;
    FSearchTimer: TTimer;
    FSizeDelta: Integer;
    FSizeProgressColumn: TCustomColumn;
    FSizeReadyColumn: TCustomColumn;
    FUpDragArrow: TDragArrow;
		FWantReturns: Boolean;
    function GetColumnAtPos(Point: TPoint): TCustomColumn;
    function GetColumnDropRect: TRect;
		function GetRowAtPos(X, Y: Integer): Integer;
    function GetSearchColumn: TCustomColumn;
  protected
    FMouseOverCell: TPoint;
    FTextFitHintWindow: THintWindow;
    function DoMouseWheelDown(Shift: TShiftState; MousePos: TPoint): Boolean; override;
    function DoMouseWheelUp(Shift: TShiftState; MousePos: TPoint): Boolean; override;
    function GetBodyDownLimit: Integer;
    function GetChildOwner: TComponent; override;
    function GetFormulaValue(AColumn: TCustomColumn; Kind: TFormulaKind): Double;
    function GetGridArea(Point: TPoint): TGridArea;
    function IsSameCell(Cell1, Cell2: TPoint): Boolean;
    function UpdateColumnPlay(ACol, ARow: Integer; CellRect: TRect): Boolean; virtual;
    procedure CreateWnd; override;
    procedure SetColumnPlayAttributes(ColumnPlay: TColumnPlay); virtual; abstract;
    procedure DoColumnPlayChange(Sender: TObject); virtual;
    procedure DoDragBoxDrop(Sender: TObject; X, Y: Integer);
    procedure DoDragBoxMove(Sender: TObject; X, Y: Integer);
    procedure DoSearchTimer(Sender: TObject);
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key: Char); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure RegisterColumnsIntoDesigner; virtual;
    procedure SelectCells(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ShowCellTextFitHint(ACol, ARow: Integer);
    procedure CMDesignHitTest(var Message: TCMDesignHitTest); message CM_DESIGNHITTEST;
    procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure WMActivateApp(var Message: TWMActivateApp); message WM_ACTIVATEAPP;
    procedure WMGetDlgCode(var Message: TWMGetDlgCode); message WM_GETDLGCODE;
    procedure WMHScroll(var Message: TWMHScroll); message WM_HSCROLL;
    procedure WMKillFocus(var Message: TWMSetFocus); message WM_KILLFOCUS;
    procedure WMNCPaint(var Message: TMessage); message WM_NCPAINT;
    procedure WMSetCursor(var Msg: TWMSetCursor); message WM_SETCURSOR;
    procedure WMSetFocus(var Message: TWMSetFocus); message WM_SETFOCUS;
    procedure WMSize(var Message: TWMSize); message WM_SIZE;
    procedure WMVScroll(var Message: TWMVScroll); message WM_VSCROLL;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function GetCellAtPos(APoint: TPoint): TPoint;
    function SearchNext(ColumnIndex: Integer; Value: WideString): Boolean;
    property Canvas;
  published
    property Align;
    property Anchors;
    property AppearanceOptions;
    property AutoScroll;
    property BiDiMode;
		property BorderStyle;
    property Caption;
    property Columns;
    property Constraints;
    property Color;
    property Ctl3D;
    property DragCursor;
    property DragKind;
    property DragMode;
    property Enabled;
    property EnableVisualStyles;
    property Font;
    property GridStyle;
    property GridLinesColor;
    property GridLinesStyle;
    property HeaderSize;
    property HeaderStyle;
    property HideScrollBar;
    property HighlightedTextColor;
    property Hint;
    property InputSize;
    property Options;
    property RowSize;
    property ParentBiDiMode;
    property ParentColor;
    property ParentFont;
    property PopupMenu;
    property SelectionMoveDirection;
    property ShowHint;
    property SlideSize;
    property TabOrder;
    property TabStop;
    property Visible;
    property WantReturns: Boolean read FWantReturns write FWantReturns;

    property OnAfterEdit;
    property OnBeforeEdit;
		property OnCellClick;
    property OnCellColoring;
    property OnChange;
    property OnClick;
    property OnColumnResize;
    property OnCustomDrawCell;
    property OnDblClick;
    property OnDeselectCell;
    property OnDragDrop;
    property OnDragOver;
		property OnDrawCellBackground;
    property OnEdit;
    property OnEditAccept;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnFooterClick;
    property OnHeaderClick;
    property OnHorizontalScroll;
    property OnInputAccept;
    property OnInputAdded;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMeasuringRowHeight;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnMouseWheelDown;
    property OnMouseWheelUp;
    property OnPostDraw;
    property OnSelectCell;
    property OnSortColumn;
    property OnStartDrag;
    property OnVerticalScroll;
  end;

implementation

uses
  ColumnClasses, ScrollView, CellEditors, DateUtils;

var
  ColumnsRegistered: Boolean = False;

{ TCustomGridView }

constructor TCustomGridView.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  RegisterColumnsIntoDesigner;
  
  { note: Arrows need to be created
          before FColumnDragBox to
          get desired z order }
  FDownDragArrow := TDragArrow.Create(Self);
  FDownDragArrow.Parent := Self;
  FDownDragArrow.Visible := False;

  FTextFitHintWindow := THintWindow.Create(Self);

  FUpDragArrow := TDragArrow.Create(Self);
  FUpDragArrow.Parent := Self;
  FUpDragArrow.Visible := False;

  FColumnDragBox := TColumnDragBox.Create(Self);
  FColumnDragBox.Parent := Self;
  FColumnDragBox.OnDragBoxDrop := DoDragBoxDrop; { event handle }
  FColumnDragBox.OnDragBoxMove := DoDragBoxMove; { event handle }
  FColumnDragBox.Visible := False;

  FMouseDownCell := Point(-1, -1);
  FMouseDownColumn := nil;
  FMouseDownPoint := Point(-1, -1);
  ParentColor := False;
  Color := clWindow;

  FSearchBuffer := '';
  FSearchTimer := TTimer.Create(Self);
  FSearchTimer.Enabled := False;
  FSearchTimer.OnTimer := DoSearchTimer;
  FSearchTimer.Interval := 500;

  FDragDropColumn := nil;
  FOldHeight := 0;
  FOldWidth := 0;
  FSizeProgressColumn := nil;
  FSizeReadyColumn := nil;

  FWantReturns := False;

  ControlStyle := ControlStyle + [csDoubleClicks];

  Screen.Cursors[crColumnNoDragDrop] := LoadCursor(HInstance, 'COLUMNNODRAG');
  Screen.Cursors[crHorzSplit] := LoadCursor(HInstance, 'HORZSPLIT');
  Screen.Cursors[crIndicatorSelect] := LoadCursor(HInstance, 'INDICATORSELECT');
end;

destructor TCustomGridView.Destroy;
begin
  FColumnDragBox.Free;
  FDownDragArrow.Free;
  FUpDragArrow.Free;
  inherited;
end;

procedure TCustomGridView.CreateWnd;
begin
  inherited;
  FDownDragArrow.ArrowKind := akDown;
  FUpDragArrow.ArrowKind := akUp;
  HorzScrollBar.LargeChange := 10;
  HorzScrollBar.SmallChange := 5;
  VertScrollBar.LargeChange := 10;
end;

{ event handlers }

procedure TCustomGridView.DoColumnPlayChange(Sender: TObject);
begin

end;

procedure TCustomGridView.DoDragBoxDrop(Sender: TObject; X, Y: Integer);
var
  DropPoint: TPoint;
  DropRect: TRect;
  DestinationColumn: TCustomColumn;
begin
  Screen.Cursor := crDefault;
  DropPoint := ScreenToClient(Point(X, Y));
  DropRect := Rect(0, 0, GetHeaderRect.Right, HeaderSize * 2);
  if PtInRect(DropRect, DropPoint) then
  begin
    DestinationColumn := GetColumnAtPos(DropPoint);
    if DestinationColumn <> nil then Columns.ChangePosition(FMouseDownColumn.Position, DestinationColumn.Position);
  end else
  begin
    if goCanHideColumn in Options then FMouseDownColumn.Visible := False;
  end;
  RefreshColumn(FMouseDownColumn);
  FMouseDownColumn := nil;
  FMouseDownPoint := Point(-1, -1);
  FFocusedColumn := nil;
  FDragDropColumn := nil; { column with arrows }
  FDownDragArrow.Visible := False; { hide down red drag arrow }
  FUpDragArrow.Visible := False; { hide up red drag arrow }
  GridState := GridState - [gtColumnMoving];
end;

procedure TCustomGridView.DoDragBoxMove(Sender: TObject; X, Y: Integer);
var
  MovePoint, ArrowPoint: TPoint;
begin
  MovePoint := ScreenToClient(Point(X, Y));
  FDragDropColumn := GetColumnAtPos(MovePoint);
  if (PtInRect(GetColumnDropRect, MovePoint)) and (FDragDropColumn <> nil) then
  begin
    ArrowPoint := ClientToScreen(Point(FDragDropColumn.Left - HorzScrollBar.Position, 0));
    FDownDragArrow.SetBounds(ArrowPoint.X - 4, ArrowPoint.Y - 12,
      FDownDragArrow.Width, FDownDragArrow.Height);
    FDownDragArrow.Visible := True;
    FUpDragArrow.SetBounds(ArrowPoint.X - 4, ArrowPoint.Y + HeaderSize - 1,
      FUpDragArrow.Width, FUpDragArrow.Height);
    FUpDragArrow.Visible := True;
    Screen.Cursor := crDefault;
  end else
  begin
    FDownDragArrow.Visible := False;
    FUpDragArrow.Visible := False;
    Screen.Cursor := crColumnNoDragDrop;
  end;
end;

  { other protected methods }

function TCustomGridView.GetColumnAtPos(Point: TPoint): TCustomColumn;
var
  i, coltotal: Integer;
  CurColumn: TCustomColumn;
begin
  Result := nil;
  for i := 0 to Columns.Count - 1 do
  begin
    CurColumn := Columns.PositionItem[i];
    coltotal := (CurColumn.Left - HorzScrollBar.Position) + CurColumn.Width;
    if (Point.X >= CurColumn.Left - HorzScrollBar.Position)
      and (Point.X <= coltotal)
        and (CurColumn.Visible) then
    begin
      Result := Columns.PositionItem[i];
      Break;
    end;
  end;
end;

function TCustomGridView.GetRowAtPos(X, Y: Integer): Integer;
var
 	i, w: Integer;
begin
  w := GetBodyRect.Top;
  i := VertScrollBar.Position;
  Result := -1;
  if Y < w then Exit;
  while (i <= RowCount - 1) do
  begin
    Inc(w, GetRowHeight(i) + GetGridSpace);
  	if Y <= w then
    begin
      Result := i;
      Exit;
    end;
    Inc(i);
  end;
end;

function TCustomGridView.GetSearchColumn: TCustomColumn;
var
  i: Integer;
begin
  Result := nil;                              
	for i := 0 to Columns.Count - 1 do
		if coSearchColumn in Columns[i].Options then
    begin
      Result := Columns[i];
      Break;
    end;
end;

  { Protected }

function TCustomGridView.GetBodyDownLimit: Integer;
var
  i: Integer;
begin
  Result := GetBodyRect.Top;
  i := VertScrollBar.Position;
  while (Result <= GetBodyRect.Bottom) and (i < RowCount) do
  begin
    Inc(Result, GetRowHeight(i) + GetGridSpace);
    Inc(i);
  end;
end;

function TCustomGridView.GetChildOwner: TComponent;
begin
  Result := Columns;
end;

function TCustomGridView.GetFormulaValue(AColumn: TCustomColumn; Kind: TFormulaKind): Double;
var
  i: Integer;
begin
  Result := 0;
  if (Kind = fkMinimum) and (GetRowCount > 0) then Result := StrToFloat(GetCells(AColumn.Index, 0));
  for i := 0 to GetRowCount - 1 do
  begin
    if (Kind = fkAverage) or (Kind = fkSum) then Result := Result + StrToFloat(GetCells(AColumn.Index, i));
    if Kind = fkMaximum then if StrToFloat(GetCells(AColumn.Index, i)) > Result then Result := StrToFloat(GetCells(AColumn.Index, i));
    if Kind = fkMinimum then if StrToFloat(GetCells(AColumn.Index, i)) < Result then Result := StrToFloat(GetCells(AColumn.Index, i));
  end;
  if (Result <> 0) and (GetRowCount <> 0) and (Kind = fkAverage) then Result := Result / GetRowCount;
end;

function TCustomGridView.GetGridArea(Point: TPoint): TGridArea;
begin
  Result := gaNone;
  case GridStyle of
    gsReport:
    begin
      if (goHeader in Options) and (PtInRect(TCalcProvider.ResizeRect(GetHeaderRect, 0, 0, -1, -1), Point)) then Result := gaHeader else
      if (goInput in Options) and (PtInRect(TCalcProvider.ResizeRect(GetInputRect, 0, 0, -1, -1), Point)) then Result := gaInput else
      if (PtInRect(TCalcProvider.ResizeRect(GetBodyRect, 0, 0, -1, -1), Point)) then Result := gaBody else
      if (goFooter in Options) and (PtInRect(TCalcProvider.ResizeRect(GetFooterRect, 0, 0, -1, -1), Point)) then Result := gaFooter else
      if (goIndicator in Options) and (PtInRect(TCalcProvider.ResizeRect(GetIndicatorRect, 0, 0, -1, -1), Point)) then Result := gaIndicator else Result := gaNone;
    end;
    gsSlides: Result := gaBody;
  end;
end;

function TCustomGridView.IsSameCell(Cell1, Cell2: TPoint): Boolean;
begin
  Result := (Cell1.X = Cell2.X) and (Cell1.Y = Cell2.Y);
end;

procedure TCustomGridView.KeyDown(var Key: Word; Shift: TShiftState);
var
  Delta: Integer;
begin
	if RowCount = 0 then
  begin
    inherited;
    Exit;
  end;
  case Key of
    VK_LEFT: MoveSelectionLeft;
    VK_RIGHT: MoveSelectionRight;
    VK_UP:
      if (SelectedRow - 1 > -1) and (not InputSelected) then
      begin
        if SelectedRow < VertScrollBar.Position + 1 then VertScrollBar.Prior;
        SelectCell(SelectedColumn, SelectedRow - 1, Shift);
      end else if (SelectedRow = 0) and (goInput in Options) and (GridStyle = gsReport) then InputSelected := True;
    VK_DOWN:
      if SelectedRow + 1 < RowCount then
      begin
        if SelectedRow > VertScrollBar.Position + GetVisibleCount - 1 then VertScrollBar.Next;
        if GetCellRect(SelectedColumn, SelectedRow + 1).Bottom > GetBodyRect.Bottom then VertScrollBar.Next;
      	if InputSelected then
       	begin
	        InputSelected := False;
          SelectCell(SelectedColumn, 0);
        end else SelectCell(SelectedColumn, SelectedRow + 1, Shift);
      end;
    VK_HOME:
      begin
        VertScrollBar.Position := 0;
        SelectCell(SelectedColumn, 0, Shift);
      end;
    VK_END:
      begin
        VertScrollBar.Position := VertScrollBar.Max;
        SelectCell(SelectedColumn, RowCount - 1, Shift);
      end;
    VK_PRIOR:
      begin
        if SelectedRow > VertScrollBar.Position
          then SelectCell(SelectedColumn, VertScrollBar.Position, Shift)
        else
        begin
          Delta := SelectedRow - GetVisibleCount;
          if Delta < 0 then Delta := 0;
          SelectCell(SelectedColumn, Delta, Shift);
          VertScrollBar.Position := Delta;
        end;
      end;
    VK_NEXT:
      begin
        if GetRowCount < GetVisibleCount then
        begin
          SelectCell(SelectedColumn, GetRowCount - 1, Shift);
          Exit;
        end;
        if SelectedRow < VertScrollBar.Position + GetVisibleCount - 1
         then SelectCell(SelectedColumn, VertScrollBar.Position + GetVisibleCount - 1, Shift)
           else
        begin
           Delta := SelectedRow + GetVisibleCount;
           if Delta > GetRowCount - 1 then Delta := GetRowCount - 1;
           SelectCell(SelectedColumn, Delta, Shift);
           VertScrollBar.Position := VertScrollBar.Position + GetVisibleCount;
        end;
      end;
    end;
  inherited;
end;

procedure TCustomGridView.KeyPress(var Key: Char);
var
	StartEdit: Boolean;
begin
  inherited;
  if (Key = #27) then Exit;
  if (Key = #13) then
  begin
	  if (not WantReturns) then Key := #0 else
		begin
    	case SelectionMoveDirection of
        mdDown: SelectedRow := SelectedRow + 1;
        mdUp: SelectedRow := SelectedRow - 1;
        mdLeft: MoveSelectionLeft;
        mdRight: MoveSelectionRight;
      end;
		end;
    Exit;
  end;
  if Assigned(Columns[SelectedColumn].Play) then { TColumnPlay }
  begin
    if (coEditing in Columns[SelectedColumn].Options)
      and UpdateColumnPlay(SelectedColumn, SelectedRow, GetCellRect(SelectedColumn, SelectedRow))
      then Columns[SelectedColumn].Play.KeyPress(Key);
  end;
  StartEdit := Columns[SelectedColumn].IsKeyValid(Key);
	if StartEdit then
   	case InputSelected of
      True: InputColumn(Columns[SelectedColumn], Key);
      False: EditCell(SelectedColumn, SelectedRow, Key);
    end;
  if (not InputSelected) and (not (coEditing in Columns[SelectedColumn].Options)) then
    if (GetSearchColumn <> nil) and (RowCount > 0) then
		begin
      FSearchTimer.Enabled := False;
      FSearchTimer.Enabled := True;
      FSearchBuffer := FSearchBuffer + Key;
	    SearchNext(GetSearchColumn.Index, FSearchBuffer);
		end;
end;

procedure TCustomGridView.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  RealLeft: Integer;

  procedure ClickOnFooter;
  begin

  end;

  procedure ClickOnBody;
  var
    ClickCol, ClickRow: Integer;
    ClickBodyRect: TRect;
  begin
    if (gtEdit in GridState) or (gtInput in GridState) then
    begin
      ApplyEditing;
      if gtInput in GridState then AddRowFromInput;
      EndEditing;
    end;

    ClickBodyRect := TCalcProvider.ResizeRect(GetBodyRect, 0, 0, -1, 0);
//    ClickBodyRect.Bottom := GetBodyDownLimit;
//    if not PtInRect(ClickBodyRect, Point(X, Y)) then Exit;
    //RefreshSelectedCells;
    case GridStyle of
      gsReport: InputSelected := False;
    end;

    FMouseDownCell := GetCellAtPos(Point(X, Y));
    ClickCol := FMouseDownCell.X;
    ClickRow := FMouseDownCell.Y;
    if RowCount = 0 then Exit;
    if (ClickRow < 0) or (ClickRow >= RowCount) then ClickRow := SelectedRow;
    if (ClickCol < 0) or (ClickCol >= Columns.Count) then ClickCol := SelectedColumn;
    SelectCell(ClickCol, ClickRow, Shift);
  end;

  procedure ClickOnHeader;
  begin
    FMouseDownColumn := GetColumnAtPos(Point(X, Y));
    if coCanClick in FMouseDownColumn.Options then
    begin
      GridState := GridState + [gtColumnHeaderDown];
      FFocusedColumn := FMouseDownColumn;
      RefreshColumn(FFocusedColumn, gaHeader);
    end else FMouseDownColumn := nil;
  end;

  procedure ClickOnInput;
  begin

  end;

  procedure ClickOnIndicator;
  begin
    EndEditing;
    SelectCells(Button, Shift, X, Y);
  end;

begin
  if ssDouble in Shift then Exit;
  if not(csDesigning in ComponentState) then SetFocus;
	if Columns.Count = 0 then Exit;

  case Button of
    mbLeft, mbRight:
    begin
      if (Button = mbRight) and (gtMultiSelect in GridState) then Exit;
	  	FMouseDownPoint := Point(X, Y);
		  FSizeProgressColumn := GetSizeGripAtPos(Point(X, Y));
		  if Assigned(FSizeProgressColumn) then { resizing }
		  begin
		    with Canvas, FSizeProgressColumn do
		    begin
		      FSizeDelta := 0;
          RealLeft := Left - HorzScrollBar.Position;

          if Index = 0 then FLeftResizingGuide := RealLeft else FLeftResizingGuide := RealLeft - 1;
          FRightResizingGuide := RealLeft + Width - 1;

          Pen.Mode := pmNot;
          Polyline([Point(FLeftResizingGuide, 0), Point(FLeftResizingGuide, ClientHeight)]);
          Polyline([Point(FRightResizingGuide, 0), Point(FRightResizingGuide, ClientHeight)]);
          Pen.Mode := pmCopy;
		    end;
		    GridState := GridState + [gtColumnResizing];
	  	end else
		  begin
		    case GetGridArea(Point(X, Y)) of
		      gaBody: ClickOnBody;
		      gaHeader: ClickOnHeader;
		      gaInput: ClickOnInput;
	  	    gaFooter: ClickOnFooter;
          gaIndicator: ClickOnIndicator
          else  begin
                  ApplyEditing;
                  EndEditing;
                end;
		    end;
        if gtIndicatorMouseDown in GridState then ClickOnBody;
		  end; { else }
    end; { mbLeft, mbRight }
  end; { case }
  inherited;
end;

procedure TCustomGridView.MouseMove(Shift: TShiftState; X, Y: Integer);
var
  ScreenPoint: TPoint;
  FOldHoverColumn: TCustomColumn;

  procedure BodyMouseMove;
  begin
    FMouseOverCell := GetCellAtPos(Point(X, Y));
    if (FMouseOverCell.X < 0) or (FMouseOverCell.Y >= RowCount) or (FMouseOverCell.X >= Columns.Count) or (FMouseOverCell.Y < 0)
      then
    begin
      Self.Cursor := crDefault;
      Exit;
    end;
    if IsSameCell(EditingCell, FMouseOverCell) then
    begin
      FTextFitHintWindow.ReleaseHandle;
    end else
    begin
      ShowCellTextFitHint(FMouseOverCell.X, FMouseOverCell.Y);
      if Assigned(Columns[FMouseOverCell.X]) then Self.Cursor := Columns[FMouseOverCell.X].Cursor else Self.Cursor := crDefault;
    end;
  end;

  procedure HeaderMouseMove;
  begin
    if csDesigning in ComponentState then Exit;
    FSizeReadyColumn := GetSizeGripAtPos(Point(X, Y));
    if FSizeReadyColumn <> nil then Self.Cursor := crHorzSplit else Self.Cursor := crDefault;
    { Column Moving }
    if (not(goDissableColumnMoving in Options))
      and (Assigned(FMouseDownColumn)) then
    begin
      if (X < FMouseDownPoint.X - spAllowDragDistance)
        or (X > FMouseDownPoint.X + spAllowDragDistance)
          or (Y < FMouseDownPoint.Y - spAllowDragDistance)
            or (Y > FMouseDownPoint.Y + spAllowDragDistance)
              then
                with FMouseDownColumn do
                begin
                  GridState := GridState + [gtColumnMoving];
                  ScreenPoint := ClientToScreen(Point(Left, 0));
                  FColumnDragBox.Font.Assign(Self.Font);
                  FColumnDragBox.SetBounds(ScreenPoint.X, ScreenPoint.Y, Width, HeaderSize);
                  FColumnDragBox.Show(X, Y, FMouseDownColumn);
                end;
    end else
    begin
      if sdaHoverEnabled in CurrentStyleDisplay.StyleDisplayAttributes then
      begin
        FOldHoverColumn := FHoverColumn;
        FHoverColumn := GetColumnAtPos(Point(X, Y));
        if FOldHoverColumn <> FHoverColumn then
        begin
          RefreshColumn(FHoverColumn, gaHeader);
          if FOldHoverColumn <> nil then RefreshColumn(FOldHoverColumn, gaHeader);
        end;
      end;
    end;
  end;

  procedure ResetHeader;
  begin
    FSizeReadyColumn := nil;
    FOldHoverColumn := FHoverColumn;
    FHoverColumn := nil;
    if FOldHoverColumn <> nil then RefreshColumn(FOldHoverColumn, gaHeader);
  end;

begin
  inherited;
  FMouseOverCell := Point(-1, -1);
  if Columns.Count = 0 then Exit;
  if vsRolling in ViewState then Exit;

  if Assigned(FSizeProgressColumn) then
  begin
    with Canvas, FSizeProgressColumn do
    begin
      Pen.Mode := pmNot;
      Polyline([Point(FRightResizingGuide, 0), Point(FRightResizingGuide, ClientHeight)]);

      FSizeDelta := (X - (Left + Width)) + HorzScrollBar.Position;
      if Width + FSizeDelta < 8 then FSizeDelta := - (Width - 8);

      FRightResizingGuide := ((Left + Width + FSizeDelta) - 1) - HorzScrollBar.Position;
      Polyline([Point(FRightResizingGuide, 0), Point(FRightResizingGuide, ClientHeight)]);
      Pen.Mode := pmCopy;

      Exit;
    end;
  end;

  case GetGridArea(Point(X, Y)) of
    gaBody: BodyMouseMove;
    gaHeader: begin
                HeaderMouseMove;
                FTextFitHintWindow.ReleaseHandle;
                Exit;
              end;
    gaIndicator:  if goIndicator in Options then
                  begin
                    if (Y > GetBodyRect.Top) and (Y < GetBodyDownLimit) then
                    begin
                      Self.Cursor := crIndicatorSelect;
                      FTextFitHintWindow.ReleaseHandle;
                    end else Self.Cursor := crDefault;
                  end;
    else
    begin
      Self.Cursor := crDefault;
      FTextFitHintWindow.ReleaseHandle;
    end;
  end;
  ResetHeader;
end;

procedure TCustomGridView.MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  ACol, ARow: Integer;
  SameCell: Boolean;
  GridArea: TGridArea;
  FMouseUpCell: TPoint;

  procedure FooterMouseUp;
  var
    ClickCol: TCustomColumn;
  begin
    ClickCol := GetColumnAtPos(Point(X, Y));
    if Assigned(ClickCol) then DoFooterClick(ClickCol.Index);
  end;

  procedure HeaderMouseUp;
  var
    ClickColumn: TCustomColumn;
  begin
    ClickColumn := GetColumnAtPos(Point(X, Y));
    if coCanSort in ClickColumn.Options then
      if not ClickColumn.Sorted then ClickColumn.Sorted := True else
      begin
        if ClickColumn.SortKind = skDescending
        	then ClickColumn.SortKind := skAscending
            else ClickColumn.SortKind := skDescending;
      end;
  end;

  procedure BodyMouseUp;
  var
    XL, YL: Integer;
    AColumn: TCustomColumn;
    CellRect: TRect;
  begin
    if not(gtMultiSelect in GridState) then
    begin
      if SameCell then
      begin
        AColumn := Columns[ACol];
        if Assigned(AColumn.Play) and (coEditing in Columns[ACol].Options) then
        begin
          if (ARow >= 0) and (ARow < RowCount) then
          begin
            CellRect := GetCellRect(ACol, ARow);
            with CellRect do
            begin
              XL := X - Left;
              YL := Y - Top;
              if UpdateColumnPlay(ACol, ARow, CellRect) then Columns[FMouseUpCell.X].Play.MouseUp(Button, Shift, XL, YL);
            end;
          end;
        end else
        begin
          EditCell(ACol, ARow);
        end;
      end;
    end else
    begin

    end;
    
  end;

begin
  inherited;

  GridState := GridState - [gtColumnHeaderDown, gtIndicatorMouseDown];
  if gtColumnResizing in GridState then
  begin
    FSizeProgressColumn.Width := FSizeProgressColumn.Width + FSizeDelta;
    FSizeProgressColumn := nil;
    FSizeReadyColumn := nil;
    GridState := GridState - [gtColumnresizing];
    with Canvas do
    begin
      Pen.Mode := pmNot;
      Polyline([Point(FLeftResizingGuide, 0), Point(FLeftResizingGuide, ClientHeight)]);
      Polyline([Point(FRightResizingGuide, 0), Point(FRightResizingGuide, ClientHeight)]);
      Pen.Mode := pmCopy;
    end;
    Exit;
  end;

  if not(csDesigning in ComponentState) then
  begin
    with GetCellAtPos(Point(X, Y)) do
    begin
      ACol := X;
      ARow := Y;
    end;

	  { reset values }
    FMouseUpCell := GetCellAtPos(Point(X, Y));
    if (ACol >= 0) and (ARow >= 0) and (ARow < RowCount) then
    begin
      SameCell := IsSameCell(FMouseUpCell, FMouseDownCell);
      if SameCell then DoCellClick(FMouseUpCell.X, FMouseUpCell.Y);
    end;
    FMouseDownColumn := nil;
    FMouseDownPoint := Point(-1, -1);
  end;

  if Assigned(FFocusedColumn) then
  begin
    DoHeaderClick(FFocusedColumn.Index); { event }
    RefreshColumn(FFocusedColumn, gaHeader);
    FFocusedColumn := nil;
  end;
  GridArea := GetGridArea(Point(X, Y));
  if Button = mbLeft then
	  case GridArea of
	    gaHeader: HeaderMouseUp;
      gaBody: if not(csDesigning in ComponentState)
                then BodyMouseUp;
      gaInput: if not(csDesigning in ComponentState)
                then InputColumn(GetColumnAtPos(Point(X, Y)), '');
      gaFooter: FooterMouseUp;
	  end;
end;

procedure TCustomGridView.RegisterColumnsIntoDesigner;
begin
  if not ColumnsRegistered then
  begin
    RegisterClasses([TCustomColumn, TIncrementColumn]);
    ColumnsRegistered := False;
  end;
end;

procedure TCustomGridView.CMDesignHitTest(var Message: TCMDesignHitTest);
begin
  Message.Result := 0;
	if PtInRect(GetHeaderRect, Point(Message.XPos, Message.YPos))
  	or (gtColumnResizing in GridState)
	  	or (gtColumnHeaderDown in GridState)
			  then Message.Result := 1;
end;

procedure TCustomGridView.CMFontChanged(var Message: TMessage);
var
  i: Integer;
begin
  inherited;
  for i := 0 to Columns.Count - 1 do
    if Columns[i].ParentFont then Columns[i].ParentFont := True;
end;

procedure TCustomGridView.CMMouseLeave(var Message: TMessage);
var
	FOldHoverColumn: TCustomColumn;
begin
  inherited;
  FTextFitHintWindow.ReleaseHandle;
  FOldHoverColumn := FHoverColumn;
  FHoverColumn := nil;
  if FOldHoverColumn <> nil then RefreshColumn(FOldHoverColumn, gaHeader);
  Self.Cursor := crDefault;
end;

function TCustomGridView.UpdateColumnPlay(ACol, ARow: Integer; CellRect: TRect): Boolean;
begin
  Result := True;
  with Columns[ACol] do
  begin
    DoBeforeEdit(ACol, ARow, Result);
    if Result then
    begin
      Play.Col := ACol;
      Play.Row := ARow;
      SetColumnPlayAttributes(Play);
      Play.Column := Columns[ACol];
      Play.ClientRect := CellRect;
      Play.OnChange := DoColumnPlayChange;
    end;
  end;
end;

procedure TCustomGridView.WMActivateApp(var Message: TWMActivateApp);
begin
	inherited;
	if not Message.Active then
  begin
    { reset all stuff when ALT + TAB is pressed }
    FMouseDownColumn := nil;
    FMouseDownPoint := Point(-1, -1);
    FMouseDownCell := Point(-1, -1);
    FDragDropColumn := nil;
    FFocusedColumn := nil;
    FDownDragArrow.Visible := False;
    FUpDragArrow.Visible := False;
    FColumnDragBox.Visible := False;
    Self.Cursor := crDefault;
  end;
  RefreshSelectedCells;
end;

procedure TCustomGridView.WMGetDlgCode(var Message: TWMGetDlgCode);
begin
  Message.Result := DLGC_WANTARROWS;
end;

procedure TCustomGridView.WMHScroll(var Message: TWMHScroll);
begin
  if not(aoAlphaBlendedSelection in AppearanceOptions) then DrawFocusCell;
  EndEditing;
  inherited;
  if not(aoAlphaBlendedSelection in AppearanceOptions) then DrawFocusCell;
end;

procedure TCustomGridView.WMKillFocus(var Message: TWMSetFocus);
begin
	inherited;
  RefreshSelectedCells;
end;

procedure TCustomGridView.WMNCPaint(var Message: TMessage);
begin
	inherited;
  RedrawBorder;
end;

procedure TCustomGridView.WMSetCursor(var Msg: TWMSetCursor);
begin
	inherited;

end;

procedure TCustomGridView.WMSetFocus(var Message: TWMSetFocus);
begin
  inherited;
  RefreshSelectedCells;
end;

procedure TCustomGridView.WMSize(var Message: TWMSize);
var
	r: TRect;
begin
	{ note: we need to set vert scrollbar data
  				to properly calculate columns width }

  { vertical resize }
  if FOldHeight <> ClientHeight then 
  begin
		if goFooter in Options then
		begin
		  RefreshArea(gaFooter);
	    r := Rect(0, GetFooterRect.Top - (Height - FOldHeight), ClientWidth, GetFooterRect.Top);
	    InvalidateRect(Handle, @r, False);
		end;
    FOldHeight := ClientHeight;
    UpdateVertScrollBar;
  end;


  { horizontal resize }
	if FOldWidth <> ClientWidth then 
  begin
    Columns.ResizeColumns;
    if HorzScrollBar.Position > 0 then r := ClientRect
    else r := Rect(ClientWidth - (ClientWidth - FOldWidth), 0, ClientWidth, ClientHeight);
    InvalidateRect(Handle, @r, False);
    FOldWidth := ClientWidth;
  end;
  UpdateHorzScrollBar;

  if gtEdit in GridState then EndEditing;
end;

procedure TCustomGridView.WMVScroll(var Message: TWMVScroll);
begin
	if gtEdit in GridState then EndEditing;
  UpdateVertScrollBar;
	inherited;
end;

function TCustomGridView.GetColumnDropRect: TRect;
var
	r: Integer;
begin
	r := GetHeaderRect.Right;
  if r > ClientWidth then r := ClientWidth;
  Result := Rect(0, 0, r, GetBodyRect.Top);
end;

procedure TCustomGridView.SelectCells(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  p: TPoint;
begin
	p := GetCellAtPos(Point(X, Y));
  if (p.Y < 0) or (p.Y > RowCount) then Exit;
  if (p.X < 0) or (p.X > Columns.Count) then p.X := SelectedColumn;
  SelectCell(p.X, p.Y, Shift);
end;

procedure TCustomGridView.ShowCellTextFitHint(ACol, ARow: Integer);
var
	HintRect: TRect;
  p: TPoint;
begin
	if (coShowTextFitHint in Columns[ACol].Options)
    and (Canvas.TextWidth(Columns[ACol].GetDisplayText(Cells[ACol, ARow])) > Columns[ACol].Width - 5) then
	begin
    HintRect := GetCellRect(ACol, ARow);
    p := ClientToScreen(Point(HintRect.Left, HintRect.Top));
    FTextFitHintWindow.Color := clInfoBk;
    HintRect := FTextFitHintWindow.CalcHintRect(ClientWidth, Cells[ACol, ARow], nil);
    HintRect.Left := p.X;
    HintRect.Right := HintRect.Right + p.X;
    HintRect.Top := p.Y;
    HintRect.Bottom := HintRect.Bottom + p.Y;
    FTextFitHintWindow.ActivateHint(HintRect, Cells[ACol, ARow]);
	end else FTextFitHintWindow.ReleaseHandle;
end;

function TCustomGridView.DoMouseWheelDown(Shift: TShiftState; MousePos: TPoint): Boolean;
begin
  case gtEdit in GridState of
    False:
      begin
        inherited DoMouseWheelDown(Shift, MousePos);
        if ssCtrl in Shift then VertScrollBar.PageDown else VertScrollBar.Next;
        Result := True;
      end;
    else Result := False; { turn mouse wheel off in gtEdit GridState }
  end;
end;

function TCustomGridView.DoMouseWheelUp(Shift: TShiftState; MousePos: TPoint): Boolean;
begin
  case gtEdit in GridState of
    False:
      begin
        inherited DoMouseWheelUp(Shift, MousePos);
        if ssCtrl in Shift then VertScrollBar.PageUp else VertScrollBar.Prior;
        Result := True;
      end;
    else Result := False; { turn mouse wheel off in gtEdit GridState }
  end;
end;

procedure TCustomGridView.DoSearchTimer(Sender: TObject);
begin
  FSearchBuffer := '';
  FSearchTimer.Enabled := False;
end;

function TCustomGridView.GetCellAtPos(APoint: TPoint): TPoint;
var
  i, c, Y1: Integer;
  ct: TCustomColumn;
begin
  with Result do
    case GridStyle of
      gsReport:
      begin
        ct := GetColumnAtPos(APoint);
        if ct <> nil then X := ct.Index;
        Y := GetRowAtPos(APoint.X, APoint.Y);
      end;
      gsSlides:
      begin
        X := -1;
        Y := (APoint.Y div (SlideSize + GetGridSpace)) + VertScrollBar.Position;
        c := APoint.Y div (SlideSize + GetGridSpace);
        Y1 := APoint.Y - (c * (SlideSize + GetGridSpace));
        for i := 0 to Columns.Count - 1 do
          if (APoint.X >= Columns[i].SlideBounds.Left) and (APoint.X < Columns[i].SlideBounds.Right)
            and (Y1 >= Columns[i].SlideBounds.Top) and (Y1 < Columns[i].SlideBounds.Bottom) then
          begin
            X := Columns[i].Index;
            Break;
          end;
      end;
    end;
end;

function TCustomGridView.SearchNext(ColumnIndex: Integer; Value: WideString): Boolean;
  function Roll(FromRow, ToRow: Integer): Boolean;
	var
  	i: Integer;
  begin
    Result := False;
    for i := FromRow to ToRow do
      if UpperCase(LeftStr(Cells[ColumnIndex, i], Length(Value))) = UpperCase(Value) then
      begin
        SelectedRow := i;
        ScrollToRow(i);
        Result := True;
        Break;
      end;
  end;
begin
  Result := Roll(SelectedRow + 1, RowCount - 1) or Roll(0, SelectedRow);
end;

end.
