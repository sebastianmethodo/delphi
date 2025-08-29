{
  GridView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit Columns;

interface

uses
  Types, Windows, Messages, Classes, Controls, Graphics,
  CellEditors, SysUtils, GridCommon, SharedCommon, Math;

const
  sizMaxColumns = 1024;

type
  TColumns = class;
  TCustomColumn = class;

  TDisplayMode = (dmImageOnly, dmTextAndImage, dmTextOnly);
  TFormulaKind = (fkNone, fkAverage, fkCount, fkMaximum, fkMinimum, fkSum);
  TColumnType = (ctAutoInc, ctNone, ctGraphic, ctBoolean, ctDate, ctFloat, ctInteger, ctString, ctLookup, ctVirtual);
  TColumnKind = (ckTextual, ckBlob, ckNumeric, ckImage, ckComboBox,
    ckCheckBox, ckDate, ckProgress, ckRate, ckIncrement, ckHtml);

  TColumnPart = class(TPersistent)
  private
    FColumn: TCustomColumn;
    FCaption: WideString;
    FColor: TColor;
    FGlyph: TBitmap;
    FDisplayMode: TDisplayMode;
    FOnChange: TNotifyEvent;
    procedure SetCaption(const Value: WideString);
    procedure SetColor(const Value: TColor);
    procedure SetDisplayMode(const Value: TDisplayMode);
    procedure SetGlyph(const Value: TBitmap);
  protected
    procedure DoChange(Sender: TObject);
    procedure DoGlyphChanged(Sender: TObject);
  public
    constructor Create(AColumn: TCustomColumn); virtual;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    property Column: TCustomColumn read FColumn;
  published
    property Color: TColor read FColor write SetColor;
    property Caption: WideString read FCaption write SetCaption;
    property DisplayMode: TDisplayMode read FDisplayMode write SetDisplayMode;
    property Glyph: TBitmap read FGlyph write SetGlyph;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TColumnPartClass = class of TColumnPart;

  TColumnFooter = class(TColumnPart)
  private
    FFormulaKind: TFormulaKind;
    FFormulaValue: Double;
    procedure SetFormulaKind(const Value: TFormulaKind);
    procedure SetFormulaValue(const Value: Double);
  public
    constructor Create(AColumn: TCustomColumn); override;
    procedure Assign(Source: TPersistent); override;
    property FormulaValue: Double read FFormulaValue write SetFormulaValue;
  published
    property FormulaKind: TFormulaKind read FFormulaKind write SetFormulaKind;
  end;

  TColumnHeader = class(TColumnPart)
  public
    constructor Create(AColumn: TCustomColumn); override;
  end;

  TSlideBounds = class(TPersistent)
  private
    FOwner: TCustomColumn;
    FLeft: Integer;
    FTop: Integer;
    FHeight: Integer;
    FWidth: Integer;
    function GetBottom: Integer;
    function GetRight: Integer;
    procedure SetHeight(const Value: Integer);
    procedure SetLeft(const Value: Integer);
    procedure SetTop(const Value: Integer);
    procedure SetWidth(const Value: Integer);
  public
    constructor Create(AOwner: TCustomColumn); virtual;
    procedure Assign(Source: TPersistent); override;
    property Bottom: Integer read GetBottom;
    property Right: Integer read GetRight;
  published
    property Height: Integer read FHeight write SetHeight;
    property Left: Integer read FLeft write SetLeft;
    property Top: Integer read FTop write SetTop;
    property Width: Integer read FWidth write SetWidth;
  end;

  TDrawingOptions = (doNormal, doBackgroundOnly, doCustom, doCustomOnly);
  TColumnChangeKind = (ccFieldName, ccInputChange, ccPosition, ccSorted, ccSortTypeChange, ccUndefined, ccVisible, ccUnsorted, ccWidth);
  TColumnLocation = (clAlone, clLeftSide, clMiddle, clRightSide);
  TColumnMemberKind = (ckFooter, ckHeader, ckInactiveHeader, ckIndicator, ckInput);
  TColumnOptions = set of (coAutoSize, coCanClick, coCanSort, coEditing, coCanInput, coEditorAutoSelect, coFixedSize,
  	coImageForIcon, coDontHighlight, coPublicUsing, coSearchColumn, coShowTextFitHint, coTextForCaption);
  TSortKind = (skAscending, skDescending);
	TSortType = (stAlphabetic, stBoolean, stCaseInsensitive, stNumeric, stDate, stIP);

  TWrapKind = (wkNone, wkEllipsis, wkWordWrap);

  TColumnStyle = set of (csCanEdit, csFitToLargest, csTextFitHint);
  TColumnChangeEvent = procedure (Sender: TObject; AColumn: TCustomColumn; ChangeKind: TColumnChangeKind) of object;
  TColumnDisplay = class;
  TColumnPlay = class;
  
  TColumnDisplayClass = class of TColumnDisplay;
  TColumnPlayClass = class of TColumnPlay;

  TCustomColumn = class(TComponent)
  private
    FAlignment: TAlignment;
    FColor: TColor;
    FColumns: TColumns;
    FColumnType: TColumnType;
    FCursor: TCursor;
    FDefaultValue: WideString;
    FDefaultWidth: Integer;
    FDisplay: TColumnDisplay;
    FDrawingOptions: TDrawingOptions;
    FEditor: TCellEditor;
    FFont: TFont;
    FFooter: TColumnFooter;
    FHeader: TColumnHeader;
    FInput: Boolean;
    FInputCaption: WideString;
    FInputValue: WideString;
    FLeft: Integer;
    FOptions: TColumnOptions;
    FParentFont: Boolean;
    FPlay: TColumnPlay;
    FPosition: Integer;
    FSilentWidth: Integer;
    FSlideBounds: TSlideBounds;
    FSorted: Boolean;
    FSortKind: TSortKind;
    FSortType: TSortType;
    FTempFooterValue: Double;
    FVerticalAlignment: TVerticalAlignment;
    FVisible: Boolean;
    FVisibleIndex: Integer;
    FWidth: Integer;
    FWrapKind: TWrapKind;
    function GetClientRect: TRect;
    function GetFocused: Boolean;
    function GetGridComponent: TComponent;
    function GetHover: Boolean;
    function GetIndex: Integer;
    function GetLocation: TColumnLocation;
    function GetSelected: Boolean;
    procedure SetAlignment(const Value: TAlignment);
    procedure SetColor(const Value: TColor);
    procedure SetCursor(const Value: TCursor);
    procedure SetDefaultValue(const Value: WideString);
    procedure SetDefaultWidth(const Value: Integer);
    procedure SetDrawingOptions(const Value: TDrawingOptions);
    procedure SetFont(const Value: TFont);
    procedure SetFooter(const Value: TColumnFooter);
    procedure SetHeader(const Value: TColumnHeader);
    procedure SetIndex(const Value: Integer);
    procedure SetInputCaption(const Value: WideString);
    procedure SetInputValue(const Value: WideString);
    procedure SetOptions(const Value: TColumnOptions);
    procedure SetParentFont(const Value: Boolean);
    procedure SetPosition(const Value: Integer);
    procedure SetSilentWidth(const Value: Integer);
    procedure SetSlideBounds(const Value: TSlideBounds);
    procedure SetSorted(const Value: Boolean);
    procedure SetSortKind(const Value: TSortKind);
    procedure SetVerticalAlignment(const Value: TVerticalAlignment);
    procedure SetVisible(const Value: Boolean);
    procedure SetWidth(const Value: Integer);
    procedure SetWrapKind(const Value: TWrapKind);
  protected
  	function GetCellEditorClass: TCellEditorClass; virtual;
    function GetColumnDisplayClass: TColumnDisplayClass; virtual;
    function GetColumnPlayClass: TColumnPlayClass; virtual;
    function GetColumnStyle: TColumnStyle; virtual;
    function GetIsEditable: Boolean; virtual;
    procedure DoColumnPartChange(Sender: TObject);
    procedure DoFontChange(Sender: TObject);
    procedure NotifyColumnChange(ChangeKind: TColumnChangeKind);
    procedure ReadState(Reader: TReader); override;
    procedure SetColumnType(ColumnType: TColumnType); virtual;
    procedure SetSortType(const Value: TSortType);
    procedure TryUpdateColumns(UpdatePositions: Boolean = False);
    property SilentWidth: Integer read FSilentWidth write SetSilentWidth;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function GetAbsoluteLeft: Integer;
    function GetDisplayText(Value: WideString): WideString; virtual;
    function GetMemberRect(ColumnMemberKind: TColumnMemberKind): TRect;
    function IsAlone: Boolean;
    function IsKeyValid(Key: Char): Boolean; virtual;
    procedure Assign(Source: TPersistent); override;
    procedure BeginEditing; virtual;
    procedure Refresh(GridArea: TGridArea = gaNone);
    property ClientRect: TRect read GetClientRect;
    property Columns: TColumns read FColumns;
    property ColumnStyle: TColumnStyle read GetColumnStyle;
    property ColumnType: TColumnType read FColumnType;
    property Display: TColumnDisplay read FDisplay;
    property Editor: TCellEditor read FEditor;
    property Focused: Boolean read GetFocused;
    property GridComponent: TComponent read GetGridComponent;
    property Hover: Boolean read GetHover;
    property Index: Integer read GetIndex write SetIndex;
    property Input: Boolean read FInput write FInput;
    property InputValue: WideString read FInputValue write SetInputValue;
    property IsEditable: Boolean read GetIsEditable;
    property Left: Integer read FLeft;
    property Location: TColumnLocation read GetLocation;
    property Play: TColumnPlay read FPlay;
    property Selected: Boolean read GetSelected;
    property VisibleIndex: Integer read FVisibleIndex;
  published
    property Alignment: TAlignment read FAlignment write SetAlignment;
    property Color: TColor read FColor write SetColor;
    property Cursor: TCursor read FCursor write SetCursor;
    property DefaultValue: WideString read FDefaultValue write SetDefaultValue;
		property DefaultWidth: Integer read FDefaultWidth write SetDefaultWidth;
    property DrawingOptions: TDrawingOptions read FDrawingOptions write SetDrawingOptions;
    property Font: TFont read FFont write SetFont;
    property Footer: TColumnFooter read FFooter write SetFooter;
    property Header: TColumnHeader read FHeader write SetHeader;
    property InputCaption: WideString read FInputCaption write SetInputCaption;
    property Options: TColumnOptions read FOptions write SetOptions;
    property ParentFont: Boolean read FParentFont write SetParentFont;
    property Position: Integer read FPosition write SetPosition;
    property SlideBounds: TSlideBounds read FSlideBounds write SetSlideBounds;
    property Sorted: Boolean read FSorted write SetSorted;
    property SortKind: TSortKind read FSortKind write SetSortKind;
    property SortType: TSortType read FSortType write SetSortType;
    property VerticalAlignment: TVerticalAlignment read FVerticalAlignment write SetVerticalAlignment;
    property Visible: Boolean read FVisible write SetVisible;
    property Width: Integer read FWidth write SetWidth;
    property WrapKind: TWrapKind read FWrapKind write SetWrapKind;
  end;

  TColumnsOperation = (opAdd, opDelete, opClear, opInsert, opMove);
  TColumnsChangeEvent = procedure (Sender: TObject; ChangeOpearation:	TColumnsOperation;
	  Value1: Integer = -1; Value2: Integer = -1) of object;

  TColumnClass = class of TCustomColumn;
  TColumnsClass = class of TColumns;

  TColumns = class(TComponent)
  private
    FGrid: TCustomControl;
    FItemsList: TList;
    FPositionItemsList: TList;
    FOnColumnChange: TColumnChangeEvent;
    FOnChange: TColumnsChangeEvent;
    FOnRepaint: TColumnsChangeEvent;
    function GetClientWidth: Integer;
    function GetColumn(Value: string): TCustomColumn;
    function GetCount: Integer;
    function GetVisibleCount: integer;
    function GetPositionItem(Index: Integer): TCustomColumn;
    function IsReadingState: Boolean;
    procedure DestroyItems;
  protected
    function GetItem(Index: Integer): TCustomColumn; virtual;
    procedure DoColumnChange(AColumn: TCustomColumn; ChangeKind: TColumnChangeKind); dynamic;
    procedure DoChange(ChangeOpearation: TColumnsOperation; ColumnType: TColumnType;
    	Value1: Integer = -1; Value2: Integer = -1); dynamic;
    procedure DoRepaint(ChangeOpearation: TColumnsOperation; ColumnType: TColumnType;
    	Value1: Integer = -1; Value2: Integer = -1); dynamic;
		procedure DoUpdateColumns(Sender: TObject);
    procedure UpdateColumns(UpdatePosition: Boolean = False);
    procedure UpdatePositionList(AColumn: TCustomColumn);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function Add(ColumnClass: TColumnClass; ACaption: WideString = ''): TCustomColumn;
    function Insert(ColumnClass: TColumnClass; Pos: Integer): TCustomColumn;
    procedure AddColumn(AColumn: TCustomColumn);
    procedure ChangePosition(CurPosition, NewPosition: Integer);
    procedure Clear;
    procedure Delete(Index: Integer);
    procedure Move(CurIndex, NewIndex: Integer);
    procedure ResizeColumns(Column: TCustomColumn = nil; UseColumn: Boolean = False);
    procedure UpdateColumn(AColumn: TCustomColumn; GridArea: TGridArea);
    property ClientWidth: Integer read GetClientWidth;
    property Column[Value: string]: TCustomColumn read GetColumn;
    property Count: Integer read GetCount;
    property Grid: TCustomControl read FGrid;
    property Item[Index: Integer]: TCustomColumn read GetItem; default;
    property PositionItem[Index: Integer]: TCustomColumn read GetPositionItem;
    property VisibleCount: Integer read GetVisibleCount;

    property OnChange: TColumnsChangeEvent read FOnChange write FOnChange;
    property OnRepaint: TColumnsChangeEvent read FOnRepaint write FOnRepaint;
    property OnColumnChange: TColumnChangeEvent read FOnColumnChange write FOnColumnChange;
  end;

  TDisplayDataKind = (dkBoolean, dkDateTime, dkFloat, dkInteger, dkString);

  TVirtualColElement = class
  private
    FAsBoolean: Boolean;
		FAsDateTime: TDateTime;
    FAsFloat: Double;
    FAsInteger: Integer;
    FAsString: WideString;
    FBiDiMode: TBiDiMode;
    FCanvas: TCanvas;
    FClientRect: TRect;
    FColumn: TCustomColumn;
    FObjectReference: TObject;
    FHandle: HWND;
  public
    constructor Create(AColumn: TCustomColumn); virtual;
    property AsBoolean: Boolean read FAsBoolean write FAsBoolean;
		property AsDateTime: TDateTime read FAsDateTime write FAsDateTime;
    property AsFloat: Double read FAsFloat write FAsFloat;
    property AsInteger: Integer read FAsInteger write FAsInteger;
    property AsString: WideString read FAsString write FAsString;
    property BiDiMode: TBiDiMode read FBiDiMode write FBiDiMode;
    property ClientRect: TRect read FClientRect write FClientRect;
    property Canvas: TCanvas read FCanvas write FCanvas;
    property Column: TCustomColumn read FColumn write FColumn;
    property Handle: HWND read FHandle write FHandle;
    property ObjectReference: TObject read FObjectReference write FObjectReference;
  end;

  TColumnDisplay = class(TVirtualColElement)
  private
    FHighlighted: Boolean;
    FHighlightedTextColor: TColor;
    FSelected: Boolean;
  protected
    function GetTextRect: TRect; virtual;
    procedure DrawTextRect(const Value: WideString; ARect: TRect); virtual;
  public
    procedure DrawHintMark; virtual;
    procedure Paint; virtual; abstract;
    procedure PaintBackground(CellColor: TColor; ClientCell: Boolean);
    property Highlighted: Boolean read FHighlighted write FHighlighted;
    property HighlightedTextColor: TColor read FHighlightedTextColor write FHighlightedTextColor;
    property Selected: Boolean read FSelected write FSelected;
  end;

  TColumnPlay = class(TVirtualColElement)
  private
    FCol: Integer;
    FRow: Integer;
    FOnChange: TNotifyEvent;
    procedure SetCol(const Value: Integer);
    procedure SetRow(const Value: Integer);
  protected
    procedure DoChange; dynamic;
  public
    procedure KeyPress(var Key: Char); virtual; abstract;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); virtual; abstract;
    procedure MouseLeave; virtual; abstract;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); virtual; abstract;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); virtual; abstract;
    procedure Show; virtual;
    property Col: Integer read FCol write SetCol;
    property Row: Integer read FRow write SetRow;

    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

