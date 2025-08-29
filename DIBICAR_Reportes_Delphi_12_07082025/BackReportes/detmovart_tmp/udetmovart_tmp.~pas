unit udetmovart_tmp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
    Q1: TQuery;
    Q2: TQuery;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
var s,n_id_mov,dia_fiscal,id_articulo,cant,id_bodega,bodega,centro_ingreso,
    precio, nuevo_enstock, costounit, nuevo_saldo, nuevo_total, stock_ant:string;
begin
  shortdateformat:='yyyy-mm-dd';

  s:=' SELECT `detmovart_tmp`.`ID_ARTICULO`,`detmovart_tmp`.`ID_BODEGA`,Sum(`detmovart_tmp`.`CANTIDAD`) as cant'
    +' FROM `detmovart_tmp` GROUP BY `detmovart_tmp`.`ID_ARTICULO`,`detmovart_tmp`.`ID_BODEGA`';
  Q1.SQL.clear;
  Q1.SQL.add(s);
  Q1.open;

  If not Q1.eof then begin
    s:=' select (id_mov+1) as id_mov from movart order by id_mov desc limit 1';
    Q2.SQL.clear;
    Q2.SQL.add(s);
    Q2.open;
    n_id_mov:=Q2.fieldbyname('id_mov').asstring;

    s:=' select diafiscal from conf_sistema';
    Q2.SQL.clear;
    Q2.SQL.add(s);
    Q2.open;
    dia_fiscal:=Q2.fieldbyname('diafiscal').asstring;

    s:=' insert into movart (id_mov,descripcion,fecha,tipo) values '
      +' ('+n_id_mov+',"Rebaje Inventario ventas: '+dia_fiscal+'","'+dia_fiscal+'",10)';
    Q2.SQL.clear;
    Q2.SQL.add(s);
    Q2.execsql;
  end;

  While not Q1.eof do begin
    Application.ProcessMessages;
    
    id_articulo:=Q1.fieldbyname('id_articulo').asstring;
    cant:=Q1.fieldbyname('cant').asstring;
    id_bodega:=Q1.fieldbyname('id_bodega').asstring;

    // bodega
    s:=' select nombre from bodega where id_bodega='+id_bodega;
    Q2.SQL.clear;
    Q2.SQL.add(s);
    Q2.open;
    if not Q2.eof then begin
      bodega:=Q2.fieldbyname('nombre').asstring;
    end else begin
      bodega:='Rebaje';
    end;

    // bodega
    s:=' select nombre from centro_ingreso where id_centroingreso=1';
    Q2.SQL.clear;
    Q2.SQL.add(s);
    Q2.open;
    if not Q2.eof then begin
      centro_ingreso:=Q2.fieldbyname('nombre').asstring;
    end else begin
      centro_ingreso:='Rebaje';
    end;


    // enstock
    s:=' select preciounit,enstock,costounit from detmovart where id_articulo = '+id_articulo+' order by id_detmovart desc limit 1';
    Q2.SQL.clear;
    Q2.SQL.add(s);
    Q2.open;
    if not Q2.eof then begin
      precio:=Q2.fieldbyname('preciounit').asstring;
      nuevo_enstock:=Format('%8.2f',[Q2.fieldbyname('enstock').asfloat + Q1.fieldbyname('cant').asfloat]);
      costounit:=Q2.fieldbyname('costounit').asstring;
    end else begin
      precio:='0';
      nuevo_enstock:=Format('%8.2f',[Q1.fieldbyname('cant').asfloat]);
      costounit:=Q2.fieldbyname('precio').asstring;
    end;

    // saldo
    s:=' select saldo from detmovart where id_articulo = '+id_articulo+' and id_bodega='+id_bodega+' order by id_detmovart desc limit 1';
    Q2.SQL.clear;
    Q2.SQL.add(s);
    Q2.open;
    if not Q2.eof then begin
      nuevo_saldo:=Format('%8.2f',[Q2.fieldbyname('saldo').asfloat + Q1.fieldbyname('cant').asfloat]);
    end else begin
      nuevo_saldo:=Format('%8.2f',[Q1.fieldbyname('cant').asfloat]);
    end;

    nuevo_total:=Format('%8.2f',[strToFloat(nuevo_saldo) * strToFloat(Precio)]);
    stock_ant:=Format('%8.2f',[Q2.fieldbyname('saldo').asfloat]);

    s:=' insert into detmovart (id_mov,id_tipo,nmov,id_articulo, preciounit, '
      +' cant, enstock,id_bodorigen,id_boddestino,mov,saldo,debe,haber,total,'
      +' costounitant,stockant,id_bodega,costounit,id_centroingreso,borigen,bdestino) values '
      +' ('+n_id_mov+',1,'+n_id_mov+','+id_articulo+',"'+precio+'","'+Format('%8.2f',[strtofloat(cant)*-1])+'",'
      +' "'+ nuevo_enstock+'",'+id_bodega+',0,-1,"'+nuevo_saldo+'",0,"'+Format('%8.2f',[strtofloat(cant)*-1])+'","'+nuevo_total+'",'
      +' "'+costounit+'","'+stock_ant+'",'+id_bodega+',"'+costounit+'",1,"'+bodega+'","'+centro_ingreso+'")';
    Q2.SQL.clear;
    Q2.SQL.add(s);
    Q2.execsql;

    Q1.next;
  end;
end;

end.
