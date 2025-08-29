{
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005 
}

unit ColumnClasses;

interface

uses                           
  Classes, Graphics, Controls, Columns, CellEditors, SysUtils,
  DateUtils, ImgList;

type
  TCheckBoxColumn = class(TCustomColumn)
  protected
    function GetColumnDisplayClass: TColumnDisplayClass; override;
    function GetColumnPlayClass: TColumnPlayClass; override;
    function GetColumnStyle: TColumnStyle; override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Assign(Source: TPersistent); override;
  end;

  THtmlColumn = class(TCustomColumn)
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

  TImageColumn = class(TCustomColumn)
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

  TProgressStyle = (psSolid, psGradient, psCylinder);

  TProgressColumn = class(TCustomColumn)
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

  TRateColumn = class(TCustomColumn)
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

  TTextualColumn = class(TCustomColumn)
  private
    FTextAfter: WideString;
    FTextBefore: WideString;
    FAutoExecute: Boolean;
    procedure SetTextAfter(const Value: WideString);
    procedure SetTextBefore(const Value: WideString);
    procedure SetAutoExecute(const Value: Boolean);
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

  TCompoBoxStyle = (cbsDropDown, cbsDropDownList);

  TComboBoxColumn = class(TTextualColumn)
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
  protected
    function GetColumnDisplayClass: TColumnDisplayClass; override;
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

  TIncrementColumn = class(TCustomColumn)
  protected
    function GetColumnDisplayClass: TColumnDisplayClass; override;
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TNumericColumn = class(TCustomColumn)
  private
    FFormatMask: string;
    FMin: Integer;
    FMax: Integer;
    FTextAfter: WideString;
    FIncrement: Double;
    FTextBefore: WideString;
    procedure SetFormatMask(const Value: string);
    procedure SetMax(const Value: Integer);
    procedure SetMin(const Value: Integer);
    procedure SetTextAfter(const Value: WideString);
    procedure SetIncrement(const Value: Double);
    procedure SetTextBefore(const Value: WideString);
  protected
  	function GetCellEditorClass: TCellEditorClass; override;
    function GetColumnDisplayClass: TColumnDisplayClass; override;
    function GetColumnStyle: TColumnStyle; override;
	public
    constructor Create(AOwner: TComponent); override;
    function GetDisplayText(Value: WideString): WideString; override;
    function IsKeyValid(Key: Char): Boolean; override;
    procedure Assign(Source: TPersistent); override;
    procedure BeginEditing; override;
	published
    property FormatMask: string read FFormatMask write SetFormatMask;
    property Increment: Double read FIncrement write SetIncrement;
    property Max: Integer read FMax write SetMax;
    property Min: Integer read FMin write SetMin;
    property TextAfter: WideString read FTextAfter write SetTextAfter;
    property TextBefore: WideString read FTextBefore write SetTextBefore;
  end;

  TDateColumn = class(TCustomColumn)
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

  TGraphicColumn = class(TCustomColumn)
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

implementation

uses
  GridView, Dialogs, GridCommon, Displays;

{ TCheckBoxColumn }

constructor TCheckBoxColumn.Create(AOwner: TComponent);
begin
  inherited;
  DefaultValue := '';
  SetColumnType(ctBoolean);
  SetSortType(stBoolean);
end;

procedure TCheckBoxColumn.Assign(Source: TPersistent);
begin
  inherited;

end;

function TCheckBoxColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TCheckBoxColumnDisplay;
end;

function TCheckBoxColumn.GetColumnPlayClass: TColumnPlayClass;
begin
  Result := TCheckBoxColumnPlay;
end;

function TCheckBoxColumn.GetColumnStyle: TColumnStyle;
begin
  Result := [csCanEdit, csFitToLargest, csTextFitHint];
end;

{ THtmlColumn }

constructor THtmlColumn.Create(AOwner: TComponent);
begin
  inherited;
  FTagAfter := '';
  FTagBefore := '';
  SetSortType(stAlphabetic);
  SetColumnType(ctString);
end;

function THtmlColumn.GetCellEditorClass: TCellEditorClass;
begin
  Result := nil;
end;

function THtmlColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := THtmlColumnDisplay;
end;

