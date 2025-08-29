unit UFrmUtilitarios;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBTables, Db, StdCtrls, ComCtrls, Buttons, ExtCtrls, dmbd, IdBaseComponent,
  IdComponent, IdTCPConnection, IdTCPClient, IdHTTP, System.Variants,
  IdIOHandler, IdIOHandlerStream,IWStandAloneServer,
  IdIOHandlerSocket, IdIOHandlerStack, IdSSL, IdSSLOpenSSL, IdServerIOHandler;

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
    Q69: TQuery;
    sport: TButton;
    BitBtn2: TBitBtn;
    Q1: TQuery;
    Q2: TQuery;
    Q3: TQuery;
    Q4: TQuery;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    bt_recalcula_receta: TButton;
    txt_id_receta: TEdit;
    chk_actualiza_receta: TCheckBox;
    Label7: TLabel;
    CAbastecimiento: TIdHTTP;
    Panel4: TPanel;
    Central_Tipo: TEdit;
    Central_Num: TEdit;
    Label8: TLabel;
    Label9: TLabel;
    Procesa_Central: TButton;
    ProcesaUnidades: TButton;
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
    procedure ButtonProdClick(Sender: TObject);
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
    procedure bt_recalcula_recetaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure sportClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure Procesa_CentralClick(Sender: TObject);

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
  NOTA_CREDITO_CANT=5;
  NOTA_CREDITO_PREC=6;
  NOTA_DEBITO_CANT=11;
  NOTA_DEBITO_PREC=7;
  NOTA_AJUSTE_CANT=8;
  NOTA_AJUSTE_PREC=12;

implementation

uses asport, Main;


{$R *.DFM}

Function FnCostoPromArtRec(id_articulo:integer):real;
var Precio,costo,InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    s,squery :string;
    TIPOCOSTEO:integer;
    USA_DESPERDICIO:Boolean;

