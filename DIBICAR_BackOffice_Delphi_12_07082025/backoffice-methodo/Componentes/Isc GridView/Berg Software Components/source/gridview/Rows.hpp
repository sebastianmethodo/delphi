// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'Rows.pas' rev: 6.00

#ifndef RowsHPP
#define RowsHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Types.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Rows
{
//-- type declarations -------------------------------------------------------
class DELPHICLASS TRow;
class PASCALIMPLEMENTATION TRow : public System::TObject 
{
	typedef System::TObject inherited;
	
private:
	bool FSelected;
	int FRowHeight;
	
public:
	__property int RowHeight = {read=FRowHeight, write=FRowHeight, nodefault};
	__property bool Selected = {read=FSelected, write=FSelected, nodefault};
public:
	#pragma option push -w-inl
	/* TObject.Create */ inline __fastcall TRow(void) : System::TObject() { }
	#pragma option pop
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TRow(void) { }
	#pragma option pop
	
};


class DELPHICLASS TRows;
class PASCALIMPLEMENTATION TRows : public System::TObject 
{
	typedef System::TObject inherited;
	
public:
	TRow* operator[](int Index) { return Items[Index]; }
	
private:
	Classes::TList* FList;
	int FRowHeight;
	int __fastcall GetCount(void);
	TRow* __fastcall GetItems(int Index);
	
public:
	__fastcall virtual TRows(void);
	__fastcall virtual ~TRows(void);
	TRow* __fastcall Add(int Count, int RowHeight);
	TRow* __fastcall InsertRow(int Pos, int RowHeight);
	void __fastcall Clear(void);
	void __fastcall DeleteRow(int Index);
	void __fastcall MoveRow(int FromPos, int ToPos);
	__property int Count = {read=GetCount, nodefault};
	__property TRow* Items[int Index] = {read=GetItems/*, default*/};
	__property int RowHeight = {read=FRowHeight, write=FRowHeight, nodefault};
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Rows */
using namespace Rows;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// Rows
