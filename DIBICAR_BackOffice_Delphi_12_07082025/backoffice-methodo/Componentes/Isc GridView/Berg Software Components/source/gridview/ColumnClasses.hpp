// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'ColumnClasses.pas' rev: 6.00

#ifndef ColumnClassesHPP
#define ColumnClassesHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <ImgList.hpp>	// Pascal unit
#include <DateUtils.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <CellEditors.hpp>	// Pascal unit
#include <Columns.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Columnclasses
{
//-- type declarations -------------------------------------------------------
class DELPHICLASS TCheckBoxColumn;
class PASCALIMPLEMENTATION TCheckBoxColumn : public Columns::TCustomColumn 
{
	typedef Columns::TCustomColumn inherited;
	
protected:
	virtual TMetaClass* __fastcall GetColumnDisplayClass(void);
	virtual TMetaClass* __fastcall GetColumnPlayClass(void);
	virtual Columns::TColumnStyle __fastcall GetColumnStyle(void);
	
public:
	__fastcall virtual TCheckBoxColumn(Classes::TComponent* AOwner);
	virtual void __fastcall Assign(Classes::TPersistent* Source);
public:
	#pragma option push -w-inl
	/* TCustomColumn.Destroy */ inline __fastcall virtual ~TCheckBoxColumn(void) { }
	#pragma option pop
	
};


class DELPHICLASS THtmlColumn;
class PASCALIMPLEMENTATION THtmlColumn : public Columns::TCustomColumn 
{
	typedef Columns::TCustomColumn inherited;
	
private:
	WideString FTagBefore;
	WideString FTagAfter;
	void __fastcall SetTagAfter(const WideString Value);
	void __fastcall SetTagBefore(const WideString Value);
	
protected:
	virtual TMetaClass* __fastcall GetCellEditorClass(void);
	virtual TMetaClass* __fastcall GetColumnDisplayClass(void);
	
public:
	__fastcall virtual THtmlColumn(Classes::TComponent* AOwner);
	__property WideString TagAfter = {read=FTagAfter, write=SetTagAfter};
	__property WideString TagBefore = {read=FTagBefore, write=SetTagBefore};
public:
	#pragma option push -w-inl
	/* TCustomColumn.Destroy */ inline __fastcall virtual ~THtmlColumn(void) { }
	#pragma option pop
	
};


class DELPHICLASS TImageColumn;
class PASCALIMPLEMENTATION TImageColumn : public Columns::TCustomColumn 
{
	typedef Columns::TCustomColumn inherited;
	
private:
	Controls::TImageList* FImages;
	bool FTransparent;
	void __fastcall SetImages(const Controls::TImageList* Value);
	void __fastcall SetTransparent(const bool Value);
	
protected:
	virtual TMetaClass* __fastcall GetColumnDisplayClass(void);
	
public:
	__fastcall virtual TImageColumn(Classes::TComponent* AOwner);
	virtual void __fastcall Assign(Classes::TPersistent* Source);
	
__published:
	__property Controls::TImageList* Images = {read=FImages, write=SetImages};
	__property bool Transparent = {read=FTransparent, write=SetTransparent, nodefault};
public:
	#pragma option push -w-inl
	/* TCustomColumn.Destroy */ inline __fastcall virtual ~TImageColumn(void) { }
	#pragma option pop
	
};


#pragma option push -b-
enum TProgressStyle { psSolid, psGradient, psCylinder };
#pragma option pop

class DELPHICLASS TProgressColumn;
class PASCALIMPLEMENTATION TProgressColumn : public Columns::TCustomColumn 
{
	typedef Columns::TCustomColumn inherited;
	
private:
	Graphics::TColor FBorderColor;
	bool FHideWhenEmpty;
	int FMargin;
	int FMax;
	Graphics::TColor FProgressColor;
	int FProgressHeight;
	TProgressStyle FProgressStyle;
	bool FShowText;
	bool FTransparent;
	void __fastcall SetBorderColor(const Graphics::TColor Value);
	void __fastcall SetHideWhenEmpty(const bool Value);
	void __fastcall SetMargin(const int Value);
	void __fastcall SetMax(const int Value);
	void __fastcall SetProgressColor(const Graphics::TColor Value);
	void __fastcall SetProgressHeight(const int Value);
	void __fastcall SetProgressStyle(const TProgressStyle Value);
	void __fastcall SetShowText(const bool Value);
	void __fastcall SetTransparent(const bool Value);
	
protected:
	virtual TMetaClass* __fastcall GetColumnDisplayClass(void);
	
public:
	__fastcall virtual TProgressColumn(Classes::TComponent* AOwner);
	virtual void __fastcall Assign(Classes::TPersistent* Source);
	
__published:
	__property Graphics::TColor BorderColor = {read=FBorderColor, write=SetBorderColor, nodefault};
	__property bool HideWhenEmpty = {read=FHideWhenEmpty, write=SetHideWhenEmpty, nodefault};
	__property int Margin = {read=FMargin, write=SetMargin, nodefault};
	__property int Max = {read=FMax, write=SetMax, nodefault};
	__property Graphics::TColor ProgressColor = {read=FProgressColor, write=SetProgressColor, nodefault};
	__property int ProgressHeight = {read=FProgressHeight, write=SetProgressHeight, nodefault};
	__property TProgressStyle ProgressStyle = {read=FProgressStyle, write=SetProgressStyle, nodefault};
	__property bool ShowText = {read=FShowText, write=SetShowText, nodefault};
	__property bool Transparent = {read=FTransparent, write=SetTransparent, nodefault};
public:
	#pragma option push -w-inl
	/* TCustomColumn.Destroy */ inline __fastcall virtual ~TProgressColumn(void) { }
	#pragma option pop
	
};


class DELPHICLASS TRateColumn;
class PASCALIMPLEMENTATION TRateColumn : public Columns::TCustomColumn 
{
	typedef Columns::TCustomColumn inherited;
	
private:
	Graphics::TBitmap* FEmptyGlyph;
	Graphics::TBitmap* FGlyph;
	int FMax;
	bool FTransparent;
	bool FHideWhenEmpty;
	void __fastcall SetEmptyGlyph(const Graphics::TBitmap* Value);
	void __fastcall SetGlyph(const Graphics::TBitmap* Value);
	void __fastcall SetMax(const int Value);
	void __fastcall SetTransparent(const bool Value);
	void __fastcall SetHideWhenEmpty(const bool Value);
	
protected:
	virtual TMetaClass* __fastcall GetColumnDisplayClass(void);
	void __fastcall DoGlyphChanged(System::TObject* Sender);
	
public:
	__fastcall virtual TRateColumn(Classes::TComponent* AOwner);
	__fastcall virtual ~TRateColumn(void);
	virtual void __fastcall Assign(Classes::TPersistent* Source);
	
__published:
	__property Graphics::TBitmap* EmptyGlyph = {read=FEmptyGlyph, write=SetEmptyGlyph};
	__property Graphics::TBitmap* Glyph = {read=FGlyph, write=SetGlyph};
	__property bool HideWhenEmpty = {read=FHideWhenEmpty, write=SetHideWhenEmpty, nodefault};
	__property int Max = {read=FMax, write=SetMax, nodefault};
	__property bool Transparent = {read=FTransparent, write=SetTransparent, nodefault};
};


class DELPHICLASS TTextualColumn;
class PASCALIMPLEMENTATION TTextualColumn : public Columns::TCustomColumn 
{
	typedef Columns::TCustomColumn inherited;
	
private:
	WideString FTextAfter;
	WideString FTextBefore;
	bool FAutoExecute;
	void __fastcall SetTextAfter(const WideString Value);
	void __fastcall SetTextBefore(const WideString Value);
	void __fastcall SetAutoExecute(const bool Value);
	
protected:
	virtual TMetaClass* __fastcall GetColumnDisplayClass(void);
	virtual Columns::TColumnStyle __fastcall GetColumnStyle(void);
	
public:
	__fastcall virtual TTextualColumn(Classes::TComponent* AOwner);
	virtual TMetaClass* __fastcall GetCellEditorClass(void);
	virtual WideString __fastcall GetDisplayText(WideString Value);
	virtual bool __fastcall IsKeyValid(char Key);
	virtual void __fastcall Assign(Classes::TPersistent* Source);
	virtual void __fastcall BeginEditing(void);
	
__published:
	__property bool AutoExecute = {read=FAutoExecute, write=SetAutoExecute, nodefault};
	__property WideString TextAfter = {read=FTextAfter, write=SetTextAfter};
	__property WideString TextBefore = {read=FTextBefore, write=SetTextBefore};
public:
	#pragma option push -w-inl
	/* TCustomColumn.Destroy */ inline __fastcall virtual ~TTextualColumn(void) { }
	#pragma option pop
	
};


#pragma option push -b-
enum TCompoBoxStyle { cbsDropDown, cbsDropDownList };
#pragma option pop

class DELPHICLASS TComboBoxColumn;
class PASCALIMPLEMENTATION TComboBoxColumn : public TTextualColumn 
{
	typedef TTextualColumn inherited;
	
private:
	Imglist::TCustomImageList* FImages;
	Classes::TStrings* FItems;
	int FDropDownCount;
	TCompoBoxStyle FStyle;
	bool FShowImages;
	void __fastcall SetImages(const Imglist::TCustomImageList* Value);
	void __fastcall SetItems(const Classes::TStrings* Value);
	void __fastcall SetDropDownCount(const int Value);
	void __fastcall SetStyle(const TCompoBoxStyle Value);
	void __fastcall SetShowImages(const bool Value);
	
protected:
	virtual TMetaClass* __fastcall GetColumnDisplayClass(void);
	
public:
	__fastcall virtual TComboBoxColumn(Classes::TComponent* AOwner);
	__fastcall virtual ~TComboBoxColumn(void);
	virtual TMetaClass* __fastcall GetCellEditorClass(void);
	virtual void __fastcall Assign(Classes::TPersistent* Source);
	virtual void __fastcall BeginEditing(void);
	
__published:
	__property int DropDownCount = {read=FDropDownCount, write=SetDropDownCount, nodefault};
	__property Imglist::TCustomImageList* Images = {read=FImages, write=SetImages};
	__property Classes::TStrings* Items = {read=FItems, write=SetItems};
	__property bool ShowImages = {read=FShowImages, write=SetShowImages, nodefault};
	__property TCompoBoxStyle Style = {read=FStyle, write=SetStyle, nodefault};
};


class DELPHICLASS TIncrementColumn;
class PASCALIMPLEMENTATION TIncrementColumn : public Columns::TCustomColumn 
{
	typedef Columns::TCustomColumn inherited;
	
protected:
	virtual TMetaClass* __fastcall GetColumnDisplayClass(void);
	
public:
	__fastcall virtual TIncrementColumn(Classes::TComponent* AOwner);
public:
	#pragma option push -w-inl
	/* TCustomColumn.Destroy */ inline __fastcall virtual ~TIncrementColumn(void) { }
	#pragma option pop
	
};


class DELPHICLASS TNumericColumn;
class PASCALIMPLEMENTATION TNumericColumn : public Columns::TCustomColumn 
{
	typedef Columns::TCustomColumn inherited;
	
private:
	AnsiString FFormatMask;
	int FMin;
	int FMax;
	WideString FTextAfter;
	double FIncrement;
	WideString FTextBefore;
	void __fastcall SetFormatMask(const AnsiString Value);
	void __fastcall SetMax(const int Value);
	void __fastcall SetMin(const int Value);
	void __fastcall SetTextAfter(const WideString Value);
	void __fastcall SetIncrement(const double Value);
	void __fastcall SetTextBefore(const WideString Value);
	
protected:
	virtual TMetaClass* __fastcall GetCellEditorClass(void);
	virtual TMetaClass* __fastcall GetColumnDisplayClass(void);
	virtual Columns::TColumnStyle __fastcall GetColumnStyle(void);
	
public:
	__fastcall virtual TNumericColumn(Classes::TComponent* AOwner);
	virtual WideString __fastcall GetDisplayText(WideString Value);
	virtual bool __fastcall IsKeyValid(char Key);
	virtual void __fastcall Assign(Classes::TPersistent* Source);
	virtual void __fastcall BeginEditing(void);
	
__published:
	__property AnsiString FormatMask = {read=FFormatMask, write=SetFormatMask};
	__property double Increment = {read=FIncrement, write=SetIncrement};
	__property int Max = {read=FMax, write=SetMax, nodefault};
	__property int Min = {read=FMin, write=SetMin, nodefault};
	__property WideString TextAfter = {read=FTextAfter, write=SetTextAfter};
	__property WideString TextBefore = {read=FTextBefore, write=SetTextBefore};
public:
	#pragma option push -w-inl
	/* TCustomColumn.Destroy */ inline __fastcall virtual ~TNumericColumn(void) { }
	#pragma option pop
	
};


class DELPHICLASS TDateColumn;
class PASCALIMPLEMENTATION TDateColumn : public Columns::TCustomColumn 
{
	typedef Columns::TCustomColumn inherited;
	
private:
	bool FHideWhenEmpty;
	WideString FEmptyCaption;
	void __fastcall SetHideWhenEmpty(const bool Value);
	void __fastcall SetEmptyCaption(const WideString Value);
	
protected:
	virtual TMetaClass* __fastcall GetCellEditorClass(void);
	virtual TMetaClass* __fastcall GetColumnDisplayClass(void);
	virtual Columns::TColumnStyle __fastcall GetColumnStyle(void);
	
public:
	__fastcall virtual TDateColumn(Classes::TComponent* AOwner);
	virtual bool __fastcall IsKeyValid(char Key);
	virtual void __fastcall BeginEditing(void);
	
__published:
	__property WideString EmptyCaption = {read=FEmptyCaption, write=SetEmptyCaption};
	__property bool HideWhenEmpty = {read=FHideWhenEmpty, write=SetHideWhenEmpty, nodefault};
public:
	#pragma option push -w-inl
	/* TCustomColumn.Destroy */ inline __fastcall virtual ~TDateColumn(void) { }
	#pragma option pop
	
};


class DELPHICLASS TGraphicColumn;
class PASCALIMPLEMENTATION TGraphicColumn : public Columns::TCustomColumn 
{
	typedef Columns::TCustomColumn inherited;
	
private:
	int FMargin;
	bool FStrecht;
	int FBorderWidth;
	void __fastcall SetMargin(const int Value);
	void __fastcall SetStrecht(const bool Value);
	void __fastcall SetBorderWidth(const int Value);
	
protected:
	virtual TMetaClass* __fastcall GetColumnDisplayClass(void);
	
public:
	__fastcall virtual TGraphicColumn(Classes::TComponent* AOwner);
	
__published:
	__property int BorderWidth = {read=FBorderWidth, write=SetBorderWidth, nodefault};
	__property int Margin = {read=FMargin, write=SetMargin, nodefault};
	__property bool Strecht = {read=FStrecht, write=SetStrecht, nodefault};
public:
	#pragma option push -w-inl
	/* TCustomColumn.Destroy */ inline __fastcall virtual ~TGraphicColumn(void) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Columnclasses */
using namespace Columnclasses;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// ColumnClasses
