// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'Columns.pas' rev: 6.00

#ifndef ColumnsHPP
#define ColumnsHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Math.hpp>	// Pascal unit
#include <SharedCommon.hpp>	// Pascal unit
#include <GridCommon.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <CellEditors.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <Messages.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <Types.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Columns
{
//-- type declarations -------------------------------------------------------
#pragma option push -b-
enum TDisplayMode { dmImageOnly, dmTextAndImage, dmTextOnly };
#pragma option pop

#pragma option push -b-
enum TFormulaKind { fkNone, fkAverage, fkCount, fkMaximum, fkMinimum, fkSum };
#pragma option pop

#pragma option push -b-
enum TColumnType { ctAutoInc, ctNone, ctGraphic, ctBoolean, ctDate, ctFloat, ctInteger, ctString, ctLookup, ctVirtual };
#pragma option pop

#pragma option push -b-
enum TColumnKind { ckTextual, ckBlob, ckNumeric, ckImage, ckComboBox, ckCheckBox, ckDate, ckProgress, ckRate, ckIncrement, ckHtml };
#pragma option pop

class DELPHICLASS TColumnPart;
class DELPHICLASS TCustomColumn;
class DELPHICLASS TColumns;
#pragma option push -b-
enum TColumnChangeKind { ccFieldName, ccInputChange, ccPosition, ccSorted, ccSortTypeChange, ccUndefined, ccVisible, ccUnsorted, ccWidth };
#pragma option pop

typedef void __fastcall (__closure *TColumnChangeEvent)(System::TObject* Sender, TCustomColumn* AColumn, TColumnChangeKind ChangeKind);

#pragma option push -b-
enum TColumnsOperation { opAdd, opDelete, opClear, opInsert, opMove };
#pragma option pop

typedef void __fastcall (__closure *TColumnsChangeEvent)(System::TObject* Sender, TColumnsOperation ChangeOpearation, int Value1 = 0xffffffff, int Value2 = 0xffffffff);

typedef TMetaClass*TColumnClass;

class PASCALIMPLEMENTATION TColumns : public Classes::TComponent 
{
	typedef Classes::TComponent inherited;
	
public:
	TCustomColumn* operator[](int Index) { return Item[Index]; }
	
private:
	Controls::TCustomControl* FGrid;
	Classes::TList* FItemsList;
	Classes::TList* FPositionItemsList;
	TColumnChangeEvent FOnColumnChange;
	TColumnsChangeEvent FOnChange;
	TColumnsChangeEvent FOnRepaint;
	int __fastcall GetClientWidth(void);
	TCustomColumn* __fastcall GetColumn(AnsiString Value);
	int __fastcall GetCount(void);
	int __fastcall GetVisibleCount(void);
	TCustomColumn* __fastcall GetPositionItem(int Index);
	bool __fastcall IsReadingState(void);
	void __fastcall DestroyItems(void);
	
protected:
	virtual TCustomColumn* __fastcall GetItem(int Index);
	DYNAMIC void __fastcall DoColumnChange(TCustomColumn* AColumn, TColumnChangeKind ChangeKind);
	DYNAMIC void __fastcall DoChange(TColumnsOperation ChangeOpearation, TColumnType ColumnType, int Value1 = 0xffffffff, int Value2 = 0xffffffff);
	DYNAMIC void __fastcall DoRepaint(TColumnsOperation ChangeOpearation, TColumnType ColumnType, int Value1 = 0xffffffff, int Value2 = 0xffffffff);
	void __fastcall DoUpdateColumns(System::TObject* Sender);
	void __fastcall UpdateColumns(bool UpdatePosition = false);
	void __fastcall UpdatePositionList(TCustomColumn* AColumn);
	
public:
	__fastcall virtual TColumns(Classes::TComponent* AOwner);
	__fastcall virtual ~TColumns(void);
	TCustomColumn* __fastcall Add(TMetaClass* ColumnClass, WideString ACaption = L"");
	HIDESBASE TCustomColumn* __fastcall Insert(TMetaClass* ColumnClass, int Pos);
	void __fastcall AddColumn(TCustomColumn* AColumn);
	void __fastcall ChangePosition(int CurPosition, int NewPosition);
	void __fastcall Clear(void);
	void __fastcall Delete(int Index);
	void __fastcall Move(int CurIndex, int NewIndex);
	void __fastcall ResizeColumns(TCustomColumn* Column = (TCustomColumn*)(0x0), bool UseColumn = false);
	void __fastcall UpdateColumn(TCustomColumn* AColumn, Gridcommon::TGridArea GridArea);
	__property int ClientWidth = {read=GetClientWidth, nodefault};
	__property TCustomColumn* Column[AnsiString Value] = {read=GetColumn};
	__property int Count = {read=GetCount, nodefault};
	__property Controls::TCustomControl* Grid = {read=FGrid};
	__property TCustomColumn* Item[int Index] = {read=GetItem/*, default*/};
	__property TCustomColumn* PositionItem[int Index] = {read=GetPositionItem};
	__property int VisibleCount = {read=GetVisibleCount, nodefault};
	__property TColumnsChangeEvent OnChange = {read=FOnChange, write=FOnChange};
	__property TColumnsChangeEvent OnRepaint = {read=FOnRepaint, write=FOnRepaint};
	__property TColumnChangeEvent OnColumnChange = {read=FOnColumnChange, write=FOnColumnChange};
};


class DELPHICLASS TColumnDisplay;
class DELPHICLASS TVirtualColElement;
class PASCALIMPLEMENTATION TVirtualColElement : public System::TObject 
{
	typedef System::TObject inherited;
	
private:
	bool FAsBoolean;
	System::TDateTime FAsDateTime;
	double FAsFloat;
	int FAsInteger;
	WideString FAsString;
	Classes::TBiDiMode FBiDiMode;
	Graphics::TCanvas* FCanvas;
	#pragma pack(push, 1)
	Types::TRect FClientRect;
	#pragma pack(pop)
	
	TCustomColumn* FColumn;
	System::TObject* FObjectReference;
	HWND FHandle;
	
public:
	__fastcall virtual TVirtualColElement(TCustomColumn* AColumn);
	__property bool AsBoolean = {read=FAsBoolean, write=FAsBoolean, nodefault};
	__property System::TDateTime AsDateTime = {read=FAsDateTime, write=FAsDateTime};
	__property double AsFloat = {read=FAsFloat, write=FAsFloat};
	__property int AsInteger = {read=FAsInteger, write=FAsInteger, nodefault};
	__property WideString AsString = {read=FAsString, write=FAsString};
	__property Classes::TBiDiMode BiDiMode = {read=FBiDiMode, write=FBiDiMode, nodefault};
	__property Types::TRect ClientRect = {read=FClientRect, write=FClientRect};
	__property Graphics::TCanvas* Canvas = {read=FCanvas, write=FCanvas};
	__property TCustomColumn* Column = {read=FColumn, write=FColumn};
	__property HWND Handle = {read=FHandle, write=FHandle, nodefault};
	__property System::TObject* ObjectReference = {read=FObjectReference, write=FObjectReference};
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TVirtualColElement(void) { }
	#pragma option pop
	
};


class PASCALIMPLEMENTATION TColumnDisplay : public TVirtualColElement 
{
	typedef TVirtualColElement inherited;
	
private:
	bool FHighlighted;
	Graphics::TColor FHighlightedTextColor;
	bool FSelected;
	
protected:
	virtual Types::TRect __fastcall GetTextRect();
	virtual void __fastcall DrawTextRect(const WideString Value, const Types::TRect &ARect);
	
public:
	virtual void __fastcall DrawHintMark(void);
	virtual void __fastcall Paint(void) = 0 ;
	void __fastcall PaintBackground(Graphics::TColor CellColor, bool ClientCell);
	__property bool Highlighted = {read=FHighlighted, write=FHighlighted, nodefault};
	__property Graphics::TColor HighlightedTextColor = {read=FHighlightedTextColor, write=FHighlightedTextColor, nodefault};
	__property bool Selected = {read=FSelected, write=FSelected, nodefault};
public:
	#pragma option push -w-inl
	/* TVirtualColElement.Create */ inline __fastcall virtual TColumnDisplay(TCustomColumn* AColumn) : TVirtualColElement(AColumn) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TColumnDisplay(void) { }
	#pragma option pop
	
};


#pragma option push -b-
enum TDrawingOptions { doNormal, doBackgroundOnly, doCustom, doCustomOnly };
#pragma option pop

class DELPHICLASS TColumnFooter;
class PASCALIMPLEMENTATION TColumnPart : public Classes::TPersistent 
{
	typedef Classes::TPersistent inherited;
	
private:
	TCustomColumn* FColumn;
	WideString FCaption;
	Graphics::TColor FColor;
	Graphics::TBitmap* FGlyph;
	TDisplayMode FDisplayMode;
	Classes::TNotifyEvent FOnChange;
	void __fastcall SetCaption(const WideString Value);
	void __fastcall SetColor(const Graphics::TColor Value);
	void __fastcall SetDisplayMode(const TDisplayMode Value);
	void __fastcall SetGlyph(const Graphics::TBitmap* Value);
	
protected:
	void __fastcall DoChange(System::TObject* Sender);
	void __fastcall DoGlyphChanged(System::TObject* Sender);
	
public:
	__fastcall virtual TColumnPart(TCustomColumn* AColumn);
	__fastcall virtual ~TColumnPart(void);
	virtual void __fastcall Assign(Classes::TPersistent* Source);
	__property TCustomColumn* Column = {read=FColumn};
	
__published:
	__property Graphics::TColor Color = {read=FColor, write=SetColor, nodefault};
	__property WideString Caption = {read=FCaption, write=SetCaption};
	__property TDisplayMode DisplayMode = {read=FDisplayMode, write=SetDisplayMode, nodefault};
	__property Graphics::TBitmap* Glyph = {read=FGlyph, write=SetGlyph};
	__property Classes::TNotifyEvent OnChange = {read=FOnChange, write=FOnChange};
};


class PASCALIMPLEMENTATION TColumnFooter : public TColumnPart 
{
	typedef TColumnPart inherited;
	
private:
	TFormulaKind FFormulaKind;
	double FFormulaValue;
	void __fastcall SetFormulaKind(const TFormulaKind Value);
	void __fastcall SetFormulaValue(const double Value);
	
public:
	__fastcall virtual TColumnFooter(TCustomColumn* AColumn);
	virtual void __fastcall Assign(Classes::TPersistent* Source);
	__property double FormulaValue = {read=FFormulaValue, write=SetFormulaValue};
	
__published:
	__property TFormulaKind FormulaKind = {read=FFormulaKind, write=SetFormulaKind, nodefault};
public:
	#pragma option push -w-inl
	/* TColumnPart.Destroy */ inline __fastcall virtual ~TColumnFooter(void) { }
	#pragma option pop
	
};


class DELPHICLASS TColumnHeader;
class PASCALIMPLEMENTATION TColumnHeader : public TColumnPart 
{
	typedef TColumnPart inherited;
	
public:
	__fastcall virtual TColumnHeader(TCustomColumn* AColumn);
public:
	#pragma option push -w-inl
	/* TColumnPart.Destroy */ inline __fastcall virtual ~TColumnHeader(void) { }
	#pragma option pop
	
};


#pragma option push -b-
enum Columns__5 { coAutoSize, coCanClick, coCanSort, coEditing, coCanInput, coEditorAutoSelect, coFixedSize, coImageForIcon, coDontHighlight, coPublicUsing, coSearchColumn, coShowTextFitHint, coTextForCaption };
#pragma option pop

typedef Set<Columns__5, coAutoSize, coTextForCaption>  TColumnOptions;

class DELPHICLASS TColumnPlay;
class PASCALIMPLEMENTATION TColumnPlay : public TVirtualColElement 
{
	typedef TVirtualColElement inherited;
	
private:
	int FCol;
	int FRow;
	Classes::TNotifyEvent FOnChange;
	void __fastcall SetCol(const int Value);
	void __fastcall SetRow(const int Value);
	
protected:
	DYNAMIC void __fastcall DoChange(void);
	
public:
	virtual void __fastcall KeyPress(char &Key) = 0 ;
	virtual void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y) = 0 ;
	virtual void __fastcall MouseLeave(void) = 0 ;
	virtual void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y) = 0 ;
	virtual void __fastcall MouseUp(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y) = 0 ;
	virtual void __fastcall Show(void);
	__property int Col = {read=FCol, write=SetCol, nodefault};
	__property int Row = {read=FRow, write=SetRow, nodefault};
	__property Classes::TNotifyEvent OnChange = {read=FOnChange, write=FOnChange};
