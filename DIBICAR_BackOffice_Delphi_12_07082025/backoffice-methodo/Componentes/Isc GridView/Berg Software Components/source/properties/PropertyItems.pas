{
  PropertiesView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit PropertyItems;

interface

uses
  Classes, Types, Controls, Graphics, ImgList, Dialogs, TypInfo, SysUtils,
  CellEditors, Forms;

type
  TPropertiesStyle = (psDefault, psOffice2003, psWhidbey);

  TPropertyItemPart = (ipAll, ipButton, ipCaption, ipMargin, ipPlus,
  	ipPreview, ipSplitter, ipSuffix, ipText, ipValue);

  TItemKind = (ikAlignment, ikCheckBox, ikColorItem, ikDate, ikExecute, ikFontName, ikFontStyle,
    ikImage, ikComboBox, ikTextual, ikSpin, ikVerticalAlignment);

  TSubItemDataKind = (sidCount, sidItem, sidSelected);
  TItemState = set of (isBtnDown1, isBtnDown2, isEditing, isHover, isSelected, isSuffixOpen, VCLRead);

  TChangeKind = (ckCaption, ckCollapse, ckDestroy, ckDisable, ckExpand,
    ckUndefined, ckValueRepaint, ckValueChanged, ckSilentValue,
    ckSuffixChanged, ckValueMember, ckToolButtonClick, ckToolButtonRedraw,
    ckRefresh, ckVisible);
    
  TItemAttributes = set of (iaTextBox, iaToolbar, iaButton);

  TCustomPropertyItem = class;
  TPropertyItems = class;
  TItemDisplay = class;
  TItemDisplayClass = class of TItemDisplay;
  TPropertyItemClass = class of TCustomPropertyItem;

  TSuffixStyle = (ssDropDown, ssDropDownList);

  TCustomPropertyItem = class(TComponent)
  private
    FCaption: WideString;
    FColor: TColor;
    FDisplay: TItemDisplay;
    FEditor: TCellEditor;
    FEmptyValue: WideString;
    FEnabled: Boolean;
    FExpanded: Boolean;
    FExpandLock: Boolean;
    FFieldName: WideString;
    FFont: TFont;
    FHelpContext: THelpContext;
    FImageIndex: TImageIndex;
    FItems: TPropertyItems;
    FItemState: TItemState;
    FMapProperty: string;
    FMapXML: WideString;
    FObjectReference: TObject;
    FParentIndex: Integer;
    FParentItems: TPropertyItems;
    FReadOnly: Boolean;
    FShowPreview: Boolean;
    FShowSuffix: Boolean;
    FSuffixCombo: TComboBoxEditor;
    FSuffixes: TStrings;
    FSuffixStyle: TSuffixStyle;
    FSuffixValue: WideString;
    FTagString: WideString;
    FValueFont: TFont;
    FVertDelta: Integer;
    FVisible: Boolean;
    function GetAbsoluteIndex: Integer;
    function GetFullText: WideString;
    function GetIndent: Integer;
    function GetIndex: Integer;
    function GetItemByName(ItemName: string): TCustomPropertyItem;
    function GetItemCount: Integer;
    function GetLevel: Integer;
    function GetNextItem: TCustomPropertyItem;
    function GetParentItem: TCustomPropertyItem;
    function GetPrevItem: TCustomPropertyItem;
    function GetTop: Integer;
    procedure SetCaption(const Value: WideString);
    procedure SetColor(const Value: TColor);
    procedure SetEmptyValue(const Value: WideString);
    procedure SetEnabled(const Value: Boolean);
    procedure SetExpanded(const Value: Boolean);
    procedure SetExpandLock(const Value: Boolean);
    procedure SetFieldName(const Value: WideString);
    procedure SetFont(const Value: TFont);
    procedure SetHelpContext(const Value: THelpContext);
    procedure SetImageIndex(const Value: TImageIndex);
    procedure SetIndex(const Value: Integer);
    procedure SetItems(const Value: TPropertyItems);
    procedure SetItemState(const Value: TItemState);
    procedure SetMapProperty(const Value: string);
    procedure SetMapXML(const Value: WideString);
    procedure SetObjectReference(const Value: TObject);
    procedure SetReadOnly(const Value: Boolean);
    procedure SetShowPreview(const Value: Boolean);
    procedure SetShowSuffix(const Value: Boolean);
    procedure SetSuffixes(const Value: TStrings);
    procedure SetSuffixStyle(const Value: TSuffixStyle);
    procedure SetSuffixValue(const Value: WideString);
    procedure SetTagString(const Value: WideString);
    procedure SetValueFont(const Value: TFont);
    procedure SetVisible(const Value: Boolean);
  protected
    function GetAsBoolean: Boolean; virtual;
    function GetAsFloat: Double; virtual;
    function GetAsInteger: Integer; virtual;
    function GetAsString: WideString; virtual;
    function GetItemDisplayClass: TItemDisplayClass; virtual;
    function GetItemEditorClass: TCellEditorClass; virtual;
    function GetValue: WideString; virtual;
    function PreviewAvailable: Boolean; virtual;
    procedure Change(Kind: TChangeKind; Parameter: Integer = -1);
    procedure DefineProperties(Filer: TFiler); override;
    procedure DoFontChange(Sender: TObject);
    procedure MapVCLProperty;
    procedure ReadParentIndex(Reader: TReader);
    procedure ReadState(Reader: TReader); override;
    procedure ResolveProperty(var AObject: TObject; var APropertyName: string);
    procedure SetAsBoolean(const Value: Boolean); virtual;
    procedure SetAsFloat(const Value: Double); virtual;
    procedure SetAsInteger(const Value: Integer); virtual;
    procedure SetAsString(const Value: WideString); virtual;
    procedure SetValue(const Value: WideString); virtual;
    procedure UpdateVCLProperty;
    procedure WriteParentIndex(Writer: TWriter);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function Add(PropertyItemClass: TPropertyItemClass; ACaption: WideString = '';
    	AValue: WideString = ''): TCustomPropertyItem;
    function GetParentControl: TCustomControl; { return main TPropertiesView }
		function GetPartRect(ItemPart: TPropertyItemPart): TRect;
    function IsDisplayed: Boolean;
    function IsEditable: Boolean; virtual;
    procedure Assign(Source: TPersistent); override;
    procedure BeginEditing; virtual;
    procedure BeginSuffixEditing; virtual;
    procedure Delete;
    procedure EndEditing; virtual;
    procedure HideSuffix; virtual;
    procedure Resync;
    property AsBoolean: Boolean read GetAsBoolean write SetAsBoolean;
    property AsFloat: Double read GetAsFloat write SetAsFloat;
    property AsInteger: Integer read GetAsInteger write SetAsInteger;
    property AsString: WideString read GetAsString write SetAsString;
    property Display: TItemDisplay read FDisplay;
    property Editor: TCellEditor read FEditor;
    property FieldName: WideString read FFieldName write SetFieldName;
    property Indent: Integer read GetIndent;
    property Index: Integer read GetIndex write SetIndex;
    property ItemByName[ItemName: string]: TCustomPropertyItem read GetItemByName;
    property ItemCount: Integer read GetItemCount;
    property Items: TPropertyItems read FItems write SetItems;
    property ItemState: TItemState read FItemState write SetItemState;
    property NextItem: TCustomPropertyItem read GetNextItem;
    property ObjectReference: TObject read FObjectReference write SetObjectReference;
    property ParentItem: TCustomPropertyItem read GetParentItem;
    property ParentItems: TPropertyItems read FParentItems;
    property PrevItem: TCustomPropertyItem read GetPrevItem;
    property SuffixCombo: TComboBoxEditor read FSuffixCombo;
    property Top: Integer read GetTop;
  published
    property AbsoluteIndex: Integer read GetAbsoluteIndex;
    property Caption: WideString read FCaption write SetCaption;
    property Color: TColor read FColor write SetColor;
    property EmptyValue: WideString read FEmptyValue write SetEmptyValue;
		property Enabled: Boolean read FEnabled write SetEnabled default True;
    property Expanded: Boolean read FExpanded write SetExpanded default True;
    property ExpandLock: Boolean read FExpandLock write SetExpandLock;
    property Font: TFont read FFont write SetFont;
    property FullText: WideString read GetFullText;
    property HelpContext: THelpContext read FHelpContext write SetHelpContext;
    property ImageIndex: TImageIndex read FImageIndex write SetImageIndex;
    property Level: Integer read GetLevel;
    property MapProperty: string read FMapProperty write SetMapProperty;
    property MapXML: WideString read FMapXML write SetMapXML;
    property ReadOnly: Boolean read FReadOnly write SetReadOnly default False;
    property ShowPreview: Boolean read FShowPreview write SetShowPreview;
    property ShowSuffix: Boolean read FShowSuffix write SetShowSuffix;
    property Suffixes: TStrings read FSuffixes write SetSuffixes;
    property SuffixStyle: TSuffixStyle read FSuffixStyle write SetSuffixStyle;
    property SuffixValue: WideString read FSuffixValue write SetSuffixValue;
    property TagString: WideString read FTagString write SetTagString;
    property Value: WideString read GetValue write SetValue;
    property ValueFont: TFont read FValueFont write SetValueFont;
    property Visible: Boolean read FVisible write SetVisible;
  end;

  TItemChangeEvent = procedure (Sender: TObject; AItem: TCustomPropertyItem;
  	ChangeKind: TChangeKind; Parameter: Integer) of object;

  TPropertyItems = class(TComponent)
  private
    FItemsList: TList;
    FOwner: TComponent;
    FOnChange: TNotifyEvent;
    FOnItemChange: TItemChangeEvent;
    function GetCount: Integer;
    function GetItem(Index: Integer): TCustomPropertyItem;
    function GetItemByName(ItemName: string): TCustomPropertyItem;
    procedure SetItem(Index: Integer; const Value: TCustomPropertyItem);
  protected
    procedure DoChange; dynamic;
    procedure DoItemChange(Sender: TObject; AItem: TCustomPropertyItem;
	  	ChangeKind: TChangeKind; Parameter: Integer); dynamic;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function Add(PropertyItemClass: TPropertyItemClass; ACaption: WideString = '';
    	AValue: WideString = ''): TCustomPropertyItem;
    procedure AddItem(AItem: TCustomPropertyItem);
		procedure Clear;
    procedure Delete(Index: Integer);
    procedure MoveItem(FromPos, ToPos: Integer);
    procedure MoveItemTo(Item, ParentItem: TCustomPropertyItem); overload;
    procedure MoveItemTo(Item: TCustomPropertyItem; Items: TPropertyItems); overload;
    property Count: Integer read GetCount;
    property Item[Index: Integer]: TCustomPropertyItem read GetItem write SetItem; default;
    property ItemByName[ItemName: string]: TCustomPropertyItem read GetItemByName;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnItemChange: TItemChangeEvent read FOnItemChange write FOnItemChange;
  end;

  TItemDisplay = class
  private
    FBiDiMode: TBiDiMode;
    FBufferBitmap: TBitmap;
    FCanvas: TCanvas;
    FCategoriesColor: TColor;
    FClientRect: TRect;
    FGridCilor: TColor;
    FImages: TImageList;
    FItem: TCustomPropertyItem;
    FItemPart: TPropertyItemPart;
    FMarginColor: TColor;
    FSelected: Boolean;
    FSelectionColor: TColor;
    FStyle: TPropertiesStyle;
    FUseThemes: Boolean;
    function GetCanvas: TCanvas;
  protected
    procedure PaintBackground; virtual;
    procedure PaintPreview(PreviewRect: TRect); virtual;
  public
    constructor Create(AItem: TCustomPropertyItem); virtual;
    destructor Destroy; override;
    procedure BeginUpdate;
    procedure EndUpdate;
    procedure KeyDown(var Key: Word; Shift: TShiftState); virtual;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); virtual;
    procedure MouseLeave; virtual;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); virtual;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); virtual;
    procedure PaintCaption; virtual;
    procedure PaintExpandButton; virtual;
    procedure PaintSuffix; virtual;
    procedure PaintValue; virtual;
    procedure SetDisplayAttributes(ASelectionColor, ACategoriesColor, AMarginColor, AGridColor: TColor;
      UseThemes: Boolean);
    property BiDiMode: TBiDiMode read FBiDiMode write FBiDiMode;
    property Canvas: TCanvas read GetCanvas write FCanvas;
    property ClientRect: TRect read FClientRect write FClientRect;
    property Images: TImageList read FImages write FImages;
    property Item: TCustomPropertyItem read FItem write FItem;
    property ItemPart: TPropertyItemPart read FItemPart write FItemPart;
    property Selected: Boolean read FSelected write FSelected;
    property Style: TPropertiesStyle read FStyle write FStyle;
    property UseThemes: Boolean read FUseThemes;
  end;