implementation

uses
  CustomGridView, ColumnClasses, Dialogs, ScrollView, CustomGridViewControl, CellClasses;

{ TColumnPart }

constructor TColumnPart.Create(AColumn: TCustomColumn);
begin
  FColumn := AColumn;
  FDisplayMode := (dmTextOnly);
  FGlyph := TBitmap.Create;
  FGlyph.OnChange := DoGlyphChanged;
end;

destructor TColumnPart.Destroy;
begin
  SetLength(FCaption, 0);
  FColumn := nil;
  FGlyph.Free;
  FGlyph := nil;
  inherited;
end;

procedure TColumnPart.Assign(Source: TPersistent);
begin
  if Source is TColumnPart then
  begin
    Caption := TColumnPart(Source).Caption;
    Color := TColumnPart(Source).Color;
    DisplayMode := TColumnHeader(Source).DisplayMode;
    Glyph.Assign(TColumnPart(Glyph));
  end else inherited Assign(Source);
end;

procedure TColumnPart.SetCaption(const Value: WideString);
begin
  FCaption := Value;
  FColumn.Refresh;
end;

procedure TColumnPart.SetColor(const Value: TColor);
begin
  FColor := Value;
  FColumn.Refresh;
end;

procedure TColumnPart.DoChange(Sender: TObject);
begin
  if Assigned(FOnChange) then FOnChange(Sender);
