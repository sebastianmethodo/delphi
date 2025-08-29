{
  DBGridView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit DBColumns;

interface

uses
	Classes, DB, Columns, Displays, DBDisplays, ColumnClasses, Graphics,
  Types, Math, CellEditors, ImgList, Controls;

type
  TDBCustomColumn = class(TCustomColumn)
  private
    FField: TField;
    FFieldName: string;
    procedure SetField(const Value: TField);
    procedure SetFieldName(const Value: string);
  protected
    function GetIsEditable: Boolean; override;
    function GetIsFieldEditable: Boolean; virtual;
    procedure FieldUpdate(AField: TField); virtual;
  public
    constructor Create(AOwner: TComponent); override;
    procedure ApplyField(Value: WideString); virtual;
    property Field: TField read FField write SetField;
    property IsFieldEditable: Boolean read GetIsFieldEditable;
  published
    property FieldName: string read FFieldName write SetFieldName;
  end;

  TDBColumns = class(TColumns)
  protected
    function GetItem(Index: Integer): TDBCustomColumn; reintroduce;
  public
    property Item[Index: Integer]: TDBCustomColumn read GetItem; default;
  end;

	TDBTextualColumn = class(TDBCustomColumn)
  private
    FAutoExecute: Boolean;
    FTextBefore: WideString;
    FTextAfter: WideString;
    procedure SetAutoExecute(const Value: Boolean);
    procedure SetTextAfter(const Value: WideString);
    procedure SetTextBefore(const Value: WideString);
  protected
    function GetColumnDisplayClass: TColumnDisplayClass; override;
    function GetColumnStyle: TColumnStyle; override;
  public
    constructor Create(AOwner: TComponent); override;
  	function GetCellEditorClass: TCellEditorClass; override;
    function GetDisplayText(Value: WideString): WideString; override;
    function IsKeyValid(Key: Char): Boolean; override;
    procedure Assign(Source: TPersistent); override;
    procedure BeginEditing; override;
  published
    property AutoExecute: Boolean read FAutoExecute write SetAutoExecute;
    property TextAfter: WideString read FTextAfter write SetTextAfter;
    property TextBefore: WideString read FTextBefore write SetTextBefore;  
  end;
  
  TDBGraphicColumn = class(TDBCustomColumn)
  private
    FMargin: Integer;
    FStrecht: Boolean;
    FBorderWidth: Integer;
    procedure SetMargin(const Value: Integer);
    procedure SetStrecht(const Value: Boolean);
    procedure SetBorderWidth(const Value: Integer);
  protected
    function GetColumnDisplayClass: TColumnDisplayClass; override;
	public
    constructor Create(AOwner: TComponent); override;
  published
    property BorderWidth: Integer read FBorderWidth write SetBorderWidth;
    property Margin: Integer read FMargin write SetMargin;
    property Strecht: Boolean read FStrecht write SetStrecht;
  end;

	TDBComboBoxColumn = class(TDBTextualColumn)
  private
    FImages: TCustomImageList;
    FItems: TStrings;
    FDropDownCount: Integer;
    FStyle: TCompoBoxStyle;
    FShowImages: Boolean;
    procedure SetImages(const Value: TCustomImageList);
    procedure SetItems(const Value: TStrings);
    procedure SetDropDownCount(const Value: Integer);
    procedure SetStyle(const Value: TCompoBoxStyle);
    procedure SetShowImages(const Value: Boolean);
	public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  	function GetCellEditorClass: TCellEditorClass; override;
    procedure Assign(Source: TPersistent); override;
    procedure BeginEditing; override;
	published
    property DropDownCount: Integer read FDropDownCount write SetDropDownCount;
    property Images: TCustomImageList read FImages write SetImages;
    property Items: TStrings read FItems write SetItems;
    property ShowImages: Boolean read FShowImages write SetShowImages;
    property Style: TCompoBoxStyle read FStyle write SetStyle;
  end;

	TLookupColumn = class(TDBComboBoxColumn)
  private
    FListDataSource: TDataSource;
    FListFieldName: string;
    FKeyFieldName: string;
    procedure SetListDataSource(const Value: TDataSource);
    procedure SetListFieldName(const Value: string);
    procedure SetKeyFieldName(const Value: string);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ApplyField(Value: WideString); override;
    procedure LoadItems; virtual;
  published
    property KeyFieldName: string read FKeyFieldName write SetKeyFieldName;
    property ListDataSource: TDataSource read FListDataSource write SetListDataSource;
    property ListFieldName: string read FListFieldName write SetListFieldName;
  end;

	TDBNumericColumn = class(TDBCustomColumn)
  private
    FIncrement: Double;
    FMin: Double;
    FMax: Double;
    FFormatMask: string;
    FTextAfter: WideString;
    FTextBefore: WideString;
    FPrecision: Integer;
    procedure SetFormatMask(const Value: string);
    procedure SetIncrement(const Value: Double);
    procedure SetMax(const Value: Double);
    procedure SetMin(const Value: Double);
    procedure SetTextAfter(const Value: WideString);
    procedure SetTextBefore(const Value: WideString);
    procedure SetPrecision(const Value: Integer);
  protected
  	function GetCellEditorClass: TCellEditorClass; override;
    function GetColumnDisplayClass: TColumnDisplayClass; override;
    function GetColumnStyle: TColumnStyle; override;
  public
    constructor Create(AOwner: TComponent); override;
    function IsKeyValid(Key: Char): Boolean; override;
    function GetDisplayText(Value: WideString): WideString; override;
    procedure Assign(Source: TPersistent); override;
    procedure BeginEditing; override;
    procedure FieldUpdate(AField: TField); override;
  published
    property FormatMask: string read FFormatMask write SetFormatMask;
    property Increment: Double read FIncrement write SetIncrement;
    property Max: Double read FMax write SetMax;
    property Min: Double read FMin write SetMin;
    property Precision: Integer read FPrecision write SetPrecision;
    property TextAfter: WideString read FTextAfter write SetTextAfter;
    property TextBefore: WideString read FTextBefore write SetTextBefore;
  end;

	TDBCheckBoxColumn = class(TDBCustomColumn)
  private
    FValueChecked: WideString;
    FValueUnchecked: WideString;
    procedure SetValueChecked(const Value: WideString);
    procedure SetValueUnchecked(const Value: WideString);
  protected
    function GetColumnDisplayClass: TColumnDisplayClass; override;
    function GetColumnPlayClass: TColumnPlayClass; override;
    function GetColumnStyle: TColumnStyle; override;
    procedure FieldUpdate(AField: TField); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Assign(Source: TPersistent); override;
    procedure ApplyField(Value: WideString); override;
  published
    property ValueChecked: WideString read FValueChecked write SetValueChecked;
    property ValueUnchecked: WideString read FValueUnchecked write SetValueUnchecked;
  end;

	TDBDateColumn = class(TDBCustomColumn)
  private
    FHideWhenEmpty: Boolean;
    FEmptyCaption: WideString;
    procedure SetHideWhenEmpty(const Value: Boolean);
    procedure SetEmptyCaption(const Value: WideString);
  protected
  	function GetCellEditorClass: TCellEditorClass; override;
    function GetColumnDisplayClass: TColumnDisplayClass; override;
    function GetColumnStyle: TColumnStyle; override;
	public
    constructor Create(AOwner: TComponent); override;
    function IsKeyValid(Key: Char): Boolean; override;
    procedure BeginEditing; override;
  published
    property EmptyCaption: WideString read FEmptyCaption write SetEmptyCaption;
    property HideWhenEmpty: Boolean read FHideWhenEmpty write SetHideWhenEmpty;
  end;

  TDBRateColumn = class(TCustomColumn)
  private
    FEmptyGlyph: TBitmap;
    FGlyph: TBitmap;
    FMax: Integer;
    FTransparent: Boolean;
    FHideWhenEmpty: Boolean;
    procedure SetEmptyGlyph(const Value: TBitmap);
    procedure SetGlyph(const Value: TBitmap);
    procedure SetMax(const Value: Integer);
    procedure SetTransparent(const Value: Boolean);
    procedure SetHideWhenEmpty(const Value: Boolean);
  protected
    function GetColumnDisplayClass: TColumnDisplayClass; override;
    procedure DoGlyphChanged(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
  published
    property EmptyGlyph: TBitmap read FEmptyGlyph write SetEmptyGlyph;
    property Glyph: TBitmap read FGlyph write SetGlyph;
    property HideWhenEmpty: Boolean read FHideWhenEmpty write SetHideWhenEmpty;
    property Max: Integer read FMax write SetMax;
    property Transparent: Boolean read FTransparent write SetTransparent;
  end;

	TDBProgressColumn = class(TDBCustomColumn)
  private
    FBorderColor: TColor;
    FHideWhenEmpty: Boolean;
    FMargin: Integer;
    FMax: Integer;
    FProgressColor: TColor;
    FProgressHeight: Integer;
    FProgressStyle: TProgressStyle;
    FShowText: Boolean;
    FTransparent: Boolean;
    procedure SetBorderColor(const Value: TColor);
    procedure SetHideWhenEmpty(const Value: Boolean);
    procedure SetMargin(const Value: Integer);
    procedure SetMax(const Value: Integer);
    procedure SetProgressColor(const Value: TColor);
    procedure SetProgressHeight(const Value: Integer);
    procedure SetProgressStyle(const Value: TProgressStyle);
    procedure SetShowText(const Value: Boolean);
    procedure SetTransparent(const Value: Boolean);
  protected
    function GetColumnDisplayClass: TColumnDisplayClass; override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Assign(Source: TPersistent); override;
  published
    property BorderColor: TColor read FBorderColor write SetBorderColor;
    property HideWhenEmpty: Boolean read FHideWhenEmpty write SetHideWhenEmpty;
    property Margin: Integer read FMargin write SetMargin;
    property Max: Integer read FMax write SetMax;
    property ProgressColor: TColor read FProgressColor write SetProgressColor;
    property ProgressHeight: Integer read FProgressHeight write SetProgressHeight;
    property ProgressStyle: TProgressStyle read FProgressStyle write SetProgressStyle;
    property ShowText: Boolean read FShowText write SetShowText;
    property Transparent: Boolean read FTransparent write SetTransparent;
  end;

  TDBImageColumn = class(TDBCustomColumn)
  private
    FImages: TImageList;
    FTransparent: Boolean;
    procedure SetImages(const Value: TImageList);
    procedure SetTransparent(const Value: Boolean);
  protected
    function GetColumnDisplayClass: TColumnDisplayClass; override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Assign(Source: TPersistent); override;
  published
    property Images: TImageList read FImages write SetImages;
    property Transparent: Boolean read FTransparent write SetTransparent;
  end;

  TDBIncrementColumn = class(TDBCustomColumn)
  protected
    function GetColumnDisplayClass: TColumnDisplayClass; override;
  public
    constructor Create(AOwner: TComponent); override;
  end;

	TDBHtmlColumn = class(TDBCustomColumn)
  private
    FTagBefore: WideString;
    FTagAfter: WideString;
    procedure SetTagAfter(const Value: WideString);
    procedure SetTagBefore(const Value: WideString);
  protected
  	function GetCellEditorClass: TCellEditorClass; override;
    function GetColumnDisplayClass: TColumnDisplayClass; override;
  public
    constructor Create(AOwner: TComponent); override;
    property TagAfter: WideString read FTagAfter write SetTagAfter;
    property TagBefore: WideString read FTagBefore write SetTagBefore;
  end;

implementation

uses DBGridView, SysUtils, DateUtils, Dialogs;

{ TDBColumns }

function TDBColumns.GetItem(Index: Integer): TDBCustomColumn;
begin
  Result := TDBCustomColumn(inherited GetItem(Index));
end;

{ TDBCustomColumn }

constructor TDBCustomColumn.Create(AOwner: TComponent);
begin
  inherited;
  FField := nil;
end;

procedure TDBCustomColumn.SetField(const Value: TField);
begin
  FField := Value;
  if FField <> nil then FFieldName := Value.FieldName;
  Refresh;
end;

procedure TDBCustomColumn.SetFieldName(const Value: string);
var
  AField: TField;
  Grid: TDBGridView;
begin
  AField := nil;
  Grid := TDBGridView(Columns.Owner);
  if Assigned(Grid) and Assigned(Grid.DataLink.DataSet) and
    not (csLoading in Grid.ComponentState) and (Length(Value) > 0) then
      AField := Grid.DataLink.DataSet.FindField(Value); { no exceptions }
  FFieldName := Value;
  SetField(AField);
  FieldUpdate(AField);
end;

procedure TDBCustomColumn.FieldUpdate(AField: TField);
begin
  if AField <> nil then
  begin
    if (Length(Header.Caption) = 0) then AField.DisplayName;
    Alignment := AField.Alignment;
    Visible := AField.Visible;
  end;
end;

procedure TDBCustomColumn.ApplyField(Value: WideString);
begin
  if FField <> nil then FField.AsString := Value;
end;

function TDBCustomColumn.GetIsEditable: Boolean;
begin
  Result := inherited GetIsEditable and GetIsFieldEditable;
end;

function TDBCustomColumn.GetIsFieldEditable: Boolean;
begin
  { some field can't be edited in grid }
  Result := (Field <> nil) and (Field.CanModify) and (Field.IsBlob = False);
end;

{ TLookupColumn }

constructor TLookupColumn.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SetColumnType(ctLookup);
end;

procedure TLookupColumn.ApplyField(Value: WideString);
begin
  Field.AsInteger := StrToInt(ListDataSource.DataSet.Lookup(ListFieldName, Value, KeyFieldName));
end;

destructor TLookupColumn.Destroy;
begin
  inherited Destroy;
end;

procedure TLookupColumn.LoadItems;
begin
  if (Assigned(ListDataSource))
    and (Assigned(ListDataSource.DataSet))
    and (ListDataSource.DataSet.Active)
    and (ListFieldName <> '') then
  begin
    ListDataSource.DataSet.First;
    Items.Clear;
    repeat
      Items.Add(ListDataSource.DataSet.FieldByName(ListFieldName).AsString);
      ListDataSource.DataSet.Next;
    until ListDataSource.DataSet.Eof;
  end;
end;

procedure TLookupColumn.SetKeyFieldName(const Value: string);
begin
  FKeyFieldName := Value;
  Refresh;
  LoadItems;  
end;

procedure TLookupColumn.SetListDataSource(const Value: TDataSource);
begin
  FListDataSource := Value;
  Refresh;
  LoadItems;
end;

procedure TLookupColumn.SetListFieldName(const Value: string);
begin
  FListFieldName := Value;
  Refresh;
  LoadItems;
end;

{ TDBCheckBoxColumn }

constructor TDBCheckBoxColumn.Create(AOwner: TComponent);
begin
  inherited;
  DefaultValue := '';
  FValueChecked := '';
  FValueUnchecked := '';
  SetSortType(stBoolean);
  SetColumnType(ctBoolean);
end;

procedure TDBCheckBoxColumn.Assign(Source: TPersistent);
begin
  inherited;
  if Source is TDBCheckBoxColumn then
  begin
    ValueChecked := TDBCheckBoxColumn(Source).ValueChecked;
    ValueUnchecked := TDBCheckBoxColumn(Source).ValueUnchecked;
  end;
end;

function TDBCheckBoxColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TCheckBoxColumnDisplay;
end;

function TDBCheckBoxColumn.GetColumnPlayClass: TColumnPlayClass;
begin
  Result := TCheckBoxColumnPlay;
end;

procedure TDBCheckBoxColumn.SetValueChecked(const Value: WideString);
begin
  FValueChecked := Value;
  Refresh;
end;

procedure TDBCheckBoxColumn.SetValueUnchecked(const Value: WideString);
begin
  FValueUnchecked := Value;
  Refresh;
end;

procedure TDBCheckBoxColumn.ApplyField(Value: WideString);
begin
  case StrToBool(Value) of
    True: FField.AsString := ValueChecked;
    False: FField.AsString := ValueUnchecked;
  end;
end;

procedure TDBCheckBoxColumn.FieldUpdate(AField: TField);
begin
  inherited;
  if (FField <> nil) and (FField.DataType = ftBoolean) then
  begin
    ValueChecked := 'true';
    ValueUnchecked := 'false';
  end;
end;

function TDBCheckBoxColumn.GetColumnStyle: TColumnStyle;
begin
  Result := [csCanEdit];
end;

{ TDBIncrementColumn }

constructor TDBIncrementColumn.Create(AOwner: TComponent);
begin
  inherited;
  SetColumnType(ctAutoInc);
end;

function TDBIncrementColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TIncrementColumnDisplay;
end;

{ TDBNumericColumn }

constructor TDBNumericColumn.Create(AOwner: TComponent);
begin
  inherited;
  FFormatMask := '';
  FIncrement := 1;
  FMax := 0;
  FMin := 0;
  FTextAfter := '';
  FTextBefore := '';
  DefaultValue := '0';
  SetSortType(stNumeric);
  SetColumnType(ctFloat);
end;

procedure TDBNumericColumn.Assign(Source: TPersistent);
begin
  if Source is TDBNumericColumn then
  begin
    FormatMask := TDBNumericColumn(Source).FormatMask;
    Increment := TDBNumericColumn(Source).Increment;
    Max := TDBNumericColumn(Source).Max;
    Min := TDBNumericColumn(Source).Min;
    Precision := TDBNumericColumn(Source).Precision;
    TextAfter := TDBNumericColumn(Source).TextAfter;
    TextBefore := TDBNumericColumn(Source).TextBefore;
  end;
end;

procedure TDBNumericColumn.BeginEditing;
begin
	with Editor as TSpinEditor do
  begin
    Increment := Self.Increment;
    Max := Self.Max;
    Min := Self.Min;
    Precision := Self.Precision;
  end;
end;

function TDBNumericColumn.GetCellEditorClass: TCellEditorClass;
begin
  Result := TSpinEditor; 
end;

function TDBNumericColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TDBNumericColumnDisplay;
end;

function TDBNumericColumn.IsKeyValid(Key: Char): Boolean;
begin
  Result := Key in ['1'..'9', '0', '-', '+', DecimalSeparator];
end;

function TDBNumericColumn.GetDisplayText(Value: WideString): WideString;
begin
  Result := Value;
end;

procedure TDBNumericColumn.SetFormatMask(const Value: string);
begin
  FFormatMask := Value;
  Refresh;
end;

procedure TDBNumericColumn.SetIncrement(const Value: Double);
begin
  FIncrement := Value;
end;

procedure TDBNumericColumn.SetMax(const Value: Double);
begin
  FMax := Value;
end;

procedure TDBNumericColumn.SetMin(const Value: Double);
begin
  FMin := Value;
end;

procedure TDBNumericColumn.SetTextAfter(const Value: WideString);
begin
  FTextAfter := Value;
  Refresh;
end;

procedure TDBNumericColumn.SetTextBefore(const Value: WideString);
begin
  FTextBefore := Value;
  Refresh;
end;

procedure TDBNumericColumn.SetPrecision(const Value: Integer);
begin
  FPrecision := Value;
end;

procedure TDBNumericColumn.FieldUpdate(AField: TField);
begin
  inherited;
  if AField is TFloatField then
  begin
    FMax := TFloatField(AField).MaxValue;
    FMin := TFloatField(AField).MinValue;
    FPrecision := TFloatField(AField).Precision;
  end;
end;

function TDBNumericColumn.GetColumnStyle: TColumnStyle;
begin
  Result := [csCanEdit, csFitToLargest, csTextFitHint];
end;

{ TDBTextualColumn }

constructor TDBTextualColumn.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FAutoExecute := False;
  FTextAfter := '';
  FTextBefore := '';
  DefaultValue := '';
  Options := Options + [coShowTextFitHint];
end;

procedure TDBTextualColumn.Assign(Source: TPersistent);
begin
  inherited;
  if Source is TDBTextualColumn then
  begin
    AutoExecute := TDBTextualColumn(Source).AutoExecute;
    TextAfter := TDBTextualColumn(Source).TextAfter;
    TextBefore := TDBTextualColumn(Source).TextBefore;
  end;
end;

procedure TDBTextualColumn.BeginEditing;
begin
  inherited;
  Editor.InplaceEditor := True;  
end;

function TDBTextualColumn.GetCellEditorClass: TCellEditorClass;
begin
  Result := TTextualEditor;
end;

function TDBTextualColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TDBTextualColumnDisplay;
end;

function TDBTextualColumn.GetColumnStyle: TColumnStyle;
begin
  Result := [csCanEdit, csFitToLargest, csTextFitHint];
end;

function TDBTextualColumn.GetDisplayText(Value: WideString): WideString;
begin

end;

function TDBTextualColumn.IsKeyValid(Key: Char): Boolean;
begin
  Result := Ord(Key) > 32;
end;

procedure TDBTextualColumn.SetAutoExecute(const Value: Boolean);
begin
  FAutoExecute := Value;
end;

procedure TDBTextualColumn.SetTextAfter(const Value: WideString);
begin
  FTextAfter := Value;
end;

procedure TDBTextualColumn.SetTextBefore(const Value: WideString);
begin
  FTextBefore := Value;
end;

{ TDBComboBoxColumn }

constructor TDBComboBoxColumn.Create(AOwner: TComponent);
begin
  inherited;
  FDropDownCount := 8;
  FItems := TStringList.Create;
  FImages := nil;
  FShowImages := False;
  FStyle := cbsDropDown;
  DefaultValue := '';
end;

destructor TDBComboBoxColumn.Destroy;
begin
  FItems.Free;
  FItems := nil;
  inherited;
end;

procedure TDBComboBoxColumn.Assign(Source: TPersistent);
begin
  inherited;
  if Source is TDBComboBoxColumn then
  begin
    DropDownCount := TDBComboBoxColumn(Source).DropDownCount;
    Items.Assign(TDBComboBoxColumn(Source).Items);
    Style := TDBComboBoxColumn(Source).Style;
  end;
end;

procedure TDBComboBoxColumn.SetDropDownCount(const Value: Integer);
begin
  FDropDownCount := Value;
end;

procedure TDBComboBoxColumn.SetItems(const Value: TStrings);
begin
  FItems.Assign(Value);
end;

procedure TDBComboBoxColumn.SetStyle(const Value: TCompoBoxStyle);
begin
  FStyle := Value;
end;

function TDBComboBoxColumn.GetCellEditorClass: TCellEditorClass;
begin
  Result := TComboBoxEditor;
end;

procedure TDBComboBoxColumn.SetImages(const Value: TCustomImageList);
begin
  FImages := Value;
end;

procedure TDBComboBoxColumn.SetShowImages(const Value: Boolean);
begin
  FShowImages := Value;
end;

procedure TDBComboBoxColumn.BeginEditing;
begin
  with Editor as TComboBoxEditor do
  begin
    Items.Assign(Self.Items);
    Images := Self.Images;
    ShowImages := Self.ShowImages;;
    DropDownCount := Self.DropDownCount;
    if Self.Style = cbsDropDownList then Style := dsDropDownList else Style := dsDropDown;
  end;
end;

{ TDBDateColumn }

procedure TDBDateColumn.BeginEditing;
begin
	with Editor as TDatePickerEditor do
  begin
    Style := dsDropDown;
  end;
end;

constructor TDBDateColumn.Create(AOwner: TComponent);
begin
  inherited;
  DefaultValue := DateTimeToStr(Today);
  SetSortType(stDate);
  SetColumnType(ctDate);
end;

function TDBDateColumn.GetCellEditorClass: TCellEditorClass;
begin
  Result := TDatePickerEditor;
end;

function TDBDateColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TDBDateColumnDisplay;
end;

function TDBDateColumn.GetColumnStyle: TColumnStyle;
begin
  Result := [csCanEdit, csFitToLargest, csTextFitHint];
end;

function TDBDateColumn.IsKeyValid(Key: Char): Boolean;
begin
  Result := Key in ['1'..'9', '0', DateSeparator];
end;

procedure TDBDateColumn.SetEmptyCaption(const Value: WideString);
begin
  FEmptyCaption := Value;
end;

procedure TDBDateColumn.SetHideWhenEmpty(const Value: Boolean);
begin
  FHideWhenEmpty := Value;
	Refresh;
end;

{ TDBProgressColumn }

constructor TDBProgressColumn.Create(AOwner: TComponent);
begin
  inherited;
  FBorderColor := clGray;
  FMargin := 2;
  FMax := 100;
  FProgressColor := clHighlight;
  FProgressHeight := 0;
  FTransparent := False;
  DefaultValue := '0';
  SetSortType(stNumeric);
  SetColumnType(ctFloat);
end;

procedure TDBProgressColumn.Assign(Source: TPersistent);
begin
  inherited;
  if Source is TDBProgressColumn then
  begin
    BorderColor := TDBProgressColumn(Source).BorderColor;
    Margin := TDBProgressColumn(Source).Margin;
    Max := TDBProgressColumn(Source).Max;
    ProgressColor := TDBProgressColumn(Source).ProgressColor;
    ProgressStyle := TDBProgressColumn(Source).ProgressStyle;
    ShowText := TDBProgressColumn(Source).ShowText;
  end;
end;

procedure TDBProgressColumn.SetBorderColor(const Value: TColor);
begin
  FBorderColor := Value;
end;

procedure TDBProgressColumn.SetHideWhenEmpty(const Value: Boolean);
begin
  FHideWhenEmpty := Value;
	Refresh;
end;

procedure TDBProgressColumn.SetProgressColor(const Value: TColor);
begin
  FProgressColor := Value;
	Refresh;
end;

procedure TDBProgressColumn.SetProgressHeight(const Value: Integer);
begin
  FProgressHeight := Value;
	Refresh;
end;

procedure TDBProgressColumn.SetMargin(const Value: Integer);
begin
  FMargin := Value;
end;

procedure TDBProgressColumn.SetMax(const Value: Integer);
begin
  FMax := Value;
end;

procedure TDBProgressColumn.SetProgressStyle(const Value: TProgressStyle);
begin
  FProgressStyle := Value;
  Refresh;
end;

procedure TDBProgressColumn.SetShowText(const Value: Boolean);
begin
  FShowText := Value;
end;

procedure TDBProgressColumn.SetTransparent(const Value: Boolean);
begin
  FTransparent := Value;
end;

function TDBProgressColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TDBProgressColumnDisplay;
end;

{ TDBGraphicColumn }

constructor TDBGraphicColumn.Create(AOwner: TComponent);
begin
  inherited;
  FBorderWidth := 1;
  FMargin := 4;
  FStrecht := False;
  DefaultValue := '';
  SetSortType(stAlphabetic);
  SetColumnType(ctGraphic);
end;

function TDBGraphicColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TDBGraphicColumnDisplay;
end;

procedure TDBGraphicColumn.SetBorderWidth(const Value: Integer);
begin
  FBorderWidth := Value;
  Refresh;
end;

procedure TDBGraphicColumn.SetMargin(const Value: Integer);
begin
  FMargin := Value;
  Refresh;
end;

procedure TDBGraphicColumn.SetStrecht(const Value: Boolean);
begin
  FStrecht := Value;
  Refresh;
end;

{ TDBRateColumn }

constructor TDBRateColumn.Create(AOwner: TComponent);
begin
  inherited;
  FEmptyGlyph := TBitmap.Create;
  FEmptyGlyph.OnChange := DoGlyphChanged;
  FGlyph := TBitmap.Create;
  FGlyph.OnChange := DoGlyphChanged;
  FMax := 5;
  FTransparent := False;
  DefaultValue := '0';
  SetSortType(stNumeric);
  SetColumnType(ctInteger);
end;

destructor TDBRateColumn.Destroy;
begin
  FEmptyGlyph.Free;
  FGlyph.Free;
  inherited;
end;

procedure TDBRateColumn.Assign(Source: TPersistent);
begin
  inherited;
  if Source is TDBRateColumn then
  begin
    EmptyGlyph.Assign(TDBRateColumn(Source).EmptyGlyph);
    Glyph.Assign(TDBRateColumn(Source).Glyph);
    Max := TDBRateColumn(Source).Max;
    Transparent := TDBRateColumn(Source).Transparent;
  end;
end;

procedure TDBRateColumn.SetEmptyGlyph(const Value: TBitmap);
begin
  FEmptyGlyph.Assign(Value);
end;

procedure TDBRateColumn.SetGlyph(const Value: TBitmap);
begin
  FGlyph.Assign(Value);
end;

procedure TDBRateColumn.SetHideWhenEmpty(const Value: Boolean);
begin
  FHideWhenEmpty := Value;
  Refresh;
end;

procedure TDBRateColumn.SetMax(const Value: Integer);
begin
  if FMax <> Value then
  begin
	  FMax := Value;
	  Refresh;
  end;
end;

procedure TDBRateColumn.SetTransparent(const Value: Boolean);
begin
  FTransparent := Value;
  Refresh;
end;

procedure TDBRateColumn.DoGlyphChanged(Sender: TObject);
begin
	if FTransparent then
  begin
    (Sender as TBitmap).TransparentColor := (Sender as TBitmap).Canvas.Pixels[0, (Sender as TBitmap).Height - 1];
    (Sender as TBitmap).Transparent := True;
  end;
end;

function TDBRateColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TDBRateColumnDisplay;
end;

{ TDBImageColumn }

constructor TDBImageColumn.Create(AOwner: TComponent);
begin
  inherited;
  FTransparent := True;
  DefaultValue := '0';
  SetSortType(stNumeric);
  SetColumnType(ctInteger);
end;

procedure TDBImageColumn.Assign(Source: TPersistent);
begin
  inherited;
  if Source is TDBImageColumn then
  begin
    Images := TDBImageColumn(Source).Images;
  end;
end;

procedure TDBImageColumn.SetImages(const Value: TImageList);
begin
  FImages := Value;
end;

procedure TDBImageColumn.SetTransparent(const Value: Boolean);
begin
  FTransparent := Value;
end;

function TDBImageColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TDBImageColumnDisplay;
end;

{ TDBHtmlColumn }

constructor TDBHtmlColumn.Create(AOwner: TComponent);
begin
  inherited;
  FTagAfter := '';
  FTagBefore := '';
  SetSortType(stAlphabetic);
  SetColumnType(ctString);
end;

function TDBHtmlColumn.GetCellEditorClass: TCellEditorClass;
begin
  Result := nil;
end;

function TDBHtmlColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TDBHtmlColumnDisplay;
end;

procedure TDBHtmlColumn.SetTagAfter(const Value: WideString);
begin
  FTagAfter := Value;
  Refresh;
end;

procedure TDBHtmlColumn.SetTagBefore(const Value: WideString);
begin
  FTagBefore := Value;
  Refresh;
end;

end.
