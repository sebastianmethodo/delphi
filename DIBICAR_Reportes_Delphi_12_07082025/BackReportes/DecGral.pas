unit DecGral;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls,DMBD,SHARED;

type
  TDmGral = class(TDataModule)

  private
    { Private declarations }
  public
    { Public declarations }
  end;

Const
  categoria=0;
  producto=1;
  BtnAncho=80;
  BtnAlto=50;
  MAX_PRIVILEGIOS=10;
  //Constantes para privilegios
  CERRAR_MESA=1;
  ELIMINAR_PRODUCTO=2;
  TOMAR_MESA_AJENA=3;
  //FORMAS DE PAGO
  EFECTIVO=1;
  CHEQUE=2;
  TARJETA_CREDITO=3;
  ASCII=['A','B','C','D','E','F','G','H','I','J','K','L','M','N','Ñ','O','P','Q','R','S','T','U','V','W','X','Y','Z',
          'a','b','c','d','e','f','g','h','i','j','k','l','m','n','ñ','o','p','q','r','s','t','u','v','w','x','y','z'];
  TPEFECTIVO=1;
  TPCONPROPINA=2;
  TPSINPROPINA=3;
  TPEGRESO=4;
  TPDESCUENTO=5;
  TPPROPINA=6;

//MENSAJES
MSG_1='Resumen de Ventas y  Formas de Pago para una día determinado';
MSG_2='Ventas por familia y su participación en el global';
MSG_3='Ventas por Grupo Reporte';
MSG_4='Ventas por Operador, propinas y participación';
MSG_5='Ventas por Grupo Mayor';
MSG_6='Informe de Cierre de Mesas detallado para un día determinado';
MSG_7='Resumen de Cierre de Mesas para un día determinado';
MSG_8='Contribución de productos en la ganancia de acuerdo a volumen de ingresos y costos';
MSG_9='Transferencias entre bodegas realizadas para un período determinado';
MSG_10='Reporte de Artículos para el período en curso ordenados por bodega ';
MSG_11='Reporte de Artículos bajo la stock mínimo definido';
MSG_12='Reporte de Artículos sobre el stock máximo definido';
MSG_13='Ordenes de Compra a proveedores ';
MSG_14='Guías de Despacho de proveedores ';
MSG_15='Facturas de proveedores ';
MSG_16='Transacciones realizadas por Operadores para un determinado período';
MSG_17='Reporte de recetas y sus ingredientes';
MSG_18='Reporte de subrecetas y sus ingredientes';
MSG_19='Reporte de Bodegas y los artículos almacenados';
MSG_20='Reporte de Operadores y perfiles';
MSG_21='Reporte de Productos por Familia';
MSG_22='Proceso de Cierre de las transacciones del día y rebaje de inventario de los insumos incorporados en las recetas de los ';
MSG_23='Proceso de Cierre que permite, mediante una toma de inventario físico, la evaluación de costos y el uso ideal de los insumos';
MSG_24='Reporte de Documentos Anulados';
MSG_25='Reporte de Créditos de Clientes';
MSG_26='Reporte de Razones de Eliminación';
MSG_27='Permite realizar un Pre-Cierre, con las mismas caracteristicas del Cierre de Periodo';
MSG_28='Reporte detalle de cuentas';
MSG_29='Reporte cuadratura consolidada histórica';
MSG_30='Reporte de costos centro ingreso separado por Grupo Artículo';
MSG_31='Reporte de venta promedio, muestra las ventas dividas por transacciones';
MSG_32='Reporte de carga crédito';


function FnNextIdMov:Longint;
function StrCp(i,j:integer;str:string):Pchar;
procedure LlenarCombo(Combo:TComboBox;table,campo:string);
Procedure showProgressBar(Subject:string;Count:Integer);
Procedure ProgressBarStep;
Procedure HideProgressBar;
Procedure SetIngRecetas ;
Function  FnCostoPromArt(id_articulo:integer):real;
Procedure RptVentaOperador(FI,FF:TDateTime;
Id_Perfil,Id_Operador,vOrden,tipoReporte:integer;wheader:boolean;vid_turno:string);
Procedure RptVentaFamiliaResumen(FI,FF:TDatetime;vid_turno:string);
function FechaCh(Fecha:TDAtetime):string;
function FechaBD(Fecha:TDAtetime):string;
var
  DmGral: TDmGral;
  usuario,mesa: integer;
  MesaActiva,IdMesaActiva,Operador,id_Operador,Invitados:integer;
  Privilegio_Operador:array[1..MAX_PRIVILEGIOS] of boolean;
  NombreOperador:string;