end;

procedure TColumnPart.DoGlyphChanged(Sender: TObject);
begin
  (Sender as TBitmap).TransparentColor := (Sender as TBitmap).Canvas.Pixels[0, (Sender as TBitmap).Height - 1];
  (Sender as TBitmap).Transparent := True;
  DoChange(Self);
end;

procedure TColumnPart.SetDisplayMode(const Value: TDisplayMode);
begin
  FDisplayMode := Value;
  DoChange(Self);
end;

procedure TColumnPart.SetGlyph(const Value: TBitmap);
begin
  FGlyph.Assign(Value);
  DoChange(Self);
end;

{ TColumnFooter }

constructor TColumnFooter.Create(AColumn: TCustomColumn);
begin
  inherited;
  Color := clWindow;
  FFormulaKind := fkNone;
  FFormulaValue := 0;
end;

procedure TColumnFooter.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if Source is TColumnFooter then
  begin
    FormulaKind := TColumnFooter(Source).FormulaKind;
  end;
end;

procedure TColumnFooter.SetFormulaKind(const Value: TFormulaKind);
begin
  FFormulaKind := Value;
  DoChange(Self);
end;

procedure TColumnFooter.SetFormulaValue(const Value: Double);
begin
  FFormulaValue := Value;
  DoChange(Self);
