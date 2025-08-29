{
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit PageView;    

interface

uses
	Windows, Classes, Messages, Types, Controls, Graphics, SharedCommon, ComCtrls, Dialogs,
  SysUtils, Collection, ImgList;
                                           
type
  TPageSheet = class;

  TTabDisplayMode = (tdTextOnly, tdGlyph, tdImageIndex);
  TBackgroundKind = (bkSolid, bkHorzGradient, bkVertGradient, bkInveseVertGradient);
  TPageOptions = set of (pgBoldActiveTab, pgCloseButton, pgTopBorder);
  TTabStyle = (tsClassic, tsFlat, tsOneNote, tsWhidbey);

  TPageCloseEvent = procedure (Sender: TObject; PageIndex: Integer; var Accept: Boolean) of object;
  TPageChangingEvent = procedure (Sender: TObject; PageIndex: Integer; var AllowChange: Boolean) of object;

  TPageView = class(TCustomControl)
  private
    FActivePage: TPageSheet;
    FActivePageIndex: Integer;
    FAdaptiveColors: Boolean;
    FBackgroundColor: TColor;
    FBackgroundKind: TBackgroundKind;
    FCloseBtnBitmap: TBitmap;
    FCloseBtnDown: Boolean;
    FCloseBtnHover: Boolean;
    FDownPageIndex: Integer;
    FHoverPageIndex: Integer;
    FImages: TCustomImageList;
    FIndent: Integer;
    FMargin: Integer;
    FMouseDownPage: TPageSheet;
    FOptions: TPageOptions;
    FPageList: TList;
    FShowTabs: Boolean;
    FSpacing: Integer;
    FTabHeight: Integer;
    FTabStyle: TTabStyle;
    FTopIndent: Integer;
    FOnChange: TNotifyEvent;
    FOnChanging: TPageChangingEvent;
    FOnPageClose: TPageCloseEvent;
    function GetPages(Index: Integer): TPageSheet;
    function GetPageSheetCount: Integer;
    procedure SetActivePage(const Value: TPageSheet);
    procedure SetActivePageIndex(const Value: Integer);
    procedure SetAdaptiveColors(const Value: Boolean);
    procedure SetBackgroundColor(const Value: TColor);
    procedure SetBackgroundKind(const Value: TBackgroundKind);
    procedure SetIndent(const Value: Integer);
    procedure SetMargin(const Value: Integer);
    procedure SetOptions(const Value: TPageOptions);
    procedure SetPages(Index: Integer; const Value: TPageSheet);
    procedure SetShowTabs(const Value: Boolean);
    procedure SetSpacing(const Value: Integer);
    procedure SetTabHeight(const Value: Integer);
    procedure SetTabStyle(const Value: TTabStyle);
    procedure SetTopIndent(const Value: Integer);
    procedure SetImages(const Value: TCustomImageList);
  protected
    function GetCloseBtnRect: TRect; virtual;
    function GetTabsSpacing: Integer; virtual;
    procedure AdjustClientRect(var Rect: TRect); override;
    procedure CreateParams(var Params: TCreateParams); override;
    procedure DoChange; dynamic;
    procedure DoChanging(PageIndex: Integer; var AllowChange: Boolean); dynamic;
    procedure DoPageClose(PageIndex: Integer; var Accept: Boolean); dynamic;
    { Draw Tabs }
    procedure DrawTab(r: TRect; Page: TPageSheet; Active, First: Boolean);
    procedure DrawClassicTab(r: TRect; Caption: string; TabColor: TColor; Glyph: TBitmap; Active, First: Boolean);
    procedure DrawFlatTab(r: TRect; Caption: string; TabColor: TColor; Glyph: TBitmap; Active, First: Boolean);
    procedure DrawOneNoteTab(r: TRect; Caption: string; TabColor: TColor; Glyph: TBitmap; Active, First: Boolean);
    procedure DrawWhidbeyTab(r: TRect; Caption: string; TabColor: TColor; Glyph: TBitmap; Active, First: Boolean);
    procedure DrawCloseButton(ARect: TRect);
    procedure GetChildren(Proc: TGetChildProc; Root: TComponent); override;
    procedure Paint; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure RefreshCloseButton;
    procedure RefreshTab(Index: Integer);
    procedure CMDesignHitTest(var Message: TCMDesignHitTest); message CM_DESIGNHITTEST;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure WMEraseBkGnd(var Message: TWMEraseBkGnd); message WM_ERASEBKGND;
  public
  	constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function GetTabAtPos(APoint: TPoint): TPageSheet;
    function GetTabRect(Index: Integer): TRect;
    function GetPageSheetIndex(Page: TPageSheet): Integer;
    function GetTabWidth(APage: TPageSheet): Integer;
    procedure AddPage(Page: TPageSheet; Insert: Boolean = True);
    procedure DeletePage(Page: TPageSheet);
    procedure SetPageSheetIndex(Page: TPageSheet; Index: Integer);
    property PageCount: Integer read GetPageSheetCount;
    property Pages[Index: Integer]: TPageSheet read GetPages write SetPages;
  published
    property ActivePage: TPageSheet read FActivePage write SetActivePage;
    property ActivePageIndex: Integer read FActivePageIndex write SetActivePageIndex;
    property AdaptiveColors: Boolean read FAdaptiveColors write SetAdaptiveColors;
    property Align;
    property Anchors;
    property BackgroundColor: TColor read FBackgroundColor write SetBackgroundColor;
    property BackgroundKind: TBackgroundKind read FBackgroundKind write SetBackgroundKind;
    property Canvas;
    property Color;
    property Constraints;
    property Ctl3D;
    property Enabled;
    property Font;
    property Hint;
    property Images: TCustomImageList read FImages write SetImages;
    property Indent: Integer read FIndent write SetIndent;
    property Margin: Integer read FMargin write SetMargin;
    property Options: TPageOptions read FOptions write SetOptions;
    property ParentColor;
    property ParentFont;
    property PopupMenu;
    property ShowHint;
    property ShowTabs: Boolean read FShowTabs write SetShowTabs;
    property Spacing: Integer read FSpacing write SetSpacing;
    property TabHeight: Integer read FTabHeight write SetTabHeight;
    property TabOrder;
    property TabStyle: TTabStyle read FTabStyle write SetTabStyle;
    property TabStop;
    property TopIndent: Integer read FTopIndent write SetTopIndent;
    property Visible;

    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseWheelDown;
    property OnMouseWheelUp;
    property OnMouseUp;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnChanging: TPageChangingEvent read FOnChanging write FOnChanging;
    property OnPageClose: TPageCloseEvent read FOnPageClose write FOnPageClose;
    property OnStartDrag;
  end;

  TPageSheet = class(TCustomControl)
  private
    FData: TObject;
    FGlyph: TBitmap;
    FMargin: Integer;
    FPageView: TPageView;
    FTabWidth: Integer;
    FTabColor: TColor;
    FTransparentColor: TColor;
    FImageIndex: TImageIndex;
    FDisplayMode: TTabDisplayMode;
    function GetPageSheetIndex: Integer;
    procedure SetGlyph(const Value: TBitmap);
    procedure SetMargin(const Value: Integer);
    procedure SetPageSheetIndex(const Value: Integer);
    procedure SetTabColor(const Value: TColor);
    procedure SetTabWidth(const Value: Integer);
    procedure SetTransparentColor(const Value: TColor);
    procedure SetImageIndex(const Value: TImageIndex);
    procedure SetDisplayMode(const Value: TTabDisplayMode);
  protected
    procedure AdjustClientRect(var Rect: TRect); override;
    procedure CreateWnd; override;
    procedure DoGlyphChange(Sender: TObject);
    procedure Paint; override;
    procedure ReadState(Reader: TReader); override;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure WMEraseBkGnd(var Message: TWMEraseBkGnd); message WM_ERASEBKGND;
  public
  	constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property PageView: TPageView read FPageView;
  published
    property Caption;
    property Color;
    property Data: TObject read FData write FData;
    property DisplayMode: TTabDisplayMode read FDisplayMode write SetDisplayMode;
    property Glyph: TBitmap read FGlyph write SetGlyph;
    property ImageIndex: TImageIndex read FImageIndex write SetImageIndex;
    property Margin: Integer read FMargin write SetMargin;
    property PageIndex: Integer read GeTPageSheetIndex write SetPageSheetIndex;
    property ParentColor;
    property ParentFont;
    property TabColor: TColor read FTabColor write SetTabColor;
    property TabWidth: Integer read FTabWidth write SetTabWidth;
    property TransparentColor: TColor read FTransparentColor write SetTransparentColor;
  end;

implementation

uses
  SharedDraw, Math, ExtCtrls, ThemesSupport;

var
  PageClassRegistered: Boolean = False;

{ TPageView }

constructor TPageView.Create(AOwner: TComponent);
begin
  inherited;
  if not PageClassRegistered then
  begin
    RegisterClass(TPageSheet);
    PageClassRegistered := True;
  end;
  ControlStyle := [csAcceptsControls, csClickEvents,
    csSetCaption, csDoubleClicks, csReplicatable];
  FAdaptiveColors := True;
  FBackgroundColor := clSilver;
  FBackgroundKind := bkSolid;
  FCloseBtnBitmap := TBitmap.Create;
  FCloseBtnBitmap.LoadFromResourceName(HInstance, 'CLOSEBTN');
  FCloseBtnBitmap.TransparentColor := clWhite;
  FCloseBtnBitmap.Transparent := True;
  FCloseBtnDown := False;
  FCloseBtnHover := False;
  FDownPageIndex := -1;
  FHoverPageIndex := -1;
  FIndent := 2;
  FMargin := 0;
  FOptions := [pgBoldActiveTab, pgCloseButton, pgTopBorder];
  FPageList := TList.Create;
  FShowTabs := True;
  FSpacing := 0;
  FTabHeight := 17;
  FTabStyle := tsWhidbey;
  FTopIndent := 3;
  Height := 250;
  Width := 300;
end;

destructor TPageView.Destroy;
begin

  inherited;
end;

procedure TPageView.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  with Params do
		with WindowClass do
      Style := Style and not(CS_VREDRAW);
end;

function TPageView.GetPageSheetCount: Integer;
begin
  Result := FPageList.Count;
end;

procedure TPageView.SetActivePage(const Value: TPageSheet);
var
  AOldIndex, ANewIndex: Integer;
  AllowChange: Boolean;
begin
  if csDestroying in ComponentState then Exit;
  if (Value = FActivePage) then Exit;
  if Assigned(FActivePage) then
  begin
    FActivePage.Hide;
    AOldIndex := FActivePage.PageIndex;
  end else AOldIndex := -1;
  if Assigned(Value) then
  begin
    AllowChange := True;
    if not(csLoading in ComponentState)
      then DoChanging(Value.PageIndex, AllowChange); { event }
    if (AllowChange = False) or (Value.PageView <> Self) then Exit;
    FActivePage := Value;
    FActivePage.Show;
    FActivePageIndex := FPageList.IndexOf(Value);
    FActivePage.BringToFront;
    ANewIndex := FActivePage.PageIndex;
    if ANewIndex >= 0 then RefreshTab(FActivePage.PageIndex);
  end else
  begin
    FActivePage := nil;
  end;
  if AOldIndex >= 0 then RefreshTab(AOldIndex);
  if not(csDestroying in ComponentState) then DoChange; { event }
end;

procedure TPageView.SetActivePageIndex(const Value: Integer);
begin
  FActivePageIndex := Value;
  if (FPageList.Count > 0) and (Value < FPageList.Count) then ActivePage := TPageSheet(FPageList[Value])
    else ActivePage := nil;
end;

procedure TPageView.SetMargin(const Value: Integer);
begin
  FMargin := Value;
  Realign;
  Invalidate;
end;

procedure TPageView.SetSpacing(const Value: Integer);
begin
  FSpacing := Value;
  Invalidate;
end;

procedure TPageView.AdjustClientRect(var Rect: TRect);
begin
  inherited AdjustClientRect(Rect);
  Inc(Rect.Top, FMargin);
  if ShowTabs then Inc(Rect.Top, FTabHeight + FTopIndent + 1);
  Inc(Rect.Left, FMargin);
  Dec(Rect.Right, FMargin);
  Dec(Rect.Bottom, FMargin);
end;

procedure TPageView.GetChildren(Proc: TGetChildProc; Root: TComponent);
var
  i: Integer;
begin
	{ this will save pages as childrens into dfm }
  for i := 0 to FPageList.Count - 1 do Proc(TPageSheet(FPageList[i]));
end;

function TPageView.GetCloseBtnRect: TRect;
const
  sizCloseButton = 16;
begin
  with Result do
  begin
    Left := ClientWidth - (sizCloseButton + 4);
    Right := Left + sizCloseButton;
    Top := (FTopIndent + TabHeight) div 2 - sizCloseButton div 2;
    Bottom := Top + sizCloseButton;
  end;                                          
end;

function TPageView.GetTabsSpacing: Integer;
begin
  Result := 0;
  case FTabStyle of
    tsClassic: Result := 0;
    tsFlat: Result := FTabHeight div 2;
    tsOneNote: Result := FTabHeight - 3;
    tsWhidbey: Result := FTabHeight - 7;
  end;
end;

procedure TPageView.DoChange;
begin
  if Assigned(FOnChange) then FOnChange(Self);
end;

procedure TPageView.DoChanging(PageIndex: Integer;
  var AllowChange: Boolean);
begin
  if Assigned(FOnChanging) then FOnChanging(Self, PageIndex, AllowChange);
end;

procedure TPageView.DoPageClose(PageIndex: Integer; var Accept: Boolean);
begin
  if Assigned(FOnPageClose) then FOnPageClose(Self, PageIndex, Accept);
end;

procedure TPageView.DrawClassicTab(r: TRect; Caption: string;
  TabColor: TColor; Glyph: TBitmap; Active, First: Boolean);
begin
  if Active then
  begin
    if AdaptiveColors then Canvas.Brush.Color := clBtnFace
      else Canvas.Brush.Color := TabColor;
    Canvas.FillRect(r);
    Canvas.Pen.Color := clWhite;
    Canvas.MoveTo(r.Left, r.Top);
    Canvas.LineTo(r.Left, r.Bottom);
    Canvas.Pen.Color := clBlack;
    Canvas.MoveTo(r.Right - 1, r.Top);
    Canvas.LineTo(r.Right - 1, r.Bottom + 1);
  end else
    if not First then                          
    begin
{      Canvas.Pen.Color := clGrayText;
      Canvas.MoveTo(r.Left, 2);
      Canvas.LineTo(r.Left, r.Bottom - 2);}
    end;
end;

procedure TPageView.DrawFlatTab(r: TRect; Caption: string;
  TabColor: TColor; Glyph: TBitmap; Active, First: Boolean);
var
  Distance: Integer;
begin
  if Odd(FTabHeight)
    then Distance := FTabHeight div 2
    else Distance := FTabHeight div 2;
  with Canvas do
  begin
    Pen.Color := GetColor(ceWhidbeyTabBorder);
    if AdaptiveColors then
    begin
      if Active then Brush.Color := clWindow else Brush.Color := clInactiveCaptionText;
    end else Brush.Color := TabColor;

    Polyline([Point(r.Left, r.Bottom),
      Point(r.Left + Distance, r.Top),
      Point(r.Right - Distance, r.Top),
      Point(r.Right, r.Bottom)]);
    Pen.Color := Brush.Color;
    Polygon([Point(r.Left + 1, r.Bottom),
      Point(r.Left + Distance, r.Top + 1),
      Point(r.Right - Distance - 1, r.Top + 1),
      Point(r.Right - 1, r.Bottom)]);
  end;                                  
end;

procedure TPageView.DrawOneNoteTab(r: TRect; Caption: string;
  TabColor: TColor; Glyph: TBitmap; Active, First: Boolean);
var
  Points: array[0..9] of TPoint;
  C: Integer;
begin
  with Canvas do
  begin
    Pen.Color := GetSysColor(COLOR_HOTLIGHT);

    { Border }
    if First or Active then
    begin
      Polyline([Point(r.Left, r.Bottom - 1),
        Point(r.Left + 1, r.Bottom - 1),       
        Point(r.Left + FTabHeight - 2, r.Top + 2),
        Point(r.Left + FTabHeight + 1, r.Top + 1),
        Point(r.Left + FTabHeight + 3, r.Top),
        Point(r.Right - 3, r.Top),
        Point(r.Right - 1, r.Top + 2),
        Point(r.Right - 1, r.Top + 4),
        Point(r.Right - 1, r.Bottom)]);
    end else
    begin                                             
      Polyline([
        Point(r.Left + FTabHeight - 3, r.Top + 3),
        Point(r.Left + FTabHeight - 0, r.Top + 1),
        Point(r.Left + FTabHeight + 4, r.Top),
        Point(r.Right - 3, r.Top),
        Point(r.Right - 1, r.Top + 2),
        Point(r.Right - 1, r.Top + 4),
        Point(r.Right - 1, r.Bottom)]);
    end;

    if First or Active then
    begin
      Points[0] := Point(r.Left + 1, r.Bottom);
      Points[1] := Point(r.Left + FTabHeight - 2, r.Top + 3);
      Points[2] := Point(r.Left + FTabHeight, r.Top + 2);
      Points[3] := Point(r.Left + FTabHeight + 3, r.Top);
      Points[4] := Point(r.Right - 2, r.Top + 1);
      Points[5] := Point(r.Right - 1, r.Top + 2);
      Points[6] := Point(r.Right - 1, r.Top + 5);
      Points[7] := Point(r.Right - 1, r.Bottom);
      C := 8;
    end else                                                
    begin
      Points[0] := Point(r.Left + FTabHeight - 3, r.Bottom - 1);
      Points[1] := Point(r.Left + FTabHeight - 3, r.Top + 4);
      Points[2] := Point(r.Left + FTabHeight - 2, r.Top + 3);
      Points[3] := Point(r.Left + FTabHeight, r.Top + 2);
      Points[4] := Point(r.Left + FTabHeight + 3, r.Top);
      Points[5] := Point(r.Right - 2, r.Top + 1);
      Points[6] := Point(r.Right - 1, r.Top + 2);
      Points[7] := Point(r.Right - 1, r.Top + 5);
      Points[8] := Point(r.Right - 1, r.Bottom);
      C := 9;
    end;
     
    with TGraphicsProvider do
    begin
      SetClipingPolygon(Canvas, Points, C);
      if TabColor <> clWindow then DrawGradient(Canvas, r, clWindow, TabColor) else
      begin
        Brush.Color := TabColor;
        FillRect(r);
      end;
      Pen.Color := clWindow;
      MoveTo(r.Left + 1, r.Bottom);
      LineTo(r.Left + FTabHeight - 2, r.Top + 3);
      LineTo(r.Left + FTabHeight + 1, r.Top + 2);
      LineTo(r.Left + FTabHeight + 2, r.Top + 1);
      LineTo(r.Right - 2, r.Top + 1);
      if Active then Pen.Color := clWindow else Pen.Color := RGB(177, 166, 241);
      MoveTo(r.Right - 3, r.Top + 1);
      LineTo(r.Right - 2, r.Top + 2);
      LineTo(r.Right - 2, r.Bottom);
      SetClipingRect(Canvas, ClientRect);
    end;

  end;
end;

procedure TPageView.DrawTab(r: TRect; Page: TPageSheet; Active, First: Boolean);
var
  r1: Trect;
  Y: Integer;
begin
  case FTabStyle of
    tsClassic: DrawClassicTab(r, Caption, Page.TabColor, Page.Glyph, Active, First);
    tsFlat: DrawFlatTab(r, Caption, Page.TabColor, Page.Glyph, Active, First);
    tsOneNote: DrawOneNoteTab(r, Caption, Page.TabColor, Page.Glyph, Active, First);
    tsWhidbey: DrawWhidbeyTab(r, Caption, Page.TabColor, Page.Glyph, Active, First);
  end;
  with Canvas do
  begin
    Font.Assign(Self.Font);
    r1 := r;
    case FTabStyle of
      tsClassic:
        begin
          if not Active then Font.Color := clGrayText;
          r1.Left := r1.Left + 6;
        end;
      tsWhidbey, tsOneNote: r1.Left := r1.Left + FTabHeight - 6;
      tsFlat: r1.Left := r1.Left;
    end;
    case Page.DisplayMode of
      tdGlyph:
        if not Page.Glyph.Empty then
        begin
          Y := r.Top + FTabHeight div 2 - Page.Glyph.Height div 2;
          TDrawProvider.ApplyBitmap(Canvas, r1.Left + 4, Y, Page.Glyph);
          r1.Left := r1.Left + Page.Glyph.Width;
        end;
      tdImageIndex:
        if (Assigned(Images)) and (Page.ImageIndex > -1) and (Page.ImageIndex < Images.Count) then
        begin
          Y := r.Top + FTabHeight div 2 - Images.Height div 2;
          Images.Draw(Canvas, r1.Left + 4, Y, Page.ImageIndex);
          r1.Left := r1.Left + Images.Width;
        end;
    end;

    if (Active) and (pgBoldActiveTab in Options) then Canvas.Font.Style := [fsBold];
    TGraphicsProvider.DrawTextRect(Canvas, r1, taCenter, Page.Caption);
  end;
end;

procedure TPageView.DrawWhidbeyTab(r: TRect; Caption: string;
  TabColor: TColor; Glyph: TBitmap; Active, First: Boolean);
var
  Points: array[0..9] of TPoint;
  c: Integer;
begin
  with Canvas do
  begin
    if Active then Pen.Color := GetColor(ceWhidbeyTabBorder) else Pen.Color := clGrayText;
    if AdaptiveColors then
    begin
      if Active then Brush.Color := clWindow else Brush.Color := cl3DLight;
    end else Brush.Color := TabColor;
    { Border }
    if First or Active then
    begin
      Polyline([Point(r.Left, r.Bottom - 1),
        Point(r.Left + FTabHeight - 3, r.Top + 2),
        Point(r.Left + FTabHeight, r.Top + 1),
        Point(r.Left + FTabHeight + 2, r.Top),
        Point(r.Right - 3, r.Top),
        Point(r.Right - 1, r.Top + 2),
        Point(r.Right - 1, r.Top + 4),
        Point(r.Right - 1, r.Bottom)]);
    end else
    begin
      Polyline([Point(r.Left + FTabHeight - 7, r.Top + 6),
        Point(r.Left + FTabHeight - 3, r.Top + 2),
        Point(r.Left + FTabHeight, r.Top + 1),
        Point(r.Left + FTabHeight + 2, r.Top),
        Point(r.Right - 3, r.Top),
        Point(r.Right - 1, r.Top + 2),
        Point(r.Right - 1, r.Top + 4),
        Point(r.Right - 1, r.Bottom)]);
      Pen.Color := Brush.Color;
    end;
    { Fill }
    if not Active then
    begin
      if First then
      begin
        Points[0] := Point(r.Left, r.Bottom);
        Points[1] := Point(r.Left + FTabHeight - 3, r.Top + 3);
        Points[2] := Point(r.Left + FTabHeight - 1, r.Top + 2);
        Points[3] := Point(r.Left + FTabHeight + 2, r.Top + 0);
        Points[4] := Point(r.Right - 2, r.Top + 1);
        Points[5] := Point(r.Right - 1, r.Top + 2);
        Points[6] := Point(r.Right - 1, r.Top + 5);
        Points[7] := Point(r.Right - 1, r.Bottom);
        c := 8;     
      end else
      begin
        Points[0] := Point(r.Left + FTabHeight - 7, r.Bottom - 1);
        Points[1] := Point(r.Left + FTabHeight - 7, r.Top + 7);
        Points[2] := Point(r.Left + FTabHeight - 3, r.Top + 3);
        Points[3] := Point(r.Left + FTabHeight - 1, r.Top + 2);
        Points[4] := Point(r.Left + FTabHeight + 2, r.Top + 0);
        Points[5] := Point(r.Right - 2, r.Top + 1);
        Points[6] := Point(r.Right - 1, r.Top + 2);
        Points[7] := Point(r.Right - 1, r.Top + 5);
        Points[8] := Point(r.Right - 1, r.Bottom);
        c := 9;
      end;
      with TGraphicsProvider do
      begin
        SetClipingPolygon(Canvas, Points, c);
        case IsThemed of
          True:
          begin
            { draw gradients for when theme is on }
            if AdaptiveColors then DrawGradient(Canvas, r, clWindow, clBtnFace)
              else DrawGradient(Canvas, r, TabColor, Self.Color);
            Pen.Color := clWindow;
            MoveTo(r.Left, r.Bottom);
            LineTo(r.Left + FTabHeight - 3, r.Top + 3);
            LineTo(r.Left + FTabHeight + 1, r.Top + 2);
            Pen.Color := clBtnFace;
            MoveTo(r.Right - 3, r.Top + 1);
            LineTo(r.Right - 2, r.Top + 2);
            LineTo(r.Right - 2, r.Bottom);
          end;
          else begin
            if AdaptiveColors then Brush.Color := Self.BackgroundColor
              else Brush.Color := TabColor;
            FillRect(r);
          end;
        end;
        SetClipingRect(Canvas, ClientRect);
      end;
    end else
    begin
      Pen.Color := Brush.Color;
      Polygon([Point(r.Left + 1, r.Bottom - 1),
        Point(r.Left + FTabHeight - 3, r.Top + 3),
        Point(r.Left + FTabHeight + 1, r.Top + 2),
        Point(r.Left + FTabHeight + 1, r.Top + 1),
        Point(r.Right - 3, r.Top + 1),
        Point(r.Right - 2, r.Top + 2),
        Point(r.Right - 2, r.Top + 5),
        Point(r.Right - 2, r.Bottom - 1)]);
    end;
  end;
end;

procedure TPageView.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  FMouseDownPage := GetTabAtPos(Point(X, Y));
  if pgCloseButton in Options then
  begin
    if PtInRect(GetCloseBtnRect, Point(X, Y)) then
    begin
      FCloseBtnDown := True;
      RefreshCloseButton;
    end;
  end;
end;

procedure TPageView.MouseMove(Shift: TShiftState; X, Y: Integer);
var
  FOldCloseBtnHover: Boolean;
begin
  inherited;
  if pgCloseButton in Options then
  begin
    FOldCloseBtnHover := FCloseBtnHover;
    FCloseBtnHover := PtInRect(GetCloseBtnRect, Point(X, Y));
    if FOldCloseBtnHover <> FCloseBtnHover then RefreshCloseButton;
  end;
end;

procedure TPageView.MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APage: TPageSheet;
  Accept: Boolean;
begin
  inherited;
  Accept := True;
  APage := GetTabAtPos(Point(X, Y));
  if (Assigned(APage)) and (APage = FMouseDownPage) then
  begin
    ActivePage := APage;
  end;
  if (pgCloseButton in Options) and (FCloseBtnDown) then
  begin
    if PtInRect(GetCloseBtnRect, Point(X, Y)) then
    begin
      if Assigned(ActivePage) then
      begin
        DoPageClose(ActivePage.PageIndex, Accept);
        if Accept then DeletePage(ActivePage);
      end;
    end;
    if FCloseBtnDown then
    begin
      FCloseBtnDown := False;
      RefreshCloseButton;
    end;
  end;
end;

procedure TPageView.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited;
  if (Operation = opRemove) and (AComponent is TPageSheet) then
  begin
    if FPageList.IndexOf(AComponent) <> -1 then FPageList.Delete(FPageList.IndexOf(AComponent));    
    if ActivePage = TPageSheet(AComponent) then ActivePageIndex := 0;
    Invalidate;
  end;
end;

procedure TPageView.Paint;
var
  i, X, Y, w: Integer;
  TabsRect, ActiveRect, TabRect, BorderRect: TRect;
begin
  inherited;
  if PageCount = 0 then
  begin
    Canvas.Brush.Color := Color;
    Canvas.FillRect(ClientRect);
    Exit;
  end;

  if Margin > 0 then
  begin
    if ShowTabs then BorderRect := Rect(0, FTabHeight + FTopIndent + 1, ClientWidth, ClientHeight)
      else BorderRect := ClientRect;
    for i := 1 to Margin do
    begin
      Canvas.Brush.Color := Self.Color;
      Canvas.FrameRect(BorderRect);
      InflateRect(BorderRect, -1, -1);
    end;
  end;

  if ShowTabs then
  begin
    TabsRect := Rect(0, 0, ClientWidth, FTabHeight + FTopIndent);
    case FBackgroundKind of
      bkSolid:
      begin
        Canvas.Brush.Color := BackgroundColor;
        Canvas.FillRect(TabsRect);
      end;
      bkHorzGradient: TGraphicsProvider.DrawVertGradient(Canvas, TabsRect, BackgroundColor, Color);
      bkVertGradient: TGraphicsProvider.DrawGradient(Canvas, TabsRect, BackgroundColor, Color);
      bkInveseVertGradient: TGraphicsProvider.DrawGradient(Canvas, TabsRect, Color, BackgroundColor); 
    end;
    if pgTopBorder in Options then
    begin
      Canvas.Pen.Color := clGrayText;
      Canvas.MoveTo(0, 0);
      Canvas.LineTo(ClientWidth, 0);
    end;
  end else Exit;
  if ActivePage = nil then Exit;
  X := Indent;
  Y := FTopIndent;
  Canvas.Font.Assign(Self.Font);
  for i := 0 to FPageList.Count - 1 do
  begin
    w := GetTabWidth(Pages[i]);
    TabRect := Rect(X, Y, X + w, Y + FTabHeight);
    if Pages[i] <> ActivePage then
    begin
      DrawTab(TabRect, Pages[i], False, i = 0);
    end else ActiveRect := TabRect;
    Inc(X, GetTabWidth(Pages[i]) - GetTabsSpacing);
  end;
  if Assigned(ActivePage) then
  begin
    Y := FTabHeight + FTopIndent;
    case FTabStyle of
      tsClassic:
      begin
        Canvas.Pen.Color := clWhite;
        Canvas.MoveTo(0, Y);
        Canvas.LineTo(ActiveRect.Left + 1, Y);
        Canvas.Pen.Color := clBtnFace;
        Canvas.LineTo(ActiveRect.Right, Y);
        Canvas.Pen.Color := clWhite;
        Canvas.LineTo(ClientWidth, Y);
      end;
      tsFlat, tsWhidbey:
      begin
        Canvas.Pen.Color := GetColor(ceWhidbeyTabBorder);
        Canvas.MoveTo(0, Y);
        Canvas.LineTo(ActiveRect.Left, Y);
        if AdaptiveColors then Canvas.Pen.Color := clWindow else Canvas.Pen.Color := ActivePage.TabColor;
        Canvas.LineTo(ActiveRect.Right - 1, Y);
        Canvas.Pen.Color := GetColor(ceWhidbeyTabBorder);
        Canvas.MoveTo(ActiveRect.Right - 1, Y);
        Canvas.LineTo(ClientWidth, Y);
      end;
      tsOneNote:
      begin
        Canvas.Pen.Color := GetSysColor(COLOR_HOTLIGHT);
        Canvas.MoveTo(0, Y);
        Canvas.LineTo(ActiveRect.Left, Y);
        Canvas.Pen.Color := ActivePage.Color;
        Canvas.LineTo(ActiveRect.Right, Y);
        Canvas.Pen.Color := GetSysColor(COLOR_HOTLIGHT);
        Canvas.LineTo(ClientWidth, Y);
      end;
    end;
    DrawTab(ActiveRect, ActivePage, True, True);
  end;
  if pgCloseButton in Options then DrawCloseButton(GetCloseBtnRect);
end;

procedure TPageView.CMDesignHitTest(var Message: TCMDesignHitTest);
var
  ATabPage: TPageSheet;
begin
  ATabPage := GetTabAtPos(Point(Message.XPos, Message.YPos));
  if (Assigned(ATabPage)) and (ATabPage <> ActivePage) then Message.Result := 1 else Message.Result := 0;
end;

procedure TPageView.CMMouseLeave(var Message: TMessage);
begin
  FCloseBtnHover := False;
  FCloseBtnDown := False;
  RefreshCloseButton;
end;

procedure TPageView.WMEraseBkGnd(var Message: TWMEraseBkGnd);
begin
  Message.Result := 1;
end;

function TPageView.GetTabAtPos(APoint: TPoint): TPageSheet;
var
  i, P, plus: Integer;
begin
  Result := nil;
  if (APoint.Y < FTopIndent) or (APoint.Y > FTabHeight + FTopIndent) then Exit;
  P := Indent + GetTabsSpacing;
  for i := 0 to PageCount - 1 do
  begin
    plus := GetTabWidth(Pages[i]) - GetTabsSpacing;
    if (APoint.X >= P) and (APoint.X <= P + plus) then
    begin
      Result := Pages[i];
      Exit;
    end else
    begin
      Inc(P, plus);
    end;
  end;
end;

function TPageView.GetTabRect(Index: Integer): TRect;
var
  i, start: Integer;
begin
  start := Indent;
  for i := 0 to Index - 1 do Inc(start, GetTabWidth(Pages[i]) - GetTabsSpacing);
  with Result do
  begin
    Top := TopIndent;
    Left := start;
    Right := Left + GetTabWidth(Pages[Index]);
    Bottom := Top + FTabHeight;
  end;
end;

function TPageView.GetTabWidth(APage: TPageSheet): Integer;
begin
  if APage.TabWidth = 0 then
  begin
    Result := 0;
    Canvas.Font.Style := [fsBold];
    case FTabStyle of
      tsClassic: Result := Canvas.TextWidth(APage.Caption) + 12;
      tsFlat: Result := Canvas.TextWidth(APage.Caption) + FTabHeight;
      tsOneNote: Result := Canvas.TextWidth(APage.Caption) + FTabHeight + 36; 
      tsWhidbey: Result := Canvas.TextWidth(APage.Caption) + FTabHeight + 1;
    end;
    case APage.DisplayMode of
      tdGlyph: if not APage.Glyph.Empty then Inc(Result, APage.Glyph.Width + 4);
      tdImageIndex: if (Images <> nil) and (APage.ImageIndex > -1) and (APage.ImageIndex < Images.Count) then Inc(Result, Images.Width + 4);
    end;
  end else Result := APage.TabWidth;
end;

procedure TPageView.AddPage(Page: TPageSheet; Insert: Boolean = True);
begin
  if Assigned(Page) then
  begin
    FPageList.Add(Page);
    if Insert then InsertControl(Page); { Page become child control }
    Page.FPageView := Self;
    Page.FreeNotification(Self);
    ActivePage := Page;
    Invalidate;
  end;
end;

procedure TPageView.DeletePage(Page: TPageSheet);
begin
  FPageList.Delete(FPageList.IndexOf(Page));
  RemoveControl(Page);
  Page.Free;
end;

function TPageView.GetPageSheetIndex(Page: TPageSheet): Integer;
begin
  Result := FPageList.IndexOf(Page);
end;

procedure TPageView.SetPageSheetIndex(Page: TPageSheet; Index: Integer);
begin
  FPageList.Move(Page.PageIndex, Index);
end;

procedure TPageView.RefreshCloseButton;
var
  r: TRect;
begin
  r := GetCloseBtnRect;
  InvalidateRect(Handle, @r, False);
end;

procedure TPageView.RefreshTab(Index: Integer);
var
  r: TRect;
begin
  r := GetTabRect(Index);
  r.Bottom := r.Bottom + 1;
  InvalidateRect(Handle, @r, False);
end;

function TPageView.GetPages(Index: Integer): TPageSheet;
begin
  Result := TPageSheet(FPageList[Index]);
end;

procedure TPageView.SetPages(Index: Integer; const Value: TPageSheet);
begin

end;

procedure TPageView.SetOptions(const Value: TPageOptions);
begin
  FOptions := Value;
  Invalidate;
end;

procedure TPageView.SetShowTabs(const Value: Boolean);
begin
  FShowTabs := Value;
  Refresh;
  Realign;
end;

procedure TPageView.SetTabHeight(const Value: Integer);
begin
  FTabHeight := Value;
  Invalidate;
  Realign;
end;

procedure TPageView.SetAdaptiveColors(const Value: Boolean);
begin
  FAdaptiveColors := Value;
  Invalidate;
end;

procedure TPageView.SetImages(const Value: TCustomImageList);
begin
  FImages := Value;
  Invalidate;
end;

procedure TPageView.SetIndent(const Value: Integer);
begin
  FIndent := Value;
  Invalidate;
end;

procedure TPageView.SetBackgroundColor(const Value: TColor);
begin
  FBackgroundColor := Value;
  Invalidate;
end;

procedure TPageView.SetBackgroundKind(const Value: TBackgroundKind);
begin
  FBackgroundKind := Value;
  Invalidate;
end;

procedure TPageView.SetTabStyle(const Value: TTabStyle);
begin
  FTabStyle := Value;
  Invalidate;
end;

procedure TPageView.SetTopIndent(const Value: Integer);
begin
  FTopIndent := Value;
  Invalidate;
  Realign;
end;

procedure TPageView.DrawCloseButton(ARect: TRect);
begin
  with Canvas do
  begin
    case FTabStyle of
      tsClassic:
      begin
        if FCloseBtnHover then
        begin
          if FCloseBtnDown then Frame3D(Canvas, ARect, clBlack, clBtnFace, 1)
          else Frame3D(Canvas, ARect, clBtnFace, clBlack, 1);
        end;
      end;
      tsFlat, tsWhidbey, tsOneNote:
      begin
        if FCloseBtnHover then
        begin
          Pen.Color := clHighlight;
          Brush.Color := BlendColor(clHighlight, clWindow, 80);
          Rectangle(ARect);
        end;
      end;
    end;

    Draw(ARect.Left + (ARect.Right - ARect.Left) div 2 - (FCloseBtnBitmap.Width div 2),
      ARect.Top + (ARect.Bottom - ARect.Top) div 2 - (FCloseBtnBitmap.Height div 2), FCloseBtnBitmap);
  end;
end;

{ TPageSheet }

constructor TPageSheet.Create(AOwner: TComponent);
begin
  inherited;
  ControlStyle := [csAcceptsControls, csCaptureMouse, csClickEvents,
    csSetCaption, csDoubleClicks, csReplicatable];
  FDisplayMode := tdGlyph;
  FGlyph := TBitmap.Create;
  FGlyph.OnChange := DoGlyphChange;
  FTransparentColor := clNone;
  TabColor := clWindow;
  FTabWidth := 0;
end;

destructor TPageSheet.Destroy;
begin
  FGlyph.Free;
  inherited;
end;

procedure TPageSheet.CreateWnd;
begin
  inherited;
  Align := alClient;
end;

procedure TPageSheet.AdjustClientRect(var Rect: TRect);
begin
  inherited;
  InflateRect(Rect, -Margin, -Margin);
end;

procedure TPageSheet.DoGlyphChange(Sender: TObject);
begin
  if Assigned(FPageView) then FPageView.Invalidate;
  SetTransparentColor(TransparentColor);
end;

function TPageSheet.GetPageSheetIndex: Integer;
begin
  if Assigned(FPageView) then Result := FPageView.GetPageSheetIndex(Self)
    else Result := -1;
end;

procedure TPageSheet.Paint;
var
  r: TRect;
begin
  inherited;
  with Canvas do
  begin
    Brush.Color := Self.Color;
    FillRect(ClientRect);
    if (csDesigning in ComponentState) then
    begin
      if Margin > 0 then
      begin
        Pen.Color := clGrayText;
        Pen.Style := psDot;
        Brush.Style := bsClear;
        r := ClientRect;
        InflateRect(r, -Margin + 1, -Margin + 1);
        Rectangle(r);
        Pen.Style := psSolid;
        Brush.Style := bsSolid;
      end;
    end;
  end;
end;

procedure TPageSheet.ReadState(Reader: TReader);
begin
  inherited;
  FPageView := TPageView(Parent);
  if Self <> FPageView.ActivePage then Hide;
  FPageView.FPageList.Add(Self);
end;

procedure TPageSheet.SetGlyph(const Value: TBitmap);
begin
  FGlyph.Assign(Value);
end;

procedure TPageSheet.SetMargin(const Value: Integer);
begin
  FMargin := Value;
  Refresh;
  Realign;
end;

procedure TPageSheet.SetTabColor(const Value: TColor);
begin
  FTabColor := Value;
  if Assigned(FPageView) then FPageView.Invalidate;
end;

procedure TPageSheet.SetPageSheetIndex(const Value: Integer);
begin
  if Assigned(FPageView) then
  begin
    FPageView.SetPageSheetIndex(Self, Value);
    FPageView.Invalidate;
  end;
end;

procedure TPageSheet.SetTabWidth(const Value: Integer);
begin
  FTabWidth := Value;
end;

procedure TPageSheet.WMEraseBkGnd(var Message: TWMEraseBkGnd);
begin
  Message.Result := 1;
end;

procedure TPageSheet.CMTextChanged(var Message: TMessage);
begin
  if Assigned(FPageView) then FPageView.Invalidate;
end;

procedure TPageSheet.SetTransparentColor(const Value: TColor);
begin
  FTransparentColor := Value;
  if FTransparentColor <> clNone then
  begin
    FGlyph.TransparentColor := FTransparentColor;
    FGlyph.Transparent := True;
  end;
end;

procedure TPageSheet.SetImageIndex(const Value: TImageIndex);
begin
  FImageIndex := Value;
  if Assigned(FPageView) then FPageView.Invalidate;
end;

procedure TPageSheet.SetDisplayMode(const Value: TTabDisplayMode);
begin
  FDisplayMode := Value;
  if Assigned(FPageView) then FPageView.Invalidate;
end;

end.
