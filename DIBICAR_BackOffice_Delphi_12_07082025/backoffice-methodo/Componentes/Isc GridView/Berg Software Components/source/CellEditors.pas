{
  Editors Suite
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

{$R EditorsRes.res}                        

unit CellEditors;

interface

uses
	Types, Classes, Controls, Graphics, Windows, ExtCtrls, Messages, SharedCommon,
  PopupView, ThemesSupport, Forms, Dialogs, ExtDlgs, ImgList;

const
  sizExecuteButton = 21;
  sizFastInterval = 20;
  sizSlowInterval = 400;
  crReversedArrow = 100;

type
  TArrowStyle = (asUp, asDown);
  TDropDownStyle = (dsDropDown, dsDropDownList);
  TButtonState = (bsDown, bsHover);
  TEditOptions = set of (eoAllowAll, eoAllowFloat, eoAllowSigns);

  TEditEvent = procedure (Sender: TObject) of object;

  TCursorDirection = (cdLeft, cdRight);

	TCellEditor = class(TWinControl)
  private
    FAlignment: TAlignment;
    FBorderStyle: TBorderStyle;
    FCanvas: TCanvas;
    FEditorUpdating: Boolean;
    FInplaceEditor: Boolean;
    FMargin: Integer;
    FVerticalAlignment: TVerticalAlignment;
  	FOnChange: TNotifyEvent;
    procedure SetAlignment(const Value: TAlignment);
    procedure SetBorderStyle(const Value: TBorderStyle);
    procedure SetEditorUpdating(const Value: Boolean);
    procedure SetInplaceEditor(const Value: Boolean);
    procedure SetMargin(const Value: Integer);
    procedure SetVerticalAlignment(const Value: TVerticalAlignment);
  protected
    function GetDefaultDrawing: Boolean; virtual;
    procedure CreateParams(var Params: TCreateParams); override;
    procedure DoChange; dynamic;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure Paint; virtual;
    procedure RedrawBorder;
    { values }
    function GetAsBoolean: Boolean; virtual;
    function GetAsDateTime: TDateTime; virtual;
    function GetAsFloat: Double; virtual;
    function GetAsInteger: Integer; virtual;
    function GetAsString: string; virtual;

    procedure SetAsBoolean(const Value: Boolean); virtual;
    procedure SetAsDateTime(const Value: TDateTime); virtual;
    procedure SetAsFloat(const Value: Double); virtual;
    procedure SetAsInteger(const Value: Integer); virtual;
    procedure SetAsString(const Value: string); virtual;
    { messages }
    procedure WMEraseBkGnd(var Message: TWMEraseBkGnd); message WM_ERASEBKGND;
    procedure WMGetDlgCode(var Message: TWMGetDlgCode); message WM_GETDLGCODE;
    procedure WMKillFocus(var Message: TWMSetFocus); message WM_KILLFOCUS;
    procedure WMNCPaint(var Message: TMessage); message WM_NCPAINT;
    procedure WMPaint(var Message: TWMPaint); message WM_PAINT;
    procedure WMSetFocus(var Msg: TWMSetFocus); message WM_SETFOCUS;
  public
  	constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure BeginEditing; virtual;
    procedure ClearValue; virtual;
    procedure SelectAll; virtual;
  	property AsBoolean: Boolean read GetAsBoolean write SetAsBoolean;
  	property AsDateTime: TDateTime read GetAsDateTime write SetAsDateTime;
  	property AsFloat: Double read GetAsFloat write SetAsFloat;
  	property AsInteger: Integer read GetAsInteger write SetAsInteger;
  	property AsString: string read GetAsString write SetAsString;
    property Canvas: TCanvas read FCanvas;
    property EditorUpdating: Boolean read FEditorUpdating write SetEditorUpdating;
    property InplaceEditor: Boolean read FInplaceEditor write SetInplaceEditor;
	published
  	property Align;
    property Alignment: TAlignment read FAlignment write SetAlignment;
    property Anchors;
    property BiDiMode;
    property BorderStyle: TBorderStyle read FBorderStyle write SetBorderStyle;
    property Color;
    property Constraints;
    property Enabled;
  	property Font;
    property Margin: Integer read FMargin write SetMargin;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDock;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDock;
    property OnStartDrag;
    property ParentColor;
    property ParentFont;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property Text;
    property VerticalAlignment: TVerticalAlignment read FVerticalAlignment write SetVerticalAlignment;
  end;

  TCellEditorClass = class of TCellEditor;
  TSmallButtonClass = class of TSmallButton;

  TSmallButton = class(TCustomControl)
  private
  	FDown: Boolean;
    FHover: Boolean;
    FCellEditor: TCellEditor;
    FOnButtonDown: TNotifyEvent;
    FOnButtonClick: TNotifyEvent;
    procedure SetDown(const Value: Boolean);
    procedure SetHover(const Value: Boolean);
	protected
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
  	procedure Paint; override;
    { Messages }
    procedure WMEraseBkGnd(var Message: TWMEraseBkGnd); message WM_ERASEBKGND;
	  procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
	  procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
  public
  	constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property CellEditor: TCellEditor read FCellEditor write FCellEditor;
    property Down: Boolean read FDown write SetDown;
		property Hover: Boolean read FHover write SetHover;
  	property OnButtonClick: TNotifyEvent read FOnButtonClick write FOnButtonClick;
  	property OnButtonDown: TNotifyEvent read FOnButtonDown write FOnButtonDown;
  end;

  TExecuteButton = class(TSmallButton)
  private
    FGlyph: Graphics.TBitmap;
  protected
  	procedure Paint; override;
  public
  	constructor Create(AOwner: TComponent); override;
    property Glyph: Graphics.TBitmap read FGlyph write FGlyph;
  end;

  TDropDownButton = class(TSmallButton)
  protected
  	procedure Paint; override;
  public
  	constructor Create(AOwner: TComponent); override;
  end;

  TSpinButtonSet = set of (sbUp, sbDown);
  TSpinEvent = procedure (Sender: TObject; Buttons: TSpinButtonSet) of object;

  TSpinButtons = class(TCustomControl)
  private
    FCellEditor: TCellEditor;
    FDelayTimer: TTimer;
    FHoverButtons: TSpinButtonSet;
    FPressedButtons: TSpinButtonSet;
    FRepeatTimer: TTimer;
    FOnSpin: TSpinEvent;
    procedure SetHoverButtons(const Value: TSpinButtonSet);
    procedure SetPressedButtons(const Value: TSpinButtonSet);
  protected
  	procedure Paint; override;
    procedure DoDelayTimer(Sender: TObject);
    procedure DoRepeatTimer(Sender: TObject);
    { Mouse }
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
		{ Messages }
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure WMEraseBkGnd(var Message: TWMEraseBkGnd); message WM_ERASEBKGND;
	public
    constructor Create(AOwner: TComponent); override;
		destructor Destroy; override;
    property CellEditor: TCellEditor read FCellEditor write FCellEditor;
    property HoverButtons: TSpinButtonSet read FHoverButtons write SetHoverButtons;
    property PressedButtons: TSpinButtonSet read FPressedButtons write SetPressedButtons;
    property Width;
    property OnSpin: TSpinEvent read FOnSpin write FOnSpin;
  end;

  TCustomPreviewDrawEvent = procedure (Sender: TObject; PreviewRect: TRect) of object;

  TTextualEditor = class(TCellEditor)
  private
    FAutoSelect: Boolean;
    FCreating: Boolean;
    FReadOnly: Boolean;
    FShowPreview: Boolean;
    FOnCustomPreviewDraw: TCustomPreviewDrawEvent;
    FPasswordChar: Char;
    function GetSelLength: Integer;
    function GetSelStart: Integer;
    function GetSelText: string;
		function GetTextHeight: Integer;
    procedure SetPasswordChar(const Value: Char);
    procedure SetReadOnly(const Value: Boolean);
    procedure SetSelLength(const Value: Integer);
    procedure SetSelStart(const Value: Integer);
    procedure SetSelText(const Value: string);
    procedure SetShowPreview(const Value: Boolean);
  protected
    function GetEditRect: TRect; virtual;
    procedure CreateParams(var Params: TCreateParams); override;
    procedure CreateWnd; override;
    procedure DoCustomPreviewDraw(PreviewRect: TRect); dynamic;
    procedure DoEnter; override;
    procedure DoExit; override;
    procedure KeyPress(var Key: Char); override;
    { mouse }
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    { paint }
    procedure Paint; override;
    procedure PaintPreview(ARect: TRect); virtual;
    procedure SetAsString(const Value: string); override;
    procedure UpdateEditRect;
    procedure CNCommand(var Message: TWMCommand); message CN_COMMAND;
    procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure WMPaint(var Message: TWMPaint); message WM_PAINT;
    procedure WMSize(var Message: TWMSize); message WM_SIZE;
  public
  	constructor Create(AOwner: TComponent); override;
    procedure BeginEditing; override;
    procedure ClearValue; override;
    procedure SelectAll; override;
    property SelLength: Integer read GetSelLength write SetSelLength;
    property SelStart: Integer read GetSelStart write SetSelStart;
    property SelText: string read GetSelText write SetSelText;
  published
    property AutoSelect: Boolean read FAutoSelect write FAutoSelect;
    property PasswordChar: Char read FPasswordChar write SetPasswordChar default #0;
    property ReadOnly: Boolean read FReadOnly write SetReadOnly;
    property ShowPreview: Boolean read FShowPreview write SetShowPreview;
    property OnCustomPreviewDraw: TCustomPreviewDrawEvent read FOnCustomPreviewDraw write FOnCustomPreviewDraw;
  end;

  TCustomButtonCellEditor = class(TTextualEditor)
  private
    FButton: TSmallButton;
    FPopupView: TPopupView;
    FOnButtonClick: TNotifyEvent;
	protected
    function GetEditRect: TRect; override;
    function GetButtonClass: TSmallButtonClass; virtual;
    function GetPopupViewClass: TPopupViewClass; virtual;
    procedure CreateWnd; override;
    procedure BeforeDrop(var APoint: TPoint); virtual;
    procedure DoButtonClick(Sender: TObject); dynamic;
    procedure DoButtonDown(Sender: TObject); dynamic;
    procedure DoDropDownDeactivate(Sender: TObject);
    procedure DoDropDownInput(Sender: TObject; Value: string); virtual;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
	  procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
	  procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure WMSize(var Message: TWMSize); message WM_SIZE;
    procedure WMWindowPosChanged(var Message: TWMWindowPosChanged); message WM_WINDOWPOSCHANGED;
  public
    constructor Create(AOwner: TComponent); override;
    procedure BeginEditing; override;
  published
    property OnButtonClick: TNotifyEvent read FOnButtonClick write FOnButtonClick;
	end;

  TButtonEditor = class(TCustomButtonCellEditor)
  private
    FGlyph: Graphics.TBitmap;
    FTransparentColor: TColor;
    procedure ApplyTransparency;
    procedure SetGlyph(const Value: Graphics.TBitmap);
    procedure SetTransparentColor(const Value: TColor);
  public
    constructor Create(AOwner: TComponent); override;
  published
    property Glyph: Graphics.TBitmap read FGlyph write SetGlyph;
    property TransparentColor: TColor read FTransparentColor write SetTransparentColor;
  end;

  TImagePathEditor = class(TButtonEditor)
  private
    FPictureDialog: TOpenPictureDialog;
  protected
    procedure DoButtonClick(Sender: TObject); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;

  TPopupEditor = class(TCustomButtonCellEditor)
  private
    FStyle: TDropDownStyle;
    FHideFocus: Boolean;
    FOnPopupClose: TNotifyEvent;
    procedure SetHideFocus(const Value: Boolean);
  protected
    function GetButtonClass: TSmallButtonClass; override;
    function GetDefaultDrawing: Boolean; override;
    function GetEditRect: TRect; override;
    procedure DoButtonDown(Sender: TObject); override;
    procedure DoDropDownInput(Sender: TObject; Value: string); override;
    procedure DoPopupClose; dynamic;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key: Char); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure Paint; override;
    procedure SetStyle(const Value: TDropDownStyle); virtual;
    procedure VisibleChanging; override;
  public
    procedure SelectAll; override;
  published
    property HideFocus: Boolean read FHideFocus write SetHideFocus;
    property Style: TDropDownStyle read FStyle write SetStyle;
    property OnPopupClose: TNotifyEvent read FOnPopupClose write FOnPopupClose;
  end;

  TComboBoxEditor = class(TPopupEditor)
  private
    FDropDownCount: Integer;
    FItems: TStrings;
    FItemIndex: Integer;
    FImages: TCustomImageList;
    FItemHeight: Integer;
    procedure SetItems(const Value: TStrings);
    procedure SetDropDownCount(const Value: Integer);
    procedure SetItemIndex(const Value: Integer);
    procedure SetImages(const Value: TCustomImageList);
    procedure SetItemHeight(const Value: Integer);
  protected
    function DoMouseWheelDown(Shift: TShiftState; MousePos: TPoint): Boolean; override;
    function DoMouseWheelUp(Shift: TShiftState; MousePos: TPoint): Boolean; override;
    function GetPopupViewClass: TPopupViewClass; override;
    procedure BeforeDrop(var APoint: TPoint); override;
    procedure DoPopupClose; override;
    procedure PaintPreview(ARect: TRect); override;
    procedure SetStyle(const Value: TDropDownStyle); override;
    procedure WMKeyDown(var Message: TWMKeyDown); message WM_KEYDOWN;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Clear;
  published
		property DropDownCount: Integer read FDropDownCount write SetDropDownCount;
    property Images: TCustomImageList read FImages write SetImages;
    property ItemHeight: Integer read FItemHeight write SetItemHeight;
		property ItemIndex: Integer read FItemIndex write SetItemIndex;
  	property Items: TStrings read FItems write SetItems;
  end;

  TFontEditor = class(TComboBoxEditor)
  protected
    function GetPopupViewClass: TPopupViewClass; override;
    procedure BeforeDrop(var APoint: TPoint); override;
    procedure PaintPreview(ARect: TRect); override;
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TCanvasCellEditor = class(TCellEditor)
  private
    FCanvas: TCanvas;
	protected
    procedure PaintWindow(DC: HDC); override;
    property Canvas: TCanvas read FCanvas;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;

  TCheckBoxEditor = class(TCanvasCellEditor)
  private
    FChecked: Boolean;
    FDown: Boolean;
    FHover: Boolean;
    FGrayed: Boolean;
    function GetCheckBoxRect: TRect;
    procedure SetChecked(const Value: Boolean);
    procedure SetGrayed(const Value: Boolean);
    procedure SetHover(const Value: Boolean);
  protected
    function GetAsBoolean: Boolean; override;
    function GetAsString: string; override;
    function GetDefaultDrawing: Boolean; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyUp(var Key: Word; Shift: TShiftState); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
  	procedure Paint; override;
    procedure SetAsBoolean(const Value: Boolean); override;
    procedure SetAsString(const Value: string); override;
    { messages }
	  procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure WMEraseBkGnd(var Message: TWMEraseBkGnd); message WM_ERASEBKGND;
    property Hover: Boolean read FHover write SetHover;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure BeginEditing; override;
    procedure ClearValue; override;
	published
    property Checked: Boolean read FChecked write SetChecked;
    property Grayed: Boolean read FGrayed write SetGrayed;
  end;

  TDatePickerEditor = class(TPopupEditor)
  private
    FEmptyText: string;
    FMonthNames: TStrings;
    procedure SetEmptyText(const Value: string);
    procedure SetMonthNames(const Value: TStrings);
  protected
    function GetAsDateTime: TDateTime; override;
    function GetPopupViewClass: TPopupViewClass; override;
    procedure BeforeDrop(var APoint: TPoint); override;
    procedure SetAsDateTime(const Value: TDateTime); override;
    procedure SetValueToText(SendValue: TDateTime);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
  	property Date: TDateTime read GetAsDateTime write SetAsDateTime;
    property EmptyText: string read FEmptyText write SetEmptyText;
    property MonthNames: TStrings read FMonthNames write SetMonthNames;
  end;

  TColorPickerEditor = class(TPopupEditor)
  private
    FWebColorFormat: Boolean;
    function GetSelectedColor: TColor;
    procedure SetSelectedColor(const Value: TColor);
    procedure SetWebColorFormat(const Value: Boolean);
  protected
    function GetPopupViewClass: TPopupViewClass; override;
    procedure BeforeDrop(var APoint: TPoint); override;
    procedure PaintPreview(ARect: TRect); override;
  public
    constructor Create(AOwner: TComponent); override;
  published
  	property SelectedColor: TColor read GetSelectedColor write SetSelectedColor;
    property WebColorFormat: Boolean read FWebColorFormat write SetWebColorFormat;
  end;

  TNumericEditor = class(TTextualEditor)
  private
    FMax: Double;
    FMin: Double;
    FNullText: TCaption;
    FOptions: TEditOptions;
    FPrecision: Integer;
    FTextAfter: TCaption;
    function GetValue: Double;
    function GetValidText(UnCheckedText: string; AllowFloat, AllowSigns: Boolean): string;
    procedure SetNullText(const Value: TCaption);
    procedure SetOptions(const Value: TEditOptions);
    procedure SetPrecision(Value: Integer);
    procedure SetTextAfter(const Value: TCaption);
    procedure SetValue(Value: Double);
    procedure SetValueToText(SendValue: Double);
  protected
    function GetAsFloat: Double; override;
    procedure CreateWnd; override;
    procedure KeyPress(var Key: Char); override;
    { Messages }
    procedure SetAsFloat(const Value: Double); override;
    procedure CMPaste(var Msg: TMessage); message WM_PASTE;
    procedure WMKillFocus(var Msg: TWMKillFocus); message WM_KILLFOCUS;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Assign(Source: TPersistent); override;
    procedure BeginEditing; override;
	published
    property Max: Double read FMax write FMax;
    property Min: Double read FMin write FMin;
    property NullText: TCaption read FNullText write SetNullText;
    property Options: TEditOptions read FOptions write SetOptions;
    property Precision: Integer read FPrecision write SetPrecision default 2;
    property TextAfter: TCaption read FTextAfter write SetTextAfter;
    property Value: Double read GetValue write SetValue;
  end;

  TSpinEditor = class(TNumericEditor)
  private
    FButtons: TSpinButtons;
    FIncrement: Double;
    procedure SetIncrement(const Value: Double);
  protected
    procedure CreateWnd; override;
    { Mouse }
    function DoMouseWheelDown(Shift: TShiftState; MousePos: TPoint) : Boolean; override;
    function DoMouseWheelUp(Shift: TShiftState; MousePos: TPoint) : Boolean; override;
    function GetEditRect: TRect; override;
		procedure DoSpin(Sender: TObject; Buttons: TSpinButtonSet);
    procedure UpdateButtonRect;
    { values }
    function GetAsFloat: Double; override;
    function GetAsInteger: Integer; override;
    procedure SetAsFloat(const Value: Double); override;
    procedure SetAsInteger(const Value: Integer); override;
    { Messages }
	  procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
	  procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure WMKeyDown(var Message: TWMKeyDown); message WM_KEYDOWN;
    procedure WMKeyUP(var Message: TWMKeyUP); message WM_KEYUP;
    procedure WMSize(var Message: TWMSize); message WM_SIZE;
    procedure WMWindowPosChanged(var Message: TWMWindowPosChanged); message WM_WINDOWPOSCHANGED;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure BeginEditing; override;
  published
    property Increment: Double read FIncrement write SetIncrement;
    property Precision default 0;
  end;

