// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'VirtualColumn.pas' rev: 6.00

#ifndef VirtualColumnHPP
#define VirtualColumnHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Cells.hpp>	// Pascal unit
#include <Displays.hpp>	// Pascal unit
#include <ColumnClasses.hpp>	// Pascal unit
#include <Columns.hpp>	// Pascal unit
#include <CellEditors.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Virtualcolumn
{
//-- type declarations -------------------------------------------------------
typedef void __fastcall (__closure *TGetTextEvent)(System::TObject* Sender, const int ACol, const int ARow, WideString &Value);

typedef void __fastcall (__closure *TSetTextEvent)(System::TObject* Sender, const int ACol, const int ARow, const WideString Value);

class DELPHICLASS TVirtualCell;
class PASCALIMPLEMENTATION TVirtualCell : public Cells::TCell 
{
	typedef Cells::TCell inherited;
	
private:
	int FCol;
	int FRow;
	TGetTextEvent FOnGetText;
	TSetTextEvent FOnSetText;
	
protected:
	virtual bool __fastcall GetAsBoolean(void);
	virtual System::TDateTime __fastcall GetAsDateTime(void);
	virtual double __fastcall GetAsFloat(void);
	virtual int __fastcall GetAsInteger(void);
	virtual WideString __fastcall GetAsString();
	virtual void __fastcall SetAsBoolean(const bool Value);
	virtual void __fastcall SetAsDateTime(const System::TDateTime Value);
	virtual void __fastcall SetAsFloat(const double Value);
	virtual void __fastcall SetAsInteger(const int Value);
	virtual void __fastcall SetAsString(const WideString Value);
	
public:
	__fastcall virtual TVirtualCell(Cells::TCells* Cells);
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TVirtualCell(void) { }
	#pragma option pop
	
};


class DELPHICLASS TVirtualColumn;
class PASCALIMPLEMENTATION TVirtualColumn : public Columnclasses::TTextualColumn 
{
	typedef Columnclasses::TTextualColumn inherited;
	
private:
	WideString FTextAfter;
	WideString FTextBefore;
	bool FAutoExecute;
	TGetTextEvent FOnGetText;
	TSetTextEvent FOnSetText;
	HIDESBASE void __fastcall SetAutoExecute(const bool Value);
	HIDESBASE void __fastcall SetTextAfter(const WideString Value);
	HIDESBASE void __fastcall SetTextBefore(const WideString Value);
	
protected:
	virtual TMetaClass* __fastcall GetColumnDisplayClass(void);
	
public:
	virtual void __fastcall Assign(Classes::TPersistent* Source);
	__fastcall virtual TVirtualColumn(Classes::TComponent* AOwner);
	virtual TMetaClass* __fastcall GetCellEditorClass(void);
	virtual WideString __fastcall GetDisplayText(WideString Value);
	virtual bool __fastcall IsKeyValid(char Key);
	void __fastcall DoGetText(System::TObject* Sender, const int ACol, const int ARow, WideString &Value);
	void __fastcall DoSetText(System::TObject* Sender, const int ACol, const int ARow, const WideString Value);
	
__published:
	__property bool AutoExecute = {read=FAutoExecute, write=SetAutoExecute, nodefault};
	__property WideString TextAfter = {read=FTextAfter, write=SetTextAfter};
	__property WideString TextBefore = {read=FTextBefore, write=SetTextBefore};
	__property TGetTextEvent OnGetText = {read=FOnGetText, write=FOnGetText};
	__property TSetTextEvent OnSetText = {read=FOnSetText, write=FOnSetText};
public:
	#pragma option push -w-inl
	/* TCustomColumn.Destroy */ inline __fastcall virtual ~TVirtualColumn(void) { }
	#pragma option pop
	
};


class DELPHICLASS TVirtualColumnDisplay;
class PASCALIMPLEMENTATION TVirtualColumnDisplay : public Displays::TTextualColumnDisplay 
{
	typedef Displays::TTextualColumnDisplay inherited;
	
public:
	__fastcall virtual TVirtualColumnDisplay(Columns::TCustomColumn* AColumn);
	virtual void __fastcall Paint(void);
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TVirtualColumnDisplay(void) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Virtualcolumn */
using namespace Virtualcolumn;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// VirtualColumn