end;

{ TColumnHeader }

constructor TColumnHeader.Create(AColumn: TCustomColumn);
begin
  inherited;
  Color := clBtnFace;
end;

{ TSlideBounds }

constructor TSlideBounds.Create(AOwner: TCustomColumn);
begin
  FOwner := AOwner;
  FHeight := 0;
  FLeft := 0;
  FTop := 0;
  FWidth := 0;
end;

procedure TSlideBounds.Assign(Source: TPersistent);
begin
  if Source is TSlideBounds then
  begin
    Height := TSlideBounds(Source).Height;
    Left := TSlideBounds(Source).Left;
    Top := TSlideBounds(Source).Top;
    Width := TSlideBounds(Source).Width;
  end
  else inherited Assign(Source);
end;

function TSlideBounds.GetBottom: Integer;
begin
  Result := Top + Height;
end;

function TSlideBounds.GetRight: Integer;
begin
  Result := Left + Width;
end;

procedure TSlideBounds.SetHeight(const Value: Integer);
begin
  FHeight := Value;
end;

procedure TSlideBounds.SetLeft(const Value: Integer);
begin
  FLeft := Value;
end;

procedure TSlideBounds.SetTop(const Value: Integer);
begin
  FTop := Value;
end;

procedure TSlideBounds.SetWidth(const Value: Integer);
begin
  FWidth := Value;
end;

{ TCustomColumn }

constructor TCustomColumn.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FAlignment := taLeftJustify;
  if GetCellEditorClass <> nil then
  begin
    FEditor := GetCellEditorClass.Create(Self);
    FEditor.Visible := False;
  end;
  FCursor := crDefault;
  FDisplay := GetColumnDisplayClass.Create(Self);
  if GetColumnPlayClass <> nil then FPlay := GetColumnPlayClass.Create(Self);
  FDrawingOptions := doNormal;
  FDefaultWidth := 80;
  FFont := TFont.Create;
  FFont.OnChange := DoFontChange;
  FFooter := TColumnFooter.Create(Self);
  FFooter.OnChange := DoColumnPartChange;
  FHeader := TColumnHeader.Create(Self);
  FHeader.OnChange := DoColumnPartChange;
  FInput := False;
  FInputCaption := '';
  FLeft := 0;
  FOptions := [coCanClick, coCanSort, coCanInput, coPublicUsing, coEditorAutoSelect];
  FParentFont := True;
  FPosition := -1;
  FSlideBounds := TSlideBounds.Create(Self);
  FSorted := False;
  FSortKind := skAscending;
  FSortType := stAlphabetic;
  FTempFooterValue := 0;
  FVerticalAlignment := vaMiddle;
  FVisible := True;
  FWidth := 80;
  FWrapKind := wkEllipsis;
  SetColumnType(ctString);
end;

destructor TCustomColumn.Destroy;
begin
  FEditor.Free;
  FEditor := nil;
  FFont.Free;
  FFont := nil;
  FFooter.Free;
  FFooter := nil;
  FHeader.Free;
  FHeader := nil;
  FSlideBounds.Free;
  FSlideBounds := nil;
  FDisplay.Free;
  FDisplay := nil;
  FPlay.Free;
  FPlay := nil;
  inherited;
end;

