unit UFrmUtilitarios;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Db, StdCtrls, ComCtrls, Buttons, ExtCtrls, IdBaseComponent,
  IdComponent, IdTCPConnection, IdTCPClient, IdHTTP, System.Variants,
  IdIOHandler, IdIOHandlerStream,  IdIOHandlerSocket, IdIOHandlerStack, IdSSL,
  IdSSLOpenSSL, IdServerIOHandler, Data.Win.ADODB;


type
  TFrmUtilitarios = class(TForm)
    RepairStock: TButton;
    FamiliaVenta: TButton;
    pbar: TProgressBar;
    CIngBodega: TButton;
    VentaHist: TButton;
    Button2: TButton;
    BitBtn1: TBitBtn;
    Button3: TButton;
    Button4: TButton;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    check: TCheckBox;
    CUnidad: TButton;
    SBodega: TButton;
    SBodegaart: TButton;
    GroupBox1: TGroupBox;
    Button12: TButton;
    id_familia: TEdit;
    Label3: TLabel;
    Button13: TButton;
    Panel1: TPanel;
    art: TEdit;
    Label2: TLabel;
    Detmovart_art: TButton;
    Panel2: TPanel;
    Label1: TLabel;
    eid_mov: TEdit;
    fid_mov: TEdit;
    DetMovArt_Mov: TButton;
    Buttonprod: TButton;
    Panel3: TPanel;
    idp: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    sport: TButton;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    bt_recalcula_receta: TButton;
    txt_id_receta: TEdit;
    chk_actualiza_receta: TCheckBox;
    Label7: TLabel;
    Panel4: TPanel;
    Central_Tipo: TEdit;
    Central_Num: TEdit;
    Label8: TLabel;
    Label9: TLabel;
    Procesa_Central: TButton;
    ProcesaUnidades: TButton;
    procedure RepairStockClick(Sender: TObject);
    procedure FamiliaVentaClick(Sender: TObject);
    procedure VentaHistClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure checkClick(Sender: TObject);
    procedure CUnidadClick(Sender: TObject);

    procedure DetMovArt_MovClick(Sender: TObject);
    procedure ButtonProdClick(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure SBodegaartClick(Sender: TObject);

    procedure Button11Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button10Click(Sender: TObject);
    procedure Button12Click(Sender: TObject);
    procedure bt_recalcula_recetaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure Detmovart_artClick(Sender: TObject);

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

Procedure Stock_bodegaArt(id_articulo:integer);
Procedure DetmovartArt(id_articulo,id_movi,id_movf:integer);
Procedure DetmovartArtStock(id_articulo,id_movi,id_movf:integer);
Procedure DetmovartenStock(id_articulo,id_movi,id_movf:integer);
procedure ActualizarCostoReceta(id_receta:string);
procedure Actualizareceta(id_receta:String);
Function FnCostoPromArtRec(id_articulo:integer):real;



const
  BDPARADOX=1;
  BDMYSQL=2;
  CPM=1;
  CPP=2;
  CLIFO=3;
  TMA_CIERRE=0;
  TMA_FACTURA=1;
  TMA_GUIA=4;
  TMA_PRODUCCION=21;
  TMA_REBAJE=10;
  TMA_CONSUMO_DIRECTO=3;
  TMA_REBAJE_INVENTARIO=10;
  TRANSFERENCIA=2;
  //GENERALES
  NOTA_CREDITO=0;
  NOTA_DEBITO=1;
  NOTA_AJUSTE=8;
  //SUBCLASIFICACIONES
  NOTA_CREDITO_AMBAS=95;  {TIPO REGISTRO 25/05/2022}
  NOTA_CREDITO_CANT=5;
  NOTA_CREDITO_PREC=6;
  NOTA_DEBITO_CANT=11;
  NOTA_DEBITO_PREC=7;
  NOTA_AJUSTE_CANT=8;
  NOTA_AJUSTE_PREC=12;


implementation

uses Main, DmBD, shared;


{$R *.DFM}

Function FnCostoPromArtRec(id_articulo:integer):real;
var Precio,costo,InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    s,squery :string;
    TIPOCOSTEO:integer;
    USA_DESPERDICIO:Boolean;

begin
  TIPOCOSTEO:=2;
   s:='select valor from parametro where codigo=239';
  PQueryADO(ModuloBD.qSS,s,'o','Parametro 239: Usa Desperdicio Articulo');

    if ModuloBD.qSS.FieldByName('valor').AsInteger = 1 then
      USA_DESPERDICIO:=TRUE
    else
      USA_DESPERDICIO:=FALSE;

     with ModuloBD.qSS do begin
      sql.clear;
      sql.add('select * from Articulo A,Conversion_unid C where '
         +'A.Id_articulo=C.id_articulo and A.id_articulo='
        + IntToStr(id_articulo));
      open;
      imp1:=Fieldbyname('impuesto1').asFloat/100;
      imp2:=Fieldbyname('impuesto2').asFloat/100;
      Precio:=Fieldbyname('Precio').asFloat;
      InvXCompra:=Fieldbyname('InvXcompra').asFloat;

     if USA_DESPERDICIO then
         RecetaxInv:=Fieldbyname('invxutilizable').asFloat
       Else
         RecetaxInv:=Fieldbyname('RecetaxInv').asFloat;
      if (invxcompra=0) then invxcompra:=1;
      if (recetaxinv=0) then recetaxinv:=1;
      close;
    end;

  case TIPOCOSTEO OF
  CLIFO: Begin
      //fnCostoPromArtRec:=(1+imp2)*(Precio/(InvXCompra*RecetaxInv));
      fnCostoPromArtRec:=(Precio/(RecetaxInv));
    end;
  CPP: Begin
         fnCostoPromArtRec:=(Precio/(RecetaxInv));
  end;

  CPM: Begin
             //fnCostoPromArtRec:=(1+imp2)*(Precio/(InvXCompra*RecetaxInv))
             fnCostoPromArtRec:=(Precio/(RecetaxInv))

  end

  end;

end;


procedure TFrmUtilitarios.RepairStockClick(Sender: TObject);
var i:integer;
begin
end;

procedure TFrmUtilitarios.FamiliaVentaClick(Sender: TObject);
var max:integer;
begin
   ModuloBD.qSS_QSource.sql.clear;
   ModuloBD.qSS_QSource.sql.add('select id_mesa, o.id_centroIngreso from mesahist m, operador o where  o.id_operador=m.creador');
   ModuloBD.qSS_QSource.open;
   while not ModuloBD.qSS_qsource.eof do begin
      ModuloBD.qSS_qstock.sql.clear;
      pbar.stepit;
      ModuloBD.qSS_QStock.SQL.add('update Fpago_mesaHist set id_centroIngreso='
      + ModuloBD.qSS_QSource.fieldbyname('id_centroIngreso').asString
      +' where id_mesa='+ModuloBD.qSS_QSource.fieldbyname('id_mesa').asString
      );
      ModuloBD.qSS_QStock.execsql;
      ModuloBD.qSS_QSource.NEXT;
   end;
   ModuloBD.qSS_QStock.close;
   ModuloBD.qSS_QSource.close;
   showmessage('ok');
end;

procedure TFrmUtilitarios.VentaHistClick(Sender: TObject);
begin

   FormatSettings.ShortDateFormat:='MM/DD/YYYY';
   with ModuloBD.qSS_QStock do begin
   while not eof do begin
   ModuloBD.qSS_QTarget.sql.clear;
   ModuloBD.qSS_QTarget.sql.add('insert into VentaHist (id_mesa,Id_operador,id_producto,PrecioUnit,'
    +' cantidad,Hora, fecha,Desc_prod,id_periodo,id_familia) values ('
    + fieldbyname('id_mesa').asString+','
    + fieldbyname('id_operador').asString+','
    + fieldbyname('id_producto').asString+','
    + fieldbyname('PrecioUnit').asString+','
    + fieldbyname('cantidad').asString+','''
    + fieldbyname('Hora').asString+''','''
    + fieldbyname('fecha').asString+''','''
    + fieldbyname('Desc_prod').asString+''','
    + fieldbyname('id_periodo').asString+','
    + fieldbyname('id_familia').asString+')'
    );
   ModuloBD.qSS_QTarget.execsql;
   next;
   end;
   end;
   with ModuloBD.qSS_QSource do begin
   sql.clear;
   sql.add('select * from Fpago_MesaHist where fecha=''06/15/2000''');
   open;
   while not eof do begin
   ModuloBD.qSS_QTarget.sql.clear;
   ModuloBD.qSS_QTarget.sql.add('insert into Fpago_mesaHist (id_mesa,tipo_pago,Monto,fecha,id_tipoPago)'
    +' values ('
    + fieldbyname('id_mesa').asString+','''
    + fieldbyname('Tipo_pago').asString+''','
    + fieldbyname('Monto').asString+','''
    + fieldbyname('Fecha').asString+''','
    + fieldbyname('id_tipoPago').asString+')'
    );
   ModuloBD.qSS_QTarget.execsql;
   next;
   end;
   end;
   with ModuloBD.qSS_QSource do begin
   sql.clear;
   sql.add('select * from MesaHist where fecha=''06/15/2000''');
   open;
   while not eof do begin
   ModuloBD.qSS_QTarget.sql.clear;
   ModuloBD.qSS_QTarget.sql.add('insert into mesaHist (id_mesa,Creador,abierta,Cerrada,'
    +' numero,invitados,Consumo,Propina,Fecha) values ('
    + fieldbyname('id_mesa').asString+','
    + fieldbyname('Creador').asString+','''
    + fieldbyname('abierta').asString+''','''
    + fieldbyname('Cerrada').asString+''','
    + fieldbyname('numero').asString+','
    + fieldbyname('invitados').asString+','
    + fieldbyname('Consumo').asString+','
    + fieldbyname('Propina').asString+','''
    + fieldbyname('fecha').asString+''')'
    );
   ModuloBD.qSS_QTarget.execsql;
   next;
   end;
   end;
   showmessage('Proceso terminado');

end;

procedure TFrmUtilitarios.Button2Click(Sender: TObject);

begin
   ModuloBD.qSS_QSource.sql.clear;
   ModuloBD.qSS_QSource.sql.add('select s_final,cod_art from rptcierretmp where cod_bod=1 order by cod_art');
   ModuloBD.qSS_QSource.open;
   while not ModuloBD.qSS_QSource.eof do begin
      ModuloBD.qSS_QStock.sql.clear;
      ModuloBD.qSS_QStock.SQL.add('update articulo set SUBIDA_CLOUD=0,sinicial='
      + ModuloBD.qSS_QSource.fieldbyname('s_final').asString
      +' where id_articulo='+ModuloBD.qSS_QSource.fieldbyname('cod_art').asString
      );
      ModuloBD.qSS_QStock.execsql;
      ModuloBD.qSS_QSource.NEXT;
   end;
   ModuloBD.qSS_QStock.close;
   ModuloBD.qSS_QSource.close;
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
   FormatSettings.shortdateformat:='mm/dd/yyyy';
   FormatSettings.dateseparator:='/';
   FormatSettings.shortdateformat:='yyyy-mm-dd';
   FormatSettings.dateseparator:='-';

   ModuloBD.qSS_QSource.sql.clear;
   smesa:='delete from rptrepairStock ';
   ModuloBD.qSS_QSource.sql.add(smesa);
   try
   ModuloBD.qSS_QSource.ExecSQL;
   except
   end;
   ModuloBD.qSS_QSource.sql.clear;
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
   ModuloBD.qSS_QSource.sql.add(smesa);
   try
   ModuloBD.qSS_QSource.ExecSQL;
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
    smesa:='select * from mesahist where fecha>='''
    +DateToStr(desde.date) +''' and fecha<='''
    +DateToStr(hasta.date)+''' and consumo>=0 order by id_mesa';
    spedido:='select id_mesa,sum(preciounit*cantidad) as pedido from ventahist where fecha>='''
    +DateToStr(desde.date) +''' and fecha<='''
    +DateToStr(hasta.date)+''''
    +' group by id_mesa order by id_mesa';
    sfpago:='select id_mesa,sum(monto) as monto from fpago_mesahist where fecha>='''
    +DateToStr(desde.date) +''' and fecha<='''
    +DateToStr(hasta.date)+''' and monto>0 and id_tipoPago<7000 '
    +' group by id_mesa order by id_mesa';
    sprop:='select id_mesa,sum(monto) as monto from fpago_mesahist where fecha>='''
    +DateToStr(desde.date) +''' and fecha<='''
    +DateToStr(hasta.date)+''' and monto>0 and id_tipoPago>=7000 and id_tipoPago<8000 '
    +' group by id_mesa order by id_mesa';

   end;
   ModuloBD.qSS_QSource.sql.clear;
   ModuloBD.qSS_QSource.sql.add(smesa);
   ModuloBD.qSS_QSource.open;
   i:=1;
   while not ModuloBD.qSS_QSource.eof do begin
      pbar.stepit;
      ctas[i].id_mesa:=ModuloBD.qSS_QSource.fieldbyname('id_mesa').asInteger;
      ctas[i].consumo:=ModuloBD.qSS_QSource.fieldbyname('consumo').asInteger;
      ctas[i].descuento:=ModuloBD.qSS_QSource.fieldbyname('descuento').asInteger;
      if ((ctas[i].consumo=0) and (ctas[i].descuento<>0)) then begin
         showmessage('ERROR EN VENTA MESA CONSUMO+DESCTO<>FPAGO:'+ FloatToSTr(ctas[i].id_mesa));
         exit;
      end;
      ModuloBD.qSS_QStock.sql.clear;
      ModuloBD.qSS_QStock.sql.add('insert into rptrepairstock (id_mesa,consumo,descto,fpago,pedido,prop,dif1,dif2) values ('
      +ModuloBD.qSS_QStock.fieldbyname('id_mesa').asString+','
      +ModuloBD.qSS_QStock.fieldbyname('consumo').asString+','
      +ModuloBD.qSS_QStock.fieldbyname('descuento').asString+','
      +'0,0,0,0,0'
      +')'
      );
      ModuloBD.qSS_QStock.execsql;
      consumo:=consumo+ctas[i].consumo;
      descto:=descto+  ctas[i].descuento;
      inc(i);
      ModuloBD.qSS_QSource.NEXT;
   end;
   ModuloBD.qSS_QSource.sql.clear;
   ModuloBD.qSS_QSource.sql.add(spedido);
   ModuloBD.qSS_QSource.open;
   i:=1;
   while (not ModuloBD.qSS_QSource.eof) and (ModuloBD.qSS_QSource.fieldbyname('id_mesa').asstring<>'') do begin
      p:=ModuloBD.qSS_QSource.fieldbyname('pedido').asstring;
      if p='' then p:='0 ';
      s:='update rptrepairstock set pedido='
       +  p
       +' where id_mesa='+ModuloBD.qSS_QSource.fieldbyname('id_mesa').asstring
       ;
      // showmessage(sfpago);
      ModuloBD.qSS_QStock.SQL.clear;
      ModuloBD.qSS_QStock.SQL.add(s);
      ModuloBD.qSS_QStock.ExecSQL;

      ModuloBD.qSS_QSource.NEXT;
   end;

   ModuloBD.qSS_QSource.sql.clear;
   ModuloBD.qSS_QSource.sql.add(sfpago);
   ModuloBD.qSS_QSource.open;
   i:=1;
   while not ModuloBD.qSS_QSource.eof do begin
      pbar.stepit;
      p:=ModuloBD.qSS_QSource.fieldbyname('monto').asstring;
      if p='' then p:='0 ';
      s:='update rptrepairstock set fpago='
       +  p
       +' where id_mesa='+ModuloBD.qSS_QSource.fieldbyname('id_mesa').asstring
       ;
      // showmessage(sfpago);
      ModuloBD.qSS_QStock.SQL.clear;
      ModuloBD.qSS_QStock.SQL.add(s);
      ModuloBD.qSS_QStock.ExecSQL;

      ModuloBD.qSS_QSource.NEXT;
   end;
   ModuloBD.qSS_QSource.sql.clear;
   ModuloBD.qSS_QSource.sql.add(sprop);
   ModuloBD.qSS_QSource.open;
   i:=1;
   while (not ModuloBD.qSS_QSource.eof) and (ModuloBD.qSS_QSource.fieldbyname('id_mesa').asstring<>'') do begin
      pbar.stepit;
      p:=ModuloBD.qSS_QSource.fieldbyname('monto').asstring;
      if p='' then p:='0 ';
      s:='update rptrepairstock set prop='
       + p
       +' where id_mesa='+ModuloBD.qSS_QSource.fieldbyname('id_mesa').asstring
       ;
      // showmessage(sfpago);
      ModuloBD.qSS_QStock.SQL.clear;
      ModuloBD.qSS_QStock.SQL.add(s);
      ModuloBD.qSS_QStock.ExecSQL;

      ModuloBD.qSS_QSource.NEXT;
   end;


  s:='update rptrepairstock set DIF1=fpago-(consumo+descto)-prop,'
    +' dif2=consumo-pedido';
  ModuloBD.qSS_QStock.SQL.clear;
  ModuloBD.qSS_QStock.SQL.add(s);
  ModuloBD.qSS_QStock.ExecSQL;

  s:='select * from rptrepairstock where dif1<>0 or dif2<>0';
  ModuloBD.qSS_QStock.SQL.clear;
  ModuloBD.qSS_QStock.SQL.add(s);
  ModuloBD.qSS_QStock.open;
  while not ModuloBD.qSS_QStock.eof do begin
   showmessage('ID_MESA: '+ModuloBD.qSS_QStock.fieldbyname('id_mesa').asString
        +' DIF1: '+ModuloBD.qSS_QStock.fieldbyname('DIF1').asString
        +' DIF2: '+ModuloBD.qSS_QStock.fieldbyname('DIF2').asString);
   ModuloBD.qSS_QStock.next;
  end;


end;

procedure TFrmUtilitarios.FormCreate(Sender: TObject);
var s:string;
begin
    FormatSettings.decimalseparator:='.';
    desde.date:=date;
    hasta.date:=date;

    PQueryADO(ModuloBD.qSS_QStock,'select max(id_periodo) as periodo from periodo','o','peri');
    If not ModuloBD.qSS_QStock.eof then idp.Text:=ModuloBD.qSS_QStock.fieldbyname('periodo').asstring;

    s:='select id_mov from movart where tipo=0 order by id_mov';
    PQueryADO(ModuloBD.qSS_QStock,s,'o','Edición Artículo:seleccionando max secuencia');
    ModuloBD.qSS_QStock.Last;
    eid_mov.text:=ModuloBD.qSS_QStock.fieldbyname('id_mov').asstring;

    PQueryADO(ModuloBD.qSS_QStock,'select max(id_mov) as mov from detmovart','o','peri');
    If not ModuloBD.qSS_QStock.eof then fid_mov.Text:=ModuloBD.qSS_QStock.fieldbyname('mov').asstring;
end;

procedure TFrmUtilitarios.checkClick(Sender: TObject);
begin
desde.enabled:=check.Checked;
hasta.enabled:=check.Checked;
end;

procedure TFrmUtilitarios.CUnidadClick(Sender: TObject);
var i:integer;
begin
end;

procedure TFrmUtilitarios.Detmovart_artClick(Sender: TObject);
var s:string;
    costo:real;
    id_periodo:integer;

begin
if(FrmUtilitarios.fid_mov.Text = '') then
   FrmUtilitarios.fid_mov.Text := '0';
   DetmovartArtStock(StrtoInt(FrmUtilitarios.art.Text), StrToInt(eid_mov.Text), StrToInt(FrmUtilitarios.fid_mov.Text));
   DetMovArtenStock(StrtoInt(FrmUtilitarios.art.Text), StrToInt(eid_mov.Text), StrToInt(FrmUtilitarios.fid_mov.Text));

   s:= 'select precio from articulo where id_articulo=' + FrmUtilitarios.art.Text;
   costo:= ModuloBD.qSS_QStock.FieldByName('precio').AsFloat;
   s:='Update rptstockper set costo ='+FloatToStr(costo)+'where id_articulo='+FrmUtilitarios.art.Text
   +' and id_periodo=' + FrmUtilitarios.idp.Text;

   PQueryADO(ModuloBD.qSS_QStock,s,'e','Factura Mov');
   showmessage('Detalle de movimiento corregido');


end;

procedure TFrmUtilitarios.DetMovArt_MovClick(Sender: TObject);
var id_mov,id_articulo:integer;
        costoUnitant,CPP,saldo,stockant,debe,haber:real;
        s:string;
begin
   FormatSettings.decimalseparator:='.';
   ModuloBD.qSS_QSource.sql.clear;

   ModuloBD.qSS_QSource.sql.add('select id_articulo from articulo where id_receta is null and activo=1');
   ModuloBD.qSS_QSource.open;
   pbar.max:=ModuloBD.qSS_QSource.recordcount;
   while not ModuloBD.qSS_QSource.eof do begin
     pbar.stepit;
     application.ProcessMessages;

     DetMovArtARTStock(ModuloBD.qSS_QSource.fieldbyname('id_articulo').asinteger,StrToInt(eid_mov.text),StrToInt(fid_mov.text));
     DetMovArtenStock(ModuloBD.qSS_QSource.fieldbyname('id_articulo').asinteger,StrToInt(eid_mov.text),StrToInt(fid_mov.text));

     ModuloBD.qSS_QSource.NEXT;
   end;

   showmessage('Realizado OK');

end;
Function FnCostoPromArtInv(id_articulo,id_mov:integer):real;
var InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;
begin
      squery:='select cant,precioUnit,id_articulo from  detmovart d, articulo a, conversion_unid c where enstock>0'
      +' and d.id_articulo=a.id_articulo and a.id_articulo=c.id_articulo '
      +' and a.id_articulo='+IntToStr(id_Articulo) +' and id_mov<='+intTostr(id_mov)+' order by id_articulo ';
      ModuloBD.qSS_Query1.sql.clear;
      ModuloBD.qSS_Query1.sql.add(squery);
      ModuloBD.qSS_Query1.open;

   //   showmessage(squery);
      scant:=0;
      spq:=0;
      while not ModuloBD.qSS_Query1.eof do begin
       scant:=scant+ModuloBD.qSS_Query1.fieldbyname('cant').asFloat;
       spq:=spq+ModuloBD.qSS_Query1.fieldbyname('cant').asFloat*ModuloBD.qSS_Query1.fieldbyname('precioUnit').asFloat;
       ModuloBD.qSS_Query1.next;
      end;
      if (scant>0) then
      FnCostoPromArtInv:=spq/scant
      else
       FnCostoPromArtInv:=0;


end;
function N2BD(number:real):string;
begin
  n2bd:=Format('%12.2f',[number]);
end;

procedure TFrmUtilitarios.ButtonProdClick(Sender: TObject);
var id_mov,id_articulo:integer;
        costoUnitant,CPP,saldo,stockant,debe,haber:real;
        s:string;
begin
   FormatSettings.decimalseparator:='.';
   ModuloBD.qSS_QSource.sql.clear;

   ModuloBD.qSS_QSource.sql.add('select id_articulo, id_receta from articulo where id_receta is not null and activo=1');
   ModuloBD.qSS_QSource.open;
   pbar.max:=ModuloBD.qSS_QSource.recordcount;
   while not ModuloBD.qSS_QSource.eof do begin
     pbar.stepit;
     application.ProcessMessages;

     If chk_actualiza_receta.checked then
       ActualizarCostoReceta(ModuloBD.qSS_QSource.fieldbyname('id_receta').asstring);

     DetMovArtARTStock(ModuloBD.qSS_QSource.fieldbyname('id_articulo').asinteger,StrToInt(eid_mov.text),StrToInt(fid_mov.text));
     DetMovArtenStock(ModuloBD.qSS_QSource.fieldbyname('id_articulo').asinteger,StrToInt(eid_mov.text),StrToInt(fid_mov.text));

     ModuloBD.qSS_QSource.NEXT;
   end;

   showmessage('Realizado OK');
end;

Procedure Stock_bodegaArt(id_articulo:integer);
var
  s,nart,fId_mov:string;
  Id_movCp:integer;
begin//STOCK_BODEGA
    FormatSettings.decimalseparator:='.';


   ModuloBD.qSS_QSource.sql.clear;
   ModuloBD.qSS_QSource.sql.add('update Stock_bodega set cantidad=0, subida_cloud=0 where id_articulo='
         +IntToStr(id_articulo) );
   ModuloBD.qSS_QSource.execsql;

   s:='select id_mov from movart where tipo=0';
   PQueryADO(ModuloBD.qSS_QSource,s,'o','Edición Artículo:seleccionando max secuencia');

   fid_mov:='';
   if not ModuloBD.qSS_QSource.Eof then begin
     ModuloBD.qSS_QSource.Last;
     Id_movCp:=ModuloBD.qSS_QSource.fieldbyname('id_mov').asinteger;
     fid_mov:= ' and id_mov>='+ IntToStr(id_movcp)+' ';
   end;

   ModuloBD.qSS_QSource.sql.clear;
   ModuloBD.qSS_QSource.sql.add('select MAX(id_mov) id_mov,id_articulo,id_bodega from detmovart '
   +' where id_articulo='+IntToStr(id_articulo)
   + fid_mov
   +' group by id_articulo,id_bodega');
   ModuloBD.qSS_QSource.open;
   while not ModuloBD.qSS_QSource.eof do begin
      ModuloBD.qSS_QStock.sql.clear;
      ModuloBD.qSS_Query1.sql.clear;
      ModuloBD.qSS_Query1.sql.add('select saldo from detmovart where id_mov='
      +ModuloBD.qSS_QSource.fieldbyname('id_mov').asstring
      +' and id_articulo='+ModuloBD.qSS_QSource.fieldbyname('id_articulo').asstring
      +' and id_bodega='+ModuloBD.qSS_QSource.fieldbyname('id_bodega').asstring
      );
      ModuloBD.qSS_Query1.open;
      ModuloBD.qSS_Query1.Last;

      s:='select * from stock_bodega where id_bodega='+ModuloBD.qSS_QSource.fieldbyname('id_bodega').asstring
       +' and id_articulo='+ModuloBD.qSS_QSource.fieldbyname('id_articulo').asstring;
      PQueryADO(ModuloBD.qSS_QStock,s,'o','PTransferArtBodega');
      if not (ModuloBD.qSS_QStock.eof) then begin
        s:='update stock_bodega set SUBIDA_CLOUD=0,cantidad='+ ModuloBD.qSS_Query1.fieldbyname('saldo').asString
        +' where id_articulo='+ModuloBD.qSS_QSource.fieldbyname('id_articulo').asstring
        +' and id_bodega='+ModuloBD.qSS_QSource.fieldbyname('id_bodega').asstring
        ;
        PQueryADO(ModuloBD.qSS_QStock,s,'e','PTransferArtBodega');
    end else begin
         if trim(ModuloBD.qSS_QSource.fieldbyname('id_bodega').asstring)<>'0' then begin
           s:='select * from articulo where id_articulo='+   ModuloBD.qSS_QSource.fieldbyname('id_articulo').asstring;
           PQueryADO(ModuloBD.qSS_QStock,s,'o','PTransferArtBodega');
           nart:=ModuloBD.qSS_QStock.fieldbyname('nombre').asString;
           s:='insert into Stock_bodega (id_bodega,id_articulo,nombre,cantidad)'
              +' values ('
              + ModuloBD.qSS_QSource.fieldbyname('id_bodega').asstring+','
              + ModuloBD.qSS_QSource.fieldbyname('id_articulo').asstring+','''
              + nart+''','
              + ModuloBD.qSS_Query1.fieldbyname('saldo').asString
              +')';

            PQueryADO(ModuloBD.qSS_QStock,s,'e','PTransferArtBodega');
          end;

      end;

      ModuloBD.qSS_QSource.NEXT;
   end;

    ModuloBD.qSS_QSource.free;
    ModuloBD.qSS_QStock.free;
    ModuloBD.qSS_Query1.free;
end;

Function FnCostoActualArt(id_articulo:integer):real;
var Precio,InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;

begin
       squery:='select max(id_mov) as id_mov, id_articulo from detmovart where id_articulo='
           +IntToStr(id_Articulo) +' group by id_articulo';
       ModuloBD.qSS_QSource.sql.clear;
       ModuloBD.qSS_QSource.sql.add(squery);
       ModuloBD.qSS_QSource.open;
      if (ModuloBD.qSS_QSource.fieldbyname('id_mov').asString<>'') then begin
      squery:='select CostoUnit from detmovart where id_mov='
           +ModuloBD.qSS_QSource.fieldbyname('id_mov').asstring
           +' and id_articulo='+IntToStr(id_Articulo);
       ModuloBD.qSS_QSource.sql.clear;
       ModuloBD.qSS_QSource.sql.add(squery);
       ModuloBD.qSS_QSource.open;
       if ModuloBD.qSS_QSource.fieldbyname('CostoUnit').asFloat >0 then
         FnCostoActualart:=ModuloBD.qSS_QSource.fieldbyname('CostoUnit').asFloat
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
       ModuloBD.qSS_QSource.sql.clear;
       ModuloBD.qSS_QSource.sql.add(squery);
       ModuloBD.qSS_QSource.open;
      if (ModuloBD.qSS_QSource.fieldbyname('id_mov').asString<>'') then begin
      squery:='select CostoUnit from detmovart where id_mov='
           +ModuloBD.qSS_QSource.fieldbyname('id_mov').asstring
           +' and id_articulo='+IntToStr(id_Articulo);
       ModuloBD.qSS_QSource.sql.clear;
       ModuloBD.qSS_QSource.sql.add(squery);
       ModuloBD.qSS_QSource.open;
       if ModuloBD.qSS_QSource.fieldbyname('CostoUnit').asFloat >0 then
         FnCostoActualartparcial:=ModuloBD.qSS_QSource.fieldbyname('CostoUnit').asFloat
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
   FormatSettings.decimalseparator:='.';
   showmessage('ESTA OPERACION NO SE PUEDE DESHACER Y SÓLO DEBE SE EJECUTADA UNA VEZ. POR FAVOR HAGA UN RESPALDO DE LA BD');
   s:='Select * from articulo';
   PQueryADO(ModuloBD.qSS_QStock,s,'o','Edición Artículo:seleccionando max secuencia');
   pbar.max:=ModuloBD.qSS_QStock.recordcount;
   while not ModuloBD.qSS_QStock.eof do begin
    pbar.stepit;
    id_articulo:=ModuloBD.qSS_QStock.fieldbyname('id_articulo').asinteger;
    imp1:=ModuloBD.qSS_QStock.fieldbyname('impuesto1').asFloat/100;
    imp2:=ModuloBD.qSS_QStock.fieldbyname('impuesto2').asFloat/100;
    s:='update detmovart set costounit=costounit/(1+'+FloatToStr(imp1)+'+'
    +FloatToStr(imp2)+')*(1+'+FloatToStr(imp2)+')'
    +' ,Preciounit=costounit'
    +' where id_articulo='+IntToStr(id_articulo);
    ;
    //showmessage(s);
   PQueryADO(ModuloBD.qSS_QTarget,s,'e','Edición Artículo:seleccionando max secuencia');
   ModuloBD.qSS_QStock.next;
   end;
   showmessage('PROCESO TERMINADO');
end;

procedure TFrmUtilitarios.Button7Click(Sender: TObject);
var id_mov,id_articulo:integer;
        costoUnitant,CPP,saldo,stockant,debe,haber,invxcompra:real;
        fid_articulo,s:string;
begin
   FormatSettings.decimalseparator:='.';
   ModuloBD.qSS_QTarget.sql.clear;
    if (art.text<>'') then
      fid_articulo:=' where id_articulo='+art.text
    else fid_articulo:='';
   ModuloBD.qSS_QTarget.sql.add('select * from articulo'+fid_articulo);
   ModuloBD.qSS_QTarget.open;
   pbar.max:=ModuloBD.qSS_QTarget.RecordCount;
   while not ModuloBD.qSS_QTarget.eof do begin
      ModuloBD.qSS_QStock.sql.clear;
      pbar.stepit;
      ModuloBD.qSS_QStock.SQL.add('select * from conversion_unid where id_articulo='
         +ModuloBD.qSS_QTarget.fieldbyname('id_articulo').asstring);
      ModuloBD.qSS_QStock.open;
      invxcompra:=ModuloBD.qSS_QStock.fieldbyname('invxcompra').asFloat;

      ModuloBD.qSS_QStock.sql.clear;
      pbar.stepit;
      s:='update articulo set SUBIDA_CLOUD=0,Precio='
      + n2bd(invxcompra*fnCostoActualart(ModuloBD.qSS_QTarget.fieldbyname('id_articulo').asinteger)/
      (1+ModuloBD.qSS_QTarget.fieldbyname('impuesto2').asinteger/100))
      +' where id_articulo='+ModuloBD.qSS_QTarget.fieldbyname('id_articulo').asstring
      ;
      PQueryADO(ModuloBD.qSS_QStock,s,'e','RS:');
      ModuloBD.qSS_QTarget.NEXT;
   end;
 showmessage('ok');

end;

procedure TFrmUtilitarios.Button8Click(Sender: TObject);
var id_mov,id_proveedor,id_factura:integer;
        costoUnitant,CPP,saldo,stockant,debe,haber,invxcompra:real;
        d,s,t,p,f:string;
begin
   FormatSettings.decimalseparator:='.';
   ModuloBD.qSS_QTarget.sql.clear;
   ModuloBD.qSS_QTarget.sql.add('select count(*) as n from movart where fecha>=''01/01/2003'' and descripcion like ''Factura%''');
   ModuloBD.qSS_QTarget.open;
   pbar.max:=ModuloBD.qSS_QTarget.fieldbyname('n').asInteger;
   ModuloBD.qSS_QTarget.sql.clear;
   ModuloBD.qSS_QTarget.sql.add('select * from movart where fecha>=''01/01/2003'' and descripcion like ''Factura%''');
   ModuloBD.qSS_QTarget.open;
   while not ModuloBD.qSS_QTarget.eof do begin
     pbar.stepit;
      d:=ModuloBD.qSS_QTarget.fieldbyname('descripcion').asstring;
      s:=StrPos(pchar(d),pchar('Proveedor Nº '));
      p:=copy(s,13,length(s)-1);
      id_proveedor:=StrToInt(p);
      t:=StrPos(pchar(d),pchar('Factura Nº '));
      f:=copy(t,11,length(d)-length(s)-10);
      try id_factura:=StrToInt(f)
      except
        f:=copy(t,11,length(d)-length(s)-11);
         id_factura:=StrToInt(f)
      end;
      s:='select * from facturahist'
       +' where nfactura='''+IntToStr(id_factura)+''''
       +' and id_proveedor='+IntToStr(id_proveedor);
      PQueryADO(ModuloBD.qSS_QStock,s,'o','Factura Mov');
      if not (ModuloBD.qSS_QStock.Eof) then
      s:='update facturahist set SUBIDA_CLOUD=0,id_mov='+ModuloBD.qSS_QTarget.fieldbyname('id_mov').asstring
       +' where nfactura='''+IntToStr(id_factura)+''''
       +' and id_proveedor='+IntToStr(id_proveedor)
      else
      s:='update factura set SUBIDA_CLOUD=0,id_mov='+ModuloBD.qSS_QTarget.fieldbyname('id_mov').asstring
       +' where nfactura='''+IntToStr(id_factura)+''''
       +' and id_proveedor='+IntToStr(id_proveedor);
      PQueryADO(ModuloBD.qSS_QStock,s,'e','Factura Mov');
      ModuloBD.qSS_QTarget.NEXT;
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
begin
    FormatSettings.decimalseparator:='.';

    if (id_movf<>0) then
      fid_mov:=' and id_mov<='+intToStr(id_movf)
    else fid_mov:='';
   ModuloBD.qSS_QStock.close;
   ModuloBD.qSS_QSource.close;
   ModuloBD.qSS_QSource.sql.clear;
   ModuloBD.qSS_QSource.sql.add('SELECT ID_ARTICULO,id_bodega,id_mov,id_detmovart,enstock,stockant,cant,debe,haber,saldo,costounit '
   +'FROM DETMOVART'
   +' where id_mov>='+intToStr(id_movi)
   + fid_mov
   +' and id_articulo='+intToStr(id_articulo)
      +' order BY ID_ARTICULO,id_bodega,id_mov,id_detmovart');
   ModuloBD.qSS_QSource.open;
   id_articulo:=ModuloBD.qSS_QSource.fieldbyname('id_articulo').asinteger;
   id_bodega:=ModuloBD.qSS_QSource.fieldbyname('id_bodega').asinteger;
   saldo:=ModuloBD.qSS_QSource.fieldbyname('saldo').asfloat;
   //stockant:=qsource.fieldbyname('stockant').asfloat;
   stockant:=0;
   debe:=ModuloBD.qSS_QSource.fieldbyname('debe').asfloat;
   haber:=ModuloBD.qSS_QSource.fieldbyname('haber').asfloat;
   CostoUnitant:=ModuloBD.qSS_QSource.fieldbyname('CostoUnit').asfloat;
   id_mov:=ModuloBD.qSS_QSource.fieldbyname('id_detmovart').asinteger;
   stock:=ModuloBD.qSS_QSource.fieldbyname('enstock').asfloat;
   //cpp:=FnCostoActualArtParcial(qsource.fieldbyname('id_articulo').asinteger,qsource.fieldbyname('id_mov').asinteger);
   while not ModuloBD.qSS_QSource.eof do begin
   try
   frmutilitarios.pbar.stepit;
   except
   end;
      if (ModuloBD.qSS_QSource.fieldbyname('id_articulo').asinteger<>id_articulo) or
           (ModuloBD.qSS_QSource.fieldbyname('id_bodega').asinteger<>id_bodega) then begin
         id_articulo:=ModuloBD.qSS_QSource.fieldbyname('id_articulo').asinteger;
         id_bodega:=ModuloBD.qSS_QSource.fieldbyname('id_bodega').asinteger;
         CostoUnitant:=ModuloBD.qSS_QSource.fieldbyname('CostoUnit').asfloat;
         saldo:=ModuloBD.qSS_QSource.fieldbyname('saldo').asfloat;
         stockant:=saldo;//qsource.fieldbyname('saldo').asfloat;
         debe:=ModuloBD.qSS_QSource.fieldbyname('debe').asfloat;
         haber:=ModuloBD.qSS_QSource.fieldbyname('haber').asfloat;
         id_mov:=ModuloBD.qSS_QSource.fieldbyname('id_detmovart').asinteger;
         stock:=ModuloBD.qSS_QSource.fieldbyname('enstock').asfloat;
      end
      else begin
      ModuloBD.qSS_QStock.sql.clear;
      s:='update detmovart set saldo=debe-haber+'
      +n2bd(stockant)+',stockant='+n2bd(stockant)
      //+','
      //+' costoUnitant='+n2bd(CostoUnitAnt)+','
      //+ 'CostoUnit='+n2bd(cpp)
       +'where id_articulo='+ModuloBD.qSS_QSource.fieldbyname('id_articulo').asstring
       +' and id_bodega='+ModuloBD.qSS_QSource.fieldbyname('id_bodega').asstring
       +'and id_Detmovart='+ModuloBD.qSS_QSource.fieldbyname('id_detmovart').asstring;
       stockant:=stockant+ModuloBD.qSS_QSource.fieldbyname('debe').asfloat-ModuloBD.qSS_QSource.fieldbyname('haber').asfloat;
      PQueryADO(ModuloBD.qSS_QStock,s,'e','Edición Artículo:seleccionando max secuencia');
        //qstock.execsql;

      end;
      ModuloBD.qSS_QSource.NEXT;
   end;
   ModuloBD.qSS_QStock.close;
   ModuloBD.qSS_QSource.close;


end;

procedure TFrmUtilitarios.bt_recalcula_recetaClick(Sender: TObject);
begin
  if trim(txt_id_receta.text)<>'' then
    ActualizarCostoReceta(txt_id_receta.text);
end;

procedure Actualizareceta(id_receta:string);
var s,tmp, conversion:string;
   CostoPromArt:real; hay_subreceta:boolean;
begin

 //-------------------------------------------------------------------------------------------
 //-----------------actualizar costo de las recetas -----------------------------------------

  s:='select id_receta from receta_ingrediente where id_articulo='+id_receta;
  ModuloBD.qSS4.SQL.clear;
  ModuloBD.qSS4.sql.add(s);
  ModuloBD.qSS4.open;

  ModuloBD.qSS4.first;
  While not ModuloBD.qSS4.Eof do begin
    // ---- actualizar costos de los articulos en la receta -------------------------------
    application.ProcessMessages;
    s:='SELECT id_articulo FROM receta_ingrediente WHERE '
    +' id_receta='+ModuloBD.qSS4.fieldbyname('id_receta').asstring+' and '
    +' id_articulo is not null and '
    +' id_articulo <> ''''';

    ModuloBD.qSS2.SQL.clear;
    ModuloBD.qSS2.sql.Add(s);
    ModuloBD.qSS2.Open;

    While not ModuloBD.qSS2.eof do begin
      s:=' SELECT conversion_unid.RECETAXINV, articulo.precio FROM articulo'
        +' Inner Join conversion_unid ON articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO'
        +' WHERE articulo.ID_ARTICULO = '+ModuloBD.qSS2.fieldbyname('id_articulo').asstring;
      ModuloBD.qSS3.sql.clear;
      ModuloBD.qSS3.sql.add(s);
      ModuloBD.qSS3.open;
      if not ModuloBD.qSS3.eof then
        CostoPromArt:=ModuloBD.qSS3.fieldbyname('precio').asfloat / ModuloBD.qSS3.fieldbyname('recetaxinv').asfloat
      else
        CostoPromArt:=0;

      s:='UPDATE receta_ingrediente SET SUBIDA_CLOUD=0,costo=round(('+ FloatToStr(CostoPromArt)+' * cantidad) ,2) '
      +'WHERE id_articulo='+ModuloBD.qSS2.fieldbyname('id_articulo').asstring+' '
      +' AND id_receta = '+ModuloBD.qSS4.fieldbyname('id_receta').asstring;
      ModuloBD.qSS3.sql.clear;
      ModuloBD.qSS3.sql.add(s);
      ModuloBD.qSS3.execSql;

      ModuloBD.qSS2.next;
    end;

    //-----------------------------actualixzar costos de las sub recetas EN la receta----------

    s:='SELECT id_subreceta FROM receta_ingrediente WHERE id_receta='+ModuloBD.qSS4.fieldbyname('id_receta').asstring+' and id_subreceta is not null and id_subreceta <> ''''';
    ModuloBD.qSS2.SQL.clear;
    ModuloBD.qSS2.sql.Add(s);
    ModuloBD.qSS2.Open;

    While not ModuloBD.qSS2.eof do begin
      s:='SELECT costoporcion FROM subreceta WHERE id_subreceta='+ModuloBD.qSS2.fieldbyname('id_subreceta').asstring;
      ModuloBD.qSS3.sql.clear;
      ModuloBD.qSS3.sql.add(s);
      ModuloBD.qSS3.open;

      if (not ModuloBD.qSS3.eof) and (trim(ModuloBD.qSS3.fieldbyname('costoporcion').asstring)<>'') then begin
        s:='UPDATE receta_ingrediente SET SUBIDA_CLOUD=0,costo=round(('+ ModuloBD.qSS3.fieldbyname('costoporcion').asstring +' * cantidad) ,2) '
        +'WHERE id_receta='+ModuloBD.qSS4.fieldbyname('id_receta').asstring+' AND id_subreceta = '+ModuloBD.qSS2.fieldbyname('id_subreceta').asstring;
        ModuloBD.qSS3.sql.clear;
        ModuloBD.qSS3.sql.add(s);
        ModuloBD.qSS3.execSql;
      end;

      ModuloBD.qSS2.next;
    end;

    //---------------- actualizar el costo de la receta -------------

    s:='SELECT sum(costo) as suma FROM receta_ingrediente WHERE estado=1 and id_receta='+ModuloBD.qSS4.fieldbyname('id_receta').asstring;
    ModuloBD.qSS2.SQL.clear;
    ModuloBD.qSS2.sql.Add(s);
    ModuloBD.qSS2.Open;

    if (not ModuloBD.qSS2.eof) and (trim(ModuloBD.qSS2.fieldbyname('suma').asstring)<>'') then begin
        s:='UPDATE receta SET SUBIDA_CLOUD=0,costoporcion=round(('+ ModuloBD.qSS2.fieldbyname('suma').asstring +'/porciones) ,2) WHERE id_receta='+ModuloBD.qSS4.fieldbyname('id_receta').asstring;
        ModuloBD.qSS3.sql.clear;
        ModuloBD.qSS3.sql.add(s);
        ModuloBD.qSS3.execSql;
    end;

    ModuloBD.qSS4.next;
  end;
  application.ProcessMessages;
end;

procedure ActualizarCostoReceta(id_receta:string);
var s,tmp, conversion:string;
   CostoPromArt:real; hay_subreceta:boolean;
begin

//-------------- actualizar costo de las sub recetas -------------------------------------------

 { s:='select id_subreceta from receta_ingrediente where id_receta='''+id_receta+''' and id_subreceta is not null';
  ModuloBD.qSS4.SQL.clear;
  ModuloBD.qSS4.sql.add(s);
  ModuloBD.qSS4.open;

  hay_subreceta:=false;
  ModuloBD.qSS4.first;
  While not ModuloBD.qSS4.Eof do begin
    hay_subreceta:=true;
    application.ProcessMessages;

    s:='SELECT id_articulo FROM subreceta_ingrediente WHERE '
    +' id_subreceta='+ModuloBD.qSS4.fieldbyname('id_subreceta').asstring+' and '
    +' id_articulo is not null and '
    +' id_articulo <> ''''';

    ModuloBD.qSS2.SQL.clear;
    ModuloBD.qSS2.sql.Add(s);
    ModuloBD.qSS2.Open;

    While not ModuloBD.qSS2.eof do begin
      s:=' SELECT conversion_unid.RECETAXINV, articulo.precio FROM articulo'
        +' Inner Join conversion_unid ON articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO'
        +' WHERE articulo.ID_ARTICULO = '+ModuloBD.qSS2.fieldbyname('id_articulo').asstring;
      ModuloBD.qSS3.sql.clear;
      ModuloBD.qSS3.sql.add(s);
      ModuloBD.qSS3.open;
      if not ModuloBD.qSS3.eof then
        CostoPromArt:=ModuloBD.qSS3.fieldbyname('precio').asfloat / ModuloBD.qSS3.fieldbyname('recetaxinv').asfloat
      else
        CostoPromArt:=0;

      s:='UPDATE subreceta_ingrediente SET costo=round(('+ FloatToStr(CostoPromArt)+' * cantidad) ,2) WHERE id_articulo='+ModuloBD.qSS2.fieldbyname('id_articulo').asstring+' AND id_subreceta = '+ModuloBD.qSS4.fieldbyname('id_subreceta').asstring;
      ModuloBD.qSS3.sql.clear;
      ModuloBD.qSS3.sql.add(s);
      ModuloBD.qSS3.execSql;

      ModuloBD.qSS2.next;
    end;


    ModuloBD.qSS4.next;


  end;   }

  //AKI TIENE KE IR UN CICLO, PQ KEDA EN EL ULTIMO ID_SUBRECETA
  //---------------- actualizar el costo de la receta -------------
{  if hay_subreceta then begin
        s:='select id_subreceta from receta_ingrediente where id_receta='''+id_receta+''' and id_subreceta is not null';
        ModuloBD.qSS4.SQL.clear;
        ModuloBD.qSS4.sql.add(s);
        ModuloBD.qSS4.open;

        while not ModuloBD.qSS4.Eof do begin
              s:='SELECT sum(costo) as suma FROM subreceta_ingrediente WHERE id_subreceta='+ModuloBD.qSS4.fieldbyname('id_subreceta').asstring;
              ModuloBD.qSS2.SQL.clear;
              ModuloBD.qSS2.sql.Add(s);
              ModuloBD.qSS2.Open;

              if (not ModuloBD.qSS2.eof) and (trim(ModuloBD.qSS2.fieldbyname('suma').asstring)<>'') then begin
                      s:='UPDATE subreceta SET costoporcion=round(('+ ModuloBD.qSS2.fieldbyname('suma').asstring +'/porciones) ,2) WHERE id_subreceta='+ModuloBD.qSS4.fieldbyname('id_subreceta').asstring;
                      ModuloBD.qSS3.sql.clear;
                      ModuloBD.qSS3.sql.add(s);
                      ModuloBD.qSS3.execSql;
              end;

              ModuloBD.qSS4.Next;
        end;
  end;    }

 //-------------------------------------------------------------------------------------------
 //-----------------actualizar costo de las recetas -----------------------------------------

  s:='select id_receta from receta where id_receta='''+id_receta+'''';
  ModuloBD.qSS4.SQL.clear;
  ModuloBD.qSS4.sql.add(s);
  ModuloBD.qSS4.open;

  ModuloBD.qSS4.first;
  While not ModuloBD.qSS4.Eof do begin

    // ---- actualizar costos de los articulos en la receta -------------------------------
    application.ProcessMessages;

    s:='SELECT id_articulo FROM receta_ingrediente WHERE '
    +' id_receta='+ModuloBD.qSS4.fieldbyname('id_receta').asstring+' and '
    +' id_articulo is not null and '
    +' id_articulo <> ''''';

    ModuloBD.qSS2.SQL.clear;
    ModuloBD.qSS2.sql.Add(s);
    ModuloBD.qSS2.Open;

    While not ModuloBD.qSS2.eof do begin
      s:=' SELECT conversion_unid.RECETAXINV, articulo.precio FROM articulo'
        +' Inner Join conversion_unid ON articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO'
        +' WHERE articulo.ID_ARTICULO = '+ModuloBD.qSS2.fieldbyname('id_articulo').asstring;
      ModuloBD.qSS3.sql.clear;
      ModuloBD.qSS3.sql.add(s);
      ModuloBD.qSS3.open;
      if not ModuloBD.qSS3.eof then
        CostoPromArt:=ModuloBD.qSS3.fieldbyname('precio').asfloat / ModuloBD.qSS3.fieldbyname('recetaxinv').asfloat
      else
        CostoPromArt:=0;

      s:='UPDATE receta_ingrediente SET SUBIDA_CLOUD=0,costo=round(('+ FloatToStr(CostoPromArt)+' * cantidad) ,2) WHERE id_articulo='+ModuloBD.qSS2.fieldbyname('id_articulo').asstring+' AND id_receta = '+ModuloBD.qSS4.fieldbyname('id_receta').asstring;
      ModuloBD.qSS3.sql.clear;
      ModuloBD.qSS3.sql.add(s);
      ModuloBD.qSS3.execSql;

      ModuloBD.qSS2.next;
    end;

    //-----------------------------actualixzar costos de las sub recetas EN la receta----------

  {  s:='SELECT id_subreceta FROM receta_ingrediente WHERE id_receta='+ModuloBD.qSS4.fieldbyname('id_receta').asstring+' and id_subreceta is not null and id_subreceta <> ''''';
    ModuloBD.qSS2.SQL.clear;
    ModuloBD.qSS2.sql.Add(s);
    ModuloBD.qSS2.Open;

    While not ModuloBD.qSS2.eof do begin
      s:='SELECT costoporcion FROM subreceta WHERE id_subreceta='+ModuloBD.qSS2.fieldbyname('id_subreceta').asstring;
      ModuloBD.qSS3.sql.clear;
      ModuloBD.qSS3.sql.add(s);
      ModuloBD.qSS3.open;

      if (not ModuloBD.qSS3.eof) and (trim(ModuloBD.qSS3.fieldbyname('costoporcion').asstring)<>'') then begin
        s:='UPDATE receta_ingrediente SET SUBIDA_CLOUD=0,costo=round(('+ ModuloBD.qSS3.fieldbyname('costoporcion').asstring +' * cantidad) ,2) WHERE id_receta='+ModuloBD.qSS4.fieldbyname('id_receta').asstring+' AND id_subreceta = '+ModuloBD.qSS2.fieldbyname('id_subreceta').asstring;
        ModuloBD.qSS3.sql.clear;
        ModuloBD.qSS3.sql.add(s);
        ModuloBD.qSS3.execSql;
      end;

      ModuloBD.qSS2.next;
    end;  }

    //---------------- actualizar el costo de la receta -------------

    s:='SELECT sum(costo) as suma FROM receta_ingrediente WHERE id_receta='+ModuloBD.qSS4.fieldbyname('id_receta').asstring;
    ModuloBD.qSS2.SQL.clear;
    ModuloBD.qSS2.sql.Add(s);
    ModuloBD.qSS2.Open;

    if (not ModuloBD.qSS2.eof) and (trim(ModuloBD.qSS2.fieldbyname('suma').asstring)<>'') then begin
        s:='UPDATE receta SET SUBIDA_CLOUD=0,costoporcion=round(('+ ModuloBD.qSS2.fieldbyname('suma').asstring +'/porciones) ,2) WHERE id_receta='+ModuloBD.qSS4.fieldbyname('id_receta').asstring;
        ModuloBD.qSS3.sql.clear;
        ModuloBD.qSS3.sql.add(s);
        ModuloBD.qSS3.execSql;
    end;

    ModuloBD.qSS4.next;
  end;


  application.ProcessMessages;
end;



Procedure DetmovartenStock(id_articulo,id_movi,id_movf:integer);
var id_bodega,id_boddestino,mov,id_mov,id_bodorigen,id_tipo, el_articulo:integer;
        preciounit,costoUnitant,precio,CPP,cant,saldo,invxcompra,stock,stockant,saldoant,debe,haber, ultimo_precio:real;
        s,fid_mov,vPrecioUnit,bdestino,borigen:string;
  imp2,campo_preciounit_anterior:real;
  conversion, impuesto2:integer;
begin
    el_articulo:=id_articulo;

    FormatSettings.decimalseparator:='.';

    if (id_movf<>0) then
      fid_mov:=' and D.id_mov<='+intToStr(id_movf)
    else fid_mov:='';
   ModuloBD.qSS_QStock.close;
   ModuloBD.qSS_QSource.close;


   ModuloBD.qSS_QSource.sql.clear;
   ModuloBD.qSS_QSource.sql.add('SELECT M.tipo,D.bdestino,D.borigen,ID_ARTICULO,id_bodega,D.id_mov,id_detmovart,D.mov, '
   +' D.id_bodorigen,D.id_boddestino,D.enstock,stockant,cant,debe,haber,saldo,costounit,preciounit '
   +' FROM DETMOVART D,MOVART M'
   +' where D.id_mov=M.id_mov and D.id_mov>='+intToStr(id_movi)
   + fid_mov
   +' and id_articulo='+intToStr(id_articulo)+' and M.tipo = 8 order by id_mov desc');
   ModuloBD.qSS_QSource.open;

   if not ModuloBD.qSS_QSource.Eof then
      id_movi:=ModuloBD.qSS_QSource.fieldbyname('id_mov').asinteger;

   ModuloBD.qSS_QSource.Close;

   ModuloBD.qSS_QSource.sql.clear;
   ModuloBD.qSS_QSource.sql.add('SELECT M.tipo,D.bdestino,D.borigen,ID_ARTICULO,id_bodega,D.id_mov,id_detmovart,D.mov, '
   +' D.id_bodorigen,D.id_boddestino,D.enstock,stockant,cant,debe,haber,saldo,costounit,preciounit '
   +' FROM DETMOVART D,MOVART M'
   +' where D.id_mov=M.id_mov and D.id_mov>='+intToStr(id_movi)
   + fid_mov
   +' and id_articulo='+intToStr(id_articulo)
   +' order BY id_mov,id_bodega,id_detmovart');
   ModuloBD.qSS_QSource.open;                         //corregir tipo 3, consumpo directo

   id_articulo:=ModuloBD.qSS_QSource.fieldbyname('id_articulo').asinteger;
   id_bodega:=ModuloBD.qSS_QSource.fieldbyname('id_bodega').asinteger;
   saldo:=ModuloBD.qSS_QSource.fieldbyname('saldo').asfloat;
   stockant:=ModuloBD.qSS_QSource.fieldbyname('stockant').asfloat;
   //stockant:=saldo;
   bdestino:=ModuloBD.qSS_QSource.fieldbyname('bdestino').asstring;
   borigen:=ModuloBD.qSS_QSource.fieldbyname('borigen').asstring;
   debe:=ModuloBD.qSS_QSource.fieldbyname('debe').asfloat;
   haber:=ModuloBD.qSS_QSource.fieldbyname('haber').asfloat;
   CostoUnitant:=ModuloBD.qSS_QSource.fieldbyname('CostoUnit').asfloat;
   id_mov:=-1;
   stock:=ModuloBD.qSS_QSource.fieldbyname('enstock').asfloat;
   //stock:=qsource.fieldbyname('saldo').asfloat;
   cpp:=CostoUnitant;
   ModuloBD.qSS_QSource.next;
   saldoant:=0;

   s:='select impuesto2 from articulo where id_articulo='+intTostr(id_articulo);
   PQueryADO(ModuloBD.qSS_Qimp,s,'o','Edición Artículo');

   if not ModuloBD.qSS_Qimp.eof then
     imp2:=ModuloBD.qSS_Qimp.fieldbyname('impuesto2').asfloat/100
   else
     imp2:=0;



   while not ModuloBD.qSS_QSource.eof do begin
      ModuloBD.qSS_QStock.sql.clear;
      bdestino:=ModuloBD.qSS_QSource.fieldbyname('bdestino').asstring;
      borigen:=ModuloBD.qSS_QSource.fieldbyname('borigen').asstring;



      if borigen='PRODUCCION' then begin
        s:=' select id_receta from articulo where id_articulo='+ModuloBD.qSS_QSource.fieldbyname('id_articulo').asstring;
        PQueryADO(ModuloBD.qSS_Qwork,s,'o','buscando costo receta');
        if not ModuloBD.qSS_Qwork.eof then begin
           //ActualizarCostoReceta(modulobd.qwork.fieldbyname('id_receta').asstring);
          preciounit:=ModuloBD.qSS_QSource.fieldbyname('Preciounit').asfloat; // ya no se actualizara la historia pasada con el costo actual de la receta, decidido en oh salad
        end else
          preciounit:=ModuloBD.qSS_QSource.fieldbyname('Preciounit').asfloat;
      end else
        preciounit:=ModuloBD.qSS_QSource.fieldbyname('Preciounit').asfloat;

      debe:=ModuloBD.qSS_QSource.fieldbyname('debe').asfloat;
      haber:=ModuloBD.qSS_QSource.fieldbyname('haber').asfloat;
      mov:=ModuloBD.qSS_QSource.fieldbyname('mov').asinteger;
      id_bodorigen:=ModuloBD.qSS_QSource.fieldbyname('id_bodorigen').asinteger;
      id_boddestino:=ModuloBD.qSS_QSource.fieldbyname('id_boddestino').asinteger;

      stockant:=stock;
      cant:=ModuloBD.qSS_QSource.fieldbyname('cant').asfloat;
      id_tipo:=ModuloBD.qSS_QSource.fieldbyname('tipo').asinteger;


      id_mov:=ModuloBD.qSS_QSource.fieldbyname('id_mov').asinteger;
      saldo:=saldo+ModuloBD.qSS_QSource.fieldbyname('debe').asfloat-ModuloBD.qSS_QSource.fieldbyname('haber').asfloat;
      if (id_bodorigen=0) or (id_boddestino=0) or (borigen='REBJ.PRODUCCION') then begin
        stock:=stock+ModuloBD.qSS_QSource.fieldbyname('debe').asfloat-ModuloBD.qSS_QSource.fieldbyname('haber').asfloat;
      end
      else if ((bdestino='CIERRE PERIODO')  or (borigen='CIERRE PERIODO'))and (id_mov=ModuloBD.qSS_QSource.fieldbyname('id_mov').asinteger) then begin    //CIERRE PERIODO
        saldo:=ModuloBD.qSS_QSource.fieldbyname('saldo').asfloat;
        //Stock:=stock+qsource.fieldbyname('cant').asfloat;
        Stock:=Stock;
        debe:=cant;
        cpp:=CostoUnitant;
      end else if ((bdestino='CIERRE PERIODO') or (borigen='CIERRE PERIODO')) and (id_mov<>ModuloBD.qSS_QSource.fieldbyname('id_mov').asinteger) then begin    //CIERRE PERIODO
        saldo:=ModuloBD.qSS_QSource.fieldbyname('cant').asfloat;
        Stock:=stock+saldo;
        debe:=cant;
        cpp:=CostoUnitant;
      end else begin
        if id_tipo <> TRANSFERENCIA then
          Stock:=stock+ModuloBD.qSS_QSource.fieldbyname('cant').asfloat;
      end;

      s:='select * from conversion_unid where id_articulo='
            +InttoStr(id_articulo);
      PQueryADO(ModuloBD.qSS_QStock,s,'o','Edición Artículo:seleccionando max secuencia');
      invxcompra:=ModuloBD.qSS_QStock.fieldbyname('invxcompra').asFloat;

      if (stock <> 0) then
           if (stockant<=0) then begin

             case id_tipo of

               TMA_FACTURA, TMA_GUIA:
                               begin
                                 vprecioUnit:='';
                                 cpp:=ModuloBD.qSS_QSource.fieldbyname('Preciounit').asfloat * (1+imp2);
                               end;
               TMA_PRODUCCION: begin
                                If (borigen='PRODUCCION') then begin
                                  vprecioUnit:='';
                                end;

                                If (borigen='REBJ.PRODUCCION') then begin
                                  vprecioUnit:='';
                                end;
                              end;
               else begin
                      vprecioUnit:='';
                    end;

             end;
           end else
              case id_tipo of
              TRANSFERENCIA,10: begin
                             vprecioUnit:=' ,PrecioUnit= '+n2bd(cpp/(1+imp2));
                             PrecioUnit:=cpp/(1+imp2);
                             end;

              TMA_PRODUCCION: begin
                                If (borigen='PRODUCCION') then begin
                                  vprecioUnit:='';
                                end;

                                If (borigen='REBJ.PRODUCCION') then begin
                                  vprecioUnit:='';
                                end;
                              end;

              NOTA_DEBITO_CANT: begin
                             //vprecioUnit:=' ,PrecioUnit= '+n2bd(cpp);
                             vprecioUnit:=' ,PrecioUnit= '+n2bd(campo_preciounit_anterior);
                             PrecioUnit:=cpp;

                             //         cpp:=(stockant*cpp+(preciounit*(1+imp2))*cant)/stock;
                             end;
              NOTA_CREDITO_PREC, NOTA_CREDITO_CANT,NOTA_CREDITO_AMBAS: begin
                              vprecioUnit:='';
                              cpp:=(stockant*cpp+(preciounit*(1+imp2))*cant)/stock;
                             end;
              NOTA_DEBITO_PREC: begin
                              vprecioUnit:='';
                              cpp:=(stockant*cpp+(preciounit*(1+imp2))*cant)/stock;
                             end;
              NOTA_AJUSTE_CANT: begin
                              //Segun nueva formula no hacer nada si es un ajuste de bodega 25/04/2008 - Alex.
                              //vprecioUnit:=' ,PrecioUnit= '+n2bd(campo_preciounit_anterior); //Linea aterior a la fecha antes mencionada
                              vprecioUnit:='';
                              //vprecioUnit:=' ,PrecioUnit= '+n2bd(cpp);
                              //PrecioUnit:=cpp;
                             end;
              NOTA_AJUSTE_PREC: begin
                              vprecioUnit:=' ,PrecioUnit= '+n2bd(campo_preciounit_anterior);
                              cpp:=(stockant*cpp+(preciounit*(1+imp2))*cant)/stock;
                             end;
              TMA_CONSUMO_DIRECTO: begin
                              vprecioUnit:=' ,PrecioUnit= '+n2bd(campo_preciounit_anterior);
                              //cpp:=(stockant*cpp+(preciounit*(1+imp2))*cant)/stock;
                             end;
              else         begin
                              //cpp:=(stockant*cpp+preciounit*(debe-haber))/stock; //antes
                              if ((bdestino<>'CIERRE PERIODO')  and (borigen<>'CIERRE PERIODO')) then begin
                                vprecioUnit:='';
                                cpp:=(stockant*cpp+(preciounit*(1+imp2))*(debe-haber))/stock;   // despues del 2006-12-19
                              end;
                           end;
              end;
      s:='update detmovart set enstock='+n2bd(stock)
      + ' , CostoUnit='+n2bd(cpp)
      + vPrecioUnit
      +' where id_articulo='+ModuloBD.qSS_QSource.fieldbyname('id_articulo').asstring
      +' and id_bodega='+ModuloBD.qSS_QSource.fieldbyname('id_bodega').asstring
      +' and id_Detmovart='+ModuloBD.qSS_QSource.fieldbyname('id_detmovart').asstring;

      if (bdestino<>'CIERRE PERIODO') and (id_tipo <> NOTA_AJUSTE_CANT)  then //validación agregada cuando es NOTA_AJUSTE_CANT, que no haga nada 25/04/2008 - Alex
        PQueryADO(ModuloBD.qSS_QStock,s,'e','Edición Artículo:seleccionando max secuencia');

      stockant:=stockant+ModuloBD.qSS_QSource.fieldbyname('debe').asfloat-ModuloBD.qSS_QSource.fieldbyname('haber').asfloat;
      saldoant:=saldo;
      campo_preciounit_anterior:=ModuloBD.qSS_QSource.fieldbyname('preciounit').asfloat;
      CostoUnitant:=ModuloBD.qSS_QSource.fieldbyname('CostoUnit').asfloat;

      ModuloBD.qSS_QSource.NEXT;
   end;


   s:='update articulo set SUBIDA_CLOUD=0,Precio='''+n2BD(cpp)+''' where id_articulo='+ intTostr(el_articulo);
   PQueryADO(ModuloBD.qSS_QStock,s,'e','Edición Artículo:seleccionando max secuencia');


   s:=' SELECT `conversion_unid`.`INVXCOMPRA`, articulo.impuesto2 FROM `articulo` '
     +' Inner Join `conversion_unid` ON `articulo`.`ID_ARTICULO` = `conversion_unid`.`ID_ARTICULO`'
     +' WHERE `articulo`.`ID_ARTICULO` =  '''+intTostr(el_articulo)+'''';

   PQueryADO(ModuloBD.qSS_QStock,s,'o','Edición Artículo:seleccionando max secuencia');
   if not ModuloBD.qSS_QStock.eof then begin
     conversion:=ModuloBD.qSS_QStock.fieldbyname('invxcompra').asinteger;
     impuesto2:=ModuloBD.qSS_QStock.fieldbyname('impuesto2').asinteger;
   end else begin
     conversion:=1;
     impuesto2:=0;
   end;

   //esta linea la copiare en el ingreso de factura, ya que se decidio eliminar este procedimiento,
   //al ingresar nuevas facturas, al editarlas... que haga el recalculo. 28/04/2008. Alex.
   Stock_bodegaArt(id_articulo);

end;
Procedure DetmovartArtStock(id_articulo,id_movi,id_movf:integer);
var id_bodega,id_boddestino,mov,id_mov,id_bodorigen:integer;
        preciounit,costoUnitant,precio,CPP,saldo,stock,stockant,debe,haber:real;
        s,fid_mov,vPrecioUnit,bdestino,borigen, periodo, el_stock,
        stock_bodegas, ultimo_id_detmovart, ultimo_saldo, diferencia:string;
  costo:real;
begin

    FormatSettings.decimalseparator:='.';
    if (id_movf<>0) then
      fid_mov:=' and id_mov<='+intToStr(id_movf)
    else fid_mov:='';
   ModuloBD.qSS_QStock.close;
   ModuloBD.qSS_QSource.close;

   //--------
   // actualizar los campos enstock del cierre de periodo del articulo en la detmovart

   ModuloBD.qSS_QSource.sql.clear;
   ModuloBD.qSS_QSource.sql.add(' SELECT id_periodo from periodo where id_mov='+intToStr(id_movi));
   ModuloBD.qSS_QSource.open;
   If not ModuloBD.qSS_QSource.eof then
     if trim(ModuloBD.qSS_QSource.fieldbyname('id_periodo').asstring) <> '' then
       periodo:=ModuloBD.qSS_QSource.fieldbyname('id_periodo').asstring
     else begin
       ModuloBD.qSS_QSource.sql.clear;
       ModuloBD.qSS_QSource.sql.add(' SELECT max(id_periodo) as id_periodo from periodo');
       ModuloBD.qSS_QSource.open;

       If not ModuloBD.qSS_QSource.eof then
         if trim(ModuloBD.qSS_QSource.fieldbyname('id_periodo').asstring) <> '' then
           periodo:=ModuloBD.qSS_QSource.fieldbyname('id_periodo').asstring
         else
           periodo:='1';
     end

   else begin
     ModuloBD.qSS_QSource.sql.clear;
     ModuloBD.qSS_QSource.sql.add(' SELECT max(id_periodo) as id_periodo from periodo');
     ModuloBD.qSS_QSource.open;

     If not ModuloBD.qSS_QSource.eof then
       if trim(ModuloBD.qSS_QSource.fieldbyname('id_periodo').asstring) <> '' then
         periodo:=ModuloBD.qSS_QSource.fieldbyname('id_periodo').asstring
       else
         periodo:='1';
   end;


   ModuloBD.qSS_QSource.sql.clear;
   ModuloBD.qSS_QSource.sql.add(' SELECT sfinal from rptstockper where id_articulo='+intToStr(id_articulo)+' and '
                  +' id_periodo='+periodo);
   ModuloBD.qSS_QSource.open;

   If not ModuloBD.qSS_QSource.eof then
     if trim(ModuloBD.qSS_QSource.fieldbyname('sfinal').asstring) <> '' then
       el_stock:=ModuloBD.qSS_QSource.fieldbyname('sfinal').asstring
     else
       el_stock:='0'
   else begin
     ModuloBD.qSS_QSource.sql.clear;
     ModuloBD.qSS_QSource.sql.add(' SELECT sinicial from articulo where id_articulo='+intToStr(id_articulo));
     ModuloBD.qSS_QSource.open;

     if not ModuloBD.qSS_QSource.eof then
       el_stock:=ModuloBD.qSS_QSource.fieldbyname('sinicial').asstring
     else
       el_stock:='0';
   end;



   ModuloBD.qSS_QSource.sql.clear;
   ModuloBD.qSS_QSource.sql.add(' SELECT * from detmovart where id_articulo='+intToStr(id_articulo)+' and '
                  +' id_mov='+intToStr(id_movi)+' order by id_bodega');
   ModuloBD.qSS_QSource.open;

   if not ModuloBD.qSS_QSource.eof then begin
     //el_stock:=qsource.fieldbyname('enstock').asstring;
     stock_bodegas:='0.0';

     while not ModuloBD.qSS_QSource.eof do begin
       stock_bodegas:=Format('%12.2f',[strToFloat(stock_bodegas) + ModuloBD.qSS_QSource.fieldbyname('saldo').asfloat]);
       ModuloBD.qSS_QStock.sql.clear;
       ModuloBD.qSS_QStock.sql.add('update detmovart set enstock='''+el_stock+''' '
       +' where id_detmovart='+ModuloBD.qSS_QSource.fieldbyname('id_detmovart').asstring);
       ModuloBD.qSS_QStock.execsql;

       ultimo_id_detmovart:=ModuloBD.qSS_QSource.fieldbyname('id_detmovart').asstring;
       ultimo_saldo:=ModuloBD.qSS_QSource.fieldbyname('saldo').asstring;

       ModuloBD.qSS_QSource.next;
     end;

     diferencia:=Format('%12.2f',[strtoFloat(el_stock) - strToFloat(stock_bodegas) + strtoFloat(ultimo_saldo)]);
     ModuloBD.qSS_QStock.sql.clear;
     ModuloBD.qSS_QStock.sql.add('update detmovart set saldo='''+diferencia+''', cant='''+diferencia+''' where id_detmovart='+ultimo_id_detmovart);
     ModuloBD.qSS_QStock.execsql;
   end;

   //---------------------------------------

   ModuloBD.qSS_QSource.sql.clear;
   ModuloBD.qSS_QSource.sql.add('SELECT bdestino,borigen,ID_ARTICULO,id_bodega,'
   +' id_mov,id_detmovart,mov,id_bodorigen,id_boddestino,enstock,stockant,cant,debe,haber,saldo,costounit,preciounit '
   +' FROM DETMOVART'
   +' where id_mov>='+intToStr(id_movi)
   + fid_mov
   +' and id_articulo='+intToStr(id_articulo)
   +' order BY id_bodega,id_mov,id_detmovart');
   ModuloBD.qSS_QSource.open;
   id_articulo:=ModuloBD.qSS_QSource.fieldbyname('id_articulo').asinteger;
   id_bodega:=ModuloBD.qSS_QSource.fieldbyname('id_bodega').asinteger;
   saldo:=ModuloBD.qSS_QSource.fieldbyname('saldo').asfloat;
   stockant:=ModuloBD.qSS_QSource.fieldbyname('stockant').asfloat;
   bdestino:=ModuloBD.qSS_QSource.fieldbyname('bdestino').asstring;
   borigen:=ModuloBD.qSS_QSource.fieldbyname('borigen').asstring;
   debe:=ModuloBD.qSS_QSource.fieldbyname('debe').asfloat;
   haber:=ModuloBD.qSS_QSource.fieldbyname('haber').asfloat;
   CostoUnitant:=ModuloBD.qSS_QSource.fieldbyname('CostoUnit').asfloat;
   id_mov:=-1;

   stock:=ModuloBD.qSS_QSource.fieldbyname('enstock').asfloat;
   stockant:=stock;

   cpp:=CostoUnitant;
   ModuloBD.qSS_QSource.next;
   while not ModuloBD.qSS_QSource.eof do begin

      ModuloBD.qSS_QStock.sql.clear;
      bdestino:=ModuloBD.qSS_QSource.fieldbyname('bdestino').asstring;
      borigen:=ModuloBD.qSS_QSource.fieldbyname('borigen').asstring;
      debe:=ModuloBD.qSS_QSource.fieldbyname('debe').asfloat;
      haber:=ModuloBD.qSS_QSource.fieldbyname('haber').asfloat;
      mov:=ModuloBD.qSS_QSource.fieldbyname('mov').asinteger;
      id_bodorigen:=ModuloBD.qSS_QSource.fieldbyname('id_bodorigen').asinteger;
      id_boddestino:=ModuloBD.qSS_QSource.fieldbyname('id_boddestino').asinteger;
      preciounit:=ModuloBD.qSS_QSource.fieldbyname('Preciounit').asfloat;
      stockant:=stock;

      if(id_bodega<>ModuloBD.qSS_QSource.fieldbyname('id_bodega').asinteger) then
        saldo:=ModuloBD.qSS_QSource.fieldbyname('cant').asfloat
      else
        saldo:=saldo+ModuloBD.qSS_QSource.fieldbyname('debe').asfloat-ModuloBD.qSS_QSource.fieldbyname('haber').asfloat;

      id_bodega:=ModuloBD.qSS_QSource.fieldbyname('id_bodega').asinteger;
      id_mov:=ModuloBD.qSS_QSource.fieldbyname('id_mov').asinteger;

      if (id_bodorigen=0) or (id_boddestino=0)then
        stock:=stock+ModuloBD.qSS_QSource.fieldbyname('debe').asfloat-ModuloBD.qSS_QSource.fieldbyname('haber').asfloat;
      if ((bdestino='CIERRE PERIODO')  or (borigen='CIERRE PERIODO'))and (id_mov=ModuloBD.qSS_QSource.fieldbyname('id_mov').asinteger) then begin    //CIERRE PERIODO
        saldo:=ModuloBD.qSS_QSource.fieldbyname('cant').asfloat;
        Stock:=stock+ModuloBD.qSS_QSource.fieldbyname('cant').asfloat;
      end;
      if ((bdestino='CIERRE PERIODO') or (borigen='CIERRE PERIODO')) and (id_mov<>ModuloBD.qSS_QSource.fieldbyname('id_mov').asinteger) then begin    //CIERRE PERIODO
        saldo:=ModuloBD.qSS_QSource.fieldbyname('cant').asfloat;
        Stock:=stock+saldo;
      end;

     s:='SELECT precio FROM articulo WHERE ID_ARTICULO='+ FrmUtilitarios.art.Text;
     PQueryADO(ModuloBD.qSS_QStock,s,'o','Factura Mov');


costo:=ModuloBD.qSS_QStock.fieldbyname('precio').asfloat;
s:='Update rptstockper set costo='+FloatToStr(costo)
+' where id_articulo='+ FrmUtilitarios.art.Text
+' and id_periodo='+ FrmUtilitarios.idp.text;
PQueryADO(ModuloBD.qSS_QStock,s,'e','Factura Mov');

//showmessage(FloatToStr(costo));



showmessage('Detalle de movimiento corregido');

end;
end;

procedure TFrmUtilitarios.Button11Click(Sender: TObject);
var vBDestino,vBOrigen,s,squery,invxcompra,id_bodega,id_centroingreso,unidad:string;
    id_articulo,id_mov,n:integer;
    cant,neto,SaldoArt,costoart,PUnitCompra,TSaldoArt,TSaldoartAnt,CostoArtAnt,StockArtant,cant_articulo,vaimp1,vaimp2:real;
begin
       s:='select count (*) as n from facturahist f, detalle_facturahist df where df.id_factura=f.id_factura'
       +' and f.fecha>=''05/01/2003'''
       ;
       PQueryADO(ModuloBD.qSS_QStock,s,'o','Factura Mov');
       n:=ModuloBD.qSS_QStock.fieldbyname('n').asinteger;
       pbar.max:=n;

       s:='select  id_mov,bdestino,borigen  from movart where fecha>=''05/01/2003'''
        +' and descripcion like ''Factura%'''
       ;
       PQueryADO(ModuloBD.qSS_QStock,s,'o','Factura Mov');

       while not ModuloBD.qSS_QStock.eof do begin
          pbar.stepit;
          id_mov:=ModuloBD.qSS_QStock.fieldbyname('id_mov').asinteger;
          s:='delete from detmovart where id_mov='+intTostr(id_mov);
          PQueryADO(ModuloBD.qSS_QTarget,s,'e','Factura Mov');
          ModuloBD.qSS_QStock.next;
       end;
       s:='select f.id_mov,df.id_articulo,df.cantidad,df.precio,df.imp1,df.imp2 from '
       +' facturahist f, detalle_facturahist df where df.id_factura=f.id_factura'
       +' and f.fecha>=''05/01/2003'''
       ;
       PQueryADO(ModuloBD.qSS_QStock,s,'o','Factura Mov');
       while not ModuloBD.qSS_QStock.eof do begin
          pbar.stepit;
          id_mov:=ModuloBD.qSS_QStock.fieldbyname('id_mov').asinteger;
          id_articulo:=ModuloBD.qSS_QStock.fieldbyname('id_articulo').asinteger;

          s:='select invxcompra,id_unid_inventario from conversion_unid where '
          + 'id_articulo =' +  IntToStr(id_articulo);
          PQueryADO(ModuloBD.qSS_QTarget,s,'o','Factura Mov');

          invxcompra:=ModuloBD.qSS_QTarget.fieldbyname('invxcompra').asstring;
          unidad:=ModuloBD.qSS_QTarget.fieldbyname('id_unid_inventario').AsString;

          s:='select id_bodega,impuesto1, impuesto2 from articulo where '
          + 'id_articulo =' +  IntToStr(id_articulo);
          PQueryADO(ModuloBD.qSS_QTarget,s,'o','Factura Mov');
          id_bodega:=ModuloBD.qSS_QTarget.fieldbyname('id_bodega').asstring;

          s:='select nombre from bodega where '
          + 'id_bodega =' +  id_bodega;
          PQueryADO(ModuloBD.qSS_QTarget,s,'o','Factura Mov');
          vBDestino:= ModuloBD.qSS_QTarget.fieldbyname('nombre').asstring;

          id_centroIngreso:='1';

          cant_articulo:=StrToFloat(ModuloBD.qSS_QStock.fieldbyname('cantidad').asString)*StrToFloat(InvXCompra);
          SaldoArt:=Cant_ARticulo; //CantFnSaldoArtBod(id_articulo,StrToInt(id_bodega))
          StockArtant:=0;//FnSaldoArtBod(id_articulo,StrToInt(id_bodega));
          CostoArtAnt:=0;//FnCostoActualArt(id_articulo);
          TSaldoartAnt:=0;//FnSaldoArt(id_articulo);
          if (TSaldoArtAnt<0) then TSaldoArtAnt:=0;
          TSaldoArt:=TSaldoArtAnt+Cant_articulo;

          id_mov:=ModuloBD.qSS_QStock.fieldbyname('id_mov').asinteger;
          cant:=ModuloBD.qSS_QStock.fieldbyname('cantidad').asFloat;
          neto:=ModuloBD.qSS_QStock.fieldbyname('Precio').asFloat;
          vaimp1:=ModuloBD.qSS_QStock.fieldbyname('imp1').asfloat;
          vaimp2:=ModuloBD.qSS_QStock.fieldbyname('imp2').asfloat;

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
         +Format('%12.2f',[saldoArt])+','
         +n2bd(cant_articulo)+','
         +'0,'
         +Format('%12.2f',[SaldoARt*Costoart])+','
         +Format('%12.2f',[CostoArtant])+','
         +Format('%12.2f',[CostoArt])+','
         +Format('%12.2f',[StockArtant])+','
         +ID_BODEGA+','
         +id_centroIngreso+',''COMPRA PROVEEDOR'','''
         + vBDestino+''''
         +')';
         PQueryADO(ModuloBD.qSS_Query1,squery,'e','FormEOrd: ingresando detalle movimientos articulos');
         squery:='update articulo set SUBIDA_CLOUD=0,precio='
         + n2bd(CostoArt*StrToFloat(InvXCompra)/(1+vaimp1+vaimp2))
         +' where id_articulo='+IntToStr(id_articulo);
         PQueryADO(ModuloBD.qSS_Query1,squery,'e','FormEOrd: ingresando detalle movimientos articulos');
       ModuloBD.qSS_QStock.next;

       end;
       //FACTURAS ACTUALES
       s:='select f.id_mov,df.id_articulo,df.cantidad,df.precio,df.imp1,df.imp2 from '
       +' factura f, detalle_factura df where df.id_factura=f.id_factura'
       +' and f.fecha>=''05/01/2003'''
       ;
       PQueryADO(ModuloBD.qSS_QStock,s,'o','Factura Mov');
       while not ModuloBD.qSS_QStock.eof do begin
          pbar.stepit;
          id_mov:=ModuloBD.qSS_QStock.fieldbyname('id_mov').asinteger;
          id_articulo:=ModuloBD.qSS_QStock.fieldbyname('id_articulo').asinteger;

          s:='select invxcompra,id_unid_inventario from conversion_unid where '
          + 'id_articulo =' +  IntToStr(id_articulo);
          PQueryADO(ModuloBD.qSS_QTarget,s,'o','Factura Mov');

          invxcompra:=ModuloBD.qSS_QTarget.fieldbyname('invxcompra').asstring;
          unidad:=ModuloBD.qSS_QTarget.fieldbyname('id_unid_inventario').AsString;

          s:='select id_bodega,impuesto1, impuesto2 from articulo where '
          + 'id_articulo =' +  IntToStr(id_articulo);
          PQueryADO(ModuloBD.qSS_QTarget,s,'o','Factura Mov');
          id_bodega:=ModuloBD.qSS_QTarget.fieldbyname('id_bodega').asstring;

          s:='select nombre from bodega where '
          + 'id_bodega =' +  id_bodega;
          PQueryADO(ModuloBD.qSS_QTarget,s,'o','Factura Mov');
          vBDestino:= ModuloBD.qSS_QTarget.fieldbyname('nombre').asstring;

          id_centroIngreso:='1';

          cant_articulo:=StrToFloat(ModuloBD.qSS_QStock.fieldbyname('cantidad').asString)*StrToFloat(InvXCompra);
          SaldoArt:=Cant_ARticulo; //CantFnSaldoArtBod(id_articulo,StrToInt(id_bodega))
          StockArtant:=0;//FnSaldoArtBod(id_articulo,StrToInt(id_bodega));
          CostoArtAnt:=0;//FnCostoActualArt(id_articulo);
          TSaldoartAnt:=0;//FnSaldoArt(id_articulo);
          if (TSaldoArtAnt<0) then TSaldoArtAnt:=0;
          TSaldoArt:=TSaldoArtAnt+Cant_articulo;

          id_mov:=ModuloBD.qSS_QStock.fieldbyname('id_mov').asinteger;
          cant:=ModuloBD.qSS_QStock.fieldbyname('cantidad').asFloat;
          neto:=ModuloBD.qSS_QStock.fieldbyname('Precio').asFloat;
          vaimp1:=ModuloBD.qSS_QStock.fieldbyname('imp1').asfloat;
          vaimp2:=ModuloBD.qSS_QStock.fieldbyname('imp2').asfloat;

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
         +Format('%12.2f',[saldoArt])+','
         +n2bd(cant_articulo)+','
         +'0,'
         +Format('%12.2f',[SaldoARt*Costoart])+','
         +Format('%12.2f',[CostoArtant])+','
         +Format('%12.2f',[CostoArt])+','
         +Format('%12.2f',[StockArtant])+','
         +ID_BODEGA+','
         +id_centroIngreso+',''COMPRA PROVEEDOR'','''
         + vBDestino+''''
         +')';
         PQueryADO(ModuloBD.qSS_Query1,squery,'e','FormEOrd: ingresando detalle movimientos articulos');
         squery:='update articulo set SUBIDA_CLOUD=0,precio='
         + n2bd(CostoArt*StrToFloat(InvXCompra)/(1+vaimp1+vaimp2))
         +' where id_articulo='+IntToStr(id_articulo);
         PQueryADO(ModuloBD.qSS_Query1,squery,'e','FormEOrd: ingresando detalle movimientos articulos');
       ModuloBD.qSS_QStock.next;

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
       +' and f.fecha>=''01/01/2003'' and id_mov<>'''''
       ;
       PQueryADO(ModuloBD.qSS_QStock,s,'o','Factura Mov');
       pbar.max:=ModuloBD.qSS_QStock.recordcount;
       while not ModuloBD.qSS_QStock.eof do begin
          pbar.stepit;
          id_mov:=ModuloBD.qSS_QStock.fieldbyname('id_mov').asinteger;
          id_articulo:=ModuloBD.qSS_QStock.fieldbyname('id_articulo').asinteger;
          neto:=ModuloBD.qSS_QStock.fieldbyname('precio').asFloat*(1+ModuloBD.qSS_QStock.fieldbyname('impuesto2').asinteger/100);
          s:='update detmovart set preciounit='+ n2bd(neto) +' where id_mov='+intToStr(id_mov)
           +' and id_articulo='+ intToStr(id_articulo);
         PQueryADO(ModuloBD.qSS_QTarget,s,'e','Factura Mov');
         ModuloBD.qSS_QStock.next;
       end;

       s:='select a.impuesto2,f.id_mov,df.id_articulo,df.cantidad,df.precio,df.imp1,df.imp2 from '
       +' factura f, detalle_factura df,articulo a where a.id_articulo=df.id_articulo and '
       +' df.id_factura=f.id_factura'
       +' and f.fecha>=''01/01/2003'' and id_mov<>'''''
    //   +' and f.id_mov=1158'
       ;
       PQueryADO(ModuloBD.qSS_QStock,s,'o','Factura Mov');
       pbar.max:=ModuloBD.qSS_QStock.recordcount;
       while not ModuloBD.qSS_QStock.eof do begin
          pbar.stepit;
          id_mov:=ModuloBD.qSS_QStock.fieldbyname('id_mov').asinteger;
          id_articulo:=ModuloBD.qSS_QStock.fieldbyname('id_articulo').asinteger;
          neto:=ModuloBD.qSS_QStock.fieldbyname('precio').asFloat*(1+ModuloBD.qSS_QStock.fieldbyname('impuesto2').asinteger/100);
          s:='update detmovart set preciounit='+ n2bd(neto) +' where id_mov='+intToStr(id_mov)
           +' and id_articulo='+ intToStr(id_articulo);
         PQueryADO(ModuloBD.qSS_QTarget,s,'e','Factura Mov');
         ModuloBD.qSS_QStock.next;
       end;


end;

procedure TFrmUtilitarios.Button10Click(Sender: TObject);
var id_mov,id_transferencia,id_factura:integer;
        costoUnitant,CPP,saldo,stockant,debe,haber,invxcompra:real;
        d,s,t,p,f:string;
begin
   FormatSettings.DecimalSeparator:='.';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';
   FormatSettings.DateSeparator:='-';

   if (check.checked) then
     f:=' where fecha>='''+DateToStr(desde.date)+''' and fecha<='''
     + DateToStr(hasta.date)+''''
   else f:='';
   ModuloBD.qSS_QTarget.sql.clear;
   ModuloBD.qSS_QTarget.sql.add('select count(id_mesa)as n from credito_cliente'+f);
   ModuloBD.qSS_QTarget.open;
   pbar.max:=ModuloBD.qSS_QTarget.fieldbyname('n').asInteger;
   ModuloBD.qSS_QTarget.sql.clear;
   ModuloBD.qSS_QTarget.sql.add('select id_mesa from credito_cliente'+f);
   ModuloBD.qSS_QTarget.open;
   while not ModuloBD.qSS_QTarget.eof do begin
     pbar.stepit;
      d:=ModuloBD.qSS_QTarget.fieldbyname('id_mesa').asstring;
      s:='select numero from mesahist'
       +' where '
       +' id_mesa='+d;
       //showmessage(d);
      PQueryADO(ModuloBD.qSS_QStock,s,'o','Factura Mov');
      if not (ModuloBD.qSS_QStock.Eof) then
      s:='update credito_cliente set numero='+ModuloBD.qSS_QStock.fieldbyname('numero').asstring
       +' where '
       +' id_mesa='+d;
       //showmessage(s);
      PQueryADO(ModuloBD.qSS_QStock,s,'e','Factura Mov');
      ModuloBD.qSS_QTarget.NEXT;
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
   ModuloBD.qSS_QTarget.sql.clear;
   ModuloBD.qSS_QTarget.sql.add('select * from producto order by id_producto ');
   ModuloBD.qSS_QTarget.open;
   pbar.max:=ModuloBD.qSS_QTarget.recordcount;
   while not ModuloBD.qSS_QTarget.eof do begin
     pbar.stepit;
      s:='update producto set precio1='
      + FloatToStr(round(ModuloBD.qSS_QTarget.fieldbyname('precio1').asFloat/1.18*1.19))
      +',precio2='+FloatToStr(round(ModuloBD.qSS_QTarget.fieldbyname('precio2').asFloat/1.18*1.19))
      +',precio3='+FloatToStr(round(ModuloBD.qSS_QTarget.fieldbyname('precio3').asFloat/1.18*1.19))
       +' where '
       +' id_producto='+ModuloBD.qSS_QTarget.fieldbyname('id_producto').asstring
       + vidf;
      PQueryADO(ModuloBD.qSS_QStock,s,'e','Factura Mov');
      ModuloBD.qSS_qtarget.NEXT;
   end;
 end;
end;



procedure TFrmUtilitarios.FormShow(Sender: TObject);
begin
  art.SetFocus;
end;

procedure TFrmUtilitarios.BitBtn2Click(Sender: TObject);
var id_receta,s,recetas_sin_elaborados:string;
    tiene_elaborado:boolean;
    CostoPromArt:real;
begin

 //-----------------actualizar costo de las recetas -----------------------------------------
//  s:='select id_receta from articulo where id_receta is not null and id_receta<>0';
  s:='select id_receta from receta where id_receta is not null and id_receta<>0';
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  ModuloBD.qSS_Q1.open;

  pbar.Max:=ModuloBD.qSS_q1.RecordCount;
  pbar.Position:=0;

  recetas_sin_elaborados:='99999';

  while not ModuloBD.qSS_Q1.eof do begin
    pbar.StepIt;
    application.processmessages;

    id_receta:=ModuloBD.qSS_Q1.fieldbyname('id_receta').asstring;

    s:='select id_articulo from receta_ingrediente where id_receta='+id_receta+' and id_articulo is not null';
    ModuloBD.qSS_Q2.SQL.clear;
    ModuloBD.qSS_Q2.sql.add(s);
    ModuloBD.qSS_Q2.open;

    tiene_elaborado:=false;
    While not ModuloBD.qSS_Q2.eof do begin
      s:='select id_receta from articulo where id_articulo = '+ModuloBD.qSS_Q2.fieldbyname('id_articulo').asstring;
      ModuloBD.qSS_Q3.SQL.clear;
      ModuloBD.qSS_Q3.sql.add(s);
      ModuloBD.qSS_Q3.open;

      if trim(ModuloBD.qSS_Q3.fieldbyname('id_receta').asstring)<>'' then
        tiene_elaborado:=true;

      ModuloBD.qSS_Q2.next;
    end;

    if not tiene_elaborado then
      recetas_sin_elaborados:=recetas_sin_elaborados + ',' + trim(ModuloBD.qSS_Q1.fieldbyname('id_receta').asstring);

    ModuloBD.qSS_Q1.next;
  end;



  s:='select id_receta from receta where id_receta in ('+recetas_sin_elaborados+') order by id_receta';
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  ModuloBD.qSS_Q1.open;

  pbar.Max:=ModuloBD.qSS_Q1.RecordCount;
  pbar.Position:=0;

  ModuloBD.qSS_Q1.first;
  While not ModuloBD.qSS_Q1.Eof do begin

    // ---- actualizar costos de los articulos en la receta -------------------------------
    application.ProcessMessages;
    pbar.StepIt;

    s:='SELECT id_articulo FROM receta_ingrediente WHERE id_receta='+ModuloBD.qSS_Q3.fieldbyname('id_receta').asstring+' and id_articulo is not null and id_articulo <> ''''';
    ModuloBD.qSS_Q2.SQL.clear;
    ModuloBD.qSS_Q2.sql.Add(s);
    ModuloBD.qSS_Q2.Open;

    While not ModuloBD.qSS_Q2.eof do begin
      CostoPromArt:=FnCostoPromArtRec(ModuloBD.qSS_Q2.Fieldbyname('id_articulo').asInteger);

      s:='UPDATE receta_ingrediente SET SUBIDA_CLOUD=0,costo=round(('+ FloatToStr(CostoPromArt)+' * cantidad) ,2) WHERE id_articulo='+ModuloBD.qSS_Q2.fieldbyname('id_articulo').asstring+' AND id_receta = '+ModuloBD.qSS_Q1.fieldbyname('id_receta').asstring;
      ModuloBD.qSS_Q3.sql.clear;
      ModuloBD.qSS_Q3.sql.add(s);
      ModuloBD.qSS_Q3.execSql;

      ModuloBD.qSS_Q2.next;
    end;

    //-----------------------------actualixzar costos de las sub recetas EN la receta----------

    s:='SELECT id_subreceta FROM receta_ingrediente WHERE id_receta='+ModuloBD.qSS_Q1.fieldbyname('id_receta').asstring+' and id_subreceta is not null and id_subreceta <> ''''';
    ModuloBD.qSS_Q2.SQL.clear;
    ModuloBD.qSS_Q2.sql.Add(s);
    ModuloBD.qSS_Q2.Open;

    While not ModuloBD.qSS_Q2.eof do begin
      s:='SELECT costoporcion FROM subreceta WHERE id_subreceta='+ModuloBD.qSS_Q2.fieldbyname('id_subreceta').asstring;
      ModuloBD.qSS_Q3.sql.clear;
      ModuloBD.qSS_Q3.sql.add(s);
      ModuloBD.qSS_Q3.open;

      if (not ModuloBD.qSS_Q3.eof) and (trim(ModuloBD.qSS_Q3.fieldbyname('costoporcion').asstring)<>'') then begin
        s:='UPDATE receta_ingrediente SET SUBIDA_CLOUD=0,costo=round(('+ ModuloBD.qSS_Q3.fieldbyname('costoporcion').asstring +' * cantidad) ,2) WHERE id_receta='+ModuloBD.qSS_Q1.fieldbyname('id_receta').asstring+' AND id_subreceta = '+ModuloBD.qSS_Q2.fieldbyname('id_subreceta').asstring;
        ModuloBD.qSS_Q3.sql.clear;
        ModuloBD.qSS_Q3.sql.add(s);
        ModuloBD.qSS_Q3.execSql;
      end;

      ModuloBD.qSS_Q2.next;
    end;

    //---------------- actualizar el costo de la receta -------------

    s:='SELECT sum(costo) as suma FROM receta_ingrediente WHERE id_receta='+ModuloBD.qSS_Q1.fieldbyname('id_receta').asstring;
    ModuloBD.qSS_Q2.SQL.clear;
    ModuloBD.qSS_Q2.sql.Add(s);
    ModuloBD.qSS_Q2.Open;

    if (not ModuloBD.qSS_Q2.eof) and (trim(ModuloBD.qSS_Q2.fieldbyname('suma').asstring)<>'') then begin
        s:='UPDATE receta SET SUBIDA_CLOUD=0,costoporcion=round(('+ ModuloBD.qSS_Q2.fieldbyname('suma').asstring +'/porciones) ,2) WHERE id_receta='+ModuloBD.qSS_Q1.fieldbyname('id_receta').asstring;
        ModuloBD.qSS_Q3.sql.clear;
        ModuloBD.qSS_Q3.sql.add(s);
        ModuloBD.qSS_Q3.execSql;

        s:='select costoporcion from receta where id_receta='+ModuloBD.qSS_Q1.fieldbyname('id_receta').asstring;
        ModuloBD.qSS_Q3.sql.clear;
        ModuloBD.qSS_Q3.sql.add(s);
        ModuloBD.qSS_Q3.open;

        s:='UPDATE articulo SET SUBIDA_CLOUD=0,precio='''+ ModuloBD.qSS_Q3.fieldbyname('costoporcion').asstring +''', ultprecio='''+ ModuloBD.qSS_Q3.fieldbyname('costoporcion').asstring +''' WHERE id_receta='+ModuloBD.qSS_Q1.fieldbyname('id_receta').asstring;
        ModuloBD.qSS_Q4.sql.clear;
        ModuloBD.qSS_Q4.sql.add(s);
        ModuloBD.qSS_Q4.execSql;
    end;

    ModuloBD.qSS_Q1.next;
  end;

  showmessage('Finalizado');
end;

procedure TFrmUtilitarios.BitBtn3Click(Sender: TObject);
var s:string;

begin
 //----- ultimo proceso

    s:='SELECT id_receta FROM articulo where id_receta is not null and id_receta <> 0';
    ModuloBD.qSS_Q2.SQL.clear;
    ModuloBD.qSS_Q2.sql.Add(s);
    ModuloBD.qSS_Q2.Open;

    pbar.Max:=ModuloBD.qSS_Q2.RecordCount;
    pbar.Position:=0;

    While not ModuloBD.qSS_Q2.eof do begin
      pbar.StepIt;
      application.processmessages;

      s:='SELECT costoporcion FROM receta WHERE id_receta='+ModuloBD.qSS_Q2.fieldbyname('id_receta').asstring;
      ModuloBD.qSS_Q3.sql.clear;
      ModuloBD.qSS_Q3.sql.add(s);
      ModuloBD.qSS_Q3.open;

      if (not ModuloBD.qSS_Q3.eof) and (trim(ModuloBD.qSS_Q3.fieldbyname('costoporcion').asstring)<>'') then begin
        s:='UPDATE articulo SET SUBIDA_CLOUD=0,precio = '''+ModuloBD.qSS_Q3.fieldbyname('costoporcion').asstring+''', ultprecio = '''+ModuloBD.qSS_Q3.fieldbyname('costoporcion').asstring+''' WHERE id_receta = '+ModuloBD.qSS_Q2.fieldbyname('id_receta').asstring;
        ModuloBD.qSS_Q4.sql.clear;
        ModuloBD.qSS_Q4.sql.add(s);
        ModuloBD.qSS_Q4.execSql;
      end;

      ModuloBD.qSS_Q2.next;
    end;

    showmessage('finalizado');
end;

procedure TFrmUtilitarios.BitBtn4Click(Sender: TObject);
var s:string;

begin
 //----- ultimo proceso

    s:='SELECT id_articulo, precio FROM articulo';
    ModuloBD.qSS_Q2.SQL.clear;
    ModuloBD.qSS_Q2.sql.Add(s);
    ModuloBD.qSS_Q2.Open;

    pbar.Max:=ModuloBD.qSS_Q2.RecordCount;
    pbar.Position:=0;

    While not ModuloBD.qSS_Q2.eof do begin
      pbar.StepIt;
      application.processmessages;

        s:='UPDATE detmovart set '
        +' costounit = '''+ModuloBD.qSS_Q2.fieldbyname('precio').asstring+''', '
        +' costounitant= '''+ModuloBD.qSS_Q2.fieldbyname('precio').asstring+''', '
        +' preciounit = '''+ModuloBD.qSS_Q2.fieldbyname('precio').asstring+''' '
        +' WHERE id_articulo = '+ModuloBD.qSS_Q2.fieldbyname('id_articulo').asstring;
        ModuloBD.qSS_Q4.sql.clear;
        ModuloBD.qSS_Q4.sql.add(s);
        ModuloBD.qSS_Q4.execSql;

      ModuloBD.qSS_Q2.next;
    end;

    showmessage('finalizado');

end;

end.






