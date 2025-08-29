{
  GridView
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005

  special thanks to wim
}

unit VirtualColumn;

interface 

uses 
  Classes, CellEditors, Columns, ColumnClasses, Displays, Cells; 

type
  TGetTextEvent = procedure(Sender: TObject; const ACol, ARow: Integer; var Value: WideString) of object; 
  TSetTextEvent = procedure(Sender: TObject; const ACol, ARow: Integer; const Value: WideString) of object; 

  TVirtualCell = class(TCell) 
  private 
    FCol, 
      FRow: Integer; 
    FOnGetText: TGetTextEvent; 
    FOnSetText: TSetTextEvent; 
  protected 
    function GetAsBoolean: Boolean; override; 
    function GetAsDateTime: TDateTime; override; 
    function GetAsFloat: Double; override; 
    function GetAsInteger: Integer; override; 
    function GetAsString: WideString; override; 
    procedure SetAsBoolean(const Value: Boolean); override; 
    procedure SetAsDateTime(const Value: TDateTime); override; 
    procedure SetAsFloat(const Value: Double); override; 
    procedure SetAsInteger(const Value: Integer); override; 
    procedure SetAsString(const Value: WideString); override;
  public 
    constructor Create(Cells: TCells); override;
  end; 

  TVirtualColumn = class(TTextualColumn)
  private 
    FTextAfter: WideString; 
    FTextBefore: WideString; 
    FAutoExecute: Boolean;
    FOnGetText: TGetTextEvent;
    FOnSetText: TSetTextEvent; 
    procedure SetAutoExecute(const Value: Boolean); 
    procedure SetTextAfter(const Value: WideString); 
    procedure SetTextBefore(const Value: WideString); 
  protected 
    function GetColumnDisplayClass: TColumnDisplayClass; override;
  public 
    procedure Assign(Source: TPersistent); override; 
    constructor Create(AOwner: TComponent); override; 
    function GetCellEditorClass: TCellEditorClass; override;
    function GetDisplayText(Value: WideString): WideString; override; 
    function IsKeyValid(Key: Char): Boolean; override;
    procedure DoGetText(Sender: TObject; const ACol, ARow: Integer; var Value: WideString);
    procedure DoSetText(Sender: TObject; const ACol, ARow: Integer; const Value: WideString); 
  published 
    property AutoExecute: Boolean read FAutoExecute write SetAutoExecute;
    property TextAfter: WideString read FTextAfter write SetTextAfter;
    property TextBefore: WideString read FTextBefore write SetTextBefore;
    property OnGetText: TGetTextEvent read FOnGetText write FOnGetText;
    property OnSetText: TSetTextEvent read FOnSetText write FOnSetText;
  end;

  TVirtualColumnDisplay = class(TTextualColumnDisplay) 
  public
    constructor Create(AColumn: TCustomColumn); override;
    procedure Paint; override;
  end; 

implementation 

uses 
  GridView, SysUtils; 

{ TVirtualColumn } 

procedure TVirtualColumn.Assign(Source: TPersistent); 
begin 
  inherited; 
  if Source is TVirtualColumn then 
    begin 
      AutoExecute := TVirtualColumn(Source).AutoExecute; 
      TextAfter := TVirtualColumn(Source).TextAfter; 
      TextBefore := TVirtualColumn(Source).TextBefore; 
    end; 
end; 

constructor TVirtualColumn.Create(AOwner: TComponent); 
begin 
  inherited Create(AOwner); 
  FAutoExecute := False; 
  FTextAfter := ''; 
  FTextBefore := ''; 
  DefaultValue := ''; 
  Options := Options + [coShowTextFitHint]; 

  SetSortType(stAlphabetic); 
  SetColumnType(ctVirtual); 
end; 

procedure TVirtualColumn.SetAutoExecute(const Value: Boolean); 
begin 
  FAutoExecute := Value; 
end; 

procedure TVirtualColumn.SetTextAfter(const Value: WideString); 
begin 
  FTextAfter := Value; 
end; 

procedure TVirtualColumn.SetTextBefore(const Value: WideString); 
begin 
  FTextBefore := Value; 
end; 

function TVirtualColumn.GetCellEditorClass: TCellEditorClass; 
begin 
  Result := TTextualEditor; 
end; 

function TVirtualColumn.GetDisplayText(Value: WideString): WideString; 
begin 
  Result := FTextAfter + Value + FTextBefore; 
end; 

function TVirtualColumn.IsKeyValid(Key: Char): Boolean; 
begin 
  Result := Ord(Key) > 32; 
end; 

function TVirtualColumn.GetColumnDisplayClass: TColumnDisplayClass; 
begin 
  Result := TVirtualColumnDisplay; 
end; 

procedure TVirtualColumn.DoGetText(Sender: TObject; const ACol, ARow: Integer; var Value: WideString); 
begin 
  if Assigned(FOnGetText) then 
    FOnGetText(Sender, ACol, ARow, Value) 
  else 
    Value := 'n/a'; 
end; 

procedure TVirtualColumn.DoSetText(Sender: TObject; const ACol, ARow: Integer; const Value: WideString); 
begin 
  if Assigned(FOnSetText) then 
    FOnSetText(Sender, ACol, ARow, Value) 
//else 
//  Value := 'n/a'; 
end; 

{ TVirtualColumnDisplay } 

constructor TVirtualColumnDisplay.Create(AColumn: TCustomColumn); 
begin 
  inherited; 
end; 

procedure TVirtualColumnDisplay.Paint; 
begin 
  with Column as TVirtualColumn do DrawTextRect(TextBefore + AsString + TextAfter, GetTextRect); 
end; 

{ TVirtualCell } 

constructor TVirtualCell.Create(Cells: TCells);
begin
//  FOnGetText := TVirtualColumn(Column).DoGetText;
//  FOnSetText := TVirtualColumn(Column).DoSetText;
  inherited Create(Cells);
end;

function TVirtualCell.GetAsBoolean: Boolean;
begin
  Result := StrToBool(GetAsString);
end;

function TVirtualCell.GetAsDateTime: TDateTime;
begin
  Result := StrToDateTime(GetAsString);
end;

function TVirtualCell.GetAsFloat: Double;
begin
  Result := StrToFloat(GetAsString);
end;

function TVirtualCell.GetAsInteger: Integer;
begin
  Result := StrToInt(GetAsString);
end;

function TVirtualCell.GetAsString: WideString;
begin
  FOnGetText(Self, FCol, FRow, Result)
end;

procedure TVirtualCell.SetAsBoolean(const Value: Boolean);
begin
  SetAsString(BoolToStr(Value, True));
  inherited;
end;

procedure TVirtualCell.SetAsDateTime(const Value: TDateTime);
begin
  SetAsString(DateTimeToStr(Value));
  inherited;
end;

procedure TVirtualCell.SetAsFloat(const Value: Double);
begin
  SetAsString(FloatToStr(Value));
  inherited;
end;

procedure TVirtualCell.SetAsInteger(const Value: Integer);
begin
  SetAsString(IntToStr(Value));
  inherited;
end;

procedure TVirtualCell.SetAsString(const Value: WideString);
begin
  FOnSetText(Self, FCol, FRow, Value);
  inherited; 
end; 

end.

 