procedure TCustomColumn.Assign(Source: TPersistent);
begin
  if Source is TCustomColumn then
  begin
    Alignment := TCustomColumn(Source).Alignment;
    Color := TCustomColumn(Source).Color;
    Cursor := TCustomColumn(Source).Cursor;
    DefaultValue := TCustomColumn(Source).DefaultValue;
    DrawingOptions := TCustomColumn(Source).DrawingOptions;
    Font.Assign(TCustomColumn(Source).Font);
    Footer.Assign(TCustomColumn(Source).Footer);
    Header.Assign(TCustomColumn(Source).Header);
    InputCaption := TCustomColumn(Source).InputCaption;
    InputValue := TCustomColumn(Source).InputValue;
    Options := TCustomColumn(Source).Options;
    ParentFont := TCustomColumn(Source).ParentFont;
    Position := TCustomColumn(Source).Position;
    SlideBounds.Assign(TCustomColumn(Source).SlideBounds);
    Sorted := TCustomColumn(Source).Sorted;
    SortKind := TCustomColumn(Source).SortKind;
    VerticalAlignment := TCustomColumn(Source).VerticalAlignment;
    Visible := TCustomColumn(Source).Visible;
    Width := TCustomColumn(Source).Width;
    WrapKind := TCustomColumn(Source).WrapKind;
  end
  else inherited Assign(Source);
end;

function TCustomColumn.GetClientRect: TRect;
begin
  with FColumns.FGrid as TCustomGridView do
  begin
    Result.Left := Self.Left - HorzScrollBar.Position;
    Result.Top := HeaderSize;
    Result.Right := Left + Self.Width;
    Result.Bottom := ClientHeight - HeaderSize - 4;
  end;
end;

function TCustomColumn.GetFocused: Boolean;
begin
  Result := Self = TCustomGridView(FColumns.Owner).FocusedColumn;
end;

function TCustomColumn.GetGridComponent: TComponent;
begin
  Result := FColumns.Owner;
end;

function TCustomColumn.GetHover: Boolean;
begin
  Result := Self = TCustomGridView(FColumns.Owner).HoverColumn;
end;

function TCustomColumn.GetIndex: Integer;
begin
  Result := FColumns.FItemsList.IndexOf(Self);
end;

function TCustomColumn.GetLocation: TColumnLocation;
begin
  if FColumns.VisibleCount = 1 then Result := clAlone else
  begin
    if VisibleIndex = 0
      then Result := clLeftSide
        else if VisibleIndex = FColumns.VisibleCount - 1 then Result := clRightSide
          else Result := clMiddle;
      end;
end;

function TCustomColumn.GetSelected: Boolean;
begin
  Result := Index = TCustomGridView(FColumns.Owner).SelectedColumn;
end;

procedure TCustomColumn.DoColumnPartChange(Sender: TObject);
begin
  { occur when Header or Footer is changed }
  FColumns.DoColumnChange(Self, ccUndefined);
end;

procedure TCustomColumn.DoFontChange(Sender: TObject);
begin
  ParentFont := False;
  FColumns.DoColumnChange(Self, ccUndefined);
end;

procedure TCustomColumn.ReadState(Reader: TReader);
begin
  { Here Column read itself from dfm file
    and we need to save this informations }
  if Reader.Parent is TCustomGridView then
  begin
    with TCustomGridView(Reader.Parent) do
    begin
	  	Self.FColumns := Columns;
			inherited ReadState(Reader); { occur when column is loaded from stream }
      Columns.AddColumn(Self); { we add column refetence into list }
			{ get visible index because this is a public property }
    end;
  end;
end;

procedure TCustomColumn.SetAlignment(const Value: TAlignment);
begin
  FAlignment := Value;
  NotifyColumnChange(ccUndefined);
end;

procedure TCustomColumn.SetColor(const Value: TColor);
begin
  FColor := Value;
  NotifyColumnChange(ccUndefined);
end;

procedure TCustomColumn.SetCursor(const Value: TCursor);
begin
  FCursor := Value;
  NotifyColumnChange(ccUndefined);
end;

procedure TCustomColumn.SetDefaultValue(const Value: WideString);
begin
  FDefaultValue := Value;
end;

procedure TCustomColumn.SetDrawingOptions(const Value: TDrawingOptions);
begin
  FDrawingOptions := Value;
  NotifyColumnChange(ccUndefined);
end;

procedure TCustomColumn.SetFont(const Value: TFont);
begin
  FFont.Assign(Value);
  NotifyColumnChange(ccUndefined);
end;

procedure TCustomColumn.SetFooter(const Value: TColumnFooter);
begin
  FFooter := Value;
  NotifyColumnChange(ccUndefined);
end;

procedure TCustomColumn.SetHeader(const Value: TColumnHeader);
begin
  FHeader := Value;
  NotifyColumnChange(ccUndefined);
end;

procedure TCustomColumn.SetIndex(const Value: Integer);
begin
  if Value <> GetIndex then FColumns.Move(GetIndex, Value);
end;

procedure TCustomColumn.SetInputCaption(const Value: WideString);
begin
  FInputCaption := Value;
  NotifyColumnChange(ccUndefined);
end;

procedure TCustomColumn.SetInputValue(const Value: WideString);
begin
  FInputValue := Value;
  NotifyColumnChange(ccInputChange);
end;

procedure TCustomColumn.SetOptions(const Value: TColumnOptions);
var
	i: Integer;
  OldOptions: TColumnOptions;
begin
	{ exclude coSearchColumn for other columns }
  if (coSearchColumn in Value) and (not (coSearchColumn in FOptions)) then
		for i := 0 to FColumns.Count - 1 do
			if FColumns[i] <> Self then FColumns[i].Options := FColumns[i].Options - [coSearchColumn];

  OldOptions := FOptions;
  FOptions := Value;

  if Assigned(FColumns) and (not FColumns.IsReadingState) then
  begin
    if not((coAutoSize in OldOptions) and (coAutoSize in FOptions))
      then FColumns.ResizeColumns(Self, True);
  end;
  NotifyColumnChange(ccUndefined);