procedure THtmlColumn.SetTagAfter(const Value: WideString);
begin
  FTagAfter := Value;
  Refresh;
end;

procedure THtmlColumn.SetTagBefore(const Value: WideString);
begin
  FTagBefore := Value;
  Refresh;
end;

{ TImageColumn }

constructor TImageColumn.Create(AOwner: TComponent);
begin
  inherited;
  FTransparent := True;
  DefaultValue := '0';
  SetSortType(stNumeric);
  SetColumnType(ctInteger);
end;

procedure TImageColumn.Assign(Source: TPersistent);
begin
  inherited;
  if Source is TImageColumn then
  begin
    Images := TImageColumn(Source).Images;
  end;
end;

procedure TImageColumn.SetImages(const Value: TImageList);
begin
  FImages := Value;
end;

procedure TImageColumn.SetTransparent(const Value: Boolean);
begin
  FTransparent := Value;
end;

function TImageColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TImageColumnDisplay;
end;

{ TProgressColumn }

constructor TProgressColumn.Create(AOwner: TComponent);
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

procedure TProgressColumn.Assign(Source: TPersistent);
begin
  inherited;
  if Source is TProgressColumn then
  begin
    BorderColor := TProgressColumn(Source).BorderColor;
    Margin := TProgressColumn(Source).Margin;
    Max := TProgressColumn(Source).Max;
    ProgressColor := TProgressColumn(Source).ProgressColor;
    ProgressStyle := TProgressColumn(Source).ProgressStyle;
    ShowText := TProgressColumn(Source).ShowText;
  end;
end;

procedure TProgressColumn.SetBorderColor(const Value: TColor);
begin
  FBorderColor := Value;
end;

procedure TProgressColumn.SetHideWhenEmpty(const Value: Boolean);
begin
  FHideWhenEmpty := Value;
	Refresh(gaBody);
end;

procedure TProgressColumn.SetProgressColor(const Value: TColor);
begin
  FProgressColor := Value;
	Refresh(gaBody);
end;

procedure TProgressColumn.SetProgressHeight(const Value: Integer);
begin
  FProgressHeight := Value;
	Refresh(gaBody);
end;

procedure TProgressColumn.SetMargin(const Value: Integer);
begin
  FMargin := Value;
end;

procedure TProgressColumn.SetMax(const Value: Integer);
begin
  FMax := Value;
end;

procedure TProgressColumn.SetProgressStyle(const Value: TProgressStyle);
begin
  FProgressStyle := Value;
  Refresh(gaBody);
end;

procedure TProgressColumn.SetShowText(const Value: Boolean);
begin
  FShowText := Value;
end;

procedure TProgressColumn.SetTransparent(const Value: Boolean);
begin
  FTransparent := Value;
end;

function TProgressColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TProgressColumnDisplay;
end;

{ TRateColumn }

constructor TRateColumn.Create(AOwner: TComponent);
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

destructor TRateColumn.Destroy;
begin
  FEmptyGlyph.Free;
  FGlyph.Free;
  inherited;
end;

procedure TRateColumn.Assign(Source: TPersistent);
begin
  inherited;
  if Source is TRateColumn then
  begin
    EmptyGlyph.Assign(TRateColumn(Source).EmptyGlyph);
    Glyph.Assign(TRateColumn(Source).Glyph);
    Max := TRateColumn(Source).Max;
    Transparent := TRateColumn(Source).Transparent;
  end;
end;

procedure TRateColumn.SetEmptyGlyph(const Value: TBitmap);
begin
  FEmptyGlyph.Assign(Value);
end;

procedure TRateColumn.SetGlyph(const Value: TBitmap);
begin
  FGlyph.Assign(Value);
end;

procedure TRateColumn.SetHideWhenEmpty(const Value: Boolean);
begin
  FHideWhenEmpty := Value;
  Refresh(gaBody);
end;

procedure TRateColumn.SetMax(const Value: Integer);
begin
  if FMax <> Value then
  begin
	  FMax := Value;
	  Refresh(gaBody);
  end;
end;

procedure TRateColumn.SetTransparent(const Value: Boolean);
begin
  FTransparent := Value;
  Refresh(gaBody);
end;

