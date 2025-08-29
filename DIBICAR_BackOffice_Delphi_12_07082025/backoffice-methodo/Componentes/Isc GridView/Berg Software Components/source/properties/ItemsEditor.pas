{
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}


{$R ButtonImagesRes.res}

unit ItemsEditor;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DesignWindows, DesignIntf, ComCtrls, ToolWin, PropertiesView,
  PropertyItems, PropertyItemClasses, ImgList;

type
  TItemForm = class(TDesignWindow)
    ItemsTree: TTreeView;
    ToolbarImages: TImageList;
    ToolsImages: TImageList;
    CoolBar1: TCoolBar;
    Tools: TToolBar;
    btnDelete: TToolButton;
    btnClear: TToolButton;
    ToolButton14: TToolButton;
    btnUp: TToolButton;
    btnDown: TToolButton;
    Toolbar: TToolBar;
    procedure ItemsTreeChange(Sender: TObject; Node: TTreeNode);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnUpClick(Sender: TObject);
    procedure btnDownClick(Sender: TObject);
    procedure ItemsTreeDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure ItemsTreeDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
  private
    FDesigner: IDesigner;
    FOwnerControl: TPersistent;
    FEditingItem: TCustomPropertyItem;
    procedure RefreshItems;
  protected
    function GetItemImageIndex(ItemClass: TPropertyItemClass): Integer; virtual;
    procedure AddButton(ItemCaption, ResString: string);
    procedure AddItem(ItemClass: TPropertyItemClass);
    procedure ButtonClick(ItemCaption: string); virtual;
    procedure CreateButtons; virtual;
    procedure DoButtonClick(Sender: TObject); dynamic;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
  	procedure UpdateItem(Item: TCustomPropertyItem);
    property Designer: IDesigner read FDesigner write FDesigner;
    property OwnerControl: TPersistent read FOwnerControl write FOwnerControl;
    property EditingItem: TCustomPropertyItem read FEditingItem write FEditingItem;
  end;

implementation

{$R *.dfm}

{ TItemForm }

function TItemForm.GetItemImageIndex(
  ItemClass: TPropertyItemClass): Integer;
begin
  Result := -1;
  if ItemClass = TTextualItem then Result := 16;
  if ItemClass = TSpinItem then Result := 15;
  if ItemClass = TCheckBoxItem then Result := 14;
  if ItemClass = TComboBoxItem then Result := 13;
  if ItemClass = TMemoItem then Result := 12;
  if ItemClass = TDateItem then Result := 11;
  if ItemClass = TExecuteItem then Result := 10;
  if ItemClass = TColorItem then Result := 9;
  if ItemClass = TImageItem then Result := 8;
  if ItemClass = TFontNameItem then Result := 7;
  if ItemClass = TTrackBarItem then Result := 6;
  if ItemClass = TRadioItem then Result := 5;
  if ItemClass = TToolbarItem then Result := 4;
  if ItemClass = TFontStyleItem then Result := 3;
  if ItemClass = TAlignmentItem then Result := 2;
  if ItemClass = TVertAlignmentItem then Result := 1;             
end;

procedure TItemForm.AddItem(ItemClass: TPropertyItemClass);
var
	AItem, ParentItem: TCustomPropertyItem;
  NewNode: TTreeNode;
begin
	with FOwnerControl as TPropertiesView do
  	if ItemsTree.Selected.AbsoluteIndex = 0 then { root }
  	begin
      AItem := Categories.Add(ItemClass);
    end else
    begin
		  ParentItem := FindItem(ItemsTree.Selected.AbsoluteIndex - 1);
			AItem := ParentItem.Items.Add(ItemClass);
    end;
  NewNode := ItemsTree.Items.AddChild(ItemsTree.Selected, '');
  NewNode.ImageIndex := GetItemImageIndex(ItemClass);
  NewNode.SelectedIndex := NewNode.ImageIndex;
  NewNode.Data := AItem; { connect node and item }
  ItemsTree.Selected.Expand(False);
  Designer.Modified;
end;

procedure TItemForm.AddButton(ItemCaption, ResString: string);
var
  AButton: TToolButton;
  ABitmap: TBitmap;
begin
  AButton := TToolButton.Create(Self);
  AButton.Hint := ItemCaption;
  AButton.ShowHint := True;
  AButton.ImageIndex := ToolbarImages.Count;
  AButton.OnClick := DoButtonClick;
  Toolbar.InsertControl(AButton);
  ABitmap := TBitmap.Create;
  ABitmap.LoadFromResourceName(HInstance, ResString);
  ToolbarImages.AddMasked(ABitmap, ABitmap.Canvas.Pixels[0, ABitmap.Height - 1]);
