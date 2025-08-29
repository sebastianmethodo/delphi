{
  PropertiesView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit PropertiesView_reg;

interface

uses
	Classes, Controls, DesignIntf, PropertiesView, DBPropertiesView,
  PropertiesView_prop, PropertyItems, PropertyItemClasses, DBPropertiesView_prop;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('Berg', [TPropertiesView, TDBPropertiesView]);
  RegisterComponentEditor (TPropertiesView, TPropertiesViewComponentEditor);
  RegisterPropertyEditor(TypeInfo(WideString), TCustomPropertyItem, 'Caption', TItemCaptionProperty);
  { property editors for both versions }
  RegisterPropertyEditor(TypeInfo(TPropertyItems), TPropertiesView, 'Categories', TItemsProperty);
  RegisterPropertyEditor(TypeInfo(TPropertyItems), TDBPropertiesView, 'Categories', TDBItemsProperty);
  { FieldName list }
  RegisterPropertyEditor(TypeInfo(WideString), TCustomPropertyItem, 'FieldName', TItemFieldsListProperty);
end;

end.
