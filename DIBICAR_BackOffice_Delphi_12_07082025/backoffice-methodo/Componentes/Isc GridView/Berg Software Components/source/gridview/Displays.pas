{
  GridView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit Displays;

interface

uses
  Types, Classes, Windows, Graphics, Columns, ImgList, Math,
  ColumnClasses, ThemesSupport, SharedCommon, Controls, Cells;

const
  siSortArrowHeight = 7;
  siSortArrowWidth = 8;
  spArrowDistance = 19;
  spHeaderMargin = 2;
  spTextToImageDist = 2;

type
  TDisplayMedia = (dmPaper, dmScreen);

  TStyleDisplayAttributes = set of (sdaHoverEnabled, sdaInvertFocus);

  TStyleDisplay = class(TPersistent)
  private
    FBidiMode: TBiDiMode;
    FCanvas: TCanvas;
    FDefaultDrawing: Boolean;
    FDisplayMedia: TDisplayMedia;
    FEnableThemes: Boolean;
    FOwner: TComponent;
    function IsImageRequired(ColumnPart: TColumnPart): Boolean;
    procedure DrawGrid(Rect: TRect; AColor: TColor = clBtnFace);
  protected
    function GetHeaderMargin(Column: TCustomColumn): Integer; virtual;
    function GetStyleDisplayAttributes: TStyleDisplayAttributes; virtual;
    procedure DrawArrow(X, Y: Integer; Ascending: Boolean); virtual;
    procedure DrawHeaderContent(Column: TCustomColumn; R: TRect); virtual;
  public
    constructor Create(AOwner: TComponent); virtual;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure DrawAreaSplitter(R: TRect); virtual;
    procedure DrawCornerBox(R: TRect); virtual;
    procedure DrawFooter(Column: TCustomColumn; R: TRect; Grid: Boolean); virtual;
    procedure DrawHeader(Column: TCustomColumn; R: TRect); virtual;
    procedure DrawIndicator(R: TRect; Selected, Highlighted: Boolean); virtual;
    procedure DrawIndicatorState(R: TRect;  Selected, Highlighted: Boolean); virtual;
    procedure DrawInput(Column: TCustomColumn; R: TRect;
      Grid, Selected, Focused: Boolean); virtual;
    procedure DrawInactiveHeader(R: TRect); virtual;

    property BiDiMode: TBiDiMode read FBidiMode write FBidiMode;
    property Canvas: TCanvas read FCanvas write FCanvas;
    property DefaultDrawing: Boolean read FDefaultDrawing write FDefaultDrawing;
    property DisplayMedia: TDisplayMedia read FDisplayMedia write FDisplayMedia;
    property EnableThemes: Boolean read FEnableThemes write FEnableThemes;
    property Owner: TComponent read FOwner;
    property StyleDisplayAttributes: TStyleDisplayAttributes read GetStyleDisplayAttributes;
  end;

  TDefaultStyleDisplay = class(TStyleDisplay)
  private
    procedure DrawDefaultFrameBox(Column: TCustomColumn; R: TRect); virtual;
    procedure DrawThemedFrameBox(Column: TCustomColumn; R: TRect); virtual;
  protected
    function GetStyleDisplayAttributes: TStyleDisplayAttributes; override;
  public
    procedure DrawCornerBox(R: TRect); override;
    procedure DrawHeader(Column: TCustomColumn; R: TRect); override;
    procedure DrawInactiveHeader(R: TRect); override;
  end;

  TFlatStyleDisplay = class(TStyleDisplay)
  private
    procedure DrawDefaultFrameBox(Column: TCustomColumn;
      R: TRect); virtual;
  public                          
    procedure DrawAreaSplitter(R: TRect); override;
    procedure DrawCornerBox(R: TRect); override;
    procedure DrawHeader(Column: TCustomColumn; R: TRect); override;
    procedure DrawIndicator(R: TRect; Selected, Highlighted: Boolean); override;
  end;
                                     
  TOldStyleDisplay = class(TStyleDisplay)
  private
    procedure DrawFrameBox(R: TRect);
  protected
    function GetStyleDisplayAttributes: TStyleDisplayAttributes; override;
  public
    procedure DrawCornerBox(R: TRect); override;
    procedure DrawHeader(Column: TCustomColumn; R: TRect); override;
    procedure DrawIndicator(R: TRect; Selected, Highlighted: Boolean); override;
  end;

  { Display Classes }
  TCellDisplayOptions = set of (doFocused, doFullRow);

  TCheckBoxColumnDisplay = class(TColumnDisplay)
  protected
    procedure DrawCheckBoxState(R: TRect; Checked, Hover, Down: Boolean); virtual;
  public
    procedure Paint; override;
  end;

  TDateColumnDisplay = class(TColumnDisplay)
    procedure Paint; override;
  end;

  THtmlTag = (htNone, htA, htB, htBr, htFont, htI, htU);
  TTagParameter = (tpNone, tpColor, tpName, tpHref, tpSize);

  THtmlColumnDisplay = class(TColumnDisplay)
  private
    FTags: array[THtmlTag] of Integer;
  protected
    procedure DrawHTML(HTML: WideString);
  public
    procedure Paint; override;
  end;

  TImageColumnDisplay = class(TColumnDisplay)
  protected
    procedure DrawImage(Images: TImageList; Index: Integer);
  public
    procedure Paint; override;
  end;

  TIncrementColumnDisplay = class(TColumnDisplay)
  public
    procedure Paint; override;
  end;

  TNumericColumnDisplay = class(TColumnDisplay)
    procedure Paint; override;
  end;

  TProgressColumnDisplay = class(TColumnDisplay)
  protected
    procedure DrawProgressBar(ProgressColor, BorderColor: TColor;
      Style: TProgressStyle; Pos: Double; Max, Margin, Height: Integer;
      ShowText, Transparent: Boolean);
  public
    procedure Paint; override;
  end;

  TRateColumnDisplay = class(TColumnDisplay)
  protected
    procedure DrawRates(Glyph, EmptyGlyph: TBitmap; Max, Value: Integer;
      Transparent: Boolean);
  public
    procedure Paint; override;
  end;

  TTextualColumnDisplay = class(TColumnDisplay)
  public
    procedure Paint; override;
  end;

  TCheckBoxColumnPlay = class(TColumnPlay)
  private
    function GetCheckBoxRect: TRect;
  public
    procedure KeyPress(var Key: Char); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure Show; override;
  end;

  TGraphicColumnDisplay = class(TColumnDisplay)
  private
    procedure DrawConstrainedPicture(Graphic: TGraphic; R: TRect);
  protected
    procedure DrawPicture(Graphic: TGraphic; Margin,
      BorderWidth: Integer; Strecht: Boolean);
  public
    procedure Paint; override;
  end;

implementation

uses
  ExtCtrls, CustomGridView, CustomGridViewControl,
  GridCommon, SysUtils, SharedDraw;

procedure MakeTransparent(ABitmap: TBitmap);
begin
  ABitmap.Transparent := True;
  ABitmap.TransparentColor := ABitmap.Canvas.Pixels[0, ABitmap.Height - 1];
end;

{ TStyleDisplay }

constructor TStyleDisplay.Create(AOwner: TComponent);
begin
  FDefaultDrawing := True;
  FDisplayMedia := dmScreen;
  FOwner := AOwner;
end;

destructor TStyleDisplay.Destroy;
begin

  inherited;
end;

procedure TStyleDisplay.Assign(Source: TPersistent);
begin
  if Source is TStyleDisplay then
  begin

  end
  else inherited Assign(Source);
end;

function TStyleDisplay.IsImageRequired(ColumnPart: TColumnPart): Boolean;
begin
  Result := ((ColumnPart.DisplayMode = dmTextAndImage) or (ColumnPart.DisplayMode = dmImageOnly))
    and ((Assigned(ColumnPart.Glyph) and (not ColumnPart.Glyph.Empty)));
end;

procedure TStyleDisplay.DrawGrid(Rect: TRect; AColor: TColor);
begin
  with Canvas, Rect do
  begin
    Pen.Color := AColor;
    PolyLine([Point(Left, Bottom - 1), Point(Right - 1, Bottom - 1)]);
    PolyLine([Point(Right - 1, Top), Point(Right - 1, Bottom + 1)]);
  end;
end;

procedure TStyleDisplay.DrawArrow(X, Y: Integer; Ascending: Boolean);
begin
  with Canvas do
   	if EnableThemes then
    begin
	    if Ascending then
	    begin
	      Canvas.Brush.Color := clGrayText;
        Pen.Color := clGrayText;
        Polygon([Point(X, Y + 4), Point(X + 4, Y), Point(X + 8, Y + 4)]);
	    end else
	    begin
	      Canvas.Brush.Color := clGrayText;
        Pen.Color := clGrayText;
        Polygon([Point(X, Y), Point(X + 4, Y + 4), Point(X + 8, Y)]);
	    end;
    end else
    begin
	    if Ascending then
	    begin
	      Pen.Color := clBtnShadow;
	      Polyline([Point(X + 7, Y + 6), Point(X + 0, Y + 6), Point(X + 0, Y + 5), Point(X + 1, Y + 5),
	                  Point(X + 1, Y + 3), Point(X + 2, Y + 3), Point(X + 2, Y + 1), Point(X + 3, Y + 1),
	                    Point(X + 3, Y - 1)]);
	      Pen.Color := clBtnHighlight;
	      Polyline([Point(X + 7, Y + 5), Point(X + 6, Y + 5), Point(X + 6, Y + 3), Point(X + 5, Y + 3),
	                  Point(X + 5, Y + 1), Point(X + 4, Y + 1), Point(X + 4, Y - 1)]);
	    end else
	    begin
	      Pen.Color := clBtnShadow;
	      Polyline([Point(X + 7, Y + 0), Point(X + 0, Y + 0), Point(X + 0, Y + 1), Point(X + 1, Y + 1),
	                  Point(X + 1, Y + 3), Point(X + 2, Y + 3), Point(X + 2, Y + 5), Point(X + 3, Y + 5),
	                    Point(X + 3, Y + 7)]);
	      Pen.Color := clBtnHighlight;
	      Polyline([Point(X + 7, Y + 1), Point(X + 6, Y + 1), Point(X + 6, Y + 3), Point(X + 5, Y + 3),
	        Point(X + 5, Y + 5), Point(X + 4, Y + 5), Point(X + 4, Y + 7)]);
	    end;
   	end; { old style }
end;

procedure TStyleDisplay.DrawFooter(Column: TCustomColumn; R: TRect; Grid: Boolean);
var
  ATextRect: TRect;
  Back: Integer;
  TextPos, ImgPos: TPoint;
begin
  ATextRect := TCalcProvider.ResizeRect(R, 2, 0, -1, -1);
  if Grid then Back := -1 else Back := 0;
  with Canvas do
  begin
    Font.Assign(Column.Font);
    Brush.Color := Column.Footer.Color;
    FillRect(TCalcProvider.ResizeRect(R, 0, 0, Back, Back));
  end;
  if Grid then DrawGrid(R);
  { draw content }
  ATextRect := R;
  with Canvas, R, Column.Footer do
  begin
    TextPos.X := R.Left + 2;
    if IsImageRequired(Column.Footer) then
    begin
      ImgPos.X := Left + 2;
      ImgPos.Y := (Top + ((Bottom - Top) div 2)) - (Glyph.Height div 2);
      Glyph.Transparent := True;
      TDrawProvider.ApplyBitmap(Canvas, ImgPos.X, ImgPos.Y, Glyph);
      Inc(TextPos.X, Glyph.Width + spTextToImageDist);
    end;
    if (DisplayMode = dmTextAndImage) or (DisplayMode = dmTextOnly) then
    begin
      ATextRect.Left := TextPos.X;
      TGraphicsProvider.DrawTextRect(Canvas, ATextRect, taLeftJustify, Column.Footer.Caption, BiDiMode);
    end;
  end;
end;

procedure TStyleDisplay.DrawHeader(Column: TCustomColumn; R: TRect);
begin
  DrawHeaderContent(Column, R);
end;

procedure TStyleDisplay.DrawHeaderContent(Column: TCustomColumn; R: TRect);
var
  ArrowPos, ImgPos, TextPos: TPoint;
  ATextRect, InvertRect: TRect;
begin
  ATextRect := R;
  with Canvas, R, Column.Header do
  begin
    ArrowPos.X := Left;
    ArrowPos.Y := Top + ((((Bottom - Top) div 2) - (siSortArrowHeight div 2)) - 1);
    if EnableThemes then Inc(ArrowPos.Y);
    TextPos.X := R.Left + GetHeaderMargin(Column) + 1;
    if IsImageRequired(Column.Header) then
    begin
      ImgPos.X := Left + GetHeaderMargin(Column) + 1;
      ImgPos.Y := (Top + ((Bottom - Top) div 2)) - (Glyph.Height div 2);
      Glyph.Transparent := True;
      TDrawProvider.ApplyBitmap(Canvas, ImgPos.X, ImgPos.Y, Glyph);
      Inc(TextPos.X, Glyph.Width + spTextToImageDist);
    end;
    if (DisplayMode = dmTextAndImage) or (DisplayMode = dmTextOnly) then
    begin
      //Font.Assign(TCustomGridView(FOwner).Font);
      ATextRect.Left := TextPos.X;
      TGraphicsProvider.DrawTextRect(Canvas, ATextRect, taLeftJustify, Column.Header.Caption, BiDiMode);
//      TGraphicsProvider.DrawTextRect(Canvas, ATextRect, taLeftJustify, FColumn.Header.Caption +
//	      IntToStr(Column.Position) + ',' + IntToStr(Column.VisibleIndex) + ',' + IntToStr(Column.Index) + ',' + IntToStr(Column.Width));
    end;
    if (Column.Sorted) and (DisplayMedia = dmScreen) then { arrow }
    begin
      Inc(ArrowPos.X, spHeaderMargin);
      case DisplayMode of
        dmTextOnly: Inc(ArrowPos.X, TextWidth(Caption) + spArrowDistance);
        dmImageOnly: Inc(ArrowPos.X, Glyph.Width + spArrowDistance);
        else Inc(ArrowPos.X, Glyph.Width + spTextToImageDist + TextWidth(Caption) + spArrowDistance);
      end;
      if ArrowPos.X + siSortArrowWidth < R.Right then DrawArrow(ArrowPos.X, ArrowPos.Y, Column.SortKind = skAscending);
    end;
    { invert header to indicate focused column }
    if (Column.Focused) and (DefaultDrawing) and (sdaInvertFocus in StyleDisplayAttributes) then
    begin
      with R do
      begin
        if not Column.IsAlone then InvertRect := Rect(Left, Top, Right - 1, Bottom - 1)
          else InvertRect := Rect(Left - 1, Top - 1, Right, Bottom);
        Canvas.CopyMode := cmDstInvert;
        Canvas.CopyRect(InvertRect, Canvas, InvertRect);
        Canvas.CopyMode := cmSrcCopy;
      end;
    end;
  end;
end;

procedure TStyleDisplay.DrawInput(Column: TCustomColumn;
  R: TRect; Grid, Selected, Focused: Boolean);
var
  ATextRect: TRect;
  Back: Integer;
begin
  if Grid and Selected then Back := -1 else Back := 0;
  ATextRect := TCalcProvider.ResizeRect(R, 2, 0, -1, -1);
  with Canvas do
  begin
    Font.Assign(Column.Font);
    if Selected and (not Column.Input) then
    begin
      Font.Color := clHighlightText;
      Font.Style := [];
      if Focused then Brush.Color := clHighlight else Brush.Color := clBtnFace;
      if Column.Selected then
			begin
	      Brush.Color := Column.Color;
	      Font.Color := clGrayText;
			end;
    end else
    begin
      Font.Color := clGrayText;
      Font.Style := [];
      Brush.Color := Column.Color;
    end;
    if not Column.Input
    	then FillRect(TCalcProvider.ResizeRect(R, 0, 0, Back, Back))
      	else FrameRect(TCalcProvider.ResizeRect(R, 0, 0, Back, Back));
    if Grid and Selected then DrawGrid(R, clHighlight);
    if Column.InputValue <> '' then TGraphicsProvider.DrawTextRect(Canvas, ATextRect, Column.Alignment, Column.InputValue, BiDiMode) else
    begin
      TGraphicsProvider.DrawTextRect(Canvas, ATextRect, taCenter, Column.InputCaption, BiDiMode);
    end;
  end;
end;

function TStyleDisplay.GetHeaderMargin(Column: TCustomColumn): Integer;
begin
  Result := 0;
  if (DefaultDrawing) and (DisplayMedia = dmScreen) then
  begin
    if (EnableThemes) and (Column.Header.DisplayMode = dmTextOnly) then Result := spThemedHeaderMargin else Result := spHeaderMargin;
  end; 
end;

function TStyleDisplay.GetStyleDisplayAttributes: TStyleDisplayAttributes;
begin
  Result := [];
end;

procedure TStyleDisplay.DrawCornerBox(R: TRect);
begin
  with Canvas do
  begin
    Brush.Color := TCustomGridView(FOwner).Color;
    FillRect(R);
  end;
end;

procedure TStyleDisplay.DrawInactiveHeader(R: TRect);
begin
  with Canvas do
  begin
    Brush.Color := TCustomGridView(FOwner).Color;
    FillRect(R);
  end;      
end;

procedure TStyleDisplay.DrawIndicator(R: TRect; Selected, Highlighted: Boolean);
var
	r1: TRect;
 // p: TPoint;
begin
  with Canvas do
  begin
    Brush.Color := clBtnFace;
    r1 := Rect(1, R.Top + 1, R.Right - 1, R.Bottom);
    FillRect(r1);
    Pen.Color := clBtnHighlight;
    Pixels[1, R.Top] := clBtnFace;
    Pixels[R.Right - 2, R.Top] := clBtnFace;
    MoveTo(0, R.Top);
    LineTo(0, R.Bottom + 1);
    MoveTo(2, R.Top);
    LineTo(R.Right - 2, R.Top);
    Pen.Color := clBtnShadow;
    Pixels[1, R.Bottom - 1] := clBtnFace;
    Pixels[R.Right - 2, R.Bottom - 1] := clBtnFace;
    MoveTo(R.Right - 1, R.Top);
    LineTo(R.Right - 1, R.Bottom);
    MoveTo(2, R.Bottom - 1);
    LineTo(R.Right - 2, R.Bottom - 1);
  end;
end;

procedure TStyleDisplay.DrawIndicatorState(R: TRect; Selected,
  Highlighted: Boolean);
var
  p: TPoint;
begin
  with Canvas do
  begin
    if Selected then
    begin
      Pen.Color := clWindowText;
      p := TCalcProvider.PosInRect(6, 11, 0, R, taCenter, vaMiddle);
      Brush.Color := clWindowText;
      Polygon([Point(p.X, p.Y), Point(p.X + 5, p.Y + 5), Point(p.X, p.Y + 10)]);
    end;
    if Highlighted then
    begin
      CopyMode := cmDstInvert;
      CopyRect(R, Canvas, R);
      CopyMode := cmSrcCopy;
    end;
  end;
end;

procedure TStyleDisplay.DrawAreaSplitter(R: TRect);
begin
  DrawCornerBox(R);
end;

{ TDefaultStyleDisplay }

procedure TDefaultStyleDisplay.DrawCornerBox(R: TRect);
begin
  case EnableThemes of
    True: ThemeRect(TCustomGridView(FOwner).Handle, Canvas.Handle, R, teHeader, tcHeader, tiHeaderNormal);
    False: begin
             TGraphicsProvider.DrawButton(Canvas, R, False);
           end;
  end;
end;

procedure TDefaultStyleDisplay.DrawDefaultFrameBox(Column: TCustomColumn;
  R: TRect);
var
  InRect: TRect;
begin
  InRect := R;
  InflateRect(InRect, -1, -1);
  with Canvas, R do
  begin
    Brush.Color := Column.Header.Color;
    FillRect(InRect);
    if Column.Location = clAlone then Frame3D(Canvas, R, clBtnHighlight, clBtnShadow, 1) else
    begin
      Pen.Color := clBtnHighlight; { Highlight }
      Polyline([Point(Left, Top), Point(Right, Top)]);
      if Column.Location = clLeftSide then Polyline([Point(Left, Top + 1), Point(Left, Bottom - 1)]) else
      begin
        Polyline([Point(Left, Top + 2), Point(Left, Bottom - 2)]);
        Pixels[Left, Top + 1] := Column.Header.Color;
        Pixels[Left, Bottom - 2] := Column.Header.Color;
      end;
      Pen.Color := clBtnShadow; { Shadow }
      Polyline([Point(Left, Bottom - 1), Point(Right, Bottom - 1)]);
      if Column.Location = clRightSide then Polyline([Point(Right - 1, Top), Point(Right - 1, Bottom - 1)]) else
      begin
        Polyline([Point(Right - 1, Top + 2), Point(Right - 1, Bottom - 2)]);
        Pixels[Right - 1, Top + 1] := Column.Header.Color;
        Pixels[Right - 1, Bottom - 2] := Column.Header.Color;
      end;
    end;
  end;
end;

procedure TDefaultStyleDisplay.DrawHeader(Column: TCustomColumn; R: TRect);
begin
  case EnableThemes of
    True: DrawThemedFrameBox(Column, R);
    False: DrawDefaultFrameBox(Column, R);
  end;
  inherited DrawHeader(Column, R);
end;

procedure TDefaultStyleDisplay.DrawInactiveHeader(R: TRect);
begin
  case EnableThemes of
    True: ThemeRect(TCustomGridView(FOwner).Handle, Canvas.Handle, R, teHeader, 2, 1);
    False: inherited;
  end;
end;

procedure TDefaultStyleDisplay.DrawThemedFrameBox(Column: TCustomColumn;
  R: TRect);
var
  Item: Integer;
begin
  if Column.Hover then Item := tiHeaderHover else Item := tiHeaderNormal;
  if Column.Focused then Item := 3;
  ThemeRect(TCustomGridView(FOwner).Handle, Canvas.Handle, R, teHeader, tcHeader, Item);
end;

function TDefaultStyleDisplay.GetStyleDisplayAttributes: TStyleDisplayAttributes;
begin
  if EnableThemes then Result := [sdaHoverEnabled] else Result := [sdaInvertFocus];
end;

{ TFlatStyleDisplay }

procedure TFlatStyleDisplay.DrawAreaSplitter(R: TRect);
begin
  with Canvas, R do
  begin
    Brush.Color := clBtnFace;
    FillRect(R);
  end;
end;

procedure TFlatStyleDisplay.DrawCornerBox(R: TRect);
begin
  with Canvas, R do
  begin
    Brush.Color := clBtnFace;
    FillRect(R);
    Pen.Color := clGrayText;
    MoveTo(Right - 1, Top);
    LineTo(Right - 1, Bottom - 1);
    LineTo(Left - 1, Bottom - 1);
  end;
end;

procedure TFlatStyleDisplay.DrawDefaultFrameBox(Column: TCustomColumn; R: TRect);
begin
  with Canvas, R do
  begin
    Brush.Color := Column.Header.Color;
    FillRect(R);
    Pen.Color := clGrayText;
    MoveTo(Right - 1, Top);
    LineTo(Right - 1, Bottom - 1);
    LineTo(Left - 1, Bottom - 1);
  end;
end;

procedure TFlatStyleDisplay.DrawHeader(Column: TCustomColumn; R: TRect);
begin
  DrawDefaultFrameBox(Column, R);
  inherited;
end;

procedure TFlatStyleDisplay.DrawIndicator(R: TRect; Selected,
  Highlighted: Boolean);
begin
  with Canvas, R do
  begin
    Brush.Color := clBtnFace;
    FillRect(R);
    Pen.Color := clGrayText;
    MoveTo(Right - 1, Top);
    LineTo(Right - 1, Bottom - 1);
    LineTo(Left - 1, Bottom - 1);
  end;
end;

{ TCheckBoxColumnDisplay }

procedure TCheckBoxColumnDisplay.DrawCheckBoxState(R: TRect; Checked, Hover, Down: Boolean);
var
  p: TPoint;
  Theme: THandle;
  Index: Integer;
  ARect: TRect;
begin
	if IsThemed then
  begin
	  p := TCalcProvider.PosInRect(13, 13, 2, R, Column.Alignment, Column.VerticalAlignment);
	  ARect := Rect(p.X, p.Y, p.X + 13, p.Y + 13);
    Index := 1;
    if Hover then
		begin
    	if Checked then
			begin
	      if Down then Index := 7 else Index := 6;
			end else
      begin
	      if Down then Index := 3 else Index := 2;
      end;
		end else if Checked then Index := 5;
	  Theme := OpenThemeData(Handle, 'Button');
	  DrawThemeBackground(Theme, Canvas.Handle, 3, Index, ARect, nil);
	  CloseThemeData(Theme);
  end else
  begin
	  p := TCalcProvider.PosInRect(11, 11, 2, R, Column.Alignment, Column.VerticalAlignment);
	  ARect := Rect(p.X, p.Y, p.X + 11, p.Y + 11);
    with Canvas, R, p do
    begin
      if Down then Brush.Color := clBtnFace else Brush.Color := clWindow;
      Pen.Color := clBtnShadow;
      Rectangle(ARect);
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

procedure TCheckBoxColumnDisplay.Paint;
begin
  DrawCheckBoxState(ClientRect, AsBoolean, False, False);
end;

{ TDateColumnDisplay }

procedure TDateColumnDisplay.Paint;
begin
  inherited;
  with Column as TDateColumn do
  begin
    if (AsDateTime = 0) and (HideWhenEmpty) then
    begin
      DrawTextRect(EmptyCaption, GetTextRect);
    end else
    begin
      DrawTextRect(DateTimeToStr(AsDateTime), GetTextRect);
    end;
  end;
end;

{ THtmlColumnPartDisplay }

procedure THtmlColumnDisplay.DrawHTML(HTML: WideString);
var
  i, X, Y, VertSpace: Integer;
  TagBuffer, ParamNameBuffer, ParamValueBuffer, TextBuffer, c: WideString;
  OpenQuote, TagReading, ParamNameReading, ParamValueReading, Closing: Boolean;
  CurrentTag: THtmlTag;

  function GetTag(const TagName: WideString): THtmlTag;
  begin
    if LowerCase(TagName) = 'a' then Result := htA
    else if LowerCase(TagName) = 'b' then Result := htB
    else if LowerCase(TagName) = 'br' then Result := htBr
    else if LowerCase(TagName) = 'font' then Result := htFont
    else if LowerCase(TagName) = 'i' then Result := htI
    else if LowerCase(TagName) = 'u' then Result := htU
    else Result := htNone;
  end;

  function GetParameter(const ParameterName: WideString): TTagParameter;
  begin
    if LowerCase(ParameterName) = 'color' then Result := tpColor
    else if LowerCase(ParameterName) = 'href' then Result := tpHref
    else if LowerCase(ParameterName) = 'name' then Result := tpName
    else if LowerCase(ParameterName) = 'size' then Result := tpSize
    else Result := tpNone;
  end;

  procedure ApplyTag(Tag: THtmlTag; Parameter: TTagParameter;
    Value: WideString = ''; Remowe: Boolean = False);
  begin
    if Remowe then Dec(FTags[Tag]) else Inc(FTags[Tag]);
    if Copy(Value, 1, 1) = '"' then Delete(Value, 1, 1);
    if Copy(Value, Length(Value), 1) = '"' then Delete(Value, Length(Value), 1);
    case Tag of
      htA:  if FTags[Tag] > 0 then
            begin
              Canvas.Font.Style := Canvas.Font.Style + [fsUnderline];
              Canvas.Font.Color := clBlue;
            end else
            begin
              Canvas.Font.Style := Canvas.Font.Style - [fsUnderline];
              Canvas.Font.Color := clWindowText;
            end;
      htB:  begin
              if FTags[Tag] > 0
                then Canvas.Font.Style := Canvas.Font.Style + [fsBold]
                else Canvas.Font.Style := Canvas.Font.Style - [fsBold];
            end;
      htBr: begin
              Inc(Y, VertSpace);
              VertSpace := 0;
              X := ClientRect.Left + spCellTextMargin;
            end;
      htFont: case Parameter of
                tpColor: if not Selected then Canvas.Font.Color := GetColorFromHTML(Value) else Canvas.Font.Color := HighlightedTextColor;
                tpName: Canvas.Font.Name := Value;
                tpSize: Canvas.Font.Size := StrToInt(Value);
              end;
      htI:  begin
              if FTags[Tag] > 0
                then Canvas.Font.Style := Canvas.Font.Style + [fsItalic]
                else Canvas.Font.Style := Canvas.Font.Style - [fsItalic];
            end;
      htU:  begin
              if FTags[Tag] > 0
                then Canvas.Font.Style := Canvas.Font.Style + [fsUnderline]
                else Canvas.Font.Style := Canvas.Font.Style - [fsUnderline];
            end;
    end;
  end;
begin
  inherited;
  X := ClientRect.Left + spCellTextMargin;
  Y := ClientRect.Top + 1;
  OpenQuote := False;
  TagReading := False;
  Closing := False;
  VertSpace := 0; { html allow only 1 space }
  ParamValueReading := False;
  ParamNameReading := False;
  Canvas.Brush.Style := bsClear;
  for i := 1 to Length(HTML) do
  begin
    c := HTML[i];
    if TagReading then { reading tag }
    begin
      if c = '>' then
      begin
        CurrentTag := GetTag(TagBuffer);
        ApplyTag(CurrentTag, GetParameter(ParamNameBuffer), ParamValueBuffer, Closing);
        TagReading := False;
        ParamNameReading := False;
        ParamValueReading := False;
        Closing := False;
      end
      else if c = ' ' then
      begin
        CurrentTag := GetTag(TagBuffer);
        ApplyTag(CurrentTag, GetParameter(ParamNameBuffer), ParamValueBuffer, Closing);
        ParamNameBuffer := '';
        ParamValueBuffer := '';
        ParamValueReading := False;
        ParamNameReading := True;
      end
      else if c = '=' then
      begin
        ParamValueReading := True;
        ParamNameReading := False;
        ParamValueBuffer := '';
      end
      else if c = '/' then Closing := True
      else begin
        if ParamValueReading then ParamValueBuffer := ParamValueBuffer + c
        else if ParamNameReading then ParamNameBuffer := ParamNameBuffer + c
        else TagBuffer := TagBuffer + c;
      end;
    end else
    begin
      if ((HTML[i] = '<')) and (not OpenQuote) then
      begin
        TagReading := True;
        TagBuffer := '';
        Canvas.TextOut(X, Y, TextBuffer);
        Inc(X, Canvas.TextWidth(TextBuffer));
        if Canvas.TextHeight(TextBuffer) > VertSpace then VertSpace := Canvas.TextHeight(TextBuffer);
        TextBuffer := '';
      end else TextBuffer := TextBuffer + HTML[i];
    end;
  end;
  if TextBuffer <> '' then Canvas.TextOut(X, Y, TextBuffer);
  Canvas.Brush.Style := bsSolid;
end;

procedure THtmlColumnDisplay.Paint;
begin
  with Column as THtmlColumn do DrawHTML(TagBefore + AsString + TagBefore);
end;

{ TImageColumnDisplay }

procedure TImageColumnDisplay.DrawImage(Images: TImageList; Index: Integer);
var
  ImgPosPoint: TPoint;
begin
  ImgPosPoint := TCalcProvider.PosInRect(Images.Width, Images.Height, 2,
    Self.ClientRect, Column.Alignment, Column.VerticalAlignment);
  Images.Draw(Canvas, ImgPosPoint.X, ImgPosPoint.Y, Index); { draw flat }
end;

procedure TImageColumnDisplay.Paint;
begin
  with Column as TImageColumn do
  begin
    if (Images <> nil) and (AsInteger >= 0)
      and (AsInteger < Images.Count) then DrawImage(Images, AsInteger);
  end;
end;

{ TIncrementColumnDisplay }

procedure TIncrementColumnDisplay.Paint;
begin
  DrawTextRect(IntToStr(AsInteger), GetTextRect);
end;

{ TNumericColumnDisplay }

procedure TNumericColumnDisplay.Paint;
begin
  with Column as TNumericColumn do
  begin
  	if FormatMask <> ''	then DrawTextRect(TextBefore + FormatFloat(FormatMask, AsFloat) + TextAfter, GetTextRect)
    	else DrawTextRect(TextBefore + FloatToStr(AsFloat) + TextAfter, GetTextRect);
  end;
end;

{ TProgressColumnDisplay }

procedure TProgressColumnDisplay.DrawProgressBar(ProgressColor,
  BorderColor: TColor; Style: TProgressStyle; Pos: Double;
  Max, Margin, Height: Integer; ShowText, Transparent: Boolean);
const
  spaTextToBar = 30;
var
  Ratio: Double;
  BorderRect, BoxRect, ProgressRect: TRect;
  Distance: Integer;
begin
  with Canvas, Column do
  begin
    Ratio := TCalcProvider.GetRatio(Pos, Max);
    BorderRect := Self.ClientRect;
    InflateRect(BorderRect, -Margin, -Margin); { margin }

    if Height > 0 then
    begin
      case VerticalAlignment of
        vaTop: BorderRect.Top := BorderRect.Top;
        vaMiddle: BorderRect.Top := BorderRect.Top + (BorderRect.Bottom - BorderRect.Top) div 2 - Height div 2;
        vaBottom: BorderRect.Top := BorderRect.Bottom - Height;
      end;
      BorderRect.Bottom := BorderRect.Top + Height;
    end;


    if ShowText then
    begin
      DrawTextRect(FloatToStrF(Ratio, ffFixed, 18, 0) + '%', GetTextRect);
      BorderRect.Left := BorderRect.Left + spaTextToBar;
    end;
    Brush.Color := BorderColor;
    if Transparent then FrameRect(BorderRect) else
    begin
      Brush.Color := Color;
      Pen.Color := BorderColor;
      Rectangle(BorderRect);
    end;

    BoxRect := BorderRect;
    InflateRect(BoxRect, -2, -2);

    Distance := Round((BoxRect.Right - BoxRect.Left) * (Ratio / 100));
    with ProgressRect do
    begin
      Left := BoxRect.Left;
      Right := BoxRect.Left + Distance;
      if Right >= BorderRect.Right - 2 then Right := BorderRect.Right - 2;
      Top := BoxRect.Top;
      Bottom := BoxRect.Bottom;
    end;
    Brush.Color := ProgressColor; { fill }
    case Style of
      psSolid: FillRect(ProgressRect);
      psGradient: TGraphicsProvider.DrawVertGradient(Canvas, ProgressRect, Color, ProgressColor);
      psCylinder: TGraphicsProvider.DrawGradient(Canvas, ProgressRect, Color, ProgressColor);
    end;
  end;
end;

procedure TProgressColumnDisplay.Paint;
begin
  with Column as TProgressColumn do
  begin
    if not((AsFloat = 0) and HideWhenEmpty) then
    begin
      DrawProgressBar(ProgressColor, BorderColor, ProgressStyle, AsFloat,
        Max, Margin, ProgressHeight, ShowText, Transparent);
    end;
  end;
end;

{ TRateColumnDisplay }

procedure TRateColumnDisplay.DrawRates(Glyph, EmptyGlyph: TBitmap; Max,
  Value: Integer; Transparent: Boolean);
var
  i, X, Y: Integer;
  P: TPoint;
begin
  with Canvas, Column do
  begin
    P := TCalcProvider.PosInRect(Glyph.Width * Max, Glyph.Height, 0, Self.ClientRect, Alignment, VerticalAlignment);
    X := P.X;
    Y := P.Y;
    for i := 1 to Max do
    begin
      if i <= AsInteger then                         
			begin
				if Transparent then MakeTransparent(Glyph);
        ApplyBitmap(Canvas, X, Y, Glyph);
			end else
      begin
  			if Transparent then MakeTransparent(EmptyGlyph);
        ApplyBitmap(Canvas, X, Y, EmptyGlyph);
      end;
      Inc(X, Glyph.Width);
    end;
  end;
end;

procedure TRateColumnDisplay.Paint;
begin
  with Column as TRateColumn do
  begin
    if not((AsInteger = 0) and HideWhenEmpty) then
    begin
      DrawRates(Glyph, EmptyGlyph, Max, AsInteger, Transparent);
    end;
  end;
end;

{ TTextualColumnDisplay }

procedure TTextualColumnDisplay.Paint;
begin
  with Column as TTextualColumn	do DrawTextRect(TextBefore + AsString + TextAfter, GetTextRect);
end;

{ TCheckBoxColumnPlay }

function TCheckBoxColumnPlay.GetCheckBoxRect: TRect;
var
	CellRect: TRect;
  APoint: TPoint;
  CheckWidth: Integer;
begin
  CellRect := ClientRect;
  OffsetRect(CellRect, -CellRect.Left, -CellRect.Top);
	InflateRect(CellRect, 1, 1);
  if IsThemed then CheckWidth := 13 else CheckWidth := 11;
  APoint := TCalcProvider.PosInRect(CheckWidth, CheckWidth, 2, CellRect, Column.Alignment, Column.VerticalAlignment);
  Result := Rect(APoint.X, APoint.Y, APoint.X + CheckWidth, APoint.Y + CheckWidth);
end;

procedure TCheckBoxColumnPlay.KeyPress(var Key: Char);
begin
  if Key = ' ' then { space }
  begin
    AsBoolean := not AsBoolean;
    DoChange;
  end;
end;

procedure TCheckBoxColumnPlay.MouseUp(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if PtInRect(GetCheckBoxRect, Point(X, Y)) then
  begin
    AsBoolean := not AsBoolean;
    AsString := BoolToStr(AsBoolean, True);
    DoChange;
  end;
end;

procedure TCheckBoxColumnPlay.Show;
begin
  inherited;
  AsBoolean := True;
  Column.Display.Paint;
end;

{ TGraphicColumnDisplay }

procedure TGraphicColumnDisplay.DrawConstrainedPicture(
  Graphic: TGraphic; R: TRect);
var
  ScaleHor, ScaleVer, Scale: Double;
  NewWidth, NewHeight, ATop, ALeft: Integer;
  PaintRect: TRect;
begin
  ScaleHor := (R.Right - R.Left) / Graphic.Width;
  ScaleVer := (R.Bottom - R.Top) / Graphic.Height;
  Scale := Min(ScaleHor, ScaleVer);
  NewWidth  := Round(Graphic.Width * Scale);
  NewHeight := Round(Graphic.Height * Scale);

  if ScaleHor < ScaleVer then
  begin
    ATop := R.Top + ((R.Bottom - R.Top) div 2 - (NewHeight div 2));
    PaintRect := Rect(R.Left, ATop, R.Left + NewWidth, ATop + NewHeight);
  end else
  begin
    ALeft := R.Left + ((R.Right - R.Left) div 2 - (NewWidth div 2));
    PaintRect := Rect(ALeft, R.Top, ALeft + NewWidth, R.Top + NewHeight);
  end;
  Canvas.StretchDraw(PaintRect, Graphic);
end;

procedure TGraphicColumnDisplay.DrawPicture(Graphic: TGraphic; Margin,
  BorderWidth: Integer; Strecht: Boolean);
var
  Rect, BorderRect: TRect;
  i: Integer;
begin
  Rect := ClientRect;
  InflateRect(Rect, -Margin, -Margin);
  if BorderWidth > 0 then
  begin
    BorderRect := Rect;
    if not Highlighted then Canvas.Brush.Color := clBtnFace else Canvas.Brush.Color := clHighlightText;
    for i := 1 to BorderWidth do
    begin
      InflateRect(BorderRect, 1, 1);
      Canvas.FrameRect(BorderRect);
    end;
  end;
  if Assigned(ObjectReference) and (not TGraphic(ObjectReference).Empty) then
    case Strecht of
      True: Canvas.StretchDraw(Rect, Graphic);
      False: DrawConstrainedPicture(Graphic, Rect);
    end;
end;

procedure TGraphicColumnDisplay.Paint;
begin
  with Column as TGraphicColumn do
    DrawPicture(TGraphic(ObjectReference), Margin, BorderWidth, Strecht);
end;

{ TOldStyleDisplay }

procedure TOldStyleDisplay.DrawCornerBox(R: TRect);
begin
  DrawFrameBox(R);
end;

procedure TOldStyleDisplay.DrawFrameBox(R: TRect);
var
  InRect: TRect;
begin
	InRect := R;
  InflateRect(InRect, -1, -1);
  with Canvas do
  begin
    Brush.Color := clBtnFace;
    FillRect(InRect);
    Frame3D(Canvas, R, clBtnHighlight, clWindowFrame, 1);
  end;
end;

procedure TOldStyleDisplay.DrawHeader(Column: TCustomColumn; R: TRect);
begin
  DrawFrameBox(R);
  inherited;
end;

procedure TOldStyleDisplay.DrawIndicator(R: TRect; Selected,
  Highlighted: Boolean);
var
  InRect: TRect;
begin
	InRect := R;
  InflateRect(InRect, -1, -1);
  with Canvas do
  begin
    Brush.Color := clBtnFace;
    FillRect(InRect);
    Frame3D(Canvas, R, clBtnHighlight, clWindowFrame, 1);
  end;
end;

function TOldStyleDisplay.GetStyleDisplayAttributes: TStyleDisplayAttributes;
begin
  Result := [sdaInvertFocus];
end;

end.
