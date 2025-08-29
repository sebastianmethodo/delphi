  {
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005 
  }
unit Cells;

interface

uses
	Classes, Controls, Columns, Graphics, SysUtils, DateUtils,
  Dialogs, Windows;

type
  TIPNumber = array[0..3] of Integer;
  TDisplayState = set of (dsBoldTextSelection, dsFocused, dsSelected, dsHighlightedTextSelection);
  TCellStyle = set of (csBold, csItalic, csStrikethrough, csUnderline, csZigZag);

  TCell = class;

  TCompareFunc = function(Cell1, Cell2: TCell): Boolean;

  TCellChangeEvent = procedure(Sender: TObject; ACol, ARow: Integer) of object;

  TCells = class
  private
		FColCount: Integer;
    FColumns: TColumns;
    FCellsList: array[0..sizMaxColumns] of TList;
    FGrid: TCustomControl;
		FRowCount: Integer;
    FSorted: Boolean;
    FSortIndex: Integer;
		FSortKind: TSortKind;
    FOnCellChange: TCellChangeEvent;
    function GetCell(ACol, ARow: Integer): TCell;
  protected
  	procedure DoCellChange(ACol, ARow: Integer); dynamic;
  public
  	constructor Create(Grid: TCustomControl; Columns: TColumns);
    procedure ColumnsChange(ChangeOpearation: TColumnsOperation;
	    Value1: Integer = -1; Value2: Integer = -1);
    destructor Destroy; override;
		procedure AddColumn;
    procedure AddRow(Count: Integer = 1);
    procedure ClearColumns;
    procedure ClearRows;
    procedure DeleteColumn(Index: Integer);
    procedure DeleteRow(ARow: Integer);
    procedure InsertColumn(Pos: Integer);
		procedure InsertRow(Pos: Integer);
    procedure MoveColumn(CurIndex, NewIndex: Integer);
		procedure MoveRow(FromPos, ToPos: Integer);
    procedure SortColumn(ACol: Integer; ASortType: TSortType; ASortKind: TSortKind);
    procedure SwapRows(FromPos, ToPos: Integer);
    property Cell[ACol, ARow: Integer]: TCell read GetCell; default;
    property RowCount: Integer read FRowCount;
    property OnCellChange: TCellChangeEvent read FOnCellChange write FOnCellChange;
  end;

  TCell = class
  private
  	FCells: TCells;
    FObjectReference: TObject;
    FFontStyle: TFontStyles;
    FColor: TColor;
    FColumnIndex: Integer;
    FLocked: Boolean;
    FRowIndex: Integer;
    FHint: string;
    function GetHighlighted: Boolean;
    procedure SetColor(const Value: TColor);
    procedure SetHint(const Value: string);
    procedure SetFontStyle(const Value: TFontStyles);
	protected
    FMarked: Boolean;
    function GetActualColor: TColor; virtual;
    function GetActualFontColor: TColor; virtual;
    function GetAsBoolean: Boolean; virtual; abstract;
    function GetAsDateTime: TDateTime; virtual; abstract;
    function GetAsFloat: Double; virtual; abstract;
    function GetAsInteger: Integer; virtual; abstract;
    function GetAsString: WideString; virtual; abstract;
    procedure SetAsBoolean(const Value: Boolean); virtual;
    procedure SetAsDateTime(const Value: TDateTime); virtual;
    procedure SetAsFloat(const Value: Double); virtual;
    procedure SetAsInteger(const Value: Integer); virtual;
    procedure SetAsString(const Value: WideString); virtual;
  public
  	constructor Create(Cells: TCells); virtual;
    property ActualColor: TColor read GetActualColor;
    property ActualFontColor: TColor read GetActualFontColor;
    property AsBoolean: Boolean read GetAsBoolean write SetAsBoolean;
		property AsDateTime: TDateTime read GetAsDateTime write SetAsDateTime;
    property AsFloat: Double read GetAsFloat write SetAsFloat;
    property AsInteger: Integer read GetAsInteger write SetAsInteger;
    property AsString: WideString read GetAsString write SetAsString;
    property FontStyle: TFontStyles read FFontStyle write SetFontStyle;
    property Color: TColor read FColor write SetColor;
    property ColumnIndex: Integer read FColumnIndex;
    property RowIndex: Integer read FRowIndex;
    property Highlighted: Boolean read GetHighlighted;
    property Hint: string read FHint write SetHint;
    property Locked: Boolean read FLocked write FLocked;
    property ObjectReference: TObject read FObjectReference write FObjectReference;
  end;

