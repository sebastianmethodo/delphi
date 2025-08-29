// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'CellEditors.pas' rev: 6.00

#ifndef CellEditorsHPP
#define CellEditorsHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <ImgList.hpp>	// Pascal unit
#include <ExtDlgs.hpp>	// Pascal unit
#include <Dialogs.hpp>	// Pascal unit
#include <Forms.hpp>	// Pascal unit
#include <ThemesSupport.hpp>	// Pascal unit
#include <PopupView.hpp>	// Pascal unit
#include <SharedCommon.hpp>	// Pascal unit
#include <Messages.hpp>	// Pascal unit
#include <ExtCtrls.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <Types.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Celleditors
{
//-- type declarations -------------------------------------------------------
#pragma option push -b-
enum TArrowStyle { asUp, asDown };
#pragma option pop

#pragma option push -b-
enum TDropDownStyle { dsDropDown, dsDropDownList };
#pragma option pop

#pragma option push -b-
enum TButtonState { bsDown, bsHover };
#pragma option pop

#pragma option push -b-
enum CellEditors__1 { eoAllowAll, eoAllowFloat, eoAllowSigns };
#pragma option pop

typedef Set<CellEditors__1, eoAllowAll, eoAllowSigns>  TEditOptions;

typedef void __fastcall (__closure *TEditEvent)(System::TObject* Sender);

#pragma option push -b-
enum TCursorDirection { cdLeft, cdRight };
#pragma option pop

class DELPHICLASS TCellEditor;
class PASCALIMPLEMENTATION TCellEditor : public Controls::TWinControl 
{
	typedef Controls::TWinControl inherited;
	
private:
	Classes::TAlignment FAlignment;
	Forms::TFormBorderStyle FBorderStyle;
	Graphics::TCanvas* FCanvas;
	bool FEditorUpdating;
	bool FInplaceEditor;
	int FMargin;
	Sharedcommon::TVerticalAlignment FVerticalAlignment;
	Classes::TNotifyEvent FOnChange;
	TEditEvent FOnEdit;
	void __fastcall SetAlignment(const Classes::TAlignment Value);
	void __fastcall SetBorderStyle(const Forms::TBorderStyle Value);
	void __fastcall SetEditorUpdating(const bool Value);
	void __fastcall SetInplaceEditor(const bool Value);
	void __fastcall SetMargin(const int Value);
	void __fastcall SetVerticalAlignment(const Sharedcommon::TVerticalAlignment Value);
	
protected:
	virtual bool __fastcall GetDefaultDrawing(void);
	virtual void __fastcall CreateParams(Controls::TCreateParams &Params);
	DYNAMIC void __fastcall DoChange(void);
	DYNAMIC void __fastcall DoEdit(AnsiString Value);
	DYNAMIC void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall Paint(void);
	void __fastcall RedrawBorder(void);
	virtual bool __fastcall GetAsBoolean(void);
	virtual System::TDateTime __fastcall GetAsDateTime(void);
	virtual double __fastcall GetAsFloat(void);
	virtual int __fastcall GetAsInteger(void);
	virtual AnsiString __fastcall GetAsString();
	virtual void __fastcall SetAsBoolean(const bool Value);
	virtual void __fastcall SetAsDateTime(const System::TDateTime Value);
	virtual void __fastcall SetAsFloat(const double Value);
	virtual void __fastcall SetAsInteger(const int Value);
	virtual void __fastcall SetAsString(const AnsiString Value);
	HIDESBASE MESSAGE void __fastcall WMEraseBkGnd(Messages::TWMEraseBkgnd &Message);
	MESSAGE void __fastcall WMGetDlgCode(Messages::TWMNoParams &Message);
	HIDESBASE MESSAGE void __fastcall WMKillFocus(Messages::TWMSetFocus &Message);
	HIDESBASE MESSAGE void __fastcall WMNCPaint(Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall WMPaint(Messages::TWMPaint &Message);
	HIDESBASE MESSAGE void __fastcall WMSetFocus(Messages::TWMSetFocus &Msg);
	
public:
	__fastcall virtual TCellEditor(Classes::TComponent* AOwner);
	__fastcall virtual ~TCellEditor(void);
	virtual void __fastcall BeginEditing(void);
	virtual void __fastcall ClearValue(void);
	virtual void __fastcall SelectAll(void);
	__property bool AsBoolean = {read=GetAsBoolean, write=SetAsBoolean, nodefault};
	__property System::TDateTime AsDateTime = {read=GetAsDateTime, write=SetAsDateTime};
	__property double AsFloat = {read=GetAsFloat, write=SetAsFloat};
	__property int AsInteger = {read=GetAsInteger, write=SetAsInteger, nodefault};
	__property AnsiString AsString = {read=GetAsString, write=SetAsString};
	__property Graphics::TCanvas* Canvas = {read=FCanvas};
	__property bool EditorUpdating = {read=FEditorUpdating, write=SetEditorUpdating, nodefault};
	__property bool InplaceEditor = {read=FInplaceEditor, write=SetInplaceEditor, nodefault};
	
__published:
	__property Align  = {default=0};
	__property Classes::TAlignment Alignment = {read=FAlignment, write=SetAlignment, nodefault};
	__property Anchors  = {default=3};
	__property BiDiMode ;
	__property Forms::TBorderStyle BorderStyle = {read=FBorderStyle, write=SetBorderStyle, nodefault};
	__property Color  = {default=-2147483643};
	__property Constraints ;
	__property Enabled  = {default=1};
	__property Font ;
	__property int Margin = {read=FMargin, write=SetMargin, nodefault};
	__property Classes::TNotifyEvent OnChange = {read=FOnChange, write=FOnChange};
	__property OnClick ;
	__property OnContextPopup ;
	__property OnDblClick ;
	__property OnDragDrop ;
	__property OnDragOver ;
	__property TEditEvent OnEdit = {read=FOnEdit, write=FOnEdit};
	__property OnEndDock ;
	__property OnEndDrag ;
	__property OnEnter ;
	__property OnExit ;
	__property OnKeyDown ;
	__property OnKeyPress ;
	__property OnKeyUp ;
	__property OnMouseDown ;
	__property OnMouseMove ;
	__property OnMouseUp ;
	__property OnStartDock ;
	__property OnStartDrag ;
	__property ParentColor  = {default=1};
	__property ParentFont  = {default=1};
	__property ShowHint ;
	__property TabOrder  = {default=-1};
	__property TabStop  = {default=0};
	__property Text ;
	__property Sharedcommon::TVerticalAlignment VerticalAlignment = {read=FVerticalAlignment, write=SetVerticalAlignment, nodefault};
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TCellEditor(HWND ParentWindow) : Controls::TWinControl(ParentWindow) { }
	#pragma option pop
	
};


typedef TMetaClass*TCellEditorClass;

typedef TMetaClass*TSmallButtonClass;

class DELPHICLASS TSmallButton;
class PASCALIMPLEMENTATION TSmallButton : public Controls::TCustomControl 
{
	typedef Controls::TCustomControl inherited;
	
private:
	bool FDown;
	bool FHover;
	TCellEditor* FCellEditor;
	Classes::TNotifyEvent FOnButtonDown;
	Classes::TNotifyEvent FOnButtonClick;
	void __fastcall SetDown(const bool Value);
	void __fastcall SetHover(const bool Value);
	
protected:
	DYNAMIC void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseUp(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall Paint(void);
	HIDESBASE MESSAGE void __fastcall WMEraseBkGnd(Messages::TWMEraseBkgnd &Message);
	HIDESBASE MESSAGE void __fastcall CMMouseLeave(Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall CMMouseEnter(Messages::TMessage &Message);
	
public:
	__fastcall virtual TSmallButton(Classes::TComponent* AOwner);
	__fastcall virtual ~TSmallButton(void);
	__property TCellEditor* CellEditor = {read=FCellEditor, write=FCellEditor};
	__property bool Down = {read=FDown, write=SetDown, nodefault};
	__property bool Hover = {read=FHover, write=SetHover, nodefault};
	__property Classes::TNotifyEvent OnButtonClick = {read=FOnButtonClick, write=FOnButtonClick};
	__property Classes::TNotifyEvent OnButtonDown = {read=FOnButtonDown, write=FOnButtonDown};
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TSmallButton(HWND ParentWindow) : Controls::TCustomControl(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TExecuteButton;
class PASCALIMPLEMENTATION TExecuteButton : public TSmallButton 
{
	typedef TSmallButton inherited;
	
private:
	Graphics::TBitmap* FGlyph;
	
protected:
	virtual void __fastcall Paint(void);
	
public:
	__fastcall virtual TExecuteButton(Classes::TComponent* AOwner);
	__property Graphics::TBitmap* Glyph = {read=FGlyph, write=FGlyph};
public:
	#pragma option push -w-inl
	/* TSmallButton.Destroy */ inline __fastcall virtual ~TExecuteButton(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TExecuteButton(HWND ParentWindow) : TSmallButton(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TDropDownButton;
class PASCALIMPLEMENTATION TDropDownButton : public TSmallButton 
{
	typedef TSmallButton inherited;
	
protected:
	virtual void __fastcall Paint(void);
	
public:
	__fastcall virtual TDropDownButton(Classes::TComponent* AOwner);
public:
	#pragma option push -w-inl
	/* TSmallButton.Destroy */ inline __fastcall virtual ~TDropDownButton(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TDropDownButton(HWND ParentWindow) : TSmallButton(ParentWindow) { }
	#pragma option pop
	
};


#pragma option push -b-
enum CellEditors__6 { sbUp, sbDown };
#pragma option pop

typedef Set<CellEditors__6, sbUp, sbDown>  TSpinButtonSet;

typedef void __fastcall (__closure *TSpinEvent)(System::TObject* Sender, TSpinButtonSet Buttons);

class DELPHICLASS TSpinButtons;
class PASCALIMPLEMENTATION TSpinButtons : public Controls::TCustomControl 
{
	typedef Controls::TCustomControl inherited;
	
private:
	TCellEditor* FCellEditor;
	Extctrls::TTimer* FDelayTimer;
	TSpinButtonSet FHoverButtons;
	TSpinButtonSet FPressedButtons;
	Extctrls::TTimer* FRepeatTimer;
	TSpinEvent FOnSpin;
	void __fastcall SetHoverButtons(const TSpinButtonSet Value);
	void __fastcall SetPressedButtons(const TSpinButtonSet Value);
	
protected:
	virtual void __fastcall Paint(void);
	void __fastcall DoDelayTimer(System::TObject* Sender);
	void __fastcall DoRepeatTimer(System::TObject* Sender);
	DYNAMIC void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseUp(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	HIDESBASE MESSAGE void __fastcall CMMouseLeave(Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall WMEraseBkGnd(Messages::TWMEraseBkgnd &Message);
	
public:
	__fastcall virtual TSpinButtons(Classes::TComponent* AOwner);
	__fastcall virtual ~TSpinButtons(void);
	__property TCellEditor* CellEditor = {read=FCellEditor, write=FCellEditor};
	__property TSpinButtonSet HoverButtons = {read=FHoverButtons, write=SetHoverButtons, nodefault};
	__property TSpinButtonSet PressedButtons = {read=FPressedButtons, write=SetPressedButtons, nodefault};
	__property Width ;
	__property TSpinEvent OnSpin = {read=FOnSpin, write=FOnSpin};
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TSpinButtons(HWND ParentWindow) : Controls::TCustomControl(ParentWindow) { }
	#pragma option pop
	
};


typedef void __fastcall (__closure *TCustomPreviewDrawEvent)(System::TObject* Sender, const Types::TRect &PreviewRect);

class DELPHICLASS TTextualEditor;
class PASCALIMPLEMENTATION TTextualEditor : public TCellEditor 
{
	typedef TCellEditor inherited;
	
private:
	bool FAutoSelect;
	bool FReadOnly;
	bool FShowPreview;
	TCustomPreviewDrawEvent FOnCustomPreviewDraw;
	int __fastcall GetSelLength(void);
	int __fastcall GetSelStart(void);
	AnsiString __fastcall GetSelText();
	int __fastcall GetTextHeight(void);
	void __fastcall SetReadOnly(const bool Value);
	void __fastcall SetSelLength(const int Value);
	void __fastcall SetSelStart(const int Value);
	void __fastcall SetSelText(const AnsiString Value);
	void __fastcall SetShowPreview(const bool Value);
	
protected:
	virtual Types::TRect __fastcall GetEditRect();
	virtual void __fastcall CreateParams(Controls::TCreateParams &Params);
	virtual void __fastcall CreateWnd(void);
	DYNAMIC void __fastcall DoCustomPreviewDraw(const Types::TRect &PreviewRect);
	DYNAMIC void __fastcall DoEnter(void);
	DYNAMIC void __fastcall DoExit(void);
	DYNAMIC void __fastcall KeyPress(char &Key);
	DYNAMIC void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall Paint(void);
	virtual void __fastcall PaintPreview(const Types::TRect &ARect);
	virtual void __fastcall SetAsString(const AnsiString Value);
	void __fastcall UpdateEditRect(void);
	HIDESBASE MESSAGE void __fastcall CMFontChanged(Messages::TMessage &Message);
	MESSAGE void __fastcall CMTextChanged(Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall WMPaint(Messages::TWMPaint &Message);
	HIDESBASE MESSAGE void __fastcall WMSize(Messages::TWMSize &Message);
	
public:
	__fastcall virtual TTextualEditor(Classes::TComponent* AOwner);
	virtual void __fastcall BeginEditing(void);
	virtual void __fastcall ClearValue(void);
	virtual void __fastcall SelectAll(void);
	__property int SelLength = {read=GetSelLength, write=SetSelLength, nodefault};
	__property int SelStart = {read=GetSelStart, write=SetSelStart, nodefault};
	__property AnsiString SelText = {read=GetSelText, write=SetSelText};
	
__published:
	__property bool AutoSelect = {read=FAutoSelect, write=FAutoSelect, nodefault};
	__property bool ReadOnly = {read=FReadOnly, write=SetReadOnly, nodefault};
	__property bool ShowPreview = {read=FShowPreview, write=SetShowPreview, nodefault};
	__property TCustomPreviewDrawEvent OnCustomPreviewDraw = {read=FOnCustomPreviewDraw, write=FOnCustomPreviewDraw};
public:
	#pragma option push -w-inl
	/* TCellEditor.Destroy */ inline __fastcall virtual ~TTextualEditor(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TTextualEditor(HWND ParentWindow) : TCellEditor(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TCustomButtonCellEditor;
class PASCALIMPLEMENTATION TCustomButtonCellEditor : public TTextualEditor 
{
	typedef TTextualEditor inherited;
	
private:
	TSmallButton* FButton;
	Popupview::TPopupView* FPopupView;
	Classes::TNotifyEvent FOnButtonClick;
	
protected:
	virtual Types::TRect __fastcall GetEditRect();
	virtual TMetaClass* __fastcall GetButtonClass(void);
	virtual TMetaClass* __fastcall GetPopupViewClass(void);
	virtual void __fastcall CreateWnd(void);
	virtual void __fastcall BeforeDrop(Types::TPoint &APoint);
	DYNAMIC void __fastcall DoButtonClick(System::TObject* Sender);
	DYNAMIC void __fastcall DoButtonDown(System::TObject* Sender);
	void __fastcall DoDropDownDeactivate(System::TObject* Sender);
	virtual void __fastcall DoDropDownInput(System::TObject* Sender, AnsiString Value);
	DYNAMIC void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	HIDESBASE MESSAGE void __fastcall CMMouseLeave(Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall CMMouseEnter(Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall WMSize(Messages::TWMSize &Message);
	HIDESBASE MESSAGE void __fastcall WMWindowPosChanged(Messages::TWMWindowPosMsg &Message);
	
public:
	__fastcall virtual TCustomButtonCellEditor(Classes::TComponent* AOwner);
	virtual void __fastcall BeginEditing(void);
	
__published:
	__property Classes::TNotifyEvent OnButtonClick = {read=FOnButtonClick, write=FOnButtonClick};
public:
	#pragma option push -w-inl
	/* TCellEditor.Destroy */ inline __fastcall virtual ~TCustomButtonCellEditor(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TCustomButtonCellEditor(HWND ParentWindow) : TTextualEditor(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TButtonEditor;
class PASCALIMPLEMENTATION TButtonEditor : public TCustomButtonCellEditor 
{
	typedef TCustomButtonCellEditor inherited;
	
private:
	Graphics::TBitmap* FGlyph;
	Graphics::TColor FTransparentColor;
	void __fastcall ApplyTransparency(void);
	void __fastcall SetGlyph(const Graphics::TBitmap* Value);
	void __fastcall SetTransparentColor(const Graphics::TColor Value);
	
public:
	__fastcall virtual TButtonEditor(Classes::TComponent* AOwner);
	
__published:
	__property Graphics::TBitmap* Glyph = {read=FGlyph, write=SetGlyph};
	__property Graphics::TColor TransparentColor = {read=FTransparentColor, write=SetTransparentColor, nodefault};
public:
	#pragma option push -w-inl
	/* TCellEditor.Destroy */ inline __fastcall virtual ~TButtonEditor(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TButtonEditor(HWND ParentWindow) : TCustomButtonCellEditor(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TImagePathEditor;
class PASCALIMPLEMENTATION TImagePathEditor : public TButtonEditor 
{
	typedef TButtonEditor inherited;
	
private:
	Extdlgs::TOpenPictureDialog* FPictureDialog;
	
protected:
	DYNAMIC void __fastcall DoButtonClick(System::TObject* Sender);
	
public:
	__fastcall virtual TImagePathEditor(Classes::TComponent* AOwner);
	__fastcall virtual ~TImagePathEditor(void);
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TImagePathEditor(HWND ParentWindow) : TButtonEditor(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TPopupEditor;
class PASCALIMPLEMENTATION TPopupEditor : public TCustomButtonCellEditor 
{
	typedef TCustomButtonCellEditor inherited;
	
private:
	TDropDownStyle FStyle;
	bool FHideFocus;
	Classes::TNotifyEvent FOnPopupClose;
	void __fastcall SetHideFocus(const bool Value);
	
protected:
	virtual TMetaClass* __fastcall GetButtonClass(void);
	virtual bool __fastcall GetDefaultDrawing(void);
	virtual Types::TRect __fastcall GetEditRect();
	DYNAMIC void __fastcall DoButtonDown(System::TObject* Sender);
	virtual void __fastcall DoDropDownInput(System::TObject* Sender, AnsiString Value);
	DYNAMIC void __fastcall DoPopupClose(void);
	DYNAMIC void __fastcall KeyDown(Word &Key, Classes::TShiftState Shift);
	DYNAMIC void __fastcall KeyPress(char &Key);
	DYNAMIC void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall Paint(void);
	virtual void __fastcall SetStyle(const TDropDownStyle Value);
	DYNAMIC void __fastcall VisibleChanging(void);
	
public:
	virtual void __fastcall SelectAll(void);
	
__published:
	__property bool HideFocus = {read=FHideFocus, write=SetHideFocus, nodefault};
	__property TDropDownStyle Style = {read=FStyle, write=SetStyle, nodefault};
	__property Classes::TNotifyEvent OnPopupClose = {read=FOnPopupClose, write=FOnPopupClose};
public:
	#pragma option push -w-inl
	/* TCustomButtonCellEditor.Create */ inline __fastcall virtual TPopupEditor(Classes::TComponent* AOwner) : TCustomButtonCellEditor(AOwner) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TCellEditor.Destroy */ inline __fastcall virtual ~TPopupEditor(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TPopupEditor(HWND ParentWindow) : TCustomButtonCellEditor(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TComboBoxEditor;
class PASCALIMPLEMENTATION TComboBoxEditor : public TPopupEditor 
{
	typedef TPopupEditor inherited;
	
private:
	int FDropDownCount;
	Classes::TStrings* FItems;
	int FItemIndex;
	Imglist::TCustomImageList* FImages;
	int FItemHeight;
	void __fastcall SetItems(const Classes::TStrings* Value);
	void __fastcall SetDropDownCount(const int Value);
	void __fastcall SetItemIndex(const int Value);
	void __fastcall SetImages(const Imglist::TCustomImageList* Value);
	void __fastcall SetItemHeight(const int Value);
	
protected:
	DYNAMIC bool __fastcall DoMouseWheelDown(Classes::TShiftState Shift, const Types::TPoint &MousePos);
	DYNAMIC bool __fastcall DoMouseWheelUp(Classes::TShiftState Shift, const Types::TPoint &MousePos);
	virtual TMetaClass* __fastcall GetPopupViewClass(void);
	virtual void __fastcall BeforeDrop(Types::TPoint &APoint);
	DYNAMIC void __fastcall DoPopupClose(void);
	virtual void __fastcall PaintPreview(const Types::TRect &ARect);
	virtual void __fastcall SetStyle(const TDropDownStyle Value);
	HIDESBASE MESSAGE void __fastcall WMKeyDown(Messages::TWMKey &Message);
	
public:
	__fastcall virtual TComboBoxEditor(Classes::TComponent* AOwner);
	__fastcall virtual ~TComboBoxEditor(void);
	void __fastcall Clear(void);
	
__published:
	__property int DropDownCount = {read=FDropDownCount, write=SetDropDownCount, nodefault};
	__property Imglist::TCustomImageList* Images = {read=FImages, write=SetImages};
	__property int ItemHeight = {read=FItemHeight, write=SetItemHeight, nodefault};
	__property int ItemIndex = {read=FItemIndex, write=SetItemIndex, nodefault};
	__property Classes::TStrings* Items = {read=FItems, write=SetItems};
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TComboBoxEditor(HWND ParentWindow) : TPopupEditor(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TFontEditor;
class PASCALIMPLEMENTATION TFontEditor : public TComboBoxEditor 
{
	typedef TComboBoxEditor inherited;
	
protected:
	virtual TMetaClass* __fastcall GetPopupViewClass(void);
	virtual void __fastcall BeforeDrop(Types::TPoint &APoint);
	virtual void __fastcall PaintPreview(const Types::TRect &ARect);
	
public:
	__fastcall virtual TFontEditor(Classes::TComponent* AOwner);
public:
	#pragma option push -w-inl
	/* TComboBoxEditor.Destroy */ inline __fastcall virtual ~TFontEditor(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TFontEditor(HWND ParentWindow) : TComboBoxEditor(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TCanvasCellEditor;
class PASCALIMPLEMENTATION TCanvasCellEditor : public TCellEditor 
{
	typedef TCellEditor inherited;
	
private:
	Graphics::TCanvas* FCanvas;
	
protected:
	virtual void __fastcall PaintWindow(HDC DC);
	__property Graphics::TCanvas* Canvas = {read=FCanvas};
	
public:
	__fastcall virtual TCanvasCellEditor(Classes::TComponent* AOwner);
	__fastcall virtual ~TCanvasCellEditor(void);
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TCanvasCellEditor(HWND ParentWindow) : TCellEditor(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TCheckBoxEditor;
class PASCALIMPLEMENTATION TCheckBoxEditor : public TCanvasCellEditor 
{
	typedef TCanvasCellEditor inherited;
	
private:
	bool FChecked;
	bool FDown;
	bool FHover;
	bool FGrayed;
	Types::TRect __fastcall GetCheckBoxRect();
	void __fastcall SetChecked(const bool Value);
	void __fastcall SetGrayed(const bool Value);
	void __fastcall SetHover(const bool Value);
	
protected:
	virtual bool __fastcall GetAsBoolean(void);
	virtual AnsiString __fastcall GetAsString();
	virtual bool __fastcall GetDefaultDrawing(void);
	DYNAMIC void __fastcall KeyDown(Word &Key, Classes::TShiftState Shift);
	DYNAMIC void __fastcall KeyUp(Word &Key, Classes::TShiftState Shift);
	DYNAMIC void __fastcall MouseDown(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseMove(Classes::TShiftState Shift, int X, int Y);
	DYNAMIC void __fastcall MouseUp(Controls::TMouseButton Button, Classes::TShiftState Shift, int X, int Y);
	virtual void __fastcall Paint(void);
	virtual void __fastcall SetAsBoolean(const bool Value);
	virtual void __fastcall SetAsString(const AnsiString Value);
	HIDESBASE MESSAGE void __fastcall CMMouseLeave(Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall WMEraseBkGnd(Messages::TWMEraseBkgnd &Message);
	__property bool Hover = {read=FHover, write=SetHover, nodefault};
	
public:
	__fastcall virtual TCheckBoxEditor(Classes::TComponent* AOwner);
	__fastcall virtual ~TCheckBoxEditor(void);
	virtual void __fastcall BeginEditing(void);
	virtual void __fastcall ClearValue(void);
	
__published:
	__property bool Checked = {read=FChecked, write=SetChecked, nodefault};
	__property bool Grayed = {read=FGrayed, write=SetGrayed, nodefault};
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TCheckBoxEditor(HWND ParentWindow) : TCanvasCellEditor(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TDatePickerEditor;
class PASCALIMPLEMENTATION TDatePickerEditor : public TPopupEditor 
{
	typedef TPopupEditor inherited;
	
private:
	AnsiString FEmptyText;
	Classes::TStrings* FMonthNames;
	void __fastcall SetEmptyText(const AnsiString Value);
	void __fastcall SetMonthNames(const Classes::TStrings* Value);
	
protected:
	virtual System::TDateTime __fastcall GetAsDateTime(void);
	virtual TMetaClass* __fastcall GetPopupViewClass(void);
	virtual void __fastcall BeforeDrop(Types::TPoint &APoint);
	virtual void __fastcall SetAsDateTime(const System::TDateTime Value);
	void __fastcall SetValueToText(System::TDateTime SendValue);
	
public:
	__fastcall virtual TDatePickerEditor(Classes::TComponent* AOwner);
	__fastcall virtual ~TDatePickerEditor(void);
	
__published:
	__property System::TDateTime Date = {read=GetAsDateTime, write=SetAsDateTime};
	__property AnsiString EmptyText = {read=FEmptyText, write=SetEmptyText};
	__property Classes::TStrings* MonthNames = {read=FMonthNames, write=SetMonthNames};
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TDatePickerEditor(HWND ParentWindow) : TPopupEditor(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TColorPickerEditor;
class PASCALIMPLEMENTATION TColorPickerEditor : public TPopupEditor 
{
	typedef TPopupEditor inherited;
	
private:
	bool FWebColorFormat;
	Graphics::TColor __fastcall GetSelectedColor(void);
	void __fastcall SetSelectedColor(const Graphics::TColor Value);
	void __fastcall SetWebColorFormat(const bool Value);
	
protected:
	virtual TMetaClass* __fastcall GetPopupViewClass(void);
	virtual void __fastcall BeforeDrop(Types::TPoint &APoint);
	virtual void __fastcall PaintPreview(const Types::TRect &ARect);
	
public:
	__fastcall virtual TColorPickerEditor(Classes::TComponent* AOwner);
	
__published:
	__property Graphics::TColor SelectedColor = {read=GetSelectedColor, write=SetSelectedColor, nodefault};
	__property bool WebColorFormat = {read=FWebColorFormat, write=SetWebColorFormat, nodefault};
public:
	#pragma option push -w-inl
	/* TCellEditor.Destroy */ inline __fastcall virtual ~TColorPickerEditor(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TColorPickerEditor(HWND ParentWindow) : TPopupEditor(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TNumericEditor;
class PASCALIMPLEMENTATION TNumericEditor : public TTextualEditor 
{
	typedef TTextualEditor inherited;
	
private:
	double FMax;
	double FMin;
	AnsiString FNullText;
	TEditOptions FOptions;
	int FPrecision;
	AnsiString FTextAfter;
	double __fastcall GetValue(void);
	AnsiString __fastcall GetValidText(AnsiString UnCheckedText, bool AllowFloat, bool AllowSigns);
	void __fastcall SetNullText(const AnsiString Value);
	void __fastcall SetOptions(const TEditOptions Value);
	void __fastcall SetPrecision(int Value);
	void __fastcall SetTextAfter(const AnsiString Value);
	void __fastcall SetValue(double Value);
	void __fastcall SetValueToText(double SendValue);
	
protected:
	virtual double __fastcall GetAsFloat(void);
	virtual void __fastcall CreateWnd(void);
	DYNAMIC void __fastcall KeyPress(char &Key);
	virtual void __fastcall SetAsFloat(const double Value);
	MESSAGE void __fastcall CMPaste(Messages::TMessage &Msg);
	HIDESBASE MESSAGE void __fastcall WMKillFocus(Messages::TWMKillFocus &Msg);
	
public:
	__fastcall virtual TNumericEditor(Classes::TComponent* AOwner);
	virtual void __fastcall Assign(Classes::TPersistent* Source);
	virtual void __fastcall BeginEditing(void);
	
__published:
	__property double Max = {read=FMax, write=FMax};
	__property double Min = {read=FMin, write=FMin};
	__property AnsiString NullText = {read=FNullText, write=SetNullText};
	__property TEditOptions Options = {read=FOptions, write=SetOptions, nodefault};
	__property int Precision = {read=FPrecision, write=SetPrecision, default=2};
	__property AnsiString TextAfter = {read=FTextAfter, write=SetTextAfter};
	__property double Value = {read=GetValue, write=SetValue};
public:
	#pragma option push -w-inl
	/* TCellEditor.Destroy */ inline __fastcall virtual ~TNumericEditor(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TNumericEditor(HWND ParentWindow) : TTextualEditor(ParentWindow) { }
	#pragma option pop
	
};


class DELPHICLASS TSpinEditor;
class PASCALIMPLEMENTATION TSpinEditor : public TNumericEditor 
{
	typedef TNumericEditor inherited;
	
private:
	TSpinButtons* FButtons;
	double FIncrement;
	void __fastcall SetIncrement(const double Value);
	
protected:
	virtual void __fastcall CreateWnd(void);
	DYNAMIC bool __fastcall DoMouseWheelDown(Classes::TShiftState Shift, const Types::TPoint &MousePos);
	DYNAMIC bool __fastcall DoMouseWheelUp(Classes::TShiftState Shift, const Types::TPoint &MousePos);
	virtual Types::TRect __fastcall GetEditRect();
	void __fastcall DoSpin(System::TObject* Sender, TSpinButtonSet Buttons);
	void __fastcall UpdateButtonRect(void);
	virtual double __fastcall GetAsFloat(void);
	virtual int __fastcall GetAsInteger(void);
	virtual void __fastcall SetAsFloat(const double Value);
	virtual void __fastcall SetAsInteger(const int Value);
	HIDESBASE MESSAGE void __fastcall CMMouseLeave(Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall CMMouseEnter(Messages::TMessage &Message);
	HIDESBASE MESSAGE void __fastcall WMKeyDown(Messages::TWMKey &Message);
	HIDESBASE MESSAGE void __fastcall WMKeyUP(Messages::TWMKey &Message);
	HIDESBASE MESSAGE void __fastcall WMSize(Messages::TWMSize &Message);
	HIDESBASE MESSAGE void __fastcall WMWindowPosChanged(Messages::TWMWindowPosMsg &Message);
	
public:
	__fastcall virtual TSpinEditor(Classes::TComponent* AOwner);
	__fastcall virtual ~TSpinEditor(void);
	virtual void __fastcall BeginEditing(void);
	
__published:
	__property double Increment = {read=FIncrement, write=SetIncrement};
	__property Precision  = {default=0};
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TSpinEditor(HWND ParentWindow) : TNumericEditor(ParentWindow) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------
static const Shortint sizExecuteButton = 0x15;
static const Shortint sizFastInterval = 0x14;
static const Word sizSlowInterval = 0x190;
static const Shortint crReversedArrow = 0x64;
extern PACKAGE void __fastcall Register(void);

}	/* namespace Celleditors */
using namespace Celleditors;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// CellEditors
