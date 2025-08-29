{
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

{$R Collection.res}

unit Collection;

interface

uses
	Windows, Classes, Messages, Types, Controls, Forms, ExtCtrls, Graphics,
  SharedCommon, ComCtrls, Dialogs, SysUtils, ThemesSupport, ShellApi, SharedDraw;

type
	TTaskbarPosition = (tpBottom, tpLeft, tpTop, tpRight);
  TAlertDirection = (adNone, adUp, adDown);
  TFlipKind = (fkNone, fkButton, fkHeaderAndButton); 

	THeaderStyle = (hsAuto, hsSolid, hsGradient, hsInverseGradient, hsFadeAway);

	TAlertView = class(TCustomControl)
  private
  	FAlertDirection: TAlertDirection;
    FAlignment: TAlignment;
    FCaption: TCaption;
    FCloseDelay: Integer;
    FDelayTimer: TTimer;
    FGlyph: TBitmap;
    FFixedHeight: Integer;
    FForegroundColor: TColor;
    FHeaderSize: Integer;
    FInProgress: Boolean;
    FPopupTimer: TTimer;
    FRealHeight: Integer;
    FSmallGlyph: TBitmap;
    FVerticalAlignment: TVerticalAlignment;
    FWordWrap: Boolean;
    FGlyphTransparentColor: TColor;
    function FindTaskbar(var ARect: TRect): Integer;
    function GetTaskbarRect: TRect;
    procedure RedrawBorder;
    procedure SetAlignment(const Value: TAlignment);
    procedure SetCaption(const Value: TCaption);
    procedure SetCloseDelay(const Value: Integer);
    procedure SetGlyph(const Value: TBitmap);
    procedure SetHeaderSize(const Value: Integer);
    procedure SetSmallGlyph(const Value: TBitmap);
    procedure SetForegroundColor(const Value: TColor);
    procedure SetVerticalAlignment(const Value: TVerticalAlignment);
    procedure SetWordWrap(const Value: Boolean);
    procedure SetGlyphTransparentColor(const Value: TColor);
  protected
    procedure CreateParams(var Params: TCreateParams); override;
    procedure CreateWnd; override;
    procedure DoDelayTimer(Sender: TObject);
    procedure DoPopupTimer(Sender: TObject);
    procedure Paint; override;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure WMEraseBkGnd(var Message: TWMEraseBkGnd); message WM_ERASEBKGND;
    procedure WMNCPaint(var Message: TMessage); message WM_NCPAINT;
    procedure WMSize(var Message: TWMSize); message WM_SIZE;
  public
  	constructor Create(AOwner: TComponent); override;
  	procedure Popup;
  published
  	property Alignment: TAlignment read FAlignment write SetAlignment;
  	property Caption: TCaption read FCaption write SetCaption;
    property CloseDelay: Integer read FCloseDelay write SetCloseDelay;
    property Font;
    property ForegroundColor: TColor read FForegroundColor write SetForegroundColor;
  	property HeaderSize: Integer read FHeaderSize write SetHeaderSize;
  	property Glyph: TBitmap read FGlyph write SetGlyph;
    property GlyphTransparentColor: TColor read FGlyphTransparentColor write SetGlyphTransparentColor;
  	property SmallGlyph: TBitmap read FSmallGlyph write SetSmallGlyph;
    property Text;
    property VerticalAlignment: TVerticalAlignment read FVerticalAlignment write SetVerticalAlignment;
		property WordWrap: Boolean read FWordWrap write SetWordWrap;

    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDock;
    property OnEndDrag;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDock;
    property OnStartDrag;
  end;

	TViewMargins = class(TPersistent)
  private
    FBottom: Integer;
    FTop: Integer;
    FRight: Integer;
    FLeft: Integer;
    FOnChange: TNotifyEvent;
    procedure SetBottom(const Value: Integer);
    procedure SetLeft(const Value: Integer);
    procedure SetRight(const Value: Integer);
    procedure SetTop(const Value: Integer);
	protected
  	procedure DoChange;
  public
  	constructor Create;
  published
  	property Bottom: Integer read FBottom write SetBottom;
  	property Left: Integer read FLeft write SetLeft;
  	property Right: Integer read FRight write SetRight;
  	property Top: Integer read FTop write SetTop;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

	TFlipPanel = class(TScrollingWinControl)
	private
    FCanvas: TCanvas;
    FBorderStyle: TBorderStyle;
    procedure SetBorderStyle(const Value: TBorderStyle);
	protected
  	procedure Paint; virtual;
    procedure RedrawBorder;
    procedure WMNCPaint(var Message: TMessage); message WM_NCPAINT;
    procedure WMPaint(var Message: TWMPaint); message WM_PAINT;
	public
    constructor Create(AOwner: TComponent); override;
    procedure CollapseAll;
    procedure ExpandAll;
    property Canvas: TCanvas read FCanvas;
	published
  	property Align;
    property Anchors;
    property BorderStyle: TBorderStyle read FBorderStyle write SetBorderStyle;
    property Constraints;
  	property Font;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabStop;
    property Visible;
    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDock;
    property OnEndDrag;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDock;
    property OnStartDrag;
  end;

	TFlipView = class(TCustomControl)
  private
    FAdaptiveColors: Boolean;
    FCollapseGlyph: TBitmap;
    FExpandGlyph: TBitmap;
    FExpanded: Boolean;
    FHeaderColor: TColor;
    FHeaderHeight: Integer;
    FHeaderStyle: THeaderStyle;
    FHideGlyphs: Boolean;
    FMargins: TViewMargins;
    FMouseDown: Boolean;
    FOldHeight: Integer;
    FOldX: Integer;
    FOldY: Integer;
    FTransparentButtons: Boolean;
    FOnChange: TNotifyEvent;
    FFlipKind: TFlipKind;
  	function GetButtonRect: TRect;
  	function GetHeaderRect: TRect;
    procedure ResizeParentFlip(Delta: Integer);
    procedure SetAdaptiveColors(const Value: Boolean);
    procedure SetExpanded(const Value: Boolean);
    procedure SetHeaderColor(const Value: TColor);
    procedure SetHeaderHeight(const Value: Integer);
    procedure SetHeaderStyle(const Value: THeaderStyle);
    procedure SetMargins(const Value: TViewMargins);
    procedure SetCollapseGlyph(const Value: TBitmap);
    procedure SetExpandGlyph(const Value: TBitmap);
    procedure SetTransparentButtons(const Value: Boolean);
    procedure SetHideGlyphs(const Value: Boolean);
    procedure SetFlipKind(const Value: TFlipKind);
	protected
    procedure AdjustClientRect(var Rect: TRect); override;
    procedure CreateParams(var Params: TCreateParams); override;
    procedure DoChange; dynamic;
    procedure DoEnter; override;
    procedure DoExit; override;
    procedure DoMarginsChange(Sender: TObject);
    procedure DoBitmapsChange(Sender: TObject);
  	procedure DrawPlusButton(X, Y: Integer);
    procedure Paint; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure WMEraseBkGnd(var Message: TWMEraseBkGnd); message WM_ERASEBKGND;
    procedure WMSize(var Message: TWMSize); message WM_SIZE;
	public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure CollapseAll;
    procedure ExpandAll;
  published
  	property AdaptiveColors: Boolean read FAdaptiveColors write SetAdaptiveColors;
  	property Align;
    property Anchors;
    property Constraints;
    property Caption;
		property CollapseGlyph: TBitmap read FCollapseGlyph write SetCollapseGlyph;
    property Color;
  	property Expanded: Boolean read FExpanded write SetExpanded default True;
    property ExpandGlyph: TBitmap read FExpandGlyph write SetExpandGlyph;
  	property Font;
    property FlipKind: TFlipKind read FFlipKind write SetFlipKind;
    property HeaderColor: TColor read FHeaderColor write SetHeaderColor;
    property HeaderHeight: Integer read FHeaderHeight write SetHeaderHeight;
    property HeaderStyle: THeaderStyle read FHeaderStyle write SetHeaderStyle;
    property HideGlyphs: Boolean read FHideGlyphs write SetHideGlyphs;
    property Margins: TViewMargins read FMargins write SetMargins;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabStop;
    property TransparentButtons: Boolean read FTransparentButtons write SetTransparentButtons;
    property Visible;
    property OnClick;
    property OnContextPopup;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDock;
    property OnEndDrag;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDock;
    property OnStartDrag;
  end;

  TLinkView = class(TCustomControl)
  private
    FAutoSize: Boolean;
    FGlyph: TBitmap;
    FHover: Boolean;
    FGlyphTransparentColor: TColor;
    FTextDistance: Integer;
    FVertSpacing: Integer;
    procedure MakeAutoSize;
    procedure SetGlyph(const Value: TBitmap);
    procedure SetGlyphTransparentColor(const Value: TColor);
    procedure SetTextDistance(const Value: Integer);
    procedure SetVertSpacing(const Value: Integer);
  protected
    procedure CreateWnd; override;
    procedure DoEnter; override;
    procedure DoExit; override;
    procedure DoGlyphChange(Sender: TObject);
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure Paint; override;
    procedure RefreshText;
    procedure SetAutoSize(Value: Boolean); override;
    procedure CMEnabledChanged(var Message: TMessage); message CM_ENABLEDCHANGED;
	  procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure WMEraseBkGnd(var Message: TWMEraseBkGnd); message WM_ERASEBKGND;
	public
    constructor Create(AOwner: TComponent); override;
  published
    property Align;
    property Anchors;
    property AutoSize: Boolean read FAutoSize write SetAutoSize;
    property Caption;
    property Color;
    property Constraints;
    property DragCursor;
    property DragKind;
    property DragMode;
    property Enabled;
    property Font;
    property Glyph: TBitmap read FGlyph write SetGlyph;
    property GlyphTransparentColor: TColor read FGlyphTransparentColor write SetGlyphTransparentColor;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TextDistance: Integer read FTextDistance write SetTextDistance;
    property TabStop;
    property Visible;
    property VertSpacing: Integer read FVertSpacing write SetVertSpacing;
    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDock;
    property OnEndDrag;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDock;
    property OnStartDrag;
  end;

  TViewSplit = class(TSplitter)
  private
		FHandleBitmap: TBitmap;
		FVertHandleBitmap: TBitmap;
  protected
  	procedure Paint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;

  TButtonView = class(TCustomControl)
  private
  	FBufferBitmap: TBitmap;
    FImage: TBitmap;
    FDown: Boolean;
    FDownImage: TBitmap;
    FHoverImage: TBitmap;
    FHover: Boolean;
    FChecked: Boolean;
    FAutoCheck: Boolean;
    FTransparent: Boolean;
    FAlignment: TAlignment;
    FMargin: Integer;
    procedure SetImage(const Value: TBitmap);
    procedure SetDownImage(const Value: TBitmap);
    procedure SetHoverImage(const Value: TBitmap);
    procedure SetChecked(const Value: Boolean);
    procedure SetAutoCheck(const Value: Boolean);
    procedure SetTransparent(const Value: Boolean);
    procedure SetAlignment(const Value: TAlignment);
    procedure SetMargin(const Value: Integer);
  protected
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure DoImageChange(Sender: TObject);
  	procedure Paint; override;
	  procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure WMEraseBkGnd(var Message: TWMEraseBkGnd); message WM_ERASEBKGND;
  public
  	constructor Create(AOwner: TComponent); override;
  published
    property Align;
    property Alignment: TAlignment read FAlignment write SetAlignment;
    property Anchors;
    property AutoCheck: Boolean read FAutoCheck write SetAutoCheck;
    property AutoSize;
    property Caption;
    property Checked: Boolean read FChecked write SetChecked;
    property Color;
    property Constraints;
    property DownImage: TBitmap read FDownImage write SetDownImage;
    property DragCursor;
    property DragKind;
    property DragMode;
    property Enabled;
    property Font;
    property HoverImage: TBitmap read FHoverImage write SetHoverImage;
  	property Image: TBitmap read FImage write SetImage;
    property Margin: Integer read FMargin write SetMargin;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property Transparent: Boolean read FTransparent write SetTransparent;
    property Visible;
    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDock;
    property OnEndDrag;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDock;
    property OnStartDrag;
  end;

  THeaderView = class(TCustomControl)
  private
    FAdaptiveColors: Boolean;
    FGlyph: TBitmap;
    FHeaderMouseDown: Boolean;
    FHeaderSize: Integer;
    FHeaderFont: TFont;
    FHeaderColor: TColor;
    FBorderStyle: TBorderStyle;
    FOnGlyphClick: TNotifyEvent;
    FOnHeaderClick: TNotifyEvent;
    function GetGlyphPos: TPoint;
    function GetGlyphRect: TRect;
    procedure SetAdaptiveColors(const Value: Boolean);
    procedure SetBorderStyle(const Value: TBorderStyle);
    procedure SetGlyph(const Value: TBitmap);
    procedure SetHeaderSize(const Value: Integer);
    procedure SetHeaderFont(const Value: TFont);
    procedure SetHeaderColor(const Value: TColor);
	protected
    procedure AdjustClientRect(var Rect: TRect); override;
    procedure DoGlyphClick; dynamic;
    procedure DoHeaderClick; dynamic;
    procedure DoGlyphChange(Sender: TObject);
    procedure DoHeaderFontChange(Sender: TObject);
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
  	procedure Paint; override;
    procedure RedrawBorder;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure WMEraseBkGnd(var Message: TWMEraseBkGnd); message WM_ERASEBKGND;
    procedure WMNCPaint(var Message: TMessage); message WM_NCPAINT;
  public
  	constructor Create(AOwner: TComponent); override;
	published
    property AdaptiveColors: Boolean read FAdaptiveColors write SetAdaptiveColors;
  	property Align;
    property BorderStyle: TBorderStyle read FBorderStyle write SetBorderStyle;
    property Caption;
    property Constraints;
  	property Color;
    property Font;
    property Glyph: TBitmap read FGlyph write SetGlyph;
    property HeaderColor: TColor read FHeaderColor write SetHeaderColor;
    property HeaderFont: TFont read FHeaderFont write SetHeaderFont;
    property HeaderSize: Integer read FHeaderSize write SetHeaderSize;
    property ParentColor;
    property ParentFont;
    property TabStop;
    property Visible;
    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDock;
    property OnEndDrag;
    property OnGlyphClick: TNotifyEvent read FOnGlyphClick write FOnGlyphClick;
    property OnHeaderClick: TNotifyEvent read FOnHeaderClick write FOnHeaderClick;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDock;
    property OnStartDrag;
  end;

  TGlyphView = class(TGraphicControl)
  private
    FAutoSize: Boolean;
    FGlyph: TBitmap;
    FTransparent: Boolean;
    procedure ResizeGlyph;
    procedure SetGlyph(const Value: TBitmap);
    procedure SetAutoSize(const Value: Boolean); reintroduce;
    procedure SetTransparent(const Value: Boolean);
	protected
    procedure DoGlyphChange(Sender: TObject);
  	procedure Paint; override;
	public
    constructor Create(AOwner: TComponent); override;
	published
  	property Align;
    property AutoSize: Boolean read FAutoSize write SetAutoSize;
    property Constraints;
  	property Color;
    property Font;
    property Glyph: TBitmap read FGlyph write SetGlyph;
    property ParentColor;
    property ParentFont;
    property Transparent: Boolean read FTransparent write SetTransparent;
    property Visible;
    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDock;
    property OnEndDrag;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDock;
    property OnStartDrag;
  end;

  TGlyphButton = class(TCustomControl)
  private
    FDown: Boolean;
    FGlyph: TBitmap;
    FHover: Boolean;
    FTransparent: Boolean;
    procedure ApplyTransparency;
    procedure SetGlyph(const Value: TBitmap);
    procedure SetTransparent(const Value: Boolean);
	protected
    procedure CMEnabledChanged(var Message: TMessage); message CM_ENABLEDCHANGED;
	  procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure DoGlyphChange(Sender: TObject);
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
  	procedure Paint; override;
    procedure WMEraseBkgnd(var Message: TWmEraseBkgnd); message WM_ERASEBKGND;
	public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
	published
  	property Align;
    property Anchors;
    property Caption;
    property Constraints;
  	property Color;
    property Enabled;
    property Font;
    property Glyph: TBitmap read FGlyph write SetGlyph;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property TabOrder;
    property Transparent: Boolean read FTransparent write SetTransparent;
    property Visible;
    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDock;
    property OnEndDrag;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDock;
    property OnStartDrag;
  end;

implementation

{ TAlertView }

constructor TAlertView.Create(AOwner: TComponent);
begin
  inherited;
  Visible := csDesigning in ComponentState;
  ControlStyle := ControlStyle + [csAcceptsControls, csSetCaption, csReplicatable];
  FAlertDirection := adNone;
  FAlignment := taLeftJustify;
  FGlyph := TBitmap.Create;
  FCloseDelay := 5000;
  FFixedHeight := Height;                      
  FForegroundColor := clBlue;
  FHeaderSize := 19;
  FInProgress := False;
  FSmallGlyph := TBitmap.Create;
  FDelayTimer := TTimer.Create(Self);
  FDelayTimer.Enabled := False;
  FDelayTimer.OnTimer := DoDelayTimer;
  FDelayTimer.Interval := FCloseDelay;
  FPopupTimer := TTimer.Create(Self);
  FPopupTimer.Enabled := False;
  FPopupTimer.OnTimer := DoPopupTimer;
  FPopupTimer.Interval := 1;
  FVerticalAlignment := vaMiddle;
  FWordWrap := False;
  ParentColor := False;
  BorderWidth := 5;
  Color := clWindow;
  Height := 120;
  Width := 195;
end;

procedure TAlertView.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  with Params do
  	if not (csDesigning in ComponentState) then
    begin         
	    WndParent := GetDesktopWindow;
   	  Style := WS_CLIPSIBLINGS or WS_CHILD;
	 	  ExStyle := WS_EX_TOPMOST or WS_EX_TOOLWINDOW;
   	  WindowClass.Style := CS_DBLCLKS or CS_SAVEBITS and not(CS_HREDRAW or CS_VREDRAW);
	  end;
end;

procedure TAlertView.CreateWnd;
begin
  inherited;

end;

procedure TAlertView.RedrawBorder;
var
  DC: HDC;
  BR: HBRUSH;
  R: TRect;
begin
  DC := GetWindowDC(Handle);
  BR := CreateSolidBrush(ColorToRGB(clBtnFace));
  try
    GetWindowRect(Handle, R);
    OffsetRect(R, -R.Left, -R.Top);
    DrawEdge(DC, R, EDGE_RAISED, BF_RECT);
    InflateRect(R, -2, -2);
    FrameRect(DC, R, BR);
    InflateRect(R, -1, -1);
    DrawEdge(DC, R, EDGE_SUNKEN, BF_RECT);
  finally
    DeleteObject(BR);
    ReleaseDC(Handle, DC);
  end;
end;

procedure TAlertView.SetAlignment(const Value: TAlignment);
begin
  FAlignment := Value;
  Invalidate;
end;

procedure TAlertView.SetCaption(const Value: TCaption);
begin
  FCaption := Value;
  Invalidate;
end;

procedure TAlertView.SetCloseDelay(const Value: Integer);
begin
  FCloseDelay := Value;
  FDelayTimer.Interval := Value;
end;

procedure TAlertView.SetGlyph(const Value: TBitmap);
begin
  FGlyph.Assign(Value);
  FGlyph.TransparentColor := FGlyph.Canvas.Pixels[0, FGlyph.Height - 1];
  FGlyphTransparentColor := FGlyph.TransparentColor;
  Invalidate;
end;

procedure TAlertView.SetGlyphTransparentColor(const Value: TColor);
begin
  FGlyphTransparentColor := Value;
  FGlyph.TransparentColor := Value;
  Invalidate;
end;

procedure TAlertView.SetForegroundColor(const Value: TColor);
begin
  FForegroundColor := Value;
  Invalidate;
end;

procedure TAlertView.SetHeaderSize(const Value: Integer);
begin
  FHeaderSize := Value;
  Invalidate;
end;

procedure TAlertView.SetSmallGlyph(const Value: TBitmap);
begin
  FSmallGlyph.Assign(Value);
  FSmallGlyph.TransparentColor := FSmallGlyph.Canvas.Pixels[0, FSmallGlyph.Height - 1];
  Invalidate;
end;

procedure TAlertView.SetVerticalAlignment(const Value: TVerticalAlignment);
begin
  FVerticalAlignment := Value;
  Invalidate;
end;

procedure TAlertView.SetWordWrap(const Value: Boolean);
begin
  FWordWrap := Value;
  Invalidate;
end;

procedure TAlertView.DoDelayTimer(Sender: TObject);
begin
  FAlertDirection := adDown;
  FPopupTimer.Enabled := True;
end;

procedure TAlertView.DoPopupTimer(Sender: TObject);
var
	delta, h: Integer;
begin
  delta := GetTaskbarRect.Bottom - GetTaskbarRect.Top;
  case FAlertDirection of
    adUp:
      if Height + 5 >= FRealHeight then
      begin
        SetWindowPos(Handle, HWND_TOPMOST, (Screen.Width - Width) - 16,
          (Screen.Height - delta) - FRealHeight, Width, FRealHeight, SWP_SHOWWINDOW);
        FPopupTimer.Enabled := False;
        FDelayTimer.Enabled := True;
      end else
      begin
        h := Height + 5;
        SetWindowPos(Handle, HWND_TOPMOST, (Screen.Width - Width) - 16,
          (Screen.Height - delta) - h, Width, h, SWP_SHOWWINDOW);
      end;
    adDown:
      if Height <= 0 then
      begin
        FInProgress := False;
        FPopupTimer.Enabled := False;
        FDelayTimer.Enabled := False;
        ShowWindow(Handle, SW_HIDE);
        Height := FRealHeight;
        FAlertDirection := adNone;
      end else
      begin
        h := Height - 5;
        SetWindowPos(Handle, HWND_TOPMOST, (Screen.Width - Width) - 16,
          (Screen.Height - delta) - h, Width, h, SWP_SHOWWINDOW);
      end;
  end; { case }

end;

procedure TAlertView.CMTextChanged(var Message: TMessage);
begin
  Invalidate;
end;

procedure TAlertView.WMEraseBkGnd(var Message: TWMEraseBkGnd);
begin
  Message.Result := 1;
end;

procedure TAlertView.WMNCPaint(var Message: TMessage);
begin
  inherited;
  RedrawBorder;
end;

procedure TAlertView.WMSize(var Message: TWMSize);
begin
  //inherited;
end;

procedure TAlertView.Popup;
begin
  ShowWindow(Handle, SW_HIDE);
	if not (FAlertDirection = adNone) then
  begin
    Height := FRealHeight; { reset height }
	  FAlertDirection := adNone;
  end else FRealHeight := Height;

	FPopupTimer.Enabled := False;
 	FFixedHeight := Height;
  Height := 0;
  FAlertDirection := adUp;
  { enable showing timer }
  FPopupTimer.Enabled := True;
 	FInProgress := True;
end;

procedure TAlertView.Paint;
var
	i, d, X: Integer;
  r: Double;
begin
  inherited;
  if csDesigning in ComponentState then FFixedHeight := Height;
	with Canvas do
  begin
    Brush.Color := Color;

    for i := 0 to HeaderSize - 1 do
    begin
      r := Abs((HeaderSize div 2) - i);
      Pen.Color := TGraphicsProvider.BlendColor(Color, ForegroundColor, (r / HeaderSize) * 0.5);
      MoveTo(0, i);
      LineTo(ClientWidth, i);
    end;
   	d := FFixedHeight - HeaderSize;
    for i := HeaderSize to ClientHeight do
    begin
      r := Abs((d div 2) - i);
      Pen.Color := TGraphicsProvider.BlendColor(Color, ForegroundColor, (r / d) * 0.5);
      MoveTo(0, i);
      LineTo(ClientWidth, i);
    end;

    SmallGlyph.Transparent := True;
    Glyph.Transparent := True;
    if Assigned(SmallGlyph) then ApplyBitmap(Canvas, 2, 2, SmallGlyph);
    if Assigned(Glyph) then ApplyBitmap(Canvas, 10, FHeaderSize + ((d div 2) - (Glyph.Height div 2)), Glyph);
                                                     
    Font.Assign(Self.Font);
    X := 10 + FGlyph.Width + 10;
    TGraphicsProvider.DrawTextRect(Canvas, Rect(10 + FSmallGlyph.Width, 0, ClientWidth, HeaderSize), taLeftJustify, Caption);
    TGraphicsProvider.DrawWrapedTextRect(Canvas, Rect(X, HeaderSize, ClientWidth - 10, FFixedHeight), Alignment, VerticalAlignment, WordWrap, Text);
  end;
end;

function TAlertView.FindTaskbar(var ARect: TRect): Integer;
var
	AppData: TAppBarData;
begin
	AppData.Hwnd := FindWindow('Shell_TrayWnd', nil);
  AppData.cbSize := SizeOf(TAppBarData);
  if SHAppBarMessage(ABM_GETTASKBARPOS, AppData) = 0 then
    raise Exception.Create('SHAppBarMessage returned false when trying ' +
      'to find the Task Bar''s position');
  Result := AppData.uEdge;
  ARect := AppData.rc;
end;

function TAlertView.GetTaskbarRect: TRect;
var
  Rect: TRect;
begin
  case FindTaskBar(Rect) of
    ABE_BOTTOM:
    begin
    end;
    ABE_LEFT:
    begin
    end;
    ABE_RIGHT:
    begin
    end;
    ABE_TOP:
    begin
    end;
  end;
  Result := Rect;
end;

{ TViewMargins }

constructor TViewMargins.Create;
begin
  FBottom := 4;
  FLeft := 9;
  FRight := 8;
  FTop := 5;
end;

procedure TViewMargins.DoChange;
begin
  if Assigned(FOnChange) then FOnChange(Self);
end;

procedure TViewMargins.SetBottom(const Value: Integer);
begin
  FBottom := Value;
  DoChange;
end;

procedure TViewMargins.SetLeft(const Value: Integer);
begin
  FLeft := Value;
  DoChange;
end;

procedure TViewMargins.SetRight(const Value: Integer);
begin
  FRight := Value;
  DoChange;
end;

procedure TViewMargins.SetTop(const Value: Integer);
begin
  FTop := Value;
  DoChange;
end;

{ TFlipPanel }

constructor TFlipPanel.Create(AOwner: TComponent);
begin
	inherited;
  ControlStyle := ControlStyle + [csAcceptsControls, csSetCaption, csReplicatable];
  FCanvas := TControlCanvas.Create;
  TControlCanvas(FCanvas).Control := Self;
  BorderWidth := 2;
  FBorderStyle := bsSingle;
  ParentColor := False;
  Width := 200;
  Height := 300;
end;

procedure TFlipPanel.CollapseAll;
var
	i: Integer;
begin
	for i := 0 to ControlCount - 1 do
  	if Controls[i] is TFlipView then
		begin
		  TFlipView(Controls[i]).Expanded := False;
//		  TFlipView(Controls[i]).CollapseAll;
	  end;
end;

procedure TFlipPanel.ExpandAll;
var
	i: Integer;
begin
	for i := 0 to ControlCount - 1 do
  	if Controls[i] is TFlipView then
		begin
		  TFlipView(Controls[i]).Expanded := True;
			TFlipView(Controls[i]).ExpandAll;
  	end;
end;

procedure TFlipPanel.RedrawBorder;
var
  DC: HDC;
  R, R1: TRect;
  BR, BR2: HBRUSH;
begin
  DC := GetWindowDC(Handle);
  R := Rect(0, 0, Width, Height);
  GetWindowRect(Handle, R);
  OffsetRect(R, -R.Left, -R.Top);
  { drawing }
  case IsThemed of
    True:
    begin
		  R1 := R;
		  InflateRect(R1, -2, -2);
		  ExcludeClipRect(DC, r1.Left, r1.Top, r1.Right, r1.Bottom);
      ThemeRect(Handle, DC, R, teListView, 1, 0);
    end;
    False:
    begin
      BR := CreateSolidBrush(ColorToRGB(clGrayText));
      BR2:= CreateSolidBrush(ColorToRGB(clBtnFace));
      try
        FrameRect(DC, R, BR);
        R1 := R;
        InflateRect(R1, -1, -1);
        FrameRect(DC, R1, BR2);
      finally
        DeleteObject(BR);
        DeleteObject(BR2);
        ReleaseDC(Handle, DC);
      end;
    end;
  end;
end;

procedure TFlipPanel.WMNCPaint(var Message: TMessage);
begin
  inherited;
  if BorderStyle = bsSingle then RedrawBorder;
end;

procedure TFlipPanel.WMPaint(var Message: TWMPaint);
begin
  inherited;
  Paint;
end;

procedure TFlipPanel.SetBorderStyle(const Value: TBorderStyle);
begin
  FBorderStyle := Value;
  case FBorderStyle of
    bsNone: BorderWidth := 0;
    bsSingle: BorderWidth := 2;
  end;
end;

procedure TFlipPanel.Paint;
begin

end;

{ TFlipView }

constructor TFlipView.Create(AOwner: TComponent);
begin
  inherited;
  ControlStyle := [csAcceptsControls, csCaptureMouse, csClickEvents,
    csSetCaption, csDoubleClicks, csReplicatable];
  FAdaptiveColors := True;
  FExpanded := True;
  FFlipKind := fkHeaderAndButton;
  FHeaderColor := clBtnFace;
  FHeaderHeight := 18;
  FHeaderStyle := hsSolid;
  FHideGlyphs := False;
  FMargins := TViewMargins.Create;
  FMargins.OnChange := DoMarginsChange;
  FMouseDown := False;
  FOldHeight := 0;
  FExpandGlyph := TBitmap.Create;
  FExpandGlyph.LoadFromResourceName(HInstance, 'PLUS');
  FExpandGlyph.OnChange := DoBitmapsChange;
  FCollapseGlyph := TBitmap.Create;
  FCollapseGlyph.OnChange := DoBitmapsChange;
  FCollapseGlyph.LoadFromResourceName(HInstance, 'COLLAPSE');
  FTransparentButtons := False;
  ParentColor := False;
  Color := clWindow;
  Width := 200;
  Height := 200;
end;

destructor TFlipView.Destroy;
begin
  FExpandGlyph.Free;
  FCollapseGlyph.Free;
  inherited;
end;

procedure TFlipView.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  with Params do
  	if not (csDesigning in ComponentState) then	with WindowClass do Style := Style and not(CS_HREDRAW or CS_VREDRAW);
end;

procedure TFlipView.AdjustClientRect(var Rect: TRect);
begin
  inherited AdjustClientRect(Rect);
  Inc(Rect.Left, FMargins.Left);
  Inc(Rect.Top, FHeaderHeight + FMargins.Top);
  Dec(Rect.Right, FMargins.Right);
  Dec(Rect.Bottom, FMargins.Bottom);
end;

procedure TFlipView.ResizeParentFlip(Delta: Integer);
begin
  if Parent is TFlipView then
	begin
	  Parent.Height := Parent.Height + Delta;
    TFlipView(Parent).ResizeParentFlip(Delta);
	end;
end;

procedure TFlipView.SetAdaptiveColors(const Value: Boolean);
begin
  FAdaptiveColors := Value;
  Invalidate;
end;

procedure TFlipView.SetCollapseGlyph(const Value: TBitmap);
begin
  FCollapseGlyph.Assign(Value);
end;

procedure TFlipView.SetExpanded(const Value: Boolean);
var
	r: TRect;
begin
	if Value = FExpanded then Exit;
	case Value of
    False:	begin
              FOldHeight := Height;
              Height := FHeaderHeight + FMargins.Top;
              ResizeParentFlip(Height - FOldHeight);
						end;
    True:	begin
            ResizeParentFlip(FOldHeight - Height);
            Height := FOldHeight;
          end;
  end;
  FExpanded := Value;
  DoChange; { event }
  r := GetHeaderRect;
  r.Right := 18;
  InvalidateRect(Handle, @r, False);
end;

procedure TFlipView.SetExpandGlyph(const Value: TBitmap);
var
	r: TRect;
begin
  FExpandGlyph.Assign(Value);
  r := GetHeaderRect;
  InvalidateRect(Handle, @r, False);
end;

procedure TFlipView.SetHeaderColor(const Value: TColor);
var
	r: TRect;
begin
  FHeaderColor := Value;
  r := GetHeaderRect;
  InvalidateRect(Handle, @r, False);
end;

procedure TFlipView.SetHeaderHeight(const Value: Integer);
begin
  FHeaderHeight := Value;
  Realign;
  Invalidate;
end;

procedure TFlipView.SetHeaderStyle(const Value: THeaderStyle);
var
	r: TRect;
begin
  FHeaderStyle := Value;
  r := GetHeaderRect;
  InvalidateRect(Handle, @r, False);
end;

procedure TFlipView.SetMargins(const Value: TViewMargins);
begin
  FMargins := Value;
end;

procedure TFlipView.SetTransparentButtons(const Value: Boolean);
begin
  FTransparentButtons := Value;
  Invalidate;
end;

function TFlipView.GetButtonRect: TRect;
begin
  case IsThemed of
    True: with Result do
          begin
            Left := 4;
            Top := HeaderHeight div 2 - (FExpandGlyph.Height div 2) - 1;
            Right := Left + FExpandGlyph.Width;
            Bottom := Top + FExpandGlyph.Height;
          end;
    False:  with Result do
            begin
              Left := 4;
              Top := FHeaderHeight div 2 - 5;
              Right := Left + 9;
              Bottom := Top + 9;
            end;
  end;
end;

function TFlipView.GetHeaderRect: TRect;
begin
  Result := Rect(0, 0, ClientWidth, FHeaderHeight);
end;

procedure TFlipView.DoEnter;
begin
  inherited;

end;

procedure TFlipView.DoExit;
begin
  inherited;

end;

procedure TFlipView.DoBitmapsChange(Sender: TObject);
begin
  Invalidate;
end;

procedure TFlipView.DoChange;
begin
  if Assigned(FOnChange) then FOnChange(Self);
end;

procedure TFlipView.DoMarginsChange(Sender: TObject);
begin
  Invalidate;
  Realign;
end;

procedure TFlipView.DrawPlusButton(X, Y: Integer);
  procedure DrawThemedExpandingButton;
  begin
  	if TransparentButtons then
    begin
      FCollapseGlyph.Transparent := True;
      FCollapseGlyph.TransparentColor := FCollapseGlyph.Canvas.Pixels[0, FCollapseGlyph.Height - 1];
      FExpandGlyph.Transparent := True;
      FExpandGlyph.TransparentColor := FExpandGlyph.Canvas.Pixels[0, FExpandGlyph.Height - 1];
    end;
  	if Expanded then TDrawProvider.ApplyBitmap(Canvas, X, Y, FCollapseGlyph)
	    else TDrawProvider.ApplyBitmap(Canvas, X, Y, FExpandGlyph);
  end;
  procedure DrawClassicExpandingButton;
  begin
    with Canvas do
	  begin
	    Pen.Color := clGrayText;
	    Brush.Color := clBtnFace;
	    Rectangle(Rect(X, Y, X + 9, Y + 9));
	    Pen.Color := clWindowText;
	    MoveTo(X + 2, Y + 4);
	    LineTo(X + 7, Y + 4);
	    if not Expanded then
	    begin
	      MoveTo(X + 4, Y + 2);
	      LineTo(X + 4, Y + 7);
	    end;
    end;
  end;

begin
 	if (IsThemed)
  	then DrawThemedExpandingButton
   	else DrawClassicExpandingButton;
end;

procedure TFlipView.MouseDown(Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
begin
  inherited;
  FMouseDown := True;
  FOldX := X;
  FOldY := Y;
end;

procedure TFlipView.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  
end;

procedure TFlipView.MouseUp(Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
begin
  inherited;
  FMouseDown := False;
  if Button = mbLeft then
    case FFlipKind of
      fkButton: if (PtInRect(GetButtonRect, Point(X, Y)))
                          then Expanded := not Expanded;
      fkHeaderAndButton: if (PtInRect(GetHeaderRect, Point(X, Y)))
                          then Expanded := not Expanded;

    end;
end;

procedure TFlipView.Paint;
var
	r, tr, r1: TRect;
begin
	r := Rect(0, 0, ClientWidth, FHeaderHeight);
	with Canvas do
  begin
    Font.Assign(Self.Font);
    if FAdaptiveColors then
    begin
	    case IsThemed of
  	    True: if Parent is TFlipView then Brush.Color := Color else Brush.Color := TGraphicsProvider.BlendColor(clActiveCaption, Color, 0.73);
	      False: if Parent is TFlipView then Brush.Color := Color else Brush.Color := clBtnFace;
	    end;
    end else Brush.Color := FHeaderColor;
    case FHeaderStyle of
      hsAuto: if IsThemed
                then ThemeRect(Self.Handle, Handle, Rect(0, 0, ClientWidth, FHeaderHeight), 'explorerbar', 0, 1)
      				  else FillRect(Rect(0, 0, ClientWidth, FHeaderHeight));
      hsSolid: FillRect(Rect(0, 0, ClientWidth, FHeaderHeight));
      hsGradient: TGraphicsProvider.DrawGradient(Canvas, Rect(0, 0, ClientWidth, FHeaderHeight), Self.Color, Canvas.Brush.Color);
      hsInverseGradient: TGraphicsProvider.DrawGradient(Canvas, Rect(0, 0, ClientWidth, FHeaderHeight), Canvas.Brush.Color, Self.Color);
      hsFadeAway: TGraphicsProvider.DrawVertGradient(Canvas, Rect(0, 0, ClientWidth, FHeaderHeight), Canvas.Brush.Color, Self.Color);
    end;

    if Focused then
    begin
      r1 := Rect(0, 0, ClientWidth, FHeaderHeight);
      TGraphicsProvider.DrawFocused(Canvas, r1);
    end;

    Brush.Color := Color;
    FillRect(Rect(0, FHeaderHeight, ClientWidth, ClientHeight));
    Font.Style := [fsBold];

		tr := r;
    if not HideGlyphs then
    begin
      case IsThemed of
        True: DrawPlusButton(4, FHeaderHeight div 2 - (FExpandGlyph.Height div 2) - 1);
        False: DrawPlusButton(4, FHeaderHeight div 2 - 5);
      end;
      tr.Left := 18;
    end else tr.Left := 2;
	  TGraphicsProvider.DrawTextRect(Canvas, tr, taLeftJustify, Caption);
    if (csDesigning in ComponentState) and (Expanded) then
    begin
      Brush.Color := clBtnFace;
			r1 := Rect(FMargins.Left, FHeaderHeight + FMargins.Top, ClientWidth - FMargins.Right,
	      ClientHeight - FMargins.Bottom);
      InflateRect(r1, 1, 1);
      FrameRect(r1);
    end;
  end;
end;

procedure TFlipView.CMMouseLeave(var Message: TMessage);
begin

end;

procedure TFlipView.CMTextChanged(var Message: TMessage);
begin
	Invalidate;
end;

procedure TFlipView.WMEraseBkGnd(var Message: TWMEraseBkGnd);
begin
  Message.Result := 1;
end;

procedure TFlipView.WMSize(var Message: TWMSize);
begin
  inherited;
  if Height < FMargins.Top + FHeaderHeight then Height := FMargins.Top + FHeaderHeight;
end;

procedure TFlipView.ExpandAll;
var
	i: Integer;
begin
	if Expanded then
		for i := 0 to ControlCount - 1 do
		  if Controls[i] is TFlipView then
	  	begin
		    TFlipView(Controls[i]).Expanded := True;
				TFlipView(Controls[i]).ExpandAll;
		  end;
end;

procedure TFlipView.CollapseAll;
var
	i: Integer;
begin
	for i := 0 to ControlCount - 1 do
  	if Controls[i] is TFlipView then
		begin
		  TFlipView(Controls[i]).Expanded := False;
		  TFlipView(Controls[i]).CollapseAll;
	  end;
end;

procedure TFlipView.SetHideGlyphs(const Value: Boolean);
begin
  FHideGlyphs := Value;
  Invalidate;
end;

procedure TFlipView.SetFlipKind(const Value: TFlipKind);
begin
  FFlipKind := Value;
end;

{ TLinkView }

constructor TLinkView.Create(AOwner: TComponent);
begin
  inherited;
  ControlStyle := [csCaptureMouse, csClickEvents, csSetCaption, csDoubleClicks, csReplicatable];
  DoubleBuffered := True;
  FAutoSize := True;
  FGlyph := TBitmap.Create;
  FGlyph.OnChange := DoGlyphChange;
  FGlyphTransparentColor := clNone;
  FHover := False;
  FTextDistance := 2;
  FVertSpacing := 2;
  ParentColor := True;
end;

procedure TLinkView.CreateWnd;
begin
  inherited;
  if AutoSize then MakeAutoSize;
end;

procedure TLinkView.MakeAutoSize;
begin
  if HandleAllocated then
  begin
    if not FGlyph.Empty then
    begin
      with Canvas do
      begin
        Font.Assign(Self.Font);
        if FGlyph.Height > TextHeight(Caption) then Height := FGlyph.Height else Height := TextHeight(Caption);
        Width := FGlyph.Width + FTextDistance + TextWidth(Caption) + 1;
      end;
    end else
    begin
      Height := Canvas.TextHeight(Caption);
      Width := Canvas.TextWidth(Caption) + FTextDistance;
    end;
    Height := Height + FVertSpacing;
  end;
end;

procedure TLinkView.SetAutoSize(Value: Boolean);
begin
  FAutoSize := Value;
  if Value then MakeAutoSize;
end;

procedure TLinkView.SetGlyph(const Value: TBitmap);
begin
  FGlyph.Assign(Value);
  if FAutoSize then MakeAutoSize;
  Invalidate;
end;

procedure TLinkView.SetGlyphTransparentColor(const Value: TColor);
begin
  FGlyphTransparentColor := Value;
  FGlyph.TransparentColor := Value;
end;

procedure TLinkView.SetTextDistance(const Value: Integer);
begin
  FTextDistance := Value;
  Invalidate;
end;

procedure TLinkView.SetVertSpacing(const Value: Integer);
begin
  FVertSpacing := Value;
  Invalidate;
end;

procedure TLinkView.DoEnter;
begin
  inherited;
  Invalidate;
end;

procedure TLinkView.DoExit;
begin
  inherited;
  Invalidate;
end;

procedure TLinkView.DoGlyphChange(Sender: TObject);
begin
  if FAutoSize then MakeAutoSize;
  Invalidate;
end;

procedure TLinkView.CMEnabledChanged(var Message: TMessage);
begin
  RefreshText;
end;

procedure TLinkView.CMMouseEnter(var Message: TMessage);
begin
  if not(csDesigning in ComponentState) then
  begin
    FHover := True;
    RefreshText;
  end;
end;

procedure TLinkView.CMMouseLeave(var Message: TMessage);
begin
  if not(csDesigning in ComponentState) then
  begin
    FHover := False;
    RefreshText;
  end;
end;

procedure TLinkView.CMTextChanged(var Message: TMessage);
begin
  if FAutoSize then MakeAutoSize;
  Invalidate;
end;

procedure TLinkView.WMEraseBkGnd(var Message: TWMEraseBkGnd);
begin
  Message.Result := 1;
end;

procedure TLinkView.MouseDown(Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
begin
  inherited;
  Self.SetFocus;
  Invalidate;
end;

procedure TLinkView.Paint;
var
	X, Y: Integer;
  fr: TRect;
begin
  inherited;
	X := 0;
  with Canvas do
  begin
    Brush.Color := Self.Color;
    FillRect(ClientRect);
    if not(FGlyph.Empty) then
    begin
    	Y := (Height div 2) - (FGlyph.Height div 2);
      FGlyph.Transparent := True;
      TDrawProvider.DrawBitmap(Canvas, X, Y, FGlyph, Color);
      Inc(X, FGlyph.Width + FTextDistance);
    end;
    Font.Assign(Self.Font);
    if FHover then Font.Style := Font.Style + [fsUnderline];
    if not Enabled then Font.Color := clGrayText;
    TGraphicsProvider.DrawTextRect(Canvas, Rect(X, 0, Width, Height), taLeftJustify, Caption);
    fr := Rect(0, 0, Width, Height);
    if Focused then TGraphicsProvider.DrawFocused(Canvas, fr);
  end;
end;

procedure TLinkView.RefreshText;
var
  r: TRect;
begin
  if not(FGlyph.Empty) then r := Rect(FGlyph.Width + FTextDistance, 0, ClientWidth, ClientHeight) else r := ClientRect;
  InvalidateRect(Handle, @r, False);
end;

{ TViewSplit }

constructor TViewSplit.Create(AOwner: TComponent);
begin
  inherited;
  FHandleBitmap := TBitmap.Create;
  FHandleBitmap.LoadFromResourceName(HInstance, 'SPLITHANDLE');
  FHandleBitmap.Transparent := True;
  FHandleBitmap.TransparentColor := FHandleBitmap.Canvas.Pixels[0, FHandleBitmap.Height - 1];

  FVertHandleBitmap := TBitmap.Create;
  FVertHandleBitmap.LoadFromResourceName(HInstance, 'VERTSPLITHANDLE');
  FVertHandleBitmap.Transparent := True;
  FVertHandleBitmap.TransparentColor := FHandleBitmap.Canvas.Pixels[0, FHandleBitmap.Height - 1];
end;

destructor TViewSplit.Destroy;
begin
  FHandleBitmap.Free;
  FVertHandleBitmap.Free;
  inherited;
end;

procedure TViewSplit.Paint;
var
  FromColor, ToColor: TColor;
begin
//  inherited;
 	with Canvas do
  begin
    case IsThemed of
      True: if Parent is TFlipView then Brush.Color := Color else Brush.Color := TGraphicsProvider.BlendColor(clActiveCaption, Color, 0.73);
      False: if Parent is TFlipView then Brush.Color := Color else Brush.Color := clBtnFace;
    end;
    case IsThemed of
      True: begin
              FromColor := TGraphicsProvider.BlendColor(clHighlight, clGradientActiveCaption, 159);
              ToColor := GetSysColor(COLOR_HOTLIGHT);
            end;
      else begin
             FromColor := clBtnFace;
             ToColor := clGrayText;
           end;
    end;
    case Align of
      alTop, alBottom:
			begin
	      TGraphicsProvider.DrawGradient(Canvas, ClientRect, FromColor, ToColor);
		    Draw(Width div 2 - FHandleBitmap.Width div 2, Height div 2 - FHandleBitmap.Height div 2 - 1, FHandleBitmap);
			end
			else
			begin
	      TGraphicsProvider.DrawVertGradient(Canvas, ClientRect, FromColor, ToColor);
		    Draw(Width div 2 - FVertHandleBitmap.Width div 2 - 1, Height div 2 - FVertHandleBitmap.Height div 2, FVertHandleBitmap);
			end;
    end;
  end;
end;

{ TButtonView }

constructor TButtonView.Create(AOwner: TComponent);
begin
	inherited;
  FAlignment := taLeftJustify;
  FBufferBitmap := TBitmap.Create;
  FDown := False;
  FDownImage := TBitmap.Create;
  FDownImage.OnChange := DoImageChange;
  FHoverImage := TBitmap.Create;
  FHoverImage.OnChange := DoImageChange;
  FHover := False;
  FImage := TBitmap.Create;
  FImage.OnChange := DoImageChange;
  FMargin := 2;
  Width := 75;
  Height := 23;
end;

procedure TButtonView.DoImageChange(Sender: TObject);
begin
	if not FImage.Empty then
  begin
	  Width := FImage.Width;
  	Height := FImage.Height;
    FBufferBitmap.Width := Width;
    FBufferBitmap.Height := Height;
    Invalidate;
  end else
  begin
    Width := 75;
    Height := 23;
  end;
  if Transparent then
	  with Sender as TBitmap do
	  begin
	    Transparent := True;
	    TransparentColor := Canvas.Pixels[0, Height - 1];
	  end;
end;

procedure TButtonView.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited;
  if Button = mbLeft then
  begin
	  FDown := True;
	  Invalidate;
  end;
end;

procedure TButtonView.MouseUp(Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
begin
  inherited;
  FDown := False;
  if (Button = mbLeft)
  	and (PtInRect(ClientRect, Point(X, Y))) then
  begin
	  if FAutoCheck then Checked := not Checked;
  end;
  Invalidate;
end;

procedure TButtonView.SetAlignment(const Value: TAlignment);
begin
  FAlignment := Value;
  Invalidate;
end;

procedure TButtonView.SetAutoCheck(const Value: Boolean);
begin
  FAutoCheck := Value;
end;

procedure TButtonView.SetChecked(const Value: Boolean);
begin
  FChecked := Value;
  Invalidate;
end;

procedure TButtonView.SetDownImage(const Value: TBitmap);
begin
  FDownImage.Assign(Value);
end;

procedure TButtonView.SetHoverImage(const Value: TBitmap);
begin
  FHoverImage.Assign(Value);
end;

procedure TButtonView.SetImage(const Value: TBitmap);
begin
  FImage.Assign(Value);
end;

procedure TButtonView.SetMargin(const Value: Integer);
begin
  FMargin := Value;
  Invalidate;
end;

procedure TButtonView.SetTransparent(const Value: Boolean);
begin
  FTransparent := Value;
  DoImageChange(FImage);
  DoImageChange(FDownImage);
  DoImageChange(FHoverImage);
end;

procedure TButtonView.CMMouseEnter(var Message: TMessage);
begin
  FHover := True;
  Invalidate;
end;

procedure TButtonView.CMMouseLeave(var Message: TMessage);
begin
  FHover := False;
  Invalidate;
end;

procedure TButtonView.WMEraseBkGnd(var Message: TWMEraseBkGnd);
begin
	if not Transparent then Message.Result := 1;
end;

procedure TButtonView.Paint;
var
	r1: TRect;
  procedure DrawButtonText;
  var
    tr: TRect;
  begin
    Canvas.Font.Assign(Self.Font);
    tr := ClientRect;
    InflateRect(tr, -Margin, 0);
    TGraphicsProvider.DrawTextRect(Canvas, tr, Alignment, Caption);
  end;
begin
  inherited;
  if FImage.Empty then
	begin
    Canvas.Pen.Color := clGrayText;
    Canvas.Pen.Style := psDot;
    Canvas.Rectangle(ClientRect);
    DrawButtonText;
	  Exit;
	end;
	r1 := Rect(0, 0, FImage.Width, FImage.Height);
  FBufferBitmap.Canvas.CopyRect(r1, Canvas, r1);
  case (FDown) or (FChecked) of
    True: FBufferBitmap.Canvas.Draw(0, 0, FDownImage);
    False:
    begin
      if FHover then FBufferBitmap.Canvas.Draw(0, 0, FHoverImage)
      	else FBufferBitmap.Canvas.Draw(0, 0, FImage);
    end;
  end;
  Canvas.CopyRect(r1, FBufferBitmap.Canvas, r1);
  DrawButtonText;
end;

{ THeaderView }

constructor THeaderView.Create(AOwner: TComponent);
begin
  inherited;
  ControlStyle := [csAcceptsControls, csCaptureMouse, csClickEvents,
    csSetCaption, csDoubleClicks, csReplicatable];
  BorderWidth := 1;
  FAdaptiveColors := True;
  FHeaderFont := TFont.Create;
  FHeaderMouseDown := False;
  FHeaderSize := 24;
  FGlyph := TBitmap.Create;
  FGlyph.OnChange := DoGlyphChange;
  ParentColor := False;
  Color := clWindow;
  FHeaderColor := clHighlight;
  FHeaderFont.Size := 12;
  FHeaderFont.Color := clWindow;
  FHeaderFont.Name := 'Arial';
  FHeaderFont.Style := [fsBold];
  Width := 245;
  Height := 245;
end;

procedure THeaderView.SetAdaptiveColors(const Value: Boolean);
begin
  FAdaptiveColors := Value;
  Invalidate;
end;

procedure THeaderView.SetBorderStyle(const Value: TBorderStyle);
begin
  FBorderStyle := Value;
end;

procedure THeaderView.SetHeaderColor(const Value: TColor);
begin
  FHeaderColor := Value;
  Invalidate;
end;

function THeaderView.GetGlyphPos: TPoint;
begin
  with Result do
  begin
    X := ClientWidth - FGlyph.Width - 4;
    Y := FHeaderSize div 2 - FGlyph.Height div 2;
  end;
end;

function THeaderView.GetGlyphRect: TRect;
begin
  with GetGlyphPos do Result := Rect(X, Y, X + FGlyph.Width, Y + FGlyph.Height);
end;

procedure THeaderView.AdjustClientRect(var Rect: TRect);
begin
  inherited AdjustClientRect(Rect);
  Inc(Rect.Top, FHeaderSize);
end;

procedure THeaderView.CMTextChanged(var Message: TMessage);
var
	r: TRect;
begin
  if HandleAllocated then
  begin
  	r := Rect(0, 0, ClientWidth, HeaderSize);
    InvalidateRect(Handle, @r, False);
  end;
end;

procedure THeaderView.DoGlyphClick;
begin
  if Assigned(FOnGlyphClick) then FOnGlyphClick(Self);
end;

procedure THeaderView.DoHeaderClick;
begin
  if Assigned(FOnHeaderClick) then FOnHeaderClick(Self);
end;

procedure THeaderView.DoGlyphChange(Sender: TObject);
begin
  Invalidate;
  FGlyph.Transparent := True;
  FGlyph.TransparentColor := FGlyph.Canvas.Pixels[0, FGlyph.Height - 1];
end;

procedure THeaderView.DoHeaderFontChange(Sender: TObject);
begin
  Invalidate;
end;

procedure THeaderView.Paint;
var
	FromColor, ToColor: TColor;
  Pos: TPoint;
begin
  inherited;
  if IsThemed then
  begin
    if FAdaptiveColors then
    begin
      FromColor := TGraphicsProvider.BlendColor(clHighlight, clInactiveCaption, 112);
      ToColor := TGraphicsProvider.BlendColor(clActiveCaption, clBlack, 170);
    end else
    begin
      FromColor := FHeaderColor;
      ToColor := TGraphicsProvider.BlendColor(FHeaderColor, clBlack, 170);
    end;
		TGraphicsProvider.DrawGradient(Canvas, Rect(0, 0, ClientWidth, FHeaderSize), FromColor, ToColor);
  end else
  begin
    if FAdaptiveColors then
    begin
      Canvas.Brush.Color := clGrayText;
      Canvas.FillRect(ClientRect);
    end else
    begin
      FromColor := FHeaderColor;
      ToColor := TGraphicsProvider.BlendColor(FHeaderColor, clBlack, 170);
  		TGraphicsProvider.DrawGradient(Canvas, Rect(0, 0, ClientWidth, FHeaderSize), FromColor, ToColor);
    end;
  end;
	with Canvas do
  begin
    Font.Assign(FHeaderFont);
		TGraphicsProvider.DrawTextRect(Canvas, Rect(4, 0, ClientWidth, FHeaderSize), taLeftJustify, Caption);
		Brush.Color := Self.Color;
    FillRect(Rect(0, FHeaderSize, ClientWidth, ClientHeight));
    Pos := GetGlyphPos;
    if Assigned(FGlyph) then ApplyBitmap(Canvas, Pos.X, Pos.Y, FGlyph);
  end;
end;

procedure THeaderView.RedrawBorder;
var
  DC: HDC;
  R: TRect;
  BR: HBRUSH;
begin
	inherited;
  if BorderStyle = bsNone then
  begin
    BorderWidth := 0;
    Exit;
  end else BorderWidth := 1;
  DC := GetWindowDC(Handle);
  R := Rect(0, 0, Width, Height);
  GetWindowRect(Handle, R);
  OffsetRect(R, -R.Left, -R.Top);
  case IsThemed of
    True: BR := CreateSolidBrush(ColorToRGB(TGraphicsProvider.BlendColor(clActiveCaption, clBlack, 170)));
    else BR := CreateSolidBrush(ColorToRGB(clGrayText));
  end;
  FrameRect(DC, R, BR);
  DeleteObject(BR);
  ReleaseDC(Handle, DC);
end;

procedure THeaderView.SetGlyph(const Value: TBitmap);
begin
  FGlyph.Assign(Value);
end;

procedure THeaderView.SetHeaderFont(const Value: TFont);
begin
  FHeaderFont.Assign(Value);
  Invalidate;
end;

procedure THeaderView.SetHeaderSize(const Value: Integer);
begin
  FHeaderSize := Value;
  Invalidate;
end;

procedure THeaderView.WMEraseBkGnd(var Message: TWMEraseBkGnd);
begin
  Message.Result := 1;
end;

procedure THeaderView.WMNCPaint(var Message: TMessage);
begin
  RedrawBorder;
end;

procedure THeaderView.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited;
  if PtInRect(Rect(0, 0, ClientWidth, HeaderSize), Point(X, Y)) then
  begin
    FHeaderMouseDown := True;
  end;
end;

procedure THeaderView.MouseUp(Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
begin
  inherited;
  if PtInRect(Rect(0, 0, ClientWidth, HeaderSize), Point(X, Y)) and FHeaderMouseDown then
  begin
    DoHeaderClick;
    if Assigned(FGlyph) and PtInRect(GetGlyphRect, Point(X, Y)) then DoGlyphClick;
  end;
  FHeaderMouseDown := False;
end;

{ TGlyphView }

constructor TGlyphView.Create(AOwner: TComponent);
begin
  inherited;
  ControlStyle := ControlStyle + [csOpaque];
  FAutoSize := True;
  FGlyph := TBitmap.Create;
  FGlyph.OnChange := DoGlyphChange;
  FTransparent := False;
  Width := 100;
  Height := 100;
end;

procedure TGlyphView.DoGlyphChange(Sender: TObject);
begin
  Invalidate;
end;

procedure TGlyphView.Paint;
begin
  inherited;
  if (not Assigned(Glyph)) or (FGlyph.Empty) then
  begin
  	if csDesigning in ComponentState then
	  	with Canvas do
  	  begin
	      Pen.Color := clWindowText;
	      Pen.Style := psDash;
  	    Brush.Color := Color;
	      Rectangle(ClientRect);
	    end;
  end else
  	case FGlyph.PixelFormat of
      pf32bit:
        case FTransparent of
          True: ApplyBitmap(Canvas, 0, 0, FGlyph);
          False: DrawBitmap(Canvas, 0, 0, FGlyph, Color);
        end;
    	else Canvas.Draw(0, 0, FGlyph);
    end;
end;

procedure TGlyphView.ResizeGlyph;
begin
	if (FAutoSize) and (not FGlyph.Empty) then
  begin
    Width := FGlyph.Width;
    Height := FGlyph.Height;
  end;
end;

procedure TGlyphView.SetAutoSize(const Value: Boolean);
begin
  FAutoSize := Value;
  ResizeGlyph;
end;

procedure TGlyphView.SetGlyph(const Value: TBitmap);
begin
  FGlyph.Assign(Value);
  ResizeGlyph;
end;

procedure TGlyphView.SetTransparent(const Value: Boolean);
begin
  if FTransparent <> Value then
  begin
    if Value
      then ControlStyle := ControlStyle - [csOpaque]
        else ControlStyle := ControlStyle + [csOpaque];
    Invalidate;
  end;
  FTransparent := True;
end;

{ TGlyphButton }

constructor TGlyphButton.Create(AOwner: TComponent);
begin
  inherited;
  FDown := False;
  FGlyph := TBitmap.Create;
  FGlyph.OnChange := DoGlyphChange;
  FHover := False;
  FTransparent := False;
  Width := 75;
  Height := 23;
  ControlStyle := ControlStyle + [csSetCaption];
end;

destructor TGlyphButton.Destroy;
begin
  FGlyph.Free;
  FGlyph := nil;
  inherited;
end;

procedure TGlyphButton.DoGlyphChange(Sender: TObject);
begin
  Invalidate;
end;

procedure TGlyphButton.ApplyTransparency;
begin
  case FTransparent of
    True: begin
            FGlyph.TransparentColor := FGlyph.Canvas.Pixels[0, FGlyph.Height - 1];
            FGlyph.Transparent := True;
          end;
    False:  FGlyph.Transparent := False;
  end;
end;

procedure TGlyphButton.SetGlyph(const Value: TBitmap);
begin
  FGlyph.Assign(Value);
end;

procedure TGlyphButton.SetTransparent(const Value: Boolean);
begin
  FTransparent := Value;
  if FGlyph.Empty then Exit;
  ApplyTransparency;
  Invalidate;
end;

procedure TGlyphButton.CMEnabledChanged(var Message: TMessage);
begin
  inherited;
  Invalidate;
  ApplyTransparency;
end;

procedure TGlyphButton.CMMouseEnter(var Message: TMessage);
begin
  if not(csDesigning in ComponentState) then
  begin
    FHover := True;
    Invalidate;
  end;
end;

procedure TGlyphButton.CMMouseLeave(var Message: TMessage);
begin
  if not(csDesigning in ComponentState) then
  begin
    FHover := False;
    Invalidate;
  end;
end;

procedure TGlyphButton.CMTextChanged(var Message: TMessage);
begin
  Invalidate;
end;

procedure TGlyphButton.MouseDown(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  FDown := True;
  Invalidate;
end;

procedure TGlyphButton.MouseUp(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited;
  FDown := False;
  Invalidate;
end;

procedure TGlyphButton.Paint;
var
  r: TRect;
  X, Y, Index, Space: Integer;
  FBuffer: TBitmap;
begin
  inherited;
  FBuffer := TBitmap.Create;
  FBuffer.Width := Width;
  FBuffer.Height := Height;
  with FBuffer.Canvas do
  begin
    Brush.Color := Self.Color;
    FillRect(ClientRect);
    case IsThemed of
      True:
      begin
        if FHover then
        begin
          if FDown then Index := 3 else Index := 2;
        end else Index := 1;
        if not Enabled then Index := 4;
        ThemeRect(Self.Handle, FBuffer.Canvas.Handle, ClientRect, teButton, 1, Index);
      end;
      False:
      begin
        r := ClientRect;
        Brush.Color := clBtnFace;
        FillRect(r);
        if FDown and FHover then DrawEdge(Handle, r, EDGE_SUNKEN, BF_RECT) else DrawEdge(Handle, r, EDGE_RAISED, BF_RECT);
      end;
    end;
    Font.Assign(Self.Font);
    if not Enabled then Font.Color := clGrayText;
    if (Assigned(FGlyph)) and (not FGlyph.Empty) then
    begin
      if Caption = '' then Space := 0 else Space := 3;
      X := (ClientWidth div 2) - (FGlyph.Width + TextWidth(Caption) + Space) div 2;
      Y := (ClientHeight div 2) - (FGlyph.Height div 2);
      TDrawProvider.ApplyBitmap(FBuffer.Canvas, X, Y, FGlyph);
      Inc(X, FGlyph.Width + 3);
      TGraphicsProvider.DrawTextRect(FBuffer.Canvas, Rect(X, 0, ClientWidth, ClientHeight), taLeftJustify, Caption);
    end else
    begin
      TGraphicsProvider.DrawTextRect(FBuffer.Canvas, ClientRect, taCenter, Caption);
    end;
    Canvas.Draw(0,0, FBuffer);
    FBuffer.FreeImage;
    FBuffer.Free;
  end;
end;

procedure TGlyphButton.WMEraseBkgnd(var Message: TWmEraseBkgnd);
begin
  Message.Result := 1;
end;

end.
