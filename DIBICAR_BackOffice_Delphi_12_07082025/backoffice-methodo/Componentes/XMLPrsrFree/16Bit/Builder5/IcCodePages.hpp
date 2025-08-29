// Borland C++ Builder
// Copyright (c) 1995, 1999 by Borland International
// All rights reserved

// (DO NOT EDIT: machine generated header) 'IcCodePages.pas' rev: 5.00

#ifndef IcCodePagesHPP
#define IcCodePagesHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <SysUtils.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Iccodepages
{
//-- type declarations -------------------------------------------------------
#pragma option push -b-
enum TEncoding { n_sup, i8859_1, i8859_2, i8859_3, i8859_4, i8859_5, i8859_6, i8859_7, i8859_8, i8859_9, 
	i8859_10, US_ASCII, UTF_8, UTF_16 };
#pragma option pop

typedef AnsiString IcCodePages__1[14];

//-- var, const, procedure ---------------------------------------------------
extern PACKAGE AnsiString cps[14];
extern PACKAGE wchar_t iso[11][256];
extern PACKAGE AnsiString __fastcall EncodingToString(TEncoding cp);
extern PACKAGE TEncoding __fastcall StringToEncoding(AnsiString encoding);

}	/* namespace Iccodepages */
#if !defined(NO_IMPLICIT_NAMESPACE_USE)
using namespace Iccodepages;
#endif
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// IcCodePages
