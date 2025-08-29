{
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit GridView_reg;

interface

uses
	DesignIntf, Classes, CustomGridView, GridView, GridView_prop, Columns;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('Berg', [TGridView]);
  RegisterComponentEditor (TCustomGridView, TGridViewComponentEditor);
  RegisterPropertyEditor(TypeInfo(TColumns), TCustomGridView, 'Columns', TColumnsProperty);
end;

end.