implementation

uses
  PropertiesView, Windows, PropertiesCommon, PropertyItemClasses, SharedCommon,
  Math, ThemesSupport, SharedDraw;

{ TCustomPropertyItem }

constructor TCustomPropertyItem.Create(AOwner: TComponent);
begin
  FDisplay := GetItemDisplayClass.Create(Self);
  FCaption := '';
  FColor := clWindow;
  if GetItemEditorClass <> nil then
  begin
    FEditor := GetItemEditorClass.Create(Self);
    FEditor.Hide;
  end;
  FEnabled := True;
  FExpanded := True;
  FExpandLock := False;
  FFont := TFont.Create;
  FFont.OnChange := DoFontChange;
  FImageIndex := -1;
  FItems := TPropertyItems.Create(Self);
  FObjectReference := nil;
  FParentItems := TPropertyItems(AOwner);
  FReadOnly := False;
  FShowPreview := False;
  FShowSuffix := False;
  FSuffixCombo := TComboBoxEditor.Create(Self);
  FSuffixCombo.Hide;
  FSuffixes := TStringList.Create;
  FSuffixStyle := ssDropDown;
  FValueFont := TFont.Create;
  FValueFont.OnChange := DoFontChange;
  FVertDelta := 0;
  FVisible := True;
end;

