// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'Displays.pas' rev: 6.00

#ifndef DisplaysHPP
#define DisplaysHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Cells.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <SharedCommon.hpp>	// Pascal unit
#include <ThemesSupport.hpp>	// Pascal unit
#include <ColumnClasses.hpp>	// Pascal unit
#include <Math.hpp>	// Pascal unit
#include <ImgList.hpp>	// Pascal unit
#include <Columns.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <Types.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Displays
{
//-- type declarations -------------------------------------------------------
#pragma option push -b-
enum TDisplayMedia { dmPaper, dmScreen };
#pragma option pop

#pragma option push -b-
enum Displays__1 { sdaHoverEnabled, sdaInvertFocus };
#pragma option pop

typedef Set<Displays__1, sdaHoverEnabled, sdaInvertFocus>  TStyleDisplayAttributes;

class DELPHICLASS TStyleDisplay;
class PASCALIMPLEMENTATION TStyleDisplay : public Classes::TPersistent 
{
	typedef Classes::TPersistent inherited;
	
private:
	Classes::TBiDiMode FBidiMode;
	Graphics::TCanvas* FCanvas;
	bool FDefaultDrawing;
	TDisplayMedia FDisplayMedia;
	bool FEnableThemes;
	Classes::TComponent* FOwner;
	bool __fastcall IsImageRequired(Columns::TColumnPart* ColumnPart);
	void __fastcall DrawGrid(const Types::TRect &Rect, Graphics::TColor AColor = (Graphics::TColor)(0x8000000f));
	
protected:
	virtual int __fastcall GetHeaderMargin(Columns::TCustomColumn* Column);
	virtual TStyleDisplayAttributes __fastcall GetStyleDisplayAttributes(void);
	virtual void __fastcall DrawArrow(int X, int Y, bool Ascending);
	virtual void __fastcall DrawHeaderContent(Columns::TCustomColumn* Column, const Types::TRect &R);
	
public:
	__fastcall virtual TStyleDisplay(Classes::TComponent* AOwner);
	__fastcall virtual ~TStyleDisplay(void);
	virtual void __fastcall Assign(Classes::TPersistent* Source);
	virtual void __fastcall DrawCornerBox(const Types::TRect &R);
	virtual void __fastcall DrawFooter(Columns::TCustomColumn* Column, const Types::TRect &R, bool Grid);
	virtual void __fastcall DrawHeader(Columns::TCustomColumn* Column, const Types::TRect &R);
	virtual void __fastcall DrawInput(Columns::TCustomColumn* Column, const Types::TRect &R, bool Grid, bool Selected, bool Focused);
	virtual void __fastcall DrawInactiveHeader(const Types::TRect &R);
	__property Classes::TBiDiMode BiDiMode = {read=FBidiMode, write=FBidiMode, nodefault};
	__property Graphics::TCanvas* Canvas = {read=FCanvas, write=FCanvas};
	__property bool DefaultDrawing = {read=FDefaultDrawing, write=FDefaultDrawing, nodefault};
	__property TDisplayMedia DisplayMedia = {read=FDisplayMedia, write=FDisplayMedia, nodefault};
	__property bool EnableThemes = {read=FEnableThemes, write=FEnableThemes, nodefault};
	__property Classes::TComponent* Owner = {read=FOwner};
	__property TStyleDisplayAttributes StyleDisplayAttributes = {read=GetStyleDisplayAttributes, nodefault};
};


class DELPHICLASS TDefaultStyleDisplay;
class PASCALIMPLEMENTATION TDefaultStyleDisplay : public TStyleDisplay 
{
	typedef TStyleDisplay inherited;
	
private:
	virtual void __fastcall DrawDefaultFrameBox(Columns::TCustomColumn* Column, const Types::TRect &R);
	virtual void __fastcall DrawThemedFrameBox(Columns::TCustomColumn* Column, const Types::TRect &R);
	
protected:
	virtual TStyleDisplayAttributes __fastcall GetStyleDisplayAttributes(void);
	
public:
	virtual void __fastcall DrawCornerBox(const Types::TRect &R);
	virtual void __fastcall DrawHeader(Columns::TCustomColumn* Column, const Types::TRect &R);
	virtual void __fastcall DrawInactiveHeader(const Types::TRect &R);
public:
	#pragma option push -w-inl
	/* TStyleDisplay.Create */ inline __fastcall virtual TDefaultStyleDisplay(Classes::TComponent* AOwner) : TStyleDisplay(AOwner) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TStyleDisplay.Destroy */ inline __fastcall virtual ~TDefaultStyleDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TFlatStyleDisplay;
class PASCALIMPLEMENTATION TFlatStyleDisplay : public TStyleDisplay 
{
	typedef TStyleDisplay inherited;
	
private:
	virtual void __fastcall DrawDefaultFrameBox(Columns::TCustomColumn* Column, const Types::TRect &R);
	
public:
	virtual void __fastcall DrawCornerBox(const Types::TRect &R);
	virtual void __fastcall DrawHeader(Columns::TCustomColumn* Column, const Types::TRect &R);
public:
	#pragma option push -w-inl
	/* TStyleDisplay.Create */ inline __fastcall virtual TFlatStyleDisplay(Classes::TComponent* AOwner) : TStyleDisplay(AOwner) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TStyleDisplay.Destroy */ inline __fastcall virtual ~TFlatStyleDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TOldStyleDisplay;
class PASCALIMPLEMENTATION TOldStyleDisplay : public TStyleDisplay 
{
	typedef TStyleDisplay inherited;
	
private:
	void __fastcall DrawFrameBox(const Types::TRect &R);
	
protected:
	virtual TStyleDisplayAttributes __fastcall GetStyleDisplayAttributes(void);
	
public:
	virtual void __fastcall DrawCornerBox(const Types::TRect &R);
	virtual void __fastcall DrawHeader(Columns::TCustomColumn* Column, const Types::TRect &R);
public:
	#pragma option push -w-inl
	/* TStyleDisplay.Create */ inline __fastcall virtual TOldStyleDisplay(Classes::TComponent* AOwner) : TStyleDisplay(AOwner) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TStyleDisplay.Destroy */ inline __fastcall virtual ~TOldStyleDisplay(void) { }
	#pragma option pop
	
};


#pragma option push -b-
enum Displays__6 { doFocused, doFullRow };
#pragma option pop

typedef Set<Displays__6, doFocused, doFullRow>  TCellDisplayOptions;

class DELPHICLASS TCheckBoxColumnDisplay;
class PASCALIMPLEMENTATION TCheckBoxColumnDisplay : public Columns::TColumnDisplay 
{
	typedef Columns::TColumnDisplay inherited;
	
protected:
	virtual void __fastcall DrawCheckBoxState(const Types::TRect &R, bool Checked, bool Hover, bool Down);
	
public:
	virtual void __fastcall Paint(void);
public:
	#pragma option push -w-inl
	/* TVirtualColElement.Create */ inline __fastcall virtual TCheckBoxColumnDisplay(Columns::TCustomColumn* AColumn) : Columns::TColumnDisplay(AColumn) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TCheckBoxColumnDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TDateColumnDisplay;
class PASCALIMPLEMENTATION TDateColumnDisplay : public Columns::TColumnDisplay 
{
	typedef Columns::TColumnDisplay inherited;
	
public:
	virtual void __fastcall Paint(void);
public:
	#pragma option push -w-inl
	/* TVirtualColElement.Create */ inline __fastcall virtual TDateColumnDisplay(Columns::TCustomColumn* AColumn) : Columns::TColumnDisplay(AColumn) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TDateColumnDisplay(void) { }
	#pragma option pop
	
};


#pragma option push -b-
enum THtmlTag { htNone, htA, htB, htBr, htFont, htI, htU };
#pragma option pop

#pragma option push -b-
enum TTagParameter { tpNone, tpColor, tpName, tpHref, tpSize };
#pragma option pop

class DELPHICLASS THtmlColumnDisplay;
class PASCALIMPLEMENTATION THtmlColumnDisplay : public Columns::TColumnDisplay 
{
	typedef Columns::TColumnDisplay inherited;
	
private:
	int FTags[7];
	
protected:
	void __fastcall DrawHTML(WideString HTML);
	
public:
	virtual void __fastcall Paint(void);
public:
	#pragma option push -w-inl
	/* TVirtualColElement.Create */ inline __fastcall virtual THtmlColumnDisplay(Columns::TCustomColumn* AColumn) : Columns::TColumnDisplay(AColumn) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~THtmlColumnDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TImageColumnDisplay;
class PASCALIMPLEMENTATION TImageColumnDisplay : public Columns::TColumnDisplay 
{
	typedef Columns::TColumnDisplay inherited;
	
protected:
	void __fastcall DrawImage(Controls::TImageList* Images, int Index);
	
public:
	virtual void __fastcall Paint(void);
public:
	#pragma option push -w-inl
	/* TVirtualColElement.Create */ inline __fastcall virtual TImageColumnDisplay(Columns::TCustomColumn* AColumn) : Columns::TColumnDisplay(AColumn) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TImageColumnDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TIncrementColumnDisplay;
class PASCALIMPLEMENTATION TIncrementColumnDisplay : public Columns::TColumnDisplay 
{
	typedef Columns::TColumnDisplay inherited;
	
public:
	virtual void __fastcall Paint(void);
public:
	#pragma option push -w-inl
	/* TVirtualColElement.Create */ inline __fastcall virtual TIncrementColumnDisplay(Columns::TCustomColumn* AColumn) : Columns::TColumnDisplay(AColumn) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TIncrementColumnDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TNumericColumnDisplay;
class PASCALIMPLEMENTATION TNumericColumnDisplay : public Columns::TColumnDisplay 
{
	typedef Columns::TColumnDisplay inherited;
	
public:
	virtual void __fastcall Paint(void);
public:
	#pragma option push -w-inl
	/* TVirtualColElement.Create */ inline __fastcall virtual TNumericColumnDisplay(Columns::TCustomColumn* AColumn) : Columns::TColumnDisplay(AColumn) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TNumericColumnDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TProgressColumnDisplay;
class PASCALIMPLEMENTATION TProgressColumnDisplay : public Columns::TColumnDisplay 
{
	typedef Columns::TColumnDisplay inherited;
	
protected:
	void __fastcall DrawProgressBar(Graphics::TColor ProgressColor, Graphics::TColor BorderColor, Columnclasses::TProgressStyle Style, double Pos, int Max, int Margin, int Height, bool ShowText, bool Transparent);
	
public:
	virtual void __fastcall Paint(void);
public:
	#pragma option push -w-inl
	/* TVirtualColElement.Create */ inline __fastcall virtual TProgressColumnDisplay(Columns::TCustomColumn* AColumn) : Columns::TColumnDisplay(AColumn) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TProgressColumnDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TRateColumnDisplay;
class PASCALIMPLEMENTATION TRateColumnDisplay : public Columns::TColumnDisplay 
{
	typedef Columns::TColumnDisplay inherited;
	
protected:
	void __fastcall DrawRates(Graphics::TBitmap* Glyph, Graphics::TBitmap* EmptyGlyph, int Max, int Value, bool Transparent);
	
public:
	virtual void __fastcall Paint(void);
public:
	#pragma option push -w-inl
	/* TVirtualColElement.Create */ inline __fastcall virtual TRateColumnDisplay(Columns::TCustomColumn* AColumn) : Columns::TColumnDisplay(AColumn) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TRateColumnDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TTextualColumnDisplay;
class PASCALIMPLEMENTATION TTextualColumnDisplay : public Columns::TColumnDisplay 
{
	typedef Columns::TColumnDisplay inherited;
	
public:
	virtual void __fastcall Paint(void);
public:
	#pragma option push -w-inl
	/* TVirtualColElement.Create */ inline __fastcall virtual TTextualColumnDisplay(Columns::TCustomColumn* AColumn) : Columns::TColumnDisplay(AColumn) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TTextualColumnDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TCheckBoxColumnPlay;
class PASCALIMPLEMENTATION TCheckBoxColumnPlay : public Columns::TColumnPlay 
{
	typedef Columns::TColumnPlay inherited;
	
private:
	Types::TRect __fastcall GetCheckBoxRect();
	
public:
	virtual void __fastcall KeyPress(char &Key);
	virtual void __fastcall MouseUp(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall Show(void);
public:
	#pragma option push -w-inl
	/* TVirtualColElement.Create */ inline __fastcall virtual TCheckBoxColumnPlay(Columns::TCustomColumn* AColumn) : Columns::TColumnPlay(AColumn) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TCheckBoxColumnPlay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TGraphicColumnDisplay;
class PASCALIMPLEMENTATION TGraphicColumnDisplay : public Columns::TColumnDisplay 
{
	typedef Columns::TColumnDisplay inherited;
	
private:
	void __fastcall DrawConstrainedPicture(Graphics::TGraphic* Graphic, const Types::TRect &R);
	
protected:
	void __fastcall DrawPicture(Graphics::TGraphic* Graphic, int Margin, int BorderWidth, bool Strecht);
	
public:
	virtual void __fastcall Paint(void);
public:
	#pragma option push -w-inl
	/* TVirtualColElement.Create */ inline __fastcall virtual TGraphicColumnDisplay(Columns::TCustomColumn* AColumn) : Columns::TColumnDisplay(AColumn) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TGraphicColumnDisplay(void) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------
static const Shortint siSortArrowHeight = 0x7;
static const Shortint siSortArrowWidth = 0x8;
static const Shortint spArrowDistance = 0x13;
static const Shortint spHeaderMargin = 0x2;
static const Shortint spTextToImageDist = 0x2;

}	/* namespace Displays */
using namespace Displays;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// Displays
