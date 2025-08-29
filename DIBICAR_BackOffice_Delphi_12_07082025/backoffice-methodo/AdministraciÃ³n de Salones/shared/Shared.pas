unit Shared;

interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls,DMBD,quickrpt,Printers,mask,Db, DBTables,Math,DotMatrx,ufrmutilitarios,
   uFrmRegistra,numwords,numw,filectrl,Winsock;

type
   ActualizaCPPArtElaborados = record
       id_articulo:integer;
       cantidad:real;
       cpp_actual:real;
       recetaxinv:real;
       porcionamiento:real;
   end;

   TProdConv= record
   uid:integer;
   descripcion:string;
   Precio1,Precio2,Precio3:real;
   FamReq:integer;
   ProdFamReq,ClaseProducto:integer;

   end;
   TCliente = record
       id_cliente:integer;
       NroTarjeta:string;
       empleado,empresa,msg:string;
       bloqEmpleado,BloqEmpresa:boolean;
       Producto:array[1..5] of TProdConv;
   end;
   ChRest = record
    codigo: string;
    ano: string;
    vigenciaini,vigenciafin:string;
    nroticket:string;
    valorticket:longint;
    reservado,dv:integer;
    end;
//DECLARACION DE PROCEDIMIENTOS
procedure SetFormats;
function FechaCh(Fecha:TDAtetime):string;
function Fechabd(Fecha:TDAtetime):string;
function isRut(rut,dv:integer):boolean;
Function MontoPalabras(TOT:Real):String;
function isnumber(s:string):boolean;
function s2sn(S:String):String;
function stn(s:string):real;
Function DiaFiscalCory:string;
procedure ActualizaBD;
Procedure SetDocto_cliente(id_cliente,id_mesa,id_tipoDocto,Ndocto:integer;Monto:real);
Function FnSaldoArt(id_articulo:integer):real;
Function FnSaldoArtid_mov(id_articulo,id_mov:integer):real;
Function FnCostoActualArt(id_articulo:integer):real;
Procedure PConsumoArt(borigen,id_centroIngreso,mov,id_mov,id_articulo:integer;cant:real;Tipo:String);
Procedure PMovArtBodega(borigen,bdestino,id_articulo:integer;cant:real);
Procedure PMovSubrecetaBodega(borigen,bdestino,id_subreceta:integer;cant:real);
Procedure PDetMovArt(borigen,id_centroIngreso,mov,id_mov,id_articulo:integer;cant:real);
Procedure PActMovArt(borigen,id_centroIngreso,mov,id_mov,id_articulo:integer;cant,enstock:real);
Procedure LogTransaccion(id_operador,id_tipoRegistro:integer;
     glosa:string;id_mesa,id_producto,id_turno:integer);
Procedure FileCopy( Const sourcefilename, targetfilename: String );
Function FnSaldoArtBod(id_articulo,id_bodega:integer):real;
Function CalculaCPP(id_articulo:integer; cant,punit:real):real;
Function CalculaCPPElaborado(id_articulo:integer; cant,punit:real):real;
Function CostoAnteriorArtElaborado(id_mov,id_receta,id_articulo:integer):real;
Function StockOculto(id_articulo:integer):real;
Function FnCostoSubReceta(id_subreceta:integer):real;
Function FnCostoPromArtRec(id_articulo:integer):real;
Function  FnCostoPromArtInv(id_articulo:integer):real;
Function RecalculaCPP(id_articulo:integer; id_mov:integer):real;
Function RecalculaElaboradosCPP(id_articulo:integer; id_mov:integer):real;
Function VerificaNotaAjuste(id_articulo:integer; id_mov:integer):boolean;
Function FnActualizaStockDespuesDeRecalculo(id_articulo:integer; SReal:real):real;
Function PreparaImpDocto(id_mesa,id_tipoDocto:integer):integer;
Procedure ShowReport(Rpt:TQuickRep);
Procedure ShowCReport(Rpt:TQRCompositeReport);
Function ImprimeDocto(id_cliente,id_docto,Ndoc,NRows,invitados,Id_mesa,Nmesa:integer;
       Consumo:real;Comentario:string):Boolean;
Function ImprimeDoctoGuiaTransferencia(id_cliente,id_docto,Ndoc,NRows,invitados,Id_mesa,Nmesa:integer;
       Consumo:real;Comentario:string):Boolean;       
Function PreparaImpGuiaTR(id_tipopago,id_tipoDocto,id_mesa:integer):integer;
Function PreparaGuiaDev(id_mesa,id_transferencia,id_tipoDocto:integer):integer;
Function DiaFiscalBD:string;
Function DiaFiscalR:string;
Function LocalPrintIdx(vPrinter:string):integer;
procedure LlenarCombo(Combo:TComboBox;table,campo:string);
Function DtoS(Date:TDate):string;
Function CheckRut(rut:string):boolean;
function cod_ChRest(codigo:string):ChRest;
function cod_sodexho(codigo:string):ChRest;
function GetCorrelativoDocto(id_docto:integer):Integer;
Procedure SetCorrelativo(var id_tipoDocto,Ndoc:integer);
Function PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
function Text2BD(S,Dato:String):String;
function N2BD(number:real):string;
function e2bd(S:String):String;
function nUnidInvArt(id_articulo:integer):string;
function isBDIntegra:boolean;
function UnidRec2Inv(id_articulo:integer):real;
Function FnSaldoArtBodId_mov(id_articulo,id_bodega,id_mov:integer):real;
Function FnCostoActualArtid_mov(id_articulo,id_mov:integer):real;
Function FnId_movCP:integer;
Procedure NotaAjusteArt(vBOrigen,vBDestino:string;borigen,id_centroIngreso,mov,id_mov,id_articulo:integer;cant,pUnitcompra:real;nac:integer);
Procedure SetSaldoArtBodega(borigen,id_articulo:integer;cant:real);
Procedure Costomedio2art(id_articulo:integer;cpp:real);
function TienePrivilegio(id_operador,id_privilegio:integer):boolean;
function FnSelectTurno:integer;
function FnIniciaTurno:integer;
function FnCierraTurno:boolean;
Function FnNuevoIdCierre:LongInt;
Procedure PMovArtBodegaND(borigen,bdestino,id_articulo:integer;cant:real);

Procedure RespaldarTabla(tabla:string);
Procedure CreaTablaConstante(tabla:string);
Procedure RehacerStockBodega_con_PK;
procedure SetParametros;
Procedure AgregaAStockBodega(articulo:string;cantidad:real);
Procedure AgregaAStockBodegaBodega(articulo:string;cantidad:real;id_bodega:string);  // usar cantidad en unidades de inventario, usa bodega señalada
Procedure SumaStockBodega(articulo:string;bodega:string;cantidad:real);  // usar cantidad en unidades de inventario
procedure RebajaStockBodega(articulo:string;bodega:string;cantidad:real);
Procedure ActualizaStockBodega(articulo:string;bodega:string;cantidad:real);
Function StrOKorNull(cadena:string):string;

function ImprimeDirecto(port, Data : String): Boolean;
Function AlinearTexto(alineacion,largo:integer; texto:string):string; // alineacion: 0=izquierda  1=derecha
function ActualizaVersion(version:integer):boolean;

Function EasyPos_Caducado:boolean;

function PuedeEditarDocumento(login:string):boolean;
function MostrarReporteCierreCaja(login:string):boolean;
function FnInvXCompArt(id_articulo:integer):real;
function FnImp2Art(id_articulo:integer):real;
Function RoundN(X: Extended): Extended;
function GetIP(var HostName, IPaddr, WSAErr: string): Boolean;
Function FnExistenFacturas:integer;
Function FnIdFactura:integer;
Function FnExistenTransferencias:integer;
Function FnIdTransferencia:integer;
Function FnExistenCD:integer;
Function FnIdCD:integer;
Function FnExistenNC:integer;
Function FnIdNC:integer;
Function FnExistenProducciones:integer;
Function FnIdProduccion:integer;
Function FnExistenGuias:integer;
Function FnIdGuia:integer;
Function FnBuscaUnidad(id_articulo:integer):string;
Function FnBuscaNombre(id_articulo:integer):string;

procedure LiberarMemoria;


VAR
  //Variables Función de Recalculo
  UltimoCPP,CPPRecalculado,PrecioUnitario,Cantidad,TotalStock:real;
  CPPSinRecalculo,Imp2,CantComprada,StockAntes,StockRecalculado:real;
  //--------------------------------------------------------------

  VSDFBD,VSDFRPT,NSERVIDOR:String;  //Para fecha BD's
  LOGIN_USUARIO:string;
  MotorBD:integer;
  vClientes:array[1..1500] of TCliente;
  TIPOCOSTEO:INTEGER;
  gIVA, iva:real;
  PUEDE_EDITAR:boolean; //para editar documentos
  MOSTRAR_REPORTE_CIERRE_CAJA:boolean; 
  COMPUTERNAME:string;
  CAJA:string;
  USAR_ULTPRECIO:Boolean;
  USAR_INVPARCIAL:Boolean;
  ARQUEO_CAJA:Boolean;
  CIERRE_SIMPLE:Boolean;
  USAR_DECIMALES:Boolean; //Para usar decimales en la tabla PRODUCTOS, campo PRECIO
  MULTIPLES_CAJAS:Boolean;
  MESES_DETMOVART:integer;
  USA_BALANZA:boolean;
  USA_BODEGA_COMPRA:boolean;
  CANTIDAD_DECIMALES:integer;
  COSTO_DECIMALES:integer;
  PORCENTAJE_DECIMALES:integer;
  CAMBIA_PRECIO:boolean;
  PRECIERRE:integer;
  MANTIENE_PRECIO_CPP:boolean;
  ULTPRECIOGUIATRANSFERENCIA:Boolean;
  USA_WEBSERVICE:boolean;
  VersionEasyPOS,VersionSW:integer;
  VersionOk:boolean;
  arch:textfile;
  TABLA_CONSTANTE1_ACTUALIZADA:boolean;
  TABLA_CONSTANTE2_ACTUALIZADA:boolean;
  TABLA_CONSTANTE3_ACTUALIZADA:boolean;
  ACTUALIZA_ELABORADOS:array[0..500] of ActualizaCPPArtElaborados;
  TIPO_EASYPOS:string;
  USA_SINCRONIZADOR:boolean;
  MUESTRA_ALARMA:boolean;
  //PARA OBTENER EL NUMERO IP
  Host, IP, Err : String;
  NuevoId:Boolean;
  //-------------------------
  PC_NAME:String;
  NOMBRE_HOST:string;

  //--------------------------
  //BODEGAS EXIERNAS
  USA_BODEGA_EXTERNA:Boolean;
  //--------------------------

  ABREV_MONEDA_EXTRANJERA:String;
  VALOR_TIPO_CAMBIO:real;

  //REPORTES QUIJOTE
  USA_REPORTES_X_MAIL:Boolean;


const
  BDPARADOX=1;
  BDMYSQL=2;
  CPM=1;
  CPP=2;
  CLIFO=3;
  TMA_CIERRE=0;
  TMA_FACTURA=1;
  TMA_GUIA=4;
  TMA_REBAJE=10;
  TMA_PRODUCCION=21;
  TRANSFERENCIA=2;
  TMA_CONSUMO_DIRECTO=3;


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

//PROCEDIMIENTO PARA LIBERAR MEMORIA....
procedure LiberarMemoria;
begin
  if Win32Platform = VER_PLATFORM_WIN32_NT then
    SetProcessWorkingSetSize(GetCurrentProcess, $FFFFFFFF, $FFFFFFFF);
end;
//--------------------------------------


Procedure SetParametros;
var s:string;
begin
  //----------- PARAMETRO: USAR_ULTPRECIO -----------------
  s:='SELECT valor FROM parametro WHERE codigo=1';
  PQuery(modulobd.qVacia,s,'o','SetParametros');
  If not modulobd.qVacia.Eof then
    If modulobd.qVacia.FieldByName('valor').asinteger=1 then
      USAR_ULTPRECIO:=true
    else
      USAR_ULTPRECIO:=false;

//----------- PARAMETRO: USAR_INVENTARIO PARCIAL  -----------------
  s:='Select valor FROM parametro WHERE codigo=12';
  PQuery(modulobd.qVacia,s,'o','SetParametros');
  If not modulobd.qVacia.Eof then
    If modulobd.qVacia.FieldByName('valor').asinteger=1 then
      USAR_INVPARCIAL:=true
    else
      USAR_INVPARCIAL:=false;

//----------- PARAMETRO: ARQUEO_CAJA
   s:='Select valor FROM parametro WHERE codigo=30';
  PQuery(modulobd.qVacia,s,'o','SetParametros');
  If not modulobd.qVacia.Eof then
    If modulobd.qVacia.FieldByName('valor').asinteger=1 then
      ARQUEO_CAJA:=true
    else
      ARQUEO_CAJA:=false;


//----------- PARAMETRO: MULTIPLES_CAJAS
  s:='Select valor FROM parametro WHERE codigo=57';
  PQuery(modulobd.qVacia,s,'o','SetParametros');
  If not modulobd.qVacia.Eof then
    If modulobd.qVacia.FieldByName('valor').asinteger=1 then
      MULTIPLES_CAJAS:=true
    else
      MULTIPLES_CAJAS:=false;


//----------- PARAMETRO: MESES_DETMOVART
   s:='Select valor FROM parametro WHERE codigo=39';
  PQuery(modulobd.qVacia,s,'o','SetParametros');
  If not modulobd.qVacia.Eof then
    MESES_DETMOVART:=modulobd.qVacia.FieldByName('valor').asinteger
  else
    MESES_DETMOVART:=5;


  //----------- PARAMETRO: USA BALANZA
  s:='SELECT valor FROM parametro WHERE codigo=38';
  PQuery(modulobd.qVacia,s,'o','SetParametros');
  If not modulobd.qVacia.Eof then
    If modulobd.qVacia.FieldByName('valor').asinteger=1 then
      USA_BALANZA:=true
    else
      USA_BALANZA:=false;


  //----------- PARAMETRO: USA_BODEGA_COMPRA
  s:='SELECT valor FROM parametro WHERE codigo=44';
  PQuery(modulobd.qVacia,s,'o','SetParametros');
  If not modulobd.qVacia.Eof then
    If modulobd.qVacia.FieldByName('valor').asinteger=1 then
      USA_BODEGA_COMPRA:=true
    else
      USA_BODEGA_COMPRA:=false;


 //-----------PARAMETROS DECIMALES
 s:='select valor from parametro where codigo = 46';
 PQuery(modulobd.qVacia,s,'o','SetParametros');
 CANTIDAD_DECIMALES:=2; //Modulobd.qVacia.fieldbyname('valor').asinteger;

 s:='select valor from parametro where codigo = 47';
 PQuery(modulobd.qVacia,s,'o','SetParametros');
 COSTO_DECIMALES:=2; //Modulobd.qVacia.fieldbyname('valor').asinteger;

 s:='select valor from parametro where codigo = 48';
 PQuery(modulobd.qVacia,s,'o','SetParametros');
 PORCENTAJE_DECIMALES:=2; //Modulobd.qVacia.fieldbyname('valor').asinteger;
 //-------------------------------

 //Parametro Modifica PrecioUnit en Facturas
  s:='SELECT valor FROM parametro WHERE codigo=52';
  PQuery(modulobd.qVacia,s,'o','SetParametros');
  If not modulobd.qVacia.Eof then
    If modulobd.qVacia.FieldByName('valor').asinteger=1 then
      CAMBIA_PRECIO:=false
    else
      CAMBIA_PRECIO:=true;
 //-----------------------------------------

 //Parametro Cierre Simple de Cierre Diario/Turno
  s:='SELECT valor FROM parametro WHERE codigo=58';
  PQuery(modulobd.qVacia,s,'o','SetParametros');
  If not modulobd.qVacia.Eof then
    If modulobd.qVacia.FieldByName('valor').asinteger=1 then
      CIERRE_SIMPLE:=True
    else
      CIERRE_SIMPLE:=False;
 //-----------------------------------------

 //Parametro mantiene el PRECIO como CPP, cuando el stock es negativo
  MANTIENE_PRECIO_CPP:=False;
  s:='SELECT valor FROM parametro WHERE codigo=59';
  PQuery(modulobd.qVacia,s,'o','SetParametros');
  If not modulobd.qVacia.Eof then
    If modulobd.qVacia.FieldByName('valor').asinteger=1 then
         MANTIENE_PRECIO_CPP:=True
    else
         MANTIENE_PRECIO_CPP:=False;
 //-----------------------------------------

 //Parametro mantiene el ULTPRECIO para imprimir las GUIAS ke se generen en las TRANSFERENCIAS
  ULTPRECIOGUIATRANSFERENCIA:=False;
  s:='SELECT valor FROM parametro WHERE codigo=61';
  PQuery(modulobd.qVacia,s,'o','SetParametros');
  If not modulobd.qVacia.Eof then
    If modulobd.qVacia.FieldByName('valor').asinteger=1 then
         ULTPRECIOGUIATRANSFERENCIA:=True
    else
         ULTPRECIOGUIATRANSFERENCIA:=False;
 //-----------------------------------------

 //Parametro USA WEBSERVICE
  USA_WEBSERVICE:=False;
  s:='SELECT valor FROM parametro WHERE codigo=62';
  PQuery(modulobd.qVacia,s,'o','SetParametros');
  If not modulobd.qVacia.Eof then
    If modulobd.qVacia.FieldByName('valor').asinteger=1 then
         USA_WEBSERVICE:=True
    else
         USA_WEBSERVICE:=False;
 //-----------------------------------------


 //Parametro USA_SINCRONIZADOR
  USA_SINCRONIZADOR:=False;
  s:='SELECT valor FROM parametro WHERE codigo=66';
  PQuery(modulobd.qVacia,s,'o','SetParametros');
  If not modulobd.qVacia.Eof then
    If modulobd.qVacia.FieldByName('valor').asinteger=1 then
         USA_SINCRONIZADOR:=True
    else
         USA_SINCRONIZADOR:=False;
 //-----------------------------------------

 //Parametro USA_BODEGA_EXTERNA
  USA_BODEGA_EXTERNA:=False;
  s:='SELECT valor FROM parametro WHERE codigo=75';
  PQuery(modulobd.qVacia,s,'o','SetParametros');
  If not modulobd.qVacia.Eof then
    If modulobd.qVacia.FieldByName('valor').asinteger=1 then
         USA_BODEGA_EXTERNA:=True
    else
         USA_BODEGA_EXTERNA:=False;
 //-----------------------------------------


end;


procedure SetFormats;
var s,vfecha:string;
  t1,t2:TTimestamp;

begin
  TABLA_CONSTANTE1_ACTUALIZADA:=false;
  TABLA_CONSTANTE2_ACTUALIZADA:=false;
  TABLA_CONSTANTE3_ACTUALIZADA:=false;

  THOUSANDSEPARATOR:=',';
  DecimalSeparator:='.';
  CurrencyDecimals:=0;
  ModuloBD.qVacia3.sql.clear;
  ModuloBD.qVacia3.sql.add('select BD,costeo,nservidor from conf_sistema');
  ModuloBD.qVacia3.open;
  if (ModuloBD.qVacia3.fieldbyname('costeo').asInteger=CPP) then
        TIPOCOSTEO:=CPP
  ELSE   if (ModuloBD.qVacia3.fieldbyname('costeo').asInteger=CPM) then
        TIPOCOSTEO:=CPM
  else
        TIPOCOSTEO:=CLIFO;

  if (ModuloBD.qVacia3.fieldbyname('BD').asInteger=BDMYSQL) then begin
     MotorBD:=BDMYSQL;
     VSDFBD:='YYYY-MM-DD';
     VSDFRPT:='DD/MM/YYYY';
     DateSeparator:='-';
     ShortDateFormat:=VSDFBD;
  end else
  begin
     MotorBD:=BDPARADOX;
     VSDFBD:='MM/DD/YYYY';
     VSDFRPT:='DD/MM/YYYY';
     DateSeparator:='/';
     ShortDateFormat:=VSDFBD;

  end;
  if (ModuloBD.qVacia3.fieldbyname('nservidor').asString<>'') then
       NSERVIDOR:=ModuloBD.qVacia3.fieldbyname('nservidor').asString
  else NSERVIDOR:='SERVER';

  //CONTROL DE IVA
  {if (motorBD=BDPARADOX) then
    vfecha:='01/10/2003'
  else vfecha:='2003-10-01';
  t1:=DateTimeToTimeStamp(date);
  t2:=DateTimeToTimeStamp(StrToDate(vfecha));
  gIVA:=18;
  if t1.date >= t2.date then begin
    gIVA:=19;
    s:='update conf_sistema set IVA=19';
    PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    s:='update articulo set impuesto1=19 where impuesto1=18';
    PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
  end;}
    s:='Select iva from conf_sistema ';
    PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');
    gIVA:=ModuloBD.QAdd.fieldbyname('iva').asFloat;
    if gIVA=0 then gIVA:=19;



  //CHEQUEO DE INVARIANTES  DE PROGRAMA
  s:='select * from periodo';
  PQuery(ModuloBD.qvacia,s,'o','Seleccionando periodo');
  if (ModuloBD.qvacia.eof) then begin
    s:='insert into periodo (id_periodo,finicio) values (1,'
    +'"'+fechabd(date)+'")';
    PQuery(ModuloBD.qvacia,s,'e','Seleccionando periodo');

  end;
  CurrencyDecimals:=0;
  CurrencyString:='';

end;

Procedure ShowReport(Rpt:TQuickRep);
begin
 ShortDateformat:=VSDFRPT;
 rpt.preview;
 ShortDateFormat:=VSDFBD;
end;
Procedure ShowCReport(Rpt:TQRCompositeReport);
begin
 ShortDateformat:=VSDFRPT;
 rpt.preview;
 ShortDateFormat:=VSDFBD;
end;



Function FnActualizaStockDespuesDeRecalculo(id_articulo:integer; SReal:real):real;
Var
  s,id_bodega:string;
  Stock_Final:real;
begin
   s:='select id_bodega from bodega where merma=1';
   PQuery(ModuloBD.qVacia3,s,'o','Buscando bodega de MERMAS');
   id_bodega:=ModuloBD.qVacia3.fieldbyname('id_bodega').AsString;
   if id_bodega <> '' then
      s:='select sum(cantidad) as total from stock_bodega '
         +' where id_bodega <> '+id_bodega
         +' and id_articulo = '+IntToStr(id_articulo)
   else
      s:='select sum(cantidad) as total from stock_bodega '
         +' where id_articulo = '+IntToStr(id_articulo);

   PQuery(ModuloBD.qVacia3,s,'o','Buscando stock bodega');
   Stock_Final:=ModuloBD.qVacia3.FieldByName('total').AsFloat - SReal;

   Result:=Stock_Final;


end;


//**********************************************************************************************
//**********************************************************************************************
//***************  FUNCIONES DISEÑADAS PARA NUEVO FORMATO DE OBTENBER EL CPP *******************
//***************  SEPTIEMBRE 2009 *************************************************************
//**********************************************************************************************
//By ALEX NAHUELÑIR AEDO
//DESARROLLO ISC - METHODO

//***********************************************************************
//Funcion StockOculto: Entrega el stock Recalculado.
//Funcion diseñada para el proceso de Reformulación del CPP
Function StockOculto(id_articulo:integer):real;
var
    s,stock_oculto1,stock_oculto2:string;
begin
      s:='select stock_total_oculto, stock_total_oculto2 from detmovart '
          +'where id_articulo = '+IntToStr(id_articulo)
          +' and (stock_total_oculto is not null or stock_total_oculto2 is not null) '
          +' order by id_detmovart desc limit 1';
      PQuery(ModuloBD.qVacia3,s,'o','Buscando SotckOculto');
      stock_oculto1:=ModuloBD.qVacia3.FieldByName('stock_total_oculto').AsString;
      stock_oculto2:=ModuloBD.qVacia3.FieldByName('stock_total_oculto2').AsString;

      if stock_oculto2 = '' then
         Result:=StrToFloat(stock_oculto1)
      else
         Result:=StrToFloat(stock_oculto2);
end;

//***********************************************************************
//Funcion CalculaCPP: Entrega el CPP para el primer Ingreso
//Funcion diseñada para el proceso de Reformulación del CPP
Function CalculaCPP(id_articulo:integer; cant,punit:real):real;
Var
   s:string;
   TotalSaldoAnt,CostoAnterior,Im2,cpp:real;
begin

    TotalSaldoAnt:=FnSaldoArt(id_articulo);
    CostoAnterior:=FnCostoActualArt(id_articulo);
    s:='select impuesto2 from articulo where id_articulo= '+intToStr(id_articulo);
    PQuery(ModuloBD.qVacia3,s,'o','Buscando Imp2');
    Imp2:=(ModuloBD.qVacia3.FieldByName('impuesto2').AsFloat / 100) + 1;
    punit:=punit * Imp2;
    if MANTIENE_PRECIO_CPP then
        if TotalSaldoAnt <= 0 then
            CPP:=punit
        else
            CPP:=((TotalSaldoAnt * CostoAnterior) + (cant * punit)) / (TotalSaldoAnt + Cant)
    else
        if (TotalSaldoAnt + Cant) = 0 then
            CPP:=punit
        else
            CPP:=((TotalSaldoAnt * CostoAnterior) + (cant * punit)) / (TotalSaldoAnt + Cant);

    CalculaCPP:=CPP;

end;


//***************************************************************************
//Funcion CostoAnteriorArtElaborado: Entrega el costo anterior del Articulo Elaborado
//Funcion diseñada para el proceso de Reformulación del CPP
Function CostoAnteriorArtElaborado(id_mov,id_receta,id_articulo:integer):real;
var
    s,UltimoIdMov,IdReceta,IdSubReceta:string;
    i,j,ArtIngrediente:integer;
    HuboCambios:boolean;
    CostoAnterior,CantReceta,RecetaXInv,CantFinal:real;
    Porciones:real;
begin

    UltimoIdMov:=IntToStr(id_mov);
    IdReceta:=IntToStr(id_receta);

    //Consulto por los ingredientes del Elaborado para ese Mov
    s:='select id_articulo,costounit,cpp_recalculado,cpp_recalculado2 from '
        +'detmovart where id_mov='+UltimoIdMov+' and mov=-1';
    PQuery(ModuloBD.qVacia3,s,'o','Buscando ingredientes del Art.Elaborados');
    i:=0;
    HuboCambios:=False;
    While Not ModuloBD.qVacia3.Eof do begin
        if ModuloBD.qVacia3.FieldByName('cpp_recalculado2').AsString <> '' then begin
              ACTUALIZA_ELABORADOS[i].id_articulo:=ModuloBD.qVacia3.FieldByName('id_articulo').AsInteger;
              ACTUALIZA_ELABORADOS[i].cpp_actual:=ModuloBD.qVacia3.FieldByName('cpp_recalculado2').AsFloat;
              HuboCambios:=true;
        end
        else if ModuloBD.qVacia3.FieldByName('cpp_recalculado').AsString <> '' then begin
              ACTUALIZA_ELABORADOS[i].id_articulo:=ModuloBD.qVacia3.FieldByName('id_articulo').AsInteger;
              ACTUALIZA_ELABORADOS[i].cpp_actual:=ModuloBD.qVacia3.FieldByName('cpp_recalculado').AsFloat;
              HuboCambios:=true;
        end
        else begin
              ACTUALIZA_ELABORADOS[i].id_articulo:=ModuloBD.qVacia3.FieldByName('id_articulo').AsInteger;
              ACTUALIZA_ELABORADOS[i].cpp_actual:=ModuloBD.qVacia3.FieldByName('costounit').AsFloat;
        end;

        i:=i+1;
        ModuloBD.qVacia3.Next;
    end;

    if HuboCambios then begin
       s:='select r.id_articulo,r.cantidad,c.recetaxinv '
          +' from receta_ingrediente r, conversion_unid c where r.id_receta='+IdReceta
          +' and r.id_articulo=c.id_articulo';
       PQuery(ModuloBD.qVacia3,s,'o','Buscando receta del elaborado');
       while Not ModuloBD.qVacia3.Eof do begin
           ArtIngrediente:=ModuloBD.qVacia3.FieldByName('id_articulo').AsInteger;
           CantReceta:=ModuloBD.qVacia3.FieldByName('cantidad').AsFloat;
           RecetaXInv:=ModuloBD.qVacia3.FieldByName('recetaxinv').AsFloat;
           for j:=0 to i do
             if ACTUALIZA_ELABORADOS[j].id_articulo = ArtIngrediente then begin
                 ACTUALIZA_ELABORADOS[j].cantidad:=CantReceta;
                 ACTUALIZA_ELABORADOS[j].recetaxinv:=RecetaXInv;
                 ACTUALIZA_ELABORADOS[j].porcionamiento:=1;
             end;

           i:=i+1;
           ModuloBD.qVacia3.Next;
       end;

       {AKI SE DEBE OBTENER LA CONVERSION PARA LOS ARTICULOS
        KE VENIAN EN UNA SUBRECETA
        Pendiente: 06/04/2010
        Autor: Alex}
        s:='select cantidad, id_subreceta from receta_ingrediente where id_receta = '+IdReceta
           +' and id_subreceta is not null';
       PQuery(ModuloBD.qVacia3,s,'o','Buscando subreceta del elaborado');
       while Not ModuloBD.qVacia3.Eof do begin
            CantReceta:=ModuloBD.qVacia3.FieldByName('cantidad').AsFloat;
            IdSubReceta:=ModuloBD.qVacia3.FieldByName('id_subreceta').AsString;

            s:='select sr.porciones, sri.id_articulo, sri.cantidad, c.recetaxinv '
               +' from subreceta sr, subreceta_ingrediente sri, conversion_unid c '
               +' where sr.id_subreceta='+IdSubReceta
               +' and sr.id_subreceta=sri.id_subreceta and sri.id_articulo=c.id_articulo';
            PQuery(ModuloBD.qVacia2,s,'o','Buscando ingredientes subreceta y conversiones del elaborado');
            While Not ModuloBD.qVacia2.Eof do begin
                CantFinal:=CantReceta * ModuloBD.qVacia2.FieldByName('cantidad').AsFloat;
                ArtIngrediente:=ModuloBD.qVacia2.FieldByName('id_articulo').AsInteger;
                RecetaXInv:=ModuloBD.qVacia2.FieldByName('recetaxinv').AsFloat;
                Porciones:=ModuloBD.qVacia2.FieldByName('porciones').AsFloat;
                for j:=0 to i do
                     if (ACTUALIZA_ELABORADOS[j].id_articulo = ArtIngrediente) and (ACTUALIZA_ELABORADOS[j].cantidad = 0) then begin
                           ACTUALIZA_ELABORADOS[j].cantidad:=CantFinal;
                           ACTUALIZA_ELABORADOS[j].recetaxinv:=RecetaXInv;
                           ACTUALIZA_ELABORADOS[j].porcionamiento:=Porciones;
                     end;

                i:=i+1;
                ModuloBD.qVacia2.Next;
            end;


            ModuloBD.qVacia3.Next;
       end;


       //obtengo el CPP--->Corregido!!
       CostoAnterior:=0;
       for j:=0 to i do
          if ACTUALIZA_ELABORADOS[j].recetaxinv = 0 then
             CostoAnterior:= CostoAnterior //+ CostoAnterior
          else
             CostoAnterior:=(((ACTUALIZA_ELABORADOS[j].cantidad / ACTUALIZA_ELABORADOS[j].recetaxinv) * ACTUALIZA_ELABORADOS[j].cpp_actual) / ACTUALIZA_ELABORADOS[j].porcionamiento)  + CostoAnterior;
    end
    else
        CostoAnterior:=FnCostoActualArt(id_articulo);

    Result:=CostoAnterior;
end;


//***************************************************************************
//Funcion CalculaCPPElaborado: Entrega el CPP para el ingreso de Articulos Elaborados
//Funcion diseñada para el proceso de Reformulación del CPP
Function CalculaCPPElaborado(id_articulo:integer; cant,punit:real):real;
Var
   s:string;
   TotalSaldoAnt,CostoAnterior,Im2,CPP,CantReceta:real;
   i,j,ArtIngrediente,UltimoIdMov,IdReceta:integer;
   HuboCambios:boolean;
begin
    //Obtengo el Ultimo IdMov del articulo elaborado
    s:='select id_mov from detmovart where id_articulo='+IntToStr(id_articulo)
        +' and id_tipo=21 order by id_mov desc limit 1';
    PQuery(ModuloBD.qVacia3,s,'o','Buscando ultimo IdMov del elaborado');
    UltimoIdMov:=ModuloBD.qVacia3.FieldByName('id_mov').AsInteger;

    //Busco IdReceta del Elaborado
    s:='select id_receta from articulo where id_articulo='+IntToStr(id_articulo);
    PQuery(ModuloBD.qVacia3,s,'o','Buscando ultimo IdMov del elaborado');
    IdReceta:=ModuloBD.qVacia3.FieldByName('id_receta').AsInteger;

    CostoAnterior:=CostoAnteriorArtElaborado(UltimoIdMov,IdReceta,id_articulo);

    TotalSaldoAnt:=FnSaldoArt(id_articulo);
    s:='select impuesto2 from articulo where id_articulo= '+intToStr(id_articulo);
    PQuery(ModuloBD.qVacia3,s,'o','Buscando Imp2');
    Imp2:=(ModuloBD.qVacia3.FieldByName('impuesto2').AsFloat / 100) + 1;
    punit:=punit * Imp2;
    if (TotalSaldoAnt + Cant) = 0 then
        CPP:=punit
    else
        CPP:=((TotalSaldoAnt * CostoAnterior) + (cant * punit)) / (TotalSaldoAnt + Cant);

    CalculaCPPElaborado:=CPP;

end;
//***************************************************************************


//***************************************************************************
//Funcion VerificaNotaAjuste: Revisa si existen notas de ajuste despues de la edicion
//Funcion diseñada para el proceso de Reformulación del CPP
Function VerificaNotaAjuste(id_articulo:integer; id_mov:integer):boolean;
var
   s:string;
begin
     s:='select DM.id_mov from detmovart DM, movart M  '
        +'where DM.id_mov>'+IntToStr(id_mov)+' and DM.id_articulo='+IntToStr(id_articulo)
        +' and DM.id_mov=M.id_mov and M.tipo=8 order by DM.id_detmovart';
     PQuery(ModuloBD.qVacia3,s,'o','Buscando N.AJUSTE');
     if not ModuloBD.qVacia3.Eof then
         Result:=True
     else
         Result:=False;

end;


//***********************************************************************
//Funcion RecalculaElaboradosCPP: Entrega el CPP recalculado,
//para los articulos elaborados, dentro de un rango de movimientos
//Funcion diseñada para el proceso de Reformulación del CPP
Function RecalculaElaboradosCPP(id_articulo:integer; id_mov:integer):real;
Var
   s,Id_DetMovArt,Id_MovLinea:string;
   TipoMov,Mov,IdReceta:integer;
   ExisteRecalculoAnterior:boolean;
   Id_FacturaNC,Id_Fact,EsMerma:string;
begin
   if VerificaNotaAjuste(id_articulo,id_mov) then begin
           s:='select costounit from detmovart where id_mov > '+IntToStr(id_mov)
              +' and id_articulo='+IntToStr(id_articulo)
              +' order by id_detmovart desc limit 1';
           PQuery(ModuloBD.qVacia3,s,'o','CPP ajustado por N.AJUSTE');
           CPPRecalculado:=ModuloBD.qVacia3.FieldByName('costounit').AsFloat;

           s:='update detmovart set cpp_recalculado='+Format('%12.2f',[CPPRecalculado])
              +' where id_mov > '+IntToStr(id_mov)
              +' and id_articulo='+IntToStr(id_articulo);
           PQuery(ModuloBD.qVacia3,s,'e','Actualizando CPP Recalculado');
   end
   else begin
           s:='select DM.cant,DM.enstock,M.tipo,DM.mov,DM.cpp_recalculado,'
               +' DM.cpp_recalculado2,DM.stock_total_oculto,DM.stock_total_oculto2 from '
               +' detmovart DM, movart M '
               +' where DM.id_mov='+IntToStr(id_mov) 
               +' and DM.id_articulo='+IntToStr(id_articulo)
               +' and DM.id_mov=M.id_mov';
           PQuery(ModuloBD.qVacia2,s,'o','Buscando Cpp anterior');
           CantComprada:=ModuloBD.qVacia2.FieldByName('cant').AsFloat;
           TipoMov:=ModuloBD.qVacia2.FieldByName('tipo').AsInteger;
           Mov:=ModuloBD.qVacia2.FieldByName('mov').AsInteger;

           //Busco IdReceta del Elaborado
           s:='select id_receta from articulo where id_articulo='+IntToStr(id_articulo);
           PQuery(ModuloBD.qVacia3,s,'o','Buscando ultimo IdMov del elaborado');
           IdReceta:=ModuloBD.qVacia3.FieldByName('id_receta').AsInteger;
           //--

           StockAntes:=ModuloBD.qVacia2.FieldByName('enstock').AsFloat - CantComprada;
           UltimoCPP:=CostoAnteriorArtElaborado(id_mov,IdReceta,id_articulo);

           if ModuloBD.qVacia2.FieldByName('cpp_recalculado').AsString = '' then begin
                 s:='update detmovart set cpp_recalculado = '+Format('%12.2f',[UltimoCPP])+','
                     +'stock_total_oculto = '+Format('%12.2f',[StockAntes])+','
                     +'borigen=concat("[E]-",borigen)'
                     +' where id_mov = '+IntToStr(id_mov)+' and id_articulo = '+IntToStr(id_articulo);
                 PQuery(ModuloBD.qVacia2,s,'e','Actualizando CPP y STOCK ocultos');
           end
           else begin
                 if ModuloBD.qVacia2.FieldByName('cpp_recalculado2').AsString = '' then begin
                       StockAntes:=ModuloBD.qVacia2.FieldByName('stock_total_oculto').AsFloat - CantComprada;

                       s:='update detmovart set cpp_recalculado2 = '+Format('%12.2f',[UltimoCPP])+','
                          +'stock_total_oculto2 = '+Format('%12.2f',[StockAntes])+','
                          +'borigen=concat("[E]-",borigen)'
                          +' where id_mov = '+IntToStr(id_mov)+' and id_articulo = '+IntToStr(id_articulo);
                       PQuery(ModuloBD.qVacia2,s,'e','Actualizando CPP y STOCK ocultos');

                       s:='update detmovart set cpp_recalculado = '+Format('%12.2f',[UltimoCPP])+','
                           +'stock_total_oculto = '+Format('%12.2f',[StockAntes])
                           +' where id_mov = '+IntToStr(id_mov)+' and id_articulo = '+IntToStr(id_articulo);
                       PQuery(ModuloBD.qVacia2,s,'e','Actualizando CPP y STOCK ocultos');

                 end
                 else begin
                       UltimoCPP:=ModuloBD.qVacia2.FieldByName('cpp_recalculado2').AsFloat;
                       StockAntes:=ModuloBD.qVacia2.FieldByName('stock_total_oculto2').AsFloat;
                 end;
           end;

           s:='select DM.id_detmovart,DM.id_mov,DM.preciounit,DM.cant,DM.enstock,'
               +' DM.mov,DM.costounit,M.tipo,A.impuesto2,DM.cpp_recalculado,'
               +' DM.cpp_recalculado2, DM.stock_total_oculto,DM.stock_total_oculto2'
               +' from detmovart DM, movart M, articulo A '
               +' where DM.id_mov>'+IntToStr(id_mov)
               +' and DM.id_articulo='+IntToStr(id_articulo)
               +' and DM.id_mov=M.id_mov and DM.id_articulo=A.id_articulo '
               +' and DM.borigen not like "[E]%" order by DM.id_detmovart';
           PQuery(ModuloBD.qVacia2,s,'o','Buscando Cpp anterior');

           StockRecalculado:=StockAntes;
           CPPRecalculado:=UltimoCPP;
           while not ModuloBD.qVacia2.Eof do begin
               Id_DetMovArt:=ModuloBD.qVacia2.FieldByName('id_detmovart').AsString;
               TipoMov:=ModuloBD.qVacia2.FieldByName('tipo').AsInteger;
               PrecioUnitario:=ModuloBD.qVacia2.FieldByName('preciounit').AsFloat;
               Cantidad:=ModuloBD.qVacia2.FieldByName('cant').AsFloat;
               TotalStock:=ModuloBD.qVacia2.FieldByName('enstock').AsFloat;
               Mov:=ModuloBD.qVacia2.FieldByName('mov').AsInteger;
               CppSinRecalculo:=ModuloBD.qVacia2.FieldByName('costounit').AsFloat;
               Imp2:=(ModuloBD.qVacia2.FieldByName('impuesto2').AsFloat / 100) + 1;
               Id_MovLinea:=ModuloBD.qVacia2.FieldByName('id_mov').AsString;

               case TipoMov of
                   1: //Ingreso Factura
                      begin
                          UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                          Try
                              UltimoCPP:=UltimoCPP / (StockRecalculado + Cantidad);
                          except
                              UltimoCPP:=UltimoCPP;
                          end;
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado + Cantidad;
                      end;
                   2: //Transferencia
                      begin
                          CPPRecalculado:=UltimoCPP;
                          s:='select D.id_boddestino, B.merma from detmovart D left join bodega B on D.id_boddestino = B.id_bodega  where D.id_detmovart = '+Id_DetMovArt;
                          PQuery(ModuloBD.qVacia,s,'o','Buscando bodega de Merma en Recalculo');
                          EsMerma:=ModuloBD.qVacia.FieldByName('merma').AsString;
                          if (ESmerma <> '') and (EsMerma = '1')  then
                              StockRecalculado:=StockRecalculado - Cantidad;
                      end;
                   4: //Ingreso Guia
                      begin
                          UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                          Try
                              UltimoCPP:=UltimoCPP / (StockRecalculado + Cantidad);
                          Except
                              UltimoCPP:=UltimoCPP;
                          end;
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado + Cantidad;
                      end;
                   5: //Ingreso Nota Credito X Cantidad
                      begin
                          CPPRecalculado:=UltimoCPP;
                          s:='select id_factura from nota_credito where id_mov='+Id_MovLinea;
                          PQuery(ModuloBD.qVacia,s,'o','Buscando IDFACTURA desde NC');
                          Id_FacturaNC:=ModuloBD.qVacia.FieldByName('id_factura').AsString;

                          s:='select id_factura from factura where id_mov = '+IntToStr(id_mov);
                          PQuery(ModuloBD.qVacia,s,'o','Buscando FACTURA para la NC');
                          Id_Fact:=ModuloBD.qVacia.FieldByName('id_factura').AsString;
                          IF Id_FacturaNC <> Id_Fact then begin
                               //Recalcular CPP y el stock
                               UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                               Try
                                     UltimoCPP:=UltimoCPP / (StockRecalculado + Cantidad);
                               Except
                                   UltimoCPP:=UltimoCPP;
                               end;
                               CPPRecalculado:=UltimoCPP;
                               StockRecalculado:=StockRecalculado + Cantidad;
                          end;
                      end;
                   6: //Ingreso Nota Credito X Precio
                      begin
                          CPPRecalculado:=UltimoCPP;
                          s:='select id_factura from nota_credito where id_mov='+Id_MovLinea;
                          PQuery(ModuloBD.qVacia,s,'o','Buscando IDFACTURA desde NC');
                          Id_FacturaNC:=ModuloBD.qVacia.FieldByName('id_factura').AsString;

                          s:='select id_factura from factura where id_mov = '+IntToStr(id_mov);
                          PQuery(ModuloBD.qVacia,s,'o','Buscando FACTURA para la NC');
                          Id_Fact:=ModuloBD.qVacia.FieldByName('id_factura').AsString;
                          IF Id_FacturaNC <> Id_Fact then begin
                               //Recalcular CPP, ya que el stock no se ve alterado
                               UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                               Try
                                   UltimoCPP:=UltimoCPP / StockRecalculado;
                               Except
                                   UltimoCPP:=UltimoCPP;
                               end;
                               CPPRecalculado:=UltimoCPP;
                          end;
                      end;
                   7: //Ingreso Nota Debito X Precio
                      begin
                          CPPRecalculado:=UltimoCPP;
                          s:='select id_factura from nota_credito where id_mov='+Id_MovLinea;
                          PQuery(ModuloBD.qVacia,s,'o','Buscando IDFACTURA desde ND');
                          Id_FacturaNC:=ModuloBD.qVacia.FieldByName('id_factura').AsString;

                          s:='select id_factura from factura where id_mov = '+IntToStr(id_mov);
                          PQuery(ModuloBD.qVacia,s,'o','Buscando FACTURA para la ND');
                          Id_Fact:=ModuloBD.qVacia.FieldByName('id_factura').AsString;
                          IF Id_FacturaNC <> Id_Fact then begin
                               //Cuando es ND X Precio sólo recalcular el CPP
                               UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                               Try
                                   UltimoCPP:=UltimoCPP / StockRecalculado;
                               except
                                   UltimoCPP:=UltimoCPP;
                               end;
                               CPPRecalculado:=UltimoCPP;
                          end;
                      end;
                   8: //Ingreso Nota Ajuste Bodega
                      begin
                          CPPRecalculado:=CppSinRecalculo;
                      end;
                   9: //Edición Factura
                      begin
                          UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                          try
                              UltimoCPP:=UltimoCPP / (StockRecalculado + Cantidad);
                          except
                              UltimoCPP:=UltimoCPP;
                          end;
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado + Cantidad;
                      end;
                   10: //Rebaje X Receta
                      begin
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado - Cantidad;
                      end;
                   11: //Ingreso Nota Debito X Cantidad
                      begin
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado + Cantidad;
                      end;
                   21: //Ingreso Producción
                      begin
                          //Tipo Mov = -1 //Rebaja del elaborado, puede ser ingrediente de otro elaborado
                          if Mov = -1 then begin
                              CPPRecalculado:=UltimoCPP;
                              StockRecalculado:=StockRecalculado - Cantidad;
                          end
                          else if Mov = 1 then begin //se comporta igual ke una factura
                              UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                              try
                                  UltimoCPP:=UltimoCPP / (StockRecalculado + Cantidad);
                              except
                                  UltimoCPP:=UltimoCPP;
                              end;
                              CPPRecalculado:=UltimoCPP;
                              StockRecalculado:=StockRecalculado + Cantidad;
                          end;
                      end;
                   23: //Edición Nota Credito X Cantidad
                      begin
                          CPPRecalculado:=UltimoCPP;
                          s:='select id_factura from nota_credito where id_mov='+Id_MovLinea;
                          PQuery(ModuloBD.qVacia,s,'o','Buscando IDFACTURA desde NC');
                          Id_FacturaNC:=ModuloBD.qVacia.FieldByName('id_factura').AsString;

                          s:='select id_factura from factura where id_mov = '+IntToStr(id_mov);
                          PQuery(ModuloBD.qVacia,s,'o','Buscando FACTURA para la NC');
                          Id_Fact:=ModuloBD.qVacia.FieldByName('id_factura').AsString;
                          IF Id_FacturaNC <> Id_Fact then begin
                               //Recalcular CPP y el stock
                               UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                               try
                                   UltimoCPP:=UltimoCPP / (StockRecalculado + Cantidad);
                               except
                                   UltimoCPP:=UltimoCPP;
                               end;
                               CPPRecalculado:=UltimoCPP;
                               StockRecalculado:=StockRecalculado + Cantidad;
                          end;
                      end;
                   32: //Edición Nota Debito X Cantidad
                      begin
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado + Cantidad;
                      end;
                   33: //Elimina Nota Credito/Debito
                      begin
                      end;
                   34: //Elimina Factura
                      begin
                      end;
                   39: //Elimina Guia
                      begin
                      end;
                   40: //Ajuste de Mermas (Devoluciones)
                      begin
                          CPPRecalculado:=UltimoCPP;
                      end;
                   41: //Edición Guia
                      begin
                          UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                          try
                              UltimoCPP:=UltimoCPP / (StockRecalculado + Cantidad);
                          except
                              UltimoCPP:=UltimoCPP;
                          end;
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado + Cantidad;                      
                      end;
                   42: //Consumos Directos
                      begin
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado - Cantidad;
                      end;
                   43: //Edición Consumos Directos
                      begin
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado - Cantidad;
                      end;
                   44: //Elimina Consumo Directo
                      begin
                      end;
                   45: //Edición Producción
                      begin
                          UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                          try
                              UltimoCPP:=UltimoCPP / (StockRecalculado + Cantidad);
                          except
                              UltimoCPP:=UltimoCPP;
                          end;
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado + Cantidad;
                      end;
                   46: //Edición Nota Credito X Precio
                      begin
                          CPPRecalculado:=UltimoCPP;
                          s:='select id_factura from nota_credito where id_mov='+Id_MovLinea;
                          PQuery(ModuloBD.qVacia,s,'o','Buscando IDFACTURA desde NC');
                          Id_FacturaNC:=ModuloBD.qVacia.FieldByName('id_factura').AsString;

                          s:='select id_factura from factura where id_mov = '+IntToStr(id_mov);
                          PQuery(ModuloBD.qVacia,s,'o','Buscando FACTURA para la NC');
                          Id_Fact:=ModuloBD.qVacia.FieldByName('id_factura').AsString;
                          IF Id_FacturaNC <> Id_Fact then begin
                               //Recalcular CPP, ya que el stock no se ve alterado
                               UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                               try
                                   UltimoCPP:=UltimoCPP / StockRecalculado;
                               except
                                   UltimoCPP:=UltimoCPP;
                               end;
                               CPPRecalculado:=UltimoCPP;
                          end;
                      end;
                   47: //Edición Nota Debito X Precio
                      begin
                          CPPRecalculado:=UltimoCPP;
                          s:='select id_factura from nota_credito where id_mov='+Id_MovLinea;
                          PQuery(ModuloBD.qVacia,s,'o','Buscando IDFACTURA desde ND');
                          Id_FacturaNC:=ModuloBD.qVacia.FieldByName('id_factura').AsString;

                          s:='select id_factura from factura where id_mov = '+IntToStr(id_mov);
                          PQuery(ModuloBD.qVacia,s,'o','Buscando FACTURA para la ND');
                          Id_Fact:=ModuloBD.qVacia.FieldByName('id_factura').AsString;
                          IF Id_FacturaNC <> Id_Fact then begin
                               //Cuando es ND X Precio sólo recalcular el CPP
                               UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                               try
                                   UltimoCPP:=UltimoCPP / StockRecalculado;
                               except
                                   UltimoCPP:=UltimoCPP;
                               end;
                               CPPRecalculado:=UltimoCPP;
                          end;
                      end;
                   48: //Ajuste por Rendimiento de Producciones
                      begin

                      end;
               end;


               if ModuloBD.qVacia2.FieldByName('cpp_recalculado').AsString = '' then begin
                     s:='update detmovart set cpp_recalculado='+Format('%12.2f',[UltimoCPP])+','
                        +'stock_total_oculto = '+Format('%12.2f',[StockRecalculado])
                        +' where id_detmovart='+Id_DetMovArt;
                     PQuery(ModuloBD.qVacia3,s,'e','Actualizando CPP Recalculado');
               end
               else begin
                     s:='update detmovart set cpp_recalculado2='+Format('%12.2f',[UltimoCPP])+','
                        +'stock_total_oculto2 = '+Format('%12.2f',[StockRecalculado])
                        +' where id_detmovart='+Id_DetMovArt;
                     PQuery(ModuloBD.qVacia3,s,'e','Actualizando CPP Recalculado');

                     s:='update detmovart set cpp_recalculado='+Format('%12.2f',[UltimoCPP])+','
                        +'stock_total_oculto = '+Format('%12.2f',[StockRecalculado])
                        +' where id_detmovart='+Id_DetMovArt;
                     PQuery(ModuloBD.qVacia3,s,'e','Actualizando CPP Recalculado');

               end;
               ModuloBD.qVacia2.Next;
           end;
   end;

   Result:=CPPRecalculado;   

end;

//***********************************************************************
//Funcion RecalculaCPP: Entrega el CPP recalculado, dentro de un rango de movimientos
//Funcion diseñada para el proceso de Reformulación del CPP
Function RecalculaCPP(id_articulo:integer; id_mov:integer):real;
Var
   s,Id_DetMovArt,Id_MovLinea:string;
   TipoMov,Mov:integer;
   ExisteRecalculoAnterior:boolean;
   Id_FacturaNC,Id_Fact,EsMerma:string;
begin
   if VerificaNotaAjuste(id_articulo,id_mov) then begin
           s:='select costounit from detmovart where id_mov > '+IntToStr(id_mov)
              +' and id_articulo='+IntToStr(id_articulo)
              +' order by id_detmovart desc limit 1';
           PQuery(ModuloBD.qVacia3,s,'o','CPP ajustado por N.AJUSTE');
           CPPRecalculado:=ModuloBD.qVacia3.FieldByName('costounit').AsFloat;

           s:='update detmovart set cpp_recalculado='+Format('%12.2f',[CPPRecalculado])
              +' where id_mov > '+IntToStr(id_mov)
              +' and id_articulo='+IntToStr(id_articulo);
           PQuery(ModuloBD.qVacia3,s,'e','Actualizando CPP Recalculado');
   end
   else begin
           s:='select DM.cant,DM.costounitant,DM.enstock,M.tipo,DM.mov,DM.cpp_recalculado,'
               +' DM.cpp_recalculado2,DM.stock_total_oculto,DM.stock_total_oculto2 from '
               +' detmovart DM, movart M '
               +' where DM.id_mov='+IntToStr(id_mov) //solo pa'probar en duro ID_MOV = 33419
               +' and DM.id_articulo='+IntToStr(id_articulo)
               +' and DM.id_mov=M.id_mov';
           PQuery(ModuloBD.qVacia2,s,'o','Buscando Cpp anterior');
           UltimoCPP:=ModuloBD.qVacia2.FieldByName('costounitant').AsFloat;
           CantComprada:=ModuloBD.qVacia2.FieldByName('cant').AsFloat;
           TipoMov:=ModuloBD.qVacia2.FieldByName('tipo').AsInteger;
           Mov:=ModuloBD.qVacia2.FieldByName('mov').AsInteger;
           if (Mov = -1) and ((TipoMov <> 2) and (TipoMov <> 6) and (TipoMov <> 7) and (TipoMov <> 11) and (TipoMov <> 5)) then
                StockAntes:=ModuloBD.qVacia2.FieldByName('enstock').AsFloat + CantComprada
           else
              if (TipoMov = 2) or (TipoMov = 6) or (TipoMov = 7) then
                   StockAntes:=ModuloBD.qVacia2.FieldByName('enstock').AsFloat
              else
                   StockAntes:=ModuloBD.qVacia2.FieldByName('enstock').AsFloat - CantComprada;

           if ModuloBD.qVacia2.FieldByName('cpp_recalculado').AsString = '' then begin
                 //ShowMessage('no hay movimientos de recalculo');
                 s:='update detmovart set cpp_recalculado = '+Format('%12.2f',[UltimoCPP])+','
                     +'stock_total_oculto = '+Format('%12.2f',[StockAntes])+','
                     +'borigen=concat("[E]-",borigen)'
                     +' where id_mov = '+IntToStr(id_mov)+' and id_articulo = '+IntToStr(id_articulo);
                 PQuery(ModuloBD.qVacia2,s,'e','Actualizando CPP y STOCK ocultos');
           end
           else begin
                 //ShowMessage('existen movimientos de recalculo');
                 if ModuloBD.qVacia2.FieldByName('cpp_recalculado2').AsString = '' then begin
                       if (Mov = -1) and ((TipoMov <> 2) and (TipoMov <> 6) and (TipoMov <> 7) and (TipoMov <> 11) and (TipoMov <> 5)) then
                            StockAntes:=ModuloBD.qVacia2.FieldByName('stock_total_oculto').AsFloat + CantComprada
                       else
                            if (TipoMov = 2) or (TipoMov = 6) or (TipoMov = 7) then
                                 StockAntes:=ModuloBD.qVacia2.FieldByName('stock_total_oculto').AsFloat
                            else
                                 StockAntes:=ModuloBD.qVacia2.FieldByName('stock_total_oculto').AsFloat - CantComprada;

                       s:='select cpp_recalculado from detmovart where id_mov<'+IntToStr(id_mov)
                          +' and id_articulo='+IntToStr(id_articulo)
                          +' order by id_mov desc limit 1';
                       PQuery(ModuloBD.qVacia2,s,'o','Buscando cpp_recalculado');
                       UltimoCPP:=ModuloBD.qVacia2.FieldByName('cpp_recalculado').AsFloat;

                       s:='update detmovart set cpp_recalculado2 = '+Format('%12.2f',[UltimoCPP])+','
                          +'stock_total_oculto2 = '+Format('%12.2f',[StockAntes])+','
                          +'borigen=concat("[E]-",borigen)'
                          +' where id_mov = '+IntToStr(id_mov)+' and id_articulo = '+IntToStr(id_articulo);
                       PQuery(ModuloBD.qVacia2,s,'e','Actualizando CPP y STOCK ocultos');

                       //Se debera también actualizar el CPP1 --> CPP2; STOCK1 --> STOCK2
                       s:='update detmovart set cpp_recalculado = '+Format('%12.2f',[UltimoCPP])+','
                           +'stock_total_oculto = '+Format('%12.2f',[StockAntes])
                           +' where id_mov = '+IntToStr(id_mov)+' and id_articulo = '+IntToStr(id_articulo);
                       PQuery(ModuloBD.qVacia2,s,'e','Actualizando CPP y STOCK ocultos');
                 end
                 else begin
                       UltimoCPP:=ModuloBD.qVacia2.FieldByName('cpp_recalculado2').AsFloat;
                       StockAntes:=ModuloBD.qVacia2.FieldByName('stock_total_oculto2').AsFloat;
                 end;
           end;

           s:='select DM.id_detmovart,DM.id_mov,DM.preciounit,DM.cant,DM.enstock,'
               +' DM.mov,DM.costounit,M.tipo,A.impuesto2,DM.cpp_recalculado,'
               +' DM.cpp_recalculado2, DM.stock_total_oculto,DM.stock_total_oculto2'
               +' from detmovart DM, movart M, articulo A '
               +' where DM.id_mov>'+IntToStr(id_mov)
               +' and DM.id_articulo='+IntToStr(id_articulo)
               +' and DM.id_mov=M.id_mov and DM.id_articulo=A.id_articulo '
               +' and DM.borigen not like "[E]%" order by DM.id_detmovart';
           PQuery(ModuloBD.qVacia2,s,'o','Buscando Cpp anterior');

           StockRecalculado:=StockAntes;
           CPPRecalculado:=UltimoCPP;
           while not ModuloBD.qVacia2.Eof do begin
               Id_DetMovArt:=ModuloBD.qVacia2.FieldByName('id_detmovart').AsString;
               TipoMov:=ModuloBD.qVacia2.FieldByName('tipo').AsInteger;
               PrecioUnitario:=ModuloBD.qVacia2.FieldByName('preciounit').AsFloat;
               Cantidad:=ModuloBD.qVacia2.FieldByName('cant').AsFloat;
               TotalStock:=ModuloBD.qVacia2.FieldByName('enstock').AsFloat;
               Mov:=ModuloBD.qVacia2.FieldByName('mov').AsInteger;
               CppSinRecalculo:=ModuloBD.qVacia2.FieldByName('costounit').AsFloat;
               Imp2:=(ModuloBD.qVacia2.FieldByName('impuesto2').AsFloat / 100) + 1;
               Id_MovLinea:=ModuloBD.qVacia2.FieldByName('id_mov').AsString;


               case TipoMov of
                   1: //Ingreso Factura
                      begin
                          UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                          Try
                              UltimoCPP:=UltimoCPP / (StockRecalculado + Cantidad);
                          except
                              UltimoCPP:=UltimoCPP;
                          end;
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado + Cantidad;
                      end;
                   2: //Transferencia
                      begin
                          CPPRecalculado:=UltimoCPP;
                          s:='select D.id_boddestino, B.merma from detmovart D left join bodega B on D.id_boddestino = B.id_bodega  where D.id_detmovart = '+Id_DetMovArt;
                          PQuery(ModuloBD.qVacia,s,'o','Buscando bodega de Merma en Recalculo');
                          EsMerma:=ModuloBD.qVacia.FieldByName('merma').AsString;
                          if (ESmerma <> '') and (EsMerma = '1')  then
                              StockRecalculado:=StockRecalculado - Cantidad;
                      end;
                   4: //Ingreso Guia
                      begin
                          UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                          try
                              UltimoCPP:=UltimoCPP / (StockRecalculado + Cantidad);
                          except
                             UltimoCPP:=UltimoCPP;
                          end;
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado + Cantidad;
                      end;
                   5: //Ingreso Nota Credito X Cantidad
                      begin
                          CPPRecalculado:=UltimoCPP;
                          s:='select id_factura from nota_credito where id_mov='+Id_MovLinea;
                          PQuery(ModuloBD.qVacia,s,'o','Buscando IDFACTURA desde NC');
                          Id_FacturaNC:=ModuloBD.qVacia.FieldByName('id_factura').AsString;

                          s:='select id_factura from factura where id_mov = '+IntToStr(id_mov);
                          PQuery(ModuloBD.qVacia,s,'o','Buscando FACTURA para la NC');
                          Id_Fact:=ModuloBD.qVacia.FieldByName('id_factura').AsString;
                          IF Id_FacturaNC <> Id_Fact then begin
                               //Recalcular CPP y el stock
                               UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                               Try
                                   UltimoCPP:=UltimoCPP / (StockRecalculado + Cantidad);
                               Except
                                   UltimoCPP:=UltimoCPP;
                               end;
                               CPPRecalculado:=UltimoCPP;
                               StockRecalculado:=StockRecalculado + Cantidad;
                          end;
                      end;
                   6: //Ingreso Nota Credito X Precio
                      begin
                          CPPRecalculado:=UltimoCPP;
                          s:='select id_factura from nota_credito where id_mov='+Id_MovLinea;
                          PQuery(ModuloBD.qVacia,s,'o','Buscando IDFACTURA desde NC');
                          Id_FacturaNC:=ModuloBD.qVacia.FieldByName('id_factura').AsString;

                          s:='select id_factura from factura where id_mov = '+IntToStr(id_mov);
                          PQuery(ModuloBD.qVacia,s,'o','Buscando FACTURA para la NC');
                          Id_Fact:=ModuloBD.qVacia.FieldByName('id_factura').AsString;
                          IF Id_FacturaNC <> Id_Fact then begin
                               //Recalcular CPP, ya que el stock no se ve alterado
                               UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                               try
                                   UltimoCPP:=UltimoCPP / StockRecalculado;
                               Except
                                   UltimoCPP:=UltimoCPP;
                               end;
                               CPPRecalculado:=UltimoCPP;
                          end;
                      end;
                   7: //Ingreso Nota Debito X Precio
                      begin
                          CPPRecalculado:=UltimoCPP;
                          s:='select id_factura from nota_credito where id_mov='+Id_MovLinea;
                          PQuery(ModuloBD.qVacia,s,'o','Buscando IDFACTURA desde ND');
                          Id_FacturaNC:=ModuloBD.qVacia.FieldByName('id_factura').AsString;

                          s:='select id_factura from factura where id_mov = '+IntToStr(id_mov);
                          PQuery(ModuloBD.qVacia,s,'o','Buscando FACTURA para la ND');
                          Id_Fact:=ModuloBD.qVacia.FieldByName('id_factura').AsString;
                          IF Id_FacturaNC <> Id_Fact then begin
                               //Cuando es ND X Precio sólo recalcular el CPP
                               UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                               Try
                                   UltimoCPP:=UltimoCPP / StockRecalculado;
                               Except
                                   UltimoCPP:=UltimoCPP;
                               end;
                               CPPRecalculado:=UltimoCPP;
                          end;
                      end;
                   8: //Ingreso Nota Ajuste Bodega
                      begin
                          CPPRecalculado:=CppSinRecalculo;
                      end;
                   9: //Edición Factura
                      begin
                          UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                          Try
                              UltimoCPP:=UltimoCPP / (StockRecalculado + Cantidad);
                          Except
                              UltimoCPP:=UltimoCPP;
                          end;
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado + Cantidad;
                      end;
                   10: //Rebaje X Receta
                      begin
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado - Cantidad;
                      end;
                   11: //Ingreso Nota Debito X Cantidad
                      begin
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado + Cantidad;
                      end;
                   21: //Ingreso Producción
                      begin
                          //Tipo Mov = -1 //Rebaja del elaborado, puede ser ingrediente de otro elaborado
                          if Mov = -1 then begin
                              CPPRecalculado:=UltimoCPP;
                              StockRecalculado:=StockRecalculado - Cantidad;
                          end
                          else if Mov = 1 then begin //se comporta igual ke una factura
                              UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                              Try
                                  UltimoCPP:=UltimoCPP / (StockRecalculado + Cantidad);
                              Except
                                  UltimoCPP:=UltimoCPP;
                              end;
                              CPPRecalculado:=UltimoCPP;
                              StockRecalculado:=StockRecalculado + Cantidad;
                          end;
                      end;
                   23: //Edición Nota Credito X Cantidad
                      begin
                          CPPRecalculado:=UltimoCPP;
                          s:='select id_factura from nota_credito where id_mov='+Id_MovLinea;
                          PQuery(ModuloBD.qVacia,s,'o','Buscando IDFACTURA desde NC');
                          Id_FacturaNC:=ModuloBD.qVacia.FieldByName('id_factura').AsString;

                          s:='select id_factura from factura where id_mov = '+IntToStr(id_mov);
                          PQuery(ModuloBD.qVacia,s,'o','Buscando FACTURA para la NC');
                          Id_Fact:=ModuloBD.qVacia.FieldByName('id_factura').AsString;
                          IF Id_FacturaNC <> Id_Fact then begin
                               //Recalcular CPP y el stock
                               UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                               Try
                                     UltimoCPP:=UltimoCPP / (StockRecalculado + Cantidad);
                               Except
                                     UltimoCPP:=UltimoCPP;
                               end;
                               CPPRecalculado:=UltimoCPP;
                               StockRecalculado:=StockRecalculado + Cantidad;
                          end;
                      end;
                   29: //Transformación ARTICULO GENERICO
                      begin
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado + Cantidad;
                      end;
                   32: //Edición Nota Debito X Cantidad
                      begin
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado + Cantidad;
                      end;
                   33: //Elimina Nota Credito/Debito
                      begin
                      end;
                   34: //Elimina Factura
                      begin
                          CPPRecalculado:=UltimoCPP;
                          //StockRecalculado:=StockRecalculado - Cantidad;
                      end;
                   39: //Elimina Guia
                      begin
                          CPPRecalculado:=UltimoCPP;
                          //StockRecalculado:=StockRecalculado - Cantidad;
                      end;
                   40: //Ajuste de Mermas (Devoluciones)
                      begin
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado + Cantidad;
                      end;
                   41: //Edición Guia
                      begin
                          UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                          Try
                              UltimoCPP:=UltimoCPP / (StockRecalculado + Cantidad);
                          Except
                              UltimoCPP:=UltimoCPP;
                          end;
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado + Cantidad;
                      end;
                   42: //Consumos Directos
                      begin
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado - Cantidad;
                      end;
                   43: //Edición Consumos Directos
                      begin
                          CPPRecalculado:=UltimoCPP;
                          StockRecalculado:=StockRecalculado - Cantidad;
                      end;
                   44: //Elimina Consumo Directo
                      begin
                      end;
                   45: //Edición Producción
                      begin
                          
                      end;
                   46: //Edición Nota Credito X Precio
                      begin
                          CPPRecalculado:=UltimoCPP;
                          s:='select id_factura from nota_credito where id_mov='+Id_MovLinea;
                          PQuery(ModuloBD.qVacia,s,'o','Buscando IDFACTURA desde NC');
                          Id_FacturaNC:=ModuloBD.qVacia.FieldByName('id_factura').AsString;

                          s:='select id_factura from factura where id_mov = '+IntToStr(id_mov);
                          PQuery(ModuloBD.qVacia,s,'o','Buscando FACTURA para la NC');
                          Id_Fact:=ModuloBD.qVacia.FieldByName('id_factura').AsString;
                          IF Id_FacturaNC <> Id_Fact then begin
                               //Recalcular CPP, ya que el stock no se ve alterado
                               UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                               Try
                                   UltimoCPP:=UltimoCPP / StockRecalculado;
                               Except
                                   UltimoCPP:=UltimoCPP;
                               end;
                               CPPRecalculado:=UltimoCPP;
                          end;
                      end;
                   47: //Edición Nota Debito X Precio
                      begin
                          CPPRecalculado:=UltimoCPP;
                          s:='select id_factura from nota_credito where id_mov='+Id_MovLinea;
                          PQuery(ModuloBD.qVacia,s,'o','Buscando IDFACTURA desde ND');
                          Id_FacturaNC:=ModuloBD.qVacia.FieldByName('id_factura').AsString;

                          s:='select id_factura from factura where id_mov = '+IntToStr(id_mov);
                          PQuery(ModuloBD.qVacia,s,'o','Buscando FACTURA para la ND');
                          Id_Fact:=ModuloBD.qVacia.FieldByName('id_factura').AsString;
                          IF Id_FacturaNC <> Id_Fact then begin
                               //Cuando es ND X Precio sólo recalcular el CPP
                               UltimoCPP:=(CPPRecalculado * StockRecalculado) + ((PrecioUnitario * Imp2) * Cantidad);
                               Try
                                   UltimoCPP:=UltimoCPP / StockRecalculado;
                               Except
                                   UltimoCPP:=UltimoCPP;
                               end;
                               CPPRecalculado:=UltimoCPP;
                          end;
                      end;
               end;


               if ModuloBD.qVacia2.FieldByName('cpp_recalculado').AsString = '' then begin
                     s:='update detmovart set cpp_recalculado='+Format('%12.2f',[UltimoCPP])+','
                        +'stock_total_oculto = '+Format('%12.2f',[StockRecalculado])
                        +' where id_detmovart='+Id_DetMovArt;
                     PQuery(ModuloBD.qVacia3,s,'e','Actualizando CPP Recalculado');
               end
               else begin
                     s:='update detmovart set cpp_recalculado2='+Format('%12.2f',[UltimoCPP])+','
                        +'stock_total_oculto2 = '+Format('%12.2f',[StockRecalculado])
                        +' where id_detmovart='+Id_DetMovArt;
                     PQuery(ModuloBD.qVacia3,s,'e','Actualizando CPP Recalculado');

                     //Tambien se debe actualizar el CPP1 ---> CPP2; STOCK1 ---> STOCK2
                     s:='update detmovart set cpp_recalculado='+Format('%12.2f',[UltimoCPP])+','
                        +'stock_total_oculto = '+Format('%12.2f',[StockRecalculado])
                        +' where id_detmovart='+Id_DetMovArt;
                     PQuery(ModuloBD.qVacia3,s,'e','Actualizando CPP Recalculado');


               end;

               ModuloBD.qVacia2.Next;
           end;
   end;

   Result:=CPPRecalculado;

end;
//**********************************************************************************************
//**********************************************************************************************
//**********************************************************************************************

//**** FUNCIONES QUE VERIFICAN SI EXISTEN DATOS EN LAS TABLAS DE INVENTARIO ********************//
Function FnExistenGuias:integer;
var
   s : string;
begin
   s:='select count(id_guia) as cuantos from guia';
   PQuery(ModuloBD.qVacia,s,'o','Buscando si Existen Guias');

   FnExistenGuias:=ModuloBD.qVacia.FieldByName('cuantos').AsInteger;
end;

Function FnIdGuia:integer;
var
   s : string;
begin
   s:='select max(id_guia) as maximo from guiahist';
   PQuery(ModuloBD.qVacia,s,'o','Buscando si Existen Guias');

   FnIdGuia:=ModuloBD.qVacia.FieldByName('maximo').AsInteger + 1;
end;


Function FnExistenProducciones:integer;
var
   s : string;
begin
   s:='select count(id_produccion) as cuantos from produccion';
   PQuery(ModuloBD.qVacia,s,'o','Buscando si Existen Producciones');

   FnExistenProducciones:=ModuloBD.qVacia.FieldByName('cuantos').AsInteger;
end;

Function FnIdProduccion:integer;
var
   s : string;
begin
   s:='select max(id_produccion) as maximo from produccion_hist';
   PQuery(ModuloBD.qVacia,s,'o','Buscando si Existen Producciones');

   FnIdProduccion:=ModuloBD.qVacia.FieldByName('maximo').AsInteger + 1;
end;


Function FnExistenNC:integer;
var
   s : string;
begin
   s:='select count(id_notacredito) as cuantos from nota_credito';
   PQuery(ModuloBD.qVacia,s,'o','Buscando si Existen Notas Credito');

   FnExistenNC:=ModuloBD.qVacia.FieldByName('cuantos').AsInteger;
end;

Function FnIdNC:integer;
var
   s : string;
begin
   s:='select max(id_notacredito) as maximo from nota_credito_hist';
   PQuery(ModuloBD.qVacia,s,'o','Buscando si Existen Notas Credito');

   FnIdNC:=ModuloBD.qVacia.FieldByName('maximo').AsInteger + 1;
end;


Function FnExistenCD:integer;
var
   s : string;
begin
   s:='select count(id_consumodirecto) as cuantos from consumo_directo';
   PQuery(ModuloBD.qVacia,s,'o','Buscando si Existen Consumos Directos');

   FnExistenCD:=ModuloBD.qVacia.FieldByName('cuantos').AsInteger;
end;

Function FnIdCD:integer;
var
   s : string;
begin
   s:='select max(id_consumodirecto) as maximo from consumo_directo_hist';
   PQuery(ModuloBD.qVacia,s,'o','Buscando si Existen Consumos Directos');

   FnIdCD:=ModuloBD.qVacia.FieldByName('maximo').AsInteger + 1;
end;


Function FnExistenTransferencias:integer;
var
   s : string;
begin
   s:='select count(id_transferencia) as cuantos from transferencia';
   PQuery(ModuloBD.qVacia,s,'o','Buscando si Existen Transferencias');

   FnExistenTransferencias:=ModuloBD.qVacia.FieldByName('cuantos').AsInteger;
end;

Function FnIdTransferencia:integer;
var
   s : string;
begin
   s:='select max(id_transferencia) as maximo from transferenciahist';
   PQuery(ModuloBD.qVacia,s,'o','Buscando si Existen Transferencias');

   FnIdTransferencia:=ModuloBD.qVacia.FieldByName('maximo').AsInteger + 1; 
   
end;


Function FnExistenFacturas:integer;
var
   s : string;
begin
   s:='select count(id_factura) as cuantos from factura';
   PQuery(ModuloBD.qVacia,s,'o','Buscando si Existen Facturas');

   FnExistenFacturas:=ModuloBD.qVacia.FieldByName('cuantos').AsInteger;
end;

Function FnIdFactura:integer;
var
   s : string;
begin
   s:='select max(id_factura) as maximo from facturahist';
   PQuery(ModuloBD.qVacia,s,'o','Buscando si Existen Facturas');

   FnIdFactura:=ModuloBD.qVacia.FieldByName('maximo').AsInteger + 1;

end;
//**********************************************************************************************//



//Funcion a declarar en Shared del BackClientes
Function RoundN(X: Extended): Extended;
begin
  Result := Int(X) + Int(Frac(X) * 2);
end;
//---------------------------------------------

Function Rtrim(Palabra:String):String;
var
   i:integer;
   aux:string[255];
begin
   for i:=1 to 255 do
       aux[i]:=' ';
   i:=1;
    for i:=1 to pos('_',Palabra)-1 do
      begin
         aux[i]:=Palabra[i];
         // showmessage(Palabra[i]);

      end;
   i:=1;
   while(aux[i]<>' ') do
       begin
          i:=i+1;
       end;
   Result:=copy(aux,1,i);
end;

Function MontoPalabras(Tot:Real):String;
begin

inwords.selectlocale(56,LANG_SPANISH);
//showmessage(uppercase(inwords.number(round(tot),genNeuter)+' Pesos'));
MontoPalabras:=uppercase(inwords.number(round(tot),genNeuter)+' Pesos');
end;


Function AlinearTexto(alineacion,largo:integer; texto:string):string; // alineacion: 0=izquierda  1=derecha
var s:string;
    i:integer;
begin
  s:='';
  for i:=1 to largo-length(texto) do
    s:=s+' ';

  If alineacion = 0 then
    result:=texto+s
  else
    result:=s+texto;
end;

function ImprimeDirecto(port, Data : String): Boolean;
var
 B : array [1..120] of Char;
 LPTHandle:integer;
begin
  FillChar(B,SizeOf(B),0);
  Move(Data[1],B[1],Length(Data));
  try
    LPTHandle := FileOpen(port, fmOpenWrite);
    Result := FileWrite(LPTHandle, B, SizeOf(B)) <> -1;
  except
    ShowMessage('Error al Imprimir. No se tiene acceso al puerto '+port);
  end;
  FileClose(LPTHandle);
end;


Function ImprimeDocto(id_cliente,id_docto,Ndoc,NRows,invitados,Id_mesa,Nmesa:integer;
         Consumo:real;Comentario:string):Boolean;
var
wcant,w,nroitemmax,nroitem,i,j,valor,nrodocto,flag,k:integer;
h,lines,pu,pt,cod,cant,des,x,nrolineas,dx,dy, resto:integer;
sql,T,desc,desc_prod,squery,nlocal,tp:String;
fecha: tdatetime;
Nitems,AnchoGlosa,ancho, cm,xx,dyy,yy,xpu,xcant,xtot,PtrIndex:integer;
PUnit,cantidad,Total,Pneto,Neto,iva,smonto:real;
C:char;
RutMask:TMaskEdit;
DiaFiscal,Nombre,MontoStr,PrinterName,direccion,rut,giro,
vStr,comuna,ciudad,telefono,noperador:string;
Pidx,id_operador:integer;
vPrinting:boolean;
puerto:string;


begin
  Nitems:=1;
  With ModuloBD.QVacia do begin
    //RECUPERO DATOS CLIENTE
    if (id_cliente<>-1) then begin
      sql.clear;
      sql.add('select * from Clientes where id_cliente='+intToStr(id_cliente));
      open;
      Nombre:=fieldbyname('Nombre').asString;
      Direccion:=fieldbyname('Direccion').asString;
      Rut:=fieldbyname('rut').asString+fieldbyname('dv').asString;
      if (length(rut)<9) then rut:='0'+rut;
      Rutmask:=TMaskEdit.create(application);
      Rutmask.text:=rut;
      Rutmask.editMask:='99.999.999-C';
      Giro:=fieldbyname('Actividad').asString;
      Comuna:=fieldbyname('Comuna').asString;
      Ciudad:=fieldbyname('Ciudad').asString;
      Telefono:=fieldbyname('Telefono_casa').asString;
      close;
    end
    else id_cliente:=0;

    //RECUPERO DATOS DE LA MESA
    sql.clear;
    sql.add('Select ndoc,creador from Mesa where id_mesa='
      +IntToStr(id_mesa));
    open;

    if trim(fieldbyname('ndoc').asstring) ='' then
      nrodocto:=0
    else
      nrodocto:=fieldbyname('ndoc').asInteger;

    id_operador:=fieldbyname('creador').asInteger;
    close;

    sql.clear;
    sql.add('Select nombre from operador where id_operador='
      +IntToStr(id_operador));
    open;
    noperador:=fieldbyname('nombre').asstring;

    Neto:=Round(Consumo/((100+gIVA)/100));
    IVA:=Consumo-Neto;

    //EXTRAER CONSUMO PARCILA DE ACUERDO A DOCUMENTO
    squery:='select Sum(PrecioUnit*cantidad) as Neto from detalle_docto_cliente where id_mesa='
      +IntToStr(id_mesa)+' and id_tipoDocto='
      +IntToStr(id_docto)+' and Ndoc='
      +IntToStr(ndoc);
    PQuery(ModuloBD.qvacia2,squery,'o','ImprimeDocto:seleccionando Neto parcial');
    if (ModuloBD.qvacia2.fieldbyname('Neto').asString<>'') then begin
      Neto:=ModuloBD.qvacia2.fieldbyname('Neto').asFloat;
      Consumo:=Round(Neto*((100+gIVA)/100));
      IVA:=Consumo-Neto;
      nrodocto:=ndoc;
    end;

    if (Consumo<=0) then begin Consumo:=0; end;

    SetDocto_cliente(id_cliente,id_mesa,id_Docto,ndoc,consumo);
    squery:='select nombre from conf_sistema';
    PQuery(ModuloBD.qvacia3,squery,'o','ImprimeDocto:seleccionando Neto parcial');
    nlocal:=ModuloBD.qvacia3.fieldbyname('nombre').asString;
    ModuloBD.qvacia3.close;


    //NUMERO ITEMS
    ModuloBD.qVacia2.sql.Clear;
    ModuloBD.qVacia2.sql.Add('select x,y from campo_documento where id_documento='
    + IntToStr(id_docto)+' and tipo="m"');
    ModuloBD.qVacia2.open;
    NItems:=ModuloBD.qVacia2.fieldbyname('x').asInteger;
    if (ModuloBD.qVacia2.fieldbyname('y').asInteger>0) then
    AnchoGLosa:=ModuloBD.qVacia2.fieldbyname('y').asInteger
    else AnchoGlosa:=20;

    ModuloBD.QVacia.sql.clear;
    ModuloBD.QVacia.sql.add('select x,y,descripcion from campo_documento where (tipo="1") and id_documento='+intToStr(id_docto));
    ModuloBD.QVacia.open;


    //--------------------------------------------------------------------------------------------
    //IMPRESION DIRECTA AL PUERTO
    if (ModuloBD.QVacia.fieldbyname('x').asString='4') then begin
      puerto:=ModuloBD.QVacia.fieldbyname('descripcion').asString;
      If trim(puerto)='' then puerto:='lpt1';

      ModuloBD.QVacia.sql.clear;
      ModuloBD.QVacia.sql.add('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='+IntToStr(id_docto)+' order by y,x,tipo');
      ModuloBD.QVacia.open;

      ImprimeDirecto(puerto, chr(27)+chr(33));
      ImprimeDirecto(puerto, chr(27)+'g');
      ImprimeDirecto(puerto, chr(13));

      //ImprimeDocto(id_cliente,id_docto,Ndoc,NRows,invitados,Id_mesa,Nmesa:integer;Consumo:real;Comentario:string):Boolean;
      while not ModuloBD.QVacia.eof do begin
        T:=fieldbyname('tipo').asString;
        Desc:=fieldbyname('Descripcion').asString;
        dx:=fieldbyname('x').asInteger;
        dy:=fieldbyname('y').asInteger;
        w:=fieldbyname('w').asInteger;

        if T='0' then begin
          ImprimeDirecto(puerto, chr(13) + chr(10));
          for i:=1 to w do ImprimeDirecto(puerto, chr(13) + chr(10));
        end;
        if T='3' then ImprimeDirecto(puerto,AlinearTexto(0,w,TimeToStr(Time))); // hora
        if T='4' then ImprimeDirecto(puerto,AlinearTexto(0,w,noperador)); //nombre operador
        if T='5' then ImprimeDirecto(puerto,AlinearTexto(0,w,nLocal)); //nombre local

        if T='6' then  begin       //tipo de pago
          squery:='select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
                +' and t.factor<>6 and t.factor<>5 and '
                +' f.id_mesa='+IntToStr(id_mesa);
          PQuery(ModuloBD.qvacia3,squery,'o','ImprimeDocto:seleccionando Neto parcial');
          while not ModuloBD.qvacia3.eof do begin
            tp:=ModuloBD.qvacia3.fieldbyname('tipo_pago').asString;
            smonto:=ModuloBD.qvacia3.fieldbyname('Monto').asfloat;
            ImprimeDirecto(puerto,AlinearTexto(0,w,tp));
            ModuloBD.qvacia3.next;
          end;
        end;


        if T='b' then ImprimeDirecto(puerto,AlinearTexto(0,w,Nombre));  // alineacion: 0=izquierda  1=derecha
        if T='c' then ImprimeDirecto(puerto,AlinearTexto(0,w,Comuna));
        if T='d' then ImprimeDirecto(puerto,AlinearTexto(0,w,Direccion));
        if T='e' then ImprimeDirecto(puerto,AlinearTexto(0,w,Telefono));
        if T='f' then ImprimeDirecto(puerto,AlinearTexto(0,w,DiaFiscalR));
        if T='g' then ImprimeDirecto(puerto,AlinearTexto(0,w,Giro));
        if T='h' then ImprimeDirecto(puerto,AlinearTexto(0,w,IntToStr(NMesa)));
        if T='j' then ImprimeDirecto(puerto,AlinearTexto(0,w,Ciudad));
        if T='k' then ImprimeDirecto(puerto,AlinearTexto(0,w,intToStr(nrodocto)));
        if T='o' then ImprimeDirecto(puerto,AlinearTexto(1,w,format('%15m',[Consumo])));
        if T='q' then ImprimeDirecto(puerto,AlinearTexto(0,w,intToStr(id_mesa)));
        if T='r' then ImprimeDirecto(puerto,AlinearTexto(0,w,RutMask.text));
        if T='v' then ImprimeDirecto(puerto,' ');
        if T='w' then ImprimeDirecto(puerto,AlinearTexto(1,w,format('%15m',[Consumo-Round(Consumo/((100+gIVA)/100))])));
        if T='n' then ImprimeDirecto(puerto,AlinearTexto(1,w,format('%15m',[Neto])));
        if T='x' then ImprimeDirecto(puerto,AlinearTexto(0,w,Desc));
        if T='z' then ImprimeDirecto(puerto,AlinearTexto(0,w,MontoPalabras(consumo)));

        if T='l' then  begin //GLOSA
          lines:=0;
          //X de Precio Unit
          xpu:=-1;
          xtot:=-1;
          xcant:=-1;
          ModuloBD.qVacia2.sql.CleaR;
          ModuloBD.qVacia2.sql.Add('select x,y from campo_documento where id_documento='
           + IntToStr(id_docto)+' and tipo="p"');
          ModuloBD.qVacia2.open;
          if not ModuloBD.qVacia2.eof then begin
            xpu:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
            PNeto:=ModuloBD.qVacia2.fieldbyname('x').asInteger;
          end;
          ModuloBD.qVacia2.close;
          //X de Total
          ModuloBD.qVacia2.sql.Clear;
          ModuloBD.qVacia2.sql.Add('select x from campo_documento where id_documento='
            + IntToStr(id_docto)+' and tipo="t"');
          ModuloBD.qVacia2.open;
          if not ModuloBD.qVacia2.eof then begin
            xtot:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
          end;
          ModuloBD.qVacia2.close;
          //X CANTIDAD
          ModuloBD.qVacia2.sql.Clear;
          ModuloBD.qVacia2.sql.Add('select x,w from campo_documento where id_documento='
          + IntToStr(id_docto)+' and tipo="a"');
          ModuloBD.qVacia2.open;
          if not ModuloBD.qVacia2.eof then  begin
            xcant:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
            wcant:=ModuloBD.qVacia2.fieldbyname('w').asInteger;
          end;
          ModuloBD.qVacia2.close;
          squery:='select * from detalle_docto_cliente where id_mesa='
            +IntToStr(id_mesa)+' and id_tipoDocto='
            +IntToStr(id_docto)+' and Ndoc='
            +IntToStr(ndoc);
          PQuery(ModuloBD.qvacia2,squery,'o','ImprimeDocto:seleccionando items de docto');
          if (NItems<=1) then begin //DOCUMENTOS SIN DETALLE
            case dx of
             1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL
                  lines:=lines+1;
                  if (xcant<>-1) then ImprimeDirecto(puerto,AlinearTexto(0,w,Format('%d',[invitados])));
                  //Prn(LBrush(Format('%d',[invitados]),w));
                  if (Comentario='') then Comentario:='CONSUMO ';
                  //Prn(LBrush(Comentario,w));
                  ImprimeDirecto(puerto,AlinearTexto(0,w,Comentario));
                  if (xpu<>-1) then ImprimeDirecto(puerto,AlinearTexto(1,w,Format('%15m',[Consumo/invitados])));
                  //Prn(RBrush(Format('%15m',[Consumo/invitados]),w));
                  if (xtot<>-1) then ImprimeDirecto(puerto,AlinearTexto(1,w,Format('%15m',[Consumo])));
                  //Prn(RBrush(Format('%15m',[Consumo]),w));
                  //Prn('  ');
                  ImprimeDirecto(puerto,'  ');
                end
            end;
          end
          else begin
            while ((Not ModuloBD.qvacia2.eof ) and (Nitems<>1)) do
            begin
              lines:=lines+1;
              // imprimir consumo detallado en guia nro y precio unit y precio total
              ModuloBD.qVacia3.close;
              ModuloBD.qVacia3.sql.Clear;
              ModuloBD.qVacia3.sql.Add('select w from campo_documento where id_documento='
              + IntToStr(id_docto)+' and tipo="l"');
              ModuloBD.qVacia3.open;
              if not ModuloBD.qVacia3.eof then  begin
                ancho:=ModuloBD.qVacia3.fieldbyname('w').asInteger;
              end;
              ModuloBD.qVacia3.close;

              cantidad:=ModuloBD.qvacia2.fieldbyname('cantidad').asFloat;
              Desc_prod:=copy(ModuloBD.qvacia2.fieldbyname('desc_prod').asString,0,ancho);

              //--------------------------
              if (PNeto>=1) then PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat
              else PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat*((100+gIVA)/100);
              Case dx of
               1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL
                    ImprimeDirecto(puerto,StringOfChar(' ',wcant));  //margen

                    If (frac(cantidad) <> 0) then
                      ImprimeDirecto(puerto, AlinearTexto(1,wcant,Format('%6.2f ',[cantidad])))
                    else
                      ImprimeDirecto(puerto, AlinearTexto(1,wcant,Format('%6.0f ',[cantidad])));
                    //Prn(RBrush(Format('%6.2f ',[cantidad]),wcant));
                    //ImprimeDirecto(puerto,chr(13)+chr(10));
                    ImprimeDirecto(puerto,' ');
                    //Prn('  ');
                    //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
                    ImprimeDirecto(puerto,AlinearTexto(0,w,Format('%-s',[Desc_prod])));
                    //Prn(LBrush(Format('%-s',[Desc_prod]),w));
                    if (xpu<>-1) then begin
                      ImprimeDirecto(puerto,AlinearTexto(1,9,Format('%15m',[Punit])));
                      //Prn(RBrush(Format('%15m',[Punit]),9));
                      ImprimeDirecto(puerto,' ');
                      //Prn('  ');
                    end;
                    if (xtot<>-1) then ImprimeDirecto(puerto,AlinearTexto(1,9,Format('%15m',[Punit*cantidad])));
                    //Prn(RBrush(Format('%15m',[Punit*cantidad]),9));
                    ImprimeDirecto(puerto,chr(13)+chr(10));
                    //Prnln(' ');
                  end;
               2: begin //ORDENAMIENTO DESCP CANT PRECIO TOTAL
                    //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
                    //Prn(LBrush(Format('%-s',[Desc_prod]),w));
                    ImprimeDirecto(puerto,StringOfChar(' ',wcant));  //margen

                    ImprimeDirecto(puerto,AlinearTexto(0,w,Format('%-s',[Desc_prod])));
                    //Prn('  ');
                    // ImprimeDirecto(puerto,chr(13)+chr(10));
                    ImprimeDirecto(puerto,' ');
                    //Prn(RBrush(Format('%6.2f ',[cantidad]),wcant));
                    If (frac(cantidad) <> 0) then
                      ImprimeDirecto(puerto,AlinearTexto(1,wcant,Format('%6.2f ',[cantidad])))
                    else
                      ImprimeDirecto(puerto,AlinearTexto(1,wcant,Format('%6.0f ',[cantidad])));

                    if (xpu<>-1) then begin
                      ImprimeDirecto(puerto,AlinearTexto(1,w,Format('%15m',[Punit])));
                      //Prn(RBrush(Format('%15m',[Punit]),9));
                      ImprimeDirecto(puerto,' ');
                      //Prn('  ');
                    end;
                                                                 //Prn(RBrush(Format('%15m',[Punit*cantidad]),9));
                    if (xtot<>-1) then ImprimeDirecto(puerto,AlinearTexto(1,9,Format('%15m',[Punit*cantidad])));
                    ImprimeDirecto(puerto,chr(13)+chr(10));   //Prnln(' ');
                  end;
              end;
              ModuloBD.qvacia2.next;
            end;
          end;

          for i:=1 to nitems-lines do
            ImprimeDirecto(puerto,chr(13)+chr(10));   //Prnln(' ');

        end; //del tipo L (detalle de productos)

        ModuloBD.QVacia.next;

      end; // del while

      exit;
    end;  // del tipo 4, impresion directa al puerto

    //--------------------------------------------------------------------------------------------



  //RECUPERO DATOS IMPRESORA
  sql.clear;
  sql.add('select * from Tipo_docto where id_tipodocto='+intToStr(id_docto));
  open;

  PrinterName:='';
  k:=1;
  While (k <= length(fieldbyname('Documento').asString)) and (fieldbyname('Documento').asString[k]<>'-') do begin
    PrinterName:=PrinterName+fieldbyname('Documento').asString[k];
    k:=k+1;
  end;
  close;
  PtrIndex:=LocalPrintIdx(PrinterName);
  If (PtrIndex<>-100) then
  Printer.printerindex:=PtrIndex
  else begin
     //Showmessage('Error: Impresora '+uppercase(PrinterName)+' no configurada');
     exit;
  end;
  //Printer.printerindex:=-1;

  vPrinting:=Printer.printing;
  while vPrinting do begin
     vPrinting:=Printer.printing;
  end;


  ModuloBD.QVacia.sql.clear;
  ModuloBD.QVacia.sql.add('select x,y,descripcion from campo_documento where (tipo="1") and id_documento='+intToStr(id_docto));
  ModuloBD.QVacia.open;

  //IMPRESION DIRECTA O CON DRIVER
if (NOT ModuloBD.QVacia.EOF) then begin
  //LPT1 X='' o X=1
  if (ModuloBD.QVacia.fieldbyname('y').asString<>'') then begin
    h:=ModuloBD.QVacia.fieldbyname('y').asInteger;
  end
  else h:=10;
  if (ModuloBD.QVacia.fieldbyname('x').asString='') or (ModuloBD.QVacia.fieldbyname('x').asString='1') then begin
  //RECUPERO DATOS X,Y DE DOCUMENTO
  sql.clear;
  sql.add('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='
    +IntToStr(id_docto)+' order by y,x,tipo');
  open;

  ModuloBD.qVacia2.close;
  BeginPrn;
  while not eof do begin
  T:=fieldbyname('tipo').asString;
  Desc:=fieldbyname('Descripcion').asString;
  dx:=fieldbyname('x').asInteger;
  dy:=fieldbyname('y').asInteger;
  w:=fieldbyname('w').asInteger;
  if T='0' then begin
    Prnln(' ');
    for i:=1 to w do Prnln(' ');
  end;
  if T='3' then
   Prn(LBrush(TimeToStr(Time),w)) ;
  if T='4' then        //nombre operador
   Prn(LBrush(noperador,w)) ;
  if T='5' then        //Nombre local
   Prn(LBrush(nLocal,w)) ;
  if T='6' then  begin       //tipo de pago
   squery:='select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
   +' and t.factor<>6 and t.factor<>5 and '
   +' f.id_mesa='+IntToStr(id_mesa);
   PQuery(ModuloBD.qvacia3,squery,'o','ImprimeDocto:seleccionando Neto parcial');
   while not ModuloBD.qvacia3.eof do begin
    tp:=ModuloBD.qvacia3.fieldbyname('tipo_pago').asString;
    smonto:=ModuloBD.qvacia3.fieldbyname('Monto').asfloat;
    Prn(tp) ;
    ModuloBD.qvacia3.next;
   end;
  end;

  if T='b' then
   Prn(LBrush(Nombre,w)) ;
  if T='c' then
   Prn(LBrush(Comuna,w)) ;
  if T='d' then
  Prn(LBrush(Direccion,w)) ;
  if T='e' then
    Prn(LBrush(Telefono,w)) ;
  if T='f' then
   Prn(LBrush(DiaFiscalR,w)) ;
  if T='g' then
   Prn(LBrush(Giro,w)) ;
  if T='h' then
    Prn(LBrush(IntToStr(NMesa),w)) ;
{  if T='i' then
    Printer.canvas.TextOut(dx,dy,IntToStr(Codigo)) ;}
  if T='j' then
    Prn(LBrush(Ciudad,w)) ;
  if T='k' then
    Prn(LBrush(intToStr(nrodocto),w)) ;
// l: impresion de glosas
// m: nro de items a imprimir
  if T='o' then
      Prn(RBrush(format('%15m',[Consumo]),w)) ;
// p: precio unit
  if T='q' then
    Prn(LBrush(intToStr(id_mesa),w)) ;
  if T='r' then
    Prn(LBrush(RutMask.text,w)) ;
// s: descripcion
// t: total
  if T='v' then
    Prn(fill(' ',w)) ;
  if T='w' then
    Prn(RBrush(format('%15m',[Consumo-Round(Consumo/((100+gIVA)/100))]),w)) ;
  if T='n' then
    Prn(RBrush(format('%15m',[Neto]),w)) ;
  if T='x' then
    Prn(LBrush(Desc,w)) ;
  if T='z' then
    Prn(LBrush(MontoPalabras(consumo),w)) ;
  if T='l' then  begin //GLOSA
      lines:=0;
      //X de Precio Unit
      xpu:=-1;
      xtot:=-1;
      xcant:=-1;
      ModuloBD.qVacia2.sql.CleaR;
      ModuloBD.qVacia2.sql.Add('select x,y from campo_documento where id_documento='
       + IntToStr(id_docto)+' and tipo="p"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then begin
        xpu:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
        PNeto:=ModuloBD.qVacia2.fieldbyname('x').asInteger;
      end;
      ModuloBD.qVacia2.close;
      //X de Total
      ModuloBD.qVacia2.sql.Clear;
      ModuloBD.qVacia2.sql.Add('select x from campo_documento where id_documento='
        + IntToStr(id_docto)+' and tipo="t"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then begin
        xtot:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
      end;
      ModuloBD.qVacia2.close;
      //X CANTIDAD
      ModuloBD.qVacia2.sql.Clear;
      ModuloBD.qVacia2.sql.Add('select x,w from campo_documento where id_documento='
      + IntToStr(id_docto)+' and tipo="a"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then  begin
        xcant:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
        wcant:=ModuloBD.qVacia2.fieldbyname('w').asInteger;
      end;
      ModuloBD.qVacia2.close;
      squery:='select * from detalle_docto_cliente where id_mesa='
        +IntToStr(id_mesa)+' and id_tipoDocto='
        +IntToStr(id_docto)+' and Ndoc='
        +IntToStr(ndoc);
      PQuery(ModuloBD.qvacia2,squery,'o','ImprimeDocto:seleccionando items de docto');
      if (NItems<=1) then begin //DOCUMENTOS SIN DETALLE
        case dx of
        1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL
            if (xcant<>-1) then
              Prn(LBrush(Format('%d',[invitados]),w));
            if (Comentario='') then Comentario:='CONSUMO ';
              Prn(LBrush(Comentario,w));
            if (xpu<>-1) then
              Prn(RBrush(Format('%15m',[Consumo/invitados]),w));
            if (xtot<>-1) then
              Prn(RBrush(Format('%15m',[Consumo]),w));
            Prnln(' ');
           end
        end;
      end
      else begin
        while ((Not ModuloBD.qvacia2.eof ) and (Nitems<>1)) do
        begin
          lines:=lines+1;
         // imprimir consumo detallado en guia nro y precio unit y precio total
          cantidad:=ModuloBD.qvacia2.fieldbyname('cantidad').asFloat;
          Desc_prod:=ModuloBD.qvacia2.fieldbyname('desc_prod').asString;
          if (PNeto>=1) then
            PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat
          else PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat*((100+gIVA)/100);
          Case dx of
          1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL      

               If (frac(cantidad) <> 0) then
                 Prn(RBrush(Format('%6.2f ',[cantidad]),wcant))
               else
                 Prn(RBrush(Format('%6.0f ',[cantidad]),wcant));

               Prn('  ');
               //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
               Prn(LBrush(Format('%-s',[Desc_prod]),w));
              if (xpu<>-1) then begin
               Prn(RBrush(Format('%15m',[Punit]),9));
               Prn('  ');
               end;
              if (xtot<>-1) then
               Prn(RBrush(Format('%15m',[Punit*cantidad]),9));
               Prnln(' ');
             end;
          2: begin //ORDENAMIENTO DESCP CANT PRECIO TOTAL
               //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
               Prn(LBrush(Format('%-s',[Desc_prod]),w));
               Prn('  ');
               If (frac(cantidad) <> 0) then
                 Prn(RBrush(Format('%6.2f ',[cantidad]),wcant))
               else
                 Prn(RBrush(Format('%6.0f ',[cantidad]),wcant));

               if (xpu<>-1) then begin
                 Prn(RBrush(Format('%15m',[Punit]),9));
                 Prn('  ');
               end;
               if (xtot<>-1) then
                 Prn(RBrush(Format('%15m',[Punit*cantidad]),9));
               Prnln(' ');
               end;
          end;

          ModuloBD.qvacia2.next;
        end;
        for i:=1 to nitems-lines do
           Prnln(' ');
        end //else

       end;
       Next;
      end; //  fin while encabezado


  EndPrn;
  end
  else
  if (ModuloBD.QVacia.fieldbyname('x').asString='2') then
   begin //VIA DRIVER CONSTRUYENDO STRINGS

    ModuloBD.QVacia3.sql.clear;
    ModuloBD.QVacia3.sql.add('select y from campo_documento where (tipo="1") and id_documento='+intToStr(id_docto));
    ModuloBD.QVacia3.open;
    h:=10;
    if (not ModuloBD.QVacia3.EOF) then
      if (ModuloBD.QVacia3.fieldbyname('y').asString<>'') then
        h:=ModuloBD.QVacia3.fieldbyname('y').asInteger;

  //RECUPERO DATOS X,Y DE DOCUMENTO

  sql.clear;
  sql.add('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='
    +IntToStr(id_docto)+' order by y,x,tipo');
  open;
  ModuloBD.qVacia2.close;
  //inter.printerindex:=7;
  //printer.printerindex:=-1;
  printer.BeginDoc;
  Printer.canvas.font.size:=10;
  Printer.canvas.font.name:=Printer.fonts[0];
  pidx:=0;

 // showmessage('x=2 '+printer.Printers[PtrIndex]+' ID:'+IntToStr(PtrIndex));
  while not eof do begin
  T:=fieldbyname('tipo').asString;
  Desc:=fieldbyname('Descripcion').asString;
  dx:=fieldbyname('x').asInteger;
  dy:=fieldbyname('y').asInteger;
  w:=fieldbyname('w').asInteger;
  if T='0' then begin
   //showmessage(vstr+' h='+IntToStr(h)+' PIDX= '+IntToStr(pidx));
   Printer.canvas.TextOut(0,Pidx,vStr) ;
   pidx:=pidx+h;
   VStr:='';
   for i:=1 to w do begin
      Printer.canvas.TextOut(0,Pidx,vStr) ;
      pidx:=pidx+h;
   end;

  end;
  if T='3' then
   vStr:=vStr+LBrush(TimeToStr(Time),w) ;
  if T='4' then        //nombre operador
   vStr:=vStr+LBrush(noperador,w) ;
  if T='5' then        //nombre operador
   vStr:=vStr+LBrush(nlocal,w) ;
  if T='6' then  begin       //tipo de pago
   squery:='select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
   +' and t.factor<>6 and t.factor<>5 and '
   +' f.id_mesa='+IntToStr(id_mesa);
   PQuery(ModuloBD.qvacia3,squery,'o','ImprimeDocto:seleccionando Neto parcial');
   while not ModuloBD.qvacia3.eof do begin
    tp:=ModuloBD.qvacia3.fieldbyname('tipo_pago').asString;
    smonto:=ModuloBD.qvacia3.fieldbyname('Monto').asfloat;
    vStr:=vStr+tp;
    ModuloBD.qvacia3.next;
   end;
  end;

  if T='b' then
   vStr:=vStr+LBrush(Nombre,w) ;
  if T='c' then
   vStr:=vStr+LBrush(Comuna,w) ;
  if T='d' then
  vStr:=vStr+LBrush(Direccion,w);
  if T='e' then
    vStr:=vStr+LBrush(Telefono,w) ;
  if T='f' then
   vStr:=vStr+LBrush(DiaFiscalR,w) ;
  if T='g' then
   vStr:=vStr+LBrush(Giro,w) ;
  if T='h' then
    vStr:=vStr+LBrush(IntToStr(NMesa),w) ;
{  if T='i' then
    Printer.canvas.TextOut(dx,dy,IntToStr(Codigo)) ;}
  if T='j' then
    vStr:=vStr+LBrush(Ciudad,w) ;
  if T='k' then
    vStr:=vStr+LBrush(intToStr(nrodocto),w) ;
// l: impresion de glosas
// m: nro de items a imprimir
  if T='o' then
      vStr:=vStr+RBrush(format('%15m',[Consumo]),w) ;
// p: precio unit
  if T='q' then
    vStr:=vStr+LBrush(intToStr(id_mesa),w) ;
  if T='r' then
    vStr:=vStr+LBrush(RutMask.text,w) ;
// s: descripcion
// t: total
  if T='v' then
    vStr:=vStr+fill(' ',w) ;
  if T='w' then
    vStr:=vStr+RBrush(format('%15m',[Consumo-Round(Consumo/((100+gIVA)/100))]),w) ;
  if T='n' then
    vStr:=vStr+RBrush(format('%15m',[Neto]),w) ;
  if T='x' then
    vStr:=vStr+LBrush(Desc,w) ;
  if T='z' then
    vStr:=vStr+LBrush(MontoPalabras(consumo),w) ;
  if T='l' then  begin //GLOSA
      lines:=0;
      //X de Precio Unit
      xpu:=-1;
      xtot:=-1;
      xcant:=-1;
      ModuloBD.qVacia2.sql.CleaR;
      ModuloBD.qVacia2.sql.Add('select x,y from campo_documento where id_documento='
       + IntToStr(id_docto)+' and tipo="p"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then begin
        xpu:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
        PNeto:=ModuloBD.qVacia2.fieldbyname('x').asInteger;
      end;
      ModuloBD.qVacia2.close;
      //X de Total
      ModuloBD.qVacia2.sql.Clear;
      ModuloBD.qVacia2.sql.Add('select x from campo_documento where id_documento='
        + IntToStr(id_docto)+' and tipo="t"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then begin
        xtot:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
      end;
      ModuloBD.qVacia2.close;
      //X CANTIDAD
      ModuloBD.qVacia2.sql.Clear;
      ModuloBD.qVacia2.sql.Add('select x,w from campo_documento where id_documento='
      + IntToStr(id_docto)+' and tipo="a"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then  begin
        xcant:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
        wcant:=ModuloBD.qVacia2.fieldbyname('w').asInteger;
      end;
      ModuloBD.qVacia2.close;
      squery:='select * from detalle_docto_cliente where id_mesa='
        +IntToStr(id_mesa)+' and id_tipoDocto='
        +IntToStr(id_docto)+' and Ndoc='
        +IntToStr(ndoc);
      PQuery(ModuloBD.qvacia2,squery,'o','ImprimeDocto:seleccionando items de docto');
      if (NItems<=1) then begin //DOCUMENTOS SIN DETALLE
        case dx of
        1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL
            if (xcant<>-1) then
              vStr:=LBrush(Format('%d',[invitados]),w);
            if (Comentario='') then Comentario:='CONSUMO ';
              vStr:=vStr+LBrush(Comentario,w);
            if (xpu<>-1) then
              vStr:=vStr+RBrush(Format('%15m',[Consumo/invitados]),w);
            if (xtot<>-1) then
              vStr:=vStr+RBrush(Format('%15m',[Consumo]),w);
            Printer.canvas.TextOut(0,Pidx,vStr) ;
            Printer.canvas.TextOut(0,Pidx,chr($96)+chr($97)) ;
            vStr:='';
            Pidx:=PIdx+h;
           end
        end;
      end
      else begin
        while ((Not ModuloBD.qvacia2.eof ) and (Nitems<>1)) do
        begin
          lines:=lines+1;
         // imprimir consumo detallado en guia nro y precio unit y precio total
          cantidad:=ModuloBD.qvacia2.fieldbyname('cantidad').asfloat;
          Desc_prod:=ModuloBD.qvacia2.fieldbyname('desc_prod').asString;
          if (PNeto>=1) then
            PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat
          else PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat*((100+gIVA)/100);
          //showmessage('entre');
          Case dx of
          1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL
               If (frac(cantidad) <> 0) then
                 vStr:=vStr+RBrush(Format('%6.2f ',[cantidad]),wcant)
               else
                 vStr:=vStr+RBrush(Format('%6.0f ',[cantidad]),wcant);

               vStr:=vStr+'  ';
               //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
               vStr:=vStr+LBrush(Format('%-s',[Desc_prod]),w);
              if (xpu<>-1) then begin
               vStr:=vStr+RBrush(Format('%15m',[Punit]),9);
               vStr:=vStr+'  ';
               end;
              if (xtot<>-1) then
               vStr:=vStr+RBrush(Format('%15m',[Punit*cantidad]),9);
               vStr:=vStr+'  ';
               Printer.canvas.TextOut(0,Pidx,vStr) ;
              vStr:='';
              Pidx:=PIdx+h;
             end;
          2: begin //ORDENAMIENTO DESCP CANT PRECIO TOTAL
               //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
               vStr:=vStr+LBrush(Format('%-s',[Desc_prod]),w);
               vStr:=vStr+'  ';
               If (frac(cantidad) <> 0) then
                 vStr:=vStr+RBrush(Format('%6.2f ',[cantidad]),wcant)
               else
                 vStr:=vStr+RBrush(Format('%6.0f ',[cantidad]),wcant);

               if (xpu<>-1) then begin
                 vStr:=vStr+RBrush(Format('%15m',[Punit]),9);
                 vStr:=vStr+'  ';
               end;
               if (xtot<>-1) then
                 vStr:=vStr+RBrush(Format('%15m',[Punit*cantidad]),9);
               vStr:=vStr+' ';
               Printer.canvas.TextOut(0,Pidx,vStr) ;
               Pidx:=PIdx+h;
               vStr:='';
               end;
          end;

          ModuloBD.qvacia2.next;
        end;
        for i:=1 to nitems-lines do
            Printer.canvas.TextOut(0,Pidx,vStr) ;
            Pidx:=PIdx+h;
        end //else

       end;
       Next;
      end; //  fin while encabezado


  printer.enddoc;
  end
  else begin
  //RECUPERO DATOS X,Y DE DOCUMENTO
  sql.clear;
  sql.add('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='
    +IntToStr(id_docto)+' order by y,x,tipo');
  open;
  ModuloBD.qVacia2.close;
  printer.BeginDoc;
  Printer.canvas.font.size:=10;
  Printer.canvas.font.name:=Printer.fonts[0];
  pidx:=0;
  h:=0;
//  showmessage('Driver '+intToSTr(id_docto));
  while not eof do begin
  T:=fieldbyname('tipo').asString;
  Desc:=fieldbyname('Descripcion').asString;
  dx:=fieldbyname('x').asInteger;
  dy:=fieldbyname('y').asInteger;
  w:=fieldbyname('w').asInteger;
  if T='0' then begin
   
   //showmessage(vstr);
   Printer.canvas.TextOut(0,Pidx,vStr) ;
   Printer.canvas.TextOut(0,Pidx,chr($96)+chr($97)) ;
   pidx:=pidx+h;
   VStr:='';
   for i:=1 to w do begin
      Printer.canvas.TextOut(0,Pidx,vStr) ;
      Printer.canvas.TextOut(0,Pidx,chr($96)+chr($97)) ;
      pidx:=pidx+h;
   end;

  end;
  if T='3' then
   vStr:=vStr+LBrush(TimeToStr(Time),w) ;
  if T='4' then        //nombre operador
   vStr:=vStr+LBrush(noperador,w) ;
  if T='5' then        //nombre operador
   vStr:=vStr+LBrush(nlocal,w) ;
  if T='6' then  begin       //tipo de pago
   squery:='select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
   +' and t.factor<>6 and t.factor<>5 and '
   +' f.id_mesa='+IntToStr(id_mesa);
   PQuery(ModuloBD.qvacia3,squery,'o','ImprimeDocto:seleccionando Neto parcial');
   while not ModuloBD.qvacia3.eof do begin
    tp:=ModuloBD.qvacia3.fieldbyname('tipo_pago').asString;
    smonto:=ModuloBD.qvacia3.fieldbyname('Monto').asfloat;
    vStr:=vStr+tp;
    ModuloBD.qvacia3.next;
   end;
  end;

  if T='b' then
   vStr:=vStr+LBrush(Nombre,w) ;
  if T='c' then
   vStr:=vStr+LBrush(Comuna,w) ;
  if T='d' then
  vStr:=vStr+LBrush(Direccion,w);
  if T='e' then
    vStr:=vStr+LBrush(Telefono,w) ;
  if T='f' then
   vStr:=vStr+LBrush(DiaFiscalR,w) ;
  if T='g' then
   vStr:=vStr+LBrush(Giro,w) ;
  if T='h' then
    vStr:=vStr+LBrush(IntToStr(NMesa),w) ;
{  if T='i' then
    Printer.canvas.TextOut(dx,dy,IntToStr(Codigo)) ;}
  if T='j' then
    vStr:=vStr+LBrush(Ciudad,w) ;
  if T='k' then
    vStr:=vStr+LBrush(intToStr(nrodocto),w) ;
// l: impresion de glosas
// m: nro de items a imprimir
  if T='o' then
      vStr:=vStr+RBrush(format('%15m',[Consumo]),w) ;
// p: precio unit
  if T='q' then
    vStr:=vStr+LBrush(intToStr(id_mesa),w) ;
  if T='r' then
    vStr:=vStr+LBrush(RutMask.text,w) ;
// s: descripcion
// t: total
  if T='v' then
    vStr:=vStr+fill(' ',w);
  if T='w' then
    vStr:=vStr+RBrush(format('%15m',[Consumo-Round(Consumo/((100+gIVA)/100))]),w) ;
  if T='n' then
    vStr:=vStr+RBrush(format('%15m',[Neto]),w) ;
  if T='x' then
    vStr:=vStr+LBrush(Desc,w) ;
  if T='z' then
    vStr:=vStr+LBrush(MontoPalabras(consumo),w) ;
  if T='l' then  begin //GLOSA
      lines:=0;
      //X de Precio Unit
      xpu:=-1;
      xtot:=-1;
      xcant:=-1;
      ModuloBD.qVacia2.sql.CleaR;
      ModuloBD.qVacia2.sql.Add('select x,y from campo_documento where id_documento='
       + IntToStr(id_docto)+' and tipo="p"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then begin
        xpu:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
        PNeto:=ModuloBD.qVacia2.fieldbyname('x').asInteger;
      end;
      ModuloBD.qVacia2.close;
      //X de Total
      ModuloBD.qVacia2.sql.Clear;
      ModuloBD.qVacia2.sql.Add('select x from campo_documento where id_documento='
        + IntToStr(id_docto)+' and tipo="t"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then begin
        xtot:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
      end;
      ModuloBD.qVacia2.close;
      //X CANTIDAD
      ModuloBD.qVacia2.sql.Clear;
      ModuloBD.qVacia2.sql.Add('select x,w from campo_documento where id_documento='
      + IntToStr(id_docto)+' and tipo="a"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then  begin
        xcant:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
        wcant:=ModuloBD.qVacia2.fieldbyname('w').asInteger;
      end;
      ModuloBD.qVacia2.close;
      squery:='select * from detalle_docto_cliente where id_mesa='
        +IntToStr(id_mesa)+' and id_tipoDocto='
        +IntToStr(id_docto)+' and Ndoc='
        +IntToStr(ndoc);
      PQuery(ModuloBD.qvacia2,squery,'o','ImprimeDocto:seleccionando items de docto');
      if (NItems<=1) then begin //DOCUMENTOS SIN DETALLE
        case dx of
        1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL
            if (xcant<>-1) then
              vStr:=LBrush(Format('%d',[invitados]),w);
            if (Comentario='') then Comentario:='CONSUMO ';
              vStr:=vStr+LBrush(Comentario,w);
            if (xpu<>-1) then
              vStr:=vStr+RBrush(Format('%15m',[Consumo/invitados]),w);
            if (xtot<>-1) then
              vStr:=vStr+RBrush(Format('%15m',[Consumo]),w);
            Printer.canvas.TextOut(0,Pidx,vStr) ;
            Printer.canvas.TextOut(0,Pidx,chr($96)+chr($97)) ;
            vStr:='';
            Pidx:=PIdx+h;
           end
        end;
      end
      else begin
        while ((Not ModuloBD.qvacia2.eof ) and (Nitems<>1)) do
        begin
          lines:=lines+1;
         // imprimir consumo detallado en guia nro y precio unit y precio total
          cantidad:=ModuloBD.qvacia2.fieldbyname('cantidad').asfloat;
          Desc_prod:=ModuloBD.qvacia2.fieldbyname('desc_prod').asString;
          if (PNeto>=1) then
            PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat
          else PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat*((100+gIVA)/100);
          //showmessage('entre');
          Case dx of
          1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL
               If (frac(cantidad) <> 0) then
                 vStr:=vStr+RBrush(Format('%6.2f ',[cantidad]),wcant)
               else
                 vStr:=vStr+RBrush(Format('%6.0f ',[cantidad]),wcant);

               vStr:=vStr+'  ';
               //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
               vStr:=vStr+LBrush(Format('%-s',[Desc_prod]),w);
              if (xpu<>-1) then begin
               vStr:=vStr+RBrush(Format('%15m',[Punit]),9);
               vStr:=vStr+'  ';
               end;
              if (xtot<>-1) then
               vStr:=vStr+RBrush(Format('%15m',[Punit*cantidad]),9);
               vStr:=vStr+'  ';
               Printer.canvas.TextOut(0,Pidx,vStr) ;
               Printer.canvas.TextOut(0,Pidx,chr($96)+chr($97)) ;
              vStr:='';
              Pidx:=PIdx+h;
             end;
          2: begin //ORDENAMIENTO DESCP CANT PRECIO TOTAL
               //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
               vStr:=vStr+LBrush(Format('%-s',[Desc_prod]),w);
               vStr:=vStr+'  ';
               If (frac(cantidad) <> 0) then
                 vStr:=vStr+RBrush(Format('%6.2f ',[cantidad]),wcant)
               else
                 vStr:=vStr+RBrush(Format('%6.0f ',[cantidad]),wcant);

               if (xpu<>-1) then begin
                 vStr:=vStr+RBrush(Format('%15m',[Punit]),9);
                 vStr:=vStr+'  ';
               end;
               if (xtot<>-1) then
                 vStr:=vStr+RBrush(Format('%15m',[Punit*cantidad]),9);
               vStr:=vStr+' ';
               Printer.canvas.TextOut(0,Pidx,vStr) ;
               Printer.canvas.TextOut(0,Pidx,chr($96)+chr($97)) ;
               Pidx:=PIdx+h;
               vStr:='';
               end;
          end;

          ModuloBD.qvacia2.next;
        end;
        for i:=1 to nitems-lines do
            Printer.canvas.TextOut(0,Pidx,vStr) ;
            Printer.canvas.TextOut(0,Pidx,chr($96)+chr($97)) ;
            Pidx:=PIdx+h;
        end //else

       end;
       Next;
      end; //  fin while encabezado


  printer.enddoc;
  end;
  end
  else begin  //impresion via DRIVER y coordenadas (x,y)
   //showmessage('x=4');
  sql.clear;
  sql.add('select max(x) as mx from campo_documento where id_documento='+intToStr(id_docto));
  open;
  if (fieldbyname('mx').asInteger>Printer.canvas.Font.PixelsPerInch ) then
    xx:=1; //para hacerlo compatible con la antigua manera de configurar

  {Cm:=1;
  yy:=20;}
  //RECUPERO DATOS X,Y DE DOCUMENTO
  sql.clear;
  sql.add('Select x,y,tipo,descripcion from Campo_documento where id_documento='
    +IntToStr(id_docto)+' order by y,x,tipo');
  open;

  printer.BeginDoc;
  Printer.canvas.font.size:=10;
  Printer.canvas.font.name:=Printer.fonts[0];

  xx:=Round(Printer.PageWidth/Printer.canvas.Font.PixelsPerInch );
  yy:=Round(Printer.canvas.Font.Height*-1);


  ModuloBD.qVacia2.close;

  while not eof do begin
  T:=fieldbyname('tipo').asString;
  Desc:=fieldbyname('Descripcion').asString;

  dx:=fieldbyname('x').asInteger*xx;
  dy:=fieldbyname('y').asInteger*yy;
//  showmessage(t+','+IntToStr(dx)+','+IntToStr(dy));
  if T='0' then
   Printer.canvas.TextOut(dx,dy,TimeToStr(Time)) ;
  if T='3' then
   Printer.canvas.TextOut(dx,dy,TimeToStr(Time)) ;
  if T='4' then        //nombre operador
   Printer.canvas.TextOut(dx,dy,noperador) ;
  if T='5' then        //nombre operador
   Printer.canvas.TextOut(dx,dy,nlocal) ;
  if T='6' then  begin       //tipo de pago
   squery:='select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
   +' and t.factor<>6 and t.factor<>5 and '
   +' f.id_mesa='+IntToStr(id_mesa);
   PQuery(ModuloBD.qvacia3,squery,'o','ImprimeDocto:seleccionando Neto parcial');
   vStr:='';
   while not ModuloBD.qvacia3.eof do begin
    tp:=ModuloBD.qvacia3.fieldbyname('tipo_pago').asString;
    smonto:=ModuloBD.qvacia3.fieldbyname('Monto').asFloat;
    vStr:=vStr+tp;
    ModuloBD.qvacia3.next;
   end;
   Printer.canvas.TextOut(dx,dy,vStr) ;
  end;

  if T='b' then
   Printer.canvas.TextOut(dx,dy,Nombre) ;
  if T='c' then
    Printer.canvas.TextOut(dx,dy,Comuna) ;
  if T='d' then
   Printer.canvas.TextOut(dx,dy,Direccion) ;
  if T='e' then
   Printer.Canvas.TextOut(dx,dy,Telefono) ;
  if T='f' then
   Printer.Canvas.TextOut(dx,dy,DiaFiscalR) ;
  if T='g' then
    Printer.canvas.TextOut(dx,dy,Giro) ;
  if T='h' then
    Printer.canvas.TextOut(dx,dy,IntToStr(Nmesa)) ;
{  if T='i' then
    Printer.canvas.TextOut(dx,dy,IntToStr(Codigo)) ;}
  if T='j' then
    Printer.canvas.TextOut(dx,dy,Ciudad) ;
  if T='k' then
   Printer.canvas.TextOut(dx,dy,Format('%-15d',[nrodocto]));
// l: impresion de glosas
// m: nro de items a imprimir
  if T='n' then
   Printer.canvas.TextOut(dx,dy,format('%15m',[Consumo-Round(Consumo/((100+gIVA)/100))]));
  if T='o' then
   Printer.canvas.TextOut(dx,dy,Format('%15m',[Consumo]));
// p: precio unit
  if T='q' then
   Printer.canvas.TextOut(dx,dy,Format('%-15d',[id_mesa]));
  if T='r' then
   Printer.canvas.TextOut(dx,dy,RutMask.text) ;
// s: descripcion
// t: total
  if T='w' then
   Printer.canvas.TextOut(dx,dy,format('%15m',[Consumo-Round(Consumo/((100+gIVA)/100))]));
//  if T='w' then
//   Printer.canvas.TextOut(dx,dy,format('%15m',[Neto]));
  if T='x' then
   Printer.canvas.TextOut(dx,dy,Format('%-40s',[Desc]));
  if T='z' then
    Printer.canvas.TextOut(dx,dy,format('%-60s',[MontoPalabras(consumo)]));


  if T='l' then  begin //GLOSA
      i:=1;
      //X de Precio Unit
      xpu:=-1;
      xtot:=-1;
      xcant:=-1;
      ModuloBD.qVacia2.sql.CleaR;
      ModuloBD.qVacia2.sql.Add('select x,y from campo_documento where id_documento='
       + IntToStr(id_docto)+' and tipo="p"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then begin
        xpu:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
        PNeto:=ModuloBD.qVacia2.fieldbyname('y').asInteger;
      end;
      ModuloBD.qVacia2.close;
      //X de Total
      ModuloBD.qVacia2.sql.Clear;
      ModuloBD.qVacia2.sql.Add('select x from campo_documento where id_documento='
        + IntToStr(id_docto)+' and tipo="t"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then begin
        xtot:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
      end;
      ModuloBD.qVacia2.close;
      //X CANTIDAD
      ModuloBD.qVacia2.sql.Clear;
      ModuloBD.qVacia2.sql.Add('select x from campo_documento where id_documento='
      + IntToStr(id_docto)+' and tipo="a"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then  begin
        xcant:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
      end;
      ModuloBD.qVacia2.close;
      squery:='select * from detalle_docto_cliente where id_mesa='
        +IntToStr(id_mesa)+' and id_tipoDocto='
        +IntToStr(id_docto)+' and Ndoc='
        +IntToStr(ndoc);
      PQuery(ModuloBD.qvacia2,squery,'o','ImprimeDocto:seleccionando items de docto');
      if (NItems<=1) then begin //DOCUMENTOS SIN DETALLE
        if (xpu<>-1) then
        Printer.Canvas.TextOut(xpu,dy+yy*i,Format('%15m',[Consumo/invitados]));
        if (xtot<>-1) then
        Printer.Canvas.TextOut(xtot,dy+yy*i,Format('%15m',[Consumo]));
        if (xcant<>-1) then
        Printer.Canvas.TextOut(xcant,dy+yy*i,Format('%d',[invitados]));
        if (Comentario='') then Comentario:='CONSUMO ';
        Printer.Canvas.TextOut(dx,dy+yy*i,Comentario);
      end
      else
        while ((Not ModuloBD.qvacia2.eof ) and (Nitems<>1)) do
        begin
         // imprimir consumo detallado en guia nro y precio unit y precio total
          cantidad:=ModuloBD.qvacia2.fieldbyname('cantidad').asfloat;
          Desc_prod:=ModuloBD.qvacia2.fieldbyname('desc_prod').asString;

          if (PNeto>=1) then
            PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat
          else
            PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat*((100+gIVA)/100);


          If (frac(cantidad) <> 0) then
            Printer.Canvas.TextOut(xcant,dy+yy*i,Format('%6.2f',[cantidad]))
          else
            Printer.Canvas.TextOut(xcant,dy+yy*i,Format('%6.0f',[cantidad]));

          Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
          Printer.Canvas.TextOut(dx,dy+yy*i,Format('%-s',[Desc_prod]));
          if (xpu<>-1) then
          Printer.Canvas.TextOut(xpu,dy+yy*i,Format('%15m',[Punit]));
          if (xtot<>-1) then
          Printer.Canvas.TextOut(xtot,dy+yy*i,Format('%15m',[Punit*Cantidad]));
          ModuloBD.qvacia2.next;
          i:=i+1;
        end;


       end;
       Next;
      end; //  fin while encabezado
    printer.EndDoc;
    end;   // fin while glosa
    end;
end; // fin procedure


Function ImprimeDoctoGuiaTransferencia(id_cliente,id_docto,Ndoc,NRows,invitados,Id_mesa,Nmesa:integer;
         Consumo:real;Comentario:string):Boolean;
var
wcant,w,nroitemmax,nroitem,i,j,valor,nrodocto,flag,k:integer;
h,lines,pu,pt,cod,cant,des,x,nrolineas,dx,dy, resto:integer;
sql,T,desc,desc_prod,squery,nlocal,tp,s,dd_prod:String;
fecha: tdatetime;
Nitems,AnchoGlosa,ancho, cm,xx,dyy,yy,xpu,xcant,xtot,PtrIndex:integer;
PUnit,cantidad,Total,Pneto,Neto,iva,smonto,impuesto2:real;
C:char;
RutMask:TMaskEdit;
DiaFiscal,Nombre,MontoStr,PrinterName,direccion,rut,giro,
vStr,comuna,ciudad,telefono,noperador:string;
Pidx,id_operador:integer;
vPrinting:boolean;
puerto:string;


begin
  Nitems:=1;
  With ModuloBD.QVacia do begin
    //RECUPERO DATOS CLIENTE
    if (id_cliente<>-1) then begin
      sql.clear;
      sql.add('select * from Clientes where id_cliente='+intToStr(id_cliente));
      open;
      Nombre:=fieldbyname('Nombre').asString;
      Direccion:=fieldbyname('Direccion').asString;
      Rut:=fieldbyname('rut').asString+fieldbyname('dv').asString;
      if (length(rut)<9) then rut:='0'+rut;
      Rutmask:=TMaskEdit.create(application);
      Rutmask.text:=rut;
      Rutmask.editMask:='99.999.999-C';
      Giro:=fieldbyname('Actividad').asString;
      Comuna:=fieldbyname('Comuna').asString;
      Ciudad:=fieldbyname('Ciudad').asString;
      Telefono:=fieldbyname('Telefono_casa').asString;
      close;
    end
    else id_cliente:=0;

    //RECUPERO DATOS DE LA MESA
    sql.clear;
    sql.add('Select ndoc,creador from Mesa where id_mesa='
      +IntToStr(id_mesa));
    open;

    if trim(fieldbyname('ndoc').asstring) ='' then
      nrodocto:=0
    else
      nrodocto:=fieldbyname('ndoc').asInteger;

    id_operador:=fieldbyname('creador').asInteger;
    close;

    sql.clear;
    sql.add('Select nombre from operador where id_operador='
      +IntToStr(id_operador));
    open;
    noperador:=fieldbyname('nombre').asstring;

    Neto:=Round(Consumo/((100+gIVA)/100));
    IVA:=Consumo-Neto;

    //EXTRAER CONSUMO PARCILA DE ACUERDO A DOCUMENTO
    squery:='select Sum(PrecioUnit*cantidad) as Neto from detalle_docto_cliente where id_mesa='
      +IntToStr(id_mesa)+' and id_tipoDocto='
      +IntToStr(id_docto)+' and Ndoc='
      +IntToStr(ndoc);
    PQuery(ModuloBD.qvacia2,squery,'o','ImprimeDocto:seleccionando Neto parcial');
    if (ModuloBD.qvacia2.fieldbyname('Neto').asString<>'') then begin
      Neto:=ModuloBD.qvacia2.fieldbyname('Neto').asFloat;
      Consumo:=Round(Neto*((100+gIVA)/100));
      IVA:=Consumo-Neto;
      nrodocto:=ndoc;
    end;

    if (Consumo<=0) then begin Consumo:=0; end;

    SetDocto_cliente(id_cliente,id_mesa,id_Docto,ndoc,consumo);

    //IMPUESTO 2
    s:='select sum(dc.preciounit * dc.cantidad * ((a.impuesto2/100)+1)) as NetoImpuesto2 '
       +' from detalle_docto_cliente dc, articulo a where dc.id_mesa='+IntToStr(id_mesa)
       +' and dc.id_articulo=a.id_articulo and dc.ndoc='+IntToStr(ndoc); 
    PQuery(ModuloBD.qvacia2,s,'o','Obteniendo Impuesto2');
    if (ModuloBD.qvacia2.fieldbyname('NetoImpuesto2').asString<>'') then begin
        Impuesto2:=ModuloBD.qvacia2.fieldbyname('NetoImpuesto2').asfloat - Neto;
        Consumo:=Consumo + Impuesto2;
    end;

    squery:='select nombre from conf_sistema';
    PQuery(ModuloBD.qvacia3,squery,'o','ImprimeDocto:seleccionando Neto parcial');
    nlocal:=ModuloBD.qvacia3.fieldbyname('nombre').asString;
    ModuloBD.qvacia3.close;

    //NUMERO ITEMS
    ModuloBD.qVacia2.sql.Clear;
    ModuloBD.qVacia2.sql.Add('select x,y from campo_documento where id_documento='
    + IntToStr(id_docto)+' and tipo="m"');
    ModuloBD.qVacia2.open;
    NItems:=ModuloBD.qVacia2.fieldbyname('x').asInteger;
    if (ModuloBD.qVacia2.fieldbyname('y').asInteger>0) then
    AnchoGLosa:=ModuloBD.qVacia2.fieldbyname('y').asInteger
    else AnchoGlosa:=20;

    ModuloBD.QVacia.sql.clear;
    ModuloBD.QVacia.sql.add('select x,y,descripcion from campo_documento where (tipo="1") and id_documento='+intToStr(id_docto));
    ModuloBD.QVacia.open;


    //--------------------------------------------------------------------------------------------
    //IMPRESION DIRECTA AL PUERTO
    if (ModuloBD.QVacia.fieldbyname('x').asString='4') then begin
      puerto:=ModuloBD.QVacia.fieldbyname('descripcion').asString;
      If trim(puerto)='' then puerto:='lpt1';

      ModuloBD.QVacia.sql.clear;
      ModuloBD.QVacia.sql.add('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='+IntToStr(id_docto)+' order by y,x,tipo');
      ModuloBD.QVacia.open;

      ImprimeDirecto(puerto, chr(27)+chr(33));
      ImprimeDirecto(puerto, chr(27)+'g');
      ImprimeDirecto(puerto, chr(13));

      //ImprimeDocto(id_cliente,id_docto,Ndoc,NRows,invitados,Id_mesa,Nmesa:integer;Consumo:real;Comentario:string):Boolean;
      while not ModuloBD.QVacia.eof do begin
        T:=fieldbyname('tipo').asString;
        Desc:=fieldbyname('Descripcion').asString;
        dx:=fieldbyname('x').asInteger;
        dy:=fieldbyname('y').asInteger;
        w:=fieldbyname('w').asInteger;

        if T='0' then begin
          ImprimeDirecto(puerto, chr(13) + chr(10));
          for i:=1 to w do ImprimeDirecto(puerto, chr(13) + chr(10));
        end;
        if T='3' then ImprimeDirecto(puerto,AlinearTexto(0,w,TimeToStr(Time))); // hora
        if T='4' then ImprimeDirecto(puerto,AlinearTexto(0,w,noperador));       //nombre operador
        if T='5' then ImprimeDirecto(puerto,AlinearTexto(0,w,nLocal));          //nombre local

        if T='6' then  begin       //tipo de pago
          squery:='select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
                +' and t.factor<>6 and t.factor<>5 and '
                +' f.id_mesa='+IntToStr(id_mesa);
          PQuery(ModuloBD.qvacia3,squery,'o','ImprimeDocto:seleccionando Neto parcial');
          while not ModuloBD.qvacia3.eof do begin
            tp:=ModuloBD.qvacia3.fieldbyname('tipo_pago').asString;
            smonto:=ModuloBD.qvacia3.fieldbyname('Monto').asfloat;
            ImprimeDirecto(puerto,AlinearTexto(0,w,tp));
            ModuloBD.qvacia3.next;
          end;
        end;

        if T='7' then ImprimeDirecto(puerto,AlinearTexto(1,w,format('%15m',[impuesto2]))); //IMPUESTO2        


        if T='b' then ImprimeDirecto(puerto,AlinearTexto(0,w,Nombre));  // alineacion: 0=izquierda  1=derecha
        if T='c' then ImprimeDirecto(puerto,AlinearTexto(0,w,Comuna));
        if T='d' then ImprimeDirecto(puerto,AlinearTexto(0,w,Direccion));
        if T='e' then ImprimeDirecto(puerto,AlinearTexto(0,w,Telefono));
        if T='f' then ImprimeDirecto(puerto,AlinearTexto(0,w,DiaFiscalR));
        if T='g' then ImprimeDirecto(puerto,AlinearTexto(0,w,Giro));
        if T='h' then ImprimeDirecto(puerto,AlinearTexto(0,w,IntToStr(NMesa)));
        if T='j' then ImprimeDirecto(puerto,AlinearTexto(0,w,Ciudad));
        if T='k' then ImprimeDirecto(puerto,AlinearTexto(0,w,intToStr(nrodocto)));
        if T='o' then ImprimeDirecto(puerto,AlinearTexto(1,w,format('%15m',[Consumo])));
        if T='q' then ImprimeDirecto(puerto,AlinearTexto(0,w,intToStr(id_mesa)));
        if T='r' then ImprimeDirecto(puerto,AlinearTexto(0,w,RutMask.text));
        if T='v' then ImprimeDirecto(puerto,' ');
        if T='w' then ImprimeDirecto(puerto,AlinearTexto(1,w,format('%15m',[IVA])));
        if T='n' then ImprimeDirecto(puerto,AlinearTexto(1,w,format('%15m',[Neto])));
        if T='x' then ImprimeDirecto(puerto,AlinearTexto(0,w,Desc));
        if T='z' then ImprimeDirecto(puerto,AlinearTexto(0,w,MontoPalabras(consumo)));

        if T='l' then  begin //GLOSA
          lines:=0;
          //X de Precio Unit
          xpu:=-1;
          xtot:=-1;
          xcant:=-1;
          ModuloBD.qVacia2.sql.CleaR;
          ModuloBD.qVacia2.sql.Add('select x,y from campo_documento where id_documento='
           + IntToStr(id_docto)+' and tipo="p"');
          ModuloBD.qVacia2.open;
          if not ModuloBD.qVacia2.eof then begin
            xpu:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
            PNeto:=ModuloBD.qVacia2.fieldbyname('x').asInteger;
          end;
          ModuloBD.qVacia2.close;
          //X de Total
          ModuloBD.qVacia2.sql.Clear;
          ModuloBD.qVacia2.sql.Add('select x from campo_documento where id_documento='
            + IntToStr(id_docto)+' and tipo="t"');
          ModuloBD.qVacia2.open;
          if not ModuloBD.qVacia2.eof then begin
            xtot:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
          end;
          ModuloBD.qVacia2.close;
          //X CANTIDAD
          ModuloBD.qVacia2.sql.Clear;
          ModuloBD.qVacia2.sql.Add('select x,w from campo_documento where id_documento='
          + IntToStr(id_docto)+' and tipo="a"');
          ModuloBD.qVacia2.open;
          if not ModuloBD.qVacia2.eof then  begin
            xcant:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
            wcant:=ModuloBD.qVacia2.fieldbyname('w').asInteger;
          end;
          ModuloBD.qVacia2.close;
          squery:='select * from detalle_docto_cliente where id_mesa='
            +IntToStr(id_mesa)+' and id_tipoDocto='
            +IntToStr(id_docto)+' and Ndoc='
            +IntToStr(ndoc);
          PQuery(ModuloBD.qvacia2,squery,'o','ImprimeDocto:seleccionando items de docto');
          if (NItems<=1) then begin //DOCUMENTOS SIN DETALLE
            case dx of
             1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL
                  lines:=lines+1;
                  if (xcant<>-1) then ImprimeDirecto(puerto,AlinearTexto(0,w,Format('%d',[invitados])));
                  //Prn(LBrush(Format('%d',[invitados]),w));
                  if (Comentario='') then Comentario:='CONSUMO ';
                  //Prn(LBrush(Comentario,w));
                  ImprimeDirecto(puerto,AlinearTexto(0,w,Comentario));
                  if (xpu<>-1) then ImprimeDirecto(puerto,AlinearTexto(1,w,Format('%15m',[Consumo/invitados])));
                  //Prn(RBrush(Format('%15m',[Consumo/invitados]),w));
                  if (xtot<>-1) then ImprimeDirecto(puerto,AlinearTexto(1,w,Format('%15m',[Consumo])));
                  //Prn(RBrush(Format('%15m',[Consumo]),w));
                  //Prn('  ');
                  ImprimeDirecto(puerto,'  ');
                end
            end;
          end
          else begin
            while ((Not ModuloBD.qvacia2.eof ) and (Nitems<>1)) do
            begin
              lines:=lines+1;
              // imprimir consumo detallado en guia nro y precio unit y precio total
              ModuloBD.qVacia3.close;
              ModuloBD.qVacia3.sql.Clear;
              ModuloBD.qVacia3.sql.Add('select w from campo_documento where id_documento='
              + IntToStr(id_docto)+' and tipo="l"');
              ModuloBD.qVacia3.open;
              if not ModuloBD.qVacia3.eof then  begin
                ancho:=ModuloBD.qVacia3.fieldbyname('w').asInteger;
              end;
              ModuloBD.qVacia3.close;

              cantidad:=ModuloBD.qvacia2.fieldbyname('cantidad').asFloat;
              dd_prod:='(COD: '+Trim(ModuloBD.qvacia2.fieldbyname('id_articulo').asString)+') '
                       +trim(ModuloBD.qvacia2.fieldbyname('desc_prod').asString);
              Desc_prod:=copy(dd_prod,0,ancho);

              //--------------------------
              if (PNeto>=1) then PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat
              else PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat*((100+gIVA)/100);
              Case dx of
               1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL
                    ImprimeDirecto(puerto,StringOfChar(' ',wcant));  //margen

                    If (frac(cantidad) <> 0) then
                      ImprimeDirecto(puerto, AlinearTexto(1,wcant,Format('%6.2f ',[cantidad])))
                    else
                      ImprimeDirecto(puerto, AlinearTexto(1,wcant,Format('%6.0f ',[cantidad])));
                    //Prn(RBrush(Format('%6.2f ',[cantidad]),wcant));
                    //ImprimeDirecto(puerto,chr(13)+chr(10));
                    ImprimeDirecto(puerto,' ');
                    //Prn('  ');
                    //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
                    ImprimeDirecto(puerto,AlinearTexto(0,w,Format('%-s',[Desc_prod])));
                    //Prn(LBrush(Format('%-s',[Desc_prod]),w));
                    if (xpu<>-1) then begin
                      ImprimeDirecto(puerto,AlinearTexto(1,9,Format('%15m',[Punit])));
                      //Prn(RBrush(Format('%15m',[Punit]),9));
                      ImprimeDirecto(puerto,' ');
                      //Prn('  ');
                    end;
                    if (xtot<>-1) then ImprimeDirecto(puerto,AlinearTexto(1,9,Format('%15m',[Punit*cantidad])));
                    //Prn(RBrush(Format('%15m',[Punit*cantidad]),9));
                    ImprimeDirecto(puerto,chr(13)+chr(10));
                    //Prnln(' ');
                  end;
               2: begin //ORDENAMIENTO DESCP CANT PRECIO TOTAL
                    //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
                    //Prn(LBrush(Format('%-s',[Desc_prod]),w));
                    ImprimeDirecto(puerto,StringOfChar(' ',wcant));  //margen

                    ImprimeDirecto(puerto,AlinearTexto(0,w,Format('%-s',[Desc_prod])));
                    //Prn('  ');
                    // ImprimeDirecto(puerto,chr(13)+chr(10));
                    ImprimeDirecto(puerto,' ');
                    //Prn(RBrush(Format('%6.2f ',[cantidad]),wcant));
                    If (frac(cantidad) <> 0) then
                      ImprimeDirecto(puerto,AlinearTexto(1,wcant,Format('%6.2f ',[cantidad])))
                    else
                      ImprimeDirecto(puerto,AlinearTexto(1,wcant,Format('%6.0f ',[cantidad])));

                    if (xpu<>-1) then begin
                      ImprimeDirecto(puerto,AlinearTexto(1,w,Format('%15m',[Punit])));
                      //Prn(RBrush(Format('%15m',[Punit]),9));
                      ImprimeDirecto(puerto,' ');
                      //Prn('  ');
                    end;
                                                                 //Prn(RBrush(Format('%15m',[Punit*cantidad]),9));
                    if (xtot<>-1) then ImprimeDirecto(puerto,AlinearTexto(1,9,Format('%15m',[Punit*cantidad])));
                    ImprimeDirecto(puerto,chr(13)+chr(10));   //Prnln(' ');
                  end;
              end;
              ModuloBD.qvacia2.next;
            end;
          end;

          for i:=1 to nitems-lines do
            ImprimeDirecto(puerto,chr(13)+chr(10));   //Prnln(' ');

        end; //del tipo L (detalle de productos)

        ModuloBD.QVacia.next;

      end; // del while

      exit;
    end;  // del tipo 4, impresion directa al puerto

    //--------------------------------------------------------------------------------------------



  //RECUPERO DATOS IMPRESORA
  sql.clear;
  sql.add('select * from Tipo_docto where id_tipodocto='+intToStr(id_docto));
  open;

  PrinterName:='';
  k:=1;
  While (k <= length(fieldbyname('Documento').asString)) and (fieldbyname('Documento').asString[k]<>'-') do begin
    PrinterName:=PrinterName+fieldbyname('Documento').asString[k];
    k:=k+1;
  end;
  close;
  PtrIndex:=LocalPrintIdx(PrinterName);
  If (PtrIndex<>-100) then
  Printer.printerindex:=PtrIndex
  else begin
     //Showmessage('Error: Impresora '+uppercase(PrinterName)+' no configurada');
     exit;
  end;
  //Printer.printerindex:=-1;

  vPrinting:=Printer.printing;
  while vPrinting do begin
     vPrinting:=Printer.printing;
  end;


  ModuloBD.QVacia.sql.clear;
  ModuloBD.QVacia.sql.add('select x,y,descripcion from campo_documento where (tipo="1") and id_documento='+intToStr(id_docto));
  ModuloBD.QVacia.open;

  //IMPRESION DIRECTA O CON DRIVER
if (NOT ModuloBD.QVacia.EOF) then begin
  //LPT1 X='' o X=1
  if (ModuloBD.QVacia.fieldbyname('y').asString<>'') then begin
    h:=ModuloBD.QVacia.fieldbyname('y').asInteger;
  end
  else h:=10;
  if (ModuloBD.QVacia.fieldbyname('x').asString='') or (ModuloBD.QVacia.fieldbyname('x').asString='1') then begin
  //RECUPERO DATOS X,Y DE DOCUMENTO
  sql.clear;
  sql.add('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='
    +IntToStr(id_docto)+' order by y,x,tipo');
  open;

  ModuloBD.qVacia2.close;
  BeginPrn;
  while not eof do begin
  T:=fieldbyname('tipo').asString;
  Desc:=fieldbyname('Descripcion').asString;
  dx:=fieldbyname('x').asInteger;
  dy:=fieldbyname('y').asInteger;
  w:=fieldbyname('w').asInteger;
  if T='0' then begin
    Prnln(' ');
    for i:=1 to w do Prnln(' ');
  end;
  if T='3' then
   Prn(LBrush(TimeToStr(Time),w)) ;
  if T='4' then        //nombre operador
   Prn(LBrush(noperador,w)) ;
  if T='5' then        //Nombre local
   Prn(LBrush(nLocal,w)) ;
  if T='6' then  begin       //tipo de pago
   squery:='select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
   +' and t.factor<>6 and t.factor<>5 and '
   +' f.id_mesa='+IntToStr(id_mesa);
   PQuery(ModuloBD.qvacia3,squery,'o','ImprimeDocto:seleccionando Neto parcial');
   while not ModuloBD.qvacia3.eof do begin
    tp:=ModuloBD.qvacia3.fieldbyname('tipo_pago').asString;
    smonto:=ModuloBD.qvacia3.fieldbyname('Monto').asfloat;
    Prn(tp) ;
    ModuloBD.qvacia3.next;
   end;
  end;

  if T='b' then
   Prn(LBrush(Nombre,w)) ;
  if T='c' then
   Prn(LBrush(Comuna,w)) ;
  if T='d' then
  Prn(LBrush(Direccion,w)) ;
  if T='e' then
    Prn(LBrush(Telefono,w)) ;
  if T='f' then
   Prn(LBrush(DiaFiscalR,w)) ;
  if T='g' then
   Prn(LBrush(Giro,w)) ;
  if T='h' then
    Prn(LBrush(IntToStr(NMesa),w)) ;
{  if T='i' then
    Printer.canvas.TextOut(dx,dy,IntToStr(Codigo)) ;}
  if T='j' then
    Prn(LBrush(Ciudad,w)) ;
  if T='k' then
    Prn(LBrush(intToStr(nrodocto),w)) ;
// l: impresion de glosas
// m: nro de items a imprimir
  if T='o' then
      Prn(RBrush(format('%15m',[Consumo]),w)) ;
// p: precio unit
  if T='q' then
    Prn(LBrush(intToStr(id_mesa),w)) ;
  if T='r' then
    Prn(LBrush(RutMask.text,w)) ;
// s: descripcion
// t: total
  if T='v' then
    Prn(fill(' ',w)) ;
  if T='w' then
    Prn(RBrush(format('%15m',[Consumo-Round(Consumo/((100+gIVA)/100))]),w)) ;
  if T='n' then
    Prn(RBrush(format('%15m',[Neto]),w)) ;
  if T='x' then
    Prn(LBrush(Desc,w)) ;
  if T='z' then
    Prn(LBrush(MontoPalabras(consumo),w)) ;
  if T='l' then  begin //GLOSA
      lines:=0;
      //X de Precio Unit
      xpu:=-1;
      xtot:=-1;
      xcant:=-1;
      ModuloBD.qVacia2.sql.CleaR;
      ModuloBD.qVacia2.sql.Add('select x,y from campo_documento where id_documento='
       + IntToStr(id_docto)+' and tipo="p"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then begin
        xpu:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
        PNeto:=ModuloBD.qVacia2.fieldbyname('x').asInteger;
      end;
      ModuloBD.qVacia2.close;
      //X de Total
      ModuloBD.qVacia2.sql.Clear;
      ModuloBD.qVacia2.sql.Add('select x from campo_documento where id_documento='
        + IntToStr(id_docto)+' and tipo="t"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then begin
        xtot:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
      end;
      ModuloBD.qVacia2.close;
      //X CANTIDAD
      ModuloBD.qVacia2.sql.Clear;
      ModuloBD.qVacia2.sql.Add('select x,w from campo_documento where id_documento='
      + IntToStr(id_docto)+' and tipo="a"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then  begin
        xcant:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
        wcant:=ModuloBD.qVacia2.fieldbyname('w').asInteger;
      end;
      ModuloBD.qVacia2.close;
      squery:='select * from detalle_docto_cliente where id_mesa='
        +IntToStr(id_mesa)+' and id_tipoDocto='
        +IntToStr(id_docto)+' and Ndoc='
        +IntToStr(ndoc);
      PQuery(ModuloBD.qvacia2,squery,'o','ImprimeDocto:seleccionando items de docto');
      if (NItems<=1) then begin //DOCUMENTOS SIN DETALLE
        case dx of
        1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL
            if (xcant<>-1) then
              Prn(LBrush(Format('%d',[invitados]),w));
            if (Comentario='') then Comentario:='CONSUMO ';
              Prn(LBrush(Comentario,w));
            if (xpu<>-1) then
              Prn(RBrush(Format('%15m',[Consumo/invitados]),w));
            if (xtot<>-1) then
              Prn(RBrush(Format('%15m',[Consumo]),w));
            Prnln(' ');
           end
        end;
      end
      else begin
        while ((Not ModuloBD.qvacia2.eof ) and (Nitems<>1)) do
        begin
          lines:=lines+1;
         // imprimir consumo detallado en guia nro y precio unit y precio total
          cantidad:=ModuloBD.qvacia2.fieldbyname('cantidad').asFloat;
          Desc_prod:=ModuloBD.qvacia2.fieldbyname('desc_prod').asString;
          if (PNeto>=1) then
            PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat
          else PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat*((100+gIVA)/100);
          Case dx of
          1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL      

               If (frac(cantidad) <> 0) then
                 Prn(RBrush(Format('%6.2f ',[cantidad]),wcant))
               else
                 Prn(RBrush(Format('%6.0f ',[cantidad]),wcant));

               Prn('  ');
               //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
               Prn(LBrush(Format('%-s',[Desc_prod]),w));
              if (xpu<>-1) then begin
               Prn(RBrush(Format('%15m',[Punit]),9));
               Prn('  ');
               end;
              if (xtot<>-1) then
               Prn(RBrush(Format('%15m',[Punit*cantidad]),9));
               Prnln(' ');
             end;
          2: begin //ORDENAMIENTO DESCP CANT PRECIO TOTAL
               //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
               Prn(LBrush(Format('%-s',[Desc_prod]),w));
               Prn('  ');
               If (frac(cantidad) <> 0) then
                 Prn(RBrush(Format('%6.2f ',[cantidad]),wcant))
               else
                 Prn(RBrush(Format('%6.0f ',[cantidad]),wcant));

               if (xpu<>-1) then begin
                 Prn(RBrush(Format('%15m',[Punit]),9));
                 Prn('  ');
               end;
               if (xtot<>-1) then
                 Prn(RBrush(Format('%15m',[Punit*cantidad]),9));
               Prnln(' ');
               end;
          end;

          ModuloBD.qvacia2.next;
        end;
        for i:=1 to nitems-lines do
           Prnln(' ');
        end //else

       end;
       Next;
      end; //  fin while encabezado


  EndPrn;
  end
  else
  if (ModuloBD.QVacia.fieldbyname('x').asString='2') then
   begin //VIA DRIVER CONSTRUYENDO STRINGS

    ModuloBD.QVacia3.sql.clear;
    ModuloBD.QVacia3.sql.add('select y from campo_documento where (tipo="1") and id_documento='+intToStr(id_docto));
    ModuloBD.QVacia3.open;
    h:=10;
    if (not ModuloBD.QVacia3.EOF) then
      if (ModuloBD.QVacia3.fieldbyname('y').asString<>'') then
        h:=ModuloBD.QVacia3.fieldbyname('y').asInteger;

  //RECUPERO DATOS X,Y DE DOCUMENTO

  sql.clear;
  sql.add('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='
    +IntToStr(id_docto)+' order by y,x,tipo');
  open;
  ModuloBD.qVacia2.close;
  //inter.printerindex:=7;
  //printer.printerindex:=-1;
  printer.BeginDoc;
  Printer.canvas.font.size:=10;
  Printer.canvas.font.name:=Printer.fonts[0];
  pidx:=0;

 // showmessage('x=2 '+printer.Printers[PtrIndex]+' ID:'+IntToStr(PtrIndex));
  while not eof do begin
  T:=fieldbyname('tipo').asString;
  Desc:=fieldbyname('Descripcion').asString;
  dx:=fieldbyname('x').asInteger;
  dy:=fieldbyname('y').asInteger;
  w:=fieldbyname('w').asInteger;
  if T='0' then begin
   //showmessage(vstr+' h='+IntToStr(h)+' PIDX= '+IntToStr(pidx));
   Printer.canvas.TextOut(0,Pidx,vStr) ;
   pidx:=pidx+h;
   VStr:='';
   for i:=1 to w do begin
      Printer.canvas.TextOut(0,Pidx,vStr) ;
      pidx:=pidx+h;
   end;

  end;
  if T='3' then
   vStr:=vStr+LBrush(TimeToStr(Time),w) ;
  if T='4' then        //nombre operador
   vStr:=vStr+LBrush(noperador,w) ;
  if T='5' then        //nombre operador
   vStr:=vStr+LBrush(nlocal,w) ;
  if T='6' then  begin       //tipo de pago
   squery:='select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
   +' and t.factor<>6 and t.factor<>5 and '
   +' f.id_mesa='+IntToStr(id_mesa);
   PQuery(ModuloBD.qvacia3,squery,'o','ImprimeDocto:seleccionando Neto parcial');
   while not ModuloBD.qvacia3.eof do begin
    tp:=ModuloBD.qvacia3.fieldbyname('tipo_pago').asString;
    smonto:=ModuloBD.qvacia3.fieldbyname('Monto').asfloat;
    vStr:=vStr+tp;
    ModuloBD.qvacia3.next;
   end;
  end;

  if T='b' then
   vStr:=vStr+LBrush(Nombre,w) ;
  if T='c' then
   vStr:=vStr+LBrush(Comuna,w) ;
  if T='d' then
  vStr:=vStr+LBrush(Direccion,w);
  if T='e' then
    vStr:=vStr+LBrush(Telefono,w) ;
  if T='f' then
   vStr:=vStr+LBrush(DiaFiscalR,w) ;
  if T='g' then
   vStr:=vStr+LBrush(Giro,w) ;
  if T='h' then
    vStr:=vStr+LBrush(IntToStr(NMesa),w) ;
{  if T='i' then
    Printer.canvas.TextOut(dx,dy,IntToStr(Codigo)) ;}
  if T='j' then
    vStr:=vStr+LBrush(Ciudad,w) ;
  if T='k' then
    vStr:=vStr+LBrush(intToStr(nrodocto),w) ;
// l: impresion de glosas
// m: nro de items a imprimir
  if T='o' then
      vStr:=vStr+RBrush(format('%15m',[Consumo]),w) ;
// p: precio unit
  if T='q' then
    vStr:=vStr+LBrush(intToStr(id_mesa),w) ;
  if T='r' then
    vStr:=vStr+LBrush(RutMask.text,w) ;
// s: descripcion
// t: total
  if T='v' then
    vStr:=vStr+fill(' ',w) ;
  if T='w' then
    vStr:=vStr+RBrush(format('%15m',[Consumo-Round(Consumo/((100+gIVA)/100))]),w) ;
  if T='n' then
    vStr:=vStr+RBrush(format('%15m',[Neto]),w) ;
  if T='x' then
    vStr:=vStr+LBrush(Desc,w) ;
  if T='z' then
    vStr:=vStr+LBrush(MontoPalabras(consumo),w) ;
  if T='l' then  begin //GLOSA
      lines:=0;
      //X de Precio Unit
      xpu:=-1;
      xtot:=-1;
      xcant:=-1;
      ModuloBD.qVacia2.sql.CleaR;
      ModuloBD.qVacia2.sql.Add('select x,y from campo_documento where id_documento='
       + IntToStr(id_docto)+' and tipo="p"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then begin
        xpu:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
        PNeto:=ModuloBD.qVacia2.fieldbyname('x').asInteger;
      end;
      ModuloBD.qVacia2.close;
      //X de Total
      ModuloBD.qVacia2.sql.Clear;
      ModuloBD.qVacia2.sql.Add('select x from campo_documento where id_documento='
        + IntToStr(id_docto)+' and tipo="t"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then begin
        xtot:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
      end;
      ModuloBD.qVacia2.close;
      //X CANTIDAD
      ModuloBD.qVacia2.sql.Clear;
      ModuloBD.qVacia2.sql.Add('select x,w from campo_documento where id_documento='
      + IntToStr(id_docto)+' and tipo="a"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then  begin
        xcant:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
        wcant:=ModuloBD.qVacia2.fieldbyname('w').asInteger;
      end;
      ModuloBD.qVacia2.close;
      squery:='select * from detalle_docto_cliente where id_mesa='
        +IntToStr(id_mesa)+' and id_tipoDocto='
        +IntToStr(id_docto)+' and Ndoc='
        +IntToStr(ndoc);
      PQuery(ModuloBD.qvacia2,squery,'o','ImprimeDocto:seleccionando items de docto');
      if (NItems<=1) then begin //DOCUMENTOS SIN DETALLE
        case dx of
        1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL
            if (xcant<>-1) then
              vStr:=LBrush(Format('%d',[invitados]),w);
            if (Comentario='') then Comentario:='CONSUMO ';
              vStr:=vStr+LBrush(Comentario,w);
            if (xpu<>-1) then
              vStr:=vStr+RBrush(Format('%15m',[Consumo/invitados]),w);
            if (xtot<>-1) then
              vStr:=vStr+RBrush(Format('%15m',[Consumo]),w);
            Printer.canvas.TextOut(0,Pidx,vStr) ;
            Printer.canvas.TextOut(0,Pidx,chr($96)+chr($97)) ;
            vStr:='';
            Pidx:=PIdx+h;
           end
        end;
      end
      else begin
        while ((Not ModuloBD.qvacia2.eof ) and (Nitems<>1)) do
        begin
          lines:=lines+1;
         // imprimir consumo detallado en guia nro y precio unit y precio total
          cantidad:=ModuloBD.qvacia2.fieldbyname('cantidad').asfloat;
          Desc_prod:=ModuloBD.qvacia2.fieldbyname('desc_prod').asString;
          if (PNeto>=1) then
            PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat
          else PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat*((100+gIVA)/100);
          //showmessage('entre');
          Case dx of
          1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL
               If (frac(cantidad) <> 0) then
                 vStr:=vStr+RBrush(Format('%6.2f ',[cantidad]),wcant)
               else
                 vStr:=vStr+RBrush(Format('%6.0f ',[cantidad]),wcant);

               vStr:=vStr+'  ';
               //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
               vStr:=vStr+LBrush(Format('%-s',[Desc_prod]),w);
              if (xpu<>-1) then begin
               vStr:=vStr+RBrush(Format('%15m',[Punit]),9);
               vStr:=vStr+'  ';
               end;
              if (xtot<>-1) then
               vStr:=vStr+RBrush(Format('%15m',[Punit*cantidad]),9);
               vStr:=vStr+'  ';
               Printer.canvas.TextOut(0,Pidx,vStr) ;
              vStr:='';
              Pidx:=PIdx+h;
             end;
          2: begin //ORDENAMIENTO DESCP CANT PRECIO TOTAL
               //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
               vStr:=vStr+LBrush(Format('%-s',[Desc_prod]),w);
               vStr:=vStr+'  ';
               If (frac(cantidad) <> 0) then
                 vStr:=vStr+RBrush(Format('%6.2f ',[cantidad]),wcant)
               else
                 vStr:=vStr+RBrush(Format('%6.0f ',[cantidad]),wcant);

               if (xpu<>-1) then begin
                 vStr:=vStr+RBrush(Format('%15m',[Punit]),9);
                 vStr:=vStr+'  ';
               end;
               if (xtot<>-1) then
                 vStr:=vStr+RBrush(Format('%15m',[Punit*cantidad]),9);
               vStr:=vStr+' ';
               Printer.canvas.TextOut(0,Pidx,vStr) ;
               Pidx:=PIdx+h;
               vStr:='';
               end;
          end;

          ModuloBD.qvacia2.next;
        end;
        for i:=1 to nitems-lines do
            Printer.canvas.TextOut(0,Pidx,vStr) ;
            Pidx:=PIdx+h;
        end //else

       end;
       Next;
      end; //  fin while encabezado


  printer.enddoc;
  end
  else begin
  //RECUPERO DATOS X,Y DE DOCUMENTO
  sql.clear;
  sql.add('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='
    +IntToStr(id_docto)+' order by y,x,tipo');
  open;
  ModuloBD.qVacia2.close;
  printer.BeginDoc;
  Printer.canvas.font.size:=10;
  Printer.canvas.font.name:=Printer.fonts[0];
  pidx:=0;
  h:=0;
//  showmessage('Driver '+intToSTr(id_docto));
  while not eof do begin
  T:=fieldbyname('tipo').asString;
  Desc:=fieldbyname('Descripcion').asString;
  dx:=fieldbyname('x').asInteger;
  dy:=fieldbyname('y').asInteger;
  w:=fieldbyname('w').asInteger;
  if T='0' then begin
   
   //showmessage(vstr);
   Printer.canvas.TextOut(0,Pidx,vStr) ;
   Printer.canvas.TextOut(0,Pidx,chr($96)+chr($97)) ;
   pidx:=pidx+h;
   VStr:='';
   for i:=1 to w do begin
      Printer.canvas.TextOut(0,Pidx,vStr) ;
      Printer.canvas.TextOut(0,Pidx,chr($96)+chr($97)) ;
      pidx:=pidx+h;
   end;

  end;
  if T='3' then
   vStr:=vStr+LBrush(TimeToStr(Time),w) ;
  if T='4' then        //nombre operador
   vStr:=vStr+LBrush(noperador,w) ;
  if T='5' then        //nombre operador
   vStr:=vStr+LBrush(nlocal,w) ;
  if T='6' then  begin       //tipo de pago
   squery:='select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
   +' and t.factor<>6 and t.factor<>5 and '
   +' f.id_mesa='+IntToStr(id_mesa);
   PQuery(ModuloBD.qvacia3,squery,'o','ImprimeDocto:seleccionando Neto parcial');
   while not ModuloBD.qvacia3.eof do begin
    tp:=ModuloBD.qvacia3.fieldbyname('tipo_pago').asString;
    smonto:=ModuloBD.qvacia3.fieldbyname('Monto').asfloat;
    vStr:=vStr+tp;
    ModuloBD.qvacia3.next;
   end;
  end;

  if T='b' then
   vStr:=vStr+LBrush(Nombre,w) ;
  if T='c' then
   vStr:=vStr+LBrush(Comuna,w) ;
  if T='d' then
  vStr:=vStr+LBrush(Direccion,w);
  if T='e' then
    vStr:=vStr+LBrush(Telefono,w) ;
  if T='f' then
   vStr:=vStr+LBrush(DiaFiscalR,w) ;
  if T='g' then
   vStr:=vStr+LBrush(Giro,w) ;
  if T='h' then
    vStr:=vStr+LBrush(IntToStr(NMesa),w) ;
{  if T='i' then
    Printer.canvas.TextOut(dx,dy,IntToStr(Codigo)) ;}
  if T='j' then
    vStr:=vStr+LBrush(Ciudad,w) ;
  if T='k' then
    vStr:=vStr+LBrush(intToStr(nrodocto),w) ;
// l: impresion de glosas
// m: nro de items a imprimir
  if T='o' then
      vStr:=vStr+RBrush(format('%15m',[Consumo]),w) ;
// p: precio unit
  if T='q' then
    vStr:=vStr+LBrush(intToStr(id_mesa),w) ;
  if T='r' then
    vStr:=vStr+LBrush(RutMask.text,w) ;
// s: descripcion
// t: total
  if T='v' then
    vStr:=vStr+fill(' ',w);
  if T='w' then
    vStr:=vStr+RBrush(format('%15m',[Consumo-Round(Consumo/((100+gIVA)/100))]),w) ;
  if T='n' then
    vStr:=vStr+RBrush(format('%15m',[Neto]),w) ;
  if T='x' then
    vStr:=vStr+LBrush(Desc,w) ;
  if T='z' then
    vStr:=vStr+LBrush(MontoPalabras(consumo),w) ;
  if T='l' then  begin //GLOSA
      lines:=0;
      //X de Precio Unit
      xpu:=-1;
      xtot:=-1;
      xcant:=-1;
      ModuloBD.qVacia2.sql.CleaR;
      ModuloBD.qVacia2.sql.Add('select x,y from campo_documento where id_documento='
       + IntToStr(id_docto)+' and tipo="p"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then begin
        xpu:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
        PNeto:=ModuloBD.qVacia2.fieldbyname('x').asInteger;
      end;
      ModuloBD.qVacia2.close;
      //X de Total
      ModuloBD.qVacia2.sql.Clear;
      ModuloBD.qVacia2.sql.Add('select x from campo_documento where id_documento='
        + IntToStr(id_docto)+' and tipo="t"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then begin
        xtot:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
      end;
      ModuloBD.qVacia2.close;
      //X CANTIDAD
      ModuloBD.qVacia2.sql.Clear;
      ModuloBD.qVacia2.sql.Add('select x,w from campo_documento where id_documento='
      + IntToStr(id_docto)+' and tipo="a"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then  begin
        xcant:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
        wcant:=ModuloBD.qVacia2.fieldbyname('w').asInteger;
      end;
      ModuloBD.qVacia2.close;
      squery:='select * from detalle_docto_cliente where id_mesa='
        +IntToStr(id_mesa)+' and id_tipoDocto='
        +IntToStr(id_docto)+' and Ndoc='
        +IntToStr(ndoc);
      PQuery(ModuloBD.qvacia2,squery,'o','ImprimeDocto:seleccionando items de docto');
      if (NItems<=1) then begin //DOCUMENTOS SIN DETALLE
        case dx of
        1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL
            if (xcant<>-1) then
              vStr:=LBrush(Format('%d',[invitados]),w);
            if (Comentario='') then Comentario:='CONSUMO ';
              vStr:=vStr+LBrush(Comentario,w);
            if (xpu<>-1) then
              vStr:=vStr+RBrush(Format('%15m',[Consumo/invitados]),w);
            if (xtot<>-1) then
              vStr:=vStr+RBrush(Format('%15m',[Consumo]),w);
            Printer.canvas.TextOut(0,Pidx,vStr) ;
            Printer.canvas.TextOut(0,Pidx,chr($96)+chr($97)) ;
            vStr:='';
            Pidx:=PIdx+h;
           end
        end;
      end
      else begin
        while ((Not ModuloBD.qvacia2.eof ) and (Nitems<>1)) do
        begin
          lines:=lines+1;
         // imprimir consumo detallado en guia nro y precio unit y precio total
          cantidad:=ModuloBD.qvacia2.fieldbyname('cantidad').asfloat;
          Desc_prod:=ModuloBD.qvacia2.fieldbyname('desc_prod').asString;
          if (PNeto>=1) then
            PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat
          else PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat*((100+gIVA)/100);
          //showmessage('entre');
          Case dx of
          1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL
               If (frac(cantidad) <> 0) then
                 vStr:=vStr+RBrush(Format('%6.2f ',[cantidad]),wcant)
               else
                 vStr:=vStr+RBrush(Format('%6.0f ',[cantidad]),wcant);

               vStr:=vStr+'  ';
               //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
               vStr:=vStr+LBrush(Format('%-s',[Desc_prod]),w);
              if (xpu<>-1) then begin
               vStr:=vStr+RBrush(Format('%15m',[Punit]),9);
               vStr:=vStr+'  ';
               end;
              if (xtot<>-1) then
               vStr:=vStr+RBrush(Format('%15m',[Punit*cantidad]),9);
               vStr:=vStr+'  ';
               Printer.canvas.TextOut(0,Pidx,vStr) ;
               Printer.canvas.TextOut(0,Pidx,chr($96)+chr($97)) ;
              vStr:='';
              Pidx:=PIdx+h;
             end;
          2: begin //ORDENAMIENTO DESCP CANT PRECIO TOTAL
               //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
               vStr:=vStr+LBrush(Format('%-s',[Desc_prod]),w);
               vStr:=vStr+'  ';
               If (frac(cantidad) <> 0) then
                 vStr:=vStr+RBrush(Format('%6.2f ',[cantidad]),wcant)
               else
                 vStr:=vStr+RBrush(Format('%6.0f ',[cantidad]),wcant);

               if (xpu<>-1) then begin
                 vStr:=vStr+RBrush(Format('%15m',[Punit]),9);
                 vStr:=vStr+'  ';
               end;
               if (xtot<>-1) then
                 vStr:=vStr+RBrush(Format('%15m',[Punit*cantidad]),9);
               vStr:=vStr+' ';
               Printer.canvas.TextOut(0,Pidx,vStr) ;
               Printer.canvas.TextOut(0,Pidx,chr($96)+chr($97)) ;
               Pidx:=PIdx+h;
               vStr:='';
               end;
          end;

          ModuloBD.qvacia2.next;
        end;
        for i:=1 to nitems-lines do
            Printer.canvas.TextOut(0,Pidx,vStr) ;
            Printer.canvas.TextOut(0,Pidx,chr($96)+chr($97)) ;
            Pidx:=PIdx+h;
        end //else

       end;
       Next;
      end; //  fin while encabezado


  printer.enddoc;
  end;
  end
  else begin  //impresion via DRIVER y coordenadas (x,y)
   //showmessage('x=4');
  sql.clear;
  sql.add('select max(x) as mx from campo_documento where id_documento='+intToStr(id_docto));
  open;
  if (fieldbyname('mx').asInteger>Printer.canvas.Font.PixelsPerInch ) then
    xx:=1; //para hacerlo compatible con la antigua manera de configurar

  {Cm:=1;
  yy:=20;}
  //RECUPERO DATOS X,Y DE DOCUMENTO
  sql.clear;
  sql.add('Select x,y,tipo,descripcion from Campo_documento where id_documento='
    +IntToStr(id_docto)+' order by y,x,tipo');
  open;

  printer.BeginDoc;
  Printer.canvas.font.size:=10;
  Printer.canvas.font.name:=Printer.fonts[0];

  xx:=Round(Printer.PageWidth/Printer.canvas.Font.PixelsPerInch );
  yy:=Round(Printer.canvas.Font.Height*-1);


  ModuloBD.qVacia2.close;

  while not eof do begin
  T:=fieldbyname('tipo').asString;
  Desc:=fieldbyname('Descripcion').asString;

  dx:=fieldbyname('x').asInteger*xx;
  dy:=fieldbyname('y').asInteger*yy;
//  showmessage(t+','+IntToStr(dx)+','+IntToStr(dy));
  if T='0' then
   Printer.canvas.TextOut(dx,dy,TimeToStr(Time)) ;
  if T='3' then
   Printer.canvas.TextOut(dx,dy,TimeToStr(Time)) ;
  if T='4' then        //nombre operador
   Printer.canvas.TextOut(dx,dy,noperador) ;
  if T='5' then        //nombre operador
   Printer.canvas.TextOut(dx,dy,nlocal) ;
  if T='6' then  begin       //tipo de pago
   squery:='select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
   +' and t.factor<>6 and t.factor<>5 and '
   +' f.id_mesa='+IntToStr(id_mesa);
   PQuery(ModuloBD.qvacia3,squery,'o','ImprimeDocto:seleccionando Neto parcial');
   vStr:='';
   while not ModuloBD.qvacia3.eof do begin
    tp:=ModuloBD.qvacia3.fieldbyname('tipo_pago').asString;
    smonto:=ModuloBD.qvacia3.fieldbyname('Monto').asFloat;
    vStr:=vStr+tp;
    ModuloBD.qvacia3.next;
   end;
   Printer.canvas.TextOut(dx,dy,vStr) ;
  end;

  if T='b' then
   Printer.canvas.TextOut(dx,dy,Nombre) ;
  if T='c' then
    Printer.canvas.TextOut(dx,dy,Comuna) ;
  if T='d' then
   Printer.canvas.TextOut(dx,dy,Direccion) ;
  if T='e' then
   Printer.Canvas.TextOut(dx,dy,Telefono) ;
  if T='f' then
   Printer.Canvas.TextOut(dx,dy,DiaFiscalR) ;
  if T='g' then
    Printer.canvas.TextOut(dx,dy,Giro) ;
  if T='h' then
    Printer.canvas.TextOut(dx,dy,IntToStr(Nmesa)) ;
{  if T='i' then
    Printer.canvas.TextOut(dx,dy,IntToStr(Codigo)) ;}
  if T='j' then
    Printer.canvas.TextOut(dx,dy,Ciudad) ;
  if T='k' then
   Printer.canvas.TextOut(dx,dy,Format('%-15d',[nrodocto]));
// l: impresion de glosas
// m: nro de items a imprimir
  if T='n' then
   Printer.canvas.TextOut(dx,dy,format('%15m',[Consumo-Round(Consumo/((100+gIVA)/100))]));
  if T='o' then
   Printer.canvas.TextOut(dx,dy,Format('%15m',[Consumo]));
// p: precio unit
  if T='q' then
   Printer.canvas.TextOut(dx,dy,Format('%-15d',[id_mesa]));
  if T='r' then
   Printer.canvas.TextOut(dx,dy,RutMask.text) ;
// s: descripcion
// t: total
  if T='w' then
   Printer.canvas.TextOut(dx,dy,format('%15m',[Consumo-Round(Consumo/((100+gIVA)/100))]));
//  if T='w' then
//   Printer.canvas.TextOut(dx,dy,format('%15m',[Neto]));
  if T='x' then
   Printer.canvas.TextOut(dx,dy,Format('%-40s',[Desc]));
  if T='z' then
    Printer.canvas.TextOut(dx,dy,format('%-60s',[MontoPalabras(consumo)]));


  if T='l' then  begin //GLOSA
      i:=1;
      //X de Precio Unit
      xpu:=-1;
      xtot:=-1;
      xcant:=-1;
      ModuloBD.qVacia2.sql.CleaR;
      ModuloBD.qVacia2.sql.Add('select x,y from campo_documento where id_documento='
       + IntToStr(id_docto)+' and tipo="p"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then begin
        xpu:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
        PNeto:=ModuloBD.qVacia2.fieldbyname('y').asInteger;
      end;
      ModuloBD.qVacia2.close;
      //X de Total
      ModuloBD.qVacia2.sql.Clear;
      ModuloBD.qVacia2.sql.Add('select x from campo_documento where id_documento='
        + IntToStr(id_docto)+' and tipo="t"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then begin
        xtot:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
      end;
      ModuloBD.qVacia2.close;
      //X CANTIDAD
      ModuloBD.qVacia2.sql.Clear;
      ModuloBD.qVacia2.sql.Add('select x from campo_documento where id_documento='
      + IntToStr(id_docto)+' and tipo="a"');
      ModuloBD.qVacia2.open;
      if not ModuloBD.qVacia2.eof then  begin
        xcant:=ModuloBD.qVacia2.fieldbyname('x').asInteger*xx;
      end;
      ModuloBD.qVacia2.close;
      squery:='select * from detalle_docto_cliente where id_mesa='
        +IntToStr(id_mesa)+' and id_tipoDocto='
        +IntToStr(id_docto)+' and Ndoc='
        +IntToStr(ndoc);
      PQuery(ModuloBD.qvacia2,squery,'o','ImprimeDocto:seleccionando items de docto');
      if (NItems<=1) then begin //DOCUMENTOS SIN DETALLE
        if (xpu<>-1) then
        Printer.Canvas.TextOut(xpu,dy+yy*i,Format('%15m',[Consumo/invitados]));
        if (xtot<>-1) then
        Printer.Canvas.TextOut(xtot,dy+yy*i,Format('%15m',[Consumo]));
        if (xcant<>-1) then
        Printer.Canvas.TextOut(xcant,dy+yy*i,Format('%d',[invitados]));
        if (Comentario='') then Comentario:='CONSUMO ';
        Printer.Canvas.TextOut(dx,dy+yy*i,Comentario);
      end
      else
        while ((Not ModuloBD.qvacia2.eof ) and (Nitems<>1)) do
        begin
         // imprimir consumo detallado en guia nro y precio unit y precio total
          cantidad:=ModuloBD.qvacia2.fieldbyname('cantidad').asfloat;
          Desc_prod:=ModuloBD.qvacia2.fieldbyname('desc_prod').asString;

          if (PNeto>=1) then
            PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat
          else
            PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat*((100+gIVA)/100);


          If (frac(cantidad) <> 0) then
            Printer.Canvas.TextOut(xcant,dy+yy*i,Format('%6.2f',[cantidad]))
          else
            Printer.Canvas.TextOut(xcant,dy+yy*i,Format('%6.0f',[cantidad]));

          Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
          Printer.Canvas.TextOut(dx,dy+yy*i,Format('%-s',[Desc_prod]));
          if (xpu<>-1) then
          Printer.Canvas.TextOut(xpu,dy+yy*i,Format('%15m',[Punit]));
          if (xtot<>-1) then
          Printer.Canvas.TextOut(xtot,dy+yy*i,Format('%15m',[Punit*Cantidad]));
          ModuloBD.qvacia2.next;
          i:=i+1;
        end;


       end;
       Next;
      end; //  fin while encabezado
    printer.EndDoc;
    end;   // fin while glosa
    end;
end; // fin procedure



Function DiaFiscalBD:string;
begin
  with ModuloBd.qDiaFiscal do begin
    Sql.clear;
    ShortDateFormat:=VSDFBD;
    Sql.add('select DiaFiscal from Conf_sistema');
    open;
    DiaFiscalBD:=fieldbyname('diafiscal').asString;
    close;
  end;
end;
Function DiaFiscalCory:string;
begin
  with ModuloBd.qDiaFiscal do begin
    Sql.clear;
    ShortDateFormat:='YYYYMMDD';
    Sql.add('select DiaFiscal  from Conf_sistema');
    open;
    DiaFiscalCory:=fieldbyname('diafiscal').asString;
    close;
    ShortDateFormat:=VSDFBD;
  end;
end;

Function DiaFiscalR:string;

begin
  with ModuloBd.qDiaFiscal do begin
    Sql.clear;
    ShortDateFormat:=VSDFRPT;
    Sql.add('select DiaFiscal  from Conf_sistema');
    open;
    DiaFiscalR:=fieldbyname('diafiscal').asString;
    close;
  end;
end;

Function CheckRut(rut:string):boolean;
Var
coma:string;
Dest,Rutsdv:array[0..11] of Char;
i,code,j,r:integer;
dv:char;
mascara:TMaskEdit;
begin
  mascara:=TMaskEdit.create(application);
  mascara.text:=rut;
  mascara.EditMask:='99.999.999-c';
  mascara.EditMask:='';
  checkrut:=true;
  StrLCopy(Rutsdv, Pchar(Rut) , Length(Rut)-1);
  dv:=Rut[Length(Rut)];
  Val(RutsDV, I, Code);
  if code <> 0 then
  begin
       showmessage('Debe escribir el Rut sin "." ni "-"');
       checkrut:=false;
       exit;
  end;
  dest[1]:='1';
  dest[2]:='2';
  dest[3]:='3';
  dest[4]:='4';
  dest[5]:='5';
  dest[6]:='6';
  dest[7]:='7';
  dest[8]:='8';
  dest[9]:='9';
  dest[10]:='k';
  dest[11]:='0';
  j:= (i div 1) mod 10 * 2;
  j:= j + (i div 10) mod 10 * 3;
  j:= j + (i div 100) mod 10 * 4;
  j:= j + (i div 1000) mod 10 * 5;
  j:= j + (i div 10000) mod 10 * 6;
  j:= j + (i div 100000) mod 10 * 7;
  j:= j + (i div 1000000) mod 10 * 2;
  j:= j + (i div 10000000) mod 10 * 3;
  r:= 11 - (j mod 11);
  if uppercase(dest[r]) <> uppercase(Dv) then
  begin
   showmessage('Digito verificador inválido');
   checkrut:=false;
  end;
end;
Function LocalPrintIdx(vPrinter:string):integer;
var vPName,lPrinter:string;
    i:integer;
    //dPName:array[0..100] of char;
    dPName:Pchar;

begin
 LocalPrintIdx:=-100;
 dPname:='0';
 with Printer do  begin
   for i:=0 to printers.count-1 do begin
     vPName:=StrScan(Pchar(Printers[i]),' ');
     GetMem(dPName,100*sizeof(char));
     StrPLCopy(dPName,Printers[i],StrLen(Pchar(Printers[i]))-Strlen(Pchar(vPName)));
     vPrinter:=UpperCase(vPrinter);
     lPrinter:=dPName;
     lPrinter:=UpperCase(lPrinter);
     if (StrComp(pchar(lPrinter),pchar(vPrinter))=0) then begin
         LocalPrintIdx:=i;
         exit;
     end;
   end;

 end;

end;

function cod_ChRest(codigo:string):ChRest;
var
resultado:ChRest;
aux:string;
begin
 try
  {resultado.codigo:=strtoint(copy(codigo,1,7));
  resultado.ano:=strtoint(copy(codigo,8,1));
  resultado.vigenciaini:=strtoint(copy(codigo,9,1));
  resultado.vigenciafin:=strtoint(copy(codigo,10,1));
  resultado.nroticket:=strtoint(copy(codigo,11,9));
  resultado.valorticket:=strtoint(copy(codigo,20,7));
  resultado.reservado:=strtoint(copy(codigo,27,1));
  resultado.dv:=strtoint(copy(codigo,28,1));
  cod_ChRest:=resultado;}
  resultado.codigo:=(copy(codigo,1,7));
  resultado.ano:=(copy(codigo,8,1));
  resultado.vigenciaini:=(copy(codigo,9,1));
  resultado.vigenciafin:=(copy(codigo,10,1));
  resultado.nroticket:=(copy(codigo,11,9));
  resultado.valorticket:=strtoint(copy(codigo,20,7));
  resultado.reservado:=strtoint(copy(codigo,27,1));
  resultado.dv:=strtoint(copy(codigo,28,1));
  cod_ChRest:=resultado;
 except
  resultado.valorticket:=99999;
  cod_ChRest:=resultado;
 end;
end;
function cod_sodexho(codigo:string):ChRest;
var
resultado:ChRest;
aux:string;
begin
try
  {resultado.codigo:=strtoint(copy(codigo,1,7));
  resultado.ano:=strtoint(copy(codigo,8,1));
  resultado.vigenciaini:=strtoint(copy(codigo,9,1));
  resultado.vigenciafin:=strtoint(copy(codigo,10,1));
  resultado.nroticket:=strtoint(copy(codigo,3,7));
  resultado.valorticket:=strtoint(copy(codigo,17,7));
  //resultado.reservado:=strtoint(copy(codigo,27,1));
  //resultado.dv:=strtoint(copy(codigo,28,1));
  cod_sodexho:=resultado;}
  resultado.codigo:=(copy(codigo,1,7));
  resultado.ano:=(copy(codigo,8,1));
  resultado.vigenciaini:=(copy(codigo,9,1));
  resultado.vigenciafin:=(copy(codigo,10,1));
  resultado.nroticket:=(copy(codigo,3,7));
  if  (Length(codigo)=22) then begin
   resultado.nroticket:=(copy(codigo,1,16));
   resultado.codigo:=(copy(codigo,1,16));
   resultado.valorticket:=strtoint(copy(codigo,17,7))
  end
  else if (Length(codigo)=24) then begin
   resultado.nroticket:=(copy(codigo,1,18));
   resultado.codigo:=(copy(codigo,1,18));
   resultado.valorticket:=strtoint(copy(codigo,19,7));
  end;
  //resultado.reservado:=strtoint(copy(codigo,27,1));
  //resultado.dv:=strtoint(copy(codigo,28,1));
  cod_sodexho:=resultado;

 except
  resultado.valorticket:=99999;
  cod_sodexho:=resultado;
 end;

end;

function GetCorrelativoDocto(id_docto:integer):integer;
begin
   with ModuloBD.qVacia2 do begin
   sql.clear;
   sql.add('select Documento,correlativo from Tipo_docto where id_tipoDocto='
          +IntToStr(id_docto));
   open;
   if (fieldbyname('correlativo').asString<>'') then
     GetCorrelativoDocto:=fieldbyname('correlativo').asInteger
   else
     GetCorrelativoDocto:=-1;
   end;
end;

Function PreparaImpDocto(id_mesa,id_tipoDocto:integer):integer;
var
  squery:string;
  nitems,NDocto,i,pie,Count:integer;
  PUnitNeto,Descuento,Ticket:real;
  PrintDescto:boolean;
begin
  Count:=1;
  Descuento:=0;
  Ticket:=0;
  PrintDescto:=false;
  PreparaImpDocto:=1;
  ndocto:=GetCorrelativoDocto(id_tipoDocto)-1; //Ya incremente el correlativo en PagarMesaBTn

  with ModuloBD.qvacia do begin
   squery:='select * from Campo_Documento where id_documento='
      +IntToStr(id_tipoDocto)+' and Tipo="m"';
   PQuery(ModuloBD.qvacia,squery,'o','PreparaImpDocto:Buscando número máximo items factura');
   if (not eof) then
     nitems:=fieldbyname('x').asInteger
   else begin
      nitems:=1;
   end;
   if (nitems>1) then begin
      i:=0;
      pie:=0;

      //ACUMULO DESCUENTOS
      squery:='select sum(Monto) as monto from FPago_mesa fp, Tipo_Pago tp '
        +'where fp.id_tipoPago=tp.id_tipoPago and (Factor=5) and id_mesa='
        +IntToStr(id_mesa);
      PQuery(ModuloBD.QFPago,squery,'o','PreparaImpDocto:Insertando descuentos');
      IF ModuloBD.QFPago.fieldbyname('monto').asFloat<>0 then begin
        Descuento:=ModuloBD.QFPago.fieldbyname('monto').asFloat/((100+gIVA)/100);
        pie:=pie+1;
      End;
      //ACUMULO TICKET RESTAURANTES y convenios
      squery:='select sum(Monto) as monto from FPago_mesa fp, Tipo_Pago tp '
        +'where fp.id_tipoPago=tp.id_tipoPago and (Factor=3 or Factor=7 or Factor=9) and id_mesa='
        +IntToStr(id_mesa);
      PQuery(ModuloBD.QFPago,squery,'o','PreparaImpDocto:Insertando descuentos');
      IF ModuloBD.QFPago.fieldbyname('monto').asFloat<>0 then begin
        Ticket:=ModuloBD.QFPago.fieldbyname('monto').asFloat/((100+gIVA)/100);
        Ticket:=Ticket*-1; //cambio signo para que el total del documento sume hacia abajo
        pie:=pie+1;
      End;

      squery:='select sum(cantidad) as Cantidad, descripcion, PrecioUnit from Pedido P, Producto S where s.id_producto=p.id_producto and id_mesa='
      +IntToStr(id_mesa)+' group by descripcion,preciounit order by PrecioUnit desc';
      PQuery(ModuloBD.qvacia,lowercase(squery),'o','PreparaImpDocto:Recuperando pedido de mesa');
      while not eof do begin

        PUnitNeto:=fieldbyname('PrecioUnit').asFloat/((100+gIVA)/100);
        squery:='insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit)'
           +' values ('
           +IntToStr(id_mesa)+','
           +IntToStr(id_tipoDocto)+','
           +IntToStr(ndocto)+',"'
           +fieldbyname('descripcion').asString+'",'
           +fieldbyname('cantidad').asString+','
           +FloatToStr(PUnitNeto)+')'
           ;
        if PUnitNeto>0 then //no es necesario poner el detalle de los productos en cero
          PQuery(ModuloBD.qvacia2,squery,'e','PreparaImpDocto:Insertando detalle documento');
        inc(i);
        PreparaImpDocto:=Ceil((i+pie)/nitems);
         //Imp dectos para documentos de pocos items
        // tope nitems y estoy en 1a pag Ó   se me acabaron lo productos y estoy en la 1a pag
        if ((( (i+pie) mod nitems)=0) or ((i=Recordcount) and ((i+pie)<nitems))) then begin
           if (ceil(i/nitems)<=1) then begin
            if (Descuento<>0) then begin
              squery:='insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit)'
                 +' values ('
                 +IntToStr(id_mesa)+','
                 +IntToStr(id_tipoDocto)+','
                 +IntToStr(ndocto)+',"DESCUENTO ",'
                 +'1,'
                 +FloatToStr(Descuento)+')'
                 ;
              PQuery(ModuloBD.qvacia3,squery,'e','PreparaImpDocto:Insertando detalle documento');
            end;
            if (Ticket<>0) then begin
              squery:='insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit)'
                 +' values ('
                 +IntToStr(id_mesa)+','
                 +IntToStr(id_tipoDocto)+','
                 +IntToStr(ndocto)+',"PAGO TICKET ",'
                 +'1,'
                 +FloatToStr(Ticket)+')'
                 ;
              PQuery(ModuloBD.qvacia3,squery,'e','PreparaImpDocto:Insertando detalle documento');
            end;

           end;
          if (((i+pie) mod nitems)=0) then begin
             Inc(Ndocto);
             SetCorrelativo(id_tipoDocto,ndocto);
          end;

        end;
        next;
      end;
      if (((i+pie) mod nitems)<>0)then begin
         Inc(Ndocto);
         SetCorrelativo(id_tipoDocto,ndocto);
      end;
   end;

  end;
end;



Procedure SetCorrelativo(var id_tipoDocto,Ndoc:integer);
begin
    with ModuloBd.qvacia3 do begin
      sql.clear;
      sql.add('update Tipo_Docto set correlativo="'
             + IntToStr(Ndoc) +'"'
             +' where id_tipodocto ='+ IntToStr(id_tipodocto));
      execsql;
    end;
end;

Procedure SetDocto_cliente(id_cliente,id_mesa,id_tipoDocto,Ndocto:integer;Monto:real);
var s:string;
    id_turno:integer;
begin
      id_turno:=FnSelectTurno;
      s:='insert into docto_cliente (id_cliente,id_mesa,id_tipodocto,ndocto,fecha,monto,id_turno) values ('
             + IntToStr(id_cliente) +','
             + IntToStr(id_mesa) +','
             + IntToStr(id_tipodocto) +',"'
             + IntToStr(ndocto) +'","'
             + DiaFiscalBD+'",'
             + FloatToStr(Monto)+','
             + IntToStr(id_turno)
             +')';
      PQuery(ModuloBD.qvacia3,s,'e','SetDocto_cliente:');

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
                               Query.sql.clear;
                               Query.sql.add('insert into Bitacora (fecha,hora,descripcion) values ('
                                 +'"'+ fechabd(date)+'",'
                                 +'"'+ TimeToStr(time)+'","'
                                 +   EncasodeError+' '+e2BD(sql)+'")');
                               //showmessage(query.sql.text);
                               try
                               Query.execsql;
                               except
                               end;

                           end;
  end;

end;

function Text2BD(S,Dato:String):String;
var
  I,Largo:Integer;
  M:Char;
  Palabra:String;
begin
   Palabra:='';
   I:=1;
   Largo:=Length(S);
   while (I <= Largo) do
    begin
      M:=S[I];
      if ((((Ord(M)>=33) and (Ord(M)<=45)) or
        ((Ord(M)>=58) and (Ord(M)<=64))) or
        (((Ord(M)>=91) and (Ord(M)<=96)) or
        ((M='¿') or (M='¡') or (Ord(M)=39))) or
       (((Ord(M)>=123) and (Ord(M)<=163)) or
       ((Ord(M)>=166) and (Ord(M)<=208)))) or
       ((((Ord(M)>=210) and (Ord(M)<=240)) or
       ((Ord(M)>=242) and (Ord(M)<=254))) ) then
        begin
           Palabra:=M+Palabra;
           Delete(S,I,1); //Borra del String S, la Posicion I un caracter
           Dec(Largo);  //Disminuye el Tamaño(Cifra) del String S
        end
       else
        Inc(I);
    end;
   if length(Palabra)>1 then ;
//      ShowMessage('Los Caracteres '+Palabra+' serán borrados de '+Dato);
   Text2BD:=S;
end;
//Error to BD
function e2bd(S:String):String;
var
  I,Largo:Integer;
  M:Char;
  Palabra:String;
begin
   Palabra:='';
   I:=1;
   Largo:=Length(S);
   while (I <= Largo) do
    begin
      M:=S[I];
      if M=',' then
       s[i]:=';';
      if M='"' then
       s[i]:='#';
      inc(i);
    end;
   e2bd:=S;
end;

//STRING TO STRING NUMBER
function s2sn(S:String):String;
var
  I,Largo:Integer;
  M:Char;
  Palabra:String;
begin
   Palabra:='';
   I:=1;
   Largo:=Length(S);
   while (I <= Largo) do
    begin
      M:=S[I];
      if M=',' then
       s[i]:='.';
      inc(i);
    end;
   s2sn:=S;
end;

procedure LlenarCombo(Combo:TComboBox;table,campo:string);
begin
 with ModuloBd.qVacia do
 begin
   sql.clear;
   sql.add('select * from '+table);
   open;
   while not eof do
   begin
     Combo.items.add(Fieldbyname(Campo).Asstring);
     Next;
   end;
   close
 end;
end;

procedure ActualizaBD;
var
  arch:textfile;
  ConImp1,ConImp2,ConImpues1,ConImpues2,comision:Real;
  aux:char;
  rut,tmp:string;
  largo,id:integer;
  squery,s,vfecha, grupos_repetidos:string;
  t1,t2:TTimestamp;
  VersionEasyPOS,VersionSW, nuevo_id_grupo:integer;

begin

  AssignFile(arch,'Actualización BD.txt');
  Rewrite(arch);
  VersionEasyPOS:=20080331;


    DECIMALSEPARATOR:='.';
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('select version from conf_sistema');
    try begin
    ModuloBD.QAdd.open;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    VersionSW:=ModuloBD.QAdd.fieldbyname('version').asInteger;

    //CHEQUE0 DE CAMBIOS ANTIGUOS DE LA BASE DE DATOS
    //SIN TENER QUE PASAR POR TODOS LOS CAMBIOS

    s:='select preciounitneto from ventahist';
    versionok:=PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');
    if not versionOk then ActualizaVersion(20060714);

    s:='select ingresoci from rptcingreso';
    versionok:=PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');
    if not versionOk then ActualizaVersion(20030510);

    s:='select stockini from stock_bodega';
    versionok:=PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');
    if not versionOk then ActualizaVersion(20060517);

    s:='select id_periodo from rptstockper';
    versionok:=PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');
    if not versionOk then ActualizaVersion(20061226);


    if (VersionSW>=VersionEasyPOS) then begin
     closefile(arch);
     exit
    end
    else begin
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('update conf_sistema set version='+intToStr(VersionEasyPOS));
      //ModuloBD.QAdd.ExecSQL;
      end
    end;
    except;
        ModuloBD.QAdd.Sql.Clear;
        ModuloBD.QAdd.sql.add('ALTER TABLE conf_sistema add version integer');
        try
        ModuloBD.QAdd.ExecSQL;
        ModuloBD.QAdd.Sql.Clear;
        ModuloBD.QAdd.sql.add('update conf_sistema set version='+intToStr(VersionEasyPOS));
        ModuloBD.QAdd.ExecSQL;
        Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
        except;
        Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
        end;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    if (VersionSW<20030326) then begin
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('insert into Privilegio (id_privilegio,descripcion,caption,menu) values'
    +'(106,"Reporte Venta Centro Ingreso","Centro Ingreso",9)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE DetMovARt add id_centroIngreso integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE MovARt add Borigen char(25), add BDestino char(25)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE articulo add activo integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Stock_bodega add id_subreceta integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE ventahist add id_turno integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE detmovart add id_bodega integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE conf_sistema add codigo varchar(5)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;


    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE DetmovArt add CostoUnit numeric');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Operador add activo integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('update Operador set activo=1 where activo is null');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('    Create TABLE GMayor_Art (id_GMayor_Art integer,'
    +'Nombre varchar(20) '
    +' )');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Grupo_articulos add id_gMayor_Art integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;


    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Doctos_anul add nmesa integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Mesa add tDocto numeric');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE MesaHist add tDocto numeric');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;


    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('    Create TABLE Bitacora (fecha date,'
    +'hora time, id_operador integer, '
    +' descripcion varchar(150))');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE bodega add id_cliente integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Conf_sistema add w integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Conf_sistema add Costeo Integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('    CREATE TABLE MovArt'
       +' (ID_mov        	INTEGER,'
    +'descripcion varchar(50)				,'
       +'fecha        date   '
    +')'
    );
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('    CREATE TABLE DetMovArt'
       +' (ID_mov        	INTEGER,'
       +'id_tipo        INTEGER	,'
       +'nmov		       	integer,'
    +'ID_articulo	         	INTEGER				,'
    +'PrecioUnit numeric				,'
    +'Cant numeric				,'
    +'enStock numeric				,'
    +'ID_bodOrigen	         	INTEGER				,'
    +'ID_bodDestino	         	INTEGER				,'
    +'Mov       INTEGER				,'
    +'saldo numeric				,'
    +'debe 		      NUMERIC,'
    +'haber 		      NUMERIC,'
    +'Total 		      NUMERIC,'
    +'CostoUnitAnt      NUMERIC,'
    +'StockAnt      NUMERIC'
    +')'
    );
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('    CREATE TABLE ARQUEO_CAJA'
       +'(FECHA		       	DATE,'
       +' ID_TURNO        	INTEGER,'
    +'ID_OPERADOR	         	INTEGER				,'
    +'ID_TIPOPAGO		      INTEGER				,'
    +'MONTOCAJA		      NUMERIC				,'
    +'MONTOSISTEMA		      NUMERIC)'
     );
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('    CREATE TABLE DETALLE_ARQUEO'
     +'('
    +'ID_OPERADOR	         	INTEGER				,'
    +'ID_TIPOPAGO		      INTEGER				,'
    +'ID_TURNO	         	INTEGER				,'
    +'MONTO				NUMERIC'
    +')');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('    CREATE TABLE DETALLE_ARQUEOHIST'
     +'('
    +'FECHA     DATE,'
    +'ID_OPERADOR	         	INTEGER				,'
    +'ID_TIPOPAGO		      INTEGER				,'
    +'ID_TURNO	         	INTEGER				,'
    +'MONTO				NUMERIC'
    +')');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Conf_sistema add Arqueo Integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('update mesahist set id_turno=1 where id_turno is null');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Conf_sistema add BD Integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Operador ADD id_centroIngreso Integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('alter table Clase_prod_cfg add id_impCopia integer,'
    +'add id_impBackup integer,add ImpresoraPadre bool');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('insert into funcion (id_funcion,id_categoria,nombre,descripcion) values (40,1,"ComparteProductoBtn",'
    +'"Comparte producto entre comensales")');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('alter table Mesahist add id_cliente integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('alter table rptusuarioempresa add numero integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('alter table FPAGO_MESAHIST add id_turno integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('alter table RptPropOperador add cuentas integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('alter table RptPropOperador add invitados integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('insert into funcion (id_funcion,id_categoria,nombre,descripcion) values (37,1,"CuadraturaGBtn",'
    +'  "Reporte Cuadratura Global/Centro Ingreso")');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('alter table RptFpagoRes add id_turno integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('alter table RptPropOperador add id_turno integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('alter table MesaHist add id_turno integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('alter table detalle_salon add vleft integer, add vtop integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('select * from detalle_salon ');
    ModuloBD.QAdd.open;
    while not (ModuloBD.QAdd.eof) do begin
      //pbar.stepit;
        squery:='update detalle_salon set vleft='
        +ModuloBD.QAdd.fieldbyname('left').asString
        +' , vtop='
        +ModuloBD.QAdd.fieldbyname('top').asString
        +' where Nmesa='+ModuloBD.QAdd.fieldbyname('Nmesa').asString;
        PQuery(ModuloBD.QWorK,squery,'e','Migrar:Set Id_Salon');
      ModuloBD.QAdd.next;
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('insert into funcion (id_funcion,id_categoria,nombre,descripcion) values (36,1,"PagoCh_RestBtn",'
    +'  "Forma Pago Cheque Restaurante...")');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('alter table Conf_sistema add CuentaCierre integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('alter table Clientes add tope_consumo numeric');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('update privilegio set Descripcion="Crédito Empresa Centro Costo",  Caption="Crédito Empresa Centro Costo"'
    +' where id_privilegio=58');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('update privilegio set Descripcion="Crédito Empresa Usuario Centro Costo",  Caption="Crédito Empresa Usuario Centro Costo"'
    +' where id_privilegio=59');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('update privilegio set Descripcion="Crédito Usuario Empresa",  Caption="Crédito Usuario Empresa"'
    +' where id_privilegio=60');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('update privilegio set Descripcion="Crédito Persona",  Caption="Crédito Persona"'
    +' where id_privilegio=61');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('update privilegio set Descripcion="Toma Inventario",  Caption="Toma Inventario"'
    +' where id_privilegio=81');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('insert into funcion (id_funcion,id_categoria,nombre,descripcion) values (35,1,"PagoTotalBtn",'
    +'  "Pago Total de Cuenta con...")');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;


    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Conf_sistema  ADD pie1 char(50),ADD pie2 char(50),ADD pie3 char(50),ADD pie4 char(50),ADD pie5 char(50),ADD pie6 char(50),ADD pie7 char(50),ADD pie8 char(50),ADD pie9 char(50),ADD pie10 char(50)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE RptPropOperador ADD Descuento numeric');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Fpago_mesaHist ADD id_centroIngreso Integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('update Fpago_mesaHist set id_centroIngreso=1'
    +' where id_centroIngreso is null or id_centroIngreso=0');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Fpago_mesa ADD id_centroIngreso Integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('insert into Privilegio (id_privilegio,descripcion,caption,menu) values'
    +'(105,"Configuración de Grupos Mayores Artículos","Mayor Artículo",1)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('insert into Privilegio (id_privilegio,descripcion,menu) values (103,"El operador puede realizar LOGIN/LOGOUT",0)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;


    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Operador ADD id_salon integer, add Comision numeric');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('select comision from conf_sistema');
    ModuloBD.QAdd.open;
    comision:=ModuloBD.QAdd.FieldByName('comision').asFloat;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('select comision,id_salon,Id_operador,id_centroIngreso from Operador ');
    ModuloBD.QAdd.open;
    while not (ModuloBD.QAdd.eof) do begin
      //pbar.stepit;
      if (ModuloBD.QAdd.FieldByName('id_salon').asString='') then begin
        squery:='update operador set id_salon='
        +ModuloBD.QAdd.fieldbyname('id_centroIngreso').asString
        +' where id_operador='
        +ModuloBD.QAdd.fieldbyname('id_Operador').asString;
        PQuery(ModuloBD.QWorK,squery,'e','Migrar:Set Id_Salon');
      end;
      if (ModuloBD.QAdd.FieldByName('Comision').asString='') then begin
        squery:='update operador set comision='
        +FloatToStr(comision)
        +' where id_operador='
        +ModuloBD.QAdd.fieldbyname('id_Operador').asString;
        PQuery(ModuloBD.QWorK,squery,'e','Migrar:Set Id_Salon');
      end;
      ModuloBD.QAdd.next;
    end;

    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE PRODUCTO  ADD precio3 numeric');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Mesa ADD id_cliente integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Mesa ADD id_cliente integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;


    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Mesa ADD id_Tipoventa integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE MesaHist ADD id_Tipoventa integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    //PAGOS FACTURAS 29/01/2002
    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Operador_transaccion ADD id_producto integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE FActuraHist ADD Pagado boolean,ADD Comentario boolean');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE FActura ADD Pagado boolean');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Ventahist ADD CentroIngreso integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Conf_sistema ADD Error boolean');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE MesaHist ADD id_centroIngreso Integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('update MesaHist set Id_centroIngreso=1 where id_centroingreso is null');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    //pbar.stepit;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('alter TABLE RptTempConsol add Consumo Money');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('alter TABLE RptTempConsol '
    +' add Descto Money');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE RptStockPer ADD TransferOut Numeric');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE RptStockPer ADD Sfinal Numeric');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Transferencia ADD Aceptada boolean');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Factura ADD tipoPago char(1),add Comentario char(30)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE FacturaHist ADD tipoPago char(1), add Comentario char(30)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Bodega ADD Externa Boolean');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    //PRIVIELGIO DE CAMBIO OPERADOR
    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('insert into Privilegio (id_privilegio,descripcion,caption,menu) '
    +' values (104,"Reporte Detalle Movimiento Artículos","Mov Artículos",9)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('insert into Privilegio (id_privilegio,descripcion,menu) values (96,"Puede ingresar CAMBIAR OPERADOR DE MESA",0)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('insert into Privilegio (id_privilegio,descripcion,menu) values (94,"El operador puede realizar VENTA DIRECTA",0)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('insert into Privilegio (id_privilegio,descripcion,menu) values (95,"El operador puede realizar EGRESOS DE CAJA",0)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    //ESTADO DE MESAS
    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Mesa ADD estado char(1)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

  //Agregando Campos Imp1 e Imp2 a las tablas DetalleFactura y DetalleFacturaHistoric
    //GALINDO
    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Clientes ADD dv char(1), add RazonBloq Char(50)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

     //INICIO CAJA
    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('insert into Privilegio (id_privilegio,descripcion,menu) values (93,"Puede ingresar INICIO CAJA",0)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('insert into funcion (id_funcion,id_categoria,nombre,descripcion) values (34,1,"InicioCajaBtn",'
    +'  "Ingresar monto de ingreso caja inicial"');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('insert into funcion (id_funcion,id_categoria,nombre,descripcion) values (33,1,"ProductoConv",'
    +'  "Seleccionar productos de acuerdo a convenio de cliente"');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('insert into Tipo_registro (id_tipo_registro,nombre) values (13,"Inicio Caja")');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('alter table detalle_salon add escala integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;

    //ANULACION DE DOCUMENTOS
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE DOCTOS_ANUL ADD id_mesa integer, add id_operador integer'
    +',add monto numeric');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;

    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE Detalle_Pantalla ADD SigPantalla integer');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE FPago_Mesa ADD InfoPago Char(50)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK - '+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('ALTER TABLE FPago_MesaHist ADD InfoPago Char(50)');
    try
    ModuloBD.QAdd.ExecSQL;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    except;
    Writeln(arch,DatetimeToStr(Now)+'- NOK - '+ModuloBD.QAdd.sql.strings[0]);
    end;
    //pbar.stepit;
    end;
    if (VersionSW<20031205) then begin
      s:='alter table detalle_ordenhist add periodo integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='create index cpc on clase_prod_cfg (id_centroIngreso,id_claseproducto,id_periodoatencion)';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    if (VersionSW<20031127) then begin
      s:='alter table articulo add ULTPRECIO float';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='update articulo set ultprecio=precio';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    if (VersionSW<20030919) then begin
      s:='insert into funcion (id_funcion,id_categoria,nombre,descripcion) values '
      +' (43,1,"DesctoGrupoMBtn",'
      +'  "Descuento Grupo Mayor")';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='alter table tipo_pago add valor1 integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    if (VersionSW<20030916) then begin
      s:='alter table guia add id_proveedor integer, add id_notacredito integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    if (VersionSW<20030909) then begin
      s:='alter table conf_sistema add IVA float';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='update conf_sistema set IVA=18';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    if (VersionSW<20030824) then begin
      s:='alter table conf_sistema add nservidor varchar(12)';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      //s:='update conf_sistema set nservidor="'+FrmRegistra.netinfo.computername+'"';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='alter table campo_documento add w integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

    end;

    if (VersionSW<20030810) then begin
      s:='alter table detalle_transferencia add costounit numeric';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='alter table detalle_transferenciahist add costounit numeric';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='alter table transferencia add id_mov integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='alter table transferenciahist add id_mov integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    if (VersionSW<20030728) then begin
      s:='insert into Privilegio (id_privilegio,descripcion,caption,menu) values'
    +'(107,"Edición Facturas","Edición de Facturas",3)';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='insert into Privilegio (id_privilegio,descripcion,caption,menu) values'
    +'(108,"Edición Vales de Consumo","Edición de Vales de Consumo",3)';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='insert into Privilegio (id_privilegio,descripcion,caption,menu) values'
    +'(109,"Edición Notas de Ajuste","Edición Notas de Ajuste",3)';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='CREATE TABLE NOTA_CREDITO'
       +' (ID_NOTACREDITO	       	INTEGER ,'
       +'    NC_FECHA			DATE				,'
       +'     NC_NDOCTO	       	INTEGER				,'
       +'         NC_ESTADO	       	INTEGER				,         '
       +'         NC_TIPO	       	INTEGER				,          '
       +'         NC_CLASE	       	INTEGER				,           '
       +'         ID_PROVEEDOR	       	INTEGER			,            '
       +'         ID_MOV       	INTEGER			                     '
       +'                                 )';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='alter table nota_credito drop id_notacredito, add id_notacredito autoinc';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='CREATE TABLE DETALLE_NC('
        +'        ID_NOTACREDITO	       	INTEGER ,'
        +'        ID_ARTICULO	       	INTEGER,'
        +'        DNC_PRECIOUNIT	       	FLOAT				,'
        +'        DNC_CANTIDAD		       	FLOAT				,'
        +'        ID_PROVEEDOR	       	INTEGER                                   )';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    if (VersionSW<20030722) then begin
      s:='alter table movart add tipo integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='update movart set tipo=0 where descripcion like "Cierre%"';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='update movart set tipo=1 where descripcion like "Factura%"';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='update  movart set tipo=2 where descripcion like "Transferencia%"';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='update movart set tipo=3 where descripcion like "Produccion%"';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='update movart set tipo=4 where descripcion like "Reb%"';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    if (VersionSW<20030616) then begin
      ModuloBD.QAdd.Close;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('alter table mesa add id_centroingreso integer');
      try
      ModuloBD.QAdd.ExecSQL;
      Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
      except;
      Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
      end;

      ModuloBD.QAdd.Close;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('update mesa m set id_centroingreso=(select id_centroingreso from operador o'
          +' where o.id_operador=m.creador) ');
      try
      ModuloBD.QAdd.ExecSQL;
      Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
      except;
      Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
      end;

      ModuloBD.QAdd.Close;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('    Create TABLE docto_cliente (id_mesa integer,'
      +'id_tipodocto integer,'
      +'ndocto varchar(20), '
      +'monto numeric, '
      +'fecha date, '
      +'PRIMARY KEY (id_mesa,id_tipodocto,ndocto) '
      +' )');
      try
      ModuloBD.QAdd.ExecSQL;
      Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
      except;
      Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
      end;

      ModuloBD.QAdd.Close;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('alter table detmovart add id_centroingreso integer');
      try
      ModuloBD.QAdd.ExecSQL;
      Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
      except;
      Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
      end;
    end;

    if (VersionSW<20030606) then begin
      ModuloBD.QAdd.Close;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('alter table factura add id_mov integer');
      try
      ModuloBD.QAdd.ExecSQL;
      Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
      except;
      Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
      end;
      ModuloBD.QAdd.Close;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('alter table facturahist add id_mov integer');
      try
      ModuloBD.QAdd.ExecSQL;
      Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
      except;
      Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
      end;

    end;
    if (VersionSW<20030512) then begin
      ModuloBD.QAdd.Close;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('alter table detmovart add id_detmovart autoinc');
      try
      ModuloBD.QAdd.ExecSQL;
      Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
      except;
      Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
      end;
    end;

    if (VersionSW<20030510) then begin
      ModuloBD.QAdd.Close;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('alter table rptcingreso add  ingresoci numeric');
      try
      ModuloBD.QAdd.ExecSQL;
      Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
      except;
      Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
      end;
      ModuloBD.QAdd.Close;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('update detmovart set id_boddestino=0 where bdestino like "CI%"');
      try
      ModuloBD.QAdd.ExecSQL;
      Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
      except;
      Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
      end;

    end;
    if (VersionSW<20030428) then begin
      ModuloBD.QAdd.Close;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('delete from detmovart where id_boddestino=0');
      try
      ModuloBD.QAdd.ExecSQL;
      Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
      except;
      Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
      end;
      ModuloBD.QAdd.Close;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('update detmovart set id_boddestino=0 where bdestino like "CI%"');
      try
      ModuloBD.QAdd.ExecSQL;
      Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
      except;
      Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
      end;

    end;
    if (VersionSW<20030427) then begin
      ModuloBD.QAdd.Close;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('insert into funcion (id_funcion,id_categoria,nombre,descripcion) values '
      +' (42,1,"ProdLibreBtn",'
      +'  "Producto Libre asociado a familia...")');
      try
      ModuloBD.QAdd.ExecSQL;
      Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
      except;
      Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
      end;
      {s:='alter table pedido add cant numeric';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='update pedido set cant=cast(cantidad as numeric)';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='alter table pedido drop cantidad, add cantidad  numeric';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='update pedido set cantidad=cast(cant as numeric)';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='alter table pedido drop cant';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:='alter table ventahist add cant numeric';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='update ventahist set cant=cast(cantidad as numeric)';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='alter table ventahist drop cantidad, add cantidad  numeric';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='update ventahist set cantidad=cast(cant as numeric)';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='alter table ventahist drop cant';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');}


    end;
    if (VersionSW<20030328) then begin
      ModuloBD.QAdd.Close;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('select id_articulo from detmovart where costoUnit is null or CostoUnit=0 group by id_articulo');
      ModuloBD.QAdd.open;
      while not ModuloBD.QAdd.eof do begin
       squery:='update detmovart set CostoUnit='+n2bd(FnCostoPromArtInv(ModuloBD.QAdd.fieldbyname('id_articulo').asinteger))
       +' where id_articulo='+ModuloBD.QAdd.fieldbyname('id_articulo').asstring;
       PQuery(ModuloBD.QWorK,squery,'e','Migrar:Set actualiza CostoUnit');
       ModuloBD.QAdd.next;
      end;


      ModuloBD.QAdd.Close;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('update detmovart set id_bodega=0 where id_bodega is null');
      try
      ModuloBD.QAdd.ExecSQL;
      Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
      except;
      Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
      end;
      ModuloBD.QAdd.Close;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('update detmovart set id_bodega=0 where id_bodega is null');
      try
      ModuloBD.QAdd.ExecSQL;
      Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
      except;
      Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
      ModuloBD.QAdd.Close;
      end;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('update detmovart set id_centroIngreso=id_bodDestino where id_bodega=0');
      try
      ModuloBD.QAdd.ExecSQL;
      Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
      except;
      Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
      end;
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('update detmovart set id_centroIngreso=id_bodega where id_bodega<>0 and id_centroIngreso is null');
      try
      ModuloBD.QAdd.ExecSQL;
      Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
      except;
      Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
      end;

    end;

    if (VersionSW<20030327) then begin
        ModuloBD.QAdd.Close;
        ModuloBD.QAdd.Sql.Clear;
        ModuloBD.QAdd.sql.add('insert into bodega (id_bodega,nombre) values (0,"COMPRA PROVEEDOR")');
        try
        ModuloBD.QAdd.ExecSQL;
        Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
        except;
        Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
        end;
        ModuloBD.QAdd.Close;
        ModuloBD.QAdd.Sql.Clear;
        ModuloBD.QAdd.sql.add('alter table detmovart add BDestino char(25)');
        try
        ModuloBD.QAdd.ExecSQL;
        Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
        except;
        Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
        end;

        ModuloBD.QAdd.Close;
        ModuloBD.QAdd.Sql.Clear;
        ModuloBD.QAdd.sql.add('alter table detmovart add Borigen char(25)');
        try
        ModuloBD.QAdd.ExecSQL;
        Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
        except;
        Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
        end;

        ModuloBD.QAdd.Close;
        ModuloBD.QAdd.Sql.Clear;
        ModuloBD.QAdd.sql.add('update detmovart d set borigen =(Select nombre from bodega b where b.id_bodega=d.id_bodOrigen)');
        try
       // ModuloBD.QAdd.ExecSQL;
        Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
        except;
        Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
        end;

        ModuloBD.QAdd.Close;
        ModuloBD.QAdd.Sql.Clear;
        ModuloBD.QAdd.sql.add('update detmovart d set bdestino =(Select nombre from bodega b where b.id_bodega=d.id_bodDestino)');
        try
        ModuloBD.QAdd.ExecSQL;
        Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
        except;
        Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
        end;

        ModuloBD.QAdd.Close;
        ModuloBD.QAdd.Sql.Clear;
        ModuloBD.QAdd.sql.add('alter table fpago_mesahist add id_fpago_mesahist autoinc');
        try
        ModuloBD.QAdd.ExecSQL;
        Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
        except;
        Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
        end;

        ModuloBD.QAdd.Close;
        ModuloBD.QAdd.Sql.Clear;
        ModuloBD.QAdd.sql.add('alter table ventahist add id_ventahist autoinc');
        try
        ModuloBD.QAdd.ExecSQL;
        Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
        except;
        Writeln(arch,DatetimeToStr(Now)+'- NOK -'+ModuloBD.QAdd.sql.strings[0]);
        end;

    end; //version 20030327
    if (VersionSW<20031228) then begin
      s:='alter table docto_cliente add id_cliente integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    if (VersionSW<20031231) then begin
      s:='alter table credito_cliente add numero integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    if (VersionSW<20040115) then begin
      s:='alter table perfil add nivel integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='update perfil set nivel=0';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    if (VersionSW<20040116) then begin
      s:='CREATE TABLE TURNO ('
      +' FECHA	       	DATE NOT NULL       ,'
      +'    ID_TURNO	       	INTEGER	NOT NULL    ,'
      +' INICIO              TIME		    ,'
      +'    TERMINO              TIME		    ,'
      +'    PRIMARY KEY(FECHA,ID_TURNO))';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='alter table docto_cliente add id_turno integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='alter table boletas add id_turno integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='update docto_cliente set id_turno=1';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      s:='update boletas set id_turno=1';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    if (VersionSW<20040203) then begin

       s:='alter table conf_sistema add id_local integer';  // llenarlo con el numero de local que le corresponde
       PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      If (motorBD=BDPARADOX) then begin
        s:='alter table arqueo_caja add id autoinc';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

        s:='alter table doctos_anul add id_docto_anul autoinc';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end
      else begin
        s:='alter table arqueo_caja add id integer auto_increment not null, add primary key (id)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

        s:='alter table doctos_anul add id_docto_anul integer auto_increment not null, add primary key (id_docto_anul)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end;

      //s:='delete from doctos_anul where numero < 0';  // requerimiento del sincronizador
      //PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040218) then begin
      If (motorBD=BDPARADOX) then begin
        s:='CREATE INDEX idx_cliente ON "credito_cliente" (ID_CLIENTE,FACTURADO,PAGADO)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

        s:='CREATE INDEX idx_cliente_padre_tipo ON "clientes" (ID_CLIENTE,ID_PADRE,TIPO)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end
      else begin
        s:='alter table credito_cliente add KEY idx_cliente (ID_CLIENTE,FACTURADO,PAGADO)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

        s:='alter table clientes add KEY idx_cliente_padre_tipo (ID_CLIENTE,ID_PADRE,TIPO)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end;
    end;

    if (VersionSW<20040220) then begin
      If (motorBD=BDMYSQL) then begin
        s:='alter table campo_documento modify x float';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

        s:='alter table campo_documento modify y float';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end;
    end;

    if (VersionSW<20040302) then begin
      s:='alter table tipo_pago modify valor1 float';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040303) then begin

      If (motorBD=BDMYSQL) then begin
        RespaldarTabla('Stock_Bodega');
        RehacerStockBodega_con_PK;

        {s:='select id_articulo from articulo';
        PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');

        ModuloBD.QAdd.first;
        while not ModuloBD.QAdd.eof do begin
          DetMovArtenStock(ModuloBD.QAdd.Fields[0].AsInteger,fnid_movcp,0);
          ModuloBD.QAdd.next;
        end; }

        s:='select id_articulo from stock_bodega';
        PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');

        ModuloBD.QAdd.first;
        while not ModuloBD.QAdd.eof do begin
          s:=' SELECT u.abrev'
          +' FROM articulo a, conversion_unid c, unidad u'
          +' WHERE a.id_articulo=c.id_articulo'
          +' AND c.id_unid_inventario=u.id_unidad'
          +' AND a.id_articulo = ' + ModuloBD.QAdd.Fields[0].asstring;

          PQuery(ModuloBD.QVacia,s,'o','ActualizaBD');

          If not ModuloBD.QVacia.eof then begin
            s:='UPDATE stock_Bodega set UNID="'+ModuloBD.QVacia.Fields[0].asstring+'" WHERE id_articulo='+ ModuloBD.QAdd.Fields[0].asstring;
            PQuery(ModuloBD.QVacia2,s,'e','ActualizaBD');
          end;

          ModuloBD.QAdd.next;
        end;   // del while
      end;    // de si motor es mysql
    end;     // fin version 20040303

    if (VersionSW<20040309) then begin

      If (motorBD=BDMYSQL) then begin
        s:=' CREATE TABLE cliefact ('
          +'  RUT VARCHAR(12) default NULL,'
          +'  COD FLOAT default NULL,'
          +'  EMPRESA VARCHAR(58) default NULL,'
          +'  TIPO FLOAT default NULL,'
          +'  CODGIR FLOAT default NULL,'
          +'  GIRO VARCHAR(30) default NULL,'
          +'  DIRECCION VARCHAR(35) default NULL,'
          +'  COMUNA VARCHAR(20) default NULL,'
          +'  LEGAL VARCHAR(30) default NULL,'
          +'  RUTL VARCHAR(12) default NULL,'
          +'  COMPRAS VARCHAR(30) default NULL,'
          +'  FECHANAC DATE default NULL,'
          +'  ATENCION VARCHAR(35) default NULL,'
          +'  CIUDAD VARCHAR(30) default NULL,'
          +'  CASILLA VARCHAR(15) default NULL,'
          +'  FONO VARCHAR(8) default NULL,'
          +'  VEND FLOAT default NULL,'
          +'  COB FLOAT default NULL,'
          +'  SECTOR FLOAT default NULL,'
          +'  REGION FLOAT default NULL,'
          +'  DIAS FLOAT default NULL,'
          +'  FACTURA FLOAT default NULL,'
          +'  ULFACTURA DATE default NULL,'
          +'  MULFACTURA FLOAT default NULL,'
          +'  DESC1 FLOAT default NULL,'
          +'  DESC2 FLOAT default NULL,'
          +'  MAXCRE FLOAT default NULL,'
          +'  OBS INTEGER default 0,'
          +'  TIPOPAGO VARCHAR(10) default NULL,'
          +'  CTA_CODIGO VARCHAR(12) default NULL,'
          +'  CCO_CODIGO VARCHAR(7) default NULL,'
          +'  LSEND INTEGER default 0'
          +') TYPE=MyISAM;';
          PQuery(ModuloBD.QVacia2,s,'e','ActualizaBD');
      end;
    end;

    if (VersionSW<20040315) then begin
      If (motorBD=BDMYSQL) then begin
        s:=' CREATE table rptVentaHorario ('
          +' Total float default 0,'
          +' Fecha date default NULL,'
          +' id_producto integer default NULL,'
          +' id_familia integer default NULL,'
          +' producto varchar(100) default NULL,'
          +' familia varchar(100) default NULL,'
          +' periodo integer default NULL,'
          +' TotalPeriodo float default NULL)'
          +' TYPE=MyISAM;';
        PQuery(ModuloBD.QVacia2,s,'e','ActualizaBD');

        s:=' SELECT * FROM privilegio WHERE CAPTION="Venta por Horario"';
        PQuery(ModuloBD.QVacia,s,'o','ActualizaBD');
        If ModuloBD.QVacia.eof then begin
          s:=' SELECT MAX(id_privilegio) AS max_id FROM privilegio';
          PQuery(ModuloBD.QVacia2,s,'o','ActualizaBD');

          s:=' INSERT INTO privilegio (ID_PRIVILEGIO,DESCRIPCION,MENU,CAPTION) VALUES '
          +' ('+(IntToStr(ModuloBD.QVacia2.FieldByName('max_id').asinteger + 1 )) +',"Reporte de Venta por Horarios",9,"Venta por Horario")';
          PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
        end;
      end;
    end;

    if (VersionSW<20040326) then begin
      s:=' SELECT MAX(id_privilegio) AS max_id FROM privilegio';
      PQuery(ModuloBD.QVacia2,s,'o','ActualizaBD');
      id:=ModuloBD.QVacia2.fieldbyname('max_id').asinteger;

      s:=' SELECT * FROM privilegio WHERE CAPTION="Consumo Directo"';
      PQuery(ModuloBD.QVacia,s,'o','ActualizaBD');
      If ModuloBD.QVacia.eof then begin
        inc(id);
        s:=' INSERT INTO privilegio (ID_PRIVILEGIO,DESCRIPCION,MENU,CAPTION) VALUES '
        +' ('+IntToStr(id)+',"Consumo Directo",3,"Consumo Directo")';
        PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      end;

      s:=' SELECT * FROM privilegio WHERE CAPTION="Nota de Crédito"';
      PQuery(ModuloBD.QVacia,s,'o','ActualizaBD');
      If ModuloBD.QVacia.eof then begin
        inc(id);
        s:=' INSERT INTO privilegio (ID_PRIVILEGIO,DESCRIPCION,MENU,CAPTION) VALUES '
        +' ('+IntToStr(id)+',"Nota de Crédito",3,"Nota de Crédito")';
        PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      end;

      s:=' SELECT * FROM privilegio WHERE CAPTION="Nota de Débito"';
      PQuery(ModuloBD.QVacia,s,'o','ActualizaBD');
      If ModuloBD.QVacia.eof then begin
        inc(id);
        s:=' INSERT INTO privilegio (ID_PRIVILEGIO,DESCRIPCION,MENU,CAPTION) VALUES '
        +' ('+IntToStr(id)+',"Nota de Débito",3,"Nota de Débito")';
        PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      end;

      s:=' SELECT * FROM privilegio WHERE CAPTION="Ajuste Bodega"';
      PQuery(ModuloBD.QVacia,s,'o','ActualizaBD');
      If ModuloBD.QVacia.eof then begin
        inc(id);
        s:=' INSERT INTO privilegio (ID_PRIVILEGIO,DESCRIPCION,MENU,CAPTION) VALUES '
        +' ('+IntToStr(id)+',"Ajuste Bodega",3,"Ajuste Bodega")';
        PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      end;

      s:=' SELECT * FROM privilegio WHERE CAPTION="Cotizaciones"';
      PQuery(ModuloBD.QVacia,s,'o','ActualizaBD');
      If ModuloBD.QVacia.eof then begin
        inc(id);
        s:=' INSERT INTO privilegio (ID_PRIVILEGIO,DESCRIPCION,MENU,CAPTION) VALUES '
        +' ('+IntToStr(id)+',"Cotizaciones",3,"Cotizaciones")';
        PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      end;
    end;

    if (VersionSW<20040401) then begin
      s:='alter table guia add id_mov integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040402) then begin
      If (motorBD=BDMYSQL) then begin
        s:=' CREATE TABLE parametro ('
        +' codigo int(11) NOT NULL default "0",'
        +' nombre varchar(50) NOT NULL default "",'
        +' valor float NOT NULL default "0",'
        +' activo int(1) NOT NULL default "0",'
        +' PRIMARY KEY (codigo)'
        +' ) TYPE=MyISAM;';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end else begin
        s:=' CREATE TABLE parametro'
          +' (codigo integer,'
          +' nombre CHAR(50),'
          +' valor NUMERIC(10,2),'
          +' activo integer,'
          +' PRIMARY KEY (codigo))';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end;

      s:=' SELECT * FROM parametro WHERE codigo=1';
      PQuery(ModuloBD.QVacia,s,'o','ActualizaBD');
      If ModuloBD.QVacia.eof then begin
        s:='INSERT INTO parametro (codigo,nombre,valor,activo) VALUES (1,"Ultimo Precio",1,1)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end;
    end;

    if (VersionSW<20040415) then begin
      s:='DELETE FROM stock_bodega WHERE id_bodega=0';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:='DELETE FROM rptcierretmp where cod_bod=0';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      If (motorBD=BDMYSQL) then begin  // id_notacredito debe ser auto_increment
        s:='SELECT id_notacredito FROM nota_credito WHERE id_notacredito > 0';
        PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');

        If ModuloBD.QAdd.Eof then begin
          s:='ALTER TABLE nota_credito MODIFY id_notacredito integer auto_increment not null, add primary key (id_notacredito)';
          PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
        end;
      end;
    end;

    if (VersionSW<20040421) then begin
      If (motorBD=BDMYSQL) then begin
        s:='ALTER TABLE clientes ADD ACTIVO INTEGER DEFAULT 1';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

        s:='ALTER TABLE centro_costo ADD ACTIVO INTEGER DEFAULT 1';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end else begin
        s:='ALTER TABLE clientes ADD ACTIVO INTEGER';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

        s:='ALTER TABLE centro_costo ADD ACTIVO INTEGER';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

        s:='SELECT * FROM clientes WHERE activo IS NOT NULL';  // por si retroceden la version, para que no deje activos clientes que antes estaban inactivos
        PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');

        If ModuloBD.QAdd.eof then begin
          s:='UPDATE clientes SET activo=1';
          PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
        end;

        s:='SELECT * FROM centro_costo WHERE activo IS NOT NULL';  // por si retroceden la version, para que no deje activos centros de costo que antes estaban inactivos
        PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');

        If ModuloBD.QAdd.eof then begin
          s:='UPDATE centro_costo SET activo=1';
          PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
        end;
      end;
    end;

    if (VersionSW<20040429) then begin
      s:='ALTER TABLE tipo_pago ADD VALOR1 FLOAT';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:='alter table guia add id_proveedor integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:='alter table transferencia add id_mov integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:='alter table detalle_transferencia add costounit numeric';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:='alter table det_transferhist add costounit numeric';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:='alter table transferenciahist add id_mov integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      If (motorBD=BDMYSQL) then begin    // hay tablas con contacto.id_contacto como primary key pero no autoinc, por ello las dos sentencias
        s:='ALTER TABLE contacto MODIFY id_contacto INTEGER NOT NULL AUTO_INCREMENT, ADD PRIMARY KEY (id_contacto)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

        s:='ALTER TABLE contacto MODIFY id_contacto INTEGER NOT NULL AUTO_INCREMENT';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end;
    end;

    if (VersionSW<20040506) then begin
      s:=' ALTER TABLE parametro ADD valor_str varchar(100)';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:=' SELECT * FROM parametro WHERE codigo=2';
      PQuery(ModuloBD.QVacia,s,'o','ActualizaBD');
      If ModuloBD.QVacia.eof then begin
        s:='INSERT INTO parametro (codigo,nombre,valor,valor_str,activo) VALUES (2,"IP Servidor",0,"server",1)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end;
    end;

    if (VersionSW<20040510) then begin
      s:=' SELECT * FROM parametro WHERE codigo=3';
      PQuery(ModuloBD.QVacia,s,'o','ActualizaBD');
      If ModuloBD.QVacia.eof then begin
        s:='INSERT INTO parametro (codigo,nombre,valor,valor_str,activo) VALUES (3,"Interprete de Comandos",0,"COMMAND.COM",1)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end;
    end;

    if (VersionSW<20040512) then begin
      s:=' SELECT * FROM parametro WHERE codigo=4';
      PQuery(ModuloBD.QVacia,s,'o','ActualizaBD');
      If ModuloBD.QVacia.eof then begin
        s:='INSERT INTO parametro (codigo,nombre,valor,valor_str,activo) VALUES (4,"Genera Archivos Cory (0=no, 1=si)",0,NULL,1)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end;
    end;

    if (VersionSW<20040513) then begin
      If (motorBD=BDPARADOX) then begin
        s:='CREATE INDEX idx_articulo_bodega ON "stock_bodega" (ID_ARTICULO,ID_BODEGA)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

        s:='CREATE INDEX idx_articulo ON "cingreso_bodega" (ID_ARTICULO)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end
      else begin
        s:='alter table stock_bodega add KEY idx_articulo_bodega (ID_ARTICULO,ID_BODEGA)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

        s:='alter table cingreso_bodega add KEY idx_articulo (ID_ARTICULO)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end;
    end;

    if (VersionSW<20040517) then begin
      If (motorBD=BDPARADOX) then begin
        s:='CREATE INDEX idx_articulo ON "detmovart" (ID_ARTICULO)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

        s:='CREATE INDEX idx_id_mov ON "detmovart" (ID_MOV)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end
      else begin
        s:='alter table detmovart add KEY idx_articulo (ID_ARTICULO)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

        s:='alter table detmovart add KEY idx_id_mov (ID_MOV)';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      end;
    end;

    if (VersionSW<20040518) then begin    // esta es una correccion, se estaba repitiendo el privilegio venta por horario
      s:=' SELECT MAX(id_privilegio) AS max_id FROM privilegio';
      PQuery(ModuloBD.QVacia,s,'o','ActualizaBD');
      tmp:=IntToStr(ModuloBD.QVacia.fieldByName('max_id').asinteger + 1);

      s:=' SELECT id_privilegio FROM privilegio WHERE caption="Venta por Horario" OR caption="Venta por Horarios"';
      PQuery(ModuloBD.QVacia,s,'o','ActualizaBD');

      While not ModuloBD.QVacia.eof do begin
        s:=' UPDATE perfil_privilegio SET id_privilegio = "'+tmp+'" WHERE id_privilegio="'+ModuloBD.QVacia.fieldByName('id_privilegio').asstring+'"';
        PQuery(ModuloBD.QVacia2,s,'e','ActualizaBD');
        ModuloBD.QVacia.Next;
      end;

      s:=' DELETE FROM privilegio WHERE caption="Venta por Horario" OR caption="Venta por Horarios"';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:=' INSERT INTO privilegio (ID_PRIVILEGIO,DESCRIPCION,MENU,CAPTION) VALUES '
      +' ('+ tmp +',"Reporte de Venta por Horarios",9,"Venta por Horario")';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040519) then begin
      s:=' INSERT INTO parametro (codigo,nombre,valor,activo,valor_str) VALUES (5,"MONTOMINDOCTO",180,1,"")';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040520) then begin
      If (motorBD=BDMYSQL) then begin
        s:=' ALTER TABLE subreceta MODIFY porciones FLOAT(11,2)';
        PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      end;
    end;

    if (VersionSW<20040525) then begin
      If (motorBD=BDMYSQL) then begin
        s:=  ' CREATE TABLE rptcuadratura ('
           + ' id_centroIngreso int(11),'
           + ' nombre varchar(100),'
           + ' tipo_pago varchar(100),'
           + ' id_tipopago int(11),'
           + ' monto float(11,2),'
           + ' propina float(11,2),'
           + ' cigarros float(11,2),'
           + ' diferencia float(11,2)) Type=InnoDb';
        PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      end else begin
        s:=  ' CREATE TABLE rptcuadratura ('
         + ' id_centroIngreso integer,'
         + ' nombre varchar(100),'
         + ' tipo_pago varchar(100),'
         + ' id_tipopago integer,'
         + ' monto float,'
         + ' propina float,'
         + ' cigarros float,'
         + ' diferencia float)';
        PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      end;
    end;

    if (VersionSW<20040531) then begin
      If (motorBD=BDMYSQL) then begin
        s:=  ' ALTER TABLE tipo_docto ADD tipo int(11) default 0';
        PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      end else begin
        s:=  ' ALTER TABLE tipo_docto ADD tipo integer';
        PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      end;

      s:=  ' INSERT INTO parametro (codigo,nombre,valor,activo) VALUES (6,"Mostrar Propina,Cigarros (CD)",0,1)';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040601) then begin
      s:=  ' UPDATE articulo SET activo = 1 WHERE activo <> 0 OR activo IS NULL OR activo=""';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040630) then begin
      s:=  ' insert into parametro (codigo,nombre,valor,activo) values (7,"PRINTCTAFAMILIA",0,1)';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:=  ' alter table grupomayor add pOrden integer';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040711) then begin
      If (motorBD=BDMYSQL) then begin
        s:=' CREATE TABLE detalle_guia ( '
         + ' ID_GUIA int(11) default NULL,'
         + ' ID_ARTICULO int(11) default NULL,'
         + ' CANTIDAD float default NULL,'
         + ' PRECIO float default NULL,'
         + ' CANTIDAD2 float default NULL,'
         + ' PRECIO2 float default NULL,'
         + ' KEY idx_id_guia (id_guia)'
         + ' ) TYPE=InnoDb;';
         PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
       end else begin
         s:=' CREATE TABLE detalle_guia ( '
         + ' ID_GUIA integer,'
         + ' ID_ARTICULO integer,'
         + ' CANTIDAD float,'
         + ' PRECIO float,'
         + ' CANTIDAD2 float,'
         + ' PRECIO2 float)';
         PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

         s:='CREATE index idx_id_guia on detalle_guia (id_guia)';
         PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
       end;
    end;

    if (VersionSW<20040713) then begin
      s:=  ' insert into parametro (codigo,nombre,valor,activo) values (8,"Muestra Stock Actual (toma Inv.)",0,1)';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040726) then begin
      s:=  ' insert into privilegio (id_privilegio,descripcion,menu,caption) values (121,"Reporte de Notas de Crédito",9,"Notas de Crédito")';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040729) then begin
      s:=  ' update parametro set codigo=12 where codigo = 9 and nombre = "Usar Inventario Parcial"';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:=  ' insert into parametro (codigo,nombre,valor,activo) values (12,"Usar Inventario Parcial",0,1)';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040730) then begin
      If (motorBD=BDMYSQL) then begin
        s:=' CREATE TABLE inventario_parcial ('
          +' id int(11) NOT NULL auto_increment,'
          +' id_articulo int(11) NOT NULL default "0",'
          +' id_bodega int(11) NOT NULL default "0",'
          +' fecha date default NULL,'
          +' stock_actual float(11,2) default "0.00",'
          +' stock_real float(11,2) default "0.00",'
          +' PRIMARY KEY  (id),'
          +' UNIQUE KEY art_bod_fecha (id_articulo,id_bodega,fecha),'
          +' KEY articulo_bodega (id_articulo,id_bodega)'
          +' ) TYPE=InnoDB;';
      end else begin
         s:=' CREATE TABLE inventario_parcial ('
          +' id autoinc,'
          +' id_articulo integer,'
          +' id_bodega integer,'
          +' fecha date,'
          +' stock_actual numeric(11,2),'
          +' stock_real numeric(11,2),'
          +' PRIMARY KEY (id)';
      end;
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040815) then begin
      If (motorBD=BDMYSQL) then begin
        s:='ALTER TABLE guia ADD estado2 int(11)';
      end else begin
        s:='alter table guia add estado2 integer';
      end;
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040823) then begin
      s:='insert into Tipo_registro (id_tipo_registro,nombre) values (14,"Nueva Nota Ajuste")';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='insert into Tipo_registro (id_tipo_registro,nombre) values (15,"Modifico Nota Ajuste")';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='insert into Tipo_registro (id_tipo_registro,nombre) values (16,"Borro Nota Ajuste")';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040901) then begin
      If (motorBD=BDMYSQL) then
        s:=' CREATE TABLE detalle_guiahist ('
        +' ID_GUIA int(11) default NULL,'
        +' ID_ARTICULO int(11) default NULL,'
        +' CANTIDAD float default NULL,'
        +' PRECIO float default NULL,'
        +' CANTIDAD2 float default NULL,'
        +' PRECIO2 float default NULL,'
        +' KEY idx_id_guia (ID_GUIA)'
        +' ) TYPE=InnoDB;'
      else
        s:=' CREATE TABLE detalle_guiahist ('
        +' ID_GUIA integer,'
        +' ID_ARTICULO integer,'
        +' CANTIDAD numeric(11,2),'
        +' PRECIO numeric(11,2),'
        +' CANTIDAD2 numeric(11,2),'
        +' PRECIO2 numeric(11,2))';


      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:=  ' alter table guiahist add id_proveedor integer';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

    end;

    if (VersionSW<20040926) then begin
      s:='insert into Tipo_registro (id_tipo_registro,nombre) values (17,"Nueva Transferencia")';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='insert into Tipo_registro (id_tipo_registro,nombre) values (18,"Modifico Transferencia")';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='insert into Tipo_registro (id_tipo_registro,nombre) values (19,"Borro Transferencia")';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040928) then begin
      s:='alter table tipo_docto add tipo_cierrefiscal char(1)';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040929) then begin
      s:='UPDATE privilegio SET descripcion="Cierre Diario",caption="Cierre Diario" '
        + 'WHERE descripcion="Cuadratura Diaria"';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='insert into privilegio (ID_PRIVILEGIO,DESCRIPCION,MENU,CAPTION) VALUES ('
        + '122,"Cierre Turno",8,"Cierre Turno")';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20040930) then begin
      s:='insert into unidad (ID_UNIDAD, NOMBRE, ABREV) VALUES (0,"No Definido", "ND")';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='Update subreceta set unidprod=0 Where unidprod is null';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20041002) then begin
      s:='ALTER TABLE factura ADD Fecha_Sistema date';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='UPDATE factura SET Fecha_Sistema = Fecha';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='ALTER TABLE facturahist ADD Fecha_Sistema date';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='UPDATE facturahist SET Fecha_Sistema = Fecha';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    //traspasando detalles de ordenes antiguas, a detalles de guias (tabla detalle_guia es nueva)
    if (VersionSW<20041022) then begin
      s:='SELECT id_guia,id_orden FROM guia WHERE id_orden IS NOT NULL and id_orden<>0';
      PQuery(ModuloBD.QVacia,s,'o','ActualizaBD');

      While not ModuloBD.QVacia.eof do begin
        s:='SELECT id_guia FROM detalle_guia WHERE id_guia='+ModuloBD.QVacia.fieldByName('id_guia').asstring;
        PQuery(ModuloBD.QVacia2,s,'o','ActualizaBD');

        If ModuloBD.QVacia2.Eof then begin
          s:='SELECT ID_ARTICULO, CANTIDAD, PRECIO FROM detalle_orden WHERE id_orden='+ModuloBD.QVacia.fieldByName('id_orden').asstring;
          PQuery(ModuloBD.QVacia2,s,'o','ActualizaBD');
          While not ModuloBD.QVacia2.Eof do begin
            s:=' INSERT INTO detalle_guia (ID_GUIA, ID_ARTICULO, CANTIDAD, PRECIO, CANTIDAD2, PRECIO2) VALUES ('
              +' "'+ModuloBD.QVacia.fieldByName('id_guia').asstring+'",'
              +' "'+ModuloBD.QVacia2.fieldByName('id_articulo').asstring+'",'
              +' 0,'
              +' 0,'
              +' "'+ModuloBD.QVacia2.fieldByName('cantidad').asstring+'",'
              +' "'+ModuloBD.QVacia2.fieldByName('precio').asstring+'")';
            PQuery(ModuloBD.QVacia3,s,'e','ActualizaBD');
            ModuloBD.QVacia2.Next;
          end;
        end;

        ModuloBD.QVacia.next;
      end;

      //----- lo mismo, pero con los detalles historicos
      s:='SELECT id_guia,id_orden FROM guiahist WHERE id_orden IS NOT NULL and id_orden<>0';
      PQuery(ModuloBD.QVacia,s,'o','ActualizaBD');

      While not ModuloBD.QVacia.eof do begin
        s:='SELECT id_guia FROM detalle_guiahist WHERE id_guia='+ModuloBD.QVacia.fieldByName('id_guia').asstring;
        PQuery(ModuloBD.QVacia2,s,'o','ActualizaBD');

        If ModuloBD.QVacia2.Eof then begin
          s:='SELECT ID_ARTICULO, CANTIDAD, PRECIO FROM detalle_ordenhist WHERE id_orden='+ModuloBD.QVacia.fieldByName('id_orden').asstring;
          PQuery(ModuloBD.QVacia2,s,'o','ActualizaBD');
          While not ModuloBD.QVacia2.Eof do begin
            s:=' INSERT INTO detalle_guiahist (ID_GUIA, ID_ARTICULO, CANTIDAD, PRECIO, CANTIDAD2, PRECIO2) VALUES ('
              +' "'+ModuloBD.QVacia.fieldByName('id_guia').asstring+'",'
              +' "'+ModuloBD.QVacia2.fieldByName('id_articulo').asstring+'",'
              +' 0,'
              +' 0,'
              +' "'+StrOkOrNull(ModuloBD.QVacia2.fieldByName('cantidad').asstring)+'",'
              +' "'+StrOkOrNull(ModuloBD.QVacia2.fieldByName('precio').asstring)+'")';
            PQuery(ModuloBD.QVacia3,s,'e','ActualizaBD');
            ModuloBD.QVacia2.next;
          end;
        end;

        ModuloBD.QVacia.next;
      end;

    end;

    if (VersionSW<20041024) then begin
      s:='alter table guia add FECHA_SISTEMA date';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='update guia set FECHA_SISTEMA = fecha where fecha_sistema is null';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20041025) then begin
      s:='alter table guiahist add FECHA_SISTEMA date';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='update guiahist set FECHA_SISTEMA = fecha where fecha_sistema is null';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='alter table guiahist add estado2 integer';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20041110) then begin
      s:='alter table clientes add USA_DELIVERY integer(11) default 0';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20041111) then begin
      If (motorBD=BDMYSQL) then begin
        s:=' ALTER TABLE subreceta MODIFY porciones FLOAT(11,2)';
        PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      end;
    end;

    if (VersionSW<20041112) then begin
      If (motorBD=BDMYSQL) then begin
        s:=' ALTER TABLE receta MODIFY porciones FLOAT(11,2)';
        PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      end;
    end;

    if (VersionSW<20041201) then begin
      s:='Insert into funcion (ID_FUNCION, ID_CATEGORIA, NOMBRE, DESCRIPCION) values (46,1,"OpenCashBtn","Abre Gaveta de Dinero"); ';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='Insert into funcion (ID_FUNCION, ID_CATEGORIA, NOMBRE, DESCRIPCION) values (47,1,"SetDiasFiscalBtn","Actualiza Día Fiscal"); ';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20041208) then begin
      If (motorBD=BDMYSQL) then begin
        s:='ALTER TABLE inventario_parcial ADD stock_teorico float(11,2) ';
        PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      end;
    end;

    if (VersionSW<20041209) then begin
      s:='INSERT INTO parametro VALUES (9,"REBAJE ARTICULO CLASE PRODUCTO",0,1,NULL);';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO parametro VALUES (10,"PRECUENTAS CON PRECIO CERO",0,1,NULL);';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO parametro VALUES (11,"IMPRESION DE PRECUENTAS EN IMPRESORA DEFAULT",0,0,NULL);';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20041210) then begin
      CreaTablaConstante('tipo_registro');
    end;

    if (VersionSW<20041228) then begin
      If (motorBD=BDMYSQL) then begin
        s:=' CREATE TABLE periodo_venta ('
          +' ID_PV int(11) NOT NULL auto_increment,'
          +' NOMBRE varchar(20) default NULL,'
          +' Hinicio time, '
          +' Htermino time, '
          +' PRIMARY KEY (ID_PV)'
          +' ) TYPE=InnoDB;';
        PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      end else begin
        s:=' CREATE TABLE periodo_venta ('
          +' id_pv autoinc,'
          +' nombre varchar(20),'
          +' hinicio time,'
          +' htermino time,'
          +' PRIMARY KEY (id_pv))';  
        PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      end;

    end;

    if (VersionSW<20041229) then begin
      s:='ALTER TABLE producto ADD ID_PV integer';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20041230) then begin
      s:=' INSERT INTO privilegio (ID_PRIVILEGIO,DESCRIPCION,MENU,CAPTION) VALUES ('
        +' 125,"Períodos de Venta de Productos",1,"Períodos de Venta")';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20050103) then begin
      s:='ALTER TABLE detalle_tipo_convenio ADD CAPTURA integer';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20050222) then begin
      s:='ALTER TABLE centro_costo ADD codigo varchar(25)';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='ALTER TABLE clientes ADD sobregiro integer(11)';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20050404) then begin
      s:='ALTER TABLE orden ADD (EXTERNA integer,EXT_NOMBRE varchar(40),EXT_DIRECCION varchar(30),EXT_FONO varchar(20))';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
    end;

    if (VersionSW<20050801) then begin
      s:=' CREATE TABLE deli_orden ( '
        +' ID_DELI_ORDEN int(11) NOT NULL auto_increment,'
        +' ID_CLIENTE int(11) NOT NULL default "0",'
        +' ID_DESTINO int(11) NOT NULL default "0",'
        +' ID_MESA int(11) NOT NULL default "0",'
        +' FECHA date default NULL,'
        +' HORA time default NULL,'
        +' TIEMPO_MAX int(4) NOT NULL default "20",'
        +' REPARTIDOR int(11) default NULL,'
        +' OBSERVACION varchar(200) default NULL,'
        +' PRIMARY KEY  (ID_DELI_ORDEN)'
        +' ) TYPE=InnoDB;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' CREATE TABLE deli_destino ('
        +' ID_DESTINO int(11) NOT NULL auto_increment,'
        +' ID_CLIENTE int(11) NOT NULL default "0",'
        +'   MAESTRO int(1) default "0",'
        +'   CALLE varchar(100) NOT NULL default "CALLE",'
        +'   NUMERO varchar(15) NOT NULL default "SIN NUMERO",'
        +'   DEPTO varchar(15) default NULL,'
        +'   BLOCK varchar(15) default NULL,'
        +'   OTRODATO varchar(100) default NULL,'
        +'   CIU_SEC_CODIGO char(3) NOT NULL default "",'
        +'   CONTACTO varchar(100) NOT NULL default "CONTACTO",'
        +'   FONO_CONTACTO varchar(100) default null,'
        +'   BORRADO int(1) NOT NULL default "0",'
        +'   PRIMARY KEY  (ID_DESTINO)'
        +' ) TYPE=InnoDB;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' CREATE TABLE deli_fpago ('
        +' ID_DELI_ORDEN int(11) default NULL,'
        +'   ID_MESA int(11) default NULL,'
        +'   TIPO_PAGO varchar(25) default NULL,'
        +'   MONTO int(11) default NULL,'
        +'   ID_TIPOPAGO int(11) default NULL,'
        +'   INFOPAGO varchar(50) default NULL,'
        +'   ID_CENTROINGRESO int(11) default NULL'
        +' ) TYPE=InnoDB;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' CREATE TABLE deli_fpago_original ( '
        +' ID_DELI_ORDEN int(11) default NULL,'
        +'   ID_TIPOPAGO int(11) default NULL,'
        +'   MONTO int(11) default NULL'
        +' ) TYPE=InnoDB;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' CREATE TABLE ciudad ( '
        +' ciu_sec_codigo char(3) NOT NULL default "",'
        +'   ciu_sec_nombre varchar(100) NOT NULL default "",'
        +'   ciu_prin_codigo char(3) NOT NULL default "",'
        +'   ciu_prin_nombre varchar(100) NOT NULL default ""'
        +' ) TYPE=InnoDB;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' CREATE TABLE calle ( '
        +' ciu_sec_codigo char(3) NOT NULL default "",'
        +'   calle varchar(100) NOT NULL default "",'
        +'   KEY idx_codigo (ciu_sec_codigo,calle),'
        +'   KEY idx_calle (calle)'
        +' ) TYPE=InnoDB;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:='ALTER TABLE familia ADD MAX_DESCUENTO INTEGER DEFAULT "100"';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO funcion VALUES (48,1,"DeliveryBtn","Delivery: Abre Modulo Delivery") ';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO funcion VALUES (49,1,"DeliveryPedidosBtn","Delivery: Muestra Pedidos en Curso") ';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

    end;

    if (VersionSW<20050817) then begin
      s:=' INSERT INTO privilegio (ID_PRIVILEGIO, DESCRIPCION, MENU, CAPTION) VALUES ('
        +' 126,"El Operador puede realizar DELIVERY",0,"Delivery")';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;
    
    if (VersionSW<20050830) then begin
      s:=' INSERT INTO privilegio (ID_PRIVILEGIO, DESCRIPCION, MENU, CAPTION) '
        +' VALUES (127,"Reporte de Productos Origen",9,"Productos Origen")';

      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20050831) then begin
      s:=' CREATE TABLE rptproductoorigen ( '
        +' ID_PRODUCTO int(11) NOT NULL default "0",'
        +' PRODUCTO varchar(100) NOT NULL default "",'
        +' ORIGEN varchar(255) NOT NULL default "", '
        +' CANTIDAD int(11) NOT NULL default "0", '
        +' TOTAL int(11) unsigned NOT NULL default "0"'
        +' ) TYPE=InnoDb;';

      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;


    if (VersionSW<20050904) then begin
      s:=' ALTER TABLE operador ADD repartidor integer(1) DEFAULT 1;';

      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;
    
    if (VersionSW<20050908) then begin
      s:=' ALTER TABLE deli_fpago_original ADD ID_MESA integer(11) NOT NULL';

      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;
    
    if (VersionSW<20050909) then begin
      s:=' ALTER TABLE deli_orden ADD FINALIZADA time default NULL';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE deli_orden ADD REPARTO time default NULL';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20050910) then begin
      s:=' ALTER TABLE deli_orden ADD RETIRO INTEGER default 0';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20050921) then begin
      s:=' ALTER TABLE producto ADD activo integer(1) DEFAULT 1;';

      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20050922) then begin
      s:=' ALTER TABLE conf_sistema ADD pie_adicional text DEFAULT Null;';

      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20050923) then begin
      s:='alter table operador add capturador integer default 0';

      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
      
      CreaTablaConstante('tipo_registro');
    end;
    
    if (VersionSW<20060106) then begin
      s:='alter table conf_sistema add FOLIO integer default 3000';

      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      CreaTablaConstante('tipo_registro');
    end;

    if (VersionSW<20060116) then begin
      s:=' alter table familia add EXENTA integer default 0';

      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then Writeln(arch,'Error:'+s);

    end;

    if (VersionSW<20060314) then begin
      s:=' delete from parametro where codigo between 14 and 18 ';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:=' INSERT INTO parametro (codigo, nombre, valor, activo, valor_str) VALUES '
        +' (14,"Delivery Ciudad Por Defecto",0,0,NULL)';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro (codigo, nombre, valor, activo, valor_str) VALUES '
        +' (15,"(CF) Usa cliente frecuente",0,0,NULL)';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro (codigo, nombre, valor, activo, valor_str) VALUES '
        +' (16,"(CF) Tipo de Puntaje por Defecto",1,0,NULL)';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro (codigo, nombre, valor, activo, valor_str) VALUES '
        +' (17,"(CF) Puntos virtuales Fecha Cumpleaños",0,0,NULL)';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

    end;

    if (VersionSW<20060411) then begin
      CreaTablaConstante('privilegio');
      CreaTablaConstante('funcion');

      s:=' CREATE TABLE premio ('
        +' ID_PREMIO int(4) NOT NULL default "0",'
        +' NOMBRE varchar(100) NOT NULL default "",'
        +' PUNTAJE int(11) NOT NULL default "0",'
        +' FACTOR int(4) NOT NULL default "0",'
        +' VALOR int(11) default "0",'
        +' PRIMARY KEY  (ID_PREMIO)'
        +' ) TYPE=InnoDb;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);  

      s:=' CREATE TABLE tipo_puntaje ('
        +' ID_TIPO int(4) NOT NULL auto_increment,'
        +' NOMBRE varchar(100) NOT NULL default "",'
        +' PRIMARY KEY  (ID_TIPO)'
        +' ) TYPE=Innodb;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then Writeln(arch,'Error:'+s);

      s:=' CREATE TABLE detalle_tipo_puntaje ('
        +' ID_TIPO int(4) NOT NULL default "0",'
        +' FACTOR int(4) NOT NULL default "0",'
        +' DESCRIPCION varchar(100) NOT NULL default "",'
        +' VALOR1 int(11) default "0",'
        +' VALOR2 int(11) default "0",'
        +' PUNTOS int(11) default "0",'
        +' MODO int(4) default "1",'
        +' PORCIENTO int(4) NOT NULL default "0",'
        +' UNIQUE KEY IDX_DET_PUNTAJE (ID_TIPO,FACTOR)'
        +' ) TYPE=Innodb;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' alter table clientes add CUMPLE date default NULL;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' alter table clientes add TIPO_PUNTAJE int(4) default NULL;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' alter table clientes add PUNTAJE int(11) default "0";';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' alter table clientes add EMAIL varchar(100) default "";';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' alter table pedido add PUNTOS_PREMIO int(11) unsigned default "0";';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' alter table fpago_mesa add PUNTOS_PREMIO int(11) unsigned default "0";';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' alter table fpago_mesahist add PUNTOS_PREMIO int(11) unsigned default "0";';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' alter table ventahist add PUNTOS_PREMIO int(11) unsigned default "0";';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' alter table producto add PUNTOS int(11) unsigned default "0";';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro VALUES (12,"Usar Inventario Parcial",0,1,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro VALUES (13,"CONVENIO CAPTURADOR",5001,1,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro VALUES (14,"Delivery Ciudad Por Defecto",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro VALUES (15,"(CF) Usa cliente frecuente",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro VALUES (16,"(CF) Tipo de Puntaje por Defecto",1,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro VALUES (17,"(CF) Puntos virtuales Fecha Cumpleaños",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060412) then begin
      CreaTablaConstante('funcion');
    end;

    if (VersionSW<20060421) then begin
      CreaTablaConstante('funcion');
      CreaTablaConstante('privilegio');
    end;

    if (VersionSW<20060502) then begin
      s:=' INSERT INTO parametro VALUES (18,"(FISCAL IBM) ENCABEZADO 1",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro VALUES (19,"(FISCAL IBM) ENCABEZADO 2",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro VALUES (20,"(FISCAL IBM) ENCABEZADO 3",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro VALUES (21,"(FISCAL IBM) ENCABEZADO 4",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro VALUES (22,"(FISCAL IBM) ENCABEZADO 5",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      //-----------

      s:=' INSERT INTO parametro VALUES (23,"(FISCAL IBM) PIE 1",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro VALUES (24,"(FISCAL IBM) PIE 2",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro VALUES (25,"(FISCAL IBM) PIE 3",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro VALUES (26,"(FISCAL IBM) PIE 4",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO parametro VALUES (27,"(FISCAL IBM) PIE 5",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060507) then begin
      s:=' INSERT INTO parametro VALUES (28,"(PDV) Usar Codigo de Barra",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE articulo ADD ID_RECETA integer(11);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      CreaTablaConstante('privilegio');
    end;

    if (VersionSW<20060513) then begin
      s:=' ALTER TABLE producto DROP CODBARRA;';  // anteriormente se habia agregado, pero ya no se usa
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' DROP TABLE deli_fpago;';  // anteriormente se habia agregado, pero ya no se usa (delivery)
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' insert into unidad (id_unidad,nombre,abrev) values (0,"No definida","ND");';  // asegurar que exista para correcto funcionamiento de recetas.
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      CreaTablaConstante('tipo_registro');
    end;

    if (VersionSW<20060514) then begin
      s:=' INSERT INTO parametro VALUES (28,"(PDV) Usar Codigo de Barra",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE articulo ADD ID_RECETA int(11);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      CreaTablaConstante('privilegio');
      CreaTablaConstante('tipo_registro');
    end;
    
    if (VersionSW<20060517) then begin
      s:=' CREATE TABLE producto_stock ( '
        +' ID_PRODUCTO int(11) NOT NULL default "0",'
        +' STOCKINI int(11) NOT NULL default "0",'
        +' STOCKACTUAL int(11) NOT NULL default "0",'
        +' STOCKMIN int(11) NOT NULL default "0",'
        +' PRIMARY KEY  (ID_PRODUCTO)'
        +' ) TYPE=InnoDb;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      CreaTablaConstante('privilegio');
    end;

    if (VersionSW<20060518) then begin
      s:=' ALTER TABLE pedido ADD ID_BODEGA int(11);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE ventahist ADD ID_BODEGA int(11);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060601) then begin
      CreaTablaConstante('privilegio');
    end;

    if (VersionSW<20060607) then begin  // para facturacion de guias
      s:=' ALTER TABLE docto_cliente ADD FACTURADA int(1) default 0;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE docto_cliente ADD PAGADA int(1) default 0;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE docto_cliente ADD NFACTURA int(11) default NULL;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060615) then begin  // para notas de credito
      s:=' ALTER TABLE detalle_docto_cliente ADD NOTA_CREDITO int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE tipo_docto ADD FACTOR int(4) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060616) then begin
      s:=' CREATE TABLE producto_asociado ( '
        +' CODIGO varchar(100) NOT NULL default "",'
        +' ID_PRODUCTO int(11) NOT NULL default "0",'
        +' ID_ARTICULO int(11) NOT NULL default "0",'
        +' DESCRIPCION varchar(100) NOT NULL default "",'
        +' PRIMARY KEY  (codigo)'
        +' ) TYPE=InnoDb;';

      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE guia ADD DESC_PORCENT int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE guia ADD DESC_MONTO int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE detalle_guia ADD DESC_MONTO float(8,2) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE producto_asociado ADD ID_ARTICULO int(11) NOT NULL default "0"';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060618) then begin
      CreaTablaConstante('tipo_registro');
    end;

    if (VersionSW<20060619) then begin
      s:=' ALTER TABLE guia ADD RECARGO_PORCENT int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE guia ADD RECARGO_MONTO int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE detalle_guia MODIFY DESC_MONTO float(8,2) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE detalle_guia ADD RECARGO_MONTO float(8,2) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060626) then begin
      s:=' CREATE TABLE razones ( '
        +' ID_RAZON int(11) NOT NULL,'
        +' TIPO int(4) NOT NULL,'
        +' DESCRIPCION varchar(100) NOT NULL default "",'
        +' PRIMARY KEY  (ID_RAZON)'
        +' ) TYPE=InnoDb;';

      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' INSERT INTO razones (id_razon, tipo, descripcion) values (1,1,"NO FUE DEL GUSTO DEL CLIENTE")';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060630) then begin
      s:=' INSERT INTO parametro VALUES (29,"(PDV) Usar Razon de Eliminación",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060703) then begin
      s:=' CREATE TABLE pedido_anul ('
        +' ID_PEDIDO int(11) NOT NULL,'
        +' ID_MESA int(11) default NULL,'
        +' ID_OPERADOR int(11) default NULL,'
        +' ID_PRODUCTO int(11) default NULL,'
        +' PRECIOUNIT int(11) default NULL,'
        +' CANTIDAD decimal(9,3) default NULL,'
        +' HORA time default NULL,'
        +' ID_CENTROINGRESO int(11) default NULL,'
        +' NSILLA int(11) default NULL,'
        +' ESTADO char(1) default NULL,'
        +' ID_PERIODOATENCION int(11) default NULL,'
        +' PUNTOS_PREMIO int(11) unsigned default "0",'
        +' ID_BODEGA int(11) default NULL,'
        +' ESTADO_ANUL int(11) default NULL,'
        +' ID_RAZON int(11) not NULL default "1",'
        +' ID int(11) NOT NULL auto_increment,'
        +' PRIMARY KEY (ID) '
        +' ) TYPE=InnoDB;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060705) then begin
      s:=' ALTER TABLE stock_bodega ADD STOCKINI decimal(11,2) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060710) then begin
      s:=' CREATE TABLE rptventapromedio ('
        +' FECHA date NOT NULL default "0000-00-00",'
        +' VENTA1 float(8,2) default "0.00",'
        +' TRANSAC1 float(8,2) default "0.00",'
        +' PROMEDIO1 float(8,2) default "0.00",'
        +' VENTA2 float(8,2) default "0.00",'
        +' TRANSAC2 float(8,2) default "0.00",'
        +' PROMEDIO2 float(8,2) default "0.00",'
        +' VENTA3 float(8,2) default "0.00",'
        +' TRANSAC3 float(8,2) default "0.00",'
        +' PROMEDIO3 float(8,2) default "0.00",'
        +' PRIMARY KEY  (FECHA)'
        +' ) TYPE=InnoDB;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060711) then begin
      CreaTablaConstante('privilegio');
    end;

    if (VersionSW<20060714) then begin
      s:=' ALTER TABLE ventahist ADD preciounitneto float';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD') and versionOK;
      if not VersionOK then  Writeln(arch,'Error '+intToStr(VersionEasyPOS)+':'+s);
      s:='select iva from conf_sistema';
      PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');
      Iva:=1+ModuloBD.QAdd.fieldbyname('iva').asFloat/100;
      s:='update ventahist set preciounitneto=preciounit/'+n2bd(iva);
      versionok:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD') and VersionOK;
      if not VersionOK then  Writeln(arch,'Error '+intToStr(VersionEasyPOS)+':'+s);
    end;

    if (VersionSW<20060717) then begin
      CreaTablaConstante('privilegio');
    end;

    if (VersionSW<20060718) then begin
      s:=' ALTER TABLE detalle_guia ADD DESC_MONTO float(8,2) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE detalle_guia ADD RECARGO_MONTO float(8,2) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      //---
      s:=' ALTER TABLE factura ADD DESC_PORCENT int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE factura ADD DESC_MONTO int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE factura ADD RECARGO_PORCENT int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE factura ADD RECARGO_MONTO int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      //--

      s:=' ALTER TABLE detalle_factura ADD DESC_MONTO float(8,2) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE detalle_factura ADD RECARGO_MONTO float(8,2) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060723) then begin
      {s:=' ALTER TABLE fpago_mesa ADD NOTA_CREDITO int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);}

      s:=' ALTER TABLE fpago_mesahist ADD NOTA_CREDITO int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE tipo_pago ADD TRIBUTA_DOBLE int(1) default 0;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060726) then begin
      s:=' ALTER TABLE razones ADD BORRADO int(1) default 0;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE familia ADD HAPPYHOUR int(1) default 0;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      CreaTablaConstante('privilegio');
    end;
    
    if (VersionSW<20060727) then begin
      CreaTablaConstante('privilegio');
    end;

    if (VersionSW<20060801) then begin
      CreaTablaConstante('privilegio');
    end;
    
    if (VersionSW<20060808) then begin
      CreaTablaConstante('privilegio');
    end;
    
    if (VersionSW<20060806) then begin
      s:=' ALTER TABLE deli_orden ADD ACCESORIOS_ESTADO int(1) default 0;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE deli_orden ADD ACCESORIOS text default NULL';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060809) then begin
      s:=' ALTER TABLE facturahist ADD DESC_PORCENT int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE facturahist ADD DESC_MONTO int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE facturahist ADD RECARGO_PORCENT int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE facturahist ADD RECARGO_MONTO int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE detalle_facturahist ADD DESC_MONTO float(8,2) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE detalle_facturahist ADD RECARGO_MONTO float(8,2) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      //--//

      s:=' ALTER TABLE guiahist ADD DESC_PORCENT int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE guiahist ADD DESC_MONTO int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE guiahist ADD RECARGO_PORCENT int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE guiahist ADD RECARGO_MONTO int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE detalle_guiahist ADD DESC_MONTO float(8,2) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:=' ALTER TABLE detalle_guiahist ADD RECARGO_MONTO float(8,2) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060810) then begin
      s:=' ALTER TABLE stock_bodega ADD COSTOINI float(8,2) default 0;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060816) then begin
      CreaTablaConstante('privilegio');
    end;

    if (VersionSW<20060817) then begin
      CreaTablaConstante('funcion');
    end;

    if (VersionSW<20060821) then begin
      s:=' ALTER TABLE detmovart ADD ID_ART_PRODUCIDO int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060822) then begin
      s:=' ALTER TABLE producto_asociado MODIFY ID_ARTICULO int(11) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060829) then begin
      CreaTablaConstante('privilegio');
    end;

    if (VersionSW<20060830) then begin
      CreaTablaConstante('privilegio');
    end;

    if (VersionSW<20060901) then begin
      s:=' INSERT INTO parametro VALUES (31,"Pie Pagina Methodo Cuentas",1,0,"       www.methodo.cl");';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060905) then begin
      s:='CREATE TABLE CIERRE_CAJA'
      +'(FECHA 	        DATE,'
      +'ID_TURNO   	INTEGER,'
      +'ID_OPERADOR	INTEGER,'
      +'ID_TIPOPAGO     INTEGER,'
      +'MONTOCAJA       NUMERIC,'
      +'MONTOSISTEMA    NUMERIC,'
      +'DIFERENCIA      NUMERIC) TYPE=InnoDB;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','Crea tabla CIERRE_CAJA');
      if not VersionOK then  Writeln(arch,'Error:'+s);

      s:='INSERT INTO parametro (codigo,nombre,valor,valor_str,activo) VALUES (30,"Arqueo de Caja" ,0,NULL,0)';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD'); 
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060906) then begin
      s:=' INSERT INTO parametro VALUES (32,"CANTIDAD AGRUPADA EN CUENTA",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    
    if (VersionSW<20060907) then begin
      s:='CREATE TABLE rptCD ('
          +'ID int(11) default NULL,'
          +'DESCRIPCION varchar(50) default NULL,'
          +'C1 varchar(20) default NULL,'
          +'C2 varchar(20) default NULL,'
          +'C3 varchar(20) default NULL,'
          +'C4 varchar(20) default NULL,'
          +'C5 varchar(20) default NULL,'
          +'C6 varchar(20) default NULL,'
          +'C7 varchar(20) default NULL,'
          +'C8 varchar(20) default NULL,'
          +'C9 varchar(20) default NULL,'
          +'C10 varchar(20) default NULL,'
          +'TOTAL varchar(20) default NULL,'
          +'PRIMARY KEY (ID)'
          +' ) TYPE=InnoDB';
          VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
          if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060908) then begin
      s:='alter table pedido add ID_PERIODOATENCION integer';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:='alter table clase_prod_cfg add ID_BODEGA integer default 1';
      PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;

    if (VersionSW<20060912) then begin
      s:='alter table clientes add CREDITO_RESTRINGIDO integer(11) default 0';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:='alter table clientes add CREDITO_LIBRE integer(11) default 0';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20060921) then begin
      CreaTablaConstante('privilegio');
    end;

    if (VersionSW<20061002) then begin
      s:='alter table bodega add ID_LOCAL integer(2) DEFAULT NULL';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20061004) then begin
      s:='alter table transferencia add EXTERNA_ESTADO integer(2) DEFAULT 0';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:='alter table transferenciahist add EXTERNA_ESTADO integer(2) DEFAULT 0';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20061012) then begin
      s:='alter table transferencia add NDOCTO varchar(20) DEFAULT null';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:='alter table transferenciahist add NDOCTO varchar(20) DEFAULT null';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:='alter table guia add ID_GUIA_ORIGEN integer(11) DEFAULT NULL';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20061019) then begin
      s:='INSERT INTO parametro (codigo,nombre,valor,valor_str,activo) VALUES (33,"(Comandas) Mostrar Cantidad en precios = 0" ,1,NULL,0)';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;


    if (VersionSW<20061023) then begin
      s:='INSERT INTO parametro (codigo,nombre,valor,valor_str,activo) VALUES (34,"(PDV) Abre gaveta sin documento" ,0,NULL,0)';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20061024) then begin
      s:='update clase_prod_cfg set id_bodega=1 where id_bodega is null';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20061025) then begin
      s:=' CREATE TABLE producto_stock_embudo ('
        +' ID_PRODUCTO_IN int(11) NOT NULL default "0",'
        +' ID_PRODUCTO_OUT int(11) NOT NULL default "0",'
        +' UNIQUE KEY IDX_EMBUDO (ID_PRODUCTO_IN)'
        +' ) TYPE=InnoDB;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:=' insert into producto_stock_embudo (id_producto_in, id_producto_out) '
        +' select id_producto, id_producto from producto_stock order by id_producto';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20061030) then begin
      s:='alter table tipo_pago add PAGA_PROPINA integer(1) DEFAULT 0';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20061101) then begin
      s:='CREATE TABLE cierre_caja_reporte ( '
        +'   id_tipopago int(11) default NULL,'
        +'   nombre varchar(60) default NULL,'
        +'   monto_sistema float(11,2) default 0,'
        +'   monto_caja float(11,2) default 0,'
        +'   diferencia float(11,2) default 0'
        +' ) TYPE=InnoDb;';

      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20061106) then begin
      s:=' INSERT INTO parametro VALUES (35,"MOSTRAR SALDO EN PRECUENTA",0,0,NULL);';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20061120) then begin
      s:=' ALTER TABLE proveedor ADD id_local int(4) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20061128) then begin
      s:=' ALTER TABLE rptstockper ADD costoini float(8,2) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20061211) then begin
      s:=' ALTER TABLE articulo ADD costoini float(8,2) default null;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20061212) then begin
      s:=' ALTER TABLE rptstockper ADD compras float(8,2) default 0;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20061213) then begin
      s:=' ALTER TABLE stock_bodega DROP costoini';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20070103) then begin
      CreaTablaConstante('privilegio');
    end;

    if (VersionSW<20070110) then begin    // LOS GRUPOS CON UN MISMO ID SON MOVIDOS AL FINAL CON UN NUEVO ID. LA TABLA DE GRUPOS SE CREA NUEVAMENTE.
      s:='SELECT `ID_GRUPO`, `nombre`, `DESCRIPCION`, `ID_GRUPOMAYOR`, `ID_GMAYOR_ART` FROM `grupo_articulos`;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');

      If not ModuloBD.QAdd.Eof then begin

        s:='DROP TABLE IF EXISTS `grupo_articulos`';
        If PQuery(ModuloBD.qvacia3,s,'e','ActualizaBD') then begin

          s:=' CREATE TABLE `grupo_articulos` ( '
            +'    `ID_GRUPO` int(11) NOT NULL default "0",'
            +'    `NOMBRE` varchar(50) default NULL,'
            +'    `DESCRIPCION` varchar(40) default NULL,'
            +'    `ID_GRUPOMAYOR` int(11) default NULL,'
            +'    `ID_GMAYOR_ART` int(11) default NULL,'
            +'    PRIMARY KEY  (`ID_GRUPO`),'
            +'    KEY `nom` (`NOMBRE`),'
            +'    KEY `id_grupo` (`ID_GRUPO`)'
            +'  ) type=InnoDB';
          If PQuery(ModuloBD.qvacia3,s,'e','ActualizaBD') then begin

            grupos_repetidos:='';
            nuevo_id_grupo:=1000;
            While not ModuloBD.QAdd.Eof do begin
              s:='insert into grupo_articulos (ID_GRUPO,NOMBRE,DESCRIPCION,ID_GRUPOMAYOR,ID_GMAYOR_ART) VALUES ('
                +'"'+ ModuloBD.QAdd.fieldbyname('id_grupo').asstring+'",'
                +'"'+ ModuloBD.QAdd.fieldbyname('nombre').asstring+'",'
                +'"'+ ModuloBD.QAdd.fieldbyname('descripcion').asstring+'",'
                +'"'+ ModuloBD.QAdd.fieldbyname('id_grupomayor').asstring+'",'
                +'"'+ ModuloBD.QAdd.fieldbyname('id_gmayor_art').asstring+'")';

                If not PQuery(ModuloBD.qvacia3,s,'e','ActualizaBD') then begin
                  Writeln(arch,'Error actualizando grupo_articulos:'+s);
                  grupos_repetidos:=grupos_repetidos + '('+ ModuloBD.QAdd.fieldbyname('id_grupo').asstring+')'+' '+ ModuloBD.QAdd.fieldbyname('nombre').asstring+chr(13);

                  s:='insert into grupo_articulos (ID_GRUPO,NOMBRE,DESCRIPCION,ID_GRUPOMAYOR,ID_GMAYOR_ART) VALUES ('
                    +IntToStr(nuevo_id_grupo)+','
                    +'"'+ ModuloBD.QAdd.fieldbyname('nombre').asstring+'",'
                    +'"Antes era id: '+ ModuloBD.QAdd.fieldbyname('id_grupo').asstring +'",'
                    +'"'+ ModuloBD.QAdd.fieldbyname('id_grupomayor').asstring+'",'
                    +'"'+ ModuloBD.QAdd.fieldbyname('id_gmayor_art').asstring+'")';
                  PQuery(ModuloBD.qvacia3,s,'e','ActualizaBD');

                  inc(nuevo_id_grupo);
                end;

              ModuloBd.QAdd.next;
            end;
            if grupos_repetidos <> '' then
              showmessage(Pchar('SE RENOVARON LOS ID DE LOS SIGUIENTES GRUPOS:'+ chr(13)+ chr(13)+ grupos_repetidos));
          end;
        end;
      end;


      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

    if (VersionSW<20070123) then begin
      s:=' CREATE TABLE `nota_credito_hist` ('
        +'  `ID_NOTACREDITO` int(11) NOT NULL auto_increment,'
        +'  `NC_FECHA` date default NULL,'
        +'  `NC_NDOCTO` int(11) default NULL,'
        +'  `NC_ESTADO` int(11) default NULL,'
        +'  `NC_TIPO` int(11) default NULL,'
        +'  `NC_CLASE` int(11) default NULL,'
        +'  `ID_PROVEEDOR` int(11) default NULL,'
        +'  `ID_MOV` int(11) default NULL,'
        +'  `ID_PERIODO` int(11) default NULL,'
        +'  PRIMARY KEY  (`ID_NOTACREDITO`)'
        +') type=InnoDB;';

      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:=' CREATE TABLE `detalle_nc_hist` ('
        +'  `ID_NOTACREDITO` int(11) NOT NULL default 0,'
        +'  `id_articulo` int(11) default NULL,'
        +'  `DNC_PRECIOUNIT` float default NULL,'
        +'  `DNC_CANTIDAD` float default NULL,'
        +'  `ID_PROVEEDOR` int(11) default NULL'
        +') type=InnoDB;';

      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;


    if (VersionSW<20070202) then begin
      s:=' ALTER TABLE articulo MODIFY precio float(11,2) default 0;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:=' ALTER TABLE articulo MODIFY costoini float(11,2) default 0;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:=' ALTER TABLE stock_bodega MODIFY cantidad float(11,2) default 0;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:=' ALTER TABLE stock_bodega MODIFY stockini float(11,2) default 0;';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;


        //21-03-2007 ---- MODIFICACION A LA TABLA PRODUCTOS
    if (VersionSW<20070321) then begin
      s:='ALTER TABLE producto  MODIFY precio1 FLOAT(8,2)';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:='ALTER TABLE PRODUCTO  MODIFY PRECIO2 FLOAT(8,2)';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:='ALTER TABLE PRODUCTO  MODIFY PRECIO3 FLOAT(8,2)';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      s:='select * from parametro where codigo = 36';
      PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');
      if ModuloBD.QAdd.Eof then
         begin
            s:='INSERT INTO parametro (codigo,nombre,valor,activo,valor_str) values ';
            s:=s+'(36,"Usar decimales en los precios de la tabla producto",0,0,"")';
            VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
         end;

      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

//-------- 29-03-2007, para crear un campo en la tabla producto_asociado, para poder usar el codigo de barra de la balanza.
    if (VersionSW<20070329) then begin
      s:='ALTER TABLE producto_asociado add UNIDAD_MEDIDA varchar(20) default null';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

      if not VersionOK then  Writeln(arch,'Error:'+s);
    end;

//-------- 03-04-2007, para configurar las cantidades con decimales para el PDV
    if (VersionSW<20070403) then begin
      s:='select * from parametro where codigo = 37';
      PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');
      if ModuloBD.QAdd.Eof then
         begin
            s:='INSERT INTO parametro (codigo,nombre,valor,activo,valor_str) values ';
            s:=s+'(37,"Usar decimales en las cantidades en el PDV",0,0,"")';
            VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
         end;
     end;

     if (VersionSW<20070412) then begin
       CreaTablaConstante('privilegio');
     end;

     if (VersionSW<20070423) then begin
       CreaTablaConstante('privilegio');
     end;

     if (VersionSW<20070508) then begin
       s:='ALTER TABLE tipo_pago add PROPINA_LIBRE INT(1) default 0';
       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

       s:='select * from parametro where codigo = 38';
       PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');
       if ModuloBD.QAdd.Eof then begin
          s:=' INSERT INTO parametro (codigo,nombre,valor,activo,valor_str) values '
            +' (38,"Usar la balanza DS-980 en el PDV",0,0,"")';
          VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
       end;
     end;

     if (VersionSW<20070511) then begin
      s:='ALTER TABLE producto MODIFY nombre VARCHAR(30)';
      VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;

    if (VersionSW<20070514) then begin
       s:='ALTER TABLE producto_asociado ADD usa_balanza INT(1) DEFAULT 0';
       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;

    if (VersionSW<20070515) then begin
       s:='select * from parametro where codigo = 39';
       PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');
       if ModuloBD.QAdd.Eof then begin
          s:=' INSERT INTO parametro (codigo,nombre,valor,activo,valor_str) values '
            +' (39,"Nº Meses Detmovart en linea",5,0,"")';
          VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
       end;
     end;

     if (VersionSW<20070516) then begin
       CreaTablaConstante('privilegio');
     end;

     if (VersionSW<20070607) then begin
       CreaTablaConstante('privilegio');
     end;

    if (VersionSW<20070709) then begin
       s:='alter table Mesa add UsuarioMesa integer default 0';
       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;

    if (VersionSW<20070809) then begin
       s:='ALTER TABLE clientes ADD socio INT(1) DEFAULT 0';
       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

       s:='ALTER TABLE clientes ADD id_operador INT(11)';
       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;

    if (VersionSW<20070810) then begin
       s:='ALTER TABLE rptmesapub ADD id_cliente INT(11)';
       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

       s:='ALTER TABLE rptmesapub ADD nombre varchar(40)';
       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;

    if (VersionSW<20070816) then begin
       s:='DROP TABLE IF EXISTS `rptventacompra`;';
       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

       s:=' CREATE TABLE `rptventacompra` ('
         +'   `fecha` date NOT NULL default "0000-00-00",'
         +'   `venta` float(11,2) NOT NULL default "0.00",'
         +'   `facturas` float(11,2) NOT NULL default "0.00",'
         +'   `guias` float(11,2) NOT NULL default "0.00",'
         +'   `guias_con_iva` float(11,2) NOT NULL default "0.00",'
         +'   `facturas_guias` float(11,2) NOT NULL default "0.00",'
         +'   `costo` float(11,2) NOT NULL default "0.00"'
         +' ) ENGINE=InnoDB DEFAULT CHARSET=latin1;';
       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
     end;

     //crear tabla detmovart_tmp, para REBAJE EN LINEA ------------
    if (VersionSW<20070924) then begin
       s:='CREATE TABLE detmovart_tmp ('
         +'ID_DETMOVART_TMP int(11) NOT NULL auto_increment,'
         +'ID_MESA int(11) default NULL,'
         +'ID_PRODUCTO int(11) default NULL,'
         +'ID_ARTICULO int(11) default NULL,'
         +'CANTIDAD decimal(9,3) default NULL,'
         +'ID_BODEGA int(11) default NULL,'
         +'FECHA date default NULL,'
         +'HORA time default NULL,'
         +'PRIMARY KEY (ID_DETMOVART_TMP)) TYPE=InnoDB;';
 
       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    //-------------------------------------------------------------
 
    //Agrega Campo "produce_merma" tabla "razones" para rebaje en linea
    //if (VersionSW<20071002) then begin
     //  s:='ALTER TABLE razones ADD produce_merma INT(1) DEFAULT 0';

     //  VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    //end;
    //-------------------------------------------------------------

    //Agrega Campo "produce_merma" tabla "razones" para rebaje en linea y
    //"local" en el Delivery
    if (VersionSW<20071003) then begin
       s:='ALTER TABLE razones ADD produce_merma INT(1) DEFAULT 0';
       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
 
       s:='ALTER TABLE deli_orden ADD deli_local INT(1) default 0';
       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;

    //Agrega 3 registros en la tabla PARAMETROS. Uso Delivery AKAI
    if (VersionSW<20071009) then begin
       s:='SELECT nombre FROM parametro WHERE codigo = 40';
       PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');
       if ModuloBD.QAdd.Eof then begin
           s:='INSERT INTO parametro (codigo,nombre,valor,activo,valor_str) VALUES '
            +'(40,"NO validar variables cliente Delivery",0,0,"")';
           VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
       end;

       s:='SELECT nombre FROM parametro WHERE codigo = 41';
       PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');
       if ModuloBD.QAdd.Eof then begin
           s:='INSERT INTO parametro (codigo,nombre,valor,activo,valor_str) VALUES '
            +'(41,"Imprimir sólo una precuenta en pedidos Delivery",0,0,"")';
           VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
       end;

       s:='SELECT nombre FROM parametro WHERE codigo = 42';
       PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');
       if ModuloBD.QAdd.Eof then begin
           s:='INSERT INTO parametro (codigo,nombre,valor,activo,valor_str) VALUES '
            +'(42,"Imprimir precios y totales en COMANDAS",0,0,"")';
           VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
       end;

    end;
    //-------------------------------------------------------------


    if (VersionSW<20071017) then begin
         s:='INSERT INTO parametro (codigo,nombre,valor,activo,valor_str) VALUES '
           +'(43,"Imprime Detalle Compra en impresora fiscal IBM",0,0,"")';
         VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;

    //---------------------

    if (VersionSW<20071023) then begin
       s:='ALTER TABLE conf_sistema ADD CIERRE_INICIADO INT(1) DEFAULT 0';
       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;

    //--------- Parametro 44 Mostrar/Ocultar Bodega de Compra en las GUIAS,
    //--------- por defecto las muestra activo=1
    if (VersionSW<20071130) then begin
         s:='INSERT INTO parametro (codigo,nombre,valor,activo,valor_str) VALUES '
           +'(44,"Muestra la Bodega de Compra en el ingreso de GUIAS",1,0,"")';
         VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    //---------------------


    //crea tabla rptprodper, para REPORTE DE PRODUCCION ------------
    if (VersionSW<20071211) then begin
       s:='CREATE TABLE rptprodper ('
         +'ID_ARTICULO int(11) default NULL,'
         +'NOMBRE_ARTICULO varchar(50) default NULL,'
         +'ABREV varchar(20) default NULL,'
         +'INV_INICIAL float(11,2) default 0,'
         +'PRODUCCION float(11,2) default 0,'
         +'INV_FINAL float(11,2) default 0,'
         +'USO_IDEAL_RECETA float(11,2) default 0,'
         +'USO_IDEAL_PRODUCCION float(11,2) default 0,'
         +'ID_PERIODO int(11) default NULL'
         +') TYPE=InnoDB;';

       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    //-------------------------------------------------------------


    //se crean dos campos para la tabla RPTSTOCKPER, para el reporte de Cierre------------
    if (VersionSW<20071217) then begin
       s:='ALTER TABLE rptstockper ADD consumo_directo FLOAT(8,2) default 0';
       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

       s:='ALTER TABLE rptstockper ADD valorizacion FLOAT(8,2) default 0';
       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    //-------------------------------------------------------------


    //se crean un campo para la tabla ARTICULO, para el reporte de Cierre
    //este campo grabara el costo anterior, ya que estaba presentando problemas
    //ya que pisaba el anterior con el nuevo, antes del reporte
    if (VersionSW<20071227) then begin
       s:='ALTER TABLE articulo ADD costoini_anterior FLOAT(8,2) default 0';
       VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    //-------------------------------------------------------------

    //--------- Parametro 45, usa el reporte de producción en el cierre de periodo
    if (VersionSW<20080103) then begin
         s:='INSERT INTO parametro (codigo,nombre,valor,activo,valor_str) VALUES '
           +'(45,"Usa reporte de producción en el cierre de periodo",0,0,"")';
         VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    //---------------------


    //--------- Tipo_registro 28, Control para verificar quien desactiva articulos
    if (VersionSW<20080319) then begin
         s:='INSERT INTO tipo_registro(id_tipo_registro,nombre) VALUES (28,"Desactiva Articulo")';
         VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    //---------------------

    //--------- se agrega nueva funcion "boton anula producto", cumple por objetivo sumar al stock en linea
    //--------- cuando se anula un producto desde el PDV, no usa razones de eliminación
    if (VersionSW<20080324) then begin
         s:='INSERT INTO funcion(id_funcion,id_categoria,nombre,descripcion) VALUES '
           +'(52,1,"AnulaProdBtn","Anula Producto de un pedido")';
         VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    //---------------------


    //--------- Se agrega campo "grabado" en la tabla "boletas" para oh salad
    if (VersionSW<20080331) then begin
         s:='ALTER TABLE boletas ADD GRABADO int(1) Default 0';
         VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    //---------------------



    if (VersionOK) then begin
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('update conf_sistema set version='+intToStr(VersionEasyPOS));
      ModuloBD.QAdd.ExecSQL;
    end
    else begin
      showmessage(' ALGUNAS ACTUALIZACIONES NO SE EJECUTARON BIEN.'+chr(13)
                 +' - REVISE Actualización BD.txt y actualice Versión en forma manual');
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('update conf_sistema set version='+intToStr(VersionEasyPOS));
      ModuloBD.QAdd.ExecSQL;
    end;           

    Writeln(arch,'');
    closefile(arch);        
end;

Procedure CreaTablaConstante(tabla:string);
var s:string;
begin


  if tabla='tipo_registro' then begin
    if TABLA_CONSTANTE1_ACTUALIZADA then exit;

    If (motorBD=BDMYSQL) then begin
      s:='DROP TABLE tipo_registro';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:=' CREATE TABLE tipo_registro ('
        +' ID_TIPO_REGISTRO int(11) default NULL,'
        +' NOMBRE varchar(20) default NULL,'
        +' KEY nom (NOMBRE), '
        +' PRIMARY KEY (ID_TIPO_REGISTRO)'
        +' ) TYPE=InnoDB;';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='INSERT INTO tipo_registro VALUES (1,"Nueva Orden");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (2,"Modifico Orden");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (3,"Borro Orden");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (4,"Nueva Guia");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (5,"Modifico Guia");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (6,"Borro Guia");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (7,"Rechazo Guia");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (8,"Nueva Factura");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (9,"Modifco Factura");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (10,"Borro Factura");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (11,"Elimina Producto");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (12,"Elimina Descto");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (13,"Inicio Caja");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (14,"Nueva Nota Ajuste");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (15,"Modifico Nota Ajuste");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (16,"Borro Nota Ajuste");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (17,"Nueva Transferencia");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (18,"Modifico Transferenc");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (19,"Borro Transferencia");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (20,"Transfiere Mesa");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (21,"Produccion Art. Elaborado");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (22,"Crea Nota de Crédito");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (23,"Modifica Nota de Crédito");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (24,"Elimina Nota de Credito");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (25,"Nueva Factura con Guias Venta");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (26,"Modifica Factura con Guias Venta");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO tipo_registro VALUES (27,"Elimina Factura con Guias Venta");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      TABLA_CONSTANTE1_ACTUALIZADA:=true;
    end;
  end;

  if tabla='privilegio' then begin
    if TABLA_CONSTANTE2_ACTUALIZADA then exit;
    If (motorBD=BDMYSQL) then begin
      s:='DROP TABLE privilegio';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:=' CREATE TABLE privilegio ( '
        +' ID_PRIVILEGIO int(11) NOT NULL default "0",'
        +' DESCRIPCION varchar(50) default NULL,'
        +' MENU int(11) default NULL,'
        +' CAPTION varchar(50) NOT NULL default "",'
        +' PRIMARY KEY  (ID_PRIVILEGIO),'
        +' KEY IDP (ID_PRIVILEGIO)'
        +' ) TYPE=InnoDB;';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='INSERT INTO privilegio VALUES (1,"El operador puede cerrar mesas",0,"El operador puede cerrar mesas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (2,"El operador puede eliminar productos procesados",0,"El operador puede eliminar productos procesados");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (3,"El operador puede recuperar mesa ajenas",0,"El operador puede recuperar mesa ajenas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (4,"El operador puede transferir mesas",0,"El operador puede transferir mesas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (5,"El operador puede hacer descuentos",0,"El operador puede hacer descuentos");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (6,"El Operador puede apagar el Punto de Venta",0,"El Operador puede apagar el Punto de Venta");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (7,"Artículos",1,"Artículos");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (8,"Sub Recetas",1,"Sub Recetas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (9,"Recetas",1,"Recetas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (10,"Proveedores",1,"Proveedores");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
     // s:='INSERT INTO privilegio VALUES (11,"Clientes",-1,"Clientes");';
     // PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (12,"Unidades",1,"Unidades");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (13,"Bodegas",1,"Bodegas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (14,"Grupos Artículos",1,"Grupos Artículos");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (15,"Grupos Mayores",1,"Grupos Mayores");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (16,"Centro Ingreso",1,"Centro Ingreso");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (17,"Clase Producto CFG",1,"Clase Producto CFG");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (18,"Clase Producto",1,"Clase Producto");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (19,"Formas de Pago",1,"Formas de Pago");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (20,"Periodos de Atencion",1,"Periodos de Atencion");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (21,"Perfiles de Operadores",2,"Perfiles de Operadores");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (22,"Operadores",2,"Operadores");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (23,"Familias/Productos",2,"Familias/Productos");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (24,"Configuración Pantalla",2,"Configuración Pantalla");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (25,"Orden de Compra",3,"Orden de Compra");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (26,"Guía Despacho",3,"Guía Despacho");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (27,"Factura",3,"Factura");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (28,"Cotizaciones",3,"Cotizaciones");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
   //   s:='INSERT INTO privilegio VALUES (29,"Cierre Diario",-1,"Cierre Diario");';
   //   PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (30,"Transferencias",3,"Transferencias");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (31,"Cierre Periodo",4,"Cierre Periodo");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (32,"Reporte Cuadratura Diaria",4,"Reporte Cuadratura Diaria");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (33,"Reporte Venta Operador",4,"Reporte Venta Operador");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (34,"Reporte Venta Familia",4,"Reporte Venta Familia");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (35,"Reporte Venta Grupo Mayor",4,"Reporte Venta Grupo Mayor");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (36,"Reporte Mesa",4,"Reporte Mesa");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (37,"Reporte Contribucion",4,"Reporte Contribucion");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (38,"Reporte Transferencias",4,"Reporte Transferencias");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (39,"Reporte Toma Inventario",4,"Reporte Toma Inventario");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (40,"Reporte Stock Minimo",4,"Reporte Stock Minimo");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (41,"Reporte Stock Maximo",4,"Reporte Stock Maximo");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (42,"Reporte Orden de Compra",4,"Reporte Orden de Compra");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (43,"Reporte Guia Despacho",4,"Reporte Guia Despacho");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (44,"Reporte Compra por Artículo",4,"Reporte Compra por Artículo");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (45,"Reporte Compra por Proveedor",4,"Reporte Compra por Proveedor");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (46,"Reporte Factura",4,"Reporte Factura");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (47,"Sistema",1,"Sistema");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (48,"Transacciones",4,"Transacciones");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (49,"Reporte Recetas",4,"Reporte Reccetas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (50,"Reporte SubRecetas",4,"Reporte SubRcetas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (51,"Reporte Bodegas",4,"Reporte Bodegas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (52,"Reporte Operador",4,"Reporte Operador");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (53,"Reporte Familia/Producto",4,"Reporte Familia/Producto");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (54,"Clientes",5,"Clientes");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (55,"Documentos",5,"Documentos");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (56,"Campos Documentos",5,"Campos Documentos");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (57,"Créditos Pendientes",6,"Créditos Pendientes");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (58,"Crédito Empresa Centro Costo",7,"Crédito Empresa Centro Costo");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (59,"Crédito Empresa Usuario Centro Costo",7,"Crédito Empresa Usuario Centro Costo");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (60,"Crédito Usuario Empresa",7,"Crédito Usuario Empresa");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (61,"Crédito Persona",7,"Crédito Persona");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (62,"Cierre Diario",8,"Cierre Diario");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (63,"Cierre Periodo",8,"Cierre Periodo");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (64,"Cuadratura Historica",9,"Cuadratura Hist");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (65,"Detalle Mesas",9,"Detalle Mesas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (66,"Resumen Mesas",9,"Resumen Mesas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (67,"Contribución",9,"Contribución");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (68,"Consumo Histórico",9,"Consumo Hist");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (69,"Venta Grupo Mayor",9,"Venta Gr Mayor");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (70,"Venta Familia",9,"Venta Familia");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (71,"Venta Grupo Reporte",9,"Venta Grupo Rep");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (72,"Venta Operador",9,"Venta Operador");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (73,"Forma Pago",9,"Forma Pago");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (74,"Transferencias",10,"Transferencias");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (75,"Stock Actual",10,"Stock Actual");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (76,"Stock Mínimo",10,"Stock Mínimo");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (77,"Facturas Detalle",10,"Facturas Detalle");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (78,"Doctos Anulados",10,"Doctos Anulados");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (79,"Orden de Compra",10,"Orden de Compra");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (80,"Guía Despacho",10,"Guía Despacho");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (81,"Toma Inventario",10,"Toma Inventario");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (82,"Facturas Resumen",10,"Facturas Resumen");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (83,"Transacción",11,"Transacción");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (84,"Recetas",11,"Recetas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (85,"Sub  Recetas",11,"Sub  Recetas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (86,"Artículo por Receta",11,"Art x Receta");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (87,"Bodegas",11,"Bodegas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (88,"Operador",11,"Operador");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (89,"Familia/Productos",11,"Familia/Productos");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (90,"Artículo por Sub Receta",11,"Art x Sub Receta");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (91,"Composición de Servicio",5,"Composición Servicio");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (92,"Convenio",5,"Convenio");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (93,"El Operador puede ingresar INICIO CAJA",0,"Inicio Caja");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (94,"El Operador puede realizar VENTA DIRECTA",0,"Venta Directa");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (95,"El Operador Puede Realizar EGRESOS DE CAJA",0,"Egresos");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (96,"El Operador puede CAMBIAR PROPIETARIO DE MESA",0,"Dueño Mesa");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (97,"El Operador puede DESBLOQUEAR MESA",0,"Desbloquear Mesa");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (98,"Pago Facturas",3,"Pago Facturas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (99,"Reporte Gestión",9,"Reporte Gestión");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (100,"Abrir Reportes",8,"Abrir Reportes");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (101,"Crédito Cliente",10,"Crédito Cliente");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (102,"Transaccion Oper",10,"Transaccion Oper");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (103,"El operador puede realizar LOGIN/LOGOUT",0,"Operador Login/Logout");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (104,"Reporte Detalle Movimiento Artículos",9,"Mov Artículos");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (105,"Configuración de Grupos Mayores Artículos",1,"Mayor Artículo");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (106,"Reporte Venta Centro Ingreso",9,"Centro Ingreso");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (107,"Edición Facturas",3,"Edición de Facturas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (108,"Edición Vales de Consumo",3,"Edición de Vales de Consumo");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (109,"Edición Notas de Ajuste",3,"Edición Notas de Ajuste");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (111,"No Tomar Mesa otro Centro Ingreso",9,"No puede abrir mesas de otro centro ingreso");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (112,"IMPRESION DE CUENTA",9,"El operador puede imprimir cuenta sin restriccion");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (114,"Consumo Directo",3,"Consumo Directo");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (115,"Nota de Crédito",3,"Nota de Crédito");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (116,"Nota de Débito",3,"Nota de Débito");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (117,"Ajuste Bodega",3,"Ajuste Bodega");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (118,"Reporte de Venta por Horarios",9,"Venta por Horario");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (120,"Imprime Cuenta sin Restriccion",0,"El operador puede imprimir cuenta sin restriccion");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (121,"Reporte de Notas de Crédito",9,"Notas de Crédito");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (122,"Cierre Turno",8,"Cierre Turno");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (125,"Períodos de Venta de Productos",1,"Períodos de Venta");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (126,"El Operador puede realizar DELIVERY",0,"Delivery");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (127,"Reporte de Productos Origen",9,"Productos Origen");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (128,"Puntajes y Premios",1,"Puntajes y Premios");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (129,"Reporte Compra Venta",9,"Compra Venta");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (130,"Carga de Crédito a Cliente",0,"Carga de Crédito a Cliente");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (131,"Producción Artículos",3,"Producción");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (132,"Stock de Productos",1,"Producto Stock");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (133,"Reporte Ventas Promedio",9,"Venta Promedio");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (134,"Reporte Producción",9,"Producción");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (135,"Configura Razones de Eliminación",1,"Razones de Eliminación");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (136,"Reporte Rebaje Artículos por Producción de elaborados",9,"Rebaje Producción");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (137,"Notas de Crédito Venta",3,"Notas Crédito Venta");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (138,"Facturación Guías Despacho",3,"Facturación Guías Despacho");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (139,"Asociación Códigos de Barra",2,"Asociación Códigos de Barra");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (140,"Permite Editar Documentos",3,"Permite Editar Documentos");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (141,"Mostrar Reporte en Cierre de Caja",8,"Mostrar Reporte en Cierre de Caja");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (142,"Cierres Período Anteriores",9,"Cierres Período Anteriores");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (143,"Nota de Crédito Glosa Libre",3,"Nota de Crédito Glosa Libre");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (144,"Nota de Débito Glosa Libre",3,"Nota de Débito Glosa Libre");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (145,"Permite Borrar Producto Enviado despues de Precuenta",0,"Permite Borrar Producto Enviado despues de Precuenta");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      s:='INSERT INTO privilegio VALUES (146,"Reporte de Carga de Crédito",9,"Carga de Crédito");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      TABLA_CONSTANTE2_ACTUALIZADA:=true;
    end;
  end;

  if tabla='funcion' then begin
    if TABLA_CONSTANTE3_ACTUALIZADA then exit;
    If (motorBD=BDMYSQL) then begin
      s:='DROP TABLE funcion';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:=' CREATE TABLE funcion ( '
        +' ID_FUNCION int(11) NOT NULL default "0",'
        +' ID_CATEGORIA int(11) default NULL,'
        +' NOMBRE varchar(20) default NULL,'
        +' DESCRIPCION varchar(50) default NULL,'
        +' PRIMARY KEY  (ID_FUNCION),'
        +' KEY descripcion (DESCRIPCION)'
        +' ) TYPE=InnoDB;';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='INSERT INTO funcion VALUES (0,1,"CaracterBtn","Ingresa Caracter Alfanumérico");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='INSERT INTO funcion VALUES (1,1,"BorraCaracterBtn","Borra caracter ingresado (Backspace)");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (2,1,"PagoBtn","Notifica forma de pago");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (3,1,"DesctoBtn","Permite ingresar descuento");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (4,1,"OkBtn","Ingresar [Enter]");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (5,1,"CancelBtn","Cancelar [Cancel]");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (6,1,"SalirBtn","Cerrar sesión");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (7,1,"PagarMesaBtn","Pagar mesa");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='INSERT INTO funcion VALUES (8,1,"FamiliaBtn","Muestra  familia de productos");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (9,1,"PantallaBtn","Muestra pantalla");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (10,1,"VolverBtn","Volver menu principal");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (11,1,"ServirBtn","Servir");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (12,1,"EliminaProdBtn","Elimina Producto de Pedido");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (13,1,"SetSillaBtn","Agregar Silla");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (14,1,"PrintCuentaBtn","Imprime Cuenta Consolidada");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (15,1,"PrintCuentaSBtn","Imprime Cuenta Separada");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (16,1,"SeparaSillaBtn","Separar Consumo por Sillas");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (17,1,"CuadraturaBtn","Reporte Cuadratura");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (19,1,"SetCorrelativoBtn","Actualiza correlativo de documento");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (20,1,"ShutdownBtn","Apagar punto de venta");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='INSERT INTO funcion VALUES (21,1,"EgresoCajaBtn","Permite Ingresar Egreso de Caja");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='INSERT INTO funcion VALUES (22,1,"PagarSillaBtn","Pagar Silla Separada");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (23,1,"RePgBtn","Retrocede Pagina de Productos");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (24,1,"AvPgBtn","Avanza Pagina de Productos");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (25,1,"SetClienteBtn","Recupera Datos Cliente");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (26,1,"SalonBtn","Despliega pantalla salones sin cerrar sesión");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (27,1,"ProductoBtn","Crea Boton Producto directo en pantalla");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (28,1,"PagoInfoBtn","Crea Forma Pago con ingreso de Información");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='INSERT INTO funcion VALUES (29,1,"AnulaTransFFBtn","Anula Transacciones en Fast Food");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (30,1,"BorrarPedidoFFBTn","Borra pedido completo en Versión Fast Food");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (31,1,"RepCuadraturaBTn","Genera Reporte de cuadratura impreso");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (32,1,"AnulaDocumentoBTn","Anula Documento Emitido");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='insert into funcion values (33,1,"ProductoConv","Seleccionar productos segun convenio cliente");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (34,1,"InicioCajaBtn","Ingreso de Inicio de Caja");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (35,1,"PagoTotalBtn","Pago Total de Cuenta con...");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (36,1,"PagoCh_RestBtn","Forma Pago Cheque Restaurante...");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (37,1,"CuadraturaGBtn","Cuadratura Global/Centro Ingreso");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (38,1,"DescargarOpBtn","Descarga de dinero parcial por operador");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (39,1,"PagoEfBolBtn","Cierra Cuenta Efectivo y Emite Boleta");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (40,1,"ComparteProductoBtn","Comparte producto entre comensales");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (41,1,"ImprimeGuiaFpagoBtn","Imprime Guía para formas de Pago");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (42,1,"ProdLibreBtn","Producto Libre asociado a familia...");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='INSERT INTO funcion VALUES (43,1,"DesctoGrupoMBtn","Descuento Grupo Mayor");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (44,1,"DoctoFiscalBtn","Documento Fiscal (Boleta)");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (45,1,"PrintAllCtasBtn","Imprime todas las cuentas pendientes");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (46,1,"OpenCashBtn","Abre Gaveta de Dinero");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (47,1,"SetDiasFiscalBtn","Actualiza Día Fiscal");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');
      
      s:='INSERT INTO funcion VALUES (48,1,"DeliveryBtn","Delivery: Abre Modulo Delivery");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='INSERT INTO funcion VALUES (49,1,"DeliveryPedidosBtn","Delivery: Muestra Pedidos en Curso");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='INSERT INTO funcion VALUES (50,1,"CargarCreditoBtn","Cargar Crédito a Cliente");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      s:='INSERT INTO funcion VALUES (51,1,"CargarCreditoColegioBtn","Cargar Crédito a Alumno");';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      TABLA_CONSTANTE3_ACTUALIZADA:=true;
    end;
  end;  
end;

Procedure RespaldarTabla(tabla:string);
var i:integer;
    txt_tmp, s:string;
    archivo:textfile;
begin

      i:=1;
      if not DirectoryExists('c:\respaldo') then CreateDir('C:\respaldo');

      txt_tmp:='c:\respaldo\Back_'+ tabla +' - ' + StringReplace(datetostr(date),'/','-',[rfIgnoreCase,rfReplaceAll]) + ' ' + inttostr(i) +'.csv';

      while FileExists(txt_tmp) do begin
        txt_tmp:='c:\respaldo\Back_'+ tabla +' - ' + StringReplace(datetostr(date),'/','-',[rfIgnoreCase,rfReplaceAll]) + ' ' + inttostr(i) +'.csv';
        inc(i);
      end;

      AssignFile(archivo, txt_tmp);
      Rewrite(archivo);

      s:='select * FROM '+ tabla;
      PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');

      for i:=0 to ModuloBD.QAdd.FieldCount -1 do
        write(archivo, ModuloBD.QAdd.fields[i].fieldname + ';');

      writeln(archivo,'');

      ModuloBD.QAdd.first;
      while not ModuloBD.QAdd.eof do begin
        for i:=0 to ModuloBD.QAdd.FieldCount -1 do
          write(archivo, ModuloBD.QAdd.fields[i].asstring + ';');

        writeln(archivo,'');
        ModuloBD.QAdd.next;
      end;

      closefile(archivo);
      ModuloBD.QAdd.close;

end;

Procedure RehacerStockBodega_con_PK;
var s,s1,s2,s3,s4,s5,s6,s7:string;
    i:integer;
begin
      s:='SELECT * FROM Stock_Bodega';
      PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');

      s:='drop table Stock_Bodega';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      {If (motorBD=BDPARADOX) then
        s:=' CREATE TABLE "stock_bodega.db"'
        +' (ID_BODEGA integer,'
        +' ID_ARTICULO integer,'
        +' CANTIDAD numeric,'
        +' UNID varchar(15),'
        +' NOMBRE varchar(40),'
        +' SECUENCIA integer,'
        +' ID_SUBRECETA integer,'
        +' PRIMARY KEY (ID_BODEGA, ID_ARTICULO))'
      else}
        s:='CREATE TABLE Stock_Bodega ('
        +' ID_BODEGA int(11) NOT NULL default "0",'
        +' ID_ARTICULO int(11) NOT NULL default "0",'
        +' CANTIDAD float default NULL,'
        +' UNID varchar(15) default NULL,'
        +' NOMBRE varchar(40) default NULL,'
        +' SECUENCIA int(11) default NULL,'
        +' ID_SUBRECETA int(11) default NULL,'
        +' PRIMARY KEY  (ID_BODEGA,ID_ARTICULO)'
        +' ) TYPE=MyISAM;';

      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

      ModuloBD.QAdd.first;
      while not ModuloBD.QAdd.eof do begin

        s1:=''; s2:=''; s3:=''; s4:=''; s5:=''; s6:=''; s7:='';

        For i:=0 to ModuloBD.QAdd.fieldcount-1 do
          If ModuloBD.QAdd.Fields[i].FieldName = 'ID_BODEGA' then s1:=ModuloBD.QAdd.Fields[i].asstring;

        For i:=0 to ModuloBD.QAdd.fieldcount-1 do
          If ModuloBD.QAdd.Fields[i].FieldName = 'ID_ARTICULO' then s2:=ModuloBD.QAdd.Fields[i].asstring;

        For i:=0 to ModuloBD.QAdd.fieldcount-1 do
          If ModuloBD.QAdd.Fields[i].FieldName = 'CANTIDAD' then s3:=ModuloBD.QAdd.Fields[i].asstring;

        For i:=0 to ModuloBD.QAdd.fieldcount-1 do
          If ModuloBD.QAdd.Fields[i].FieldName = 'UNID' then s4:=ModuloBD.QAdd.Fields[i].asstring;

        For i:=0 to ModuloBD.QAdd.fieldcount-1 do
          If ModuloBD.QAdd.Fields[i].FieldName = 'NOMBRE' then s5:=ModuloBD.QAdd.Fields[i].asstring;

        For i:=0 to ModuloBD.QAdd.fieldcount-1 do
          If ModuloBD.QAdd.Fields[i].FieldName = 'SECUENCIA' then s6:=ModuloBD.QAdd.Fields[i].asstring;

        For i:=0 to ModuloBD.QAdd.fieldcount-1 do
          If ModuloBD.QAdd.Fields[i].FieldName = 'ID_SUBRECETA' then s7:=ModuloBD.QAdd.Fields[i].asstring;


        s:=' INSERT INTO Stock_Bodega (ID_BODEGA, ID_ARTICULO, CANTIDAD, UNID, NOMBRE, SECUENCIA, ID_SUBRECETA)'
         + ' VALUES ("'+s1+'","'+s2+'","'+s3+'","'+s4+'","'+s5+'","'+s6+'","'+s7+'")';

        PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

        ModuloBD.QAdd.next;
      end;

      s:='update Stock_Bodega set id_subreceta=NULL WHERE id_subreceta=0 or id_subreceta=""';
      PQuery(ModuloBD.QVacia,s,'e','ActualizaBD');

end;


Function FnCostoPromArtRec(id_articulo:integer):real;
var Precio,costo,InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;
begin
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

      {squery:='select d.cant,d.precioUnit,a.id_articulo from  detmovart d, articulo a, conversion_unid c where enstock=1'
      +' and d.id_articulo=a.id_articulo and a.id_articulo=c.id_articulo '
      +' and a.id_articulo='+IntToStr(id_Articulo) +' order by id_articulo';
      PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
      scant:=0;
      spq:=0;
      while not ModuloBD.qvacia3.eof do begin
       scant:=scant+ModuloBD.qvacia3.fieldbyname('cant').asFloat;
       spq:=spq+ModuloBD.qvacia3.fieldbyname('cant').asFloat*ModuloBD.qvacia3.fieldbyname('precioUnit').asFloat;
       ModuloBD.qvacia3.next;
      end;
      if (scant>0) then
      FnCostoPromArtRec:=spq/scant
      else
      FnCostoPromArtRec:=0 }

  end;

  CPM: Begin
             //fnCostoPromArtRec:=(1+imp2)*(Precio/(InvXCompra*RecetaxInv))
             fnCostoPromArtRec:=(Precio/(RecetaxInv))

  end

  end;

end;

Function FnCostoPromArtInv(id_articulo:integer):real;
var Precio,Costo,InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;
begin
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
      RecetaxInv:=Fieldbyname('RecetaxInv').asFloat;
      close;
    end;

  case TIPOCOSTEO OF
  CLIFO: Begin
      If InvXCompra<>0 then
        fnCostoPromArtInv:=(1+imp2)*(Precio/(InvXCompra))
      else
        fnCostoPromArtInv:=0;
    end;
  CPP: Begin
      {squery:='select cant,CostoUnit,mov,d.id_articulo from  detmovart d, articulo a, conversion_unid c where enstock>0'
      +' and d.id_articulo=a.id_articulo and a.id_articulo=c.id_articulo '
      +' and a.id_articulo='+IntToStr(id_Articulo) +' and d.id_boddestino<>0 order by id_articulo';
      PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
      scant:=0;
      spq:=0;
      while not ModuloBD.qvacia3.eof do begin
       scant:=scant+ModuloBD.qvacia3.fieldbyname('cant').asFloat;
       spq:=spq+ModuloBD.qvacia3.fieldbyname('mov').asFloat*ModuloBD.qvacia3.fieldbyname('cant').asFloat*ModuloBD.qvacia3.fieldbyname('CostoUnit').asFloat;
       ModuloBD.qvacia3.next;
      end;
      if (scant>0) then
      FnCostoPromArtInv:=spq/scant
      else
//             fnCostoPromArtInv:=(1+imp1+imp2)*(Precio/(InvXCompra));
             fnCostoPromArtInv:=0;}

      squery:='select precio from articulo where id_articulo='+IntTostr(id_articulo);
      PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
      If not ModuloBD.qvacia3.eof then
        FnCostoPromArtInv:=ModuloBD.qvacia3.fieldbyname('precio').asFloat
      else
        FnCostoPromArtInv:=0;

  end;
  CPM: Begin
      Costo:=0;
      Costo:=FnCostoActualArt(id_articulo);
      {if InvXCompra = 0 then //linea sólo para comprobar error.
          showmessage('InvXCompra es 0 y el id_articulo es '+IntToStr(id_articulo));}

      if (Costo=0) then
             fnCostoPromArtInv:=(1+imp2)*(Precio/(InvXCompra))
      else
        fnCostoPromArtInv:=Costo;

  end

  end;

end;


Function FnBuscaUnidad(id_articulo:integer):string;
var
    s:string;
begin
    s:='select u.abrev from conversion_unid cu, unidad u '
       +' where cu.id_articulo='+intToStr(id_articulo)
       +' and cu.id_unid_inventario=u.id_unidad';
    PQuery(ModuloBD.QShared1,s,'o','Buscando Abrev de articulo');
   if not (ModuloBD.QShared1.eof ) then
        FnBuscaUnidad:=ModuloBD.QShared1.fieldbyname('abrev').asstring
   else
        FnBuscaUnidad:='ND';
end;


Function FnBuscaNombre(id_articulo:integer):string;
var
    s:string;
begin
    s:='select nombre from articulo '
       +' where id_articulo='+intToStr(id_articulo);
    PQuery(ModuloBD.QShared1,s,'o','Buscando nombre de articulo');
   if not (ModuloBD.QShared1.eof ) then
        FnBuscaNombre:=ModuloBD.QShared1.fieldbyname('nombre').asstring
   else
        FnBuscaNombre:='ND';
end;

Function FnCostoActualArt(id_articulo:integer):real;    // detmovart.id_articulo debe estar indexado
//var Precio,InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
//    squery, id_maximo:string;
{
 Se modifica la función para el caso cuando el CPP este negativo.
 Se cambia por el ULTIMO PRECIO DE COMPRA + IMPUESTO2
 By Alex.
 Fecha: 10/05/2010
}
var squery,s: string;
    Ult_Precio, Imp2: real;
begin
   squery:='select max(id_mov) as maximo from detmovart where id_articulo="'+ intToStr(id_articulo)+'"';
   PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');

   If trim(ModuloBD.qvacia3.FieldByName('maximo').asstring) <> '' then begin

     squery:='select CostoUnit from detmovart where id_mov="'+ trim(ModuloBD.qvacia3.FieldByName('maximo').asstring) +'" and id_articulo = "'+ intToStr(id_articulo)+'"';
     PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');

     if (ModuloBD.qvacia3.fieldbyname('CostoUnit').asFloat > 0) then
         FnCostoActualart:=ModuloBD.qvacia3.fieldbyname('CostoUnit').asFloat
     else begin
          s:='select a.impuesto2, a.ultprecio, c.invxcompra '
              +' from articulo a, conversion_unid c '
              +' where a.id_articulo = '+intToStr(id_articulo)
              +' and a.id_articulo = c.id_articulo';
          PQuery(ModuloBD.qvacia3,s,'o','buscando ultprecio');
          Ult_Precio:=ModuloBD.qVacia3.FieldByName('ultprecio').AsFloat / ModuloBD.qVacia3.FieldByName('invxcompra').AsFloat;
          Imp2:=(ModuloBD.qVacia3.FieldByName('impuesto2').AsFloat / 100) + 1;
          FnCostoActualart:=Ult_Precio * Imp2;
     end;
   end else begin
         s:='select precio from articulo where id_articulo="'+ intToStr(id_articulo)+'"';
         PQuery(ModuloBD.qvacia3,s,'o','Edición Artículo:seleccionando max secuencia');
         FnCostoActualart:=ModuloBD.qvacia3.fieldbyname('precio').asFloat;
   end;
end;


Function FnNuevoIdCierre:LongInt;
Var
  s:string;
begin
   s:='select max(id_cierre) as maximo from log_cierre';
   PQuery(ModuloBD.qvacia3,s,'o','Buscando Max IdLogCierre');
   If ModuloBD.qVacia3.Eof then
      FnNuevoIdCierre:=1
   else
      FnNuevoIdCierre:=ModuloBD.qVacia3.FieldByName('maximo').asinteger + 1;

end;

Function FnCostoActualArtid_mov(id_articulo,id_mov:integer):real;
var Precio,InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;

begin
   squery:='select id_mov,CostoUnit from detmovart '
   +' where id_articulo= '
   +intToStr(id_articulo)
   +' and id_mov<='+intToStr(id_mov)
   +' order by id_mov  '
   ;
   PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
   ModuloBD.qvacia3.Last;
   FnCostoActualartid_mov:=ModuloBD.qvacia3.fieldbyname('CostoUnit').asFloat
end;
Function FnId_movCp:integer;
var Precio,InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;
    id_bodega:integer;

begin
   squery:='select id_mov from movart where tipo=0';
   PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
   ModuloBD.qvacia3.Last;
  // showmessage('retornar al anterior');
  // ModuloBD.qvacia3.prior;

   FnId_movCp:=ModuloBD.qvacia3.fieldbyname('id_mov').asinteger
end;
{Function FnId_movAntArt(id_articulo,id_mov:integer):integer;
var Precio,InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;
    id_bodega:integer;

begin
   squery:='select id_bodega from articulo where id_articulo='+intToStr(id_articulo);
   PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
   id_bodega:=ModuloBD.qvacia3.fieldbyname('id_bodega').asInteger;
   squery:='select id_mov from detmovart '
   +' where id_articulo= '
   +intToStr(id_articulo)
   +' and id_bodega='+intToStr(id_bodega)
   +' and id_mov<'+intToStr(id_mov)
   +' order by id_mov  '
   ;
   PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
   ModuloBD.qvacia3.Last;
   Fnid_movantart:=ModuloBD.qvacia3.fieldbyname('id_mov').asinteger
end;        }

Function FnCostoSubReceta(id_subreceta:integer):real;
var SubTotal:real;
begin
   SubTotal:=0;
   with ModuloBD.qSubReceta do begin
    sql.clear;
    sql.add(lowercase('select id_articulo,cantidad,porciones from SubReceta_Ingrediente si, SubReceta S where '
       +'si.id_subreceta=s.id_subreceta and '
       +'s.id_subreceta='
       + IntToStr(id_subreceta)));
    open;
    while not eof do begin
    SubTotal:=SubTotal+
            FnCostoPromArtRec(fieldbyname('id_articulo').asInteger)*
            fieldbyname('Cantidad').asFloat;
    next;

    end;
    fnCostoSubReceta:=SubTotal/fieldbyname('porciones').asFloat;
    //showmessage(FloatToStr(SubTotal/fieldbyname('porciones').asFloat));
    close;

  end;
end;

Function FnSaldoArtBodId_mov(id_articulo,id_bodega,id_mov:integer):real;
var InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;
begin
   FnSaldoArtBodid_mov:=0;
   squery:='select id_mov,saldo from detmovart '
   +' where id_articulo= '
   +intToStr(id_articulo)
   +' and id_Bodega='+intToStr(id_bodega)
   +' and id_mov<='+intToStr(id_mov)
   +' order by id_mov ';
   PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
   ModuloBD.qvacia3.Last;
   FnSaldoArtBodid_mov:=ModuloBD.qvacia3.fieldbyname('saldo').asFloat
end;


Function FnSaldoArtBod(id_articulo,id_bodega:integer):real;
var InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;
begin
   //FnSaldoArtbod:=0;
   squery:='select cantidad as saldo from  Stock_bodega '
       +' where id_articulo= '
       +intToStr(id_articulo)
       +' and id_bodega='+intTostr(id_bodega);
   PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
   if not (ModuloBD.qvacia3.eof ) then
           FnSaldoArtBod:=ModuloBD.qvacia3.fieldbyname('saldo').asFloat
       else
           FnSaldoArtBod:=0;
end;

Function FnSaldoArt(id_articulo:integer):real;
var InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;
begin
   FnSaldoArt:=0;
   {Query Antigua... hasta que se decidio cambiar a un movimiento de mermas
   squery:='select sum(cantidad) as saldo from  Stock_bodega '
       +' where id_articulo= '
       +intToStr(id_articulo);
   }
   squery:='select sum(SB.cantidad) as saldo from '
          +'stock_bodega SB, bodega B '
          +'where SB.id_articulo = '+intToStr(id_articulo)+' and B.merma = 0 and SB.id_bodega = B.id_bodega';

   PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
   if not (ModuloBD.qvacia3.eof ) then
           FnSaldoArt:=ModuloBD.qvacia3.fieldbyname('saldo').asFloat
       else
           FnSaldoArt:=0;

end;

Function FnSaldoArtid_mov(id_articulo,id_mov:integer):real;
var InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;
begin
   squery:='select id_mov,enstock from detmovart '
   +' where id_articulo= '
   +intToStr(id_articulo)
   +' and id_mov<='+intToStr(id_mov)
   +' order by id_mov'
   ;
   PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
   ModuloBD.qvacia3.last;
   FnSaldoArtid_mov:=ModuloBD.qvacia3.fieldbyname('enstock').asFloat;

end;



Function PreparaImpGuiaTR(id_tipopago,id_tipoDocto,id_mesa:integer):integer;
var
  squery:string;
  nitems,NDocto,i,Count:integer;
  PUnitNeto:real;
  PrintDescto:boolean;
begin
  Count:=1;
  PrintDescto:=false;
  PreparaImpGuiaTR:=1;
  ndocto:=GetCorrelativoDocto(id_tipoDocto);
  with ModuloBD.qvacia do begin
   squery:='select * from Campo_Documento where id_documento='
      +IntToStr(id_tipoDocto)+' and Tipo="m"';
   PQuery(ModuloBD.qvacia,squery,'o','PreparaImpDocto:Buscando número máximo items factura');
   if (not eof) then
     nitems:=fieldbyname('x').asInteger
   else begin
      nitems:=1;
   end;
   if (nitems>1) then begin
      ndocto:=GetCorrelativoDocto(id_tipoDocto);

      squery:='select count(tipo_pago) as cant, tipo_pago, monto from fpago_mesa'
           +' where id_tiPopago='+intToStr(id_tipopago)
           +' group by tipo_pago,monto';
      PQuery(ModuloBD.qvacia,squery,'o','PreparaImpGUIATR:Recuperando pedido de mesa');
      i:=0;
      while not eof do begin
        PUnitNeto:=fieldbyname('monto').asFloat/((100+gIVA)/100);
        squery:='insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit)'
           +' values ('
           +inttostr(id_mesa)+','
           +IntToStr(id_tipoDocto)+','
           +IntToStr(ndocto)+',"'
           +fieldbyname('tipo_pago').asString+'",'
           +fieldbyname('cant').asString+','
           +FloatToStr(PUnitNeto)+')'
           ;
        PQuery(ModuloBD.qvacia2,squery,'e','PreparaImpDocto:Insertando detalle documento');
        inc(i);
        PreparaImpguiaTR:=Ceil(i/nitems);
        if (((i mod nitems)=0) or ((i=Recordcount) and (i<nitems))) then
           if (ceil(i/nitems)<=1) then begin
             if (Recordcount>nitems) then begin
                 Inc(Ndocto);
                 SetCorrelativo(id_tipoDocto,ndocto);
             end;
        end;
        next;
      end;
      squery:='update mesa set ndoc='''+IntToStr(ndocto)
           +''' where id_mesa='+intToStr(id_mesa);
      PQuery(ModuloBD.qvacia,squery,'e','PreparaImpGUIATR:seteando el ndoc de la mesa');

     Inc(Ndocto);
     SetCorrelativo(id_tipoDocto,ndocto);
   end;

  end;
end;

Function PreparaGuiaDev(id_mesa,id_transferencia,id_tipoDocto:integer):integer;
var
  squery:string;
  nitems,NDocto,i,Count:integer;
  PUnitNeto:real;
  PrintDescto:boolean;
begin
  Count:=1;
  PrintDescto:=false;
  PreparaGuiaDev:=1;
  with ModuloBD.qvacia do begin
   squery:='select * from Campo_Documento where id_documento='
      +IntToStr(id_tipoDocto)+' and Tipo="m"';
   PQuery(ModuloBD.qvacia,squery,'o','PreparaImpDocto:Buscando número máximo items factura');
   if (not eof) then
     nitems:=fieldbyname('x').asInteger
   else begin
      nitems:=1;
   end;
   if (nitems>1) then begin
      ndocto:=GetCorrelativoDocto(id_tipoDocto);
      squery:='select d.id_articulo,a.nombre, sum(d.cantidad) as cant,a.precio, a.ultprecio, c.invxcompra '
               +' from Detalle_transferencia d, articulo a , conversion_unid c '
               +' where d.id_articulo=a.id_articulo and d.id_transferencia='+intToStr(id_transferencia)
               +' and d.id_articulo=c.id_articulo '
               +' group by d.id_articulo,a.nombre,a.ultprecio';
      PQuery(ModuloBD.qvacia,squery,'o','PreparaGuiaDev:Recuperando pedido de mesa');
      i:=0;
      while not eof do begin
        if ULTPRECIOGUIATRANSFERENCIA then
            PUnitNeto:=FieldByName('ultprecio').AsFloat / FieldByName('invxcompra').AsFloat
        else
            PUnitNeto:=fieldbyname('precio').asFloat;

        squery:='insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit,id_articulo)'
                 +' values ('
                 +IntToStr(id_mesa)+','
                 +IntToStr(id_tipoDocto)+','
                 +IntToStr(ndocto)+',"'
                 +fieldbyname('nombre').asString+'",'
                 +fieldbyname('cant').asString+','
                 +FloatToStr(PUnitNeto)+','
                 +FieldByName('id_articulo').AsString+')';
        PQuery(ModuloBD.qvacia2,squery,'e','PreparaImpDocto:Insertando detalle documento');
        inc(i);
        PreparaGuiaDev:=Ceil(i/nitems);
        if (((i mod nitems)=0) or ((i=Recordcount) and (i<nitems))) then
           if (ceil(i/nitems)<=1) then begin
             if (Recordcount>nitems) then begin
                 Inc(Ndocto);
                 SetCorrelativo(id_tipoDocto,ndocto);
             end;
        end;
        next;
      end;
     Inc(Ndocto);
     SetCorrelativo(id_tipoDocto,ndocto);
   end;

  end;
end;
Procedure FileCopy( Const sourcefilename, targetfilename: String );
Var
  S, T: TFileStream;
Begin
  S := TFileStream.Create( sourcefilename, fmOpenRead );
  try
    T := TFileStream.Create( targetfilename, fmOpenWrite or fmCreate );
    try
      T.CopyFrom(S, S.Size ) ;
    finally
      T.Free;
    end;
  finally
    S.Free;
  end;
End;
Procedure LogTransaccion(id_operador,id_tipoRegistro:integer;
     glosa:string;id_mesa,id_producto,id_turno:integer);
var DiaFiscal:string;
begin

  with Modulobd.Qlog do begin
  ShortDateFormat:=VSDFBD;
  Sql.clear;
  Sql.add('select DiaFiscal  from Conf_sistema');
  open;
  DiaFiscal:=fieldbyname('diafiscal').asString;
  close;
  id_turno:=FnSelectTurno;
  Sql.clear;
  sql.add(Format('Insert into Operador_transaccion (id_operador,'
    +' id_tipo_registro,Observacion,fecha,hora,id_mesa,id_producto,turno)'
    +' values (%d,%d,"%s","%s","%s",%d,%d,%d)',
    [Id_operador,id_TipoRegistro,glosa,
    DiaFiscal,
    TimeToStr(time),id_mesa,id_producto,id_turno])
    );
  ExecSql;
  ShortDateFormat:=VSDFRPT;
  end;
end;
Function DtoS(Date:TDate):string;
begin
shortdateformat:='mm/dd/yyyy';
DtoS:=DateToStr(Date);
end;


Procedure PConsumoArt(borigen,id_centroIngreso,mov,id_mov,id_articulo:integer;cant:real;Tipo:String);
var enstock,Punitcompra,costoArt,saldoArt,StockARtAnt,CostoArtAnt:real;
    squery,vBOrigen,vBDestino,NombreBOrigen,NombreBDestino:string;
    Debe, Haber:String;
begin
    squery:='select nombre from bodega where  id_bodega='+IntToStr(Borigen);
    PQuery(MODULOBD.Qvacia3,squery,'o','Transferencia: bodega Origen');
    NombreBOrigen:=MODULOBD.Qvacia3.fieldbyname('nombre').asString;
    if Tipo = '' then
       vBorigen:=NombreBOrigen
    else
       vBorigen:=Tipo;

    squery:='select nombre from centro_ingreso where id_centroIngreso='+IntToStr(id_centroIngreso);
    PQuery(MODULOBD.Qvacia3,squery,'o','Transferencia: bodega Origen');
    NombreBDestino:=MODULOBD.Qvacia3.fieldbyname('nombre').asString;
    if Tipo = '' then
        vBDestino:=NombreBDestino
    else
        vBDestino:=NombreBOrigen;

    //Costoart:=FnCostoActualArt(id_articulo);
    Costoart:=FnCostoPromArtInv(id_articulo);
    CostoArtAnt:=CostoArt;
    SaldoArt:=FnSaldoArtBod(id_articulo,Borigen)-Cant;
    StockArtant:=FnSaldoArtBod(id_articulo,borigen);
    squery:='select preciounit, costounit from detmovart where id_articulo='+IntToStr(id_articulo)+ ' order by id_detmovart desc limit 1';
    PQuery(MODULOBD.Qvacia3,squery,'o','Transferencia: bodega Origen');

    if not MODULOBD.Qvacia3.eof then begin
      CostoArtAnt:=MODULOBD.Qvacia3.fieldbyname('costounit').asfloat;
      PUnitCompra:=MODULOBD.Qvacia3.fieldbyname('preciounit').asfloat;
    end else begin
    CostoArtAnt:=CostoArt;
    PUnitCompra:=CostoArt;
    end;


    if Mov > 0 then begin
        Cant:=Cant * -1;
        Debe:=Format('%12.2f',[cant]);
        Haber:='0';
    end
    else begin
        Debe:='0';
        Haber:=Format('%12.2f',[cant]);
    end;

    DecimalSeparator:='.';

    enstock:=fnsaldoart(id_articulo)-cant;
      //bodega Origen
      squery:='insert into detMovArt (id_mov, id_tipo,nmov,'
      +'id_articulo,PrecioUnit,cant,'
      +'enstock,id_bodega,id_bodOrigen,'
      +' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit,id_centroingreso,BOrigen,Bdestino)'
      +' values ('
      +intToStr(id_mov)+','
      +'42,' // Consumos Directos
      +intToStr(id_mov)+','
      + IntToStr(id_articulo)+','
      + N2BD(Punitcompra)+','
      + Format('%12.2f',[cant])+','
      + n2bd(enstock)+','      //enstock
      + IntToStr(borigen)+','
      + IntToStr(borigen)+','
      + IntToStr(0)+','
      + IntToStr(Mov)+','
      +Format('%12.2f',[saldoArt])+','
      +Debe+',' //DEBE
      +Haber+',' //HABER
      +Format('%12.2f',[SaldoARt*Costoart])+','
      +Format('%12.2f',[CostoArtant])+','
      +Format('%12.2f',[StockArtant])+','
      +Format('%12.2f',[CostoArt])+','
      + IntTostr(Id_centroIngreso)+',"'
      + vBOrigen+'","'
      + vBDestino+'"'
      +')';
    PQuery(MODULOBD.Qvacia3,squery,'e','Transferencia: bodega Origen');
end;

Procedure NotaAjusteArt(vBOrigen,vBDestino:string;borigen,id_centroIngreso,mov,
        id_mov,id_articulo:integer;cant,pUnitcompra:real;nac:integer);
var enstock,costoArt,saldoArt,debe,haber,StockARtAnt,CostoArtAnt,invxcompra,imp2:real;
    squery:string;
begin
    CostoArtAnt:=FnCostoActualArt(id_articulo);
    StockArtant:=fnsaldoart(id_articulo);//FnSaldoArtBod(id_articulo,borigen);

    squery:='select invxcompra,impuesto2 from articulo,conversion_unid where articulo.id_articulo='+IntToStr(id_articulo)+' and articulo.id_articulo=conversion_unid.id_articulo';
    PQuery(MODULOBD.Qvacia3,squery,'o','NotaAjuesteArt');
    If not MODULOBD.Qvacia3.eof then
      invxcompra:=MODULOBD.Qvacia3.fieldbyname('invxcompra').asfloat
    else
      invxcompra:=StrToFloat('1.0');
    imp2:=MODULOBD.Qvacia3.fieldbyname('impuesto2').asfloat/100;

    case nac of
    NOTA_CREDITO_CANT: begin   //NOTA DE CREDITO POR DIFERENCIA   (CONST 5)
       SaldoArt:=FnSaldoArtBod(id_articulo,Borigen)-(Cant*invxcompra);
       enstock:=fnsaldoart(id_articulo)-(cant*invxcompra);
       //Validacion x Edicion de NC by Alex. 23/07/2008
       if Mov = 1 then begin
            debe:=cant*invxcompra*-1;
            haber:=0;
       end
       else begin
            debe:=0;
            haber:=cant*invxcompra;
       end;

       cant:=cant*invxcompra;

       if enstock <> 0 then
         Costoart:=(-1*Cant*(PUnitCompra*(1+IMP2))+StockArtAnt*CostoArtAnt)/enstock
       else
         Costoart:=PUnitCompra;
         //Costoart:=CostoArtAnt;

       squery:='select * from stock_bodega where id_articulo='+IntToStr(id_articulo)+' and id_bodega='+IntToStr(borigen);
       PQuery(MODULOBD.Qvacia3,squery,'o','NotaAjuesteArt');
       If MODULOBD.Qvacia3.eof then
          cant:=((cant * invxcompra) * -1);

       PMovArtBodega(borigen,1,id_articulo,(cant));
       cant := (cant ) * -1 ;
       CostoMedio2Art(id_articulo,CostoArt);  // es en unidades de inventario
    end;
    NOTA_DEBITO_CANT: begin   //NOTA DE DEBITO POR CANT       (CONST 11)
       {//Se comenta las dos lineas siguientes, ya que se modifica el proceso de ND x CANTIDAD:
       Se concluye que las ND x CANTIDAD aumentaran los stock, pero mantendran los costos.- 22/07/2008 by Alex.
       SaldoArt:=FnSaldoArtBod(id_articulo,Borigen)-(Cant*invxcompra);
       enstock:=fnsaldoart(id_articulo)-(cant*invxcompra);}

       SaldoArt:=FnSaldoArtBod(id_articulo,Borigen)+(Cant*invxcompra);
       enstock:=fnsaldoart(id_articulo)+(cant*invxcompra);
       if Mov = -1 then begin
          debe:=0;
          haber:=cant*invxcompra*-1;
       end
       else begin
          debe:=cant*invxcompra;
          haber:=0;
       end;
       cant:=cant*invxcompra;

       Costoart:=CostoArtAnt;

       squery:='select * from stock_bodega where id_articulo='+IntToStr(id_articulo)+' and id_bodega='+IntToStr(borigen);
       PQuery(MODULOBD.Qvacia3,squery,'o','NotaAjuesteArt');
       If MODULOBD.Qvacia3.eof then
           cant:=cant * invxcompra;

       PMovArtBodegaND(borigen,1,id_articulo,(cant));//Funcion creada para establecer los Stock.
                                                     //by Alex. 22/07/2008
       CostoMedio2Art(id_articulo,CostoArt);  // es en unidades de inventario
                                              // actualiza en articulo el precio=cpp   
       //Ahora multiplico la Cant * -1, si es (-)
       if Mov = -1 then
          Cant:=Cant * -1;


    end;

    NOTA_CREDITO_PREC: begin  //NOTA DE CREDITO POR PRECIO   (CONST 6)
       SaldoArt:=FnSaldoArtBod(id_articulo,Borigen);
       enstock:=fnsaldoart(id_articulo);
       debe:=0;//cant*invxcompra;
       haber:=0;
       PunitCompra:=PUnitCompra*-1;
       cant:=cant*invxcompra;
       If enstock<>0 then
         Costoart:=(enstock * CostoArtAnt +  Cant * PUnitCompra*(1+imp2))/enstock
       else
         Costoart:=PunitCompra;

      CostoMedio2Art(id_articulo,CostoArt);  // es en unidades de inventario

    end;
    NOTA_AJUSTE_PREC: begin  //NOTA DE CREDITO POR PRECIO
       SaldoArt:=FnSaldoArtBod(id_articulo,Borigen);
       enstock:=fnsaldoart(id_articulo);
       debe:=0;//cant*invxcompra;
       haber:=0;

       Costoart:=PunitCompra;
       PunitCompra:=PunitCompra /(1+imp2);
       CostoMedio2Art(id_articulo,CostoArt);  // es en unidades de inventario

    end;
    NOTA_DEBITO_PREC: begin  //NOTA POR PRECIO
       SaldoArt:=FnSaldoArtBod(id_articulo,Borigen);
       enstock:=fnsaldoart(id_articulo);
       debe:=0;//cant*invxcompra;
       haber:=0;
       PunitCompra:=PUnitCompra;
       cant:=cant*invxcompra;
       If enstock<>0 then
         Costoart:=((enstock*CostoArtAnt + Cant*PUnitCompra*(1+imp2))/enstock)
       else
         Costoart:=PunitCompra;

      CostoMedio2Art(id_articulo,CostoArt);  // es en unidades de inventario


    end;
    NOTA_AJUSTE_CANT: begin   //NOTA DE AJUSTE VIENE LA INFORMACIN EN UNID DE INVENARIO DIRECTO
       SaldoArt:=FnSaldoArtBod(id_articulo,Borigen);
       debe:=0;
       haber:=0;
       Costoart:=pUnitcompra;
       CostoArtAnt:=pUnitcompra;
       StockArtAnt:=fnsaldoart(id_articulo);
       enstock:=fnsaldoart(id_articulo)-SaldoArt+Cant;
       SaldoArt:=Cant; //NUEVO SALDO EN BODEGA POR AJUSTE
       SetSaldoArtBodega(borigen,id_articulo,cant); //SETEA STOCK_BODEGA
       squery:='update articulo set precio = "'+Format('%12.2f',[Punitcompra])+'" where id_articulo='+IntToStr(id_articulo);
       PQuery(MODULOBD.Qvacia3,squery,'e',': actualizando precio de articulo');
       //se recalcula el punitcompra para efectos de impuesto2
       PunitCompra:=PunitCompra/(1+imp2);

    end;

    end;

      //bodega Origen
      squery:='insert into detMovArt (id_mov, id_tipo,nmov,'
      +'id_articulo,PrecioUnit,cant,'
      +'enstock,id_bodega,id_bodOrigen,'
      +' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit,id_centroingreso,BOrigen,Bdestino)'
      +' values ('
      +intToStr(id_mov)+','
      +intToStr(nac)+','
      +intToStr(id_mov)+','
      + IntToStr(id_articulo)+','
      + N2BD(Punitcompra)+','
      + Format('%12.2f',[cant])+','
      + n2bd(enstock)+','      //enstock
      + IntToStr(borigen)+','
      + IntToStr(0)+','
      + IntToStr(1)+','
      + IntToStr(Mov)+','
      +Format('%12.2f',[saldoArt])+','
      +Format('%12.2f',[debe])+','    //DEBE
      +Format('%12.2f',[haber])+',' //HABER
      +Format('%12.2f',[SaldoARt*Costoart])+','
      +Format('%12.2f',[CostoArtant])+','
      +Format('%12.2f',[StockArtant])+','
      +Format('%12.2f',[CostoArt])+','    // costo unitario
      + IntTostr(Id_centroIngreso)+',"'
      + vBOrigen+'","'
      + vBDestino+'"'
      +')';
    PQuery(MODULOBD.Qvacia3,squery,'e','Transferencia: bodega Origen');

    //actualizando ultimo precio de compra

 end;

Procedure PDetMovArt(borigen,id_centroIngreso,mov,id_mov,id_articulo:integer;cant:real);
var Punitcompra,costoArt,saldoArt,StockARtAnt,CostoArtAnt:real;
    squery,vBOrigen,vBDestino:string;
begin
    squery:='update Stock_bodega set cantidad=cantidad-'+ FloatToStr(cant)
    +' where id_bodega='+intToStr(Borigen)+ ' and id_articulo='+IntToStr(id_articulo);
    PQuery(MODULOBD.Qvacia3,squery,'e','PTransferArtBodega');

    squery:='select nombre from bodega where  id_bodega='+IntToStr(Borigen);
    PQuery(MODULOBD.Qvacia3,squery,'o','Transferencia: bodega Origen');
    vBorigen:=MODULOBD.Qvacia3.fieldbyname('nombre').asString;

    squery:='select nombre from centro_ingreso where id_centroIngreso='+IntToStr(id_centroIngreso);
    PQuery(MODULOBD.Qvacia3,squery,'o','Transferencia: bodega Origen');
    vBDestino:=MODULOBD.Qvacia3.fieldbyname('nombre').asString;

    Costoart:=FnCostoActualArt(id_articulo);
    CostoArtAnt:=CostoArt;
    SaldoArt:=FnSaldoArtBod(id_articulo,bOrigen)-Cant;
    StockArtant:=FnSaldoArtBod(id_articulo,bOrigen);
    CostoArtAnt:=CostoArt;
    PUnitCompra:=CostoArt;
      //bodega Origen
      squery:='insert into detMovArt (id_mov, id_tipo,nmov,'
      +'id_articulo,PrecioUnit,cant,'
      +'enstock,id_bodega,id_bodOrigen,'
      +' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit,id_centroingreso,BOrigen,Bdestino)'
      +' values ('
      +intToStr(id_mov)+','
      +'1,'
      +intToStr(id_mov)+','
      + IntToStr(id_articulo)+','
      + N2BD(Punitcompra)+','
      + Format('%12.2f',[cant])+','
      + '0,'      //enstock
      + IntToStr(borigen)+','
      + IntToStr(borigen)+','
      + IntToStr(id_centroIngreso)+','
      + IntToStr(Mov)+','
      +Format('%12.2f',[saldoArt])+','
      +'0,'                          //DEBE
      +Format('%12.2f',[cant])+',' //HABER
      +Format('%12.2f',[SaldoARt*Costoart])+','
      +Format('%12.2f',[CostoArtant])+','
      +Format('%12.2f',[StockArtant])+','
      +Format('%12.2f',[CostoArt])+','
      + IntTostr(Id_centroIngreso)+',"'
      + vBOrigen+'","'
      + vBDestino+'"'
      +')';
    PQuery(MODULOBD.Qvacia3,squery,'e','Transferencia: bodega Origen');
end;


//Se crea este procedimiento para las NOTAS DE DEBITO. by Alex 22/07/2008
Procedure PMovArtBodegaND(borigen,bdestino,id_articulo:integer;cant:real);
var Punitcompra,costoArt,saldoArt,StockARtAnt,CostoArtAnt:real;
    s,nart,unidart:string;
begin
    s:='select * from stock_bodega where id_bodega='+IntToStr(BOrigen)
     +' and id_articulo='+IntToStr(id_articulo);
    PQuery(MODULOBD.Qvacia3,s,'o','PTransferArtBodega');
    if not (MODULOBD.Qvacia3.eof) then begin
            s:='update Stock_bodega set cantidad=cantidad +'+ FloatToStr(cant)
              +' where id_bodega='+Inttostr(BOrigen)+ ' and id_articulo='+IntToStr(id_articulo);
            PQuery(MODULOBD.Qvacia3,s,'e','PTransferArtBodega');
    end else begin
             s:='select * from articulo where id_articulo='+IntToStr(id_articulo);
             PQuery(MODULOBD.Qvacia3,s,'o','PTransferArtBodega');
             nart:=MODULOBD.Qvacia3.fieldbyname('nombre').asString;
             s:='insert into Stock_bodega (id_bodega,id_articulo,nombre,cantidad,unid)'
               +' values ('
               + IntToStr(BOrigen)+','
               + intToStr(id_articulo)+',"'
               + nart+'",'
               + N2BD(cant)+',"'
               + nUnidInvArt(id_articulo)+'")';
             PQuery(MODULOBD.Qvacia3,s,'e','PTransferArtBodega');
    end;
end;
//--Fin procedimiento by Alex.


Procedure PMovArtBodega(borigen,bdestino,id_articulo:integer;cant:real);
var Punitcompra,costoArt,saldoArt,StockARtAnt,CostoArtAnt:real;
    s,nart,unidart:string;
begin
 {   s:='update Stock_bodega set cantidad=cantidad-'+ FloatToStr(cant)
    +' where id_bodega='+intToStr(Borigen)+ ' and id_articulo='+IntToStr(id_articulo);
    PQuery(MODULOBD.Qvacia3,s,'e','PTransferArtBodega');
  }
    s:='select * from stock_bodega where id_bodega='+IntToStr(BOrigen)
     +' and id_articulo='+IntToStr(id_articulo);
    PQuery(MODULOBD.Qvacia3,s,'o','PTransferArtBodega');
    if not (MODULOBD.Qvacia3.eof) then begin
    s:='update Stock_bodega set cantidad=cantidad-'+ FloatToStr(cant)
    +' where id_bodega='+Inttostr(BOrigen)+ ' and id_articulo='+IntToStr(id_articulo);
    PQuery(MODULOBD.Qvacia3,s,'e','PTransferArtBodega');
    end else begin
     s:='select * from articulo where id_articulo='+   IntToStr(id_articulo);
     PQuery(MODULOBD.Qvacia3,s,'o','PTransferArtBodega');
     nart:=MODULOBD.Qvacia3.fieldbyname('nombre').asString;
     s:='insert into Stock_bodega (id_bodega,id_articulo,nombre,cantidad,unid)'
        +' values ('
        + IntToStr(BOrigen)+','
        + intToStr(id_articulo)+',"'
        + nart+'",'
        + N2BD(cant)+',"'
        + nUnidInvArt(id_articulo)+'")'
      ;
      PQuery(MODULOBD.Qvacia3,s,'e','PTransferArtBodega');

    end;

end;
Procedure SetSaldoArtBodega(borigen,id_articulo:integer;cant:real);
var Punitcompra,costoArt,saldoArt,StockARtAnt,CostoArtAnt:real;
    s,nart,unidart:string;
begin
    s:='select * from stock_bodega where id_bodega='+IntToStr(BOrigen)
     +' and id_articulo='+IntToStr(id_articulo);
    PQuery(MODULOBD.Qvacia3,s,'o','PTransferArtBodega');
    if not (MODULOBD.Qvacia3.eof) then begin
    s:='update Stock_bodega set cantidad='+ FloatToStr(cant)
    +' where id_bodega='+Inttostr(BOrigen)+ ' and id_articulo='+IntToStr(id_articulo);
    PQuery(MODULOBD.Qvacia3,s,'e','PTransferArtBodega');
    end else begin
     s:='select * from articulo where id_articulo='+   IntToStr(id_articulo);
     PQuery(MODULOBD.Qvacia3,s,'o','PTrangsferArtBodega');
     nart:=MODULOBD.Qvacia3.fieldbyname('nombre').asString;
     s:='insert into Stock_bodega (id_bodega,id_articulo,nombre,cantidad,unid)'
        +' values ('
        + IntToStr(BOrigen)+','
        + intToStr(id_articulo)+',"'
        + nart+'",'
        + N2BD(cant)+',"'
        + nUnidInvArt(id_articulo)+'")'
      ;
      PQuery(MODULOBD.Qvacia3,s,'e','PTransferArtBodega');

    end;

end;

Procedure PMovSubrecetaBodega(borigen,bdestino,id_subreceta:integer;cant:real);
var Punitcompra,costoArt,saldoArt,StockARtAnt,CostoArtAnt:real;
    s,nsubreceta,unidad:string;
begin
    s:='select * from subreceta_ingrediente where id_subreceta='+ IntToStr(id_subreceta);
    PQuery(MODULOBD.Qvacia2,s,'o','PTransferArtBodega');
    while not MODULOBD.Qvacia2.eof do begin
        //cantidad exacta de articulos a mover en Stock_bodega definda en Cant
        s:='update Stock_bodega set cantidad=cantidad-'+ FloatToStr(cant)
        +' where id_bodega='+intToStr(Borigen)+ ' and id_articulo='
        + MODULOBD.Qvacia2.FieldByName('id_articulo').asString;
        PQuery(MODULOBD.Qvacia3,s,'e','PTransferArtBodega');
        MODULOBD.Qvacia2.next;
    end;

    s:='select * from stock_bodega where id_bodega='+IntToStr(Bdestino)
     +' and id_subreceta='+IntToStr(id_subreceta);
    PQuery(MODULOBD.Qvacia3,s,'o','PTransferArtBodega');
    if not (MODULOBD.Qvacia3.eof) then begin
    s:='update Stock_bodega set cantidad=cantidad+'+ n2BD(cant)
    +' where id_bodega='+Inttostr(BDestino)+ ' and id_subreceta='+IntToStr(id_subreceta);
    PQuery(MODULOBD.Qvacia3,s,'e','PTransferArtBodega');
    end else begin
     s:='select s.nombre as nombre, u.nombre as unidad  from subreceta s,unidad u where s.unidProd=u.id_unidad and id_subreceta='+   IntToStr(id_subreceta);
     PQuery(MODULOBD.Qvacia3,s,'o','PTransferArtBodega');
     nsubreceta:=MODULOBD.Qvacia3.fieldbyname('nombre').asString;
     unidad:=MODULOBD.Qvacia3.fieldbyname('unidad').asString;

     s:='insert into Stock_bodega (id_bodega,id_subreceta,nombre,cantidad,unid)'
        +' values ('
        + IntToStr(bdestino)+','
        + intToStr(id_subreceta)+',"'
        + nsubreceta+'",'
        + N2BD(cant)+',"'
        + Unidad+'")'
      ;
      PQuery(MODULOBD.Qvacia3,s,'e','PTransferArtBodega');

    end;

end;

function N2BD(number:real):string;
begin
  n2bd:=Format('%12.2f',[number]);
end;
function stn(s:string):real;
begin
  try stn:=StrToFloat(s);
  except
      decimalseparator:=',';
      stn:=StrToFloat(s);
  end;
end;
function isnumber(s:string):boolean;
var n:real;
    code: integer;
begin
    Decimalseparator:='.';
    Thousandseparator:=',';
    Val(s,N,Code);
    if (Code <> 0) then begin
     Decimalseparator:=',';
    Thousandseparator:='.';
     Val(s,N,Code);
     if (Code <> 0) then begin
     isnumber:=false;
     //showmessage('Formato numérico invalido')
     end
     else
      isnumber:=true
    end
    else
       isnumber:=true;

end;

function nUnidInvArt(id_articulo:integer):string;
var s:string;
begin
     s:='select u.nombre as unidad from conversion_unid c, unidad u where '
      +' c.id_unid_inventario=u.id_unidad and c.id_articulo='+   IntToStr(id_articulo);
     PQuery(MODULOBD.Qvacia3,s,'o','nUnidInvArt');
     nUnidInvArt:=MODULOBD.Qvacia3.fieldbyname('unidad').asString;
end;

function isBDIntegra:boolean;
var s:string;
id_factura:integer;
vtotal,vimp1,vimp2:real;
begin

   isBDIntegra:=true;
   //totales factura
   s:='select id_factura,total from factura where total=0';
   PQuery(MODULOBD.Qvacia,s,'o','FormEOrd: ingresando detalle movimientos articulos');
   if MODULOBD.Qvacia.recordcount>=1 then
   while not MODULOBD.Qvacia.eof do begin
     id_factura:=MODULOBD.Qvacia.fieldbyname('id_factura').asInteger;
     s:='select sum(cantidad*precio) total , sum(imp1) imp1, sum(imp2) imp2 from detalle_factura where id_factura='
         + intToStr(id_factura);
     PQuery(MODULOBD.Qvacia3,s,'o','FormEOrd: ingresando detalle movimientos articulos');
     vTotal:=MODULOBD.Qvacia3.fieldbyname('total').asFloat;
     vimp1:=MODULOBD.Qvacia3.fieldbyname('imp1').asFloat;
     vimp2:=MODULOBD.Qvacia3.fieldbyname('imp2').asFloat;
     s:='update factura set'
         +' total='+ n2bd(vtotal)
         +', imp1='+ n2bd(vimp1)
         +', imp2='+ n2bd(vimp2)
         +' where id_factura='   + IntToStr(id_factura);
     PQuery(MODULOBD.Qvacia3,s,'e','FormEOrd: ingresando detalle movimientos articulos');
     MODULOBD.Qvacia.next;
   end;
   {  s:='select * from articulo where id_articulo not in (select id_articulo from conversion_unid)';
     PQuery(MODULOBD.Qvacia3,s,'o','CHkBDIntegridad');
     if not (MODULOBD.Qvacia3.eof)then
       FrmUtilitarios.Cunidad.click;
     s:='select * from articulo where id_articulo not in (select id_articulo from cIngreso_bodega)';
     PQuery(MODULOBD.Qvacia3,s,'o','CHkBDIntegridad');
     if not (MODULOBD.Qvacia3.eof)then
       FrmUtilitarios.CIngBodega.click;}
     s:='select a.nombre,a.id_articulo from articulo a, conversion_unid c where a.id_articulo=c.id_articulo '
     +'and (c.recetaxinv=0 or c.invxcompra=0)';
     PQuery(MODULOBD.Qvacia3,s,'o','CHkBDIntegridad');
     while  not (MODULOBD.Qvacia3.eof)do begin
       showmessage('Artículo: ('+MODULOBD.Qvacia3.fieldbyname('id_articulo').asString+') '+MODULOBD.Qvacia3.fieldbyname('nombre').asString
       +' tiene conversiones de unidad mal definidas. '+chr(13)+'                   Por favor, corregir antes de continuar con el cierre');
       isBDIntegra:=false;
       MODULOBD.Qvacia3.next;
     end;

end;
function UnidRec2Inv(id_articulo:integer):real;
var  s:string;
begin
  s:='select RecetaXInv from conversion_unid where id_articulo=' +IntToStr(id_articulo);
  PQuery(ModuloBD.qvacia3,s,'o','Proceso Recetas:');
  UnidRec2Inv:=1/ModuloBD.qvacia3.fieldbyname('RecetaxInv').asFloat;
end;
Procedure PActMovArt(borigen,id_centroIngreso,mov,id_mov,id_articulo:integer;cant,enstock:real);
var Punitcompra,costoArt,saldoArt,StockARtAnt,CostoArtAnt:real;
    squery,vBOrigen,vBDestino:string;
begin

    squery:='select nombre from bodega where  id_bodega='+IntToStr(Borigen);
    PQuery(MODULOBD.Qvacia3,squery,'o','Transferencia: bodega Origen');
    vBorigen:=MODULOBD.Qvacia3.fieldbyname('nombre').asString;

    vBDestino:='CIERRE PERIODO';

    Costoart:=FnCostoActualArt(id_articulo);
    CostoArtAnt:=CostoArt;
    SaldoArt:=Cant;
    StockArtant:=0;//FnSaldoArtBod(id_articulo,bOrigen);
    CostoArtAnt:=CostoArt;
    PUnitCompra:=CostoArt;
      //bodega Origen
      squery:='insert into detMovArt (id_mov, id_tipo,nmov,'
      +'id_articulo,PrecioUnit,cant,'
      +'enstock,id_bodega,id_bodOrigen,'
      +' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit,id_centroingreso,BOrigen,Bdestino)'
      +' values ('
      +intToStr(id_mov)+','
      +'1,'
      +intToStr(id_mov)+','
      + IntToStr(id_articulo)+','
      + N2BD(Punitcompra)+','
      + Format('%12.2f',[cant])+','
      + N2BD(enstock)+','
      + IntToStr(borigen)+','
      + IntToStr(borigen)+','
      + IntToStr(id_centroIngreso)+','
      + IntToStr(Mov)+','
      +Format('%12.2f',[saldoArt])+','
      +'0,'                          //DEBE
      +Format('%12.2f',[0.0])+',' //HABER
      +Format('%12.2f',[SaldoARt*Costoart])+','
      +Format('%12.2f',[CostoArtant])+','
      +Format('%12.2f',[StockArtant])+','
      +Format('%12.2f',[CostoArt])+','
      + IntTostr(Id_centroIngreso)+',"'
      + vBOrigen+'","'
      + vBDestino+'"'
      +')';
    PQuery(MODULOBD.Qvacia3,squery,'e','Transferencia: bodega Origen');

end;

Procedure Costomedio2art(id_articulo:integer;cpp:real);
var s:string;
    imp:real;
begin
   { s:='select impuesto2 as imp from articulo where id_articulo='+ InttoStr(id_articulo);
    PQuery(ModuloBD.qvacia,s,'o','Calculando CPP');
    imp:=ModuloBD.qvacia.fieldbyname('imp').asfloat;
    If ModuloBD.qvacia.fieldbyname('imp').asinteger=0 then begin
      s:='update articulo set Precio='+n2BD(cpp)+' where id_articulo='+ InttoStr(id_articulo);
      PQuery(ModuloBD.qvacia,s,'e','Calculando CPP');
      exit;
    end;

    s:='select ((impuesto2 + 1 ) * '+n2BD(cpp)+') as tmp from articulo where id_articulo='+ InttoStr(id_articulo);
    PQuery(ModuloBD.qvacia,s,'o','Calculando CPP');     }

    s:='update articulo set Precio="'+n2BD(CPP)+'" where id_articulo="'+ InttoStr(id_articulo)+'"';
    PQuery(ModuloBD.qvacia,s,'e','Calculando CPP');

end;

function TienePrivilegio(id_operador,id_privilegio:integer):boolean;
var s:string;
begin
   s:='select * from operador o, perfil p, perfil_privilegio pp where o.id_operador='
   + InttoStr(id_operador)
   +' and o.id_perfil=p.id_perfil'
   +' and p.id_perfil=pp.id_perfil'
   +' and pp.id_privilegio='+ intToStr(id_privilegio)
   ;
   PQuery(ModuloBD.qvacia,s,'o','Edición Artículo:seleccionando max secuencia');
   if ModuloBD.qvacia.recordcount>0 then
     Tieneprivilegio:=true
   else Tieneprivilegio:=false;
end;
function FechaCh(Fecha:TDAtetime):string;
begin
  ShortdateFormat:='DD/MM/YYYY';
  FechaCh:=DateToStr(Fecha);
  ShortdateFormat:='MM/DD/YYYY';
end;
function FechaBD(Fecha:TDAtetime):string;
begin
  ShortdateFormat:=VSDFBD;
  FechaBD:=DateToStr(Fecha);
  ShortdateFormat:=VSDFRPT;
end;
function isRut(rut,dv:integer):boolean;
var
   coma:string;
   Dest:array[0..11] of Char;
   Hola:pchar;
   j,i,r,code:integer;
begin
          isrut:=true;
          i:=rut;
          dest[1]:='1';
          dest[2]:='2';
          dest[3]:='3';
          dest[4]:='4';
          dest[5]:='5';
          dest[6]:='6';
          dest[7]:='7';
          dest[8]:='8';
          dest[9]:='9';
          dest[10]:='k';
          dest[11]:='0';
          j:= (i div 1) mod 10 * 2;
          j:= j + (i div 10) mod 10 * 3;
          j:= j + (i div 100) mod 10 * 4;
          j:= j + (i div 1000) mod 10 * 5;
          j:= j + (i div 10000) mod 10 * 6;
          j:= j + (i div 100000) mod 10 * 7;
          j:= j + (i div 1000000) mod 10 * 2;
          j:= j + (i div 10000000) mod 10 * 3;
          r:= 11 - (j mod 11);
          if StrToInt(dest[r]) <> dv then
            isrut:=false;

end;

function FnSelectTurno:integer;
var s:string;
    id_turno:integer;
begin
  s:='select id_turno from turno where termino is null and fecha="'+DiafiscalBD+'"';
  PQuery(ModuloBD.qwork,s,'o','Cierre Diario:Arqueo');
  if not ModuloBD.qwork.Eof then
    FnSelectTurno:=ModuloBD.qwork.fieldbyname('id_turno').asInteger
  else
    FnSelectTurno:=FnIniciaTurno;

end;


function GetIP(var HostName, IPaddr, WSAErr: string): Boolean;
type 
  Name = array[0..100] of Char; 
  PName = ^Name;
var 
  HEnt: pHostEnt; 
  HName: PName; 
  WSAData: TWSAData; 
  i: Integer; 
begin 
  Result := False;     
  if WSAStartup($0101, WSAData) <> 0 then begin 
    WSAErr := 'Winsock is not responding."'; 
    Exit; 
  end; 
  IPaddr := ''; 
  New(HName); 
  if GetHostName(HName^, SizeOf(Name)) = 0 then
  begin 
    HostName := StrPas(HName^); 
    HEnt := GetHostByName(HName^); 
    for i := 0 to HEnt^.h_length - 1 do 
     IPaddr :=
      Concat(IPaddr,
      IntToStr(Ord(HEnt^.h_addr_list^[i])) + '.'); 
    SetLength(IPaddr, Length(IPaddr) - 1); 
    Result := True; 
  end
  else begin 
   case WSAGetLastError of
    WSANOTINITIALISED:WSAErr:='WSANotInitialised'; 
    WSAENETDOWN      :WSAErr:='WSAENetDown'; 
    WSAEINPROGRESS   :WSAErr:='WSAEInProgress'; 
   end; 
  end; 
  Dispose(HName); 
  WSACleanup;
end; 

function FnIniciaTurno:integer;
var s:string;
    id_turno:integer;
begin
    s:='select max(id_turno) as id_turno from turno where termino is not null and fecha="'+DiafiscalBD+'"';
    PQuery(ModuloBD.qwork,s,'o','Cierre Diario:Arqueo');
    id_turno:=ModuloBD.qwork.fieldbyname('id_turno').asInteger+1;
    s:='insert into turno(fecha,id_turno,inicio) values ('
     +'"'+DiafiscalBD+'",'
     +intToStr(id_turno)+','
     +'"'+TimeToStr(time)+'")';
    PQuery(ModuloBD.qwork,s,'e','Cierre Diario:Arqueo');
    FnIniciaTurno:=id_turno;
end;
function FnCierraTurno:boolean;
var s:string;
    id_turno:integer;
begin
    s:='select max(id_turno) as id_turno from turno where termino is null and fecha="'+DiafiscalBD+'"';
    PQuery(ModuloBD.qwork,s,'o','Cierre Diario:Arqueo');
    id_turno:=ModuloBD.qwork.fieldbyname('id_turno').asInteger;

    s:='UPDATE turno set termino="'+timetostr(time)+'"'
    +' where id_turno='+ intTostr(id_turno)
    +' and fecha="'+Diafiscalbd+'"';
    PQuery(ModuloBD.qwork,s,'e','Cierre Diario:Arqueo');
    FnCierraTurno:=true;
end;

Procedure AgregaAStockBodegaBodega(articulo:string;cantidad:real;id_bodega:string);  // usar cantidad en unidades de inventario, usa bodega señalada
var nombre,unidad:string;
begin
  PQuery(ModuloBD.qvacia,'SELECT id_bodega,nombre FROM articulo WHERE id_articulo="'+articulo+ '"','o','Agregando al Stock (shared)');
  If trim(id_bodega)='' then
    id_bodega:=ModuloBD.qvacia.fieldbyname('id_bodega').asstring;

  nombre:=ModuloBD.qvacia.fieldbyname('nombre').asstring;

  PQuery(ModuloBD.qvacia,' SELECT nombre FROM unidad u,conversion_unid c '
                       + ' WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo ="'+articulo+'"','o','Agregando al Stock (shared)');
  If ModuloBD.qvacia.eof then
    unidad:='Sin Unidad'
  else
    unidad:=ModuloBD.qvacia.fieldbyname('nombre').asString;


  PQuery(ModuloBD.qvacia,'SELECT * FROM stock_bodega WHERE id_articulo="'+articulo+ '" AND id_bodega="'+id_bodega+'"','o','Agregando al Stock (shared)');
  If ModuloBD.qvacia.eof then
    PQuery(ModuloBD.qvacia,'INSERT INTO stock_bodega (ID_BODEGA,ID_ARTICULO,CANTIDAD,UNID,NOMBRE) VALUES ('
                 + '"'+id_bodega+'",'
                 + '"'+articulo+'",'
                 + '"'+Format('%12.2f',[cantidad])+'",'
                 + '"'+unidad+'",'
                 + '"'+nombre+'")','e','Agregando al Stock (shared)')
  else
    PQuery(ModuloBD.qvacia,'UPDATE stock_bodega SET cantidad = cantidad + "'+ Format('%12.2f',[cantidad]) + '" '
                        + ' WHERE id_articulo="'+articulo+ '" AND id_bodega="'+id_bodega+'"','e','Agregando al Stock (shared)')


end;

Procedure AgregaAStockBodega(articulo:string;cantidad:real);  // usar cantidad en unidades de inventario
var bodega,nombre,unidad:string;
begin
  PQuery(ModuloBD.qvacia,'SELECT id_bodega,nombre FROM articulo WHERE id_articulo="'+articulo+ '"','o','Agregando al Stock (shared)');
  bodega:=ModuloBD.qvacia.fieldbyname('id_bodega').asstring;
  nombre:=ModuloBD.qvacia.fieldbyname('nombre').asstring;

  PQuery(ModuloBD.qvacia,' SELECT nombre FROM unidad u,conversion_unid c '
                       + ' WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo ="'+articulo+'"','o','Agregando al Stock (shared)');
  If ModuloBD.qvacia.eof then
    unidad:='Sin Unidad'
  else
    unidad:=ModuloBD.qvacia.fieldbyname('nombre').asString;


  PQuery(ModuloBD.qvacia,'SELECT * FROM stock_bodega WHERE id_articulo="'+articulo+ '" AND id_bodega="'+bodega+'"','o','Agregando al Stock (shared)');
  If ModuloBD.qvacia.eof then
    PQuery(ModuloBD.qvacia,'INSERT INTO stock_bodega (ID_BODEGA,ID_ARTICULO,CANTIDAD,UNID,NOMBRE) VALUES ('
                 + '"'+bodega+'",'
                 + '"'+articulo+'",'
                 + '"'+Format('%12.2f',[cantidad])+'",'
                 + '"'+unidad+'",'
                 + '"'+nombre+'")','e','Agregando al Stock (shared)')
  else
    PQuery(ModuloBD.qvacia,'UPDATE stock_bodega SET cantidad = cantidad + "'+ Format('%12.2f',[cantidad]) + '" '
                        + ' WHERE id_articulo="'+articulo+ '" AND id_bodega="'+bodega+'"','e','Agregando al Stock (shared)')


end;

Procedure SumaStockBodega(articulo:string;bodega:string;cantidad:real);  // usar cantidad en unidades de inventario
var nombre,unidad:string;
begin
  PQuery(ModuloBD.qvacia,'SELECT nombre FROM articulo WHERE id_articulo="'+articulo+ '"','o','Sumando al Stock (shared)');
  nombre:=ModuloBD.qvacia.fieldbyname('nombre').asstring;

  PQuery(ModuloBD.qvacia,' SELECT nombre FROM unidad u,conversion_unid c '
                       + ' WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo ="'+articulo+'"','o','Sumando al Stock (shared)');
  If ModuloBD.qvacia.eof then
    unidad:='Sin Unidad'
  else
    unidad:=ModuloBD.qvacia.fieldbyname('nombre').asString;


  PQuery(ModuloBD.qvacia,'SELECT * FROM stock_bodega WHERE id_articulo="'+articulo+ '" AND id_bodega="'+bodega+'"','o','Sumando al Stock (shared)');
  If ModuloBD.qvacia.eof then
    PQuery(ModuloBD.qvacia,'INSERT INTO stock_bodega (ID_BODEGA,ID_ARTICULO,CANTIDAD,UNID,NOMBRE) VALUES ('
                 + '"'+bodega+'",'
                 + '"'+articulo+'",'
                 + '"'+Format('%12.2f',[cantidad])+'",'  // cantidad positiva
                 + '"'+unidad+'",'
                 + '"'+nombre+'")','e','Sumando al Stock (shared)')
  else
    PQuery(ModuloBD.qvacia,'UPDATE stock_bodega SET cantidad = cantidad + "'+ Format('%12.2f',[cantidad]) + '" '
                        + ' WHERE id_articulo="'+articulo+ '" AND id_bodega="'+bodega+'"','e','Sumando al Stock (shared)')

end;

Procedure RebajaStockBodega(articulo:string;bodega:string;cantidad:real);  // usar cantidad en unidades de inventario
var nombre,unidad:string;
begin
  PQuery(ModuloBD.qvacia,'SELECT nombre FROM articulo WHERE id_articulo="'+articulo+ '"','o','Rebajando al Stock (shared)');
  nombre:=ModuloBD.qvacia.fieldbyname('nombre').asstring;

  PQuery(ModuloBD.qvacia,' SELECT nombre FROM unidad u,conversion_unid c '
                       + ' WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo ="'+articulo+'"','o','Rebajando al Stock (shared)');
  If ModuloBD.qvacia.eof then
    unidad:='Sin Unidad'
  else
    unidad:=ModuloBD.qvacia.fieldbyname('nombre').asString;


  PQuery(ModuloBD.qvacia,'SELECT * FROM stock_bodega WHERE id_articulo="'+articulo+ '" AND id_bodega="'+bodega+'"','o','Rebajando al Stock (shared)');
  If ModuloBD.qvacia.eof then
    PQuery(ModuloBD.qvacia,'INSERT INTO stock_bodega (ID_BODEGA,ID_ARTICULO,CANTIDAD,UNID,NOMBRE) VALUES ('
                 + '"'+bodega+'",'
                 + '"'+articulo+'",'
                 + '"'+Format('%12.2f',[cantidad * -1])+'",'  // cantidad negativa
                 + '"'+unidad+'",'
                 + '"'+nombre+'")','e','Rebajando al Stock (shared)')
  else
    PQuery(ModuloBD.qvacia,'UPDATE stock_bodega SET cantidad = cantidad - "'+ Format('%12.2f',[cantidad]) + '" '
                        + ' WHERE id_articulo="'+articulo+ '" AND id_bodega="'+bodega+'"','e','Rebajando al Stock (shared)')

end;

Procedure ActualizaStockBodega(articulo:string;bodega:string;cantidad:real);  // usar cantidad en unidades de inventario
var nombre,unidad:string;
begin
  PQuery(ModuloBD.qvacia,'SELECT nombre FROM articulo WHERE id_articulo="'+articulo+ '"','o','Actualizando Stock (shared)');
  nombre:=ModuloBD.qvacia.fieldbyname('nombre').asstring;

  PQuery(ModuloBD.qvacia,' SELECT nombre FROM unidad u,conversion_unid c '
                       + ' WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo ="'+articulo+'"','o','Actualizando Stock (shared)');
  If ModuloBD.qvacia.eof then
    unidad:='Sin Unidad'
  else
    unidad:=ModuloBD.qvacia.fieldbyname('nombre').asString;


  PQuery(ModuloBD.qvacia,'SELECT * FROM stock_bodega WHERE id_articulo="'+articulo+ '" AND id_bodega="'+bodega+'"','o','Actualizando Stock (shared)');
  If ModuloBD.qvacia.eof then
    PQuery(ModuloBD.qvacia,'INSERT INTO stock_bodega (ID_BODEGA,ID_ARTICULO,CANTIDAD,UNID,NOMBRE) VALUES ('
                 + '"'+bodega+'",'
                 + '"'+articulo+'",'
                 + '"'+Format('%12.2f',[cantidad])+'",'  // cantidad actual
                 + '"'+unidad+'",'
                 + '"'+nombre+'")','e','Actualiza Stock (shared)')
  else
    PQuery(ModuloBD.qvacia,'UPDATE stock_bodega SET cantidad = "'+ Format('%12.2f',[cantidad]) + '" '
                        + ' WHERE id_articulo="'+articulo+ '" AND id_bodega="'+bodega+'"','e','Actualiza Stock (shared)')

end;

Function StrOKorNull(cadena:string):string;
var tmp:string;
begin
  tmp:=trim(cadena);
  tmp:=StringReplace(tmp,chr(34),'',[rfReplaceAll]);
  tmp:=StringReplace(tmp,chr(39),'',[rfReplaceAll]);

  If (tmp='') then begin
    result:='null';
  end else begin
    result:='"'+tmp+'"';
  end;
end;

Function EasyPos_Caducado:boolean;
var resto : integer;
begin
  result:=false;
  ModuloBd.qVacia3.SQL.clear;
  ModuloBd.qVacia3.sql.add('SELECT folio FROM conf_sistema');

  try
    ModuloBd.qVacia3.Open;
  except
    ModuloBd.qVacia3.close;
    exit;
  end;

  if trim(ModuloBd.qVacia3.fieldbyname('folio').asstring) = '' then begin
    ModuloBd.qVacia3.close;
    exit;
  end;

  resto:=ModuloBd.qVacia3.fieldbyname('folio').asinteger;

  If resto <= 0 then begin
    showmessage('EL PROGRAMA HA CADUCADO Y SE CERRARÁ.'+#13#13+'COMUNIQUESE CON METHODO LTDA.');
    result:=true;
  end
  else If resto <=3 then begin
    ModuloBd.qVacia3.close;
    showmessage('SE LE INFORMA QUE QUEDAN '+intTostr(resto)+' DIAS PARA QUE CADUQUE EL PROGRAMA.'+#13#13+'COMUNIQUESE CON METHODO LTDA.');
  end;

  ModuloBd.qVacia3.close;
end;

function ActualizaVersion(version:integer):boolean;
var s:string;
begin
// frmregistra.SBAR.SimpleText:='ACTUALIZANDO VERSIÓN...POR FAVOR ESPERE';
 case version of
  20030510: begin
            s:='alter table rptcingreso add  ingresoci numeric';
            VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD') and versionOK;
            if not VersionOK then  Writeln(arch,'Error '+intToStr(VersionEasyPOS)+':'+s);
            s:='update detmovart set id_boddestino=0 where bdestino like "CI%"';
            VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD') and versionOK;
            if not VersionOK then  Writeln(arch,'Error '+intToStr(VersionEasyPOS)+':'+s);
          end;
  20060517: begin
              s:=' ALTER TABLE stock_bodega ADD STOCKINI decimal(11,2) default null;';
              VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
              if not VersionOK then  Writeln(arch,'Error:'+s);
            end;
  20060714: begin
            s:=' ALTER TABLE ventahist ADD preciounitneto float';
            VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD') and versionOK;
            if not VersionOK then  Writeln(arch,'Error '+intToStr(VersionEasyPOS)+':'+s);
            s:='select iva from conf_sistema';
            PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');
            Iva:=1+ModuloBD.QAdd.fieldbyname('iva').asFloat/100;
            s:='update ventahist set preciounitneto=preciounit/'+n2bd(iva);
            versionok:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD') and VersionOK;
            if not VersionOK then  Writeln(arch,'Error '+intToStr(VersionEasyPOS)+':'+s);
            end;
  20061226: begin
            s:=' ALTER TABLE rptStockPer ADD id_periodo Integer';
            VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD') and versionOK;
            s:=' ALTER TABLE Periodo ADD Estado char, add Id_mov Integer';
            VersionOK:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD') and versionOK;
            if not VersionOK then  Writeln(arch,'Error '+intToStr(VersionEasyPOS)+':'+s);
            s:='alter table rptstockper add foreign key(id_periodo) references Periodo(id_periodo);';
            versionok:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD') and VersionOK;
            if not VersionOK then  Writeln(arch,'Error '+intToStr(VersionEasyPOS)+':'+s);
            s:='update movart set tipo=10 where descripcion like "rebaje%"';
            versionok:=PQuery(ModuloBD.QAdd,s,'e','ActualizaBD') and VersionOK;
            if not VersionOK then  Writeln(arch,'Error '+intToStr(VersionEasyPOS)+':'+s);

            end;

 end;

end;

//********************************************************************************//
function PuedeEditarDocumento(login:string):boolean;
var
  sql:string;
  operador:string;
  id_perfil:string;
begin
  operador:=Login;

  sql:='select id_perfil from operador where login="'+Trim(operador)+'"';
  PQuery(ModuloBd.QVacia,sql,'o','Consulta id_perfil');
  id_perfil:=ModuloBd.QVacia.FieldByName('id_perfil').AsString;

  sql:='select * from perfil_privilegio where id_perfil="'+Trim(id_perfil)+'" and id_privilegio=140';
  PQuery(ModuloBd.QVacia,sql,'o','Consulta privilegio 140 - edicion documentos');

  //SI ES EL USUARIO ACTUAL Y TIENE PRIVILEGIO
  if Not ModuloBd.QVacia.Eof then
  begin
    PUEDE_EDITAR:=True;
    result:=true
  end
  else
  begin
    PUEDE_EDITAR:=False;
    result:=false
  end;
end;
//********************************************************************************//
function MostrarReporteCierreCaja(login:string):boolean;
var
  sql:string;
  operador:string;
  id_perfil:string;
begin
  operador:=Login;

  sql:='select id_perfil from operador where login="'+Trim(operador)+'"';
  PQuery(ModuloBd.QVacia,sql,'o','Consulta id_perfil');
  id_perfil:=ModuloBd.QVacia.FieldByName('id_perfil').AsString;

  sql:='select * from perfil_privilegio where id_perfil="'+Trim(id_perfil)+'" and id_privilegio=141';
  PQuery(ModuloBd.QVacia,sql,'o','Consulta privilegio 141 - Mostrar reporte cierre caja');

  //SI ES EL USUARIO ACTUAL Y TIENE PRIVILEGIO
  if Not ModuloBd.QVacia.Eof then
  begin
    MOSTRAR_REPORTE_CIERRE_CAJA:=True;
    result:=true
  end
  else
  begin
    MOSTRAR_REPORTE_CIERRE_CAJA:=False;
    result:=false
  end;
end;

function FnInvXCompArt(id_articulo:integer):real;
var  invxcompra:real;
     s:string;
begin
  s:='select invxcompra from articulo,conversion_unid where articulo.id_articulo='
  +IntToStr(id_articulo)+' and articulo.id_articulo=conversion_unid.id_articulo';
  PQuery(ModuloBD.qvacia3,s,'o','Proceso Recetas:');
  If not MODULOBD.Qvacia3.eof then
     invxcompra:=MODULOBD.Qvacia3.fieldbyname('invxcompra').asfloat
  else
     invxcompra:=StrToFloat('1.0');
  FnInvXCompArt:=invxcompra;
end;

function FnImp2Art(id_articulo:integer):real;
var  imp2:real;
     s:string;
begin
  s:='select impuesto2 from articulo,conversion_unid where articulo.id_articulo='
  +IntToStr(id_articulo)+' and articulo.id_articulo=conversion_unid.id_articulo';
  PQuery(ModuloBD.qvacia3,s,'o','Proceso Recetas:');
  If not MODULOBD.Qvacia3.eof then
     imp2:=MODULOBD.Qvacia3.fieldbyname('impuesto2').asfloat
  else
     imp2:=StrToFloat('0');
  FnImp2Art:=imp2/100;
end;

//********************************************************************************//
end.




