// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'GridView.pas' rev: 6.00

#ifndef GridViewHPP
#define GridViewHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <ScrollView.hpp>	// Pascal unit
#include <Rows.hpp>	// Pascal unit
#include <Cells.hpp>	// Pascal unit
#include <ThemesSupport.hpp>	// Pascal unit
#include <Displays.hpp>	// Pascal unit
#include <Columns.hpp>	// Pascal unit
#include <CustomGridView.hpp>	// Pascal unit
#include <CustomGridViewControl.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Messages.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Gridview
{
//-- type declarations -------------------------------------------------------
typedef void __fastcall (__closure *TCellFormatingEvent)(System::TObject* Sender, int ACol, int ARow, Graphics::TColor &TextColor, Graphics::TFontStyles &FontStyle, Customgridviewcontrol::TCellState CellState);

class DELPHICLASS TGridView;
class PASCALIMPLEMENTATION TGridView : public Customgridview::TCustomGridView 
{
	typedef Customgridview::TCustomGridView inherited;
	
private:
	Cells::TCells* FCells;
	Controls::THintWindow* FHintWindow;
	Rows::TRows* FRows;
	TCellFormatingEvent FOnCellFormating;
	Cells::TCell* __fastcall GetCellByName(const Variant &ACol, const Variant &ARow);
	void __fastcall SetRowHeight(int Index, const int Value);
	
protected:
	virtual Cells::TCell* __fastcall GetCell(int ACol, int ARow);
	virtual Graphics::TColor __fastcall GetCellColor(int ACol, int ARow);
	virtual WideString __fastcall GetCells(int ACol, int ARow);
	virtual int __fastcall GetRowHeight(int Index);
	virtual int __fastcall GetRowCount(void);
	virtual bool __fastcall GetSelected(int Index);
	virtual bool __fastcall DrawCellData(int ACol, int ARow, Customgridviewcontrol::TCellState CellState);
	virtual void __fastcall ApplyAdditionalFormating(int ACol, int ARow, Customgridviewcontrol::TCellState CellState);
	virtual void __fastcall ColumnsChange(Columns::TColumnsOperation ChangeOpearation, int Value1 = 0xffffffff, int Value2 = 0xffffffff);
	void __fastcall DoCellChange(System::TObject* Sender, int ACol, int ARow);
	virtual void __fastcall DoColumnPlayChange(System::TObject* Sender);
	DYNAMIC void __fastcall DoCellFormating(int ACol, int ARow, Graphics::TColor &TextColor, Graphics::TFontStyles &FontStyle, Customgridviewcontrol::TCellState CellState);
	DYNAMIC void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall RegisterColumnsIntoDesigner(void);
	virtual void __fastcall SetCells(int ACol, int ARow, const WideString Value);
	virtual void __fastcall SetColumnPlayAttributes(Columns::TColumnPlay* ColumnPlay);
	virtual void __fastcall SetSelected(int Index, const bool Value);
	virtual void __fastcall SortColumn(Columns::TCustomColumn* AColumn, bool Asending);
	HIDESBASE MESSAGE void __fastcall CMMouseLeave(Messages::TMessage &Message);
	
public:
	__fastcall virtual TGridView(Classes::TComponent* AOwner);
	__fastcall virtual ~TGridView(void);
	virtual void __fastcall AddRow(int Count = 0x1);
	virtual void __fastcall CalculateFooter(void);
	virtual void __fastcall ClearRows(void);
	virtual void __fastcall DeleteRow(int Index);
	virtual void __fastcall InsertRow(int Pos);
	virtual void __fastcall MoveRow(int FromPos, int ToPos);
	virtual void __fastcall ReserveRows(int Count);
	void __fastcall ShowCellHint(int ACol, int ARow);
	virtual void __fastcall SwapRows(int FromPos, int ToPos);
	__property Cells::TCell* CellByName[Variant ACol][Variant ARow] = {read=GetCellByName};
	__property Cells::TCell* Cell[int ACol][int ARow] = {read=GetCell};
	__property int RowHeight[int Index] = {read=GetRowHeight, write=SetRowHeight};
	
__published:
	__property TCellFormatingEvent OnCellFormating = {read=FOnCellFormating, write=FOnCellFormating};
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TGridView(HWND ParentWindow) : Customgridview::TCustomGridView(ParentWindow) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Gridview */
using namespace Gridview;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// GridView
