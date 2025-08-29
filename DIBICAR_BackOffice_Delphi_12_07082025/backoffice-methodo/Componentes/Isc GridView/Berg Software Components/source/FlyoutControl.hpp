// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'FlyoutControl.pas' rev: 6.00

#ifndef FlyoutControlHPP
#define FlyoutControlHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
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

namespace Flyoutcontrol
{
//-- type declarations -------------------------------------------------------
class DELPHICLASS TFlyoutControl;
class PASCALIMPLEMENTATION TFlyoutControl : public Controls::TCustomControl 
{
	typedef Controls::TCustomControl inherited;
	
protected:
	virtual void __fastcall CreateParams(Controls::TCreateParams &Params);
	HIDESBASE MESSAGE void __fastcall WMEraseBkGnd(Messages::TWMEraseBkgnd &Message);
	
public:
	__fastcall virtual TFlyoutControl(Classes::TComponent* AOwner);
public:
	#pragma option push -w-inl
	/* TCustomControl.Destroy */ inline __fastcall virtual ~TFlyoutControl(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TFlyoutControl(HWND ParentWindow) : Controls::TCustomControl(ParentWindow) { }
	#pragma option pop
	
};


#pragma option push -b-
enum TRollShadowKind { rkBoth, rkVertical, rkHorizontal };
#pragma option pop

class DELPHICLASS TRollShadow;
class PASCALIMPLEMENTATION TRollShadow : public TFlyoutControl 
{
	typedef TFlyoutControl inherited;
	
private:
	#pragma pack(push, 1)
	Types::TPoint FPosition;
	#pragma pack(pop)
	
	TRollShadowKind FKind;
	void __fastcall SetPosition(const Types::TPoint &Value);
	void __fastcall SetKind(const TRollShadowKind Value);
	
protected:
	virtual void __fastcall Paint(void);
	virtual void __fastcall SetWindowShape(void);
	
public:
	__fastcall virtual TRollShadow(Classes::TComponent* AOwner);
	__property TRollShadowKind Kind = {read=FKind, write=SetKind, nodefault};
	__property Types::TPoint Position = {read=FPosition, write=SetPosition};
public:
	#pragma option push -w-inl
	/* TCustomControl.Destroy */ inline __fastcall virtual ~TRollShadow(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TRollShadow(HWND ParentWindow) : TFlyoutControl(ParentWindow) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Flyoutcontrol */
using namespace Flyoutcontrol;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// FlyoutControl