procedure Register;

implementation

uses
  DateUtils, SysUtils, ClipBrd, Math;

{ TCellEditor }

procedure Register;
begin
  RegisterComponents('BergSoftware Editors', [TButtonEditor, TImagePathEditor, TCheckBoxEditor, TColorPickerEditor,
    TComboBoxEditor, TDatePickerEditor, TFontEditor, TSpinEditor, TTextualEditor,
    TNumericEditor]);
end;

constructor TCellEditor.Create(AOwner: TComponent);
begin
  inherited;
  FCanvas := TControlCanvas.Create;
  TControlCanvas(FCanvas).Control := Self;
  Alignment := taLeftJustify;
  FInplaceEditor := False;
  FMargin := 0;
  FEditorUpdating := False;
  FVerticalAlignment := vaMiddle;
  BorderStyle := bsSingle;
  Color := clWindow;
	Height := 20;
  ParentColor := False;
  TabStop := True;
  Width := 121;
  Screen.Cursors[crReversedArrow] := LoadCursor(HInstance, 'REVERSEDARROW');
end;

procedure TCellEditor.CreateParams(var Params: TCreateParams);
begin
  inherited;

end;

destructor TCellEditor.Destroy;
begin
  FCanvas.Free;
  inherited;
end;

procedure TCellEditor.DoChange;
begin
  if Assigned(FOnChange) then FOnChange(Self);
