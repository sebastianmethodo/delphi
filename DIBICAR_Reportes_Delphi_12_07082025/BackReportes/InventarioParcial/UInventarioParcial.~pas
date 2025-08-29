unit UInventarioParcial;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, Db, DBTables, StdCtrls, ExtCtrls, Aligrid;

type
  TfrmInventarioParcial = class(TForm)
    Q1: TQuery;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Shape1: TShape;
    Label4: TLabel;
    Label5: TLabel;
    Shape2: TShape;
    Shape3: TShape;
    Label6: TLabel;
    Label7: TLabel;
    Button1: TButton;
    Q2: TQuery;
    SG1: TStringAlignGrid;
    Button2: TButton;
    procedure FormCreate(Sender: TObject);
    procedure Inicializa;
    procedure BorraCeldas;
    procedure CargaArticulos;
    Function LeTocaInventario(fecha:Tdate; articulo:integer):boolean;
    procedure SG1KeyPress(Sender: TObject; var Key: Char);
    procedure SG1AfterEdit(Sender: TObject; col, row: Integer);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmInventarioParcial: TfrmInventarioParcial;

implementation

{$R *.DFM}

procedure TfrmInventarioParcial.FormCreate(Sender: TObject);
begin
  Inicializa;
end;

procedure TfrmInventarioParcial.Inicializa;
begin

  SG1.ColWidths[0]:=50;
  SG1.ColWidths[1]:=160;
  SG1.ColWidths[2]:=60;
  SG1.ColWidths[3]:=45;
  SG1.ColWidths[4]:=115;
  SG1.ColWidths[5]:=50;

  BorraCeldas;
end;

procedure TfrmInventarioParcial.BorraCeldas;
var i:integer;
begin
  For i:=0 to SG1.rowcount do
    SG1.Rows[i].clear;

  SG1.RowCount:=0;
end;

Function TfrmInventarioParcial.LeTocaInventario(fecha:Tdate; articulo:integer):boolean;
var ano,mes,dia:word;
begin
  Q2.SQL.clear;
  Q2.SQL.add('SELECT tipo_inventario,lapso FROM articulo_inventario WHERE id_articulo="'+IntToStr(articulo)+'"');
  Q2.Open;

  result:=false;

  If not Q2.Eof then begin
    If Q2.FieldByName('tipo_inventario').asinteger=1 then result:=true;

    If Q2.FieldByName('tipo_inventario').asinteger=2 then begin
      If DayOfWeek(fecha)=Q2.FieldByName('lapso').asinteger then
        result:=true
      else
        result:=false;
    end;

    If Q2.FieldByName('tipo_inventario').asinteger=3 then begin
      DecodeDate(fecha, ano,mes,dia);
      If trim(IntToStr(dia))=trim(Q2.FieldByName('lapso').asstring) then
        result:=true
      else
        result:=false;
    end;

  end;

end;


procedure TfrmInventarioParcial.CargaArticulos;
var MuestraActual:boolean;
begin
  DecimalSeparator:='.';
  BorraCeldas;

  Q1.SQL.Clear;
  Q1.SQL.Add('select valor FROM parametro WHERE codigo=8');
  Q1.open;

  MuestraActual:=false;
  If not Q1.Eof then begin
    If Q1.FieldByName('valor').asinteger=1 then MuestraActual:=true;
  end;

  Q1.SQL.Clear;
  Q1.SQL.Add('select s.id_articulo,s.nombre as ArtNombre,s.unid,s.id_bodega,s.cantidad,b.nombre as BodNombre FROM '
              + 'stock_bodega s, bodega b WHERE s.id_bodega=b.id_bodega '
              + 'ORDER BY s.id_bodega,s.nombre');
  Q1.open;

  While not Q1.Eof do begin

    If LeTocaInventario(date,Q1.fieldbyname('id_articulo').asinteger) then begin
      If trim(SG1.cells[0,0])<>'' then SG1.RowCount:=SG1.rowcount+1;
      SG1.Cells[0,SG1.rowcount-1]:=trim(Q1.fieldbyname('id_articulo').asstring);
      SG1.Cells[1,SG1.rowcount-1]:=trim(Q1.fieldbyname('ArtNombre').asstring);
      SG1.Cells[2,SG1.rowcount-1]:=trim(Q1.fieldbyname('Unid').asstring);
      SG1.Cells[3,SG1.rowcount-1]:=trim(Q1.fieldbyname('id_bodega').asstring);
      SG1.Cells[4,SG1.rowcount-1]:=trim(Q1.fieldbyname('BodNombre').asstring);
      If MuestraActual then begin
        SG1.Cells[5,SG1.rowcount-1]:=Format('%7.2f',[Q1.fieldbyname('Cantidad').asfloat]);
        SG1.Cells[6,SG1.rowcount-1]:=Format('%7.2f',[Q1.fieldbyname('Cantidad').asfloat]);
      end else begin
        SG1.Cells[5,SG1.rowcount-1]:=' - ';
        SG1.Cells[6,SG1.rowcount-1]:='0.00';
      end;
    end;

    Q1.Next;

  end; 

end;

procedure TfrmInventarioParcial.SG1KeyPress(Sender: TObject;
  var Key: Char);
begin
  If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TfrmInventarioParcial.SG1AfterEdit(Sender: TObject; col,
  row: Integer);
begin
  If trim(SG1.Cells[col,row])='' then SG1.Cells[col,row]:='0.00';
end;

procedure TfrmInventarioParcial.FormShow(Sender: TObject);
begin
  CargaArticulos;
end;

procedure TfrmInventarioParcial.Button1Click(Sender: TObject);
var i:integer;
begin
    Q1.sql.clear;
    Q1.SQL.add('DELETE FROM inventario_parcial WHERE fecha="2004-07-17"');
    Q1.ExecSQL;

  for i:=0 to SG1.rowcount-1 do begin

    Q1.sql.clear;
    Q1.SQL.add('INSERT INTO inventario_parcial (id_articulo,id_bodega,fecha,stock_actual,stock_real) VALUES ('
    +'"'+SG1.cells[0,i]+'",'
    +'"'+SG1.cells[3,i]+'",'
    +'"2004-07-17",'      // va la fecha fiscal
    +'"'+SG1.cells[5,i]+'",'
    +'"'+SG1.cells[6,i]+'")'
    );
    Q1.ExecSQL;

  end;

end;

procedure TfrmInventarioParcial.Button2Click(Sender: TObject);
begin
  close;
end;

end.

