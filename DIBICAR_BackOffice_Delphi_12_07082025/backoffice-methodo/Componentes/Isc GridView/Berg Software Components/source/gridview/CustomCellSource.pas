{
  CellSource 1.01
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005 
}

unit CustomCellSource;

interface

uses
  Windows, Messages, SysUtils, Classes, GridView;

type
	TAddRowEvent = procedure (Sender: TObject; Index: Integer) of object;
  TCellLoadEvent = procedure (Sender: TObject; ACol, ARow: Integer) of object;

  TCustomCellSource = class(TComponent)
  private
    FActive: Boolean;
    FCalculateFooter: Boolean;
    FGrid: TGridView;
    FOnAddRow: TAddRowEvent;
    FOnCellLoad: TCellLoadEvent;
    procedure SetGrid(const Value: TGridView);
    procedure SetActive(const Value: Boolean);
  protected
  	procedure DoAddRow(Index: Integer); dynamic;
  	procedure DoCellLoad(ACol, ARow: Integer); dynamic;
  public
    function Execute: Boolean; virtual;
    function IsReady: Boolean; virtual; abstract;
    function Update: Boolean; virtual;
    constructor Create(AOwner: TComponent); override;
  published
    property Active: Boolean read FActive write SetActive;
    property Grid: TGridView read FGrid write SetGrid;
    property CalculateFooter: Boolean read FCalculateFooter write FCalculateFooter;
    property OnAddRow: TAddRowEvent read FOnAddRow write FOnAddRow;
    property OnCellLoad: TCellLoadEvent read FOnCellLoad write FOnCellLoad;
  end;

implementation

{ TCustomCellSource }

constructor TCustomCellSource.Create(AOwner: TComponent);
begin
  inherited;
  FActive := False;
  FCalculateFooter := False;
  FGrid := nil;
end;

procedure TCustomCellSource.SetActive(const Value: Boolean);
begin
  if Assigned(FGrid) then
  begin
    FActive := Value;
    if Value = True then Execute else FGrid.ClearRows;
  end;
end;

procedure TCustomCellSource.SetGrid(const Value: TGridView);
begin
  FGrid := Value;
end;

procedure TCustomCellSource.DoAddRow(Index: Integer);
begin
  if Assigned(FOnAddRow) then FOnAddRow(Self, Index);
end;

procedure TCustomCellSource.DoCellLoad(ACol, ARow: Integer);
begin
  if Assigned(FOnCellLoad) then FOnCellLoad(Self, ACol, ARow);
end;

function TCustomCellSource.Execute: Boolean;
begin
  Result := IsReady;
end;

function TCustomCellSource.Update: Boolean;
begin
  Result := IsReady;
end;

end.