end;

procedure TCustomColumn.SetParentFont(const Value: Boolean);
begin
  FParentFont := Value;
  if Value = True then
  begin
    FFont.Assign(TCustomGridView(FColumns.FGrid).Font);
  end;
end;

procedure TCustomColumn.SetSortType(const Value: TSortType);
begin
  FSortType := Value;
  NotifyColumnChange(ccSortTypeChange);
end;

procedure TCustomColumn.SetPosition(const Value: Integer);
begin
  if (Assigned(FColumns)) and (not FColumns.IsReadingState) then
  begin
    FColumns.ChangePosition(Position, Value);
    NotifyColumnChange(ccPosition);
  end;
	FPosition := Value;
end;

procedure TCustomColumn.SetSilentWidth(const Value: Integer);
begin
  FSilentWidth := Value;
  if FSilentWidth < 8 then FSilentWidth := 8;
  FWidth := FSilentWidth;
  FColumns.UpdateColumns; { adjust left property for columns }
  NotifyColumnChange(ccWidth); { refresh column }
end;

procedure TCustomColumn.SetSlideBounds(const Value: TSlideBounds);
begin
  FSlideBounds := Value;
  NotifyColumnChange(ccUndefined);
end;

procedure TCustomColumn.SetSorted(const Value: Boolean);
var
  i: Integer;
begin
  if Value <> FSorted then
    if Value then
    begin
      for i := 0 to FColumns.Count - 1 do if FColumns[i].FSorted then FColumns[I].Sorted := False;
      FSorted := Value;
      NotifyColumnChange(ccSorted);
    end else
    begin
      FSorted := Value;
      NotifyColumnChange(ccUnsorted);
    end;
end;

procedure TCustomColumn.SetSortKind(const Value: TSortKind);
begin
  FSortKind := Value;
  NotifyColumnChange(ccSortTypeChange);
end;

procedure TCustomColumn.SetVerticalAlignment(const Value: TVerticalAlignment);
begin
  FVerticalAlignment := Value;
  NotifyColumnChange(ccUndefined);
end;

procedure TCustomColumn.SetVisible(const Value: Boolean);
begin
  FVisible := Value;
	TryUpdateColumns(False);
  FColumns.ResizeColumns;
  NotifyColumnChange(ccVisible);
end;

procedure TCustomColumn.SetWidth(const Value: Integer);
begin
  SilentWidth := Value;
  FColumns.ResizeColumns(Self);
  if csDesigning in FColumns.FGrid.ComponentState
    then FDefaultWidth := FWidth;
end;

procedure TCustomColumn.SetWrapKind(const Value: TWrapKind);
begin
  FWrapKind := Value;
end;

function TCustomColumn.GetAbsoluteLeft: Integer;
begin
  with FColumns.Owner as TCustomGridView do Result := Self.Left - HorzScrollBar.Position;
end;

function TCustomColumn.GetDisplayText(Value: WideString): WideString;
begin
  Result := Value;
end;

function TCustomColumn.GetMemberRect(
  ColumnMemberKind: TColumnMemberKind): TRect;
begin
  with FColumns.Owner as TCustomGridView do
    case ColumnMemberKind of
      ckFooter: Result := Rect(GetAbsoluteLeft, GetFooterRect.Top + sizFooterSplitter, GetAbsoluteLeft + Self.Width, GetFooterRect.Bottom);
      ckHeader: Result := Rect(GetAbsoluteLeft, GetHeaderRect.Top, GetAbsoluteLeft + Self.Width, GetHeaderRect.Bottom);
      ckInput: Result := Rect(GetAbsoluteLeft, GetInputRect.Top, GetAbsoluteLeft + Self.Width, GetInputRect.Bottom - sizInputSplitter);
    end;
end;

function TCustomColumn.IsAlone: Boolean;
begin
  Result := FColumns.VisibleCount = 1;
end;

function TCustomColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := nil;
end;

function TCustomColumn.GetCellEditorClass: TCellEditorClass;
begin
  Result := nil;
end;

function TCustomColumn.GetColumnPlayClass: TColumnPlayClass;
begin
  Result := nil;
end;

function TCustomColumn.GetColumnStyle: TColumnStyle;
begin
  Result := [];
end;

function TCustomColumn.GetIsEditable: Boolean;
begin
  Result := (coEditing in Options) and (csCanEdit in ColumnStyle);
end;

procedure TCustomColumn.NotifyColumnChange(ChangeKind: TColumnChangeKind);
begin
	if Assigned(FColumns) then FColumns.DoColumnChange(Self, ChangeKind);
end;

procedure TCustomColumn.TryUpdateColumns(UpdatePositions: Boolean);
begin
	if Assigned(FColumns) then FColumns.UpdateColumns(UpdatePositions);
end;

procedure TCustomColumn.Refresh(GridArea: TGridArea);
begin
	if Assigned(FColumns) then FColumns.UpdateColumn(Self, GridArea);
end;

procedure TCustomColumn.SetColumnType(ColumnType: TColumnType);
begin
  FColumnType := ColumnType;
end;

procedure TCustomColumn.SetDefaultWidth(const Value: Integer);
begin
  FDefaultWidth := Value;
end;

function TCustomColumn.IsKeyValid(Key: Char): Boolean;
begin
  Result := False;
end;

procedure TCustomColumn.BeginEditing;
begin

end;

{ TColumns }

constructor TColumns.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FGrid := TCustomControl(AOwner);
  FItemsList := TList.Create;
  FPositionItemsList := TList.Create;
  TCustomGridView(Owner).OnUpdateColumns := DoUpdateColumns;
end;

destructor TColumns.Destroy;
begin
  DestroyItems;
  FItemsList.Free;
  FPositionItemsList.Free;
  inherited;
