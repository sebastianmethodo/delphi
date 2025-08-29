{
  PropertiesView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

{$R PropertiesView.res}

unit PropertiesView;

interface

uses
  Windows, Messages, SysUtils, Classes, Controls, ScrollView, Forms, Graphics,
  PropertyItems, PropertyItemDisplay, PropertiesCommon, TypInfo;

type
  TCustomPropertiesView = class;

  TItemArea = (iaAll, iaCaption, iaButton, iaValue);

  TPropertyViewOptions = set of (poGrid, poEnterSelectNext,
    poImages, poUniformSelect);
    
  TPropertiesState = set of (pvsSplitterMove);

  TItemNotifyEvent = procedure (Sender: TObject; Item: TCustomPropertyItem) of object;
  TChangeEvent = procedure (Sender: TObject; Item: TCustomPropertyItem; Value: WideString) of object;
  TCustomDrawItemEvent = procedure (Sender: TObject; Item: TCustomPropertyItem; ValueRect: TRect) of object;
  TCustomDrawPreviewEvent = procedure (Sender: TObject; ARect: TRect) of object;
  TEditEvent = procedure (Sender: TObject; Item: TCustomPropertyItem; Value: WideString; var Accept: Boolean) of object;
  TToolbarClickEvent = procedure (Sender: TObject; Item: TCustomPropertyItem; ButtonIndex: Integer) of object;
         
  TCustomPropertiesView = class(TScrollView)
  private
    FAssociate: TComponent;
    FBorderStyle: TBorderStyle;
    FCategories: TPropertyItems;
    FCategoriesColor: TColor;
    FDownItem: TCustomPropertyItem;
    FEditingItem: TCustomPropertyItem;
    FEnableVisualStyles: Boolean;
    FGridColor: TColor;
    FHoverItem: TCustomPropertyItem;
    FIsMouseDown: Boolean;
    FImages: TImageList;
    FMarginColor: TColor;
    FOldWidth: Integer;
    FOldHeight: Integer;
    FOptions: TPropertyViewOptions;
    FRowHeight: Integer;
    FSelectedIndex: Integer;
    FSelectedItem: TCustomPropertyItem;
    FSelectionColor: TColor;
    FSplitterPosition: Integer;
    FStyle: TPropertiesStyle;
    FSuffixEditingItem: TCustomPropertyItem;
    FSuffixWidth: Integer;
    FPropertiesState: TPropertiesState;
    { Event Fields }
    FOnChange: TChangeEvent;
    FOnCustomDrawItem: TCustomDrawItemEvent;
    FOnCustomDrawPreview: TCustomDrawPreviewEvent;
    FOnEdit: TEditEvent;
    FOnExecute: TItemNotifyEvent;
    FOnExpand: TItemNotifyEvent;
    FOnSelectItem: TItemNotifyEvent;
    FOnSuffixEdit: TChangeEvent;
    FOnToolbarClick: TToolbarClickEvent;
    function GetItemAtPos(APoint: TPoint): TCustomPropertyItem;
    function GetItemCount: Integer;
    function GetSplitterRect: TRect;
    function GetVertScrollMax: Integer;
    procedure SetAssociate(const Value: TComponent);
    procedure SetBorderStyle(const Value: TBorderStyle);
    procedure SetCategories(const Value: TPropertyItems);
    procedure SetCategoriesColor(const Value: TColor);
    procedure SetDownItem(const Value: TCustomPropertyItem);
    procedure SetEnableVisualStyles(const Value: Boolean);
    procedure SetGridColor(const Value: TColor);
    procedure SetHoverItem(const Value: TCustomPropertyItem);
    procedure SetImages(const Value: TImageList);
    procedure SetMarginColor(const Value: TColor);
    procedure SetOptions(const Value: TPropertyViewOptions);
    procedure SetRowHeight(const Value: Integer);
    procedure SetSelectedIndex(const Value: Integer);
    procedure SetSelectedItem(const Value: TCustomPropertyItem);
    procedure SetSelectionColor(const Value: TColor);
    procedure SetSplitterPosition(const Value: Integer);
    procedure SetStyle(const Value: TPropertiesStyle);
    procedure SetSuffixWidth(const Value: Integer);
  protected
    function DrawItem(AItem: TCustomPropertyItem): Boolean; virtual;
    function GetGridSpace: Integer;
    function GetToolbarButtonWidth: Integer;
    function GetItemSuffixRect(Item: TCustomPropertyItem): TRect;
    function GetVertOffset(FromPos, ToPos: Integer): Integer; override;
    function DoMouseWheelDown(Shift: TShiftState; MousePos: TPoint): Boolean; override;
    function DoMouseWheelUp(Shift: TShiftState; MousePos: TPoint): Boolean; override;
    procedure ApplyTextBox(Cancel: Boolean = True);
    procedure CreateParams(var Params: TCreateParams); override;
    procedure CreateWnd; override;
    procedure DblClick; override;
    procedure EditSuffix(Item: TCustomPropertyItem);
    procedure EndEditing;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
		{ Event Handlers }
    procedure DoItemChange(Sender: TObject; AItem: TCustomPropertyItem; ChangeKind: TChangeKind; Parameter: Integer);
    procedure DoItemEditorButtonClick(Sender: TObject);
    procedure DoItemEditorEdit(Sender: TObject);
    procedure DoItemEditorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DoItemsChange(Sender: TObject);
    procedure DoSuffixComboEdit(Sender: TObject);
		{ New Events }
    procedure DoChange(Item: TCustomPropertyItem; Value: WideString); dynamic;
    procedure DoCustomDraw(Item: TCustomPropertyItem; ValueRect: TRect); dynamic;
    procedure DoEdit(Item: TCustomPropertyItem; Value: WideString; var Accept: Boolean); dynamic;
    procedure DoEnter; override;
		procedure DoExecute(Item: TCustomPropertyItem); dynamic;
    procedure DoExit; override;
		procedure DoExpand(Item: TCustomPropertyItem); dynamic;
    procedure DoSelectItem(Item: TCustomPropertyItem); dynamic;
    procedure DoSuffixEdit(Item: TCustomPropertyItem; Value: WideString); dynamic;
    procedure DoToolbarClick(Item: TCustomPropertyItem; ButtonIndex: Integer); dynamic;
		{ Common Methods }
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;    procedure Paint; override;
    procedure RefreshEditingItem;
    procedure RefreshItem(Item: TCustomPropertyItem; ItemPart: TPropertyItemPart = ipAll);
    procedure RefreshToolbarButton(Item: TCustomPropertyItem; ButtonIndex: Integer);
    procedure RefreshToolbarText(Item: TCustomPropertyItem);
    procedure RegisterItemsIntoDesigner; virtual;
    procedure ValueChanged(Item: TCustomPropertyItem; const Value: WideString); virtual;
    procedure CMDesignHitTest(var Message: TCMDesignHitTest); message CM_DESIGNHITTEST;
    procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure WMKillFocus(var Message: TWMSetFocus); message WM_KILLFOCUS;
    procedure WMSize(var Message: TWMSize); message WM_SIZE;
    procedure WMVScroll(var Message: TWMVScroll); message WM_VSCROLL;
    { Stream }
		function GetChildOwner: TComponent; override;
    procedure GetChildren(Proc: TGetChildProc; Root: TComponent); override;
    { Protected Properties }
    property DownItem: TCustomPropertyItem read FDownItem write SetDownItem;
    property HoverItem: TCustomPropertyItem read FHoverItem write SetHoverItem;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function GetVisibleCount: Integer;
    function FindItem(const AbsoluteIndex: Integer): TCustomPropertyItem;
    function FindNextItem(Item: TCustomPropertyItem): TCustomPropertyItem;
    function FindPreviousItem(Item: TCustomPropertyItem): TCustomPropertyItem;
    procedure DeleteItem(Item: TCustomPropertyItem);
    procedure EditItem(Item: TCustomPropertyItem; Focus: Boolean = False);
    procedure LoadProperties(AParentItem: TCustomPropertyItem);
    procedure SelectNext;
    property Associate: TComponent read FAssociate write SetAssociate;
    property BorderStyle: TBorderStyle read FBorderStyle write SetBorderStyle;
    property Canvas;
    property Categories: TPropertyItems read FCategories write SetCategories;
    property CategoriesColor: TColor read FCategoriesColor write SetCategoriesColor;
    property EditingItem: TCustomPropertyItem read FEditingItem;
    property EnableVisualStyles: Boolean read FEnableVisualStyles write SetEnableVisualStyles;
    property Font;
    property GridColor: TColor read FGridColor write SetGridColor;
    property Images: TImageList read FImages write SetImages;
    property ItemCount: Integer read GetItemCount;
    property MarginColor: TColor read FMarginColor write SetMarginColor;
    property Options: TPropertyViewOptions read FOptions write SetOptions;
    property PropertiesState: TPropertiesState read FPropertiesState;
    property RowHeight: Integer read FRowHeight write SetRowHeight;
    property SelectedIndex: Integer read FSelectedIndex write SetSelectedIndex;
    property SelectedItem: TCustomPropertyItem read FSelectedItem write SetSelectedItem;
    property SelectionColor: TColor read FSelectionColor write SetSelectionColor;
    property SplitterPosition: Integer read FSplitterPosition write SetSplitterPosition;
    property Style: TPropertiesStyle read FStyle write SetStyle;
    property SuffixWidth: Integer read FSuffixWidth write SetSuffixWidth;
    { Events }
    property OnChange: TChangeEvent read FOnChange write FOnChange;
    property OnCustomDrawItem: TCustomDrawItemEvent read FOnCustomDrawItem write FOnCustomDrawItem;
    property OnCustomDrawPreview: TCustomDrawPreviewEvent read FOnCustomDrawPreview write FOnCustomDrawPreview;
    property OnEdit: TEditEvent read FOnEdit write FOnEdit;
    property OnExecute: TItemNotifyEvent read FOnExecute write FOnExecute;
    property OnExpand: TItemNotifyEvent read FOnExpand write FOnExpand;
    property OnSelectItem: TItemNotifyEvent read FOnSelectItem write FOnSelectItem;
    property OnSuffixEdit: TChangeEvent read FOnSuffixEdit write FOnSuffixEdit;
    property OnToolbarClick: TToolbarClickEvent read FOnToolbarClick write FOnToolbarClick;
  end;

  TPropertiesView = class(TCustomPropertiesView)
  published
    property Align;
    property Anchors;
    property Associate;
    property BiDiMode;
    property BorderStyle;
    property Categories;
		property CategoriesColor;
    property Constraints;
    property Color;
    property Ctl3D;
    property GridColor;
    property Enabled;
    property EnableVisualStyles;
    property Font;
    property Hint;
    property Images;
    property MarginColor;
    property Options;
    property RowHeight;
    property ParentColor;
    property ParentFont;
    property PopupMenu;
    property ShowHint;
    property SelectionColor;
    property SplitterPosition;
		property Style;
    property SuffixWidth;
    property TabOrder;
    property TabStop;

    property OnChange;	
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEdit;
    property OnEndDrag;
    property OnEnter;
		property OnExecute;
    property OnExit;
    property OnExpand;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseWheelDown;
    property OnMouseWheelUp;
    property OnMouseUp;
    property OnSelectItem;
    property OnStartDrag;
    property OnSuffixEdit;
    property OnToolbarClick;
    property OnVerticalScroll;
  end;

implementation

uses
  Dialogs, PropertyItemClasses, ExtCtrls, Types, PropertyUtils, ThemesSupport,
  CellEditors, SharedCommon, Math;

{ TCustomPropertiesView }

constructor TCustomPropertiesView.Create(AOwner: TComponent);
begin
  inherited;
  RegisterItemsIntoDesigner;
  ParentColor := False;
  Color := clWindow;
  FBorderStyle := bsSingle;
  FEditingItem := nil;
  FGridColor := clBtnFace;
  FIsMouseDown := False;
  FCategories := TPropertyItems.Create(Self);
  FCategories.OnItemChange := DoItemChange; { catch when single item is changed }
  FCategories.OnChange := DoItemsChange; { catch when Items are changed }
  FCategoriesColor := clBtnFace;
  FEnableVisualStyles := False;
  FMarginColor := clBtnFace;
  FOptions := [poGrid, poEnterSelectNext, poUniformSelect];
  FRowHeight := 16;
  FSelectedItem := nil;
  FSelectedIndex := 0;
  FSelectionColor := clHighlight;
  FStyle := psDefault;
  FSuffixEditingItem := nil;
  FSuffixWidth := 60;
  FPropertiesState := [];
  Width := 245;
  Height := 200;
end;

destructor TCustomPropertiesView.Destroy;
begin
  FCategories.Clear;
  FCategories.Free;
  FCategories := nil;
  inherited;
end;

procedure TCustomPropertiesView.CreateWnd;
begin
  inherited;
  ShowScrollBar(Handle, SB_HORZ, False);
  ShowScrollBar(Handle, SB_VERT, False);
  FSplitterPosition := (ClientWidth div 2) + (spaMargin div 2);
  VertScrollClipRect := ClientRect;
  VertScrollBar.LargeChange := 4;
end;

function TCustomPropertiesView.GetVertOffset(FromPos, ToPos: Integer): Integer;
begin
  Result := (FromPos - ToPos) * (RowHeight + GetGridSpace);
end;

procedure TCustomPropertiesView.DblClick;
var
  CursorPoint: TPoint;
  AItem: TCustomPropertyItem;
begin
  inherited;
  GetCursorPos(CursorPoint);
  CursorPoint := ScreenToClient(CursorPoint);
  AItem := GetItemAtPos(CursorPoint);
  if (Assigned(AItem)) and (AItem.ItemCount > 0) then
  begin
	  if (CursorPoint.X > AItem.Indent + spaMargin)
      then AItem.Expanded := not AItem.Expanded;
  end;
end;

procedure TCustomPropertiesView.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  with Params do                               
  begin
    case BorderStyle of
      bsNone: ExStyle := ExStyle and not WS_EX_STATICEDGE;
      bsSingle: ExStyle := ExStyle or WS_EX_STATICEDGE;
    end;
		with WindowClass do Style := Style and not(CS_VREDRAW);
	end;
end;

procedure TCustomPropertiesView.CMMouseLeave(var Message: TMessage);
begin
  if Assigned(HoverItem) then
  begin
    HoverItem.Display.MouseLeave;
    HoverItem := nil;
  end;
end;

function TCustomPropertiesView.GetVertScrollMax: Integer;
begin
  Result := GetVisibleCount - (ClientHeight div (RowHeight + GetGridSpace));
end;

function TCustomPropertiesView.GetVisibleCount: Integer;
  procedure CountItems(AItems: TPropertyItems; var Count: Integer);
  var
    i: Integer;
  begin
    for i := 0 to AItems.Count - 1 do
    begin
      if AItems[i].Visible then
      begin
        Inc(Count);
        if AItems[i].Expanded then CountItems(AItems[i].Items, Count);
      end;
    end;
  end;
begin
  Result := 0;
	CountItems(FCategories, Result);
end;

function TCustomPropertiesView.GetItemCount: Integer;
  procedure CountItems(AItems: TPropertyItems; var Count: Integer);
  var
    i: Integer;
  begin
    for i := 0 to AItems.Count - 1 do
    begin
      Inc(Count);
      if AItems[i].Items.Count > 0 then CountItems(AItems[i].Items, Count);
    end;
  end;
begin
  Result := 0;
  CountItems(FCategories, Result);
end;

function TCustomPropertiesView.GetSplitterRect: TRect;
begin
  Result := Rect(SplitterPosition - spaSplitterSpace, 0,
                  SplitterPosition + spaSplitterSpace + 1, ClientHeight);
end;

procedure TCustomPropertiesView.DoChange(Item: TCustomPropertyItem;
  Value: WideString);
begin
  if Assigned(FOnChange) then FOnChange(Self, Item, Value);
end;

procedure TCustomPropertiesView.DoCustomDraw(Item: TCustomPropertyItem;
  ValueRect: TRect);
begin
  if Assigned(FOnCustomDrawItem) then FOnCustomDrawItem(Self, Item, ValueRect);
end;

procedure TCustomPropertiesView.DoEdit(Item: TCustomPropertyItem;
	Value: WideString; var Accept: Boolean);
begin
  if Assigned(FOnEdit) then FOnEdit(Self, Item, Value, Accept);
end;

procedure TCustomPropertiesView.DoExecute(Item: TCustomPropertyItem);
begin
  if Assigned(FOnExecute) then FOnExecute(Self, Item);
end;

procedure TCustomPropertiesView.DoExpand(Item: TCustomPropertyItem);
begin
  if Assigned(FOnExpand) then FOnExpand(Self, Item);
end;

procedure TCustomPropertiesView.DoItemChange(Sender: TObject;
  AItem: TCustomPropertyItem;	ChangeKind: TChangeKind; Parameter: Integer);
begin
  if (ChangeKind = ckDestroy) then
  begin
    if AItem = FEditingItem then FEditingItem := nil;
    if AItem = FSuffixEditingItem then FSuffixEditingItem := nil;
    if AItem = FSelectedItem then FSelectedItem := nil;
    if AItem = FHoverItem then FHoverItem := nil;
    if AItem = FDownItem then FDownItem := nil;
  end;
	if (ChangeKind = ckUndefined) or (ChangeKind = ckValueRepaint)
    or (ChangeKind = ckValueMember) or (ChangeKind = ckValueChanged)
      then RefreshItem(AItem, ipValue);

  { toolbar }      
  if (ChangeKind = ckToolButtonClick) or (ChangeKind = ckToolButtonRedraw)
    then RefreshToolbarButton(AItem, Parameter);

  if (ChangeKind = ckCaption) or (ChangeKind = ckDisable) then RefreshItem(AItem);
  if (ChangeKind = ckDisable) then EndEditing;

  if (ChangeKind = ckCollapse) or (ChangeKind = ckExpand) then
  begin
    DoExpand(AItem);
    Invalidate;
  end;
  if (ChangeKind = ckVisible) then
  begin
    if AItem = EditingItem then EndEditing;
    RefreshEditingItem;
    Invalidate;
  end;

  if ChangeKind = ckValueChanged then
  begin
    DoChange(AItem, AItem.Value);
    if FEditingItem = AItem then FEditingItem.Editor.AsString := AItem.Value;
    ValueChanged(AItem, AItem.Value);
  end;

  if (ChangeKind = ckToolButtonClick) then
  begin
    RefreshToolbarText(AItem);
    DoToolbarClick(AItem, Parameter);
  end;
  if ChangeKind = ckSilentValue then begin end;
  if ChangeKind = ckRefresh then
  begin
    RefreshItem(AItem, ipValue);
  end;
  if ChangeKind = ckSuffixChanged then
  begin
    DoSuffixEdit(AItem, AItem.SuffixValue);
  end;
end;

procedure TCustomPropertiesView.DoItemEditorButtonClick(Sender: TObject);
begin
  DoExecute(TCustomPropertyItem(Sender));
end;

procedure TCustomPropertiesView.DoSuffixComboEdit(Sender: TObject);
begin
  if FSuffixEditingItem <> nil then
  begin
    FSuffixEditingItem.SuffixValue := FSuffixEditingItem.SuffixCombo.Text;
  end;
end;

procedure TCustomPropertiesView.DoItemsChange(Sender: TObject);
begin
  Invalidate;
end;

function TCustomPropertiesView.DoMouseWheelDown(Shift: TShiftState;
  MousePos: TPoint): Boolean;
begin
  EndEditing;
  if ssCtrl in Shift then VertScrollBar.PageDown else VertScrollBar.Next;
  Result := True;
end;

function TCustomPropertiesView.DoMouseWheelUp(Shift: TShiftState;
  MousePos: TPoint): Boolean;
begin
  EndEditing;
  if ssCtrl in Shift then VertScrollBar.PageUp else VertScrollBar.Prior;
  Result := True;
end;

procedure TCustomPropertiesView.DoSelectItem(Item: TCustomPropertyItem);
begin
  if Assigned(FOnSelectItem) then FOnSelectItem(Self, Item);
end;

procedure TCustomPropertiesView.DoItemEditorKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
	case Key of
  	VK_RETURN:
      begin
        ApplyTextBox(poEnterSelectNext in Options);
        if poEnterSelectNext in Options then SelectNext;
      end;
    VK_ESCAPE:
      begin
        EndEditing;
      end;
    VK_HOME, VK_END:
    else KeyDown(Key, Shift);
  end;
end;

procedure TCustomPropertiesView.DoSuffixEdit(Item: TCustomPropertyItem;
  Value: WideString);
begin
  if Assigned(FOnSuffixEdit) then FOnSuffixEdit(Self, Item, Value);
end;

procedure TCustomPropertiesView.DoToolbarClick(Item: TCustomPropertyItem;
  ButtonIndex: Integer);
begin
  if Assigned(FOnToolbarClick) then FOnToolbarClick(Self, Item, ButtonIndex);
end;

function TCustomPropertiesView.DrawItem(AItem: TCustomPropertyItem): Boolean;
var
  ItemTop: Integer;
  ItemRect, UpdRect, MarginRect: TRect;
begin
  ItemTop := AItem.Top;
  Result := True;

  GetClipBox(Canvas.Handle, UpdRect);
  ItemRect := Rect(0, ItemTop, ClientWidth, ItemTop + RowHeight);
  if (ItemRect.Bottom < UpdRect.Top) or (ItemRect.Top > UpdRect.Bottom) then Exit;

	if not Result then Exit; { if item is not inside client rect then skip drawing }
  with AItem do
  begin
    SetClipingRect(Canvas, ItemRect);
    with Canvas do
    begin
      Brush.Color := GridColor;
      FillRect(GetPartRect(ipSplitter));

      MarginRect := Rect(0, ItemTop, spaMargin, ItemTop + RowHeight);
      Brush.Color := MarginColor;
      FillRect(MarginRect);
    end;
    Display.BiDiMode := BiDiMode;
    Display.SetDisplayAttributes(SelectionColor, CategoriesColor, MarginColor, GridColor, IsThemed and EnableVisualStyles);
    Display.Selected := AItem = SelectedItem;
    Display.Canvas := Self.Canvas;
    Display.Images := Self.Images;
    Display.Style := Self.Style;

    if AItem.Level = 0 then
    begin
      ItemRect := Rect(spaMargin, ItemTop, ClientWidth, ItemTop + RowHeight);
    end else ItemRect := Rect(spaMargin, ItemTop, SplitterPosition, ItemTop + RowHeight);
    Display.ClientRect := ItemRect;
    Display.PaintCaption;
    if AItem.Items.Count > 0 then Display.PaintExpandButton;

    if AItem.ShowSuffix then
    begin
      ItemRect := Rect(SplitterPosition + 1, ItemTop, ClientWidth - SuffixWidth, ItemTop + RowHeight);
      Display.ClientRect := GetItemSuffixRect(AItem);
      Display.PaintSuffix;
    end else
    begin
      ItemRect := Rect(SplitterPosition + 1, ItemTop, ClientWidth, ItemTop + RowHeight);
    end;
    if AItem <> FEditingItem then
    begin
      Display.ClientRect := ItemRect;
      Display.PaintValue;
    end;
    DoCustomDraw(AItem, Display.ClientRect);

    SetClipingRect(Canvas, Self.ClientRect);
  end;
end;

procedure TCustomPropertiesView.EditSuffix(Item: TCustomPropertyItem);
var
  SuffixLeft: Integer;
begin
  if csDesigning in ComponentState then Exit;

  if Assigned(FSuffixEditingItem) then
  begin
    if FSuffixEditingItem = Item then Exit;
    FSuffixEditingItem.HideSuffix;
  end;

  if Item.ShowSuffix then
  begin
    FSuffixEditingItem := Item;
    with Item.SuffixCombo do
    begin
      Parent := Self;
      InplaceEditor := True;
      HideFocus := True;
      case Item.SuffixStyle of
        ssDropDown: Style := dsDropDown;
        ssDropDownList: Style := dsDropDownList;
      end;
      SuffixLeft := GetItemSuffixRect(Item).Left + 1;
      SetBounds(SuffixLeft, Item.Top, Self.ClientWidth - SuffixLeft, FRowHeight);
      Item.SuffixCombo.Text := Item.SuffixValue;
      OnChange := DoSuffixComboEdit;
    end;
    Item.BeginSuffixEditing;
  end else
  begin
    if Assigned(FSuffixEditingItem) then
    begin
      FSuffixEditingItem.HideSuffix;
      FSuffixEditingItem := nil;
    end;
  end;
end;

procedure TCustomPropertiesView.EndEditing;
begin
  if Assigned(FEditingItem) then
  begin
    FEditingItem.EndEditing;
    FEditingItem := nil;
  end;
  if Assigned(FSuffixEditingItem) then
  begin
    FSuffixEditingItem.HideSuffix;
    FSuffixEditingItem := nil;
  end;
end;

function TCustomPropertiesView.GetGridSpace: Integer;
begin
	if poGrid in Options then Result := 1 else Result := 0;
end;

function TCustomPropertiesView.GetItemSuffixRect(
  Item: TCustomPropertyItem): TRect;
begin
  Result := Rect(ClientWidth - SuffixWidth, Item.Top, ClientWidth, Item.Top + RowHeight);
end;

procedure TCustomPropertiesView.SetAssociate(const Value: TComponent);
var
	i: Integer;
begin
  FAssociate := Value;
  if Assigned(Value) then
  begin
		for i := 0 to GetItemCount - 1 do
    	with FindItem(i) do if (MapProperty <> '') and Enabled then Resync;
    FreeNotification(Self);
  end;
end;

procedure TCustomPropertiesView.SetBorderStyle(const Value: TBorderStyle);
begin
  FBorderStyle := Value;
  RecreateWnd;
end;

procedure TCustomPropertiesView.SetDownItem(
  const Value: TCustomPropertyItem);
begin
  if FDownItem <> nil then RefreshItem(FDownItem, ipButton);
  FDownItem := Value;
  if FDownItem <> nil then RefreshItem(FDownItem, ipButton);
end;

procedure TCustomPropertiesView.SetEnableVisualStyles(
  const Value: Boolean);
begin
  FEnableVisualStyles := Value;
  Invalidate;
end;

procedure TCustomPropertiesView.SetGridColor(const Value: TColor);
begin
  FGridColor := Value;
  Invalidate;
end;

procedure TCustomPropertiesView.SetHoverItem(
  const Value: TCustomPropertyItem);
var
  CursorPoint: TPoint;
begin
  if (FHoverItem <> Value) and Assigned(HoverItem) then
  begin
    FHoverItem.ItemState := FHoverItem.ItemState - [isHover];
    RefreshItem(FHoverItem, ipButton);
  end;
  FHoverItem := Value;
  GetCursorPos(CursorPoint);
  CursorPoint := ScreenToClient(CursorPoint);
  if Assigned(FHoverItem){ and (PtInRect(FHoverItem.GetPartRect(ipButton), CursorPoint))} then
  begin
    FHoverItem.ItemState := FHoverItem.ItemState + [isHover];
  end;
end;

procedure TCustomPropertiesView.SetImages(const Value: TImageList);
begin
  if FImages <> Value then
  begin
    FImages := Value;
    if Assigned(FImages) then FreeNotification(Self);
    Refresh;
  end;
end;

procedure TCustomPropertiesView.SetCategories(const Value: TPropertyItems);
begin
  FCategories := Value;
end;

procedure TCustomPropertiesView.SetCategoriesColor(const Value: TColor);
begin
  FCategoriesColor := Value;
  Invalidate;
end;

procedure TCustomPropertiesView.SetMarginColor(const Value: TColor);
begin
  FMarginColor := Value;
  Invalidate;
end;

procedure TCustomPropertiesView.SetOptions(const Value: TPropertyViewOptions);
begin
  FOptions := Value;
  EndEditing;
  Invalidate;
end;

procedure TCustomPropertiesView.SetRowHeight(const Value: Integer);
begin
  FRowHeight := Value;
  EndEditing;
  Invalidate;
end;

procedure TCustomPropertiesView.SetSelectedIndex(const Value: Integer);
begin
  FSelectedIndex := Value;
end;

procedure TCustomPropertiesView.SetSelectedItem(
  const Value: TCustomPropertyItem);
var
  OldSelectedItem: TCustomPropertyItem;
begin
  OldSelectedItem := FSelectedItem;
  if OldSelectedItem <> Value then
  begin
    FSelectedItem := Value;
    RefreshItem(OldSelectedItem);
    if Assigned(FSelectedItem) then
    begin
      RefreshItem(FSelectedItem);
      DoSelectItem(FSelectedItem);
      EditItem(Value, True);
      EditSuffix(Value);
    end;
  end;
end;

procedure TCustomPropertiesView.SetSelectionColor(const Value: TColor);
begin
  FSelectionColor := Value;
end;

procedure TCustomPropertiesView.SetSplitterPosition(const Value: Integer);
var
	OldValue: Integer;
begin
  OldValue := FSplitterPosition;
	if Value > spaMargin then FSplitterPosition := Value
	  else FSplitterPosition := spaMargin;
  RefreshEditingItem;
  if OldValue <> FSplitterPosition then Invalidate;
end;

procedure TCustomPropertiesView.SetStyle(const Value: TPropertiesStyle);
begin
  FStyle := Value;
  Invalidate;
end;

procedure TCustomPropertiesView.SetSuffixWidth(const Value: Integer);
begin
  FSuffixWidth := Value;
  EndEditing;
  Invalidate;
end;

procedure TCustomPropertiesView.KeyDown(var Key: Word; Shift: TShiftState);
var
	AItem: TCustomPropertyItem;
begin
  inherited;
  case Key of
    189: if Assigned(SelectedItem) then SelectedItem.Expanded := False;
    187: if Assigned(SelectedItem) then SelectedItem.Expanded := True;
  	VK_HOME: SelectedItem := FindItem(0);
  	VK_END:	SelectedItem := FindItem(ItemCount - 1);
  	VK_DOWN:
    begin
       AItem := FindNextItem(SelectedItem);
       if Assigned(AItem) then
       begin
         if AItem.Top + RowHeight + GetGridSpace > ClientHeight then VertScrollBar.Next;
         ApplyTextBox;
         SelectedItem := AItem;
       end;
    end;
    VK_UP:
    begin
      AItem := FindItem(SelectedItem.AbsoluteIndex - 1);
      if AItem <> nil then
      begin
        if AItem.Top < 0 then VertScrollBar.Prior;
        ApplyTextBox;
        SelectedItem := AItem;
      end;
    end;
    VK_RETURN:
    begin
      ApplyTextBox;
      if poEnterSelectNext in Options then
      begin
        AItem := FindNextItem(SelectedItem);
        if Assigned(AItem) then SelectedItem := AItem;
      end;
    end;
    else if Assigned(SelectedItem) then SelectedItem.Display.KeyDown(Key, Shift);
  end;
end;

procedure TCustomPropertiesView.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  ADownItem: TCustomPropertyItem;
  ItemLeft, ItemTop: Integer;
begin
  inherited;
  if not(csDesigning in ComponentState) then
  begin
	  if not Focused then SetFocus;
    if not(Button = mbMiddle) then FIsMouseDown := True;
  end;
  if PtInRect(GetSplitterRect, Point(X, Y)) then
	begin
	  Include(FPropertiesState, pvsSplitterMove);
	  Exit;
	end;
  ApplyTextBox(True);
  ADownItem := GetItemAtPos(Point(X, Y));
  if Assigned(ADownItem) then
  begin
    SelectedItem := ADownItem;
    if (ADownItem.Items.Count > 0) and (Button = mbLeft) then
    begin
      if (X > ADownItem.Indent)
 	      and (X < ADownItem.Indent + spaMargin)
          then ADownItem.Expanded := not ADownItem.Expanded;
    end;
    if (SelectedItem.ReadOnly) or (not SelectedItem.Enabled) then Exit;
    ItemLeft := SplitterPosition + 1;
    ItemTop := ADownItem.Top;
    if PtInRect(Rect(SplitterPosition + 1, ItemTop, ClientWidth, ItemTop + RowHeight), Point(X, Y)) then
    begin
      if not(SelectedItem.ReadOnly) and (SelectedItem.Enabled)
        then ADownItem.Display.MouseDown(Button, Shift, X - ItemLeft, Y - ItemTop);
    end;
  end;
end;

procedure TCustomPropertiesView.MouseMove(Shift: TShiftState; X,
  Y: Integer);
var
  AHoverItem: TCustomPropertyItem;
  ItemLeft, ItemTop: Integer;
begin
  inherited;
  if ItemCount = 0 then Exit;
  if vsRolling in ViewState then Exit;

  if PtInRect(GetSplitterRect, Point(X, Y)) then Cursor := crHSplit else Cursor := crDefault;
  if pvsSplitterMove in FPropertiesState then
	begin
	  SplitterPosition := SplitterPosition + (X - SplitterPosition);
    Exit;
	end;

	AHoverItem := GetItemAtPos(Point(X, Y));
  if Assigned(HoverItem) then
  begin
    if (HoverItem <> AHoverItem) or (X < SplitterPosition) then HoverItem.Display.MouseLeave;
  end;
  HoverItem := AHoverItem;
  if Assigned(AHoverItem) then
  begin
  	if (FIsMouseDown) and (not(poUniformSelect in Options))
      then SelectedItem := AHoverItem;
  end else Exit;
  { Hover effect }
  ItemLeft := SplitterPosition + 1;
  ItemTop := AHoverItem.Top;
  if PtInRect(Rect(SplitterPosition + 1, ItemTop, ClientWidth, ItemTop + RowHeight), Point(X, Y)) then
  begin
    AHoverItem.Display.ClientRect := Rect(ItemLeft, ItemTop, ClientWidth, ItemTop + RowHeight);
    AHoverItem.Display.Canvas := Self.Canvas;
    if not(AHoverItem.ReadOnly) and (AHoverItem.Enabled)
      then AHoverItem.Display.MouseMove(Shift, X - ItemLeft, Y - ItemTop);
  end;
end;

procedure TCustomPropertiesView.MouseUp(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  AUpItem: TCustomPropertyItem;
  ItemLeft, ItemTop: Integer;
begin
  inherited;
  if pvsSplitterMove in FPropertiesState then Exclude(FPropertiesState, pvsSplitterMove);
  FIsMouseDown := False;
  if DownItem <> nil then DownItem.ItemState := DownItem.ItemState - [isBtnDown1, isBtnDown2];

  AUpItem := GetItemAtPos(Point(X, Y));
  if Assigned(AUpItem) then
  begin
    ItemLeft := SplitterPosition + 1;
    ItemTop := AUpItem.Top;
    if PtInRect(Rect(SplitterPosition + 1, ItemTop, ClientWidth, ItemTop + RowHeight), Point(X, Y)) then
    begin
      if not(SelectedItem.ReadOnly) and (SelectedItem.Enabled)
        then AUpItem.Display.MouseUp(Button, Shift, X - ItemLeft, Y - ItemTop);
    end;
  end;
  DownItem := nil;
end;

procedure TCustomPropertiesView.Paint;
var
  Indent, ItemTop: Integer;

  procedure DrawGrid;
  begin
    with Canvas do
    begin
    	Pen.Color := MarginColor;
      MoveTo(0, ItemTop);
      LineTo(spaMargin, ItemTop);
    	Pen.Color := GridColor;
      MoveTo(spaMargin, ItemTop);
      LineTo(ClientWidth, ItemTop);
    end;  
  end;

  procedure DrawItems(AItems: TPropertyItems);
  var
    r: Integer;
  begin
    with Canvas do
      for r := 0 to AItems.Count - 1 do
      begin
        if not AItems[r].Visible then Continue;

        if AItems[r].Items.Count > 0 then
        begin
          if DrawItem(AItems[r]) then { if Item is painted }
					begin
            Inc(ItemTop, FRowHeight);
            if poGrid in Options then
            begin
              DrawGrid;
              Inc(ItemTop);
            end;
					end;
          if AItems[r].Level > 1 then Inc(Indent, spaMargin);
          if AItems[r].Expanded then DrawItems(AItems[r].Items);
        end else
        begin
          if DrawItem(AItems[r]) then { if Item is painted }
					begin
            Inc(ItemTop, FRowHeight);
            if poGrid in Options then
            begin
              DrawGrid;
              Inc(ItemTop);
            end;
					end;
        end;
      end;
  end;

begin
  inherited;
  if csReading in ComponentState then Exit;
  Indent := 0;

  Canvas.Font.Assign(Self.Font);

  VertScrollBar.Max := GetVertScrollMax;
  ShowScrollBar(Handle, SB_VERT, GetVertScrollMax > 0);

  ItemTop := -(VertScrollBar.Position * (RowHeight + GetGridSpace));

  Inc(Indent, spaMargin);
  with Canvas do
  begin
    DrawItems(FCategories);
    Brush.Color := Self.Color;
    FillRect(Rect(0, ItemTop, ClientWidth, ClientHeight));
  end;
end;

function TCustomPropertiesView.GetItemAtPos(
  APoint: TPoint): TCustomPropertyItem;
var
  y: Integer;
  done: Boolean;

  procedure CheckHit(AItems: TPropertyItems);
  var
    i, c: Integer;
  begin
    c := 0;
    for i := 0 to AItems.Count - 1 do
    begin
      if (not done) and (APoint.Y >= y) and (APoint.Y < y + RowHeight + GetGridSpace) and (AItems[c].Visible) then
      begin
        GetItemAtPos := AItems[c];
        done := True;
      end;
      if AItems[c].Visible then Inc(y, FRowHeight + GetGridSpace);
      if (AItems[c].Items.Count > 0) and (not done) and (AItems[c].Expanded) and (AItems[c].Visible) then
      begin
        CheckHit(AItems[c].Items);
      end;
      Inc(c);
    end;
  end;

begin
  Result := nil;
  done := False;
  y := 0 - (VertScrollBar.Position * (RowHeight + GetGridSpace));
  CheckHit(FCategories);
end;

procedure TCustomPropertiesView.RefreshEditingItem;
var
  EditRect: TRect;
begin
  if Assigned(EditingItem) and Assigned(EditingItem.Editor) then
  begin
    EditRect := Rect(SplitterPosition + 1, EditingItem.Top, ClientWidth, EditingItem.Top + RowHeight);
    if EditingItem.ShowSuffix then EditRect.Right := GetItemSuffixRect(EditingItem).Left;    
    EditingItem.Editor.SetBounds(EditRect.Left, EditRect.Top, EditRect.Right - EditRect.Left, FRowHeight);
  end;
end;

procedure TCustomPropertiesView.RefreshItem(Item: TCustomPropertyItem;
  ItemPart: TPropertyItemPart);
var
  ARect: TRect;
  ItemTop: Integer;
begin
  if Assigned(Item) and Item.Visible then
  begin
    ItemTop := Item.Top;
    case ItemPart of
      ipAll:  ARect := Rect(0, ItemTop, ClientWidth, ItemTop + RowHeight);
      ipCaption:  ARect := Rect(spaMargin, ItemTop, SplitterPosition, ItemTop + RowHeight);
      ipValue:  ARect := Rect(SplitterPosition + 1, ItemTop, ClientWidth, ItemTop + RowHeight);
    end;
    InvalidateRect(Handle, @ARect, False);
  end;
end;

procedure TCustomPropertiesView.RefreshToolbarButton(
  Item: TCustomPropertyItem; ButtonIndex: Integer);
var
  BtnRect: TRect;
  BtnLeft, BtnTop: Integer;
begin
  with Item as TToolbarItem do
  begin
    BtnLeft := 0;
    BtnTop := Top;
    case Alignment of
      baLeftJustify: BtnLeft := SplitterPosition + 1 + ButtonIndex * ButtonWidth;
      baRightJustify: BtnLeft := ClientWidth - ButtonWidth - (((Count - 1) - ButtonIndex) * ButtonWidth);
    end;
    BtnRect := Rect(BtnLeft, BtnTop, BtnLeft + ButtonWidth, BtnTop + RowHeight);
  end;
  InvalidateRect(Handle, @BtnRect, False);
end;

procedure TCustomPropertiesView.RefreshToolbarText(
  Item: TCustomPropertyItem);
var
  TxtRect: TRect;
begin
  with Item as TToolbarItem do
    if ShowText then
    begin
      TxtRect := Rect(Count * GetToolbarButtonWidth + 2, Item.Top, ClientWidth, Item.Top + RowHeight);
      InvalidateRect(Handle, @TxtRect, False);
    end;     
end;

procedure TCustomPropertiesView.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;
  if (Operation = opRemove) and (AComponent = FImages)
    then Images := nil;
  if (Operation = opRemove) and (AComponent = FAssociate)
    then Associate := nil;
end;

procedure TCustomPropertiesView.RegisterItemsIntoDesigner;
begin
  RegisterClasses([TDateItem, TTrackBarItem, TTextualItem, TSpinItem, TComboBoxItem,
    TMemoItem, TCheckBoxItem, TColorItem, TFontNameItem, TFontStyleItem, TImageItem,
    TExecuteItem, TAlignmentItem, TToolbarItem, TVertAlignmentItem, TRadioItem]);
end;

procedure TCustomPropertiesView.ValueChanged(Item: TCustomPropertyItem;
  const Value: WideString);
begin

end;

procedure TCustomPropertiesView.CMDesignHitTest(
  var Message: TCMDesignHitTest);
var
  CursorPoint: TPoint;
  AItem: TCustomPropertyItem;
begin
  Message.Result := 0;
  GetCursorPos(CursorPoint);
  CursorPoint := ScreenToClient(CursorPoint);
  AItem := GetItemAtPos(CursorPoint);
  if (AItem = nil) or (AItem.Items.Count = 0) then Exit;
  if (CursorPoint.X > AItem.Indent) and (CursorPoint.X < AItem.Indent + spaMargin)
	  then Message.Result := 1;
end;

procedure TCustomPropertiesView.CMFontChanged(var Message: TMessage);
begin
  inherited;
end;

procedure TCustomPropertiesView.WMSize(var Message: TWMSize);
var
	r: TRect;
begin
	inherited;
  if FOldHeight <> Height then
  begin
    r := Rect(0, ClientHeight - (ClientHeight - FOldHeight), ClientWidth, ClientHeight);
    InvalidateRect(Handle, @r, False);
    FOldHeight := ClientHeight;
  end;
	if FOldWidth <> Width then
  begin
    r := Rect(ClientWidth - (ClientWidth - FOldWidth), 0, ClientWidth, ClientHeight);
    InvalidateRect(Handle, @r, False);
    FOldWidth := ClientWidth;
  end;
  RefreshEditingItem;
  VertScrollBar.Max := GetVertScrollMax;
  ShowScrollBar(Handle, SB_VERT, GetVertScrollMax > 0);
  VertScrollClipRect := ClientRect;
end;

procedure TCustomPropertiesView.WMVScroll(var Message: TWMVScroll);
begin
  EndEditing;
	inherited;
end;

function TCustomPropertiesView.FindItem(
  const AbsoluteIndex: Integer): TCustomPropertyItem;
var
	c: Integer;
  done: Boolean;
  { note: Roll inside tree until c = AbsuluteIndex
  				and then return current item }
  procedure FindItem(AItems: TPropertyItems);
  var
    i: Integer;
  begin
    for i := 0 to AItems.Count - 1 do
    begin
    	if done then Exit;
      if c = AbsoluteIndex then
      begin
        Result := AItems[i];
        done := True;
        Break;
      end;
    Inc(c);
    if AItems[i].Items.Count > 0 then FindItem(AItems[i].Items);
    end;
  end;
begin
  done := False;
	c := 0;
	Result := nil;
  FindItem(FCategories);
end;

function TCustomPropertiesView.FindNextItem(
  Item: TCustomPropertyItem): TCustomPropertyItem;

  function NextItem(AItem: TCustomPropertyItem; AItems: TPropertyItems; Include: Boolean): TCustomPropertyItem;
  var
    i, c: Integer;
  begin
    Result := nil;
    if (AItem.Items.Count > 0) and (AItem.Expanded) and (Include) then
    begin
      Result := NextItem(AItem.Items[0], AItem.Items, True);
      if Result <> nil then Exit;
    end;
    c := 0;
    for i := AItem.Index to AItems.Count - 1 do
    begin
      if (AItems[i] = AItem) and (not Include) then Continue;
      if AItems[i].Visible then
      begin                           
        Result := AItems[i];
        Exit;
      end;
      c := i;
    end;
    if c = AItems.Count then
    begin
      if AItem.ParentItem = nil then Exit;
      Result := NextItem(AItem.ParentItem, AItem.ParentItem.ParentItems, False);
      if Result <> nil then Exit;
    end;
    
  end;
begin
  Result := NextItem(Item, Item.ParentItems, (Item.Items.Count > 0) and (Item.Expanded));
end;

function TCustomPropertiesView.FindPreviousItem(
  Item: TCustomPropertyItem): TCustomPropertyItem;

  function PreviousItem(AItem: TCustomPropertyItem; AItems: TPropertyItems; Include: Boolean): TCustomPropertyItem;
  var
    i, c: Integer;
  begin
    Result := nil;                              
    if (AItem.Items.Count > 0) and (AItem.Expanded) and (Include) then
    begin
      Result := PreviousItem(AItem, AItem.Items, False);
      if Result <> nil then Exit;
    end;   
    c := 0;
    for i := AItem.Index downto 0 do
    begin
      if (AItems[i] = AItem) then Continue;
      if AItems[i].Visible then
      begin                           
        Result := AItems[i];
        Exit;
      end;
      c := i;
    end;
    if c = 0 then
    begin
      Result := AItem.ParentItem;
      if Result <> nil then Exit;
    end;
  end;
begin
  Result := PreviousItem(Item, Item.ParentItems, False);
end;

procedure TCustomPropertiesView.EditItem(Item: TCustomPropertyItem; Focus: Boolean);
var
  EditWidth: Integer;
begin
  if csDesigning in ComponentState then Exit;
  if Assigned(FEditingItem) then
  begin
    if FEditingItem = Item then Exit;
    FEditingItem.EndEditing; 
  end;

  if (Assigned(Item.Editor)) and (Item.Enabled) and (Item.Visible)
    and (not Item.ReadOnly) and (Item.IsEditable) and (Item.IsDisplayed) then
  begin
    FEditingItem := Item;
    EditWidth := ClientWidth - SplitterPosition - 1;
    if Item.ShowSuffix then Dec(EditWidth, SuffixWidth);

    with Item.Editor do
    begin
      Parent := Self;
      BorderStyle := bsNone;
      SetBounds(SplitterPosition + 1, Item.Top, EditWidth, FRowHeight);
      OnKeyDown := DoItemEditorKeyDown;
      OnChange := DoItemEditorEdit;
      if Item is TExecuteItem then TExecuteItem(Item).OnExecute := DoItemEditorButtonClick;
    end;
    Item.Editor.EditorUpdating := True; { do not fire inplace edit events }
    Item.BeginEditing;
    Item.Editor.EditorUpdating := False;
    Windows.SetFocus(Item.Editor.Handle);
  end else
  begin
    if Assigned(FEditingItem) then
    begin
      FEditingItem.EndEditing;
      FEditingItem := nil;
    end;
    Windows.SetFocus(Self.Handle);
  end;
end;

procedure TCustomPropertiesView.DeleteItem(Item: TCustomPropertyItem);
begin

end;

function TCustomPropertiesView.GetChildOwner: TComponent;
begin
  Result := TComponent(Self);
end;

procedure TCustomPropertiesView.GetChildren(Proc: TGetChildProc;
  Root: TComponent);
var
  i: Integer;
begin
  inherited;
	{ this will save columns as childrens into dfm }
  for i := 0 to ItemCount - 1 do Proc(FindItem(i));
end;

function TCustomPropertiesView.GetToolbarButtonWidth: Integer;
begin
  Result := FRowHeight + 1;
end;

procedure TCustomPropertiesView.ApplyTextBox(Cancel: Boolean);
var
  Accept: Boolean;
begin
  if (Assigned(FSuffixEditingItem)) then
  begin
    FSuffixEditingItem.SuffixValue := FSuffixEditingItem.SuffixCombo.Text;
  end;

  if Assigned(FEditingItem) then
  begin
    if FEditingItem.AsString <> FEditingItem.Editor.AsString then
    begin
      Accept := True;
      DoEdit(FEditingItem, FEditingItem.Editor.AsString, Accept);
      if Accept then FEditingItem.Value := FEditingItem.Editor.AsString else
      begin
        FIsMouseDown := False;
        FEditingItem.Editor.AsString := FEditingItem.Value;
        if Cancel then EndEditing;
      end;
    end;
    if not Cancel then FEditingItem.Editor.SelectAll;
  end;
end;

procedure TCustomPropertiesView.DoEnter;
begin
  inherited;
  RefreshItem(SelectedItem, ipMargin);
  RefreshItem(SelectedItem, ipCaption);
end;

procedure TCustomPropertiesView.DoExit;
begin
  inherited;
  ApplyTextBox;
  EndEditing;
  RefreshItem(SelectedItem, ipCaption);
  RefreshItem(SelectedItem, ipMargin);
end;

procedure TCustomPropertiesView.WMKillFocus(var Message: TWMSetFocus);
begin
	inherited;
  
end;

procedure TCustomPropertiesView.DoItemEditorEdit(Sender: TObject);
var
  Accept: Boolean;
begin
  with Sender as TCellEditor do
  begin
    SelectedItem.Value := Text;
    DoEdit(SelectedItem, SelectedItem.Value, Accept);
  end;
end;

procedure TCustomPropertiesView.SelectNext;
var
  ANextItem: TCustomPropertyItem;
begin
  if poEnterSelectNext in Options then
  begin
    ANextItem := FindNextItem(SelectedItem);
    if Assigned(ANextItem) then SelectedItem := ANextItem;
  end;
end;

procedure TCustomPropertiesView.LoadProperties(AParentItem: TCustomPropertyItem);

  procedure RollProperties(RollObject: TObject; AItems: TPropertyItems);
  var
    PropCount, i: Integer;
    TempList: PPropList;
    AClass: TClass;
    AObj: TObject;
    AItem: TCustomPropertyItem;
    AItemClass: TPropertyItemClass;
  begin
    PropCount := GetPropList(RollObject.ClassInfo, [tkUnknown, tkInteger, tkChar, tkEnumeration, tkFloat,
      tkString, tkSet, tkClass, tkMethod, tkWChar, tkLString, tkWString,
        tkVariant, tkArray, tkRecord, tkInterface, tkInt64, tkDynArray], nil);

    GetMem(TempList, PropCount * SizeOf(Pointer));

    GetPropList(RollObject.ClassInfo, [tkUnknown, tkInteger, tkChar, tkEnumeration, tkFloat,
      tkString, tkSet, tkClass, tkMethod, tkWChar, tkLString, tkWString,
        tkVariant, tkArray, tkRecord, tkInterface, tkInt64, tkDynArray], TempList);

    for i := 0 to PropCount - 1 do
    begin
      case PropType(RollObject, TempList[i]^.Name) of
        tkClass:  begin
                    AClass := GetObjectPropClass(RollObject, TempList[i]);
                    AObj := GetObjectProp(RollObject, TempList[i], AClass);
                    if Assigned(AObj) then
                    begin
                      AItem := AItems.Add(TTextualItem, TempList[i]^.Name, '');
                      RollProperties(AObj, AItem.Items);
                    end;
                    AItemClass := nil;
                  end;
        tkString, tkWString, tkLString,
        tkWChar, tkChar, tkVariant: AItemClass := TTextualItem;
        tkInteger, tkFloat, tkInt64: AItemClass := TSpinItem;
        tkEnumeration: AItemClass := TComboBoxItem;
        tkSet: AItemClass := TToolbarItem;
        else AItemClass := TTextualItem;
      end; { case }
      if AItemClass <> nil then
      begin
        AItems.Add(AItemClass, TempList[i]^.Name, GetPropValue(RollObject, TempList[i]^.Name, True));
      end;
    end; { for }
    FreeMem(TempList);
  end;
begin
  if Associate <> nil then RollProperties(Associate, AParentItem.Items);
end;

end.