destructor TCustomPropertyItem.Destroy;
begin
  Change(ckDestroy);
  if Assigned(FEditor) then
  begin
    FEditor.Free;
    FEditor := nil;
  end;
  FDisplay.Free;
  FDisplay := nil;
  FFont.Free;
  FFont := nil;
  FItems.Free;
  FItems := nil;
  if Assigned(FSuffixCombo) then
  begin
    FSuffixCombo.Free;
    FSuffixCombo := nil;
  end;
  FSuffixes.Clear;
  FSuffixes.Free;
  FSuffixes := nil;
  FValueFont.Free;
  FValueFont := nil;
  inherited;
end;

procedure TCustomPropertyItem.Assign(Source: TPersistent);
begin
  if Source is TCustomPropertyItem then
  begin
    Caption := TCustomPropertyItem(Source).Caption;
    EmptyValue := TCustomPropertyItem(Source).EmptyValue;
    Enabled := TCustomPropertyItem(Source).Enabled;
    Expanded := TCustomPropertyItem(Source).Expanded;
    Font.Assign(TCustomPropertyItem(Source).Font);
    ImageIndex := TCustomPropertyItem(Source).ImageIndex;
    ReadOnly := TCustomPropertyItem(Source).ReadOnly;
    Suffixes.Assign(TCustomPropertyItem(Source).Suffixes);
    SuffixValue := TCustomPropertyItem(Source).SuffixValue;
    Value := TCustomPropertyItem(Source).Value;
    ValueFont.Assign(TCustomPropertyItem(Source).ValueFont);
  end
  else inherited Assign(Source);
end;

procedure TCustomPropertyItem.Delete;
begin
  FParentItems.Delete(Index);
end;

function TCustomPropertyItem.GetAbsoluteIndex: Integer;
var
	c: Integer;
  done: Boolean;
  procedure FindSelf(AItems: TPropertyItems);
  var
    i: Integer;
  begin
    for i := 0 to AItems.Count - 1 do
    begin
      if AItems[i] = Self then
      begin
        Result := c;
        done := True;
        Break;
      end;
    Inc(c);
    if (not Done) and (AItems[i].Items.Count > 0) then FindSelf(AItems[i].Items);
    end;
  end;
begin
  done := False;
	c := 0;
	Result := c;
  FindSelf(TPropertiesView(GetParentControl).Categories);
end;

function TCustomPropertyItem.GetFullText: WideString;
begin
  Result := Value + SuffixValue;
end;

function TCustomPropertyItem.GetIndent: Integer;
begin
  if Level < 2 then Result := 0 else Result := (Level - 1) * spaMargin;
end;

function TCustomPropertyItem.GetIndex: Integer;
begin
  Result := FParentItems.FItemsList.IndexOf(Self);
end;

function TCustomPropertyItem.GetItemByName(
  ItemName: string): TCustomPropertyItem;
begin
  Result := Items.GetItemByName(ItemName);
end;

function TCustomPropertyItem.GetItemCount: Integer;
begin
  Result := FItems.Count;
end;

function TCustomPropertyItem.GetLevel: Integer;
begin
  if ParentItem <> nil
    then Result := ParentItem.Level + 1
      else Result := 0;
end;