public:
	#pragma option push -w-inl
	/* TVirtualColElement.Create */ inline __fastcall virtual TColumnPlay(TCustomColumn* AColumn) : TVirtualColElement(AColumn) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TObject.Destroy */ inline __fastcall virtual ~TColumnPlay(void) { }
	#pragma option pop
	
};


class DELPHICLASS TSlideBounds;
class PASCALIMPLEMENTATION TSlideBounds : public Classes::TPersistent 
{
	typedef Classes::TPersistent inherited;
	
private:
	TCustomColumn* FOwner;
	int FLeft;
	int FTop;
	int FHeight;
	int FWidth;
	int __fastcall GetBottom(void);
	int __fastcall GetRight(void);
	void __fastcall SetHeight(const int Value);
	void __fastcall SetLeft(const int Value);
	void __fastcall SetTop(const int Value);
	void __fastcall SetWidth(const int Value);
	
public:
	__fastcall virtual TSlideBounds(TCustomColumn* AOwner);
	virtual void __fastcall Assign(Classes::TPersistent* Source);
	__property int Bottom = {read=GetBottom, nodefault};
	__property int Right = {read=GetRight, nodefault};
	
__published:
	__property int Height = {read=FHeight, write=SetHeight, nodefault};
	__property int Left = {read=FLeft, write=SetLeft, nodefault};
	__property int Top = {read=FTop, write=SetTop, nodefault};
	__property int Width = {read=FWidth, write=SetWidth, nodefault};
public:
	#pragma option push -w-inl
	/* TPersistent.Destroy */ inline __fastcall virtual ~TSlideBounds(void) { }
	#pragma option pop
	
};