end;

procedure TCellEditor.BeginEditing;
begin

end;

procedure TCellEditor.ClearValue;
begin

end;

procedure TCellEditor.SelectAll;
begin

end;

procedure TCellEditor.SetAlignment(const Value: TAlignment);
begin
  FAlignment := Value;
  RecreateWnd;
end;

procedure TCellEditor.SetBorderStyle(const Value: TBorderStyle);
begin
  FBorderStyle := Value;
  Invalidate;
  if HandleAllocated then RedrawBorder;
end;

procedure TCellEditor.SetMargin(const Value: Integer);
begin
  FMargin := Value;
  RecreateWnd;
end;

procedure TCellEditor.SetVerticalAlignment(
  const Value: TVerticalAlignment);
begin
  FVerticalAlignment := Value;
  RecreateWnd;
end;

procedure TCellEditor.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited;
  SetFocus;
end;

procedure TCellEditor.RedrawBorder;
const
  DataName: PWideChar = 'edit';
var
  Theme: THandle;
  DC: HDC;
  R, R1: TRect;
begin
  if BorderStyle = bsSingle then
  begin
    if IsThemed then BorderWidth := 1 else BorderWidth := 2;
  end else
	begin
	  BorderWidth := 0;
    Exit;
	end;

  R := Rect(0, 0, Width, Height);
  DC := GetWindowDC(Handle);
  GetWindowRect(Handle, R);
  OffsetRect(R, -R.Left, -R.Top);
	if IsThemed then
  begin
    Theme := OpenThemeData(Handle, DataName);
    R1 := R;
    InflateRect(R1, -1, -1);        
    ExcludeClipRect(DC, r1.Left, r1.Top, r1.Right, r1.Bottom);
    DrawThemeBackground(Theme, DC, 1, 0, R, @R);
    CloseThemeData(Theme);
  end else
  begin
    DrawEdge(DC, R, EDGE_SUNKEN, BF_RECT);
  end;
  ReleaseDC(Handle, DC);
end;

procedure TCellEditor.WMEraseBkGnd(var Message: TWMEraseBkGnd);
begin
  if GetDefaultDrawing then 
  begin
    Message.Result := 0;
    inherited;
  end else Message.Result := 1;
end;

procedure TCellEditor.WMNCPaint(var Message: TMessage);
begin
  RedrawBorder;
end;

procedure TCellEditor.WMKillFocus(var Message: TWMSetFocus);
begin
	inherited;
  Invalidate;
end;

procedure TCellEditor.WMSetFocus(var Msg: TWMSetFocus);
begin
	inherited;
  Invalidate;
end;

procedure TCellEditor.WMPaint(var Message: TWMPaint);
begin
  inherited;
  if not GetDefaultDrawing then Paint;
end;

procedure TCellEditor.Paint;
begin
  
end;

function TCellEditor.GetAsBoolean: Boolean;
begin
  Result := StrToBool(Text);
end;

function TCellEditor.GetAsDateTime: TDateTime;
begin
  Result := StrToDateTime(Text);
end;

function TCellEditor.GetAsFloat: Double;
begin
  Result := StrToFloat(Text);
end;

function TCellEditor.GetAsInteger: Integer;
begin
  Result := StrToInt(Text);
end;

function TCellEditor.GetAsString: string;
begin
  Result := Text;
end;

procedure TCellEditor.SetAsBoolean(const Value: Boolean);
begin
  Text := BoolToStr(Value, True);
end;

procedure TCellEditor.SetAsDateTime(const Value: TDateTime);
begin
  Text := DateTimeToStr(Value);
end;

procedure TCellEditor.SetAsFloat(const Value: Double);
begin
  Text := FloatToStr(Value);
end;

procedure TCellEditor.SetAsInteger(const Value: Integer);
begin
  Text := IntToStr(Value);
end;

procedure TCellEditor.SetAsString(const Value: string);
begin
  Text := Value;
end;

function TCellEditor.GetDefaultDrawing: Boolean;
begin
  Result := True;
end;

procedure TCellEditor.SetInplaceEditor(const Value: Boolean);
begin
  FInplaceEditor := Value;
end;

procedure TCellEditor.SetEditorUpdating(const Value: Boolean);
begin
  FEditorUpdating := Value;
end;

procedure TCellEditor.WMGetDlgCode(var Message: TWMGetDlgCode);
begin
  Message.Result := DLGC_WANTARROWS or DLGC_WANTCHARS;
end;

{ TSmallButton }

constructor TSmallButton.Create(AOwner: TComponent);
begin
  inherited;
  FDown := False;
  FHover := False;
end;

procedure TSmallButton.SetDown(const Value: Boolean);
begin
  FDown := Value;
  Invalidate;
end;

procedure TSmallButton.SetHover(const Value: Boolean);
begin
	if FHover <> Value then
  begin
	  FHover := Value;
	  Invalidate;
  end;
end;

