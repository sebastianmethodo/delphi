unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBTables, Db, Gauges, StdCtrls, Grids, DBGrids;

type
  TForm1 = class(TForm)
    Label1: TLabel;
    ventahist: TTable;
    DataSource1: TDataSource;
    Query1: TQuery;
    DataSource2: TDataSource;
    DBGrid2: TDBGrid;
    Button1: TButton;
    Button3: TButton;
    Button4: TButton;
    ventahistId_mesa: TIntegerField;
    ventahistId_operador: TIntegerField;
    ventahistId_producto: TIntegerField;
    ventahistHora: TTimeField;
    ventahistFecha: TDateField;
    Label2: TLabel;
    Label3: TLabel;
    barra: TGauge;
    ventahistDesc_prod: TStringField;
    ventahistPrecioUnit: TCurrencyField;
    ventahistCantidad: TIntegerField;
    ventahistId_Periodo: TIntegerField;
    ventahistId_familia: TIntegerField;
    StringGrid1: TStringGrid;
    mesa: TTable;
    mesaId_Mesa: TIntegerField;
    mesaCreador: TIntegerField;
    mesaAbierta: TTimeField;
    mesaCerrada: TTimeField;
    mesaNumero: TIntegerField;
    mesaInvitados: TIntegerField;
    mesaConsumo: TIntegerField;
    mesaPropina: TIntegerField;
    mesaFecha: TDateField;
    mesaDescuento: TFloatField;
    mesaTipo_Docto: TStringField;
    mesaNdoc: TStringField;
    Query2: TQuery;
    procedure Button4Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.Button4Click(Sender: TObject);
begin
close;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  Button1.Enabled:=false;
  Query1.close;
  Query1.open;
  barra.MaxValue:=Query1.RecordCount;
  barra.Progress:=0;
  Query1.First;
  while not Query1.Eof do
  begin
    barra.Progress:=barra.Progress+1;
    StringGrid1.RowCount:=StringGrid1.RowCount+1;
    StringGrid1.Cells[0,barra.Progress]:=Query1.FieldByName('id_mesa').asstring;
    Query1.Next;
  end;
  Button3.Enabled:=true;
end;

procedure TForm1.Button3Click(Sender: TObject);
var
i:integer;
var arch:textfile;
begin
  Button3.Enabled:=false;
  barra.MaxValue:=StringGrid1.RowCount;
  barra.Progress:=0;
  AssignFile(arch,'vigilante.txt');
 {$i-}
  append(arch);
 {$i+}
  if IOResult<>0 then
    Rewrite(arch);

  for i:=1 to StringGrid1.RowCount-1 do
  begin
     mesa.FindKey([StringGrid1.Cells[0,i]]);
     Query1.sql.Clear;
     query1.SQL.add('select sum(preciounit*cantidad)as total '+
                    'from ventahist '+
                    'where id_mesa='+StringGrid1.Cells[0,i]);
     Query1.open;
     if (Query1.FieldByName('total').Value>mesaConsumo.Value) then
       begin
          //ShowMessage('Corrijo id '+StringGrid1.Cells[0,i]+' valor '+mesaConsumo.AsString+' suma '+Query1.FieldByName('total').AsString);
          Writeln(arch,'Se corrige cuenta: '+StringGrid1.Cells[0,i]+' Consumo Mesa= '+mesaConsumo.AsString+' VentaHist= '+Query1.FieldByName('total').AsString);
          Query1.sql.Clear;
          query1.SQL.add('select distinct * '+
                         'from ventahist '+
                         'where id_mesa='+StringGrid1.Cells[0,i]);
          Query1.open;
          Query1.First;

          Query2.SQL.Clear;
          Query2.SQL.Add('delete from ventahist where id_mesa='+StringGrid1.Cells[0,i]);
          Query2.ExecSQL;
          while not query1.Eof do
          begin
            ventahist.Append;
            ventahistId_mesa.Value := Query1.fieldbyname('Id_mesa').Value;
            ventahistId_operador.Value := Query1.fieldbyname('Id_operador').Value;
            ventahistId_producto.Value := Query1.fieldbyname('Id_producto').Value;
            ventahistHora.Value := Query1.fieldbyname('Hora').Value;
            ventahistFecha.Value := Query1.fieldbyname('Fecha').Value;
            ventahistPrecioUnit.Value:=Query1.fieldbyname('PrecioUnit').Value;
            ventahistCantidad.Value:=Query1.fieldbyname('Cantidad').Value;
            ventahistId_Periodo.Value:=Query1.fieldbyname('Id_Periodo').Value;
            ventahistId_familia.Value:=Query1.fieldbyname('Id_familia').Value;
            ventahistDesc_prod.Value:=Query1.fieldbyname('Desc_prod').Value;
            ventahist.Post;
            Query1.Next
          end;
       end;
    barra.Progress:=barra.Progress+1;
  end;
  closefile(arch);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  StringGrid1.Cells[0,0]:='Id_mesas';
end;

end.