end;

procedure TColumns.DestroyItems;
var
  i: Integer;
begin
  for i := 0 to FItemsList.Count - 1 do TCustomColumn(FItemsList[i]).Free;
end;

function TColumns.GetClientWidth: Integer;
var
  i: Integer;
begin
  Result := 0;
  for i := 0 to GetCount - 1 do if Item[i].Visible then Result := Result + Item[i].FWidth;
end;

function TColumns.GetCount: Integer;
begin
  Result := FItemsList.Count;
end;

function TColumns.GetItem(Index: Integer): TCustomColumn;
begin
  Result := TCustomColumn(FItemsList[Index]);
end;

function TColumns.GetPositionItem(Index: Integer): TCustomColumn;
begin
  Result := TCustomColumn(FPositionItemsList[Index]);
end;

function TColumns.GetVisibleCount: integer;
var
  i: Integer;
begin
  Result := 0;
  for i := 0 to GetCount - 1 do
    if Item[i].Visible then Inc(Result);
end;

function TColumns.IsReadingState: Boolean;
var
  Grid: TCustomGridView;
begin
  Grid := TCustomGridView(Owner);
  if csReading in Grid.ComponentState then Result := True else Result := False;
end;

procedure TColumns.DoChange(ChangeOpearation: TColumnsOperation;  ColumnType: TColumnType;
	Value1, Value2: Integer);
begin
  if Assigned(FOnChange) then FOnChange(Self, ChangeOpearation, Value1, Value2);
end;

procedure TColumns.DoRepaint(ChangeOpearation: TColumnsOperation;
  ColumnType: TColumnType; Value1, Value2: Integer);
begin
  if Assigned(FOnRepaint) then FOnRepaint(Self, ChangeOpearation, Value1, Value2);
end;

procedure TColumns.DoColumnChange(AColumn: TCustomColumn; ChangeKind: TColumnChangeKind);
begin
  if Assigned(FOnColumnChange) then FOnColumnChange(Self, AColumn, ChangeKind);
end;

procedure TColumns.DoUpdateColumns(Sender: TObject);
begin
  UpdateColumns;
end;

procedure TColumns.UpdateColumns(UpdatePosition: Boolean);
var
  i, c, start: Integer;
begin
  start := TCustomGridView(Owner).GetBodyRect.Left;
  c := 0;      
  for i := 0 to GetCount - 1 do
  begin
    if PositionItem[i].Visible then
    begin
      PositionItem[i].FLeft := start;
      PositionItem[i].FVisibleIndex := c;
      Inc(start, PositionItem[i].Width);
      Inc(c);
    end else PositionItem[i].FVisibleIndex := -1;
    if UpdatePosition then PositionItem[i].FPosition := i;
  end;
  { Add Event }
end;

procedure TColumns.UpdatePositionList(AColumn: TCustomColumn);
var
	i: Integer;
begin
  { note: this method shift column on right position }
  if FPositionItemsList.Count > 0 then
		for i := 0 to FPositionItemsList.Count - 1 do
 		begin
			if (AColumn.Position < PositionItem[i].Position) then
      begin
      	FPositionItemsList.Insert(i, AColumn);
				Exit;
      end;
	  end;
  FPositionItemsList.Add(AColumn);
end;

function TColumns.Add(ColumnClass: TColumnClass;
	ACaption: WideString = ''): TCustomColumn;
var
  AColumn: TCustomColumn;
begin
  AColumn := ColumnClass.Create(Owner);
  AColumn.FColumns := Self;
  AColumn.SetParentComponent(Owner);
  with Owner as TCustomGridView do
  begin
    AColumn.Color := Color;
    AColumn.Cursor := Cursor;
    if AColumn.ParentFont then AColumn.Font.Assign(Font);
    AColumn.Header.Caption := ACaption;
  end;
  FItemsList.Add(AColumn);
  FPositionItemsList.Add(AColumn);
  UpdateColumns(True);
  ResizeColumns;
  DoChange(opAdd, ctNone);
  DoRepaint(opAdd, ctNone);
  Result := AColumn;
end;

function TColumns.Insert(ColumnClass: TColumnClass; Pos: Integer): TCustomColumn;
begin
  Result := ColumnClass.Create(Self);
  Result.FColumns := Self;
  Result.SetParentComponent(Owner);
  with Owner as TCustomGridView do
  begin
    Result.Color := Color;
    Result.Cursor := Cursor;
    Result.Font.Assign(Font);
  end;
  FItemsList.Insert(Pos, Result);
  FPositionItemsList.Add(Result);
  UpdateColumns(True);
  ResizeColumns; { all columns need to be resized in order to accept new column }
  DoChange(opInsert, ctNone, Pos);
  DoRepaint(opInsert, ctNone, Pos);
end;

procedure TColumns.AddColumn(AColumn: TCustomColumn);
begin
	{ note: this method is used when column is added from designer,
  				and when column is readed from dfm }
  AColumn.FColumns := Self;
  FItemsList.Add(AColumn);
  UpdatePositionList(AColumn); { put column on appropriate place in position list }
  UpdateColumns;
  ResizeColumns;
  DoChange(opAdd, ctNone);
  DoRepaint(opAdd, ctNone);
end;

procedure TColumns.ChangePosition(CurPosition, NewPosition: Integer);
begin
  if CurPosition <> NewPosition then
  begin
    FPositionItemsList.Move(CurPosition, NewPosition);
    UpdateColumns(True);
    DoColumnChange(PositionItem[NewPosition], ccPosition);
  end;
end;

procedure TColumns.Clear;
begin
  DestroyItems;
  FItemsList.Clear;
  FPositionItemsList.Clear;
  DoChange(opClear, ctNone);
  DoRepaint(opClear, ctNone);
