{
  PropertiesView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit PropertyUtils;

interface

uses
  Classes, Types, Windows, Graphics, PropertiesView;

procedure SetClipingRect(Canvas: TCanvas; ARect: TRect);

implementation

uses
  SysUtils;

procedure SetClipingRect(Canvas: TCanvas; ARect: TRect);
var
  CLPRGN: HRGN;
begin
  with ARect do CLPRGN := CreateRectRgn(Left, Top, Right, Bottom);
  SelectClipRgn(Canvas.Handle, CLPRGN);
  DeleteObject(CLPRGN);
end;

end.
