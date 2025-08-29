unit UObjetos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons, Grids, Printers, Db, DBTables,DecGral,UFrmReport,
  SHELLAPI,ufrmteclado;
type

 TDesctoGrupoMBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
    id_descuento:integer;

 end;

 TProductoLibreBtn = class(TBitBtn)
 private
   procedure Click;override;
 public
   fid:integer;
   Precio1,Precio2,Precio3:real;
   FamReq:integer;
   ProdFamReq,ClaseProducto:integer;
   SigPantalla:String;
 end;

 TImprimeGuiaTRBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
    id_TipoPago:integer;

 end;

 TComparteProductoBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;

 TPagarMesaEfectivoBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
    id_TipoDocto:integer;
    SigPantalla:String;

 end;

 TDescargaOpBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;

 TCuadraturaGBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;

 TPagoCh_RestBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
  id_tipoPago:integer;
 end;

 TInicioCajaBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;

 TPagoTotalBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
  id_tipoPago:integer;
 end;

 TProductoConvBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;

 TAnulaDoctoBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
    id_tipoDocto:integer;
 end;

 TRepFPagoBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;

 TBorraPedidoFFBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;

 TAnulaTransFFBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;


 TPagoInfoBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
  id_tipoPago:integer;
 end;


 TProductoBtn = class(TBitBtn)
 private
   procedure Click;override;
 public
   uid:integer;
   Precio1,Precio2,Precio3:real;
   FamReq:integer;
   ProdFamReq,ClaseProducto,id_grupomayor,id_familia:integer;
   SigPantalla:String;
 end;

 TClienteBtn = class(TBitBtn)
 private
   procedure Click;override;
 public
 end;

 TSalirBtn = class(TBitBtn)
 private
   procedure Click;override;
 public
   Pantalla:real;
 end;

 TSalonBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;


 TPagarSillaBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;

 TRePgBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;
 TAvPgBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;

 TEgresoCajaBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
  id_tipoPago:integer;
 end;

 TCuadraturaBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;

 TEliminaProdBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;
 TShowPantallaBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
  pantalla:string;
 end;

 TSetSillaBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;

 TPrintCuentaBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;

 TPrintCuentaSBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;

 TSeparaSillaBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;

 TSetCorrelativoBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
     id_TipoDocto:integer;
 end;

 TShutdownBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
 end;
 TPagarMesaBtn = class(TBitBtn)
 private
     procedure Click;override;
 public
    id_TipoDocto:integer;
    SigPantalla:String;
 end;

Procedure CreaDesctoGrupoMBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaProductoLibreBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);

Procedure CreaComparteProductoBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaInicioCajaBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaProductoConvBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaAnulaDoctoBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaRepFPagoBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaBorraPedidoFFBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaAnulaTransFFBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaPagoInfoBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaProductoBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer;
          vSigPantalla:String);
Procedure CreaClienteBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaCuadraturaBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaShowPantallaBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaEliminaProdBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaSetSillaBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaPrintCuentaBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaPrintCuentaSBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaSeparaSillaBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaSetCorrelativoBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure ShutdownBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaEGresoCajaBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaPagarSillaBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaRePgBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaAvPgBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaSalirBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaSalonBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaPagarMesaBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer;
          VSigPantalla:String);
Procedure CreaPagoTotalBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaPagoCh_RestBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaCuadraturaGBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaDescargaOpBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaPagarMesaEfectivoBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
Procedure CreaImprimeGuiaTRBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);

function ExecuteFile(const FileName, Params, DefaultDir: string;
  ShowCmd: Integer): THandle;
implementation

uses Operacion, login, DmBD, UFrmLayout, UFrmAutorReq, UFrmMsgPanel,
  UFrmSetInvitados,UFrmSetCorrelativo,UFrmInfoFPago,Shared,UFrmDatosCliente,uFrmSelReport;

procedure TDesctoGrupoMBtn.Click;
var
 StringList:TStringList;
 isOK:boolean;
 s:string;
 id_grupo,i:integer;
 montoDescto,PorcDescto:real;

begin
 inherited Click;
 isOK:=false;
 Tipo_Descto:=Caption;
 If (Accion <>-1) then exit;
 if Operador.Privilegio[DESCUENTOS] then isOK:=true
 else
    if (AutoReq(DESCUENTOS)=1) then
            isOK:=true
    else isOK:=false;
 if (isOK) then begin
   gid_descuento:=id_descuento;
   with ModuloBD.qVacia do begin
     sql.Clear ;
     sql.add('Select nombre,Valor,valor1  as id_grupo from Tipo_Pago where id_tipoPago='
          + FloatToStr(id_descuento));
     open;
     id_grupo:=fieldbyname('id_grupo').asinteger;
     PorcDescto:=fieldbyname('valor').asfloat;
     montoDescto:=0;
     for i:=0 to FrmOperacion.Prodlb.items.count-1 do begin
        if (Pedido[i].id_grupomayor=id_grupo) and (Pedido[i].id>0) then
          MontoDescto:=MontoDescto+Pedido[i].precio
     end;
     MontoDescto:=MontoDescto*PorcDescto/100;
     SetMontoDescto(id_descuento,montodescto)

   end;
 end;
end;

procedure TProductoLibreBtn.Click;
var PID,cantidad,r,code:integer;
    s:string;
begin
 inherited Click;
 FrmTeclado.caption:=MSGPDV20;
 //NprodLibre y PProdLibre declaradas en DECGRAL
 //y cargagas en FrmTeclado
 frmTeclado.showmodal;
 if (frmOperacion.einput.text<>'') then begin
  val(frmOperacion.einput.text,R,Code);
  if (Code=0) then
   cantidad:=StrToInt(frmoperacion.einput.text)
  else cantidad:=1;

 end
  else cantidad:=1;
 gpid:=FnNextIdProducto;
 gfid:=fid;
 //showmessage(IntToStr(gpid));
 with DMGRAL do begin
   tblProducto.open;
   tblProducto.append;
   tblProducto.fieldbyname('id_producto').value:=gpid;
   tblProducto.fieldbyname('Nombre').value:='';
   tblProducto.fieldbyname('Descripcion').value:=NProdLibre;
   tblProducto.fieldbyname('id_familia').value:=fid;
   tblProducto.fieldbyname('Precio1').value:=PProdLIbre;
   try
   tblProducto.post;
   except

   end;
   tblProducto.close;
 end;

 AgregaProdList(Cantidad,NProdLibre,
        Cantidad*PProdLibre,GPid,1,fid,StrToInt(FrmOperacion.lblnsilla.caption),ClaseProducto,' ',vProductoHijo);

end;

procedure TImprimeGuiaTRBtn.Click;
var ndocumentos,i,idoc:integer;
    id_tipoDocto,id_cliente:integer;
    TotalDocto:real;
    s,Glosa:string;
