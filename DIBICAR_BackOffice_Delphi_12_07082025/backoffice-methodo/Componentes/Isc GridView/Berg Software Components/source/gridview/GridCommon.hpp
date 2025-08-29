// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'GridCommon.pas' rev: 6.00

#ifndef GridCommonHPP
#define GridCommonHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Graphics.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Gridcommon
{
//-- type declarations -------------------------------------------------------
#pragma option push -b-
enum TGridArea { gaNone, gaBody, gaFooter, gaHeader, gaIndicator, gaInput };
#pragma option pop

//-- var, const, procedure ---------------------------------------------------
static const Word crColumnNoDragDrop = 0xbb9;
static const Word crHorzSplit = 0xbb8;
static const Word crOutlookHorzSplit = 0xbba;
static const Word crIndicatorSelect = 0xbbe;
#define exCellOut "Cell out of bounds"
#define exColOut "Column out of bounds"
#define exRowOut "Row out of bounds"
static const Shortint sizDropButton = 0x10;
static const Shortint sizDragArrowHeight = 0x9;
static const Shortint sizDragArrowWidth = 0x9;
static const Shortint sizFooterSplitter = 0x4;
static const Shortint sizIndicator = 0xc;
static const Shortint sizInputSplitter = 0x6;
static const Shortint spAllowDragDistance = 0x3;
static const Shortint spDragBoxToCursorSpace = 0x4;
static const Shortint spThemedHeaderMargin = 0xb;
static const Shortint spCellTextMargin = 0x2;

}	/* namespace Gridcommon */
using namespace Gridcommon;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// GridCommon
