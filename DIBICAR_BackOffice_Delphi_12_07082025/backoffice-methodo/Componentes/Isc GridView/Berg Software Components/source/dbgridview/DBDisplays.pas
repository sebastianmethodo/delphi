{
  DBGridView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit DBDisplays;

interface

uses
  Columns, Displays;

type
  TDBDateColumnDisplay = class(TColumnDisplay)
  public
    procedure Paint; override;
  end;

  TDBGraphicColumnDisplay = class(TGraphicColumnDisplay)
  public
    procedure Paint; override;
  end;
  
  TDBHtmlColumnDisplay = class(THtmlColumnDisplay)
  public
    procedure Paint; override;
  end;

  TDBImageColumnDisplay = class(TImageColumnDisplay)
  public
    procedure Paint; override;
  end;

  TDBNumericColumnDisplay = class(TNumericColumnDisplay)
  public
    procedure Paint; override;
  end;

  TDBProgressColumnDisplay = class(TProgressColumnDisplay)
  public
    procedure Paint; override;
  end;

  TDBRateColumnDisplay = class(TRateColumnDisplay)
  public
    procedure Paint; override;
  end;

  TDBTextualColumnDisplay = class(TColumnDisplay)
  public
    procedure Paint; override;
  end;

implementation

uses
  Types, DBColumns, SysUtils, DateUtils, Graphics, SharedCommon;

{ TDBDateColumnDisplay }

procedure TDBDateColumnDisplay.Paint;
var
  ADate: TDateTime;
begin
  with Column as TDBDateColumn do
  begin
    try
      ADate := StrToDateTime(AsString);
    except
      ADate := 0;
    end;
    if (ADate = 0) and (HideWhenEmpty) then DrawTextRect(EmptyCaption, GetTextRect)
      else DrawTextRect(AsString, GetTextRect);
  end;
end;

{ TGraphicColumnDisplay }

procedure TDBGraphicColumnDisplay.Paint;
begin
  with Column as TDBGraphicColumn do
    DrawPicture(TGraphic(ObjectReference), Margin, BorderWidth, Strecht);
end;


{ THtmlColumnDisplay }

procedure TDBHtmlColumnDisplay.Paint;
begin
  with Column as TDBHtmlColumn do DrawHTML(TagBefore + AsString + TagBefore);
end;

{ TImageColumnDisplay }

procedure TDBImageColumnDisplay.Paint;
var
  AIndex: Integer;
begin
  try
    AIndex := StrToInt(AsString);
  except
    AIndex := -1;
  end;
  with Column as TDBImageColumn do
  begin
    if (Images <> nil) and (AIndex >= 0)
      and (AIndex < Images.Count) then DrawImage(Images, AIndex);
  end;
end;

{ TDBNumericColumnDisplay }

procedure TDBNumericColumnDisplay.Paint;
begin
  with Column as TDBNumericColumn do
    if Length(FormatMask) > 0
      then DrawTextRect(TextBefore + FormatFloat(FormatMask, StrToFloat(AsString)) + TextAfter, GetTextRect)
      else DrawTextRect(TextBefore + AsString + TextAfter, GetTextRect);
end;

{ TProgressColumnDisplay }

procedure TDBProgressColumnDisplay.Paint;
var
  Pos: Double;
begin
  with Column as TDBProgressColumn do
  begin
    if not((AsString = '0') and HideWhenEmpty) then
    begin
      Pos := StrToFloat(AsString);
      DrawProgressBar(ProgressColor, BorderColor, ProgressStyle, Pos,
        Max, Margin, ProgressHeight, ShowText, Transparent);
    end;
  end;
end;

{ TDBRateColumnDisplay }

procedure TDBRateColumnDisplay.Paint;
begin
  inherited;

end;

{ TDBTextualColumnDisplay }

procedure TDBTextualColumnDisplay.Paint;
begin
  with Column as TDBTextualColumn	do DrawTextRect(TextBefore + AsString + TextAfter, GetTextRect);
end;

end.