begin
 inherited Click;
     if MessageDlg('IMPRESIÓN DE GUÍAS CONVENIOS. DESEA CONTINUAR?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

     s:='select valor from tipo_pago where id_tipoPago='
      +intToStr(id_tipoPago);
     PQuery(ModuloBD.qvacia2,s,'o','ImprimeGuiaTR:seleccionando id_cliente');
     id_cliente:=ModuloBD.qvacia2.fieldbyname('valor').asInteger;
     if id_cliente<>0 then begin
     id_tipoDocto:=3;
     totalDocto:=0;
     Glosa:='';
//     ShowMessage('id_mesa '+FrmOperacion.lblId_mesa.Caption);
     OpabrirCta(999);
     Ndocumentos:=PreparaImpGuiaTR(id_tipoPago,id_tipoDocto,MesaActiva.id);     //Prepara documentos para imprimir
//     ShowMessage('ndoc '+inttostr(Ndocumentos));
     if (Ndocumentos>=1) then begin
     i:=0;
     IDoc:=GetCorrelativoDocto(id_TipoDocto)-NDocumentos;
     while (i<Ndocumentos) do begin
       ShowMessage('Nº CUENTA ASIGNADO: '+IntToStr(MesaActiva.id)+'. PREPARE IMPRESORA Y PRESIONE OK');
       Imprimedocto(id_cliente,id_tipoDocto,Idoc+i,1,0,MesaActiva.id,0,TotalDocto,Glosa);
       inc(i);
     end;
     s:='Update Mesa set Cerrada="'+TimeToStr(Time)+'",'
           +'Consumo="'+FloatToStr(MesaActiva.Consumo)+'",'
           +'tDocto=0,'
           +'Propina="'+FloatToStr(MesaActiva.Propina)+'",'
           +'Tipo_Docto="Guia",'
           +'Descuento="'+FloatToStr(MesaACtiva.Descuento)+'",'
           +'NDoc="'+IntToStr(iDoc)+'",'
           +'id_TipoVenta=0'
           +' where id_mesa='
           +IntToStr(MesaActiva.id)+' and Cerrada IS NULL';
     PQuery(ModuloBD.qvacia2,s,'e','ImprimeGuiaTR:Cerrando mesa');
     end
     else showmessage('No se han registrado formas de pago para imprimir');
     end
     else Showmessage('SE DEBE ASOCIAR A LA FORMA DE PAGO EL CLIENTE PARA GENERAR LA GUIA');
   end;

end;


procedure TComparteProductoBtn.Click;
var ncomensales,i,j,k,id_pedido:integer;
    cant,dif,vid,vTotal:real;
    s,estado:string;
begin
 inherited Click;
 If (Accion <>-1) then exit;
 if ((PDVMODO=FASTFOOD) or ( MODOVENTADIRECTA)) then begin
   showmessage('Función no disponible en modo VENTA DIRECTA/AUTOSERVICIO');
   exit;
 end;
 k:=FrmOperacion.ProdLb.Items.Count-1;
 for i:=0 to FrmOperacion.ProdLb.Items.Count-1 do begin
   if (FrmOperacion.ProdLb.Selected[i]) then begin
     FrmSetInvitados.caption:=TFCOMPARTEPRODUCTO;
     ncomensales:=FrmSetInvitados.showmodal;
     if (nComensales<>-1) then begin
       s:='Select Id_pedido,cantidad from Pedido where id_mesa= '+IntToStr(MesaActiva.id)
       +' and nsilla='+IntToStr(Pedido[i].nsilla)+' and Id_producto='
       +IntToStr(Pedido[i].id);
       PQuery(ModuloBD.qvacia3,s,'o','COMPARTE PRODUCTO: Seleccionando id_pedido');
       id_pedido:=ModuloBD.qvacia3.fieldbyname('id_pedido').asInteger;
       if (id_pedido=0) then     //VERIFICO SI EL PRODUCTO FUE ENVIADO
         estado:=' '
       else estado:='E';
       MesaActiva.Consumo:=MesaActiva.Consumo-(Pedido[i].Precio);
       vTotal:=Pedido[i].Precio;
       dif:=0;
       cant:=StrToFloat(format('%10.2f',[Pedido[i].cantidad/NComensales]));
       dif:=Pedido[i].cantidad-cant*ncomensales;

       for j:=1 to ncomensales do begin
       {AgregaProdList(cant,indentacion+Pedido[i].nombre+' 1/'+IntToStr(ncomensales),
            vTotal,Pedido[i].id,
            j,
            pedido[i].claseProducto,intToSTr(ncomensales),vProductoHijo);}
        if (j=ncomensales) then cant:=cant+dif;
        AgregaProdList(cant,indentacion+Pedido[i].nombre,
            vTotal*cant,Pedido[i].id,Pedido[i].id_familia,Pedido[i].id_familia,
            j,
            pedido[i].claseProducto,intToSTr(ncomensales),vProductoHijo);
       if (id_pedido<>0) then begin //EL PRODUCTO NO FUE ENVIADO
         s:='insert into Pedido (Id_mesa,NSilla,Id_operador,Id_producto,cantidad,preciounit,hora,id_centroIngreso,Estado) values('+
                  IntToStr(MesaActiva.id)+','
                  +IntToStr(j)+','
                  +IntToStr(Operador.id)+','+
                  IntToStr(Pedido[i].id)+ ','+
                  n2bd(cant)+','+FloatToStr(vTotal)+
                  ',"'+TimeToStr(Time)+'"'
                  + ','+ IntToStr(Operador.centroIngreso)
                  + ',"'+ IntToStr(ncomensales)+'"'
                  +')';
          PQuery(ModuloBD.qvacia3,s,'e','COMPARTE PRODUCTO: Insertando productos');
          LbProdIdx:=LbProdIdx+1;
       end;
       end;
       FrmOperacion.ProdLb.Items.delete(i);
       s:='delete from pedido where id_pedido='+ IntToSTr(id_pedido);
       PQuery(ModuloBD.qvacia3,s,'e','COMPARTE PRODUCTO: Elimino producto maestro');
       //LbProdIdx:=LbProdIdx-1; //para poder enviar los productos compartidos
       k:=FrmOperacion.ProdLb.Items.Count;
       for j:=i to FrmOperacion.ProdLb.Items.Count-1 do
            Pedido[j]:=Pedido[j+1];
        Pedido[k].id:=0;
        Pedido[k].nsilla:=0;
        Pedido[k].cantidad:=0;
        Pedido[k].claseProducto:=0;
        Pedido[k].precio:=0;
        Pedido[k].Nombre:='';
        Pedido[k].Estado:='';
     end;
   end;
 end;



end;

procedure TPagarMesaEfectivoBtn.Click;
var
 StringList :TStringList;
 monto,Abono,diferencia:real;
 i,code,nconv:integer;
 PagarMesa:TPAgarMesaBtn;
begin
 inherited Click;
 if (Accion=aSalir) then exit;
   StringList := TStringList.Create;
   with StringList do begin
        Add('Efectivo');
        Add(floatToStr(MesaActiva.Total));
        Add('1000');
        Add('Pago Efectivo');
   end;
   FrmOperacion.ListaPagos.Rows[FrmOperacion.ListaPagos.rowcount-1]:=StringList;
   FrmOperacion.ListaPagos.rowcount:=FrmOperacion.ListaPagos.rowcount+1;
{   MesaActiva.abono:=MesaActiva.abono+MesaActiva.Total;
   Diferencia:=MesaActiva.abono-MesaActiva.total;
   MesaActiva.Cambio:= Diferencia;}
   StringList.free;
   PagarMesa:=TPagarMesaBtn.Create(application);
   PagarMesa.id_tipoDocto:=id_tipoDocto;
   PagarMesa.caption:=Caption;
   PagarMesa.click;
   PagarMesa.free;
   FrmOperacion.hide;
   Frmlogin.show;



end;

procedure TCuadraturaGBtn.Click;
var Ingresos,Egresos,Descuentos,Venta,Propinas:real;
     Invitados,id_centroIngreso:integer;
     sVtaTotal,squery,sCIngreso,stCingreso:string;
begin
 inherited Click;
  sCingreso:='';
 id_centroIngreso:=FrmSelReport.showmodal;
  squery:='select nombre,id_centroIngreso from centro_ingreso where id_centroIngreso='
  + intTostr(Id_centroIngreso);
  PQuery(ModuloBD.qvacia,squery,'o','FrmSelReport:Seleccionando centro Ingreso');
  if (ModuloBD.qvacia.fieldbyname('id_centroIngreso').asInteger<>0) then begin
      sCingreso:= ' f.id_centroingreso='+intToStr(id_centroIngreso)
                  +' and ';
     stCingreso:=ModuloBD.qvacia.fieldbyname('nombre').asString;
     sVtaTotal:=' and o.id_centroIngreso='    +intToStr(id_centroIngreso);
   end
   else begin
     sTCIngreso:='Todos';
     SVtaTotal:='';
     sCIngreso:='';
   end;

   Descuentos:=0;
   Ingresos:=0;
   Egresos:=0;
   Invitados:=0;
   Venta:=0;
   Propinas:=0;

   with ModuloBD.qventa do begin
    sql.clear;
    //INGRESOS
    sql.add('select tipo_pago,monto from fpago_mesa f,  tipo_pago t '
           +'where '
           + sCingreso
           +'f.id_tipoPago=t.id_tipoPago and (t.factor=1 or '
           +'t.factor=2 or t.factor=3 or t.factor=7 or t.factor=8 or t.factor=9) '
           +' order by tipo_pago');
    open;
    while not eof do begin
      Ingresos:=Ingresos+fieldbyname('monto').asFloat;
      next;
    end;

   end;
   //DESCUENTOS
   with ModuloBD.qventa do begin
    close;
    sql.clear;
    sql.add('select tipo_pago,monto from fpago_mesa f,  tipo_pago t '
           +'where '
           + sCingreso
           +'f.id_tipoPago=t.id_tipoPago and (t.factor=5) '
           +' order by tipo_pago');

    open;
    while not eof do begin
      Descuentos:=Descuentos+fieldbyname('monto').asFloat;
      next;
    end;
    active:=true;
   end;
   //PROPINAS
   with ModuloBD.qventa do begin
    close;
    sql.clear;
    sql.add('select tipo_pago,monto from fpago_mesa f,  tipo_pago t '
           +'where '
           + sCingreso
           +' f.id_tipoPago=t.id_tipoPago and (t.factor=6) '
           +' order by tipo_pago');

    open;
    while not eof do begin
      Propinas:=Propinas+fieldbyname('monto').asFloat;
      next;
    end;
    active:=true;
   end;
   //EGRESOS
   with ModuloBD.qventa do begin
    close;
    sql.clear;
    sql.add('select tipo_pago,monto from fpago_mesa f,  tipo_pago t '
           +'where '
           + sCingreso
           +' f.id_tipoPago=t.id_tipoPago and (t.factor=4) '
           +' order by tipo_pago');


    open;
    while not eof do begin
      Egresos:=Egresos+fieldbyname('monto').asFloat;
      next;
    end;
    active:=true;
   end;

   //TOTAL CAJA
   with ModuloBD.qVenta do Begin
    sql.clear;
    sql.add('select Sum(precioUnit*cantidad) Venta from pedido p,mesa m, operador o '
    +'where p.id_mesa=m.id_mesa and o.id_operador=m.creador'
    + sVtaTotal
    );
    open;
    Venta:=fieldbyname('venta').ASFloat;
    close;
   end;
   //INVITADOS
   with ModuloBD.qVenta do Begin
    sql.clear;
    sql.add('select Sum(invitados) Invitados from Mesa m,Operador o '
    +' where m.creador=o.id_operador'
    + sVtaTotal    );
    open;
    Invitados:=fieldbyname('Invitados').asInteger;
    close;
   end;
   LimpiaGrilla(FrmReport.sgResumen);
   if ((venta=0) or (invitados=0)) then begin
      showmessage('No se han generado transacciones aún');
      exit;
   end;
   FrmReport.GbResumen.visible:=true;
   FrmReport.GbDetalle.visible:=false;
   FrmReport.GbMesas.visible:=false;
   AgregaItemReporte('TOTAL VENTA:',Venta);
   AgregaItemReporte('TOTAL DESCUENTOS:',Descuentos);
   AgregaItemReporte('TOTAL PROPINAS:',Propinas);
   AgregaItemReporte('TOTAL EGRESOS:',Egresos);
   AgregaItemReporte('TOTAL INVITADOS:',Invitados);
   AgregaItemReporte('CONSUMO PROMEDIO:',Venta/Invitados);
   AgregaItemReporte('PORCENTAJE DESCUENTO:',-1*Descuentos*100/Venta);
   AgregaItemReporte('TOTAL CAJA:',Ingresos-Egresos);
   AgregaItemReporte('TOTAL CAJA S/PROPINA:',Ingresos-Egresos-Propinas);
//   AgregaItemReporte('INGRESO VENTA:',Venta+Descuentos);
//   AgregaItemReporte('INGRESO CAJA:',Ingresos);
   AgregaItemReporte('TOTAL POR PAGAR:',Venta+Propinas-Ingresos+Descuentos);



   FrmReport.caption:='REPORTE DE CUADRATURA - '+ uppercase(stcIngreso);
   FrmReport.showmodal;
   LogTransaccion(Operador.id,TRCUADRATURA,'REPORTE CUADRATURA Global :'+uppercase(scIngreso),1,-1);


end;

procedure TDescargaOpBtn.Click;
var squery:string;
 sl:TStringList;
begin
 inherited Click;
 LimpiaGrilla(FrmReport.sgOperador);
 FrmReport.gbOperador.visible:=true;
 FrmReport.gbResumen.visible:=false;
 FrmReport.gbMesas.visible:=false;
 FrmReport.gbDetalle.visible:=false;

   sl:= TStringList.Create;
   with sl do begin
        Add('#ID');
        Add('OPERADOR');
        Add('CENTRO INGRESO');
        Add('#C');
   end;
  FrmReport.sgOperador.rows[FrmReport.sgOperador.rowcount-1]:=Sl;
  FrmReport.sgOperador.rowcount:=FrmReport.sgOperador.rowcount+1;
  FrmReport.sgOperador.Fixedrows:=1;
  sl.free;
// squery:='select distinct o.id_operador,o.nombre,o.id_centroIngreso from operador o, mesa m where m.creador=o.id_operador and m.consumo>0';
  squery:='select distinct o.id_operador,o.nombre,o.id_centroIngreso from operador o where id_operador<>0';
 PQuery(ModuloBD.qvacia,squery,'o','Arqueo Operador: Modificando monto');
 while not ModuloBD.qvacia.eof do begin
  sl:= TStringList.Create;
   with sl do begin
        Add(ModuloBD.qvacia.fieldbyname('id_operador').asString);
        Add(ModuloBD.qvacia.fieldbyname('Nombre').asString);
        Add(ModuloBD.qvacia.fieldbyname('id_centroIngreso').asString);
        Add('');
   end;
   FrmReport.sgOperador.rows[FrmReport.sgOperador.rowcount-1]:=Sl;
   sl.free;
   FrmReport.sgOperador.rowcount:=FrmReport.sgOperador.rowcount+1;
   ModuloBD.qvacia.next;
 end;
 FrmReport.showmodal;
 FrmReport.gbOperador.visible:=false;
 FrmReport.gbDescarga.visible:=false;

end;

procedure TInicioCajaBtn.Click;
var Montoinicio:real;
    squery:string;
    isOK:boolean;
begin
 inherited Click;
 isOK:=false;
 If (Accion <>-1) then exit;
 if Operador.Privilegio[INICIOCAJA] then isOK:=true
 else
    if (AutoReq(INICIOCAJA)=1) then
            isOK:=true
    else isOK:=false;
 IF (isOk) then begin
 FrmSetInvitados.caption:=TFINICIOCAJA;
 MontoInicio:=FrmsetInvitados.showmodal;
 FrmSetInvitados.caption:=TFSETINVITADOS;
 if (MontoInicio<>-1) then
 if MessageDlg('Monto INICIO CAJA = $'+Format('%m',[MontoInicio])+'. Está Correcto?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes then
 begin
 squery:='select * from Fpago_mesa where id_mesa='+IntToStr(idMesaInicioCaja)
 +' and id_centroIngreso='+IntToSTr(operador.centroIngreso);
 PQuery(ModuloBD.qvacia,squery,'o','Inicio Caja: Verifando existencia de inicio de caja');
 if ModuloBD.qvacia.eof then begin
   squery:='Insert Into Fpago_mesa (id_mesa,Tipo_Pago,monto,id_tipoPago,Id_centroIngreso) values (-2,'
   +'"INICIO CAJA",'+FloatToStr(MontoInicio)+',1000,'+IntToStr(Operador.CentroIngreso)+')';
   PQuery(ModuloBD.qvacia,squery,'e','Inicio Caja: Insertanto monto');
    LogTransaccion(Operador.id,TRINICIOCAJA,'Ingresa INICIO CAJA : '+  FloatToStr(MontoInicio),1,-1);
 end
 else begin
   squery:='Update Fpago_mesa set monto='+FloatToStr(MontoInicio) +' where id_mesa=-2 and id_centroIngreso='+IntToStr(Operador.CentroIngreso);
   PQuery(ModuloBD.qvacia,squery,'e','Inicio Caja: Modificando monto');
    LogTransaccion(Operador.id,TRINICIOCAJA,'Modifica INICIO CAJA : '+  FloatToStr(MontoInicio),1,-1);
  end
 end;

 end; //if auto

end;

procedure TBorraPedidoFFBtn.Click;

begin
 inherited Click;
 If ((Accion <>-1) or (PDVMODO=DINNING)) then exit;

 FrmOperacion.ProdLb.clear;
 MesaActiva.consumo:=0;
 MesaActiva.propina:=0;
 MesaActiva.descuento:=0;
 MesaActiva.Total:=0;
 MesaActiva.Cambio:=0;
 ShowtotalesSesion;
end;




{procedure TProductoConvBtn.Click;
var P,PLFam:TPtrFam;
    ProdAnt:TPtrProd;
    ano,mes,dia,NomProd, NomFam,DesFam,descripcion:string;
    pid,fid,ProdFamReq,FamReq,ClaseProducto:integer;
    precio1,precio2:real;
    PCount,ConsumoDiarioDef,ConsumoDiarioReal,Bancho,Balto:integer;
    ObjPadre:TWinControl;
    squery:string;
    FInicio,Ffin,FHoy:TDateTime;
    StringList : TStringList;
    Monto,diferencia,abono:real;
    BloqConv,fnCte:boolean;
    i,j:integer;
begin
inherited Click;
 //CREANDO LA FAMILIA Y PRODUCTOS TEMPORALES
 MostrarConv:=true;
 Pcount:=0;
if (IntToStr(gid_cliente)<>'') then begin
  fncte:=false;
  i:=0;
  while (not fncte) and (i<2000) do begin
    i:=i+1;
   if (vclientes[i].id_cliente=gid_cliente) then begin
     // showmessage('ok');
      fncte:=true
   end;
  end;
 if (vClientes[i].bloqEmpleado or vClientes[i].BloqEmpresa) then
 begin
      showmessage(vClientes[i].msg);
      MostrarConv:=false;
 end
 else

  if (vClientes[i].producto[1].uid<>0)  then begin
          PlFam:=PtrFam;
          ObjPadre:=FrmOperacion.paOperacion;
          new(P);
          P^.familia:=TFamiliaBtn.create(Application);
          P^.familia.parent:=self;
          P^.familia.name:='PRODCONV';
          P^.familia.caption:='PRODUCTOS CONVENIOS';
          p^.Familia.visible:=false;
          p^.Familia.width:=12;
          p^.Familia.height:=12;
          P^.Familia.uid:=-999;
          P^.Familia.Layout:=blGlyphTop;
          P^.id:=-999;
          p^.subfamilia:=nil;
          p^.productos:=nil;
          //PlFam^.sig:=P;
          P^.ant:=nil;
          P^.sig:=PtrFam;
          PtrFam:=P;
          //showmessage(PtrFam.Familia.Name+' '+PtrFam^.sig.Familia.name);

          //CREACION DE FAMILIA AUXILIAR
          BAncho:=BtnAncho;
          BAlto:=BtnAlto;
          //NomProd:=FieldByName('Nombre').AsString;
          NomProd:=''; //Para no repetir identificadores de componentes
          FamReq:=0;
          for j:=1 to 10 do begin
             descripcion:=vClientes[i].producto[j].descripcion;
             pid:=vClientes[i].producto[j].uid;
             precio1:=vClientes[i].producto[j].precio1;
             precio2:=vClientes[i].producto[j].precio2;
             precio3:=vClientes[i].producto[j].precio3;
             ProdFamReq:=vClientes[i].producto[j].ProdFamReq;
             ClaseProducto:=vClientes[i].producto[j].ClaseProducto;
             if (pid<>0) then
             CreaProd(ObjPadre,NomProd,descripcion,precio1,precio2,precio3,pid,BAlto,BAncho,FamReq,ProdFamReq,ClaseProducto,P^.productos,ProdAnt);
             Pcount:=Pcount+1;
          end;
          P^.familia.click;
          if (PCount=1) and (PDVMODO=FASTFOOD) then
            P^.productos^.Producto.click;
          Freemem(P);
          PtrFam:=PlFam;
          end
          else frmoperacion.LblComentario.caption:=MSGPDV12;
   end;

  if not MostrarConv then
    PnLimpiaPDatosCliente
  else begin
      if frmOperacion.idtipoventa.caption='' then
        frmOperacion.idtipoventa.caption:='1';
      squery:='update mesa set id_cliente='+IntToStr(gid_cliente)
             +', id_tipoVenta='+frmOperacion.idtipoventa.caption
             +' where id_mesa='+IntToStr(MesaActiva.id);
      PQuery(ModuloBD.qvacia3,squery,'e','Datos Cliente: Registrando cliente a mesa');
  end;

end;
                                 }

procedure TProductoConvBtn.Click;
var P,PLFam:TPtrFam;
    ProdAnt:TPtrProd;
    ano,mes,dia,NomProd, NomFam,DesFam,descripcion:string;
    pid,fid,ProdFamReq,FamReq,ClaseProducto:integer;
    precio1,precio2:real;
    PCount,ConsumoDiarioDef,id_grupomayor,id_familia,ConsumoDiarioReal,Bancho,Balto:integer;
    ObjPadre:TWinControl;
    squery:string;
    FInicio,Ffin,FHoy:TDateTime;
    StringList : TStringList;
    Monto,diferencia,abono:real;
    BloqConv:boolean;
begin
inherited Click;
 //CREANDO LA FAMILIA Y PRODUCTOS TEMPORALES
 MostrarConv:=true;
 Pcount:=0;
if (IntToStr(gid_cliente)<>'') then begin
  with ModuloBD.qVacia do begin
    squery:='select finbloq,inibloq,RazonBloq,CDiario,c.observacion as Razon,cl.Bloqueado as bcli,c.bloqueado as Bconv,Inicio,Fin, InicioBloqueo,TermBloqueo,'
       +'c.descripcion '
       +'from convenio c, tipo_convenio tc,clientes cl '
       +'where cl.id_cliente='+IntToStr(gid_cliente)+' and cl.id_convenio=c.id_convenio and '
       +'c.id_tipo_convenio=tc.id_tipo_convenio ';
    PQuery(ModuloBD.qVacia,squery,'o','ProductoConv: seleccionando productos en convenio');
    //showmessage(squery);
    ConsumoDiarioDef:=fieldbyname('Cdiario').asInteger;
    squery:='Select count(id_cliente) as        CDReal from credito_cliente where id_cliente='
         +IntToStr(gid_cliente)+' and fecha="'
         + DiaFiscalBD+'"';
    PQuery(ModuloBD.qVacia2,squery,'o','ProductoConv: seleccionando productos en convenio');
    ConsumoDiarioReal:=ModuloBD.qVacia2.fieldbyname('CDReal').asInteger;
    if (eof) then begin
      showmessage(MSGPDV10);
      Mostrarconv:=false;
    end
    else if (ConsumoDiarioReal>=ConsumoDiarioDef) then begin
      showmessage(MSGPDV11);
      Mostrarconv:=false;
    end
    else begin //CLIENTE TIENE CONVENIO
     try
     FInicio:=StrToDatetime(FieldByName('Inicio').AsString);
     except
      ano:=copy(ModuloBD.qVacia.FieldByName('Inicio').AsString,3,2);
      mes:=copy(ModuloBD.qVacia.FieldByName('Inicio').AsString,6,2);
      dia:=copy(ModuloBD.qVacia.FieldByName('Inicio').AsString,9,2);
      FInicio:=StrToDatetime(mes+'/'+dia+'/'+ano);

     end;
     try
     FFin:=StrToDatetime(FieldByName('Fin').AsString);
     except
      ano:=copy(ModuloBD.qVacia.FieldByName('Fin').AsString,3,2);
      mes:=copy(ModuloBD.qVacia.FieldByName('Fin').AsString,6,2);
      dia:=copy(ModuloBD.qVacia.FieldByName('Fin').AsString,9,2);
      FFin:=StrToDatetime(mes+'/'+dia+'/'+ano);

     end;

     if ((DateTimeToTimeStamp(FInicio).date <=
        DateTimeToTimeStamp(StrTodate(DiaFiscalbd)).date )
        and (DateTimeToTimeStamp(StrTodate(DiaFiscalbd)).date
        <= DateTimeToTimeStamp(FFin).date))then   begin
      BloqConv:=false;
      if (MotorBD=BDMYSQL) then begin
         if (ModuloBD.qVacia.FieldByName('Bconv').AsInteger=1) then
         BloqConv:=true;
      end
      else begin
         if (ModuloBD.qVacia.FieldByName('Bconv').AsBoolean) then
         BloqConv:=true;
      end;
      if (BloqConv )then begin
         Showmessage(MSGPDV9+ #10#13+uppercase(FieldByName('Razon').AsString));
         Mostrarconv:=false;
      end
      else begin
      //BLOQUEO DE CONVENIO
       if (StrComp(pchar(ModuloBD.qVacia.FieldByName('InicioBloqueo').AsString),'')<>0 ) then begin
         try
         FInicio:=StrToDatetime(ModuloBD.qVacia.FieldByName('InicioBloqueo').AsString);
         except
          ano:=copy(ModuloBD.qVacia.FieldByName('InicioBloqueo').AsString,3,2);
          mes:=copy(ModuloBD.qVacia.FieldByName('InicioBloqueo').AsString,6,2);
          dia:=copy(ModuloBD.qVacia.FieldByName('InicioBloqueo').AsString,9,2);
          FInicio:=StrToDatetime(mes+'/'+dia+'/'+ano);
         end;
         try
         FFin:=StrToDatetime(FieldByName('TermBloqueo').AsString);
         except
          ano:=copy(ModuloBD.qVacia.FieldByName('TermBloqueo').AsString,3,2);
          mes:=copy(ModuloBD.qVacia.FieldByName('TermBloqueo').AsString,6,2);
         dia:=copy(ModuloBD.qVacia.FieldByName('TermBloqueo').AsString,9,2);
          FFin:=StrToDatetime(mes+'/'+dia+'/'+ano);

         end;
         if  ((DateTimeToTimeStamp(FInicio).date <=  //BLOQUEO INDEFINIDO
            DateTimeToTimeStamp(StrTodate(DiaFiscalbd)).date )
            and (DateTimeToTimeStamp(StrTodate(DiaFiscalbd)).date
            <= DateTimeToTimeStamp(FFin).date))then begin
                  Showmessage(MSGPDV8+ #10#13+uppercase(ModuloBD.qVacia.FieldByName('Razon').AsString));
                  Mostrarconv:=false;
         end;
       end;
        //BLOQUEO DE PERSONA
        if (ModuloBD.qVacia.FieldByName('IniBloq').AsString<>'') then begin
         try
         FInicio:=StrToDatetime(ModuloBD.qVacia.FieldByName('IniBloq').AsString);
         except
          ano:=copy(ModuloBD.qVacia.FieldByName('IniBloq').AsString,3,2);
          mes:=copy(ModuloBD.qVacia.FieldByName('IniBloq').AsString,6,2);
          dia:=copy(ModuloBD.qVacia.FieldByName('IniBloq').AsString,9,2);
          FInicio:=StrToDatetime(mes+'/'+dia+'/'+ano);
         end;
         try
         FFin:=StrToDatetime(ModuloBD.qVacia.FieldByName('FinBloq').AsString);
         except
          ano:=copy(ModuloBD.qVacia.FieldByName('FinBloq').AsString,3,2);
          mes:=copy(ModuloBD.qVacia.FieldByName('FinBloq').AsString,6,2);
          dia:=copy(ModuloBD.qVacia.FieldByName('FinBloq').AsString,9,2);
          FFin:=StrToDatetime(mes+'/'+dia+'/'+ano);

         end;
         if  ((DateTimeToTimeStamp(FInicio).date <=  //BLOQUEO INDEFINIDO
            DateTimeToTimeStamp(StrTodate(DiaFiscalbd)).date )
            and (DateTimeToTimeStamp(StrTodate(DiaFiscalbd)).date
            <= DateTimeToTimeStamp(FFin).date))then  begin
            Showmessage(MSGPDV18+ #10#13+uppercase(ModuloBD.qVacia.FieldByName('RazonBloq').AsString));
            Mostrarconv:=false
         end
         Else begin
          BloqConv:=false;
          if (MotorBD=BDMYSQL) then begin
             if (ModuloBD.qVacia.FieldByName('BCli').AsInteger=1) then
             BloqConv:=true;
          end
          else begin
             if (ModuloBD.qVacia.FieldByName('BCli').AsBoolean) then
             BloqConv:=true;
          end;
          if (Bloqconv)then begin
              Showmessage(MSGPDV19+ #10#13+uppercase(ModuloBD.qVacia.FieldByName('RazonBloq').AsString));
              Mostrarconv:=false;
          end;
          end;
         end;

         //BLOQUEO DE EMPRESA
         squery:='select c1.id_cliente,c1.bloqueado,c1.RazonBloq, c1.inibloq,c1.finbloq'
              +' from clientes c1, clientes c2'
              +' where c1.id_cliente=c2.id_padre and'
              +' c2.id_cliente='+IntToStr(gid_cliente);
         PQuery(ModuloBD.qVacia,squery,'o','ProductoConv: seleccionando productos en convenio');
         BloqConv:=false;
         if (MotorBD=BDMYSQL) then begin
             if (ModuloBD.qVacia.FieldByName('Bloqueado').AsInteger=1) then
             BloqConv:=true;
         end
         else begin
             if (ModuloBD.qVacia.FieldByName('Bloqueado').AsBoolean) then
             BloqConv:=true;
         end;

         if (Bloqconv) then begin
            Showmessage(MSGPDV16+ #10#13+uppercase(ModuloBD.qVacia.FieldByName('RazonBloq').AsString));
            Mostrarconv:=false;
         end
         else
            if (ModuloBD.qVacia.FieldByName('IniBloq').AsString<>'') then begin
             try
             FInicio:=StrToDatetime(ModuloBD.qVacia.FieldByName('IniBloq').AsString);
             except
              ano:=copy(ModuloBD.qVacia.FieldByName('IniBloq').AsString,3,2);
              mes:=copy(ModuloBD.qVacia.FieldByName('IniBloq').AsString,6,2);
              dia:=copy(ModuloBD.qVacia.FieldByName('IniBloq').AsString,9,2);
              FInicio:=StrToDatetime(mes+'/'+dia+'/'+ano);
             end;
             try
             FFin:=StrToDatetime(ModuloBD.qVacia.FieldByName('FinBloq').AsString);
             except
              ano:=copy(ModuloBD.qVacia.FieldByName('FinBloq').AsString,3,2);
              mes:=copy(ModuloBD.qVacia.FieldByName('FinBloq').AsString,6,2);
              dia:=copy(ModuloBD.qVacia.FieldByName('FinBloq').AsString,9,2);
              FFin:=StrToDatetime(mes+'/'+dia+'/'+ano);

             end;
             try
             FHoy:=StrToDatetime(DiaFiscalbd);
             except
              ano:=copy(DiaFiscalbd,3,2);
              mes:=copy(DiaFiscalbd,6,2);
              dia:=copy(DiaFiscalbd,9,2);
              FHoy:=StrToDatetime(mes+'/'+dia+'/'+ano);
             end;
             if  ((DateTimeToTimeStamp(FInicio).date <=  //BLOQUEO INDEFINIDO
                DateTimeToTimeStamp(FHoy).date )
                and (DateTimeToTimeStamp(FHoy).date
                <= DateTimeToTimeStamp(FFin).date))then begin
                Showmessage(MSGPDV17+ #10#13+uppercase(ModuloBD.qVacia.FieldByName('RazonBloq').AsString));
                Mostrarconv:=false;
             end;
            end;
     end;
     If  MostrarConv then begin
          squery:='select CDiario,c.observacion as Razon,cl.Bloqueado as bcli,c.bloqueado as Bconv,Inicio,Fin, InicioBloqueo,TermBloqueo,'
           +' p.descripcion,p.Id_Producto,p.id_familia,precio1,precio2, precio3,ProdFamReq,ClaseProducto '
           +' from producto p, detalle_tipo_convenio dc,convenio c, tipo_convenio tc,clientes cl '
           +' where cl.id_cliente='+IntToStr(gid_cliente)+' and cl.id_convenio=c.id_convenio and '
           +' c.id_tipo_convenio=tc.id_tipo_convenio and tc.id_tipo_convenio=dc.id_tipo_convenio and '
           +' p.id_producto=dc.Id_producto';
          PQuery(ModuloBD.qVacia,squery,'o','ProductoConv: seleccionando productos en convenio');
          if (not eof) then begin
          PlFam:=PtrFam;
          //showmessage(PlFam.Familia.Name+' '+PlFam^.sig.Familia.Name);
          ObjPadre:=FrmOperacion.paOperacion;
          new(P);
          P^.familia:=TFamiliaBtn.create(Application);
          P^.familia.parent:=self;
          P^.familia.name:='PRODCONV';
          P^.familia.caption:='PRODUCTOS CONVENIOS';
          p^.Familia.visible:=false;
          p^.Familia.width:=12;
          p^.Familia.height:=12;
          P^.Familia.uid:=-999;
          P^.Familia.Layout:=blGlyphTop;
          P^.id:=-999;
          p^.subfamilia:=nil;
          p^.productos:=nil;
          //PlFam^.sig:=P;
          P^.ant:=nil;
          P^.sig:=PtrFam;
          PtrFam:=P;
          //showmessage(PtrFam.Familia.Name+' '+PtrFam^.sig.Familia.name);

          //CREACION DE FAMILIA AUXILIAR
          BAncho:=BtnAncho;
          BAlto:=BtnAlto;
          //NomProd:=FieldByName('Nombre').AsString;
          NomProd:=''; //Para no repetir identificadores de componentes
          FamReq:=0;
          while not eof do begin
             descripcion:=FieldByName('descripcion').AsString;
             pid:=FieldByName('Id_Producto').AsInteger;
             precio1:=FieldByName('precio1').AsFloat;
             precio2:=FieldByName('precio2').AsFloat;
             precio3:=FieldByName('precio3').AsFloat;
             id_grupomayor:=1;
             id_familia:=FieldByName('id_familia').Asinteger;
             ProdFamReq:=FieldByName('ProdFamReq').AsInteger;
             ClaseProducto:=FieldByName('ClaseProducto').AsInteger;
             CreaProd(ObjPadre,NomProd,descripcion,precio1,precio2,precio3,pid,id_grupomayor,id_familia,BAlto,BAncho,FamReq,ProdFamReq,ClaseProducto,P^.productos,ProdAnt);
             Pcount:=Pcount+1;
             Next;
          end;
          close;
          P^.familia.click;
          if (PCount=1) and (PDVMODO=FASTFOOD) then
            P^.productos^.Producto.click;
          Freemem(P);
          PtrFam:=PlFam;
          //REGISTRA FORMA DE PAGO CONVENIO
          {Monto:=MesaACtiva.consumo;
          StringList := TStringList.Create;
          with StringList do begin
              Add('CONVENIO');
              Add(floatToStr(Monto));
              Add(floatToStr(5001));
              Add(InfoPago);
          end;
          MesaActiva.abono:=MesaActiva.abono+Monto;
          FrmOperacion.ListaPagos.Rows[FrmOperacion.ListaPagos.rowcount-1]:=StringList;
          FrmOperacion.ListaPagos.rowcount:=FrmOperacion.ListaPagos.rowcount+1;
          StringList.free;                         }
          ShowTotalesSesion;
          FrmOperacion.Caption :=MSG_SEL_FORMA_PAGO;

          end
          else frmoperacion.LblComentario.caption:=MSGPDV12;
     end;

     end // IF DE CHEQUEO DE FECHA
    Else
      Showmessage(MSGPDV7) //CONVENIO SIN VIGENCIA
    end; //cliente tiene convenio
 end; //WHIT
end //IF
else //IF
  showmessage(MSGPDV6);
if not MostrarConv then
  PnLimpiaPDatosCliente
else begin
    if frmOperacion.idtipoventa.caption='' then
      frmOperacion.idtipoventa.caption:='1';
    squery:='update mesa set id_cliente='+IntToStr(gid_cliente)
           +', id_tipoVenta='+frmOperacion.idtipoventa.caption
           +' where id_mesa='+IntToStr(MesaActiva.id);
    PQuery(ModuloBD.qvacia3,squery,'e','Datos Cliente: Registrando cliente a mesa');
end;

end;



procedure TAnulaDoctoBtn.Click;
Var ncuenta,id_mesa,creador,id_centroingreso,invitados,numero,numsql:integer;
    Squery,ndocto,Docto,id_TipoDocto,abierta:String;
    consumo,descuento,monto:real;

begin
 inherited Click;
  with ModuloBd.qvacia do begin
    FrmSetCorrelativo.caption:='INGRESE Nº CUENTA PARA ANULAR';
    FrmSetCorrelativo.Einput.text:='';
    ncuenta:=FrmSetCorrelativo.showmodal;
    if (ncuenta=-1) then exit;
    if MessageDlg('Está seguro que desea anular la Cuenta Nº '+ InttoStr(ncuenta)+'?',
      mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
      //ANULANDO DOCUMENTO
      Squery:='select creador,numero,id_centroingreso,invitados,abierta,tipo_docto, ndoc,consumo,descuento from Mesa where id_mesa='
         +IntToStr(ncuenta);
      PQuery(ModuloBD.qvacia,squery,'o','AnulaDocto:Buscando documentos asociados a cuenta');
      if (not ModuloBD.qvacia.eof) then begin
        Docto:=fieldbyname('tipo_docto').asString;
        nDocto:=fieldbyname('ndoc').asString;
        Creador:=fieldbyname('Creador').asInteger;
        Numero:=fieldbyname('numero').asInteger;
        Invitados:=fieldbyname('invitados').asInteger;
        Abierta:=fieldbyname('Abierta').asString;
        Consumo:=fieldbyname('Consumo').asFloat;
        Descuento:=fieldbyname('Descuento').asFloat;
        id_centroingreso:=fieldbyname('id_centroingreso').asinteger;

        if (nDocto<>'') then begin
          //SELECCIONANDO identificador de DOCTO
          Squery:='select id_tipoDocto from Tipo_docto where documento="'
             +Docto+'"';
          PQuery(ModuloBD.qvacia,squery,'o','AnulaDocto:Buscando identificador docto');
          id_TipoDocto:=fieldbyname('id_tipoDocto').asString;
          //Registrando eliminacion de documentos
          Squery:='select * from docto_cliente where id_mesa='+IntTostr(ncuenta);
          PQuery(ModuloBD.qvacia,squery,'o','AnulaDocto:Buscando identificador docto');
          while not ModuloBD.qvacia.eof do begin
          id_TipoDocto:=ModuloBD.qvacia.fieldbyname('id_tipoDocto').asString;
          monto:=ModuloBD.qvacia.fieldbyname('monto').asfloat;
          ndocto:=ModuloBD.qvacia.fieldbyname('ndocto').asstring;

          Squery:='insert into Doctos_Anul (id_tipoDocto,numero,fecha,nmesa,id_mesa,id_operador,monto) values ('
               +id_tipodocto+','
               +ndocto+',"'
               +DiaFiscalBD+'",'
               +IntToStr(numero)+','
               +IntToStr(ncuenta)+','
               +IntToStr(Operador.id)+','
               + FloatToStr(monto)
               +')'
               ;
          PQuery(ModuloBD.qvacia,squery,'e','AnulaDocto:Insertando Anulacion en Tabla Doctos_anul');
          end;
        end;
        //REACTIVANDO MESA
        Squery:='delete from Mesa where id_mesa='+IntTostr(ncuenta);
        PQuery(ModuloBD.qvacia,squery,'e','AnulaDocto:Borrando mesa ');
        Squery:='delete from Credito_cliente where id_mesa='+IntTostr(ncuenta);
        PQuery(ModuloBD.qvacia,squery,'e','AnulaDocto:Borrando Creditos mesa ');
        Squery:='select id_mesa from Mesa where numero='+IntTostr(numero);
        PQuery(ModuloBD.qvacia,squery,'o','AnulaDocto:Chequeando existencia de mesa activada');
        numsql:=numero;
        while (not ModuloBD.qvacia.eof) do begin
          numsql:=10*numsql+1;
          Squery:='select id_mesa from Mesa where numero='+IntTostr(numsql);
          PQuery(ModuloBD.qvacia,squery,'o','AnulaDocto:Chequeando existencia de mesa activada');
        end;
        if (numsql<>numero) then
          MessageDlg('Debe recuperar cuenta con Nº '+ IntTostr(numsql),
           mtInformation, [mbOK], 0);
        Squery:='insert into Mesa (id_mesa,creador,abierta,numero,id_centroingreso,invitados) values ('
          +IntTostr(ncuenta)+','
          +IntTostr(creador)+',"'
          +Abierta+'",'
          +IntTostr(numsql)+','
          +IntTostr(id_centroingreso)+','
          +IntTostr(invitados)+')';
        PQuery(ModuloBD.qvacia,squery,'e','AnulaDocto:Creando mesa');
        //ELIMINADO FORMAS DE PAGO MESA
        Squery:='delete from fpago_Mesa where id_mesa='+IntTostr(ncuenta);
        PQuery(ModuloBD.qvacia,squery,'e','AnulaDocto:Eliminando Formas de pago Mesa');
        //DETALLE DE DOCUMENTOS
        Squery:='delete from docto_cliente where id_mesa='+IntTostr(ncuenta);
        PQuery(ModuloBD.qvacia,squery,'e','AnulaDocto:Eliminando Detalle de Doctos');
        Squery:='delete from detalle_docto_cliente where id_mesa='+IntTostr(ncuenta);
        PQuery(ModuloBD.qvacia,squery,'e','AnulaDocto:Eliminando Detalle de Doctos');
        IniciaMesa(ncuenta);
        ModuloBD.qvacia.close;
    end
    else showmessage('Cuenta Nº '+ InttoStr(ncuenta)+' no existe en transacciones diarias');
    end;
 end;
end;

procedure TRepFpagoBtn.Click;
var Ingresos,Egresos,Descuentos,Venta,Propinas:real;
     Invitados,id_centroIngreso:integer;
     sVtaTotal,squery,sCIngreso,stCingreso:string;
begin
 inherited Click;
 id_centroIngreso:=FrmSelReport.showmodal;
 if (id_centroIngreso<>-1) then begin
  squery:='select nombre,id_centroIngreso from centro_ingreso where id_centroIngreso='
  + intTostr(Id_centroIngreso);
  PQuery(ModuloBD.qvacia,squery,'o','FrmSelReport:Seleccionando centro Ingreso');
  if (ModuloBD.qvacia.fieldbyname('id_centroIngreso').asInteger<>0) then begin
      sCingreso:= ' f.id_centroingreso='+intToStr(id_centroIngreso)
                  +' and ';
     stCingreso:=ModuloBD.qvacia.fieldbyname('nombre').asString;
     sVtaTotal:=' and o.id_centroIngreso='    +intToStr(id_centroIngreso);
   end
   else begin
     sTCIngreso:='Todos';
     SVtaTotal:='';
     sCIngreso:='';
   end;


 LimpiaGrilla(FrmReport.sgResumen);
 Ingresos:=0;
 Egresos:=0;


 with ModuloBD.QVacia do begin
 FrmReport.caption:='FORMAS DE PAGO - '+uppercase(stCIngreso);

  sql.clear;
    sql.add('select sum(monto) as Monto from fpago_mesa f,  tipo_pago t '
           +'where '
           + sCIngreso
           +' f.id_tipoPago=t.id_tipoPago and (t.factor=1 or '
           +'t.factor=2 or t.factor=3 or t.factor=7 or t.factor=8 or t.factor=9) ');

  open;
  ingresos:=fieldbyname('Monto').asFloat;
  AgregaItemReporte('INGRESOS',
                      fieldbyname('Monto').asFloat);
  close;
  sql.clear;
   sql.add('select tipo_pago,sum(monto) as Monto from fpago_mesa f,  tipo_pago t '
           +'where '
           + sCIngreso
           +'f.id_tipoPago=t.id_tipoPago and (t.factor=1 or '
           +'t.factor=2 or t.factor=3 or t.factor=7 or t.factor=8 or t.factor=9) '
           +' group by tipo_pago order by tipo_pago');

  open;
  while not eof do begin
    AgregaItemReporte(fieldbyname('tipo_pago').asString,
                      fieldbyname('Monto').asFloat);
    next;
  end;
  close;
   squery:='select sum(monto) as Monto from fpago_mesa f,  tipo_pago t '
           +'where '
           + SCIngreso
           +' f.id_tipoPago=t.id_tipoPago and (t.factor=4)';

  PQuery(ModuloBD.QVacia,squery,'o','REPFPAGO: Extrayendo Egresos');

  Egresos:=fieldbyname('Monto').asFloat;
  if (Egresos<>0) then begin
  AgregaItemReporte('EGRESOS',
                      fieldbyname('Monto').asFloat);
   squery:='select tipo_pago,sum(monto) as Monto from fpago_mesa f,  tipo_pago t '
           +'where '
           + SCIngreso
           +' f.id_tipoPago=t.id_tipoPago and (t.factor=4)'
           +' group by tipo_pago order by tipo_pago';

  PQuery(ModuloBD.QVacia,squery,'o','REPFPAGO: Extrayendo detalles Egresos');
  while not eof do begin
    AgregaItemReporte(fieldbyname('tipo_pago').asString,
                      fieldbyname('Monto').asFloat);
    next;
  end;
  end;
  close;

  AgregaItemReporte('TOTAL CAJA: ',
                      Ingresos-egresos);
 end;
 FrmReport.show;
 LogTransaccion(Operador.id,TRCUADRATURA,'REPORTE FORMAS DE PAGO: ',1,-1);

 end; //VALIDACION DE INGRESO DE CENTRO INGRESO


end;

{procedure TBorraPedidoFFBtn.Click;

begin
 inherited Click;
 If (Accion <>-1) then exit;
 FrmOperacion.ProdLb.clear;
 MesaActiva.consumo:=0;
 MesaActiva.propina:=0;
 MesaActiva.descuento:=0;
 MesaActiva.Total:=0;
 MesaActiva.Cambio:=0;
 ShowtotalesSesion;
end;}

procedure TAnulaTransFFBtn.Click;

begin
 inherited Click;
 If (Accion <>-1) then exit;
   with MOduloBD.qVacia do begin
       sql.clear;
       sql.add('Update Mesa set Cerrada="'+TimeToStr(Time)+'",'
             +'Consumo="'+FloatToStr(MesaActiva.Consumo)+'",'
             +'Propina="'+FloatToStr(MesaActiva.Propina)+'",'
             +'Tipo_Docto="S/D",'
             +'Descuento="'+FloatToStr(MesaACtiva.Descuento)+'"'
             +' where id_mesa='
             +IntToStr(MesaActiva.id)+' and Cerrada IS NULL');
       ExecSql;
   end;
  if (MODOVENTADIRECTA) then begin
    SetTitulosOperacion;
    MODOVENTADIRECTA:=false;
    FrmLayout.VDirecta.enabled:=true;
  end;
end;

procedure TPagoTotalBtn.Click;
var Stringlist:TStringlist;
    Monto,Tope_Consumo:real;
    squery:string;
    i,nConvenios:integer;
begin
 inherited Click;
//EVITA INGRESO DE PAGO A MESAS SIN CONSUMO
 If (Accion <>-1) or  (MesaActiva.Consumo=0) then exit;
 InfoPago:='';
 Gid_tipoPago:=id_tipoPago;
 Tipo_Pago:=caption;
 tope_consumo:=0;
 Monto:=0;
 nConvenios:=0;
 if (id_tipoPago>=5000) and (id_tipoPago<=5999) then begin
  for i:=1 to FrmOperacion.ListaPagos.rowcount-1 do
     if FrmOperacion.ListaPagos.cells[1,i]<>'' then
     if (StrToInt(FrmOperacion.ListaPagos.cells[2,i])>=5000) and
          (StrToInt(FrmOperacion.ListaPagos.cells[2,i])<=5999) then
        nConvenios:=nConvenios+1;
  if (nConvenios<1) then
    if (FrmOperacion.IdCliente.caption<>'') then begin
    squery:='select Tope_Consumo from Clientes where id_cliente='
     +FrmOperacion.IdCliente.caption;
    PQuery(ModuloBD.QVacia,squery,'o','PAGOTOTAL: seleccionando tope consumo');
    Tope_consumo:=ModuloBD.QVacia.fieldbyname('Tope_Consumo').asFloat;
    end
    else begin
      showmessage('DEBE SELECCIONAR UN CLIENTE');
      exit;
    end
  else begin
      showmessage('SOLO SE PUEDE REGISTRAR UN PAGO CON CONVENIO POR CUENTA');
      exit;
  end

 end;
 if (Tope_consumo>0) then
  Monto:=Tope_Consumo
 else
  Monto:=MesaActiva.total;
 if (MesaActiva.cambio<0) then
   Monto:=MesaActiva.cambio*-1;

 StringList := TStringList.Create;
 with StringList do begin
      Add(Tipo_Pago);
      Add(floatToStr(Monto));
      Add(floatToStr(gid_tipoPago));
      Add(InfoPago);
 end;

 FrmOperacion.ListaPagos.Rows[FrmOperacion.ListaPagos.rowcount-1]:=StringList;
 FrmOperacion.ListaPagos.rowcount:=FrmOperacion.ListaPagos.rowcount+1;
 MesaActiva.abono:=MesaActiva.abono+Monto;
 //MesaActiva.Cambio:= MesaActiva.abono-MesaActiva.total;
 StringList.free;

 EstadoCuenta:=0;
 RespReq:=false;
 OK:=false;
 //VERIFCO SE SI ABRIO LA LISTA DE PAGOS
 showlistaPagos;
 ShowTotalesSesion;
end;

procedure TPagoInfoBtn.Click;

begin
 inherited Click;
 If (Accion <>-1) then exit;
 if (MesaActiva.Consumo=0) then exit; //EVITA INGRESO DE PAGO A MESAS SIN CONSUMO
 InfoPago:='';
 Accion:=aTIPOPAGO;
 Gid_tipoPago:=id_tipoPago;
 Tipo_Pago:=caption;
 FrmOperacion.caption := MSG_MONTO + uppercase(CAPTION);
 FrmInfoFpago.tipoTicket:=TTSODEXHO;
 FrmInfoFPAgo.showmodal;
//showmessage(infoDocto);
 EstadoCuenta:=0;
 RespReq:=false;
 OK:=false;
 //VERIFCO SE SI ABRIO LA LISTA DE PAGOS
 ShowListaPagos;
end;

procedure TPagoCh_RestBtn.Click;

begin
 inherited Click;
 If (Accion <>-1) then exit;
 if (MesaActiva.Consumo=0) then exit; //EVITA INGRESO DE PAGO A MESAS SIN CONSUMO
 InfoPago:='';
 Accion:=aTIPOPAGO;
 Gid_tipoPago:=id_tipoPago;
 Tipo_Pago:=caption;
 FrmOperacion.caption := MSG_MONTO + uppercase(CAPTION);
 FrmInfoFpago.tipoTicket:=TTCH_REST;
 FrmInfoFPAgo.showmodal;
//showmessage(infoDocto);
 EstadoCuenta:=0;
 RespReq:=false;
 OK:=false;
 //VERIFCO SE SI ABRIO LA LISTA DE PAGOS
 ShowListaPagos;
end;



procedure TProductoBtn.Click;
var idx:TPtrFam;
     Precio:real;
begin
 inherited Click;
 If (Accion <>-1) then exit;
 GClaseProducto:=ClaseProducto;
 FrmOperacion.Pagos.visible:=false;
 FrmOperacion.ProdLb .visible:=true;
 //Verifico cantidad de articulos a ingresar
 if MaxAgregados<>-1 then begin
     Agregados:=Agregados+1;
     if Agregados  > MaxAgregados then
        exit;
 end;
 { TODO : Familias requeridas en productos ingresados como botones en pantalla inicial }
 //FrmOperacion.paOperacion.BringToFront ;
 if IngresoRequerido then
    IngresoRequerido:=false;
 Cantidad:=1;
 if (FrmOperacion.Einput.text<>'') then
 begin
   Cantidad:=StrToInt(FrmOperacion.Einput.text);
 end;
 //DETERMINO PRECIO ACTUAL
 with ModuloBd.qVacia2 do
 begin
   sql.clear;
   sql.add('select Precio from Clase_Prod_cfg where '
      + 'id_ClaseProducto='+ IntToStr(ClaseProducto)+ ' and '
      + 'id_CentroIngreso='+ IntToStr(Operador.CentroIngreso)+ ' and '
      + 'id_PeriodoAtencion='+ IntToStr(Operador.PeriodoAtencion)
      );
   open;
   if ((Fieldbyname('Precio').AsInteger =2 ) and (Precio2<>0))  then
     Precio:=Precio2
   else
    if ((Fieldbyname('Precio').AsInteger=3 ) and (Precio3<>0))  then
      Precio:=Precio3
    else
       Precio:=Precio1;
   close;
 end;
 FrmOperacion.Einput.text:='';
 FrmOperacion.caption:=caption;
 AgregaProdList(Cantidad,indentacion+caption,Cantidad*Precio,uid,id_grupoMayor,id_familia,StrToInt(FrmOperacion.lblnsilla.caption),ClaseProducto,' ',vProductoHijo);
 //OcultarProd;
 PtrFam:=Pos;
 FamIdx1:=PtrFam;
 FamIdx2:=PtrFam;
 /// Primero reviso si el producto tiene familias requeridas
 if (ProdFamReq <> 0) then
 begin
   // Codigo antiguo
   //OrdenarProdFam(FamReq)
   //PARCHE PARA REQUERIR PRODUCTOS Y MAX AGREGADOS
   Case ProdFamReq of
     20,25,26: IngresoRequerido:=true;
     32: MaxAgregados:=3;
     else begin
          IngresoRequerido:=false;
          MaxAgregados:=-1;
          end;
   end;

    OcultarProd;
    //MUESTA PANEL DE PRODUCTOS

     FrmOperacion.paOperacion.BringToFront;//

    indentacion:='   ';
    idx:=PtrFam;
    while ((idx<>nil) and (idx^.familia.uid<>ProdFamReq)) do
       idx:=idx^.sig;

    if (idx <> nil) then
    begin
      if (idx^.subfamilia <> nil) then
      begin
        OcultarFam;
        PtrFam:=idx^.Subfamilia;
        FamIdx1:=PtrFam;
        FamIdx2:=PtrFam;
        OrdenarFam(FamIdx1,FamIdx2,0);
      end
      else
      begin
        OrdenarProdFam(ProdFamReq);
      end;
    end;
 end;
 {else
 begin}
 if (FamReq <> 0) then
 begin
   // Codigo antiguo
   //OrdenarProdFam(FamReq)
   //PARCHE OBLIGA A SELECCIONAR PRODUCTOS
   Case FamReq of
     20,25,26: IngresoRequerido:=true;
     32: MaxAgregados:=3;
     else begin
          IngresoRequerido:=false;
          MaxAgregados:=-1;
          end;
   end;

   //
    OcultarProd;
    indentacion:='   ';
    idx:=PtrFam;
    while ((idx<>nil) and (idx^.familia.uid<>FamReq)) do
       idx:=idx^.sig;

    if (idx <> nil) then
    begin
      //showmessage('encontre '+inttostr(idx^.familia.uid));
      if (idx^.subfamilia <> nil) then
      begin
        //showmessage('Sub familia encontrada');
        OcultarFam;
        PtrFam:=idx^.Subfamilia;
        FamIdx1:=PtrFam;
        FamIdx2:=PtrFam;
        OrdenarFam(FamIdx1,FamIdx2,0);
      end
      else
      begin
        OrdenarProdFam(FamReq);
      end;
    end;
 end;
 Showpantalla(SigPantalla,true);
end;

procedure TClienteBtn.Click;
var i:integer;
begin
 inherited Click;
 LimpiaDatoscliente;
 FrmDatosCliente.showmodal;
// FrmDatosCliente.Enombre.setfocus;


end;
procedure TPagarMesaBtn.Click;
var
i,idoc,ninv,id_cliente,ndocumentos:integer;
TotalMesa,TotalDocto:real;
glosa,Squery:string;
SBtnAux:TServirBtn;

       { DONE : Agregar ticket copia de consumo }
begin
 inherited Click;
 if (Accion=aSalir) then exit;
 if (MesaActiva.Total<0) then begin
     exit;
  end;

 ACCION:=aSALIR;
 Tipo_Docto:=Caption;
 Squery:='select id_tipoDocto from Tipo_Docto where UPPER(Documento)="'
  +UPPERCASE(Tipo_Docto+'-'+COMPUTERNAME)+'"';
  PQuery(ModuloBD.qvacia3,squery,'o','Pager Mesa: seleccionando impresora documento');
 if (not ModuloBD.qvacia3.eof) then
    id_TipoDocto:=ModuloBD.qvacia3.fieldbyname('id_tipoDocto').asInteger;
 ModuloBD.qvacia3.close;

 if (((id_TipoDocto=FACTURA) or  (Id_TipoDocto=GUIA)
     or  (Id_TipoDocto=5) or  (Id_TipoDocto=6))
     and (FrmOperacion.IdCliente.caption='')) then begin
     MsgPanel('DEBE SELECCIONAR CLIENTE');
     ACCION:=aVacia;
     Exit;
 end;
 openCashDrawer;
 if (CerrarMesa(id_TipoDocto)=1) then begin //Funcion CerrarMesa


   if ((PDVModo=FASTFOOD) or (MODOVENTADIRECTA)) then begin
     PRegistrarVta;  //requiere estar en modo venta directa
     MODOVENTADIRECTA:=false;
     FrmOperacion.Pagos.Visible:=true;
     FrmOperacion.PanelPedido.visible:=false;
     FrmOperacion.ProdLb.clear;
     FrmLayout.VDirecta.enabled:=true;
   end;
   if ((LbProdIdx<FrmOperacion.ProdLb.Items.count)) then begin
    PRegistrarVta;
   end;
   TotalDocto:=SetTotalesMesa(id_TipoDocto);
   NInv:=MesaActiva.Invitados;
   TotalMesa:=MesaActiva.Total;
   PSetEstadoCta(MesaACtiva.numero,CTALIBRE);
   if (TotalMesa>TotalDocto) and (MesaActiva.consumo<>0) then begin
     //showmessage('prepago');
     PrintPrepago;
    end;
   if TotalDocto>0 then begin
     if (CUENTACIERRE=IMPCUENTACIERRE) then
        PrintCuenta;
     if (FrmOperacion.IdCliente.caption='') then
        id_cliente:=-1
     else id_cliente:=StrtoInt(FrmOperacion.IdCliente.caption);
     Glosa:=FrmOperacion.lblComentario.caption;
     AddMsgPanel('MESA CERRADA, IMPRIMIENDO DOCUMENTO');
     Ndocumentos:=PreparaImpDocto(MesaActiva.id,id_tipoDocto);     //Prepara documentos para imprimir
     i:=0;
     IDoc:=GetCorrelativoDocto(id_TipoDocto)-NDocumentos;

     while (i<Ndocumentos) do begin
       Imprimedocto(id_cliente,id_tipoDocto,Idoc+i,1,Ninv,MesaActiva.id,MesaACtiva.numero,TotalDocto,Glosa);
       inc(i);
     end;
     Showpantalla(Sigpantalla,true);
   end;
// OpenCashDrawer;
   ACCION:=aSalir;
   if (PDVModo=FASTFOOD) then begin
        ShowPantalla('Autoservicio',true);
        InicializaPanel;
        ShowTotalesSesion;
        ACCION:=aVacia;
        FrmOperacion.ProdLb.Clear;
   end;
   if ((PDVModo=FASTFOOD) or (MODOVENTADIRECTA)) then
      Inicializamesa;
 end
 else
   ACCION:=aVacia;

end;

procedure TCuadraturaBtn.Click;
var Ingresos,Egresos,Descuentos,Venta,Propinas:real;
     Invitados:integer;
     CIngreso:string;
begin
   //al modificar se debe modificar GCuadraturaBtn
   Descuentos:=0;
   Ingresos:=0;
   Egresos:=0;
   Invitados:=0;
   Venta:=0;
   Propinas:=0;
   with ModuloBD.qVenta do Begin
    sql.clear;
    sql.add('select Nombre from Centro_ingreso where id_centroIngreso='
    + intToStr(Operador.centroIngreso));
    open;
    Cingreso:=fieldbyname('Nombre').asString;
    close;
   end;

   with ModuloBD.qventa do begin
    sql.clear;
    //INGRESOS
    {sql.add('select tipo_pago,monto from fpago_mesa f,  tipo_pago t '
           +'where f.id_tipoPago=t.id_tipoPago and (t.factor=1 or '
           +'t.factor=2 or t.factor=3) '
           +' order by tipo_pago');}
    sql.add('select tipo_pago,monto from fpago_mesa f,  tipo_pago t '
           +'where '
           + 'f.id_centroingreso='+InTToStr(Operador.CentroIngreso)
           +' and '
           +'f.id_tipoPago=t.id_tipoPago and (t.factor=1 or '
           +'t.factor=2 or t.factor=3 or t.factor=7 or t.factor=8 or t.factor=9) '
           +' order by tipo_pago');
    open;
    while not eof do begin
      Ingresos:=Ingresos+fieldbyname('monto').asFloat;
      next;
    end;

   end;
   //DESCUENTOS
   with ModuloBD.qventa do begin
    close;
    sql.clear;
    sql.add('select tipo_pago,monto from fpago_mesa f,  tipo_pago t '
           +'where '
           + 'f.id_centroingreso='+InTToStr(Operador.CentroIngreso)
           +' and   '
           +'f.id_tipoPago=t.id_tipoPago and (t.factor=5) '
           +' order by tipo_pago');

    open;
    while not eof do begin
      Descuentos:=Descuentos+fieldbyname('monto').asFloat;
      next;
    end;
    active:=true;
   end;
   //PROPINAS
   with ModuloBD.qventa do begin
    close;
    sql.clear;
    sql.add('select tipo_pago,monto from fpago_mesa f,  tipo_pago t '
           +'where '
           + 'f.id_centroingreso='+InTToStr(Operador.CentroIngreso)
           +' and '
           +' f.id_tipoPago=t.id_tipoPago and (t.factor=6) '
           +' order by tipo_pago');

    open;
    while not eof do begin
      Propinas:=Propinas+fieldbyname('monto').asFloat;
      next;
    end;
    active:=true;
   end;
   //EGRESOS
   with ModuloBD.qventa do begin
    close;
    sql.clear;
    sql.add('select tipo_pago,monto from fpago_mesa f,  tipo_pago t '
           +'where '
           + 'f.id_centroingreso='+InTToStr(Operador.CentroIngreso)
           +' and '
           +' f.id_tipoPago=t.id_tipoPago and (t.factor=4) '
           +' order by tipo_pago');


    open;
    while not eof do begin
      Egresos:=Egresos+fieldbyname('monto').asFloat;
      next;
    end;
    active:=true;
   end;

   //TOTAL CAJA
   with ModuloBD.qVenta do Begin
    sql.clear;
    sql.add('select Sum(precioUnit*cantidad) Venta from pedido p,mesa m, operador o '
    +'where p.id_mesa=m.id_mesa and o.id_operador=m.creador and o.id_centroIngreso='
    +IntToStr(operador.CentroIngreso)
    );
    open;
    Venta:=fieldbyname('venta').ASFloat;
    close;
   end;
   //INVITADOS
   with ModuloBD.qVenta do Begin
    sql.clear;
    sql.add('select Sum(invitados) Invitados from Mesa m,Operador o '
    +' where m.creador=o.id_operador and o.Id_centroIngreso='
    +IntToStr(operador.CentroIngreso)
    );
    open;
    Invitados:=fieldbyname('Invitados').asInteger;
    close;
   end;
   LimpiaGrilla(FrmReport.sgResumen);
   if ((venta=0) or (invitados=0)) then begin
      showmessage('No se han generado transacciones aún');
      exit;
   end;
   AgregaItemReporte('TOTAL VENTA:',Venta);
   AgregaItemReporte('TOTAL DESCUENTOS:',Descuentos);
   AgregaItemReporte('TOTAL PROPINAS:',Propinas);
   AgregaItemReporte('TOTAL EGRESOS:',Egresos);
   AgregaItemReporte('TOTAL INVITADOS:',Invitados);
   AgregaItemReporte('CONSUMO PROMEDIO:',Venta/Invitados);
   AgregaItemReporte('PORCENTAJE DESCUENTO:',-1*Descuentos*100/Venta);
   AgregaItemReporte('TOTAL CAJA:',Ingresos-Egresos);
   AgregaItemReporte('TOTAL CAJA S/PROPINA:',Ingresos-Egresos-Propinas);
//   AgregaItemReporte('INGRESO VENTA:',Venta+Descuentos);
//   AgregaItemReporte('INGRESO CAJA:',Ingresos);
   AgregaItemReporte('TOTAL POR PAGAR:',Venta+Propinas-Ingresos+Descuentos);



   FrmReport.caption:='REPORTE DE CUADRATURA - '+ uppercase(cIngreso);
   FrmReport.showmodal;
   LogTransaccion(Operador.id,TRCUADRATURA,'REPORTE CUADRATURA :'+uppercase(cIngreso),1,-1);


end;

procedure TSeparaSillaBtn.Click;
var nsilla,i,j:integer;
begin
inherited Click;
If (Accion <>-1) then exit;
  for i:=0 to FrmOperacion.GSplit.rowcount-1 do begin
    for j:=0 to FrmOperacion.GSplit.colcount-1 do
      FrmOperacion.GSplit.cells[j,i]:='';
  end;
  FrmOperacion.GSplit.rowcount:=2;

if (FrmOperacion.GSplit.visible) then  begin
  FrmOperacion.gSplit.visible:=false;
  CleanTotalesMesa;
  FrmOperacion.FormActivate(FrmOperacion.GSplit);
  exit;
end;

FrmOperacion.GSplit.visible:=true;
FrmOperacion.GSplit.bringtofront;
with FrmOperacion.qsplit do begin
   sql.clear;
   sql.add('Select nsilla,cantidad,descripcion, Prod.id_producto '
   +' from Pedido P, Producto Prod where P.Id_Producto=Prod.Id_producto and P.id_mesa='+IntToStr(MesaActiva.id)
       +' order by nsilla');
   open;
   while not eof do begin
     nsilla:=fieldbyname('nsilla').asInteger;
     FrmOperacion.gSplit.cells[nsilla-1,0]:='Silla: '+IntToStr(nsilla);
     FrmOperacion.gSplit.cols[nsilla-1].
          add(format('%6.2f %-100s %d',[fieldbyname('cantidad').asFloat,
              fieldbyname('Descripcion').asString,
              fieldbyname('id_producto').asInteger]));
     FrmOperacion.gSplit.RowCount:=FrmOperacion.gSplit.RowCount+1;
     FrmOperacion.gSplit.colcount:=nsilla;
     next;
   end;
   close;
end;
for j:=0 to FrmOperacion.gSplit.colcount-1 do
     FrmOperacion.gSplit.cells[j,0]:='Silla: '+IntToStr(j+1);

end;

procedure TShowPantallaBtn.Click;
var i:integer;
begin
    inherited Click;
    If (Accion <>-1) then exit;
    FrmOperacion.paOperacion.SendToBack;
    Showpantalla(parent.name,false);
    showPantalla(Pantalla,true);


end;

procedure TShutdownBtn.Click;
var result:integer;
Begin
    inherited Click;
    if MessageDlg('Está seguro que desea apagar el Punto de Venta?'
    ,mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
       result:=executefile('shutdown.exe','','',SW_HIDE);
       application.terminate;
    end;

end;

procedure TSetCorrelativoBtn.click;
Var ndoc,ndoc_ant:integer;
   squery,docto:string;
   isOk:boolean;
Begin
    inherited Click;
    Squery:='select documento from Tipo_docto where id_tipodocto='
      +IntToStr(id_tipodocto);
    PQuery(ModuloBD.qvacia,squery,'o','SetCorrelativo:Seleccionando nombre documento');
    docto:=uppercase(ModuloBD.qvacia.fieldbyname('documento').asString);
    FrmSetCorrelativo.caption:='CORRELATIVO PARA '
      + docto;

    FrmSetCorrelativo.id_tipoDocto:=id_TipoDocto;
    with ModuloBd.qvacia do begin
      sql.clear;
      sql.Add('select correlativo from Tipo_docto where id_tipodocto='
        +IntToStr(id_tipodocto));
      open;
      FrmSetCorrelativo.einput.text:=fieldbyname('correlativo').asString;
      close;
    end;
    ndoc:=FrmSetCorrelativo.showmodal;
    if (ndoc<0) then exit;
    ndoc_ant:=GetCorrelativoDocto(id_tipodocto);
    isok:=true;
    if abs(ndoc-ndoc_ant)>20 then
       if MessageDlg('ESTÁ CAMBIANDO EL CORRELATIVO EN MÁS DE 20 UNIDADES.  ESTÁ SEGURO?',
         mtConfirmation, [mbYes, mbNo], 0) = mrNO then
         isOk:=false;
    if isOK then begin
     SetCorrelativo(id_tipoDocto,Ndoc);
     LogTransaccion(Operador.id,TRCORRELATIVO,'CAMBIA CORRELATIVO '+Docto
         +' '+IntToStr(Ndoc),1,-1);
    end;

end;


procedure TPrintCuentaBtn.Click;
var i,j,lines:integer;
     ProdXEnviar:boolean;
begin
    inherited Click;

 ProdXEnviar:=false;
 for i:=LbProdIdx to FrmOperacion.ProdLb.Items.count-1 do begin
  if Pedido[i].estado<>'E' then
    ProdXEnviar:=true;
 end;
if (ProdXEnviar) then begin
    showmessage('Envíe pedidos pendientes o eliminelos antes de enviar cuenta');
    exit;
end;

    PSetEstadoCta(MesaACtiva.numero,CTAIMPRESA);
    MesaActiva.estado:='P';
    PrintCuenta;
end;

procedure TPrintCuentaSBtn.Click;
var i:integer;
    consumosilla:real;
    ProdXEnviar:boolean;
    vfmtstr:string;
begin
    inherited Click;
    If (Accion <>-1) then exit;
     ProdXEnviar:=false;
     for i:=LbProdIdx to FrmOperacion.ProdLb.Items.count-1 do begin
      if Pedido[i].estado<>'E' then
        ProdXEnviar:=true;
     end;
    if (ProdXEnviar) then begin
        showmessage('Envíe pedidos pendientes o eliminelos antes de enviar cuenta');
        exit;
    end;

    if ((FrmOperacion.LblConsumo.caption='0') or (lbProdIdx=0))then exit;
    PSetEstadoCta(MesaACtiva.numero,CTAIMPRESA);
    MesaActiva.estado:='P'; //PARA EVITAR QUE "SALIR" CAMBIE EL ESTADO
    Printer.Printerindex:=-1;
    PrintEncabezado;
    Case PrintType of
    TMT88II: begin
             vfmtstr:='%3.2f %-23.23s%12m';
             end;
    TMU200D: begin
             vfmtstr:='%3.2f %-13.13s%12m';
             end;
    else    vfmtstr:='%3.2f %-23.23s%12m';

    end;

    PrintIdx:=13;
  //  Printer.canvas.font.name:=Printer.fonts[0];
    if (Pedido[0].precio<>0) then begin
    Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,
      Format(vfmtstr,[Pedido[0].Cantidad,Pedido[0].Nombre,Pedido[0].Precio]));
      PrintIdx:=PrintIdx+1;
    ConsumoSilla:=Pedido[0].Precio;
    end;
    for i:=1 to LbProdIdx-1 do begin
      if (Pedido[i].nsilla <> Pedido[i-1].nsilla) then begin
         PrintPiePagina(ConsumoSilla);
         ConsumoSilla:=0;
         PrintEncabezado;
         PrintIdx:=13;
      end;
      if (Pedido[i].precio<>0) then begin
      Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,
          Format(vfmtstr,[Pedido[i].Cantidad,Pedido[i].Nombre,Pedido[i].Precio]));
      PrintIdx:=PrintIdx+1;
      ConsumoSilla:=ConsumoSilla+Pedido[i].Precio;
      end;
    end;
    PrintPiePagina(ConsumoSilla);
end;


procedure TSetSillaBtn.Click;
var j:integer;
begin
  inherited Click;
  If (Accion <>-1) then exit;
  if (FrmOperacion.EInput.text='') then
    FrmOperacion.LbLNSilla.caption:=IntToStr(StrToInt(FrmOperacion.LbLNSilla.caption)+1)
  else
  begin
    FrmOperacion.LbLNSilla.caption:=FrmOperacion.Einput.text;
    FrmOperacion.EInput.text:='';
  end;
//  FrmOperacion.GSplit.colcount:=StrToInt(FrmOperacion.LbLNSilla.caption);
  FrmOperacion.GSplit.colcount:=FrmOperacion.GSplit.colcount+1;
  for j:=0 to FrmOperacion.gSplit.colcount-1 do begin
    FrmOperacion.gSplit.cells[j,0]:='Silla: '+IntToStr(j+1);
  end;
end;


procedure TEliminaProdBtn.Click;
var i,j,k,l,cantidad:integer;
     selected,eliminaTodo:boolean;
     id_pedido:String;
     back:TVolverBtn;
begin
 inherited Click;
 back:=TVolverBtn.create(self);
 selected:=false;
 EliminaTodo:=false;
 If (Accion <>-1) then exit;
If (Operador.privilegio[ELIMINAR_PRODUCTO]) then
   j:=0
else
   j:=LbProdIdx;
i:=j;
k:=FrmOperacion.ProdLb.Items.Count-1;
while  (i<=k) do
begin
     if (FrmOperacion.ProdLb.Selected[i]) then
     begin
     Selected:=true;
     //FrmOperacion.ProdLb.Items.delete(i);
     if ((i>=LbProdIdx) and (Pedido[i].estado<>'E')) then begin //Productos sin Enviar
       if Pedido[i].precio>0 then begin
         //Subtotal:=Subtotal-Pedido[i].precio;
         MesaActiva.Consumo  :=MesaActiva.Consumo-Pedido[i].precio;
         MesaActiva.Total:=MesaActiva.Consumo+MesaActiva.Descuento;
       end;
       FrmOperacion.ProdLb.Items.delete(i);
       for l:=i to k do
            Pedido[l]:=Pedido[l+1];
       Pedido[k+1].id:=0;
       Pedido[k+1].cantidad:=0;
       Pedido[k+1].Precio:=0;
       Pedido[k+1].Nombre:='';
       Pedido[k+1].Estado:='';
       Pedido[k+1].id_grupomayor:=0;
       Pedido[k+1].claseProducto:=0;
       Pedido[k+1].id_familia:=0;
       while (Pedido[i].ProductoHijo) do begin
         MesaActiva.Consumo  :=MesaActiva.Consumo-Pedido[i].precio;
         MesaActiva.Total:=MesaActiva.Consumo+MesaActiva.Descuento;
         FrmOperacion.ProdLb.Items.delete(i);
         for l:=i to k do
              Pedido[l]:=Pedido[l+1];
         Pedido[k+1].id:=0;
         Pedido[k+1].cantidad:=0;
         Pedido[k+1].Precio:=0;
         Pedido[k+1].Nombre:='';
         Pedido[k+1].Estado:='';
         Pedido[k+1].id_grupomayor:=0;
         Pedido[k+1].claseProducto:=0;
         Pedido[k+1].id_familia:=0;
         k:=k-1;
       end;
       i:=i-1;
       k:=k-1;

     end
     else
      begin
       with ModuloBD.QueryPedido do
       begin
        //ELIMINAR SOLO UN PRODUCTOS CUANDO HAY DOS O MAS
        //if (pedido[i].cantidad >1) then
        Case Pedido[i].ClaseProducto of
        DESCUENTO:
         begin
          Sql.clear;
          Sql.add('delete from FPago_mesa where Id_mesa='+IntToStr(MesaActiva.id)+
                  ' and Monto='+FloatToStr(Pedido[i].Precio)
                 +' and upper(Tipo_Pago)="'+uppercase(Pedido[i].Nombre)+'"'
                  );
          //showmessage(sql.text);
          ExecSql;
          MesaActiva.Descuento:=MesaActiva.Descuento-(Pedido[i].precio);
          MesaActiva.total:=MesaActiva.Consumo+MesaActiva.Descuento;
          //REGISTRO ELIMINACION DE DESCUENTO
          LogTransaccion(Operador.id,12,'Anula Descto - MESA: '+FrmOperacion.LblNMesa.caption
               +Pedido[i].nombre,MesaActiva.id,Pedido[i].id);
          FrmOperacion.ProdLb.Items.delete(i);
          LbProdIdx:=LbProdIdx-1;
           for l:=i to k do
                Pedido[l]:=Pedido[l+1];
           Pedido[k+1].id:=0;
           Pedido[k+1].cantidad:=0;
           Pedido[k+1].Precio:=0;
           Pedido[k+1].Nombre:='';
           Pedido[k+1].Estado:='';
           Pedido[k+1].id_grupomayor:=0;
           Pedido[k+1].claseProducto:=0;
           Pedido[k+1].id_familia:=0;
           i:=i-1;
           k:=k-1;

         end;
        else //NO ES DESCUENTO
         begin
          //PEDIDOS AGRUPADOS POR SILLA==> SELECCIONAR SUBCONJUNTO
          Sql.clear;
          sql.add('Select Id_pedido,cantidad from Pedido where id_mesa= '+IntToStr(MesaActiva.id)
          +' and nsilla='+IntToStr(Pedido[i].nsilla)+' and Id_producto='
          +IntToStr(Pedido[i].id));
          open;
          id_pedido:=fieldbyname('id_pedido').asString;
          cantidad:= fieldbyname('cantidad').asInteger;
          close;
          if (pedido[i].cantidad >1) then
            if MessageDlg('Prefiere eliminar '+n2bd(pedido[i].cantidad)+' '+pedido[i].nombre+' de una vez?',
              mtConfirmation, [mbYes, mbNo], 0) = mrYes then
           EliminaTodo:=True;

          //ACTUALIZA LISTA DE PRODUCTOS
          if (pedido[i].cantidad >1) and (not EliminaTodo) then
          begin
             sql.clear;
             Sql.add('update Pedido set cantidad='
                    +IntToStr(cantidad-1)
                    +' where id_pedido=' + id_pedido);
             ExecSql;

             FrmOperacion.Prodlb.Items[i]:=
                Format('%3.2f %-30.30s %s %8.0f %4d',
                [Pedido[i].cantidad-1,
                 Pedido[i].Nombre,
                 'E',
                 Pedido[i].Precio-Pedido[i].Precio/Pedido[i].cantidad,
                 Pedido[i].nsilla
                 ]
                 );
             pedido[i].precio:=Pedido[i].Precio-Pedido[i].Precio/Pedido[i].cantidad;
             pedido[i].cantidad:=pedido[i].cantidad-1;
             //Subtotal:=Subtotal-(Pedido[i].precio/Pedido[i].cantidad);
             MesaActiva.Consumo :=MesaActiva.Consumo-(Pedido[i].precio/Pedido[i].cantidad);
             MesaActiva.Total:=MesaActiva.Consumo+MesaActiva.Descuento;
             LogTransaccion(Operador.id,11,'ELIMINA 1'
               +' '+Uppercase(Pedido[i].nombre)
               +' $'+FloatToStr(Pedido[i].Precio/Pedido[i].cantidad)
               +' - MESA: '+FrmOperacion.LblNMesa.caption
               ,MesaActiva.id,Pedido[i].id);
          end
          else begin //ELIMINACIÓN DE PRODUCTOS EN FORMA INDIVIDUAL
           Sql.clear;
           Sql.add('delete from  Pedido '
                    +' where id_pedido='+id_pedido);
           ExecSql;
           LbProdIdx:=LbProdIdx-1;
             LogTransaccion(Operador.id,11,'ELIMINA '+FloatToStr(Pedido[i].cantidad)
               +' '+Uppercase(Pedido[i].nombre)
               +' $'+FloatToStr(Pedido[i].Precio)
               +' - MESA: '+FrmOperacion.LblNMesa.caption
               ,MesaActiva.id,Pedido[i].id);
           FrmOperacion.ProdLb.Items.delete(i);
           //ACTUALIZA CONSUMO
           //Subtotal:=Subtotal-(Pedido[i].precio);
           MesaActiva.Consumo:=MesaActiva.Consumo-(Pedido[i].precio);
           MesaActiva.Total:=MesaActiva.Consumo+MesaActiva.Descuento;
           //MOVIENDO PRODUCTO HACIA ARRIBA
           for l:=i to k do
            Pedido[l]:=Pedido[l+1];
           Pedido[k+1].id:=0;
           Pedido[k+1].cantidad:=0;
           Pedido[k+1].Precio:=0;
           Pedido[k+1].Nombre:='';
           Pedido[k+1].Estado:='';
           Pedido[k+1].id_grupomayor:=0;
           Pedido[k+1].claseProducto:=0;
           Pedido[k+1].id_familia:=0;
           i:=i-1;
           k:=k-1;
           end;

         end;
        end;
       end;
      end;

     end;
     i:=i+1;
end;
if ((not selected)and (k>=lbProdIdx)) then //SOLO SE BORRA EL ULTIMO
 if Pedido[k].precio>=0 then begin
 MesaActiva.Consumo  :=MesaActiva.Consumo-Pedido[k].precio;
 MesaActiva.Total:=MesaActiva.Consumo-(-MesaActiva.Descuento);
 FrmOperacion.ProdLb.Items.delete(k);
 k:=k-1;
end;
//Back evita manejo de borrar productos agregados sin precio
back.click;
back.free;
ShowTotalesSesion;
end;

Procedure CreaProductoConvBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TProductoConvBtn;
begin
   New(p);
   p^:=TProductoConvBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

Procedure CreaAnulaDoctoBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TAnulaDoctoBtn;
begin
   New(p);
   p^:=TAnulaDoctoBtn.create(application);
   p^.parent:=ObjPadre;
   p^.id_tipoDocto:=Valor;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

Procedure CreaRepFpagoBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TRepFpagoBtn;
begin
   New(p);
   p^:=TRepFpagoBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;


Procedure CreaCuadraturaBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TCuadraturaBtn;
begin
   New(p);
   p^:=TCuadraturaBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

Procedure CreaSeparaSillaBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TSeparaSillaBtn;
begin
   New(p);
   p^:=TSeparaSillaBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

Procedure CreaPagoInfoBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TPagoInfoBtn;
begin
   New(p);
   p^:=TPagoInfoBtn.create(application);
   p^.parent:=ObjPadre;
   p^.id_tipoPago:=Valor;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;


Procedure CreaShowPantallaBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TShowpantallaBtn;
    Pantalla:String;
begin
   New(p);
   p^:=TShowPantallaBtn.create(application);
   p^.parent:=ObjPadre;
   with Modulobd.query1 do begin
      sql.clear;
       sql.add('Select nombre from pantalla where id_Pantalla='
                +IntToStr(Valor));
       open;
       pantalla:=fieldbyname('nombre').asString;
       close;
   end;
   p^.pantalla:=pantalla;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

Procedure CreaEliminaProdBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TEliminaProdBtn;
begin
   New(p);
   p^:=TEliminaProdBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

Procedure CreaPrintCuentaBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TPrintCuentaBtn;
begin
   New(p);
   p^:=TPrintCuentaBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

Procedure CreaPrintCuentaSBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TPrintCuentaSBtn;
begin
   New(p);
   p^:=TPrintCuentaSBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

Procedure CreaSetSillaBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TSetSillaBtn;
begin
   New(p);
   p^:=TSetSillaBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

Procedure CreaSetCorrelativoBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TSetCorrelativoBtn;
begin
   New(p);
   p^:=TSetCorrelativoBtn.create(application);
   p^.parent:=ObjPadre;
   p^.id_tipoDocto:=Valor;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

Procedure ShutdownBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TShutdownBtn;
begin
   New(p);
   p^:=TShutdownBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

function ExecuteFile(const FileName, Params, DefaultDir: string;
  ShowCmd: Integer): THandle;
var
  zFileName, zParams, zDir: array[0..79] of Char;
begin
  Result := ShellExecute(Application.MainForm.Handle, nil,
    StrPCopy(zFileName, FileName), StrPCopy(zParams, Params),
    StrPCopy(zDir, DefaultDir), ShowCmd);
end;

procedure TEgresoCajaBtn.Click;
var
 StringList:TStringList;
 isOK:boolean;
begin
 inherited Click;
 isOK:=false;
 NombreGlobal:=Caption;
 gid_tipoPago:=id_tipoPAgo;
 If (Accion <>-1) then exit;
 if (id_TipoPago=0) then begin
  MessageDlg('Error en Configuración de pantalla.' +CHR(VK_RETURN)
  +'Debe asignar tipo de egreso' , mtInformation,
      [mbOk], 0);
  exit;
 end;
 if Operador.Privilegio[EGRESOCAJA] then isOK:=true
 else
    if (AutoReq(EGRESOCAJA)=1) then
            isOK:=true
    else isOK:=false;
 if (isOK) then begin
   if (FrmOperacion.Einput.text<>'') then begin
        FrmInfoFPAgo.showmodal;
        PSetEgresoCaja(caption+ ' '+ FrmOPeracion.Einput.text,id_tipoPago)
       //showmessage(infoDocto);
   end
   else begin
      FrmOperacion.caption:='INGRESE MONTO EGRESO';
      Accion:=aMONTOEGRESO;

   end;
 end;
end;

Procedure CreaEGresoCajaBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TEgresoCajaBtn;
begin
   New(p);
   p^:=TEGresoCajaBtn.create(application);
   p^.parent:=ObjPadre;
   p^.id_tipoPago:=Valor;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

procedure TPagarSillaBtn.Click;
var
 P,S: PChar;
 id_operador,HApertura,id_Mesa:string;
 silla,Nmesa,i:integer;
 id_producto:string;
begin
 inherited Click;
  //SELECCIONO SILLA A CERRAR
  if (not FrmOperacion.gSplit.visible) then exit;

  s:=Pchar(FrmOperacion.gSplit.cells[dCol,0]);
  P := StrScan(S, ' ');
  silla:=StrToInt(P);
  with ModuloBD.QSilla do Begin
   PSetEstadoCta(MesaACtiva.numero,CTALIBRE);
   Nmesa:=StrToInt(FrmOperacion.LblNMesa.caption+'00'+IntToStr(Silla));
   //VERIFICO EXISTENCIA DE MISMA SILLA SIN PAGAR
   sql.Clear;
   sql.add('select * from Mesa where Numero='+ IntToStr(Nmesa)
    +' and Cerrada is Null');
   open;
   if (not eof) then begin
     Showmessage('Primero debe pagar Mesa:'+IntToStr(Nmesa)+' Pendiente');
     exit;
   end;
   close;
   ///
   sql.Clear;
   sql.add('select * from Mesa where id_mesa='
    +FrmOperacion.lblId_mesa.caption);
   open;
   id_operador:=fieldbyname('Creador').asString;
   HApertura:=fieldbyname('Abierta').asString;
   close;
   Sql.Clear;
   Sql.Add('select max(id_mesa) as mesas from mesa');
   open;
   id_Mesa:=IntToStr(Fieldbyname('mesas').AsInteger+1);
   close;
   sql.Clear;
   sql.add('Insert into Mesa (Id_mesa,Numero,Creador,invitados,Abierta) values ('
      +id_Mesa+','
      +IntToStr(NMesa)+','
      +id_operador+','
      +'1,'
      +'"'+HApertura+'")'
      );
   execsql;
   PSetEstadoCta(NMesa,CTAACTIVA);
   for i:=1 to FrmOperacion.gsplit.cols[Silla].count do begin
     if (FrmOperacion.gsplit.cells[Silla-1,i]<>'') then begin
          s:=Pchar(FrmOperacion.gSplit.cells[Silla-1,i]);
          P := StrRScan(S, ' ');
          id_producto:=P;
        sql.clear;
        sql.add('update Pedido set id_mesa='+id_mesa+' where '
          +'id_producto='+id_producto+' and '
          +'id_mesa='+FrmOperacion.lblId_mesa.caption+' and '
          +'nsilla='+IntToStr(silla)
          );
        execsql;

     end;
   end;
  end;
  
  MesaActiva.Numero:=NMesa;
  MesaActiva.id:=StrToInt(id_mesa);
  FrmOperacion.gSplit.visible:=false;
  CleanTotalesMesa;
  FrmOperacion.FormActivate(FrmLogin.BtnApagar);
end;

Procedure CreaPagarSillaBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TPagarSillaBtn;
begin
   New(p);
   p^:=TPagarSillaBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

procedure TRePgBtn.Click;
begin
 inherited Click;
 if ( (ProdIdx1 = nil) or (ProdIdx2 = nil)) then 
 OrdenarFam(FamIdx1,FamIdx2,-1)
 else
 OrdenarProd(ProdIdx1,ProdIdx2,-1);
end;

procedure TAvPgBtn.Click;
begin
 inherited Click;
 if ( (ProdIdx1 = nil) or (ProdIdx2 = nil)) then
 OrdenarFam(FamIdx1,FamIdx2,1)
 else
 OrdenarProd(ProdIdx1,ProdIdx2,1);

end;

Procedure CreaBorraPedidoFFBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TBorraPedidoFFBtn;
begin
   New(p);
   p^:=TBorraPedidoFFBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);
end;

Procedure CreaAnulaTransFFBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TSalirBtn;
begin
   New(p);
   p^:=TSalirBtn.create(application);
   p^.parent:=ObjPadre;
   p^.pantalla:=0;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);
end;


Procedure CreaRePgBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TRePgBtn;
begin
   New(p);
   p^:=TRePgBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);
end;

Procedure CreaAvPgBtn(ObjPadre:TWinControl;nombre,descripcion:string;
          Ancho,Alto,Fila,Col,Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TAvPgBtn;
begin
   New(p);
   p^:=TAvPgBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Descripcion,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);
end;

procedure TSalirBtn.Click;
var
    AT:TAnulaTransFFbtn;
    i:integer;
    ProdXEnviar,salir:boolean;
begin
 inherited Click;
 if (ACCION<>aVacia) and (ACCION<>aSalir) then exit;
 salir:=true;
 ProdXEnviar:=false;
 for i:=LbProdIdx to FrmOperacion.ProdLb.Items.count-1 do begin
  if Pedido[i].estado<>'E' then
    ProdXEnviar:=true;
 end;
// if ((LbProdIdx<FrmOperacion.ProdLb.Items.count)) then
if (ProdXEnviar) then
  if MessageDlg('Existe un pedido sin enviar que se perderá. Desea salir de todas maneras?',
    mtConfirmation, [mbYes, mbNo], 0) = mrNo then
       Salir:=false;
  if (Salir) then begin
   PSetEstadoCta(MesaACtiva.numero,CTALIBRE);
   if ((PDVMODO=FASTFOOD) OR (MODOVENTADIRECTA)) then begin
     {AT:=TAnulaTransFFBtn.create(application); //YA NO TIENE SENTIDO 
     At.Click;
     at.free; }
     if (MODOVENTADIRECTA) then
       SetTitulosOperacion;
     MODOVENTADIRECTA:=FALSE;
     FrmLayout.VDirecta.enabled:=true;
   end;
   //LimpiaListaPagos;
   FrmOperacion.hide;
   FrmOperacion.Pagos.visible:=false;
   FrmOperacion.PaPrincipal.visible:=true;
   indentacion:='';
   if (Pantalla=PANTALLA_SALON) then
     FrmLayout.Show
   else begin
     FrmLogin.show;
   end;
  end;
end;

procedure TSalonBtn.Click;
var salir:boolean;
    squery:string;
    AT:TAnulaTransFFbtn;
begin
 inherited Click;
 if (ACCION<>aVacia) then exit;
 salir:=true;
 if ((LbProdIdx<FrmOperacion.ProdLb.Items.count)) then
  if MessageDlg('Existe un pedido sin enviar que se perderá. Desea salir de todas maneras?',
    mtConfirmation, [mbYes, mbNo], 0) = mrNo then
     salir:=false;
 if (salir) then   begin
 PSetEstadoCta(MesaACtiva.numero,CTALIBRE);
 if ((PDVMODO=FASTFOOD) OR (MODOVENTADIRECTA)) then begin
   with MOduloBD.qVacia do begin
     FrmOperacion.ProdLb.clear;
     MesaActiva.consumo:=0;
     MesaActiva.propina:=0;
     MesaActiva.descuento:=0;
     MesaActiva.Total:=0;
     MesaActiva.Cambio:=0;
       sql.clear;
       sql.add('Update Mesa set Cerrada="'+TimeToStr(Time)+'",'
             +'Consumo="'+FloatToStr(MesaActiva.Consumo)+'",'
             +'Propina="'+FloatToStr(MesaActiva.Propina)+'",'
             +'Tipo_Docto="S/D",'
             +'Descuento="'+FloatToStr(MesaACtiva.Descuento)+'"'
             +' where id_mesa='
             +IntToStr(MesaActiva.id)+' and Cerrada IS NULL');
       ExecSql;
   end;
   if (MODOVENTADIRECTA) then
     SetTitulosOperacion;
   MODOVENTADIRECTA:=FALSE;
   FrmLayout.VDirecta.enabled:=true;
 end;
 FrmLayout.show;
 FrmOperacion.hide;
 FrmOperacion.Pagos.visible:=false;
 FrmOperacion.PaPrincipal.visible:=true;
 indentacion:='';
// ShowPantalla(parent.name,false);
 end;

end;


Procedure CreaSalirBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TSalirBtn;
begin
   New(p);
   p^:=TSalirBtn.create(application);
   p^.parent:=ObjPadre;
   p^.Pantalla:=Valor;
   SetPropBtn(P^,nombre,Etiqueta,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

Procedure CreaSalonBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TSalirBtn;
begin
   New(p);
   p^:=TSalirBtn.create(application);
   p^.parent:=ObjPadre;
   p^.pantalla:=1;
   SetPropBtn(P^,nombre,Etiqueta,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;


Procedure CreaPagarMesaBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer;
          VSigPantalla:String);
var p: ^TPagarMesaBtn;
begin
   New(p);
   p^:=TPagarMesaBtn.create(application);
   p^.parent:=ObjPadre;
   p^.id_TipoDocto:=Valor;
   SetPropBtn(P^,nombre,Etiqueta,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);
   p^.SigPantalla:=VSigPantalla;

end;
Procedure CreaClienteBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TClienteBtn;
begin
   New(p);
   p^:=TClienteBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Etiqueta,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

Procedure CreaProductoLibreBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TProductolibreBtn;
begin
   New(p);
   p^:=TProductoLibreBtn.create(application);
   p^.parent:=ObjPadre;
   if (Valor<=0) then begin
     Showmessage('Definición de producto Libre: '+uppercase(etiqueta)+' requiere de identificador de Familia');
     exit;
   end;
   SetPropBtn(P^,nombre,Etiqueta,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

   with ModuloBD.qProducto do begin
     sql.clear;
     sql.Add('select f.id_familia, p.claseproducto from Producto p, familia f '
       +' where p.id_familia=f.id_familia and f.id_familia='
       +inttoStr(valor));
     open;
     if (not eof) then begin
     p^.Fid:=fieldbyname('id_familia').asinteger;
     P^.ClaseProducto:=fieldbyname('ClaseProducto').asInteger;
     end
     else begin showmessage('Producto Libre'+ uppercase(etiqueta)+' tiene asociado ID_Familia: '
     +IntToStr(valor)
     +' sin productos válidos');
     close;
     p^.free;
     end;
   end;
end;

Procedure CreaProductoBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer;
          vSigPantalla:String);
var p: ^TProductoBtn;
begin
   New(p);
   p^:=TProductoBtn.create(application);
   p^.parent:=ObjPadre;
   if (Valor<=0) then begin
     Showmessage('Definición de producto requiere de identificador');
     exit;
   end;
   SetPropBtn(P^,nombre,Etiqueta,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

   with ModuloBD.qProducto do begin
     sql.clear;
     sql.Add('select * from Producto where id_producto='
     + IntToStr(Valor));
     open;
     p^.uid:=Valor;
     p^.caption:=fieldbyname('Descripcion').asString;
     p^.precio1:=fieldbyname('Precio1').asFloat;
     p^.precio2:=fieldbyname('Precio2').asFloat;
     p^.precio3:=fieldbyname('Precio3').asFloat;
     P^.ProdFamReq:=fieldbyname('ProdFamReq').asInteger;
     P^.ClaseProducto:=fieldbyname('ClaseProducto').asInteger;
     p^.SigPantalla:=VSigPantalla;
     close;
   end;
end;

Procedure CreaInicioCajaBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TInicioCajaBtn;
begin
   New(p);
   p^:=TInicioCajaBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Etiqueta,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;
Procedure CreaPagoTotalBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TPagoTotalBtn;
begin
   New(p);
   p^:=TPagoTotalBtn.create(application);
   p^.parent:=ObjPadre;
   p^.id_TipoPago:=Valor;
   SetPropBtn(P^,nombre,Etiqueta,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;
Procedure CreaPagoCh_RestBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TPagoCH_RestBtn;
begin
   New(p);
   p^:=TPagoCh_RestBtn.create(application);
   p^.parent:=ObjPadre;
   p^.id_TipoPago:=Valor;
   SetPropBtn(P^,nombre,Etiqueta,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;
Procedure CreaCuadraturaGBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TCuadraturaGBtn;
begin
   New(p);
   p^:=TCuadraturaGBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Etiqueta,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

Procedure CreaDescargaOpBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TDescargaOpBtn;
begin
   New(p);
   p^:=TDescargaOpBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Etiqueta,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;
Procedure CreaPagarMesaEfectivoBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TPagarMesaEfectivoBtn;
begin
   New(p);
   p^:=TPagarMesaEfectivoBtn.create(application);
   p^.parent:=ObjPadre;
{   if (Valor<=0) then begin
    Showmessage('PagarMesaEfectivo '+UPPERcase(Etiqueta)+' requiere Tipo_docto');
    exit;
   end;}
   p^.id_tipoDocto:=valor;
   SetPropBtn(P^,nombre,Etiqueta,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;
Procedure CreaComparteProductoBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TComparteProductoBtn;
begin
   New(p);
   p^:=TComparteProductoBtn.create(application);
   p^.parent:=ObjPadre;
   SetPropBtn(P^,nombre,Etiqueta,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

Procedure CreaImprimeGuiaTRBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TImprimeGuiaTRBtn;
begin
   New(p);
   p^:=TImprimeGuiaTRBtn.create(application);
   p^.parent:=ObjPadre;
   p^.id_tipopago:=valor;
   SetPropBtn(P^,nombre,Etiqueta,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

Procedure CreaDesctoGrupoMBtn(ObjPadre:TWinControl;nombre,Etiqueta:string;
          Ancho,Alto,Fila,Col:integer;Valor:integer;BitmapFile:TBitmap;
          Bitmaplayout,Fontname,fontStyle:String;fontcolor,fontsize:integer);
var p: ^TDesctoGrupomBtn;
begin
   New(p);
   p^:=TDesctoGrupomBtn.create(application);
   p^.parent:=ObjPadre;
   p^.id_descuento:=valor;
   SetPropBtn(P^,nombre,Etiqueta,
    Ancho,Alto,Fila,Col,Valor,
    BitmapFile,Bitmaplayout,Fontname,fontStyle,fontcolor,fontsize);

end;

end.
