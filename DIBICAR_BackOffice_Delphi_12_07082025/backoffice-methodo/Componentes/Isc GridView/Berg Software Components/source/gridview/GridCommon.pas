{
  GridView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit GridCommon;

interface

uses
  Windows, Classes, Graphics;

const
  crColumnNoDragDrop = 3001;
  crHorzSplit = 3000;
  crOutlookHorzSplit = 3002;
  crIndicatorSelect = 3006;
  exCellOut = 'Cell out of bounds';
  exColOut = 'Column out of bounds';
  exRowOut = 'Row out of bounds';
  sizDropButton = 16;
  sizDragArrowHeight = 9;
  sizDragArrowWidth = 9;
  sizFooterSplitter = 4;
  sizIndicator = 12;
  sizInputSplitter = 6;

  spAllowDragDistance = 3;
  spDragBoxToCursorSpace = 4;
  spThemedHeaderMargin = 11;
  spCellTextMargin = 2;

type
  TGridArea = (gaNone, gaBody, gaFooter, gaHeader, gaIndicator, gaInput);

implementation

uses
  ExtCtrls;

end.