function TCustomPropertyItem.GetParentItem: TCustomPropertyItem;
begin
  if FParentItems.FOwner is TCustomPropertyItem
    then Result := TCustomPropertyItem(FParentItems.FOwner)
      else Result := nil;
end;

function TCustomPropertyItem.GetTop: Integer;
var
  y, Step, grid, delta: Integer;
  done: Boolean;

  procedure Roll(AItems: TPropertyItems);
  var
    i: Integer;
  begin
    for i := 0 to AItems.Count - 1 do
    begin
      if AItems[i].Visible then
      begin
        if AItems[i] = Self then
        begin
          Result := y - (delta * Step);
          done := True;
          Break;
        end;
        Inc(y, Step);
        if (not Done) and (AItems[i].Expanded) and (AItems[i].Items.Count > 0) then Roll(AItems[i].Items);
      end;
    end;
  end;

begin
  Result := -1;
  done := False;
  with GetParentControl as TPropertiesView do
  begin
  	if poGrid in Options then grid := 1 else grid := 0;
	  Step := RowHeight + grid;
		delta := VertScrollBar.Position;
  end;
  y := 0;
  Roll(TPropertiesView(GetParentControl).Categories); { property RootItems? }
end;

procedure TCustomPropertyItem.SetCaption(const Value: WideString);
begin
  FCaption := Value;
  Change(ckCaption);
end;

procedure TCustomPropertyItem.SetEmptyValue(const Value: WideString);
begin
  FEmptyValue := Value;
  if Value = '' then Change(ckValueRepaint);
end;

procedure TCustomPropertyItem.SetEnabled(const Value: Boolean);
begin
  FEnabled := Value;
  Change(ckDisable);
end;

procedure TCustomPropertyItem.SetFieldName(const Value: WideString);
begin
  FFieldName := Value;
end;

procedure TCustomPropertyItem.SetExpanded(const Value: Boolean);
begin
  if (FExpandLock) or (Value = FExpanded) then Exit;
  FExpanded := Value;
  if Value then Change(ckExpand) else Change(ckCollapse);
end;

procedure TCustomPropertyItem.SetExpandLock(const Value: Boolean);
begin
  FExpandLock := Value;
end;

procedure TCustomPropertyItem.SetFont(const Value: TFont);
begin
  FFont.Assign(Value);
  Change(ckCaption);
end;

procedure TCustomPropertyItem.SetImageIndex(const Value: TImageIndex);
begin
  FImageIndex := Value;
  Change(ckCaption);
end;

procedure TCustomPropertyItem.SetIndex(const Value: Integer);
begin

end;

procedure TCustomPropertyItem.SetItems(const Value: TPropertyItems);
begin
  FItems := Value;
end;

procedure TCustomPropertyItem.SetItemState(const Value: TItemState);
begin
  FItemState := Value;
end;

procedure TCustomPropertyItem.SetMapProperty(const Value: string);
begin
  FMapProperty := Value;
  MapVCLProperty;
end;

procedure TCustomPropertyItem.SetMapXML(const Value: WideString);
begin
  FMapXML := Value;
end;

procedure TCustomPropertyItem.SetReadOnly(const Value: Boolean);
begin
  FReadOnly := Value;
  Change(ckValueRepaint);
end;

procedure TCustomPropertyItem.SetSuffixValue(const Value: WideString);
begin
  FSuffixValue := Value;
  Change(ckSuffixChanged);
end;

procedure TCustomPropertyItem.SetValueFont(const Value: TFont);
begin
  FValueFont.Assign(Value);
  Change(ckValueRepaint);
end;

procedure TCustomPropertyItem.SetVisible(const Value: Boolean);
begin
  FVisible := Value;
  Change(ckVisible);
end;

function TCustomPropertyItem.GetValue: WideString;
begin
  Result := AsString;
end;

procedure TCustomPropertyItem.MapVCLProperty;
var
	AParentControl: TWinControl;
	PropInfo: PPropInfo;
  AObject: TObject;
  AProperty: string;
begin
  AParentControl := GetParentControl;
  if Assigned(AParentControl) then
		with GetParentControl as TPropertiesView do
	    if (FMapProperty <> '') and (Assigned(Associate)) then
	    begin
        AObject := Associate;
        AProperty := MapProperty;
        ResolveProperty(AObject, AProperty); { retreive real property for complex maps }
      	PropInfo := GetPropInfo(AObject, AProperty);
       	if Assigned(PropInfo) then
        begin
          Include(FItemState, VCLRead);
					case PropInfo^.PropType^.Kind of
            tkString, tkLString: AsString := GetStrProp(AObject, AProperty);
            tkInteger:
            begin
              if Self is TColorItem then AsString := ColorToString(GetOrdProp(AObject, AProperty))
                else AsInteger := GetOrdProp(AObject, AProperty);
            end;
            tkFloat: AsFloat := GetFloatProp(AObject, AProperty);
            tkWString: AsString := GetWideStrProp(AObject, AProperty);
            tkEnumeration:
            begin
              if Self is TCheckBoxItem then AsBoolean := GetEnumProp(AObject, AProperty) = DefaultTrueBoolStr
                else AsString := GetEnumProp(AObject, AProperty);
            end;
            tkSet: AsString := GetSetProp(AObject, AProperty);
          end;
          Exclude(FItemState, VCLRead);
        end;
	      if Self.Caption = '' then Self.Caption := AProperty;
	    end;
end;

procedure TCustomPropertyItem.UpdateVCLProperty;
var
	AParentControl: TWinControl;
	PropInfo: PPropInfo;
  AObject: TObject;
  AProperty: string;
