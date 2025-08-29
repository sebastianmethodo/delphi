// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'PropertiesView_prop.pas' rev: 6.00

#ifndef PropertiesView_propHPP
#define PropertiesView_propHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Forms.hpp>	// Pascal unit
#include <ItemsEditor.hpp>	// Pascal unit
#include <PropertyItemClasses.hpp>	// Pascal unit
#include <PropertyItems.hpp>	// Pascal unit
#include <PropertiesView.hpp>	// Pascal unit
#include <DesignEditors.hpp>	// Pascal unit
#include <DesignIntf.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Propertiesview_prop
{
//-- type declarations -------------------------------------------------------
class DELPHICLASS TPropertiesViewComponentEditor;
class PASCALIMPLEMENTATION TPropertiesViewComponentEditor : public Designeditors::TDefaultEditor 
{
	typedef Designeditors::TDefaultEditor inherited;
	
public:
	virtual AnsiString __fastcall GetVerb(int Index);
	virtual int __fastcall GetVerbCount(void);
	virtual void __fastcall Edit(void);
	virtual void __fastcall EditProperty(const Designintf::_di_IProperty Prop, bool &Continue);
	virtual void __fastcall ExecuteVerb(int Index);
public:
	#pragma option push -w-inl
	/* TComponentEditor.Create */ inline __fastcall virtual TPropertiesViewComponentEditor(Classes::TComponent* AComponent, Designintf::_di_IDesigner ADesigner) : Designeditors::TDefaultEditor(AComponent, ADesigner) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TPropertiesViewComponentEditor(void) { }
	#pragma option pop
	
};


typedef TMetaClass*TItemFormClass;

class DELPHICLASS TItemsProperty;
class PASCALIMPLEMENTATION TItemsProperty : public Designeditors::TPropertyEditor 
{
	typedef Designeditors::TPropertyEditor inherited;
	
private:
	bool __fastcall ShowForm(Classes::TPersistent* Owner);
	
protected:
	virtual TMetaClass* __fastcall GetItemFormClass(void);
	
public:
	virtual Designintf::TPropertyAttributes __fastcall GetAttributes(void);
	virtual AnsiString __fastcall GetValue();
	virtual void __fastcall Edit(void);
public:
	#pragma option push -w-inl
	/* TPropertyEditor.Create */ inline __fastcall virtual TItemsProperty(const Designintf::_di_IDesigner ADesigner, int APropCount) : Designeditors::TPropertyEditor(ADesigner, APropCount) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TPropertyEditor.Destroy */ inline __fastcall virtual ~TItemsProperty(void) { }
	#pragma option pop
	
};


class DELPHICLASS TItemCaptionProperty;
class PASCALIMPLEMENTATION TItemCaptionProperty : public Designeditors::TPropertyEditor 
{
	typedef Designeditors::TPropertyEditor inherited;
	
private:
	void __fastcall FindEditorWindow(void);
	
public:
	virtual AnsiString __fastcall GetValue();
	virtual void __fastcall SetValue(const AnsiString Value);
public:
	#pragma option push -w-inl
	/* TPropertyEditor.Create */ inline __fastcall virtual TItemCaptionProperty(const Designintf::_di_IDesigner ADesigner, int APropCount) : Designeditors::TPropertyEditor(ADesigner, APropCount) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TPropertyEditor.Destroy */ inline __fastcall virtual ~TItemCaptionProperty(void) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------
#define stVersion "2.5"

}	/* namespace Propertiesview_prop */
using namespace Propertiesview_prop;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// PropertiesView_prop