begin
  TIPOCOSTEO:=2;
   s:='select valor from parametro where codigo=239';
  PQuery(ModuloBD.qvacia,s,'o','Parametro 239: Usa Desperdicio Articulo');

    if ModuloBD.qVacia.FieldByName('valor').AsInteger = 1 then
      USA_DESPERDICIO:=TRUE
    else
      USA_DESPERDICIO:=FALSE;

     with ModuloBD.qVacia do begin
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

   FormatSettings.ShortDateFormat:='MM/DD/YYYY';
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
      qstock.SQL.add('update articulo set SUBIDA_CLOUD=0,sinicial='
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
   FormatSettings.shortdateformat:='mm/dd/yyyy';
   FormatSettings.dateseparator:='/';
   FormatSettings.shortdateformat:='yyyy-mm-dd';
   FormatSettings.dateseparator:='-';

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
var s:string;
begin
    FormatSettings.decimalseparator:='.';
    desde.date:=date;
    hasta.date:=date;

    PQuery(qstock,'select max(id_periodo) as periodo from periodo','o','peri');
    If not qstock.eof then idp.Text:=qstock.fieldbyname('periodo').asstring;

    s:='select id_mov from movart where tipo=0 order by id_mov';
    PQuery(qstock,s,'o','Edición Artículo:seleccionando max secuencia');
    qstock.Last;
    eid_mov.text:=qstock.fieldbyname('id_mov').asstring;

    PQuery(qstock,'select max(id_mov) as mov from detmovart','o','peri');
    If not qstock.eof then fid_mov.Text:=qstock.fieldbyname('mov').asstring;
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
var id_mov,id_articulo:integer;
        costoUnitant,CPP,saldo,stockant,debe,haber:real;
        s:string;
begin
   FormatSettings.decimalseparator:='.';
   qsource.sql.clear;

   qsource.sql.add('select id_articulo from articulo where id_receta is null and activo=1');
   qsource.open;
   pbar.max:=qsource.recordcount;
   while not qsource.eof do begin
     pbar.stepit;
     application.ProcessMessages;

     DetMovArtARTStock(qsource.fieldbyname('id_articulo').asinteger,StrToInt(eid_mov.text),StrToInt(fid_mov.text));
     DetMovArtenStock(qsource.fieldbyname('id_articulo').asinteger,StrToInt(eid_mov.text),StrToInt(fid_mov.text));

     qsource.NEXT;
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
  n2bd:=Format('%12.2f',[number]);
end;

procedure TFrmUtilitarios.ButtonProdClick(Sender: TObject);
var id_mov,id_articulo:integer;
        costoUnitant,CPP,saldo,stockant,debe,haber:real;
        s:string;
begin
   FormatSettings.decimalseparator:='.';
   qsource.sql.clear;

   qsource.sql.add('select id_articulo, id_receta from articulo where id_receta is not null and activo=1');
   qsource.open;
   pbar.max:=qsource.recordcount;
   while not qsource.eof do begin
     pbar.stepit;
     application.ProcessMessages;

     If chk_actualiza_receta.checked then
       ActualizarCostoReceta(qsource.fieldbyname('id_receta').asstring);

     DetMovArtARTStock(qsource.fieldbyname('id_articulo').asinteger,StrToInt(eid_mov.text),StrToInt(fid_mov.text));
     DetMovArtenStock(qsource.fieldbyname('id_articulo').asinteger,StrToInt(eid_mov.text),StrToInt(fid_mov.text));

     qsource.NEXT;
   end;

   showmessage('Realizado OK');
end;

procedure TFrmUtilitarios.SBodegaClick(Sender: TObject);
var sid_art,nart,s,sf_idmov,sid_mov,ssaldo:string;
    n,id_articulo:integer;
  qsource,qstock,query1:TQuery;
begin
    FormatSettings.decimalseparator:='.';
    Qsource:=TQuery.create(application);
    Qstock:=TQuery.create(application);
    query1:=TQuery.create(application);
    Qsource.databasename:='BDPOS';
    query1.databasename:='BDPOS';
    qstock.databasename:='BDPOS';
   qsource.sql.clear;
   qsource.sql.add('update Stock_bodega set SUBIDA_CLOUD=0,cantidad=0 where id_articulo='
         +IntToStr(id_articulo) );
   qsource.execsql;
  if (FrmUtilitarios.eid_mov.text<>'') then
     sid_mov:=' where id_mov>='+ FrmUtilitarios.eid_mov.text
   else sid_mov:='';
   qsource.sql.clear;
   qsource.sql.add('select MAX(id_mov) id_mov,id_articulo,id_bodega from detmovart '
   + sid_mov
   +' group by id_articulo,id_bodega');
   qsource.open;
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
        s:='update stock_bodega set SUBIDA_CLOUD=0,cantidad='+ query1.fieldbyname('saldo').asString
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
  Id_movCp:integer;
begin//STOCK_BODEGA
    FormatSettings.decimalseparator:='.';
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

   s:='select id_mov from movart where tipo=0';
   PQuery(qsource,s,'o','Edición Artículo:seleccionando max secuencia');

   fid_mov:='';
   if not qsource.Eof then begin
     qsource.Last;
     Id_movCp:=qsource.fieldbyname('id_mov').asinteger;
     fid_mov:= ' and id_mov>='+ IntToStr(id_movcp)+' ';
   end;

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
        s:='update stock_bodega set SUBIDA_CLOUD=0,cantidad='+ query1.fieldbyname('saldo').asString
        +' where id_articulo='+qsource.fieldbyname('id_articulo').asstring
        +' and id_bodega='+qsource.fieldbyname('id_bodega').asstring
        ;
        PQuery(qstock,s,'e','PTransferArtBodega');
    end else begin
         if trim(qsource.fieldbyname('id_bodega').asstring)<>'0' then begin
           s:='select * from articulo where id_articulo='+   qsource.fieldbyname('id_articulo').asstring;
           PQuery(qstock,s,'o','PTransferArtBodega');
           nart:=qstock.fieldbyname('nombre').asString;
           s:='insert into Stock_bodega (id_bodega,id_articulo,nombre,cantidad)'
              +' values ('
              + qsource.fieldbyname('id_bodega').asstring+','
              + qsource.fieldbyname('id_articulo').asstring+',"'
              + nart+'",'
              + query1.fieldbyname('saldo').asString
              +')';

            PQuery(qstock,s,'e','PTransferArtBodega');
          end;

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
   FormatSettings.decimalseparator:='.';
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
   FormatSettings.decimalseparator:='.';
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
      s:='update articulo set SUBIDA_CLOUD=0,Precio='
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
   FormatSettings.decimalseparator:='.';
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
       +' where nfactura="'+IntToStr(id_factura)+'"'
       +' and id_proveedor='+IntToStr(id_proveedor);
      PQuery(qstock,s,'o','Factura Mov');
      if not (qstock.Eof) then
      s:='update facturahist set SUBIDA_CLOUD=0,id_mov='+qtarget.fieldbyname('id_mov').asstring
       +' where nfactura="'+IntToStr(id_factura)+'"'
       +' and id_proveedor='+IntToStr(id_proveedor)
      else
      s:='update factura set SUBIDA_CLOUD=0,id_mov='+qtarget.fieldbyname('id_mov').asstring
       +' where nfactura="'+IntToStr(id_factura)+'"'
       +' and id_proveedor='+IntToStr(id_proveedor);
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
    FormatSettings.decimalseparator:='.';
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

  s:='select id_receta from receta_ingrediente where id_articulo="'+id_receta+'"';
  modulobd.qvacia4.SQL.clear;
  modulobd.qvacia4.sql.add(s);
  modulobd.qvacia4.open;

  modulobd.qvacia4.first;
  While not modulobd.qvacia4.Eof do begin

    // ---- actualizar costos de los articulos en la receta -------------------------------
    application.ProcessMessages;

    s:='SELECT id_articulo FROM receta_ingrediente WHERE '
    +' id_receta='+modulobd.qvacia4.fieldbyname('id_receta').asstring+' and '
    +' id_articulo is not null and '
    +' id_articulo <> ""';

    ModuloBd.qvacia2.SQL.clear;
    ModuloBd.qvacia2.sql.Add(s);
    ModuloBd.qvacia2.Open;

    While not ModuloBd.qvacia2.eof do begin
      s:=' SELECT `conversion_unid`.`RECETAXINV`, `articulo`.`precio` FROM `articulo`'
        +' Inner Join `conversion_unid` ON `articulo`.`ID_ARTICULO` = `conversion_unid`.`ID_ARTICULO`'
        +' WHERE `articulo`.`ID_ARTICULO` = '+ModuloBd.qvacia2.fieldbyname('id_articulo').asstring;
      ModuloBd.qvacia3.sql.clear;
      ModuloBd.qvacia3.sql.add(s);
      ModuloBd.qvacia3.open;
      if not ModuloBd.qvacia3.eof then
        CostoPromArt:=ModuloBd.qvacia3.fieldbyname('precio').asfloat / ModuloBd.qvacia3.fieldbyname('recetaxinv').asfloat
      else
        CostoPromArt:=0;

      //CostoPromArt:=FnCostoPromArtRec(ModuloBd.qvacia2.Fieldbyname('id_articulo').asInteger);

      s:='UPDATE receta_ingrediente SET SUBIDA_CLOUD=0,costo=round(('+ FloatToStr(CostoPromArt)+' * cantidad) ,2) '
      +'WHERE id_articulo='+ModuloBd.qvacia2.fieldbyname('id_articulo').asstring+' '
      +' AND id_receta = '+modulobd.qvacia4.fieldbyname('id_receta').asstring;
      ModuloBd.qvacia3.sql.clear;
      ModuloBd.qvacia3.sql.add(s);
      ModuloBd.qvacia3.execSql;

      ModuloBd.qvacia2.next;
    end;

    //-----------------------------actualixzar costos de las sub recetas EN la receta----------

    s:='SELECT id_subreceta FROM receta_ingrediente WHERE id_receta='+modulobd.qvacia4.fieldbyname('id_receta').asstring+' and id_subreceta is not null and id_subreceta <> ""';
    ModuloBd.qvacia2.SQL.clear;
    ModuloBd.qvacia2.sql.Add(s);
    ModuloBd.qvacia2.Open;

    While not ModuloBd.qvacia2.eof do begin
      s:='SELECT costoporcion FROM subreceta WHERE id_subreceta='+ModuloBd.qvacia2.fieldbyname('id_subreceta').asstring;
      ModuloBd.qvacia3.sql.clear;
      ModuloBd.qvacia3.sql.add(s);
      ModuloBd.qvacia3.open;

      if (not ModuloBd.qvacia3.eof) and (trim(ModuloBd.qvacia3.fieldbyname('costoporcion').asstring)<>'') then begin
        s:='UPDATE receta_ingrediente SET SUBIDA_CLOUD=0,costo=round(('+ ModuloBd.qvacia3.fieldbyname('costoporcion').asstring +' * cantidad) ,2) '
        +'WHERE id_receta='+modulobd.qvacia4.fieldbyname('id_receta').asstring+' AND id_subreceta = '+ModuloBd.qvacia2.fieldbyname('id_subreceta').asstring;
        ModuloBd.qvacia3.sql.clear;
        ModuloBd.qvacia3.sql.add(s);
        ModuloBd.qvacia3.execSql;
      end;

      ModuloBd.qvacia2.next;
    end;

    //---------------- actualizar el costo de la receta -------------

    s:='SELECT sum(costo) as suma FROM receta_ingrediente WHERE estado=1 and id_receta='+modulobd.qvacia4.fieldbyname('id_receta').asstring;
    ModuloBd.qvacia2.SQL.clear;
    ModuloBd.qvacia2.sql.Add(s);
    ModuloBd.qvacia2.Open;

    if (not ModuloBd.qvacia2.eof) and (trim(ModuloBd.qvacia2.fieldbyname('suma').asstring)<>'') then begin
        s:='UPDATE receta SET SUBIDA_CLOUD=0,costoporcion=round(('+ ModuloBd.qvacia2.fieldbyname('suma').asstring +'/porciones) ,2) WHERE id_receta='+modulobd.qvacia4.fieldbyname('id_receta').asstring;
        ModuloBd.qvacia3.sql.clear;
        ModuloBd.qvacia3.sql.add(s);
        ModuloBd.qvacia3.execSql;
    end;

    modulobd.qvacia4.next;
  end;
  application.ProcessMessages;
end;

procedure ActualizarCostoReceta(id_receta:string);
var s,tmp, conversion:string;
   CostoPromArt:real; hay_subreceta:boolean;
begin

//-------------- actualizar costo de las sub recetas -------------------------------------------

  s:='select id_subreceta from receta_ingrediente where id_receta="'+id_receta+'" and id_subreceta is not null';
  modulobd.qvacia4.SQL.clear;
  modulobd.qvacia4.sql.add(s);
  modulobd.qvacia4.open;

  hay_subreceta:=false;
  modulobd.qvacia4.first;
  While not modulobd.qvacia4.Eof do begin
    hay_subreceta:=true;
    application.ProcessMessages;

    s:='SELECT id_articulo FROM subreceta_ingrediente WHERE '
    +' id_subreceta='+modulobd.qvacia4.fieldbyname('id_subreceta').asstring+' and '
    +' id_articulo is not null and '
    +' id_articulo <> ""';

    ModuloBd.qvacia2.SQL.clear;
    ModuloBd.qvacia2.sql.Add(s);
    ModuloBd.qvacia2.Open;

    While not ModuloBd.qvacia2.eof do begin
      s:=' SELECT `conversion_unid`.`RECETAXINV`, `articulo`.`precio` FROM `articulo`'
        +' Inner Join `conversion_unid` ON `articulo`.`ID_ARTICULO` = `conversion_unid`.`ID_ARTICULO`'
        +' WHERE `articulo`.`ID_ARTICULO` = '+ModuloBd.qvacia2.fieldbyname('id_articulo').asstring;
      ModuloBd.qvacia3.sql.clear;
      ModuloBd.qvacia3.sql.add(s);
      ModuloBd.qvacia3.open;
      if not ModuloBd.qvacia3.eof then
        CostoPromArt:=ModuloBd.qvacia3.fieldbyname('precio').asfloat / ModuloBd.qvacia3.fieldbyname('recetaxinv').asfloat
      else
        CostoPromArt:=0;

      //CostoPromArt:=FnCostoPromArtRec(ModuloBd.qvacia2.Fieldbyname('id_articulo').asInteger);

      s:='UPDATE subreceta_ingrediente SET costo=round(('+ FloatToStr(CostoPromArt)+' * cantidad) ,2) WHERE id_articulo='+ModuloBd.qvacia2.fieldbyname('id_articulo').asstring+' AND id_subreceta = '+modulobd.qvacia4.fieldbyname('id_subreceta').asstring;
      ModuloBd.qvacia3.sql.clear;
      ModuloBd.qvacia3.sql.add(s);
      ModuloBd.qvacia3.execSql;

      ModuloBd.qvacia2.next;
    end;


    modulobd.qvacia4.next;


  end;

  //AKI TIENE KE IR UN CICLO, PQ KEDA EN EL ULTIMO ID_SUBRECETA
  //---------------- actualizar el costo de la receta -------------
  if hay_subreceta then begin
        s:='select id_subreceta from receta_ingrediente where id_receta="'+id_receta+'" and id_subreceta is not null';
        modulobd.qvacia4.SQL.clear;
        modulobd.qvacia4.sql.add(s);
        modulobd.qvacia4.open;

        while not modulobd.qvacia4.Eof do begin
              s:='SELECT sum(costo) as suma FROM subreceta_ingrediente WHERE id_subreceta='+modulobd.qvacia4.fieldbyname('id_subreceta').asstring;
              ModuloBd.qvacia2.SQL.clear;
              ModuloBd.qvacia2.sql.Add(s);
              ModuloBd.qvacia2.Open;

              if (not ModuloBd.qvacia2.eof) and (trim(ModuloBd.qvacia2.fieldbyname('suma').asstring)<>'') then begin
                      s:='UPDATE subreceta SET costoporcion=round(('+ ModuloBd.qvacia2.fieldbyname('suma').asstring +'/porciones) ,2) WHERE id_subreceta='+modulobd.qvacia4.fieldbyname('id_subreceta').asstring;
                      ModuloBd.qvacia3.sql.clear;
                      ModuloBd.qvacia3.sql.add(s);
                      ModuloBd.qvacia3.execSql;
              end;

              modulobd.qvacia4.Next;
        end;
  end;

 //-------------------------------------------------------------------------------------------
 //-----------------actualizar costo de las recetas -----------------------------------------

  s:='select id_receta from receta where id_receta="'+id_receta+'"';
  modulobd.qvacia4.SQL.clear;
  modulobd.qvacia4.sql.add(s);
  modulobd.qvacia4.open;

  modulobd.qvacia4.first;
  While not modulobd.qvacia4.Eof do begin

    // ---- actualizar costos de los articulos en la receta -------------------------------
    application.ProcessMessages;

    s:='SELECT id_articulo FROM receta_ingrediente WHERE '
    +' id_receta='+modulobd.qvacia4.fieldbyname('id_receta').asstring+' and '
    +' id_articulo is not null and '
    +' id_articulo <> ""';

    ModuloBd.qvacia2.SQL.clear;
    ModuloBd.qvacia2.sql.Add(s);
    ModuloBd.qvacia2.Open;

    While not ModuloBd.qvacia2.eof do begin
      s:=' SELECT `conversion_unid`.`RECETAXINV`, `articulo`.`precio` FROM `articulo`'
        +' Inner Join `conversion_unid` ON `articulo`.`ID_ARTICULO` = `conversion_unid`.`ID_ARTICULO`'
        +' WHERE `articulo`.`ID_ARTICULO` = '+ModuloBd.qvacia2.fieldbyname('id_articulo').asstring;
      ModuloBd.qvacia3.sql.clear;
      ModuloBd.qvacia3.sql.add(s);
      ModuloBd.qvacia3.open;
      if not ModuloBd.qvacia3.eof then
        CostoPromArt:=ModuloBd.qvacia3.fieldbyname('precio').asfloat / ModuloBd.qvacia3.fieldbyname('recetaxinv').asfloat
      else
        CostoPromArt:=0;

      //CostoPromArt:=FnCostoPromArtRec(ModuloBd.qvacia2.Fieldbyname('id_articulo').asInteger);

      s:='UPDATE receta_ingrediente SET SUBIDA_CLOUD=0,costo=round(('+ FloatToStr(CostoPromArt)+' * cantidad) ,2) WHERE id_articulo='+ModuloBd.qvacia2.fieldbyname('id_articulo').asstring+' AND id_receta = '+modulobd.qvacia4.fieldbyname('id_receta').asstring;
      ModuloBd.qvacia3.sql.clear;
      ModuloBd.qvacia3.sql.add(s);
      ModuloBd.qvacia3.execSql;

      ModuloBd.qvacia2.next;
    end;

    //-----------------------------actualixzar costos de las sub recetas EN la receta----------

    s:='SELECT id_subreceta FROM receta_ingrediente WHERE id_receta='+modulobd.qvacia4.fieldbyname('id_receta').asstring+' and id_subreceta is not null and id_subreceta <> ""';
    ModuloBd.qvacia2.SQL.clear;
    ModuloBd.qvacia2.sql.Add(s);
    ModuloBd.qvacia2.Open;

    While not ModuloBd.qvacia2.eof do begin
      s:='SELECT costoporcion FROM subreceta WHERE id_subreceta='+ModuloBd.qvacia2.fieldbyname('id_subreceta').asstring;
      ModuloBd.qvacia3.sql.clear;
      ModuloBd.qvacia3.sql.add(s);
      ModuloBd.qvacia3.open;

      if (not ModuloBd.qvacia3.eof) and (trim(ModuloBd.qvacia3.fieldbyname('costoporcion').asstring)<>'') then begin
        s:='UPDATE receta_ingrediente SET SUBIDA_CLOUD=0,costo=round(('+ ModuloBd.qvacia3.fieldbyname('costoporcion').asstring +' * cantidad) ,2) WHERE id_receta='+modulobd.qvacia4.fieldbyname('id_receta').asstring+' AND id_subreceta = '+ModuloBd.qvacia2.fieldbyname('id_subreceta').asstring;
        ModuloBd.qvacia3.sql.clear;
        ModuloBd.qvacia3.sql.add(s);
        ModuloBd.qvacia3.execSql;
      end;

      ModuloBd.qvacia2.next;
    end;

    //---------------- actualizar el costo de la receta -------------

    s:='SELECT sum(costo) as suma FROM receta_ingrediente WHERE id_receta='+modulobd.qvacia4.fieldbyname('id_receta').asstring;
    ModuloBd.qvacia2.SQL.clear;
    ModuloBd.qvacia2.sql.Add(s);
    ModuloBd.qvacia2.Open;

    if (not ModuloBd.qvacia2.eof) and (trim(ModuloBd.qvacia2.fieldbyname('suma').asstring)<>'') then begin
        s:='UPDATE receta SET SUBIDA_CLOUD=0,costoporcion=round(('+ ModuloBd.qvacia2.fieldbyname('suma').asstring +'/porciones) ,2) WHERE id_receta='+modulobd.qvacia4.fieldbyname('id_receta').asstring;
        ModuloBd.qvacia3.sql.clear;
        ModuloBd.qvacia3.sql.add(s);
        ModuloBd.qvacia3.execSql;
    end;

    modulobd.qvacia4.next;
  end;


  application.ProcessMessages;
end;



Procedure DetmovartenStock(id_articulo,id_movi,id_movf:integer);
var id_bodega,id_boddestino,mov,id_mov,id_bodorigen,id_tipo, el_articulo:integer;
        preciounit,costoUnitant,precio,CPP,cant,saldo,invxcompra,stock,stockant,saldoant,debe,haber, ultimo_precio:real;
        s,fid_mov,vPrecioUnit,bdestino,borigen:string;
  qsource,qstock,query1, qimp:TQuery;
  imp2,campo_preciounit_anterior:real;
  conversion, impuesto2:integer;
begin
    el_articulo:=id_articulo;

    FormatSettings.decimalseparator:='.';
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
   +' and id_articulo='+intToStr(id_articulo)+' and M.tipo = 8 order by id_mov desc');
   s:=qsource.Text;
   qsource.open;

   if not qsource.Eof then
      id_movi:=qsource.fieldbyname('id_mov').asinteger;

   qsource.Close;

   qsource.sql.clear;
   qsource.sql.add('SELECT M.tipo,D.bdestino,D.borigen,ID_ARTICULO,id_bodega,D.id_mov,id_detmovart,D.mov, '
   +' D.id_bodorigen,D.id_boddestino,D.enstock,stockant,cant,debe,haber,saldo,costounit,preciounit '
   +' FROM DETMOVART D,MOVART M'
   +' where D.id_mov=M.id_mov and D.id_mov>='+intToStr(id_movi)
   + fid_mov
   +' and id_articulo='+intToStr(id_articulo)
   +' order BY id_mov,id_bodega,id_detmovart');
   qsource.open;                         //corregir tipo 3, consumpo directo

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
        PQuery(modulobd.qwork,s,'o','buscando costo receta');
        if not modulobd.qwork.eof then begin

          //ActualizarCostoReceta(modulobd.qwork.fieldbyname('id_receta').asstring);
          preciounit:=qsource.fieldbyname('Preciounit').asfloat; // ya no se actualizara la historia pasada con el costo actual de la receta, decidido en oh salad 

          {s:=' select (costoporcion/porciones) as costo from receta where id_receta='+modulobd.qwork.fieldbyname('id_receta').asstring;
          PQuery(modulobd.qwork,s,'o','buscando costo receta');
          if not modulobd.qwork.eof then begin
            preciounit:=modulobd.qwork.fieldbyname('costo').asfloat;
            //preciounit:=qsource.fieldbyname('Preciounit').asfloat; // ya no se actualizara la historia pasada con el costo actual de la receta
          end else
            preciounit:=qsource.fieldbyname('Preciounit').asfloat;
           }
          //preciounit:=qsource.fieldbyname('Preciounit').asfloat;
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

      if (id_bodorigen=0) or (id_boddestino=0) or (borigen='REBJ.PRODUCCION') then begin
        stock:=stock+qsource.fieldbyname('debe').asfloat-qsource.fieldbyname('haber').asfloat;
      end
      else if ((bdestino='CIERRE PERIODO')  or (borigen='CIERRE PERIODO'))and (id_mov=qsource.fieldbyname('id_mov').asinteger) then begin    //CIERRE PERIODO
        saldo:=qsource.fieldbyname('saldo').asfloat;
        //Stock:=stock+qsource.fieldbyname('cant').asfloat;
        Stock:=Stock;
        debe:=cant;
        cpp:=CostoUnitant;
      end else if ((bdestino='CIERRE PERIODO') or (borigen='CIERRE PERIODO')) and (id_mov<>qsource.fieldbyname('id_mov').asinteger) then begin    //CIERRE PERIODO
        saldo:=qsource.fieldbyname('cant').asfloat;
        Stock:=stock+saldo;
        debe:=cant;
        cpp:=CostoUnitant;
      end else begin
        if id_tipo <> TRANSFERENCIA then
          Stock:=stock+qsource.fieldbyname('cant').asfloat;
      end;

      //-----
    //  vprecioUnit:='';
      { TODO : DetmovartenStock }
      s:='select * from conversion_unid where id_articulo='
            +InttoStr(id_articulo);
      PQuery(qstock,s,'o','Edición Artículo:seleccionando max secuencia');
      invxcompra:=qstock.fieldbyname('invxcompra').asFloat;

      if (stock <> 0) then
           if (stockant<=0) then begin

             case id_tipo of

               TMA_FACTURA, TMA_GUIA:
                               begin
                                 vprecioUnit:='';
                                 cpp:=qsource.fieldbyname('Preciounit').asfloat * (1+imp2);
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
              NOTA_CREDITO_PREC, NOTA_CREDITO_CANT: begin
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
      +' where id_articulo='+qsource.fieldbyname('id_articulo').asstring
      +' and id_bodega='+qsource.fieldbyname('id_bodega').asstring
      +' and id_Detmovart='+qsource.fieldbyname('id_detmovart').asstring;

      if (bdestino<>'CIERRE PERIODO') and (id_tipo <> NOTA_AJUSTE_CANT)  then //validación agregada cuando es NOTA_AJUSTE_CANT, que no haga nada 25/04/2008 - Alex
        PQuery(qstock,s,'e','Edición Artículo:seleccionando max secuencia');

      stockant:=stockant+qsource.fieldbyname('debe').asfloat-qsource.fieldbyname('haber').asfloat;
      saldoant:=saldo;
      campo_preciounit_anterior:=qsource.fieldbyname('preciounit').asfloat;
      CostoUnitant:=qsource.fieldbyname('CostoUnit').asfloat;

      qsource.NEXT;
   end;


   s:='update articulo set SUBIDA_CLOUD=0,Precio="'+n2BD(cpp)+'" where id_articulo='+ intTostr(el_articulo);
   PQuery(qstock,s,'e','Edición Artículo:seleccionando max secuencia');


   s:=' SELECT `conversion_unid`.`INVXCOMPRA`, articulo.impuesto2 FROM `articulo` '
     +' Inner Join `conversion_unid` ON `articulo`.`ID_ARTICULO` = `conversion_unid`.`ID_ARTICULO`'
     +' WHERE `articulo`.`ID_ARTICULO` =  "'+intTostr(el_articulo)+'"';

   PQuery(qstock,s,'o','Edición Artículo:seleccionando max secuencia');
   if not qstock.eof then begin
     conversion:=qstock.fieldbyname('invxcompra').asinteger;
     impuesto2:=qstock.fieldbyname('impuesto2').asinteger;
   end else begin
     conversion:=1;
     impuesto2:=0;
   end;


   //aqui graba el campo ultimo precio. pero lo comentare, ya que debise grabarse el
   //último precio ingresado por factura y NO el ppp - 23/11/2007 by Alex.
   {
   s:='select preciounit from detmovart where id_articulo='+ intTostr(el_articulo)+' order by id_mov desc limit 1';
   PQuery(qstock,s,'o','Edición Artículo:seleccionando max secuencia');
   if not qstock.eof then begin
     ultimo_precio:=qstock.fieldbyname('preciounit').asfloat - (qstock.fieldbyname('preciounit').asfloat * ((impuesto2/100)) );

     s:='update articulo set ultPrecio="'+n2BD(abs(ultimo_precio * conversion))+'" where id_articulo='+ intTostr(el_articulo);
     PQuery(qstock,s,'e','Edición Artículo:seleccionando max secuencia');
   end;
   //Fin comentario.---}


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
   //esta linea la copiare en el ingreso de factura, ya que se decidio eliminar este procedimiento,
   //al ingresar nuevas facturas, al editarlas... que haga el recalculo. 28/04/2008. Alex.
   Stock_bodegaArt(id_articulo);

end;
Procedure DetmovartArtStock(id_articulo,id_movi,id_movf:integer);
var id_bodega,id_boddestino,mov,id_mov,id_bodorigen:integer;
        preciounit,costoUnitant,precio,CPP,saldo,stock,stockant,debe,haber:real;
        s,fid_mov,vPrecioUnit,bdestino,borigen, periodo, el_stock,
        stock_bodegas, ultimo_id_detmovart, ultimo_saldo, diferencia:string;
  qsource,qstock,query1:TQuery;
begin

    FormatSettings.decimalseparator:='.';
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

   //--------
   // actualizar los campos enstock del cierre de periodo del articulo en la detmovart

   qsource.sql.clear;
   qsource.sql.add(' SELECT id_periodo from periodo where id_mov='+intToStr(id_movi));
   qsource.open;
   If not qsource.eof then
     if trim(qsource.fieldbyname('id_periodo').asstring) <> '' then
       periodo:=qsource.fieldbyname('id_periodo').asstring
     else begin
       qsource.sql.clear;
       qsource.sql.add(' SELECT max(id_periodo) as id_periodo from periodo');
       qsource.open;

       If not qsource.eof then
         if trim(qsource.fieldbyname('id_periodo').asstring) <> '' then
           periodo:=qsource.fieldbyname('id_periodo').asstring
         else
           periodo:='1';
     end

   else begin
     qsource.sql.clear;
     qsource.sql.add(' SELECT max(id_periodo) as id_periodo from periodo');
     qsource.open;

     If not qsource.eof then
       if trim(qsource.fieldbyname('id_periodo').asstring) <> '' then
         periodo:=qsource.fieldbyname('id_periodo').asstring
       else
         periodo:='1';
   end;


   qsource.sql.clear;
   qsource.sql.add(' SELECT sfinal from rptstockper where id_articulo='+intToStr(id_articulo)+' and '
                  +' id_periodo='+periodo);
   qsource.open;

   If not qsource.eof then
     if trim(qsource.fieldbyname('sfinal').asstring) <> '' then
       el_stock:=qsource.fieldbyname('sfinal').asstring
     else
       el_stock:='0'
   else begin
     qsource.sql.clear;
     qsource.sql.add(' SELECT sinicial from articulo where id_articulo='+intToStr(id_articulo));
     qsource.open;

     if not qsource.eof then
       el_stock:=qsource.fieldbyname('sinicial').asstring
     else
       el_stock:='0';
   end;



   qsource.sql.clear;
   qsource.sql.add(' SELECT * from detmovart where id_articulo='+intToStr(id_articulo)+' and '
                  +' id_mov='+intToStr(id_movi)+' order by id_bodega');
   qsource.open;

   if not qsource.eof then begin
     //el_stock:=qsource.fieldbyname('enstock').asstring;
     stock_bodegas:='0.0';

     while not qsource.eof do begin
       stock_bodegas:=Format('%12.2f',[strToFloat(stock_bodegas) + qsource.fieldbyname('saldo').asfloat]);
       qstock.sql.clear;
       qstock.sql.add('update detmovart set enstock="'+el_stock+'" '
       +' where id_detmovart='+qsource.fieldbyname('id_detmovart').asstring);
       qstock.execsql;

       ultimo_id_detmovart:=qsource.fieldbyname('id_detmovart').asstring;
       ultimo_saldo:=qsource.fieldbyname('saldo').asstring;

       qsource.next;
     end;

     diferencia:=Format('%12.2f',[strtoFloat(el_stock) - strToFloat(stock_bodegas) + strtoFloat(ultimo_saldo)]);
     qstock.sql.clear;
     qstock.sql.add('update detmovart set saldo="'+diferencia+'", cant="'+diferencia+'" where id_detmovart='+ultimo_id_detmovart);
     qstock.execsql;
   end;


   //---------------------------------------



   qsource.sql.clear;
   qsource.sql.add('SELECT bdestino,borigen,ID_ARTICULO,id_bodega,'
   +' id_mov,id_detmovart,mov,id_bodorigen,id_boddestino,enstock,stockant,cant,debe,haber,saldo,costounit,preciounit '
   +' FROM DETMOVART'
   +' where id_mov>='+intToStr(id_movi)
   + fid_mov
   +' and id_articulo='+intToStr(id_articulo)
   //+' order BY id_mov,id_bodega,id_detmovart'); //Linea agrega por Alex. 28/04/2008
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

      {
      s:='update detmovart set enstock='+n2bd(stock)
       +' , saldo='+ n2bd(saldo)
       +' where id_articulo='+qsource.fieldbyname('id_articulo').asstring
       +' and id_bodega='+qsource.fieldbyname('id_bodega').asstring
       +' and id_Detmovart='+qsource.fieldbyname('id_detmovart').asstring;
      }

      //comentado este codigo ya que no modificaba el campo enstock de la detmovart
      //cuando se editaba una factura, lo que estaba incorrecto
      //28/04/2008. Alex

      s:='update detmovart set '
      +'  saldo='+ n2bd(saldo)
       +' where id_articulo='+qsource.fieldbyname('id_articulo').asstring
       +' and id_bodega='+qsource.fieldbyname('id_bodega').asstring
       +' and id_Detmovart='+qsource.fieldbyname('id_detmovart').asstring;
      //Fin comentario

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
    FormatSettings.decimalseparator:='.';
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

{s:='SELECT COSTOUNIT FROM DETMOVART WHERE ID_ARTICULO=+'
 +art.text+' ORDER BY ID_DETMOVART DESC LIMIT 1';
PQuery(qstock,s,'o','Factura Mov');      }

     s:='SELECT precio FROM articulo WHERE ID_ARTICULO='+art.Text;
     PQuery(qstock,s,'o','Factura Mov');


costo:=qstock.fieldbyname('precio').asfloat;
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
         +Format('%12.2f',[saldoArt])+','
         +n2bd(cant_articulo)+','
         +'0,'
         +Format('%12.2f',[SaldoARt*Costoart])+','
         +Format('%12.2f',[CostoArtant])+','
         +Format('%12.2f',[CostoArt])+','
         +Format('%12.2f',[StockArtant])+','
         +ID_BODEGA+','
         +id_centroIngreso+',"COMPRA PROVEEDOR","'
         + vBDestino+'"'
         +')';
         PQuery(query1,squery,'e','FormEOrd: ingresando detalle movimientos articulos');
         squery:='update articulo set SUBIDA_CLOUD=0,precio='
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
         +Format('%12.2f',[saldoArt])+','
         +n2bd(cant_articulo)+','
         +'0,'
         +Format('%12.2f',[SaldoARt*Costoart])+','
         +Format('%12.2f',[CostoArtant])+','
         +Format('%12.2f',[CostoArt])+','
         +Format('%12.2f',[StockArtant])+','
         +ID_BODEGA+','
         +id_centroIngreso+',"COMPRA PROVEEDOR","'
         + vBDestino+'"'
         +')';
         PQuery(query1,squery,'e','FormEOrd: ingresando detalle movimientos articulos');
         squery:='update articulo set SUBIDA_CLOUD=0,precio='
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
   FormatSettings.DecimalSeparator:='.';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';
   FormatSettings.DateSeparator:='-';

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



procedure TFrmUtilitarios.Procesa_CentralClick(Sender: TObject);
var
json1,linea,linea1,llave_cierre,llave_apertura:string;
factura_compra,opcion_documento,opcion_detalle:string;
Direccion:string;
Nombre,encabezado:string;
json:TextFile;
estado_envio:String;
corchete_cierre,corchete_apertura:string;
LHandler:TIdSSLIOHandlerSocketOpenSSL;
StrJson,s,NombreLog,html,ResponseCode:string;
jsonToSendWS:TStringStream;
Impuesto_corregido:Double;
tipo,Columnas,JJ:Integer;
jsonOrigen,jsonDestino,JsonNdoc,movimiento:String;
URL_WS_SOFTLAND:String;
begin

/// VALIDO EL TIPO DE TRASPASO ENTRE LOCALES
///  1 : Transferencias
///  2 : Guias de despacho
  linea:='';
  linea1:='';
  llave_apertura:='{';
  llave_cierre:='},';
  corchete_apertura:='[';
  corchete_cierre:=']';
  tipo:=StrToInt(Central_Tipo.Text);
  movimiento:=Central_Num.Text;
if tipo=1 then
Begin

s:='select cl.id_cliente,cl.RUT,cl.DV,cl.NOMBRE,tr.ID_TRANSFERENCIA,tr.NDOCTO,tr.ID_BORIGEN,tr.ID_BDESTINO,dt.ID_ARTICULO,dt.CANTIDAD '
   +'from clientes cl, transferencia tr, detalle_transferencia dt '
   +'where tr.ID_TRANSFERENCIA=dt.ID_TRANSFERENCIA and cl.id_cliente=tr.id_cliente and tr.id_mov='+Movimiento;
  PQuery(ModuloBD.qvacia3,s,'o','Proceso Recetas:');

  NombreLog:=ExtractFilePath(ParamStr(0))+'CentralAbastecimiento.txt';

  AssignFile(json,NombreLog);
      {$i-}
    append(json);
      {$i+}

if IOResult<>0 then
      Rewrite(json);
encabezado:='';
linea:='';
json1:='';

   encabezado:=llave_apertura+'"Transferencia":'+corchete_apertura;
     if not ModuloBD.qvacia3.Eof Then
       begin
          linea:=llave_apertura+
          '"id_transferencia":"'+ModuloBD.qvacia3.FieldByName('id_guia').AsString+'",'
          +'"id_mov":"'+ModuloBD.qvacia3.FieldByName('id_mov').AsString+'",'
          +'"id_proveedor":"'+ModuloBD.qvacia3.FieldByName('id_proveedor').AsString+'",'
          +'"nguia":"'+ModuloBD.qvacia3.FieldByName('nguia').AsString+'",'
          +'"nombre":"'+ModuloBD.qvacia3.FieldByName('nombre').AsString+'",'
          +'"detalle_transferencia":"'+ModuloBD.qvacia3.FieldByName('nombre').AsString+'"'
          +llave_cierre;
          json1:=json1+linea;

             while not ModuloBD.qvacia3.Eof do
                begin
                    linea:=llave_apertura+
                   '"id_articulo":"'+ModuloBD.qvacia3.FieldByName('id_guia').AsString+'",'
                   +'"cantidad":"'+ModuloBD.qvacia3.FieldByName('id_mov').AsString+'",'
                   +'"preciounit":"'+ModuloBD.qvacia3.FieldByName('id_proveedor').AsString+'",'
                   +'"nguia":"'+ModuloBD.qvacia3.FieldByName('nguia').AsString+'",'
                   +'"nombre":"'+ModuloBD.qvacia3.FieldByName('nombre').AsString+'",'
                   +llave_cierre;
                   json1:=json1+linea;
                   ModuloBD.qvacia3.Next;
                end;
        end;

 json1:=corchete_apertura+copy(json1,0,Length(json1)-1)+corchete_cierre;

End;

if Tipo=2 then
begin
   s:='select g.ID_GUIA,pro.id_proveedor,g.NGUIA,pro.NOMBRE,dg.ID_ARTICULO,a.NOMBRE,dg.CANTIDAD2,'
     +'dg.PRECIO2 from guia g, detalle_guia dg,proveedor pro,articulo a '
     +'where g.id_guia=dg.ID_GUIA and pro.id_proveedor=g.ID_PROVEEDOR and a.ID_ARTICULO=dg.ID_ARTICULO '
     +'and g.ID_GUIA='+Movimiento;
   PQuery(ModuloBD.qvacia3,s,'o','Proceso Recetas:');

  NombreLog:=ExtractFilePath(ParamStr(0))+'CentralAbastecimiento.txt';

  AssignFile(json,NombreLog);
      {$i-}
    append(json);
      {$i+}

if IOResult<>0 then
      Rewrite(json);
encabezado:='';
linea:='';
json1:='';

   encabezado:=llave_apertura+'"Guia":'+corchete_apertura;
     if not ModuloBD.qvacia3.Eof Then
       begin
          linea:=llave_apertura+
          '"id_guia":"'+ModuloBD.qvacia3.FieldByName('id_guia').AsString+'",'
          +'"id_mov":"'+ModuloBD.qvacia3.FieldByName('id_mov').AsString+'",'
          +'"id_proveedor":"'+ModuloBD.qvacia3.FieldByName('id_proveedor').AsString+'",'
          +'"nguia":"'+ModuloBD.qvacia3.FieldByName('nguia').AsString+'",'
          +'"nombre":"'+ModuloBD.qvacia3.FieldByName('nombre').AsString+'",'
          +'"detalle_guia":"'+ModuloBD.qvacia3.FieldByName('nombre').AsString+'"'
          +llave_cierre;
          json1:=json1+linea;

             while not ModuloBD.qvacia3.Eof do
                begin
                    linea:=llave_apertura+
                   '"id_articulo":"'+ModuloBD.qvacia3.FieldByName('id_guia').AsString+'",'
                   +'"cantidad":"'+ModuloBD.qvacia3.FieldByName('id_mov').AsString+'",'
                   +'"preciounit":"'+ModuloBD.qvacia3.FieldByName('id_proveedor').AsString+'",'
                   +'"nguia":"'+ModuloBD.qvacia3.FieldByName('nguia').AsString+'",'
                   +'"nombre":"'+ModuloBD.qvacia3.FieldByName('nombre').AsString+'",'
                   +llave_cierre;
                   json1:=json1+linea;
                   ModuloBD.qvacia3.Next;
                end;
        end;

 json1:=corchete_apertura+copy(json1,0,Length(json1)-1)+corchete_cierre;

end;

if tipo=3 then
begin
    s :='SELECT n.id_pedido as id_pedido,ar.id_articulo as id,n.bodega_origen as origen,n.bodega_destino as destino,'
       +'n.descripcion,n.observacion,n.fecha_ingreso,ar.NOMBRE as nombre,np.cantidad as cantidad,'
       +'un.NOMBRE as unidad,np.costo as costo,(np.cantidad * np.costo) as total,un.ID_UNIDAD '
       +'FROM articulo ar,unidad un,conversion_unid cu, nota_pedido_detalle np,nota_pedido n '
       +'WHERE ar.id_articulo=cu.ID_ARTICULO and id_unid_inventario=un.ID_UNIDAD and np.id_Articulo=ar.id_Articulo and n.id_pedido=np.id_pedido '
       +'and np.id_pedido='+Movimiento+' ORDER BY ar.NOMBRE asc';
   PQuery(ModuloBD.qvacia3,s,'o','Proceso Recetas:');

  NombreLog:=ExtractFilePath(ParamStr(0))+'CentralAbastecimiento.txt';

  AssignFile(json,NombreLog);
      {$i-}
    append(json);
      {$i+}

if IOResult<>0 then
      Rewrite(json);
encabezado:='';
linea:='';
json1:='';

     if not ModuloBD.qvacia3.Eof Then
       begin
          linea1:=llave_apertura+
          '"id_nota":"'+ModuloBD.qvacia3.FieldByName('id_pedido').AsString+'",'
          +'"origen":"'+ModuloBD.qvacia3.FieldByName('origen').AsString+'",'
          +'"destino":"'+ModuloBD.qvacia3.FieldByName('destino').AsString+'",'
          +'"descripcion":"'+ModuloBD.qvacia3.FieldByName('descripcion').AsString+'",'
          +'"observacion":"'+ModuloBD.qvacia3.FieldByName('observacion').AsString+'",'
          +'"fecha_ingreso":"'+ModuloBD.qvacia3.FieldByName('fecha_ingreso').AsString+'",'
          +'"detalle_guia":';
          jsonOrigen:=ModuloBD.qvacia3.FieldByName('origen').AsString;
          jsonDestino:=ModuloBD.qvacia3.FieldByName('destino').AsString;
          JsonNdoc:=ModuloBD.qvacia3.FieldByName('id_pedido').AsString;
             while not ModuloBD.qvacia3.Eof do
                begin
                    linea:=llave_apertura+
                   '"id_articulo":"'+ModuloBD.qvacia3.FieldByName('id').AsString+'",'
                   +'"cantidad":"'+ModuloBD.qvacia3.FieldByName('cantidad').AsString+'",'
                   +'"unidad":"'+ModuloBD.qvacia3.FieldByName('id_unidad').AsString+'",'
                   +'"costo":"'+ModuloBD.qvacia3.FieldByName('costo').AsString+'",'
                   +'"total":"'+ModuloBD.qvacia3.FieldByName('total').AsString+'"'
                   +llave_cierre;
                   json1:=json1+linea;
                   ModuloBD.qvacia3.Next;
                end;
        end;
     json1:=linea1+corchete_apertura+copy(json1,0,Length(json1)-1)+corchete_cierre+copy(llave_cierre,0,Length(llave_cierre)-1);

end;

if json1<>'' then
 begin
      URL_WS_SOFTLAND:='methodo.abastecimiento.cl';
      jsonToSendWs := TStringStream.Create(json1,TEncoding.UTF8);
      LHandler:=TIdSSLIOHandlerSocketOpenSSL.Create(nil);
      CAbastecimiento.IOHandler:=LHandler;
      CAbastecimiento.Request.ContentType:='application/json';
      CAbastecimiento.Request.ContentEncoding:='utf-8';
      CAbastecimiento.Request.BasicAuthentication:=False;
      CAbastecimiento.Request.Method:='Post';
      CAbastecimiento.HandleRedirects:=True;
      CAbastecimiento.ReadTimeout:=5000;
      CAbastecimiento.Request.CustomHeaders.Values['ndoc']:=JsonNdoc;
      CAbastecimiento.Request.CustomHeaders.Values['idlocal']:=jsonOrigen;
      CAbastecimiento.Request.CustomHeaders.Values['iddestino']:=jsonDestino;
      CAbastecimiento.Request.CustomHeaders.Values['idcloud']:='a4fd8cb273e5c12519629555ca439c2513063af1f59fe7a65135c0f751bbaa36370627a27fe55511ab312dab66b378b2808ac5eea824072a00014feb9c4d69c5e2de80177c57fa4eb27767523d88aa41';

        try
                 CAbastecimiento.Post('http://'+URL_WS_SOFTLAND+'/RecibeTransferencia/',jsonToSendWS);
                 ResponseCode := IntToStr(CAbastecimiento.ResponseCode);
                 ShowMessage(ResponseCode);
         Except
                  on E : Exception do begin
                        ShowMessage('No se logro con el servidor'+E.ClassName+' '+E.Message);

                    End;

         end;
 end;
end;








procedure TFrmUtilitarios.FormShow(Sender: TObject);
begin
  art.SetFocus;
end;

procedure TFrmUtilitarios.sportClick(Sender: TObject);
begin
  frmSport.showmodal;
end;

procedure TFrmUtilitarios.BitBtn2Click(Sender: TObject);
var id_receta,s,recetas_sin_elaborados:string;
    tiene_elaborado:boolean;
    CostoPromArt:real;
begin

 //-----------------actualizar costo de las recetas -----------------------------------------
//  s:='select id_receta from articulo where id_receta is not null and id_receta<>0';
  s:='select id_receta from receta where id_receta is not null and id_receta<>0';
  Q1.SQL.clear;
  Q1.sql.add(s);
  Q1.open;

  pbar.Max:=q1.RecordCount;
  pbar.Position:=0;

  recetas_sin_elaborados:='99999';

  while not Q1.eof do begin
    pbar.StepIt;
    application.processmessages;

    id_receta:=Q1.fieldbyname('id_receta').asstring;

    s:='select id_articulo from receta_ingrediente where id_receta='+id_receta+' and id_articulo is not null';
    Q2.SQL.clear;
    Q2.sql.add(s);
    Q2.open;

    tiene_elaborado:=false;
    While not Q2.eof do begin
      s:='select id_receta from articulo where id_articulo = '+Q2.fieldbyname('id_articulo').asstring;
      Q3.SQL.clear;
      Q3.sql.add(s);
      Q3.open;

      if trim(Q3.fieldbyname('id_receta').asstring)<>'' then
        tiene_elaborado:=true;

      Q2.next;
    end;

    if not tiene_elaborado then
      recetas_sin_elaborados:=recetas_sin_elaborados + ',' + trim(Q1.fieldbyname('id_receta').asstring);

    Q1.next;
  end;



  s:='select id_receta from receta where id_receta in ('+recetas_sin_elaborados+') order by id_receta';
  Q1.SQL.clear;
  Q1.sql.add(s);
  Q1.open;

  pbar.Max:=q1.RecordCount;
  pbar.Position:=0;

  Q1.first;
  While not Q1.Eof do begin

    // ---- actualizar costos de los articulos en la receta -------------------------------
    application.ProcessMessages;
    pbar.StepIt;

    s:='SELECT id_articulo FROM receta_ingrediente WHERE id_receta='+Q1.fieldbyname('id_receta').asstring+' and id_articulo is not null and id_articulo <> ""';
    Q2.SQL.clear;
    Q2.sql.Add(s);
    Q2.Open;

    While not Q2.eof do begin
      CostoPromArt:=FnCostoPromArtRec(Q2.Fieldbyname('id_articulo').asInteger);

      s:='UPDATE receta_ingrediente SET SUBIDA_CLOUD=0,costo=round(('+ FloatToStr(CostoPromArt)+' * cantidad) ,2) WHERE id_articulo='+Q2.fieldbyname('id_articulo').asstring+' AND id_receta = '+Q1.fieldbyname('id_receta').asstring;
      Q3.sql.clear;
      Q3.sql.add(s);
      Q3.execSql;

      Q2.next;
    end;

    //-----------------------------actualixzar costos de las sub recetas EN la receta----------

    s:='SELECT id_subreceta FROM receta_ingrediente WHERE id_receta='+Q1.fieldbyname('id_receta').asstring+' and id_subreceta is not null and id_subreceta <> ""';
    Q2.SQL.clear;
    Q2.sql.Add(s);
    Q2.Open;

    While not Q2.eof do begin
      s:='SELECT costoporcion FROM subreceta WHERE id_subreceta='+Q2.fieldbyname('id_subreceta').asstring;
      Q3.sql.clear;
      Q3.sql.add(s);
      Q3.open;

      if (not Q3.eof) and (trim(Q3.fieldbyname('costoporcion').asstring)<>'') then begin
        s:='UPDATE receta_ingrediente SET SUBIDA_CLOUD=0,costo=round(('+ Q3.fieldbyname('costoporcion').asstring +' * cantidad) ,2) WHERE id_receta='+Q1.fieldbyname('id_receta').asstring+' AND id_subreceta = '+Q2.fieldbyname('id_subreceta').asstring;
        Q3.sql.clear;
        Q3.sql.add(s);
        Q3.execSql;
      end;

      Q2.next;
    end;

    //---------------- actualizar el costo de la receta -------------

    s:='SELECT sum(costo) as suma FROM receta_ingrediente WHERE id_receta='+Q1.fieldbyname('id_receta').asstring;
    Q2.SQL.clear;
    Q2.sql.Add(s);
    Q2.Open;

    if (not Q2.eof) and (trim(Q2.fieldbyname('suma').asstring)<>'') then begin
        s:='UPDATE receta SET SUBIDA_CLOUD=0,costoporcion=round(('+ Q2.fieldbyname('suma').asstring +'/porciones) ,2) WHERE id_receta='+Q1.fieldbyname('id_receta').asstring;
        Q3.sql.clear;
        Q3.sql.add(s);
        Q3.execSql;

        s:='select costoporcion from receta where id_receta='+Q1.fieldbyname('id_receta').asstring;
        Q3.sql.clear;
        Q3.sql.add(s);
        Q3.open;

        s:='UPDATE articulo SET SUBIDA_CLOUD=0,precio="'+ Q3.fieldbyname('costoporcion').asstring +'", ultprecio="'+ Q3.fieldbyname('costoporcion').asstring +'" WHERE id_receta='+Q1.fieldbyname('id_receta').asstring;
        Q4.sql.clear;
        Q4.sql.add(s);
        Q4.execSql;
    end;

    Q1.next;
  end;


 



  showmessage('Finalizado');
end;

procedure TFrmUtilitarios.BitBtn3Click(Sender: TObject);
var s:string;

begin
 //----- ultimo proceso


    s:='SELECT id_receta FROM articulo where id_receta is not null and id_receta <> 0';
    Q2.SQL.clear;
    Q2.sql.Add(s);
    Q2.Open;

    pbar.Max:=q2.RecordCount;
    pbar.Position:=0;

    While not Q2.eof do begin
      pbar.StepIt;
      application.processmessages;

      s:='SELECT costoporcion FROM receta WHERE id_receta='+Q2.fieldbyname('id_receta').asstring;
      Q3.sql.clear;
      Q3.sql.add(s);
      Q3.open;

      if (not Q3.eof) and (trim(Q3.fieldbyname('costoporcion').asstring)<>'') then begin
        s:='UPDATE articulo SET SUBIDA_CLOUD=0,precio = "'+Q3.fieldbyname('costoporcion').asstring+'", ultprecio = "'+Q3.fieldbyname('costoporcion').asstring+'" WHERE id_receta = '+Q2.fieldbyname('id_receta').asstring;
        Q4.sql.clear;
        Q4.sql.add(s);
        Q4.execSql;
      end;

      Q2.next;
    end;

    showmessage('finalizado');
end;

procedure TFrmUtilitarios.BitBtn4Click(Sender: TObject);
var s:string;

begin
 //----- ultimo proceso


    s:='SELECT id_articulo, precio FROM articulo';
    Q2.SQL.clear;
    Q2.sql.Add(s);
    Q2.Open;

    pbar.Max:=q2.RecordCount;
    pbar.Position:=0;

    While not Q2.eof do begin
      pbar.StepIt;
      application.processmessages;

        s:='UPDATE detmovart set '
        +' costounit = "'+Q2.fieldbyname('precio').asstring+'", '
        +' costounitant= "'+Q2.fieldbyname('precio').asstring+'", '
        +' preciounit = "'+Q2.fieldbyname('precio').asstring+'" '
        +' WHERE id_articulo = '+Q2.fieldbyname('id_articulo').asstring;
        Q4.sql.clear;
        Q4.sql.add(s);
        Q4.execSql;

      Q2.next;
    end;

    showmessage('finalizado');

end;

end.






