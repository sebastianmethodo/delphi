// Borland C++ Builder
// Copyright (c) 1995, 1999 by Borland International
// All rights reserved

// (DO NOT EDIT: machine generated header) 'IcXMLStrings.pas' rev: 5.00

#ifndef IcXMLStringsHPP
#define IcXMLStringsHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <IcCodePages.hpp>	// Pascal unit
#include <IcXMLParser.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Icxmlstrings
{
//-- type declarations -------------------------------------------------------
typedef int __fastcall (*TSCompare)(const AnsiString s1, const AnsiString s2);

typedef AnsiString __fastcall (*TSTrim)(const AnsiString s);

typedef int __fastcall (*TSLength)(AnsiString s);

typedef char * __fastcall (*TSCopy)(char * s1, const char * s2);

typedef int __fastcall (*TCOrd)(char c);

typedef char __fastcall (*TCUpCase)(char c);

//-- var, const, procedure ---------------------------------------------------
extern PACKAGE Icxmlparser::TStringBuffer* invChars;
extern PACKAGE TSLength XMLLength;
extern PACKAGE TSCompare XMLCompareStr;
extern PACKAGE TSCompare XMLCompareText;
extern PACKAGE TSTrim XMLTrim;
extern PACKAGE TCOrd XMLOrd;
extern PACKAGE TSCopy XMLCopy;
extern PACKAGE TCUpCase XMLUpCase;
extern PACKAGE int __fastcall SLength(AnsiString s);
extern PACKAGE int __fastcall SOrd(char c);

}	/* namespace Icxmlstrings */
#if !defined(NO_IMPLICIT_NAMESPACE_USE)
using namespace Icxmlstrings;
#endif
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// IcXMLStrings
