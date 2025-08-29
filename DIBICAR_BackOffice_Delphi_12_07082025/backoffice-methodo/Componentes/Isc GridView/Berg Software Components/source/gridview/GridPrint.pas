{
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit GridPrint;

interface

uses
	Windows, Classes, Printers, Graphics, CellClasses, Gridview, ColumnClasses,
  CustomGridViewControl, ExtCtrls, SharedCommon, Displays, Columns, Dialogs;

type
	TGridPrintOptions = set of (gpoHorzGridLines, gpoIgnoreColumnColor,
	  gpoOnlySelectedRows);

	TMargins = class(TPersistent)
  private
    FTop: Integer;
    FBottom: Integer;
    FRight: Integer;
    FLeft: Integer;
    procedure SetBottom(const Value: Integer);
    procedure SetLeft(const Value: Integer);
    procedure SetRight(const Value: Integer);
    procedure SetTop(const Value: Integer);
  published
  	property Bottom: Integer read FBottom write SetBottom;
  	property Left: Integer read FLeft write SetLeft;
  	property Right: Integer read FRight write SetRight;
  	property Top: Integer read FTop write SetTop;
  end;

	TGridPrint = class(TComponent)
  private
    FActualToRow: Integer;
    FColumnDisplay: TStyleDisplay;
    FAssociate: TGridView;
    FHeaderSize: Integer;
    FMargins: TMargins;
    FOptions: TGridPrintOptions;
    FRowSize: Integer;
    FOnApplyCell: TApplyCellEvent;
    FToRow: Integer;
    FFromRow: Integer;
    procedure SetAssociate(const Value: TGridView);
    procedure SetHeaderSize(const Value: Integer);
    procedure SetMargins(const Value: TMargins);
    procedure SetOptions(const Value: TGridPrintOptions);
    procedure SetRowSize(const Value: Integer);
    procedure SetFromRow(const Value: Integer);
    procedure SetToRow(const Value: Integer);
  public
  	constructor Create(AOnwer: TComponent); override;
  	function Print: Boolean;
    procedure PrintCell(ACol, ARow: Integer; AColor: TColor);
    procedure PrintToCanvas(ACanvas: TCanvas; Width,
    	Height: Integer; UsePrinter: Boolean = False);
  published
  	property FromRow: Integer read FFromRow write SetFromRow;
    property Associate: TGridView read FAssociate write SetAssociate;
    property HeaderSize: Integer read FHeaderSize write SetHeaderSize;
    property Margins: TMargins read FMargins write SetMargins;
    property Options: TGridPrintOptions read FOptions write SetOptions;
    property RowSize: Integer read FRowSize write SetRowSize;
		property ToRow: Integer read FToRow write SetToRow;
    property OnApplyCell: TApplyCellEvent read FOnApplyCell write FOnApplyCell;
  end;

implementation

uses
	SysUtils;

{ TMargins }

procedure TMargins.SetBottom(const Value: Integer);
begin                             
  FBottom := Value;
end;

procedure TMargins.SetLeft(const Value: Integer);
begin
  FLeft := Value;
end;

procedure TMargins.SetRight(const Value: Integer);
begin
  FRight := Value;
end;

procedure TMargins.SetTop(const Value: Integer);
begin
  FTop := Value;
end;

{ TGridPrint }

constructor TGridPrint.Create(AOnwer: TComponent);
begin
  inherited;
  FColumnDisplay := TFlatStyleDisplay.Create(Self);
  FColumnDisplay.DisplayMedia := dmPaper;
  FFromRow := 0;
  FMargins := TMargins.Create;
  FMargins.Left := 10;
  FMargins.Top := 10;
  FMargins.Right := 20;
  FMargins.Bottom := 20;
  FOptions := [gpoHorzGridLines];
  FToRow := 0;
  FActualToRow := 0;
  FRowSize := 86;
  FHeaderSize := 100;
end;

procedure TGridPrint.SetFromRow(const Value: Integer);
begin
  FFromRow := Value;
end;

procedure TGridPrint.SetAssociate(const Value: TGridView);
begin
  FAssociate := Value;
end;

procedure TGridPrint.SetHeaderSize(const Value: Integer);
begin
  FHeaderSize := Value;
end;

procedure TGridPrint.SetMargins(const Value: TMargins);
begin
  FMargins := Value;
end;

procedure TGridPrint.SetOptions(const Value: TGridPrintOptions);
begin
  FOptions := Value;
end;

procedure TGridPrint.SetRowSize(const Value: Integer);
begin
  FRowSize := Value;
end;

procedure TGridPrint.SetToRow(const Value: Integer);
begin
  FToRow := Value;
end;

function TGridPrint.Print: Boolean;
begin
  Result := False;
	if not Assigned(Associate) then Exit;
  Printer.BeginDoc;
  PrintToCanvas(Printer.Canvas, Printer.PageWidth, Printer.PageHeight, True);
  Printer.EndDoc;
  Result := True;
end;

procedure TGridPrint.PrintCell(ACol, ARow: Integer; AColor: TColor);
begin
  with Associate, Associate.Columns[ACol] do
  begin
    case ColumnType of
      ctAutoInc: Display.AsInteger := ARow;
      ctBoolean: Display.AsBoolean := Cell[ACol, ARow].AsBoolean;
      ctDate: Display.AsDateTime := Cell[ACol, ARow].AsDateTime;
      ctFloat: Display.AsFloat := Cell[ACol, ARow].AsFloat;
      ctInteger: Display.AsInteger := Cell[ACol, ARow].AsInteger;
      ctString: Display.AsString := Cell[ACol, ARow].AsString;
    end;
    Display.Paint;
  end;
end;

procedure TGridPrint.PrintToCanvas(ACanvas: TCanvas; Width,
	Height: Integer; UsePrinter: Boolean = False);
var
	i, j, x, y, cw, pw, newwidth: Integer;
  ratio: Double;
  r: TRect;
  CellColor: TColor;
begin
  FColumnDisplay.Canvas := ACanvas;
  FActualToRow := FToRow;
  if FActualToRow = 0 then FActualToRow := Associate.RowCount;

  cw := Associate.Columns.ClientWidth;
  pw := Width - Margins.Left - Margins.Right;
	with ACanvas do
  begin
    Brush.Color := Associate.Color;
    FillRect(ClipRect);
    Font.Assign(Associate.Font);

    y := Margins.Top;
   	x := Margins.Left;
    for i := 0 to Associate.Columns.Count - 1 do
    	if Associate.Columns.PositionItem[i].Visible then
	    begin
	      ratio := (Associate.Columns.PositionItem[i].Width / cw) * 100;
	      newwidth := round(pw * (ratio / 100));
	      r := Rect(x, y, x + newwidth - 2, y + FRowSize);
        with FColumnDisplay do
        begin
	      	DrawHeader(Associate.Columns.PositionItem[i], r);
        end;
	      Inc(x, newwidth);
	    end;

    { draw header double line }
    Inc(y, FHeaderSize);
    Pen.Color := clWindowText;
    MoveTo(Margins.Left, y);
    LineTo(Width - Margins.Right, y);
    MoveTo(Margins.Left, y + 1);
    LineTo(Width - Margins.Right, y + 1);
    Inc(y, 2);

		for i := FromRow to FActualToRow - 1 do
    begin
	   	x := Margins.Left;
      if not ((gpoOnlySelectedRows in Options) and (not Associate.Selected[i])) then
      begin
        for j := 0 to Associate.Columns.Count - 1 do
          if Associate.Columns.PositionItem[j].Visible then
          begin
            { new page }
            if (y + FRowSize > Height - Margins.Bottom) then
              if (UsePrinter) then
              begin
                y := Margins.Top;
                Printer.NewPage;
              end else Exit;
            Font.Style := [];
            ratio := (Associate.Columns.PositionItem[j].Width / cw) * 100;
            newwidth := round(pw * (ratio / 100));
            r := Rect(x, y, x + newwidth - 2, y + FRowSize);
            with Associate.Columns.PositionItem[j].Display do
            begin
              Canvas := ACanvas;
              ClientRect := r;
              if (gpoIgnoreColumnColor in Self.Options)
                then CellColor := Associate.Color
                  else CellColor := Associate.Columns.PositionItem[j].Color;
						  Font.Assign(Associate.Columns.PositionItem[j].Font);
              PrintCell(Associate.Columns.PositionItem[j].Index, i, CellColor);
            end;
            Inc(x, newwidth);
          end;

        Inc(y, FRowSize);
        if gpoHorzGridLines in Options then { draw horz line between rows }
        begin
          Pen.Color := clWindowText;
          MoveTo(Margins.Left, y);
          LineTo(Width - Margins.Right, y);
          Inc(y, 1);
        end;
      end;
    end; { for row }
  end;
end;

end.
