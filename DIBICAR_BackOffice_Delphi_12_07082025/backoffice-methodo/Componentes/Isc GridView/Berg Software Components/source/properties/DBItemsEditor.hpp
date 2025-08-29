// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'DBItemsEditor.pas' rev: 6.00

#ifndef DBItemsEditorHPP
#define DBItemsEditorHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Classes.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Forms.hpp>	// Pascal unit
#include <DesignWindows.hpp>	// Pascal unit
#include <DBPropertyItems.hpp>	// Pascal unit
#include <PropertyItems.hpp>	// Pascal unit
#include <ItemsEditor.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Dbitemseditor
{
//-- type declarations -------------------------------------------------------
class DELPHICLASS DBItemForm;
class PASCALIMPLEMENTATION DBItemForm : public Itemseditor::TItemForm 
{
	typedef Itemseditor::TItemForm inherited;
	
protected:
	virtual void __fastcall ButtonClick(AnsiString ItemCaption);
public:
	#pragma option push -w-inl
	/* TDesignWindow.Create */ inline __fastcall virtual DBItemForm(Classes::TComponent* AOwner) : Itemseditor::TItemForm(AOwner) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TDesignWindow.Destroy */ inline __fastcall virtual ~DBItemForm(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TCustomForm.CreateNew */ inline __fastcall virtual DBItemForm(Classes::TComponent* AOwner, int Dummy) : Itemseditor::TItemForm(AOwner, Dummy) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall DBItemForm(HWND ParentWindow) : Itemseditor::TItemForm(ParentWindow) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Dbitemseditor */
using namespace Dbitemseditor;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// DBItemsEditor
