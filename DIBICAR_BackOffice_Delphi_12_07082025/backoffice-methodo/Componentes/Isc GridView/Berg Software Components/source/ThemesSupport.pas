{
  ThemesSupport
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit ThemesSupport;

{$HPPEMIT ''}
{$HPPEMIT '#include "uxtheme.h"'}
{$HPPEMIT ''}

interface

uses
  Windows, SysUtils;

const
  teButton = 'button';
  teComboBox = 'combobox';
  teHeader = 'header';
  teEdit = 'edit';
  teListView = 'listview';
  teTab = 'tab';
  teToolbar = 'toolbar';
  teTrackBar = 'trackbar';
  teTreeView = 'treeview';
  teRebar = 'rebar';

  { teTreeView }
  tcExpandingButton = 2;

  tcToolbarButton = 1;

  { teButton }
  tcCheckBox = 3;
  tcRadioButton = 2;

  { teButton & tcRadioButton }
  tiRadioCheckedDisabled = 8;
  tiRadioCheckedDown = 7;
  tiRadioCheckedHover = 6;
  tiRadioChecked = 5;
  tiRadioDisabled = 4;

  tiCollapsed = 1;
  tiExpanded = 2;

  { teHeader }
  tcHeader = 1;
  tiHeaderNormal = 1;
  tiHeaderHover = 2;

type
  HIMAGELIST = THandle;
  HTHEME = THandle;
  {$EXTERNALSYM HTHEME}

function IsThemed: Boolean;
procedure InitThemes;
procedure ReleaseThemes;
{ Custom procedures }
procedure ThemeRect(Handle: HWND; DC: HDC; ARect: TRect; Element: PWideChar;
  Category, Item: Integer);

var
  OpenThemeData: function(hwnd: HWND; pszClassList: LPCWSTR): HTHEME; stdcall;
  {$EXTERNALSYM OpenThemeData}
  CloseThemeData: function(hTheme: HTHEME): HRESULT; stdcall;
  {$EXTERNALSYM CloseThemeData}
  DrawThemeBackground: function(hTheme: HTHEME; hdc: HDC; iPartId, iStateId: Integer;
    const Rect: TRect; pClipRect: PRect): HRESULT; stdcall;
  {$EXTERNALSYM DrawThemeBackground}
  DrawThemeEdge: function(hTheme: HTHEME; hdc: HDC; iPartId, iStateId: Integer;
	  const pDestRect: TRect; uEdge, uFlags: UINT; pContentRect: PRECT): HRESULT; stdcall;
  {$EXTERNALSYM DrawThemeEdge}
  IsThemeActive: function: BOOL; stdcall;
  {$EXTERNALSYM IsThemeActive}
  IsAppThemed: function: BOOL; stdcall;
  {$EXTERNALSYM IsAppThemed}

implementation

const
  dllUxTheme = 'uxtheme.dll';

var
	FDllHandle: THandle;

procedure InitThemes;
begin
  if FDllHandle = 0 then
  begin
    FDllHandle := LoadLibrary(dllUxTheme);
    if FDllHandle > 0 then
    begin
      CloseThemeData := GetProcAddress(FDllHandle, 'CloseThemeData');
      DrawThemeBackground := GetProcAddress(FDllHandle, 'DrawThemeBackground');
      DrawThemeEdge := GetProcAddress(FDllHandle, 'DrawThemeEdge');
      IsThemeActive := GetProcAddress(FDllHandle, 'IsThemeActive');
      IsAppThemed := GetProcAddress(FDllHandle, 'IsAppThemed');
      OpenThemeData := GetProcAddress(FDllHandle, 'OpenThemeData');
    end;
  end;
end;

function IsThemed: Boolean;
begin
	try
	  Result := (FDllHandle > 0) and IsAppThemed and IsThemeActive;
  except
    raise Exception.Create('Error in Themes');
  end;
end;

procedure ReleaseThemes;
begin
  if FDllHandle <> 0 then
  begin
    FreeLibrary(FDllHandle);
    FDllHandle := 0;
    CloseThemeData := nil;
    DrawThemeBackground := nil;
    DrawThemeEdge := nil;
    IsThemeActive := nil;
    IsAppThemed := nil;
    OpenThemeData := nil;
  end;
end;

procedure ThemeRect(Handle: HWND; DC: HDC; ARect: TRect; Element: PWideChar;
  Category, Item: Integer);
var
  Theme: THandle;
begin
  Theme := OpenThemeData(Handle, Element);
  DrawThemeBackground(Theme, DC, Category, Item, ARect, nil);
  CloseThemeData(Theme);
end;

initialization

InitThemes;

end.