end;

procedure TItemForm.ButtonClick(ItemCaption: string);
begin
  if ItemCaption = 'Textual Item' then AddItem(TTextualItem);
  if ItemCaption = 'Spin Item' then AddItem(TSpinItem);
  if ItemCaption = 'CheckBox Item' then AddItem(TCheckBoxItem);
  if ItemCaption = 'ComboBox Item' then AddItem(TComboBoxItem);
  if ItemCaption = 'Memo Item' then AddItem(TMemoItem);
  if ItemCaption = 'Date Item' then AddItem(TDateItem);
  if ItemCaption = 'Execute Item' then AddItem(TExecuteItem);
  if ItemCaption = 'Color Item' then AddItem(TColorItem);
  if ItemCaption = 'Image Item' then AddItem(TImageItem);
  if ItemCaption = 'Font Name Item' then AddItem(TFontNameItem);
  if ItemCaption = 'TrackBar Item' then AddItem(TTrackBarItem);
  if ItemCaption = 'Radio Item' then AddItem(TRadioItem);
  if ItemCaption = 'Toolbar Item' then AddItem(TToolbarItem);
  if ItemCaption = 'Font Style Item' then AddItem(TFontStyleItem);
  if ItemCaption = 'Alignment Item' then AddItem(TAlignmentItem);
  if ItemCaption = 'Vertical Alignment Item' then AddItem(TVertAlignmentItem);
end;

procedure TItemForm.CreateButtons;
begin
  { Buttons need to be added in reverse order }
  AddButton('Vertical Alignment Item', 'TVERTALIGNMENTITEM');
  AddButton('Alignment Item', 'TALIGNMENTITEM');
  AddButton('Font Style Item', 'TFONTSTYLEITEM');
  AddButton('Toolbar Item', 'TTOOLBARITEM');
  AddButton('Radio Item', 'TRADIOITEM');
  AddButton('TrackBar Item', 'TTRACKBARITEM');
  AddButton('Font Name Item', 'TFONTNAMEITEM');
  AddButton('Image Item', 'TIMAGEITEM');
  AddButton('Color Item', 'TCOLORITEM');
  AddButton('Execute Item', 'TEXECUTEITEM');
  AddButton('Date Item', 'TDATEITEM');
  AddButton('Memo Item', 'TTEXTUALITEM');
  AddButton('ComboBox Item', 'TCOMBOBOXITEM');
  AddButton('CheckBox Item', 'TCHECKBOXITEM');
  AddButton('Spin Item', 'TSPINITEM');
  AddButton('Textual Item', 'TTEXTUALITEM');
end;

procedure TItemForm.DoButtonClick(Sender: TObject);
begin
  with Sender as TToolButton do ButtonClick(Hint);
end;

procedure TItemForm.RefreshItems;
  procedure AddItemsInNode(AItems: TPropertyItems; Node: TTreeNode);
  var
    i: Integer;
    ANode: TTreeNode;
  begin
    for i := 0 to AItems.Count - 1 do
    begin
      ANode := ItemsTree.Items.AddChild(Node, AItems[i].Caption);
      ANode.ImageIndex := GetItemImageIndex(TPropertyItemClass(AItems[i].ClassType));
      ANode.SelectedIndex := ANode.ImageIndex;
      ANode.Data := AItems.Item[i]; { link node and item }
      if AItems.Item[i].Items.Count > 0 then AddItemsInNode(AItems.Item[i].Items, ANode);
    end;
  end;
  
begin
  ItemsTree.Items.Clear;
	with FOwnerControl as TPropertiesView do
  begin
    with ItemsTree.Items.Add(nil, '(Root)') do
    begin
      ImageIndex := 0;
      SelectedIndex := 0;
    end;
    AddItemsInNode(Categories, ItemsTree.TopItem);
  end;
  ItemsTree.Items[0].Expand(True);
end;

procedure TItemForm.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;
  { we need to free (and close) this window
    when FOwnerControl (component) has been deleted }
  if (Operation = opRemove) and (AComponent = FOwnerControl) then Free;
end;

procedure TItemForm.UpdateItem(Item: TCustomPropertyItem);
begin
	ItemsTree.Items[Item.AbsoluteIndex + 1].Text := Item.Caption;
end;

procedure TItemForm.ItemsTreeChange(Sender: TObject; Node: TTreeNode);
var
  AItem: TCustomPropertyItem;
