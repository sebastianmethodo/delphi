unit UCuadraturaDiaria;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, QuickRpt, Buttons, Db, DBTables;

type
  TfrmCuadraturaDiaria = class(TForm)
    btnCuadraturaDiaria: TBitBtn;
    Q1: TQuery;
    btnSalir: TButton;
    Q2: TQuery;
    Q3: TQuery;
    procedure btnCuadraturaDiariaClick(Sender: TObject);
    procedure btnSalirClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Function PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
    procedure InsertarLineas(var cant:integer);
    procedure InsertarEspacios(var cant:integer);
  end;

var
  frmCuadraturaDiaria: TfrmCuadraturaDiaria;

implementation

uses Urpt;

{$R *.DFM}
//*************************************************************************************//
procedure TfrmCuadraturaDiaria.btnSalirClick(Sender: TObject);
begin
  Close;
end;
//*************************************************************************************//
Function TfrmCuadraturaDiaria.PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
var
arch:textfile;
q:TQuery;
begin
  Query.SQL.Clear;
  Query.SQL.Add(sql);
  PQuery:=true;
  try
    if tipo='o' then
      Query.Open;
    if tipo='e' then
      Query.ExecSQL;
//    Writeln(arch,'Fecha: '+DateTimeToStr(Now)+' SQL: '+sql);
  except
    on E:EDBEngineError do begin
                                {MessageDlg('El programa ha realizado una operación no válida. Por Favor, notifique a su distribuidor'+chr(VK_RETURN)+
                                           'NO SE PODRÁ REALIZAR CIERRE', mtWarning, [mbOk], 0);}
                                AssignFile(arch,'vigilante.txt');
                                {$i-}
                                append(arch);
                                {$i+}
                                if IOResult<>0 then
                                    Rewrite(arch);
                                Writeln(arch,'************************************************');
                                Writeln(arch,'Fecha: '+DateTimeToStr(Now));
                                Writeln(arch,'Nombre Query: '+query.name);
                                Writeln(arch,'Sentencia: '+sql);
                                Writeln(arch,'');
                                Writeln(arch,'Mensaje Error: ');
                                Writeln(arch,E.message);
                                Writeln(arch,'');
                                Writeln(arch,'Acción Realizada: '+encasodeerror);
                                Writeln(arch,'************************************************');
                                Writeln(arch,'');
                                CloseFile(arch);
                                Pquery:=false;
                               { Query.sql.clear;
                                Query.sql.add('update Conf_sistema set error=true');
                                Query.execsql;}

                           end;
  end;

end;
//*************************************************************************************//
function FechaBD(Fecha:TDAtetime):string;
begin
  ShortdateFormat:='yyyy-mm-dd';
  FechaBD:=DateToStr(Fecha);
end;
//*************************************************************************************//
procedure TfrmCuadraturaDiaria.InsertarLineas(var cant:integer);
var
  sql:string;
  n,i:integer;
begin
  Exit;
  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;
  for i:=1 to cant do
  begin
    sql:='insert into rptcd ('
      +' id,'
      +' descripcion,'
      +' c1,'
      +' c2,'
      +' c3,'
      +' c4,'
      +' c5,'
      +' c6,'
      +' c7,'
      +' c8,'
      +' c9,'
      +' c10,'
      +' total'
      +' )'
      +' values('
      +' "'+IntToStr(n)+'" ,'
      +' "----------------------------------------",'
      +' "-------",'
      +' "-------",'
      +' "-------",'
      +' "-------",'
      +' "-------",'
      +' "-------",'
      +' "-------",'
      +' "-------",'
      +' "-------",'
      +' "-------",'
      +' "-------")';
    PQuery(Q1,sql,'e','Insertar encabezado');
    Inc(n);
  end;
end;
//*************************************************************************************//
procedure TfrmCuadraturaDiaria.InsertarEspacios(var cant:integer);
var
  sql:string;
  n,i:integer;
begin
  Exit;
  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;
  for i:=1 to cant do
  begin
    sql:='insert into rptcd ('
      +' id,'
      +' descripcion,'
      +' c1,'
      +' c2,'
      +' c3,'
      +' c4,'
      +' c5,'
      +' c6,'
      +' c7,'
      +' c8,'
      +' c9,'
      +' c10,'
      +' total'
      +')'
      +' values('
      +' "'+IntToStr(n)+'" ,'
      +' "                    ",'
      +' "       ",'
      +' "       ",'
      +' "       ",'
      +' "       ",'
      +' "       ",'
      +' "       ",'
      +' "       ",'
      +' "       ",'
      +' "       ",'
      +' "       ",'
      +' "       ")';
    PQuery(Q1,sql,'e','Insertar encabezado');
    Inc(n);
  end;

end;//*************************************************************************************//

procedure TfrmCuadraturaDiaria.btnCuadraturaDiariaClick(Sender: TObject);
var
  sql:string;
  nCentroIngreso,i,j,n,maxi:integer;
  c:array[1..11] of string;
  fecha:string;
  suma:real;
  tipopago:string;