end;

procedure TColumns.Delete(Index: Integer);
begin
  DoChange(opDelete, ctNone, Index); { notify grid to destroy cell editor }
  TCustomColumn(FItemsList[Index]).Free;
  FPositionItemsList.Delete(Item[Index].Position);
  FItemsList.Delete(Index);
  DoRepaint(opDelete, ctNone, Index);
  UpdateColumns(True);
  ResizeColumns;
end;

procedure TColumns.Move(CurIndex, NewIndex: Integer);
begin
  if (CurIndex < 0) or (NewIndex < 0) or (CurIndex >= GetCount) or (NewIndex >= GetCount) then Exit;
  FItemsList.Move(CurIndex, NewIndex);
  UpdateColumns;
  DoChange(opMove, ctNone, CurIndex, NewIndex);
  DoRepaint(opMove, ctNone, CurIndex, NewIndex);
end;

procedure TColumns.ResizeColumns(Column: TCustomColumn; UseColumn: Boolean);
var
  l, d, i, s, f, v, indicator: Integer;
  ratio: Extended;
begin
  if IsReadingState then Exit;
  if goIndicator in TCustomGridView(FGrid).Options then indicator := sizIndicator else indicator := 0;
  if Assigned(Column) then
  begin
    if UseColumn then
    begin
      s := Column.Position;
      l := Column.Left;
    end else
    begin
      s := Column.Position + 1;
      if Column.Visible then l := Column.Left + Column.Width else l := Column.Left;
    end;
    Dec(l, indicator);
  end else
  begin
    s := 0;
    l := 0;
  end;
  { return total space ready to occupy }
  d := TCustomGridView(FGrid).InnerWidth - l;

  f := 0; { total width of fixed columns }
  v := 0; { total width of auto size columns }
  for i := s to Count - 1 do
    with PositionItem[i] do
    begin
      if Visible then if not(coAutoSize in Options) then Inc(f, Width) else Inc(v, Width);
    end;

  { delete fixed part from available space }
  Dec(d, f);

  for i := s to Count - 1 do
    with PositionItem[i] do
    begin
      if Visible and (coAutoSize in Options) then
      begin
        ratio := Width / v;
        SilentWidth := Round(d * ratio);
      end;
    end;
end;

procedure TColumns.UpdateColumn(AColumn: TCustomColumn; GridArea: TGridArea);
begin
  TCustomGridView(Owner).RefreshColumn(AColumn, GridArea);
end;

function TColumns.GetColumn(Value: string): TCustomColumn;
var
	i: Integer;
begin
  Result := nil;
	for i := 0 to FItemsList.Count - 1 do
    if TCustomColumn(Item[i]).Name = Value then
		begin
	    Result := Item[i];
  		Exit;
		end;
end;

{ TVirtualColElement }

constructor TVirtualColElement.Create(AColumn: TCustomColumn);
begin
  FColumn := AColumn;
end;

{ TColumnDisplay }

procedure TColumnDisplay.DrawHintMark;
begin
  with Canvas do
  begin
    Pen.Color := clRed;
    Brush.Color := clRed;
 	  Polygon([Point(ClientRect.Right - 5, ClientRect.Top),
    	Point(ClientRect.Right - 1, ClientRect.Top),
      Point(ClientRect.Right - 1, ClientRect.Top + 4)]);
  end;
end;

procedure TColumnDisplay.DrawTextRect(const Value: WideString; ARect: TRect);
var
  Flags: Integer;
  r: TRect;
  StringText: string;
begin
  r := ARect;
  Flags := DT_NOPREFIX; { don't replace & char }
  with Column, Canvas do
  begin
    case Alignment of
      taLeftJustify: Flags := Flags or DT_LEFT;
      taRightJustify: Flags := Flags or DT_RIGHT;
      taCenter: Flags := Flags or DT_CENTER;
    end;
    case VerticalAlignment of
      vaTop: Flags := Flags or DT_TOP;
      vaMiddle: Flags := Flags or DT_VCENTER;
      vaBottom: Flags := Flags or DT_BOTTOM;
    end;
    case WrapKind of
      wkNone: Flags := Flags or DT_SINGLELINE;
      wkEllipsis: Flags := Flags or DT_END_ELLIPSIS or DT_SINGLELINE;
      wkWordWrap: Flags := Flags or DT_WORDBREAK;
    end;
    if BiDiMode <> bdLeftToRight then Flags := Flags or DT_RTLREADING;
    Brush.Style := bsClear;
    case IsUnicodeSupported of
      True: DrawTextW(Canvas.Handle, PWideChar(Value), Length(Value), r, Flags);
      False:  begin
                StringText := Value;
                DrawText(Canvas.Handle, PAnsiChar(StringText), Length(StringText), r, Flags);
              end;
    end;
    Brush.Style := bsSolid;
  end;
end;

function TColumnDisplay.GetTextRect: TRect;
begin
  Result := TCalcProvider.ResizeRect(ClientRect, 2, 0, -2, 0);
end;

procedure TColumnDisplay.PaintBackground(CellColor: TColor;
  ClientCell: Boolean);
begin
  with Canvas do
  begin
    Brush.Color := CellColor;
    if ClientCell then FillRect(ClientRect) else FrameRect(ClientRect);
  end;
end;

{ TColumnPlay }

procedure TColumnPlay.DoChange;
begin
  if Assigned(FOnChange) then FOnChange(Self);
end;

procedure TColumnPlay.SetCol(const Value: Integer);
begin
  FCol := Value;
end;

procedure TColumnPlay.SetRow(const Value: Integer);
begin
  FRow := Value;
end;

procedure TColumnPlay.Show;
begin
  AsBoolean := Column.Display.AsBoolean;
  Column.Display.Paint;
end;

end.