begin
  if VCLRead in ItemState then Exit;
  AParentControl := GetParentControl;
  if Assigned(AParentControl) then
		with GetParentControl as TPropertiesView do
	    if (FMapProperty <> '') and (Assigned(Associate)) then
	    begin
        AObject := Associate;
        AProperty := MapProperty;
        ResolveProperty(AObject, AProperty);
      	PropInfo := GetPropInfo(AObject, AProperty);
       	if Assigned(PropInfo) then
					case PropInfo^.PropType^.Kind of
            tkString, tkLString: SetStrProp(AObject, AProperty, AsString);
            tkInteger:
            begin
              if Self is TColorItem then SetOrdProp(AObject, AProperty, StringToColor(AsString))
                else SetOrdProp(AObject, AProperty, AsInteger);
            end;
            tkFloat: SetFloatProp(AObject, AProperty, AsFloat);
            tkWString: SetWideStrProp(AObject, AProperty, AsString);
            tkEnumeration:
            begin
              if Self is TCheckBoxItem then SetEnumProp(AObject, AProperty, BoolToStr(AsBoolean, True))
                else SetEnumProp(AObject, AProperty, AsString);
            end;
            tkSet: SetSetProp(AObject, AProperty, AsString);
          end;
	    end;
end;

procedure TCustomPropertyItem.SetValue(const Value: WideString);
begin
  AsString := Value;

end;

function TCustomPropertyItem.GetAsBoolean: Boolean;
begin
  Result := False;
end;

function TCustomPropertyItem.GetAsFloat: Double;
begin
  Result := 0;
end;

function TCustomPropertyItem.GetAsInteger: Integer;
begin
  Result := 0;
end;

function TCustomPropertyItem.GetAsString: WideString;
begin
  Result := '';
end;

function TCustomPropertyItem.GetItemDisplayClass: TItemDisplayClass;
begin
  Result := TItemDisplay;
end;

procedure TCustomPropertyItem.SetAsBoolean(const Value: Boolean);
begin
  Change(ckValueChanged);
  UpdateVCLProperty;
end;

procedure TCustomPropertyItem.SetAsFloat(const Value: Double);
begin
  Change(ckValueChanged);
  UpdateVCLProperty;
end;

procedure TCustomPropertyItem.SetAsInteger(const Value: Integer);
begin
  Change(ckValueChanged);
  UpdateVCLProperty;
end;

procedure TCustomPropertyItem.SetAsString(const Value: WideString);
begin
  Change(ckValueChanged);
  UpdateVCLProperty;
end;

function TCustomPropertyItem.GetParentControl: TCustomControl;
begin
  if ParentItem = nil then
    Result := TCustomControl(FParentItems.FOwner)
      else Result := TCustomPropertyItem(FParentItems.FOwner).GetParentControl;
end;

procedure TCustomPropertyItem.SetSuffixes(const Value: TStrings);
begin
  FSuffixes.Assign(Value);
end;

function TCustomPropertyItem.GetPartRect(
  ItemPart: TPropertyItemPart): TRect;
var
	sp, rh, cw, pl, er, bl: Integer;
  HavePreview, HaveSuffix: Boolean;
begin
  HavePreview := False;
  HaveSuffix := False;
	sp := TPropertiesView(GetParentControl).SplitterPosition;
	rh := TPropertiesView(GetParentControl).RowHeight;
	cw := TPropertiesView(GetParentControl).ClientWidth;
  bl := cw;
  { Left Edit Edge }
  pl := sp + 1; { Preview Left }
  er := bl;
  if Self is TTextualItem then
    with Self as TTextualItem do
    begin
      HavePreview := ShowPreview;
      HaveSuffix := ShowSuffix;
    end;
  { Right Edit Edge }
  if HavePreview then pl := pl + sizClientPreview + 3;
  if HaveSuffix then er := er - TPropertiesView(GetParentControl).SuffixWidth;
  { Result }
  Result := Rect(0, 0, 0, 0);
  case ItemPart of
  	ipAll: Result := Rect(0, Top, cw, Top + rh);
    ipCaption:
     {	if Self.Level = 0
	    	then }Result := Rect(spaMargin, Top, cw, Top + rh);
				 {	else Result := Rect(Indent + spaMargin, Top, sp, Top + rh); }
    ipMargin: Result := Rect(0, Top, Indent + spaMargin, Top + rh);
    ipPreview: if HavePreview then Result := Rect(sp + 1, Top, pl, Top + rh);
    ipSplitter: Result := Rect(sp, Top, sp + 1, Top + rh);
		ipSuffix: if HaveSuffix then Result := Rect(er, Top, bl, Top + rh);
    ipText: if Self is TTextualItem then Result := Rect(pl, Top, er, Top + rh);
    ipValue: if Self.Level > 0 then Result := Rect(sp + 1, Top, cw, Top + rh);
  end;
end;

procedure TCustomPropertyItem.Change(Kind: TChangeKind; Parameter: Integer);
begin
  { notify parent items }
  if (not(csReading in ComponentState)) and (GetParentControl <> nil) then
		FParentItems.DoItemChange(FParentItems, Self, Kind, Parameter);
end;

procedure TCustomPropertyItem.DoFontChange(Sender: TObject);
begin
  Change(ckCaption);
end;

function TCustomPropertyItem.IsDisplayed: Boolean;
begin
  if ParentItem = nil then Result := True else
    Result := (ParentItem.Expanded) and (ParentItem.IsDisplayed);
end;

procedure TCustomPropertyItem.DefineProperties(Filer: TFiler);
begin
  inherited;
  Filer.DefineProperty('ParentIndex', ReadParentIndex, WriteParentIndex, True);
end;

procedure TCustomPropertyItem.ReadState(Reader: TReader);
begin
  { Here Item read itself from dfm file
    and we need to save this informations }
  if Reader.Parent is TCustomPropertiesView then
  begin
    with TCustomPropertiesView(Reader.Parent) do
    begin
			inherited ReadState(Reader);
      if FParentIndex = -1 then
      begin
        Categories.AddItem(Self);
        Categories.FOwner := TCustomPropertiesView(Reader.Parent);
      end else
      begin
        FindItem(FParentIndex).Items.AddItem(Self);
      end;
    end;
  end;
