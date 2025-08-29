{
  GridView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit SharedCommon;

interface

uses
	Types, Classes, Windows, Graphics, ExtCtrls, Dialogs, SysUtils, ThemesSupport;

const
  PixelCountMax = 32768;

type
  TColorName = array[0..1] of String;
  PRGBTripleArray = ^TRGBTripleArray; { Windows unit }
  TRGBTripleArray = array[0..PixelCountMax - 1] of TRGBTriple;

  TVerticalAlignment = (vaTop, vaMiddle, vaBottom);

	TCalcProvider = class
		class function GetRatio(const Value, Max: Double): Double;
		class function PosInRect(Width, Height, Margin: Integer; ARect: TRect;
		  Alignment: TAlignment; VerticalAlignment: TVerticalAlignment): TPoint;
		class function ResizeRect(ARect: TRect; DeltaLeft, DeltaTop,
    	DeltaRight, DeltaBottom: Integer): TRect;
    class function IsRectInRect(GuestRect, HostRect: TRect): Boolean;
  end;

  TGraphicsProvider = class
  	class function BlendColor(Color1, Color2: TColor; Amount: Integer): TColor; overload;
  	class function BlendColor(Color1, Color2: TColor; Ratio: Double): TColor; overload;
		class procedure DrawBitmapFromRes(Canvas: TCanvas; X, Y: Integer; ResStr: string;
	    Transparent: Boolean = True);
  	class procedure DrawButton(Canvas: TCanvas; ARect: TRect; OldStyle: Boolean);
    class procedure DrawFocused(Canvas: TCanvas; R: TRect;
    	XPStyle: Boolean = False);
    class procedure DrawGradient(Canvas: TCanvas; ARect: TRect; FromColor, ToColor: TColor);
    class procedure DrawVertGradient(Canvas: TCanvas; ARect: TRect; FromColor, ToColor: TColor);
    class procedure DrawCheckBox(Handle: THandle; Canvas: TCanvas; ARect: TRect;
    	Alignment: TAlignment; VerticalAlignment: TVerticalAlignment;
      Checked, Grayed, Hover: Boolean);
		class procedure DrawImageFromRes(Canvas: TCanvas; X, Y: Integer;
    	ResStr: string);
		class procedure DrawTextRect(Canvas: TCanvas; ARect: TRect;
    	Alignment: TAlignment; Text: WideString; BiDiMode: TBiDiMode = bdLeftToRight);
		class procedure DrawWrapedTextRect(Canvas: TCanvas; ARect: TRect;
    	Alignment: TAlignment; VerticalAlignment: TVerticalAlignment;
      WordWrap: Boolean; Text: WideString);
		class procedure SetClipingPolygon(Canvas: TCanvas; Points: array of TPoint; Count: Integer = 0);
		class procedure SetClipingRect(Canvas: TCanvas; ARect: TRect);
  end;

  TMaskProvider = class
		class function GetColorLevel(C: TColor): Integer;
		class function MixColors(C1, C2: TColor; W1: Integer): TColor;
		class procedure DrawMaskedImage(Canvas: TCanvas; Left, Top: Integer;
			Image, Mask: TBitmap);
		class procedure GetRGB(C: TColor; out R, G, B: Byte);
  end;

  TDrawProvider = class
		class procedure ApplyBitmap(Canvas: TCanvas; X, Y: Integer;
    	Bitmap: TBitmap);
		class procedure DrawBitmap(Canvas: TCanvas; X, Y: Integer;
    	Bitmap: TBitmap; BackgroundColor: TColor);
    class procedure GrayscaleBitmap(Canvas: TCanvas; X, Y: Integer;
      Bitmap: TBitmap; BackgroundColor: TColor);
  end;

  TDisplayProvider = class
    class procedure DrawFontPreview(Canvas: TCanvas; const ARect: TRect; FontName: string);
  end;

function GetHTMLColorName(ColorName: string): string;
function GetColorFromHTML(HTMLColor: string): TColor;
function HTMLColorToString(Color: TColor): string;

var
  IsUnicodeSupported: Boolean;

implementation

const
  ColorNames : array[0..140] of TColorName = (('transparent','#FFFFFF'),
                                            ('aliceblue','#F0F8FF'),
                                            ('antiquewhite','#FAEBD7'),
                                            ('aqua','#00FFFF'),
                                            ('aquamarine','#7FFFD4'),
                                            ('azure','#F0FFFF'),
                                            ('beige','#F5F5DC'),
                                            ('bisque','#FFE4C4'),
                                            ('black','#000000'),
                                            ('blanchedalmond','#FFEBCD'),
                                            ('blue','#0000FF'),
                                            ('blueviolet','#8A2BE2'),
                                            ('brown','#A52A2A'),
                                            ('burlywood','#DEB887'),
                                            ('cadetblue','#5F9EA0'),
                                            ('chartreuse','#7FFF00'),
                                            ('chocolate','#D2691E'),
                                            ('coral','#FF7F50'),
                                            ('cornflowerblue','#6495ED'),
                                            ('cornsilk','#FFF8DC'),
                                            ('crimson','#DC143C'),
                                            ('cyan','#00FFFF'),
                                            ('darkblue','#00008B'),
                                            ('darkcyan','#008B8B'),
                                            ('darkgoldenrod','#B8860B'),
                                            ('darkgray','#A9A9A9'),
                                            ('darkgreen','#006400'),
                                            ('darkkhaki','#BDB76B'),
                                            ('darkmagenta','#8B008B'),
                                            ('darkolivegreen','#556B2F'),
                                            ('darkorange','#FF8C00'),
                                            ('darkorchid','#9932CC'),
                                            ('darkred','#8B0000'),
                                            ('darksalmon','#E9967A'),
                                            ('darkseagreen','#8FBC8B'),
                                            ('darkslateblue','#483D8B'),
                                            ('darkslategray','#2F4F4F'),
                                            ('darkturquoise','#00CED1'),
                                            ('darkviolet','#9400D3'),
                                            ('deeppink','#FF1493'),
                                            ('deepskyblue','#00BFFF'),
                                            ('dimgray','#696969'),
                                            ('dodgerblue','#1E90FF'),
                                            ('firebrick','#B22222'),
                                            ('floralwhite','#FFFAF0'),
                                            ('forestgreen','#228B22'),
                                            ('fuchsia','#FF00FF'),
                                            ('gainsboro','#DCDCDC'),
                                            ('ghostwhite','#F8F8FF'),
                                            ('gold','#FFD700'),
                                            ('goldenrod','#DAA520'),
                                            ('gray','#808080'),
                                            ('green','#008000'),
                                            ('greenyellow','#ADFF2F'),
                                            ('honeydew','#F0FFF0'),
                                            ('hotpink','#FF69B4'),
                                            ('indianred','#CD5C5C'),
                                            ('indigo','#4B0082'),
                                            ('ivory','#FFFFF0'),
                                            ('khaki','#F0E68C'),
                                            ('lavender','#E6E6FA'),
                                            ('lavenderblush','#FFF0F5'),
                                            ('lawngreen','#7CFC00'),
                                            ('lemonchiffon','#FFFACD'),
                                            ('lightblue','#ADD8E6'),
                                            ('lightcoral','#F08080'),
                                            ('lightcyan','#E0FFFF'),
                                            ('lightgoldenrodyellow','#FAFAD2'),
                                            ('lightgreen','#90EE90'),
                                            ('lightgrey','#D3D3D3'),
                                            ('lightpink','#FFB6C1'),
                                            ('lightsalmon','#FFA07A'),
                                            ('lightseagreen','#20B2AA'),
                                            ('lightskyblue','#87CEFA'),
                                            ('lightslategray','#778899'),
                                            ('lightsteelblue','#B0C4DE'),
                                            ('lightyellow','#FFFFE0'),
                                            ('lime','#00FF00'),
                                            ('limegreen','#32CD32'),
                                            ('linen','#FAF0E6'),
                                            ('magenta','#FF00FF'),
                                            ('maroon','#800000'),
                                            ('mediumaquamarine','#66CDAA'),
                                            ('mediumblue','#0000CD'),
                                            ('mediumorchid','#BA55D3'),
                                            ('mediumpurple','#9370DB'),
                                            ('mediumseagreen','#3CB371'),
                                            ('mediumslateblue','#7B68EE'),
                                            ('mediumspringgreen','#00FA9A'),
                                            ('mediumturquoise','#48D1CC'),
                                            ('mediumvioletred','#C71585'),
                                            ('midnightblue','#191970'),
                                            ('mintcream','#F5FFFA'),
                                            ('mistyrose','#FFE4E1'),
                                            ('moccasin','#FFE4B5'),
                                            ('navajowhite','#FFDEAD'),
                                            ('navy','#000080'),
                                            ('oldlace','#FDF5E6'),
                                            ('olive','#808000'),
                                            ('olivedrab','#6B8E23'),
                                            ('orange','#FFA500'),
                                            ('orangered','#FF4500'),
                                            ('orchid','#DA70D6'),
                                            ('palegoldenrod','#EEE8AA'),
                                            ('palegreen','#98FB98'),
                                            ('paleturquoise','#AFEEEE'),
                                            ('palevioletred','#DB7093'),
                                            ('papayawhip','#FFEFD5'),
                                            ('peachpuff','#FFDAB9'),
                                            ('peru','#CD853F'),
                                            ('pink','#FFC0CB'),
                                            ('plum','#DDA0DD'),
                                            ('powderblue','#B0E0E6'),
                                            ('purple','#800080'),
                                            ('red','#FF0000'),
                                            ('rosybrown','#BC8F8F'),
                                            ('royalblue','#4169E1'),
                                            ('saddlebrown','#8B4513'),
                                            ('salmon','#FA8072'),
                                            ('sandybrown','#F4A460'),
                                            ('seagreen','#2E8B57'),
                                            ('seashell','#FFF5EE'),
                                            ('sienna','#A0522D'),
                                            ('silver','#C0C0C0'),
                                            ('skyblue','#87CEEB'),
                                            ('slateblue','#6A5ACD'),
                                            ('slategray','#708090'),
                                            ('snow','#FFFAFA'),
                                            ('springgreen','#00FF7F'),
                                            ('steelblue','#4682B4'),
                                            ('tan','#D2B48C'),
                                            ('teal','#008080'),
                                            ('thistle','#D8BFD8'),
                                            ('tomato','#FF6347'),
                                            ('turquoise','#40E0D0'),
                                            ('violet','#EE82EE'),
                                            ('wheat','#F5DEB3'),
                                            ('white','#FFFFFF'),
                                            ('whitesmoke','#F5F5F5'),
                                            ('yellow','#FFFF00'),
                                            ('yellowgreen','#9ACD32')
                                           );

{ TCalcProvider }

class function TCalcProvider.GetRatio(const Value, Max: Double): Double;
begin
  Result := (Value / Max) * 100;
end;

class function TCalcProvider.IsRectInRect(GuestRect,
  HostRect: TRect): Boolean;
begin
  Result := not((GuestRect.Right < HostRect.Left) or (GuestRect.Left > HostRect.Right)
		or (GuestRect.Bottom < HostRect.Top) or (GuestRect.Top > HostRect.Bottom));
end;

class function TCalcProvider.PosInRect(Width, Height, Margin: Integer;
  ARect: TRect; Alignment: TAlignment;
  VerticalAlignment: TVerticalAlignment): TPoint;
begin
  case Alignment of
    taLeftJustify: Result.X := Margin + ARect.Left;
    taRightJustify: Result.X := ARect.Right - (Width + Margin);
    taCenter: Result.X := CenterPoint(ARect).X - Width div 2;
  end;
  case VerticalAlignment of
    vaTop: Result.Y := Margin + ARect.Top;
    vaBottom: Result.Y := ARect.Bottom - (Height + Margin);
    vaMiddle: Result.Y := CenterPoint(ARect).Y - Height div 2;
  end;
end;

class function TCalcProvider.ResizeRect(ARect: TRect; DeltaLeft, DeltaTop,
  DeltaRight, DeltaBottom: Integer): TRect;
begin
  with ARect do Result := Rect(Left + DeltaLeft, Top + DeltaTop, Right + DeltaRight, Bottom + DeltaBottom);
end;

{ TGraphicsProvider }

class function TGraphicsProvider.BlendColor(Color1, Color2: TColor;
  Amount: Integer): TColor;
var
  Value: Cardinal;
begin
  Assert(Amount in [0..255]);
  Value := Amount xor 255;
  if Integer(Color1) < 0 then Color1 := GetSysColor(Color1 and $000000FF);
  if Integer(Color2) < 0 then Color2 := GetSysColor(Color2 and $000000FF);
  Result := Integer(
    ((Cardinal(Color1) and $FF00FF) * Cardinal(Amount) +
    (Cardinal(Color2) and $FF00FF) * Value) and $FF00FF00 +
    ((Cardinal(Color1) and $00FF00) * Cardinal(Amount) +
    (Cardinal(Color2) and $00FF00) * Value) and $00FF0000) shr 8;
end;

class function TGraphicsProvider.BlendColor(Color1, Color2: TColor;
  Ratio: Double): TColor;
var
	r, g, b, r0, g0, b0, r1, g1, b1: Integer;
begin
  if Integer(Color1) < 0 then Color1 := GetSysColor(Color1 and $000000FF);
  if Integer(Color2) < 0 then Color2 := GetSysColor(Color2 and $000000FF);
	r0 := GetRValue(Color1);
	g0 := GetGValue(Color1);
	b0 := GetBValue(Color1);
	r1 := GetRValue(Color2);
	g1 := GetGValue(Color2);
	b1 := GetBValue(Color2);
	r := round(Ratio * r1 + (1 - Ratio) * R0);
	g := round(Ratio * g1 + (1 - Ratio) * g0);
	b := round(Ratio * b1 + (1 - Ratio) * b0);
	Result := RGB(r, g, b);
end;

class procedure TGraphicsProvider.SetClipingPolygon(Canvas: TCanvas;
  Points: array of TPoint; Count: Integer = 0);
var
  CLPRGN: HRGN;
begin
  if Count = 0 then CLPRGN := CreatePolygonRgn(Points, High(Points), WINDING)
    else CLPRGN := CreatePolygonRgn(Points, Count, WINDING);
  SelectClipRgn(Canvas.Handle, CLPRGN);
  DeleteObject(CLPRGN);
end;

class procedure TGraphicsProvider.SetClipingRect(Canvas: TCanvas; ARect: TRect);
var
  CLPRGN: HRGN;
begin
  with ARect do CLPRGN := CreateRectRgn(Left, Top, Right, Bottom);
  SelectClipRgn(Canvas.Handle, CLPRGN);
  DeleteObject(CLPRGN);
end;

class procedure TGraphicsProvider.DrawBitmapFromRes(Canvas: TCanvas; X,
  Y: Integer; ResStr: string; Transparent: Boolean = True);
var
  bi: TBitmap;
begin
  bi := TBitmap.Create;
  try
    bi.LoadFromResourceName(HInstance, ResStr);
		if Transparent then
    begin
	    bi.Transparent := True;
	    bi.TransparentColor := bi.Canvas.Pixels[0, bi.Height - 1];
    end;
    Canvas.Draw(X, Y, bi);
  finally
    bi.Free;
  end;
end;

class procedure TGraphicsProvider.DrawButton(Canvas: TCanvas; ARect: TRect; OldStyle: Boolean);
var
  InRect: TRect;
begin
	InRect := ARect;
  InflateRect(InRect, -1, -1);
  with Canvas do
  begin
    Brush.Color := clBtnFace;
    FillRect(InRect);
    if not OldStyle then Frame3D(Canvas, ARect, clBtnHighlight, clBtnShadow, 1)
    	else Frame3D(Canvas, ARect, clBtnHighlight, clWindowFrame, 1);
  end;
end;

class procedure TGraphicsProvider.DrawFocused(Canvas: TCanvas; R: TRect;
	XPStyle: Boolean = False);
var
  PrevBkColor, PrevTextColor: TColorRef;
  DC: HDC;
begin
	if XPStyle then
  begin
    Canvas.Brush.Style := bsSolid;
    Canvas.Brush.Color := clHighlight;
    Canvas.FrameRect(R);
  end else
  begin
    DC := Canvas.Handle;
    PrevBkColor := SetBkColor(DC, clBlack);
    PrevTextColor := SetTextColor(DC, clWhite);
    Windows.DrawFocusRect(DC, R);
    SetBkColor(DC, PrevBkColor);
    SetTextColor(DC, PrevTextColor);
  end;
end;

class procedure TGraphicsProvider.DrawImageFromRes(Canvas: TCanvas; X,
  Y: Integer; ResStr: string);
var
  bi: TBitmap;
begin
  bi := TBitmap.Create;
  try
    bi.Transparent := True;
    bi.LoadFromResourceName(HInstance, ResStr);
    bi.TransparentColor := bi.Canvas.Pixels[0, bi.Height - 1];
    Canvas.Draw(X, Y, bi);
  finally
    bi.Free;
  end;
end;

class procedure TGraphicsProvider.DrawCheckBox(Handle: THandle; Canvas: TCanvas; ARect: TRect;
	Alignment: TAlignment; VerticalAlignment: TVerticalAlignment; Checked, Grayed, Hover: Boolean);
var
  p: TPoint;
  Theme: THandle;
  Index: Integer;
  r: TRect;
begin
	if IsThemed then
  begin
	  p := TCalcProvider.PosInRect(13, 13, 2, ARect, Alignment, VerticalAlignment);
	  r := Rect(p.X, p.Y, p.X + 13, p.Y + 13);
    Index := 1;
    if Hover then
		begin
    	if Checked then
			begin
	      if Grayed then Index := 7 else Index := 6;
			end else
      begin
	      if Grayed then Index := 3 else Index := 2;
      end;
		end else if Checked then Index := 5;
	  Theme := OpenThemeData(Handle, 'Button');
	  DrawThemeBackground(Theme, Canvas.Handle, 3, Index, r, nil);
	  CloseThemeData(Theme);
  end else
  begin
	  p := TCalcProvider.PosInRect(11, 11, 2, ARect, Alignment, VerticalAlignment);
	  r := Rect(p.X, p.Y, p.X + 11, p.Y + 11);
    with Canvas, ARect, p do
    begin
      if Grayed then Brush.Color := clBtnFace else Brush.Color := clWindow;
      Pen.Color := clBtnShadow;
      Rectangle(r);
      Pen.Color := clWindowText;
      if Checked = true then
      begin
        Polyline([Point(X + 2, Y + 4), Point(X + 4, Y + 6), Point(X + 9, Y + 1)]);
        Polyline([Point(X + 2, Y + 5), Point(X + 4, Y + 7), Point(X + 9, Y + 2)]);
        Polyline([Point(X + 2, Y + 6), Point(X + 4, Y + 8), Point(X + 9, Y + 3)]);
      end;
    end;
  end;
end;

class procedure TGraphicsProvider.DrawGradient(Canvas: TCanvas; ARect: TRect;
  FromColor, ToColor: TColor);
var
	i, p, Distance: Integer;
begin
  Distance := ARect.Bottom - ARect.Top;
  if Distance = 0 then Exit;
  for i := ARect.Top to ARect.Bottom - 1 do
  begin
  	p := i - ARect.Top;
    Canvas.Pen.Color := BlendColor(FromColor, ToColor, p / Distance);
		Canvas.MoveTo(ARect.Left, i);
		Canvas.LineTo(ARect.Right, i);
		if p >= Distance then Exit;
  end;
end;

class procedure TGraphicsProvider.DrawTextRect(Canvas: TCanvas; ARect: TRect;
	Alignment: TAlignment; Text: WideString; BiDiMode: TBiDiMode = bdLeftToRight);
var
  Flags: Integer;
  StringText: string;
begin
  Flags := DT_NOPREFIX or	DT_VCENTER or DT_END_ELLIPSIS or DT_EXTERNALLEADING or DT_SINGLELINE;
  case Alignment of
    taLeftJustify: Flags := Flags or DT_LEFT;
    taRightJustify: Flags := Flags or DT_RIGHT;
    taCenter: Flags := Flags or DT_CENTER;
  end;
  if BiDiMode <> bdLeftToRight then Flags := Flags or DT_RTLREADING;
  with Canvas.Brush do
  begin
    Style := bsClear;
    case IsUnicodeSupported of
      True: DrawTextW(Canvas.Handle, PWideChar(Text), Length(Text), ARect, Flags);
      False:  begin
                StringText := Text;
                DrawText(Canvas.Handle, PAnsiChar(StringText), Length(StringText), ARect, Flags);
              end;
    end;
    Style := bsSolid;
  end;
end;

class procedure TGraphicsProvider.DrawWrapedTextRect(Canvas: TCanvas;
  ARect: TRect; Alignment: TAlignment; VerticalAlignment: TVerticalAlignment;
  WordWrap: Boolean; Text: WideString);
var
  Flags: Integer;
  r: TRect;
  StringText: string;
begin
  r := ARect;
  Flags := DT_NOPREFIX; { don't replace & char }
  with Canvas do
  begin
    case Alignment of
      taLeftJustify: Flags := Flags or DT_LEFT;
      taRightJustify: Flags := Flags or DT_RIGHT;
      taCenter: Flags := Flags or DT_CENTER;
    end;
    case VerticalAlignment of
      vaTop: Flags := Flags or DT_TOP;
      vaMiddle: Flags := Flags or DT_VCENTER;
      vaBottom: Flags := Flags or DT_BOTTOM;
    end;
    if WordWrap then Flags := Flags or DT_WORDBREAK else Flags := Flags or DT_SINGLELINE;
    Brush.Style := bsClear;
    case IsUnicodeSupported of
      True: DrawTextW(Canvas.Handle, PWideChar(Text), Length(Text), r, Flags);
      False:  begin
                StringText := Text;
                DrawText(Canvas.Handle, PAnsiChar(StringText), Length(StringText), r, Flags);
              end;
    end;
    Brush.Style := bsSolid;
  end;
end;

class procedure TGraphicsProvider.DrawVertGradient(Canvas: TCanvas;
  ARect: TRect; FromColor, ToColor: TColor);
var
	i, p, Distance: Integer;
begin
  Distance := ARect.Right - ARect.Left;
  if Distance = 0 then Exit;
  for i := ARect.Left to ARect.Right - 1 do
  begin
  	p := i - ARect.Left;
    Canvas.Pen.Color := BlendColor(FromColor, ToColor, p / Distance);
		Canvas.MoveTo(i, ARect.Top);
		Canvas.LineTo(i, ARect.Bottom);
		if p >= Distance then Exit;
  end;
end;

{ TGraphicsProvider }

class function TMaskProvider.GetColorLevel(C: TColor): Integer;
begin
  if C < 0 then C := GetSysColor(C and $FF);
  Result := ((C shr 16 and $FF) * 28 + (C shr 8 and $FF) * 151 +
    (C and $FF) * 77) shr 8;
end;

class function TMaskProvider.MixColors(C1, C2: TColor; W1: Integer): TColor;
var
  W2: Cardinal;
begin
  Assert(W1 in [0..255]);
  W2 := W1 xor 255;
  if Integer(C1) < 0 then C1 := GetSysColor(C1 and $000000FF);
  if Integer(C2) < 0 then C2 := GetSysColor(C2 and $000000FF);
  Result := Integer(
    ((Cardinal(C1) and $FF00FF) * Cardinal(W1) +
    (Cardinal(C2) and $FF00FF) * W2) and $FF00FF00 +
    ((Cardinal(C1) and $00FF00) * Cardinal(W1) +
    (Cardinal(C2) and $00FF00) * W2) and $00FF0000) shr 8;
end;

class procedure TMaskProvider.DrawMaskedImage(Canvas: TCanvas; Left, Top: Integer;
	Image, Mask: TBitmap);
var
	x, y, level: Integer;
  c: TColor;
  P, Pa, Pb : PRGBTripleArray;
  Background: TBitmap;
  r1, r2: TRect;
begin
	if (Image.Width <> Mask.Width) or (Image.Height <> Mask.Height) then
  begin
		raise Exception.Create('Image and Mask size differ');
    Exit;    
  end;
  Background := TBitmap.Create;
  Background.Width := Image.Width;
  Background.Height := Image.Height;
  r1 := Rect(Left, Top, Left + Image.Width, Top + Image.Height);
  r2 := Rect(0, 0, Image.Width, Image.Height);
  Background.Canvas.CopyRect(r2, Canvas, r1);

  Image.PixelFormat := pf24bit;
  Mask.PixelFormat := pf24bit;
  Background.PixelFormat := pf24bit;
	for y := 0 to Image.Height - 1 do
  begin
  	P := Image.ScanLine[y];
  	Pa := Mask.ScanLine[y];
    Pb := Background.ScanLine[y];
		for x := 0 to Image.Width -1 do
		begin
	  	level := TMaskProvider.GetColorLevel(RGB(Pa[x].rgbtRed, Pa[x].rgbtGreen, Pa[x].rgbtBlue));
      with P[x] do
      begin
	    	c := TMaskProvider.MixColors(RGB(rgbtRed, rgbtGreen, rgbtBlue), RGB(Pb[x].rgbtRed, Pb[x].rgbtGreen, Pb[x].rgbtBlue), level);
        TMaskProvider.GetRGB(c, Pb[x].rgbtRed, Pb[x].rgbtGreen, Pb[x].rgbtBlue);
      end;
		end;
  end;
  Canvas.Draw(Left, Top, Background);
  Background.Free;
end;

class procedure TMaskProvider.GetRGB(C: TColor; out R, G, B: Byte);
begin
  if Integer(C) < 0 then C := GetSysColor(C and $000000FF);
  R := C and $FF;
  G := C shr 8 and $FF;
  B := C shr 16 and $FF;
end;

{ TDrawProvider }

class procedure TDrawProvider.ApplyBitmap(Canvas: TCanvas; X, Y: Integer;
  Bitmap: TBitmap);
	procedure SetColorValues24(var P: PByte; var r, g, b: Byte);
  begin
	  b := PByte(P)^;
    Inc(P);
	  g := PByte(P)^;
    Inc(P);
	  r := PByte(P)^;
    Inc(P);
    Inc(P);
  end;

	procedure SetColorValues32(var P: PByte; var r, g, b, alpha: Byte);
	begin
	  b := PByte(P)^;
    Inc(P);
	  g := PByte(P)^;
    Inc(P);
	  r := PByte(P)^;
    Inc(P);
	  alpha := PByte(P)^;
    Inc(P);
  end;

	procedure PutColorValues(var P: PByte; r, g, b: Byte);
  begin
    P^ := b;
    Inc(P);
    P^ := g;
    Inc(P);
    P^ := r;
    Inc(P);
    Inc(P); // skip alpha chanel
  end;

	procedure Draw32BitBitmap;
	var
		i, j: Integer;
	  c: TColor;
	  P, P2, P3: PByte;
    r, g, b, r2, g2, b2, level: Byte;
    bmp, back: TBitmap;
	begin
    bmp := TBitmap.Create;
    bmp.Width := Bitmap.Width;
    bmp.Height := Bitmap.Height;
    bmp.Assign(Bitmap);

    back := TBitmap.Create;
    back.Width := Bitmap.Width;
    back.Height := Bitmap.Height;
    back.Canvas.CopyRect(Rect(0, 0, Bitmap.Width, Bitmap.Height), Canvas, Rect(X, Y, X + Bitmap.Width, Y + Bitmap.Height));

		for i := 0 to Bitmap.Height - 1 do
	  begin
	  	P := Bitmap.ScanLine[i];
      P2 := bmp.ScanLine[i];
      P3 := back.ScanLine[i];
			for j := 0 to Bitmap.Width -1 do
			begin
        SetColorValues32(P, r, g, b, level);
        SetColorValues24(P3, r2, g2, b2);
	    	c := TMaskProvider.MixColors(RGB(r, g, b), RGB(r2, g2, b2), level);
        PutColorValues(P2, GetRValue(c), GetGValue(c), GetBValue(c));
			end;
	  end;
	  Canvas.Draw(X, Y, bmp);
    bmp.Free;
    back.Free;
  end;
begin
	case Bitmap.PixelFormat of
    pf32bit: Draw32BitBitmap;
  	else Canvas.Draw(X, Y, Bitmap);
  end;
end;

class procedure TDrawProvider.DrawBitmap(Canvas: TCanvas; X, Y: Integer;
  Bitmap: TBitmap; BackgroundColor: TColor);
	procedure SetColorValues(var P: PByte; var r, g, b, alpha: Byte);
	begin
	  b := PByte(P)^;
    Inc(P);
	  g := PByte(P)^;
    Inc(P);
	  r := PByte(P)^;
    Inc(P);
	  alpha := PByte(P)^;
    Inc(P);
  end;

	procedure PutColorValues(var P: PByte; r, g, b: Byte);
  begin
    P^ := b;
    Inc(P);
    P^ := g;
    Inc(P);
    P^ := r;
    Inc(P);
    Inc(P); // skip alpha chanel
  end;

	procedure Draw32BitBitmap;
	var
		i, j: Integer;
	  c: TColor;
	  P, P2: PByte;
    r, g, b, level: Byte;
    bmp: TBitmap;
	begin
    bmp := TBitmap.Create;
    bmp.Width := Bitmap.Width;
    bmp.Height := Bitmap.Height;
    bmp.Assign(Bitmap);

		for i := 0 to Bitmap.Height - 1 do
	  begin
	  	P := Bitmap.ScanLine[i];
      P2 := bmp.ScanLine[i];
			for j := 0 to Bitmap.Width - 1 do
			begin
        SetColorValues(P, r, g, b, level);
	    	c := TMaskProvider.MixColors(RGB(r, g, b), BackgroundColor, level);
        PutColorValues(P2, GetRValue(c), GetGValue(c), GetBValue(c));
			end;
	  end;
	  Canvas.Draw(X, Y, bmp);
    bmp.Free;
  end;
begin
	case Bitmap.PixelFormat of
    pf32bit: Draw32BitBitmap;
  	else Canvas.Draw(X, Y, Bitmap);
  end;
end;

class procedure TDrawProvider.GrayscaleBitmap(Canvas: TCanvas; X, Y: Integer;
  Bitmap: TBitmap; BackgroundColor: TColor);
  procedure GrayscaleBitmap;
  type
    TRGBArray = array[0..32767] of TRGBTriple;
    PRGBArray = ^TRGBArray;
  var
    x, y, Gray: Integer;
    Row: PRGBArray;
  begin
    Bitmap.PixelFormat := pf24Bit;
    for y := 0 to Bitmap.Height - 1 do
    begin
      Row := Bitmap.ScanLine[y];
      for x := 0 to Bitmap.Width - 1 do
      begin
        Gray := (Row[x].rgbtRed + Row[x].rgbtGreen + Row[x].rgbtBlue) div 3;
        Row[x].rgbtRed := Gray;
        Row[x].rgbtGreen := Gray;
        Row[x].rgbtBlue := Gray;
      end;
    end;
  end;

	procedure SetColorValues(var P: PByte; var r, g, b, alpha: Byte);
	begin
	  b := PByte(P)^;
    Inc(P);
	  g := PByte(P)^;
    Inc(P);
	  r := PByte(P)^;
    Inc(P);
	  alpha := PByte(P)^;
    Inc(P);
  end;

  procedure PutColorValues32(var P: PByte; r, g, b: Byte);
  begin
    P^ := b;
    Inc(P);
    P^ := g;
    Inc(P);
    P^ := r;
    Inc(P);
    Inc(P); // skip alpha chanel
  end;

	procedure Grayscale32BitBitmap;
	var
		i, j: Integer;
	  c, gr: TColor;
	  P, P2: PByte;
    r, g, b, level: Byte;
    bmp: TBitmap;
	begin
    bmp := TBitmap.Create;
    bmp.Width := Bitmap.Width;
    bmp.Height := Bitmap.Height;
    bmp.Assign(Bitmap);

		for i := 0 to Bitmap.Height - 1 do
	  begin
	  	P := Bitmap.ScanLine[i];
      P2 := bmp.ScanLine[i];
			for j := 0 to Bitmap.Width - 1 do
			begin
        SetColorValues(P, r, g, b, level);
        gr := (r + g + b) div 3;
	    	c := TMaskProvider.MixColors(gr, BackgroundColor, level);
        PutColorValues32(P2, GetRValue(c), GetGValue(c), GetBValue(c));
			end;
	  end;
	  Canvas.Draw(X, Y, bmp);
    bmp.Free;
  end;

begin
	case Bitmap.PixelFormat of
    pf32bit: Grayscale32BitBitmap;
  	else GrayscaleBitmap;
  end;
end;

{ TDisplayProvider }

class procedure TDisplayProvider.DrawFontPreview(Canvas: TCanvas;
  const ARect: TRect; FontName: string);
begin
  with Canvas do
  begin
    Brush.Color := clHighlight;
    Font.Size := 8;
    Font.Color := clHighlightText;
    Font.Name := FontName;
    TextRect(ARect, ARect.Left, ARect.Top, 'ab');
  end;
end;

function GetHTMLColorName(ColorName: string): string;
var
  AColorName: TColorName;
  i : integer;
begin
  Result := ColorName;
  for i := 0 to 140 do
  begin
    AColorName := ColorNames[i];
    if AColorName[0] = LowerCase(ColorName) then
    begin
      Result := AColorName[1];
      Break;
    end;
  end;
end;

function GetColorFromHTML(HTMLColor: string): TColor;
var
  sc: string;
begin
  try
    sc := GetHTMLColorName(HTMLColor);
    Delete(sc, 1, 1); { delete # char }
    sc := '$00' + sc; { alpha chanel }
    Result := StringToColor(sc);
    Result := (((Result and $ff) shl 16) + (Result and $ff00) + (Result and $ff0000) shr 16);
  except
    Result := clNone;
  end;
end;

function HTMLColorToString(Color: TColor): string;
begin
  Result := '#' + IntToHex(((Color and $ff) shl 16) + (Color and $ff00) + (Color and $ff0000) shr 16, 6);
end;

initialization
  IsUnicodeSupported := (Win32Platform = VER_PLATFORM_WIN32_NT);

end.
