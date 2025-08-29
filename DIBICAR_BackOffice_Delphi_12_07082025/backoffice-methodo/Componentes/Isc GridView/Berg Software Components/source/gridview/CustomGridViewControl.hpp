// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'CustomGridViewControl.pas' rev: 6.00

#ifndef CustomGridViewControlHPP
#define CustomGridViewControlHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Forms.hpp>	// Pascal unit
#include <CellClasses.hpp>	// Pascal unit
#include <ColumnDragBox.hpp>	// Pascal unit
#include <IniFiles.hpp>	// Pascal unit
#include <CellEditors.hpp>	// Pascal unit
#include <GridCommon.hpp>	// Pascal unit
#include <SharedCommon.hpp>	// Pascal unit
#include <Displays.hpp>	// Pascal unit
#include <ColumnClasses.hpp>	// Pascal unit
#include <Columns.hpp>	// Pascal unit
#include <ScrollView.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Customgridviewcontrol
{
//-- type declarations -------------------------------------------------------
#pragma option push -b-
enum CustomGridViewControl__1 { csBoldTextSelection, csFocused, csSelected };
#pragma option pop

typedef Set<CustomGridViewControl__1, csBoldTextSelection, csSelected>  TCellState;

#pragma option push -b-
enum CustomGridViewControl__2 { gtColumnResizing, gtColumnHeaderDown, gtColumnMoving, gtEdit, gtEditorMoving, gtIndicatorMouseDown, gtInput, gtMultiSelect, gtRolling, gtHorzScrolling, gtUpdating };
#pragma option pop

typedef Set<CustomGridViewControl__2, gtColumnResizing, gtUpdating>  TGridState;

#pragma option push -b-
enum TGridStyle { gsReport, gsSlides };
#pragma option pop

#pragma option push -b-
enum TGridLinesStyle { lsNormal, lsFramed, lsHorizontalOnly };
#pragma option pop

#pragma option push -b-
enum TSelectionMoveDirection { mdNone, mdUp, mdDown, mdLeft, mdRight };
#pragma option pop

#pragma option push -b-
enum TEncodingKind { ekUnicode, ekUnicodeBigEndian };
#pragma option pop

#pragma option push -b-
enum CustomGridViewControl__3 { aoAlphaBlendedSelection, aoBoldTextSelection, aoHideFocus, aoHideSelection, aoHintMarks, aoIndicateSelectedCell, aoIndicateSortedColumn };
#pragma option pop

typedef Set<CustomGridViewControl__3, aoAlphaBlendedSelection, aoIndicateSortedColumn>  TAppearanceOptions;

#pragma option push -b-
enum CustomGridViewControl__4 { goCanHideColumn, goDissableColumnMoving, goFooter, goGrid, goHeader, goIndicator, goInput, goMultiSelect, goSelectFullRow, goUseDefaultValues };
#pragma option pop

typedef Set<CustomGridViewControl__4, goCanHideColumn, goUseDefaultValues>  TGridOptions;

#pragma option push -b-
enum THeaderStyle { hsAuto, hsFlatBorders, hsOldStyle };
#pragma option pop

#pragma option push -b-
enum TRowOperation { roAdd, roClear, roDelete, roInsert, roMove, roReserve, roRowHeight };
#pragma option pop

typedef void __fastcall (__closure *TApplyCellEvent)(System::TObject* Sender, int ACol, int ARow, WideString &Value);

typedef void __fastcall (__closure *TBeforeEditEvent)(System::TObject* Sender, int ACol, int ARow, bool &Accept);

typedef void __fastcall (__closure *TCellEvent)(System::TObject* Sender, int ACol, int ARow);

typedef void __fastcall (__closure *TCellColoringEvent)(System::TObject* Sender, int ACol, int ARow, Graphics::TColor &CellColor, Graphics::TColor &GridColor, TCellState CellState);

typedef void __fastcall (__closure *TChangeEvent)(System::TObject* Sender, int ACol, int ARow);

typedef void __fastcall (__closure *TCustomDrawCellEvent)(System::TObject* Sender, int ACol, int ARow, const Types::TRect &CellRect, TCellState CellState);

typedef void __fastcall (__closure *TDrawCellBackgroundEvent)(System::TObject* Sender, int ACol, int ARow, const Types::TRect &CellRect, TCellState CellState, bool &DefaultDrawing);

typedef void __fastcall (__closure *TEditAcceptEvent)(System::TObject* Sender, int ACol, int ARow, WideString Value, bool &Accept);

typedef void __fastcall (__closure *TEditEvent)(System::TObject* Sender, int ACol, int ARow, WideString Value);

typedef void __fastcall (__closure *THeaderClickEvent)(System::TObject* Sender, int ACol);

typedef void __fastcall (__closure *TInputAcceptEvent)(System::TObject* Sender, bool &Accept);

typedef void __fastcall (__closure *TMeasuringRowHeightEvent)(System::TObject* Sender, int Index, int &RowHeight);

typedef void __fastcall (__closure *TSortColumnEvent)(System::TObject* Sender, int ACol, bool Ascending);

typedef void __fastcall (__closure *TColumnResizeEvent)(System::TObject* Sender, int ACol);

typedef file TWideFile;

class DELPHICLASS TCustomGridViewControl;
class PASCALIMPLEMENTATION TCustomGridViewControl : public Scrollview::TScrollView 
{
	typedef Scrollview::TScrollView inherited;
	
private:
	TAppearanceOptions FAppearanceOptions;
	bool FAutoScroll;
	Forms::TFormBorderStyle FBorderStyle;
	AnsiString FCaption;
	Displays::TStyleDisplay* FCurrentStyleDisplay;
	Displays::TStyleDisplay* FDefaultStyleDisplay;
	#pragma pack(push, 1)
	Types::TPoint FEditingCell;
	#pragma pack(pop)
	
	Columns::TColumnDisplay* FEditingDisplay;
	bool FEnableVisualStyles;
	Displays::TStyleDisplay* FFlatStyleDisplay;
	int FFromSelected;
	Graphics::TColor FGridLinesColor;
	TGridLinesStyle FGridLinesStyle;
	TGridState FGridState;
	TGridStyle FGridStyle;
	int FHeaderSize;
	THeaderStyle FHeaderStyle;
	bool FHideScrollBar;
	Graphics::TColor FHighlightedTextColor;
	Celleditors::TCellEditor* FInplaceEditor;
	int FInputingColumn;
	bool FInputSelected;
	int FInputSize;
	Displays::TStyleDisplay* FOldStyleDisplay;
	TGridOptions FOptions;
	int FRowSize;
	int FSelectedColumn;
	int FSelectedRow;
	TSelectionMoveDirection FSelectionMoveDirection;
	int FSlideSize;
	int FUpdateCount;
	TEditEvent FOnAfterEdit;
	TApplyCellEvent FOnApplyCell;
	TBeforeEditEvent FOnBeforeEdit;
	TCellEvent FOnCellClick;
	TCellColoringEvent FOnCellColoring;
	TChangeEvent FOnChange;
	TColumnResizeEvent FOnColumnResize;
	TCustomDrawCellEvent FOnCustomDrawCell;
	TCellEvent FOnDeselectCell;
	TDrawCellBackgroundEvent FOnDrawCellBackground;
	Classes::TNotifyEvent FOnPostDraw;
	TEditEvent FOnEdit;
	TEditAcceptEvent FOnEditAccept;
	THeaderClickEvent FOnFooterClick;
	THeaderClickEvent FOnHeaderClick;
	TInputAcceptEvent FOnInputAccept;
	Classes::TNotifyEvent FOnInputAdded;
	TMeasuringRowHeightEvent FOnMeasuringRowHeight;
	TCellEvent FOnSelectCell;
	TSortColumnEvent FOnSortColumn;
	Classes::TNotifyEvent FOnUpdateColumns;
	WideString __fastcall GetCellsByName(const Variant &ACol, const Variant &ARow);
	Columns::TCustomColumn* __fastcall GetColumnByName(AnsiString Value);
	int __fastcall GetInnerWidth(void);
	int __fastcall GetSelectedCount(void);
	void __fastcall SetAppearanceOptions(const TAppearanceOptions Value);
	void __fastcall SetAutoScroll(const bool Value);
	void __fastcall SetBorderStyle(const Forms::TBorderStyle Value);
	void __fastcall SetCaption(const AnsiString Value);
	void __fastcall SetCellsByName(const Variant &ACol, const Variant &ARow, const WideString Value);
	void __fastcall SetEditingCell(const Types::TPoint &Value);
	void __fastcall SetEnableVisualStyles(const bool Value);
	void __fastcall SetGridLinesColor(const Graphics::TColor Value);
	void __fastcall SetGridLinesStyle(const TGridLinesStyle Value);
	void __fastcall SetGridState(const TGridState Value);
	void __fastcall SetGridStyle(const TGridStyle Value);
	void __fastcall SetHeaderSize(const int Value);
	void __fastcall SetHeaderStyle(const THeaderStyle Value);
	void __fastcall SetHideScrollBar(const bool Value);
	void __fastcall SetHighlightedTextColor(const Graphics::TColor Value);
	void __fastcall SetInputSelected(const bool Value);
	void __fastcall SetInputSize(const int Value);
	void __fastcall SetOptions(const TGridOptions Value);
	void __fastcall SetRowSize(const int Value);
	void __fastcall SetSelectedColumn(const int Value);
	void __fastcall SetSlideSize(const int Value);
	
protected:
	Columns::TColumns* FColumns;
	Columns::TCustomColumn* FFocusedColumn;
	Columns::TCustomColumn* FHoverColumn;
	#pragma pack(push, 1)
	Types::TPoint FMouseDownCell;
	#pragma pack(pop)
	
	virtual void __fastcall CreateParams(Controls::TCreateParams &Params);
	virtual bool __fastcall DrawCellData(int ACol, int ARow, TCellState CellState);
	virtual WideString __fastcall GetCells(int ACol, int ARow) = 0 ;
	virtual Graphics::TColor __fastcall GetCellColor(int ACol, int ARow) = 0 ;
	virtual TMetaClass* __fastcall GetColumnsClass(void);
	int __fastcall GetGridSpace(void);
	Types::TRect __fastcall GetEditingRect(bool IncludeGrid = false);
	virtual int __fastcall GetHorzMax(void);
	virtual int __fastcall GetHorzOffset(int FromPos, int ToPos);
	virtual int __fastcall GetRowCount(void) = 0 ;
	virtual int __fastcall GetRowHeight(int Index);
	virtual bool __fastcall GetSelected(int Index) = 0 ;
	virtual int __fastcall GetSelectedRow(void);
	Columns::TCustomColumn* __fastcall GetSizeGripAtPos(const Types::TPoint &Point);
	Types::TPoint __fastcall GetCellByVariant(const Variant &ACol, const Variant &ARow);
	virtual int __fastcall GetVertMax(void);
	virtual int __fastcall GetVertOffset(int FromPos, int ToPos);
	virtual bool __fastcall IntegralHeight(void);
	bool __fastcall IsUpdating(void);
	virtual void __fastcall ApplyAdditionalFormating(int ACol, int ARow, TCellState CellState);
	virtual void __fastcall ColumnsChange(Columns::TColumnsOperation ChangeOpearation, int Value1 = 0xffffffff, int Value2 = 0xffffffff);
	DYNAMIC void __fastcall DoAfterEdit(int ACol, int ARow, WideString Value);
	DYNAMIC void __fastcall DoApplyCell(int ACol, int ARow, WideString &Value);
	DYNAMIC void __fastcall DoBeforeEdit(int ACol, int ARow, bool &Accept);
	DYNAMIC void __fastcall DoCellClick(int ACol, int ARow);
	DYNAMIC void __fastcall DoCellColoring(int ACol, int ARow, Graphics::TColor &CellColor, Graphics::TColor &GridColor, TCellState CellState);
	DYNAMIC void __fastcall DoChange(int ACol, int ARow);
	DYNAMIC void __fastcall DoColumnResize(int ACol);
	DYNAMIC void __fastcall DoCustomDrawCell(int ACol, int ARow, const Types::TRect &CellRect, TCellState CellState);
	DYNAMIC void __fastcall DoDeselectCell(int ACol, int ARow);
	DYNAMIC void __fastcall DoDrawCellBackground(int ACol, int ARow, const Types::TRect &CellRect, TCellState CellState, bool &DefaultDrawing);
	DYNAMIC void __fastcall DoEdit(int ACol, int ARow, WideString Value);
	DYNAMIC void __fastcall DoEditAccept(int ACol, int ARow, WideString Value, bool &Accept);
	DYNAMIC void __fastcall DoFooterClick(int ACol);
	DYNAMIC void __fastcall DoHeaderClick(int ACol);
	DYNAMIC void __fastcall DoInputAccept(bool &Accept);
	DYNAMIC void __fastcall DoInputAdded(void);
	DYNAMIC void __fastcall DoMeasuringRowHeight(int Index, int &RowHeight);
	DYNAMIC void __fastcall DoPostDraw(void);
	DYNAMIC void __fastcall DoSelectCell(int ACol, int ARow);
	DYNAMIC void __fastcall DoSortColumn(int ACol, bool Ascending);
	virtual void __fastcall DoColumnChange(System::TObject* Sender, Columns::TCustomColumn* AColumn, Columns::TColumnChangeKind ChangeKind);
	virtual void __fastcall DoColumnsRepaint(System::TObject* Sender, Columns::TColumnsOperation ChangeOpearation, int Value1 = 0xffffffff, int Value2 = 0xffffffff);
	DYNAMIC void __fastcall DoUpdateColumns(void);
	void __fastcall DoCellEditorEdit(System::TObject* Sender);
	void __fastcall DoCellEditorExit(System::TObject* Sender);
	void __fastcall DoCellEditorEnter(System::TObject* Sender);
	void __fastcall DoCellEditorKeyDown(System::TObject* Sender, Word &Key, Classes::TShiftState Shift);
	void __fastcall DoColumnsChange(System::TObject* Sender, Columns::TColumnsOperation ChangeOpearation, int Value1 = 0xffffffff, int Value2 = 0xffffffff);
	DYNAMIC void __fastcall DblClick(void);
	DYNAMIC void __fastcall DoEnter(void);
	DYNAMIC void __fastcall DoExit(void);
	DYNAMIC void __fastcall GetChildren(Classes::TGetChildProc Proc, Classes::TComponent* Root);
	virtual void __fastcall DrawCell(int ACol, int ARow);
	void __fastcall DrawEmptyCell(int ACol, int ARow);
	void __fastcall DrawFocusCell(void);
	void __fastcall DrawGrid(int ACol, int ARow, const Types::TRect &ARect, Graphics::TColor LineColor);
	void __fastcall DrawIndicatorCell(int ARow, bool Selected, Sharedcommon::TIndicatorMember Member, bool Highlighted = false);
	virtual void __fastcall SetCells(int ACol, int ARow, const WideString Value) = 0 ;
	virtual void __fastcall SetSelected(int Index, const bool Value) = 0 ;
	virtual void __fastcall SetSelectedRow(const int Value);
	virtual void __fastcall SortColumn(Columns::TCustomColumn* AColumn, bool Asending);
	virtual void __fastcall ReadState(Classes::TReader* Reader);
	void __fastcall RedrawBorder(void);
	virtual void __fastcall Paint(void);
	virtual void __fastcall PaintReport(void);
	virtual void __fastcall PaintReportRows(void);
	virtual void __fastcall PaintSlidesRows(const Types::TRect &ARect);
	void __fastcall RecreateStyleDisplay(void);
	void __fastcall RefreshRect(const Types::TRect &ARect);
	void __fastcall RefreshSelectedCells(void);
	void __fastcall RefreshArea(Gridcommon::TGridArea Area);
	virtual void __fastcall RefreshCell(int ACol, int ARow);
	void __fastcall RefreshCellEditor(bool FullUpdate = true);
	void __fastcall RefreshFromColumn(Columns::TCustomColumn* FromColumn);
	void __fastcall RefreshIndicator(int Index);
	void __fastcall RefreshRow(int Index, bool BorderOnly = false);
	void __fastcall RefreshSlide(int Index);
	void __fastcall RefreshVisibleRows(int FromPos, int ToPos);
	void __fastcall ScrollRows(int FromRow, int ToRow);
	void __fastcall SetClipCellRect(const Types::TRect &ARect);
	virtual void __fastcall UpdateHorzScrollBar(void);
	virtual void __fastcall UpdateVertScrollBar(void);
	__property int InputingColumn = {read=FInputingColumn, nodefault};
	
public:
	__fastcall virtual TCustomGridViewControl(Classes::TComponent* AOwner);
	__fastcall virtual ~TCustomGridViewControl(void);
	virtual bool __fastcall ApplyEditing(void);
	virtual Graphics::TColor __fastcall GetActualCellColor(int ACol, int ARow);
	virtual Graphics::TColor __fastcall GetActualCellFontColor(int ACol, int ARow);
	Types::TRect __fastcall GetBodyRect();
	virtual Types::TRect __fastcall GetCellRect(int ACol, int ARow, Gridcommon::TGridArea GridArea = (Gridcommon::TGridArea)(0x1));
	int __fastcall GetCellTop(int ACol, int ARow);
	Types::TRect __fastcall GetFooterRect();
	Types::TRect __fastcall GetHeaderRect();
	Types::TRect __fastcall GetIndicatorRect();
	Types::TRect __fastcall GetInputRect();
	Types::TRect __fastcall GetRowRect(int Index);
	int __fastcall GetRowTop(int Index);
	int __fastcall GetVisibleCount(void);
	DYNAMIC bool __fastcall Focused(void);
	bool __fastcall IsCellHighlighted(int ACol, int ARow);
	bool __fastcall RowExist(int Index);
	virtual void __fastcall AddRow(int Count = 0x1) = 0 ;
	virtual void __fastcall AddRowFromInput(void);
	void __fastcall BeginUpdate(void);
	virtual void __fastcall CalculateFooter(void) = 0 ;
	virtual void __fastcall ClearRows(void);
	virtual void __fastcall DeleteRow(int Index);
	void __fastcall EndEditing(void);
	virtual void __fastcall EditCell(int ACol, int ARow, WideString AText = L"");
	void __fastcall EndUpdate(void);
	void __fastcall FitToLargest(Columns::TCustomColumn* Column);
	void __fastcall InputColumn(Columns::TCustomColumn* Column, WideString Value = L"");
	virtual void __fastcall InsertRow(int Pos);
	void __fastcall LoadFromIni(const WideString FileName);
	void __fastcall LoadFromTextFile(const WideString FileName, wchar_t Separator = wchar_t(0x2c));
	virtual void __fastcall MoveRow(int FromPos, int ToPos);
	void __fastcall MoveSelectionLeft(void);
	void __fastcall MoveSelectionRight(void);
	void __fastcall NoSelection(void);
	virtual void __fastcall RefreshColumn(Columns::TCustomColumn* Column, Gridcommon::TGridArea Area = (Gridcommon::TGridArea)(0x0));
	void __fastcall SaveToHTML(const WideString FileName);
	void __fastcall SaveToTextFile(const WideString FileName, wchar_t Separator = wchar_t(0x2c), TEncodingKind EncodingKind = (TEncodingKind)(0x0));
	void __fastcall SaveToIni(const WideString FileName);
	void __fastcall ScrollToColumn(Columns::TCustomColumn* AColumn);
	void __fastcall ScrollToRow(int Index);
	void __fastcall SelectAll(void);
	virtual void __fastcall SelectCell(int ACol, int ARow, Classes::TShiftState Shift = System::Set<Classes__1, ssShift, ssDouble> () );
	void __fastcall SelectLastRow(void);
	virtual void __fastcall SwapRows(int FromPos, int ToPos) = 0 ;
	__property TAppearanceOptions AppearanceOptions = {read=FAppearanceOptions, write=SetAppearanceOptions, nodefault};
	__property bool AutoScroll = {read=FAutoScroll, write=SetAutoScroll, nodefault};
	__property Forms::TBorderStyle BorderStyle = {read=FBorderStyle, write=SetBorderStyle, nodefault};
	__property AnsiString Caption = {read=FCaption, write=SetCaption};
	__property WideString Cells[int ACol][int ARow] = {read=GetCells, write=SetCells/*, default*/};
	__property WideString CellsByName[Variant ACol][Variant ARow] = {read=GetCellsByName, write=SetCellsByName};
	__property Columns::TCustomColumn* ColumnByName[AnsiString Value] = {read=GetColumnByName};
	__property Columns::TColumns* Columns = {read=FColumns};
	__property Displays::TStyleDisplay* CurrentStyleDisplay = {read=FCurrentStyleDisplay};
	__property Types::TPoint EditingCell = {read=FEditingCell, write=SetEditingCell};
	__property bool EnableVisualStyles = {read=FEnableVisualStyles, write=SetEnableVisualStyles, nodefault};
	__property Columns::TCustomColumn* FocusedColumn = {read=FFocusedColumn};
	__property Columns::TCustomColumn* HoverColumn = {read=FHoverColumn};
	__property Graphics::TColor GridLinesColor = {read=FGridLinesColor, write=SetGridLinesColor, nodefault};
	__property TGridLinesStyle GridLinesStyle = {read=FGridLinesStyle, write=SetGridLinesStyle, nodefault};
	__property TGridState GridState = {read=FGridState, write=SetGridState, nodefault};
	__property TGridStyle GridStyle = {read=FGridStyle, write=SetGridStyle, nodefault};
	__property int HeaderSize = {read=FHeaderSize, write=SetHeaderSize, nodefault};
	__property THeaderStyle HeaderStyle = {read=FHeaderStyle, write=SetHeaderStyle, nodefault};
	__property bool HideScrollBar = {read=FHideScrollBar, write=SetHideScrollBar, nodefault};
	__property Graphics::TColor HighlightedTextColor = {read=FHighlightedTextColor, write=SetHighlightedTextColor, nodefault};
	__property int InnerWidth = {read=GetInnerWidth, nodefault};
	__property Celleditors::TCellEditor* InplaceEditor = {read=FInplaceEditor, write=FInplaceEditor};
	__property bool InputSelected = {read=FInputSelected, write=SetInputSelected, nodefault};
	__property int InputSize = {read=FInputSize, write=SetInputSize, nodefault};
	__property TGridOptions Options = {read=FOptions, write=SetOptions, nodefault};
	__property int RowCount = {read=GetRowCount, nodefault};
	__property int RowSize = {read=FRowSize, write=SetRowSize, nodefault};
	__property bool Selected[int Index] = {read=GetSelected, write=SetSelected};
	__property int SelectedColumn = {read=FSelectedColumn, write=SetSelectedColumn, nodefault};
	__property int SelectedCount = {read=GetSelectedCount, nodefault};
	__property int SelectedRow = {read=GetSelectedRow, write=SetSelectedRow, nodefault};
	__property TSelectionMoveDirection SelectionMoveDirection = {read=FSelectionMoveDirection, write=FSelectionMoveDirection, nodefault};
	__property int SlideSize = {read=FSlideSize, write=SetSlideSize, nodefault};
	__property int UpdateCount = {read=FUpdateCount, nodefault};
	__property TEditEvent OnAfterEdit = {read=FOnAfterEdit, write=FOnAfterEdit};
	__property TBeforeEditEvent OnBeforeEdit = {read=FOnBeforeEdit, write=FOnBeforeEdit};
	__property TCellEvent OnCellClick = {read=FOnCellClick, write=FOnCellClick};
	__property TCellColoringEvent OnCellColoring = {read=FOnCellColoring, write=FOnCellColoring};
	__property TChangeEvent OnChange = {read=FOnChange, write=FOnChange};
	__property TColumnResizeEvent OnColumnResize = {read=FOnColumnResize, write=FOnColumnResize};
	__property TCustomDrawCellEvent OnCustomDrawCell = {read=FOnCustomDrawCell, write=FOnCustomDrawCell};
	__property TCellEvent OnDeselectCell = {read=FOnDeselectCell, write=FOnDeselectCell};
	__property TDrawCellBackgroundEvent OnDrawCellBackground = {read=FOnDrawCellBackground, write=FOnDrawCellBackground};
	__property TEditEvent OnEdit = {read=FOnEdit, write=FOnEdit};
	__property TEditAcceptEvent OnEditAccept = {read=FOnEditAccept, write=FOnEditAccept};
	__property THeaderClickEvent OnFooterClick = {read=FOnFooterClick, write=FOnFooterClick};
	__property THeaderClickEvent OnHeaderClick = {read=FOnHeaderClick, write=FOnHeaderClick};
	__property TInputAcceptEvent OnInputAccept = {read=FOnInputAccept, write=FOnInputAccept};
	__property Classes::TNotifyEvent OnInputAdded = {read=FOnInputAdded, write=FOnInputAdded};
	__property TMeasuringRowHeightEvent OnMeasuringRowHeight = {read=FOnMeasuringRowHeight, write=FOnMeasuringRowHeight};
	__property Classes::TNotifyEvent OnPostDraw = {read=FOnPostDraw, write=FOnPostDraw};
	__property TCellEvent OnSelectCell = {read=FOnSelectCell, write=FOnSelectCell};
	__property TSortColumnEvent OnSortColumn = {read=FOnSortColumn, write=FOnSortColumn};
	__property Classes::TNotifyEvent OnUpdateColumns = {read=FOnUpdateColumns, write=FOnUpdateColumns};
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TCustomGridViewControl(HWND ParentWindow) : Scrollview::TScrollView(ParentWindow) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Customgridviewcontrol */
using namespace Customgridviewcontrol;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// CustomGridViewControl