procedure TRateColumn.DoGlyphChanged(Sender: TObject);
begin
	if FTransparent then
  begin
    (Sender as TBitmap).TransparentColor := (Sender as TBitmap).Canvas.Pixels[0, (Sender as TBitmap).Height - 1];
    (Sender as TBitmap).Transparent := True;
  end;
end;

function TRateColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TRateColumnDisplay;
end;

{ TTextualColumn }

constructor TTextualColumn.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FAutoExecute := False;
  FTextAfter := '';
  FTextBefore := '';
  DefaultValue := '';
  Options := Options + [coShowTextFitHint];
end;

function TTextualColumn.GetDisplayText(Value: WideString): WideString;
begin
  Result := FTextAfter + Value + FTextBefore;
end;

procedure TTextualColumn.Assign(Source: TPersistent);
begin
  inherited;
  if Source is TTextualColumn then
  begin
    AutoExecute := TTextualColumn(Source).AutoExecute;
    TextAfter := TTextualColumn(Source).TextAfter;
    TextBefore := TTextualColumn(Source).TextBefore;
  end;
end;

procedure TTextualColumn.SetAutoExecute(const Value: Boolean);
begin
  FAutoExecute := Value;
end;

procedure TTextualColumn.SetTextAfter(const Value: WideString);
begin
  FTextAfter := Value;
end;

procedure TTextualColumn.SetTextBefore(const Value: WideString);
begin
  FTextBefore := Value;
end;

function TTextualColumn.GetCellEditorClass: TCellEditorClass;
begin
  Result := TTextualEditor;
end;

function TTextualColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TTextualColumnDisplay;
end;

function TTextualColumn.IsKeyValid(Key: Char): Boolean;
begin
  Result := Ord(Key) > 32;
end;

function TTextualColumn.GetColumnStyle: TColumnStyle;
begin
  Result := [csCanEdit, csFitToLargest, csTextFitHint];
end;

procedure TTextualColumn.BeginEditing;
begin
  inherited;
  Editor.InplaceEditor := True;
end;

{ TComboBoxColumn }

constructor TComboBoxColumn.Create(AOwner: TComponent);
begin
  inherited;
  FDropDownCount := 8;
  FItems := TStringList.Create;
  FImages := nil;
  FShowImages := False;
  FStyle := cbsDropDown;
  DefaultValue := '';
end;

destructor TComboBoxColumn.Destroy;
begin
  FItems.Free;
  FItems := nil;
  inherited;
end;

procedure TComboBoxColumn.Assign(Source: TPersistent);
begin
  inherited;
  if Source is TComboBoxColumn then
  begin
    DropDownCount := TComboBoxColumn(Source).DropDownCount;
    Items.Assign(TComboBoxColumn(Source).Items);
    Style := TComboBoxColumn(Source).Style;
  end;
end;

procedure TComboBoxColumn.SetDropDownCount(const Value: Integer);
begin
  FDropDownCount := Value;
end;

procedure TComboBoxColumn.SetItems(const Value: TStrings);
begin
  FItems.Assign(Value);
end;

procedure TComboBoxColumn.SetStyle(const Value: TCompoBoxStyle);
begin
  FStyle := Value;
end;

function TComboBoxColumn.GetCellEditorClass: TCellEditorClass;
begin
  Result := TComboBoxEditor;
end;

procedure TComboBoxColumn.SetImages(const Value: TCustomImageList);
begin
  FImages := Value;
end;

procedure TComboBoxColumn.SetShowImages(const Value: Boolean);
begin
  FShowImages := Value;
end;

function TComboBoxColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TTextualColumnDisplay;
end;

procedure TComboBoxColumn.BeginEditing;
begin
  inherited;
  with Editor as TComboBoxEditor do
  begin
    Items.Assign(Self.Items);
    Images := Self.Images;
    ShowImages := Self.ShowImages;;
    DropDownCount := Self.DropDownCount;
    if Self.Style = cbsDropDownList then Style := dsDropDownList else Style := dsDropDown;
  end;
end;

{ TNumericColumn }

constructor TNumericColumn.Create(AOwner: TComponent);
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

