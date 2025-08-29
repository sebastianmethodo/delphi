unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBTables, Db, StdCtrls, ComCtrls, Buttons;

type
  TForm1 = class(TForm)
    RepairStock: TButton;
    QStock: TQuery;
    Tart: TTable;
    FamiliaVenta: TButton;
    VHist: TTable;
    venta: TQuery;
    pbar: TProgressBar;
    Button1: TButton;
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
    Button5: TButton;
    procedure RepairStockClick(Sender: TObject);
    procedure FamiliaVentaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure VentaHistClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure checkClick(Sender: TObject);
    procedure Button5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;
type cuenta=record
  id_mesa,consumo,descuento,fpago,pedido:real;
end;
var
  Form1: TForm1;
  Ctas:array[1..10000] of cuenta;

implementation

{$R *.DFM}

procedure TForm1.RepairStockClick(Sender: TObject);
var i:integer;
begin
 i:=1;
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

procedure TForm1.FamiliaVentaClick(Sender: TObject);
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

procedure TForm1.Button1Click(Sender: TObject);
var i:integer;
begin
 i:=1;
 with TArt do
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
      next;
      i:=i+1;
   end;
 Showmessage('proceso terminado');
end;

procedure TForm1.VentaHistClick(Sender: TObject);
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

procedure TForm1.Button2Click(Sender: TObject);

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

procedure TForm1.BitBtn1Click(Sender: TObject);
begin
Application.Terminate;
end;

procedure TForm1.Button4Click(Sender: TObject);
var max,i:integer;
    smesa,sfpago,spedido:string;
    consumo, Descto, Pedido,fpago:real;
begin
   shortdateformat:='mm/dd/yyyy';
   consumo:=0;
   descto:=0;
   pedido:=0;
   fpago:=0;
   if (check.Checked) then begin
     smesa:='select * from mesa where consumo>0 order by id_mesa';
     spedido:='select id_mesa,sum(preciounit*cantidad) as pedido from pedido '
      +' group by id_mesa order by id_mesa';
      sfpago:='select id_mesa,sum(monto) as monto from fpago_mesa'
      +' group by id_mesa order by id_mesa';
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
    +DateToStr(hasta.date)+'" and monto>0'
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

      consumo:=consumo+ctas[i].consumo;
      descto:=descto+  ctas[i].descuento;
      inc(i);
      qsource.NEXT;
   end;
   qsource.sql.clear;
   qsource.sql.add(spedido);
   qsource.open;
//   showmessage(qsource.sql.text);
   i:=1;
   while not qsource.eof do begin
      pbar.stepit;
//      if (ctas[i].id_mesa=qsource.fieldbyname('id_mesa').asInteger)
  //      then begin
         ctas[i].pedido:=qsource.fieldbyname('pedido').asInteger;
         pedido:=pedido+ctas[i].pedido;
         inc(i);
    //  end;
      qsource.NEXT;
   end;

   qsource.sql.clear;
   qsource.sql.add(sfpago);
   qsource.open;
  // showmessage(qsource.sql.text);
   i:=1;
   while not qsource.eof do begin
      pbar.stepit;
//      if (ctas[i].id_mesa=qsource.fieldbyname('id_mesa').asInteger)
//        then begin
         ctas[i].fpago:=qsource.fieldbyname('monto').asInteger;
         fpago:=fpago+ctas[i].fpago;
         inc(i);
//      end;
      qsource.NEXT;
   end;

   for i:=1 to 10000 do begin

       if (ctas[i].consumo<>ctas[i].pedido) then begin
         showmessage('ERROR EN VENTA MESA CONSUMO<>PEDIDO:'+ FloatToSTr(ctas[i].id_mesa));
         exit;
         end;
       if (ctas[i].consumo+ctas[i].descuento<>ctas[i].fpago) then begin
         showmessage('ERROR EN VENTA MESA CONSUMO+DESCTO<>FPAGO:'+ FloatToSTr(ctas[i].id_mesa));
         exit;
         end;
       if ((ctas[i].consumo=0) and (ctas[i].descuento<>0)) then begin
         showmessage('ERROR EN VENTA MESA CONSUMO-DESCUENTO:'+ FloatToSTr(ctas[i].id_mesa));
         exit;
         end;


   end;
   qstock.close;
   qsource.close;
   showmessage('CONSUMO:'+FloatToStr(consumo)+#10
   +'PEDIDO:'+FloatToStr(pedido)+#10
   +'FPAGO:'+FloatToStr(fpago)+#10
   +'DESCUENTO:'+FloatToStr(descto)+#10

   );
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
desde.date:=date;
hasta.date:=date;
end;

procedure TForm1.checkClick(Sender: TObject);
begin
desde.enabled:=false;
hasta.enabled:=false;
end;

procedure TForm1.Button5Click(Sender: TObject);
var i:integer;
begin
 i:=1;
 with TArt do begin
   first;
   while not eof do begin
      qstock.sql.clear;
      qstock.SQL.add('Insert into Conversion_unid (id_articulo,id_unid_compra,id_unid_inventario,'
       +'  invxcompra,recetaxinv)'
       +' values ('
        +  fieldbyname('id_articulo').asString+','
        +'1,1,1,1000)'
        );
       //showmessage(qstock.sql.strings[0]);
       qstock.ExecSQL;
      next;
   end;
 Showmessage('proceso terminado');
 end;
end;

end.
