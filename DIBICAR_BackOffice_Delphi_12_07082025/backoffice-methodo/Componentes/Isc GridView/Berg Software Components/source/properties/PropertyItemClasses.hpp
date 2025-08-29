// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'PropertyItemClasses.pas' rev: 6.00

#ifndef PropertyItemClassesHPP
#define PropertyItemClassesHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <SharedCommon.hpp>	// Pascal unit
#include <Dialogs.hpp>	// Pascal unit
#include <CellEditors.hpp>	// Pascal unit
#include <ExtCtrls.hpp>	// Pascal unit
#include <PropertiesView.hpp>	// Pascal unit
#include <PropertyItems.hpp>	// Pascal unit
#include <Messages.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Types.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Propertyitemclasses
{
//-- type declarations -------------------------------------------------------
#pragma option push -b-
enum TButtonsAlignment { baLeftJustify, baRightJustify };
#pragma option pop

#pragma option push -b-
enum TComboBoxStyle { cbDropDown, cbDropDownList };
#pragma option pop

#pragma option push -b-
enum TColorKind { ckDelphi, ckWeb };
#pragma option pop

#pragma option push -b-
enum TCheckBoxTextKind { tkTrueFalse, tkYesNo, tkEnabledDisabled, tkCustom };
#pragma option pop

#pragma option push -b-
enum TCheckBoxStyle { bsButton, bsCheckMark };
#pragma option pop

class DELPHICLASS TCustomTextualItem;
class PASCALIMPLEMENTATION TCustomTextualItem : public Propertyitems::TCustomPropertyItem 
{
	typedef Propertyitems::TCustomPropertyItem inherited;
	
protected:
	virtual TMetaClass* __fastcall GetItemEditorClass(void);
	virtual bool __fastcall PreviewAvailable(void);
	
public:
	virtual bool __fastcall IsEditable(void);
	virtual void __fastcall BeginEditing(void);
public:
	#pragma option push -w-inl
	/* TCustomPropertyItem.Create */ inline __fastcall virtual TCustomTextualItem(Classes::TComponent* AOwner) : Propertyitems::TCustomPropertyItem(AOwner) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TCustomPropertyItem.Destroy */ inline __fastcall virtual ~TCustomTextualItem(void) { }
	#pragma option pop
	
};


class DELPHICLASS TTextualItem;
class PASCALIMPLEMENTATION TTextualItem : public TCustomTextualItem 
{
	typedef TCustomTextualItem inherited;
	
private:
	WideString FValue;
	
protected:
	virtual double __fastcall GetAsFloat(void);
	virtual int __fastcall GetAsInteger(void);
	virtual WideString __fastcall GetAsString();
	virtual TMetaClass* __fastcall GetItemDisplayClass(void);
	virtual void __fastcall SetAsFloat(const double Value);
	virtual void __fastcall SetAsInteger(const int Value);
	virtual void __fastcall SetAsString(const WideString Value);
	
public:
	__fastcall virtual TTextualItem(Classes::TComponent* AOwner);
public:
	#pragma option push -w-inl
	/* TCustomPropertyItem.Destroy */ inline __fastcall virtual ~TTextualItem(void) { }
	#pragma option pop
	
};


class DELPHICLASS TToolbarItemButton;
class DELPHICLASS TToolbarItemButtons;
class DELPHICLASS TToolbarItem;
class PASCALIMPLEMENTATION TToolbarItem : public Propertyitems::TCustomPropertyItem 
{
	typedef Propertyitems::TCustomPropertyItem inherited;
	
private:
	bool FAllowAllUp;
	TToolbarItemButtons* FButtons;
	bool FGrouped;
	bool FShowText;
	TButtonsAlignment FAlignment;
	int FButtonWidth;
	bool FDrawBackground;
	AnsiString FHint;
	int __fastcall GetCount(void);
	bool __fastcall GetChecked(int Index);
	void __fastcall SetShowText(const bool Value);
	void __fastcall SetButtons(const TToolbarItemButtons* Value);
	void __fastcall SetAlignment(const TButtonsAlignment Value);
	void __fastcall SetButtonWidth(const int Value);
	void __fastcall SetDrawBackground(const bool Value);
	void __fastcall SetHint(const AnsiString Value);
	
protected:
	virtual WideString __fastcall GetAsString();
	virtual TMetaClass* __fastcall GetItemDisplayClass(void);
	virtual void __fastcall CreateButtons(void);
	virtual void __fastcall SetAsString(const WideString Value);
	virtual void __fastcall SetChecked(int Index, const bool Value);
	
public:
	__fastcall virtual TToolbarItem(Classes::TComponent* AOwner);
	__fastcall virtual ~TToolbarItem(void);
	TToolbarItemButton* __fastcall AddButton(WideString Text, bool AutoCheck = true);
	void __fastcall ButtonClick(int Index);
	void __fastcall RefreshButton(int Index);
	__property bool Checked[int Index] = {read=GetChecked, write=SetChecked};
	__property int Count = {read=GetCount, nodefault};
	
__published:
	__property TButtonsAlignment Alignment = {read=FAlignment, write=SetAlignment, nodefault};
	__property bool AllowAllUp = {read=FAllowAllUp, write=FAllowAllUp, nodefault};
	__property TToolbarItemButtons* Buttons = {read=FButtons, write=SetButtons};
	__property int ButtonWidth = {read=FButtonWidth, write=SetButtonWidth, nodefault};
	__property bool Grouped = {read=FGrouped, write=FGrouped, nodefault};
	__property bool DrawBackground = {read=FDrawBackground, write=SetDrawBackground, nodefault};
	__property bool ShowText = {read=FShowText, write=SetShowText, nodefault};
};


class PASCALIMPLEMENTATION TToolbarItemButtons : public Classes::TCollection 
{
	typedef Classes::TCollection inherited;
	
public:
	TToolbarItemButton* operator[](int Index) { return Items[Index]; }
	
private:
	int FCheckedCount;
	TToolbarItem* FOwner;
	HIDESBASE TToolbarItemButton* __fastcall GetItem(int Index);
	HIDESBASE void __fastcall SetItem(int Index, const TToolbarItemButton* Value);
	void __fastcall CheckButton(TToolbarItemButton* Button, bool Value);
	
protected:
	DYNAMIC Classes::TPersistent* __fastcall GetOwner(void);
	
public:
	__fastcall TToolbarItemButtons(TToolbarItem* AOwner);
	HIDESBASE TToolbarItemButton* __fastcall Add(void);
	__property TToolbarItemButton* Items[int Index] = {read=GetItem, write=SetItem/*, default*/};
public:
	#pragma option push -w-inl
	/* TCollection.Destroy */ inline __fastcall virtual ~TToolbarItemButtons(void) { }
	#pragma option pop
	
};


class PASCALIMPLEMENTATION TToolbarItemButton : public Classes::TCollectionItem 
{
	typedef Classes::TCollectionItem inherited;
	
private:
	bool FChecked;
	TToolbarItemButtons* FCollection;
	Graphics::TBitmap* FGlyph;
	WideString FText;
	bool FAutoCheck;
	bool FDivider;
	void __fastcall SetGlyph(const Graphics::TBitmap* Value);
	void __fastcall SetChecked(const bool Value);
	void __fastcall SetAutoCheck(const bool Value);
	void __fastcall SetDivider(const bool Value);
	
protected:
	void __fastcall DoGlyphChange(System::TObject* Sender);
	
public:
	__fastcall virtual TToolbarItemButton(Classes::TCollection* Collection);
	__fastcall virtual ~TToolbarItemButton(void);
	
__published:
	__property bool AutoCheck = {read=FAutoCheck, write=SetAutoCheck, nodefault};
	__property bool Checked = {read=FChecked, write=SetChecked, nodefault};
	__property bool Divider = {read=FDivider, write=SetDivider, nodefault};
	__property Graphics::TBitmap* Glyph = {read=FGlyph, write=SetGlyph};
	__property WideString Text = {read=FText, write=FText};
};


class DELPHICLASS TCheckBoxItem;
class PASCALIMPLEMENTATION TCheckBoxItem : public TToolbarItem 
{
	typedef TToolbarItem inherited;
	
private:
	TCheckBoxTextKind FTextKind;
	WideString FFalseText;
	WideString FTrueText;
	TCheckBoxStyle FStyle;
	bool FFlatStyle;
	void __fastcall SetTextKind(const TCheckBoxTextKind Value);
	void __fastcall SetFalseText(const WideString Value);
	void __fastcall SetTrueText(const WideString Value);
	void __fastcall SetStyle(const TCheckBoxStyle Value);
	void __fastcall SetFlatStyle(const bool Value);
	
protected:
	virtual bool __fastcall GetAsBoolean(void);
	virtual WideString __fastcall GetAsString();
	virtual TMetaClass* __fastcall GetItemDisplayClass(void);
	virtual void __fastcall SetAsBoolean(const bool Value);
	virtual void __fastcall SetAsString(const WideString Value);
	virtual void __fastcall SetChecked(int Index, const bool Value);
	virtual void __fastcall CreateButtons(void);
	
public:
	__fastcall virtual TCheckBoxItem(Classes::TComponent* AOwner);
	
__published:
	__property WideString FalseText = {read=FFalseText, write=SetFalseText};
	__property bool FlatStyle = {read=FFlatStyle, write=SetFlatStyle, nodefault};
	__property TCheckBoxStyle Style = {read=FStyle, write=SetStyle, nodefault};
	__property TCheckBoxTextKind TextKind = {read=FTextKind, write=SetTextKind, nodefault};
	__property WideString TrueText = {read=FTrueText, write=SetTrueText};
public:
	#pragma option push -w-inl
	/* TToolbarItem.Destroy */ inline __fastcall virtual ~TCheckBoxItem(void) { }
	#pragma option pop
	
};


class DELPHICLASS TExecuteItem;
class PASCALIMPLEMENTATION TExecuteItem : public TTextualItem 
{
	typedef TTextualItem inherited;
	
private:
	Graphics::TBitmap* FGlyph;
	Graphics::TColor FTransparentColor;
	Classes::TNotifyEvent FOnExecute;
	void __fastcall SetGlyph(const Graphics::TBitmap* Value);
	void __fastcall SetTransparentColor(const Graphics::TColor Value);
	void __fastcall DoExecute(void);
	
protected:
	virtual TMetaClass* __fastcall GetItemEditorClass(void);
	
public:
	__fastcall virtual TExecuteItem(Classes::TComponent* AOwner);
	__fastcall virtual ~TExecuteItem(void);
	virtual void __fastcall BeginEditing(void);
	DYNAMIC void __fastcall DoEditorButtonClick(System::TObject* Sender);
	__property Classes::TNotifyEvent OnExecute = {read=FOnExecute, write=FOnExecute};
	
__published:
	__property Graphics::TBitmap* Glyph = {read=FGlyph, write=SetGlyph};
	__property Graphics::TColor TransparentColor = {read=FTransparentColor, write=SetTransparentColor, nodefault};
};


class DELPHICLASS TImageItem;
class PASCALIMPLEMENTATION TImageItem : public TExecuteItem 
{
	typedef TExecuteItem inherited;
	
protected:
	virtual TMetaClass* __fastcall GetItemEditorClass(void);
public:
	#pragma option push -w-inl
	/* TExecuteItem.Create */ inline __fastcall virtual TImageItem(Classes::TComponent* AOwner) : TExecuteItem(AOwner) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TExecuteItem.Destroy */ inline __fastcall virtual ~TImageItem(void) { }
	#pragma option pop
	
};


class DELPHICLASS TMemoItem;
class PASCALIMPLEMENTATION TMemoItem : public TCustomTextualItem 
{
	typedef TCustomTextualItem inherited;
	
private:
	Classes::TStrings* FLines;
	bool FMultiLineSymbol;
	void __fastcall SetLines(const Classes::TStrings* Value);
	void __fastcall SetMultiLineSymbol(const bool Value);
	
protected:
	virtual double __fastcall GetAsFloat(void);
	virtual int __fastcall GetAsInteger(void);
	virtual WideString __fastcall GetAsString();
	virtual TMetaClass* __fastcall GetItemDisplayClass(void);
	virtual TMetaClass* __fastcall GetItemEditorClass(void);
	virtual void __fastcall SetAsFloat(const double Value);
	virtual void __fastcall SetAsInteger(const int Value);
	virtual void __fastcall SetAsString(const WideString Value);
	
public:
	__fastcall virtual TMemoItem(Classes::TComponent* AOwner);
	__fastcall virtual ~TMemoItem(void);
	
__published:
	__property Classes::TStrings* Lines = {read=FLines, write=SetLines};
	__property bool MultiLineSymbol = {read=FMultiLineSymbol, write=SetMultiLineSymbol, nodefault};
};


class DELPHICLASS TAlignmentItem;
class PASCALIMPLEMENTATION TAlignmentItem : public TToolbarItem 
{
	typedef TToolbarItem inherited;
	
protected:
	virtual void __fastcall CreateButtons(void);
	
public:
	__fastcall virtual TAlignmentItem(Classes::TComponent* AOwner);
public:
	#pragma option push -w-inl
	/* TToolbarItem.Destroy */ inline __fastcall virtual ~TAlignmentItem(void) { }
	#pragma option pop
	
};


class DELPHICLASS TVertAlignmentItem;
class PASCALIMPLEMENTATION TVertAlignmentItem : public TToolbarItem 
{
	typedef TToolbarItem inherited;
	
protected:
	virtual void __fastcall CreateButtons(void);
	
public:
	__fastcall virtual TVertAlignmentItem(Classes::TComponent* AOwner);
public:
	#pragma option push -w-inl
	/* TToolbarItem.Destroy */ inline __fastcall virtual ~TVertAlignmentItem(void) { }
	#pragma option pop
	
};


class DELPHICLASS TComboBoxItem;
class PASCALIMPLEMENTATION TComboBoxItem : public TTextualItem 
{
	typedef TTextualItem inherited;
	
private:
	Classes::TStrings* FLines;
	TComboBoxStyle FStyle;
	int FItemIndex;
	int FDropDownCount;
	void __fastcall SetLines(const Classes::TStrings* Value);
	void __fastcall SetStyle(const TComboBoxStyle Value);
	void __fastcall SetItemIndex(const int Value);
	void __fastcall SetDropDownCount(const int Value);
	
protected:
	virtual TMetaClass* __fastcall GetItemEditorClass(void);
	void __fastcall DoEditorPopupClose(System::TObject* Sender);
	virtual void __fastcall SetAsString(const WideString Value);
	
public:
	__fastcall virtual TComboBoxItem(Classes::TComponent* AOwner);
	__fastcall virtual ~TComboBoxItem(void);
	virtual void __fastcall BeginEditing(void);
	virtual void __fastcall EndEditing(void);
	
__published:
	__property int DropDownCount = {read=FDropDownCount, write=SetDropDownCount, nodefault};
	__property int ItemIndex = {read=FItemIndex, write=SetItemIndex, nodefault};
	__property Classes::TStrings* Lines = {read=FLines, write=SetLines};
	__property TComboBoxStyle Style = {read=FStyle, write=SetStyle, nodefault};
};


class DELPHICLASS TFontNameItem;
class PASCALIMPLEMENTATION TFontNameItem : public TComboBoxItem 
{
	typedef TComboBoxItem inherited;
	
protected:
	virtual TMetaClass* __fastcall GetItemDisplayClass(void);
	virtual TMetaClass* __fastcall GetItemEditorClass(void);
	
public:
	virtual void __fastcall BeginEditing(void);
public:
	#pragma option push -w-inl
	/* TComboBoxItem.Create */ inline __fastcall virtual TFontNameItem(Classes::TComponent* AOwner) : TComboBoxItem(AOwner) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TComboBoxItem.Destroy */ inline __fastcall virtual ~TFontNameItem(void) { }
	#pragma option pop
	
};


class DELPHICLASS TColorItem;
class PASCALIMPLEMENTATION TColorItem : public TTextualItem 
{
	typedef TTextualItem inherited;
	
private:
	TColorKind FColorKind;
	bool FUseColorNames;
	void __fastcall SetColorKind(const TColorKind Value);
	void __fastcall SetUseColorNames(const bool Value);
	
protected:
	virtual TMetaClass* __fastcall GetItemDisplayClass(void);
	virtual TMetaClass* __fastcall GetItemEditorClass(void);
	
public:
	__fastcall virtual TColorItem(Classes::TComponent* AOwner);
	virtual void __fastcall BeginEditing(void);
	
__published:
	__property TColorKind ColorKind = {read=FColorKind, write=SetColorKind, nodefault};
	__property bool UseColorNames = {read=FUseColorNames, write=SetUseColorNames, nodefault};
public:
	#pragma option push -w-inl
	/* TCustomPropertyItem.Destroy */ inline __fastcall virtual ~TColorItem(void) { }
	#pragma option pop
	
};


class DELPHICLASS TDateItem;
class PASCALIMPLEMENTATION TDateItem : public TTextualItem 
{
	typedef TTextualItem inherited;
	
protected:
	virtual TMetaClass* __fastcall GetItemEditorClass(void);
public:
	#pragma option push -w-inl
	/* TTextualItem.Create */ inline __fastcall virtual TDateItem(Classes::TComponent* AOwner) : TTextualItem(AOwner) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TCustomPropertyItem.Destroy */ inline __fastcall virtual ~TDateItem(void) { }
	#pragma option pop
	
};


class DELPHICLASS TSpinItem;
class PASCALIMPLEMENTATION TSpinItem : public TTextualItem 
{
	typedef TTextualItem inherited;
	
private:
	double FValue;
	double FMax;
	double FMin;
	double FIncrement;
	void __fastcall SetIncrement(const double Value);
	void __fastcall SetMax(const double Value);
	void __fastcall SetMin(const double Value);
	
protected:
	virtual double __fastcall GetAsFloat(void);
	virtual int __fastcall GetAsInteger(void);
	virtual WideString __fastcall GetAsString();
	virtual TMetaClass* __fastcall GetItemEditorClass(void);
	virtual void __fastcall SetAsFloat(const double Value);
	virtual void __fastcall SetAsInteger(const int Value);
	virtual void __fastcall SetAsString(const WideString Value);
	
public:
	__fastcall virtual TSpinItem(Classes::TComponent* AOwner);
	virtual void __fastcall BeginEditing(void);
	
__published:
	__property double Max = {read=FMax, write=SetMax};
	__property double Min = {read=FMin, write=SetMin};
	__property double Increment = {read=FIncrement, write=SetIncrement};
public:
	#pragma option push -w-inl
	/* TCustomPropertyItem.Destroy */ inline __fastcall virtual ~TSpinItem(void) { }
	#pragma option pop
	
};


class DELPHICLASS TTrackBarItem;
class PASCALIMPLEMENTATION TTrackBarItem : public Propertyitems::TCustomPropertyItem 
{
	typedef Propertyitems::TCustomPropertyItem inherited;
	
private:
	int FMargin;
	int FMin;
	int FPosition;
	int FMax;
	bool FShowText;
	WideString FTextAfter;
	void __fastcall SetMargin(const int Value);
	void __fastcall SetMax(const int Value);
	void __fastcall SetMin(const int Value);
	void __fastcall SetPosition(const int Value);
	void __fastcall SetShowText(const bool Value);
	void __fastcall SetTextAfter(const WideString Value);
	
protected:
	virtual double __fastcall GetAsFloat(void);
	virtual int __fastcall GetAsInteger(void);
	virtual WideString __fastcall GetAsString();
	virtual TMetaClass* __fastcall GetItemDisplayClass(void);
	virtual void __fastcall SetAsFloat(const double Value);
	virtual void __fastcall SetAsInteger(const int Value);
	virtual void __fastcall SetAsString(const WideString Value);
	
public:
	__fastcall virtual TTrackBarItem(Classes::TComponent* AOwner);
	
__published:
	__property int Margin = {read=FMargin, write=SetMargin, nodefault};
	__property int Max = {read=FMax, write=SetMax, nodefault};
	__property int Min = {read=FMin, write=SetMin, nodefault};
	__property int Position = {read=FPosition, write=SetPosition, nodefault};
	__property bool ShowText = {read=FShowText, write=SetShowText, nodefault};
	__property WideString TextAfter = {read=FTextAfter, write=SetTextAfter};
public:
	#pragma option push -w-inl
	/* TCustomPropertyItem.Destroy */ inline __fastcall virtual ~TTrackBarItem(void) { }
	#pragma option pop
	
};


class DELPHICLASS TFontStyleItem;
class PASCALIMPLEMENTATION TFontStyleItem : public TToolbarItem 
{
	typedef TToolbarItem inherited;
	
protected:
	virtual void __fastcall CreateButtons(void);
	
public:
	__fastcall virtual TFontStyleItem(Classes::TComponent* AOwner);
	WideString __fastcall FontStylesToString(const Graphics::TFontStyles Value);
	Graphics::TFontStyles __fastcall StringToFontStyles(const WideString Value);
public:
	#pragma option push -w-inl
	/* TToolbarItem.Destroy */ inline __fastcall virtual ~TFontStyleItem(void) { }
	#pragma option pop
	
};


class DELPHICLASS TRadioItem;
class PASCALIMPLEMENTATION TRadioItem : public Propertyitems::TCustomPropertyItem 
{
	typedef Propertyitems::TCustomPropertyItem inherited;
	
private:
	bool FChecked;
	bool FFlatStyle;
	void __fastcall SetChecked(const bool Value);
	void __fastcall SetFlatStyle(const bool Value);
	
protected:
	virtual bool __fastcall GetAsBoolean(void);
	virtual WideString __fastcall GetAsString();
	virtual TMetaClass* __fastcall GetItemDisplayClass(void);
	virtual void __fastcall SetAsBoolean(const bool Value);
	virtual void __fastcall SetAsString(const WideString Value);
	
public:
	__fastcall virtual TRadioItem(Classes::TComponent* AOwner);
	
__published:
	__property bool Checked = {read=FChecked, write=SetChecked, nodefault};
	__property bool FlatStyle = {read=FFlatStyle, write=SetFlatStyle, nodefault};
public:
	#pragma option push -w-inl
	/* TCustomPropertyItem.Destroy */ inline __fastcall virtual ~TRadioItem(void) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Propertyitemclasses */
using namespace Propertyitemclasses;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// PropertyItemClasses
