{
  PropertiesView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit PropertyItemClasses;

interface

uses
  Types, Graphics, Classes, Controls, Messages, PropertyItems, PropertiesView,
  ExtCtrls, CellEditors, Dialogs, SharedCommon;

type
  TButtonsAlignment = (baLeftJustify, baRightJustify);
  TComboBoxStyle = (cbDropDown, cbDropDownList);
  TColorKind = (ckDelphi, ckWeb);
	TCheckBoxTextKind = (tkTrueFalse, tkYesNo, tkEnabledDisabled, tkCustom);
  TCheckBoxStyle = (bsButton, bsCheckMark);

  TCustomTextualItem = class(TCustomPropertyItem)
  protected
    function GetItemEditorClass: TCellEditorClass; override;
    function PreviewAvailable: Boolean; override;
  public
    function IsEditable: Boolean; override;
    procedure BeginEditing; override;
  end;

  TTextualItem = class(TCustomTextualItem)
  private
    FValue: WideString;
    FPasswordChar: Char;
    procedure SetPasswordChar(const Value: Char);
  protected
    function GetAsFloat: Double; override;
    function GetAsInteger: Integer; override;
    function GetAsString: WideString; override;
    function GetItemDisplayClass: TItemDisplayClass; override;
    procedure SetAsFloat(const Value: Double); override;
    procedure SetAsInteger(const Value: Integer); override;
    procedure SetAsString(const Value: WideString); override;
  public
    constructor Create(AOwner: TComponent); override;
  published
    property PasswordChar: Char read FPasswordChar write SetPasswordChar default #0;
  end;

  TToolbarItem = class;
  TToolbarItemButtons = class;

  TToolbarItemButton = class(TCollectionItem)
  private
    FChecked: Boolean;
    FCollection: TToolbarItemButtons;
    FGlyph: TBitmap;
    FText: WideString;
    FAutoCheck: Boolean;
    FDivider: Boolean;
    procedure SetGlyph(const Value: TBitmap);
    procedure SetChecked(const Value: Boolean);
    procedure SetAutoCheck(const Value: Boolean);
    procedure SetDivider(const Value: Boolean);
  protected
    procedure DoGlyphChange(Sender: TObject);
  public
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
  published
    property AutoCheck: Boolean read FAutoCheck write SetAutoCheck;
    property Checked: Boolean read FChecked write SetChecked;
    property Divider: Boolean read FDivider write SetDivider;
    property Glyph: TBitmap read FGlyph write SetGlyph;
    property Text: WideString read FText write FText;
  end;

  TToolbarItemButtons = class(TCollection)
  private
    FCheckedCount: Integer;
    FOwner: TToolbarItem;
    function GetItem(Index: Integer): TToolbarItemButton;
    procedure SetItem(Index: Integer; const Value: TToolbarItemButton);
    procedure CheckButton(Button: TToolbarItemButton; Value: Boolean);
  protected
    function GetOwner: TPersistent; override;
  public
    constructor Create(AOwner: TToolbarItem);
    function Add: TToolbarItemButton;
    property Items[Index: Integer]: TToolbarItemButton read GetItem write SetItem; default;
  end;

  TToolbarItem = class(TCustomPropertyItem)
  private
    FAllowAllUp: Boolean;
    FButtons: TToolbarItemButtons;
    FGrouped: Boolean;
    FShowText: Boolean;
    FAlignment: TButtonsAlignment;
    FButtonWidth: Integer;
    FDrawBackground: Boolean;
    FHint: string;
    function GetCount: Integer;
    function GetChecked(Index: Integer): Boolean;
    procedure SetShowText(const Value: Boolean);
    procedure SetButtons(const Value: TToolbarItemButtons);
    procedure SetAlignment(const Value: TButtonsAlignment);
    procedure SetButtonWidth(const Value: Integer);
    procedure SetDrawBackground(const Value: Boolean);
   // procedure SetHint(const Value: string);
  protected
    function GetAsString: WideString; override;
    function GetItemDisplayClass: TItemDisplayClass; override;
    procedure CreateButtons; virtual;
    procedure SetAsString(const Value: WideString); override;
    procedure SetChecked(Index: Integer; const Value: Boolean); virtual;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function AddButton(Text: WideString; AutoCheck: Boolean = True): TToolbarItemButton;
    procedure ButtonClick(Index: Integer);
    procedure RefreshButton(Index: Integer);
    property Checked[Index: Integer]: Boolean read GetChecked write SetChecked;
    property Count: Integer read GetCount;
  published
    property Alignment: TButtonsAlignment read FAlignment write SetAlignment;
    property AllowAllUp: Boolean read FAllowAllUp write FAllowAllUp;
    property Buttons: TToolbarItemButtons read FButtons write SetButtons;
    property ButtonWidth: Integer read FButtonWidth write SetButtonWidth;
    property Grouped: Boolean read FGrouped write FGrouped;
//    property Hint: string read FHint write SetHint;
    property DrawBackground: Boolean read FDrawBackground write SetDrawBackground;
    property ShowText: Boolean read FShowText write SetShowText;
  end;

  TCheckBoxItem = class(TToolbarItem)
  private
    FTextKind: TCheckBoxTextKind;
    FFalseText: WideString;
    FTrueText: WideString;
    FStyle: TCheckBoxStyle;
    FFlatStyle: Boolean;
    procedure SetTextKind(const Value: TCheckBoxTextKind);
    procedure SetFalseText(const Value: WideString);
    procedure SetTrueText(const Value: WideString);
    procedure SetStyle(const Value: TCheckBoxStyle);
    procedure SetFlatStyle(const Value: Boolean);
  protected
    function GetAsBoolean: Boolean; override;
    function GetAsString: WideString; override;
    function GetItemDisplayClass: TItemDisplayClass; override;
    procedure SetAsBoolean(const Value: Boolean); override;
    procedure SetAsString(const Value: WideString); override;
    procedure SetChecked(Index: Integer; const Value: Boolean); override;
    procedure CreateButtons; override;
  public
    constructor Create(AOwner: TComponent); override;
	published
    property FalseText: WideString read FFalseText write SetFalseText;
    property FlatStyle: Boolean read FFlatStyle write SetFlatStyle;
    property Style: TCheckBoxStyle read FStyle write SetStyle;
    property TextKind: TCheckBoxTextKind read FTextKind write SetTextKind;
    property TrueText: WideString read FTrueText write SetTrueText;
  end;

  TExecuteItem = class(TTextualItem)
  private
    FGlyph: TBitmap;
    FTransparentColor: TColor;
    FOnExecute: TNotifyEvent;
    procedure SetGlyph(const Value: TBitmap);
    procedure SetTransparentColor(const Value: TColor);
    procedure DoExecute;
  protected
    function GetItemEditorClass: TCellEditorClass; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure BeginEditing; override;
    procedure DoEditorButtonClick(Sender: TObject); dynamic;
    property OnExecute: TNotifyEvent read FOnExecute write FOnExecute;
  published
    property Glyph: TBitmap read FGlyph write SetGlyph;
    property TransparentColor: TColor read FTransparentColor write SetTransparentColor;
  end;

  TImageItem = class(TExecuteItem)
  protected
    function GetItemEditorClass: TCellEditorClass; override;
  end;

  TMemoItem = class(TCustomTextualItem)
  private
    FLines: TStrings;
    FMultiLineSymbol: Boolean;
    procedure SetLines(const Value: TStrings);
    procedure SetMultiLineSymbol(const Value: Boolean);
  protected
    function GetAsFloat: Double; override;
    function GetAsInteger: Integer; override;
    function GetAsString: WideString; override;
    function GetItemDisplayClass: TItemDisplayClass; override;
    function GetItemEditorClass: TCellEditorClass; override;
    procedure SetAsFloat(const Value: Double); override;
    procedure SetAsInteger(const Value: Integer); override;
    procedure SetAsString(const Value: WideString); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property Lines: TStrings read FLines write SetLines;
    property MultiLineSymbol: Boolean read FMultiLineSymbol write SetMultiLineSymbol;
  end;

  TAlignmentItem = class(TToolbarItem)
  protected
    procedure CreateButtons; override;
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TVertAlignmentItem = class(TToolbarItem)
  protected
    procedure CreateButtons; override;
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TComboBoxItem = class(TTextualItem)
  private
    FLines: TStrings;
    FStyle: TComboBoxStyle;
    FItemIndex: Integer;
    FDropDownCount: Integer;
    procedure SetLines(const Value: TStrings);
    procedure SetStyle(const Value: TComboBoxStyle);
    procedure SetItemIndex(const Value: Integer);
    procedure SetDropDownCount(const Value: Integer);
  protected
    function GetItemEditorClass: TCellEditorClass; override;
    procedure DoEditorPopupClose(Sender: TObject);
    procedure SetAsString(const Value: WideString); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure BeginEditing; override;
    procedure EndEditing; override;
  published
    property DropDownCount: Integer read FDropDownCount write SetDropDownCount;
    property ItemIndex: Integer read FItemIndex write SetItemIndex;
  	property Lines: TStrings read FLines write SetLines;
    property Style: TComboBoxStyle read FStyle write SetStyle;
  end;

  TFontNameItem = class(TComboBoxItem)
  protected
    function GetItemDisplayClass: TItemDisplayClass; override;
    function GetItemEditorClass: TCellEditorClass; override;
  public
    procedure BeginEditing; override;
  end;

  TColorItem = class(TTextualItem)
  private
    FColorKind: TColorKind;
    FUseColorNames: Boolean;
    procedure SetColorKind(const Value: TColorKind);
    procedure SetUseColorNames(const Value: Boolean);
  protected
    function GetItemDisplayClass: TItemDisplayClass; override;
    function GetItemEditorClass: TCellEditorClass; override;
    { values }
  public
    constructor Create(AOwner: TComponent); override;
    procedure BeginEditing; override;
  published
  	property ColorKind: TColorKind read FColorKind write SetColorKind;
    property UseColorNames: Boolean read FUseColorNames write SetUseColorNames;
  end;

  TDateItem = class(TTextualItem)
  protected
    function GetItemEditorClass: TCellEditorClass; override;
  end;

  TSpinItem = class(TTextualItem)
  private
    FValue: Double;
    FMax: Double;
    FMin: Double;
    FIncrement: Double;
    procedure SetIncrement(const Value: Double);
    procedure SetMax(const Value: Double);
    procedure SetMin(const Value: Double);
  protected
    function GetAsFloat: Double; override;
    function GetAsInteger: Integer; override;
    function GetAsString: WideString; override;
    function GetItemEditorClass: TCellEditorClass; override;
    procedure SetAsFloat(const Value: Double); override;
    procedure SetAsInteger(const Value: Integer); override;
    procedure SetAsString(const Value: WideString); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure BeginEditing; override;
  published
    property Max: Double read FMax write SetMax;
    property Min: Double read FMin write SetMin;
    property Increment: Double read FIncrement write SetIncrement;
  end;

  TTrackBarItem = class(TCustomPropertyItem)
  private
    FMargin: Integer;
    FMin: Integer;
    FPosition: Integer;
    FMax: Integer;
    FShowText: Boolean;
    FTextAfter: WideString;
    procedure SetMargin(const Value: Integer);
    procedure SetMax(const Value: Integer);
    procedure SetMin(const Value: Integer);
    procedure SetPosition(const Value: Integer);
    procedure SetShowText(const Value: Boolean);
    procedure SetTextAfter(const Value: WideString);
  protected
    function GetAsFloat: Double; override;
    function GetAsInteger: Integer; override;
    function GetAsString: WideString; override;
    function GetItemDisplayClass: TItemDisplayClass; override;
    procedure SetAsFloat(const Value: Double); override;
    procedure SetAsInteger(const Value: Integer); override;
    procedure SetAsString(const Value: WideString); override;
  public
    constructor Create(AOwner: TComponent); override;
  published
    property Margin: Integer read FMargin write SetMargin;
    property Max: Integer read FMax write SetMax;
    property Min: Integer read FMin write SetMin;
    property Position: Integer read FPosition write SetPosition;
    property ShowText: Boolean read FShowText write SetShowText;
    property TextAfter: WideString read FTextAfter write SetTextAfter;
  end;

  TFontStyleItem = class(TToolbarItem)
  protected
    procedure CreateButtons; override;
	public
    constructor Create(AOwner: TComponent); override;
    function FontStylesToString(const Value: TFontStyles): WideString;
    function StringToFontStyles(const Value: WideString): TFontStyles;
  end;

  TRadioItem = class(TCustomPropertyItem)
  private
    FChecked: Boolean;
    FFlatStyle: Boolean;
    procedure SetChecked(const Value: Boolean);
    procedure SetFlatStyle(const Value: Boolean);
  protected
    function GetAsBoolean: Boolean; override;
    function GetAsString: WideString; override;
    function GetItemDisplayClass: TItemDisplayClass; override;
    procedure SetAsBoolean(const Value: Boolean); override;
    procedure SetAsString(const Value: WideString); override;
  public
    constructor Create(AOwner: TComponent); override;
  published
    property Checked: Boolean read FChecked write SetChecked;
    property FlatStyle: Boolean read FFlatStyle write SetFlatStyle;
  end;

implementation

uses
  Forms, ExtDlgs, SysUtils, PropertyUtils, PropertyItemDisplay;

{ TCustomTextualItem }

function TCustomTextualItem.GetItemEditorClass: TCellEditorClass;
begin
  Result := TTextualEditor;
end;

function TCustomTextualItem.IsEditable: Boolean;
begin
  Result := True;
end;

procedure TCustomTextualItem.BeginEditing;
begin
  Editor.AsString := Self.AsString;
  TTextualEditor(Editor).ShowPreview := ShowPreview;
  inherited BeginEditing;
end;

function TCustomTextualItem.PreviewAvailable: Boolean;
begin
  Result := True;
end;

{ TToolbarItemButton }

constructor TToolbarItemButton.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FAutoCheck := True;
  FChecked := False;
  FDivider := False;
  FCollection := TToolbarItemButtons(Collection);
  FGlyph := TBitmap.Create;
  FGlyph.OnChange := DoGlyphChange;
end;

destructor TToolbarItemButton.Destroy;
begin
  FGlyph.Free;
  inherited;
end;

procedure TToolbarItemButton.DoGlyphChange(Sender: TObject);
begin
  FCollection.FOwner.Change(ckToolButtonRedraw, Index);
end;

procedure TToolbarItemButton.SetAutoCheck(const Value: Boolean);
begin
  FAutoCheck := Value;
end;

procedure TToolbarItemButton.SetChecked(const Value: Boolean);
begin
  FCollection.CheckButton(Self, Value);
  FCollection.FOwner.Change(ckToolButtonRedraw, Index);
end;

procedure TToolbarItemButton.SetDivider(const Value: Boolean);
begin
  FDivider := Value;
  FCollection.FOwner.Change(ckToolButtonRedraw, Index);
end;

procedure TToolbarItemButton.SetGlyph(const Value: TBitmap);
begin
  FGlyph.Assign(Value);
end;

{ TToolbarItem }

constructor TToolbarItem.Create(AOwner: TComponent);
begin
  inherited;
  FAllowAllUp := False;
  FButtons := TToolbarItemButtons.Create(Self);
  FButtonWidth := 17;
  FDrawBackground := False;
  FHint := '';
  CreateButtons; { need to be overrided }
end;

destructor TToolbarItem.Destroy;
begin
  FButtons.Clear;
  FButtons.Free;
  FButtons := nil;
  inherited;
end;

procedure TToolbarItem.CreateButtons;
begin

end;

function TToolbarItem.GetCount: Integer;
begin
  Result := FButtons.Count;
end;

function TToolbarItem.GetChecked(Index: Integer): Boolean;
begin
  Result := FButtons[Index].Checked;
end;

procedure TToolbarItem.SetChecked(Index: Integer; const Value: Boolean);
begin
  FButtons[Index].Checked := Value;
  UpdateVCLProperty;
  Change(ckValueChanged);
end;

procedure TToolbarItem.SetShowText(const Value: Boolean);
begin
  FShowText := Value;
  Change(ckValueMember);
end;

function TToolbarItem.AddButton(Text: WideString; AutoCheck: Boolean): TToolbarItemButton;
begin
  Result := FButtons.Add;
  Result.AutoCheck := AutoCheck;
  Result.Text := Text;
end;

function TToolbarItem.GetAsString: WideString;
var
  i: Integer;
begin
  Result := '';
  for i := 0 to FButtons.Count - 1 do
    if Checked[i] then
    begin
      if Result <> '' then Result := Result + ',';
      Result := Result + Buttons[i].Text;
    end;
end;

procedure TToolbarItem.SetAsString(const Value: WideString);
var
  i: Integer;
begin
  for i := 0 to FButtons.Count - 1 do Checked[i] := Pos(Buttons[i].Text, Value) > 0;
  inherited SetAsString(Value);
end;

function TToolbarItem.GetItemDisplayClass: TItemDisplayClass;
begin
  Result := TToolbarItemDisplay;
end;

procedure TToolbarItem.SetButtons(const Value: TToolbarItemButtons);
begin
  FButtons.Assign(Value);
end;

procedure TToolbarItem.RefreshButton(Index: Integer);
begin
  Change(ckToolButtonRedraw, Index);
end;

procedure TToolbarItem.ButtonClick(Index: Integer);
begin
  Change(ckToolButtonClick, Index);
end;

procedure TToolbarItem.SetAlignment(const Value: TButtonsAlignment);
begin
  FAlignment := Value;
  Change(ckValueRepaint);
end;

procedure TToolbarItem.SetButtonWidth(const Value: Integer);
begin
  FButtonWidth := Value;
  Change(ckValueRepaint);
end;

procedure TToolbarItem.SetDrawBackground(const Value: Boolean);
begin
  FDrawBackground := Value;
  Change(ckValueRepaint);
end;
{
procedure TToolbarItem.SetHint(const Value: string);
begin
  FHint := Value;
end;
 }
{ TCheckBoxItem }

constructor TCheckBoxItem.Create(AOwner: TComponent);
begin
  inherited;
  AllowAllUp := True;
  FFlatStyle := False;
  FStyle := bsCheckMark;
end;

procedure TCheckBoxItem.CreateButtons;
begin
  inherited;
  with AddButton('true') do Glyph.LoadFromResourceName(HInstance, 'CHECKMARK');
end;

function TCheckBoxItem.GetAsBoolean: Boolean;
begin
  Result := Checked[0];
end;

function TCheckBoxItem.GetAsString: WideString;
begin                                        
	case FTextKind of
    tkTrueFalse: if Checked[0] then Result := 'true' else Result := 'false';
    tkYesNo: if Checked[0] then Result := 'yes' else Result := 'no';
    tkEnabledDisabled: if Checked[0] then Result := 'enabled' else Result := 'disabled';
    tkCustom:	if Checked[0] then
	      			begin
				        if (FTrueText <> '') then Result := FTrueText else Result := 'true';
				      end else
				      begin
				        if (FFalseText <> '') then Result := FFalseText else Result := 'false';
			        end
  end;
end;

function TCheckBoxItem.GetItemDisplayClass: TItemDisplayClass;
begin
  Result := TCheckBoxItemDisplay;
end;

procedure TCheckBoxItem.SetAsBoolean(const Value: Boolean);
begin
  Checked[0] := Value;
  inherited;
end;

procedure TCheckBoxItem.SetAsString(const Value: WideString);
begin
  inherited;
  case TextKind of
    tkCustom: if Value = TrueText then Checked[0] := True else Checked[0] := False;
    tkTrueFalse: if Value = 'true' then Checked[0] := True else Checked[0] := False;
    tkYesNo: if Value = 'yes' then Checked[0] := True else Checked[0] := False;
    tkEnabledDisabled: if Value = 'enabled' then Checked[0] := True else Checked[0] := False;
  end;
end;

procedure TCheckBoxItem.SetChecked(Index: Integer; const Value: Boolean);
begin
  inherited;
  Change(ckSilentValue);
  if not (csReading in ComponentState) then UpdateVCLProperty;
end;

procedure TCheckBoxItem.SetFalseText(const Value: WideString);
begin
  FFalseText := Value;
  Change(ckSilentValue);
end;

procedure TCheckBoxItem.SetFlatStyle(const Value: Boolean);
begin
  FFlatStyle := Value;
  Change(ckSilentValue);
end;

procedure TCheckBoxItem.SetStyle(const Value: TCheckBoxStyle);
begin
  FStyle := Value;
  Change(ckSilentValue);
end;

procedure TCheckBoxItem.SetTextKind(const Value: TCheckBoxTextKind);
begin
  FTextKind := Value;
  Change(ckSilentValue);
end;

procedure TCheckBoxItem.SetTrueText(const Value: WideString);
begin
  FTrueText := Value;
  Change(ckSilentValue);
end;

{ TColorItem }

constructor TColorItem.Create(AOwner: TComponent);
begin
  inherited;
  FColorKind := ckDelphi;
  FUseColorNames := False;
end;

function TColorItem.GetItemDisplayClass: TItemDisplayClass;
begin
  Result := TColorItemDisplay;
end;

function TColorItem.GetItemEditorClass: TCellEditorClass;
begin
  Result := TColorPickerEditor;
end;

procedure TColorItem.SetColorKind(const Value: TColorKind);
begin
  FColorKind := Value;
end;

procedure TColorItem.BeginEditing;
begin
  TColorPickerEditor(Editor).WebColorFormat := ColorKind = ckWeb;
  inherited;
end;

procedure TColorItem.SetUseColorNames(const Value: Boolean);
begin
  FUseColorNames := Value;
end;

{ TTrackBarItem }

constructor TTrackBarItem.Create(AOwner: TComponent);
begin
  inherited;
  FMargin := 6;
  FMax := 100;
  FMin := 0;
  FPosition := 0;
  FShowText := True;
  FTextAfter := '';
end;

function TTrackBarItem.GetAsFloat: Double;
begin
  Result := Position;
end;

function TTrackBarItem.GetAsInteger: Integer;
begin
  Result := Position;
end;

function TTrackBarItem.GetAsString: WideString;
begin
  Result := IntToStr(Position);
end;

procedure TTrackBarItem.SetAsFloat(const Value: Double);
begin
  AsInteger := Round(Value);
end;

procedure TTrackBarItem.SetAsInteger(const Value: Integer);
var
  Pos: Integer;
begin
  if Value < Min then Pos := Min
  else if Value > Max then Pos := Max
  else Pos := Value;
  if Pos <> FPosition then
  begin
    FPosition := Pos;
    inherited;
  end;
end;

procedure TTrackBarItem.SetAsString(const Value: WideString);
begin
  AsInteger := StrToInt(Value);
end;

procedure TTrackBarItem.SetMargin(const Value: Integer);
begin
  FMargin := Value;
end;

procedure TTrackBarItem.SetMax(const Value: Integer);
begin
  FMax := Value;
  if FPosition < FMax then FPosition := FMax;
end;

procedure TTrackBarItem.SetMin(const Value: Integer);
begin
  if (Value >= 0) and (Value < FMax) then FMin := Value;
  if FPosition < FMin then FPosition := FMin;
end;

procedure TTrackBarItem.SetPosition(const Value: Integer);
begin
  AsInteger := Value;
  Change(ckValueRepaint);
end;

procedure TTrackBarItem.SetShowText(const Value: Boolean);
begin
  FShowText := Value;
  Change(ckValueRepaint);
end;

procedure TTrackBarItem.SetTextAfter(const Value: WideString);
begin
  FTextAfter := Value;
  Change(ckValueRepaint);
end;

function TTrackBarItem.GetItemDisplayClass: TItemDisplayClass;
begin
  Result := TTrackBarItemDisplay;
end;

{ TAlignmentPropertyItem }

constructor TAlignmentItem.Create(AOwner: TComponent);
begin
  inherited;
  Grouped := True;
  AllowAllUp := True;
end;

procedure TAlignmentItem.CreateButtons;
begin
  inherited;
  with AddButton('left') do Glyph.LoadFromResourceName(HInstance, 'ALIGNMENTLEFT');
  with AddButton('center') do Glyph.LoadFromResourceName(HInstance, 'ALIGNMENTCENTER');
  with AddButton('right') do Glyph.LoadFromResourceName(HInstance, 'ALIGNMENTRIGHT');
  with AddButton('justify') do Glyph.LoadFromResourceName(HInstance, 'ALIGNMENTJUSTIFY');
end;

{ TVertAlignmentItem }

constructor TVertAlignmentItem.Create(AOwner: TComponent);
begin
  inherited;
  Grouped := True;
  AllowAllUp := True;
end;

procedure TVertAlignmentItem.CreateButtons;
begin
  inherited;
  with AddButton('top') do Glyph.LoadFromResourceName(HInstance, 'ALIGNMENTTOP');
  with AddButton('middle') do Glyph.LoadFromResourceName(HInstance, 'ALIGNMENTMIDDLE');
  with AddButton('bottom') do Glyph.LoadFromResourceName(HInstance, 'ALIGNMENTBOTTOM');
end;

{ TFontStyleItem }

constructor TFontStyleItem.Create(AOwner: TComponent);
begin
  inherited;
  AllowAllUp := True;
end;

procedure TFontStyleItem.CreateButtons;
begin
  inherited;
  with AddButton('bold') do Glyph.LoadFromResourceName(HInstance, 'FONTSTYLEBOLD');
  with AddButton('italic') do Glyph.LoadFromResourceName(HInstance, 'FONTSTYLEITALIC');
  with AddButton('underline') do Glyph.LoadFromResourceName(HInstance, 'FONTSTYLEUNDERLINE');
end;

function TFontStyleItem.FontStylesToString(
  const Value: TFontStyles): WideString;
begin
  Result := '';
  if fsBold in Value then Result := Result + 'bold';
  if fsItalic in Value then
  begin
    if Result <> '' then Result := Result + ',';
    Result := Result + 'italic';
  end;
  if fsUnderline in Value then
  begin
    if Result <> '' then Result := Result + ',';
    Result := Result + 'underline';
  end;
end;

function TFontStyleItem.StringToFontStyles(
  const Value: WideString): TFontStyles;
begin
  Result := [];
  if Pos('bold', Value) > 0 then Result := Result + [fsBold];
  if Pos('italic', Value) > 0 then Result := Result + [fsItalic];
  if Pos('underline', Value) > 0 then Result := Result + [fsUnderline];
end;

{ TComboBoxItem }

constructor TComboBoxItem.Create(AOwner: TComponent);
begin
  inherited;
  FDropDownCount := 8;
  FItemIndex := -1;
  FLines := TStringList.Create;
end;

destructor TComboBoxItem.Destroy;
begin
  FLines.Clear;
  FLines.Free;
  FLines := nil;
  inherited;
end;

procedure TComboBoxItem.BeginEditing;
begin
  TComboBoxEditor(Editor).Items.Assign(Lines);
  case Style of
    cbDropDown: TComboBoxEditor(Editor).Style := dsDropDown;
    cbDropDownList: TComboBoxEditor(Editor).Style := dsDropDownList;
  end;
  TComboBoxEditor(Editor).HideFocus := True;
  TComboBoxEditor(Editor).DropDownCount := DropDownCount;
  TComboBoxEditor(Editor).ItemIndex := ItemIndex;
  TComboBoxEditor(Editor).OnPopupClose := DoEditorPopupClose;
  inherited;
end;

procedure TComboBoxItem.EndEditing;
begin
  inherited;
  ItemIndex := TComboBoxEditor(Editor).ItemIndex;
end;

function TComboBoxItem.GetItemEditorClass: TCellEditorClass;
begin
  Result := TComboBoxEditor;
end;

procedure TComboBoxItem.SetAsString(const Value: WideString);
begin

  inherited;
end;

procedure TComboBoxItem.SetItemIndex(const Value: Integer);
begin
  if (Value >= 0) and (Value < Lines.Count) then
  begin
    FItemIndex := Value;
    Self.Value := Lines[FItemIndex];
  end;
end;

procedure TComboBoxItem.SetLines(const Value: TStrings);
begin
  FLines.Assign(Value);
end;                             

procedure TComboBoxItem.SetStyle(const Value: TComboBoxStyle);
begin
  FStyle := Value;
end;

procedure TComboBoxItem.DoEditorPopupClose(Sender: TObject);
begin
  FItemIndex := TComboBoxEditor(Sender).ItemIndex;
end;

procedure TComboBoxItem.SetDropDownCount(const Value: Integer);
begin
  FDropDownCount := Value;
end;

{ TSpinItem }

constructor TSpinItem.Create(AOwner: TComponent);
begin
  inherited;
  FMax := 0;
  FMin := 0;
  FIncrement := 1;
end;

procedure TSpinItem.SetIncrement(const Value: Double);
begin
  FIncrement := Value;
end;

procedure TSpinItem.SetMax(const Value: Double);
begin
  FMax := Value;
end;

procedure TSpinItem.SetMin(const Value: Double);
begin
  FMin := Value;
end;

function TSpinItem.GetAsFloat: Double;
begin
  Result := FValue;
end;

function TSpinItem.GetAsInteger: Integer;
begin
  Result := Round(FValue);
end;

function TSpinItem.GetAsString: WideString;
begin
  Result := FloatToStr(FValue);
end;

procedure TSpinItem.SetAsFloat(const Value: Double);
begin
  FValue := Value;
  inherited;
end;

procedure TSpinItem.SetAsInteger(const Value: Integer);
begin
  FValue := Value;
  inherited;
end;

procedure TSpinItem.SetAsString(const Value: WideString);
begin
  if Value = '' then FValue := 0 else FValue := StrToFloat(Value);
  inherited;
end;

function TSpinItem.GetItemEditorClass: TCellEditorClass;
begin
  Result := TSpinEditor;
end;

procedure TSpinItem.BeginEditing;
begin
  TSpinEditor(Editor).Increment := Increment;
  TSpinEditor(Editor).Max := Max;
  TSpinEditor(Editor).Min := Min;
  inherited;
end;

{ TFontNameItem }

procedure TFontNameItem.BeginEditing;
begin
  Lines.Assign(Screen.Fonts);
  inherited;
end;

function TFontNameItem.GetItemDisplayClass: TItemDisplayClass;
begin
  Result := TFontNameItemDisplay;
end;

function TFontNameItem.GetItemEditorClass: TCellEditorClass;
begin
  Result := TFontEditor;
end;

{ TExecuteItem }

constructor TExecuteItem.Create(AOwner: TComponent);
begin
  inherited;
  FGlyph := TBitmap.Create;
  FTransparentColor := clNone;
end;

destructor TExecuteItem.Destroy;
begin
  FGlyph.Free;
  FGlyph := nil;
  inherited;
end;

procedure TExecuteItem.BeginEditing;
begin
  TButtonEditor(Editor).Glyph := Glyph;
  TButtonEditor(Editor).TransparentColor := TransparentColor;
  TButtonEditor(Editor).OnButtonClick := DoEditorButtonClick;
  inherited;
end;

function TExecuteItem.GetItemEditorClass: TCellEditorClass;
begin
  Result := TButtonEditor;
end;

procedure TExecuteItem.SetGlyph(const Value: TBitmap);
begin
  FGlyph.Assign(Value);
end;

procedure TExecuteItem.SetTransparentColor(const Value: TColor);
begin
  FTransparentColor := Value;
end;

procedure TExecuteItem.DoExecute;
begin
  if Assigned(FOnExecute) then FOnExecute(Self);
end;

procedure TExecuteItem.DoEditorButtonClick(Sender: TObject);
begin
  DoExecute;
end;

{ TDateItem }

function TDateItem.GetItemEditorClass: TCellEditorClass;
begin
  Result := TDatePickerEditor;
end;

{ TImageItem }

function TImageItem.GetItemEditorClass: TCellEditorClass;
begin
  Result := TImagePathEditor;
end;

{ TToolbarItemButtons }

constructor TToolbarItemButtons.Create(AOwner: TToolbarItem);
begin
  inherited Create(TToolbarItemButton);
  FCheckedCount := 0;
  FOwner := AOwner;
end;

function TToolbarItemButtons.Add: TToolbarItemButton;
begin
  Result := TToolbarItemButton(inherited Add);
end;

function TToolbarItemButtons.GetItem(Index: Integer): TToolbarItemButton;
begin
  Result := TToolbarItemButton(inherited GetItem(Index));
end;

function TToolbarItemButtons.GetOwner: TPersistent;
begin
  Result := FOwner;
end;

procedure TToolbarItemButtons.SetItem(Index: Integer;
  const Value: TToolbarItemButton);
begin
  inherited SetItem(Index, Value);
end;

procedure TToolbarItemButtons.CheckButton(Button: TToolbarItemButton;
  Value: Boolean);
var
  i: Integer;
begin
  if Value = Button.Checked then Exit;
  if Value
    then Inc(FCheckedCount)
      else if (not FOwner.FAllowAllUp) and (FCheckedCount = 1) then Exit else Dec(FCheckedCount);
  Button.FChecked := Value;
  if (FOwner.Grouped) and (Value) then
  begin
    for i := 0 to Count - 1 do if Button <> Items[i] then
      if Items[i].FChecked then
      begin
        Items[i].FChecked := False;
        Dec(FCheckedCount);
        FOwner.Change(ckToolButtonRedraw, i);
      end;
  end;
  FOwner.Change(ckToolButtonClick, Button.Index);
end;

{ TRadioItem }

constructor TRadioItem.Create(AOwner: TComponent);
begin
  inherited;
  FChecked := False;
  FFlatStyle := False;
end;

function TRadioItem.GetAsBoolean: Boolean;
begin
  Result := Checked;
end;

function TRadioItem.GetAsString: WideString;
begin
  if Checked then Result := 'true' else Result := 'false';
end;

function TRadioItem.GetItemDisplayClass: TItemDisplayClass;
begin
  Result := TRadioItemDisplay;
end;

procedure TRadioItem.SetAsBoolean(const Value: Boolean);
begin
  Checked := Value;
  inherited;
end;

procedure TRadioItem.SetAsString(const Value: WideString);
begin
  Checked := LowerCase(Value) = 'true';
  inherited;
end;

procedure TRadioItem.SetChecked(const Value: Boolean);
var
  i: Integer;
begin
  if FChecked = Value then Exit;
  FChecked := Value;
  AsString := BoolToStr(FChecked, True);
  if GetParentControl <> nil then
    for i := 0 to ParentItems.Count - 1 do
    begin
      if (ParentItems.Item[i] is TRadioItem) and (ParentItems.Item[i] <> Self) then
        with ParentItems.Item[i] as TRadioItem do
        begin
          if Checked then FChecked := False;
          AsString := BoolToStr(FChecked, True);
        end;
    end;
end;

procedure TRadioItem.SetFlatStyle(const Value: Boolean);
begin
  FFlatStyle := Value;
  Change(ckSilentValue);
end;

{ TMemoItem }

constructor TMemoItem.Create(AOwner: TComponent);
begin
  inherited;
  FLines := TStringList.Create;
  FMultiLineSymbol := True; 
end;

destructor TMemoItem.Destroy;
begin
  FLines.Clear;
  FLines.Free;
  inherited;
end;

function TMemoItem.GetAsFloat: Double;
begin
  Result := StrToFloat(FLines.Text);
end;

function TMemoItem.GetAsInteger: Integer;
begin
  Result := StrToInt(FLines.Text);
end;

function TMemoItem.GetAsString: WideString;
begin
  Result := FLines.Text;
end;

function TMemoItem.GetItemDisplayClass: TItemDisplayClass;
begin
  Result := TMemoItemDisplay;
end;

function TMemoItem.GetItemEditorClass: TCellEditorClass;
begin
  Result := TTextualEditor;
end;               

procedure TMemoItem.SetAsFloat(const Value: Double);
begin
  FLines.Text := FloatToStr(Value);
  inherited;
end;

procedure TMemoItem.SetAsInteger(const Value: Integer);
begin
  FLines.Text := IntToStr(Value);
  inherited;
end;

procedure TMemoItem.SetAsString(const Value: WideString);
begin
  FLines.Text := Value;
  inherited;
end;

procedure TMemoItem.SetLines(const Value: TStrings);
begin
  FLines.Assign(Value);
end;

procedure TMemoItem.SetMultiLineSymbol(const Value: Boolean);
begin
  FMultiLineSymbol := Value;
  Change(ckValueRepaint);
end;

{ TTextualItem }

constructor TTextualItem.Create(AOwner: TComponent);
begin
  inherited;
  FPasswordChar := #0;
  FValue := '';
end;

function TTextualItem.GetAsFloat: Double;
begin
  try Result := StrToFloat(FValue) except Result := 0 end;
end;

function TTextualItem.GetAsInteger: Integer;
begin
  try Result := StrToInt(FValue) except Result := 0 end;
end;

function TTextualItem.GetAsString: WideString;
begin
  Result := FValue;
end;

function TTextualItem.GetItemDisplayClass: TItemDisplayClass;
begin
  Result := TTextualItemDisplay;
end;

procedure TTextualItem.SetAsFloat(const Value: Double);
begin
  FValue := FloatToStr(Value);
  inherited;
end;

procedure TTextualItem.SetAsInteger(const Value: Integer);
begin
  FValue := IntToStr(Value);
  inherited;
end;

procedure TTextualItem.SetAsString(const Value: WideString);
begin
  FValue := Value;
  inherited;
end;

procedure TTextualItem.SetPasswordChar(const Value: Char);
begin
  FPasswordChar := Value;
  TTextualEditor(Editor).PasswordChar := FPasswordChar;
end;

end.

