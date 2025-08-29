// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'ThemesSupport.pas' rev: 6.00

#ifndef ThemesSupportHPP
#define ThemesSupportHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <SysUtils.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

#include "uxtheme.h"


namespace Themessupport
{
//-- type declarations -------------------------------------------------------
typedef unsigned HIMAGELIST;

//-- var, const, procedure ---------------------------------------------------
#define teButton "button"
#define teComboBox "combobox"
#define teHeader "header"
#define teEdit "edit"
#define teListView "listview"
#define teTab "tab"
#define teToolbar "toolbar"
#define teTrackBar "trackbar"
#define teTreeView "treeview"
#define teRebar "rebar"
static const Shortint tcExpandingButton = 0x2;
static const Shortint tcToolbarButton = 0x1;
static const Shortint tcCheckBox = 0x3;
static const Shortint tcRadioButton = 0x2;
static const Shortint tiRadioCheckedDisabled = 0x8;
static const Shortint tiRadioCheckedDown = 0x7;
static const Shortint tiRadioCheckedHover = 0x6;
static const Shortint tiRadioChecked = 0x5;
static const Shortint tiRadioDisabled = 0x4;
static const Shortint tiCollapsed = 0x1;
static const Shortint tiExpanded = 0x2;
static const Shortint tcHeader = 0x1;
static const Shortint tiHeaderNormal = 0x1;
static const Shortint tiHeaderHover = 0x2;
extern PACKAGE void __fastcall InitThemes(void);
extern PACKAGE bool __fastcall IsThemed(void);
extern PACKAGE void __fastcall ReleaseThemes(void);
extern PACKAGE void __fastcall ThemeRect(HWND Handle, HDC DC, const Types::TRect &ARect, wchar_t * Element, int Category, int Item);

}	/* namespace Themessupport */
using namespace Themessupport;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// ThemesSupport
