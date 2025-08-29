{

  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit PopupView;

interface

uses
  Windows, Messages, Classes, Graphics, Controls, StdCtrls, ExtCtrls, SharedCommon,
  ThemesSupport, ScrollView, SysUtils, DateUtils, Dialogs, ImgList, Forms;

const
  spaImageToText = 5;
  spaColorsTop = 28;
  spaRampColorsLeft = 10;

  sizDropDownButton = 16;
  sizListItemHeight = 16;
  sizColorStep = 10;
  sizColorBox = 11;
  sizFontPreviewBox = 20;
  
type
  TDropMode = (dmOpen, dmClosed);
  TInputEvent = procedure (Sender: TObject; Value: string) of object;
  TSmallButtonKind = (sbkNormal, sbkTool);
  TColorMatrix = array [0..20, 0..11] of TColor;

  TSmallButton = class(TGraphicControl)
  private
  	FDown: Boolean;
  	FHover: Boolean;
    FGlyph: TBitmap;
    FKind: TSmallButtonKind;
    procedure SetGlyph(const Value: TBitmap);
    procedure SetKind(const Value: TSmallButtonKind);
  protected
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
  	procedure Paint; override;
    procedure WMEraseBkGnd(var Message: TWMEraseBkGnd); message WM_ERASEBKGND;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Glyph: TBitmap read FGlyph write SetGlyph;
    property Kind: TSmallButtonKind read FKind write SetKind;
  end;

  TPopupView = class(TScrollView)
  private
  	FDropMode: TDropMode;
    FFullOpened: Boolean;
    FOnDeactivate: TNotifyEvent;
    FOnInput: TInputEvent;
  protected
    procedure CreateParams(var Params: TCreateParams); override;
  	procedure CreateWnd; override;
    procedure DoDeactivate; dynamic;
    procedure DoInput(Value: string); dynamic;
    { common }
    procedure DrawBorder; virtual;
    procedure AcquireValue(X, Y: Integer); virtual; abstract;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    { messages }       
	  procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
	  procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure WMEraseBkGnd(var Message: TWMEraseBkGnd); message WM_ERASEBKGND;
    procedure WMNCPaint(var Message: TWMNCPaint); message WM_NCPAINT;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Popup(X, Y: Integer); virtual;
    procedure ClosePopup; virtual;
    property DropMode: TDropMode read FDropMode write FDropMode;
    property Font;
    property Text;
    property OnDeactivate: TNotifyEvent read FOnDeactivate write FOnDeactivate;
    property OnInput: TInputEvent read FOnInput write FOnInput;
  end;

  TPopupViewClass = class of TPopupView;

  TPopupList = class(TPopupView)
  private
    FHoverIndex: Integer;
    FOldHoverIndex: Integer;
    FItems: TStrings;
    FDropDownCount: Integer;
    FImages: TCustomImageList;
    FShowImages: Boolean;
    FItemIndex: Integer;
    FItemHeight: Integer;
    procedure ScrollToSelected; 
    procedure SetDropDownCount(const Value: Integer);
    procedure SetItems(const Value: TStrings);
    procedure SetImages(const Value: TCustomImageList);
    procedure SetShowImages(const Value: Boolean);
    procedure SetItemIndex(const Value: Integer);
    procedure SetItemHeight(const Value: Integer);
  protected
    function GetItemCount: Integer; virtual;
    function GetVertScrollMax: Integer; virtual;
    function GetVertOffset(FromPos, ToPos: Integer): Integer; override;
    procedure AcquireValue(X, Y: Integer); override;
    procedure DrawItem(Index: Integer; ARect: TRect); virtual;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure Paint; override;
    procedure RefreshItem(Index: Integer);
  public
    constructor Create(AOwner: TComponent); override;
    procedure Popup(X, Y: Integer); override;
    property DropDownCount: Integer read FDropDownCount write SetDropDownCount;
    property ItemIndex: Integer read FItemIndex write SetItemIndex;
    property ItemHeight: Integer read FItemHeight write SetItemHeight;
    property Items: TStrings read FItems write SetItems;
    property Images: TCustomImageList read FImages write SetImages;
    property ShowImages: Boolean read FShowImages write SetShowImages;
  end;

  TFontPopup = class(TPopupList)
  protected
    procedure DrawItem(Index: Integer; ARect: TRect); override;
  end;

  TDatePopup = class(TPopupView)
  private
    FDate: TDate;
    FDay: Word;
    FDown: Boolean;
    FMonth: Word;
    FOldRect: TRect;
		FSelectedDate: TDate;
    FYear: Word;
    FTodayButton: TSmallButton;
    FColorsButton: TSmallButton;
    FMonthNames: TStrings;
    function GetDayInWeekChar(DayInWeek: Integer): Char;
    function GetMonthName(Month: Integer): WideString;
    function GetDateAtPos(ACol, ARow: Integer): TDate;
    procedure SelectDate(X, Y: Integer);
    procedure SetDate(const Value: TDate);
    procedure SetDay(const Value: Word);
    procedure SetMonth(const Value: Word);
    procedure SetPastMonth(var AYear, AMonth: Integer; Decrease: Boolean = True);
    procedure SetYear(const Value: Word);
    procedure SetMonthNames(const Value: TStrings);
  protected
  	procedure CreateWnd; override;
    procedure AcquireValue(X, Y: Integer); override;
    procedure DoButtonMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState;
    	X, Y: Integer);
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure Paint; override;
  published
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Date: TDate read FDate write SetDate;
		property Day: Word read FDay write SetDay;
		property Month: Word read FMonth write SetMonth;
    property MonthNames: TStrings read FMonthNames write SetMonthNames;
    property SelectedDate: TDate read FSelectedDate write FSelectedDate;
    property Year: Word read FYear write SetYear;
  end;

  TColorPopup = class(TPopupView)
  private
    FColorsButton: TSmallButton;
    FColorMatrix: TColorMatrix;
    FNoneButton: TSmallButton;
    FSelectedColor: TColor;
    FWebColorFormat: Boolean;
    procedure SetSelectedColor(const Value: TColor);
    procedure SetWebColorFormat(const Value: Boolean);
  protected
    function GetValueText(AColor: TColor): string;
    procedure AcquireValue(X, Y: Integer); override;
  	procedure CreateWnd; override;
    procedure GenerateColorMatrix;
    { event handlers }
    procedure DoColorsButtonClick(Sender: TObject); dynamic;
    procedure DoNoneButtonClick(Sender: TObject); dynamic;
    procedure DrawColorInfo(AColor: TColor);
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure Paint; override;
  public
    constructor Create(AOwner: TComponent); override;
    property SelectedColor: TColor read FSelectedColor write SetSelectedColor;
    property WebColorFormat: Boolean read FWebColorFormat write SetWebColorFormat;
  end;

