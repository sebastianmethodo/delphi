// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'ScrollView.pas' rev: 6.00

#ifndef ScrollViewHPP
#define ScrollViewHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <FlyoutControl.hpp>	// Pascal unit
#include <Forms.hpp>	// Pascal unit
#include <ExtCtrls.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <Messages.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Scrollview
{
//-- type declarations -------------------------------------------------------
#pragma option push -b-
enum TScrollBarKind { skHorizontal, skVertical };
#pragma option pop

#pragma option push -b-
enum TScrollKind { rkIdle, rkLine, rkPage, rkThumb, rkTopBottom };
#pragma option pop

#pragma option push -b-
enum ScrollView__1 { vsRolling };
#pragma option pop

typedef Set<ScrollView__1, vsRolling, vsRolling>  TViewState;

#pragma option push -b-
enum ScrollView__2 { rdUp, rdDown };
#pragma option pop

typedef Set<ScrollView__2, rdUp, rdDown>  TRollDirection;

#pragma option push -b-
enum ScrollView__3 { rsRoll };
#pragma option pop

typedef Set<ScrollView__3, rsRoll, rsRoll>  TScrollStyle;

typedef void __fastcall (__closure *TScrollEvent)(System::TObject* Sender, int Position);

class DELPHICLASS TControlScrollBar;
class DELPHICLASS TScrollView;
class DELPHICLASS TCustomScrollView;
class PASCALIMPLEMENTATION TCustomScrollView : public Controls::TCustomControl 
{
	typedef Controls::TCustomControl inherited;
	
private:
	#pragma pack(push, 1)
	Types::TRect FHorzScrollClipRect;
	#pragma pack(pop)
	
	#pragma pack(push, 1)
	Types::TRect FVertScrollClipRect;
	#pragma pack(pop)
	
	
protected:
	virtual int __fastcall GetHorzOffset(int FromPos, int ToPos);
	virtual int __fastcall GetVertOffset(int FromPos, int ToPos);
	
public:
	__fastcall virtual TCustomScrollView(Classes::TComponent* AOwner);
	__fastcall virtual ~TCustomScrollView(void);
	virtual void __fastcall ScrollContent(int DeltaX, int DeltaY);
	__property Types::TRect HorzScrollClipRect = {read=FHorzScrollClipRect, write=FHorzScrollClipRect};
	__property Types::TRect VertScrollClipRect = {read=FVertScrollClipRect, write=FVertScrollClipRect};
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TCustomScrollView(HWND ParentWindow) : Controls::TCustomControl(ParentWindow) { }
	#pragma option pop
	
};


class PASCALIMPLEMENTATION TScrollView : public TCustomScrollView 
{
	typedef TCustomScrollView inherited;
	
private:
	TControlScrollBar* FHorzScrollBar;
	#pragma pack(push, 1)
	Types::TPoint FRollPoint;
	#pragma pack(pop)
	
	Flyoutcontrol::TRollShadow* FRollShadow;
	Extctrls::TTimer* FRollTimer;
	TScrollStyle FScrollStyle;
	TControlScrollBar* FVertScrollBar;
	TViewState FViewState;
	TRollDirection FRollDirection;
	TScrollEvent FOnHorizontalScroll;
	TScrollEvent FOnVerticalScroll;
	void __fastcall SetHorzScrollBar(TControlScrollBar* Value);
	void __fastcall SetVertScrollBar(TControlScrollBar* Value);
	void __fastcall SetViewState(const TViewState Value);
	void __fastcall SetRollDirection(const TRollDirection Value);
	void __fastcall SetScrollStyle(const TScrollStyle Value);
	
protected:
	int __fastcall GetRealScrollPosition(TControlScrollBar* ScrollBar);
	virtual void __fastcall BeforeScroll(TScrollBarKind ScrollBarKind);
	virtual void __fastcall CreateParams(Controls::TCreateParams &Params);
	virtual void __fastcall CreateWnd(void);
	void __fastcall DoRollTimer(System::TObject* Sender);
	DYNAMIC void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseUp(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	HIDESBASE MESSAGE void __fastcall WMEraseBkGnd(Messages::TWMEraseBkgnd &Message);
	MESSAGE void __fastcall WMGetDlgCode(Messages::TWMNoParams &Message);
	HIDESBASE MESSAGE void __fastcall WMHScroll(Messages::TWMScroll &Message);
	HIDESBASE MESSAGE void __fastcall WMVScroll(Messages::TWMScroll &Message);
	__property TViewState ViewState = {read=FViewState, write=SetViewState, nodefault};
	__property TRollDirection RollDirection = {read=FRollDirection, write=SetRollDirection, nodefault};
	__property TScrollStyle ScrollStyle = {read=FScrollStyle, write=SetScrollStyle, nodefault};
	
public:
	__fastcall virtual TScrollView(Classes::TComponent* AOwner);
	__fastcall virtual ~TScrollView(void);
	__property Color  = {default=-2147483643};
	__property TControlScrollBar* HorzScrollBar = {read=FHorzScrollBar, write=SetHorzScrollBar};
	__property HorzScrollClipRect ;
	__property VertScrollClipRect ;
	__property TControlScrollBar* VertScrollBar = {read=FVertScrollBar, write=SetVertScrollBar};
	__property TScrollEvent OnHorizontalScroll = {read=FOnHorizontalScroll, write=FOnHorizontalScroll};
	__property TScrollEvent OnVerticalScroll = {read=FOnVerticalScroll, write=FOnVerticalScroll};
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TScrollView(HWND ParentWindow) : TCustomScrollView(ParentWindow) { }
	#pragma option pop
	
};


class PASCALIMPLEMENTATION TControlScrollBar : public Classes::TPersistent 
{
	typedef Classes::TPersistent inherited;
	
private:
	TScrollView* FOwner;
	bool FEnabled;
	TScrollBarKind FKind;
	int FLargeChange;
	int FMax;
	int FMin;
	int FOldPosition;
	int FPageSize;
	int FPosition;
	int FSmallChange;
	TScrollKind FScrollKind;
	bool FVisible;
	bool IsModyfing;
	bool IsUpdating;
	bool FManualScroll;
	void __fastcall SetEnabled(bool Value);
	void __fastcall SetMax(int Value);
	void __fastcall SetMin(int Value);
	void __fastcall SetPageSize(int Value);
	void __fastcall SetPosition(int Value);
	void __fastcall SetVisible(bool Value);
	void __fastcall SetManualScroll(const bool Value);
	
public:
	__fastcall TControlScrollBar(TScrollView* AOwnerScrollView);
	__fastcall virtual ~TControlScrollBar(void);
	virtual void __fastcall Assign(Classes::TPersistent* Source);
	void __fastcall First(void);
	void __fastcall Last(void);
	void __fastcall Next(void);
	void __fastcall Prior(void);
	void __fastcall PageDown(void);
	void __fastcall PageUp(void);
	void __fastcall SetValues(int APosition, int AMin, int AMax, int APageSize, bool AEnabled, bool AVisible);
	virtual void __fastcall UpdateScrollBar(void);
	__property bool Enabled = {read=FEnabled, write=SetEnabled, nodefault};
	__property TScrollBarKind Kind = {read=FKind, write=FKind, nodefault};
	__property int LargeChange = {read=FLargeChange, write=FLargeChange, nodefault};
	__property bool ManualScroll = {read=FManualScroll, write=SetManualScroll, nodefault};
	__property int Max = {read=FMax, write=SetMax, nodefault};
	__property int Min = {read=FMin, write=SetMin, nodefault};
	__property int OldPosition = {read=FOldPosition, nodefault};
	__property int PageSize = {read=FPageSize, write=SetPageSize, nodefault};
	__property int Position = {read=FPosition, write=SetPosition, nodefault};
	__property TScrollKind ScrollKind = {read=FScrollKind, nodefault};
	__property int SmallChange = {read=FSmallChange, write=FSmallChange, nodefault};
	__property bool Visible = {read=FVisible, write=SetVisible, nodefault};
};


//-- var, const, procedure ---------------------------------------------------
static const Word crRoll = 0xbbb;
static const Word crRollUp = 0xbbc;
static const Word crRollDown = 0xbbd;

}	/* namespace Scrollview */
using namespace Scrollview;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// ScrollView
