// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'PropertyItemDisplay.pas' rev: 6.00

#ifndef PropertyItemDisplayHPP
#define PropertyItemDisplayHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Math.hpp>	// Pascal unit
#include <SharedCommon.hpp>	// Pascal unit
#include <ExtCtrls.hpp>	// Pascal unit
#include <ThemesSupport.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <Dialogs.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <PropertyItems.hpp>	// Pascal unit
#include <PropertiesCommon.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <Types.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Propertyitemdisplay
{
//-- type declarations -------------------------------------------------------
#pragma option push -b-
enum TColorMember { cmBorderDown, cmButtonNormal, cmButtonChecked, cmButtonDown, cmButtonHover };
#pragma option pop

#pragma option push -b-
enum TButtonState { bsDown, bsNormal };
#pragma option pop

class DELPHICLASS TTextualItemDisplay;
class PASCALIMPLEMENTATION TTextualItemDisplay : public Propertyitems::TItemDisplay 
{
	typedef Propertyitems::TItemDisplay inherited;
	
protected:
	virtual Types::TRect __fastcall GetTextRect();
	virtual void __fastcall PaintValueData(void);
	
public:
	virtual void __fastcall PaintValue(void);
public:
	#pragma option push -w-inl
	/* TItemDisplay.Create */ inline __fastcall virtual TTextualItemDisplay(Propertyitems::TCustomPropertyItem* AItem) : Propertyitems::TItemDisplay(AItem) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TItemDisplay.Destroy */ inline __fastcall virtual ~TTextualItemDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TMemoItemDisplay;
class PASCALIMPLEMENTATION TMemoItemDisplay : public TTextualItemDisplay 
{
	typedef TTextualItemDisplay inherited;
	
protected:
	virtual void __fastcall PaintValueData(void);
public:
	#pragma option push -w-inl
	/* TItemDisplay.Create */ inline __fastcall virtual TMemoItemDisplay(Propertyitems::TCustomPropertyItem* AItem) : TTextualItemDisplay(AItem) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TItemDisplay.Destroy */ inline __fastcall virtual ~TMemoItemDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TColorItemDisplay;
class PASCALIMPLEMENTATION TColorItemDisplay : public TTextualItemDisplay 
{
	typedef TTextualItemDisplay inherited;
	
protected:
	virtual void __fastcall PaintPreview(const Types::TRect &PreviewRect);
public:
	#pragma option push -w-inl
	/* TItemDisplay.Create */ inline __fastcall virtual TColorItemDisplay(Propertyitems::TCustomPropertyItem* AItem) : TTextualItemDisplay(AItem) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TItemDisplay.Destroy */ inline __fastcall virtual ~TColorItemDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TFontNameItemDisplay;
class PASCALIMPLEMENTATION TFontNameItemDisplay : public TTextualItemDisplay 
{
	typedef TTextualItemDisplay inherited;
	
protected:
	virtual void __fastcall PaintPreview(const Types::TRect &PreviewRect);
public:
	#pragma option push -w-inl
	/* TItemDisplay.Create */ inline __fastcall virtual TFontNameItemDisplay(Propertyitems::TCustomPropertyItem* AItem) : TTextualItemDisplay(AItem) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TItemDisplay.Destroy */ inline __fastcall virtual ~TFontNameItemDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TToolbarItemDisplay;
class PASCALIMPLEMENTATION TToolbarItemDisplay : public Propertyitems::TItemDisplay 
{
	typedef Propertyitems::TItemDisplay inherited;
	
private:
	int FDownIndex;
	Controls::THintWindow* FHintWindow;
	int FHoverIndex;
	int FSelectedIndex;
	
protected:
	int __fastcall GetButtonAtPos(int X, int Y);
	Types::TRect __fastcall GetButtonRect(int ButtonIndex);
	virtual void __fastcall DrawButton(const Types::TRect &ARect, bool Checked, bool Hover, bool Down, int ButtonIndex);
	virtual void __fastcall DrawToolbar(void);
	virtual void __fastcall PaintBackground(void);
	void __fastcall ShowHint(int ButtonIndex);
	
public:
	__fastcall virtual TToolbarItemDisplay(Propertyitems::TCustomPropertyItem* AItem);
	virtual void __fastcall KeyDown(Word &Key, Classes::TShiftState Shift);
	virtual void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall MouseLeave(void);
	virtual void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall MouseUp(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall PaintValue(void);
public:
	#pragma option push -w-inl
	/* TItemDisplay.Destroy */ inline __fastcall virtual ~TToolbarItemDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TCheckBoxItemDisplay;
class PASCALIMPLEMENTATION TCheckBoxItemDisplay : public TToolbarItemDisplay 
{
	typedef TToolbarItemDisplay inherited;
	
protected:
	virtual void __fastcall DrawButton(const Types::TRect &ARect, bool Checked, bool Hover, bool Down, int ButtonIndex);
	
public:
	virtual void __fastcall KeyDown(Word &Key, Classes::TShiftState Shift);
public:
	#pragma option push -w-inl
	/* TToolbarItemDisplay.Create */ inline __fastcall virtual TCheckBoxItemDisplay(Propertyitems::TCustomPropertyItem* AItem) : TToolbarItemDisplay(AItem) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TItemDisplay.Destroy */ inline __fastcall virtual ~TCheckBoxItemDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TTrackBarItemDisplay;
class PASCALIMPLEMENTATION TTrackBarItemDisplay : public Propertyitems::TItemDisplay 
{
	typedef Propertyitems::TItemDisplay inherited;
	
private:
	bool FDown;
	bool FHover;
	int __fastcall GetTextWidth(void);
	int __fastcall GetTrackWidth(void);
	
protected:
	int __fastcall GetPositionAtPos(int X, int Y);
	void __fastcall DrawClassicTrackBar(const Types::TRect &ARect);
	void __fastcall DrawTrackBar(const Types::TRect &ARect, int Position, int Max, int Min, int Margin);
	
public:
	__fastcall virtual TTrackBarItemDisplay(Propertyitems::TCustomPropertyItem* AItem);
	virtual void __fastcall KeyDown(Word &Key, Classes::TShiftState Shift);
	virtual void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall MouseLeave(void);
	virtual void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall MouseUp(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall PaintValue(void);
public:
	#pragma option push -w-inl
	/* TItemDisplay.Destroy */ inline __fastcall virtual ~TTrackBarItemDisplay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TRadioItemDisplay;
class PASCALIMPLEMENTATION TRadioItemDisplay : public Propertyitems::TItemDisplay 
{
	typedef Propertyitems::TItemDisplay inherited;
	
private:
	bool FDown;
	bool FHover;
	
public:
	__fastcall virtual TRadioItemDisplay(Propertyitems::TCustomPropertyItem* AItem);
	virtual void __fastcall KeyDown(Word &Key, Classes::TShiftState Shift);
	virtual void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall MouseLeave(void);
	virtual void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall MouseUp(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall PaintValue(void);
public:
	#pragma option push -w-inl
	/* TItemDisplay.Destroy */ inline __fastcall virtual ~TRadioItemDisplay(void) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Propertyitemdisplay */
using namespace Propertyitemdisplay;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// PropertyItemDisplay
