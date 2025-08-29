// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'ColumnDragBox.pas' rev: 6.00

#ifndef ColumnDragBoxHPP
#define ColumnDragBoxHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <FlyoutControl.hpp>	// Pascal unit
#include <SharedCommon.hpp>	// Pascal unit
#include <Displays.hpp>	// Pascal unit
#include <Columns.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Messages.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Columndragbox
{
//-- type declarations -------------------------------------------------------
typedef void __fastcall (__closure *TDragBoxEvent)(System::TObject* Sender, int X, int Y);

class DELPHICLASS TCellHintWindow;
class PASCALIMPLEMENTATION TCellHintWindow : public Controls::THintWindow 
{
	typedef Controls::THintWindow inherited;
	
private:
	#pragma pack(push, 1)
	Types::TPoint FCell;
	#pragma pack(pop)
	
	
public:
	virtual void __fastcall ActivateHint(const Types::TRect &Rect, const AnsiString AHint);
	__property Types::TPoint Cell = {read=FCell, write=FCell};
public:
	#pragma option push -w-inl
	/* THintWindow.Create */ inline __fastcall virtual TCellHintWindow(Classes::TComponent* AOwner) : Controls::THintWindow(AOwner) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TCustomControl.Destroy */ inline __fastcall virtual ~TCellHintWindow(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TCellHintWindow(HWND ParentWindow) : Controls::THintWindow(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TColumnDragBox;
class PASCALIMPLEMENTATION TColumnDragBox : public Flyoutcontrol::TFlyoutControl 
{
	typedef Flyoutcontrol::TFlyoutControl inherited;
	
private:
	Classes::TComponent* FOwner;
	Columns::TCustomColumn* FColumn;
	Displays::TStyleDisplay* FColumnDisplay;
	TDragBoxEvent FOnDragBoxDrop;
	TDragBoxEvent FOnDragBoxMove;
	
protected:
	DYNAMIC void __fastcall DoDragBoxDrop(int X, int Y);
	DYNAMIC void __fastcall DoDragBoxMove(int X, int Y);
	DYNAMIC void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseUp(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	
public:
	__fastcall virtual TColumnDragBox(Classes::TComponent* AOwner);
	__fastcall virtual ~TColumnDragBox(void);
	virtual void __fastcall Paint(void);
	HIDESBASE void __fastcall Show(int X, int Y, Columns::TCustomColumn* AColumn, bool Hide = false);
	__property Font ;
	__property TDragBoxEvent OnDragBoxDrop = {read=FOnDragBoxDrop, write=FOnDragBoxDrop};
	__property TDragBoxEvent OnDragBoxMove = {read=FOnDragBoxMove, write=FOnDragBoxMove};
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TColumnDragBox(HWND ParentWindow) : Flyoutcontrol::TFlyoutControl(ParentWindow) { }
	#pragma option pop
	
};


#pragma option push -b-
enum TArrowKind { akNone, akUp, akDown };
#pragma option pop

class DELPHICLASS TDragArrow;
class PASCALIMPLEMENTATION TDragArrow : public Flyoutcontrol::TFlyoutControl 
{
	typedef Flyoutcontrol::TFlyoutControl inherited;
	
private:
	TArrowKind FArrowKind;
	void __fastcall SetArrowKind(const TArrowKind Value);
	
protected:
	virtual void __fastcall Paint(void);
	virtual void __fastcall SetWindowShape(void);
	
public:
	__fastcall virtual TDragArrow(Classes::TComponent* AOwner);
	__property TArrowKind ArrowKind = {read=FArrowKind, write=SetArrowKind, nodefault};
public:
	#pragma option push -w-inl
	/* TCustomControl.Destroy */ inline __fastcall virtual ~TDragArrow(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TDragArrow(HWND ParentWindow) : Flyoutcontrol::TFlyoutControl(ParentWindow) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Columndragbox */
using namespace Columndragbox;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// ColumnDragBox
