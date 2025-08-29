// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'PropertyItems.pas' rev: 6.00

#ifndef PropertyItemsHPP
#define PropertyItemsHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Forms.hpp>	// Pascal unit
#include <CellEditors.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <TypInfo.hpp>	// Pascal unit
#include <Dialogs.hpp>	// Pascal unit
#include <ImgList.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Types.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Propertyitems
{
//-- type declarations -------------------------------------------------------
#pragma option push -b-
enum TPropertiesStyle { psDefault, psOffice2003, psWhidbey };
#pragma option pop

#pragma option push -b-
enum TPropertyItemPart { ipAll, ipButton, ipCaption, ipMargin, ipPlus, ipPreview, ipSplitter, ipSuffix, ipText, ipValue };
#pragma option pop

#pragma option push -b-
enum TItemKind { ikAlignment, ikCheckBox, ikColorItem, ikDate, ikExecute, ikFontName, ikFontStyle, ikImage, ikComboBox, ikTextual, ikSpin, ikVerticalAlignment };
#pragma option pop

#pragma option push -b-
enum TSubItemDataKind { sidCount, sidItem, sidSelected };
#pragma option pop

#pragma option push -b-
enum PropertyItems__1 { isBtnDown1, isBtnDown2, isEditing, isHover, isSelected, isSuffixOpen, VCLRead };
#pragma option pop

typedef Set<PropertyItems__1, isBtnDown1, VCLRead>  TItemState;

#pragma option push -b-
enum TChangeKind { ckCaption, ckCollapse, ckDestroy, ckDisable, ckExpand, ckUndefined, ckValueRepaint, ckValueChanged, ckSilentValue, ckSuffixChanged, ckValueMember, ckToolButtonClick, ckToolButtonRedraw, ckRefresh, ckVisible };
#pragma option pop

#pragma option push -b-
enum PropertyItems__2 { iaTextBox, iaToolbar, iaButton };
#pragma option pop

typedef Set<PropertyItems__2, iaTextBox, iaButton>  TItemAttributes;

typedef TMetaClass*TItemDisplayClass;

typedef TMetaClass*TPropertyItemClass;

#pragma option push -b-
enum TSuffixStyle { ssDropDown, ssDropDownList };
#pragma option pop

class DELPHICLASS TCustomPropertyItem;
class DELPHICLASS TItemDisplay;
class PASCALIMPLEMENTATION TItemDisplay : public System::TObject 
{
	typedef System::TObject inherited;
	
private:
	Classes::TBiDiMode FBiDiMode;
	Graphics::TBitmap* FBufferBitmap;
	Graphics::TCanvas* FCanvas;
	Graphics::TColor FCategoriesColor;
	#pragma pack(push, 1)
	Types::TRect FClientRect;
	#pragma pack(pop)
	
	Graphics::TColor FGridCilor;
	Controls::TImageList* FImages;
	TCustomPropertyItem* FItem;
	TPropertyItemPart FItemPart;
	Graphics::TColor FMarginColor;
	bool FSelected;
	Graphics::TColor FSelectionColor;
	TPropertiesStyle FStyle;
	bool FUseThemes;
	Graphics::TCanvas* __fastcall GetCanvas(void);
	
protected:
	virtual void __fastcall PaintBackground(void);
	virtual void __fastcall PaintPreview(const Types::TRect &PreviewRect);
	
public:
	__fastcall virtual TItemDisplay(TCustomPropertyItem* AItem);
	__fastcall virtual ~TItemDisplay(void);
	void __fastcall BeginUpdate(void);
	void __fastcall EndUpdate(void);
	virtual void __fastcall KeyDown(Word &Key, Classes::TShiftState Shift);
	virtual void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall MouseLeave(void);
	virtual void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall MouseUp(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall PaintCaption(void);
	virtual void __fastcall PaintExpandButton(void);
	virtual void __fastcall PaintSuffix(void);
	virtual void __fastcall PaintValue(void);
	void __fastcall SetDisplayAttributes(Graphics::TColor ASelectionColor, Graphics::TColor ACategoriesColor, Graphics::TColor AMarginColor, Graphics::TColor AGridColor, bool UseThemes);
	__property Classes::TBiDiMode BiDiMode = {read=FBiDiMode, write=FBiDiMode, nodefault};
	__property Graphics::TCanvas* Canvas = {read=GetCanvas, write=FCanvas};
	__property Types::TRect ClientRect = {read=FClientRect, write=FClientRect};
	__property Controls::TImageList* Images = {read=FImages, write=FImages};
	__property TCustomPropertyItem* Item = {read=FItem, write=FItem};
	__property TPropertyItemPart ItemPart = {read=FItemPart, write=FItemPart, nodefault};
	__property bool Selected = {read=FSelected, write=FSelected, nodefault};
	__property TPropertiesStyle Style = {read=FStyle, write=FStyle, nodefault};
	__property bool UseThemes = {read=FUseThemes, nodefault};
};


class DELPHICLASS TPropertyItems;
typedef void __fastcall (__closure *TItemChangeEvent)(System::TObject* Sender, TCustomPropertyItem* AItem, TChangeKind ChangeKind, int Parameter);

class PASCALIMPLEMENTATION TPropertyItems : public Classes::TComponent 
{
	typedef Classes::TComponent inherited;
	
public:
	TCustomPropertyItem* operator[](int Index) { return Item[Index]; }
	
private:
	Classes::TList* FItemsList;
	Classes::TComponent* FOwner;
	Classes::TNotifyEvent FOnChange;
	TItemChangeEvent FOnItemChange;
	int __fastcall GetCount(void);
	TCustomPropertyItem* __fastcall GetItem(int Index);
	TCustomPropertyItem* __fastcall GetItemByName(AnsiString ItemName);
	void __fastcall SetItem(int Index, const TCustomPropertyItem* Value);
	
protected:
	DYNAMIC void __fastcall DoChange(void);
	DYNAMIC void __fastcall DoItemChange(System::TObject* Sender, TCustomPropertyItem* AItem, TChangeKind ChangeKind, int Parameter);
	
public:
	__fastcall virtual TPropertyItems(Classes::TComponent* AOwner);
	__fastcall virtual ~TPropertyItems(void);
	TCustomPropertyItem* __fastcall Add(TMetaClass* PropertyItemClass, WideString ACaption = L"", WideString AValue = L"");
	void __fastcall AddItem(TCustomPropertyItem* AItem);
	void __fastcall Clear(void);
	void __fastcall Delete(int Index);
	void __fastcall MoveItem(int FromPos, int ToPos);
	void __fastcall MoveItemTo(TCustomPropertyItem* Item, TCustomPropertyItem* ParentItem)/* overload */;
	void __fastcall MoveItemTo(TCustomPropertyItem* Item, TPropertyItems* Items)/* overload */;
	__property int Count = {read=GetCount, nodefault};
	__property TCustomPropertyItem* Item[int Index] = {read=GetItem, write=SetItem/*, default*/};
	__property TCustomPropertyItem* ItemByName[AnsiString ItemName] = {read=GetItemByName};
	__property Classes::TNotifyEvent OnChange = {read=FOnChange, write=FOnChange};
	__property TItemChangeEvent OnItemChange = {read=FOnItemChange, write=FOnItemChange};
};


class PASCALIMPLEMENTATION TCustomPropertyItem : public Classes::TComponent 
{
	typedef Classes::TComponent inherited;
	
private:
	WideString FCaption;
	Graphics::TColor FColor;
	TItemDisplay* FDisplay;
	Celleditors::TCellEditor* FEditor;
	WideString FEmptyValue;
	bool FEnabled;
	bool FExpanded;
	bool FExpandLock;
	WideString FFieldName;
	Graphics::TFont* FFont;
	Classes::THelpContext FHelpContext;
	Imglist::TImageIndex FImageIndex;
	TPropertyItems* FItems;
	TItemState FItemState;
	AnsiString FMapProperty;
	WideString FMapXML;
	System::TObject* FObjectReference;
	int FParentIndex;
	TPropertyItems* FParentItems;
	bool FReadOnly;
	bool FShowPreview;
	bool FShowSuffix;
	Celleditors::TComboBoxEditor* FSuffixCombo;
	Classes::TStrings* FSuffixes;
	TSuffixStyle FSuffixStyle;
	WideString FSuffixValue;
	WideString FTagString;
	Graphics::TFont* FValueFont;
	int FVertDelta;
	bool FVisible;
	int __fastcall GetAbsoluteIndex(void);
	WideString __fastcall GetFullText();
	int __fastcall GetIndent(void);
	int __fastcall GetIndex(void);
	TCustomPropertyItem* __fastcall GetItemByName(AnsiString ItemName);
	int __fastcall GetItemCount(void);
	int __fastcall GetLevel(void);
	TCustomPropertyItem* __fastcall GetNextItem(void);
	TCustomPropertyItem* __fastcall GetParentItem(void);
	TCustomPropertyItem* __fastcall GetPrevItem(void);
	int __fastcall GetTop(void);
	void __fastcall SetCaption(const WideString Value);
	void __fastcall SetColor(const Graphics::TColor Value);
	void __fastcall SetEmptyValue(const WideString Value);
	void __fastcall SetEnabled(const bool Value);
	void __fastcall SetExpanded(const bool Value);
	void __fastcall SetExpandLock(const bool Value);
	void __fastcall SetFieldName(const WideString Value);
	void __fastcall SetFont(const Graphics::TFont* Value);
	void __fastcall SetHelpContext(const Classes::THelpContext Value);
	void __fastcall SetImageIndex(const Imglist::TImageIndex Value);
	void __fastcall SetIndex(const int Value);
	void __fastcall SetItems(const TPropertyItems* Value);
	void __fastcall SetItemState(const TItemState Value);
	void __fastcall SetMapProperty(const AnsiString Value);
	void __fastcall SetMapXML(const WideString Value);
	void __fastcall SetObjectReference(const System::TObject* Value);
	void __fastcall SetReadOnly(const bool Value);
	void __fastcall SetShowPreview(const bool Value);
	void __fastcall SetShowSuffix(const bool Value);
	void __fastcall SetSuffixes(const Classes::TStrings* Value);
	void __fastcall SetSuffixStyle(const TSuffixStyle Value);
	void __fastcall SetSuffixValue(const WideString Value);
	void __fastcall SetTagString(const WideString Value);
	void __fastcall SetValueFont(const Graphics::TFont* Value);
	void __fastcall SetVisible(const bool Value);
	
protected:
	virtual bool __fastcall GetAsBoolean(void);
	virtual double __fastcall GetAsFloat(void);
	virtual int __fastcall GetAsInteger(void);
	virtual WideString __fastcall GetAsString();
	virtual TMetaClass* __fastcall GetItemDisplayClass(void);
	virtual TMetaClass* __fastcall GetItemEditorClass(void);
	virtual WideString __fastcall GetValue();
	virtual bool __fastcall PreviewAvailable(void);
	void __fastcall Change(TChangeKind Kind, int Parameter = 0xffffffff);
	virtual void __fastcall DefineProperties(Classes::TFiler* Filer);
	void __fastcall DoFontChange(System::TObject* Sender);
	void __fastcall MapVCLProperty(void);
	void __fastcall ReadParentIndex(Classes::TReader* Reader);
	virtual void __fastcall ReadState(Classes::TReader* Reader);
	void __fastcall ResolveProperty(System::TObject* &AObject, AnsiString &APropertyName);
	virtual void __fastcall SetAsBoolean(const bool Value);
	virtual void __fastcall SetAsFloat(const double Value);
	virtual void __fastcall SetAsInteger(const int Value);
	virtual void __fastcall SetAsString(const WideString Value);
	virtual void __fastcall SetValue(const WideString Value);
	void __fastcall UpdateVCLProperty(void);
	void __fastcall WriteParentIndex(Classes::TWriter* Writer);
	
public:
	__fastcall virtual TCustomPropertyItem(Classes::TComponent* AOwner);
	__fastcall virtual ~TCustomPropertyItem(void);
	TCustomPropertyItem* __fastcall Add(TMetaClass* PropertyItemClass, WideString ACaption = L"", WideString AValue = L"");
	Controls::TCustomControl* __fastcall GetParentControl(void);
	Types::TRect __fastcall GetPartRect(TPropertyItemPart ItemPart);
	bool __fastcall IsDisplayed(void);
	virtual bool __fastcall IsEditable(void);
	virtual void __fastcall Assign(Classes::TPersistent* Source);
	virtual void __fastcall BeginEditing(void);
	virtual void __fastcall BeginSuffixEditing(void);
	void __fastcall Delete(void);
	virtual void __fastcall EndEditing(void);
	virtual void __fastcall HideSuffix(void);
	void __fastcall Resync(void);
	__property bool AsBoolean = {read=GetAsBoolean, write=SetAsBoolean, nodefault};
	__property double AsFloat = {read=GetAsFloat, write=SetAsFloat};
	__property int AsInteger = {read=GetAsInteger, write=SetAsInteger, nodefault};
	__property WideString AsString = {read=GetAsString, write=SetAsString};
	__property TItemDisplay* Display = {read=FDisplay};
	__property Celleditors::TCellEditor* Editor = {read=FEditor};
	__property WideString FieldName = {read=FFieldName, write=SetFieldName};
	__property int Indent = {read=GetIndent, nodefault};
	__property int Index = {read=GetIndex, write=SetIndex, nodefault};
	__property TCustomPropertyItem* ItemByName[AnsiString ItemName] = {read=GetItemByName};
	__property int ItemCount = {read=GetItemCount, nodefault};
	__property TPropertyItems* Items = {read=FItems, write=SetItems};
	__property TItemState ItemState = {read=FItemState, write=SetItemState, nodefault};
	__property TCustomPropertyItem* NextItem = {read=GetNextItem};
	__property System::TObject* ObjectReference = {read=FObjectReference, write=SetObjectReference};
	__property TCustomPropertyItem* ParentItem = {read=GetParentItem};
	__property TPropertyItems* ParentItems = {read=FParentItems};
	__property TCustomPropertyItem* PrevItem = {read=GetPrevItem};
	__property Celleditors::TComboBoxEditor* SuffixCombo = {read=FSuffixCombo};
	__property int Top = {read=GetTop, nodefault};
	
__published:
	__property int AbsoluteIndex = {read=GetAbsoluteIndex, nodefault};
	__property WideString Caption = {read=FCaption, write=SetCaption};
	__property Graphics::TColor Color = {read=FColor, write=SetColor, nodefault};
	__property WideString EmptyValue = {read=FEmptyValue, write=SetEmptyValue};
	__property bool Enabled = {read=FEnabled, write=SetEnabled, default=1};
	__property bool Expanded = {read=FExpanded, write=SetExpanded, default=1};
	__property bool ExpandLock = {read=FExpandLock, write=SetExpandLock, nodefault};
	__property Graphics::TFont* Font = {read=FFont, write=SetFont};
	__property WideString FullText = {read=GetFullText};
	__property Classes::THelpContext HelpContext = {read=FHelpContext, write=SetHelpContext, nodefault};
	__property Imglist::TImageIndex ImageIndex = {read=FImageIndex, write=SetImageIndex, nodefault};
	__property int Level = {read=GetLevel, nodefault};
	__property AnsiString MapProperty = {read=FMapProperty, write=SetMapProperty};
	__property WideString MapXML = {read=FMapXML, write=SetMapXML};
	__property bool ReadOnly = {read=FReadOnly, write=SetReadOnly, default=0};
	__property bool ShowPreview = {read=FShowPreview, write=SetShowPreview, nodefault};
	__property bool ShowSuffix = {read=FShowSuffix, write=SetShowSuffix, nodefault};
	__property Classes::TStrings* Suffixes = {read=FSuffixes, write=SetSuffixes};
	__property TSuffixStyle SuffixStyle = {read=FSuffixStyle, write=SetSuffixStyle, nodefault};
	__property WideString SuffixValue = {read=FSuffixValue, write=SetSuffixValue};
	__property WideString TagString = {read=FTagString, write=SetTagString};
	__property WideString Value = {read=GetValue, write=SetValue};
	__property Graphics::TFont* ValueFont = {read=FValueFont, write=SetValueFont};
	__property bool Visible = {read=FVisible, write=SetVisible, nodefault};
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Propertyitems */
using namespace Propertyitems;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// PropertyItems