procedure TSmallButton.MouseDown(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if FCellEditor.Visible then FCellEditor.SetFocus; { focus editor }
  Down := True;
  if Assigned(FOnButtonDown) then FOnButtonDown(Self);
end;

procedure TSmallButton.MouseUp(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited;
  if FDown then
  begin
    Down := False;
    Invalidate;    
    if Assigned(FOnButtonClick) then FOnButtonClick(Self);
  end;
end;

procedure TSmallButton.Paint;
begin

end;

procedure TSmallButton.CMMouseEnter(var Message: TMessage);
begin
	inherited;
  if csDesigning in ComponentState then Exit;
  FHover := True;
  Invalidate;
end;

procedure TSmallButton.CMMouseLeave(var Message: TMessage);
begin
	inherited;
  FHover := False;
  Invalidate;
end;

procedure TSmallButton.WMEraseBkGnd(var Message: TWMEraseBkGnd);
begin
  Message.Result := 1;
end;

destructor TSmallButton.Destroy;
begin

  inherited;
end;

{ TSpinButtons }

constructor TSpinButtons.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FPressedButtons := [];
  FHoverButtons := [];
  FRepeatTimer := TTimer.Create(Self);
  FRepeatTimer.OnTimer := DoRepeatTimer;
  FRepeatTimer.Interval := sizFastInterval;
  FRepeatTimer.Enabled := False;
  FDelayTimer := TTimer.Create(Self);
  FDelayTimer.OnTimer := DoDelayTimer;
  FDelayTimer.Interval := sizSlowInterval;
  FDelayTimer.Enabled := False;
end;

destructor TSpinButtons.Destroy;
begin
  FRepeatTimer.Free;
  FDelayTimer.Free;
  inherited;
end;

procedure TSpinButtons.DoDelayTimer(Sender: TObject);
begin
  FRepeatTimer.Enabled := True;
end;

procedure TSpinButtons.DoRepeatTimer(Sender: TObject);
begin
  if Assigned(FOnSpin) then FOnSpin(Self, FPressedButtons); { spin value }
end;

procedure TSpinButtons.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited;
  if Y < Height div 2 then FPressedButtons := [sbUp] else FPressedButtons := [sbDown];
  FDelayTimer.Enabled := True;
  if Assigned(FOnSpin) then FOnSpin(Self, FPressedButtons);
  Invalidate;
end;

procedure TSpinButtons.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if Y < Height div 2	then FHoverButtons := [sbUp] else FHoverButtons := [sbDown];
  Invalidate;
end;

procedure TSpinButtons.MouseUp(Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
begin
  inherited;
  FPressedButtons := [];
  FRepeatTimer.Enabled := False;
  FDelayTimer.Enabled := False;
  Invalidate;
end;

procedure TSpinButtons.Paint;
var
  DrawFlags, State: Integer;
  Theme: THandle;
  UpButtonRect, DownButtonRect: TRect;
begin
  inherited;
  UpButtonRect := Rect(0, -1, ClientWidth, (ClientHeight div 2));
  DownButtonRect := Rect(0, (ClientHeight div 2), ClientWidth, ClientHeight);
	if IsThemed then
 	begin
    Theme := OpenThemeData(Handle, 'spin');
    if sbUp in FPressedButtons then State := 3 else if sbUp in FHoverButtons then State := 2 else State := 1;
    DrawThemeBackground(Theme, Canvas.Handle, 1, State, UpButtonRect, nil);
    if sbDown in FPressedButtons then State := 3 else if sbDown in FHoverButtons then State := 2 else State := 1;
    DrawThemeBackground(Theme, Canvas.Handle, 2, State, DownButtonRect, nil);
    CloseThemeData(Theme);
  end else
  begin { theme off }
    DrawFlags := DFCS_SCROLLUP or DFCS_ADJUSTRECT;
    if sbUp in FPressedButtons then DrawFlags := DrawFlags or DFCS_PUSHED;
    DrawFrameControl(Canvas.Handle, UpButtonRect, DFC_SCROLL, DrawFlags);
    DrawFlags := DFCS_SCROLLDOWN or DFCS_ADJUSTRECT;
    if sbDown in FPressedButtons then DrawFlags := DrawFlags or DFCS_PUSHED;
    DrawFrameControl(Canvas.Handle, DownButtonRect, DFC_SCROLL, DrawFlags);
  end;
end;

procedure TSpinButtons.CMMouseLeave(var Message: TMessage);
begin
  FHoverButtons := [];
  Invalidate;
end;

procedure TSpinButtons.WMEraseBkGnd(var Message: TWMEraseBkGnd);
begin
  Message.Result := 1;
end;

procedure TSpinButtons.SetHoverButtons(const Value: TSpinButtonSet);
begin
  if csDesigning in ComponentState then Exit;
  FHoverButtons := Value;
  Invalidate;
end;

procedure TSpinButtons.SetPressedButtons(const Value: TSpinButtonSet);
begin
  FPressedButtons := Value;
	if FPressedButtons <> [] then
  begin
    FDelayTimer.Enabled := True;
    if Assigned(FOnSpin) then FOnSpin(Self, FPressedButtons);
  end else
  begin
    FDelayTimer.Enabled := False;
    FRepeatTimer.Enabled := False;
  end;
  Invalidate;
end;

{ TTextualEditor }

constructor TTextualEditor.Create(AOwner: TComponent);
begin
  inherited;

end;

procedure TTextualEditor.CreateParams(var Params: TCreateParams);
const
  Styles: array [TAlignment] of DWORD = (ES_LEFT, ES_RIGHT, ES_CENTER);
begin
  inherited CreateParams(Params);
  CreateSubClass(Params, 'EDIT');
  Params.Style := Params.Style or (ES_AUTOHSCROLL or ES_AUTOVSCROLL)
  	or ES_MULTILINE or WS_CLIPCHILDREN or Styles[FAlignment];
  if PasswordChar <> #0 then Params.Style := Params.Style + ES_PASSWORD;
end;

procedure TTextualEditor.CreateWnd;
begin
  FCreating := True;
  try
    inherited CreateWnd;
  finally
    FCreating := False;
  end;
  if FPasswordChar <> #0 then
    SendMessage(Handle, EM_SETPASSWORDCHAR, Ord(FPasswordChar), 0);
  UpdateEditRect;
end;

procedure TTextualEditor.DoEnter;
begin
  inherited;
  if FAutoSelect then SelectAll;
end;

procedure TTextualEditor.DoExit;
begin
  inherited;

end;

procedure TTextualEditor.SetAsString(const Value: string);
begin
  Text := Value;
end;

procedure TTextualEditor.SelectAll;
begin
  SendMessage(Handle, EM_SETSEL, 0, -1);
end;

function TTextualEditor.GetEditRect: TRect;
begin
  Result := Rect(2 + FMargin, 0, ClientWidth - (1 + FMargin), ClientHeight + 1);
  case VerticalAlignment of
    vaTop:	begin
              Result.Top := FMargin;
              Result.Bottom := Result.Top + GetTextHeight;
            end;
		vaMiddle: begin
	              Result.Top := (ClientHeight - 1) div 2 - GetTextHeight div 2;
  	            Result.Bottom := Result.Top + GetTextHeight;
              end;
    vaBottom:	begin
                Result.Bottom := ClientHeight - FMargin;
                Result.Top := Result.Bottom - GetTextHeight;
              end;
  end;
  if ShowPreview then Result.Left := Result.Left + 2 + 20 + spaImageToText;
end;

procedure TTextualEditor.UpdateEditRect;
var
  r: TRect;
begin
  r := GetEditRect;
  SendMessage(Handle, EM_SETRECTNP, 0, LongInt(@r));
end;

function TTextualEditor.GetSelText: string;
var
  P: PChar;
  SelStart, Len: Integer;
begin
  SelStart := GetSelStart;
  Len := GetSelLength;
  SetString(Result, PChar(nil), Len);
  if Len <> 0 then
  begin
    P := StrAlloc(GetTextLen + 1);
    try
      GetTextBuf(P, StrBufSize(P));
      Move(P[SelStart], Pointer(Result)^, Len);
    finally
      StrDispose(P);
    end;
  end;
end;

procedure TTextualEditor.SetPasswordChar(const Value: Char);
begin
  if FPasswordChar <> Value then
  begin
    FPasswordChar := Value;
    if HandleAllocated then
    begin
      SendMessage(Handle, EM_SETPASSWORDCHAR, Ord(FPasswordChar), 0);
      SetTextBuf(PChar(Text));
    end;
  end;
end;

procedure TTextualEditor.SetReadOnly(const Value: Boolean);
begin
  if FReadOnly <> Value then
  begin 
    FReadOnly := Value; 
    SendMessage(Handle, EM_SETREADONLY, Ord(Value), 0); 
  end;
end;

procedure TTextualEditor.SetSelText(const Value: string);
begin
  SendMessage(Handle, EM_REPLACESEL, 0, Longint(PChar(Value)));
end;

procedure TTextualEditor.SetShowPreview(const Value: Boolean);
begin
  FShowPreview := Value;
  UpdateEditRect;
  Invalidate;
end;

function TTextualEditor.GetSelStart: Integer;
begin
  SendMessage(Handle, EM_GETSEL, Longint(@Result), 0);
end;

procedure TTextualEditor.SetSelStart(const Value: Integer);
begin
  SendMessage(Handle, EM_SETSEL, Value, Value);
end;

function TTextualEditor.GetSelLength: Integer;
var
	StartPos, EndPos: Integer;
begin
  SendMessage(Handle, EM_GETSEL, Longint(@StartPos), Longint(@EndPos));
  Result := EndPos - StartPos;
end;

procedure TTextualEditor.SetSelLength(const Value: Integer);
var
	StartPos, EndPos: Integer;
begin
  SendMessage(Handle, EM_GETSEL, Longint(@StartPos), Longint(@EndPos));
  EndPos := StartPos + Value;
  SendMessage(Handle, EM_SETSEL, StartPos, EndPos);
  SendMessage(Handle, EM_SCROLLCARET, 0, 0);
end;

procedure TTextualEditor.BeginEditing;
begin
  inherited;
  SelStart := Length(Text);
end;

procedure TTextualEditor.ClearValue;
begin
  Text := '';
end;

procedure TTextualEditor.KeyPress(var Key: Char);
begin
  inherited;
	if Key = #13 then Key := #0;
end;

procedure TTextualEditor.Paint;
begin
  inherited;

end;

procedure TTextualEditor.PaintPreview(ARect: TRect);
begin
  DoCustomPreviewDraw(ARect);
end;

function TTextualEditor.GetTextHeight: Integer;
var
  DC: HDC;
  Metrics: TTextMetric;
begin
  FCanvas.Font.Assign(Self.Font);
  DC := FCanvas.Handle;
  GetTextMetrics(DC, Metrics);
  ReleaseDC(0, DC);
  Result := Metrics.tmHeight;
end;

procedure TTextualEditor.CMTextChanged(var Message: TMessage);
begin
	inherited;
  if not EditorUpdating then
  begin
    DoChange;
    Invalidate;
  end;
end;

procedure TTextualEditor.WMSize(var Message: TWMSize);
begin
	inherited;
  UpdateEditRect;
end;

procedure TTextualEditor.DoCustomPreviewDraw(PreviewRect: TRect);
begin
  if Assigned(FOnCustomPreviewDraw) then FOnCustomPreviewDraw(Self, PreviewRect);
end;

procedure TTextualEditor.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if X <= 2 then Cursor := crReversedArrow else Cursor := crDefault;
end;

procedure TTextualEditor.MouseDown(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if X <= 2 then SelectAll;
end;

procedure TTextualEditor.CNCommand(var Message: TWMCommand);
begin
  if (Message.NotifyCode = EN_CHANGE) and not FCreating then DoChange;
end;

procedure TTextualEditor.CMFontChanged(var Message: TMessage);
begin
  inherited;
  UpdateEditRect;
end;

procedure TTextualEditor.WMPaint(var Message: TWMPaint);
var
  BorderRect, PreviewRect: TRect;
begin
  inherited;
  if not ShowPreview then Exit;
  BorderRect := ClientRect;
  Canvas.Brush.Color := clBlack;
  BorderRect.Left := BorderRect.Left + 1;
  BorderRect.Top := BorderRect.Top + 1;
  BorderRect.Bottom := BorderRect.Bottom - 1;
  BorderRect.Right := BorderRect.Left + 20;//sizPreview;
  Canvas.FrameRect(BorderRect);
  PreviewRect := BorderRect;
  InflateRect(PreviewRect, -1, -1);
  PaintPreview(PreviewRect);
end;

{ TCanvasCellEditor }

constructor TCanvasCellEditor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FCanvas := TControlCanvas.Create;
  TControlCanvas(FCanvas).Control := Self;
end;

destructor TCanvasCellEditor.Destroy;
begin
  FCanvas.Free;
  inherited Destroy;
end;

procedure TCanvasCellEditor.PaintWindow(DC: HDC);
begin
  FCanvas.Lock;
  try
    FCanvas.Handle := DC;
    try
      TControlCanvas(FCanvas).UpdateTextFlags;
      Paint;
    finally
      FCanvas.Handle := 0;
    end;
  finally
    FCanvas.Unlock;
  end;
end;

{ TCheckBoxEditor }

constructor TCheckBoxEditor.Create(AOwner: TComponent);
begin
  inherited;
  FDown := False;
  FHover := False;
  Color := clWindow;
  ParentColor := False;
end;

destructor TCheckBoxEditor.Destroy;
begin

  inherited;
end;

function TCheckBoxEditor.GetCheckBoxRect: TRect;
var
	r: TRect;
  p: TPoint;
  w: Integer;
begin
  r := ClientRect;
	InflateRect(r, 1, 1);
  if IsThemed then w := 13 else w := 11;
  p := TCalcProvider.PosInRect(w, w, 2, r, Alignment, VerticalAlignment);
  Result := Rect(p.X, p.Y, p.X + w, p.Y + w);
end;

function TCheckBoxEditor.GetAsBoolean: Boolean;
begin
  Result := FChecked;
end;

function TCheckBoxEditor.GetAsString: string;
begin
  Result := BoolToStr(FChecked, True);
end;

procedure TCheckBoxEditor.BeginEditing;
begin
  inherited;
  Refresh;
end;

procedure TCheckBoxEditor.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_SPACE then
  begin
	  FDown := True;
	  Invalidate;
  end;
end;

procedure TCheckBoxEditor.KeyUp(var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_SPACE then
  begin
	  FDown := False;
	  Checked := not Checked;
  end;
end;

procedure TCheckBoxEditor.MouseDown(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
	r: TRect;
begin
  inherited;
  if PtInRect(GetCheckBoxRect, Point(X, Y)) then
  begin
	  FDown := True;
	  r := GetCheckBoxRect;
	  InvalidateRect(Handle, @r, False);
  end;
end;

procedure TCheckBoxEditor.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if PtInRect(GetCheckBoxRect, Point(X, Y)) then Hover := True else Hover := False;
end;

procedure TCheckBoxEditor.MouseUp(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
var
	r: TRect;
begin
  inherited;
  if PtInRect(GetCheckBoxRect, Point(X, Y)) then Checked := not Checked;
  FDown := False;
	r := GetCheckBoxRect;
  InvalidateRect(Handle, @r, False);
end;

procedure TCheckBoxEditor.Paint;
var
	r: TRect;
begin
  Canvas.Brush.Color := Self.Color;
  Canvas.FillRect(ClientRect);
  r := ClientRect;
  InflateRect(r, 1, 1);
  TGraphicsProvider.DrawCheckBox(Handle, Canvas, r, Alignment, VerticalAlignment, Checked, (Grayed) or (FDown), FHover)
end;

procedure TCheckBoxEditor.SetAsBoolean(const Value: Boolean);
begin
  inherited;
  Checked := Value;
end;

procedure TCheckBoxEditor.SetAsString(const Value: string);
begin
  inherited;
  Checked := LowerCase(Value) = 'true';
end;

procedure TCheckBoxEditor.SetChecked(const Value: Boolean);
var
	r: TRect;
begin
  FChecked := Value;
  Text := BoolToStr(Value, True);
  DoChange;
  r := GetCheckBoxRect;
  InvalidateRect(Handle, @r, False);
end;

procedure TCheckBoxEditor.SetGrayed(const Value: Boolean);
begin
  FGrayed := Value;
end;

procedure TCheckBoxEditor.SetHover(const Value: Boolean);
var
	r: TRect;
begin
 	if FHover <> Value then
  begin
	  FHover := Value;
    r := GetCheckBoxRect;
    InvalidateRect(Handle, @r, False);
  end;
end;

procedure TCheckBoxEditor.WMEraseBkGnd(var Message: TWMEraseBkGnd);
begin
  Message.Result := 1;
end;

procedure TCheckBoxEditor.CMMouseLeave(var Message: TMessage);
begin
  Hover := False;
end;

procedure TCheckBoxEditor.ClearValue;
begin
  Checked := False;
end;

function TCheckBoxEditor.GetDefaultDrawing: Boolean;
begin
  Result := False;
end;

{ TCustomButtonCellEditor }

constructor TCustomButtonCellEditor.Create(AOwner: TComponent);
begin
	inherited;
  FButton := GetButtonClass.Create(Self);
  FButton.CellEditor := Self;
  FPopupView := GetPopupViewClass.Create(Self);
  with FPopupView do
  begin
    FPopupView.Visible := False;
    OnDeactivate := DoDropDownDeactivate;
    OnInput := DoDropDownInput;
  end;
  with FButton do
  begin
    Parent := Self;
    Visible := False;
    OnButtonDown := DoButtonDown;
    OnButtonClick := DoButtonClick;
  end;
end;

procedure TCustomButtonCellEditor.CreateWnd;
begin
  inherited;
  UpdateEditRect;
end;

procedure TCustomButtonCellEditor.BeforeDrop;
begin

end;

procedure TCustomButtonCellEditor.BeginEditing;
begin
  inherited;
  FButton.Repaint;
end;

procedure TCustomButtonCellEditor.DoDropDownDeactivate(Sender: TObject);
begin
  FButton.Down := False;
end;

procedure TCustomButtonCellEditor.DoDropDownInput(Sender: TObject; Value: string);
begin
  { first close popup window }
  FPopupView.ClosePopup;  
  Text := Value;
  FButton.FHover := False;
  FButton.Down := False;
end;

function TCustomButtonCellEditor.GetEditRect: TRect;
begin
  Result := inherited GetEditRect;
  Result.Right := Result.Right - FButton.Width;
end;

function TCustomButtonCellEditor.GetPopupViewClass: TPopupViewClass;
begin
  Result := TPopupView;
end;

procedure TCustomButtonCellEditor.MouseDown(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
 	inherited;

end;

procedure TCustomButtonCellEditor.WMSize(var Message: TWMSize);
begin
	inherited;
  Repaint;
  SetWindowPos(FButton.Handle, HWND_TOP, ClientWidth - FButton.Width, 0, FButton.Width, Self.ClientHeight, SWP_SHOWWINDOW or SWP_NOREDRAW);
  FButton.Repaint;
end;

procedure TCustomButtonCellEditor.WMWindowPosChanged(
  var Message: TWMWindowPosChanged);
begin
	inherited;
  Repaint;
  FButton.Repaint;
end;

procedure TCustomButtonCellEditor.CMMouseEnter(var Message: TMessage);
begin
  if not(csDesigning in ComponentState) then FButton.Hover := True;
end;

procedure TCustomButtonCellEditor.CMMouseLeave(var Message: TMessage);
begin
  FButton.Hover := False;
end;

function TCustomButtonCellEditor.GetButtonClass: TSmallButtonClass;
begin
  Result := TExecuteButton;
end;

procedure TCustomButtonCellEditor.DoButtonClick(Sender: TObject);
begin
  if Assigned(FOnButtonClick) then FOnButtonClick(Self);
end;

procedure TCustomButtonCellEditor.DoButtonDown(Sender: TObject);
begin

end;

{ TComboBoxEditor }

constructor TComboBoxEditor.Create(AOwner: TComponent);
begin
  inherited;
  FItemHeight := sizListItemHeight;
  FItemIndex := -1;
  FItems := TStringList.Create;
  FDropDownCount := 8;
end;

destructor TComboBoxEditor.Destroy;
begin
  FItems.Clear;
  FItems.Free;
  inherited;
end;

procedure TComboBoxEditor.BeforeDrop(var APoint: TPoint);
begin
  with FPopupView as TPopupList do
  begin
	 	Items := Self.Items;
    Images := Self.Images;
    ItemHeight := Self.ItemHeight;
    ShowImages := Images <> nil;
    Width := Self.Width;
		if Items.Count <= Self.DropDownCount then ClientHeight := Items.Count * Self.ItemHeight
			else ClientHeight := Self.DropDownCount * Self.ItemHeight;
  end;
end;

procedure TComboBoxEditor.DoPopupClose;
//var
//  FOldIndex: Integer;
begin
//  FOldIndex := FItemIndex;
  FItemIndex := TPopupList(FPopupView).ItemIndex;
//  if (Style = dsDropDownList) and (FOldIndex <> FItemIndex) then DoEdit(Text);
  inherited;
end;

function TComboBoxEditor.DoMouseWheelDown(Shift: TShiftState;
  MousePos: TPoint): Boolean;
begin
  Result := True;
  ItemIndex := ItemIndex + 1;
end;

function TComboBoxEditor.DoMouseWheelUp(Shift: TShiftState;
  MousePos: TPoint): Boolean;
begin
  Result := True;
  if ItemIndex > 0 then ItemIndex := ItemIndex - 1;
end;

function TComboBoxEditor.GetPopupViewClass: TPopupViewClass;
begin
  Result := TPopupList;
end;

procedure TComboBoxEditor.SetDropDownCount(const Value: Integer);
begin
  FDropDownCount := Value;
end;

procedure TComboBoxEditor.SetItemIndex(const Value: Integer);
begin
  FItemIndex := Value;
  if (Items.Count > 0) and (FItemIndex >= 0) and (FItemIndex < Items.Count) then
  begin
    Text := Items[FItemIndex];
  end;
end;

procedure TComboBoxEditor.SetItems(const Value: TStrings);
begin
  FItems.Assign(Value);
end;

procedure TComboBoxEditor.SetImages(const Value: TCustomImageList);
begin
  FImages := Value;
end;

procedure TComboBoxEditor.WMKeyDown(var Message: TWMKeyDown);
begin
  inherited;
  if FInplaceEditor then Exit;
  case Message.CharCode of
    VK_UP: ItemIndex := ItemIndex - 1;
    VK_DOWN: ItemIndex := ItemIndex + 1;
  end;
end;

procedure TComboBoxEditor.Clear;
begin
  Items.Clear;
end;

procedure TComboBoxEditor.SetItemHeight(const Value: Integer);
begin
  FItemHeight := Value;
end;

procedure TComboBoxEditor.PaintPreview(ARect: TRect);
var
	ImgTop, ImgLeft: Integer;
begin
	inherited;
  if Assigned(FImages) then
  begin
    case FVerticalAlignment of
      vaTop: ImgTop := 0;
      vaMiddle: ImgTop := ClientHeight div 2 - FImages.Height div 2;
      else ImgTop := ClientHeight - FImages.Height;
    end;
    ImgLeft := ((ARect.Right - ARect.Left) div 2) - FImages.Width div 2;
    FImages.Draw(Canvas, ImgLeft + ARect.Left, ImgTop, ItemIndex);
  end;
end;

procedure TComboBoxEditor.SetStyle(const Value: TDropDownStyle);
begin
  inherited;
  if Value = dsDropDownList then SetItemIndex(ItemIndex);
end;

{ TDatePickerEditor }

procedure TDatePickerEditor.BeforeDrop(var APoint: TPoint);
var
	y, m, d: Word;
begin
  inherited;
  with FPopupView as TDatePopup do
  begin
    DecodeDate(GetAsDateTime, y, m, d);
    Year := y;
    Month := m;
    Day := d;
    SelectedDate := GetAsDateTime;
  	Height := 163;
  	Width := 151;
    MonthNames := Self.MonthNames;
  end;
end;

constructor TDatePickerEditor.Create(AOwner: TComponent);
begin
  inherited;
  AsDateTime := Today;
  FMonthNames := TStringList.Create;
end;

destructor TDatePickerEditor.Destroy;
begin
  FMonthNames.Free;
  inherited;
end;

function TDatePickerEditor.GetAsDateTime: TDateTime;
begin
	if (Text = '') or (Text = '0') then Result := Today else Result := StrToDate(Text);
end;

function TDatePickerEditor.GetPopupViewClass: TPopupViewClass;
begin
  Result := TDatePopup;
end;

procedure TDatePickerEditor.SetAsDateTime(const Value: TDateTime);
begin
  Text := DateToStr(Value);
end;

procedure TDatePickerEditor.SetEmptyText(const Value: string);
begin
  FEmptyText := Value;
  SetValueToText(Date);
end;

procedure TDatePickerEditor.SetMonthNames(const Value: TStrings);
begin
  FMonthNames.Assign(Value);
end;

procedure TDatePickerEditor.SetValueToText(SendValue: TDateTime);
begin
  
end;

{ TNumericEditor }

constructor TNumericEditor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle - [csSetCaption];
  FNullText := '';
  FOptions := [eoAllowFloat, eoAllowSigns];
  FPrecision := 2;
  FTextAfter := '';
  Value := 0;
end;

procedure TNumericEditor.CreateWnd;
begin
  inherited CreateWnd;
  SetValueToText(Value);
end;

function TNumericEditor.GetValidText(UnCheckedText: string; AllowFloat, AllowSigns: Boolean) : string;
var
  i: Integer;
  CanInc: Boolean;
  HaveDecimalSeparator: Boolean;
begin
  i := 1;
  CanInc := True;
  HaveDecimalSeparator := False;

  repeat
    if UnCheckedText[i] in ['0'..'9', DecimalSeparator, '-', '+', #8] then
    begin

      { Decimal Separator }
      if UnCheckedText[i] = DecimalSeparator then
      begin
        if (not AllowFloat)
          or (HaveDecimalSeparator) then
        begin
          Delete(UnCheckedText, i, 1);
          CanInc := False;
        end;
        if not HaveDecimalSeparator then HaveDecimalSeparator := True;
      end;

      { Signs }
      if (UnCheckedText[i] in ['-', '+']) then
      begin
        if (not AllowSigns) or (i > 1) then
        begin
          Delete(UnCheckedText, i, 1);
          CanInc := False;
        end;

      end;

      if CanInc then Inc(i) else if not CanInc then CanInc := not CanInc;

    end else Delete(UnCheckedText, i, 1)
  until i = Length(UnCheckedText) + 1;
  if (UnCheckedText = '-') or (UnCheckedText = '+') then UnCheckedText := '0';
  Result := UnCheckedText;
  { set using max and min }
  if (Max > 0) and (StrToFloat(Result) > Max) then Result := FloatToStr(Max);
  if (StrToFloat(Result) < Min) then Result := FloatToStr(Min);
end;

function TNumericEditor.GetValue: Double;
var
  ValidText: string;
begin
  if Text = '' then Result := 0 else
  begin
    ValidText := GetValidText(Text, eoAllowFloat in FOptions, eoAllowSigns in FOptions);
    if ValidText = '' then ValidText := '0';
    Result := StrToFloat(ValidText);
  end;
end;

procedure TNumericEditor.SetOptions(const Value: TEditOptions);
begin
  FOptions := Value;
end;

procedure TNumericEditor.SetPrecision(Value: Integer);
begin
  FPrecision := Value;
  SetValueToText(Self.Value);
end;

procedure TNumericEditor.SetNullText(const Value: TCaption);
begin
  FNullText := Value;
  SetValueToText(0);
end;

procedure TNumericEditor.SetValue(Value: Double);
begin
  SetValueToText(Value);
end;

procedure TNumericEditor.KeyPress(var Key: Char);
begin
  if (eoAllowAll in FOptions) or (Key in [#3, #9, #22, #24]) then
	begin
  	inherited KeyPress(Key);
	  Exit; { Clipboard keys and tab key - #9 }
	end;

  if not (Key in ['0'..'9', DecimalSeparator, '-', '+', #8]) then Key := #0;

  { Decimal Separator }
  if Key = DecimalSeparator then
    if eoAllowFloat in FOptions then
    begin
      if (Pos(Key, Text) > 0) and (Pos(Key, SelText) = 0) then Key := #0;
    end else Key := #0;

  { Signs }
  if (Key = '-') or (Key = '+') then
    if eoAllowSigns in FOptions then
    begin
      if ((SelStart > 0) or (Pos('-', Text) > 0) or (Pos('+', Text) > 0))
        and ((Pos('-', SelText) = 0) and (Pos('+', SelText) = 0)) then Key := #0;
    end else Key := #0;

  if Key <> #0 then inherited KeyPress(Key);
end;

procedure TNumericEditor.CMPaste(var Msg: TMessage);
var
  ClientText, NewText, ClipboardText: string;
  OldSelStart: Integer;
  AllowFloat, AllowSigns: Boolean;
begin
  OldSelStart := SelStart;
  if Clipboard.HasFormat(CF_TEXT)
    then ClipboardText := Clipboard.AsText
      else ClipboardText := '';

  ClientText := Text;
  Delete(ClientText, SelStart + 1, SelLength);

  if (eoAllowFloat in FOptions)
    and (Pos(DecimalSeparator, ClientText) = 0)
      then AllowFloat := True
        else AllowFloat := False;

  if (eoAllowSigns in FOptions)
    and (SelStart = 0)
      then AllowSigns := True
        else AllowSigns := False;

  NewText := GetValidText(ClipboardText, AllowFloat, AllowSigns);

  Insert(NewText, ClientText, SelStart + 1);

  Text := ClientText;
  SelStart := OldSelStart;
end;

procedure TNumericEditor.WMKillFocus(var Msg: TWMKillFocus);
begin
  inherited;
  if not (eoAllowAll in FOptions) then SetValueToText(Value);
end;

procedure TNumericEditor.Assign(Source: TPersistent);
begin
  if Source is TNumericEditor then
  begin
    Max := TNumericEditor(Source).Max;
    Min := TNumericEditor(Source).Min;
    NullText := TNumericEditor(Source).NullText;
    Options := TNumericEditor(Source).Options;
    Precision := TNumericEditor(Source).Precision;
    Value := TNumericEditor(Source).Value;
  end
  else inherited Assign(Source);
end;

procedure TNumericEditor.SetValueToText(SendValue: Double);
begin
  if (SendValue = 0) and (FNullText <> '') then Text := FNullText else
  begin
    if (FPrecision > 0) and (eoAllowFloat in FOptions)
      then Text := FloatToStrF(SendValue, ffFixed, 18, Precision) + FTextAfter
        else Text := FloatToStr(SendValue) + FTextAfter;
  end;
end;

procedure TNumericEditor.SetTextAfter(const Value: TCaption);
begin
  FTextAfter := Value;
  if not (eoAllowAll in FOptions)
    then SetValueToText(Self.Value);
end;

procedure TNumericEditor.BeginEditing;
begin
	inherited;

end;

function TNumericEditor.GetAsFloat: Double;
begin
  Result := Value;
end;

procedure TNumericEditor.SetAsFloat(const Value: Double);
begin
  inherited;
  Self.Value := Value;
end;

{ TSpinEditor }

constructor TSpinEditor.Create(AOwner: TComponent);
begin
  inherited;
  FButtons := TSpinButtons.Create(Self);
  FButtons.CellEditor := Self;
  FButtons.Parent := Self;
  FButtons.Visible := True;
  FButtons.OnSpin := DoSpin;
  Precision := 0;
  Value := 0;
  FIncrement := 1;
end;

procedure TSpinEditor.CreateWnd;
begin
  inherited;
  UpdateButtonRect;
  FButtons.Repaint;
end;

destructor TSpinEditor.Destroy;
begin
  { av when deleting column } //FButtons.Free;
  inherited;
end;

function TSpinEditor.DoMouseWheelDown(Shift: TShiftState;
  MousePos: TPoint): Boolean;
begin
  inherited DoMouseWheelDown(Shift, MousePos);
  FButtons.PressedButtons := [sbDown];
  FButtons.PressedButtons := []; { spin 1x }
  Result := True;
end;

function TSpinEditor.DoMouseWheelUp(Shift: TShiftState;
  MousePos: TPoint): Boolean;
begin
  inherited DoMouseWheelUp(Shift, MousePos);
  FButtons.PressedButtons := [sbUp];
  FButtons.PressedButtons := [];
  Result := True;
end;

procedure TSpinEditor.DoSpin(Sender: TObject; Buttons: TSpinButtonSet);
begin
  if Buttons = [sbUp] then
  begin
    if (Max > 0) and (Value + FIncrement > Max) then Exit;
    Value := Value + FIncrement;
  end else
  begin
    if Value - FIncrement < Min then Exit;
    Value := Value - FIncrement;
  end;
end;

function TSpinEditor.GetEditRect: TRect;
begin
  Result := inherited GetEditRect;
  Result.Right := ClientWidth - FButtons.Width;
end;

procedure TSpinEditor.UpdateButtonRect;
var
  ScrollBarWidth: Integer;
begin
  ScrollBarWidth := GetSystemMetrics(SM_CXVSCROLL);
  if not HandleAllocated then Exit;
  if BorderStyle = bsSingle
    then SetWindowPos(FButtons.Handle, HWND_TOP, ClientWidth - FButtons.Width, 1, ScrollBarWidth,
      	  ClientHeight - 1, SWP_SHOWWINDOW or SWP_NOREDRAW)
    else SetWindowPos(FButtons.Handle, HWND_TOP, ClientWidth - FButtons.Width, 0, ScrollBarWidth,
      	  ClientHeight + 1, SWP_SHOWWINDOW or SWP_NOREDRAW)
end;

procedure TSpinEditor.WMKeyDown(var Message: TWMKeyDown);
begin
  inherited;
  if FInplaceEditor then Exit;
  case Message.CharCode of
    VK_UP: FButtons.PressedButtons := [sbUp];
    VK_DOWN: FButtons.PressedButtons := [sbDown];
  end;
end;

procedure TSpinEditor.WMKeyUP(var Message: TWMKeyUP);
begin
  inherited;
  if FInplaceEditor then Exit;
  FButtons.PressedButtons := [];
end;

procedure TSpinEditor.WMSize(var Message: TWMSize);
begin
  inherited;
  UpdateButtonRect;
  FButtons.Repaint;
end;

procedure TSpinEditor.BeginEditing;
begin
  inherited;
  FButtons.Repaint;
end;

procedure TSpinEditor.CMMouseEnter(var Message: TMessage);
begin
  FButtons.HoverButtons := [sbUp, sbDown];
end;

procedure TSpinEditor.CMMouseLeave(var Message: TMessage);
begin
  FButtons.HoverButtons := [];
end;

procedure TSpinEditor.WMWindowPosChanged(
  var Message: TWMWindowPosChanged);
begin
  inherited;
  Repaint;
  FButtons.Repaint;
end;

procedure TSpinEditor.SetIncrement(const Value: Double);
begin
  FIncrement := Value;
end;

function TSpinEditor.GetAsFloat: Double;
begin
  Result := Value;
end;

function TSpinEditor.GetAsInteger: Integer;
begin
  Result := Round(Value);
end;

procedure TSpinEditor.SetAsFloat(const Value: Double);
begin
  Self.Value := Value;
end;

procedure TSpinEditor.SetAsInteger(const Value: Integer);
begin
  Self.Value := Value;
end;

{ TColorPickerEditor }

constructor TColorPickerEditor.Create(AOwner: TComponent);
begin
  inherited;
  FShowPreview := True;
  SelectedColor := clWhite;
end;

function TColorPickerEditor.GetSelectedColor: TColor;
begin
  if AsString = '' then Result := clNone else
    case WebColorFormat of
      True: Result := GetColorFromHTML(AsString);
      else Result := StringToColor(AsString);
    end;
end;

procedure TColorPickerEditor.SetSelectedColor(const Value: TColor);
begin
  if Value = clNone then
  begin
    AsString := '';
  end else
    case WebColorFormat of
      True: AsString := HTMLColorToString(Value);
      False: AsString := ColorToString(Value);
    end;
  Invalidate;
end;

procedure TColorPickerEditor.BeforeDrop(var APoint: TPoint);
begin
  inherited;
  with FPopupView as TColorPopup do
  begin
    Font.Assign(Self.Font);
    SelectedColor := Self.SelectedColor;
    WebColorFormat := Self.WebColorFormat;
    Width := 213;
    Height := 151;
  end;
end;

function TColorPickerEditor.GetPopupViewClass: TPopupViewClass;
begin
  Result := TColorPopup;
end;

procedure TColorPickerEditor.SetWebColorFormat(const Value: Boolean);
begin
  if FWebColorFormat <> Value then
  begin
    FWebColorFormat := Value;
  end;
end;

procedure TColorPickerEditor.PaintPreview(ARect: TRect);
begin
  with Canvas do
  begin
    if AsString <> '' then
    begin
      Brush.Color := SelectedColor;
      FillRect(ARect);
    end else
    begin
      Brush.Color := clWhite;
      FillRect(ARect);
      Pen.Color := clRed;
      MoveTo(ARect.Left, ARect.Top);
      LineTo(ARect.Right, ARect.Bottom);
      MoveTo(ARect.Left, ARect.Bottom - 1);
      LineTo(ARect.Right, ARect.Top - 1);
    end;
  end;
end;

{ TExecuteButton }

constructor TExecuteButton.Create(AOwner: TComponent);
begin
  inherited;
  Width := sizExecuteButton;
end;

procedure TExecuteButton.Paint;
var
  DrawFlags, State, X, Y: Integer;
  r: TRect;
begin
	if IsThemed then
 	begin
    Brush.Color := Self.Color;
    Canvas.FillRect(ClientRect);
    if Down then State := 3 else if FHover then State := 2 else State := 1;
    r := ClientRect;
    InflateRect(r, 1, 1);
    ThemeRect(Handle, Canvas.Handle, r, teButton, 1, State);
  end else
  begin { theme off }
    with Canvas do
    begin
      if FDown then
      begin
        Brush.Color := clBtnFace;
        Pen.Color := clBtnShadow;
        Rectangle(ClientRect);
      end else
      begin
        DrawFlags := DFCS_ADJUSTRECT or DFCS_BUTTONPUSH;
        DrawFrameControl(Canvas.Handle, ClientRect, DFC_BUTTON, DrawFlags)
      end;
    end;
  end;
  if Assigned(FGlyph) then
  begin
    X := Width div 2 - FGlyph.Width div 2;
    Y := Height div 2 - FGlyph.Height div 2;
    TDrawProvider.ApplyBitmap(Canvas, X, Y, Glyph);
  end;
end;

{ TDropDownButton }

constructor TDropDownButton.Create(AOwner: TComponent);
begin
  inherited;
  Width := sizDropDownButton;
end;

procedure TDropDownButton.Paint;
var
  DrawFlags, State: Integer;
begin
	if IsThemed then
 	begin
    if Down then State := 3 else if FHover then State := 2 else State := 1;
    ThemeRect(Handle, Canvas.Handle, ClientRect, teComboBox, 1, State);
  end else
  begin { theme off }
    DrawFlags := DFCS_SCROLLCOMBOBOX or DFCS_ADJUSTRECT;
    with Canvas do
    begin
      if FDown then DrawFlags := DrawFlags or DFCS_PUSHED;
      DrawFrameControl(Canvas.Handle, ClientRect, DFC_SCROLL, DrawFlags)
    end;
  end;
end;

{ TPopupEditor }

procedure TPopupEditor.DoButtonDown(Sender: TObject);
var
	ScreenPoint: TPoint;
begin
  ScreenPoint := ClientToScreen(Point(- 1, ClientHeight));
  FPopupView.Font := Self.Font;
	with FPopupView do
  begin
  	Width := Self.Width;
    FPopupView.Text := Self.Text;
    BeforeDrop(ScreenPoint);
  	Popup(ScreenPoint.X, ScreenPoint.Y);
  end;
end;

procedure TPopupEditor.DoDropDownInput(Sender: TObject; Value: string);
begin
  DoPopupClose; { first set ItemIndex and then call OnChange }
  inherited;
end;

procedure TPopupEditor.DoPopupClose;
begin
  if Assigned(FOnPopupClose) then FOnPopupClose(Self);
end;

function TPopupEditor.GetButtonClass: TSmallButtonClass;
begin
  Result := TDropDownButton;
end;

function TPopupEditor.GetDefaultDrawing: Boolean;
begin
  Result := Style <> dsDropDownList;
end;

function TPopupEditor.GetEditRect: TRect;
begin
  if Style = dsDropDownList then Result := Rect(0, 0, 0, 0)
    else Result := inherited GetEditRect;
end;

procedure TPopupEditor.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited;
  
end;

procedure TPopupEditor.KeyPress(var Key: Char);
begin
  inherited;
  if Key = #27 then FPopupView.ClosePopup;
end;

procedure TPopupEditor.MouseDown(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
 	case Style of
    dsDropDown: inherited;
    dsDropDownList:	begin
											DoButtonDown(Self);
                      FButton.Down := True;
                    end;

  end;
end;

procedure TPopupEditor.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if Style = dsDropDownList then Cursor := crArrow else Cursor := crDefault;
end;

procedure TPopupEditor.Paint;
var
  R, RF, TextR: TRect;
begin
  if Style = dsDropDownList then
  begin
    R := Rect(0, 0, ClientWidth - FButton.Width, ClientHeight);
    with Canvas do
    begin             
      Font.Assign(Self.Font);
      if InplaceEditor then Pen.Color := clHighlight else Pen.Color := Self.Color;
      if Focused then
      begin
        Brush.Color := clHighlight;
        Font.Color := clHighlightText;
        Rectangle(R);
        RF := R;
        InflateRect(RF, -1, -1);
        if (not FHideFocus) and (not InplaceEditor) then TGraphicsProvider.DrawFocused(Canvas, RF);
      end else
      begin
        Brush.Color := Self.Color;
        FillRect(R);
      end;
      TextR := R;
      InflateRect(TextR, -Margin, -Margin);
      TextR.Left := TextR.Left + 2;
      if ShowPreview then TextR.Left := TextR.Left + 20 + 2 + spaImageToText;
      TGraphicsProvider.DrawWrapedTextRect(Canvas, TextR, Alignment, VerticalAlignment, False, Text);
    end;
  end;
end;

procedure TPopupEditor.SelectAll;
begin
  if Style = dsDropDown then inherited;
end;

procedure TPopupEditor.SetHideFocus(const Value: Boolean);
begin
  FHideFocus := Value;
  Invalidate;
end;

procedure TPopupEditor.SetStyle(const Value: TDropDownStyle);
begin
  FStyle := Value;
  case FStyle of
    dsDropDown:	begin
                  ReadOnly := False;
                  Cursor := crDefault;
                end;
    dsDropDownList:	begin
                      ReadOnly := True;
                      Cursor := crArrow;
                    end;
  end;
  UpdateEditRect;
end;

procedure TPopupEditor.VisibleChanging;
begin
  inherited;
  FPopupView.ClosePopup;
end;

{ TFontEditor }

constructor TFontEditor.Create(AOwner: TComponent);
begin
  inherited;
  Items.Assign(Screen.Fonts);
end;

procedure TFontEditor.BeforeDrop(var APoint: TPoint);
begin
  inherited;
  with FPopupView as TFontPopup do
  begin
    Items := Self.Items;
  end;
end;

function TFontEditor.GetPopupViewClass: TPopupViewClass;
begin
  Result := TFontPopup;
end;

procedure TFontEditor.PaintPreview(ARect: TRect);
begin
  TDisplayProvider.DrawFontPreview(Canvas, ARect, AsString);
  Canvas.Font.Assign(Font);
end;

{ TButtonEditor }

constructor TButtonEditor.Create(AOwner: TComponent);
begin
  inherited;
  FGlyph := Graphics.TBitmap.Create;
  with FButton as TExecuteButton do
  begin
    Glyph := Self.FGlyph;
  end;
  FTransparentColor := clNone;
end;

procedure TButtonEditor.ApplyTransparency;
begin
  if not(FGlyph.Empty) then
  begin
    FGlyph.Transparent := True;
    FGlyph.TransparentColor := FTransparentColor;
    FButton.Refresh;
  end;
end;

procedure TButtonEditor.SetGlyph(const Value: Graphics.TBitmap);
begin
  FGlyph.Assign(Value);
  ApplyTransparency;
end;

procedure TButtonEditor.SetTransparentColor(const Value: TColor);
begin
  FTransparentColor := Value;
  ApplyTransparency;
end;

{ TImagePathEditor }

constructor TImagePathEditor.Create(AOwner: TComponent);
begin
  inherited;
  FPictureDialog := TOpenPictureDialog.Create(Self);
end;

destructor TImagePathEditor.Destroy;
begin
  FPictureDialog.Free;
  inherited;
end;

procedure TImagePathEditor.DoButtonClick(Sender: TObject);
begin
  inherited;
  if FPictureDialog.Execute then Text := FPictureDialog.FileName;
end;

end.
