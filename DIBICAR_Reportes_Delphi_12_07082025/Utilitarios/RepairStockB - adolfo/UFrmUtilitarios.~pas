unit UFrmUtilitarios;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBTables, Db, StdCtrls, ComCtrls, Buttons;

type
  TFrmUtilitarios = class(TForm)
    RepairStock: TButton;
    QStock: TQuery;
    Tart: TTable;
    FamiliaVenta: TButton;
    VHist: TTable;
    venta: TQuery;
    pbar: TProgressBar;
    CIngBodega: TButton;
    VentaHist: TButton;
    Qsource: TQuery;
    Qtarget: TQuery;
    Query1: TQuery;
    Button2: TButton;
    BitBtn1: TBitBtn;
    Button3: TButton;
    Button4: TButton;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    check: TCheckBox;
    CUnidad: TButton;
    DetMovArt_Mov: TButton;
    SBodega: TButton;
    eid_mov: TEdit;
    SBodegaart: TButton;
    Detmovart_art: TButton;
    art: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    fid_mov: TEdit;
    GroupBox1: TGroupBox;
    Button12: TButton;
    id_familia: TEdit;
    Label3: TLabel;
    Button13: TButton;
    idp: TEdit;
    Label4: TLabel;
    procedure RepairStockClick(Sender: TObject);
    procedure FamiliaVentaClick(Sender: TObject);
    procedure CIngBodegaClick(Sender: TObject);
    procedure VentaHistClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure checkClick(Sender: TObject);
    procedure CUnidadClick(Sender: TObject);

    procedure DetMovArt_MovClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure SBodegaClick(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure SBodegaartClick(Sender: TObject);
    procedure Detmovart_artClick(Sender: TObject);
    procedure Button11Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button10Click(Sender: TObject);
    procedure Button12Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;
type cuenta=record
  id_mesa,consumo,descuento,fpago,pedido:real;
end;
var
  FrmUtilitarios: TFrmUtilitarios;
  Ctas:array[1..10000] of cuenta;
Function FnCostoPromArtInv(id_articulo,id_mov:integer):real;
Function FnCostoActualArtparcial(id_articulo,id_mov:integer):real;
function N2BD(number:real):string;
Function PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
Procedure Stock_bodegaArt(id_articulo:integer);
Procedure DetmovartArt(id_articulo,id_movi,id_movf:integer);
Procedure DetmovartArtStock(id_articulo,id_movi,id_movf:integer);
Procedure DetmovartenStock(id_articulo,id_movi,id_movf:integer);

const
  BDPARADOX=1;
  BDMYSQL=2;
  CPM=1;
  CPP=2;
  CLIFO=3;
  TMA_CIERRE=0;
  TMA_FACTURA=1;
  TMA_GUIA=9;
  TMA_PRODUCCION=21;
  TMA_REBAJE=4;
  TRANSFERENCIA=2;
  //GENERALES
  NOTA_CREDITO=0;
  NOTA_DEBITO=1;
  NOTA_AJUSTE=8;
  //SUBCLASIFICACIONES
  NOTA_CREDITO_CANT=5;
  NOTA_CREDITO_PREC=6;
  NOTA_DEBITO_CANT=11;
  NOTA_DEBITO_PREC=7;
  NOTA_AJUSTE_CANT=8;
  NOTA_AJUSTE_PREC=12;

implementation

uses DmBD;

{$R *.DFM}

procedure TFrmUtilitarios.RepairStockClick(Sender: TObject);
var i:integer;
begin
 i:=1;
 TArt.open;
 pbar.max:= Tart.recordcount;
 with TArt do
   while not eof do begin
      qstock.sql.clear;
      qstock.SQL.add('select id_articulo from Stock_bodega where id_articulo='
         +fieldbyname('id_articulo').asString);
      qstock.open;
      if qstock.eof then begin
        qstock.sql.clear;

        qstock.SQL.add('Insert into Stock_bodega (id_bodega,id_articulo,cantidad,nombre,secuencia)'
        +' values ('
        +  fieldbyname('id_bodega').asString+','
        +  fieldbyname('id_articulo').asString+','
        +  fieldbyname('sinicial').asString+','
        +  '"'+fieldbyname('Nombre').asString+'",'+IntToStr(i)+')'
        );
        //showmessage(qstock.sql.strings[0]);
        qstock.ExecSQL;
      end;
      Pbar.stepit;
      next;
      i:=i+1;
   end;
 Showmessage('proceso terminado');

 end;

procedure TFrmUtilitarios.FamiliaVentaClick(Sender: TObject);
var max:integer;
begin
   qsource.sql.clear;
   qsource.sql.add('select id_mesa, o.id_centroIngreso from mesahist m, operador o where  o.id_operador=m.creador');
   qsource.open;
   while not qsource.eof do begin
      qstock.sql.clear;
      pbar.stepit;
      qstock.SQL.add('update Fpago_mesaHist set id_centroIngreso='
      + qsource.fieldbyname('id_centroIngreso').asString
      +' where id_mesa='+qsource.fieldbyname('id_mesa').asString
      );
 //     showmessage(qstock.sql.text);
      qstock.execsql;
      qsource.NEXT;
   end;
   qstock.close;
   qsource.close;
   showmessage('ok');
end;

procedure TFrmUtilitarios.CIngBodegaClick(Sender: TObject);
var i:integer;
begin
 i:=1;
 with TArt do begin
  first;
   while not eof do begin
      qstock.sql.clear;
      qstock.SQL.add('Insert into CIngreso_Bodega (id_bodega,id_articulo,id_centroIngreso)'
       +' values ('
        +  fieldbyname('id_bodega').asString+','
        +  fieldbyname('id_articulo').asString+',1)'
        );
       try
       qstock.ExecSQL;
       except
       end;
{      qstock.sql.clear;
      qstock.SQL.add('Insert into CIngreso_Bodega (id_centroIngreso,id_bodega,id_articulo)'
       +' values ('
        +  '2,1,'
        +  fieldbyname('id_articulo').asString+')'
        );
       try
       qstock.ExecSQL;
       except
       end;
      qstock.sql.clear;
      qstock.SQL.add('Insert into CIngreso_Bodega (id_centroIngreso,id_bodega,id_articulo)'
       +' values ('
        +  '3,4,'
        +  fieldbyname('id_articulo').asString+')'
        );
       try
       qstock.ExecSQL;
       except
       end;
      qstock.sql.clear;
      qstock.SQL.add('Insert into CIngreso_Bodega (id_centroIngreso,id_bodega,id_articulo)'
       +' values ('
        +  '4,2,'
        +  fieldbyname('id_articulo').asString+')'
        );
       try
       qstock.ExecSQL;
       except
       end;
      qstock.sql.clear;
      qstock.SQL.add('Insert into CIngreso_Bodega (id_centroIngreso,id_bodega,id_articulo)'
       +' values ('
        +  '5,3,'
        +  fieldbyname('id_articulo').asString+')'
        );
       try
       qstock.ExecSQL;
       except
       end;
      qstock.sql.clear;
      qstock.SQL.add('Insert into CIngreso_Bodega (id_centroIngreso,id_bodega,id_articulo)'
       +' values ('
        +  '6,11,'
        +  fieldbyname('id_articulo').asString+')'
        );
       try
       qstock.ExecSQL;
       except
       end;

      qstock.sql.clear;
      qstock.SQL.add('Insert into CIngreso_Bodega (id_centroIngreso,id_bodega,id_articulo)'
       +' values ('
        +  '8,9,'
        +  fieldbyname('id_articulo').asString+')'
        );
       try
       qstock.ExecSQL;
       except
       end;
      qstock.sql.clear;
      qstock.SQL.add('Insert into CIngreso_Bodega (id_centroIngreso,id_bodega,id_articulo)'
       +' values ('
        +  '9,8,'
        +  fieldbyname('id_articulo').asString+')'
        );
       try
       qstock.ExecSQL;
       except
       end;
      qstock.sql.clear;
      qstock.SQL.add('Insert into CIngreso_Bodega (id_centroIngreso,id_bodega,id_articulo)'
       +' values ('
        +  '10,6,'
        +  fieldbyname('id_articulo').asString+')'
        );
       try
       qstock.ExecSQL;
       except
       end;
      qstock.sql.clear;
      qstock.SQL.add('Insert into CIngreso_Bodega (id_centroIngreso,id_bodega,id_articulo)'
       +' values ('
        +  '11,5,'
        +  fieldbyname('id_articulo').asString+')'
        );
       try
       qstock.ExecSQL;
       except
       end;
      qstock.sql.clear;
      qstock.SQL.add('Insert into CIngreso_Bodega (id_centroIngreso,id_bodega,id_articulo)'
       +' values ('
        +  '12,7,'
        +  fieldbyname('id_articulo').asString+')'
        );
       try
       qstock.ExecSQL;
       except
       end;
      qstock.sql.clear;
      qstock.SQL.add('Insert into CIngreso_Bodega (id_centroIngreso,id_bodega,id_articulo)'
       +' values ('
        +  '13,10,'
        +  fieldbyname('id_articulo').asString+')'
        );
       try
       qstock.ExecSQL;
       except
       end;
      }
      next;
      i:=i+1;

   end;
// Showmessage('Chequeo de integridad Centro Ingreso Bodega Terminado');
// Showmessage('Proceso Terminado');

 end;

end;

procedure TFrmUtilitarios.VentaHistClick(Sender: TObject);
begin

  ShortDateFormat:='MM/DD/YYYY';
   with Qsource do begin
   while not eof do begin
   Qtarget.sql.clear;
   Qtarget.sql.add('insert into VentaHist (id_mesa,Id_operador,id_producto,PrecioUnit,'
    +' cantidad,Hora, fecha,Desc_prod,id_periodo,id_familia) values ('
    + fieldbyname('id_mesa').asString+','
    + fieldbyname('id_operador').asString+','
    + fieldbyname('id_producto').asString+','
    + fieldbyname('PrecioUnit').asString+','
    + fieldbyname('cantidad').asString+',"'
    + fieldbyname('Hora').asString+'","'
    + fieldbyname('fecha').asString+'","'
    + fieldbyname('Desc_prod').asString+'",'
    + fieldbyname('id_periodo').asString+','
    + fieldbyname('id_familia').asString+')'
    );
   Qtarget.execsql;
   next;
   end;
   end;
   with Qsource do begin
   sql.clear;
   sql.add('select * from Fpago_MesaHist where fecha="06/15/2000"');
   open;
   while not eof do begin
   Qtarget.sql.clear;
   Qtarget.sql.add('insert into Fpago_mesaHist (id_mesa,tipo_pago,Monto,fecha,id_tipoPago)'
    +' values ('
    + fieldbyname('id_mesa').asString+',"'
    + fieldbyname('Tipo_pago').asString+'",'
    + fieldbyname('Monto').asString+',"'
    + fieldbyname('Fecha').asString+'",'
    + fieldbyname('id_tipoPago').asString+')'
    );
   Qtarget.execsql;
   next;
   end;
   end;
   with Qsource do begin
   sql.clear;
   sql.add('select * from MesaHist where fecha="06/15/2000"');
   open;
   while not eof do begin
   Qtarget.sql.clear;
   {showmessage('insert into mesaHist (id_mesa,Creador,abierta,Cerrada,'
    +' numero,invitados,Consumo,Propina,Fecha) values ('
    + fieldbyname('id_mesa').asString+','
    + fieldbyname('Creador').asString+',"'
    + fieldbyname('abierta').asString+'","'
    + fieldbyname('Cerrada').asString+'",'
    + fieldbyname('numero').asString+','
    + fieldbyname('Consumo').asString+','
    + fieldbyname('Propina').asString+',"'
    + fieldbyname('fecha').asString+'")'
    );}
   Qtarget.sql.add('insert into mesaHist (id_mesa,Creador,abierta,Cerrada,'
    +' numero,invitados,Consumo,Propina,Fecha) values ('
    + fieldbyname('id_mesa').asString+','
    + fieldbyname('Creador').asString+',"'
    + fieldbyname('abierta').asString+'","'
    + fieldbyname('Cerrada').asString+'",'
    + fieldbyname('numero').asString+','
    + fieldbyname('invitados').asString+','
    + fieldbyname('Consumo').asString+','
    + fieldbyname('Propina').asString+',"'
    + fieldbyname('fecha').asString+'")'
    );
   Qtarget.execsql;
   next;
   end;
   end;
   showmessage('Proceso terminado');

end;

procedure TFrmUtilitarios.Button2Click(Sender: TObject);

begin
   qsource.sql.clear;
   qsource.sql.add('select s_final,cod_art from rptcierretmp where cod_bod=1 order by cod_art');
   qsource.open;
   while not qsource.eof do begin
      qstock.sql.clear;
      qstock.SQL.add('update articulo set sinicial='
      + qsource.fieldbyname('s_final').asString
      +' where id_articulo='+qsource.fieldbyname('cod_art').asString
      );
      //showmessage(qstock.sql.text);
      qstock.execsql;
      qsource.NEXT;
   end;
   qstock.close;
   qsource.close;
   showmessage('ok');
end;

procedure TFrmUtilitarios.BitBtn1Click(Sender: TObject);
begin
Application.Terminate;
end;

procedure TFrmUtilitarios.Button4Click(Sender: TObject);
var max,i:integer;
    s,smesa,sfpago,spedido,sprop,p:string;
    consumo, Descto, Pedido,fpago:real;
begin
   shortdateformat:='mm/dd/yyyy';
   dateseparator:='/';
   shortdateformat:='yyyy-mm-dd';
   dateseparator:='-';

   qsource.sql.clear;
   smesa:='delete from rptrepairStock ';
   qsource.sql.add(smesa);
   try
   qsource.ExecSQL;
   except
   end;
   qsource.sql.clear;
   smesa:='create table rptrepairStock ('
      +' id_mesa integer,'
      +' consumo numeric,'
      +' descto numeric,'
      +' fpago numeric,'
      +' pedido numeric,'
      +' prop numeric,'
      +' dif1 numeric,'
      +' dif2 numeric'
      +')';
   qsource.sql.add(smesa);
   try
   qsource.ExecSQL;
   except
   end;

   consumo:=0;
   descto:=0;
   pedido:=0;
   fpago:=0;
   if not (check.Checked) then begin
     smesa:='select * from mesa where consumo>0 order by id_mesa';
     spedido:='select id_mesa,sum(preciounit*cantidad) as pedido from pedido '
      +' group by id_mesa order by id_mesa';
      sfpago:='select id_mesa,sum(monto) as monto from fpago_mesa'
      +' where monto>0 and id_tipoPago<7000 group by id_mesa order by id_mesa';
      sprop:='select id_mesa,sum(monto) as monto from fpago_mesa'
      +' where monto>0 and id_tipoPago>=7000 and id_tipoPago<8000 group by id_mesa order by id_mesa';

   end
   else begin
    smesa:='select * from mesahist where fecha>="'
    +DateToStr(desde.date) +'" and fecha<="'
    +DateToStr(hasta.date)+'" and consumo>=0 order by id_mesa';
    spedido:='select id_mesa,sum(preciounit*cantidad) as pedido from ventahist where fecha>="'
    +DateToStr(desde.date) +'" and fecha<="'
    +DateToStr(hasta.date)+'"'
    +' group by id_mesa order by id_mesa';
    sfpago:='select id_mesa,sum(monto) as monto from fpago_mesahist where fecha>="'
    +DateToStr(desde.date) +'" and fecha<="'
    +DateToStr(hasta.date)+'" and monto>0 and id_tipoPago<7000 '
    +' group by id_mesa order by id_mesa';
    sprop:='select id_mesa,sum(monto) as monto from fpago_mesahist where fecha>="'
    +DateToStr(desde.date) +'" and fecha<="'
    +DateToStr(hasta.date)+'" and monto>0 and id_tipoPago>=7000 and id_tipoPago<8000 '
    +' group by id_mesa order by id_mesa';

   end;
   qsource.sql.clear;
   qsource.sql.add(smesa);
   qsource.open;
//   showmessage(qsource.sql.text);
   i:=1;
   while not qsource.eof do begin
      pbar.stepit;
      ctas[i].id_mesa:=qsource.fieldbyname('id_mesa').asInteger;
      ctas[i].consumo:=qsource.fieldbyname('consumo').asInteger;
      ctas[i].descuento:=qsource.fieldbyname('descuento').asInteger;
      if ((ctas[i].consumo=0) and (ctas[i].descuento<>0)) then begin
         showmessage('ERROR EN VENTA MESA CONSUMO+DESCTO<>FPAGO:'+ FloatToSTr(ctas[i].id_mesa));
         exit;
      end;
      qstock.sql.clear;
      qstock.sql.add('insert into rptrepairstock (id_mesa,consumo,descto,fpago,pedido,prop,dif1,dif2) values ('
      +qsource.fieldbyname('id_mesa').asString+','
      +qsource.fieldbyname('consumo').asString+','
      +qsource.fieldbyname('descuento').asString+','
      +'0,0,0,0,0'
      +')'
      );
   //   showmessage(qstock.sql.text);
      qstock.execsql;
      consumo:=consumo+ctas[i].consumo;
      descto:=descto+  ctas[i].descuento;
      inc(i);
      qsource.NEXT;
   end;
   qsource.sql.clear;
   qsource.sql.add(spedido);
   qsource.open;
   //showmessage(qsource.sql.text);
   i:=1;
   while (not qsource.eof) and (qsource.fieldbyname('id_mesa').asstring<>'') do begin
      p:=qsource.fieldbyname('pedido').asstring;
      if p='' then p:='0 ';
      s:='update rptrepairstock set pedido='
       +  p
       +' where id_mesa='+qsource.fieldbyname('id_mesa').asstring
       ;
      // showmessage(sfpago);
      qstock.SQL.clear;
      qstock.SQL.add(s);
      qstock.ExecSQL;

      qsource.NEXT;
   end;

   qsource.sql.clear;
   qsource.sql.add(sfpago);
   qsource.open;
   i:=1;
   while not qsource.eof do begin
      pbar.stepit;
      p:=qsource.fieldbyname('monto').asstring;
      if p='' then p:='0 ';
      s:='update rptrepairstock set fpago='
       +  p
       +' where id_mesa='+qsource.fieldbyname('id_mesa').asstring
       ;
      // showmessage(sfpago);
      qstock.SQL.clear;
      qstock.SQL.add(s);
      qstock.ExecSQL;

      qsource.NEXT;
   end;
   qsource.sql.clear;
   qsource.sql.add(sprop);
   qsource.open;
   i:=1;
   while (not qsource.eof) and (qsource.fieldbyname('id_mesa').asstring<>'') do begin
      pbar.stepit;
      p:=qsource.fieldbyname('monto').asstring;
      if p='' then p:='0 ';
      s:='update rptrepairstock set prop='
       + p
       +' where id_mesa='+qsource.fieldbyname('id_mesa').asstring
       ;
      // showmessage(sfpago);
      qstock.SQL.clear;
      qstock.SQL.add(s);
      qstock.ExecSQL;

      qsource.NEXT;
   end;


  s:='update rptrepairstock set DIF1=fpago-(consumo+descto)-prop,'
    +' dif2=consumo-pedido';
  qstock.SQL.clear;
  qstock.SQL.add(s);
  qstock.ExecSQL;

  s:='select * from rptrepairstock where dif1<>0 or dif2<>0';
  qstock.SQL.clear;
  qstock.SQL.add(s);
  qstock.open;
  while not qstock.eof do begin
   showmessage('ID_MESA: '+qstock.fieldbyname('id_mesa').asString
        +' DIF1: '+qstock.fieldbyname('DIF1').asString
        +' DIF2: '+qstock.fieldbyname('DIF2').asString);
   qstock.next;
  end;


end;

procedure TFrmUtilitarios.FormCreate(Sender: TObject);
begin
decimalseparator:='.';
desde.date:=date;
hasta.date:=date;
end;

procedure TFrmUtilitarios.checkClick(Sender: TObject);
begin
desde.enabled:=check.Checked;
hasta.enabled:=check.Checked;
end;

procedure TFrmUtilitarios.CUnidadClick(Sender: TObject);
var i:integer;
begin
 i:=1;
 with TArt do begin
   TArt.open;
   first;
   while not eof do begin
      qstock.sql.clear;
      qstock.SQL.add('select * from conversion_unid where id_articulo='
      +fieldbyname('id_articulo').asString);
      qStock.open;
      if (qStock.eof) then begin
       qsource.sql.clear;
      qstock.SQL.add('Insert into Conversion_unid (id_articulo,id_unid_compra,id_unid_inventario,'
       +'  invxcompra,recetaxinv)'
       +' values ('
        +  fieldbyname('id_articulo').asString+','
        +'1,1,1,1000)'
        );
       //showmessage(qstock.sql.strings[0]);
       try
       qstock.ExecSQL;
       except
       end;
      end;
      next;
   end;
// Showmessage('Chequeo de consistencia Conversión Unidad terminado');
 end;
end;

procedure TFrmUtilitarios.DetMovArt_MovClick(Sender: TObject);
var id_mov,id_articulo,id_bodega:integer;
        costoUnitant,CPP,saldo,stockant,debe,haber,costo:real;
        s,sf_idmov:string;
begin
   if (fId_mov.text<>'') then
      sf_idmov:=' and id_mov<='+fId_mov.text
   else fId_mov.text:='0';
   qtarget.sql.clear;
   qtarget.sql.add('select distinct id_articulo from detmovart where '
   +' enstock<>0 and id_mov>='
   +eid_mov.text
   +sf_idmov);
   qtarget.open;
   pbar.max:=qtarget.recordcount;
   while not qtarget.eof do begin
     pbar.stepit;
     DetMovArtARTStock(qtarget.fieldbyname('id_articulo').asInteger,StrToInt(eid_mov.text),StrToInt(fid_mov.text));
     DetMovArtenStock(qtarget.fieldbyname('id_articulo').asInteger,StrToInt(eid_mov.text),StrToInt(fid_mov.text));
      s:='SELECT COSTOUNIT FROM DETMOVART WHERE ID_ARTICULO=+'
       +qtarget.fieldbyname('id_articulo').asString+' ORDER BY ID_DETMOVART DESC LIMIT 1';
      PQuery(qstock,s,'o','Factura Mov');
      costo:=qstock.fieldbyname('costounit').asfloat;
      s:='Update rptstockper set costo='+FloatToStr(costo)
      +' where id_articulo='+qtarget.fieldbyname('id_articulo').asString
      +' and id_periodo='+ idp.text;
      PQuery(qstock,s,'e','Factura Mov');
     qtarget.next;
   end;



   showmessage('Detalle de movimiento corregido');

end;
Function FnCostoPromArtInv(id_articulo,id_mov:integer):real;
var InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;
begin
      squery:='select cant,precioUnit,id_articulo from  detmovart d, articulo a, conversion_unid c where enstock>0'
      +' and d.id_articulo=a.id_articulo and a.id_articulo=c.id_articulo '
      +' and a.id_articulo='+IntToStr(id_Articulo) +' and id_mov<='+intTostr(id_mov)+' order by id_articulo ';
      //PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
      FrmUtilitarios.query1.sql.clear;
      FrmUtilitarios.query1.sql.add(squery);
      FrmUtilitarios.query1.open;

   //   showmessage(squery);
      scant:=0;
      spq:=0;
      while not FrmUtilitarios.query1.eof do begin
       scant:=scant+FrmUtilitarios.query1.fieldbyname('cant').asFloat;
       spq:=spq+FrmUtilitarios.query1.fieldbyname('cant').asFloat*FrmUtilitarios.query1.fieldbyname('precioUnit').asFloat;
       FrmUtilitarios.query1.next;
      end;
      if (scant>0) then
      FnCostoPromArtInv:=spq/scant
      else
       FnCostoPromArtInv:=0;


end;
function N2BD(number:real):string;
begin
  n2bd:=Format('%10.3f',[number]);
end;

procedure TFrmUtilitarios.Button1Click(Sender: TObject);
var id_mov,id_articulo:integer;
        costoUnitant,CPP,saldo,stockant,debe,haber:real;
        s:string;
begin
  decimalseparator:='.';
   qsource.sql.clear;
  { qsource.sql.add('select distinct id_articulo from detmovart where id_articulo>2200 and '
   +' id_bodorigen=0 and '
  +' id_articulo not in (select id_articulo from detmovart where id_bodorigen=0 and id_mov>652)'
   );}
   qsource.sql.add('select distinct id_articulo from detmovart where id_articulo>2465 and '
   +' id_bodorigen=0 and '
   +' id_articulo not in (select id_articulo from detmovart where id_bodorigen=0 and id_mov>652)'
   );
   qsource.open;
   pbar.max:=qsource.recordcount;
   {while not qsource.eof do begin
      pbar.stepit;
      DetMovArtARTStock(qsource.fieldbyname('id_articulo').asinteger,652,0);
      qsource.NEXT;
   end;  }
   qsource.First;
   while not qsource.eof do begin
      pbar.stepit;
      Stock_bodegaArt(qsource.fieldbyname('id_articulo').asinteger);
      qsource.NEXT;
   end;

      showmessage('OK');

end;

procedure TFrmUtilitarios.SBodegaClick(Sender: TObject);
var sid_art,nart,s,sf_idmov,sid_mov,ssaldo:string;
    n,id_articulo:integer;
  qsource,qstock,query1:TQuery;
begin
{   s:='select count(*) as n from articulo';
   PQuery(qstock,s,'o','Edición Artículo:seleccionando max secuencia');
   n:=qstock.fieldbyname('n').asinteger;
   pbar.max:=n;
   s:='select distinct id_articulo from detmovart where id_mov>='
   +eid_mov.text
   +sf_idmov;
   PQuery(qstock,s,'o','Edición Artículo:seleccionando max secuencia');
   while not qstock.eof do begin
      pbar.stepit;
      id_articulo:=qstock.fieldbyname('id_articulo').asinteger;
      Stock_bodegaART(ID_ARTICULO);
    qstock.next;
   end;
   showmessage('Actualización Stock Bodega Terminado');
}
    decimalseparator:='.';
    Qsource:=TQuery.create(application);
    Qstock:=TQuery.create(application);
    query1:=TQuery.create(application);
    Qsource.databasename:='BDPOS';
    query1.databasename:='BDPOS';
    qstock.databasename:='BDPOS';
   qsource.sql.clear;
   qsource.sql.add('update Stock_bodega set cantidad=0 where id_articulo='
         +IntToStr(id_articulo) );
   qsource.execsql;
  if (FrmUtilitarios.eid_mov.text<>'') then
     sid_mov:=' where id_mov>='+ FrmUtilitarios.eid_mov.text
   else sid_mov:='';
   qsource.sql.clear;
   qsource.sql.add('select MAX(id_mov) id_mov,id_articulo,id_bodega from detmovart '
  // +' where id_articulo='+IntToStr(id_articulo)
   + sid_mov
   +' group by id_articulo,id_bodega');
   qsource.open;
   //showmessage(intToStr(qsource.recordcount));
   pbar.max:=qsource.recordcount;
   while not qsource.eof do begin
      pbar.stepit;
      qstock.sql.clear;
      query1.sql.clear;
      query1.sql.add('select saldo from detmovart where id_mov='
      +qsource.fieldbyname('id_mov').asstring
      +' and id_articulo='+qsource.fieldbyname('id_articulo').asstring
      +' and id_bodega='+qsource.fieldbyname('id_bodega').asstring
      );
      query1.open;
      query1.Last;

      s:='select * from stock_bodega where id_bodega='+qsource.fieldbyname('id_bodega').asstring
       +' and id_articulo='+qsource.fieldbyname('id_articulo').asstring;
      PQuery(qstock,s,'o','PTransferArtBodega');
      if not (qstock.eof) then begin
        s:='update stock_bodega set cantidad='+ query1.fieldbyname('saldo').asString
        +' where id_articulo='+qsource.fieldbyname('id_articulo').asstring
        +' and id_bodega='+qsource.fieldbyname('id_bodega').asstring
        ;
        PQuery(qstock,s,'e','PTransferArtBodega');
    end else begin
         s:='select * from articulo where id_articulo='+   qsource.fieldbyname('id_articulo').asstring;
         PQuery(qstock,s,'o','PTransferArtBodega');
         nart:=qstock.fieldbyname('nombre').asString;
         s:='insert into Stock_bodega (id_bodega,id_articulo,nombre,cantidad)'
            +' values ('
            + qsource.fieldbyname('id_bodega').asstring+','
            + qsource.fieldbyname('id_articulo').asstring+',"'
            + nart+'",'
            + query1.fieldbyname('saldo').asString
            +')'
          ;
          PQuery(qstock,s,'e','PTransferArtBodega');

      end;
      qsource.NEXT;
   end;



end;

Procedure Stock_bodegaArt(id_articulo:integer);
var
  s,nart,fId_mov:string;
  qsource,qstock,query1:TQuery;
begin//STOCK_BODEGA
    decimalseparator:='.';
    Qsource:=TQuery.create(application);
    Qstock:=TQuery.create(application);
    query1:=TQuery.create(application);
    Qsource.databasename:='BDPOS';
    query1.databasename:='BDPOS';
    qstock.databasename:='BDPOS';
   qsource.sql.clear;
   qsource.sql.add('update Stock_bodega set cantidad=0 where id_articulo='
         +IntToStr(id_articulo) );
   qsource.execsql;

  { if (FrmUtilitarios.eid_mov.text<>'') then
     fid_mov:=' and id_mov>='+ FrmUtilitarios.eid_mov.text
   else fid_mov:='';          }
   qsource.sql.clear;
   qsource.sql.add('select MAX(id_mov) id_mov,id_articulo,id_bodega from detmovart '
   +' where id_articulo='+IntToStr(id_articulo)
   + fid_mov
   +' group by id_articulo,id_bodega');
   qsource.open;
   while not qsource.eof do begin
      qstock.sql.clear;
      query1.sql.clear;
      query1.sql.add('select saldo from detmovart where id_mov='
      +qsource.fieldbyname('id_mov').asstring
      +' and id_articulo='+qsource.fieldbyname('id_articulo').asstring
      +' and id_bodega='+qsource.fieldbyname('id_bodega').asstring
      );
      query1.open;
      query1.Last;

      s:='select * from stock_bodega where id_bodega='+qsource.fieldbyname('id_bodega').asstring
       +' and id_articulo='+qsource.fieldbyname('id_articulo').asstring;
      PQuery(qstock,s,'o','PTransferArtBodega');
      if not (qstock.eof) then begin
        s:='update stock_bodega set cantidad='+ query1.fieldbyname('saldo').asString
        +' where id_articulo='+qsource.fieldbyname('id_articulo').asstring
        +' and id_bodega='+qsource.fieldbyname('id_bodega').asstring
        ;
        PQuery(qstock,s,'e','PTransferArtBodega');
        

    end else begin
         s:='select * from articulo where id_articulo='+   qsource.fieldbyname('id_articulo').asstring;
         PQuery(qstock,s,'o','PTransferArtBodega');
         nart:=qstock.fieldbyname('nombre').asString;
         s:='insert into Stock_bodega (id_bodega,id_articulo,nombre,cantidad)'
            +' values ('
            + qsource.fieldbyname('id_bodega').asstring+','
            + qsource.fieldbyname('id_articulo').asstring+',"'
            + nart+'",'
            + query1.fieldbyname('saldo').asString
            +')'
          ;
          PQuery(qstock,s,'e','PTransferArtBodega'); 
      end;

      qsource.NEXT;
   end;

    Qsource.free;
    Qstock.free;
    query1.free;


end;

Function FnCostoActualArt(id_articulo:integer):real;
var Precio,InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;

begin
       squery:='select max(id_mov) as id_mov, id_articulo from detmovart where id_articulo='
           +IntToStr(id_Articulo) +' group by id_articulo';
       FrmUtilitarios.qsource.sql.clear;
       FrmUtilitarios.qsource.sql.add(squery);
       FrmUtilitarios.qsource.open;
      if (FrmUtilitarios.qsource.fieldbyname('id_mov').asString<>'') then begin
      squery:='select CostoUnit from detmovart where id_mov='
           +FrmUtilitarios.qsource.fieldbyname('id_mov').asstring
           +' and id_articulo='+IntToStr(id_Articulo);
       FrmUtilitarios.qsource.sql.clear;
       FrmUtilitarios.qsource.sql.add(squery);
       FrmUtilitarios.qsource.open;
       if FrmUtilitarios.qsource.fieldbyname('CostoUnit').asFloat >0 then
         FnCostoActualart:=FrmUtilitarios.qsource.fieldbyname('CostoUnit').asFloat
       else FnCostoActualart:=0;
      end
      else
        FnCostoActualart:=0;
end;
Function FnCostoActualArtparcial(id_articulo,id_mov:integer):real;
var Precio,InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;

begin
       squery:='select max(id_mov) as id_mov, id_articulo from detmovart where id_articulo='
           +IntToStr(id_Articulo) +' and id_mov<='+IntToStr(id_mov)+' group by id_articulo';
       FrmUtilitarios.qsource.sql.clear;
       FrmUtilitarios.qsource.sql.add(squery);
       FrmUtilitarios.qsource.open;
      if (FrmUtilitarios.qsource.fieldbyname('id_mov').asString<>'') then begin
      squery:='select CostoUnit from detmovart where id_mov='
           +FrmUtilitarios.qsource.fieldbyname('id_mov').asstring
           +' and id_articulo='+IntToStr(id_Articulo);
       FrmUtilitarios.qsource.sql.clear;
       FrmUtilitarios.qsource.sql.add(squery);
       FrmUtilitarios.qsource.open;
       if FrmUtilitarios.qsource.fieldbyname('CostoUnit').asFloat >0 then
         FnCostoActualartparcial:=FrmUtilitarios.qsource.fieldbyname('CostoUnit').asFloat
       else FnCostoActualartParcial:=0;
      end
      else
        FnCostoActualartParcial:=0;
end;

procedure TFrmUtilitarios.Button6Click(Sender: TObject);
var id_mov,id_articulo,id_bodega:integer;
        costoUnitant,CPP,saldo,stockant,debe,haber:real;
        s,sf_idmov:string;
sid_art,ssaldo:string;
    n:integer;
    imp1,imp2:real;
begin
   decimalseparator:='.';
   showmessage('ESTA OPERACION NO SE PUEDE DESHACER Y SÓLO DEBE SE EJECUTADA UNA VEZ. POR FAVOR HAGA UN RESPALDO DE LA BD');
   s:='Select * from articulo';
   PQuery(qstock,s,'o','Edición Artículo:seleccionando max secuencia');
   pbar.max:=qstock.recordcount;
   while not qstock.eof do begin
    pbar.stepit;
    id_articulo:=qstock.fieldbyname('id_articulo').asinteger;
    imp1:=qstock.fieldbyname('impuesto1').asFloat/100;
    imp2:=qstock.fieldbyname('impuesto2').asFloat/100;
    s:='update detmovart set costounit=costounit/(1+'+FloatToStr(imp1)+'+'
    +FloatToStr(imp2)+')*(1+'+FloatToStr(imp2)+')'
    +' ,Preciounit=costounit'
    +' where id_articulo='+IntToStr(id_articulo);
    ;
    //showmessage(s);
   PQuery(qtarget,s,'e','Edición Artículo:seleccionando max secuencia');
   qstock.next;
   end;
   showmessage('PROCESO TERMINADO');
end;

procedure TFrmUtilitarios.Button7Click(Sender: TObject);
var id_mov,id_articulo:integer;
        costoUnitant,CPP,saldo,stockant,debe,haber,invxcompra:real;
        fid_articulo,s:string;
begin
   decimalseparator:='.';
   qtarget.sql.clear;
    if (art.text<>'') then
      fid_articulo:=' where id_articulo='+art.text
    else fid_articulo:='';
   qtarget.sql.add('select * from articulo'+fid_articulo);
   qtarget.open;
   pbar.max:=qtarget.RecordCount;
   while not qtarget.eof do begin
      qstock.sql.clear;
      pbar.stepit;
      qstock.SQL.add('select * from conversion_unid where id_articulo='
         +qtarget.fieldbyname('id_articulo').asstring);
      qstock.open;
      invxcompra:=qstock.fieldbyname('invxcompra').asFloat;

      qstock.sql.clear;
      pbar.stepit;
      s:='update articulo set Precio='
      + n2bd(invxcompra*fnCostoActualart(qtarget.fieldbyname('id_articulo').asinteger)/
      (1+qtarget.fieldbyname('impuesto2').asinteger/100))
      +' where id_articulo='+qtarget.fieldbyname('id_articulo').asstring
      ;
      PQuery(qstock,s,'e','RS:');
      qtarget.NEXT;
   end;
 showmessage('ok');

end;
Function PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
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


procedure TFrmUtilitarios.Button8Click(Sender: TObject);
var id_mov,id_proveedor,id_factura:integer;
        costoUnitant,CPP,saldo,stockant,debe,haber,invxcompra:real;
        d,s,t,p,f:string;
begin
  decimalseparator:='.';
   qtarget.sql.clear;
   qtarget.sql.add('select count(*) as n from movart where fecha>="01/01/2003" and descripcion like "Factura%"');
   qtarget.open;
   pbar.max:=qtarget.fieldbyname('n').asInteger;
   qtarget.sql.clear;
   qtarget.sql.add('select * from movart where fecha>="01/01/2003" and descripcion like "Factura%"');
   qtarget.open;
   while not qtarget.eof do begin
     pbar.stepit;
      d:=qtarget.fieldbyname('descripcion').asstring;
   //   showmessage(d);
      s:=StrPos(pchar(d),pchar('Proveedor Nº '));
      p:=copy(s,13,length(s)-1);
     // showmessage(s+' - '+p);
      id_proveedor:=StrToInt(p);
      t:=StrPos(pchar(d),pchar('Factura Nº '));
      f:=copy(t,11,length(d)-length(s)-10);
     // showmessage(t+' - '+f);
      try id_factura:=StrToInt(f)
      except
        f:=copy(t,11,length(d)-length(s)-11);
         id_factura:=StrToInt(f)
      end;
      s:='select * from facturahist'
       +' where nfactura="'+IntToStr(id_factura)+'"'
       +' and id_proveedor='+IntToStr(id_proveedor);
      PQuery(qstock,s,'o','Factura Mov');
      if not (qstock.Eof) then
      s:='update facturahist set id_mov='+qtarget.fieldbyname('id_mov').asstring
       +' where nfactura="'+IntToStr(id_factura)+'"'
       +' and id_proveedor='+IntToStr(id_proveedor)
      else
      s:='update factura set id_mov='+qtarget.fieldbyname('id_mov').asstring
       +' where nfactura="'+IntToStr(id_factura)+'"'
       +' and id_proveedor='+IntToStr(id_proveedor);

      {PQuery(qstock,s,'e','Factura Mov');
      s:='update movart set borigen="'+IntToStr(id_factura)
       +'", bdestino="'+IntToStr(id_proveedor)+'"'
       +' where id_mov='+qtarget.fieldbyname('id_mov').asstring;}
      PQuery(qstock,s,'e','Factura Mov');
      qtarget.NEXT;
   end;

end;
procedure TFrmUtilitarios.SBodegaartClick(Sender: TObject);
begin
Stock_bodegaART(StrToInt(art.text));
showmessage('ok');
end;

Procedure DetmovartArt(id_articulo,id_movi,id_movf:integer);
var id_bodega,id_mov:integer;
        costoUnitant,CPP,saldo,stock,stockant,debe,haber:real;
        s,fid_mov:string;
  qsource,qstock,query1:TQuery;
begin
    decimalseparator:='.';
    Qsource:=TQuery.create(application);
    Qstock:=TQuery.create(application);
    query1:=TQuery.create(application);
    Qsource.databasename:='BDPOS';
    query1.databasename:='BDPOS';
    qstock.databasename:='BDPOS';
    if (id_movf<>0) then
      fid_mov:=' and id_mov<='+intToStr(id_movf)
    else fid_mov:='';
   qstock.close;
   qsource.close;
   qsource.sql.clear;
   qsource.sql.add('SELECT ID_ARTICULO,id_bodega,id_mov,id_detmovart,enstock,stockant,cant,debe,haber,saldo,costounit '
   +'FROM DETMOVART'
   +' where id_mov>='+intToStr(id_movi)
   + fid_mov
   +' and id_articulo='+intToStr(id_articulo)
      +' order BY ID_ARTICULO,id_bodega,id_mov,id_detmovart');
   qsource.open;
   id_articulo:=qsource.fieldbyname('id_articulo').asinteger;
   id_bodega:=qsource.fieldbyname('id_bodega').asinteger;
   saldo:=qsource.fieldbyname('saldo').asfloat;
   //stockant:=qsource.fieldbyname('stockant').asfloat;
   stockant:=0;
   debe:=qsource.fieldbyname('debe').asfloat;
   haber:=qsource.fieldbyname('haber').asfloat;
   CostoUnitant:=qsource.fieldbyname('CostoUnit').asfloat;
   id_mov:=qsource.fieldbyname('id_detmovart').asinteger;
   stock:=qsource.fieldbyname('enstock').asfloat;
   //cpp:=FnCostoActualArtParcial(qsource.fieldbyname('id_articulo').asinteger,qsource.fieldbyname('id_mov').asinteger);
   while not qsource.eof do begin
   try
   frmutilitarios.pbar.stepit;
   except
   end;
      if (qsource.fieldbyname('id_articulo').asinteger<>id_articulo) or
           (qsource.fieldbyname('id_bodega').asinteger<>id_bodega) then begin
         id_articulo:=qsource.fieldbyname('id_articulo').asinteger;
         id_bodega:=qsource.fieldbyname('id_bodega').asinteger;
         CostoUnitant:=qsource.fieldbyname('CostoUnit').asfloat;
         saldo:=qsource.fieldbyname('saldo').asfloat;
         stockant:=saldo;//qsource.fieldbyname('saldo').asfloat;
         debe:=qsource.fieldbyname('debe').asfloat;
         haber:=qsource.fieldbyname('haber').asfloat;
         id_mov:=qsource.fieldbyname('id_detmovart').asinteger;
         stock:=qsource.fieldbyname('enstock').asfloat;
      end
      else begin
      qstock.sql.clear;
      s:='update detmovart set saldo=debe-haber+'
      +n2bd(stockant)+',stockant='+n2bd(stockant)
      //+','
      //+' costoUnitant='+n2bd(CostoUnitAnt)+','
      //+ 'CostoUnit='+n2bd(cpp)
       +'where id_articulo='+qsource.fieldbyname('id_articulo').asstring
       +' and id_bodega='+qsource.fieldbyname('id_bodega').asstring
       +'and id_Detmovart='+qsource.fieldbyname('id_detmovart').asstring;
       stockant:=stockant+qsource.fieldbyname('debe').asfloat-qsource.fieldbyname('haber').asfloat;
      PQuery(qstock,s,'e','Edición Artículo:seleccionando max secuencia');
        //qstock.execsql;

      end;
      qsource.NEXT;
   end;
   qstock.close;
   qsource.close;


end;
Procedure DetmovartenStock(id_articulo,id_movi,id_movf:integer);
var id_bodega,id_boddestino,mov,id_mov,id_bodorigen,id_tipo, el_articulo:integer;
        preciounit,costoUnitant,precio,CPP,cant,saldo,invxcompra,stock,stockant,saldoant,debe,haber:real;
        s,fid_mov,vPrecioUnit,bdestino,borigen:string;
  qsource,qstock,query1, qimp:TQuery;
  imp2:real;
begin
    el_articulo:=id_articulo;

    decimalseparator:='.';
    Qsource:=TQuery.create(application);
    Qstock:=TQuery.create(application);
    query1:=TQuery.create(application);

    qimp:=TQuery.create(application);
    qimp.databasename:='BDPOS';

    Qsource.databasename:='BDPOS';
    query1.databasename:='BDPOS';
    qstock.databasename:='BDPOS';
    if (id_movf<>0) then
      fid_mov:=' and D.id_mov<='+intToStr(id_movf)
    else fid_mov:='';
   qstock.close;
   qsource.close;
   qsource.sql.clear;
   qsource.sql.add('SELECT M.tipo,D.bdestino,D.borigen,ID_ARTICULO,id_bodega,D.id_mov,id_detmovart,D.mov, '
   +' D.id_bodorigen,D.id_boddestino,D.enstock,stockant,cant,debe,haber,saldo,costounit,preciounit '
   +' FROM DETMOVART D,MOVART M'
   +' where D.id_mov=M.id_mov and D.id_mov>='+intToStr(id_movi)
   + fid_mov
   +' and id_articulo='+intToStr(id_articulo)
   +' order BY id_mov,id_bodega,id_detmovart');
   qsource.open;

   id_articulo:=qsource.fieldbyname('id_articulo').asinteger;
   id_bodega:=qsource.fieldbyname('id_bodega').asinteger;
   saldo:=qsource.fieldbyname('saldo').asfloat;
   stockant:=qsource.fieldbyname('stockant').asfloat;
   //stockant:=saldo;
   bdestino:=qsource.fieldbyname('bdestino').asstring;
   borigen:=qsource.fieldbyname('borigen').asstring;
   debe:=qsource.fieldbyname('debe').asfloat;
   haber:=qsource.fieldbyname('haber').asfloat;
   CostoUnitant:=qsource.fieldbyname('CostoUnit').asfloat;
   id_mov:=-1;
   stock:=qsource.fieldbyname('enstock').asfloat;
   //stock:=qsource.fieldbyname('saldo').asfloat;
   cpp:=CostoUnitant;
   qsource.next;
   saldoant:=0;

   s:='select impuesto2 from articulo where id_articulo='+intTostr(id_articulo);
   PQuery(qimp,s,'o','Edición Artículo');

   if not qimp.eof then
     imp2:=qimp.fieldbyname('impuesto2').asfloat/100
   else
     imp2:=0;



   while not qsource.eof do begin
      qstock.sql.clear;
      bdestino:=qsource.fieldbyname('bdestino').asstring;
      borigen:=qsource.fieldbyname('borigen').asstring;

      if borigen='PRODUCCION' then begin
        s:=' select id_receta from articulo where id_articulo='+qsource.fieldbyname('id_articulo').asstring;
        PQuery(modulobd.qvacia3,s,'o','buscando costo receta');
        if not modulobd.qvacia3.eof then begin
          s:=' select (costoporcion/porciones) as costo from receta where id_receta='+modulobd.qvacia3.fieldbyname('id_receta').asstring;
          PQuery(modulobd.qvacia3,s,'o','buscando costo receta');
          if not modulobd.qvacia3.eof then begin
            preciounit:=modulobd.qvacia3.fieldbyname('costo').asfloat;

            s:='update detmovart set preciounit='+n2bd(preciounit)
            +' where id_articulo='+qsource.fieldbyname('id_articulo').asstring
            +' and id_bodega='+qsource.fieldbyname('id_bodega').asstring
            +' and id_Detmovart='+qsource.fieldbyname('id_detmovart').asstring;

            PQuery(modulobd.qvacia3,s,'e','Edición Artículo:seleccionando max secuencia');

          end else
            preciounit:=qsource.fieldbyname('Preciounit').asfloat;
        end else
          preciounit:=qsource.fieldbyname('Preciounit').asfloat;
      end else
        preciounit:=qsource.fieldbyname('Preciounit').asfloat;

      debe:=qsource.fieldbyname('debe').asfloat;
      haber:=qsource.fieldbyname('haber').asfloat;
      mov:=qsource.fieldbyname('mov').asinteger;
      id_bodorigen:=qsource.fieldbyname('id_bodorigen').asinteger;
      id_boddestino:=qsource.fieldbyname('id_boddestino').asinteger;

      stockant:=stock;
      cant:=qsource.fieldbyname('cant').asfloat;
      id_tipo:=qsource.fieldbyname('tipo').asinteger;


      id_mov:=qsource.fieldbyname('id_mov').asinteger;
      saldo:=saldo+qsource.fieldbyname('debe').asfloat-qsource.fieldbyname('haber').asfloat;
      {if (id_bodorigen=0) or (id_boddestino=0) or (borigen='REBAJA PRODUCCION') then
        stock:=stock+qsource.fieldbyname('debe').asfloat-qsource.fieldbyname('haber').asfloat;
      if ((bdestino='CIERRE PERIODO')  or (borigen='CIERRE PERIODO'))and (id_mov=qsource.fieldbyname('id_mov').asinteger) then begin    //CIERRE PERIODO
        saldo:=qsource.fieldbyname('saldo').asfloat;
        Stock:=stock+qsource.fieldbyname('cant').asfloat;
        debe:=cant;
      end;
      if ((bdestino='CIERRE PERIODO') or (borigen='CIERRE PERIODO')) and (id_mov<>qsource.fieldbyname('id_mov').asinteger) then begin    //CIERRE PERIODO
        saldo:=qsource.fieldbyname('cant').asfloat;
        Stock:=stock+saldo;
        debe:=cant;
      end; }

      if (id_bodorigen=0) or (id_boddestino=0) or (borigen='REBAJA PRODUCCION') then begin
        stock:=stock+qsource.fieldbyname('debe').asfloat-qsource.fieldbyname('haber').asfloat;
      end
      else if ((bdestino='CIERRE PERIODO')  or (borigen='CIERRE PERIODO'))and (id_mov=qsource.fieldbyname('id_mov').asinteger) then begin    //CIERRE PERIODO
        saldo:=qsource.fieldbyname('saldo').asfloat;
        Stock:=stock+qsource.fieldbyname('cant').asfloat;
        debe:=cant;
      end else if ((bdestino='CIERRE PERIODO') or (borigen='CIERRE PERIODO')) and (id_mov<>qsource.fieldbyname('id_mov').asinteger) then begin    //CIERRE PERIODO
        saldo:=qsource.fieldbyname('cant').asfloat;
        Stock:=stock+saldo;
        debe:=cant;
      end else begin
        if id_tipo <> TRANSFERENCIA then
          Stock:=stock+qsource.fieldbyname('cant').asfloat;
      end;

      //-----
      vprecioUnit:='';
      { TODO : DetmovartenStock }
      s:='select * from conversion_unid where id_articulo='
            +InttoStr(id_articulo);
      PQuery(qstock,s,'o','Edición Artículo:seleccionando max secuencia');
      invxcompra:=qstock.fieldbyname('invxcompra').asFloat;
      if (stock<>0) then
           if (stockant<0) then
            cpp:=preciounit
           else
              case id_tipo of
              TRANSFERENCIA,21,10: begin
                             vprecioUnit:=' ,PrecioUnit= '+n2bd(cpp);
                             PrecioUnit:=cpp;
                             end;
              NOTA_CREDITO_CANT,NOTA_DEBITO_CANT: begin
                             vprecioUnit:=' ,PrecioUnit= '+n2bd(cpp);
                             PrecioUnit:=cpp;
                             //         cpp:=(stockant*cpp+(preciounit*(1+imp2))*cant)/stock;
                             end;
              NOTA_CREDITO_PREC: begin
                              cpp:=(stockant*cpp+(preciounit*(1+imp2))*cant)/stock;
                             end;
              NOTA_DEBITO_PREC: begin
                              cpp:=(stockant*cpp+(preciounit*(1+imp2))*cant)/stock;
                             end;
              NOTA_AJUSTE_CANT: begin
                              vprecioUnit:=' ,PrecioUnit= '+n2bd(cpp);
                              PrecioUnit:=cpp;
                             end;
              NOTA_AJUSTE_PREC: begin
                              cpp:=(stockant*cpp+(preciounit*(1+imp2))*cant)/stock;
                             end;
              else         begin
                              //cpp:=(stockant*cpp+preciounit*(debe-haber))/stock; //antes
                              cpp:=(stockant*cpp+(preciounit*(1+imp2))*(debe-haber))/stock;   // despues del 2006-12-19
                           end;
              end;
      s:='update detmovart set enstock='+n2bd(stock)
      + ' , CostoUnit='+n2bd(cpp)
      + vPrecioUnit
      +' where id_articulo='+qsource.fieldbyname('id_articulo').asstring
      +' and id_bodega='+qsource.fieldbyname('id_bodega').asstring
      +' and id_Detmovart='+qsource.fieldbyname('id_detmovart').asstring;


      stockant:=stockant+qsource.fieldbyname('debe').asfloat-qsource.fieldbyname('haber').asfloat;
      saldoant:=saldo;
      PQuery(qstock,s,'e','Edición Artículo:seleccionando max secuencia');
        //qstock.execsql;



      qsource.NEXT;
   end;


   s:='update articulo set Precio="'+n2BD(cpp)+'" where id_articulo='+ intTostr(el_articulo);
   PQuery(qstock,s,'e','Edición Artículo:seleccionando max secuencia');

   {s:='select impuesto2 as imp2 from articulo where id_articulo='+ InttoStr(id_articulo);
   PQuery(qstock,s,'o','Edición Artículo:seleccionando max secuencia');  }

   //---- ahora se guardará en articulo.precio solo el cpp en unidad de inventario, con el imp2 incluido
   {s:='update articulo set Precio='+n2BD(cpp*invxcompra)
        +'/(1+'+N2BD(qstock.fieldbyname('imp2').asFloat/100)+') where id_articulo='+ InttoStr(id_articulo);}



   qstock.close;
   qsource.close;
   Qsource.free;
   Qstock.free;
   query1.free;
   Stock_bodegaArt(id_articulo);

end;
Procedure DetmovartArtStock(id_articulo,id_movi,id_movf:integer);
var id_bodega,id_boddestino,mov,id_mov,id_bodorigen:integer;
        preciounit,costoUnitant,precio,CPP,saldo,stock,stockant,debe,haber:real;
        s,fid_mov,vPrecioUnit,bdestino,borigen:string;
  qsource,qstock,query1:TQuery;
begin

    decimalseparator:='.';
    Qsource:=TQuery.create(application);
    Qstock:=TQuery.create(application);
    query1:=TQuery.create(application);
    Qsource.databasename:='BDPOS';
    query1.databasename:='BDPOS';
    qstock.databasename:='BDPOS';
    if (id_movf<>0) then
      fid_mov:=' and id_mov<='+intToStr(id_movf)
    else fid_mov:='';
   qstock.close;
   qsource.close;
   qsource.sql.clear;
   qsource.sql.add('SELECT bdestino,borigen,ID_ARTICULO,id_bodega,'
   +' id_mov,id_detmovart,mov,id_bodorigen,id_boddestino,enstock,stockant,cant,debe,haber,saldo,costounit,preciounit '
   +' FROM DETMOVART'
   +' where id_mov>='+intToStr(id_movi)
   + fid_mov
   +' and id_articulo='+intToStr(id_articulo)
      +' order BY id_bodega,id_mov,id_detmovart');
   qsource.open;
   //showmessage(qsource.sql.text);
   id_articulo:=qsource.fieldbyname('id_articulo').asinteger;
   id_bodega:=qsource.fieldbyname('id_bodega').asinteger;
   saldo:=qsource.fieldbyname('saldo').asfloat;
   stockant:=qsource.fieldbyname('stockant').asfloat;
   //stockant:=saldo;
   bdestino:=qsource.fieldbyname('bdestino').asstring;
   borigen:=qsource.fieldbyname('borigen').asstring;
   debe:=qsource.fieldbyname('debe').asfloat;
   haber:=qsource.fieldbyname('haber').asfloat;
   CostoUnitant:=qsource.fieldbyname('CostoUnit').asfloat;
   id_mov:=-1;

   stock:=qsource.fieldbyname('enstock').asfloat;
   stockant:=stock;

   cpp:=CostoUnitant;
   qsource.next;
   while not qsource.eof do begin

      qstock.sql.clear;
      bdestino:=qsource.fieldbyname('bdestino').asstring;
      borigen:=qsource.fieldbyname('borigen').asstring;
      debe:=qsource.fieldbyname('debe').asfloat;
      haber:=qsource.fieldbyname('haber').asfloat;
      mov:=qsource.fieldbyname('mov').asinteger;
      id_bodorigen:=qsource.fieldbyname('id_bodorigen').asinteger;
      id_boddestino:=qsource.fieldbyname('id_boddestino').asinteger;
      preciounit:=qsource.fieldbyname('Preciounit').asfloat;
      stockant:=stock;

      if(id_bodega<>qsource.fieldbyname('id_bodega').asinteger) then
        saldo:=qsource.fieldbyname('cant').asfloat
      else
        saldo:=saldo+qsource.fieldbyname('debe').asfloat-qsource.fieldbyname('haber').asfloat;

      id_bodega:=qsource.fieldbyname('id_bodega').asinteger;
      id_mov:=qsource.fieldbyname('id_mov').asinteger;

      if (id_bodorigen=0) or (id_boddestino=0)then
        stock:=stock+qsource.fieldbyname('debe').asfloat-qsource.fieldbyname('haber').asfloat;
      if ((bdestino='CIERRE PERIODO')  or (borigen='CIERRE PERIODO'))and (id_mov=qsource.fieldbyname('id_mov').asinteger) then begin    //CIERRE PERIODO
        saldo:=qsource.fieldbyname('cant').asfloat;
        Stock:=stock+qsource.fieldbyname('cant').asfloat;
      end;
      if ((bdestino='CIERRE PERIODO') or (borigen='CIERRE PERIODO')) and (id_mov<>qsource.fieldbyname('id_mov').asinteger) then begin    //CIERRE PERIODO
        saldo:=qsource.fieldbyname('cant').asfloat;
        Stock:=stock+saldo;
      end;

{      s:='update detmovart set enstock='+n2bd(stock)
      +' , saldo='+ n2bd(saldo)
       +' where id_articulo='+qsource.fieldbyname('id_articulo').asstring
       +' and id_bodega='+qsource.fieldbyname('id_bodega').asstring
       +' and id_Detmovart='+qsource.fieldbyname('id_detmovart').asstring;}
      s:='update detmovart set '
      +'  saldo='+ n2bd(saldo)
       +' where id_articulo='+qsource.fieldbyname('id_articulo').asstring
       +' and id_bodega='+qsource.fieldbyname('id_bodega').asstring
       +' and id_Detmovart='+qsource.fieldbyname('id_detmovart').asstring;

       stockant:=stockant+qsource.fieldbyname('debe').asfloat-qsource.fieldbyname('haber').asfloat;
      PQuery(qstock,s,'e','Edición Artículo:seleccionando max secuencia');
      qsource.NEXT;
   end;
    Qsource.free;
    Qstock.free;
    query1.free;


end;

Procedure DetmovartCostoArt(id_articulo,id_mov:integer);
var id_bodega:integer;
        costoUnitant,CPP,saldo,stock,stockant,debe,haber:real;
        s:string;
  qsource,qstock,query1:TQuery;
begin
  decimalseparator:='.';
    Qsource:=TQuery.create(application);
    Qstock:=TQuery.create(application);
    query1:=TQuery.create(application);
    Qsource.databasename:='BDPOS';
    query1.databasename:='BDPOS';
    qstock.databasename:='BDPOS';
   qstock.close;
   qsource.close;
   qsource.sql.clear;
   qsource.sql.add('SELECT ID_ARTICULO,id_bodega,precioUnit,id_detmovart,enstock,stockant,cant,debe,haber,saldo,costounit '
   +'FROM DETMOVART'
   +' where id_mov>='+intToStr(id_mov)
   +' and id_articulo='+intToStr(id_articulo)
   +' and mov=1 and Id_bodorigen=0'
      +' order BY ID_ARTICULO,id_detmovart,stockant,enstock,cant,debe,haber,saldo,costounit');
   qsource.open;
   id_articulo:=qsource.fieldbyname('id_articulo').asinteger;
   id_bodega:=qsource.fieldbyname('id_bodega').asinteger;
   saldo:=qsource.fieldbyname('saldo').asfloat;
   //stockant:=qsource.fieldbyname('stockant').asfloat;
   stockant:=saldo;
   debe:=qsource.fieldbyname('debe').asfloat;
   haber:=qsource.fieldbyname('haber').asfloat;
   CostoUnitant:=qsource.fieldbyname('CostoUnit').asfloat;
   id_mov:=qsource.fieldbyname('id_detmovart').asinteger;
   stock:=qsource.fieldbyname('enstock').asfloat;
   //cpp:=FnCostoActualArtParcial(qsource.fieldbyname('id_articulo').asinteger,qsource.fieldbyname('id_mov').asinteger);
   while not qsource.eof do begin
      if (qsource.fieldbyname('id_articulo').asinteger<>id_articulo)  then begin
         id_articulo:=qsource.fieldbyname('id_articulo').asinteger;
         id_bodega:=qsource.fieldbyname('id_bodega').asinteger;
         CostoUnitant:=qsource.fieldbyname('CostoUnit').asfloat;
         saldo:=qsource.fieldbyname('saldo').asfloat;
         stockant:=saldo;//qsource.fieldbyname('saldo').asfloat;
         debe:=qsource.fieldbyname('debe').asfloat;
         haber:=qsource.fieldbyname('haber').asfloat;
         id_mov:=qsource.fieldbyname('id_detmovart').asinteger;
         stock:=qsource.fieldbyname('enstock').asfloat;
      end
      else begin
      qstock.sql.clear;
      stock:=stock+qsource.fieldbyname('debe').asfloat-qsource.fieldbyname('haber').asfloat;
      s:='update detmovart set enstock='+n2bd(stock)
      //+','
      //+' costoUnitant='+n2bd(CostoUnitAnt)+','
      //+ 'CostoUnit='+n2bd(cpp)
       +'where id_articulo='+qsource.fieldbyname('id_articulo').asstring
       +' and id_bodega='+qsource.fieldbyname('id_bodega').asstring
       +'and id_Detmovart='+qsource.fieldbyname('id_detmovart').asstring;
       stockant:=stockant+qsource.fieldbyname('debe').asfloat-qsource.fieldbyname('haber').asfloat;
      PQuery(qstock,s,'e','Edición Artículo:seleccionando max secuencia');
        //qstock.execsql;

      end;
      qsource.NEXT;
   end;
   qstock.close;
   qsource.close;


end;

procedure TFrmUtilitarios.Detmovart_artClick(Sender: TObject);
var s:string;
costo:real;
id_periodo:integer;
begin
if (fid_mov.text='') then
    fid_mov.text:='0';
DetMovArtARTStock(StrtoInt(art.text),StrToInt(eid_mov.text),StrToInt(fid_mov.text));
DetMovArtenStock(StrtoInt(art.text),StrToInt(eid_mov.text),StrToInt(fid_mov.text));

s:='SELECT COSTOUNIT FROM DETMOVART WHERE ID_ARTICULO=+'
 +art.text+' ORDER BY ID_DETMOVART DESC LIMIT 1';
PQuery(qstock,s,'o','Factura Mov');
costo:=qstock.fieldbyname('costounit').asfloat;
s:='Update rptstockper set costo='+FloatToStr(costo)
+' where id_articulo='+art.text
+' and id_periodo='+ idp.text;
PQuery(qstock,s,'e','Factura Mov');

//showmessage(FloatToStr(costo));



showmessage('Detalle de movimiento corregido');

end;

procedure TFrmUtilitarios.Button11Click(Sender: TObject);
var vBDestino,vBOrigen,s,squery,invxcompra,id_bodega,id_centroingreso,unidad:string;
    id_articulo,id_mov,n:integer;
    cant,neto,SaldoArt,costoart,PUnitCompra,TSaldoArt,TSaldoartAnt,CostoArtAnt,StockArtant,cant_articulo,vaimp1,vaimp2:real;
begin
       s:='select count (*) as n from facturahist f, detalle_facturahist df where df.id_factura=f.id_factura'
       +' and f.fecha>="05/01/2003"'
       ;
       PQuery(qstock,s,'o','Factura Mov');
       n:=qstock.fieldbyname('n').asinteger;
       pbar.max:=n;

       s:='select  id_mov,bdestino,borigen  from movart where fecha>="05/01/2003"'
        +' and descripcion like "Factura%"'
       ;
       PQuery(qstock,s,'o','Factura Mov');

       while not qstock.eof do begin
          pbar.stepit;
          id_mov:=qstock.fieldbyname('id_mov').asinteger;
          s:='delete from detmovart where id_mov='+intTostr(id_mov);
          PQuery(qtarget,s,'e','Factura Mov');
          qstock.next;
       end;
       s:='select f.id_mov,df.id_articulo,df.cantidad,df.precio,df.imp1,df.imp2 from '
       +' facturahist f, detalle_facturahist df where df.id_factura=f.id_factura'
       +' and f.fecha>="05/01/2003"'
    //   +' and f.id_mov=1158'
       ;
       PQuery(qstock,s,'o','Factura Mov');
       while not qstock.eof do begin
          pbar.stepit;
          id_mov:=qstock.fieldbyname('id_mov').asinteger;
          id_articulo:=qstock.fieldbyname('id_articulo').asinteger;

          s:='select invxcompra,id_unid_inventario from conversion_unid where '
          + 'id_articulo =' +  IntToStr(id_articulo);
          PQuery(qtarget,s,'o','Factura Mov');

          invxcompra:=qtarget.fieldbyname('invxcompra').asstring;
          unidad:=qtarget.fieldbyname('id_unid_inventario').AsString;

          s:='select id_bodega,impuesto1, impuesto2 from articulo where '
          + 'id_articulo =' +  IntToStr(id_articulo);
          PQuery(qtarget,s,'o','Factura Mov');
          id_bodega:=qtarget.fieldbyname('id_bodega').asstring;

          s:='select nombre from bodega where '
          + 'id_bodega =' +  id_bodega;
          PQuery(qtarget,s,'o','Factura Mov');
          vBDestino:= qtarget.fieldbyname('nombre').asstring;

          id_centroIngreso:='1';

          cant_articulo:=StrToFloat(qstock.fieldbyname('cantidad').asString)*StrToFloat(InvXCompra);
          SaldoArt:=Cant_ARticulo; //CantFnSaldoArtBod(id_articulo,StrToInt(id_bodega))
          StockArtant:=0;//FnSaldoArtBod(id_articulo,StrToInt(id_bodega));
          CostoArtAnt:=0;//FnCostoActualArt(id_articulo);
          TSaldoartAnt:=0;//FnSaldoArt(id_articulo);
          if (TSaldoArtAnt<0) then TSaldoArtAnt:=0;
          TSaldoArt:=TSaldoArtAnt+Cant_articulo;

          id_mov:=qstock.fieldbyname('id_mov').asinteger;
          cant:=qstock.fieldbyname('cantidad').asFloat;
          neto:=qstock.fieldbyname('Precio').asFloat;
          vaimp1:=qstock.fieldbyname('imp1').asfloat;
          vaimp2:=qstock.fieldbyname('imp2').asfloat;

          PUnitCompra:=(cant*neto+vaimp1+vaimp2)/cant_articulo;
          Costoart:=(TSaldoArtAnt*CostoArtAnt+cant_articulo*PUnitCompra)/TSaldoArt;

        //INGRESO DE MOVIMIENTOS A LA TABLA

         squery:='insert into detMovArt (id_mov, id_tipo,nmov,'
         +'id_articulo,PrecioUnit,cant,'
         +'enstock,id_bodOrigen,'
         +' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,CostoUnit,StockAnt,id_bodega,id_centroingreso,borigen,bdestino)'
         +' values ('
         +intToStr(id_mov)+','
         +'1,'
         +intToStr(id_mov)+','
         + IntToStr(id_articulo)+','
         + n2bd(Punitcompra)+','
         + n2bd(cant_articulo)+','
         + n2bd(TSaldoArt)+','      //enstock
         +'0,'
         + ID_BODEGA+','
         +'1,'
         +Format('%f',[saldoArt])+','
         +n2bd(cant_articulo)+','
         +'0,'
         +Format('%f',[SaldoARt*Costoart])+','
         +Format('%f',[CostoArtant])+','
         +Format('%f',[CostoArt])+','
         +Format('%f',[StockArtant])+','
         +ID_BODEGA+','
         +id_centroIngreso+',"COMPRA PROVEEDOR","'
         + vBDestino+'"'
         +')';
         PQuery(query1,squery,'e','FormEOrd: ingresando detalle movimientos articulos');
         squery:='update articulo set precio='
         + n2bd(CostoArt*StrToFloat(InvXCompra)/(1+vaimp1+vaimp2))
         +' where id_articulo='+IntToStr(id_articulo);
         PQuery(query1,squery,'e','FormEOrd: ingresando detalle movimientos articulos');
       qstock.next;

       end;
       //FACTURAS ACTUALES
       s:='select f.id_mov,df.id_articulo,df.cantidad,df.precio,df.imp1,df.imp2 from '
       +' factura f, detalle_factura df where df.id_factura=f.id_factura'
       +' and f.fecha>="05/01/2003"'
    //   +' and f.id_mov=1158'
       ;
       PQuery(qstock,s,'o','Factura Mov');
       while not qstock.eof do begin
          pbar.stepit;
          id_mov:=qstock.fieldbyname('id_mov').asinteger;
          id_articulo:=qstock.fieldbyname('id_articulo').asinteger;

          s:='select invxcompra,id_unid_inventario from conversion_unid where '
          + 'id_articulo =' +  IntToStr(id_articulo);
          PQuery(qtarget,s,'o','Factura Mov');

          invxcompra:=qtarget.fieldbyname('invxcompra').asstring;
          unidad:=qtarget.fieldbyname('id_unid_inventario').AsString;

          s:='select id_bodega,impuesto1, impuesto2 from articulo where '
          + 'id_articulo =' +  IntToStr(id_articulo);
          PQuery(qtarget,s,'o','Factura Mov');
          id_bodega:=qtarget.fieldbyname('id_bodega').asstring;

          s:='select nombre from bodega where '
          + 'id_bodega =' +  id_bodega;
          PQuery(qtarget,s,'o','Factura Mov');
          vBDestino:= qtarget.fieldbyname('nombre').asstring;

          id_centroIngreso:='1';

          cant_articulo:=StrToFloat(qstock.fieldbyname('cantidad').asString)*StrToFloat(InvXCompra);
          SaldoArt:=Cant_ARticulo; //CantFnSaldoArtBod(id_articulo,StrToInt(id_bodega))
          StockArtant:=0;//FnSaldoArtBod(id_articulo,StrToInt(id_bodega));
          CostoArtAnt:=0;//FnCostoActualArt(id_articulo);
          TSaldoartAnt:=0;//FnSaldoArt(id_articulo);
          if (TSaldoArtAnt<0) then TSaldoArtAnt:=0;
          TSaldoArt:=TSaldoArtAnt+Cant_articulo;

          id_mov:=qstock.fieldbyname('id_mov').asinteger;
          cant:=qstock.fieldbyname('cantidad').asFloat;
          neto:=qstock.fieldbyname('Precio').asFloat;
          vaimp1:=qstock.fieldbyname('imp1').asfloat;
          vaimp2:=qstock.fieldbyname('imp2').asfloat;

          PUnitCompra:=(cant*neto+vaimp1+vaimp2)/cant_articulo;
          Costoart:=(TSaldoArtAnt*CostoArtAnt+cant_articulo*PUnitCompra)/TSaldoArt;

        //INGRESO DE MOVIMIENTOS A LA TABLA

         squery:='insert into detMovArt (id_mov, id_tipo,nmov,'
         +'id_articulo,PrecioUnit,cant,'
         +'enstock,id_bodOrigen,'
         +' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,CostoUnit,StockAnt,id_bodega,id_centroingreso,borigen,bdestino)'
         +' values ('
         +intToStr(id_mov)+','
         +'1,'
         +intToStr(id_mov)+','
         + IntToStr(id_articulo)+','
         + n2bd(Punitcompra)+','
         + n2bd(cant_articulo)+','
         + n2bd(TSaldoArt)+','      //enstock
         +'0,'
         + ID_BODEGA+','
         +'1,'
         +Format('%f',[saldoArt])+','
         +n2bd(cant_articulo)+','
         +'0,'
         +Format('%f',[SaldoARt*Costoart])+','
         +Format('%f',[CostoArtant])+','
         +Format('%f',[CostoArt])+','
         +Format('%f',[StockArtant])+','
         +ID_BODEGA+','
         +id_centroIngreso+',"COMPRA PROVEEDOR","'
         + vBDestino+'"'
         +')';
         PQuery(query1,squery,'e','FormEOrd: ingresando detalle movimientos articulos');
         squery:='update articulo set precio='
         + n2bd(CostoArt*StrToFloat(InvXCompra)/(1+vaimp1+vaimp2))
         +' where id_articulo='+IntToStr(id_articulo);
         PQuery(query1,squery,'e','FormEOrd: ingresando detalle movimientos articulos');
       qstock.next;

       end;


end;

procedure TFrmUtilitarios.Button5Click(Sender: TObject);
var vBDestino,vBOrigen,s,squery,invxcompra,id_bodega,id_centroingreso,unidad:string;
    id_articulo,id_mov,n:integer;
    cant,neto,SaldoArt,costoart,PUnitCompra,TSaldoArt,TSaldoartAnt,CostoArtAnt,StockArtant,cant_articulo,vaimp1,vaimp2:real;
begin
       s:='select a.impuesto2,f.id_mov,df.id_articulo,df.cantidad,df.precio,df.imp1,df.imp2 from '
       +' facturahist f, detalle_facturahist df,articulo a where a.id_articulo=df.id_articulo and '
       +' df.id_factura=f.id_factura'
       +' and f.fecha>="01/01/2003" and id_mov<>""'
    //   +' and f.id_mov=1158'
       ;
       PQuery(qstock,s,'o','Factura Mov');
       pbar.max:=qstock.recordcount;
       while not qstock.eof do begin
          pbar.stepit;
          id_mov:=qstock.fieldbyname('id_mov').asinteger;
          id_articulo:=qstock.fieldbyname('id_articulo').asinteger;
          neto:=qstock.fieldbyname('precio').asFloat*(1+qstock.fieldbyname('impuesto2').asinteger/100);
          s:='update detmovart set preciounit='+ n2bd(neto) +' where id_mov='+intToStr(id_mov)
           +' and id_articulo='+ intToStr(id_articulo);
         PQuery(qtarget,s,'e','Factura Mov');
         qstock.next;
       end;

       s:='select a.impuesto2,f.id_mov,df.id_articulo,df.cantidad,df.precio,df.imp1,df.imp2 from '
       +' factura f, detalle_factura df,articulo a where a.id_articulo=df.id_articulo and '
       +' df.id_factura=f.id_factura'
       +' and f.fecha>="01/01/2003" and id_mov<>""'
    //   +' and f.id_mov=1158'
       ;
       PQuery(qstock,s,'o','Factura Mov');
       pbar.max:=qstock.recordcount;
       while not qstock.eof do begin
          pbar.stepit;
          id_mov:=qstock.fieldbyname('id_mov').asinteger;
          id_articulo:=qstock.fieldbyname('id_articulo').asinteger;
          neto:=qstock.fieldbyname('precio').asFloat*(1+qstock.fieldbyname('impuesto2').asinteger/100);
          s:='update detmovart set preciounit='+ n2bd(neto) +' where id_mov='+intToStr(id_mov)
           +' and id_articulo='+ intToStr(id_articulo);
         PQuery(qtarget,s,'e','Factura Mov');
         qstock.next;
       end;


end;

procedure TFrmUtilitarios.Button10Click(Sender: TObject);
var id_mov,id_transferencia,id_factura:integer;
        costoUnitant,CPP,saldo,stockant,debe,haber,invxcompra:real;
        d,s,t,p,f:string;
begin
  decimalseparator:='.';
   shortdateformat:='yyyy-mm-dd';
   dateseparator:='-';

   if (check.checked) then
     f:=' where fecha>="'+DateToStr(desde.date)+'" and fecha<="'
     + DateToStr(hasta.date)+'"'
   else f:='';
   qtarget.sql.clear;
   qtarget.sql.add('select count(id_mesa)as n from credito_cliente'+f);
   qtarget.open;
   pbar.max:=qtarget.fieldbyname('n').asInteger;
   qtarget.sql.clear;
   qtarget.sql.add('select id_mesa from credito_cliente'+f);
   qtarget.open;
   while not qtarget.eof do begin
     pbar.stepit;
      d:=qtarget.fieldbyname('id_mesa').asstring;
      s:='select numero from mesahist'
       +' where '
       +' id_mesa='+d;
       //showmessage(d);
      PQuery(qstock,s,'o','Factura Mov');
      if not (qstock.Eof) then
      s:='update credito_cliente set numero='+qstock.fieldbyname('numero').asstring
       +' where '
       +' id_mesa='+d;
       //showmessage(s);
      PQuery(qstock,s,'e','Factura Mov');
      qtarget.NEXT;
   end;

end;

procedure TFrmUtilitarios.Button12Click(Sender: TObject);
var s,vidf:string;
begin


 if MessageDlg('Indique Familia de productos a Actualizar o en caso contrario '
 +'actualizará todos los productos. Desea continuar?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
   if (id_familia.text<>'') then vidf:=' and id_familia='+id_familia.text
   else vidf:='';
   qtarget.sql.clear;
   qtarget.sql.add('select * from producto order by id_producto ');
   qtarget.open;
   pbar.max:=qtarget.recordcount;
   while not qtarget.eof do begin
     pbar.stepit;
      s:='update producto set precio1='
      + FloatToStr(round(qtarget.fieldbyname('precio1').asFloat/1.18*1.19))
      +',precio2='+FloatToStr(round(qtarget.fieldbyname('precio2').asFloat/1.18*1.19))
      +',precio3='+FloatToStr(round(qtarget.fieldbyname('precio3').asFloat/1.18*1.19))
       +' where '
       +' id_producto='+qtarget.fieldbyname('id_producto').asstring
       + vidf;
      PQuery(qstock,s,'e','Factura Mov');
      qtarget.NEXT;
   end;
 end;
end;

end.                                                      
