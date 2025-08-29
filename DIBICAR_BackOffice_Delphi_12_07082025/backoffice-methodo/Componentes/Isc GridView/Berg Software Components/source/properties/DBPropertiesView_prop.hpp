// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'DBPropertiesView_prop.pas' rev: 6.00

#ifndef DBPropertiesView_propHPP
#define DBPropertiesView_propHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <DesignIntf.hpp>	// Pascal unit
#include <DesignEditors.hpp>	// Pascal unit
#include <DBItemsEditor.hpp>	// Pascal unit
#include <PropertiesView_prop.hpp>	// Pascal unit
#include <DBPropertiesView.hpp>	// Pascal unit
#include <PropertyItems.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Dbpropertiesview_prop
{
//-- type declarations -------------------------------------------------------
class DELPHICLASS TDBItemsProperty;
class PASCALIMPLEMENTATION TDBItemsProperty : public Propertiesview_prop::TItemsProperty 
{
	typedef Propertiesview_prop::TItemsProperty inherited;
	
protected:
	virtual TMetaClass* __fastcall GetItemFormClass(void);
public:
	#pragma option push -w-inl
	/* TPropertyEditor.Create */ inline __fastcall virtual TDBItemsProperty(const Designintf::_di_IDesigner ADesigner, int APropCount) : Propertiesview_prop::TItemsProperty(ADesigner, APropCount) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TPropertyEditor.Destroy */ inline __fastcall virtual ~TDBItemsProperty(void) { }
	#pragma option pop
	
};


class DELPHICLASS TItemFieldsListProperty;
class PASCALIMPLEMENTATION TItemFieldsListProperty : public Designeditors::TPropertyEditor 
{
	typedef Designeditors::TPropertyEditor inherited;
	
public:
	virtual Designintf::TPropertyAttributes __fastcall GetAttributes(void);
	virtual AnsiString __fastcall GetValue();
	virtual void __fastcall GetValues(Classes::TGetStrProc Proc);
	virtual void __fastcall SetValue(const AnsiString Value);
public:
	#pragma option push -w-inl
	/* TPropertyEditor.Create */ inline __fastcall virtual TItemFieldsListProperty(const Designintf::_di_IDesigner ADesigner, int APropCount) : Designeditors::TPropertyEditor(ADesigner, APropCount) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TPropertyEditor.Destroy */ inline __fastcall virtual ~TItemFieldsListProperty(void) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Dbpropertiesview_prop */
using namespace Dbpropertiesview_prop;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// DBPropertiesView_prop