implementation

uses
	CellClasses, VirtualColumn, SharedCommon, GridView;

{ TCompareFunc }

function StrToIP(IP: string): TIPNumber;
var
	i, j: Integer;
  buff: string;
begin
  j := 0;
  buff := '';
  Result[0] := 0;
  Result[1] := 0;
  Result[2] := 0;
  Result[3] := 0;
  for i := 1 to Length(IP) do
  begin
    if IP[i] in ['0'..'9'] then buff := buff + IP[i];
    if (IP[i] = '.') or (i = Length(IP)) then
		begin
	    Result[j] := StrToInt(buff);
      Inc(j);
      buff := '';
    end;
  end;
end;

function IsIPSmaler(IP1, IP2: string): Boolean;
var
	i, a, b: Integer;
  num1, num2: TIPNumber;
begin
  Result := True;
  num1 := StrToIP(IP1);
  num2 := StrToIP(IP2);

  for i := 3 downto 0 do
  begin
  	a := num1[i];
  	b := num2[i];
    if a > b then
    begin
      Result := True;  // IP1 > IP2
      Exit;
    end else
    if a < b then
    begin
      Result := False; // IP1 < IP2
      Exit;
    end;
  end;
end;

function AlphabeticLessCompare(Cell1, Cell2: TCell): Boolean;
begin
  Result := Cell1.AsString <= Cell2.AsString;
end;

function AlphabeticGreaterCompare(Cell1, Cell2: TCell): Boolean;
begin
  Result := Cell1.AsString >= Cell2.AsString;
end;

function BooleanLessCompare(Cell1, Cell2: TCell): Boolean;
begin
  Result := Cell1.AsBoolean <= Cell2.AsBoolean;
end;

function BooleanGreaterCompare(Cell1, Cell2: TCell): Boolean;
begin
  Result := Cell1.AsBoolean >= Cell2.AsBoolean;
end;

function CaseInsensitiveLessCompare(Cell1, Cell2: TCell): Boolean;
begin
  Result := LowerCase(Cell1.AsString) <= LowerCase(Cell2.AsString);
end;

function CaseInsensitiveGreaterCompare(Cell1, Cell2: TCell): Boolean;
begin
  Result := LowerCase(Cell1.AsString) >= LowerCase(Cell2.AsString);
end;

function NumericLessCompare(Cell1, Cell2: TCell): Boolean;
begin
  Result := Cell1.AsFloat <= Cell2.AsFloat;
end;

function NumericGreaterCompare(Cell1, Cell2: TCell): Boolean;
begin
  Result := Cell1.AsFloat >= Cell2.AsFloat;
end;

function DateLessCompare(Cell1, Cell2: TCell): Boolean;
begin
  Result := Cell1.AsDateTime <= Cell2.AsDateTime;
end;

function DateGreaterCompare(Cell1, Cell2: TCell): Boolean;
begin
  Result := Cell1.AsDateTime >= Cell2.AsDateTime;
end;

function IPLessCompare(Cell1, Cell2: TCell): Boolean;
begin
  Result := IsIPSmaler(Cell1.AsString, Cell2.AsString);
end;

function IPGreaterCompare(Cell1, Cell2: TCell): Boolean;
begin
  Result := IsIPSmaler(Cell2.AsString, Cell1.AsString);
end;

{ TCells }

constructor TCells.Create(Grid: TCustomControl; Columns: TColumns);
begin
  FGrid := Grid;
  FColCount := 0;
  FColumns := Columns;
  FRowCount := 0;
end;

destructor TCells.Destroy;
var
  i, j: Integer;
  c: TCell;
begin
  for i := 0 to FRowCount - 1 do
    for j := 0 to FColCount - 1 do
    begin
      c := TCell(FCellsList[j][i]);
      c.Free;
    end;
  inherited;
end;

function TCells.GetCell(ACol, ARow: Integer): TCell;
begin
  Result := TCell(FCellsList[ACol].Items[ARow]);
  Result.FColumnIndex := ACol;
  Result.FRowIndex := ARow;
