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
typedef int __fastcall (*TSCompare)(const WideString s1, const WideString s2);

typedef WideString __fastcall (*TSTrim)(const WideString s);

typedef int __fastcall (*TSLength)(WideString s);

typedef wchar_t * __fastcall (*TSCopy)(wchar_t * s1, const wchar_t * s2);

typedef int __fastcall (*TCOrd)(wchar_t c);

typedef wchar_t __fastcall (*TCUpCase)(wchar_t c);

//-- var, const, procedure ---------------------------------------------------
extern PACKAGE Icxmlparser::TStringBuffer* invChars;
extern PACKAGE TSLength XMLLength;
extern PACKAGE TSCompare XMLCompareStr;
extern PACKAGE TSCompare XMLCompareText;
extern PACKAGE TSTrim XMLTrim;
extern PACKAGE TCOrd XMLOrd;
extern PACKAGE TSCopy XMLCopy;
extern PACKAGE TCUpCase XMLUpCase;
extern PACKAGE wchar_t __fastcall CharsToWideChar(char hi, char lo);
extern PACKAGE char __fastcall LoChar(wchar_t c);
extern PACKAGE char __fastcall HiChar(wchar_t c);
extern PACKAGE WideString __fastcall AnsiToUnicode(WideString s, Iccodepages::TEncoding cp);
extern PACKAGE WideString __fastcall UnicodeToAnsi(WideString s, Iccodepages::TEncoding cp);
extern PACKAGE AnsiString __fastcall UnicodeToShort(WideString s, Iccodepages::TEncoding cp, Icxmlparser::TByteOrder 
	bo);
extern PACKAGE wchar_t __fastcall UChr(char c, Iccodepages::TEncoding cp);
extern PACKAGE char __fastcall IChr(wchar_t c, Iccodepages::TEncoding cp);
extern PACKAGE int __fastcall UOrd(wchar_t c);
extern PACKAGE AnsiString __fastcall WideCharToMB(wchar_t c);
extern PACKAGE wchar_t __fastcall MBToWideChar(AnsiString s);
extern PACKAGE AnsiString __fastcall InvCharsToString(WideString s);
extern PACKAGE bool __fastcall InvCharExists(wchar_t c);
extern PACKAGE int __fastcall WCompareStr(const WideString s1, const WideString s2);
extern PACKAGE int __fastcall WCompareText(const WideString s1, const WideString s2);
extern PACKAGE WideString __fastcall WTrim(const WideString s);
extern PACKAGE int __fastcall WLength(WideString s);
extern PACKAGE wchar_t __fastcall WUpCase(wchar_t c);
extern PACKAGE wchar_t * __fastcall WStrCopy(wchar_t * s1, const wchar_t * s2);

}	/* namespace Icxmlstrings */
#if !defined(NO_IMPLICIT_NAMESPACE_USE)
using namespace Icxmlstrings;
#endif
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// IcXMLStrings
