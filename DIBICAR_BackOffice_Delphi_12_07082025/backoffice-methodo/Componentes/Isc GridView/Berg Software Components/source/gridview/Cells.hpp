// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'Cells.pas' rev: 6.00

#ifndef CellsHPP
#define CellsHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Windows.hpp>	// Pascal unit
#include <Dialogs.hpp>	// Pascal unit
#include <DateUtils.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Columns.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Cells
{
//-- type declarations -------------------------------------------------------
typedef int TIPNumber[4];

#pragma option push -b-
enum Cells__1 { dsBoldTextSelection, dsFocused, dsSelected, dsHighlightedTextSelection };
#pragma option pop

typedef Set<Cells__1, dsBoldTextSelection, dsHighlightedTextSelection>  TDisplayState;

#pragma option push -b-
enum Cells__2 { csBold, csItalic, csStrikethrough, csUnderline, csZigZag };
#pragma option pop

typedef Set<Cells__2, csBold, csZigZag>  TCellStyle;

class DELPHICLASS TCell;
typedef bool __fastcall (*TCompareFunc)(TCell* Cell1, TCell* Cell2);

typedef void __fastcall (__closure *TCellChangeEvent)(System::TObject* Sender, int ACol, int ARow);

class DELPHICLASS TCells;
class PASCALIMPLEMENTATION TCells : public System::TObject 
{
	typedef System::TObject inherited;
	
private:
	int FColCount;
	Columns::TColumns* FColumns;
	Classes::TList* FCellsList[1025];
	Controls::TCustomControl* FGrid;
	int FRowCount;
	bool FSorted;
	int FSortIndex;
	Columns::TSortKind FSortKind;
	TCellChangeEvent FOnCellChange;
	TCell* __fastcall GetCell(int ACol, int ARow);
	
protected:
	DYNAMIC void __fastcall DoCellChange(int ACol, int ARow);
	
public:
	__fastcall TCells(Controls::TCustomControl* Grid, Columns::TColumns* Columns);
	void __fastcall ColumnsChange(Columns::TColumnsOperation ChangeOpearation, int Value1 = 0xffffffff, int Value2 = 0xffffffff);
	__fastcall virtual ~TCells(void);
	void __fastcall AddColumn(void);
	void __fastcall AddRow(int Count = 0x1);
	void __fastcall ClearColumns(void);
	void __fastcall ClearRows(void);
	void __fastcall DeleteColumn(int Index);
	void __fastcall DeleteRow(int ARow);
	void __fastcall InsertColumn(int Pos);
	void __fastcall InsertRow(int Pos);
	void __fastcall MoveColumn(int CurIndex, int NewIndex);
	void __fastcall MoveRow(int FromPos, int ToPos);
	void __fastcall SortColumn(int ACol, Columns::TSortType ASortType, Columns::TSortKind ASortKind);
	void __fastcall SwapRows(int FromPos, int ToPos);
	__property TCell* Cell[int ACol][int ARow] = {read=GetCell/*, default*/};
	__property int RowCount = {read=FRowCount, nodefault};
	__property TCellChangeEvent OnCellChange = {read=FOnCellChange, write=FOnCellChange};
};


class PASCALIMPLEMENTATION TCell : public System::TObject 
{
	typedef System::TObject inherited;
	
private:
	TCells* FCells;
	System::TObject* FObjectReference;
	Graphics::TFontStyles FFontStyle;
	Graphics::TColor FColor;
	int FColumnIndex;
	bool FLocked;
	int FRowIndex;
	AnsiString FHint;
	bool __fastcall GetHighlighted(void);
	void __fastcall SetColor(const Graphics::TColor Value);
	void __fastcall SetHint(const AnsiString Value);
	void __fastcall SetFontStyle(const Graphics::TFontStyles Value);
	
protected:
	bool FMarked;
	virtual Graphics::TColor __fastcall GetActualColor(void);
	virtual Graphics::TColor __fastcall GetActualFontColor(void);
	virtual bool __fastcall GetAsBoolean(void) = 0 ;
	virtual System::TDateTime __fastcall GetAsDateTime(void) = 0 ;
	virtual double __fastcall GetAsFloat(void) = 0 ;
	virtual int __fastcall GetAsInteger(void) = 0 ;
	virtual WideString __fastcall GetAsString(void) = 0 ;
	virtual void __fastcall SetAsBoolean(const bool Value);
	virtual void __fastcall SetAsDateTime(const System::TDateTime Value);
	virtual void __fastcall SetAsFloat(const double Value);
	virtual void __fastcall SetAsInteger(const int Value);
	virtual void __fastcall SetAsString(const WideString Value);
	
public:
	__fastcall virtual TCell(TCells* Cells);
	__property Graphics::TColor ActualColor = {read=GetActualColor, nodefault};
	__property Graphics::TColor ActualFontColor = {read=GetActualFontColor, nodefault};
	__property bool AsBoolean = {read=GetAsBoolean, write=SetAsBoolean, nodefault};
	__property System::TDateTime AsDateTime = {read=GetAsDateTime, write=SetAsDateTime};
	__property double AsFloat = {read=GetAsFloat, write=SetAsFloat};
	__property int AsInteger = {read=GetAsInteger, write=SetAsInteger, nodefault};
	__property WideString AsString = {read=GetAsString, write=SetAsString};
	__property Graphics::TFontStyles FontStyle = {read=FFontStyle, write=SetFontStyle, nodefault};
	__property Graphics::TColor Color = {read=FColor, write=SetColor, nodefault};
	__property int ColumnIndex = {read=FColumnIndex, nodefault};
	__property int RowIndex = {read=FRowIndex, nodefault};
	__property bool Highlighted = {read=GetHighlighted, nodefault};
	__property AnsiString Hint = {read=FHint, write=SetHint};
	__property bool Locked = {read=FLocked, write=FLocked, nodefault};
	__property System::TObject* ObjectReference = {read=FObjectReference, write=FObjectReference};
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TCell(void) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Cells */
using namespace Cells;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// Cells