end;

procedure TCells.DoCellChange(ACol, ARow: Integer);
begin
  if Assigned(FOnCellChange) then FOnCellChange(Self, ACol, ARow);
  FSorted := False;
end;

procedure TCells.ColumnsChange(ChangeOpearation: TColumnsOperation;
	Value1, Value2: Integer);
begin
  case ChangeOpearation of
    opAdd: AddColumn;
    opMove: MoveColumn(Value1, Value2);
    opDelete: DeleteColumn(Value1);
    opClear: ClearColumns;
    opInsert: InsertColumn(Value1);
  end;
end;

procedure TCells.AddColumn;
var
  i: integer;
  ACell: TCell;
begin
  FCellsList[FColCount] := TList.Create;
  for i := 0 to FRowCount - 1 do
  begin
  	case FColumns[FColumns.Count - 1].ColumnType of
    	ctBoolean: ACell := TBooleanCell.Create(Self);
    	ctDate: ACell := TDateTimeCell.Create(Self);
    	ctFloat: ACell := TFloatCell.Create(Self);
    	ctInteger: ACell := TIntegerCell.Create(Self);
      ctAutoInc: ACell := TIncrementCell.Create(Self);
      ctVirtual: ACell := TVirtualCell.Create(Self);
    	else ACell := TStringCell.Create(Self);
    end;
    ACell.Color := FColumns[FColumns.Count - 1].Color;
    ACell.FLocked := False;
    FCellsList[FColCount].Add(ACell);
  end;
  Inc(FColCount);
end;

procedure TCells.AddRow(Count: Integer = 1);
var
  i, j: Integer;
  ACell: TCell;
begin
  for j := 0 to Count - 1 do
  begin
    for i := 0 to FColCount - 1 do
    begin
	  	case FColumns[i].ColumnType of
	    	ctBoolean: ACell := TBooleanCell.Create(Self);
	    	ctDate: ACell := TDateTimeCell.Create(Self);
	    	ctFloat: ACell := TFloatCell.Create(Self);
	    	ctInteger: ACell := TIntegerCell.Create(Self);
        ctAutoInc: ACell := TIncrementCell.Create(Self);
        ctVirtual: ACell := TVirtualCell.Create(Self);
	    	else ACell := TStringCell.Create(Self);
	    end;
      ACell.FColor := FColumns[i].Color;
	    ACell.FLocked := False;
      FCellsList[i].Add(ACell);
    end;
	  Inc(FRowCount); { Increase count }
  end;
  FSorted := False;
end;

procedure TCells.ClearColumns;
var
  i: Integer;
begin
	for i := 0 to FColCount - 1 do DeleteColumn(0);
end;

procedure TCells.ClearRows;
var
  i, j: Integer;
begin
	for i := 0 to FColCount - 1 do
  begin
		for j := 0 to FRowCount - 1 do TCell(FCellsList[i].Items[j]).Free;
    FCellsList[i].Clear;
  end;
  FRowCount := 0;
  FSorted := False;
end;

procedure TCells.DeleteColumn(Index: Integer);
var
	i: Integer;
begin
	for i := 0 to FRowCount - 1 do TCell(FCellsList[Index].Items[i]).Free;
  FCellsList[Index].Clear;
  FCellsList[Index].Free;
  FCellsList[Index] := nil;
  for i := Index + 1 to FColCount - 1 do FCellsList[i - 1] := FCellsList[i];
  Dec(FColCount);
  if FColCount = 0 then FRowCount := 0;
end;

procedure TCells.DeleteRow(ARow: Integer);
var
  i: Integer;
begin
	for i := 0 to FColCount - 1 do
	begin
	  TCell(FCellsList[i].Items[ARow]).Free;
  	FCellsList[i].Delete(ARow);
	end;
  Dec(FRowCount);
end;

procedure TCells.InsertColumn(Pos: Integer);
var
  ACellsList: TList;
  ACell: TCell;
  i: Integer;
