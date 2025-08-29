unit Shared;

interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls,DMBD,quickrpt,Printers,mask,Db, DBTables,Math,DotMatrx,ufrmutilitarios,uFrmRegistra,numwords,numw;

type
    {ChRest = record
    codigo: Longint;
    ano: integer;
    vigenciaini,vigenciafin:integer;
    nroticket:longint;
    valorticket:longint;
    reservado,dv:integer;
    end;}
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
Procedure SetDocto_cliente(id_mesa,id_tipoDocto,Ndocto:integer;Monto:real);
Function FnSaldoArt(id_articulo:integer):real;
Function FnSaldoArtid_mov(id_articulo,id_mov:integer):real;
Function FnCostoActualArt(id_articulo:integer):real;
Procedure PConsumoArt(borigen,id_centroIngreso,mov,id_mov,id_articulo:integer;cant:real);
Procedure PMovArtBodega(borigen,bdestino,id_articulo:integer;cant:real);
Procedure PMovSubrecetaBodega(borigen,bdestino,id_subreceta:integer;cant:real);
Procedure PDetMovArt(borigen,id_centroIngreso,mov,id_mov,id_articulo:integer;cant:real);
Procedure PActMovArt(borigen,id_centroIngreso,mov,id_mov,id_articulo:integer;cant,enstock:real);
Procedure LogTransaccion(id_operador,id_tipoRegistro:integer;
     glosa:string;id_mesa,id_producto:integer);
