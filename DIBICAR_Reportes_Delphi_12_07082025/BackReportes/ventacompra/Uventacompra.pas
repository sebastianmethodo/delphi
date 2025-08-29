unit Uventacompra;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
    Q1: TQuery;
    Q2: TQuery;
    Salir: TButton;
    GroupBox1: TGroupBox;
    cbx_mes: TComboBox;
    txt_anio: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure SalirClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses urptventacompra;

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
var anio, mes, s, iva:string;
begin
  shortdateformat:='yyyy-mm-dd';
  decimalseparator:='.';

  anio:=txt_anio.text;

  mes:=inttostr( cbx_mes.ItemIndex +1);

  if length(mes)=1 then
    mes:='0'+ mes;

  frmrptventacompra.qr_fecha.Caption:=cbx_mes.Text+' del '+ txt_anio.Text;


  s:=' select fecha, sum(preciounit*cantidad) as suma from ventahist '
    +' where fecha between "'+anio+'-'+mes+'-01" and "'+anio+'-'+mes+'-31" group by fecha';
  q1.sql.clear;
  q1.sql.add(s);
  q1.Open;


  s:=' delete from rptventacompra';
  q2.sql.clear;
  q2.sql.add(s);
  q2.execsql;

  while not q1.eof do begin
    s:=' insert into rptventacompra (fecha,venta) values ("'+q1.fieldbyname('fecha').asstring+'","'+q1.fieldbyname('suma').asstring+'")';
    q2.sql.clear;
    q2.sql.add(s);
    q2.execsql;

    s:='select sum(total) as total from factura where fecha = "'+q1.fieldbyname('fecha').asstring+'"';
    q2.sql.clear;
    q2.sql.add(s);
    q2.open;

    if not q2.eof then begin
      s:=' update rptventacompra set facturas = "'+q2.fieldbyname('total').asstring+'" where fecha = "'+q1.fieldbyname('fecha').asstring+'"';
      q2.sql.clear;
      q2.sql.add(s);
      q2.execsql;
    end;

    s:=' SELECT Sum(`detalle_guia`.`CANTIDAD2` * detalle_guia.`PRECIO2`) AS `total` '
      +' FROM `guia` Inner Join `detalle_guia` ON `guia`.`ID_GUIA` = `detalle_guia`.`ID_GUIA` '
      +' WHERE `guia`.`FECHA` =  "'+q1.fieldbyname('fecha').asstring+'"';
    q2.sql.clear;
    q2.sql.add(s);
    q2.open;

    if not q2.eof then begin
      s:=' update rptventacompra set guias = "'+q2.fieldbyname('total').asstring+'" where fecha = "'+q1.fieldbyname('fecha').asstring+'"';
      q2.sql.clear;
      q2.sql.add(s);
      q2.execsql;
    end;

    q1.next;
  end;

  s:=' SELECT iva from conf_sistema';
  q2.sql.clear;
  q2.sql.add(s);
  q2.open;

  if trim(q2.FieldByName('iva').asstring) <> '' then
    iva:=q2.FieldByName('iva').asstring
  else
    iva:='19';


  s:=' update rptventacompra set guias_con_iva = guias * 1.'+iva;
  q2.sql.clear;
  q2.sql.add(s);
  q2.execsql;

  s:=' update rptventacompra set facturas_guias = facturas + guias_con_iva';
  q2.sql.clear;
  q2.sql.add(s);
  q2.execsql;

  s:=' update rptventacompra set costo = ((facturas_guias * 100) / venta)';
  q2.sql.clear;
  q2.sql.add(s);
  q2.execsql;


  frmrptventacompra.Query1.close;
  frmrptventacompra.Query1.open;
  frmrptventacompra.QuickRep1.preview;
{  Application.CreateForm(Tfrmrptventacompra, frmrptventacompra);
  frmrptventacompra.ShowModal;
  frmrptventacompra.destroy;}

end;

procedure TForm1.FormShow(Sender: TObject);
var year, month, day:word;
begin
  DecodeDate(now, Year, Month, Day);
  txt_anio.text:=inttostr(year);

  cbx_mes.ItemIndex:=month-1;
end;

procedure TForm1.SalirClick(Sender: TObject);
begin
  close;
end;

end.
