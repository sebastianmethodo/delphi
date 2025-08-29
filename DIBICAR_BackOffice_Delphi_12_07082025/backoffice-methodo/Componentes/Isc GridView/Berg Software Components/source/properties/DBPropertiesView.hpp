// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'DBPropertiesView.pas' rev: 6.00

#ifndef DBPropertiesViewHPP
#define DBPropertiesViewHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Controls.hpp>	// Pascal unit
#include <ScrollView.hpp>	// Pascal unit
#include <Dialogs.hpp>	// Pascal unit
#include <DB.hpp>	// Pascal unit
#include <DBPropertyItems.hpp>	// Pascal unit
#include <PropertyItems.hpp>	// Pascal unit
#include <PropertiesView.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Dbpropertiesview
{
//-- type declarations -------------------------------------------------------
#pragma option push -b-
enum DBPropertiesView__1 { psUpdating };
#pragma option pop

typedef Set<DBPropertiesView__1, psUpdating, psUpdating>  TPropertiesState;

class DELPHICLASS TItemDataLink;
class DELPHICLASS TDBPropertiesView;
class PASCALIMPLEMENTATION TDBPropertiesView : public Propertiesview::TPropertiesView 
{
	typedef Propertiesview::TPropertiesView inherited;
	
private:
	TItemDataLink* FDataLink;
	Db::TDataSource* FDataSource;
	TPropertiesState FPropertiesState;
	void __fastcall SetDataSource(const Db::TDataSource* Value);
	
protected:
	virtual void __fastcall CreateWnd(void);
	virtual void __fastcall RegisterItemsIntoDesigner(void);
	virtual void __fastcall ValueChanged(Propertyitems::TCustomPropertyItem* Item, const WideString Value);
	
public:
	__fastcall virtual TDBPropertiesView(Classes::TComponent* AOwner);
	__fastcall virtual ~TDBPropertiesView(void);
	__property TPropertiesState PropertiesState = {read=FPropertiesState, nodefault};
	
__published:
	__property Db::TDataSource* DataSource = {read=FDataSource, write=SetDataSource};
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TDBPropertiesView(HWND ParentWindow) : Propertiesview::TPropertiesView(ParentWindow) { }
	#pragma option pop
	
};


class PASCALIMPLEMENTATION TItemDataLink : public Db::TDataLink 
{
	typedef Db::TDataLink inherited;
	
private:
	TDBPropertiesView* FProperties;
	
protected:
	virtual void __fastcall ActiveChanged(void);
	virtual void __fastcall DataSetChanged(void);
	virtual void __fastcall DataSetScrolled(int Distance);
	void __fastcall UpdateItems(void);
	
public:
	__fastcall TItemDataLink(TDBPropertiesView* AProperties);
public:
	#pragma option push -w-inl
	/* TDataLink.Destroy */ inline __fastcall virtual ~TItemDataLink(void) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Dbpropertiesview */
using namespace Dbpropertiesview;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// DBPropertiesView