Procedure FileCopy( Const sourcefilename, targetfilename: String );
Function FnSaldoArtBod(id_articulo,id_bodega:integer):real;
Function FnCostoSubReceta(id_subreceta:integer):real;
Function FnCostoPromArtRec(id_articulo:integer):real;
Function  FnCostoPromArtInv(id_articulo:integer):real;
Function PreparaImpDocto(id_mesa,id_tipoDocto:integer):integer;
Procedure ShowReport(Rpt:TQuickRep);
Procedure ShowCReport(Rpt:TQRCompositeReport);
Function ImprimeDocto(id_cliente,id_docto,Ndoc,NRows,invitados,Id_mesa,Nmesa:integer;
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


VAR
  VSDFBD,VSDFRPT,NSERVIDOR:String;  //Para fecha BD's
  MotorBD:integer;
  vClientes:array[1..1500] of TCliente;
  TIPOCOSTEO:INTEGER;
  gIVA:real;
const
  BDPARADOX=1;
  BDMYSQL=2;
  CPM=1;
  CPP=2;
  CLIFO=3;
  TMA_CIERRE=0;
  TMA_FACTURA=1;
  TMA_PRODUCCION=3;
  TMA_REBAJE=4;
  NOTA_CREDITOC=5;
  NOTA_CREDITOP=6;
  NOTA_DEBITO=7;
  NOTA_AJUSTE=8;
  TMA_GUIA=9;

implementation


procedure SetFormats;
var s,vfecha:string;
  t1,t2:TTimestamp;

begin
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

{Function MontoPalabras(TOT:Real):String;
var
   S_TOT,Monto,Mnto,digg:LongInt;
   AUX1,AUX2,Aux3,Aux4,Aux5:String;
   Ciento,DESEN,NATUR,Nat1,Wrd:String;
   Mill:String;
   escrito:string;

begin
   S_TOT:=Round(Int(TOT));

   //Getmem(escrito,sizeof(char)*500);
   aux1:=  'Ciento________Doscientos____Trescientos___Cuatrocientos_';
   aux2:=  'Quinientos____Seiscientos___Setecientos___Ochocientos___Novecientos___';
   ciento:=aux1+aux2;

   aux1:=  'Diez_________Veinte_______Treinta______Cuarenta_____Cincuenta____';
   aux2:=  'Sesenta______Setenta______Ochenta______Noventa______Cien_________';
   desen:=aux1+aux2;

   natur:= 'Un___________Dos__________Tres_________Cuatro_______Cinco________';
   aux1:=  'Seis_________Siete________Ocho_________Nueve________Diez_________';
   aux2:=  'Once_________Doce_________Trece________Catorce______Quince_______';
   natur:=natur+aux1+aux2;

   aux3:=  'Dieciseis____Diecisiete___Dieciocho____Diecinueve___Veinte_______';
   aux4:=  'Veintiuno____Veintidos____Veintitres___Veinticuatro_Veinticinco__';
   aux5:=  'Veintiseis___Veintisiete__Veintiocho___Veintinueve__';
   nat1:=aux3+aux4+aux5;
   monto:= s_tot;
   escrito:=' ';
   if (monto>0) then
      begin
         mnto:=Round(Int(monto/1000000));
         monto:=monto-(mnto*1000000);
         if (mnto>0) then
            begin
               mill:='Millon ';
               if (mnto<>1) then
                  mill:='Millones ';
               digg:=0;
               wrd:=' ';
               digg:= Round(Int(mnto/100));
               mnto:= mnto - (digg *100);
               if (digg>0) then
                  begin
                     if ((digg=1) and (mnto=0)) then
                        wrd:='Cien'
                     else
                        wrd:=copy(Ciento,((digg-1)*14+1),14);
                     escrito:=escrito+rtrim(wrd)+' ';
                  end;
               if (mnto>29) then
                  begin
                     digg:=Round(Int(mnto/10));
                     wrd:=copy(desen,((digg-1)*13+1),13);
                     escrito:=escrito+rtrim(wrd)+' ';
                     if (mnto <> (digg*10)) then
                        escrito:=escrito+' y ';
                     mnto:=mnto-(digg*10)
                  end;
               if (mnto<>0) then
                  begin
                     if (mnto<16) then
                        wrd:=copy(natur,((mnto-1)*13+1),13)
                     else
                        begin
                           mnto:=mnto-15;
                           wrd:=copy(nat1,((mnto-1)*13+1),13)
                        end;
                  end
               else
                  wrd:=' ';
               escrito:=escrito+rtrim(wrd)+' ';
               escrito:=escrito + mill +' ';
            end;
         mnto:=monto div 1000;
         monto:=monto -(mnto * 1000);
              //     showmessage(inttostr(Mnto));
         if (mnto>0) then
            begin
               digg:=0;
               wrd:=' ';
               digg:= Round(Int(mnto/100));
               mnto:= mnto - (digg *100);
            //   showmessage(inttostr(monto));
                if (digg>0) then
                  begin
                     if ((digg=1) and (mnto=0)) then
                        wrd:='Cien'
                     else
                        wrd:=copy(Ciento,((digg-1)*14+1),14);
                     escrito:=escrito+rtrim(wrd)+' ';
                  end;
               if (mnto>29) then
                  begin
                     digg:=Round(Int(mnto/10));
                     wrd:=copy(desen,((digg-1)*13+1),13);
                     escrito:=escrito+rtrim(wrd)+' ';
                     if (mnto<> (digg*10)) then
                        escrito:=escrito+' y ';
                     mnto:=mnto-(digg*10);
                  end;
               if (mnto<>0) then
                  if (mnto<16) then
                     wrd:=copy(natur,((mnto-1)*13+1),13)
                  else
                     begin
                        mnto:=mnto-15;
                        wrd:=copy(nat1,((mnto-1)*13+1),13);
                     end
               else
                  wrd:=' ';
               escrito:=escrito+rtrim(wrd)+' ';
               escrito:=escrito+ 'Mil ';
            end;
         mnto:=monto;
         if (mnto>0) then
            begin
               digg:=0;
               wrd:=' ';
               digg:= mnto div 100;
               mnto:= mnto - (digg *100);
               if (digg>0) then
                  begin
                     if ((digg=1) and (mnto=0)) then
                        wrd:='Cien'
                     else
                         wrd:=copy(Ciento,((digg-1)*14+1),14);
                     escrito:=escrito+rtrim(wrd+'_')+' '
                  end;
               if (mnto>29) then
                  begin
                     digg:=Round(Int(mnto/10));
                     wrd:=copy(desen,((digg-1)*13+1),13);
                     escrito:=escrito+rtrim(wrd)+' ';
                     if (mnto<> (digg*10)) then
                        escrito:=escrito+' y ';
                     mnto:=mnto-(digg*10);
                  end;
               if (mnto<>0) then
                  begin
                     if (mnto<16) then
                        wrd:=copy(natur,((mnto-1)*13+1),13)
                     else
                        begin
                           mnto:=mnto-15;
                           wrd:=copy(nat1,((mnto-1)*13+1),13);
                        end;
                  end
               else
                  wrd:=' ';
               escrito:=escrito+rtrim(wrd)+' ';
            end
         else
            begin
              // if (monto=0) then
                //  escrito:=escrito + 'Cero ';
            end;
         //escrito:=escrito+ ' Pesos.-'+chr(150)+CHR(151);
         escrito:=escrito+ ' Pesos.-';
         Montopalabras:=escrito;
      end;
end;
}


Function ImprimeDocto(id_cliente,id_docto,Ndoc,NRows,invitados,Id_mesa,Nmesa:integer;
       Consumo:real;Comentario:string):Boolean;
var
wcant,w,nroitemmax,nroitem,i,j,valor,nrodocto,flag:integer;
h,lines,pu,pt,cod,cant,des,x,nrolineas,dx,dy:integer;
sql,T,desc,desc_prod,squery,nlocal,tp:String;
fecha: tdatetime;
Nitems,AnchoGlosa,cm,xx,dyy,yy,xpu,xcant,xtot,PtrIndex:integer;
PUnit,cantidad,Total,Pneto,Neto,iva,smonto:real;
C:char;
RutMask:TMaskEdit;
DiaFiscal,Nombre,MontoStr,PrinterName,direccion,rut,giro,
vStr,comuna,ciudad,telefono,noperador:string;
Pidx,id_operador:integer;
vPrinting:boolean;


begin
  Nitems:=1;
  With ModuloBD.QVacia do begin

  //showmessage(montopalabras(consumo));
  //RECUPERO DATOS CLIENTE
  if (id_cliente<>-1) then begin
  sql.clear;
  sql.add('select * from Clientes where id_cliente='+intToStr(id_cliente));
  open;
  Nombre:=fieldbyname('Nombre').asString;
  Direccion:=fieldbyname('Direccion').asString;
  Rut:=fieldbyname('rut').asString+fieldbyname('dv').asString;
  if (length(rut)<9) then
   rut:='0'+rut;
  Rutmask:=TMaskEdit.create(application);
  Rutmask.text:=rut;
  Rutmask.editMask:='99.999.999-C';
 // showmessage(Rutmask.edittext+' '+Rutmask.text);
  Giro:=fieldbyname('Actividad').asString;
  Comuna:=fieldbyname('Comuna').asString;
  Ciudad:=fieldbyname('Ciudad').asString;
  Telefono:=fieldbyname('Telefono_casa').asString;


  close;
  end;
  //RECUPERO DATOS DE LA MESA
  sql.clear;
  sql.add('Select ndoc,creador from Mesa where id_mesa='
    +IntToStr(id_mesa));
  open;
//  ShowMessage(sql.Text);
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

  SetDocto_cliente(id_mesa,id_Docto,ndoc,consumo);
  squery:='select nombre from conf_sistema';
  PQuery(ModuloBD.qvacia3,squery,'o','ImprimeDocto:seleccionando Neto parcial');
  nlocal:=ModuloBD.qvacia3.fieldbyname('nombre').asString;
  ModuloBD.qvacia3.close;

  //RECUPERO DATOS IMPRESORA
  sql.clear;
  sql.add('select * from Tipo_docto where id_tipodocto='+intToStr(id_docto));
  open;
  PrinterName:=fieldbyname('Documento').asString;
  close;
  PtrIndex:=LocalPrintIdx(PrinterName);
  If (PtrIndex<>-100) then
  Printer.printerindex:=PtrIndex
  else begin
  //   Showmessage('Error: Impresora '+uppercase(PrinterName)+' no configurada');
     exit;
  end;
  //Printer.printerindex:=-1;

  vPrinting:=Printer.printing;
  while vPrinting do begin
     vPrinting:=Printer.printing;
  end;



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
  ModuloBD.QVacia.sql.add('select x from campo_documento where (tipo="1") and id_documento='+intToStr(id_docto));
  ModuloBD.QVacia.open;
  //IMPRESION DIRECTA O CON DRIVER
  if (NOT ModuloBD.QVacia.EOF) then
  //LPT1 X='' o X=1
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
               Prn(RBrush(Format('%6.2f ',[cantidad]),wcant));
               Prn('  ');
               //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
               Prn(LBrush(Format('%-s',[Desc_prod]),w));
              if (xpu<>-1) then begin
               Prn(RBrush(Format('%15m',[Punit]),6));
               Prn('  ');
               end;
              if (xtot<>-1) then
               Prn(RBrush(Format('%15m',[Punit*cantidad]),6));
               Prnln(' ');
             end;
          2: begin //ORDENAMIENTO DESCP CANT PRECIO TOTAL
               //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
               Prn(LBrush(Format('%-s',[Desc_prod]),w));
               Prn('  ');
               Prn(RBrush(Format('%6.2f ',[cantidad]),wcant));
               if (xpu<>-1) then begin
                 Prn(RBrush(Format('%15m',[Punit]),6));
                 Prn('  ');
               end;
               if (xtot<>-1) then
                 Prn(RBrush(Format('%15m',[Punit*cantidad]),6));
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
  else begin //VIA DRIVER CONSTRUYENDO STRINGS
  //RECUPERO DATOS X,Y DE DOCUMENTO
  sql.clear;
  sql.add('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='
    +IntToStr(id_docto)+' order by y,x,tipo');
  open;
  ModuloBD.qVacia2.close;
  //inter.printerindex:=7;
  printer.BeginDoc;
  Printer.canvas.font.size:=10;
  Printer.canvas.font.name:=Printer.fonts[0];
  pidx:=0;
  h:=10;
  while not eof do begin
  T:=fieldbyname('tipo').asString;
  Desc:=fieldbyname('Descripcion').asString;
  dx:=fieldbyname('x').asInteger;
  dy:=fieldbyname('y').asInteger;
  w:=fieldbyname('w').asInteger;
  if T='0' then begin
   Printer.canvas.TextOut(dx,Pidx,vStr) ;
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
            Printer.canvas.TextOut(dx,Pidx,vStr) ;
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
          Case dx of
          1: begin //ORDENAMIENTO CANT DESCP PRECIO TOTAL
               vStr:=vStr+RBrush(Format('%6.2f ',[cantidad]),wcant);
               vStr:=vStr+'  ';
               //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
               vStr:=vStr+LBrush(Format('%-s',[Desc_prod]),w);
              if (xpu<>-1) then begin
               vStr:=vStr+RBrush(Format('%15m',[Punit]),6);
               vStr:=vStr+'  ';
               end;
              if (xtot<>-1) then
               vStr:=vStr+RBrush(Format('%15m',[Punit*cantidad]),6);
               vStr:=vStr+'  ';
              Printer.canvas.TextOut(dx,Pidx,vStr) ;
              vStr:='';
              Pidx:=PIdx+h;
             end;
          2: begin //ORDENAMIENTO DESCP CANT PRECIO TOTAL
               //Desc_prod:=copy(Desc_prod,0,AnchoGlosa);
               vStr:=vStr+LBrush(Format('%-s',[Desc_prod]),w);
               vStr:=vStr+'  ';
               vStr:=vStr+RBrush(Format('%6.2f ',[cantidad]),wcant);
               if (xpu<>-1) then begin
                 vStr:=vStr+RBrush(Format('%15m',[Punit]),6);
                 vStr:=vStr+'  ';
               end;
               if (xtot<>-1) then
                 vStr:=vStr+RBrush(Format('%15m',[Punit*cantidad]),6);
               vStr:=vStr+' ';
               Printer.canvas.TextOut(dx,Pidx,vStr) ;
               Pidx:=PIdx+h;
               vStr:='';
               end;
          end;

          ModuloBD.qvacia2.next;
        end;
        for i:=1 to nitems-lines do
            Printer.canvas.TextOut(dx,Pidx,vStr) ;
            Pidx:=PIdx+h;
        end //else

       end;
       Next;
      end; //  fin while encabezado


  printer.enddoc;

  end
  else begin  //impresion via DRIVER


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
          else PUnit:=ModuloBD.qvacia2.fieldbyname('PrecioUnit').asfloat*((100+gIVA)/100);
            Printer.Canvas.TextOut(xcant,dy+yy*i,Format('%6.2f',[cantidad]));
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
    Sql.add('select DiaFiscal  from Conf_sistema');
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
Procedure SetDocto_cliente(id_mesa,id_tipoDocto,Ndocto:integer;Monto:real);
var s:string;
    id_turno:integer;
begin
      id_turno:=FnSelectTurno;
      s:='insert into docto_cliente (id_mesa,id_tipodocto,ndocto,fecha,monto,id_turno) values ('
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
  rut:string;
  largo:integer;
  squery,s,vfecha:string;
  t1,t2:TTimestamp;
  //ModuloBD.QAdd,ModuloBD.QWorK:TQuery;
  VersionEasyPOS,VersionSW:integer;
begin
  {ModuloBD.QAdd:=TQuery.create(Application);
  ModuloBD.QAdd.DataBaseName:='BDPOS';
  ModuloBD.QWorK:=TQuery.create(Application);
  ModuloBD.QWorK.DataBaseName:='BDPOS'; }


  AssignFile(arch,'Actualización BD.txt');
  Rewrite(arch);
  VersionEasyPOS:=20040222;


    DECIMALSEPARATOR:='.';
    ModuloBD.QAdd.Close;
    ModuloBD.QAdd.Sql.Clear;
    ModuloBD.QAdd.sql.add('select version from conf_sistema');
    try begin
    ModuloBD.QAdd.open;
    Writeln(arch,DatetimeToStr(Now)+'- OK - '+ModuloBD.QAdd.sql.strings[0]);
    VersionSW:=ModuloBD.QAdd.fieldbyname('version').asInteger;
    if (VersionSW>=VersionEasyPOS) then begin
     closefile(arch);
     exit
    end
    else begin
      ModuloBD.QAdd.Sql.Clear;
      ModuloBD.QAdd.sql.add('update conf_sistema set version='+intToStr(VersionEasyPOS));
      ModuloBD.QAdd.ExecSQL;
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
      s:='update conf_sistema set nservidor="'+FrmRegistra.netinfo.computername+'"';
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
      s:='update movart set tipo=4 where descripcion like "Rebaje%"';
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

        s:='alter table doctos_anul add id_docto_anul integer auto_increment not null, add primary key (id)';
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
      If (motorBD<>BDPARADOX) then begin
        s:='alter table campo_documento modify x float';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');

        s:='alter table campo_documento modify y float';
        PQuery(ModuloBD.QAdd,s,'e','ActualizaBD');
    end;
    end;

Writeln(arch,'');
closefile(arch);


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
      fnCostoPromArtRec:=(1+imp2)*(Precio/(InvXCompra*RecetaxInv));
    end;
  CPP: Begin
      squery:='select d.cant,d.precioUnit,a.id_articulo from  detmovart d, articulo a, conversion_unid c where enstock=1'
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
      FnCostoPromArtRec:=0

  end;

  CPM: Begin
             fnCostoPromArtRec:=(1+imp2)*(Precio/(InvXCompra*RecetaxInv))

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
      fnCostoPromArtInv:=(1+imp2)*(Precio/(InvXCompra));
    end;
  CPP: Begin
      squery:='select cant,CostoUnit,mov,id_articulo from  detmovarts d, articulo a, conversion_unid c where enstock>0'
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
             fnCostoPromArtInv:=0;

  end;
  CPM: Begin
      Costo:=0;
      Costo:=FnCostoActualArt(id_articulo);
      if (Costo=0) then
             fnCostoPromArtInv:=(1+imp2)*(Precio/(InvXCompra))
      else
        fnCostoPromArtInv:=Costo;

  end

  end;

end;
Function FnCostoActualArt(id_articulo:integer):real;
var Precio,InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;

begin
   squery:='select id_mov,CostoUnit from detmovart '
   +' where id_articulo= '
   +intToStr(id_articulo)
   +' order by id_mov  '
   ;
   PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
   ModuloBD.qvacia3.Last;
   if (ModuloBD.qvacia3.fieldbyname('CostoUnit').asFloat<>0) then
   FnCostoActualart:=ModuloBD.qvacia3.fieldbyname('CostoUnit').asFloat
   else FnCostoActualart:=0;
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
   +' order by id_mov  '
   ;
   PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
   ModuloBD.qvacia3.Last;
   FnSaldoArtBodid_mov:=ModuloBD.qvacia3.fieldbyname('saldo').asFloat
end;

Function FnSaldoArtBod(id_articulo,id_bodega:integer):real;
var InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;
begin
   {FnSaldoArtbod:=0;
   squery:='select MAX(id_detmovart) id_mov,id_articulo,id_bodega from detmovart '
   +' where id_articulo='+ intToStr(id_articulo)
   +' and id_bodega='+intToStr(id_bodega)
   +' group by id_articulo,id_bodega';
   PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
   while not ModuloBD.qvacia3.eof do begin
      squery:='select saldo from detmovart where id_detmovart='
      +ModuloBD.qvacia3.fieldbyname('id_mov').asstring
      +' and id_articulo='+ModuloBD.qvacia3.fieldbyname('id_articulo').asstring;
     PQuery(ModuloBD.qvacia1,squery,'o','Edición Artículo:seleccionando max secuencia');
      FnSaldoArtbod:=ModuloBD.qvacia1.fieldbyname('saldo').asFloat;
     ModuloBD.qvacia3.next;
   end;}
   FnSaldoArtbod:=0;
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
   squery:='select sum(cantidad) as saldo from  Stock_bodega '
       +' where id_articulo= '
       +intToStr(id_articulo);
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
      squery:='select id_articulo,nombre, sum(cantidad) as cant,precio from Detalle_transferencia d, articulo a '
        +' where d.id_articulo=a.id_articulo '
        +' and id_transferencia='+intToStr(id_transferencia)
        +' group by id_articulo,nombre,precio';
      PQuery(ModuloBD.qvacia,squery,'o','PreparaGuiaDev:Recuperando pedido de mesa');
      i:=0;
      while not eof do begin
        PUnitNeto:=fieldbyname('precio').asFloat/((100+gIVA)/100);
        squery:='insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit)'
           +' values ('
           +IntToStr(id_mesa)+','
           +IntToStr(id_tipoDocto)+','
           +IntToStr(ndocto)+',"'
           +fieldbyname('nombre').asString+'",'
           +fieldbyname('cant').asString+','
           +FloatToStr(PUnitNeto)+')'
           ;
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
     glosa:string;id_mesa,id_producto:integer);
