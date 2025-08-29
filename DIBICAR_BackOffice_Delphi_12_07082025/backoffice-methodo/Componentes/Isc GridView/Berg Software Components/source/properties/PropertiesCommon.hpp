// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'PropertiesCommon.pas' rev: 6.00

#ifndef PropertiesCommonHPP
#define PropertiesCommonHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <PropertyItems.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <Types.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Propertiescommon
{
//-- type declarations -------------------------------------------------------
#pragma option push -b-
enum TPropertyValuePart { vpButton, vpPreview, vpSuffix, vpText, vpToolbar };
#pragma option pop

#pragma option push -b-
enum PropertiesCommon__1 { vmButton, vmPreview, vmSuffix, vmText, vmToolbar };
#pragma option pop

typedef Set<PropertiesCommon__1, vmButton, vmToolbar>  TPropertyValueMembers;

//-- var, const, procedure ---------------------------------------------------
static const Shortint spaImageStart = 0x3;
static const Shortint spaImageToText = 0x8;
static const Shortint spaMargin = 0xe;
static const Shortint spaMarginToPlusBtn = 0x2;
static const Shortint spaPreviewStart = 0x2;
static const Shortint spaPreviewToText = 0x8;
static const Shortint spaSplitterSpace = 0x2;
static const Shortint spaTextStart = 0x3;
static const Shortint sizButtonWidth = 0xe;
static const Shortint sizPlusBtnHeight = 0x9;
static const Shortint sizPlusBtnWidth = 0x9;
static const Shortint sizPreview = 0x14;
static const Shortint sizClientPreview = 0x1a;
extern PACKAGE void __fastcall DrawImageFromRes(Graphics::TCanvas* Canvas, int X, int Y, WideString ResStr);
extern PACKAGE Types::TRect __fastcall GetValuePartRect(Propertyitems::TCustomPropertyItem* Item, const Types::TRect &ValueRect, TPropertyValuePart ValuePart);
extern PACKAGE void __fastcall DrawArrow(Graphics::TCanvas* Canvas, int X, int Y, bool Down, Graphics::TColor AColor);
extern PACKAGE void __fastcall DrawDots(Graphics::TCanvas* Canvas, int X, int Y, Graphics::TColor AColor);
extern PACKAGE void __fastcall DrawExpandingButton(Graphics::TCanvas* Canvas, const Types::TPoint &APoint, bool Expanded, bool Root, Graphics::TColor MarginColor);
extern PACKAGE void __fastcall DrawImageInRect(Graphics::TCanvas* Canvas, const Types::TRect &ARect, WideString FileName);
extern PACKAGE void __fastcall DrawTextRect(Graphics::TCanvas* Canvas, const Types::TRect &ARect, WideString Text);

}	/* namespace Propertiescommon */
using namespace Propertiescommon;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// PropertiesCommon
