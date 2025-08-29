{
  Common
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

{$R CommonRes.res}

unit ScrollView;

interface

uses
  Windows, Messages, Classes, Controls, Graphics, SysUtils, ExtCtrls, Forms, FlyoutControl;

const
  crRoll = 3003;
  crRollUp = 3004;
  crRollDown = 3005;

type
  TScrollBarKind = (skHorizontal, skVertical);
  TScrollKind = (rkIdle, rkLine, rkPage, rkThumb, rkTopBottom);
  TViewState = set of (vsRolling);
  TRollDirection = set of (rdUp, rdDown);
  TScrollStyle = set of (rsRoll);

  TScrollEvent = procedure (Sender: TObject; Position: Integer) of object;

  TCustomScrollView = class;
  TScrollView = class;

  TControlScrollBar = class(TPersistent)
  private
    FOwner: TScrollView;
    FEnabled: Boolean;
    FKind: TScrollBarKind;
    FLargeChange: Integer;
    FMax: Integer;
    FMin: Integer;
    FOldPosition: Integer;
    FPageSize: Integer;
    FPosition: Integer;
    FSmallChange: Integer;
    FScrollKind: TScrollKind;
    FVisible: Boolean;
    IsModyfing: Boolean;
    IsUpdating: Boolean;
    FManualScroll: Boolean;
    procedure SetEnabled(Value: Boolean);
    procedure SetMax(Value: Integer);
    procedure SetMin(Value: Integer);
    procedure SetPageSize(Value: Integer);
    procedure SetPosition(Value: Integer);
    procedure SetVisible(Value: Boolean);
    procedure SetManualScroll(const Value: Boolean);
  public
    constructor Create(AOwnerScrollView: TScrollView);
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure First;
    procedure Last;
    procedure Next;
    procedure Prior;
    procedure PageDown;
    procedure PageUp;
    procedure SetValues(APosition, AMin, AMax, APageSize: Integer; AEnabled, AVisible: Boolean);
    procedure UpdateScrollBar; virtual;
    property Enabled: Boolean read FEnabled write SetEnabled;
    property Kind: TScrollBarKind read FKind write FKind;
    property LargeChange: Integer read FLargeChange write FLargeChange;
    property ManualScroll: Boolean read FManualScroll write SetManualScroll;
    property Max: Integer read FMax write SetMax;
    property Min: Integer read FMin write SetMin;
		property OldPosition: Integer read FOldPosition;
    property PageSize: Integer read FPageSize write SetPageSize;
    property Position: Integer read FPosition write SetPosition;
    property ScrollKind: TScrollKind read FScrollKind;
    property SmallChange: Integer read FSmallChange write FSmallChange;
    property Visible: Boolean read FVisible write SetVisible;
  end;

  TCustomScrollView = class(TCustomControl)
  private
    FHorzScrollClipRect: TRect;
    FVertScrollClipRect: TRect;
  protected
    function GetHorzOffset(FromPos, ToPos: Integer): Integer; virtual;
    function GetVertOffset(FromPos, ToPos: Integer): Integer; virtual;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ScrollContent(DeltaX, DeltaY: Integer); virtual;
    property HorzScrollClipRect: TRect read FHorzScrollClipRect write FHorzScrollClipRect;
    property VertScrollClipRect: TRect read FVertScrollClipRect write FVertScrollClipRect;
  end;

  TScrollView = class(TCustomScrollView)
  private
    FHorzScrollBar: TControlScrollBar;
    FRollPoint: TPoint;
    FRollShadow: TRollShadow;
    FRollTimer: TTimer;
    FScrollStyle: TScrollStyle;
    FVertScrollBar: TControlScrollBar;
    FViewState: TViewState;
    FRollDirection: TRollDirection;
    FOnHorizontalScroll: TScrollEvent;
    FOnVerticalScroll: TScrollEvent;
    procedure SetHorzScrollBar(Value: TControlScrollBar);
    procedure SetVertScrollBar(Value: TControlScrollBar);
    procedure SetViewState(const Value: TViewState);
    procedure SetRollDirection(const Value: TRollDirection);
    procedure SetScrollStyle(const Value: TScrollStyle);
  protected
    function GetRealScrollPosition(ScrollBar: TControlScrollBar): Integer;
  	procedure BeforeScroll(ScrollBarKind: TScrollBarKind); virtual;
    procedure CreateParams(var Params: TCreateParams); override;
    procedure CreateWnd; override;
    procedure DoRollTimer(Sender: TObject);
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure WMEraseBkGnd(var Message: TWMEraseBkGnd); message WM_ERASEBKGND;
    procedure WMGetDlgCode(var Message: TWMGetDlgCode); message WM_GETDLGCODE;
    procedure WMHScroll(var Message: TWMHScroll); message WM_HSCROLL;
    procedure WMVScroll(var Message: TWMVScroll); message WM_VSCROLL;
    property ViewState: TViewState read FViewState write SetViewState;
    property RollDirection: TRollDirection read FRollDirection write SetRollDirection;
    property ScrollStyle: TScrollStyle read FScrollStyle write SetScrollStyle;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Color;
    property HorzScrollBar: TControlScrollBar read FHorzScrollBar write SetHorzScrollBar;
    property HorzScrollClipRect;
    property VertScrollClipRect;
    property VertScrollBar: TControlScrollBar read FVertScrollBar write SetVertScrollBar;
    property OnHorizontalScroll: TScrollEvent read FOnHorizontalScroll write FOnHorizontalScroll;
    property OnVerticalScroll: TScrollEvent read FOnVerticalScroll write FOnVerticalScroll;
  end;

implementation

uses
  Dialogs;

{ TControlScrollBar }

constructor TControlScrollBar.Create(AOwnerScrollView: TScrollView);
begin
  FOwner := AOwnerScrollView;
  FEnabled := True;
  FLargeChange := 1;
  FManualScroll := False;
  FMax := 100;
  FMin := 0;
  FPageSize := 0;
  FPosition := 0;
  FSmallChange := 1;
  FVisible := True;
  IsModyfing := False;
  IsUpdating := False;
end;

destructor TControlScrollBar.Destroy;
begin
  inherited;
end;

procedure TControlScrollBar.SetEnabled(Value: Boolean);
begin
  FEnabled := Value;
  UpdateScrollBar;
end;

procedure TControlScrollBar.SetManualScroll(const Value: Boolean);
begin
  FManualScroll := Value;
end;

procedure TControlScrollBar.SetMax(Value: Integer);
begin
  FMax := Value;
  if FMax < 0 then FMax := 0;
  UpdateScrollBar;
end;

procedure TControlScrollBar.SetMin(Value: Integer);
begin
  FMin := Value;
  if FMin < 0 then FMin := 0;
  UpdateScrollBar;
end;

procedure TControlScrollBar.SetPageSize(Value: Integer);
begin
  FPageSize := Value;
  UpdateScrollBar;
end;

procedure TControlScrollBar.SetPosition(Value: Integer);
var
  Delta: Integer;
begin
  FOldPosition := FPosition;
  if Value > FMax then Value := FMax;
  if Value < FMin then Value := FMin;

  FPosition := Value;
  UpdateScrollBar;

  FOwner.BeforeScroll(Self.Kind);

  if FMax = 0 then Exit;

  if not ManualScroll then
    if Self.Kind = skHorizontal then
    begin
      Delta := TCustomScrollView(FOwner).GetHorzOffset(FOldPosition, FPosition);
      TCustomScrollView(FOwner).ScrollContent(Delta, 0);
    end else
    begin
      Delta := TCustomScrollView(FOwner).GetVertOffset(FOldPosition, FPosition);
      TCustomScrollView(FOwner).ScrollContent(0, Delta);
    end;
end;

procedure TControlScrollBar.SetVisible(Value: Boolean);
begin
  FVisible := Value;
  if Self.Kind = skHorizontal
    then ShowScrollBar(FOwner.Handle, SB_HORZ, Value)
      else ShowScrollBar(FOwner.Handle, SB_VERT, Value);
end;

procedure TControlScrollBar.Assign(Source: TPersistent);
begin
  if Source is TControlScrollBar then
  begin

  end else inherited Assign(Source);
end;

procedure TControlScrollBar.First;
begin
  Position := 0;
end;

procedure TControlScrollBar.Last;
begin
  Position := Max;
end;

procedure TControlScrollBar.Next;
begin
	if Max > 0 then
		case Kind of
  	  skHorizontal: SendMessage(FOwner.Handle, WM_HSCROLL, SB_LINERIGHT, 0);
	    skVertical: SendMessage(FOwner.Handle, WM_VSCROLL, SB_LINEDOWN, 0);
	  end;
end;

procedure TControlScrollBar.Prior;
begin
	if Max > 0 then
		case Kind of
	    skHorizontal: SendMessage(FOwner.Handle, WM_HSCROLL, SB_LINELEFT, 0);
	    skVertical: SendMessage(FOwner.Handle, WM_VSCROLL, SB_LINEUP, 0);
	  end;
end;

procedure TControlScrollBar.PageDown;
begin
	if Max > 0 then
		case Kind of
	    skHorizontal: SendMessage(FOwner.Handle, WM_HSCROLL, SB_PAGERIGHT, 0);
	    skVertical: SendMessage(FOwner.Handle, WM_VSCROLL, SB_PAGEDOWN, 0);
	  end;
end;

procedure TControlScrollBar.PageUp;
begin
	if Max > 0 then
		case Kind of
	    skHorizontal: SendMessage(FOwner.Handle, WM_HSCROLL, SB_PAGELEFT, 0);
	    skVertical: SendMessage(FOwner.Handle, WM_VSCROLL, SB_PAGEUP, 0);
	  end;
end;

procedure TControlScrollBar.SetValues(APosition, AMin, AMax, APageSize: Integer; AEnabled, AVisible: Boolean);
begin
  IsModyfing := True; { don't update }
  Enabled := AEnabled;
  Max := AMax;
  Min := AMin;
  PageSize := APageSize;
  Position := APosition;
  Visible := AVisible;
  IsModyfing := False;
  UpdateScrollBar;
end;

procedure TControlScrollBar.UpdateScrollBar;
var
  ScrollInfo: TScrollInfo;
begin
  { Note: While processing a scroll bar message,
    an application should not call ShowScrollBar
    function to hide a scroll bar. }

  if IsModyfing then Exit;
  IsUpdating := True;
  if FOwner.HandleAllocated then
  begin
    ScrollInfo.cbSize := SizeOf(ScrollInfo);
    ScrollInfo.fMask := SIF_ALL;
    ScrollInfo.nMin := FMin;;
    ScrollInfo.nPage := FPageSize;;
    ScrollInfo.nMax := FMax;
    ScrollInfo.nPos := FPosition;
    ScrollInfo.nTrackPos := 0;
    if Kind = skHorizontal then
    begin
      SetScrollInfo(FOwner.Handle, SB_HORZ, ScrollInfo, True);
      if Enabled
        then EnableScrollBar(FOwner.Handle, SB_HORZ, ESB_ENABLE_BOTH)
          else EnableScrollBar(FOwner.Handle, SB_HORZ, ESB_DISABLE_BOTH);
    end else
    begin
      SetScrollInfo(FOwner.Handle, SB_VERT, ScrollInfo, True);
      if Enabled
        then EnableScrollBar(FOwner.Handle, SB_VERT, ESB_ENABLE_BOTH)
          else EnableScrollBar(FOwner.Handle, SB_VERT, ESB_DISABLE_BOTH);
    end;
  end;
  IsUpdating := False;
end;

{ TCustomScrollView }

constructor TCustomScrollView.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TCustomScrollView.Destroy;
begin
  inherited Destroy;
end;

function TCustomScrollView.GetHorzOffset(FromPos, ToPos: Integer): Integer;
begin
  Result := 0;
end;

function TCustomScrollView.GetVertOffset(FromPos, ToPos: Integer): Integer;
begin
  Result := 0;
end;

procedure TCustomScrollView.ScrollContent(DeltaX, DeltaY: Integer);
var
  RepaintRect: TRect;
begin
  if DeltaX <> 0 then
  begin
    RepaintRect := FHorzScrollClipRect;
    ScrollWindowEx(Handle, DeltaX, DeltaY, nil, @FHorzScrollClipRect, 0, @RepaintRect, SW_INVALIDATE);
  end else
  begin
    RepaintRect := FVertScrollClipRect;
    ScrollWindowEx(Handle, DeltaX, DeltaY, nil, @FVertScrollClipRect, 0, @RepaintRect, SW_INVALIDATE);
  end;
end;

{ TScrollView }

constructor TScrollView.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FHorzScrollBar := TControlScrollBar.Create(Self);
  FVertScrollBar := TControlScrollBar.Create(Self);
  FRollShadow := TRollShadow.Create(Self);
  FRollShadow.Parent := Self;
  FRollShadow.Visible := False;
  FRollTimer := TTimer.Create(Self);
  FRollTimer.Enabled := False;
  FRollTimer.OnTimer := DoRollTimer;
  FRollTimer.Interval := 1;
  FScrollStyle := [rsRoll];
  FHorzScrollBar.Kind := skHorizontal;
  FVertScrollBar.Kind := skVertical;
  FViewState := [];
  Screen.Cursors[crRoll] := LoadCursor(HInstance, 'ROLL');
  Screen.Cursors[crRollUp] := LoadCursor(HInstance, 'ROLLUP');
  Screen.Cursors[crRollDown] := LoadCursor(HInstance, 'ROLLDOWN');
end;

destructor TScrollView.Destroy;
begin
  FRollShadow.Free;
  FRollTimer.Free;
  FHorzScrollBar.Free;
  FVertScrollBar.Free;
  inherited Destroy;
end;

procedure TScrollView.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  with Params do
  begin
    Style := Style + WS_HSCROLL + WS_VSCROLL + WS_CLIPCHILDREN;
  end;
end;

procedure TScrollView.CreateWnd;
begin
  inherited CreateWnd;
  VertScrollBar.UpdateScrollBar;
  HorzScrollBar.UpdateScrollBar;
end;

procedure TScrollView.BeforeScroll(ScrollBarKind: TScrollBarKind);
begin

end;

procedure TScrollView.DoRollTimer(Sender: TObject);
var
  CursorPoint: TPoint;
  Interval: Integer;
begin
  GetCursorPos(CursorPoint);
  CursorPoint := ScreenToClient(CursorPoint);
  Interval := 100 - Abs(CursorPoint.Y - FRollPoint.Y);
  if Interval > 0 then FRollTimer.Interval := Interval else FRollTimer.Interval := 1; 
  if rdUp in FRollDirection then FVertScrollBar.Prior;
  if rdDown in FRollDirection then FVertScrollBar.Next;
end;

function TScrollView.GetRealScrollPosition(ScrollBar: TControlScrollBar): Integer;
var
  SI: TScrollInfo;
  Code: Integer;
begin
  SI.cbSize := SizeOf(TScrollInfo);
  SI.fMask := SIF_TRACKPOS;
  if ScrollBar.Kind = skVertical then Code := SB_VERT else Code := SB_HORZ;
  GetScrollInfo(Handle, Code, SI);
  Result := SI.nTrackPos;
end;

procedure TScrollView.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited;
  if (Button = mbMiddle) and (rsRoll in ScrollStyle) then
  begin
    Include(FViewState, vsRolling);
		FRollShadow.Cursor := crRoll;
    FRollPoint := Point(X, Y);
    FRollShadow.Position := ClientToScreen(FRollPoint);
    FRollShadow.Visible := True;
		FRollTimer.Enabled := True;
    FRollTimer.Interval := 1;
    SetCaptureControl(Self);
  end;
end;

procedure TScrollView.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if vsRolling in FViewState then { Do Rolling }
  begin
    FRollDirection := [];
    if Y - FRollPoint.Y < -5 then
		begin
      Screen.Cursor := crRollUp;
      Include(FRollDirection, rdUp);
		end
    else if Y - FRollPoint.Y > 5 then
    begin
      Screen.Cursor := crRollDown;
      Include(FRollDirection, rdDown);
    end else
    begin
      Screen.Cursor := crRoll;
    end;
    FRollShadow.Cursor := Screen.Cursor;
  end;
end;

procedure TScrollView.MouseUp(Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
begin
  inherited;
  FRollTimer.Enabled := False;
  Exclude(FViewState, vsRolling);
  FRollShadow.Visible := False;
  Screen.Cursor := crDefault;
  ReleaseCapture;
end;

procedure TScrollView.SetHorzScrollBar(Value: TControlScrollBar);
begin
  FHorzScrollBar.Assign(Value);
  beep;
end;

procedure TScrollView.SetRollDirection(const Value: TRollDirection);
begin
  FRollDirection := Value;
end;

procedure TScrollView.SetScrollStyle(const Value: TScrollStyle);
begin
  FScrollStyle := Value;
end;

procedure TScrollView.SetVertScrollBar(Value: TControlScrollBar);
begin
  FVertScrollBar.Assign(Value);
end;

procedure TScrollView.SetViewState(const Value: TViewState);
begin
  FViewState := Value;
end;

procedure TScrollView.WMEraseBkGnd(var Message: TWMEraseBkGnd);
begin
  Message.Result := 1;
end;

procedure TScrollView.WMGetDlgCode(var Message: TWMGetDlgCode);
begin
  Message.Result := DLGC_WANTARROWS;
end;

procedure TScrollView.WMHScroll(var Message: TWMHScroll);
begin
	inherited;
  with Message do
  begin
    case ScrollCode of
      SB_LINERIGHT, SB_LINELEFT : FHorzScrollBar.FScrollKind := rkLine;
      SB_PAGELEFT, SB_PAGERIGHT : FHorzScrollBar.FScrollKind := rkPage;
      SB_THUMBPOSITION, SB_THUMBTRACK: FHorzScrollBar.FScrollKind := rkThumb;
      SB_TOP, SB_BOTTOM: FHorzScrollBar.FScrollKind := rkTopBottom;
    end;
    case ScrollCode of
      SB_LINERIGHT : FHorzScrollBar.Position := FHorzScrollBar.Position + FHorzScrollBar.SmallChange;
      SB_LINELEFT : FHorzScrollBar.Position := FHorzScrollBar.Position - FHorzScrollBar.SmallChange;
      SB_PAGELEFT : FHorzScrollBar.Position := FHorzScrollBar.Position - FHorzScrollBar.LargeChange;
      SB_PAGERIGHT : FHorzScrollBar.Position := FHorzScrollBar.Position + FHorzScrollBar.LargeChange;
      SB_THUMBPOSITION: FHorzScrollBar.Position := GetRealScrollPosition(FHorzScrollBar);
      SB_THUMBTRACK: FHorzScrollBar.Position := GetRealScrollPosition(FHorzScrollBar);
      SB_TOP: FHorzScrollBar.Position := 0;
      SB_BOTTOM: FHorzScrollBar.Position := FHorzScrollBar.Max;
    end;
  end;
  ShowScrollBar(Handle, SB_HORZ, Visible);
  if Assigned(FOnHorizontalScroll) { event }
    then FOnHorizontalScroll(Self, FHorzScrollBar.Position);
end;

procedure TScrollView.WMVScroll(var Message: TWMVScroll);
begin
	inherited;
  with Message do
  begin
    case ScrollCode of
      SB_LINEDOWN, SB_LINEUP : FVertScrollBar.FScrollKind := rkLine;
      SB_PAGEUP, SB_PAGEDOWN : FVertScrollBar.FScrollKind := rkPage;
      SB_THUMBPOSITION, SB_THUMBTRACK: FVertScrollBar.FScrollKind := rkThumb;
      SB_TOP, SB_BOTTOM: FVertScrollBar.FScrollKind := rkTopBottom;
    end;
    case ScrollCode of
      SB_LINEDOWN : VertScrollBar.Position := VertScrollBar.Position + VertScrollBar.SmallChange;
      SB_LINEUP : VertScrollBar.Position := VertScrollBar.Position - VertScrollBar.SmallChange;
      SB_PAGEUP: VertScrollBar.Position := VertScrollBar.Position - VertScrollBar.LargeChange;
      SB_PAGEDOWN: VertScrollBar.Position := VertScrollBar.Position + VertScrollBar.LargeChange;
      SB_THUMBPOSITION: VertScrollBar.Position := GetRealScrollPosition(FVertScrollBar); { Pos is a SmallInt }
      SB_THUMBTRACK: VertScrollBar.Position := GetRealScrollPosition(FVertScrollBar);
      SB_TOP: VertScrollBar.Position := 0;
      SB_BOTTOM: VertScrollBar.Position := VertScrollBar.Max;
    end;
  end;
  ShowScrollBar(Handle, SB_VERT, Visible);
  if Assigned(FOnVerticalScroll) { event }
    then FOnVerticalScroll(Self, FVertScrollBar.Position);
end;

end.
