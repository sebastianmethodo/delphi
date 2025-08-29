// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'SharedCommon.pas' rev: 6.00

#ifndef SharedCommonHPP
#define SharedCommonHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <ThemesSupport.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <Dialogs.hpp>	// Pascal unit
#include <ExtCtrls.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <Types.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Sharedcommon
{
//-- type declarations -------------------------------------------------------
typedef AnsiString TColorName[2];

typedef tagRGBTRIPLE TRGBTripleArray[32768];

typedef tagRGBTRIPLE *PRGBTripleArray;

#pragma option push -b-
enum TVerticalAlignment { vaTop, vaMiddle, vaBottom };
#pragma option pop

class DELPHICLASS TCalcProvider;
class PASCALIMPLEMENTATION TCalcProvider : public System::TObject 
{
	typedef System::TObject inherited;
	
public:
	/*         class method */ static double __fastcall GetRatio(TMetaClass* vmt, const double Value, const double Max);
	/*         class method */ static Types::TPoint __fastcall PosInRect(TMetaClass* vmt, int Width, int Height, int Margin, const Types::TRect &ARect, Classes::TAlignment Alignment, TVerticalAlignment VerticalAlignment);
	/*         class method */ static Types::TRect __fastcall ResizeRect(TMetaClass* vmt, const Types::TRect &ARect, int DeltaLeft, int DeltaTop, int DeltaRight, int DeltaBottom);
	/*         class method */ static bool __fastcall IsRectInRect(TMetaClass* vmt, const Types::TRect &GuestRect, const Types::TRect &HostRect);
public:
	#pragma option push -w-inl
	/* TObject.Create */ inline __fastcall TCalcProvider(void) : System::TObject() { }
	#pragma option pop
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TCalcProvider(void) { }
	#pragma option pop
	
};


#pragma option push -b-
enum TIndicatorMember { imRow, imInputLine, imFooter, imHeader, imEmpty };
#pragma option pop

class DELPHICLASS TGraphicsProvider;
class PASCALIMPLEMENTATION TGraphicsProvider : public System::TObject 
{
	typedef System::TObject inherited;
	
public:
	/*         class method */ static Graphics::TColor __fastcall BlendColor(TMetaClass* vmt, Graphics::TColor Color1, Graphics::TColor Color2, int Amount)/* overload */;
	/*         class method */ static Graphics::TColor __fastcall BlendColor(TMetaClass* vmt, Graphics::TColor Color1, Graphics::TColor Color2, double Ratio)/* overload */;
	/*         class method */ static void __fastcall DrawBitmapFromRes(TMetaClass* vmt, Graphics::TCanvas* Canvas, int X, int Y, AnsiString ResStr, bool Transparent = true);
	/*         class method */ static void __fastcall DrawButton(TMetaClass* vmt, Graphics::TCanvas* Canvas, const Types::TRect &ARect, bool OldStyle);
	/*         class method */ static void __fastcall DrawFocused(TMetaClass* vmt, Graphics::TCanvas* Canvas, const Types::TRect &R, bool XPStyle = false);
	/*         class method */ static void __fastcall DrawGradient(TMetaClass* vmt, Graphics::TCanvas* Canvas, const Types::TRect &ARect, Graphics::TColor FromColor, Graphics::TColor ToColor);
	/*         class method */ static void __fastcall DrawVertGradient(TMetaClass* vmt, Graphics::TCanvas* Canvas, const Types::TRect &ARect, Graphics::TColor FromColor, Graphics::TColor ToColor);
	/*         class method */ static void __fastcall DrawCheckBox(TMetaClass* vmt, unsigned Handle, Graphics::TCanvas* Canvas, const Types::TRect &ARect, Classes::TAlignment Alignment, TVerticalAlignment VerticalAlignment, bool Checked, bool Grayed, bool Hover);
	/*         class method */ static void __fastcall DrawImageFromRes(TMetaClass* vmt, Graphics::TCanvas* Canvas, int X, int Y, AnsiString ResStr);
	/*         class method */ static void __fastcall DrawIndicator(TMetaClass* vmt, Graphics::TCanvas* Canvas, const Types::TRect &ARect, bool Selected, bool Highlighted, bool OldStyle, TIndicatorMember Member);
	/*         class method */ static void __fastcall DrawTextRect(TMetaClass* vmt, Graphics::TCanvas* Canvas, const Types::TRect &ARect, Classes::TAlignment Alignment, WideString Text, Classes::TBiDiMode BiDiMode = (Classes::TBiDiMode)(0x0));
	/*         class method */ static void __fastcall DrawWrapedTextRect(TMetaClass* vmt, Graphics::TCanvas* Canvas, const Types::TRect &ARect, Classes::TAlignment Alignment, TVerticalAlignment VerticalAlignment, bool WordWrap, WideString Text);
	/*         class method */ static void __fastcall SetClipingPolygon(TMetaClass* vmt, Graphics::TCanvas* Canvas, const Types::TPoint * Points, const int Points_Size, int Count = 0x0);
	/*         class method */ static void __fastcall SetClipingRect(TMetaClass* vmt, Graphics::TCanvas* Canvas, const Types::TRect &ARect);
public:
	#pragma option push -w-inl
	/* TObject.Create */ inline __fastcall TGraphicsProvider(void) : System::TObject() { }
	#pragma option pop
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TGraphicsProvider(void) { }
	#pragma option pop
	
};


class DELPHICLASS TMaskProvider;
class PASCALIMPLEMENTATION TMaskProvider : public System::TObject 
{
	typedef System::TObject inherited;
	
public:
	/*         class method */ static int __fastcall GetColorLevel(TMetaClass* vmt, Graphics::TColor C);
	/*         class method */ static Graphics::TColor __fastcall MixColors(TMetaClass* vmt, Graphics::TColor C1, Graphics::TColor C2, int W1);
	/*         class method */ static void __fastcall DrawMaskedImage(TMetaClass* vmt, Graphics::TCanvas* Canvas, int Left, int Top, Graphics::TBitmap* Image, Graphics::TBitmap* Mask);
	/*         class method */ static void __fastcall GetRGB(TMetaClass* vmt, Graphics::TColor C, /* out */ Byte &R, /* out */ Byte &G, /* out */ Byte &B);
public:
	#pragma option push -w-inl
	/* TObject.Create */ inline __fastcall TMaskProvider(void) : System::TObject() { }
	#pragma option pop
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TMaskProvider(void) { }
	#pragma option pop
	
};


class DELPHICLASS TDrawProvider;
class PASCALIMPLEMENTATION TDrawProvider : public System::TObject 
{
	typedef System::TObject inherited;
	
public:
	/*         class method */ static void __fastcall ApplyBitmap(TMetaClass* vmt, Graphics::TCanvas* Canvas, int X, int Y, Graphics::TBitmap* Bitmap);
	/*         class method */ static void __fastcall DrawBitmap(TMetaClass* vmt, Graphics::TCanvas* Canvas, int X, int Y, Graphics::TBitmap* Bitmap, Graphics::TColor BackgroundColor);
	/*         class method */ static void __fastcall GrayscaleBitmap(TMetaClass* vmt, Graphics::TCanvas* Canvas, int X, int Y, Graphics::TBitmap* Bitmap, Graphics::TColor BackgroundColor);
public:
	#pragma option push -w-inl
	/* TObject.Create */ inline __fastcall TDrawProvider(void) : System::TObject() { }
	#pragma option pop
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TDrawProvider(void) { }
	#pragma option pop
	
};


class DELPHICLASS TDisplayProvider;
class PASCALIMPLEMENTATION TDisplayProvider : public System::TObject 
{
	typedef System::TObject inherited;
	
public:
	/*         class method */ static void __fastcall DrawFontPreview(TMetaClass* vmt, Graphics::TCanvas* Canvas, const Types::TRect &ARect, AnsiString FontName);
public:
	#pragma option push -w-inl
	/* TObject.Create */ inline __fastcall TDisplayProvider(void) : System::TObject() { }
	#pragma option pop
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TDisplayProvider(void) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------
static const Word PixelCountMax = 0x8000;
extern PACKAGE bool IsUnicodeSupported;
extern PACKAGE AnsiString __fastcall GetHTMLColorName(AnsiString ColorName);
extern PACKAGE Graphics::TColor __fastcall GetColorFromHTML(AnsiString HTMLColor);
extern PACKAGE AnsiString __fastcall HTMLColorToString(Graphics::TColor Color);

}	/* namespace Sharedcommon */
using namespace Sharedcommon;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// SharedCommon