implementation

uses Types;

{ TSmallButton }

constructor TSmallButton.Create(AOwner: TComponent);
begin
  inherited;
  FDown := False;
  FHover := False;
  FGlyph := TBitmap.Create;
  FKind := sbkNormal;
end;

procedure TSmallButton.SetGlyph(const Value: TBitmap);
begin
  FGlyph.Assign(Value);
end;

procedure TSmallButton.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited;
  FDown := True;
  Invalidate;
end;

procedure TSmallButton.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  inherited;

end;

procedure TSmallButton.MouseUp(Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
begin
  inherited;
  FDown := False;
  Invalidate;
end;

procedure TSmallButton.Paint;
var
  R: TRect;
  State, X, Y: Integer;
begin
	inherited;
  if IsThemed then
  begin
    State := 1;
    case Kind of
      sbkNormal:
        begin
          if FDown then State := 3 else if FHover then State := 2 else State := 1;
          ThemeRect(Parent.Handle, Canvas.Handle, ClientRect, teButton, 1, State);
        end;
      sbkTool:
        begin
          if FHover then State := 2;
          if FDown then State := 3;
          ThemeRect(Parent.Handle, Canvas.Handle, ClientRect, teToolbar, tcToolbarButton, State);
        end;
    end;
  end else
  begin
    with Canvas do
    begin
      Brush.Color := clBtnFace;
      FillRect(ClientRect);
    end;
    R := ClientRect;
    if FDown then DrawEdge(Canvas.Handle, R, EDGE_SUNKEN, BF_RECT)
      else DrawEdge(Canvas.Handle, R, EDGE_RAISED, BF_RECT);
  end;
  if not(FGlyph.Empty) then
  begin
    X := Width div 2 - FGlyph.Width div 2;
    Y := Height div 2 - FGlyph.Height div 2;
    Canvas.Draw(X, Y, FGlyph);
  end;
  TGraphicsProvider.DrawTextRect(Canvas, ClientRect, taCenter, Text);
end;

procedure TSmallButton.WMEraseBkGnd(var Message: TWMEraseBkGnd);
begin
  Message.Result := 1;
end;

procedure TSmallButton.SetKind(const Value: TSmallButtonKind);
begin
  FKind := Value;
  Invalidate;
end;

destructor TSmallButton.Destroy;
begin
  FGlyph.Free;
  FGlyph := nil;
  inherited;
end;

{ TPopupView }

constructor TPopupView.Create(AOwner: TComponent);
begin
  inherited;
  ControlStyle := ControlStyle + [csNoDesignVisible];
  BorderWidth := 2;
  FDropMode := dmClosed;
  FFullOpened := False;
  Visible := False;
end;

procedure TPopupView.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  with Params do
  begin
    WndParent := GetDesktopWindow;
    Style := WS_CLIPSIBLINGS or WS_CHILD;
    ExStyle := WS_EX_TOPMOST or WS_EX_TOOLWINDOW;
    WindowClass.Style := CS_DBLCLKS or CS_SAVEBITS;
  end;
end;

procedure TPopupView.CreateWnd;
begin
  inherited CreateWnd;
  Windows.SetParent(Handle, 0);
  VertScrollBar.LargeChange := 10;
end;

procedure TPopupView.DoDeactivate;
begin
  if Assigned(FOnDeactivate) then FOnDeactivate(Self);
end;

procedure TPopupView.DoInput(Value: string);
begin
  if Assigned(FOnInput) then FOnInput(Self, Value);
end;

procedure TPopupView.DrawBorder;
var
  DC: HDC;
  BRUSH1, BRUSH2: HBRUSH;
  R: TRect;
begin
  DC := GetWindowDC(Handle);
  BRUSH1 := CreateSolidBrush(GetSysColor(COLOR_3DDKSHADOW));
  BRUSH2 := CreateSolidBrush(clWhite);
  try
    GetWindowRect(Handle, R);
    OffsetRect(R, -R.Left, -R.Top);
    FrameRect(DC, R, BRUSH1);
    InflateRect(R, -1, -1);
    FrameRect(DC, R, BRUSH2);
  finally
    ReleaseDC(Handle, DC);
    DeleteObject(BRUSH1);
    DeleteObject(BRUSH2);
  end;
end;

procedure TPopupView.Popup(X, Y: Integer);
begin
  { make popup always full visible }
  if X + Width > Screen.WorkAreaWidth then X := X - (X + Width - Screen.WorkAreaWidth) - 1;
  if X < 0 then X := 0;
  SetWindowPos(Handle, HWND_TOP, X, Y, Width, Height, SWP_SHOWWINDOW);
  DropMode := dmOpen;
  FFullOpened := False;
	Visible := True;
  SetCaptureControl(Self);
end;

procedure TPopupView.CMMouseEnter(var Message: TMessage);
begin
  ReleaseCapture;
end;

procedure TPopupView.CMMouseLeave(var Message: TMessage);
begin
	if DropMode = dmOpen then SetCapture(Handle);
end;

procedure TPopupView.WMEraseBkGnd(var Message: TWMEraseBkGnd);
begin
  Message.Result := 1;
end;

procedure TPopupView.WMNCPaint(var Message: TWMNCPaint);
begin
	inherited;
  DrawBorder;
end;

procedure TPopupView.MouseUp(Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
begin
  inherited;
  if not FFullOpened then
	begin
	  FFullOpened := True;
    SetCaptureControl(Self);
	end else
  begin
    if PtInRect(ClientRect, Point(X, Y)) then AcquireValue(X, Y)
      else if DropMode = dmOpen then ClosePopup;
  end;
end;

procedure TPopupView.ClosePopup;
begin
  DropMode := dmClosed;
  ReleaseCapture;
  ShowWindow(Handle, SW_HIDE);
  DoDeactivate;
end;

{ TPopupList }

constructor TPopupList.Create(AOwner: TComponent);
begin
  inherited;
  FDropDownCount := 8;
  FHoverIndex := 0;
  FItemHeight := sizListItemHeight;
  FOldHoverIndex := 0;
  ClientHeight := 50;
  ClientWidth := 80;
end;

function TPopupList.GetVertOffset(FromPos, ToPos: Integer): Integer;
begin
  Result := (FromPos - ToPos) * FItemHeight;
end;

procedure TPopupList.SetDropDownCount(const Value: Integer);
begin
  FDropDownCount := Value;
end;

procedure TPopupList.AcquireValue(X, Y: Integer);
begin
  FItemIndex := Y div FItemHeight + VertScrollBar.Position;
  DoInput(Items[FItemIndex]);
end;

procedure TPopupList.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if PtInRect(ClientRect, Point(X, Y)) then
  begin
    FOldHoverIndex := FHoverIndex;
    FHoverIndex := Y div FItemHeight + VertScrollBar.Position;
    if FOldHoverIndex <> FHoverIndex then
    begin
      RefreshItem(FOldHoverIndex);
      RefreshItem(FHoverIndex);
    end;
  end;
end;

procedure TPopupList.Paint;
var
	i, t: Integer;
  r: TRect;
  Value: string;
begin
  inherited;
  Canvas.Font := Font;
  VertScrollClipRect := ClientRect;
  t := 0;
 	for i := VertScrollBar.Position to GetItemCount - 1 do
  begin
    r := Rect(0, t, ClientWidth, t + FItemHeight);
    with Canvas do
    begin
    	if i = FHoverIndex then
      begin
        Brush.Color := clHighlight;
        Font.Color := clHighlightText;
      end else
      begin
	      Brush.Color := clWindow;
        Font.Color := clWindowText;
      end;
      FillRect(r);
      Value := Items[i];
      DrawItem(i, r);
    end;
		inc(t, FItemHeight);
    if t > ClientHeight then Break;
  end;
  Canvas.Brush.Color := clWindow;
  Canvas.FillRect(Rect(0, t, ClientWidth, ClientHeight));
end;

procedure TPopupList.RefreshItem(Index: Integer);
var
	ARect: TRect;
begin
  ARect := Rect(0, ItemHeight * (Index -  VertScrollBar.Position), ClientWidth,
  	ItemHeight * (Index - VertScrollBar.Position) + ItemHeight);
  RedrawWindow(Handle, @ARect, 0, RDW_INVALIDATE);
end;

function TPopupList.GetVertScrollMax: Integer;
begin
  Result := Items.Count - (ClientHeight div FItemHeight);
end;

procedure TPopupList.Popup(X, Y: Integer);
begin
  VertScrollBar.Position := 0;
  VertScrollBar.Max := GetVertScrollMax;
  ScrollToSelected;
  inherited Popup(X, Y);
end;

procedure TPopupList.SetItems(const Value: TStrings);
begin
  FItems := Value;
end;

procedure TPopupList.ScrollToSelected;
var
	i: Integer;
begin
  if (ItemIndex >= 0) and (ItemIndex < Items.Count) then
  begin
    VertScrollBar.Position := ItemIndex;
    FHoverIndex := ItemIndex;
  end else
  begin
  	for i := 0 to Items.Count - 1 do
    begin
		  if Items[i] = Text then
		  begin
	      VertScrollBar.Position := i;
        FHoverIndex := i;
        Exit;
		  end;
    end;
    FHoverIndex := 0;
    VertScrollBar.Position := 0;
  end;
end;

procedure TPopupList.SetImages(const Value: TCustomImageList);
begin
  FImages := Value;
end;

procedure TPopupList.SetShowImages(const Value: Boolean);
begin
  FShowImages := Value;
end;

procedure TPopupList.SetItemIndex(const Value: Integer);
begin
  FItemIndex := Value;
end;

procedure TPopupList.SetItemHeight(const Value: Integer);
begin
  FItemHeight := Value;
  if FItemHeight < 1 then FItemHeight := 1; 
end;

procedure TPopupList.DrawItem(Index: Integer; ARect: TRect);
var
  ALeft, ImageTop: Integer;
  TxtRect: TRect;
begin
  TxtRect := ARect;
  ALeft := ARect.Left + 2;
  if (FShowImages) and (FImages <> nil) then
  begin
    ImageTop := ARect.Top + (FItemHeight div 2 - FImages.Height div 2);
   	if Index < FImages.Count then FImages.Draw(Canvas, ALeft, ImageTop, Index);
    ALeft := ARect.Left + FImages.Width + spaImageToText;
  end;
  TxtRect.Left := ALeft;
  TGraphicsProvider.DrawTextRect(Canvas, TxtRect, taLeftJustify, Items[Index]);
end;

function TPopupList.GetItemCount: Integer;
begin
  Result := FItems.Count;
end;

{ TDatePopup }

constructor TDatePopup.Create(AOwner: TComponent);
begin
  inherited;
  FDay := 1;
  FDown := False;
  FMonth := 1;
  FYear := 1;

  FTodayButton := TSmallButton.Create(Self);
  FTodayButton.Parent := Self;
  FTodayButton.Visible := True;
  FTodayButton.SetBounds(18, 131, 48, 20);
  FTodayButton.Text := 'Today';
  FTodayButton.OnMouseUp := DoButtonMouseUp;

  FColorsButton := TSmallButton.Create(Self);
  FColorsButton.Parent := Self;
  FColorsButton.Visible := True;
  FColorsButton.SetBounds(79, 131, 48, 20);
  FColorsButton.Text := 'None';
  FColorsButton.OnMouseUp := DoButtonMouseUp;

  DoubleBuffered := True;
end;

destructor TDatePopup.Destroy;
begin
  FTodayButton.Free;
  FColorsButton.Free;
  inherited;
end;

procedure TDatePopup.CreateWnd;
begin
  inherited;
  VertScrollBar.Visible := False;
end;

function TDatePopup.GetDayInWeekChar(DayInWeek: Integer): Char;
begin
  Result := 'S';
  case DayInWeek of
  	1: Result := 'S';
  	2: Result := 'M';
  	3: Result := 'T';
  	4: Result := 'W';
  	5: Result := 'T';
  	6: Result := 'F';
  	7: Result := 'S';
  end;
end;

function TDatePopup.GetDateAtPos(ACol, ARow: Integer): TDate;
var
	PastMonth, PastYear, StartingDay, LastDayInPastMonth, DaysInPastMonth, delta: Integer;
  p, ADay: Integer;
begin
	p := ARow * 7 + ACol;
  StartingDay := DayOfWeek(StartOfAMonth(Year, Month));
  if p < StartingDay - 1 then
  begin
    PastYear := Year;
    PastMonth := Month;
    SetPastMonth(PastYear, PastMonth);
    LastDayInPastMonth := DayOfWeek(EndOfAMonth(PastYear, PastMonth));
    DaysInPastMonth := DaysInAMonth(PastYear, PastMonth);
    delta := LastDayInPastMonth - (ACol + 1);
    Result := EncodeDate(PastYear, PastMonth, DaysInPastMonth - delta);
  end
  else if p + 2 > StartingDay + DaysInAMonth(Year, Month) then
  begin
    PastYear := Year;
    PastMonth := Month;
    SetPastMonth(PastYear, PastMonth, False);
    ADay := p - (StartingDay + DaysInAMonth(Year, Month)) + 2;
    Result := EncodeDate(PastYear, PastMonth, ADay);
  end
  else Result := EncodeDate(Year, Month, (ARow * 7) + (ACol - StartingDay + 2));
end;

function TDatePopup.GetMonthName(Month: Integer): WideString;
begin
  if FMonthNames.Count = 12 then Result := FMonthNames[Month - 1] else
    case Month of
      1: Result := 'January';
      2: Result := 'February';
      3: Result := 'March';
      4: Result := 'April';
      5: Result := 'May';
      6: Result := 'June';
      7: Result := 'July';
      8: Result := 'August';
      9: Result := 'September';
      10: Result := 'October';
      11: Result := 'November';
      12: Result := 'December';
    end;
end;

procedure TDatePopup.SetDate(const Value: TDate);
begin
  FDate := Value;
  FSelectedDate := Value;
  Year := YearOf(FDate);
  Month := MonthOf(FDate);
  Day := DayOf(FDate);
end;

procedure TDatePopup.SetDay(const Value: Word);
begin
  FDay := Value;
end;

procedure TDatePopup.SelectDate(X, Y: Integer);
var
	l, t, col, row: Integer;
	r: TRect;
  sd: TDate;
begin
	col := (X - 14) div 17;
  row := (y - 36) div 15;
  sd := GetDateAtPos(col, row);
  if sd = SelectedDate then Exit else SelectedDate := sd;
  l := 14 + (col * 17);
  t := 36 + (row * 15);
  r := Rect(l, t, l + 17, t + 15);
  InvalidateRect(Handle, @FOldRect, False);
  InvalidateRect(Handle, @r, False);
end;

procedure TDatePopup.SetMonth(const Value: Word);
begin
  FMonth := Value;
end;

procedure TDatePopup.SetPastMonth(var AYear, AMonth: Integer; Decrease: Boolean);
begin
	case Decrease of
  	True: if AMonth > 1 then AMonth := AMonth - 1 else
				  begin
				    AYear := AYear - 1;
				    AMonth := 12;
				  end;
    False:	if AMonth < 12 then AMonth := AMonth + 1 else
					  begin
					    AYear := AYear + 1;
					    AMonth := 1;
					  end;
  end;
end;

procedure TDatePopup.SetYear(const Value: Word);
begin
  FYear := Value;
end;

procedure TDatePopup.AcquireValue(X, Y: Integer);
begin
  if PtInRect(Rect(14, 38, ClientWidth - 14, ClientHeight - 20), Point(X, Y))
    then DoInput(DateTimeToStr(GetDateAtPos((X - 14) div 18, (Y - 38) div 15)));
end;

procedure TDatePopup.DoButtonMouseUp(Sender: TObject; Button: TMouseButton;
	Shift: TShiftState; X, Y: Integer);
begin
  if TSmallButton(Sender).Caption = 'Today' then DoInput(DateTimeToStr(Today));
  if TSmallButton(Sender).Caption = 'None' then DoInput('');
//  ClosePopup;
end;

procedure TDatePopup.MouseDown(Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
begin
  inherited;
  if PtInRect(Rect(0, 0, 18, 18), Point(X, Y)) then
  begin
    if Month > 1 then Month := Month - 1 else
    begin
	    Year := Year - 1;
      Month := 12;
    end;
    Invalidate;
  end;
  if PtInRect(Rect(ClientWidth - 18, 0, ClientWidth, 18), Point(X, Y)) then
  begin
    if Month < 12 then Month := Month + 1 else
    begin
	    Year := Year + 1;
      Month := 1;
    end;
    Invalidate;
  end;
  if PtInRect(Rect(14, 38, ClientWidth - 14, ClientHeight - 20), Point(X, Y)) then
  begin
    FDown := True;
    SelectDate(X, Y);
  end;
end;

procedure TDatePopup.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if (FDown) and (PtInRect(Rect(14, 38, ClientWidth - 14, ClientHeight - 20), Point(X, Y))) then
  begin
    SelectDate(X, Y);
  end;
end;

procedure TDatePopup.MouseUp(Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
begin
	if not PtInRect(Rect(0, 0, ClientWidth, 19), Point(X, Y)) then inherited;
  FDown := False;
end;

procedure TDatePopup.Paint;
var
	i, X, Y, p: Integer;
	dy, dm, dd, diw: Integer;
  r: TRect;
begin
  inherited;
  X := 14;
  Y := 36;
  p := 0;
  with Canvas do
  begin
    Font.Assign(Self.Font);
    Font.Color := clWindowText;
    Brush.Color := Self.Color;
    FillRect(Rect(0, 0, ClientWidth, ClientHeight));
    for i := 1 to 7 do
    begin
      TGraphicsProvider.DrawTextRect(Canvas, Rect(X, 20, X + 15, 34), taRightJustify, GetDayInWeekChar(i));
      Inc(X, 17);
    end;
	  X := 14;
    Pen.Color := clGrayText;
    MoveTo(14, 34);
    LineTo(ClientWidth - 15, 34);
    Pen.Color := clGrayText;
    MoveTo(14, 126);
    LineTo(ClientWidth - 15, 126);

		{ draw top rectangle }
    if not IsThemed	then Brush.Color := clBtnFace
    	else Brush.Color := TGraphicsProvider.BlendColor(clGradientInactiveCaption, clWindow, 249);
				
    FillRect(Rect(2, 2, ClientWidth -2 , 18));
    Font.Color := clWindowText;
    TGraphicsProvider.DrawTextRect(Canvas, Rect(0, 0, ClientWidth, 19), taCenter, GetMonthName(Month) + ' ' + IntToStr(Year));
    { draw left and right arrow }
    Brush.Color := clWindowText;
    Pen.Color := clWindowText;
    Polygon([Point(12, 5), Point(12, 13), Point(8, 9)]);
    Polygon([Point(ClientWidth - 13, 5), Point(ClientWidth - 13, 13), Point(ClientWidth - 9, 9)]);
    dy := Year;
    dm := Month;
    diw := 1;
    if DayOfWeek(StartOfAMonth(Year, Month)) > 1 then
    begin
      SetPastMonth(dy, dm);
      dd := DaysInAMonth(dy, dm) - DayOfWeek(StartOfAMonth(Year, Month)) + 2;
    end else dd := 1;
    while p < 42 do
    begin
    	r := Rect(X, Y, X + 15, Y + 15);
      if dm = Month then Font.Color := clWindowText else Font.Color := clGrayText;
      if EncodeDate(dy, dm, dd) = SelectedDate then
      begin
      	if IsThemed then Brush.Color := RGB(251, 230, 148) else Brush.Color := clSilver;
        FillRect(Rect(X, Y, X + 17, Y + 15));
        FOldRect := Rect(X, Y, X + 17, Y + 15);
      end;
      if EncodeDate(dy, dm, dd) = Today then
      begin
      	if IsThemed then Brush.Color := clMaroon else Brush.Color := clHighlight;
        FrameRect(Rect(X, Y, X + 17, Y + 15));
      end;
      TGraphicsProvider.DrawTextRect(Canvas, r, taRightJustify, IntToStr(dd));
      Inc(p);
      inc(dd);
      if dd > DaysInAMonth(dy, dm) then
			begin
	      SetPastMonth(dy, dm, False);
        dd := 1;
			end;
      Inc(X, 17);
      Inc(diw);
      if diw > 7 then
      begin
        X := 14;
        Inc(Y, 15);
        diw := 1;
      end;
    end;
  end;
end;

procedure TDatePopup.SetMonthNames(const Value: TStrings);
begin
  FMonthNames := Value;
end;

{ TColorPopup }

constructor TColorPopup.Create(AOwner: TComponent);
begin
  inherited;
  FColorsButton := TSmallButton.Create(Self);
  FNoneButton := TSmallButton.Create(Self);
  with FColorsButton do
  begin
    Parent := Self;
    Left := 160;
    Top := 4;
    Width := 20;
    Height := 20;
    Visible := True;
//    Kind := sbkTool;
    OnClick := DoColorsButtonClick;
    Glyph.LoadFromResourceName(HInstance, 'MORECOLORSBUTTON');
    Glyph.TransparentColor := clLime;
    Glyph.Transparent := True;
  end;
  with FNoneButton do
  begin
    Parent := Self;
    Left := 180;
    Top := 4;
    Width := 20;
    Height := 20;
    Visible := True;
//    Kind := sbkTool;
    OnClick := DoNoneButtonClick;
    Glyph.LoadFromResourceName(HInstance, 'NONECOLOR');
  end;
  GenerateColorMatrix;
end;

procedure TColorPopup.CreateWnd;
begin
  inherited;
  VertScrollBar.Visible := False;
  BorderWidth := 1;
end;

procedure TColorPopup.GenerateColorMatrix;
var
  i, j, r, g, b, c: Integer;
begin
  r := 0;
  g := 0;
  b := 0;
  c := 0;
  for i := 0 to 11 do
  begin
    FColorMatrix[0, i] := clBlack;
    FColorMatrix[2, i] := clBlack;
  end;
  for i := 0 to 5 do
  begin
    FColorMatrix[1, i] := RGB(c, c, c);
    c := c + 51;
  end;
  FColorMatrix[1, 6] := RGB(255, 0, 0);
  FColorMatrix[1, 7] := RGB(0, 255, 0);
  FColorMatrix[1, 8] := RGB(0, 0, 255);
  FColorMatrix[1, 9] := RGB(255, 255, 0);
  FColorMatrix[1, 10] := RGB(0, 255, 255);
  FColorMatrix[1, 11] := RGB(255, 0, 255);

  for i := 0 to 11 do
  begin
    for j := 3 to 20 do
    begin
      FColorMatrix[j, i] := RGB(r, g, b);
      Inc(g, 51);
      if g > 255 then
      begin
        g := 0;
        Inc(r, 51);
      end;
    end;
    Inc(b, 51);
    g := 0;
    if i = 5 then b := 0;
    if i < 5 then r := 0 else r := 153;
  end;
end;

procedure TColorPopup.SetSelectedColor(const Value: TColor);
begin
  FSelectedColor := Value;
end;

procedure TColorPopup.SetWebColorFormat(const Value: Boolean);
begin
  FWebColorFormat := Value;
end;

function TColorPopup.GetValueText(AColor: TColor): string;
begin
  case WebColorFormat of
    True: Result := HTMLColorToString(AColor);
    False: Result := ColorToString(AColor);
  end;
end;

procedure TColorPopup.AcquireValue(X, Y: Integer);
var
  Col, Row: Integer;
begin
  Col := X div sizColorStep;
  Row := (Y - spaColorsTop) div sizColorStep;
  if (Col >= 0) and (Col <= 21) and (Row >= 0) and (Row <= 11) then
  case WebColorFormat of
    True: DoInput(HTMLColorToString(FColorMatrix[Col, Row]));
    False: DoInput(ColorToString(FColorMatrix[Col, Row]));
  end else DoInput('');
end;

procedure TColorPopup.DrawColorInfo(AColor: TColor);
var
  TextInCorner: string;
  ARect: TRect;
begin
  with Canvas do
  begin
    Font.Assign(Self.Font);
    Brush.Color := clBtnFace;
    TextInCorner := GetValueText(AColor);
    Canvas.TextRect(Rect(45, 8, 105, 25), 45, 8, TextInCorner);
    Pen.Color := clBlack;
    if AColor <> clNone then
    begin
      Brush.Color := AColor;
      Rectangle(4, 4, 39, 24);
    end else
    begin
      ARect := Rect(4, 4, 39, 24);
      Brush.Color := clWhite;
      Rectangle(ARect);
      Pen.Color := clRed;
      InflateRect(ARect, -1, -1);
      MoveTo(ARect.Left, ARect.Top);
      LineTo(ARect.Right, ARect.Bottom);
      MoveTo(ARect.Left, ARect.Bottom - 1);
      LineTo(ARect.Right, ARect.Top - 1);
    end;
  end;
end;

procedure TColorPopup.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited;

end;

procedure TColorPopup.MouseMove(Shift: TShiftState; X, Y: Integer);
var
  Col, Row: Integer;
begin
  inherited;
  Col := X div sizColorStep;
  Row := (Y - spaColorsTop) div sizColorStep;
  if (Col >= 0) and (Col <= 21) and (Row >= 0) and (Row <= 11)
    then DrawColorInfo(FColorMatrix[Col, Row])
      else DrawColorInfo(SelectedColor);
end;

procedure TColorPopup.DoColorsButtonClick(Sender: TObject);
var
  ADialog: TColorDialog;
begin
  ADialog := TColorDialog.Create(Self);
  ClosePopup;
  if ADialog.Execute then
  begin
    case WebColorFormat of
      False: DoInput(ColorToString(ADialog.Color));
      True: DoInput(HTMLColorToString(ADialog.Color));
    end;
  end;
end;

procedure TColorPopup.DoNoneButtonClick(Sender: TObject);
begin
//  ClosePopup;
  DoInput('');
end;

procedure TColorPopup.Paint;
var
  i, j, x, y: Integer;
  ColorBoxRect, SelectionRect: TRect;
begin
  inherited;
  y := spaColorsTop;

  with Canvas do
  begin
    Brush.Color := clBtnFace;
    FillRect(ClientRect);
    Pen.Color := clBlack;

    for i := 0 to 11 do
    begin
      x := 0;
      for j := 0 to 20 do
      begin
        Brush.Color := FColorMatrix[j, i];
      	ColorBoxRect := Rect(x, y, x + sizColorBox, y + sizColorBox);
        if SelectedColor = FColorMatrix[j, i] then SelectionRect := ColorBoxRect;
        Rectangle(ColorBoxRect);
        x := x + sizColorStep;
      end;
      y := y + sizColorStep;
    end;
    if SelectedColor <> clNone then
    begin
      Brush.Color := clWhite;
      FrameRect(SelectionRect);
    end;
  end;
  DrawColorInfo(SelectedColor);
end;

{ TFontPopup }

procedure TFontPopup.DrawItem(Index: Integer; ARect: TRect);
var
  TextLeft: Integer;
  TxtRect: TRect;
begin
  TxtRect := ARect;
  TextLeft := 2;
  TxtRect.Left := TextLeft;
  with Canvas do
  begin
    Font.Size := ItemHeight - 8;
    Font.Name := Items[Index];
  end;
  TGraphicsProvider.DrawTextRect(Canvas, TxtRect, taLeftJustify, Items[Index]);
end;

end.
