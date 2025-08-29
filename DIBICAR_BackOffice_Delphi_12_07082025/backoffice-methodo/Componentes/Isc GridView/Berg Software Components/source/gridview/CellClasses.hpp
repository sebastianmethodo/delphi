// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'CellClasses.pas' rev: 6.00

#ifndef CellClassesHPP
#define CellClassesHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Cells.hpp>	// Pascal unit
#include <DateUtils.hpp>	// Pascal unit
#include <Columns.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Cellclasses
{
//-- type declarations -------------------------------------------------------
class DELPHICLASS TBooleanCell;
class PASCALIMPLEMENTATION TBooleanCell : public Cells::TCell 
{
	typedef Cells::TCell inherited;
	
private:
	bool FValue;
	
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
	__fastcall virtual TBooleanCell(Cells::TCells* Cells);
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TBooleanCell(void) { }
	#pragma option pop
	
};


class DELPHICLASS TDateTimeCell;
class PASCALIMPLEMENTATION TDateTimeCell : public Cells::TCell 
{
	typedef Cells::TCell inherited;
	
private:
	double FValue;
	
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
	__fastcall virtual TDateTimeCell(Cells::TCells* Cells);
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TDateTimeCell(void) { }
	#pragma option pop
	
};


class DELPHICLASS TFloatCell;
class PASCALIMPLEMENTATION TFloatCell : public Cells::TCell 
{
	typedef Cells::TCell inherited;
	
private:
	double FValue;
	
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
	__fastcall virtual TFloatCell(Cells::TCells* Cells);
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TFloatCell(void) { }
	#pragma option pop
	
};


class DELPHICLASS TIntegerCell;
class PASCALIMPLEMENTATION TIntegerCell : public Cells::TCell 
{
	typedef Cells::TCell inherited;
	
private:
	int FValue;
	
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
	__fastcall virtual TIntegerCell(Cells::TCells* Cells);
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TIntegerCell(void) { }
	#pragma option pop
	
};


class DELPHICLASS TStringCell;
class PASCALIMPLEMENTATION TStringCell : public Cells::TCell 
{
	typedef Cells::TCell inherited;
	
private:
	WideString FValue;
	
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
	__fastcall virtual TStringCell(Cells::TCells* Cells);
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TStringCell(void) { }
	#pragma option pop
	
};


class DELPHICLASS TIncrementCell;
class PASCALIMPLEMENTATION TIncrementCell : public Cells::TCell 
{
	typedef Cells::TCell inherited;
	
protected:
	virtual bool __fastcall GetAsBoolean(void);
	virtual System::TDateTime __fastcall GetAsDateTime(void);
	virtual double __fastcall GetAsFloat(void);
	virtual int __fastcall GetAsInteger(void);
	virtual WideString __fastcall GetAsString();
public:
	#pragma option push -w-inl
	/* TCell.Create */ inline __fastcall virtual TIncrementCell(Cells::TCells* Cells) : Cells::TCell(Cells) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TIncrementCell(void) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Cellclasses */
using namespace Cellclasses;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// CellClasses
