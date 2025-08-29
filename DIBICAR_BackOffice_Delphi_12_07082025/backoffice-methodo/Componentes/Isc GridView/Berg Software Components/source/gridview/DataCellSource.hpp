// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'DataCellSource.pas' rev: 6.00

#ifndef DataCellSourceHPP
#define DataCellSourceHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <CustomCellSource.hpp>	// Pascal unit
#include <GridView.hpp>	// Pascal unit
#include <DB.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <Messages.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Datacellsource
{
//-- type declarations -------------------------------------------------------
class DELPHICLASS TDataCellSource;
class PASCALIMPLEMENTATION TDataCellSource : public Customcellsource::TCustomCellSource 
{
	typedef Customcellsource::TCustomCellSource inherited;
	
private:
	Db::TDataSet* FDataSet;
	void __fastcall AddColumns(void);
	void __fastcall SetDataSet(const Db::TDataSet* Value);
	
public:
	virtual bool __fastcall Execute(void);
	virtual bool __fastcall IsReady(void);
	virtual bool __fastcall Update(void);
	
__published:
	__property Db::TDataSet* DataSet = {read=FDataSet, write=SetDataSet};
public:
	#pragma option push -w-inl
	/* TCustomCellSource.Create */ inline __fastcall virtual TDataCellSource(Classes::TComponent* AOwner) : Customcellsource::TCustomCellSource(AOwner) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TComponent.Destroy */ inline __fastcall virtual ~TDataCellSource(void) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------
extern PACKAGE void __fastcall Register(void);

}	/* namespace Datacellsource */
using namespace Datacellsource;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// DataCellSource