implementation

uses ufrmmenu, UFrmCierrePeriodo, UFrmPbar, UFrmRptVtaOp;

{$R *.DFM}

procedure LlenarCombo(Combo:TComboBox;table,campo:string);
begin
 with ModuloBD.qSS do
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

Procedure SetIngRecetas ;
var s:string;
begin
  //Generación de tabla temporal de ingredientes
  with  ModuloBD.qSS1 do
  begin
    //Limpio tabla temporal de ingredientes
    sql.clear;
    sql.add('delete from Rec_Ing_Tmp');
    execsql;
    //--------------------------------------
    sql.clear;
    sql.add('Select * from receta_ingrediente ri, receta r where ri.Id_receta=r.id_receta order by ri.id_subreceta');
    open;
    while not eof do
    begin
      if (fieldbyname('id_subreceta').asInteger >0)  then
      begin
        ModuloBD.qSS2.sql.clear;
        ModuloBD.qSS2.sql.add('Select * from subreceta_ingrediente si, subreceta s where '
        +' si.id_subreceta=s.id_subreceta and'
        +' s.id_subreceta='+fieldbyname('id_subreceta').asString);
        ModuloBD.qSS2.open;
        while not ModuloBD.qSS2.eof do
        begin
          ModuloBD.qSS3.sql.clear;
          ModuloBD.qSS3.sql.add('insert into rec_ing_tmp (id_receta,id_articulo,cantidad,costo) values '
                   +'('+ Fieldbyname('id_receta').asString +','
                   + ''''+ ModuloBD.qSS2.Fieldbyname('id_articulo').asString +''','
                   + ''''+ Format('%6.3f',[Fieldbyname('cantidad').asFloat*ModuloBD.qSS2.Fieldbyname('cantidad').asFloat/
                   (ModuloBD.qSS2.Fieldbyname('Porciones').asFloat*Fieldbyname('Porciones').asFloat)]
                   ) +''','
                   + ''''+ ModuloBD.qSS2.Fieldbyname('Costo').asString +''')'
                   );
          ModuloBD.qSS3.execsql;
          ModuloBD.qSS2.next;
        end;
      end
      else
      begin

        s:='insert into rec_ing_tmp (id_receta,id_articulo,cantidad,costo) values '
                 +'('+ Fieldbyname('id_receta').asString +','
                 + ''''+Fieldbyname('id_articulo').asString +''','
                 + ''''+Format('%6.3f',[Fieldbyname('cantidad').asFloat/Fieldbyname('Porciones').asFloat]) +''','
                 + ''''+Fieldbyname('Costo').asString +''')';
        PQueryADO(ModuloBD.qSS3,s,'e','SetIngRecetas');

      end;
      next;
     end;
    end;
end;
function StrCp(i,j:integer;str:string):Pchar;
var aux:array[0..10]of char;
    k,l:integer;
begin
    l:=0;

    for k:=0 to Strlen(pchar(str)) do
    begin
      if ((k>=i) and (k<=j)) then
      begin
        aux[l]:=str[k];
        l:=l+1;
      end;
    end;
    aux[l]:=#0;
    StrCp:=aux;
end;
Procedure ShowProgressBar(Subject:string;Count:Integer);
begin
  with CierrePeriodo do begin
  //  StatusBar.caption:=Subject;
    PBarPrincipal.visible:=true;
    PbarPrincipal.min:=0;
    PbarPrincipal.max:=Count;
    PbarPrincipal.Step:=1;
    setFocus;
  end;
end;

Procedure ProgressBarStep;
begin
   CierrePeriodo.PbarPrincipal.StepIt;
end;

Procedure HideProgressBar;
begin
   CierrePeriodo.PBarPrincipal.visible:=false;
end;

Function FnCostoPromArt(id_articulo:integer):real;
var InvxCompra,REcetaxInv:real;
begin
   with ModuloBD.qSS do begin
    sql.clear;
    sql.add('select * from Articulo A,Conversion_unid C where '
       +'A.Id_articulo=C.id_articulo and id_articulo='
      + IntToStr(id_articulo));
    open;
    InvXCompra:=Fieldbyname('InvXcompra').asFloat;
    RecetaxInv:=Fieldbyname('RecetaxInv').asFloat;

    fnCostoPromArt:=(Fieldbyname('Precio').asFloat/(InvXCompra*RecetaxInv));
    close;

  end;

