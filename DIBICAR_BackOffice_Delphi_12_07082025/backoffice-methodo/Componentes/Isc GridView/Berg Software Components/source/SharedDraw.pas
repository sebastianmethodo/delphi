{
  SharedDraw
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit SharedDraw;

interface

uses
  Windows, Classes, Graphics, ThemesSupport, SharedCommon, SysUtils;

type
  TColorElement = (
    ceMenuHighlight,
    ceTaskPaneHeadFromColor, ceTaskPaneHeadToColor,
    ceToolBtnBorder, ceToolBtnFromColor, ceToolBtnToColor,
    ceToolBtnHFromColor, ceToolBtnHToColor,
    ceToolBtnDFromColor, ceToolBtnDToColor,
    ceToolbarFromColor, ceToolbarToColor, ceWhidbeyTabBorder);

var
  IsWindows95: Boolean;

function BlendColor(UpColor, DownColor: TColor; Amount: Integer): TColor; overload;
function BlendColor(UpColor, DownColor: TColor; Ratio: Double): TColor; overload;
function GetColor(Element: TColorElement): TColor;
procedure ApplyBitmap(Canvas: TCanvas; X, Y: Integer; Bitmap: TBitmap); 
procedure DrawBitmap(Canvas: TCanvas; X, Y: Integer; Bitmap: TBitmap; BackgroundColor: TColor);
procedure DrawBitmapRes(Canvas: TCanvas; X, Y: Integer; ResName: string);
procedure DrawHorzGradient(Canvas: TCanvas; ARect: TRect; FromColor, ToColor: TColor);
procedure DrawTextRect(Canvas: TCanvas; ARect: TRect; Text: WideString);

implementation

const
  bias = $00800080;

var
  FullEdge: Boolean = True;

type
  TPointRec = record
    Pos: Integer;
    Weight: Cardinal;
  end;

TCluster = array of TPointRec;
TMappingTable = array of TCluster;

function BlendColor(UpColor, DownColor: TColor; Amount: Integer): TColor;
var
  Value: Cardinal;
begin
  Assert(Amount in [0..255]);
  Value := Amount xor 255;
  if Integer(UpColor) < 0 then UpColor := GetSysColor(UpColor and $000000FF);
  if Integer(DownColor) < 0 then DownColor := GetSysColor(DownColor and $000000FF);
  Result := Integer(
    ((Cardinal(UpColor) and $FF00FF) * Cardinal(Amount) +
    (Cardinal(DownColor) and $FF00FF) * Value) and $FF00FF00 +
    ((Cardinal(UpColor) and $00FF00) * Cardinal(Amount) +
    (Cardinal(DownColor) and $00FF00) * Value) and $00FF0000) shr 8;
end;

function BlendColor(UpColor, DownColor: TColor; Ratio: Double): TColor; overload;
var
	r, g, b, r0, g0, b0, r1, g1, b1: Integer;
begin
  if Integer(UpColor) < 0 then UpColor := GetSysColor(UpColor and $000000FF);
  if Integer(DownColor) < 0 then DownColor := GetSysColor(DownColor and $000000FF);
	r0 := GetRValue(UpColor);
	g0 := GetGValue(UpColor);
	b0 := GetBValue(UpColor);
	r1 := GetRValue(DownColor);
	g1 := GetGValue(DownColor);
	b1 := GetBValue(DownColor);
	r := round(Ratio * r1 + (1 - Ratio) * R0);
	g := round(Ratio * g1 + (1 - Ratio) * g0);
	b := round(Ratio * b1 + (1 - Ratio) * b0);
	Result := RGB(r, g, b);
end;

function GetColor(Element: TColorElement): TColor;
begin
  case IsThemed of
    True: case Element of
            ceMenuHighlight: Result := RGB(255, 238, 194);
            ceTaskPaneHeadFromColor: Result := RGB(255, 213, 140);
            ceTaskPaneHeadToColor: Result := RGB(255, 166, 76);
            ceToolBtnBorder: Result := GetSysColor(COLOR_HOTLIGHT);
            ceToolBtnFromColor: Result := RGB(255, 213, 140);
            ceToolBtnToColor: Result := RGB(255, 173, 85);
            ceToolBtnHFromColor: Result := RGB(255, 244, 204);
            ceToolBtnHToColor: Result := RGB(255, 208, 145);
            ceToolBtnDFromColor: Result := RGB(254, 145, 78);
            ceToolBtnDToColor: Result := RGB(255, 211, 142);
            ceToolbarFromColor: Result := clInactiveCaptionText;
            ceToolbarToColor: Result := BlendColor(clHighlight, clInactiveCaptionText, 132);
            ceWhidbeyTabBorder: Result := RGB(127, 157, 185);
            else Result := clNone;
          end;
    False:  case Element of
              ceMenuHighlight: Result := BlendColor(clHighlight, clWindow, 80);
              ceTaskPaneHeadFromColor: Result := cl3DLight;
              ceTaskPaneHeadToColor: Result := cl3DLight;
              ceToolBtnBorder: Result := GetSysColor(COLOR_HOTLIGHT);
              ceToolBtnFromColor: Result := RGB(255, 213, 140);
              ceToolBtnToColor: Result := RGB(255, 173, 85);
              ceToolBtnHFromColor: Result := RGB(255, 244, 204);
              ceToolBtnHToColor: Result := RGB(255, 208, 145);
              ceToolBtnDFromColor: Result := RGB(254, 145, 178);
              ceToolBtnDToColor: Result := RGB(255, 211, 142);
              ceToolbarFromColor: Result := clWindow;
              ceToolbarToColor: Result := clBtnFace;
              ceWhidbeyTabBorder: Result := clGrayText;
              else Result := clNone;
            end;
    else Result := clNone;
  end;
end;

procedure BlendLine(Src, Dst: Pointer; Count: Integer);
asm
  // EAX <- Src
  // EDX <- Dst
  // ECX <- Count
  // test the counter for zero or negativity
        TEST    ECX,ECX
        JS      @4
        PUSH    EBX
        PUSH    ESI
        PUSH    EDI
        MOV     ESI,EAX         // ESI <- Src
        MOV     EDI,EDX         // EDI <- Dst
  // loop start
@1:     MOV     EAX,[ESI]
        TEST    EAX,$FF000000
        JZ      @3              // complete transparency, proceed to next point
        PUSH    ECX             // store counter
  // Get weight W = Fa * M
        MOV     ECX,EAX         // ECX  <-  Fa Fr Fg Fb
        SHR     ECX,24          // ECX  <-  00 00 00 Fa
  // Test Fa = 255 ?
        CMP     ECX,$FF
        JZ      @2
  // P = W * F
        MOV     EBX,EAX         // EBX  <-  Fa Fr Fg Fb
        AND     EAX,$00FF00FF   // EAX  <-  00 Fr 00 Fb
        AND     EBX,$FF00FF00   // EBX  <-  Fa 00 Fg 00
        IMUL    EAX,ECX         // EAX  <-  Pr ** Pb **
        SHR     EBX,8           // EBX  <-  00 Fa 00 Fg
        IMUL    EBX,ECX         // EBX  <-  Pa ** Pg **
        ADD     EAX,bias
        AND     EAX,$FF00FF00   // EAX  <-  Pr 00 Pb 00
        SHR     EAX,8           // EAX  <-  00 Pr ** Pb
        ADD     EBX,bias
        AND     EBX,$FF00FF00   // EBX  <-  Pa 00 Pg 00
        OR      EAX,EBX         // EAX  <-  Pa Pr Pg Pb
  // W = 1 - W; Q = W * B
        MOV     EDX,[EDI]
        XOR     ECX,$000000FF   // ECX  <-  1 - ECX
        MOV     EBX,EDX         // EBX  <-  Ba Br Bg Bb
        AND     EDX,$00FF00FF   // ESI  <-  00 Br 00 Bb
        AND     EBX,$FF00FF00   // EBX  <-  Ba 00 Bg 00
        IMUL    EDX,ECX         // ESI  <-  Qr ** Qb **
        SHR     EBX,8           // EBX  <-  00 Ba 00 Bg
        IMUL    EBX,ECX         // EBX  <-  Qa ** Qg **
        ADD     EDX,bias
        AND     EDX,$FF00FF00   // ESI  <-  Qr 00 Qb 00
        SHR     EDX,8           // ESI  <-  00 Qr ** Qb
        ADD     EBX,bias
        AND     EBX,$FF00FF00   // EBX  <-  Qa 00 Qg 00
        OR      EBX,EDX         // EBX  <-  Qa Qr Qg Qb
  // Z = P + Q (assuming no overflow at each byte)
        ADD     EAX,EBX         // EAX  <-  Za Zr Zg Zb
@2:     MOV     [EDI],EAX
        POP     ECX             // restore counter
@3:     ADD     ESI,4
        ADD     EDI,4
  // loop end
        DEC     ECX
        JNZ     @1
        POP     EDI
        POP     ESI
        POP     EBX
@4:     RET
end;

procedure AlphaApply(Dest: TBitmap; Src: TBitmap);
var
  i: integer;
  sp, dp: PByte;
begin
  sp := Src.ScanLine[0];
  dp := Dest.ScanLine[0];
  for i := 0 to Src.Height - 1 do
  begin
    BlendLine(sp, dp, Src.Width);
    Dec(sp, Src.Width shl 2);
    Dec(dp, Src.Width shl 2);
  end;
end;

procedure ApplyBitmap(Canvas: TCanvas; X, Y: Integer; Bitmap: TBitmap);
var
  ABitmap: TBitmap;
begin
  if Bitmap.PixelFormat =  pf32Bit then
  begin
    ABitmap := TBitmap.Create;
    ABitmap.PixelFormat := pf32Bit;
    ABitmap.Width := Bitmap.Width;
    ABitmap.Height := Bitmap.Height;
    BitBlt(ABitmap.Canvas.Handle, 0, 0, Bitmap.Width, Bitmap.Height, Canvas.Handle, x, y, SRCCOPY);
    AlphaApply(ABitmap, Bitmap);
    BitBlt(Canvas.handle, x, y, Bitmap.Width, Bitmap.Height, ABitmap.Canvas.Handle, 0, 0, SRCCOPY);
    ABitmap.Free;
  end else Canvas.Draw(X, Y, Bitmap);
end;

procedure DrawBitmap(Canvas: TCanvas; X, Y: Integer; Bitmap: TBitmap; BackgroundColor: TColor);
var
  ABitmap: TBitmap;
begin
  if Bitmap.PixelFormat =  pf32Bit then
  begin
    ABitmap := TBitmap.Create;
    ABitmap.PixelFormat :=  pf32Bit;
    ABitmap.Width := Bitmap.Width;
    ABitmap.Height := Bitmap.Height;
    ABitmap.Canvas.Brush.Color := BackgroundColor;
    ABitmap.Canvas.FillRect(rect(0,0,ABitmap.Width,ABitmap.Height));
    AlphaApply(ABitmap,Bitmap);
    BitBlt(Canvas.handle, x, y, Bitmap.Width, Bitmap.Height, ABitmap.Canvas.Handle, 0, 0, SRCCOPY);
    ABitmap.Free;
  end else Canvas.Draw(X, Y, Bitmap);
end;

procedure DrawBitmapRes(Canvas: TCanvas; X, Y: Integer; ResName: string);
var
  ABitmap: TBitmap;
begin
  ABitmap := TBitmap.Create;
  try
    ABitmap.LoadFromResourceName(HInstance, ResName);
    Canvas.Draw(X, Y, ABitmap);
  finally
    ABitmap.Free;
  end;
end;

procedure DrawHorzGradient(Canvas: TCanvas; ARect: TRect; FromColor, ToColor: TColor);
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

procedure DrawTextRect(Canvas: TCanvas; ARect: TRect; Text: WideString);
var
  Flags: Integer;
  StringText: string;
begin
  Flags := DT_NOPREFIX or	DT_VCENTER or DT_END_ELLIPSIS or DT_EXTERNALLEADING or DT_SINGLELINE or DT_LEFT;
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

end.
