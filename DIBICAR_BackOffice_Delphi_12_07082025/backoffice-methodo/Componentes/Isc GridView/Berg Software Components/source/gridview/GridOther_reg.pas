{
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}
unit GridOther_reg;

interface

procedure Register;

implementation

uses
  Classes, DataCellSource, GridPrint;

procedure Register;
begin
  RegisterComponents('Berg', [TDataCellSource, TGridPrint]);
end;

end.
 