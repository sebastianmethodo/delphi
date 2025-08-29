{
  GridView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit DBGridView_reg;

interface

uses
 	DesignIntf, Classes, DBGridView, DBGridView_prop, Columns, DBColumns;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('Berg', [TDBGridView]);
  RegisterPropertyEditor(TypeInfo(TColumns), TDBGridView, 'Columns', TDBColumnsProperty);
  RegisterPropertyEditor(TypeInfo(string), TDBCustomColumn, 'FieldName', TFieldNameProperty);
  RegisterPropertyEditor(TypeInfo(string), TLookupColumn, 'KeyFieldName', TLookupKeyFieldProperty);
  RegisterPropertyEditor(TypeInfo(string), TLookupColumn, 'ListFieldName', TLookupListFieldProperty);
end;

end.