begin
  Inc(FColCount);
  ACellsList := TList.Create;
  for i := 0 to FRowCount - 1 do
  begin
    case FColumns[i].ColumnType of
      ctBoolean: ACell := TBooleanCell.Create(Self);
      ctDate: ACell := TDateTimeCell.Create(Self);
      ctFloat: ACell := TFloatCell.Create(Self);
      ctInteger, ctAutoInc: ACell := TIntegerCell.Create(Self);
      ctVirtual: ACell := TVirtualCell.Create(Self);
      else ACell := TStringCell.Create(Self);
    end;
    ACell.Color := FColumns[i].Color;
    ACell.FLocked := False;
    ACellsList.Add(ACell);
  end;
  FSorted := False;
  for i := FColCount - 1 downto Pos do FCellsList[i + 1] := FCellsList[i];
  FCellsList[Pos] := ACellsList;
end;

procedure TCells.InsertRow(Pos: Integer);
var
  i: Integer;
  ACell: TCell;
begin
	for i := 0 to FColCount - 1 do
	begin
    case FColumns[i].ColumnType of
      ctBoolean: ACell := TBooleanCell.Create(Self);
      ctDate: ACell := TDateTimeCell.Create(Self);
      ctFloat: ACell := TFloatCell.Create(Self);
      ctInteger, ctAutoInc: ACell := TIntegerCell.Create(Self);
      else ACell := TStringCell.Create(Self);
    end;
    ACell.Color := FColumns[i].Color;
    ACell.FLocked := False;
  	FCellsList[i].Insert(Pos, ACell);
	end;
  Inc(FRowCount); { Increase count }
  FSorted := False;
end;

procedure TCells.MoveColumn(CurIndex, NewIndex: Integer);
var
  ACellsList: TList;
  i: integer;
begin
  ACellsList := FCellsList[CurIndex];
  if CurIndex < NewIndex then
    for i := CurIndex + 1 to NewIndex do FCellsList[i - 1] := FCellsList[i]
      else for i := CurIndex downto NewIndex + 1 do FCellsList[i] := FCellsList[i - 1];
  FCellsList[NewIndex] := ACellsList;
end;

procedure TCells.MoveRow(FromPos, ToPos: Integer);
var
  i: Integer;
begin
	for i := 0 to FColCount - 1 do FCellsList[i].Move(FromPos, ToPos);
  FSorted := False;
end;

procedure TCells.SortColumn(ACol: Integer; ASortType: TSortType;
  ASortKind: TSortKind);
var
	ALessCompFunc: TCompareFunc;
	AGreaterCompFunc: TCompareFunc;
  procedure Exchange(s, t: Integer);
  var
    P: Pointer;
    i: Integer;
  begin
    for i := 0 to FColCount - 1 do
    begin
      P := FCellsList[i].Items[s];
      FCellsList[i].Items[s] := FCellsList[i].Items[t];
      FCellsList[i].Items[t] := p;
    end;
  end;

  procedure InverseSort;
  var
    i, No: Integer;
  begin
    if FRowCount > 0 then
    begin
      No := (FRowCount div 2) - 1;
      for i := 0 to No do Exchange(i, FRowCount - 1 - i);
    end;
  end;

  function DivideAsc(l, r: Integer; LessCompFunc,
  	GreaterCompFunc: TCompareFunc): Integer;
  var
    i, j: Integer;
    pivot: TCell;
  begin
  	pivot := GetCell(ACol, l + 1 + Random(r - l));
    i := l - 1;
    j := r + 1;
    repeat
      repeat Inc(i) until LessCompFunc(pivot, GetCell(ACol, i));
	    repeat Dec(j) until GreaterCompFunc(pivot, GetCell(ACol, j));
      if (GetCell(ACol, j) <> GetCell(ACol, i)) then Exchange(i, j)
		until j <= i;
    if (GetCell(ACol, j) <> GetCell(ACol, i)) then Exchange(i, j);
    Result := i;
  end;

  function DivideDesc(l, r: Integer; LessCompFunc,
  	GreaterCompFunc: TCompareFunc): Integer;
  var
    i, j: Integer;
    pivot: TCell;
  begin
  	pivot := GetCell(ACol, l + 1 + Random(r - l));
    i := l - 1;
    j := r + 1;
    repeat
      repeat Inc(i) until GreaterCompFunc(pivot, GetCell(ACol, i));
	    repeat Dec(j) until LessCompFunc(pivot, GetCell(ACol, j));
      if (GetCell(ACol, j) <> GetCell(ACol, i)) then Exchange(i, j)
		until j <= i;
    if (GetCell(ACol, j) <> GetCell(ACol, i)) then Exchange(i, j);
    Result := i;
  end;

  procedure Quicksort(l, r: Integer);
  var
    Middle: Integer;
  begin
    if l < r then
    begin
	    if FSortKind = skAscending
      	then Middle := DivideAsc(l, r, ALessCompFunc, AGreaterCompFunc)
      	else Middle := DivideDesc(l, r, ALessCompFunc, AGreaterCompFunc);
      Quicksort(l, Middle - 1);
      Quicksort(Middle, r);
    end;
  end;
