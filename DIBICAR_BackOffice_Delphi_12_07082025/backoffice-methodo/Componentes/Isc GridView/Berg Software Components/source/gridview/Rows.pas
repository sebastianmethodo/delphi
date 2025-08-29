{
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit Rows;

interface

uses
  Classes, Types;

type
  TRow = class
  private
    FSelected: Boolean;
    FRowHeight: Integer;
  public
    property RowHeight: Integer read FRowHeight write FRowHeight;
    property Selected: Boolean read FSelected write FSelected;
  end;

  TRows = class
  private
    FList: TList;
    FRowHeight: Integer;
    function GetCount: Integer;
    function GetItems(Index: Integer): TRow;
  public
    constructor Create; virtual;
    destructor Destroy; override;
    function Add(Count, RowHeight: Integer): TRow;
    function InsertRow(Pos, RowHeight: Integer): TRow;
    procedure Clear;
    procedure DeleteRow(Index: Integer);
		procedure MoveRow(FromPos, ToPos: Integer);
    property Count: Integer read GetCount;
    property Items[Index: Integer]: TRow read GetItems; default;
    property RowHeight: Integer read FRowHeight write FRowHeight;
  end;

implementation

{ TRows }

constructor TRows.Create;
begin
  FList := TList.Create;
end;

destructor TRows.Destroy;
begin
  Clear;
  FList.Free;
  FList := nil;
end;

function TRows.GetItems(Index: Integer): TRow;
begin
  Result := TRow(FList[Index]);
end;

function TRows.GetCount: Integer;
begin
  Result := FList.Count;
end;

function TRows.Add(Count, RowHeight: Integer): TRow;
var
  i: Integer;
begin
  Result := nil;
  for i := 1 to Count do
  begin
    Result := TRow.Create;
    Result.RowHeight := RowHeight;
    FList.Add(Result);
  end;
end;

function TRows.InsertRow(Pos, RowHeight: Integer): TRow;
begin
  Result := TRow.Create;
  Result.RowHeight := RowHeight;
  FList.Insert(Pos, Result);
end;

procedure TRows.Clear;
var
  i: Integer;
begin
  for i := 0 to FList.Count - 1 do
  begin
    TRow(FList[i]).Free;
    FList[i] := nil;
  end;
  FList.Clear;
end;

procedure TRows.DeleteRow(Index: Integer);
begin
  TRow(FList[Index]).Free;
  FList.Delete(Index);
end;

procedure TRows.MoveRow(FromPos, ToPos: Integer);
begin
  FList.Move(FromPos, ToPos);
end;

end.