end;

procedure TCustomPropertyItem.ResolveProperty(var AObject: TObject;
  var APropertyName: string);
var
  APos: integer;
  AClass: TClass;
  AObjName: string;
begin
  if (Assigned(AObject)) and (APropertyName <> '') then
  begin
    APos := Pos('.', APropertyName);
    if APos = 0 then Exit;
    AObjName := Copy(APropertyName, 1, APos - 1);
    System.Delete(APropertyName, 1, APos);
    AClass := GetObjectPropClass(AObject, AObjName);
    AObject := GetObjectProp(AObject, AObjName, AClass);
    ResolveProperty(AObject, APropertyName);
  end;
end;

procedure TCustomPropertyItem.WriteParentIndex(Writer: TWriter);
begin
  if ParentItem = nil then Writer.WriteInteger(-1)
    else Writer.WriteInteger(ParentItem.AbsoluteIndex);
end;

procedure TCustomPropertyItem.ReadParentIndex(Reader: TReader);
begin
  FParentIndex := Reader.ReadInteger;
end;

procedure TCustomPropertyItem.Resync;
begin
  MapVCLProperty;
end;

procedure TCustomPropertyItem.SetColor(const Value: TColor);
begin
  FColor := Value;
  Change(ckCaption);
  Change(ckValueRepaint);
end;

procedure TCustomPropertyItem.SetShowPreview(const Value: Boolean);
begin
  FShowPreview := Value;
  Change(ckValueRepaint);
end;

function TCustomPropertyItem.GetItemEditorClass: TCellEditorClass;
begin
  Result := nil;
end;

procedure TCustomPropertyItem.BeginEditing;
begin
  FEditor.InplaceEditor := True;
  FEditor.BorderStyle := bsNone;
  FEditor.Color := Color;
  FEditor.Font.Assign(ValueFont);
  FEditor.Margin := 1;
  FEditor.SelectAll;
  ShowWindow(FEditor.Handle, SW_SHOW);
end;

procedure TCustomPropertyItem.BeginSuffixEditing;
begin
  FSuffixCombo.BorderStyle := bsNone;
  FSuffixCombo.Color := Color;
  FSuffixCombo.Font.Assign(ValueFont);
  FSuffixCombo.Items.Assign(Suffixes);
  ShowWindow(FSuffixCombo.Handle, SW_SHOW);
end;

procedure TCustomPropertyItem.EndEditing;
begin
  ShowWindow(FEditor.Handle, SW_HIDE);
end;

procedure TCustomPropertyItem.HideSuffix;
begin
  ShowWindow(FSuffixCombo.Handle, SW_HIDE);
end;

function TCustomPropertyItem.IsEditable: Boolean;
begin
  Result := False;
end;

function TCustomPropertyItem.GetPrevItem: TCustomPropertyItem;
begin
  Result := FParentItems.Item[Index - 1];
end;

function TCustomPropertyItem.GetNextItem: TCustomPropertyItem;
begin
  Result := ParentItems[Index + 1];
end;

function TCustomPropertyItem.PreviewAvailable: Boolean;
begin
  Result := False;
end;

procedure TCustomPropertyItem.SetObjectReference(const Value: TObject);
begin
  FObjectReference := Value;
  Change(ckValueRepaint);
end;

procedure TCustomPropertyItem.SetTagString(const Value: WideString);
begin
  FTagString := Value;
end;

procedure TCustomPropertyItem.SetShowSuffix(const Value: Boolean);
begin
  if Value <> FShowSuffix then
  begin
    FShowSuffix := Value;
    Change(ckValueRepaint);
  end;
end;

procedure TCustomPropertyItem.SetSuffixStyle(const Value: TSuffixStyle);
begin
  FSuffixStyle := Value;
end;

procedure TCustomPropertyItem.SetHelpContext(const Value: THelpContext);
begin
  FHelpContext := Value;
end;

function TCustomPropertyItem.Add(PropertyItemClass: TPropertyItemClass;
  ACaption, AValue: WideString): TCustomPropertyItem;
begin
  Result := Items.Add(PropertyItemClass, ACaption, AValue);
end;

{ TPropertyItems }

constructor TPropertyItems.Create(AOwner: TComponent);
begin
  FOwner := TCustomPropertyItem(AOwner);
  FItemsList := TList.Create;
end;

destructor TPropertyItems.Destroy;
begin
  Clear;
  FItemsList.Free;
  FItemsList := nil;  
  inherited;
end;

function TPropertyItems.Add(PropertyItemClass: TPropertyItemClass; ACaption: WideString = ''; AValue: WideString = ''): TCustomPropertyItem;
var
  AItem: TCustomPropertyItem;
  PropertiesWnd: TPropertiesView;
begin
  AItem := PropertyItemClass.Create(Self);
  FItemsList.Add(AItem);
  with AItem do
  begin
    PropertiesWnd := GetParentControl as TPropertiesView;
    FCaption := ACaption;
    FColor := PropertiesWnd.Color;
  	FFont.Assign(PropertiesWnd.Font);
  	FValueFont.Assign(PropertiesWnd.Font);
    if ParentItem = nil then
    begin
      FFont.Style := FFont.Style + [fsBold];
      FFont.Color := clGrayText;
    end;
    if AValue <> '' then Value := AValue;
    if Level = 0 then ReadOnly := True;
  end;
  Result := AItem;
  if not (csReading in PropertiesWnd.ComponentState) then DoChange;
end;

procedure TPropertyItems.AddItem(AItem: TCustomPropertyItem);
begin
  FItemsList.Add(AItem);
  AItem.FParentItems := TPropertyItems(Self);
end;

function TPropertyItems.GetCount: Integer;
begin
  Result := FItemsList.Count;
end;

function TPropertyItems.GetItem(Index: Integer): TCustomPropertyItem;
begin
  Result := FItemsList[Index];