#pragma option push -b-
enum TSortKind { skAscending, skDescending };
#pragma option pop

#pragma option push -b-
enum TSortType { stAlphabetic, stBoolean, stCaseInsensitive, stNumeric, stDate, stIP };
#pragma option pop

#pragma option push -b-
enum TWrapKind { wkNone, wkEllipsis, wkWordWrap };
#pragma option pop

#pragma option push -b-
enum TColumnLocation { clAlone, clLeftSide, clMiddle, clRightSide };
#pragma option pop

typedef TMetaClass*TColumnDisplayClass;

typedef TMetaClass*TColumnPlayClass;

#pragma option push -b-
enum Columns__6 { csCanEdit, csFitToLargest, csTextFitHint };
#pragma option pop

typedef Set<Columns__6, csCanEdit, csTextFitHint>  TColumnStyle;

#pragma option push -b-
enum TColumnMemberKind { ckFooter, ckHeader, ckInactiveHeader, ckIndicator, ckInput };
#pragma option pop

class PASCALIMPLEMENTATION TCustomColumn : public Classes::TComponent 
{
	typedef Classes::TComponent inherited;
	
private:
	Classes::TAlignment FAlignment;
	Graphics::TColor FColor;
	TColumns* FColumns;
	TColumnType FColumnType;
	Controls::TCursor FCursor;
	WideString FDefaultValue;
	int FDefaultWidth;
	TColumnDisplay* FDisplay;
	TDrawingOptions FDrawingOptions;
	Celleditors::TCellEditor* FEditor;
	Graphics::TFont* FFont;
	TColumnFooter* FFooter;
	TColumnHeader* FHeader;
	bool FInput;
	WideString FInputCaption;
	WideString FInputValue;
	int FLeft;
	TColumnOptions FOptions;
	bool FParentFont;
	TColumnPlay* FPlay;
	int FPosition;
	int FSilentWidth;
	TSlideBounds* FSlideBounds;
	bool FSorted;
	TSortKind FSortKind;
	TSortType FSortType;
	double FTempFooterValue;
	Sharedcommon::TVerticalAlignment FVerticalAlignment;
	bool FVisible;
	int FVisibleIndex;
	int FWidth;
	TWrapKind FWrapKind;
	Types::TRect __fastcall GetClientRect();
	bool __fastcall GetFocused(void);
	Classes::TComponent* __fastcall GetGridComponent(void);
	bool __fastcall GetHover(void);
	int __fastcall GetIndex(void);
	TColumnLocation __fastcall GetLocation(void);
	bool __fastcall GetSelected(void);
	void __fastcall SetAlignment(const Classes::TAlignment Value);
	void __fastcall SetColor(const Graphics::TColor Value);
	void __fastcall SetCursor(const Controls::TCursor Value);
	void __fastcall SetDefaultValue(const WideString Value);
	void __fastcall SetDefaultWidth(const int Value);
	void __fastcall SetDrawingOptions(const TDrawingOptions Value);
	void __fastcall SetFont(const Graphics::TFont* Value);
	void __fastcall SetFooter(const TColumnFooter* Value);
	void __fastcall SetHeader(const TColumnHeader* Value);
	void __fastcall SetIndex(const int Value);
	void __fastcall SetInputCaption(const WideString Value);
	void __fastcall SetInputValue(const WideString Value);
	void __fastcall SetOptions(const TColumnOptions Value);
	void __fastcall SetParentFont(const bool Value);
	void __fastcall SetPosition(const int Value);
	void __fastcall SetSilentWidth(const int Value);
	void __fastcall SetSlideBounds(const TSlideBounds* Value);
	void __fastcall SetSorted(const bool Value);
	void __fastcall SetSortKind(const TSortKind Value);
	void __fastcall SetVerticalAlignment(const Sharedcommon::TVerticalAlignment Value);
	void __fastcall SetVisible(const bool Value);
	void __fastcall SetWidth(const int Value);
	void __fastcall SetWrapKind(const TWrapKind Value);
	
protected:
	virtual TMetaClass* __fastcall GetCellEditorClass(void);
	virtual TMetaClass* __fastcall GetColumnDisplayClass(void);
	virtual TMetaClass* __fastcall GetColumnPlayClass(void);
	virtual TColumnStyle __fastcall GetColumnStyle(void);
	virtual bool __fastcall GetIsEditable(void);
	void __fastcall DoColumnPartChange(System::TObject* Sender);
	void __fastcall DoFontChange(System::TObject* Sender);
	void __fastcall NotifyColumnChange(TColumnChangeKind ChangeKind);
	virtual void __fastcall ReadState(Classes::TReader* Reader);
	virtual void __fastcall SetColumnType(TColumnType ColumnType);
	void __fastcall SetSortType(const TSortType Value);
	void __fastcall TryUpdateColumns(bool UpdatePositions = false);
	__property int SilentWidth = {read=FSilentWidth, write=SetSilentWidth, nodefault};
	
public:
	__fastcall virtual TCustomColumn(Classes::TComponent* AOwner);
	__fastcall virtual ~TCustomColumn(void);
	int __fastcall GetAbsoluteLeft(void);
	virtual WideString __fastcall GetDisplayText(WideString Value);
	Types::TRect __fastcall GetMemberRect(TColumnMemberKind ColumnMemberKind);
	bool __fastcall IsAlone(void);
	virtual bool __fastcall IsKeyValid(char Key);
	virtual void __fastcall Assign(Classes::TPersistent* Source);
	virtual void __fastcall BeginEditing(void);
	void __fastcall Refresh(Gridcommon::TGridArea GridArea = (Gridcommon::TGridArea)(0x0));
	__property Types::TRect ClientRect = {read=GetClientRect};
	__property TColumns* Columns = {read=FColumns};
	__property TColumnStyle ColumnStyle = {read=GetColumnStyle, nodefault};
	__property TColumnType ColumnType = {read=FColumnType, nodefault};
	__property TColumnDisplay* Display = {read=FDisplay};
	__property Celleditors::TCellEditor* Editor = {read=FEditor};
	__property bool Focused = {read=GetFocused, nodefault};
	__property Classes::TComponent* GridComponent = {read=GetGridComponent};
	__property bool Hover = {read=GetHover, nodefault};
	__property int Index = {read=GetIndex, write=SetIndex, nodefault};
	__property bool Input = {read=FInput, write=FInput, nodefault};
	__property WideString InputValue = {read=FInputValue, write=SetInputValue};
	__property bool IsEditable = {read=GetIsEditable, nodefault};
	__property int Left = {read=FLeft, nodefault};
	__property TColumnLocation Location = {read=GetLocation, nodefault};
	__property TColumnPlay* Play = {read=FPlay};
	__property bool Selected = {read=GetSelected, nodefault};
	__property int VisibleIndex = {read=FVisibleIndex, nodefault};
	
__published:
	__property Classes::TAlignment Alignment = {read=FAlignment, write=SetAlignment, nodefault};
	__property Graphics::TColor Color = {read=FColor, write=SetColor, nodefault};
	__property Controls::TCursor Cursor = {read=FCursor, write=SetCursor, nodefault};
	__property WideString DefaultValue = {read=FDefaultValue, write=SetDefaultValue};
	__property int DefaultWidth = {read=FDefaultWidth, write=SetDefaultWidth, nodefault};
	__property TDrawingOptions DrawingOptions = {read=FDrawingOptions, write=SetDrawingOptions, nodefault};
	__property Graphics::TFont* Font = {read=FFont, write=SetFont};
	__property TColumnFooter* Footer = {read=FFooter, write=SetFooter};
	__property TColumnHeader* Header = {read=FHeader, write=SetHeader};
	__property WideString InputCaption = {read=FInputCaption, write=SetInputCaption};
	__property TColumnOptions Options = {read=FOptions, write=SetOptions, nodefault};
	__property bool ParentFont = {read=FParentFont, write=SetParentFont, nodefault};
	__property int Position = {read=FPosition, write=SetPosition, nodefault};
	__property TSlideBounds* SlideBounds = {read=FSlideBounds, write=SetSlideBounds};
	__property bool Sorted = {read=FSorted, write=SetSorted, nodefault};
	__property TSortKind SortKind = {read=FSortKind, write=SetSortKind, nodefault};
	__property TSortType SortType = {read=FSortType, write=SetSortType, nodefault};
	__property Sharedcommon::TVerticalAlignment VerticalAlignment = {read=FVerticalAlignment, write=SetVerticalAlignment, nodefault};
	__property bool Visible = {read=FVisible, write=SetVisible, nodefault};
	__property int Width = {read=FWidth, write=SetWidth, nodefault};
	__property TWrapKind WrapKind = {read=FWrapKind, write=SetWrapKind, nodefault};
};



typedef TMetaClass*TColumnPartClass;

typedef TMetaClass*TColumnsClass;

#pragma option push -b-
enum TDisplayDataKind { dkBoolean, dkDateTime, dkFloat, dkInteger, dkString };
#pragma option pop

//-- var, const, procedure ---------------------------------------------------
static const Word sizMaxColumns = 0x400;

}	/* namespace Columns */
using namespace Columns;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// Columns
