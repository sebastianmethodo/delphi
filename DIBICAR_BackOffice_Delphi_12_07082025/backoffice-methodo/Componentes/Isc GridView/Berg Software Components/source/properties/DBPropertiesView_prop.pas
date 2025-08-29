{
  PropertiesView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}


unit DBPropertiesView_prop;

interface

uses
  Classes, PropertyItems, DBPropertiesView, PropertiesView_prop, DBItemsEditor,
  DesignEditors, DesignIntf;

type
  TDBItemsProperty = class(TItemsProperty)
  protected
    function GetItemFormClass: TItemFormClass; override;
  end;

  TItemFieldsListProperty = class(TPropertyEditor)
  public
    function GetAttributes: TPropertyAttributes; override;
		function GetValue: string; override;
    procedure GetValues(Proc: TGetStrProc); override;
    procedure SetValue(const Value: string); override;
  end;


implementation

uses
  Controls, Dialogs;

{ TDBItemsProperty }

function TDBItemsProperty.GetItemFormClass: TItemFormClass;
begin
  Result := DBItemForm;
end;

{ TItemFieldsListProperty }

function TItemFieldsListProperty.GetAttributes: TPropertyAttributes;
begin
	Result := [paValueList];
end;

function TItemFieldsListProperty.GetValue: string;
begin
	Result := (GetComponent(0) as TCustomPropertyItem).FieldName;
end;

procedure TItemFieldsListProperty.GetValues(Proc: TGetStrProc);
var
  i: Integer;
  AItem: TCustomPropertyItem;
begin
  AItem := GetComponent(0) as TCustomPropertyItem;
  with AItem.GetParentControl as TDBPropertiesView do
  begin
    if Assigned(DataSource) and Assigned(DataSource.DataSet) then
    begin
      for i := 0 to DataSource.DataSet.FieldCount - 1 do
      Proc(DataSource.DataSet.Fields[i].FieldName);
    end;
  end;
end;

procedure TItemFieldsListProperty.SetValue(const Value: string);
begin
  inherited;
	(GetComponent(0) as TCustomPropertyItem).FieldName := Value;
end;

end.