end;

function TPropertyItems.GetItemByName(
  ItemName: string): TCustomPropertyItem;
var
  i: Integer;
begin
  Result := nil;
  for i := 0 to Count - 1 do
  begin
    if Item[i].Name = ItemName then
    begin
      Result := Item[i];
      Exit;
    end;
  end;
end;

procedure TPropertyItems.SetItem(Index: Integer; const Value: TCustomPropertyItem);
begin
  FItemsList[Index] := Value;
end;

procedure TPropertyItems.DoChange;
begin
  if Assigned(FOnChange) then FOnChange(Self);
  if Assigned(FOwner) then if FOwner is TCustomPropertyItem then TCustomPropertyItem(FOwner).FParentItems.DoChange;
end;

procedure TPropertyItems.DoItemChange(Sender: TObject;
  AItem: TCustomPropertyItem;	ChangeKind: TChangeKind; Parameter: Integer);
begin
  if csReading in AItem.ComponentState then Exit;
  if Assigned(FOnItemChange) then FOnItemChange(Self, AItem, ChangeKind, Parameter);
  { notify parent items }
  if FOwner is TCustomPropertyItem
    then TCustomPropertyItem(FOwner).FParentItems.DoItemChange(Self, AItem, ChangeKind, Parameter);
end;

procedure TPropertyItems.Clear;
var
	i: Integer;
begin
	for i := 0 to Count - 1 do
  begin
    if Item[i].Items.Count > 0 then Item[i].Items.Clear;
    Item[i].Free;
    Item[i] := nil;
  end;
  FItemsList.Clear;
  DoChange;
end;

procedure TPropertyItems.Delete(Index: Integer);
begin
  if Item[Index].Items.Count > 0 then Item[Index].Items.Clear;
  FItemsList.Delete(Index);
  DoChange;
end;

procedure TPropertyItems.MoveItem(FromPos, ToPos: Integer);
begin
	FItemsList.Move(FromPos, ToPos);
  DoChange;
end;

procedure TPropertyItems.MoveItemTo(Item, ParentItem: TCustomPropertyItem);
var
  IndexOf: Integer;
begin
  if Item <> ParentItem then
  begin
    IndexOf := FItemsList.IndexOf(Item);
    FItemsList.Delete(IndexOf);
    ParentItem.Items.AddItem(Item);
    DoChange;
  end;
end;

procedure TPropertyItems.MoveItemTo(Item: TCustomPropertyItem;
  Items: TPropertyItems);
var
  IndexOf: Integer;
begin
  if Item.Items <> Items then
  begin
    IndexOf := FItemsList.IndexOf(Item);
    FItemsList.Delete(IndexOf);
    Items.AddItem(Item);
    DoChange;
  end;
end;

{ TItemDisplay }

constructor TItemDisplay.Create(AItem: TCustomPropertyItem);
begin
  FBufferBitmap := Graphics.TBitmap.Create;
  FItem := AItem;
  FSelected := False;
end;

destructor TItemDisplay.Destroy;
begin
  FBufferBitmap.Free;
  inherited;
end;

function TItemDisplay.GetCanvas: TCanvas;
begin
  Result := FCanvas;//FBufferBitmap.Canvas;
end;

procedure TItemDisplay.BeginUpdate;
begin
  FBufferBitmap.Height := ClientRect.Bottom - ClientRect.Top;
  FBufferBitmap.Width := ClientRect.Right - ClientRect.Left;
end;

procedure TItemDisplay.EndUpdate;
begin
  //FCanvas.Draw(ClientRect.Left, ClientRect.Top, FBufferBitmap);
end;

procedure TItemDisplay.KeyDown(var Key: Word; Shift: TShiftState);
begin

end;

procedure TItemDisplay.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin

end;

procedure TItemDisplay.MouseLeave;
begin

end;

procedure TItemDisplay.MouseMove(Shift: TShiftState; X, Y: Integer);
begin

end;

