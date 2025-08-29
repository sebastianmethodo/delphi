// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'SharedDraw.pas' rev: 6.00

#ifndef SharedDrawHPP
#define SharedDrawHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <SysUtils.hpp>	// Pascal unit
#include <SharedCommon.hpp>	// Pascal unit
#include <ThemesSupport.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Shareddraw
{
//-- type declarations -------------------------------------------------------
#pragma option push -b-
enum TColorElement { ceMenuHighlight, ceTaskPaneHeadFromColor, ceTaskPaneHeadToColor, ceToolBtnBorder, ceToolBtnFromColor, ceToolBtnToColor, ceToolBtnHFromColor, ceToolBtnHToColor, ceToolBtnDFromColor, ceToolBtnDToColor, ceToolbarFromColor, ceToolbarToColor, ceWhidbeyTabBorder };
#pragma option pop

//-- var, const, procedure ---------------------------------------------------
extern PACKAGE bool IsWindows95;
extern PACKAGE Graphics::TColor __fastcall BlendColor(Graphics::TColor UpColor, Graphics::TColor DownColor, int Amount)/* overload */;
extern PACKAGE Graphics::TColor __fastcall BlendColor(Graphics::TColor UpColor, Graphics::TColor DownColor, double Ratio)/* overload */;
extern PACKAGE Graphics::TColor __fastcall GetColor(TColorElement Element);
extern PACKAGE void __fastcall ApplyBitmap(Graphics::TCanvas* Canvas, int X, int Y, Graphics::TBitmap* Bitmap);
extern PACKAGE void __fastcall DrawBitmap(Graphics::TCanvas* Canvas, int X, int Y, Graphics::TBitmap* Bitmap, Graphics::TColor BackgroundColor);
extern PACKAGE void __fastcall DrawBitmapRes(Graphics::TCanvas* Canvas, int X, int Y, AnsiString ResName);
extern PACKAGE void __fastcall DrawHorzGradient(Graphics::TCanvas* Canvas, const Types::TRect &ARect, Graphics::TColor FromColor, Graphics::TColor ToColor);
extern PACKAGE void __fastcall DrawTextRect(Graphics::TCanvas* Canvas, const Types::TRect &ARect, WideString Text);

}	/* namespace Shareddraw */
using namespace Shareddraw;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// SharedDraw