begin
  if TObject(Node.Data) is TCustomPropertyItem then
  begin
    AItem := TCustomPropertyItem(Node.Data);
	  Designer.SelectComponent(AItem);
    EditingItem := AItem;
    btnUp.Enabled := AItem.Index > 0;
    btnDown.Enabled := AItem.Index < AItem.ParentItems.Count - 1;
  end else
  begin
    Designer.SelectComponent(FOwnerControl);
    EditingItem := nil;
    btnUp.Enabled := False;
    btnDown.Enabled := False;
  end;
end;

{ Form generated code }

procedure TItemForm.FormCreate(Sender: TObject);
begin
  CreateButtons;
end;

procedure TItemForm.FormShow(Sender: TObject);
begin
  { note: next line notify window (Self)
          that FOwner will be destroyed }
  TPropertiesView(FOwnerControl).FreeNotification(Self);
  Caption := 'Items Editor - ' + TPropertiesView(FOwnerControl).Name;
  RefreshItems;
end;

procedure TItemForm.FormDestroy(Sender: TObject);
begin
  TPropertiesView(FOwnerControl).RemoveFreeNotification(Self);
end;

procedure TItemForm.btnDeleteClick(Sender: TObject);
begin
	if ItemsTree.Selected.IsFirstNode then Exit;
	with FOwnerControl as TPropertiesView do
  begin
    Designer.NoSelection;
    FindItem(ItemsTree.Selected.AbsoluteIndex - 1).Delete;
    ItemsTree.Selected.Delete;
  end;
end;

procedure TItemForm.btnClearClick(Sender: TObject);
begin
	with FOwnerControl as TPropertiesView do
  begin
    Designer.NoSelection;
    Categories.Clear;
    ItemsTree.Items[0].DeleteChildren;
  end;
end;

procedure TItemForm.btnUpClick(Sender: TObject);
var
  AItem: TCustomPropertyItem;
  ANode, APrevNode: TTreeNode;
  Expanded: Boolean;
begin
  ANode := ItemsTree.Selected;
  if TObject(ANode.Data) is TCustomPropertyItem then 
  begin
    AItem := TCustomPropertyItem(ANode.Data);
    Designer.NoSelection;
    APrevNode := ANode.Parent.Item[ANode.Index - 1];
    Expanded := ANode.Expanded;
    ANode.MoveTo(APrevNode, naInsert);
    ANode.Expanded := Expanded;
    ItemsTree.Selected := ANode;
    { move item }
    AItem.ParentItems.MoveItem(AItem.Index, AItem.PrevItem.Index);
    ItemsTreeChange(ItemsTree, ANode);
  end;
end;

procedure TItemForm.btnDownClick(Sender: TObject);
var
  AItem: TCustomPropertyItem;
  ANode, ANextNode: TTreeNode;
  Expanded: Boolean;
begin
  ANode := ItemsTree.Selected;
  if TObject(ANode.Data) is TCustomPropertyItem then 
  begin
    AItem := TCustomPropertyItem(ANode.Data);
    Designer.NoSelection;
    ANextNode := ANode.Parent.Item[ANode.Index + 1];
    Expanded := ANextNode.Expanded;
    ANextNode.MoveTo(ANode, naInsert);
    ANextNode.Expanded := Expanded;
    ItemsTree.Selected := ANode;
    { move item }
    AItem.ParentItems.MoveItem(AItem.Index, AItem.NextItem.Index);
    ItemsTreeChange(ItemsTree, ANode);
  end;
end;

procedure TItemForm.ItemsTreeDragDrop(Sender, Source: TObject; X,
  Y: Integer);
var
  ASourceItem, ATargetItem: TCustomPropertyItem;
  ANode: TTreeNode;
begin
  ANode := ItemsTree.GetNodeAt(X, Y);
  if Assigned(ANode) then
  begin
    ASourceItem := TCustomPropertyItem(ItemsTree.Selected.Data);
    ATargetItem := TCustomPropertyItem(ANode.Data);
    if ANode.AbsoluteIndex > 0 then
    begin
      ASourceItem.ParentItems.MoveItemTo(ASourceItem, ATargetItem);
    end else
    begin
      ASourceItem.ParentItems.MoveItemTo(ASourceItem, TPropertiesView(FOwnerControl).Categories);
    end;
    ItemsTree.Selected.MoveTo(ANode, naAddChild);
    Designer.Modified;
  end;
end;

procedure TItemForm.ItemsTreeDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
var
  ANode: TTreeNode;
begin
  ANode := ItemsTree.GetNodeAt(X, Y);
  Accept := (Assigned(ANode)) and (ItemsTree.Selected.AbsoluteIndex <> 0)
    and (ANode <> ItemsTree.Selected);
end;

end.
