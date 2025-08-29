// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'CustomCellSource.pas' rev: 6.00

#ifndef CustomCellSourceHPP
#define CustomCellSourceHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <GridView.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <Messages.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Customcellsource
{
//-- type declarations -------------------------------------------------------
typedef void __fastcall (__closure *TAddRowEvent)(System::TObject* Sender, int Index);

typedef void __fastcall (__closure *TCellLoadEvent)(System::TObject* Sender, int ACol, int ARow);

class DELPHICLASS TCustomCellSource;
class PASCALIMPLEMENTATION TCustomCellSource : public Classes::TComponent 
{
	typedef Classes::TComponent inherited;
	
private:
	bool FActive;
	bool FCalculateFooter;
	Gridview::TGridView* FGrid;
	TAddRowEvent FOnAddRow;
	TCellLoadEvent FOnCellLoad;
	void __fastcall SetGrid(const Gridview::TGridView* Value);
	void __fastcall SetActive(const bool Value);
	
protected:
	DYNAMIC void __fastcall DoAddRow(int Index);
	DYNAMIC void __fastcall DoCellLoad(int ACol, int ARow);
	
public:
	virtual bool __fastcall Execute(void);
	virtual bool __fastcall IsReady(void) = 0 ;
	virtual bool __fastcall Update(void);
	__fastcall virtual TCustomCellSource(Classes::TComponent* AOwner);
	
__published:
	__property bool Active = {read=FActive, write=SetActive, nodefault};
	__property Gridview::TGridView* Grid = {read=FGrid, write=SetGrid};
	__property bool CalculateFooter = {read=FCalculateFooter, write=FCalculateFooter, nodefault};
	__property TAddRowEvent OnAddRow = {read=FOnAddRow, write=FOnAddRow};
	__property TCellLoadEvent OnCellLoad = {read=FOnCellLoad, write=FOnCellLoad};
public:
	#pragma option push -w-inl
	/* TComponent.Destroy */ inline __fastcall virtual ~TCustomCellSource(void) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Customcellsource */
using namespace Customcellsource;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// CustomCellSource
