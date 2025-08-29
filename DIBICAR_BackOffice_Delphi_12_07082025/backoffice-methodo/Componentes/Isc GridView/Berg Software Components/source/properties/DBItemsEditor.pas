{
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit DBItemsEditor;

interface

uses
  ItemsEditor, PropertyItems, DBPropertyItems;

type
  DBItemForm = class(TItemForm)
  protected
    procedure ButtonClick(ItemCaption: string); override;
  end;

implementation

{ DBItemForm }


{ DBItemForm }

procedure DBItemForm.ButtonClick(ItemCaption: string);
begin
  if ItemCaption = 'Textual Item' then AddItem(TDBTextualItem);
  if ItemCaption = 'Spin Item' then AddItem(TDBSpinItem);
  if ItemCaption = 'CheckBox Item' then AddItem(TDBCheckBoxItem);
  if ItemCaption = 'ComboBox Item' then AddItem(TDBComboBoxItem);
  if ItemCaption = 'Date Item' then AddItem(TDBDateItem);
  if ItemCaption = 'Execute Item' then AddItem(TDBExecuteItem);
  if ItemCaption = 'Color Item' then AddItem(TDBColorItem);
  if ItemCaption = 'Image Item' then AddItem(TDBImageItem);
  if ItemCaption = 'Font Name Item' then AddItem(TDBFontNameItem);
  if ItemCaption = 'TrackBar Item' then AddItem(TDBTrackBarItem);
  if ItemCaption = 'Radio Item' then AddItem(TDBRadioItem);
  if ItemCaption = 'Toolbar Item' then AddItem(TDBToolbarItem);
  if ItemCaption = 'Font Style Item' then AddItem(TDBFontStyleItem);
  if ItemCaption = 'Alignment Item' then AddItem(TDBAlignmentItem);
  if ItemCaption = 'Vertical Alignment Item' then AddItem(TDBVertAlignmentItem);
end;

end.
