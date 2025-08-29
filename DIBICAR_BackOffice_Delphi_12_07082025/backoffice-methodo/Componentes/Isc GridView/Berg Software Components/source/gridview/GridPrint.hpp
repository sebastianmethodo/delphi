// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'GridPrint.pas' rev: 6.00

#ifndef GridPrintHPP
#define GridPrintHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Dialogs.hpp>	// Pascal unit
#include <Columns.hpp>	// Pascal unit
#include <Displays.hpp>	// Pascal unit
#include <SharedCommon.hpp>	// Pascal unit
#include <ExtCtrls.hpp>	// Pascal unit
#include <CustomGridViewControl.hpp>	// Pascal unit
#include <ColumnClasses.hpp>	// Pascal unit
#include <GridView.hpp>	// Pascal unit
#include <CellClasses.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Printers.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Gridprint
{
//-- type declarations -------------------------------------------------------
#pragma option push -b-
enum GridPrint__1 { gpoHorzGridLines, gpoIgnoreColumnColor, gpoOnlySelectedRows };
#pragma option pop

typedef Set<GridPrint__1, gpoHorzGridLines, gpoOnlySelectedRows>  TGridPrintOptions;

class DELPHICLASS TMargins;
class PASCALIMPLEMENTATION TMargins : public Classes::TPersistent 
{
	typedef Classes::TPersistent inherited;
	
private:
	int FTop;
	int FBottom;
	int FRight;
	int FLeft;
	void __fastcall SetBottom(const int Value);
	void __fastcall SetLeft(const int Value);
	void __fastcall SetRight(const int Value);
	void __fastcall SetTop(const int Value);
	
__published:
	__property int Bottom = {read=FBottom, write=SetBottom, nodefault};
	__property int Left = {read=FLeft, write=SetLeft, nodefault};
	__property int Right = {read=FRight, write=SetRight, nodefault};
	__property int Top = {read=FTop, write=SetTop, nodefault};
public:
	#pragma option push -w-inl
	/* TPersistent.Destroy */ inline __fastcall virtual ~TMargins(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Create */ inline __fastcall TMargins(void) : Classes::TPersistent() { }
	#pragma option pop
	
};


class DELPHICLASS TGridPrint;
class PASCALIMPLEMENTATION TGridPrint : public Classes::TComponent 
{
	typedef Classes::TComponent inherited;
	
private:
	int FActualToRow;
	Displays::TStyleDisplay* FColumnDisplay;
	Gridview::TGridView* FAssociate;
	int FHeaderSize;
	TMargins* FMargins;
	TGridPrintOptions FOptions;
	int FRowSize;
	Customgridviewcontrol::TApplyCellEvent FOnApplyCell;
	int FToRow;
	int FFromRow;
	void __fastcall SetAssociate(const Gridview::TGridView* Value);
	void __fastcall SetHeaderSize(const int Value);
	void __fastcall SetMargins(const TMargins* Value);
	void __fastcall SetOptions(const TGridPrintOptions Value);
	void __fastcall SetRowSize(const int Value);
	void __fastcall SetFromRow(const int Value);
	void __fastcall SetToRow(const int Value);
	
public:
	__fastcall virtual TGridPrint(Classes::TComponent* AOnwer);
	bool __fastcall Print(void);
	void __fastcall PrintCell(int ACol, int ARow, Graphics::TColor AColor);
	void __fastcall PrintToCanvas(Graphics::TCanvas* ACanvas, int Width, int Height, bool UsePrinter = false);
	
__published:
	__property int FromRow = {read=FFromRow, write=SetFromRow, nodefault};
	__property Gridview::TGridView* Associate = {read=FAssociate, write=SetAssociate};
	__property int HeaderSize = {read=FHeaderSize, write=SetHeaderSize, nodefault};
	__property TMargins* Margins = {read=FMargins, write=SetMargins};
	__property TGridPrintOptions Options = {read=FOptions, write=SetOptions, nodefault};
	__property int RowSize = {read=FRowSize, write=SetRowSize, nodefault};
	__property int ToRow = {read=FToRow, write=SetToRow, nodefault};
	__property Customgridviewcontrol::TApplyCellEvent OnApplyCell = {read=FOnApplyCell, write=FOnApplyCell};
public:
	#pragma option push -w-inl
	/* TComponent.Destroy */ inline __fastcall virtual ~TGridPrint(void) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Gridprint */
using namespace Gridprint;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// GridPrint