end;

{
  Modificando este procedimiento
  19/11/2019
  by A.N.
}
Procedure RptVentaOperador(FI,FF:TDateTime;
Id_Perfil,Id_Operador,vOrden,tipoReporte:integer;wheader:boolean;vid_turno:string);
var
  orden,check1,check2,check3,check3aux: string;
  comision:real;
  FIBD,FFBD,FICH,FFCH:String;
  s:string;
  IdTurno:string;
begin
  {
     Se debe modificar este procedimiento
     13/04/2020
     by A.N.
  }
  FormatSettings.ShortDateFormat:='MM/DD/YYYY';
  check1:='';
  check2:='';
  check3:='';
  check3aux:='';
  orden:='';
  FIBD:=FechaBD(FI);
  FFBD:=FechaBD(FF);
  FICh:=FechaCh(FI);
  FFCh:=FechaCh(FF);
  FormatSettings.ShortDateFormat:='DD/MM/YYYY';
  Application.CreateForm(TFrmRptVtaOperador,FrmRptVtaOperador);
  FrmRptVtaOperador.fecha.caption:='';
  if (not wHeader) then
     FrmRptVtaOperador.ADOtable1.close
  else
     FrmRptVtaOperador.ADOtable1.open;

  if vOrden=0 then
     orden:=' order by id_operador'
  else
     orden:=' order by nombre';

  if (Id_perfil<>-1) then
    check1:='id_perfil='+InttosTr(id_perfil);

  if (Id_Operador<>-1) then
    check2:='id_operador='+IntToStr(id_operador);

  if (FIBD<>'') then begin
    check3:='fecha>='''+FIBD+''' and fecha<='''+FFBD+''' ';
    check3aux:=check3;
    FrmRptVtaOperador.fecha.caption:='Desde:'+FICH+' - Hasta:'+FFCH;
    FrmRptVtaOperador.Query2.SQL.Clear;

    //REPORTE DE VENTA CON PROPINAS
    s:='select comision from conf_sistema';
    PQueryADO(ModuloBD.qSS,s,'o','');
    comision:=ModuloBD.qSS.FieldByName('comision').asFloat;

    //VENTAS POR GARZON
    s:='delete from RptPropOperador';
    PQueryADO(ModuloBD.qSS,s,'e','');

    if DATOS_HISTORICOS then begin
        s:='Select nombre_caja,creador,id_turno, sum(consumo)as Venta,sum(descuento) as Descuento,sum(invitados) as invitados, count(id_mesa) as cuentas '
              +'from MesaHist where '
              +check3
              +vid_turno
              +' group by nombre_caja,creador,id_turno having sum(consumo)>0 '
              +'order by id_turno,creador';
    end
    else begin
            s:='Select nombre_caja,creador, '''' as id_turno, sum(consumo)as Venta,sum(descuento) as Descuento,sum(invitados) as invitados, count(id_mesa) as cuentas '
                  +'from Mesa where cierre_fiscal=1 '
                  +'group by nombre_caja,creador having sum(consumo)>0 '
                  +'order by id_turno,creador';
    end;
    PQueryADO(ModuloBD.qSS,s,'o','');
    while Not(ModuloBD.qSS.Eof) and (ModuloBD.qSS.FieldByName('creador').asString<>'') do begin
         if ModuloBD.qSS.FieldByName('id_turno').AsString = '' then begin
            s:='select id_turno from turno where fecha='''+FIBD+''' and termino is not NULL';
            PQueryADO(ModuloBD.qSS_Propinas,s,'o','');
            IdTurno:=ModuloBD.qSS_Propinas.FieldByName('id_turno').AsString;
         end
         else
            IdTurno:=ModuloBD.qSS.FieldByName('id_turno').AsString;


         s:='Insert into RptPropOperador (id_operador,venta,descuento,invitados,cuentas,id_turno,nombre_caja)'
              +' values ('
              +ModuloBD.qSS.FieldByName('creador').asString+','
              +ModuloBD.qSS.FieldByName('venta').asString+','
              +ModuloBD.qSS.FieldByName('descuento').asString+','
              +ModuloBD.qSS.FieldByName('invitados').asString+','
              +ModuloBD.qSS.FieldByName('cuentas').asString+','
              +IdTurno+',' {ID_TURNO}
              +''''+ModuloBD.qSS.FieldByName('nombre_caja').asString+''')';
         PQueryADO(ModuloBD.qSS_Propinas,s,'e','');

         ModuloBD.qSS.Next;
    end;

    check3:='m.fecha>='''+FIBD+''' and m.fecha<='''+FFBD+''' ';
    if DATOS_HISTORICOS then begin
        s:='Select Creador, sum(propina*valor/100) as Propina '
               +'from Fpago_mesaHist fp, Tipo_pago tp, MesaHist m '
               +'where tp.factor=6 and m.id_mesa=fp.id_mesa and '
               +check3
               +' and fp.id_tipoPago=tp.id_tipoPago and m.fecha=fp.fecha '
               +vid_turno
               +' group  by creador';
    end
    else begin
            s:='Select Creador, sum(propina*valor/100) as Propina '
                   +'from fpago_mesa fp, tipo_pago tp, mesa m '
                   +'where tp.factor=6 and m.id_mesa=fp.id_mesa and fp.cierre_fiscal=1 '
                   +'and m.cierre_fiscal=1 and fp.id_tipoPago=tp.id_tipoPago '
                   +' group  by creador';
    end;
    PQueryADO(ModuloBD.qSS,s,'o','');
    while Not(ModuloBD.qSS.Eof) and (ModuloBD.qSS.FieldByName('creador').AsString<>'') do begin
         if ModuloBD.qSS.FieldByName('propina').AsString<>'' then begin
             s:='update RptPropOperador set propina='+ModuloBD.qSS.FieldByName('propina').asString
                   +' where id_operador='+ModuloBD.qSS.FieldByName('Creador').asString;
             PQueryADO(ModuloBD.qSS_Propinas,s,'e','');
         end;
         ModuloBD.qSS.Next;
    end;

    s:='select p.id_turno,o.id_operador,o.nombre,Venta,p.propina,p.descuento,p.invitados,'
        +'p.cuentas,o.comision, Venta*Comision/100 tComision, p.nombre_caja '
        +'from Operador o,rptPropOperador p where p.id_operador=o.id_operador '
        +'order by id_turno,id_operador,nombre,p.propina';
    FrmRptVtaOperador.Query1.Close;
    FrmRptVtaOperador.Query1.SQL.clear;
    FrmRptVtaOperador.Query1.SQL.Add(s);
    FrmRptVtaOperador.Query1.open;

    if DATOS_HISTORICOS then begin
        s:='select sum(consumo) as Total, sum(Invitados) as Inv, count(id_mesa)as Nctas '
              +'from MesaHist m,operador o '
              +'where o.id_operador=creador and '
              +check3;
    end
    else begin
            s:='select sum(consumo) as Total, sum(Invitados) as Inv, count(id_mesa)as Nctas '
                  +'from mesa m,operador o '
                  +'where o.id_operador=creador and m.cierre_fiscal=1';
    end;
    FrmRptVtaOperador.Query2.Close;
    FrmRptVtaOperador.Query2.sql.clear;
    FrmRptVtaOperador.Query2.SQL.Add(s);
    FrmRptVtaOperador.Query2.open;
  end;
  //ELECCION TIPO REPORTE: TORTA O TEXTO
  if TipoReporte=0 then begin
       frmrptvtaoperador.query1.open;
       frmrptvtaoperador.query2.open;
  end
  else begin

  end;
end;

Procedure RptVentaFamiliaResumen(FI,FF:TDatetime;vid_turno:string);
var Finicial,FFinal:String;
Begin
end;

function FechaCh(Fecha:TDAtetime):string;
begin
  FormatSettings.ShortdateFormat:='DD/MM/YYYY';
  FechaCh:=DateToStr(Fecha);
  FormatSettings.ShortdateFormat:='MM/DD/YYYY';
end;
function FechaBD(Fecha:TDAtetime):string;
begin
  FormatSettings.ShortdateFormat:=VSDFBD;
  FechaBD:=DateToStr(Fecha);
  FormatSettings.ShortdateFormat:=VSDFRPT;
end;
function FnNextIdMov:Longint;
begin
  with ModuloBD.qSS3 do begin
    sql.Clear;
    sql.Add('Select Max(id_mov) as id_mov from MovArt');
    open;
    if (fieldbyname('id_mov').asInteger)>0 then
       FnNextidMov:=fieldbyname('id_mov').asInteger+1
    else
       FnNextidMov:=1;
  end;
end;


end.
