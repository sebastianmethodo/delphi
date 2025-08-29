// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'PopupView.pas' rev: 6.00

#ifndef PopupViewHPP
#define PopupViewHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Forms.hpp>	// Pascal unit
#include <ImgList.hpp>	// Pascal unit
#include <Dialogs.hpp>	// Pascal unit
#include <DateUtils.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <ScrollView.hpp>	// Pascal unit
#include <ThemesSupport.hpp>	// Pascal unit
#include <SharedCommon.hpp>	// Pascal unit
#include <ExtCtrls.hpp>	// Pascal unit
#include <StdCtrls.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <Messages.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Popupview
{
//-- type declarations -------------------------------------------------------
#pragma option push -b-
enum TDropMode { dmOpen, dmClosed };
#pragma option pop

typedef void __fastcall (__closure *TInputEvent)(System::TObject* Sender, AnsiString Value);

#pragma option push -b-
enum TSmallButtonKind { sbkNormal, sbkTool };
#pragma option pop

typedef Graphics::TColor TColorMatrix[21][12];

class DELPHICLASS TSmallButton;
class PASCALIMPLEMENTATION TSmallButton : public Controls::TGraphicControl 
{
	typedef Controls::TGraphicControl inherited;
	
private:
	bool FDown;
	bool FHover;
	Graphics::TBitmap* FGlyph;
	TSmallButtonKind FKind;
	void __fastcall SetGlyph(const Graphics::TBitmap* Value);
	void __fastcall SetKind(const TSmallButtonKind Value);
	
protected:
	DYNAMIC void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseUp(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall Paint(void);
	MESSAGE void __fastcall WMEraseBkGnd(Messages::TWMEraseBkgnd &Message);
	
public:
	__fastcall virtual TSmallButton(Classes::TComponent* AOwner);
	__fastcall virtual ~TSmallButton(void);
	__property Graphics::TBitmap* Glyph = {read=FGlyph, write=SetGlyph};
	__property TSmallButtonKind Kind = {read=FKind, write=SetKind, nodefault};
};


class DELPHICLASS TPopupView;
class PASCALIMPLEMENTATION TPopupView : public Scrollview::TScrollView 
{
	typedef Scrollview::TScrollView inherited;
	
private:
	TDropMode FDropMode;
	bool FFullOpened;
	Classes::TNotifyEvent FOnDeactivate;
	TInputEvent FOnInput;
	
protected:
	virtual void __fastcall CreateParams(Controls::TCreateParams &Params);
	virtual void __fastcall CreateWnd(void);
	DYNAMIC void __fastcall DoDeactivate(void);
	DYNAMIC void __fastcall DoInput(AnsiString Value);
	virtual void __fastcall DrawBorder(void);
	virtual void __fastcall AcquireValue(int X, int Y) = 0 ;
	DYNAMIC void __fastcall MouseUp(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	HIDESBASE MESSAGE void __fastcall CMMouseLeave(Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall CMMouseEnter(Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall WMEraseBkGnd(Messages::TWMEraseBkgnd &Message);
	HIDESBASE MESSAGE void __fastcall WMNCPaint(Messages::TWMNCPaint &Message);
	
public:
	__fastcall virtual TPopupView(Classes::TComponent* AOwner);
	virtual void __fastcall Popup(int X, int Y);
	virtual void __fastcall ClosePopup(void);
	__property TDropMode DropMode = {read=FDropMode, write=FDropMode, nodefault};
	__property Font ;
	__property Text ;
	__property Classes::TNotifyEvent OnDeactivate = {read=FOnDeactivate, write=FOnDeactivate};
	__property TInputEvent OnInput = {read=FOnInput, write=FOnInput};
public:
	#pragma option push -w-inl
	/* TScrollView.Destroy */ inline __fastcall virtual ~TPopupView(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TPopupView(HWND ParentWindow) : Scrollview::TScrollView(ParentWindow) { }
	#pragma option pop
	
};


typedef TMetaClass*TPopupViewClass;

class DELPHICLASS TPopupList;
class PASCALIMPLEMENTATION TPopupList : public TPopupView 
{
	typedef TPopupView inherited;
	
private:
	int FHoverIndex;
	int FOldHoverIndex;
	Classes::TStrings* FItems;
	int FDropDownCount;
	Imglist::TCustomImageList* FImages;
	bool FShowImages;
	int FItemIndex;
	int FItemHeight;
	void __fastcall ScrollToSelected(void);
	void __fastcall SetDropDownCount(const int Value);
	void __fastcall SetItems(const Classes::TStrings* Value);
	void __fastcall SetImages(const Imglist::TCustomImageList* Value);
	void __fastcall SetShowImages(const bool Value);
	void __fastcall SetItemIndex(const int Value);
	void __fastcall SetItemHeight(const int Value);
	
protected:
	virtual int __fastcall GetItemCount(void);
	virtual int __fastcall GetVertScrollMax(void);
	virtual int __fastcall GetVertOffset(int FromPos, int ToPos);
	virtual void __fastcall AcquireValue(int X, int Y);
	virtual void __fastcall DrawItem(int Index, const Types::TRect &ARect);
	DYNAMIC void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall Paint(void);
	void __fastcall RefreshItem(int Index);
	
public:
	__fastcall virtual TPopupList(Classes::TComponent* AOwner);
	virtual void __fastcall Popup(int X, int Y);
	__property int DropDownCount = {read=FDropDownCount, write=SetDropDownCount, nodefault};
	__property int ItemIndex = {read=FItemIndex, write=SetItemIndex, nodefault};
	__property int ItemHeight = {read=FItemHeight, write=SetItemHeight, nodefault};
	__property Classes::TStrings* Items = {read=FItems, write=SetItems};
	__property Imglist::TCustomImageList* Images = {read=FImages, write=SetImages};
	__property bool ShowImages = {read=FShowImages, write=SetShowImages, nodefault};
public:
	#pragma option push -w-inl
	/* TScrollView.Destroy */ inline __fastcall virtual ~TPopupList(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TPopupList(HWND ParentWindow) : TPopupView(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TFontPopup;
class PASCALIMPLEMENTATION TFontPopup : public TPopupList 
{
	typedef TPopupList inherited;
	
protected:
	virtual void __fastcall DrawItem(int Index, const Types::TRect &ARect);
public:
	#pragma option push -w-inl
	/* TPopupList.Create */ inline __fastcall virtual TFontPopup(Classes::TComponent* AOwner) : TPopupList(AOwner) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TScrollView.Destroy */ inline __fastcall virtual ~TFontPopup(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TFontPopup(HWND ParentWindow) : TPopupList(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TDatePopup;
class PASCALIMPLEMENTATION TDatePopup : public TPopupView 
{
	typedef TPopupView inherited;
	
private:
	TDate FDate;
	Word FDay;
	bool FDown;
	Word FMonth;
	#pragma pack(push, 1)
	Types::TRect FOldRect;
	#pragma pack(pop)
	
	TDate FSelectedDate;
	Word FYear;
	TSmallButton* FTodayButton;
	TSmallButton* FColorsButton;
	Classes::TStrings* FMonthNames;
	char __fastcall GetDayInWeekChar(int DayInWeek);
	WideString __fastcall GetMonthName(int Month);
	TDate __fastcall GetDateAtPos(int ACol, int ARow);
	void __fastcall SelectDate(int X, int Y);
	void __fastcall SetDate(const TDate Value);
	void __fastcall SetDay(const Word Value);
	void __fastcall SetMonth(const Word Value);
	void __fastcall SetPastMonth(int &AYear, int &AMonth, bool Decrease = true);
	void __fastcall SetYear(const Word Value);
	void __fastcall SetMonthNames(const Classes::TStrings* Value);
	
protected:
	virtual void __fastcall CreateWnd(void);
	virtual void __fastcall AcquireValue(int X, int Y);
	void __fastcall DoButtonMouseUp(System::TObject* Sender, Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseUp(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall Paint(void);
	
__published:
	__fastcall virtual TDatePopup(Classes::TComponent* AOwner);
	__fastcall virtual ~TDatePopup(void);
	__property TDate Date = {read=FDate, write=SetDate};
	__property Word Day = {read=FDay, write=SetDay, nodefault};
	__property Word Month = {read=FMonth, write=SetMonth, nodefault};
	__property Classes::TStrings* MonthNames = {read=FMonthNames, write=SetMonthNames};
	__property TDate SelectedDate = {read=FSelectedDate, write=FSelectedDate};
	__property Word Year = {read=FYear, write=SetYear, nodefault};
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TDatePopup(HWND ParentWindow) : TPopupView(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TColorPopup;
class PASCALIMPLEMENTATION TColorPopup : public TPopupView 
{
	typedef TPopupView inherited;
	
private:
	TSmallButton* FColorsButton;
	Graphics::TColor FColorMatrix[21][12];
	TSmallButton* FNoneButton;
	Graphics::TColor FSelectedColor;
	bool FWebColorFormat;
	void __fastcall SetSelectedColor(const Graphics::TColor Value);
	void __fastcall SetWebColorFormat(const bool Value);
	
protected:
	AnsiString __fastcall GetValueText(Graphics::TColor AColor);
	virtual void __fastcall AcquireValue(int X, int Y);
	virtual void __fastcall CreateWnd(void);
	void __fastcall GenerateColorMatrix(void);
	DYNAMIC void __fastcall DoColorsButtonClick(System::TObject* Sender);
	DYNAMIC void __fastcall DoNoneButtonClick(System::TObject* Sender);
	void __fastcall DrawColorInfo(Graphics::TColor AColor);
	DYNAMIC void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall Paint(void);
	
public:
	__fastcall virtual TColorPopup(Classes::TComponent* AOwner);
	__property Graphics::TColor SelectedColor = {read=FSelectedColor, write=SetSelectedColor, nodefault};
	__property bool WebColorFormat = {read=FWebColorFormat, write=SetWebColorFormat, nodefault};
public:
	#pragma option push -w-inl
	/* TScrollView.Destroy */ inline __fastcall virtual ~TColorPopup(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TColorPopup(HWND ParentWindow) : TPopupView(ParentWindow) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------
static const Shortint spaImageToText = 0x5;
static const Shortint spaColorsTop = 0x1c;
static const Shortint spaRampColorsLeft = 0xa;
static const Shortint sizDropDownButton = 0x10;
static const Shortint sizListItemHeight = 0x10;
static const Shortint sizColorStep = 0xa;
static const Shortint sizColorBox = 0xb;
static const Shortint sizFontPreviewBox = 0x14;

}	/* namespace Popupview */
using namespace Popupview;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// PopupView