begin
  //Eliminar registros de la tabla temporal
  //---------------------------------------
  sql:='delete from rptcd';
  PQuery(Q1,sql,'e','Borra tabla temporal');
  //---------------------------------------

  //Obtener cantidad de centros de ingreso
  //--------------------------------------
  sql:='select Count(id_centroingreso) nCentroIngreso from centro_ingreso';
  PQuery(Q1,sql,'o','Consulta cantidad de CI');
  nCentroIngreso:=Q1.FieldByName('nCentroIngreso').AsInteger;
  //--------------------------------------

  //Asignar valores a c
  //--------------------------------------
  for i:=1 to nCentroIngreso do
    c[i]:='CI '+IntToStr(i);
  //--------------------------------------

  //Insertar líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  //---------------

  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;

  //Insertar encabezado para resumen ventas
  //---------------------------------------
  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "R E S U M E N  D E  V E N T A S                   ",'
    +' "'+c[1]+'",'
    +' "'+c[2]+'",'
    +' "'+c[3]+'",'
    +' "'+c[4]+'",'
    +' "'+c[5]+'",'
    +' "'+c[6]+'",'
    +' "'+c[7]+'",'
    +' "'+c[8]+'",'
    +' "'+c[9]+'",'
    +' "'+c[10]+'",'
    +' "TOTAL"'
    +' )';
  PQuery(Q1,sql,'e','Insertar encabezado');
  //---------------------------------------

  //Insertar Líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  //---------------

  //Venta bruta
  //-----------
  suma:=0;
  fecha:='2006-07-19'; //cambiar esto despues
  for i:=1 to nCentroIngreso do
  begin
    sql:='select sum(preciounit) ventabruta from ventahist where fecha="'+fecha+'"'
     +' and centroingreso="'+IntToStr(i)+'"';
    PQuery(Q1,sql,'o','Suma Venta Bruta');
    if Q1.FieldByName('ventabruta').AsString='' then
      c[i]:='0'
    else
      c[i]:=Q1.fieldbyname('ventabruta').asstring;
    suma:=suma+StrToFloat(c[i]); //campo total
  end;

  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;

  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total)'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "Venta Bruta                                       ",'
    +' "'+c[1]+'",'
    +' "'+c[2]+'",'
    +' "'+c[3]+'",'
    +' "'+c[4]+'",'
    +' "'+c[5]+'",'
    +' "'+c[6]+'",'
    +' "'+c[7]+'",'
    +' "'+c[8]+'",'
    +' "'+c[9]+'",'
    +' "'+c[10]+'",'
    +' "'+FloatToStr(suma)+'"'
    +')';
  PQuery(Q1,sql,'e','Insertar venta bruta');
  //-----------

  //Venta Exenta
  //-----------
  suma:=0;
  fecha:='2006-07-19'; //cambiar esto despues
  for i:=1 to nCentroIngreso do
  begin
    sql:='select sum(preciounit) ventaexenta from'
      +' ventahist'
      +' inner join producto on ventahist.id_producto=producto.id_producto'
      +' inner join familia on producto.id_familia=familia.id_familia'
      +' where ventahist.fecha="'+fecha+'"'
      +' and ventahist.centroingreso="'+IntToStr(i)+'"'
      +' and familia.exenta=1';
    PQuery(Q1,sql,'o','Suma Venta Exenta');
    if Q1.FieldByName('ventaexenta').AsString='' then
      c[i]:='0'
    else
      c[i]:=Q1.fieldbyname('ventaexenta').asstring;
    suma:=suma+StrToFloat(c[i]); //campo total
  end;

  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;

  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total)'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "Venta Exenta                                      ",'
    +' "'+c[1]+'",'
    +' "'+c[2]+'",'
    +' "'+c[3]+'",'
    +' "'+c[4]+'",'
    +' "'+c[5]+'",'
    +' "'+c[6]+'",'
    +' "'+c[7]+'",'
    +' "'+c[8]+'",'
    +' "'+c[9]+'",'
    +' "'+c[10]+'",'
    +' "'+FloatToStr(suma)+'"'
    +' )';
  PQuery(Q1,sql,'e','Insertar venta exenta');
  //-----------

  //Insertar Líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  InsertarEspacios(i);
  //---------------


  //Total Venta
  //-----------
  suma:=0;
  sql:='select sum(c1) sc1, sum(c2) sc2, sum(c3) sc3, sum(c4) sc4, sum(c5) sc5, '
    +' sum(c6) sc6, sum(c7) sc7, sum(c8) sc8, sum(c9) sc9, sum(c10) sc10, sum(total) stotal'
    +' from rptcd where descripcion="Venta Bruta" or descripcion="Venta Exenta" order by id';
  PQuery(Q1,sql,'o','Consulta Venta Bruta y Exenta');

  c[1]:=Q1.fieldbyname('sc1').AsString;
  c[2]:=Q1.fieldbyname('sc2').AsString;
  c[3]:=Q1.fieldbyname('sc3').AsString;
  c[4]:=Q1.fieldbyname('sc4').AsString;
  c[5]:=Q1.fieldbyname('sc5').AsString;
  c[6]:=Q1.fieldbyname('sc6').AsString;
  c[7]:=Q1.fieldbyname('sc7').AsString;
  c[8]:=Q1.fieldbyname('sc8').AsString;
  c[9]:=Q1.fieldbyname('sc9').AsString;
  c[10]:=Q1.fieldbyname('sc10').AsString;
  suma:=Q1.fieldbyname('stotal').AsFloat;

  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;

  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "Total Venta                                       ",'
    +' "'+c[1]+'",'
    +' "'+c[2]+'",'
    +' "'+c[3]+'",'
    +' "'+c[4]+'",'
    +' "'+c[5]+'",'
    +' "'+c[6]+'",'
    +' "'+c[7]+'",'
    +' "'+c[8]+'",'
    +' "'+c[9]+'",'
    +' "'+c[10]+'",'
    +' "'+FloatToStr(suma)+'"'
    +' )';
  PQuery(Q1,sql,'e','Insertar total venta');
  //-----------

  //Insertar Líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  //---------------

  //Descuentos
  //----------
  suma:=0;
  for i:=1 to nCentroIngreso do
  begin
    sql:='select sum(monto) sumaDescuentos from fpago_mesa where id_tipopago >= 6000 and id_tipopago<=6999'
      +' and id_centroingreso="'+IntToStr(i)+'"';
    PQuery(Q1,sql,'o','Consulta descuentos');
    if Q1.FieldByName('sumadescuentos').AsString='' then
      c[i]:='0'
    else
      c[i]:=Q1.fieldbyname('sumadescuentos').asstring;
    suma:=suma+Q1.FieldByName('sumaDescuentos').AsFloat;
  end;
  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;

  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "Descuentos                                        ",'
    +' "'+c[1]+'",'
    +' "'+c[2]+'",'
    +' "'+c[3]+'",'
    +' "'+c[4]+'",'
    +' "'+c[5]+'",'
    +' "'+c[6]+'",'
    +' "'+c[7]+'",'
    +' "'+c[8]+'",'
    +' "'+c[9]+'",'
    +' "'+c[10]+'",'
    +' "'+FloatToStr(suma)+'"'
    +' )';
  PQuery(Q1,sql,'e','Insertar descuentos');
  //-----------

  //Ingresos por venta
  //------------------
  suma:=0;
  sql:='select sum(c1) sc1, sum(c2) sc2, sum(c3) sc3, sum(c4) sc4, sum(c5) sc5, '
    +' sum(c6) sc6, sum(c7) sc7, sum(c8) sc8, sum(c9) sc9, sum(c10) sc10, sum(total) stotal'
    +' from rptcd where descripcion="Total Venta" or descripcion="Descuentos" order by id';
  PQuery(Q1,sql,'o','Consulta Total Ventas Menos Descuentos');

  c[1]:=Q1.fieldbyname('sc1').AsString;
  c[2]:=Q1.fieldbyname('sc2').AsString;
  c[3]:=Q1.fieldbyname('sc3').AsString;
  c[4]:=Q1.fieldbyname('sc4').AsString;
  c[5]:=Q1.fieldbyname('sc5').AsString;
  c[6]:=Q1.fieldbyname('sc6').AsString;
  c[7]:=Q1.fieldbyname('sc7').AsString;
  c[8]:=Q1.fieldbyname('sc8').AsString;
  c[9]:=Q1.fieldbyname('sc9').AsString;
  c[10]:=Q1.fieldbyname('sc10').AsString;
  suma:=Q1.fieldbyname('stotal').AsFloat;

  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;

  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "Ingresos por Venta                                ",'
    +' "'+c[1]+'",'
    +' "'+c[2]+'",'
    +' "'+c[3]+'",'
    +' "'+c[4]+'",'
    +' "'+c[5]+'",'
    +' "'+c[6]+'",'
    +' "'+c[7]+'",'
    +' "'+c[8]+'",'
    +' "'+c[9]+'",'
    +' "'+c[10]+'",'
    +' "'+FloatToStr(suma)+'"'
    +' )';
  PQuery(Q1,sql,'e','Insertar ingresos por venta');
  //------------------

  //Insertar Líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  InsertarEspacios(i);
  //---------------


  //Insertar encabezado para cuadratura (Entrega Caja)
  //--------------------------------------------------
  for i:=1 to nCentroIngreso do
    c[i]:='CI '+IntToStr(i);

  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;

  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "C U A D R A T U R A                               ",'
    +' "'+c[1]+'",'
    +' "'+c[2]+'",'
    +' "'+c[3]+'",'
    +' "'+c[4]+'",'
    +' "'+c[5]+'",'
    +' "'+c[6]+'",'
    +' "'+c[7]+'",'
    +' "'+c[8]+'",'
    +' "'+c[9]+'",'
    +' "'+c[10]+'",'
    +' "TOTAL"'
    +' )';
  PQuery(Q1,sql,'e','Insertar encabezado');
  //--------------------------------------------------

  //Insertar Líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  //---------------


  //Buscar formas de pago para colocarlas en cuadratura
  //--------------------------------------------------------
  sql:='select max(id) maximo from rptcd';
  PQuery(Q2,sql,'o','Consulta Máximo ID');
  maxi:=Q2.FieldByName('maximo').AsInteger+1;  //guardamos posición desde los que debe sumar los totales de caja

  sql:='select distinct(id_tipopago), tipo_pago from fpago_mesahist where fecha="'+fecha+'" '
    +' and id_tipopago<=5999 order by id_tipopago';
  PQuery(Q1,sql,'o','Consulta tipos de pago');
  while not Q1.Eof do
  begin
    suma:=0;
    for i:=1 to nCentroIngreso do
    begin
      sql:='select sum(monto) smonto from fpago_mesahist where fecha="'+fecha+'" '
        +' and id_tipopago="'+Q1.FieldByName('id_tipopago').AsString+'"'
        +' and id_centroingreso="'+intToStr(i)+'"';
      PQuery(Q2,sql,'o','Suma por centro ingreso');
      if Q2.FieldByName('smonto').AsString='' then
        c[i]:='0'
      else
        c[i]:=Q2.fieldbyname('smonto').asstring;
      suma:=suma+StrToFloat(c[i]);
    end;
    sql:='select max(id) maximo from rptcd';
    PQuery(Q2,sql,'o','Consulta Máximo ID');
    n:=Q2.FieldByName('maximo').AsInteger+1;
    sql:='insert into rptcd ('
      +' id,'
      +' descripcion,'
      +' c1,'
      +' c2,'
      +' c3,'
      +' c4,'
      +' c5,'
      +' c6,'
      +' c7,'
      +' c8,'
      +' c9,'
      +' c10,'
      +' total'
      +' )'
      +' values('
      +' "'+IntToStr(n)+'",'
      +' "'+Q1.FieldByName('tipo_pago').AsString+'",'
      +' "'+c[1]+'",'
      +' "'+c[2]+'",'
      +' "'+c[3]+'",'
      +' "'+c[4]+'",'
      +' "'+c[5]+'",'
      +' "'+c[6]+'",'
      +' "'+c[7]+'",'
      +' "'+c[8]+'",'
      +' "'+c[9]+'",'
      +' "'+c[10]+'",'
      +' "'+FloAtToStr(suma)+'"'
      +' )';
    PQuery(Q2,sql,'e','Insertar encabezado');
    Q1.Next;
  end;
  //--------------------------------------------------------

  //Insertar Líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  //---------------

  //Insertar total caja
  //-------------------
  suma:=0;
  sql:='select sum(c1) sc1, sum(c2) sc2, sum(c3) sc3, sum(c4) sc4, sum(c5) sc5, '
    +' sum(c6) sc6, sum(c7) sc7, sum(c8) sc8, sum(c9) sc9, sum(c10) sc10, sum(total) stotal'
    +' from rptcd where id >="'+IntToStr(maxi)+'" order by id';
  PQuery(Q1,sql,'o','Consulta Venta Bruta y Exenta');

  c[1]:=Q1.fieldbyname('sc1').AsString;
  c[2]:=Q1.fieldbyname('sc2').AsString;
  c[3]:=Q1.fieldbyname('sc3').AsString;
  c[4]:=Q1.fieldbyname('sc4').AsString;
  c[5]:=Q1.fieldbyname('sc5').AsString;
  c[6]:=Q1.fieldbyname('sc6').AsString;
  c[7]:=Q1.fieldbyname('sc7').AsString;
  c[8]:=Q1.fieldbyname('sc8').AsString;
  c[9]:=Q1.fieldbyname('sc9').AsString;
  c[10]:=Q1.fieldbyname('sc10').AsString;
  suma:=Q1.fieldbyname('stotal').AsFloat;

  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;

  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "T O T A L  C A J A                                ",'
    +' "'+c[1]+'",'
    +' "'+c[2]+'",'
    +' "'+c[3]+'",'
    +' "'+c[4]+'",'
    +' "'+c[5]+'",'
    +' "'+c[6]+'",'
    +' "'+c[7]+'",'
    +' "'+c[8]+'",'
    +' "'+c[9]+'",'
    +' "'+c[10]+'",'
    +' "'+FloatToStr(suma)+'"'
    +' )';
  PQuery(Q1,sql,'e','Insertar encabezado');
  //-------------------

  //Insertar Líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  //---------------

  //Egresos
  //-------
  suma:=0;
  for i:=1 to nCentroIngreso do
  begin
    sql:='select sum(monto) sumaegresos from fpago_mesa where id_tipopago >= 8000 and id_tipopago<=8999'
      +' and id_centroingreso="'+IntToStr(i)+'"';
    PQuery(Q1,sql,'o','Consulta egresos');
    if Q1.FieldByName('sumaegresos').AsString='' then
      c[i]:='0'
    else
      c[i]:=Q1.fieldbyname('sumaegresos').asstring;
    suma:=suma+Q1.FieldByName('sumaegresos').AsFloat;
  end;
  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;

  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "Egresos                                           ",'
    +' "'+c[1]+'",'
    +' "'+c[2]+'",'
    +' "'+c[3]+'",'
    +' "'+c[4]+'",'
    +' "'+c[5]+'",'
    +' "'+c[6]+'",'
    +' "'+c[7]+'",'
    +' "'+c[8]+'",'
    +' "'+c[9]+'",'
    +' "'+c[10]+'",'
    +' "'+FloatToStr(suma)+'"'
    +' )';
  PQuery(Q1,sql,'e','Insertar egresos');
  //-------

  //Propinas Retenidas
  //------------------
  sql:='select id_propina from tipo_pago where tributa_doble=1';
  PQuery(Q1,sql,'o','Consulta id_propina');
  suma:=0;
  while not Q1.Eof do
  begin
    for i:=1 to nCentroIngreso do
    begin
      sql:='select sum(monto) smonto from fpago_mesahist '
        +' where id_tipopago="'+Q1.FieldByName('id_propina').AsString+'"'
        +' and id_centroingreso="'+IntToStr(i)+'"'
        +' and fecha="'+fecha+'"';
      PQuery(Q2,sql,'o','Suma propinas');
      if Q2.FieldByName('smonto').AsString='' then
        c[i]:=FloatToStr(StrToFloat(c[i])+0)
      else
        c[i]:=FloAtToStr(StrToFloat(c[i])+StrToFloat(Q2.fieldbyname('smonto').asstring));
      suma:=suma+Q2.FieldByName('smonto').AsFloat;
    end;
    Q1.Next;
  end;
  sql:='select max(id) maximo from rptcd';
  PQuery(Q2,sql,'o','Consulta Máximo ID');
  n:=Q2.FieldByName('maximo').AsInteger+1;

  for j:=1 to 10 do
    c[j]:=FloatToStr(StrToFloat(c[j])*-1); //multiplica por -1

  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "Propinas Retenidas                                ",'
    +' "'+c[1]+'",'
    +' "'+c[2]+'",'
    +' "'+c[3]+'",'
    +' "'+c[4]+'",'
    +' "'+c[5]+'",'
    +' "'+c[6]+'",'
    +' "'+c[7]+'",'
    +' "'+c[8]+'",'
    +' "'+c[9]+'",'
    +' "'+c[10]+'",'
    +' "'+FloAtToStr(suma*-1)+'"'
    +' )';
  PQuery(Q2,sql,'e','Insertar propinas retenidas');
  //------------------


  //Insertar Líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  //---------------


  //Total Recaudación
  //-----------------
  suma:=0;
  sql:='select sum(c1) sc1, sum(c2) sc2, sum(c3) sc3, sum(c4) sc4, sum(c5) sc5, '
    +' sum(c6) sc6, sum(c7) sc7, sum(c8) sc8, sum(c9) sc9, sum(c10) sc10, sum(total) stotal'
    +' from rptcd where descripcion="Egresos" or descripcion="Propinas Retenidas" '
    +' or descripcion="T O T A L  C A J A"order by id';
  PQuery(Q1,sql,'o','Suma egresos y propinas retenidas');

  c[1]:=Q1.fieldbyname('sc1').AsString;
  c[2]:=Q1.fieldbyname('sc2').AsString;
  c[3]:=Q1.fieldbyname('sc3').AsString;
  c[4]:=Q1.fieldbyname('sc4').AsString;
  c[5]:=Q1.fieldbyname('sc5').AsString;
  c[6]:=Q1.fieldbyname('sc6').AsString;
  c[7]:=Q1.fieldbyname('sc7').AsString;
  c[8]:=Q1.fieldbyname('sc8').AsString;
  c[9]:=Q1.fieldbyname('sc9').AsString;
  c[10]:=Q1.fieldbyname('sc10').AsString;
  suma:=Q1.fieldbyname('stotal').AsFloat;

  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;

  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "T O T A L  R E C A U D A C I O N                  ",'
    +' "'+c[1]+'",'
    +' "'+c[2]+'",'
    +' "'+c[3]+'",'
    +' "'+c[4]+'",'
    +' "'+c[5]+'",'
    +' "'+c[6]+'",'
    +' "'+c[7]+'",'
    +' "'+c[8]+'",'
    +' "'+c[9]+'",'
    +' "'+c[10]+'",'
    +' "'+FloatToStr(suma)+'"'
    +' )';
  PQuery(Q1,sql,'e','Insertar total venta');
  //-----------------

  //Insertar Líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  InsertarEspacios(i);
  InsertarLineas(i);
  //---------------

  //Fondo Caja (Inicio Caja)
  //------------------------
  suma:=0;
  for i:=1 to nCentroIngreso do
  begin
    sql:='select sum(monto) sumainiciocaja from fpago_mesa where tipo_pago="INICIO CAJA"'
      +' and id_centroingreso="'+IntToStr(i)+'"';
    PQuery(Q1,sql,'o','Consulta inicio caja');
    if Q1.FieldByName('sumainiciocaja').AsString='' then
      c[i]:='0'
    else
      c[i]:=Q1.fieldbyname('sumainiciocaja').asstring;
    suma:=suma+Q1.FieldByName('sumainiciocaja').AsFloat;
  end;
  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;

  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "F O N D O  C A J A                                ",'
    +' "'+c[1]+'",'
    +' "'+c[2]+'",'
    +' "'+c[3]+'",'
    +' "'+c[4]+'",'
    +' "'+c[5]+'",'
    +' "'+c[6]+'",'
    +' "'+c[7]+'",'
    +' "'+c[8]+'",'
    +' "'+c[9]+'",'
    +' "'+c[10]+'",'
    +' "'+FloatToStr(suma)+'"'
    +' )';
  PQuery(Q1,sql,'e','Fondo Caja');
  //------------------------

  //Insertar Líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  InsertarEspacios(i);
  InsertarLineas(i);
  //---------------

  //Estadísticas
  //------------
  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;
  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "E S T A D I S T I C A S                           ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " "'
    +' )';
  PQuery(Q1,sql,'e','Encabezado estadísticas');
  //------------

  //Insertar Líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  //---------------

  //Venta promedio por persona
  //--------------------------
  sql:='select sum(preciounit*cantidad) smonto from ventahist where fecha="'+fecha+'"';
  Pquery(Q1,sql,'o','Consulta ');
  sql:='select sum(invitados) sinvitados from mesahist where fecha="'+fecha+'"';
  Pquery(Q2,sql,'o','Consulta ');
  suma:=Q1.FieldByName('smonto').AsFloat/Q2.FieldByName('sinvitados').AsFloat;

  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;
  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "               Venta Promedio Mesa:               ",'
    +' "'+FloatToStr(Round(suma))+'",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " "'
    +' )';
  PQuery(Q1,sql,'e','Encabezado estadísticas');
  //--------------------------


  //Mesas Atendidas
  //--------------------------
  sql:='select count(*) cantidad from mesahist where fecha="'+fecha+'"';
  Pquery(Q1,sql,'o','Consulta mesas atendidas');
  suma:=Q1.FieldByName('cantidad').AsFloat;

  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;
  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "               Mesas Atendidas:                   ",'
    +' "'+FloatToStr(Round(suma))+'",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " "'
    +' )';
  PQuery(Q1,sql,'e','Consulta mesas atendidas');
  //--------------------------

  //Insertar Líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  //---------------

  //Promedio de Personas por Mesa
  //-----------------------------
  sql:='select avg(invitados) cantidad from mesahist where fecha="'+fecha+'"';
  Pquery(Q1,sql,'o','Consulta invitados por mesa');
  suma:=Q1.FieldByName('cantidad').AsFloat;

  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;
  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "               Personas Promedio por Mesa:        ",'
    +' "'+FloatToStr(Round(suma))+'",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " "'
    +' )';
  PQuery(Q1,sql,'e','Ingreso invitados por mesa');
  //-----------------------------

  //Insertar Líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  //---------------


  //Producto Más Vendido
  //-----------------------------
  sql:='select count(id_producto) as cuantos,desc_prod,id_producto from ventahist'
    +' group by desc_prod '
    +' order by cuantos desc limit 1';
  Pquery(Q1,sql,'o','Consulta producto más vendido');

  sql:='select max(id) maximo from rptcd';
  PQuery(Q2,sql,'o','Consulta Máximo ID');
  n:=Q2.FieldByName('maximo').AsInteger+1;
  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "               Producto Más Vendido:              ",'
    +' "'+Q1.FieldByName('desc_prod').AsString+'",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " "'
    +' )';
  PQuery(Q2,sql,'e','Ingreso producto más vendido');
  //-----------------------------

  //Unidades
  //--------
  sql:='select max(id) maximo from rptcd';
  PQuery(Q2,sql,'o','Consulta Máximo ID');
  n:=Q2.FieldByName('maximo').AsInteger+1;
  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "               Unidades:                          ",'
    +' "'+Q1.FieldByName('cuantos').AsString+'",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " ",'
    +' " "'
    +' )';
  PQuery(Q1,sql,'e','Ingreso unidades');
  //--------

  //Insertar Líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  //---------------


  //Insertar líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  //---------------


  //Insertar encabezado para ingresos brutos
  //----------------------------------------
  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;

  for i:=1 to nCentroIngreso do
    c[i]:='CI '+IntToStr(i);

  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "I N G R E S O S  B R U T O S                      ",'
    +' "'+c[1]+'",'
    +' "'+c[2]+'",'
    +' "'+c[3]+'",'
    +' "'+c[4]+'",'
    +' "'+c[5]+'",'
    +' "'+c[6]+'",'
    +' "'+c[7]+'",'
    +' "'+c[8]+'",'
    +' "'+c[9]+'",'
    +' "'+c[10]+'",'
    +' "TOTAL"'
    +' )';
  PQuery(Q1,sql,'e','Insertar encabezado ingresos brutos');
  //---------------------------------------


  //Insertar líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  //---------------


  //Colocar las formas de pago de ingresos brutos
  //---------------------------------------------
  sql:='select max(id) maximo from rptcd';
  PQuery(Q2,sql,'o','Consulta Máximo ID');
  maxi:=Q2.FieldByName('maximo').AsInteger+1;  //guardamos posición desde los que debe sumar los totales de ingresos brutos

  sql:='select distinct(id_tipopago), tipo_pago from fpago_mesahist where fecha="'+fecha+'" '
    +' and id_tipopago<=5999 order by id_tipopago';
  PQuery(Q1,sql,'o','Consulta tipos de pago');
  while not Q1.Eof do
  begin
    suma:=0;
    for i:=1 to nCentroIngreso do
    begin
      sql:='select sum(monto) smonto from fpago_mesahist where fecha="'+fecha+'" '
        +' and id_tipopago="'+Q1.FieldByName('id_tipopago').AsString+'"'
        +' and id_centroingreso="'+intToStr(i)+'"';
      PQuery(Q2,sql,'o','Suma por centro ingreso');
      if Q2.FieldByName('smonto').AsString='' then
        c[i]:='0'
      else
        c[i]:=Q2.fieldbyname('smonto').asstring;
      suma:=suma+StrToFloat(c[i]);
    end;
    sql:='select max(id) maximo from rptcd';
    PQuery(Q2,sql,'o','Consulta Máximo ID');
    n:=Q2.FieldByName('maximo').AsInteger+1;
    sql:='insert into rptcd ('
      +' id,'
      +' descripcion,'
      +' c1,'
      +' c2,'
      +' c3,'
      +' c4,'
      +' c5,'
      +' c6,'
      +' c7,'
      +' c8,'
      +' c9,'
      +' c10,'
      +' total'
      +' )'
      +' values('
      +' "'+IntToStr(n)+'",'
      +' "'+Q1.FieldByName('tipo_pago').AsString+'",'
      +' "'+c[1]+'",'
      +' "'+c[2]+'",'
      +' "'+c[3]+'",'
      +' "'+c[4]+'",'
      +' "'+c[5]+'",'
      +' "'+c[6]+'",'
      +' "'+c[7]+'",'
      +' "'+c[8]+'",'
      +' "'+c[9]+'",'
      +' "'+c[10]+'",'
      +' "'+FloAtToStr(suma)+'"'
      +' )';
    PQuery(Q2,sql,'e','Insertar encabezado');
    Q1.Next;
  end;
  //---------------------------------------------


  //Insertar líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  //---------------


  //Insertar total ingresos brutos
  //------------------------------
  suma:=0;
  sql:='select sum(c1) sc1, sum(c2) sc2, sum(c3) sc3, sum(c4) sc4, sum(c5) sc5, '
    +' sum(c6) sc6, sum(c7) sc7, sum(c8) sc8, sum(c9) sc9, sum(c10) sc10, sum(total) stotal'
    +' from rptcd where id >="'+IntToStr(maxi)+'" order by id';
  PQuery(Q1,sql,'o','Consulta Venta Bruta y Exenta');

  c[1]:=Q1.fieldbyname('sc1').AsString;
  c[2]:=Q1.fieldbyname('sc2').AsString;
  c[3]:=Q1.fieldbyname('sc3').AsString;
  c[4]:=Q1.fieldbyname('sc4').AsString;
  c[5]:=Q1.fieldbyname('sc5').AsString;
  c[6]:=Q1.fieldbyname('sc6').AsString;
  c[7]:=Q1.fieldbyname('sc7').AsString;
  c[8]:=Q1.fieldbyname('sc8').AsString;
  c[9]:=Q1.fieldbyname('sc9').AsString;
  c[10]:=Q1.fieldbyname('sc10').AsString;
  suma:=Q1.fieldbyname('stotal').AsFloat;

  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;

  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "Total Ingresos Brutos                             ",'
    +' "'+c[1]+'",'
    +' "'+c[2]+'",'
    +' "'+c[3]+'",'
    +' "'+c[4]+'",'
    +' "'+c[5]+'",'
    +' "'+c[6]+'",'
    +' "'+c[7]+'",'
    +' "'+c[8]+'",'
    +' "'+c[9]+'",'
    +' "'+c[10]+'",'
    +' "'+FloatToStr(suma)+'"'
    +' )';
  PQuery(Q1,sql,'e','Insertar encabezado');
  //------------------------------

  //Insertar líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  InsertarEspacios(i);
  InsertarLineas(i);
  //---------------


  //Insertar encabezado para descuentos
  //----------------------------------------
  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;

  for i:=1 to nCentroIngreso do
    c[i]:='CI '+IntToStr(i);

  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "D E S C U E N T O S                               ",'
    +' "'+c[1]+'",'
    +' "'+c[2]+'",'
    +' "'+c[3]+'",'
    +' "'+c[4]+'",'
    +' "'+c[5]+'",'
    +' "'+c[6]+'",'
    +' "'+c[7]+'",'
    +' "'+c[8]+'",'
    +' "'+c[9]+'",'
    +' "'+c[10]+'",'
    +' "TOTAL"'
    +' )';
  PQuery(Q1,sql,'e','Insertar encabezado descuentos');
  //----------------------------------------

  //Insertar líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  //---------------

  //Todo el detalle de los descuentos
  //---------------------------------
  sql:='select max(id) maximo from rptcd';
  PQuery(Q2,sql,'o','Consulta Máximo ID');
  maxi:=Q2.FieldByName('maximo').AsInteger+1;  //guardamos posición desde los que debe sumar los totales de descuentos

  sql:='select distinct(id_tipopago), tipo_pago from fpago_mesahist where fecha="'+fecha+'" '
    +' and id_tipopago >= 6000 and id_tipopago <= 6999 order by id_tipopago';
  PQuery(Q1,sql,'o','Consulta tipos de pago');
  while not Q1.Eof do
  begin
    suma:=0;
    for i:=1 to nCentroIngreso do
    begin
      sql:='select sum(monto) smonto from fpago_mesahist where fecha="'+fecha+'" '
        +' and id_tipopago="'+Q1.FieldByName('id_tipopago').AsString+'"'
        +' and id_centroingreso="'+intToStr(i)+'"';
      PQuery(Q2,sql,'o','Suma por centro ingreso');
      if Q2.FieldByName('smonto').AsString='' then
        c[i]:='0'
      else
        c[i]:=Q2.fieldbyname('smonto').asstring;
      suma:=suma+StrToFloat(c[i]);
    end;
    sql:='select max(id) maximo from rptcd';
    PQuery(Q2,sql,'o','Consulta Máximo ID');
    n:=Q2.FieldByName('maximo').AsInteger+1;
    sql:='insert into rptcd ('
      +' id,'
      +' descripcion,'
      +' c1,'
      +' c2,'
      +' c3,'
      +' c4,'
      +' c5,'
      +' c6,'
      +' c7,'
      +' c8,'
      +' c9,'
      +' c10,'
      +' total'
      +' )'
      +' values('
      +' "'+IntToStr(n)+'",'
      +' "'+Q1.FieldByName('tipo_pago').AsString+'",'
      +' "'+c[1]+'",'
      +' "'+c[2]+'",'
      +' "'+c[3]+'",'
      +' "'+c[4]+'",'
      +' "'+c[5]+'",'
      +' "'+c[6]+'",'
      +' "'+c[7]+'",'
      +' "'+c[8]+'",'
      +' "'+c[9]+'",'
      +' "'+c[10]+'",'
      +' "'+FloAtToStr(suma)+'"'
      +' )';
    PQuery(Q2,sql,'e','Insertar encabezado');
    Q1.Next;
  end;
  //---------------------------------

  //Insertar líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  InsertarEspacios(i);
  //---------------

  //Propinas retenidas encabezado
  //-----------------------------
  sql:='select max(id) maximo from rptcd';
  PQuery(Q1,sql,'o','Consulta Máximo ID');
  n:=Q1.FieldByName('maximo').AsInteger+1;

  for i:=1 to nCentroIngreso do
    c[i]:='CI '+IntToStr(i);

  sql:='insert into rptcd ('
    +' id,'
    +' descripcion,'
    +' c1,'
    +' c2,'
    +' c3,'
    +' c4,'
    +' c5,'
    +' c6,'
    +' c7,'
    +' c8,'
    +' c9,'
    +' c10,'
    +' total'
    +' )'
    +' values('
    +' "'+IntToStr(n)+'",'
    +' "D E T A L L E  P R O P I N A S                    ",'
    +' "'+c[1]+'",'
    +' "'+c[2]+'",'
    +' "'+c[3]+'",'
    +' "'+c[4]+'",'
    +' "'+c[5]+'",'
    +' "'+c[6]+'",'
    +' "'+c[7]+'",'
    +' "'+c[8]+'",'
    +' "'+c[9]+'",'
    +' "'+c[10]+'",'
    +' "TOTAL"'
    +' )';
  PQuery(Q1,sql,'e','Insertar encabezado propinas');
  //-----------------------------

  //Insertar líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  //---------------

  //Todo el detalle de propinas retenidas
  //-------------------------------------
  for i:=1 to nCentroIngreso do
    c[i]:='0';

  //Propinas
  //------------------
  sql:='select id_propina from tipo_pago where tributa_doble=1';
  PQuery(Q1,sql,'o','Consulta id_propina');
  suma:=0;
  while not Q1.Eof do
  begin
    for i:=1 to nCentroIngreso do
    begin
      sql:='select monto smonto, tipo_pago from fpago_mesahist '
        +' where id_tipopago="'+Q1.FieldByName('id_propina').AsString+'"'
        +' and id_centroingreso="'+IntToStr(i)+'"'
        +' and fecha="'+fecha+'"';
      PQuery(Q2,sql,'o','propinas');
      if Q2.FieldByName('smonto').AsString='' then
        c[i]:='0'
      else
        c[i]:=Q2.fieldbyname('smonto').asstring;

      suma:=suma+Q2.FieldByName('smonto').AsFloat;
      while not Q2.Eof do
      begin
        sql:='select max(id) maximo from rptcd';
        PQuery(Q3,sql,'o','Consulta Máximo ID');
        n:=Q3.FieldByName('maximo').AsInteger+1;

        //for j:=1 to 10 do
        //  c[j]:=FloatToStr(StrToFloat(c[j])*-1); //multiplica por -1

        sql:='insert into rptcd ('
        +' id,'
        +' descripcion,'
        +' c1,'
        +' c2,'
        +' c3,'
        +' c4,'
        +' c5,'
        +' c6,'
        +' c7,'
        +' c8,'
        +' c9,'
        +' c10,'
        +' total'
        +' )'
        +' values('
        +' "'+IntToStr(n)+'",'
        +' "'+Q2.FieldByName('tipo_pago').AsString+'",'
        +' "'+c[1]+'",'
        +' "'+c[2]+'",'
        +' "'+c[3]+'",'
        +' "'+c[4]+'",'
        +' "'+c[5]+'",'
        +' "'+c[6]+'",'
        +' "'+c[7]+'",'
        +' "'+c[8]+'",'
        +' "'+c[9]+'",'
        +' "'+c[10]+'",'
        +' "'+FloAtToStr(suma)+'"'
        +' )';
        PQuery(Q3,sql,'e','Insertar propinas retenidas');
        Q2.Next;
      end;
    end;
    Q1.Next;
  end;

  //-------------------------------------

  //Insertar líneas
  //---------------
  i:=1;
  InsertarLineas(i);
  InsertarEspacios(i);
  //---------------

  Application.CreateForm(TFrmRptCuadratura,FrmRptCuadratura);
  frmRptCuadratura.QuickRep1.Preview;
  frmRptCuadratura.Destroy;
end;
//*************************************************************************************//
end.