begin
  case ASortType of
    stAlphabetic:	begin
						    		ALessCompFunc := AlphabeticLessCompare;
                    AGreaterCompFunc := AlphabeticGreaterCompare;
                  end;
    stBoolean:	begin
					    		ALessCompFunc := BooleanLessCompare;
                  AGreaterCompFunc := BooleanGreaterCompare;
                end;
    stCaseInsensitive:  begin
                          ALessCompFunc := CaseInsensitiveLessCompare;
                          AGreaterCompFunc := CaseInsensitiveGreaterCompare;
                        end;
    stNumeric:	begin
							    ALessCompFunc := NumericLessCompare;
							    AGreaterCompFunc := NumericGreaterCompare;
                end;
    stDate:	begin
					    ALessCompFunc := DateLessCompare;
					    AGreaterCompFunc := DateGreaterCompare;
            end;
    stIP:	begin
				    ALessCompFunc := IPLessCompare;
				    AGreaterCompFunc := IPGreaterCompare;
          end;
  end;
	if (ACol = FSortIndex) and (FSorted) and (ASortKind <> FSortKind) then
  begin
    FSortKind := ASortKind;
    InverseSort;
  end else
  begin
    FSortKind := ASortKind;
    Quicksort(0, FRowCount - 1);
  end;
  FSortIndex := ACol;
  FSorted := True;
end;

procedure TCells.SwapRows(FromPos, ToPos: Integer);
var
  P: Pointer;
  i: Integer;
begin
  for i := 0 to FColCount - 1 do
  begin
    P := FCellsList[i].Items[FromPos];
    FCellsList[i].Items[FromPos] := FCellsList[i].Items[ToPos];
    FCellsList[i].Items[ToPos] := p;
  end;
end;

{ TCell }

constructor TCell.Create(Cells: TCells);
begin
  FCells := Cells;
  FFontStyle := [];
  FLocked := True;
end;

function TCell.GetActualColor: TColor;
begin
	Result := TGridView(FCells.FGrid).GetActualCellColor(FColumnIndex, FRowIndex);
end;

function TCell.GetActualFontColor: TColor;
begin
	Result := TGridView(FCells.FGrid).GetActualCellFontColor(FColumnIndex, FRowIndex);
end;

function TCell.GetHighlighted: Boolean;
begin
	Result := TGridView(FCells.FGrid).IsCellHighlighted(FColumnIndex, FRowIndex);
end;

procedure TCell.SetAsBoolean(const Value: Boolean);
begin
  FCells.DoCellChange(FColumnIndex, FRowIndex);
end;

procedure TCell.SetAsDateTime(const Value: TDateTime);
begin
  FCells.DoCellChange(FColumnIndex, FRowIndex);
end;

procedure TCell.SetAsFloat(const Value: Double);
begin
  FCells.DoCellChange(FColumnIndex, FRowIndex);
end;

procedure TCell.SetAsInteger(const Value: Integer);
begin
  FCells.DoCellChange(FColumnIndex, FRowIndex);
end;

procedure TCell.SetAsString(const Value: WideString);
begin
  FCells.DoCellChange(FColumnIndex, FRowIndex);
end;

procedure TCell.SetFontStyle(const Value: TFontStyles);
begin
  FFontStyle := Value;
  if not FLocked then FCells.DoCellChange(FColumnIndex, FRowIndex);
end;

procedure TCell.SetColor(const Value: TColor);
begin
  FColor := Value;
  if not FLocked then FCells.DoCellChange(FColumnIndex, FRowIndex);
end;

procedure TCell.SetHint(const Value: string);
begin
  FHint := Value;
  if not FLocked then FCells.DoCellChange(FColumnIndex, FRowIndex);
end;

end.