procedure TNumericColumn.Assign(Source: TPersistent);
begin
  inherited;
  if Source is TNumericColumn then
  begin
    FormatMask := TNumericColumn(Source).FormatMask;
    Increment := TNumericColumn(Source).Increment;
    Max := TNumericColumn(Source).Max;
    Min := TNumericColumn(Source).Min;
    TextAfter := TNumericColumn(Source).TextAfter;
    TextBefore := TNumericColumn(Source).TextBefore;
  end;
end;

procedure TNumericColumn.SetFormatMask(const Value: string);
begin
  FFormatMask := Value;
end;

procedure TNumericColumn.SetMax(const Value: Integer);
begin
  FMax := Value;
end;

procedure TNumericColumn.SetMin(const Value: Integer);
begin
  FMin := Value;
end;

function TNumericColumn.GetCellEditorClass: TCellEditorClass;
begin
  Result := TSpinEditor;
end;

function TNumericColumn.GetDisplayText(Value: WideString): WideString;
begin
 	if FormatMask <> ''	then Result := FormatFloat(FormatMask, StrToFloat(Value)) + TextAfter
   	else Result := Value + TextAfter;
end;

procedure TNumericColumn.SetTextAfter(const Value: WideString);
begin
  FTextAfter := Value;
  Refresh(gaBody);  
end;

procedure TNumericColumn.SetTextBefore(const Value: WideString);
begin
  FTextBefore := Value;
  Refresh(gaBody);
end;

function TNumericColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TNumericColumnDisplay;
end;

function TNumericColumn.IsKeyValid(Key: Char): Boolean;
begin
  Result := Key in ['1'..'9', '0', '-', '+', DecimalSeparator];
end;

procedure TNumericColumn.BeginEditing;
begin
  inherited;
	with Editor as TSpinEditor do
  begin
    Increment := Self.Increment;
    Max := Self.Max;
    Min := Self.Min;
  end;
end;

procedure TNumericColumn.SetIncrement(const Value: Double);
begin
  FIncrement := Value;
end;

function TNumericColumn.GetColumnStyle: TColumnStyle;
begin
  Result := [csCanEdit, csFitToLargest, csTextFitHint];
end;

{ TDateColumn }

procedure TDateColumn.BeginEditing;
begin
  inherited;
	with Editor as TDatePickerEditor do
  begin
    Style := dsDropDown;
  end;
end;

constructor TDateColumn.Create(AOwner: TComponent);
begin
  inherited;
  DefaultValue := DateTimeToStr(Today);
  SetSortType(stDate);
  SetColumnType(ctDate);
end;

function TDateColumn.GetCellEditorClass: TCellEditorClass;
begin
  Result := TDatePickerEditor;
end;

function TDateColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TDateColumnDisplay;
end;

function TDateColumn.GetColumnStyle: TColumnStyle;
begin
  Result := [csCanEdit, csFitToLargest, csTextFitHint];
end;

function TDateColumn.IsKeyValid(Key: Char): Boolean;
begin
  Result := Key in ['1'..'9', '0', DateSeparator];
end;

procedure TDateColumn.SetEmptyCaption(const Value: WideString);
begin
  FEmptyCaption := Value;
end;

procedure TDateColumn.SetHideWhenEmpty(const Value: Boolean);
begin
  FHideWhenEmpty := Value;
	Refresh(gaBody);
end;

{ TIncrementColumn }

constructor TIncrementColumn.Create(AOwner: TComponent);
begin
  inherited;
  SetColumnType(ctAutoInc);
end;

function TIncrementColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TIncrementColumnDisplay;
end;

{ TGraphicColumn }

constructor TGraphicColumn.Create(AOwner: TComponent);
begin
  inherited;
  FBorderWidth := 1;
  FMargin := 4;
  FStrecht := False;
  DefaultValue := '';
  SetSortType(stAlphabetic);
  SetColumnType(ctGraphic);
end;

function TGraphicColumn.GetColumnDisplayClass: TColumnDisplayClass;
begin
  Result := TGraphicColumnDisplay;
end;

procedure TGraphicColumn.SetBorderWidth(const Value: Integer);
begin
  FBorderWidth := Value;
  Refresh;
end;

procedure TGraphicColumn.SetMargin(const Value: Integer);
begin
  FMargin := Value;
  Refresh;
end;

procedure TGraphicColumn.SetStrecht(const Value: Boolean);
begin
  FStrecht := Value;
  Refresh;
end;

end.