procedure TItemDisplay.MouseUp(Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
begin

end;

procedure TItemDisplay.PaintBackground;
begin
  if Item.Level > 0 then
    with Canvas do
    begin
      Brush.Color := Item.Color;
      FillRect(ClientRect);
    end;       
end;

procedure TItemDisplay.PaintCaption;
var
  IsTop: Boolean;
  FocusRect, CaptionRect: TRect;
  CaptionLeft, ImageLeft, ImageTop: Integer;
  FromColor, ToColor: TColor;
begin
  IsTop := Item.Level = 0;
  with Canvas do
  begin
    Font.Assign(Item.Font);
    { Style Draw }
    case Style of
      psDefault:
      begin
        if IsTop then
        begin
          if (FUseThemes and IsThemed) then ThemeRect(Item.GetParentControl.Handle, Canvas.Handle, ClientRect, teRebar, 0, 1) else
          begin
            Brush.Color := FCategoriesColor;
            FillRect(ClientRect);
          end;
          if Selected then
          begin
            FocusRect := Rect(Item.Indent + spaMargin, ClientRect.Top, Item.Indent + spaMargin + TextWidth(Item.Caption) + 4, ClientRect.Bottom);
            if (Item.ImageIndex > -1) and (Assigned(Images)) then FocusRect.Right := FocusRect.Right + Images.Width + spaImageToText;
            TGraphicsProvider.DrawFocused(Canvas, FocusRect);
          end;
        end else
        begin
          if Selected then
          begin
            Brush.Color := FSelectionColor;
            Font.Color := clHighlightText;
          end else
          begin
            Brush.Color := Item.Color;
            Font.Color := Item.Font.Color;
          end;
          FillRect(ClientRect);
        end; { not Top }
      end;
      
      psOffice2003:
      begin
        if IsTop then
        begin
          if Selected then
          begin
            FromColor := GetColor(ceTaskPaneHeadFromColor);
            ToColor := GetColor(ceTaskPaneHeadToColor);
          end else
          begin
            FromColor := GetColor(ceToolbarFromColor);
            ToColor := GetColor(ceToolbarToColor);
          end;
          TGraphicsProvider.DrawGradient(Canvas, ClientRect, FromColor, ToColor);
        end else
        begin
          if not Selected then
          begin
            Brush.Color := Item.Color;
            FillRect(ClientRect);
          end else
          begin
            Pen.Color := GetSysColor(COLOR_HOTLIGHT);
            Brush.Color := GetColor(ceMenuHighlight);
            Rectangle(ClientRect);
          end;
        end;
      end;

      psWhidbey:
      begin
        if IsTop then
        begin
          TGraphicsProvider.DrawGradient(Canvas, ClientRect, clWindow, clBtnFace);
          if Selected then
          begin
            FocusRect := Rect(Item.Indent + spaMargin, ClientRect.Top, Item.Indent + spaMargin + TextWidth(Item.Caption) + 4, ClientRect.Bottom);
            if (Item.ImageIndex > -1) and (Assigned(Images)) then FocusRect.Right := FocusRect.Right + Images.Width + spaImageToText;
            Brush.Color := clBlack;
            FrameRect(FocusRect);
          end;
        end else
        begin
          if not Selected then
          begin
            Brush.Color := Item.Color;
            FillRect(ClientRect);
          end else
          begin
            Pen.Color := clHighlight;
            Brush.Color := BlendColor(clHighlight, clWindow, 80);
            Rectangle(ClientRect);
          end;
        end;
      end;
    end; { case }

    if not Item.Enabled then Font.Color := clGrayText;
  end;
  if (Item.ImageIndex > -1) and (Assigned(Images)) then
  begin
    ImageLeft := ClientRect.Left + spaImageStart + Item.Indent;
    ImageTop := ClientRect.Top + ((ClientRect.Bottom - ClientRect.Top) div 2 - Images.Height div 2);
    Images.Draw(Canvas, ImageLeft, ImageTop, Item.ImageIndex);
    CaptionLeft := Item.Indent + spaMargin + spaImageStart + Images.Width + spaImageToText
  end else
  begin
    CaptionLeft := Item.Indent + spaMargin + spaTextStart;
  end;

  CaptionRect := Rect(CaptionLeft, ClientRect.Top, ClientRect.Right, ClientRect.Bottom);
  TGraphicsProvider.DrawTextRect(Canvas, CaptionRect, taLeftJustify, Item.Caption);
end;

procedure TItemDisplay.PaintPreview(PreviewRect: TRect);
begin

end;

procedure TItemDisplay.PaintValue;
var
  BorderRect, PreviewRect: TRect;
begin
  with Canvas do
  begin
    PaintBackground;
    if Item.ShowPreview and Item.PreviewAvailable then
    begin
      BorderRect := ClientRect;
      Brush.Color := clBlack;
      BorderRect.Left := BorderRect.Left + 1;
      BorderRect.Top := BorderRect.Top + 1;
      BorderRect.Bottom := BorderRect.Bottom - 1;
      BorderRect.Right := BorderRect.Left + sizPreview;
      FrameRect(BorderRect);
      PreviewRect := BorderRect;
      InflateRect(PreviewRect, -1, -1);
      PaintPreview(PreviewRect);
    end;
  end;
end;

procedure TItemDisplay.SetDisplayAttributes(ASelectionColor, ACategoriesColor, AMarginColor, AGridColor: TColor;
  UseThemes: Boolean);
begin
  FCategoriesColor := ACategoriesColor;
  FSelectionColor := ASelectionColor;
  FMarginColor := AMarginColor;
  FGridCilor := AGridColor;
  FUseThemes := UseThemes;
end;

procedure TItemDisplay.PaintExpandButton;
var
  PlusLeft, PlusTop, ThemeItem: Integer;
  BtnRect: TRect;
  Btn: Graphics.TBitmap;
begin
  PlusLeft := Item.Indent + spaMarginToPlusBtn;
  with ClientRect do
  begin
    PlusTop := (Top - 1) + (((Bottom - Top) div 2) - (sizPlusBtnHeight div 2));
    BtnRect := Rect(PlusLeft, PlusTop, PlusLeft + 9, PlusTop + 9);
    case Style of
      psDefault:
      begin
        if Item.Expanded then ThemeItem := tiExpanded else ThemeItem := tiCollapsed;
   	    if UseThemes
          then ThemeRect(Item.GetParentControl.Handle, Canvas.Handle, BtnRect, teTreeView, tcExpandingButton, ThemeItem)
          else DrawExpandingButton(Canvas, Point(PlusLeft, PlusTop), Item.Expanded, Item.Level = 0, FMarginColor);
      end;
      psOffice2003, psWhidbey:
      begin
        Btn := Graphics.TBitmap.Create;
        if Item.Expanded then Btn.LoadFromResourceName(HInstance, 'OFFICE2003COLLAPSE')
          else Btn.LoadFromResourceName(HInstance, 'OFFICE2003EXPAND');
        TDrawProvider.ApplyBitmap(Canvas, BtnRect.Left, BtnRect.Top, Btn);
        Btn.Free;
      end;
    end;
  end;
end;

procedure TItemDisplay.PaintSuffix;
var
  TxtRect: TRect;
begin
  with Canvas do
  begin
    Font.Assign(Item.ValueFont);
    Brush.Color := Item.Color;
    FillRect(Self.ClientRect);
    Pen.Color := FGridCilor;
    MoveTo(ClientRect.Left, ClipRect.Top);
    LineTo(ClientRect.Left, ClipRect.Bottom);
    TxtRect := ClientRect;
    TxtRect.Left := TxtRect.Left + 3;
    TGraphicsProvider.DrawTextRect(Canvas, TxtRect, taLeftJustify, Item.SuffixValue, BiDiMode);
  end;
end;

end.
