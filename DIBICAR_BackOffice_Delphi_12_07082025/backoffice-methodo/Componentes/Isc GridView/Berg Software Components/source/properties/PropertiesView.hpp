// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'PropertiesView.pas' rev: 6.00

#ifndef PropertiesViewHPP
#define PropertiesViewHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Menus.hpp>	// Pascal unit
#include <TypInfo.hpp>	// Pascal unit
#include <PropertiesCommon.hpp>	// Pascal unit
#include <PropertyItemDisplay.hpp>	// Pascal unit
#include <PropertyItems.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Forms.hpp>	// Pascal unit
#include <ScrollView.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <Messages.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Propertiesview
{
//-- type declarations -------------------------------------------------------
#pragma option push -b-
enum TItemArea { iaAll, iaCaption, iaButton, iaValue };
#pragma option pop

#pragma option push -b-
enum PropertiesView__1 { poGrid, poEnterSelectNext, poImages, poUniformSelect };
#pragma option pop

typedef Set<PropertiesView__1, poGrid, poUniformSelect>  TPropertyViewOptions;

#pragma option push -b-
enum PropertiesView__2 { pvsSplitterMove };
#pragma option pop

typedef Set<PropertiesView__2, pvsSplitterMove, pvsSplitterMove>  TPropertiesState;

typedef void __fastcall (__closure *TItemNotifyEvent)(System::TObject* Sender, Propertyitems::TCustomPropertyItem* Item);

typedef void __fastcall (__closure *TChangeEvent)(System::TObject* Sender, Propertyitems::TCustomPropertyItem* Item, WideString Value);

typedef void __fastcall (__closure *TCustomDrawItemEvent)(System::TObject* Sender, Propertyitems::TCustomPropertyItem* Item, const Types::TRect &ValueRect);

typedef void __fastcall (__closure *TCustomDrawPreviewEvent)(System::TObject* Sender, const Types::TRect &ARect);

typedef void __fastcall (__closure *TEditEvent)(System::TObject* Sender, Propertyitems::TCustomPropertyItem* Item, WideString Value, bool &Accept);

typedef void __fastcall (__closure *TToolbarClickEvent)(System::TObject* Sender, Propertyitems::TCustomPropertyItem* Item, int ButtonIndex);

class DELPHICLASS TCustomPropertiesView;
class PASCALIMPLEMENTATION TCustomPropertiesView : public Scrollview::TScrollView 
{
	typedef Scrollview::TScrollView inherited;
	
private:
	Classes::TComponent* FAssociate;
	Forms::TFormBorderStyle FBorderStyle;
	Propertyitems::TPropertyItems* FCategories;
	Graphics::TColor FCategoriesColor;
	Propertyitems::TCustomPropertyItem* FDownItem;
	Propertyitems::TCustomPropertyItem* FEditingItem;
	bool FEnableVisualStyles;
	Graphics::TColor FGridColor;
	Propertyitems::TCustomPropertyItem* FHoverItem;
	bool FIsMouseDown;
	Controls::TImageList* FImages;
	Graphics::TColor FMarginColor;
	int FOldWidth;
	int FOldHeight;
	TPropertyViewOptions FOptions;
	int FRowHeight;
	int FSelectedIndex;
	Propertyitems::TCustomPropertyItem* FSelectedItem;
	Graphics::TColor FSelectionColor;
	int FSplitterPosition;
	Propertyitems::TPropertiesStyle FStyle;
	Propertyitems::TCustomPropertyItem* FSuffixEditingItem;
	int FSuffixWidth;
	TPropertiesState FPropertiesState;
	TChangeEvent FOnChange;
	TCustomDrawItemEvent FOnCustomDrawItem;
	TCustomDrawPreviewEvent FOnCustomDrawPreview;
	TEditEvent FOnEdit;
	TItemNotifyEvent FOnExecute;
	TItemNotifyEvent FOnExpand;
	TItemNotifyEvent FOnSelectItem;
	TChangeEvent FOnSuffixEdit;
	TToolbarClickEvent FOnToolbarClick;
	Propertyitems::TCustomPropertyItem* __fastcall GetItemAtPos(const Types::TPoint &APoint);
	int __fastcall GetItemCount(void);
	Types::TRect __fastcall GetSplitterRect();
	int __fastcall GetVertScrollMax(void);
	void __fastcall SetAssociate(const Classes::TComponent* Value);
	void __fastcall SetBorderStyle(const Forms::TBorderStyle Value);
	void __fastcall SetCategories(const Propertyitems::TPropertyItems* Value);
	void __fastcall SetCategoriesColor(const Graphics::TColor Value);
	void __fastcall SetDownItem(const Propertyitems::TCustomPropertyItem* Value);
	void __fastcall SetEnableVisualStyles(const bool Value);
	void __fastcall SetGridColor(const Graphics::TColor Value);
	void __fastcall SetHoverItem(const Propertyitems::TCustomPropertyItem* Value);
	void __fastcall SetImages(const Controls::TImageList* Value);
	void __fastcall SetMarginColor(const Graphics::TColor Value);
	void __fastcall SetOptions(const TPropertyViewOptions Value);
	void __fastcall SetRowHeight(const int Value);
	void __fastcall SetSelectedIndex(const int Value);
	void __fastcall SetSelectedItem(const Propertyitems::TCustomPropertyItem* Value);
	void __fastcall SetSelectionColor(const Graphics::TColor Value);
	void __fastcall SetSplitterPosition(const int Value);
	void __fastcall SetStyle(const Propertyitems::TPropertiesStyle Value);
	void __fastcall SetSuffixWidth(const int Value);
	
protected:
	virtual bool __fastcall DrawItem(Propertyitems::TCustomPropertyItem* AItem);
	int __fastcall GetGridSpace(void);
	int __fastcall GetToolbarButtonWidth(void);
	Types::TRect __fastcall GetItemSuffixRect(Propertyitems::TCustomPropertyItem* Item);
	virtual int __fastcall GetVertOffset(int FromPos, int ToPos);
	DYNAMIC bool __fastcall DoMouseWheelDown(Classes::TShiftState Shift, const Types::TPoint &MousePos);
	DYNAMIC bool __fastcall DoMouseWheelUp(Classes::TShiftState Shift, const Types::TPoint &MousePos);
	void __fastcall ApplyTextBox(bool Cancel = true);
	virtual void __fastcall CreateParams(Controls::TCreateParams &Params);
	virtual void __fastcall CreateWnd(void);
	DYNAMIC void __fastcall DblClick(void);
	void __fastcall EditSuffix(Propertyitems::TCustomPropertyItem* Item);
	void __fastcall EndEditing(void);
	DYNAMIC void __fastcall KeyDown(Word &Key, Classes::TShiftState Shift);
	DYNAMIC void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseUp(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	void __fastcall DoItemChange(System::TObject* Sender, Propertyitems::TCustomPropertyItem* AItem, Propertyitems::TChangeKind ChangeKind, int Parameter);
	void __fastcall DoItemEditorButtonClick(System::TObject* Sender);
	void __fastcall DoItemEditorEdit(System::TObject* Sender);
	void __fastcall DoItemEditorKeyDown(System::TObject* Sender, Word &Key, Classes::TShiftState Shift);
	void __fastcall DoItemsChange(System::TObject* Sender);
	void __fastcall DoSuffixComboEdit(System::TObject* Sender);
	DYNAMIC void __fastcall DoChange(Propertyitems::TCustomPropertyItem* Item, WideString Value);
	DYNAMIC void __fastcall DoCustomDraw(Propertyitems::TCustomPropertyItem* Item, const Types::TRect &ValueRect);
	DYNAMIC void __fastcall DoEdit(Propertyitems::TCustomPropertyItem* Item, WideString Value, bool &Accept);
	DYNAMIC void __fastcall DoEnter(void);
	DYNAMIC void __fastcall DoExecute(Propertyitems::TCustomPropertyItem* Item);
	DYNAMIC void __fastcall DoExit(void);
	DYNAMIC void __fastcall DoExpand(Propertyitems::TCustomPropertyItem* Item);
	DYNAMIC void __fastcall DoSelectItem(Propertyitems::TCustomPropertyItem* Item);
	DYNAMIC void __fastcall DoSuffixEdit(Propertyitems::TCustomPropertyItem* Item, WideString Value);
	DYNAMIC void __fastcall DoToolbarClick(Propertyitems::TCustomPropertyItem* Item, int ButtonIndex);
	virtual void __fastcall Notification(Classes::TComponent* AComponent, Classes::TOperation Operation);
	virtual void __fastcall Paint(void);
	void __fastcall RefreshEditingItem(void);
	void __fastcall RefreshItem(Propertyitems::TCustomPropertyItem* Item, Propertyitems::TPropertyItemPart ItemPart = (Propertyitems::TPropertyItemPart)(0x0));
	void __fastcall RefreshToolbarButton(Propertyitems::TCustomPropertyItem* Item, int ButtonIndex);
	void __fastcall RefreshToolbarText(Propertyitems::TCustomPropertyItem* Item);
	virtual void __fastcall RegisterItemsIntoDesigner(void);
	virtual void __fastcall ValueChanged(Propertyitems::TCustomPropertyItem* Item, const WideString Value);
	HIDESBASE MESSAGE void __fastcall CMDesignHitTest(Messages::TWMMouse &Message);
	HIDESBASE MESSAGE void __fastcall CMFontChanged(Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall CMMouseLeave(Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall WMKillFocus(Messages::TWMSetFocus &Message);
	HIDESBASE MESSAGE void __fastcall WMSize(Messages::TWMSize &Message);
	HIDESBASE MESSAGE void __fastcall WMVScroll(Messages::TWMScroll &Message);
	DYNAMIC Classes::TComponent* __fastcall GetChildOwner(void);
	DYNAMIC void __fastcall GetChildren(Classes::TGetChildProc Proc, Classes::TComponent* Root);
	__property Propertyitems::TCustomPropertyItem* DownItem = {read=FDownItem, write=SetDownItem};
	__property Propertyitems::TCustomPropertyItem* HoverItem = {read=FHoverItem, write=SetHoverItem};
	
public:
	__fastcall virtual TCustomPropertiesView(Classes::TComponent* AOwner);
	__fastcall virtual ~TCustomPropertiesView(void);
	int __fastcall GetVisibleCount(void);
	Propertyitems::TCustomPropertyItem* __fastcall FindItem(const int AbsoluteIndex);
	Propertyitems::TCustomPropertyItem* __fastcall FindNextItem(Propertyitems::TCustomPropertyItem* Item);
	Propertyitems::TCustomPropertyItem* __fastcall FindPreviousItem(Propertyitems::TCustomPropertyItem* Item);
	void __fastcall DeleteItem(Propertyitems::TCustomPropertyItem* Item);
	void __fastcall EditItem(Propertyitems::TCustomPropertyItem* Item, bool Focus = false);
	void __fastcall LoadProperties(Propertyitems::TCustomPropertyItem* AParentItem);
	HIDESBASE void __fastcall SelectNext(void);
	__property Classes::TComponent* Associate = {read=FAssociate, write=SetAssociate};
	__property Forms::TBorderStyle BorderStyle = {read=FBorderStyle, write=SetBorderStyle, nodefault};
	__property Canvas ;
	__property Propertyitems::TPropertyItems* Categories = {read=FCategories, write=SetCategories};
	__property Graphics::TColor CategoriesColor = {read=FCategoriesColor, write=SetCategoriesColor, nodefault};
	__property Propertyitems::TCustomPropertyItem* EditingItem = {read=FEditingItem};
	__property bool EnableVisualStyles = {read=FEnableVisualStyles, write=SetEnableVisualStyles, nodefault};
	__property Font ;
	__property Graphics::TColor GridColor = {read=FGridColor, write=SetGridColor, nodefault};
	__property Controls::TImageList* Images = {read=FImages, write=SetImages};
	__property int ItemCount = {read=GetItemCount, nodefault};
	__property Graphics::TColor MarginColor = {read=FMarginColor, write=SetMarginColor, nodefault};
	__property TPropertyViewOptions Options = {read=FOptions, write=SetOptions, nodefault};
	__property TPropertiesState PropertiesState = {read=FPropertiesState, nodefault};
	__property int RowHeight = {read=FRowHeight, write=SetRowHeight, nodefault};
	__property int SelectedIndex = {read=FSelectedIndex, write=SetSelectedIndex, nodefault};
	__property Propertyitems::TCustomPropertyItem* SelectedItem = {read=FSelectedItem, write=SetSelectedItem};
	__property Graphics::TColor SelectionColor = {read=FSelectionColor, write=SetSelectionColor, nodefault};
	__property int SplitterPosition = {read=FSplitterPosition, write=SetSplitterPosition, nodefault};
	__property Propertyitems::TPropertiesStyle Style = {read=FStyle, write=SetStyle, nodefault};
	__property int SuffixWidth = {read=FSuffixWidth, write=SetSuffixWidth, nodefault};
	__property TChangeEvent OnChange = {read=FOnChange, write=FOnChange};
	__property TCustomDrawItemEvent OnCustomDrawItem = {read=FOnCustomDrawItem, write=FOnCustomDrawItem};
	__property TCustomDrawPreviewEvent OnCustomDrawPreview = {read=FOnCustomDrawPreview, write=FOnCustomDrawPreview};
	__property TEditEvent OnEdit = {read=FOnEdit, write=FOnEdit};
	__property TItemNotifyEvent OnExecute = {read=FOnExecute, write=FOnExecute};
	__property TItemNotifyEvent OnExpand = {read=FOnExpand, write=FOnExpand};
	__property TItemNotifyEvent OnSelectItem = {read=FOnSelectItem, write=FOnSelectItem};
	__property TChangeEvent OnSuffixEdit = {read=FOnSuffixEdit, write=FOnSuffixEdit};
	__property TToolbarClickEvent OnToolbarClick = {read=FOnToolbarClick, write=FOnToolbarClick};
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TCustomPropertiesView(HWND ParentWindow) : Scrollview::TScrollView(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TPropertiesView;
class PASCALIMPLEMENTATION TPropertiesView : public TCustomPropertiesView 
{
	typedef TCustomPropertiesView inherited;
	
__published:
	__property Align  = {default=0};
	__property Anchors  = {default=3};
	__property Associate ;
	__property BiDiMode ;
	__property BorderStyle ;
	__property Categories ;
	__property CategoriesColor ;
	__property Constraints ;
	__property Color  = {default=-2147483643};
	__property Ctl3D ;
	__property GridColor ;
	__property Enabled  = {default=1};
	__property EnableVisualStyles ;
	__property Font ;
	__property Hint ;
	__property Images ;
	__property MarginColor ;
	__property Options ;
	__property RowHeight ;
	__property ParentColor  = {default=1};
	__property ParentFont  = {default=1};
	__property PopupMenu ;
	__property ShowHint ;
	__property SelectionColor ;
	__property SplitterPosition ;
	__property Style ;
	__property SuffixWidth ;
	__property TabOrder  = {default=-1};
	__property TabStop  = {default=0};
	__property OnChange ;
	__property OnClick ;
	__property OnDblClick ;
	__property OnDragDrop ;
	__property OnDragOver ;
	__property OnEdit ;
	__property OnEndDrag ;
	__property OnEnter ;
	__property OnExecute ;
	__property OnExit ;
	__property OnExpand ;
	__property OnKeyDown ;
	__property OnKeyPress ;
	__property OnKeyUp ;
	__property OnMouseDown ;
	__property OnMouseMove ;
	__property OnMouseWheelDown ;
	__property OnMouseWheelUp ;
	__property OnMouseUp ;
	__property OnSelectItem ;
	__property OnStartDrag ;
	__property OnSuffixEdit ;
	__property OnToolbarClick ;
	__property OnVerticalScroll ;
public:
	#pragma option push -w-inl
	/* TCustomPropertiesView.Create */ inline __fastcall virtual TPropertiesView(Classes::TComponent* AOwner) : TCustomPropertiesView(AOwner) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TCustomPropertiesView.Destroy */ inline __fastcall virtual ~TPropertiesView(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TPropertiesView(HWND ParentWindow) : TCustomPropertiesView(ParentWindow) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Propertiesview */
using namespace Propertiesview;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// PropertiesView
