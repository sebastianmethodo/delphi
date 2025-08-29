{
  PropertiesView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

{*$DEFINE DEBUG}

unit PropertyItemDisplay;

interface

uses
  Types, Classes, Graphics, PropertiesCommon, PropertyItems, Controls, Dialogs,
  SysUtils, ThemesSupport, ExtCtrls, SharedCommon, Math;

type
  TColorMember = (cmBorderDown, cmButtonNormal, cmButtonChecked, cmButtonDown, cmButtonHover);
	TButtonState = (bsDown, bsNormal);

  TTextualItemDisplay = class(TItemDisplay)
  protected
    function GetTextRect: TRect; virtual;
    procedure PaintValueData; virtual;
  public
    procedure PaintValue; override;
  end;

  TMemoItemDisplay = class(TTextualItemDisplay)
  protected
    procedure PaintValueData; override;
  end;

  TColorItemDisplay = class(TTextualItemDisplay)
  protected
    procedure PaintPreview(PreviewRect: TRect); override;
  end;

  TFontNameItemDisplay = class(TTextualItemDisplay)
  protected
    procedure PaintPreview(PreviewRect: TRect); override;
  end;

  TToolbarItemDisplay = class(TItemDisplay)
  private
    FDownIndex: Integer;
    FHintWindow: THintWindow;
    FHoverIndex: Integer;
    FSelectedIndex: Integer;
  protected
    function GetButtonAtPos(X, Y: Integer): Integer;
    function GetButtonRect(ButtonIndex: Integer): TRect;
    procedure DrawButton(const ARect: TRect; Checked, Hover, Down: Boolean;
      ButtonIndex: Integer); virtual;
    procedure DrawToolbar; virtual;
    procedure PaintBackground; override;
    procedure ShowHint(ButtonIndex: Integer);
  public
    constructor Create(AItem: TCustomPropertyItem); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseLeave; override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure PaintValue; override;
  end;

  TCheckBoxItemDisplay = class(TToolbarItemDisplay)
  protected
    procedure DrawButton(const ARect: TRect; Checked, Hover, Down: Boolean;
      ButtonIndex: Integer); override;
  public
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
  end;

  TTrackBarItemDisplay = class(TItemDisplay)
  private
    FDown: Boolean;
    FHover: Boolean;
    function GetTextWidth: Integer;
    function GetTrackWidth: Integer;
  protected
    function GetPositionAtPos(X, Y: Integer): Integer;
    procedure DrawClassicTrackBar(ARect: TRect);
    procedure DrawTrackBar(ARect: TRect; Position, Max, Min, Margin: Integer);
  public
    constructor Create(AItem: TCustomPropertyItem); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseLeave; override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure PaintValue; override;
  end;

  TRadioItemDisplay = class(TItemDisplay)
  private
    FDown: Boolean;
    FHover: Boolean;
  public
    constructor Create(AItem: TCustomPropertyItem); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseLeave; override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure PaintValue; override;
  end;

implementation

uses
  Windows, PropertiesView, PropertyItemClasses, PropertyUtils, SharedDraw,
  DateUtils;

{ TTextualItemDisplay }

function TTextualItemDisplay.GetTextRect: TRect;
begin
  Result := ClientRect;
  with Item as TCustomTextualItem do
  begin
    if ShowPreview
      then Result.Left := Result.Left + spaPreviewStart + sizPreview + spaPreviewToText
      else Result.Left := Result.Left + spaTextStart;
  end;
end;

procedure TTextualItemDisplay.PaintValue;
begin
  inherited;
  PaintValueData;
end;

procedure TTextualItemDisplay.PaintValueData;
begin
  with Canvas do
  begin
    Font.Assign(Item.ValueFont);
    if Item.Value = '' then
    begin
      Font.Color := clGrayText;
      TGraphicsProvider.DrawTextRect(Canvas, GetTextRect, taLeftJustify, Item.EmptyValue, BiDiMode);
    end else
    begin
      with Item as TTextualItem do
      begin
        if PasswordChar = #0 then TGraphicsProvider.DrawTextRect(Canvas, GetTextRect, taLeftJustify, Item.Value, BiDiMode)
          else TGraphicsProvider.DrawTextRect(Canvas, GetTextRect, taLeftJustify, StringOfChar(PasswordChar, Length(Value)), BiDiMode);
      end;
    end;
  end;
end;

{ TColorItemDisplay }

procedure TColorItemDisplay.PaintPreview(PreviewRect: TRect);
begin
  with Canvas do
  begin
    if Item.AsString <> '' then
    begin
      case TColorItem(Item).ColorKind of
        ckDelphi: Brush.Color := StringToColor(Item.Value);
        ckWeb: Brush.Color := GetColorFromHTML(Item.Value);
      end;
      FillRect(PreviewRect);
    end else
    begin
      Brush.Color := clWhite;
      FillRect(PreviewRect);
      Pen.Color := clRed;
      MoveTo(PreviewRect.Left, PreviewRect.Top);
      LineTo(PreviewRect.Right, PreviewRect.Bottom);
      MoveTo(PreviewRect.Left, PreviewRect.Bottom - 1);
      LineTo(PreviewRect.Right, PreviewRect.Top - 1);
    end;
  end;
end;

{ TFontNameItemDisplay }

procedure TFontNameItemDisplay.PaintPreview(PreviewRect: TRect);
begin
  Canvas.Font.Assign(Item.ValueFont);
  TDisplayProvider.DrawFontPreview(Canvas, PreviewRect, Item.Value);
end;

{ TToolbarItemDisplay }

constructor TToolbarItemDisplay.Create(AItem: TCustomPropertyItem);
begin
  inherited;
  FDownIndex := -1;
  FHintWindow := THintWindow.Create(nil);
  FHoverIndex := -1;
  FSelectedIndex := 0;
end;

function TToolbarItemDisplay.GetButtonAtPos(X, Y: Integer): Integer;
var
  Plus: Integer;
begin
  Result := -1;
  with Item as TToolbarItem do case Alignment of
    baLeftJustify: Result := X div ButtonWidth;
    else
      begin
        Plus := (ClientRect.Right - ClientRect.Left) - (Count * ButtonWidth);
        if X < Plus then Exit;
        Result := (X - Plus) div ButtonWidth;
      end;
  end;
end;

function TToolbarItemDisplay.GetButtonRect(ButtonIndex: Integer): TRect;
var
  ButtonLeft: Integer;
begin
  ButtonLeft := 0;
  with Item as TToolbarItem do
  begin
    case Alignment of
      baLeftJustify: ButtonLeft := ClientRect.Left + ButtonIndex * ButtonWidth;
      baRightJustify: ButtonLeft := (ClientRect.Right - ButtonWidth) - ((Count - 1 - ButtonIndex) * ButtonWidth);
    end;
    Result := Rect(ButtonLeft, ClientRect.Top, ButtonLeft + ButtonWidth, ClientRect.Bottom);
  end;
end;

procedure TToolbarItemDisplay.DrawButton(const ARect: TRect; Checked, Hover, Down: Boolean;
  ButtonIndex: Integer);
var
  X, Y: Integer;
	procedure DrawClassicButton;
  var
    FrRect: TRect;
	begin
    FrRect := ARect;
    if Hover then
    begin
      if Checked or Down then
      begin
        Canvas.Brush.Color := clBtnFace;
        Canvas.FillRect(ARect);
        Frame3D(Canvas, FrRect, clBtnShadow, clBtnHighlight, 1);
      end else
      begin
        Canvas.Brush.Color := clBtnFace;
        Canvas.FillRect(ARect);
        Frame3D(Canvas, FrRect, clBtnHighlight, clBtnShadow, 1);
      end;
    end else
    begin
      if Checked or Down then
      begin
        Canvas.Brush.Color := cl3DLight;
        Canvas.FillRect(ARect);
        Frame3D(Canvas, FrRect, clBtnShadow, clBtnHighlight, 1);
      end;
    end;
	end;

  procedure DrawThemedButton;
  var
    Index: Integer;
  begin
    Index := 0;
    if Hover then Index := 2;
    if Checked then if Hover then Index := 6 else Index := 5;
    if Down then Index := 3;
    ThemeRect(Item.GetParentControl.Handle, Canvas.Handle, ARect, teToolbar, tcToolbarButton, Index);
  end;

  procedure DrawOffice2003Button;
  begin
    if Hover then
    begin
      if Down or Checked then
      begin
        TGraphicsProvider.DrawGradient(Canvas, ARect, GetColor(ceToolBtnDFromColor), GetColor(ceToolBtnDToColor));
      end else
      begin
        TGraphicsProvider.DrawGradient(Canvas, ARect, GetColor(ceToolBtnHFromColor), GetColor(ceToolBtnHToColor));
      end;
      Canvas.Brush.Color := GetColor(ceToolBtnBorder);
      Canvas.FrameRect(ARect);
    end else
    begin
      if Checked then
      begin
        TGraphicsProvider.DrawGradient(Canvas, ARect, GetColor(ceToolBtnFromColor), GetColor(ceToolBtnToColor));
      end;
      Canvas.Brush.Color := GetColor(ceToolBtnBorder);
      Canvas.FrameRect(ARect);
    end;
  end;
  
  procedure DrawWhidbeyButton;
  begin
    Canvas.Pen.Color := clHighlight;
    if Hover then
    begin
      if Down or Checked then
      begin
        Canvas.Brush.Color := BlendColor(clHighlight, clWindow, 160);
      end else
      begin
        Canvas.Brush.Color := BlendColor(clHighlight, clWindow, 80);
      end;
      Canvas.Rectangle(ARect);
    end else
    begin
      if Checked then Canvas.Brush.Color := BlendColor(clHighlight, clWindow, 35);
      Canvas.Rectangle(ARect);
    end;
  end;

begin
  if Checked or Hover then
    case (Item.GetParentControl as TPropertiesView).Style of
      psDefault: if UseThemes then DrawThemedButton else DrawClassicButton;
      psOffice2003: DrawOffice2003Button;
      psWhidbey: DrawWhidbeyButton;
    end;
  with Item as TToolbarItem do
  begin
    Buttons[ButtonIndex].Glyph.Transparent := True;
    Buttons[ButtonIndex].Glyph.TransparentColor := Buttons[ButtonIndex].Glyph.Canvas.Pixels[0, Buttons[ButtonIndex].Glyph.Height - 1];
    X := ARect.Left + ((ButtonWidth div 2) - (Buttons[ButtonIndex].Glyph.Width div 2));
    Y := ARect.Top + (((ClientRect.Bottom - ClientRect.Top) div 2) - (Buttons[ButtonIndex].Glyph.Height div 2));
    ApplyBitmap(Canvas, X, Y, Buttons[ButtonIndex].Glyph);
  end;
end;

procedure TToolbarItemDisplay.DrawToolbar;
var
  i: Integer;
  r: TRect;
begin
  with Canvas, Item as TToolbarItem do
  begin
    for i := 0 to Count - 1 do
    begin
      Brush.Color := clHighlight;
      if Buttons[i].Divider then
      begin
        r := GetButtonRect(i);
        Pen.Color := clGrayText;
        MoveTo(r.Left + (r.Right - r.Left) div 2, r.Top + 2);
        LineTo(r.Left + (r.Right - r.Left) div 2, r.Bottom - 2);
      end else DrawButton(GetButtonRect(i), Buttons[i].Checked, i = FHoverIndex, i = FDownIndex, i);
    end;
    Canvas.Font.Assign(Item.ValueFont);
	  if ShowText then
    begin
      case Alignment of
        baLeftJustify: DrawTextRect(Canvas, Rect(2 + ClientRect.Left + Count * ButtonWidth, ClientRect.Top, ClientRect.Right, ClientRect.Bottom), AsString);
        baRightJustify: DrawTextRect(Canvas, Rect(2 + ClientRect.Left, ClientRect.Top, ClientRect.Right - Count * ButtonWidth, ClientRect.Bottom), AsString);
      end;
		end;
  end;
end;

procedure TToolbarItemDisplay.PaintValue;
begin
  inherited PaintValue;
  DrawToolbar;
end;

procedure TToolbarItemDisplay.PaintBackground;
begin
  if TToolbarItem(Item).DrawBackground then
  begin
    case Style of
      psDefault:
      if IsThemed then ThemeRect(Item.GetParentControl.Handle, Canvas.Handle, ClientRect, teRebar, 0, 1) else
      begin
        Canvas.Brush.Color := clBtnFace;
        Canvas.FillRect(ClientRect);
      end;
      psOffice2003: TGraphicsProvider.DrawGradient(Canvas, ClientRect, GetColor(ceToolbarFromColor), GetColor(ceToolbarToColor));
    end;
  end else inherited;
end;                                       

procedure TToolbarItemDisplay.MouseDown(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ButtonIndex: Integer;
begin
  with Item as TToolbarItem do
  begin
    ButtonIndex := GetButtonAtPos(X, Y);
    if (ButtonIndex < Count) and (ButtonIndex >= 0) then
    begin
      FDownIndex := ButtonIndex;
      RefreshButton(FDownIndex);
    end;
  end;
end;

procedure TToolbarItemDisplay.MouseMove(Shift: TShiftState; X, Y: Integer);
var
  ButtonIndex, FOldHoverIndex: Integer;
begin
  with Item as TToolbarItem do
  begin
    ButtonIndex := GetButtonAtPos(X, Y);
    if ButtonIndex <> FHoverIndex then
    begin
      FOldHoverIndex := FHoverIndex;
      FHoverIndex := ButtonIndex;
      if (ButtonIndex < Count) and (ButtonIndex >= 0) then
      begin
        RefreshButton(FHoverIndex);
        RefreshButton(FOldHoverIndex);
      end else RefreshButton(FOldHoverIndex);
    end;
  end;
end;

procedure TToolbarItemDisplay.MouseUp(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ButtonIndex: Integer;
begin
  with Item as TToolbarItem do
  begin
    if FDownIndex > -1 then
    begin
      RefreshButton(FDownIndex);
      FDownIndex := -1;
    end;
    ButtonIndex := GetButtonAtPos(X, Y);
    if (ButtonIndex < Count) and (ButtonIndex >= 0) then
    begin
      if Buttons[ButtonIndex].AutoCheck then Checked[ButtonIndex] := not Checked[ButtonIndex] else
      begin { simple click }
        ButtonClick(ButtonIndex);
      end;
    end;
  end;
end;

procedure TToolbarItemDisplay.MouseLeave;
begin
  with Item as TToolbarItem do
    if (FHoverIndex < Count) and (FHoverIndex >= 0) then
    begin
      RefreshButton(FHoverIndex);
      FHoverIndex := -1;
    end;
end;

procedure TToolbarItemDisplay.ShowHint(ButtonIndex: Integer);
begin

end;

procedure TToolbarItemDisplay.KeyDown(var Key: Word; Shift: TShiftState);
var
  KeyIndex: Integer;
  function FindButton(AKeyIndex: Integer): Integer;
  var
    i, c: Integer;
  begin
    Result := 0;
    c := 0;
    with Item as TToolbarItem do
      for i := 0 to Buttons.Count - 1 do
      begin
        if not Buttons[i].Divider then
        begin
          if c = AKeyIndex then
          begin
            Result := i;
            Break;
          end;
          Inc(c);
        end;
      end;
  end;
begin
  if (Key < 49) or (Key > 59) then Exit;
  KeyIndex := FindButton(Key - 48 - 1);
  with Item as TToolbarItem do
  begin
    if Buttons[KeyIndex].AutoCheck then Buttons[KeyIndex].Checked := not Buttons[KeyIndex].Checked;
  end;
end;

{ TTrackBarItemDisplay }

constructor TTrackBarItemDisplay.Create(AItem: TCustomPropertyItem);
begin
  inherited;
  FDown := False;
  FHover := False;
end;

procedure TTrackBarItemDisplay.DrawClassicTrackBar(ARect: TRect);
var
  w: Integer;
begin
  with Canvas, ARect do
  begin
    w := Right - Left;
    Brush.Color := clBtnFace;
    Pen.Color := clBtnFace;
    Polygon([Point(Left, Top),
      Point(Right, Top), Point(Right, Bottom - w div 2),
      Point(Left + w div 2, Bottom), Point(Left, Bottom - w div 2),
      Point(Left, Top)]);
    Pen.Color := clBtnHighlight;
    MoveTo(Right - 1, Top);
    LineTo(Left, Top);
    LineTo(Left, Bottom - w div 2);
    LineTo(Left + w div 2, Bottom);
    Pen.Color := cl3DDkShadow;
    LineTo(Right, Bottom - w div 2);
    LineTo(Right, Top - 1);
    Pen.Color := cl3DLight;
    MoveTo(Right - 2, Top + 1);
    LineTo(Left + 1, Top + 1);
    LineTo(Left + 1, Bottom - w div 2);
    LineTo(Left + w div 2, Bottom - 1);
    Pen.Color := clBtnShadow;
    LineTo(Right - 1, Bottom - w div 2);
    LineTo(Right - 1, Top);
  end;
end;

procedure TTrackBarItemDisplay.DrawTrackBar(ARect: TRect; Position, Max,
  Min, Margin: Integer);
var
  TrackRect, GripRect: TRect;
  GripWidth, GripHeight, Distance, ElIndex: Integer;
begin
  TrackRect := ARect;
  TrackRect.Left := TrackRect.Left + GetTextWidth;                                    
  InflateRect(TrackRect, -Margin, -Margin);
  { calculate position }
  Distance := Round(GetTrackWidth * ((Position - Min) / (Max - Min)));
  Inc(Distance, TrackRect.Left);
  GripHeight := (TrackRect.Bottom - TrackRect.Top) + 10;
  GripWidth := GripHeight - 4;
  with GripRect do
  begin
    Left := Distance - (GripWidth div 2);
    Top := ((TrackRect.Bottom - TrackRect.Top) div 2 - GripHeight div 2) + TrackRect.Top;
    Right := Left + GripWidth;
    Bottom := Top + GripHeight;
  end;
  case IsThemed and UseThemes of
    True:
    begin
      ElIndex := 1;
      if FHover then ElIndex := 2;
      if FDown then ElIndex := 3;
      if not Item.Enabled then ElIndex := 5;
      ThemeRect(Item.GetParentControl.Handle, Canvas.Handle, TrackRect, teTrackBar, 1, 1);
      ThemeRect(Item.GetParentControl.Handle, Canvas.Handle, GripRect, teTrackBar, 4, ElIndex);
    end;
    False:
    begin
      Canvas.Brush.Color := clBtnFace;
      Canvas.FillRect(TrackRect);
      Frame3D(Canvas, TrackRect, cl3DDkShadow, clBtnHighlight, 1);
      InflateRect(GripRect, -1, -1);
      DrawClassicTrackBar(GripRect);
    end;
  end;
end;

function TTrackBarItemDisplay.GetPositionAtPos(X, Y: Integer): Integer;
var
  AreaRect: TRect;
  Spot: Integer;
begin
  Result := -1;
  with Item as TTrackBarItem do
  begin
    AreaRect := ClientRect;
    OffsetRect(AreaRect, -AreaRect.Left, -AreaRect.Top);
    InflateRect(AreaRect, -Margin, 0);
    if PtInRect(AreaRect, Point(X, Y)) then
    begin
      X := X - GetTextWidth;
      Spot := X - Margin;
      Result := Round((Spot / GetTrackWidth) * ((Max + 1) - Min)) + Min;
    end;
  end;
end;

function TTrackBarItemDisplay.GetTextWidth: Integer;
begin
  with Item as TTrackBarItem do
  begin
    if ShowText then
    begin
      Canvas.Font.Assign(ValueFont);
      Result := Canvas.TextWidth(IntToStr(Max) + TextAfter) + 2;
    end else Result := 0;
  end;
end;

function TTrackBarItemDisplay.GetTrackWidth: Integer;
begin
  with Item as TTrackBarItem do
  begin
    Result := (ClientRect.Right - ClientRect.Left) - (Margin * 2);
    Dec(Result, GetTextWidth);
  end;
end;

procedure TTrackBarItemDisplay.KeyDown(var Key: Word; Shift: TShiftState);
var
  Offset: Integer;
begin
  Offset := 1;
  if ssShift in Shift then Offset := 5;
  if ssCtrl in Shift then Offset := 10;
  with Item as TTrackBarItem do
    case Key of
      VK_LEFT: Position := Position - Offset;
      VK_RIGHT: Position := Position + Offset;
    end;
end;

procedure TTrackBarItemDisplay.MouseDown(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  FDown := True;
end;

procedure TTrackBarItemDisplay.MouseLeave;
begin
  inherited;
  FDown := False;
  if FHover then
  begin
    FHover := False;
    PaintValue;
  end;
end;

procedure TTrackBarItemDisplay.MouseMove(Shift: TShiftState; X,
  Y: Integer);
begin
  if not FHover then
  begin
    FHover := True;
    PaintValue;
  end;
  with Item as TTrackBarItem do
    if FDown then
    begin
      Position := GetPositionAtPos(X, Y);
      PaintValue;
    end;
end;

procedure TTrackBarItemDisplay.MouseUp(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  with Item as TTrackBarItem do
    if FDown then
    begin
      Position := GetPositionAtPos(X, Y);
      FDown := False;
      PaintValue;
    end;
end;

procedure TTrackBarItemDisplay.PaintValue;
var
  TxtRect: TRect;
begin
  inherited;
  with Item as TTrackBarItem do
  begin
    DrawTrackBar(ClientRect, Position, Max, Min, Margin);
    if ShowText then
    begin
      TxtRect := ClientRect;
      TxtRect.Left := TxtRect.Left + 2;
      TGraphicsProvider.DrawTextRect(Canvas, TxtRect, taLeftJustify, AsString + TextAfter);
    end;
  end;
end;

{ TRadioItemDisplay }

constructor TRadioItemDisplay.Create(AItem: TCustomPropertyItem);
begin
  inherited;
  FDown := False;
  FHover := False;
end;

procedure TRadioItemDisplay.KeyDown(var Key: Word; Shift: TShiftState);
begin
  with Item as TRadioItem do AsBoolean := not AsBoolean;
end;

procedure TRadioItemDisplay.MouseDown(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if not FDown then
  begin
    FDown := True;
    PaintValue;    
  end;
end;

procedure TRadioItemDisplay.MouseLeave;
begin
  FHover := False;
  PaintValue;
end;

procedure TRadioItemDisplay.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  if not FHover then
  begin
    FHover := True;
    PaintValue;
  end;
end;

procedure TRadioItemDisplay.MouseUp(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  with Item as TRadioItem do
  begin
    if not Checked then Checked := True;
  end;
  if FDown then
  begin
    FDown := False;
    PaintValue;
  end;
end;

procedure TRadioItemDisplay.PaintValue;
  procedure DrawThemedRadioButton;
  var
    RadioRect: TRect;
    ElIndex: Integer;
  begin
    with Item as TRadioItem do
    begin
      RadioRect := ClientRect;
      if not Enabled then
      begin
        if Checked then ElIndex := tiRadioCheckedDisabled else ElIndex := tiRadioDisabled;
        ThemeRect(GetParentControl.Handle, Canvas.Handle, RadioRect, teButton, tcRadioButton, ElIndex);
      end else
      if Checked then
      begin
        if FHover then ElIndex := tiRadioCheckedHover else ElIndex := tiRadioChecked;
        if FDown then ElIndex := tiRadioCheckedDown;
        ThemeRect(GetParentControl.Handle, Canvas.Handle, RadioRect, teButton, tcRadioButton, ElIndex);
      end else
      begin
        if FHover then ElIndex := 2 else ElIndex := 1;
        if FDown then ElIndex := 3;
        ThemeRect(GetParentControl.Handle, Canvas.Handle, RadioRect, teButton, tcRadioButton, ElIndex);
      end;
    end;
  end;
  procedure DrawClassicRadioButon;
  var
    Flags: Integer;
    r: TRect;
  begin
    r := ClientRect;
    InflateRect(r, -1, -1);
    Flags := DFCS_BUTTONRADIO;
    with Item as TRadioItem do
    begin
      if FDown then Flags := Flags or DFCS_PUSHED;
      if Checked then Flags := Flags or DFCS_CHECKED;
      if not Item.Enabled then Flags := Flags or DFCS_INACTIVE;
      if FlatStyle then Flags := Flags or DFCS_MONO;
      DrawFrameControl(Canvas.Handle, r, DFC_BUTTON, Flags);
    end;
  end;
begin
  inherited PaintValue;
  case IsThemed and UseThemes of
    True: DrawThemedRadioButton;
    False: DrawClassicRadioButon;
  end;
end;

{ TCheckBoxItemDisplay }

procedure TCheckBoxItemDisplay.DrawButton(const ARect: TRect; Checked,
  Hover, Down: Boolean; ButtonIndex: Integer);
  procedure DrawThemedMark;
  var
    Index: Integer;
  begin
    Index := 0;
    if Hover then Index := 2;
    if Checked then if Hover then Index := 6 else Index := 5;
    if Down then Index := 3;
    ThemeRect(Item.GetParentControl.Handle, Canvas.Handle, ARect, teButton, tcCheckBox, Index);
  end;
  
  procedure DrawClassicMark;
  var
    Flags: Integer;
    r: TRect;
  begin
    r := ARect;
    InflateRect(r, -1, -1);
    Flags := DFCS_BUTTONCHECK;
    if Down then Flags := Flags or DFCS_PUSHED;
    if Checked then Flags := Flags or DFCS_CHECKED;
    if not Item.Enabled then Flags := Flags or DFCS_INACTIVE;
    if TCheckBoxItem(Item).FlatStyle then Flags := Flags or DFCS_MONO;
    DrawFrameControl(Canvas.Handle, r, DFC_BUTTON, Flags);
  end;

  procedure DrawOffice2003Mark;
  var
    ABitmap: Graphics.TBitmap;
  begin
    ABitmap := Graphics.TBitmap.Create;
    if Checked then ABitmap.LoadFromResourceName(HInstance, 'CHECKED')
      else ABitmap.LoadFromResourceName(HInstance, 'UNCHECKED');
    TDrawProvider.ApplyBitmap(Canvas, ARect.Left, ARect.Top, ABitmap);
    ABitmap.Free;
  end;
begin
  case TCheckBoxItem(Item).Style of
    bsButton: inherited;
    bsCheckMark:
    begin
      case Style of
        psDefault: if IsThemed and UseThemes then DrawThemedMark else DrawClassicMark;
        psOffice2003, psWhidbey: DrawOffice2003Mark;
      end;
    end;
  end;
end;

procedure TCheckBoxItemDisplay.KeyDown(var Key: Word; Shift: TShiftState);
begin
  with Item as TCheckBoxItem do AsBoolean := not AsBoolean;
end;

{ TMemoItemDisplay }

procedure TMemoItemDisplay.PaintValueData;
  procedure DrawLines;
  var
    i: Integer;
    r: TRect;
    B: Graphics.TBitmap;
  begin
    r := GetTextRect;
    B := Graphics.TBitmap.Create;
    B.LoadFromResourceName(HInstance, 'NEWROW');
    B.TransparentColor := clLime;
    B.Transparent := True;
    with Item as TMemoItem do
    begin
      for i := 0 to Lines.Count - 1 do
      begin
        DrawTextRect(Canvas, r, Lines[i]);
        r.Left := r.Left + Canvas.TextWidth(Lines[i]);
        if MultiLineSymbol and (i < Lines.Count - 1) then
        begin
          Canvas.Draw(r.Left, (r.Top + (r.Bottom - r.Top) div 2) - B.Height div 2, B);
          r.Left := r.Left + B.Width;
        end;
        r.Left := r.Left + 4;
        if r.Left > ClientRect.Right then Exit;
      end;
    end;
    B.Free;
  end;
begin
  with Canvas do
  begin
    Font.Assign(Item.ValueFont);
    if Item.Value = '' then
    begin
      Font.Color := clGrayText;
      TGraphicsProvider.DrawTextRect(Canvas, GetTextRect, taLeftJustify, Item.EmptyValue, BiDiMode);
    end else DrawLines;
  end;
end;

end.