var DiaFiscal:string;
begin

  with Modulobd.Qlog do begin
  ShortDateFormat:=VSDFBD;
  Sql.clear;
  Sql.add('select DiaFiscal  from Conf_sistema');
  open;
  DiaFiscal:=fieldbyname('diafiscal').asString;
  close;
  Sql.clear;
  sql.add(Format('Insert into Operador_transaccion (id_operador,'
    +' id_tipo_registro,Observacion,fecha,hora,id_mesa,id_producto)'
    +' values (%d,%d,"%s","%s","%s",%d,%d)',
    [Id_operador,id_TipoRegistro,glosa,
    DiaFiscal,
    TimeToStr(time),id_mesa,id_producto])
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

Procedure PConsumoArt(borigen,id_centroIngreso,mov,id_mov,id_articulo:integer;cant:real);
var enstock,Punitcompra,costoArt,saldoArt,StockARtAnt,CostoArtAnt:real;
    squery,vBOrigen,vBDestino:string;
begin
    squery:='select nombre from bodega where  id_bodega='+IntToStr(Borigen);
    PQuery(MODULOBD.Qvacia3,squery,'o','Transferencia: bodega Origen');
    vBorigen:=MODULOBD.Qvacia3.fieldbyname('nombre').asString;

    squery:='select nombre from centro_ingreso where id_centroIngreso='+IntToStr(id_centroIngreso);
    PQuery(MODULOBD.Qvacia3,squery,'o','Transferencia: bodega Origen');
    vBDestino:=MODULOBD.Qvacia3.fieldbyname('nombre').asString;
    //Costoart:=FnCostoActualArt(id_articulo);
    Costoart:=FnCostoPromArtInv(id_articulo);
    CostoArtAnt:=CostoArt;
    SaldoArt:=FnSaldoArtBod(id_articulo,Borigen)-Cant;
    StockArtant:=FnSaldoArtBod(id_articulo,borigen);
    CostoArtAnt:=CostoArt;
    PUnitCompra:=CostoArt;
    enstock:=fnsaldoart(id_articulo)-cant;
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
      + Format('%6.3f',[cant])+','
      + n2bd(enstock)+','      //enstock
      + IntToStr(borigen)+','
      + IntToStr(borigen)+','
      + IntToStr(0)+','
      + IntToStr(Mov)+','
      +Format('%6.3f',[saldoArt])+','
      +'0,'                          //DEBE
      +Format('%6.3f',[cant])+',' //HABER
      +Format('%6.3f',[SaldoARt*Costoart])+','
      +Format('%6.3f',[CostoArtant])+','
      +Format('%6.3f',[StockArtant])+','
      +Format('%6.3f',[CostoArt])+','
      + IntTostr(Id_centroIngreso)+',"'
      + vBOrigen+'","'
      + vBDestino+'"'
      +')';
    PQuery(MODULOBD.Qvacia3,squery,'e','Transferencia: bodega Origen');
end;

Procedure NotaAjusteArt(vBOrigen,vBDestino:string;borigen,id_centroIngreso,mov,id_mov,id_articulo:integer;cant,pUnitcompra:real;nac:integer);
var enstock,costoArt,saldoArt,debe,haber,StockARtAnt,CostoArtAnt:real;
    squery:string;
begin
    CostoArtAnt:=FnCostoActualArt(id_articulo);
    StockArtant:=FnSaldoArtBod(id_articulo,borigen);
    case nac of
    NOTA_CREDITOC: begin   //NOTA DE CREDITO POR DIFERENCIA
       SaldoArt:=FnSaldoArtBod(id_articulo,Borigen)-Cant;
       enstock:=fnsaldoart(id_articulo)-cant;
       Costoart:=CostoArtAnt;//(Cant*PUnitCompra+StockArtAnt*CostoArtAnt)/enstock;
       debe:=0;
       haber:=cant;
       PMovArtBodega(borigen,1,id_articulo,cant); //REBAJA DE STOCK_BODEGA
       cant:=cant*-1;

    end;
    NOTA_CREDITOP: begin  //NOTA DE CREDITO POR PRECIO
       SaldoArt:=FnSaldoArtBod(id_articulo,Borigen);
       enstock:=fnsaldoart(id_articulo);
       debe:=cant;
       haber:=0;
       PunitCompra:=PUnitCompra*-1;
       Costoart:=(enstock*CostoArtAnt+Cant*PUnitCompra)/enstock;
    end;
    NOTA_DEBITO: begin  //NOTA POR PRECIO
       SaldoArt:=FnSaldoArtBod(id_articulo,Borigen);
       enstock:=fnsaldoart(id_articulo);
       debe:=cant;
       haber:=0;
       PunitCompra:=PUnitCompra;
       Costoart:=(enstock*CostoArtAnt+Cant*PUnitCompra)/enstock;
    end;
    NOTA_AJUSTE: begin
       SaldoArt:=FnSaldoArtBod(id_articulo,Borigen);
       enstock:=fnsaldoart(id_articulo)-SaldoArt+Cant;
       SaldoArt:=Cant; //NUEVO SALDO EN BODEGA PO RAJUSTE
       Costoart:=PunitCompra;
       debe:=cant;
       haber:=0;
       SetSaldoArtBodega(borigen,id_articulo,cant); //REBAJA DE STOCK_BODEGA
    end;

    end;
      CostoMedio2Art(id_articulo,CostoArt);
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
      + Format('%6.3f',[cant])+','
      + n2bd(enstock)+','      //enstock
      + IntToStr(borigen)+','
      + IntToStr(0)+','
      + IntToStr(1)+','
      + IntToStr(Mov)+','
      +Format('%6.3f',[saldoArt])+','
      +Format('%6.3f',[debe])+','    //DEBE
      +Format('%6.3f',[haber])+',' //HABER
      +Format('%6.3f',[SaldoARt*Costoart])+','
      +Format('%6.3f',[CostoArtant])+','
      +Format('%6.3f',[StockArtant])+','
      +Format('%6.3f',[CostoArt])+','
      + IntTostr(Id_centroIngreso)+',"'
      + vBOrigen+'","'
      + vBDestino+'"'
      +')';
    PQuery(MODULOBD.Qvacia3,squery,'e','Transferencia: bodega Origen');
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
      + Format('%f',[cant])+','
      + '0,'      //enstock
      + IntToStr(borigen)+','
      + IntToStr(borigen)+','
      + IntToStr(id_centroIngreso)+','
      + IntToStr(Mov)+','
      +Format('%6.3f',[saldoArt])+','
      +'0,'                          //DEBE
      +Format('%6.3f',[cant])+',' //HABER
      +Format('%6.3f',[SaldoARt*Costoart])+','
      +Format('%6.3f',[CostoArtant])+','
      +Format('%6.3f',[StockArtant])+','
      +Format('%6.3f',[CostoArt])+','
      + IntTostr(Id_centroIngreso)+',"'
      + vBOrigen+'","'
      + vBDestino+'"'
      +')';
    PQuery(MODULOBD.Qvacia3,squery,'e','Transferencia: bodega Origen');
end;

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
  n2bd:=Format('%10.3f',[number]);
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
     +'and (c.recetaxinv=0 or invxcompra=0)';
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
      + Format('%f',[cant])+','
      + N2BD(enstock)+','
      + IntToStr(borigen)+','
      + IntToStr(borigen)+','
      + IntToStr(id_centroIngreso)+','
      + IntToStr(Mov)+','
      +Format('%6.3f',[saldoArt])+','
      +'0,'                          //DEBE
      +Format('%6.3f',[0.0])+',' //HABER
      +Format('%6.3f',[SaldoARt*Costoart])+','
      +Format('%6.3f',[CostoArtant])+','
      +Format('%6.3f',[StockArtant])+','
      +Format('%6.3f',[CostoArt])+','
      + IntTostr(Id_centroIngreso)+',"'
      + vBOrigen+'","'
      + vBDestino+'"'
      +')';
    PQuery(MODULOBD.Qvacia3,squery,'e','Transferencia: bodega Origen');

end;

Procedure Costomedio2art(id_articulo:integer;cpp:real);
var s:string;
begin
   s:='select impuesto2/100 as imp2 from articulo where id_articulo='+ InttoStr(id_articulo);
   PQuery(ModuloBD.qvacia,s,'o','Edición Artículo:seleccionando max secuencia');
   if (ModuloBD.qvacia.fieldbyname('imp2').asString='0') then
   s:='update articulo set Precio='+n2BD(cpp)+' where id_articulo='+ InttoStr(id_articulo)
   else
   s:='update articulo set Precio='+n2BD(cpp)+'/'+ModuloBD.qvacia.fieldbyname('imp2').asString+' where id_articulo='+ InttoStr(id_articulo);
   PQuery(ModuloBD.qvacia,s,'e','Edición Artículo:seleccionando max secuencia');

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

end.




