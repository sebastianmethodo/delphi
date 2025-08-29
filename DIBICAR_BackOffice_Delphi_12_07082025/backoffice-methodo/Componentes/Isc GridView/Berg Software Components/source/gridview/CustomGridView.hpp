// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'CustomGridView.pas' rev: 6.00

#ifndef CustomGridViewHPP
#define CustomGridViewHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Menus.hpp>	// Pascal unit
#include <ScrollView.hpp>	// Pascal unit
#include <Displays.hpp>	// Pascal unit
#include <SharedCommon.hpp>	// Pascal unit
#include <GridCommon.hpp>	// Pascal unit
#include <CustomGridViewControl.hpp>	// Pascal unit
#include <Columns.hpp>	// Pascal unit
#include <ColumnDragBox.hpp>	// Pascal unit
#include <ImgList.hpp>	// Pascal unit
#include <ExtCtrls.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Forms.hpp>	// Pascal unit
#include <Dialogs.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Messages.hpp>	// Pascal unit
#include <ShellAPI.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <StrUtils.hpp>	// Pascal unit
#include <Types.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Customgridview
{
//-- type declarations -------------------------------------------------------
class DELPHICLASS TCustomGridView;
class PASCALIMPLEMENTATION TCustomGridView : public Customgridviewcontrol::TCustomGridViewControl 
{
	typedef Customgridviewcontrol::TCustomGridViewControl inherited;
	
private:
	Columndragbox::TColumnDragBox* FColumnDragBox;
	Columndragbox::TDragArrow* FDownDragArrow;
	Columns::TCustomColumn* FDragDropColumn;
	int FLeftResizingGuide;
	Columns::TCustomColumn* FMouseDownColumn;
	#pragma pack(push, 1)
	Types::TPoint FMouseDownPoint;
	#pragma pack(pop)
	
	int FOldHeight;
	int FOldWidth;
	int FRightResizingGuide;
	WideString FSearchBuffer;
	Extctrls::TTimer* FSearchTimer;
	int FSizeDelta;
	Columns::TCustomColumn* FSizeProgressColumn;
	Columns::TCustomColumn* FSizeReadyColumn;
	Columndragbox::TDragArrow* FUpDragArrow;
	bool FWantReturns;
	Columns::TCustomColumn* __fastcall GetColumnAtPos(const Types::TPoint &Point);
	Types::TRect __fastcall GetColumnDropRect();
	int __fastcall GetRowAtPos(int X, int Y);
	Columns::TCustomColumn* __fastcall GetSearchColumn(void);
	
protected:
	#pragma pack(push, 1)
	Types::TPoint FMouseOverCell;
	#pragma pack(pop)
	
	Controls::THintWindow* FTextFitHintWindow;
	DYNAMIC bool __fastcall DoMouseWheelDown(Classes::TShiftState Shift, const Types::TPoint &MousePos);
	DYNAMIC bool __fastcall DoMouseWheelUp(Classes::TShiftState Shift, const Types::TPoint &MousePos);
	int __fastcall GetBodyDownLimit(void);
	DYNAMIC Classes::TComponent* __fastcall GetChildOwner(void);
	double __fastcall GetFormulaValue(Columns::TCustomColumn* AColumn, Columns::TFormulaKind Kind);
	Gridcommon::TGridArea __fastcall GetGridArea(const Types::TPoint &Point);
	bool __fastcall IsSameCell(const Types::TPoint &Cell1, const Types::TPoint &Cell2);
	virtual bool __fastcall UpdateColumnPlay(int ACol, int ARow, const Types::TRect &CellRect);
	virtual void __fastcall CreateWnd(void);
	virtual void __fastcall SetColumnPlayAttributes(Columns::TColumnPlay* ColumnPlay) = 0 ;
	virtual void __fastcall DoColumnPlayChange(System::TObject* Sender);
	void __fastcall DoDragBoxDrop(System::TObject* Sender, int X, int Y);
	void __fastcall DoDragBoxMove(System::TObject* Sender, int X, int Y);
	void __fastcall DoSearchTimer(System::TObject* Sender);
	DYNAMIC void __fastcall KeyDown(Word &Key, Classes::TShiftState Shift);
	DYNAMIC void __fastcall KeyPress(char &Key);
	DYNAMIC void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseUp(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall RegisterColumnsIntoDesigner(void);
	void __fastcall SelectCells(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	void __fastcall ShowCellTextFitHint(int ACol, int ARow);
	HIDESBASE MESSAGE void __fastcall CMDesignHitTest(Messages::TWMMouse &Message);
	HIDESBASE MESSAGE void __fastcall CMFontChanged(Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall CMMouseLeave(Messages::TMessage &Message);
	MESSAGE void __fastcall WMActivateApp(Messages::TWMActivateApp &Message);
	HIDESBASE MESSAGE void __fastcall WMGetDlgCode(Messages::TWMNoParams &Message);
	HIDESBASE MESSAGE void __fastcall WMHScroll(Messages::TWMScroll &Message);
	HIDESBASE MESSAGE void __fastcall WMKillFocus(Messages::TWMSetFocus &Message);
	HIDESBASE MESSAGE void __fastcall WMNCPaint(Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall WMSetCursor(Messages::TWMSetCursor &Msg);
	HIDESBASE MESSAGE void __fastcall WMSetFocus(Messages::TWMSetFocus &Message);
	HIDESBASE MESSAGE void __fastcall WMSize(Messages::TWMSize &Message);
	HIDESBASE MESSAGE void __fastcall WMVScroll(Messages::TWMScroll &Message);
	
public:
	__fastcall virtual TCustomGridView(Classes::TComponent* AOwner);
	__fastcall virtual ~TCustomGridView(void);
	Types::TPoint __fastcall GetCellAtPos(const Types::TPoint &APoint);
	bool __fastcall SearchNext(int ColumnIndex, WideString Value);
	__property Canvas ;
	
__published:
	__property Align  = {default=0};
	__property Anchors  = {default=3};
	__property AppearanceOptions ;
	__property AutoScroll ;
	__property BiDiMode ;
	__property BorderStyle ;
	__property Caption ;
	__property Columns ;
	__property Constraints ;
	__property Color  = {default=-2147483643};
	__property Ctl3D ;
	__property DragCursor  = {default=-12};
	__property DragKind  = {default=0};
	__property DragMode  = {default=0};
	__property Enabled  = {default=1};
	__property EnableVisualStyles ;
	__property Font ;
	__property GridStyle ;
	__property GridLinesColor ;
	__property GridLinesStyle ;
	__property HeaderSize ;
	__property HeaderStyle ;
	__property HideScrollBar ;
	__property HighlightedTextColor ;
	__property Hint ;
	__property InputSize ;
	__property Options ;
	__property RowSize ;
	__property ParentBiDiMode  = {default=1};
	__property ParentColor  = {default=1};
	__property ParentFont  = {default=1};
	__property PopupMenu ;
	__property SelectionMoveDirection ;
	__property ShowHint ;
	__property SlideSize ;
	__property TabOrder  = {default=-1};
	__property TabStop  = {default=0};
	__property Visible  = {default=1};
	__property bool WantReturns = {read=FWantReturns, write=FWantReturns, nodefault};
	__property OnAfterEdit ;
	__property OnBeforeEdit ;
	__property OnCellClick ;
	__property OnCellColoring ;
	__property OnChange ;
	__property OnClick ;
	__property OnColumnResize ;
	__property OnCustomDrawCell ;
	__property OnDblClick ;
	__property OnDeselectCell ;
	__property OnDragDrop ;
	__property OnDragOver ;
	__property OnDrawCellBackground ;
	__property OnEdit ;
	__property OnEditAccept ;
	__property OnEndDrag ;
	__property OnEnter ;
	__property OnExit ;
	__property OnFooterClick ;
	__property OnHeaderClick ;
	__property OnHorizontalScroll ;
	__property OnInputAccept ;
	__property OnInputAdded ;
	__property OnKeyDown ;
	__property OnKeyPress ;
	__property OnKeyUp ;
	__property OnMeasuringRowHeight ;
	__property OnMouseDown ;
	__property OnMouseMove ;
	__property OnMouseUp ;
	__property OnMouseWheelDown ;
	__property OnMouseWheelUp ;
	__property OnPostDraw ;
	__property OnSelectCell ;
	__property OnSortColumn ;
	__property OnStartDrag ;
	__property OnVerticalScroll ;
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TCustomGridView(HWND ParentWindow) : Customgridviewcontrol::TCustomGridViewControl(ParentWindow) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Customgridview */
using namespace Customgridview;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// CustomGridView
