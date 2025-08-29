unit UFrmRptCDiariaHist;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Db, DecGral, ExtCtrls, Shared, DBCtrls,
  gtCstDocEng, strutils, QRPDFFilt, Data.Win.ADODB, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxActivityIndicator,
  gtRTFEng, gtCstPlnEng, gtCstPDFEng, gtExPDFEng, gtPDFEng, gtCstSpdEng, gtCstXLSEng,
  gtExXLSEng, gtXLSEng, gtClasses3, gtXportIntf, gtQRXportIntf;

type
  OtrosMontos = Record
    id_centroingreso: integer;
    nombre: string;
    monto_egreso: real;
    monto_exento: real;
    monto_propina: real;
    monto_propina_efectivo: real;
    nombre_caja: string;
  End;

  TFrmRptCDiariaHist = class(TForm)
    Aceptar: TButton;
    Cancelar: TButton;
    ProgressBar1: TProgressBar;
    Button2: TButton;
    Panel1: TPanel;
    Fecha: TDateTimePicker;
    Label1: TLabel;
    cbturno: TComboBox;
    Label2: TLabel;
    Label3: TLabel;
    cb_caja: TComboBox;
    Chk_Xls: TCheckBox;
    chk_pdf: TCheckBox;
    qSS_Caja: TADOQuery;
    Button1: TButton;
    qSS_turno: TADOQuery;
    qDiaFiscal: TADOQuery;
    ActivityIndicator: TdxActivityIndicator;
    procedure FormActivate(Sender: TObject);
    procedure CancelarClick(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    Procedure ActualizaCierreSimple;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
     gnrofolio:integer;
    { Public declarations }
  end;

Function PreparaConsultaCierreHist(Fecha: TDateTime; id_turno: integer;
  nombre_caja: string; exporta: boolean; NFolio: integer): boolean;

var
  FrmRptCDiariaHist: TFrmRptCDiariaHist;
  mesg: string;
  vid_turno, IdMesas: string;
  ArregloOtrosMontos: array [0 .. 30] of OtrosMontos;

implementation

uses UFrmFPago, UFrmRptVtaOpResumen, UFrmRptResCD, UFrmFiltroVtaGrupo, UfrmfiltroContrib,
  UFrmRptMesa, UFrmrptCon, UFrmRptTrans, UFrmRptTomaInv, UFrmRptSmin,
  UFrmRptSmax, UFrmRptOrden, Ufrmmenu, DmBD, UFrmRptTranOper,
  UFrmRptVtaOp, UFrmRptDocAnul, uFrmRptOtrosIngresos, UFrmAyuda,
  UFrmRptMesaAlCierre, UFrmMostrarCierresDispo, FuncionesGenericasMethodo;

{$R *.DFM}

procedure TFrmRptCDiariaHist.FormActivate(Sender: TObject);
begin

  ProgressBar1.Position := 0;
end;

procedure TFrmRptCDiariaHist.CancelarClick(Sender: TObject);
begin
  close;
end;

Procedure TFrmRptCDiariaHist.ActualizaCierreSimple;
Var
  s: String;
begin

  // Parametro Cierre Simple de Cierre Diario/Turno
  s := 'SELECT valor FROM parametro WHERE codigo=58';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  If not ModuloBD.qSS.Eof then
    If ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      CIERRE_SIMPLE := True
    else
      CIERRE_SIMPLE := False;

end;

procedure TFrmRptCDiariaHist.AceptarClick(Sender: TObject);
var
  squery, monto, s, NN_CAJA, MonedaExtranjera, FiltroTurnoPropEfectivo, NombreCajaFolio : string;

  id_turno: integer;

  exporta: boolean;

  TotalPropinaEfectivo: real;
  NumFolio: integer;

begin

   ActivityIndicator.Visible := True;
   ActivityIndicator.Active  := True;

   ProgressBar1.Position := 0;
   ProgressBar1.Min      := 0;
   mesg                  := '';

   FormatSettings.ShortDateFormat := 'DD/MM/YYYY';
   TIPO_CIERRE_GLOBAL := 2;

   if   Chk_Xls.Checked
   then exporta := True
   else exporta := False;

   if   chk_pdf.Checked
   then GENERA_CUADRATURA_PDF := True
   else GENERA_CUADRATURA_PDF := False;

   if   cb_caja.Text = 'TODAS'
   then NN_CAJA := ''
   else NN_CAJA := cb_caja.Text;

   if not IsForm('tFrmRptFPago')
   then Application.CreateForm(tFrmRptFPago, FrmRptFPago);

   FrmRptFPago.Fecha.caption := 'Dia Reporte:' + DateToSTr(Fecha.date);

   FormatSettings.ShortDateFormat := VSDFBD;

   // Inicio caja
   FrmRptFPago.qInicioCaja.sql.Clear;
   FrmRptFPago.qInicioCaja.sql.add('select ci.id_centroIngreso,ci.nombre, tipo_pago, t.id_tipopago, sum(monto) as Monto, ci.caja_asociada from fpago_mesahist f,  tipo_pago t, Centro_Ingreso ci'
                                 + ' where f.id_tipoPago=t.id_tipoPago and ci.Id_centroIngreso=f.Id_centroIngreso and '
                                 + ' f.id_tipoPago=t.id_tipoPago and f.id_mesa=-2 and (t.factor=1 or '
                                 + ' t.factor=2 or t.factor=3 or t.factor=7 or t.factor=8 or t.factor=9 or t.factor=10) and fecha=''' + fechaBD(Fecha.date)
                                 + ''' group by tipo_pago,ci.id_centroIngreso,ci.nombre, t.id_tipopago, ci.caja_asociada '
                                 + ' order by ci.id_centroIngreso,tipo_pago');
   FrmRptFPago.qInicioCaja.open;

   squery := 'DELETE FROM rptcuadratura';
   PQueryADO(ModuloBD.qSS, squery, 'e', 'CD: Creando Reporte CD historica ');

   s := 'select ci.id_centroIngreso,ci.nombre, tipo_pago, t.id_tipopago, sum(monto) as Monto,  sum(monto_moneda_extranjera) as total_entranjero '
      + ' from fpago_mesahist f, tipo_pago t, Centro_Ingreso ci '
      + ' where f.id_tipoPago=t.id_tipoPago and ci.Id_centroIngreso=f.Id_centroIngreso and '
      + ' f.id_tipoPago=t.id_tipoPago and f.id_mesa<>-2 and (t.factor=1 or '
      + ' t.factor=2 or t.factor=3 or t.factor=7 or t.factor=8 or t.factor=9 or t.factor=10) '
      + ' and fecha=''' + fechaBD(Fecha.date) + ''' '
      + ' group by tipo_pago,ci.id_centroIngreso,ci.nombre, t.id_tipopago '
      + ' order by ci.id_centroIngreso,tipo_pago';

   ModuloBD.Q2.close;
   ModuloBD.Q2.sql.Clear;
   ModuloBD.Q2.sql.add(s);
   ModuloBD.Q2.open;

   while not ModuloBD.Q2.Eof do begin

      if   Trim(ModuloBD.Q2.FieldByName('total_entranjero').asstring) = ''
      then MonedaExtranjera := '0'
      else MonedaExtranjera := ModuloBD.Q2.FieldByName('total_entranjero').asstring;

      squery := 'INSERT INTO rptcuadratura (id_centroIngreso,nombre,tipo_pago,id_tipopago,monto,propina,cigarros,diferencia,total_moneda_extranjera) VALUES '
              + '(''' + ModuloBD.Q2.FieldByName('id_centroIngreso').asstring + ''','
              + '''' + ModuloBD.Q2.FieldByName('nombre').asstring + ''','
              + '''' + ModuloBD.Q2.FieldByName('tipo_pago').asstring + ''','
              + '''' + ModuloBD.Q2.FieldByName('id_tipopago').asstring + ''','
              + '''' + ModuloBD.Q2.FieldByName('monto').asstring + ''','
              + '''0'','
              + '''0'','
              + '''0'','
              + '''' + MonedaExtranjera + ''')';
      PQueryADO(ModuloBD.qSS, squery, 'e', 'CD: Creando Reporte CD historica ');

      ModuloBD.Q2.next;

   end;

   if   cbturno.Text = 'Todos'
   then FiltroTurnoPropEfectivo := ''
   else FiltroTurnoPropEfectivo := ' and id_turno=' + cbturno.Text;

   if USA_SUMA_PROPINA_EFECTIVO then begin

      TotalPropinaEfectivo := 0;

      if MULTIPLES_CAJAS then
        s := 'select sum(monto_propina) as total_propinas from control_propinas_hist where fecha=''' + fechaBD(Fecha.date) + ''''
           + FiltroTurnoPropEfectivo + ' and upper(caja)=''' + NN_CAJA + ''''
      else
        s := 'select sum(monto_propina) as total_propinas from control_propinas_hist where fecha=''' + fechaBD(Fecha.date) + ''''
           + FiltroTurnoPropEfectivo;

      PQueryADO(ModuloBD.qSS2, s, 'o', '');

      TotalPropinaEfectivo := ModuloBD.qSS2.FieldByName('total_propinas').AsFloat;

      s := 'update rptcuadratura set monto=monto+' + FloatToStr(TotalPropinaEfectivo) + ' where id_tipopago=1000';
      PQueryADO(ModuloBD.qSS2, s, 'e', '');

   end;

   squery := 'select tipo_pago,id_centroingreso from rptcuadratura';
   PQueryADO(ModuloBD.qSS2, squery, 'o', 'CD: Creando Reporte CD historica ');

   while not ModuloBD.qSS2.Eof do begin

      squery := 'select sum(monto) as suma from fpago_mesahist where fecha = ''' + fechaBD(Fecha.date) + ''' and '
              + 'tipo_pago=''Propina ' + ModuloBD.qSS2.FieldByName('tipo_pago').asstring + ''' and '
              + 'id_centroingreso=' + ModuloBD.qSS2.FieldByName('id_centroingreso').asstring;

      PQueryADO(ModuloBD.qSS, squery, 'o', 'CD: Creando Reporte CD historica ');

      If   Trim(ModuloBD.qSS.FieldByName('suma').asstring) <> ''
      then monto := ModuloBD.qSS.FieldByName('suma').asstring
      else monto := '0';

      squery := ' UPDATE rptcuadratura SET propina=''' + monto + ''' WHERE tipo_pago=''' + ModuloBD.qSS2.FieldByName('tipo_pago').asstring
              + ''' and id_centroingreso=''' + ModuloBD.qSS2.FieldByName('id_centroingreso').asstring + '''';

      PQueryADO(ModuloBD.qSS, squery, 'e', 'CD: Creando Reporte CD historica ');

      ModuloBD.qSS2.next;

   end;

   squery := 'update rptcuadratura set abrev_moneda_extranjera = ''' + ABREV_MONEDA_EXTRANJERA + ' (CLP ' + FloatToStr(VALOR_TIPO_CAMBIO) + ')'''
           + ' where total_moneda_extranjera > 0';
   PQueryADO(ModuloBD.qSS, squery, 'e', 'CD: Creando Reporte CD historica ');

   squery := 'update rptcuadratura set total_moneda_extranjera = NULL where total_moneda_extranjera = 0';
   PQueryADO(ModuloBD.qSS, squery, 'e', 'CD: Creando Reporte CD historica ');

   squery := 'select tipo_pago,id_centroingreso from rptcuadratura';
   PQueryADO(ModuloBD.qSS2, squery, 'o', 'CD: Creando Reporte CD historica ');

   While not ModuloBD.qSS2.Eof do begin

     squery := 'select sum(monto) as suma from fpago_mesahist where fecha = ''' + fechaBD(Fecha.date) + ''' and id_tipopago=4004 and id_centroingreso='
             + ModuloBD.qSS2.FieldByName('id_centroingreso').asstring;
     PQueryADO(ModuloBD.qSS, squery, 'o', 'CD: Creando Reporte CD historica ');

     if   Trim(ModuloBD.qSS.FieldByName('suma').asstring) <> ''
     then monto := ModuloBD.qSS.FieldByName('suma').asstring
     else monto := '0';

     squery := 'UPDATE rptcuadratura SET cigarros=''' + monto + ''' WHERE id_tipopago=4004 and id_centroingreso='''
             + ModuloBD.qSS2.FieldByName('id_centroingreso').asstring + '''';
     PQueryADO(ModuloBD.qSS, squery, 'e', 'CD: Creando Reporte CD historica ');

     ModuloBD.qSS2.next;

   end;

   squery := 'UPDATE rptcuadratura SET diferencia=monto-(propina+cigarros)';
   PQueryADO(ModuloBD.qSS, squery, 'e', 'CD: Creando Reporte CD historica ');

   if   cbturno.Text = 'Todos'
   then id_turno := 0
   else id_turno := StrToint(cbturno.Text);

   if cbturno.Text = 'Todos' then begin

     FrmRptFPago.lblhoracierre.caption := ' Todos';

   end
   else begin

     FormatSettings.ShortDateFormat := 'YYYY-MM-DD';

     s := 'select fecha,convert(varchar,termino,8) as [termino],id_turno from turno where fecha=''' + DateToSTr(Fecha.date) + ''' and id_turno='''
        + inttostr(id_turno) + '''';

     ModuloBD.Q1.close;
     ModuloBD.Q1.sql.Clear;
     ModuloBD.Q1.sql.add(s);
     ModuloBD.Q1.open;
     FrmRptFPago.lblhoracierre.caption := ' ' + ModuloBD.Q1.FieldByName('termino').asstring + '';

   end;

   FrmRptFPago.lblturno.caption := 'TURNO: ' + cbturno.Text;
   CIERRE_SIMPLE := False;
   GENERA_ARCHIVO_CUADRATURA := False;
   DATOS_HISTORICOS := True;
   SUBE_RECAUDACION_ARQUEO := False;

   if UpperCase(cbturno.Text) = 'TODOS' then begin

     if   NN_CAJA = ''
     then s := 'select top 1 numero_folio from log_cierre where fecha=''' + fechaBD(Fecha.date) + ''' and upper(tipo_cierre)=''DIARIO'' order by numero_folio desc'
     else begin

        NombreCajaFolio := 'BOLETA-' + NN_CAJA;

        s := 'select top 1 numero_folio from log_cierre where fecha=''' + fechaBD(Fecha.date) + ''' and upper(tipo_cierre)=''DIARIO'' '
           + 'and upper(caja)=''' + UpperCase(NombreCajaFolio) + ''' order by numero_folio desc';

     end;

     PQueryADO(ModuloBD.qSS, s, 'o', '');

     NUMERO_FOLIO_DIARIO_TURNO := ModuloBD.qSS.FieldByName('numero_folio').asinteger;

   end
   else begin

     if   NN_CAJA = ''
     then s := 'select numero_folio from log_cierre where fecha=''' + fechaBD(Fecha.date) + ''' and id_turno=' + cbturno.Text
     else begin

        NombreCajaFolio := 'BOLETA-' + NN_CAJA;
        s := 'select numero_folio from log_cierre where fecha=''' + fechaBD(Fecha.date) + ''' and id_turno=' + cbturno.Text
           + ' and upper(caja)=''' + UpperCase(NombreCajaFolio) + ''' ';

     end;

     PQueryADO(ModuloBD.qSS, s, 'o', '');
     NUMERO_FOLIO_DIARIO_TURNO := ModuloBD.qSS.FieldByName('numero_folio').asinteger;

   end;

   if   gnrofolio<>0
   then NUMERO_FOLIO_DIARIO_TURNO:=gnrofolio;

   if not PreparaConsultaCierreHist(Fecha.date, id_turno, NN_CAJA, exporta, NUMERO_FOLIO_DIARIO_TURNO) then begin

      showmessage('No se puede encontrar información para el día seleccionado');
      ActualizaCierreSimple;
      exit;

   end;

   ActualizaCierreSimple;

   ActivityIndicator.Active   := False;
   ActivityIndicator.Visible  := False;

end;

procedure TFrmRptCDiariaHist.Button1Click(Sender: TObject);
var
  lacaja: string;
begin

   try

      if not IsForm('TFrmMostrarCierresDispo')
      then Application.CreateForm(TFrmMostrarCierresDispo, FrmMostrarCierresDispo);

      FrmMostrarCierresDispo.ShowModal;

   finally

      FrmMostrarCierresDispo.Free;

   end;

end;

procedure TFrmRptCDiariaHist.Button2Click(Sender: TObject);
begin
   try
      if not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;
   finally
      FrmAyuda.Free;
   end;
end;

function PreparaConsultaCierreHist(Fecha: TDateTime; id_turno: integer; nombre_caja: string; exporta: boolean; NFolio: integer): boolean;
var

   Ingresos, Egresos, Descuentos, Venta, propina, total_exento, total_otros_ingresos, t_facturas, t_boletas, t_guias,
   t_facturas_anul, t_boletas_anul, t_guias_anul, TotalFactor7, ValorIngresoVentaDP, NetoDP, IVADP, FactorIVA, TotalPropinaEfectivo,
   TotalPropinasCR, TotalIngresoVta, TotalPorcentaje, VentaXFacturar, VentasConDocto, PropinasNOEFECTIVO, TotalCaja, MontoDoctoAnul,
   NetoDoctoAnul, IVADoctoAnul, DiferenciaRecaudacionArqueo : real;


   squery, monto, sql, filtro_turno, fpago_efectivo, s, Filtro_TurnoOp, msn, filtro_caja, filtro_multi_cajas,
   NombreExportacion, FiltroTransaccionesOp, MonedaExtranjera, mIdTurno, pIdTurno, FiltroNomOpTurno, FiltroNomCajaNomOp,
   Operadores, FiltroCajaActual, filtro_caja1, filtro_caja2, NumeroNC, HoraDocto, TipoDoctoAnul, NombreCajaDoctoAnul, MontoSistema,
   MontoCaja, Diferencia, NombreCajaCI, FiltroWhere : string;

   ErrorSaure: boolean;

   UltimoID, UltimoPropinaEfectivo, i, IdCentroIngreso, IDX_OTROS_MONTOS, CantCentroIngreso, Invitados : integer;

begin

   SetFormats; // Sin setformats se cae en paradox
   Descuentos := 0;
   Ingresos   := 0;
   Egresos    := 0;
   Venta      := 0;
   Invitados  := 0;
   propina    := 0;

   for i := 0 to 30 do begin

      ArregloOtrosMontos[i].id_centroingreso       := 0;
      ArregloOtrosMontos[i].nombre                 := '';
      ArregloOtrosMontos[i].monto_egreso           := 0;
      ArregloOtrosMontos[i].monto_exento           := 0;
      ArregloOtrosMontos[i].monto_propina          := 0;
      ArregloOtrosMontos[i].monto_propina_efectivo := 0;
      ArregloOtrosMontos[i].nombre_caja            := '';

   end;

   s := 'select id_centroingreso,nombre,caja_asociada from centro_ingreso';
   PQueryADO(ModuloBD.qSS3, s, 'o', '');

   i := 0;
   CantCentroIngreso := 0;

   while not(ModuloBD.qSS3.Eof) do begin

      ArregloOtrosMontos[i].id_centroingreso := ModuloBD.qSS3.FieldByName('id_centroingreso').asinteger;
      ArregloOtrosMontos[i].nombre           := ModuloBD.qSS3.FieldByName('nombre').asstring;
      ArregloOtrosMontos[i].nombre_caja      := ModuloBD.qSS3.FieldByName('caja_asociada').asstring;

      i := i + 1;

      CantCentroIngreso := CantCentroIngreso + 1;

      ModuloBD.qSS3.next;

   end;

   if   id_turno <> 0
   then vid_turno := ' and M.id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   filtro_caja      := '';
   FiltroCajaActual := '';

   if nombre_caja <> '' then begin

      filtro_caja      := ' and M.nombre_caja = ''' + nombre_caja + ''' ';
      FiltroCajaActual := ' and nombre_caja=''' + nombre_caja + ''' ';

   end;

   if   DATOS_HISTORICOS
   then s := 'select Sum(consumo)as Venta from mesahist M where M.fecha=''' + fechaBD(Fecha) + '''' + vid_turno + filtro_caja
   else begin

      if   nombre_caja <> ''
      then s := 'select sum(consumo) as venta from mesa where cierre_fiscal=1 ' + FiltroCajaActual
      else s := 'select sum(consumo) as venta from mesa where cierre_fiscal=1';

   end;

   PQueryADO(ModuloBD.qSS_Venta, s, 'o', '');

   Venta := ModuloBD.qSS_Venta.FieldByName('venta').AsFloat;

   s := 'select id_tipopago from tipo_pago where factor=11 ';
   PQueryADO(ModuloBD.qSS_Venta, s, 'o', '');

   total_otros_ingresos := 0;

   while not(ModuloBD.qSS_Venta.Eof) do begin

      if DATOS_HISTORICOS then begin

        s := 'select sum(monto) as suma from fpago_mesahist FP, mesahist M where FP.id_tipopago='
           + ModuloBD.qSS_Venta.FieldByName('id_tipopago').asstring + ' and FP.fecha=''' + fechaBD(Fecha) + ''' '
           + ' and FP.id_mesa = M.id_mesa ' + filtro_caja + vid_turno;

      end
      else begin

        s := 'select sum(monto) as suma from fpago_mesa where id_tipopago=' + ModuloBD.qSS_Venta.FieldByName('id_tipopago').asstring
           + ' and cierre_fiscal=1 ' + FiltroCajaActual;

      end;

      PQueryADO(ModuloBD.qSS3, s, 'o', '');

      total_otros_ingresos := total_otros_ingresos + ModuloBD.qSS3.FieldByName('suma').AsFloat;

      ModuloBD.qSS_Venta.next;

   end;

   if Venta = 0 then begin

      s:='select count(id_mesa) as cuantos from mesahist where fecha='''+fechaBD(Fecha)+''' ';
      PQueryADO(ModuloBD.qSS3, s, 'o', '');

      if ModuloBD.qSS3.FieldByName('cuantos').AsInteger = 0 then begin

         PreparaConsultaCierreHist:=false;
         exit;

      end;

   end;

   FiltroNomOpTurno := '';

   if   id_turno <> 0
   then FiltroNomOpTurno := 't.id_turno=' + inttostr(id_turno) + ' and ';

   FiltroNomCajaNomOp := '';

   if   nombre_caja <> ''
   then FiltroNomCajaNomOp := 'upper(t.caja)=''BOLETA-' + Trim(UpperCase(nombre_caja)) + ''' and ';

   s := 'select distinct(lg.id_operador), o.nombre from log_cierre lg, turno t, operador o '
      + 'where ' + FiltroNomOpTurno + FiltroNomCajaNomOp
      + ' t.fecha=''' + fechaBD(Fecha) + ''' and upper(lg.caja)=upper(t.caja) and lg.fecha=t.fecha '
      + 'and lg.id_operador=o.id_operador';

   PQueryADO(ModuloBD.qSS3, s, 'o', '');

   Operadores := '';

   while not(ModuloBD.qSS3.Eof) do begin

      Operadores := Operadores + ModuloBD.qSS3.FieldByName('nombre').asstring + ' - ';

      ModuloBD.qSS3.next;

   end;

   FrmRptFPago.lbloperador.caption := 'Operador: ' + Operadores;

   FrmRptFPago.ADOTable1.open;

   if   id_turno <> 0
   then vid_turno := ' and f.id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   FrmRptFPago.Fecha.caption := 'Dia Reporte:' + DateToSTr(Fecha);

   FormatSettings.ShortDateFormat := VSDFBD;

   // Inicio caja
   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and ci.caja_asociada = ''' + nombre_caja + ''' ';

   if DATOS_HISTORICOS then begin

      s := 'select ci.id_centroIngreso,ci.nombre, tipo_pago, t.id_tipopago, sum(monto) as Monto, ci.caja_asociada '
         + 'from fpago_mesahist f, tipo_pago t, Centro_Ingreso ci '
         + 'where f.id_tipoPago=t.id_tipoPago and ci.Id_centroIngreso=f.Id_centroIngreso and '
         + 'f.id_tipoPago=t.id_tipoPago and f.id_mesa=-2 ' + vid_turno
         + ' and (t.factor=1 or t.factor=2 or t.factor=3 or t.factor=7 or t.factor=8 or t.factor=9 or t.factor=10) '
         + 'and fecha=''' + fechaBD(Fecha) + ''' ' + filtro_caja
         + ' group by tipo_pago,ci.id_centroIngreso,ci.nombre, t.id_tipopago, ci.caja_asociada '
         + 'order by ci.id_centroIngreso,tipo_pago';

   end
   else begin

      s := 'select ci.id_centroIngreso,ci.nombre, tipo_pago, t.id_tipopago, sum(monto) as Monto, ci.caja_asociada '
         + 'from fpago_mesa f, tipo_pago t, Centro_Ingreso ci '
         + 'where f.id_tipoPago=t.id_tipoPago and ci.Id_centroIngreso=f.Id_centroIngreso '
         + 'and f.cierre_fiscal=1 and f.id_tipoPago=t.id_tipoPago and f.id_mesa=-2 '
         + 'and (t.factor=1 or t.factor=2 or t.factor=3 or t.factor=7 or t.factor=8 or t.factor=9 or t.factor=10) '
         + filtro_caja
         + ' group by tipo_pago,ci.id_centroIngreso,ci.nombre, t.id_tipopago, ci.caja_asociada '
         + 'order by ci.id_centroIngreso,tipo_pago';

   end;

   FrmRptFPago.qInicioCaja.sql.Clear;
   FrmRptFPago.qInicioCaja.sql.add(s);
   FrmRptFPago.qInicioCaja.open;

   if NFolio = 0 then begin

      FrmRptFPago.Qlbl_NumFolio.Font.Color := clWhite;
      FrmRptFPago.QRLabel1.Font.Color      := clWhite;

   end
   else begin

      FrmRptFPago.Qlbl_NumFolio.Font.Color := clBlack;
      FrmRptFPago.QRLabel1.Font.Color      := clBlack;
      FrmRptFPago.Qlbl_NumFolio.caption    := inttostr(NFolio);

   end;

   s := 'delete from rptpropinas';
   PQueryADO(ModuloBD.qSS4, s, 'e', '');

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and caja = ''' + nombre_caja + ''' ';

   if   id_turno <> 0
   then vid_turno := ' and id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   s := 'select sum(monto_propina) as total, caja from control_propinas_hist where fecha=''' + fechaBD(Fecha) + ''' ' + filtro_caja + vid_turno + ' group by caja';
   PQueryADO(ModuloBD.qSS_Propinas, s, 'o', '');

   MUESTRA_RPT_PROPINA_EFECTIVO := False;

   if   ModuloBD.qSS_Propinas.FieldByName('total').asstring <> ''
   then MUESTRA_RPT_PROPINA_EFECTIVO := True;

   squery := 'DELETE FROM rptcuadratura';
   PQueryADO(ModuloBD.qSS, squery, 'e', 'CD: Creando Reporte CD historica ');

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and ci.caja_asociada = ''' + nombre_caja + ''' ';

   if USA_CIERRE_CI then begin

      if DATOS_HISTORICOS then begin

         s := 'select ci.id_centroIngreso,ci.nombre, tipo_pago, t.id_tipopago, sum(monto) as Monto, sum(monto_moneda_extranjera) as total_entranjero '
            + 'from fpago_mesahist f, tipo_pago t, Centro_Ingreso ci '
            + 'where f.id_tipoPago=t.id_tipoPago and ci.Id_centroIngreso=f.cingreso_pos and '
            + 'f.id_tipoPago=t.id_tipoPago and f.id_mesa<>-2 ' + vid_turno
            + ' and (t.factor=1 or t.factor=2 or t.factor=3 or t.factor=7 or t.factor=8 or t.factor=9 or t.factor=10) '
            + 'and fecha=''' + fechaBD(Fecha) + ''' ' + filtro_caja
            + ' group by tipo_pago,ci.id_centroIngreso,ci.nombre, t.id_tipopago '
            + 'order by ci.id_centroIngreso,tipo_pago';

      end
      else begin

         s := 'select ci.id_centroIngreso,ci.nombre, tipo_pago, t.id_tipopago, sum(monto) as Monto, sum(monto_moneda_extranjera) as total_entranjero '
            + 'from fpago_mesa f, tipo_pago t, Centro_Ingreso ci '
            + 'where f.id_tipoPago=t.id_tipoPago and ci.Id_centroIngreso=f.cingreso_pos and f.cierre_fiscal=1 and '
            + 'f.id_tipoPago=t.id_tipoPago and f.id_mesa<>-2 and (t.factor=1 or '
            + 't.factor=2 or t.factor=3 or t.factor=7 or t.factor=8 or t.factor=9 or t.factor=10) '
            + filtro_caja
            + ' group by tipo_pago,ci.id_centroIngreso,ci.nombre, t.id_tipopago '
            + 'order by ci.id_centroIngreso,tipo_pago';

      end;

   end
   else begin

      if DATOS_HISTORICOS then begin

         s := 'select ci.id_centroIngreso,ci.nombre, tipo_pago, t.id_tipopago, sum(monto) as Monto, sum(monto_moneda_extranjera) as total_entranjero '
            + 'from fpago_mesahist f, tipo_pago t, Centro_Ingreso ci '
            + 'where f.id_tipoPago=t.id_tipoPago and ci.Id_centroIngreso=f.Id_centroIngreso and '
            + 'f.id_tipoPago=t.id_tipoPago and f.id_mesa<>-2 ' + vid_turno
            + ' and (t.factor=1 or t.factor=2 or t.factor=3 or t.factor=7 or t.factor=8 or t.factor=9 or t.factor=10) and '
            + 'fecha=''' + fechaBD(Fecha) + ''' ' + filtro_caja
            + ' group by tipo_pago,ci.id_centroIngreso,ci.nombre, t.id_tipopago '
            + 'order by ci.id_centroIngreso,tipo_pago';

      end
      else begin

         s := 'select ci.id_centroIngreso,ci.nombre, tipo_pago, t.id_tipopago, sum(monto) as Monto, sum(monto_moneda_extranjera) as total_entranjero '
            + 'from fpago_mesa f, tipo_pago t, Centro_Ingreso ci '
            + 'where f.id_tipoPago=t.id_tipoPago and ci.Id_centroIngreso=f.Id_centroIngreso and '
            + 'f.id_tipoPago=t.id_tipoPago and f.id_mesa<>-2 and (t.factor=1 or '
            + 't.factor=2 or t.factor=3 or t.factor=7 or t.factor=8 or t.factor=9 or t.factor=10) '
            + filtro_caja
            + ' group by tipo_pago,ci.id_centroIngreso,ci.nombre, t.id_tipopago '
            + 'order by ci.id_centroIngreso,tipo_pago';

      end;

   end;

   PQueryADO(ModuloBD.Q2, s, 'o', '');

   while not ModuloBD.Q2.Eof do begin

      if   Trim(ModuloBD.Q2.FieldByName('total_entranjero').asstring) = ''
      then MonedaExtranjera := '0'
      else MonedaExtranjera := ModuloBD.Q2.FieldByName('total_entranjero').asstring;

      squery := 'INSERT INTO rptcuadratura (id_centroIngreso, nombre, tipo_pago, id_tipopago, monto, propina, cigarros, diferencia, total_moneda_extranjera) VALUES '
              + '(''' + ModuloBD.Q2.FieldByName('id_centroIngreso').asstring + ''','
              + '''' + ModuloBD.Q2.FieldByName('nombre').asstring + ''','
              + '''' + ModuloBD.Q2.FieldByName('tipo_pago').asstring + ''','
              + '''' + ModuloBD.Q2.FieldByName('id_tipopago').asstring + ''','
              + '''' + ModuloBD.Q2.FieldByName('monto').asstring + ''','
              + '''0'','
              + '''0'','
              + '''0'','
              + '''' + MonedaExtranjera + ''')';
      PQueryADO(ModuloBD.qSS, squery, 'e', 'CD: Creando Reporte CD historica ');

      ModuloBD.Q2.next;

   end;

   if USA_SUMA_PROPINA_EFECTIVO then begin

      TotalPropinaEfectivo := 0;

      if MULTIPLES_CAJAS then begin

         filtro_caja1 := '';

         if   nombre_caja <> ''
         then filtro_caja1 := ' and upper(caja)=''' + nombre_caja + ''' ';

         s := 'select sum(monto_propina) as total_propinas, caja from control_propinas_hist '
            + 'where fecha=''' + fechaBD(Fecha) + ''' ' + vid_turno + filtro_caja1
            + ' group by caja'

      end
      else s := 'select sum(monto_propina) as total_propinas, caja from control_propinas_hist '
              + 'where fecha=''' + fechaBD(Fecha) + ''' ' + vid_turno
              + ' group by caja';

      PQueryADO(ModuloBD.qSS2, s, 'o', '');

      while not(ModuloBD.qSS2.Eof) do begin

         TotalPropinaEfectivo := ModuloBD.qSS2.FieldByName('total_propinas').AsFloat;

         s := 'select id_centroingreso from centro_ingreso where upper(caja_asociada)=''' + UpperCase(ModuloBD.qSS2.FieldByName('caja').asstring) + '''';
         PQueryADO(ModuloBD.qSS3, s, 'o', '');

         IdCentroIngreso := ModuloBD.qSS3.FieldByName('id_centroingreso').asinteger;

         s := 'update rptcuadratura set monto=monto+' + FloatToStr(TotalPropinaEfectivo)
            + ' where id_tipopago=1000 and id_centroingreso=' + inttostr(IdCentroIngreso);
         PQueryADO(ModuloBD.qSS3, s, 'e', '');

         ModuloBD.qSS2.next;

      end;

   end;

   squery := 'select tipo_pago,id_centroingreso from rptcuadratura';
   PQueryADO(ModuloBD.qSS2, squery, 'o', 'CD: Creando Reporte CD historica ');

   While not(ModuloBD.qSS2.Eof) do begin

      if DATOS_HISTORICOS then begin

         s := 'select sum(monto) as suma from fpago_mesahist where fecha = ''' + fechaBD(Fecha) + ''' '
            + 'and tipo_pago=''Propina ' + ModuloBD.qSS2.FieldByName('tipo_pago').asstring + ''' '
            + 'and id_centroingreso=' + ModuloBD.qSS2.FieldByName('id_centroingreso').asstring;

      end
      else begin

         s := 'select sum(monto) as suma from fpago_mesa where cierre_fiscal=1 and tipo_pago=''Propina '
            + ModuloBD.qSS2.FieldByName('tipo_pago').asstring + ''' '
            + 'and id_centroingreso=' + ModuloBD.qSS2.FieldByName('id_centroingreso').asstring;

      end;

      PQueryADO(ModuloBD.qSS, s, 'o', 'CD: Creando Reporte CD historica');

      If   Trim(ModuloBD.qSS.FieldByName('suma').asstring) <> ''
      then monto := ModuloBD.qSS.FieldByName('suma').asstring
      else monto := '0';

      squery := 'UPDATE rptcuadratura SET propina=''' + monto + ''' WHERE tipo_pago='''
              + ModuloBD.qSS2.FieldByName('tipo_pago').asstring + ''' and id_centroingreso='''
              + ModuloBD.qSS2.FieldByName('id_centroingreso').asstring + '''';
      PQueryADO(ModuloBD.qSS, squery, 'e', 'CD: Creando Reporte CD historica ');

      ModuloBD.qSS2.next;

   end;

   squery := 'update rptcuadratura set abrev_moneda_extranjera = ''' + ABREV_MONEDA_EXTRANJERA
           + ' (CLP ' + FloatToStr(VALOR_TIPO_CAMBIO) + ')'' where total_moneda_extranjera > 0';
   PQueryADO(ModuloBD.qSS, squery, 'e', 'CD: Creando Reporte CD historica ');

   squery := 'update rptcuadratura set total_moneda_extranjera = NULL where total_moneda_extranjera = 0';
   PQueryADO(ModuloBD.qSS, squery, 'e', 'CD: Creando Reporte CD historica ');

   squery := 'select tipo_pago,id_centroingreso from rptcuadratura';
   PQueryADO(ModuloBD.qSS2, squery, 'o', 'CD: Creando Reporte CD historica ');

   While not ModuloBD.qSS2.Eof do begin

      if DATOS_HISTORICOS then begin

         s := 'select sum(monto) as suma from fpago_mesahist where fecha = ''' + fechaBD(Fecha) + ''' '
            + ' and id_tipopago=4004 and id_centroingreso=' + ModuloBD.qSS2.FieldByName('id_centroingreso').asstring;

      end
      else begin

         s := 'select sum(monto) as suma from fpago_mesa where cierre_fiscal=1 and id_tipopago=4004 '
            + 'and id_centroingreso=' + ModuloBD.qSS2.FieldByName('id_centroingreso').asstring;

      end;

      PQueryADO(ModuloBD.qSS, s, 'o', 'CD: Creando Reporte CD historica ');

      if   Trim(ModuloBD.qSS.FieldByName('suma').asstring) <> ''
      then monto := ModuloBD.qSS.FieldByName('suma').asstring
      else monto := '0';

      squery := 'UPDATE rptcuadratura SET cigarros=''' + monto + ''' WHERE id_tipopago=4004 and id_centroingreso='''
              + ModuloBD.qSS2.FieldByName('id_centroingreso').asstring + '''';
      PQueryADO(ModuloBD.qSS, squery, 'e', 'CD: Creando Reporte CD historica ');

      ModuloBD.qSS2.next;

   end;

   squery := 'UPDATE rptcuadratura SET diferencia=monto-(propina+cigarros)';
   PQueryADO(ModuloBD.qSS, squery, 'e', 'CD: Creando Reporte CD historica ');

   ModuloBD.Q1.sql.Clear;
   ModuloBD.Q1.sql.add('select * from rptcuadratura');
   ModuloBD.Q1.open;

   with ModuloBD.Q1 do begin

      while not(Eof) do begin

         Ingresos := Ingresos + FieldByName('monto').AsFloat;
         next;

      end;

   end;

   with ModuloBD.Q1 do begin

      close;
      sql.Clear;

      if   id_turno <> 0
      then vid_turno := ' and m.id_turno=' + inttostr(id_turno)
      else vid_turno := '';

      filtro_caja := '';

      if   nombre_caja <> ''
      then filtro_caja := ' and ci.caja_asociada = ''' + nombre_caja + ''' ';

      if DATOS_HISTORICOS then begin

         s := 'select ci.id_centroIngreso,ci.nombre, tipo_pago,sum(monto) as Monto '
            + 'from fpago_mesahist f, Mesahist m,tipo_pago t, Centro_Ingreso ci '
            + 'where f.fecha=''' + fechaBD(Fecha) + ''' '
            + 'and m.id_mesa=f.id_mesa and f.id_tipoPago=t.id_tipoPago '
            + 'and ci.Id_centroIngreso=f.Id_centroIngreso and f.id_tipoPago=t.id_tipoPago '
            + 'and t.factor=5 ' + vid_turno + filtro_caja
            + ' group by tipo_pago,ci.id_centroIngreso,ci.nombre '
            + 'order by ci.id_centroIngreso,tipo_pago';

      end
      else begin

         s := 'select ci.id_centroIngreso,ci.nombre, tipo_pago,sum(monto) as Monto '
            + 'from fpago_mesa f, Mesa m,tipo_pago t, Centro_Ingreso ci '
            + 'where f.cierre_fiscal=1 and m.id_mesa=f.id_mesa '
            + 'and f.id_tipoPago=t.id_tipoPago and ci.Id_centroIngreso=f.Id_centroIngreso '
            + 'and f.id_tipoPago=t.id_tipoPago and t.factor=5 ' + filtro_caja
            + ' group by tipo_pago,ci.id_centroIngreso,ci.nombre '
            + 'order by ci.id_centroIngreso,tipo_pago';

      end;

      sql.add(s);

      open;

      while not(Eof) do begin

         Descuentos := Descuentos + FieldByName('monto').AsFloat;
         next;

      end;

      close;

   end;

   // EGRESOS
   with ModuloBD.Q1 do begin

      close;
      sql.Clear;

      if   id_turno <> 0
      then vid_turno := ' and f.id_turno=' + inttostr(id_turno)
      else vid_turno := '';

      filtro_caja := '';

      if   nombre_caja <> ''
      then filtro_caja := ' and ci.caja_asociada = ''' + nombre_caja + ''' ';

      if DATOS_HISTORICOS then begin

          s := 'select ci.id_centroIngreso,ci.nombre, tipo_pago,sum(monto) as Monto, f.infopago, f.nombre_caja '
             + 'from fpago_mesahist f, tipo_pago t, Centro_Ingreso ci '
             + 'where f.fecha=''' + fechaBD(Fecha)
             + ''' and f.id_tipoPago=t.id_tipoPago and ci.Id_centroIngreso=f.Id_centroIngreso '
             + 'and f.id_tipoPago=t.id_tipoPago and t.factor=4 ' + vid_turno
             + filtro_caja
             + ' group by tipo_pago,ci.id_centroIngreso,ci.nombre, f.infopago, f.nombre_caja '
             + 'order by ci.id_centroIngreso,tipo_pago';

      end
      else begin

         s := 'select ci.id_centroIngreso,ci.nombre, tipo_pago,sum(monto) as Monto, f.infopago, f.nombre_caja '
            + 'from fpago_mesa f, tipo_pago t, Centro_Ingreso ci '
            + 'where f.cierre_fiscal=1 and f.id_tipoPago=t.id_tipoPago and ci.Id_centroIngreso=f.Id_centroIngreso '
            + 'and f.id_tipoPago=t.id_tipoPago and t.factor=4 ' + filtro_caja
            + ' group by tipo_pago,ci.id_centroIngreso,ci.nombre, f.infopago, f.nombre_caja '
            + 'order by ci.id_centroIngreso,tipo_pago';

      end;

      sql.add(s);

      open;

      i := 0;

      while not(Eof) do begin

         Egresos := Egresos + FieldByName('monto').AsFloat;
         IDX_OTROS_MONTOS := 0;

         for i := 0 to 30 do

         if (ArregloOtrosMontos[i].id_centroingreso = FieldByName('id_centroingreso').asinteger) and
            (UpperCase(ArregloOtrosMontos[i].nombre) = UpperCase(FieldByName('nombre').asstring)) and
            (UpperCase(ArregloOtrosMontos[i].nombre_caja) = UpperCase(FieldByName('nombre_caja').asstring))
         then begin

            ArregloOtrosMontos[IDX_OTROS_MONTOS].monto_egreso := ArregloOtrosMontos[IDX_OTROS_MONTOS].monto_egreso
                                                                 + FieldByName('monto').AsFloat;

            Break;

         end
         else IDX_OTROS_MONTOS := IDX_OTROS_MONTOS + 1;

         next;

      end;

      close;

   end;

   // PROPINAS
   with ModuloBD.Q1 do begin

      close;
      sql.Clear;

      if   id_turno <> 0
      then vid_turno := ' and m.id_turno=' + inttostr(id_turno)
      else vid_turno := '';

      filtro_caja := '';

      if   nombre_caja <> ''
      then filtro_caja := ' and ci.caja_asociada = ''' + nombre_caja + ''' ';

      if DATOS_HISTORICOS then begin

         s := 'select ci.id_centroIngreso,ci.nombre, tipo_pago,sum(monto) as Monto, f.id_tipopago '
            + 'from fpago_mesahist f, Mesahist m, tipo_pago t, Centro_Ingreso ci '
            + 'where f.fecha=''' + fechaBD(Fecha) + ''''
            + ' and m.id_mesa=f.id_mesa and f.id_tipoPago=t.id_tipoPago '
            + 'and ci.Id_centroIngreso=f.Id_centroIngreso and f.id_tipoPago=t.id_tipoPago and t.factor=6 '
            + vid_turno + filtro_caja
            + ' group by tipo_pago,ci.id_centroIngreso,ci.nombre, f.id_tipopago '
            + 'order by ci.id_centroIngreso,tipo_pago'

      end
      else begin

         s := 'select ci.id_centroIngreso,ci.nombre, tipo_pago,sum(monto) as Monto, f.id_tipopago '
            + 'from fpago_mesa f, Mesa m, tipo_pago t, Centro_Ingreso ci '
            + 'where f.cierre_fiscal=1 and m.id_mesa=f.id_mesa and f.id_tipoPago=t.id_tipoPago '
            + 'and ci.Id_centroIngreso=f.Id_centroIngreso and f.id_tipoPago=t.id_tipoPago and t.factor=6 '
            + filtro_caja
            + ' group by tipo_pago,ci.id_centroIngreso,ci.nombre,f.id_tipopago '
            + 'order by ci.id_centroIngreso,tipo_pago'

      end;

      sql.add(s);

      open;

      while not(Eof) do begin

         propina := propina + FieldByName('monto').AsFloat;

         s := 'insert into rptpropinas (id_centroingreso,nombre_centroingreso,id_propina,'
            + 'nombre_propina,monto_propina,info_propina) values ('
            + FieldByName('id_centroingreso').asstring + ','
            + '''' + FieldByName('nombre').asstring + ''','
            + FieldByName('id_tipopago').asstring + ','
            + '''' + FieldByName('tipo_pago').asstring + ''','
            + FieldByName('monto').asstring + ','
            + ''''')';
         PQueryADO(ModuloBD.qSS4, s, 'e', '');

         next;

      end;

      close;

   end;

   if MUESTRA_RPT_PROPINA_EFECTIVO then begin

      if   id_turno <> 0
      then vid_turno := ' and cp.id_turno=' + inttostr(id_turno)
      else vid_turno := '';

      filtro_caja := '';

      if   nombre_caja <> ''
      then filtro_caja := ' and ci.caja_asociada = ''' + nombre_caja + ''' ';

      if DATOS_HISTORICOS then begin

         s := 'select ci.id_centroingreso, ci.nombre, ''Propina Efectivo'' as tipo_pago, sum(monto_propina) as monto '
            + 'from control_propinas_hist cp, mesahist m, centro_ingreso ci '
            + 'where cp.fecha=''' + fechaBD(Fecha) + ''''
            + ' and upper(cp.caja)=upper(ci.CAJA_ASOCIADA) and cp.id_mesa=m.id_mesa ' + vid_turno + filtro_caja
            + ' group by cp.caja,ci.id_centroingreso, ci.nombre';

      end
      else begin

         s := 'select ci.id_centroingreso, ci.nombre, ''Propina Efectivo'' as tipo_pago, sum(monto_propina) as monto '
            + 'from control_propinas_hist cp, mesa m, centro_ingreso ci '
            + 'where m.cierre_fiscal=1 and upper(cp.caja)=upper(ci.CAJA_ASOCIADA) '
            + 'and cp.id_mesa=m.id_mesa '
            + 'group by cp.caja,ci.id_centroingreso, ci.nombre';

      end;

      PQueryADO(ModuloBD.qSS4, s, 'o', '');

      while not(ModuloBD.qSS4.Eof) do begin

         propina := propina + ModuloBD.qSS4.FieldByName('monto').AsFloat;

         s := 'insert into rptpropinas (id_centroingreso,nombre_centroingreso,id_propina,'
            + 'nombre_propina,monto_propina,info_propina) values ('
            +  ModuloBD.qSS4.FieldByName('id_centroingreso').asstring + ','
            + '''' + ModuloBD.qSS4.FieldByName('nombre').asstring + ''','
            + '1999,'
            + '''' + ModuloBD.qSS4.FieldByName('tipo_pago').asstring + ''','
            + ModuloBD.qSS4.FieldByName('monto').asstring + ','
            + ''''')';
         PQueryADO(ModuloBD.qSS3, s, 'e', '');

         ModuloBD.qSS4.next;

      end;

   end;

   for i := 0 to 30 do

   if ArregloOtrosMontos[i].id_centroingreso <> 0 then begin

      s := 'select nombre_centroingreso,sum(monto_propina) as propinas from rptpropinas '
         + 'where id_propina<>1999 and id_centroingreso=' + inttostr(ArregloOtrosMontos[i].id_centroingreso)
         + ' group by id_centroingreso, nombre_centroingreso';
      PQueryADO(ModuloBD.qSS3, s, 'o', '');

      ArregloOtrosMontos[i].monto_propina := ModuloBD.qSS3.FieldByName('propinas').AsFloat;

      s := 'select nombre_centroingreso,sum(monto_propina) as propinas from rptpropinas where id_propina=1999 and id_centroingreso='
         + inttostr(ArregloOtrosMontos[i].id_centroingreso)
         + ' group by id_centroingreso, nombre_centroingreso';
      PQueryADO(ModuloBD.qSS3, s, 'o', '');

      ArregloOtrosMontos[i].monto_propina_efectivo := ModuloBD.qSS3.FieldByName('propinas').AsFloat;

   end;

   // OTROS INGRESOS
   with ModuloBD.Q1 do begin

      close;
      sql.Clear;

      if   id_turno <> 0
      then vid_turno := ' and m.id_turno=' + inttostr(id_turno)
      else vid_turno := '';

      filtro_caja := '';

      if   nombre_caja <> ''
      then filtro_caja := ' and ci.caja_asociada = ''' + nombre_caja + ''' ';

      if DATOS_HISTORICOS then begin

        s := 'select ci.id_centroIngreso,ci.nombre, tipo_pago,sum(monto) as Monto '
           + 'from fpago_mesahist f,  Mesahist m,tipo_pago t, Centro_Ingreso ci '
           + 'where f.fecha=''' + fechaBD(Fecha) + ''''
           + ' and m.id_mesa=f.id_mesa and f.id_tipoPago=t.id_tipoPago and ci.Id_centroIngreso=f.Id_centroIngreso and '
           + 'f.id_tipoPago=t.id_tipoPago and t.factor=11 ' + vid_turno
           + filtro_caja
           + ' group by tipo_pago,ci.id_centroIngreso,ci.nombre '
           + 'order by ci.id_centroIngreso,tipo_pago';

      end
      else begin

         s := 'select ci.id_centroIngreso,ci.nombre, tipo_pago,sum(monto) as Monto '
            + 'from fpago_mesa f, Mesa m, tipo_pago t, Centro_Ingreso ci '
            + 'where m.id_mesa=f.id_mesa and f.id_tipoPago=t.id_tipoPago and '
            + 'ci.Id_centroIngreso=f.Id_centroIngreso and f.id_tipoPago=t.id_tipoPago '
            + 'and t.factor=11 and m.cierre_fiscal=1 and f.cierre_fiscal=1 '
            + 'group by tipo_pago,ci.id_centroIngreso,ci.nombre '
            + 'order by ci.id_centroIngreso,tipo_pago';

      end;

      sql.add(s);

      open;

      total_otros_ingresos := 0;

      while not(Eof) do begin

         total_otros_ingresos := total_otros_ingresos + FieldByName('monto').AsFloat;

         next;

      end;

      close;

   end;

   // EXENTOS
   if   id_turno <> 0
   then vid_turno := ' and FP.id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and FP.nombre_caja = ''' + nombre_caja + ''' ';

   if DATOS_HISTORICOS then begin

      s := 'select sum(fp.monto) as exento, fp.id_centroingreso, fp.nombre_caja, ci.nombre '
         + 'from fpago_mesahist FP, tipo_pago TP, centro_ingreso ci '
         + 'where FP.id_tipopago=TP.id_tipopago and TP.factor=10 and fp.id_centroingreso=ci.id_centroingreso '
         + 'and fp.fecha=''' + fechaBD(Fecha) + ''' ' + vid_turno + filtro_caja
         + ' GROUP BY fp.id_centroingreso, fp.nombre_caja, ci.nombre';

   end
   else begin

      s := 'select sum(fp.monto) as exento, fp.id_centroingreso, fp.nombre_caja, ci.nombre '
         + 'from fpago_mesa FP, tipo_pago TP, centro_ingreso ci '
         + 'where FP.id_tipopago = TP.id_tipopago and TP.factor = 10 '
         + 'and fp.id_centroingreso=ci.id_centroingreso and FP.cierre_fiscal=1 '
         + filtro_caja + ' group by fp.id_centroingreso, fp.nombre_caja, ci.nombre';

   end;

   PQueryADO(ModuloBD.qSS_Venta, s, 'o', '');

   total_exento := 0;

   while not(ModuloBD.qSS_Venta.Eof) do begin

      if   ModuloBD.qSS_Venta.FieldByName('exento').asstring <> ''
      then total_exento := ModuloBD.qSS_Venta.FieldByName('exento').AsFloat
      else total_exento := 0;

      IDX_OTROS_MONTOS := 0;
      for i := 0 to 30 do

      if   (ArregloOtrosMontos[i].id_centroingreso = ModuloBD.qSS_Venta.FieldByName('id_centroingreso').asinteger) and
           (UpperCase(ArregloOtrosMontos[i].nombre) = UpperCase(ModuloBD.qSS_Venta.FieldByName('nombre').asstring)) and
           (UpperCase(ArregloOtrosMontos[i].nombre_caja) = UpperCase(ModuloBD.qSS_Venta.FieldByName('nombre_caja').asstring))
      then begin

         ArregloOtrosMontos[IDX_OTROS_MONTOS].monto_exento := ArregloOtrosMontos[IDX_OTROS_MONTOS].monto_exento + total_exento;

         Break;

      end
      else IDX_OTROS_MONTOS := IDX_OTROS_MONTOS + 1;

     ModuloBD.qSS_Venta.next;
   end;

   sql := 'delete from cierre_caja_reporte';

   PQueryADO(ModuloBD.qSS, sql, 'e', 'CD: Creando Reporte CD historica ');

   if ARQUEO_CAJA then begin

      if   id_turno = 0
      then filtro_turno := ''
      else filtro_turno := 'and cc.id_turno=''' + inttostr(id_turno) + ''' ';

      if   nombre_caja <> ''
      then filtro_multi_cajas := '  and upper(cc.nombre_caja)=''' + nombre_caja + ''' '
      else filtro_multi_cajas := '';

      sql := 'insert into cierre_caja_reporte SELECT tp.ID_TIPOPAGO as id_tipopago, tp.NOMBRE as nombre, '
           + 'Sum(cc.MONTOSISTEMA) AS montosistema, Sum(cc.MONTOCAJA) AS montocaja, cc.DIFERENCIA as diferencia, '
           + 'cc.nombre_caja, ci.ID_CENTROINGRESO '
           + 'FROM cierre_caja cc INNER JOIN tipo_pago tp ON (cc.ID_TIPOPAGO = tp.ID_TIPOPAGO) '
           + 'inner join centro_ingreso ci on upper(cc.nombre_caja)=upper(ci.CAJA_ASOCIADA) '
           + 'WHERE cc.FECHA=''' + fechaBD(Fecha) + ''' '
           + 'AND (cc.MONTOCAJA <>  0 OR cc.MONTOSISTEMA <>  0) '
           + filtro_turno + filtro_multi_cajas
           + ' GROUP BY tp.ID_TIPOPAGO, tp.NOMBRE, cc.nombre_caja, cc.DIFERENCIA, ci.ID_CENTROINGRESO '
           + 'ORDER BY cc.nombre_caja,tp.ID_TIPOPAGO ASC';
      PQueryADO(ModuloBD.qSS, sql, 'e', 'CD: Creando Reporte CD historica ');

      squery := 'select id_tipopago from cierre_caja_reporte where id_tipopago between 1000 and 1999 ';
      PQueryADO(ModuloBD.qSS2, squery, 'o', 'CD: Creando Reporte CD historica ');

      fpago_efectivo := '9999999';

      if not(ModuloBD.qSS2.Eof) then

      if   Trim(ModuloBD.qSS2.FieldByName('id_tipopago').asstring) <> ''
      then fpago_efectivo := ModuloBD.qSS2.FieldByName('id_tipopago').asstring;

      for i := 0 to 30 do

      if ArregloOtrosMontos[i].id_centroingreso <> 0 then begin

         if NO_USA_RESTA_EFECTIVO then begin

            s := 'UPDATE cierre_caja_reporte SET monto_sistema=monto_sistema + '
               + FloatToStr(ArregloOtrosMontos[i].monto_exento) + ' - '
               + FloatToStr(ArregloOtrosMontos[i].monto_egreso)
               + ' WHERE id_tipopago=' + fpago_efectivo
               + ' and upper(nombre_caja)=''' + UpperCase(ArregloOtrosMontos[i].nombre_caja) + '''';
           PQueryADO(ModuloBD.qSS2, s, 'e', '');

         end
         else begin

            s := 'UPDATE cierre_caja_reporte SET monto_sistema=monto_sistema + '
               + FloatToStr(ArregloOtrosMontos[i].monto_exento) + ' - '
               + FloatToStr(ArregloOtrosMontos[i].monto_propina + ArregloOtrosMontos[i].monto_propina_efectivo) + ' - '
               + FloatToStr(ArregloOtrosMontos[i].monto_egreso)
               + ' WHERE id_tipopago=' + fpago_efectivo
               + ' and upper(nombre_caja)=''' + UpperCase(ArregloOtrosMontos[i].nombre_caja) + '''';
            PQueryADO(ModuloBD.qSS2, s, 'e', '');

         end;

      end;

      if total_exento > 0 then begin

         s := 'UPDATE cierre_caja_reporte SET nombre=''Efectivo (Con Exentos)'' WHERE id_tipopago=' + fpago_efectivo;
         PQueryADO(ModuloBD.qSS2, s, 'e', '');

      end;

   end;

   s := 'delete from recaudacion_arqueo';
   PQueryADO(ModuloBD.qSS2, s, 'e', '');

   FiltroWhere := '';

   s := 'select count(id_centroingreso) as cuantos from rptcuadratura';
   PQueryADO(ModuloBD.qSS2, s, 'o', '');

   if   ModuloBD.qSS2.FieldByName('cuantos').asinteger > 1
   then FiltroWhere := ' Where r.id_centroingreso=rpt.id_centroingreso';

   s := 'select count(id_centroingreso) as cuantos from cierre_caja_reporte';
   PQueryADO(ModuloBD.qSS2, s, 'o', '');

   if   ModuloBD.qSS2.FieldByName('cuantos').asinteger = 0
   then FiltroWhere := '';

   s := 'select r.id_centroingreso, r.nombre as [centro_ingreso], r.id_tipopago, r.propina, '
      + 'r.tipo_pago as [nombre_tipopago], r.monto as [monto_tipopago], rpt.monto_sistema, '
      + 'rpt.monto_caja, rpt.diferencia, rpt.nombre_caja '
      + 'from rptcuadratura r LEFT JOIN cierre_caja_reporte rpt '
      + 'ON r.id_tipopago=rpt.id_tipopago '
      + FiltroWhere;

   PQueryADO(ModuloBD.qSS3, s, 'o', '');

   while not(ModuloBD.qSS3.Eof) do begin

      if   ModuloBD.qSS3.FieldByName('monto_sistema').asstring = ''
      then MontoSistema := '0'
      else MontoSistema := ModuloBD.qSS3.FieldByName('monto_sistema').asstring;

      if   ModuloBD.qSS3.FieldByName('monto_caja').asstring = ''
      then MontoCaja := '0'
      else MontoCaja := ModuloBD.qSS3.FieldByName('monto_caja').asstring;

      if   ModuloBD.qSS3.FieldByName('diferencia').asstring = ''
      then Diferencia := '0'
      else Diferencia := ModuloBD.qSS3.FieldByName('diferencia').asstring;

      if ModuloBD.qSS3.FieldByName('nombre_caja').asstring = '' then begin

         s := 'select caja_asociada from centro_ingreso where id_centroingreso=' + ModuloBD.qSS3.FieldByName('id_centroingreso').asstring;
         PQueryADO(ModuloBD.qSS2, s, 'o', '');

         NombreCajaCI := ModuloBD.qSS2.FieldByName('caja_asociada').asstring;

      end
      else NombreCajaCI := ModuloBD.qSS3.FieldByName('nombre_caja').asstring;

      s := 'insert into recaudacion_arqueo (id_tipopago_fparq,nombre_tipopago_fparq,id_centroingreso_fparq,nombre_ci_fparq,'
         + 'monto_fp,monto_sistema_arq,monto_caja_arq,diferencia_arq,nombre_caja,fecha,id_turno) values ('
         + ModuloBD.qSS3.FieldByName('id_tipopago').asstring + ','
         + '''' + ModuloBD.qSS3.FieldByName('nombre_tipopago').asstring + ''','
         + ModuloBD.qSS3.FieldByName('id_centroingreso').asstring + ','
         + '''' + ModuloBD.qSS3.FieldByName('centro_ingreso').asstring + ''','
         + ModuloBD.qSS3.FieldByName('monto_tipopago').asstring + ','
         + MontoSistema + ','
         + MontoCaja + ','
         + Diferencia + ','
         + '''' + NombreCajaCI + ''','
         + '''' + fechaBD(Fecha) + ''','
         + inttostr(id_turno)
         + ')';
      PQueryADO(ModuloBD.qSS2, s, 'e', '');

      ModuloBD.qSS3.next;

   end;

   if   id_turno <> 0
   then vid_turno := ' and id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   filtro_caja := '';

   if nombre_caja <> '' then begin

      filtro_caja1 := ' and caja = ''' + nombre_caja + ''' ';
      filtro_caja2 := ' and nombre_caja = ''' + nombre_caja + ''' ';

   end;

   s := 'select sum(monto_propina) as total, upper(caja) as nombre_caja '
      + 'from control_propinas_hist where fecha=''' + fechaBD(Fecha) + ''' '
      + vid_turno + filtro_caja1
      + ' group by caja';

   PQueryADO(ModuloBD.qSS3, s, 'o', '');

   while not(ModuloBD.qSS3.Eof) do begin

      s := 'update recaudacion_arqueo set propina_fp=' + ModuloBD.qSS3.FieldByName('total').asstring
         + ' where id_tipopago_fparq=1000 and upper(nombre_caja)=''' + ModuloBD.qSS3.FieldByName('nombre_caja').asstring + '''';
      PQueryADO(ModuloBD.qSS2, s, 'e', '');

      ModuloBD.qSS3.next;

   end;

   if DATOS_HISTORICOS then begin

      s := 'select id_tipopago, sum(monto) as total_propinas, upper(nombre_caja) as nombre_caja from fpago_mesahist '
         + 'where fecha=''' + fechaBD(Fecha) +''''
         + ' and id_tipopago>=7000 and id_tipopago<=7999 ' + vid_turno
         + filtro_caja2
         + ' group by id_tipopago, id_centroingreso, nombre_caja';
      PQueryADO(ModuloBD.qSS3, s, 'o', '');

      while not(ModuloBD.qSS3.Eof) do begin

         s := 'select id_tipopago from tipo_pago where id_propina=' + ModuloBD.qSS3.FieldByName('id_tipopago').asstring;
         PQueryADO(ModuloBD.qSS1, s, 'o', '');

         s := 'update recaudacion_arqueo set propina_fp=' + ModuloBD.qSS3.FieldByName('total_propinas').asstring
            + ' where id_tipopago_fparq=' + ModuloBD.qSS1.FieldByName('id_tipopago').asstring
            + ' and upper(nombre_caja)=''' + ModuloBD.qSS3.FieldByName('nombre_caja').asstring + '''';
         PQueryADO(ModuloBD.qSS2, s, 'e', '');

         ModuloBD.qSS3.next;

      end;

   end
   else begin

      s := 'select id_tipopago, sum(monto) as total_propinas, upper(nombre_caja) as nombre_caja from fpago_mesa '
        + 'where id_tipopago>=7000 and id_tipopago<=7999 and cierre_fiscal=1 ' +
        filtro_caja + ' group by id_tipopago, id_centroingreso, nombre_caja';
      PQueryADO(ModuloBD.qSS3, s, 'o', '');

      while not(ModuloBD.qSS3.Eof) do begin

         s := 'select id_tipopago from tipo_pago where id_propina=' + ModuloBD.qSS3.FieldByName('id_tipopago').asstring;
         PQueryADO(ModuloBD.qSS1, s, 'o', '');

         s := 'update recaudacion_arqueo set propina_fp=' + ModuloBD.qSS3.FieldByName('total_propinas').asstring
            + ' where id_tipopago_fparq=' + ModuloBD.qSS1.FieldByName('id_tipopago').asstring
            + ' and upper(nombre_caja)=''' + ModuloBD.qSS3.FieldByName('nombre_caja').asstring + '''';
         PQueryADO(ModuloBD.qSS2, s, 'e', '');

         ModuloBD.qSS3.next;

      end;

   end;

   if   id_turno <> 0
   then vid_turno := ' and fp.id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and fp.nombre_caja = ''' + nombre_caja + ''' ';

   if DATOS_HISTORICOS then begin

      s := 'select fp.id_tipopago, sum(fp.monto) as total_otroa_ingresos, upper(fp.nombre_caja) as nombre_caja '
         + 'from fpago_mesahist fp, tipo_pago tp '
         + 'where fp.id_tipopago=tp.id_tipopago and tp.factor=11 '
         + 'and fp.fecha=''' + fechaBD(Fecha) + ''' ' + vid_turno + filtro_caja
         + ' group by fp.id_tipopago, fp.nombre_caja';
      PQueryADO(ModuloBD.qSS3, s, 'o', '');

      while not(ModuloBD.qSS3.Eof) do begin

         s := 'select id_tipopago from tipo_pago where id_propina=' + ModuloBD.qSS3.FieldByName('id_tipopago').asstring;
         PQueryADO(ModuloBD.qSS1, s, 'o', '');

         s := 'update recaudacion_arqueo set otros_ingresos_fp=' + ModuloBD.qSS3.FieldByName('total_otroa_ingresos').asstring
            + ' where id_tipopago_fparq=' + ModuloBD.qSS1.FieldByName('id_tipopago').asstring
            + ' and upper(nombre_caja)=''' + ModuloBD.qSS3.FieldByName('nombre_caja').asstring + '''';
         PQueryADO(ModuloBD.qSS2, s, 'e', '');

         ModuloBD.qSS3.next;

      end;

   end
   else begin

      s := 'select fp.id_tipopago, sum(fp.monto) as total_otroa_ingresos, upper(fp.nombre_caja) as nombre_caja '
         + 'from fpago_mesa fp, tipo_pago tp '
         + 'where fp.id_tipopago=tp.id_tipopago and tp.factor=11 and fp.cierre_fiscal=1 '
         + filtro_caja + ' group by fp.id_tipopago, fp.nombre_caja';
      PQueryADO(ModuloBD.qSS3, s, 'o', '');

      while not(ModuloBD.qSS3.Eof) do begin

         s := 'select id_tipopago from tipo_pago where id_propina=' + ModuloBD.qSS3.FieldByName('id_tipopago').asstring;
         PQueryADO(ModuloBD.qSS1, s, 'o', '');

         s := 'update recaudacion_arqueo set otros_ingresos_fp=' + ModuloBD.qSS3.FieldByName('total_otroa_ingresos').asstring
            + ' where id_tipopago_fparq=' + ModuloBD.qSS1.FieldByName('id_tipopago').asstring
            + ' and upper(nombre_caja)=''' + ModuloBD.qSS3.FieldByName('nombre_caja').asstring + '''';
         PQueryADO(ModuloBD.qSS2, s, 'e', '');

         ModuloBD.qSS3.next;

      end;

   end;

   s := 'select nombre_tipopago_fparq, id_centroingreso_fparq, nombre_ci_fparq,'
      + 'cast(monto_fp as float) as monto_fp, cast(propina_fp as float) as propina_fp,'
      + 'cast(otros_ingresos_fp as float) as otros_ingresos_fp, cast(monto_sistema_arq as float) as monto_sistema_arq,'
      + 'cast(monto_caja_arq as float) as monto_caja_arq, cast(diferencia_arq as float) as diferencia_arq, nombre_caja,'
      + 'cast((monto_caja_arq-monto_sistema_arq) as float) as diferencia '
      + 'from recaudacion_arqueo '
      + 'order by id_centroingreso_fparq, nombre_caja';

   FrmRptFPago.qRecaudacion.close;
   FrmRptFPago.qRecaudacion.sql.Clear;
   FrmRptFPago.qRecaudacion.sql.add(s);
   FrmRptFPago.qRecaudacion.open;

   if SUBE_RECAUDACION_ARQUEO then begin

      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
      FormatSettings.DateSeparator   := '-';

      s := 'select id_tipopago_fparq, nombre_tipopago_fparq, id_centroingreso_fparq, '
         + 'nombre_ci_fparq, monto_fp, propina_fp, otros_ingresos_fp, monto_sistema_arq, '
         + 'monto_caja_arq, diferencia_arq, nombre_caja, fecha, id_turno '
         + 'from recaudacion_arqueo';
      PQueryADO(ModuloBD.qSS2, s, 'o', '');

      while not(ModuloBD.qSS2.Eof) do begin

         s := 'select id from recaudacion_arqueohist where id_tipopago_fparq=' + ModuloBD.qSS2.FieldByName('id_tipopago_fparq').asstring
            + ' and id_centroingreso_fparq=' + ModuloBD.qSS2.FieldByName('id_centroingreso_fparq').asstring
            + ' and upper(nombre_caja)=''' + UpperCase(ModuloBD.qSS2.FieldByName('nombre_caja').asstring) + ''' '
            + ' and fecha=''' + ModuloBD.qSS2.FieldByName('fecha').asstring + ''' '
            + ' and id_turno=' + ModuloBD.qSS2.FieldByName('id_turno').asstring;
         PQueryADO(ModuloBD.qSS3, s, 'o', '');

         if ModuloBD.qSS3.FieldByName('id').asstring = '' then begin

            DiferenciaRecaudacionArqueo := ModuloBD.qSS2.FieldByName('monto_caja_arq').AsFloat
                                           - ModuloBD.qSS2.FieldByName('monto_sistema_arq').AsFloat;

            s := 'insert into recaudacion_arqueohist (id_tipopago_fparq, nombre_tipopago_fparq, id_centroingreso_fparq,nombre_ci_fparq,'
               + 'monto_fp, propina_fp, otros_ingresos_fp, monto_sistema_arq, monto_caja_arq, diferencia_arq, nombre_caja,'
               +'fecha, id_turno, subida_cloud) VALUES ('
               + ModuloBD.qSS2.FieldByName('id_tipopago_fparq').asstring + ','
               + '''' + ModuloBD.qSS2.FieldByName('nombre_tipopago_fparq').asstring + ''','
               + ModuloBD.qSS2.FieldByName('id_centroingreso_fparq').asstring + ','
               + '''' + ModuloBD.qSS2.FieldByName('nombre_ci_fparq').asstring + ''','
               + ModuloBD.qSS2.FieldByName('monto_fp').asstring + ','
               + ModuloBD.qSS2.FieldByName('propina_fp').asstring + ','
               + ModuloBD.qSS2.FieldByName('otros_ingresos_fp').asstring + ','
               + ModuloBD.qSS2.FieldByName('monto_sistema_arq').asstring + ','
               + ModuloBD.qSS2.FieldByName('monto_caja_arq').asstring + ','
               + FloatToStr(DiferenciaRecaudacionArqueo) + ','
               + '''' + ModuloBD.qSS2.FieldByName('nombre_caja').asstring + ''','
               + '''' + ModuloBD.qSS2.FieldByName('fecha').asstring + ''','
               + ModuloBD.qSS2.FieldByName('id_turno').asstring + ','
               + '0)';
            PQueryADO(ModuloBD.qSS3, s, 'e', '');

         end;

         ModuloBD.qSS2.next;

      end;

   end;

   if   id_turno <> 0
   then vid_turno := ' and id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and nombre_caja = ''' + nombre_caja + ''' ';

   if DATOS_HISTORICOS then begin

      s := 'select id_tipopago, tipo_pago, infopago, sum(monto) as total, count(id_mesa) as cuantos from fpago_mesahist '
         + 'where id_mesa=-1 and fecha=''' + fechaBD(Fecha) + ''' ' + vid_turno
         + filtro_caja + ' group by infopago, id_tipopago, tipo_pago';

   end
   else begin

      s := 'select id_tipopago, tipo_pago, infopago, sum(monto) as total, count(id_mesa) as cuantos from fpago_mesa '
         + 'where id_mesa=-1 and cierre_fiscal=1 ' + filtro_caja
         + ' group by infopago, id_tipopago, tipo_pago';

   end;

   FrmRptFPago.qEgresos.close;
   FrmRptFPago.qEgresos.sql.Clear;
   FrmRptFPago.qEgresos.sql.add(s);
   FrmRptFPago.qEgresos.open;

   if   id_turno <> 0
   then vid_turno := ' and fp.id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and fp.nombre_caja=''' + nombre_caja + ''' ';

   if DATOS_HISTORICOS then begin

      s := 'select fp.id_tipopago, fp.tipo_pago, sum(fp.monto*-1) as total, count(fp.id_tipopago) as cuantos, tp.valor '
         + 'from fpago_mesahist fp, tipo_pago tp '
         + 'where fp.monto<0 and fp.fecha=''' + fechaBD(Fecha) + ''''
         + ' and fp.id_tipopago=tp.id_tipopago ' + vid_turno + filtro_caja
         + ' group by fp.id_tipopago, fp.tipo_pago, tp.valor';

   end
   else begin

      s := 'select fp.id_tipopago, fp.tipo_pago, sum(fp.monto*-1) as total, count(fp.id_tipopago) as cuantos, tp.valor '
         + 'from fpago_mesa fp, tipo_pago tp '
         + 'where fp.monto<0 and fp.cierre_fiscal=1 and fp.id_tipopago=tp.id_tipopago '
         + filtro_caja + ' group by fp.id_tipopago, fp.tipo_pago, tp.valor';

   end;

   FrmRptFPago.qDescuentos.close;
   FrmRptFPago.qDescuentos.sql.Clear;
   FrmRptFPago.qDescuentos.sql.add(s);
   FrmRptFPago.qDescuentos.open;

   // INVITADOS
   if   id_turno <> 0
   then vid_turno := ' and m.id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and m.nombre_caja = ''' + nombre_caja + ''' ';

   if DATOS_HISTORICOS then begin

      s := 'select Sum(invitados) Invitados from MesaHist m where m.fecha=''' + fechaBD(Fecha) + ''' ' + vid_turno + filtro_caja;

   end
   else begin

      if   nombre_caja <> ''
      then s := 'select Sum(invitados) Invitados from Mesa where cierre_fiscal=1 and nombre_caja=''' + nombre_caja + ''''
      else s := 'select Sum(invitados) Invitados from Mesa where cierre_fiscal=1';

   end;

   PQueryADO(ModuloBD.qSS_Venta, s, 'o', '');

   Invitados := ModuloBD.qSS_Venta.FieldByName('Invitados').asinteger;

   // EXENTOS
   if   id_turno <> 0
   then vid_turno := ' and FP.id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and M.nombre_caja = ''' + nombre_caja + ''' ';

   if DATOS_HISTORICOS then begin

      s := 'select sum(monto) as exento from fpago_mesahist FP, tipo_pago TP, mesahist M '
         + 'where FP.id_tipopago = TP.id_tipopago and TP.factor = 10 and FP.fecha = '''
         + fechaBD(Fecha) + ''' '
         + 'and FP.id_mesa = M.id_mesa ' + vid_turno + filtro_caja;

   end
   else begin

      s := 'select sum(monto) as exento from fpago_mesa FP, tipo_pago TP, mesa M '
         + 'where FP.id_tipopago = TP.id_tipopago and TP.factor = 10 '
         + 'and FP.id_mesa = M.id_mesa and FP.cierre_fiscal=1 '
         + 'and M.cierre_fiscal=1 ' + filtro_caja;

   end;

   PQueryADO(ModuloBD.qSS_Venta, s, 'o', '');

   total_exento := 0;

   if   ModuloBD.qSS_Venta.FieldByName('exento').asstring <> ''
   then total_exento := ModuloBD.qSS_Venta.FieldByName('exento').AsFloat
   else total_exento := 0;

   // FACTOR 7
   if   id_turno <> 0
   then vid_turno := ' and FP.id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and M.nombre_caja = ''' + nombre_caja + ''' ';

   if DATOS_HISTORICOS then begin

      s := 'select sum(monto) as total from fpago_mesahist FP, tipo_pago TP, mesahist M '
         + 'where FP.id_tipopago = TP.id_tipopago and TP.factor = 7 and FP.fecha = ''' + fechaBD(Fecha) + ''' '
         + 'and FP.id_mesa = M.id_mesa ' + vid_turno + filtro_caja;

   end
   else begin

      s := 'select sum(monto) as total from fpago_mesa FP, tipo_pago TP, mesa M '
         + 'where FP.id_tipopago = TP.id_tipopago and TP.factor = 7 '
         + 'and FP.cierre_fiscal=1 and M.cierre_fiscal=1 '
         + 'and FP.id_mesa = M.id_mesa ' + filtro_caja;

   end;

   PQueryADO(ModuloBD.qSS_Venta, s, 'o', '');

   TotalFactor7 := 0;

   if   ModuloBD.qSS_Venta.FieldByName('total').asstring <> ''
   then TotalFactor7 := ModuloBD.qSS_Venta.FieldByName('total').AsFloat
   else TotalFactor7 := 0;

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' where nombre_caja = ''' + nombre_caja + ''' ';

   s := 'select sum(monto_fp) as total from recaudacion_arqueo ' + filtro_caja;
   PQueryADO(ModuloBD.qSS_Venta, s, 'o', '');

   Venta := ModuloBD.qSS_Venta.FieldByName('total').AsFloat + (Descuentos * -1);

   s := 'select sum(propina_fp) as total_propinas from recaudacion_arqueo';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   TotalPropinasCR := ModuloBD.qSS.FieldByName('total_propinas').AsFloat;

   FrmRptFPago.TotalVenta.caption      := Format('%n', [Venta]);
   FrmRptFPago.TotalPropinas.caption   := Format('%n', [TotalPropinasCR]);
   FrmRptFPago.TotalEgresos.caption    := Format('%n', [Egresos]);
   FrmRptFPago.TotalDescuentos.caption := Format('%n', [Descuentos * -1]);
   TotalIngresoVta                     := Venta - TotalPropinasCR - Egresos - (Descuentos * -1);
   FrmRptFPago.TotalIngresoVta.caption := Format('%n', [TotalIngresoVta]);

   TotalPorcentaje := 100;

   FrmRptFPago.PorcentVta.caption := Format('%n', [TotalPorcentaje]);

   if   Venta = 0
   then Venta := 1;

   FrmRptFPago.PorcentPropina.caption := Format('%n', [(TotalPropinasCR / Venta) * TotalPorcentaje]);
   FrmRptFPago.PorcenEgresos.caption  := Format('%n', [(Egresos / Venta) * TotalPorcentaje]);
   FrmRptFPago.PorcenDescto.caption   := Format('%n', [(Descuentos * -1 / Venta) * TotalPorcentaje]);
   FrmRptFPago.PorcenIngVta.caption   := Format('%n', [(TotalIngresoVta / Venta) * TotalPorcentaje]);

   if   id_turno <> 0
   then vid_turno := ' and fp.id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and upper(fp.nombre_caja)=''' + nombre_caja + ''' ';

   VentaXFacturar := 0;

   if DATOS_HISTORICOS then begin

      s := 'select sum(fp.monto) as total from fpago_mesahist fp, tipo_pago tp '
         + 'where fp.fecha=''' + fechaBD(Fecha) + ''' and tp.factor in (3,7) '
         + 'and fp.id_tipopago=tp.id_tipopago ' + vid_turno + filtro_caja;

   end
   else
   begin

      s := 'select sum(fp.monto) as total from fpago_mesa fp, tipo_pago tp '
         + 'where fp.cierre_fiscal=1 and tp.factor in (3,7) '
         + 'and fp.id_tipopago=tp.id_tipopago ' + filtro_caja;

   end;

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   VentaXFacturar := ModuloBD.qSS.FieldByName('total').AsFloat;

   if   id_turno <> 0
   then vid_turno := ' and fp.id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and upper(fp.nombre_caja)=''' + nombre_caja + ''' ';

   VentasConDocto := 0;

   if DATOS_HISTORICOS then begin

      s := 'select sum(fp.monto) as total from fpago_mesahist fp, tipo_pago tp '
         + 'where fp.fecha=''' + fechaBD(Fecha) + ''' and tp.factor in (1,2,8) '
         + 'and id_mesa<>-1 and id_mesa<>-2 and fp.id_tipopago=tp.id_tipopago '
         + vid_turno + filtro_caja;

   end
   else begin

      s := 'select sum(fp.monto) as total from fpago_mesa fp, tipo_pago tp '
         + 'where fp.cierre_fiscal=1 and tp.factor in (1,2,8) '
         + 'and id_mesa<>-1 and id_mesa<>-2 and fp.id_tipopago=tp.id_tipopago '
         + filtro_caja;

   end;

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   VentasConDocto := ModuloBD.qSS.FieldByName('total').AsFloat;

   PropinasNOEFECTIVO := 0;

   if DATOS_HISTORICOS then begin

      s := 'select sum(fp.monto) as total from fpago_mesahist fp, tipo_pago tp '
         + 'where fp.fecha=''' + fechaBD(Fecha) + ''' and tp.factor=6 '
         + 'and id_mesa<>-1 and id_mesa<>-2 and fp.id_tipopago=tp.id_tipopago '
         + vid_turno + filtro_caja;

   end
   else begin

      s := 'select sum(fp.monto) as total from fpago_mesa fp, tipo_pago tp '
         + 'where fp.cierre_fiscal=1 and tp.factor=6 '
         + 'and id_mesa<>-1 and id_mesa<>-2 and fp.id_tipopago=tp.id_tipopago '
         + filtro_caja;

   end;

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   PropinasNOEFECTIVO := ModuloBD.qSS.FieldByName('total').AsFloat;

   VentasConDocto := VentasConDocto - PropinasNOEFECTIVO;

   FrmRptFPago.TotalVtaXFacturar.caption := Format('%n %', [VentaXFacturar]);
   FrmRptFPago.TotalVtaExenta.caption    := Format('%n %', [total_exento]);
   FrmRptFPago.TotalVtaCDocto.caption    := Format('%n %', [VentasConDocto]);

   TotalCaja := VentaXFacturar + total_exento + VentasConDocto;
   FrmRptFPago.TotalCaja.caption := Format('%n %', [TotalCaja]);

   if TotalCaja > 0 then begin

      FrmRptFPago.PorcenXFacturar.caption := Format('%n', [(VentaXFacturar / TotalCaja) * TotalPorcentaje]);
      FrmRptFPago.PorcenExenta.caption    := Format('%n', [(total_exento / TotalCaja) * TotalPorcentaje]);
      FrmRptFPago.PorcenConDocto.caption  := Format('%n', [(VentasConDocto / TotalCaja) * TotalPorcentaje]);

   end
   else begin

      FrmRptFPago.PorcenXFacturar.caption := Format('%n', [0.00]);
      FrmRptFPago.PorcenExenta.caption    := Format('%n', [0.00]);
      FrmRptFPago.PorcenConDocto.caption  := Format('%n', [0.00]);

   end;

   if   id_turno <> 0
   then vid_turno := ' and b.id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and td.DOCUMENTO like ''%' + nombre_caja + ''' ';

   s := 'select b.ncaja, b.nmonto, cast(b.nboleini as varchar) as nboleini, cast(b.nbolefin as varchar) as nbolefin, b.tipo_documento, b.numero_doctos, '
      + 'round(b.nmonto/1.19,2) as neto,(b.nmonto - round(b.nmonto/1.19,2)) as iva, td.DOCUMENTO '
      + 'from boletas b, tipo_docto td where b.dfecha=''' + fechaBD(Fecha)
      + ''' and b.ncaja=td.ID_TIPODOCTO '
      + vid_turno + filtro_caja
      + ' group by b.ncaja, b.id_turno, b.nmonto, b.nboleini, b.nbolefin, b.tipo_documento, b.numero_doctos, td.DOCUMENTO ';

   FrmRptFPago.qResumenDoctos.close;
   FrmRptFPago.qResumenDoctos.sql.Clear;
   FrmRptFPago.qResumenDoctos.sql.add(s);
   FrmRptFPago.qResumenDoctos.open;

   s := 'delete from rpt_doctos_anulados';
   PQueryADO(ModuloBD.qSS, s, 'e', '');

   if   id_turno <> 0
   then vid_turno := ' and d.id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and upper(d.nombre_caja)=''' + nombre_caja + ''' ';

   s := 'select d.id_tipodocto, d.numero, d.monto, d.fecha, d.id_mesa, d.id_operador, '
      + 'd.tipo_documento, d.id_turno, d.nombre_caja, o.nombre '
      + 'from doctos_anul d, operador o where d.fecha=''' + fechaBD(Fecha) + ''''
      + ' and d.id_operador=o.id_operador ' + vid_turno + filtro_caja;
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   while not(ModuloBD.qSS.Eof) do begin

      s := 'select convert(varchar,hora,8) as [hora] from operador_transaccion where fecha=''' + fechaBD(Fecha) + ''' '
         + ' and id_tipo_registro=49 and id_mesa=' + ModuloBD.qSS.FieldByName('id_mesa').asstring;
      PQueryADO(ModuloBD.qSS2, s, 'o', '');

      if   ModuloBD.qSS2.FieldByName('hora').asstring = ''
      then HoraDocto := '00:00:00'
      else HoraDocto := ModuloBD.qSS2.FieldByName('hora').asstring;

      if   (ModuloBD.qSS.FieldByName('tipo_documento').asstring <> '') and (ModuloBD.qSS.FieldByName('tipo_documento').asstring <> 'BOLETA MANUAL')
      then begin

         s := 'select numero_folio_nc from nota_credito_docto_electronico where fecha=''' + fechaBD(Fecha) + ''' '
            + ' and id_mesa=' + ModuloBD.qSS.FieldByName('id_mesa').asstring + ' and numero_folio_docto=' + ModuloBD.qSS.FieldByName('numero').asstring;
         PQueryADO(ModuloBD.qSS2, s, 'o', '');

         if   ModuloBD.qSS2.FieldByName('numero_folio_nc').asstring = ''
         then NumeroNC := '0'
         else NumeroNC := ModuloBD.qSS2.FieldByName('numero_folio_nc').asstring;

         TipoDoctoAnul := ModuloBD.qSS.FieldByName('tipo_documento').asstring;

      end
      else begin

         NumeroNC := '0';

         if ModuloBD.qSS.FieldByName('tipo_documento').asstring = '' then begin

            s := 'select factor from tipo_docto where id_tipodocto=' + ModuloBD.qSS.FieldByName('id_tipodocto').asstring;
            PQueryADO(ModuloBD.qSS2, s, 'o', '');

            if   ModuloBD.qSS2.FieldByName('factor').asinteger = 2
            then TipoDoctoAnul := 'FACTURA MANUAL'
            else TipoDoctoAnul := 'GUIA MANUAL';

         end
         else TipoDoctoAnul := ModuloBD.qSS.FieldByName('tipo_documento').asstring;

      end;

      MontoDoctoAnul := ModuloBD.qSS.FieldByName('monto').AsFloat;
      NetoDoctoAnul  := RoundN(MontoDoctoAnul / 1.19);
      IVADoctoAnul   := MontoDoctoAnul - NetoDoctoAnul;

      s := 'insert into rpt_doctos_anulados (nombre_caja,nombre_operador,hora,id_mesa,folio_referencia,'
         + 'folio_nota_credito,neto,iva,total,tipo_documento) values ('
         + '''' + ModuloBD.qSS.FieldByName('nombre_caja').asstring + ''','
         + '''' + ModuloBD.qSS.FieldByName('nombre').asstring + ''','
         + '''' + HoraDocto + ''','
         + ModuloBD.qSS.FieldByName('id_mesa').asstring + ','
         + ModuloBD.qSS.FieldByName('numero').asstring + ','
         + NumeroNC + ','
         + FloatToStr(NetoDoctoAnul) + ','
         + FloatToStr(IVADoctoAnul) + ','
         + FloatToStr(MontoDoctoAnul) + ','
         + '''' + TipoDoctoAnul + ''')';
      PQueryADO(ModuloBD.qSS2, s, 'e', '');

      ModuloBD.qSS.next;

   end;

   s := 'select top 1 SUBSTRING(DOCUMENTO,8,50) as NOMBRE from tipo_docto where upper(documento) LIKE ''BOLETA%'' ';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   NombreCajaDoctoAnul := ModuloBD.qSS.FieldByName('nombre').asstring;

   if   id_turno <> 0
   then vid_turno := ' and o.turno=' + inttostr(id_turno)
   else vid_turno := '';

   s := 'select d.id_funcionario, d.id_mesa, o.login, o.FECHA, convert(varchar,o.hora,8) as [hora], f.nombre, d.numero_folio, d.consumo '
      + 'from descuento_planilla d, operador_transaccion o, funcionario f '
      + 'where d.fecha=''' + fechaBD(Fecha) + ''''
      + ' and d.estado=''A'' and d.id_mesa=o.id_mesa and o.id_tipo_registro=49 '
      + vid_turno + ' and d.id_funcionario=f.id_funcionario';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   while not(ModuloBD.qSS.Eof) do begin

      MontoDoctoAnul := ModuloBD.qSS.FieldByName('consumo').AsFloat;
      NetoDoctoAnul  := RoundN(MontoDoctoAnul / 1.19);
      IVADoctoAnul   := MontoDoctoAnul - NetoDoctoAnul;

      s := 'insert into rpt_doctos_anulados (nombre_caja,nombre_operador,hora,id_mesa,folio_referencia,'
         + 'folio_nota_credito,neto,iva,total,tipo_documento) values ('
         + '''' + NombreCajaDoctoAnul + ''','
         + '''' + ModuloBD.qSS.FieldByName('login').asstring + ''','
         + '''' + ModuloBD.qSS.FieldByName('hora').asstring + ''','
         + ModuloBD.qSS.FieldByName('id_mesa').asstring + ','
         + ModuloBD.qSS.FieldByName('numero_folio').asstring + ','
         + '0,'
         + FloatToStr(NetoDoctoAnul) + ','
         + FloatToStr(IVADoctoAnul) + ','
         + FloatToStr(MontoDoctoAnul) + ','
         + '''DESC.PLANILLA'')';
      PQueryADO(ModuloBD.qSS2, s, 'e', '');

      ModuloBD.qSS.next;

   end;

   s := 'select nombre_caja, tipo_documento, nombre_operador, convert(varchar, hora,8) as [hora], cast(folio_referencia as varchar) as folio_referencia, '
      + 'cast(folio_nota_credito as varchar) as folio_nota_credito, neto, iva, total from rpt_doctos_anulados';

   FrmRptFPago.qDoctosAnulados.close;
   FrmRptFPago.qDoctosAnulados.sql.Clear;
   FrmRptFPago.qDoctosAnulados.sql.add(s);
   FrmRptFPago.qDoctosAnulados.open;

   if   id_turno <> 0
   then vid_turno := ' and p.id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   s := 'select p.id_mesa, p.nmesa, p.id_producto, p.id_operador, p.id_producto, p.preciounit, isnull(round(p.cantidad,2),0) as cantidad, '
      + 'convert(varchar,p.hora_digitado,8) as [hora_digitado], convert(varchar,p.hora,8) as [hora_accion], p.tipo_accion, p.id_operador_autoriza, '
      + 'o.NOMBRE as [Nombre_Solicita], a.NOMBRE as [Nombre_Autoriza], pr.DESCRIPCION, isnull(round(p.CANTIDAD*p.preciounit,2),0) as total '
      + 'from pedido_anul p, operador o, operador a, producto pr '
      + 'where p.fecha=''' + fechaBD(Fecha) + ''' '
      + ' and p.ID_OPERADOR=o.ID_OPERADOR and p.ID_OPERADOR_AUTORIZA=a.ID_OPERADOR '
      + 'and p.ID_PRODUCTO=pr.ID_PRODUCTO ' + vid_turno
      + ' order by p.tipo_accion, p.id';

   FrmRptFPago.qProdAnulados.close;
   FrmRptFPago.qProdAnulados.sql.Clear;
   FrmRptFPago.qProdAnulados.sql.add(s);
   FrmRptFPago.qProdAnulados.open;

   // pongo totales de documentos
   if   id_turno <> 0
   then vid_turno := ' and a.id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and b.documento like ''%' + nombre_caja + ''' ';

   s := 'select sum(a.monto) as monto, min(a.ndocto) as docto_ini, max(a.ndocto) as docto_fin, b.documento as docu '
      + 'from docto_cliente a,tipo_docto b where a.fecha=''' + fechaBD(Fecha) + ''' '
      + ' and a.id_tipodocto = b.id_tipodocto and a.estado is not NULL '
      + vid_turno + filtro_caja
      + ' group by  b.documento';
   PQueryADO(ModuloBD.qSS2, s, 'o', 'CD: Creando Reporte CD historica ');

   t_boletas       := 0;
   t_facturas      := 0;
   t_guias         := 0;
   t_boletas_anul  := 0;
   t_facturas_anul := 0;
   t_guias_anul    := 0;

   while not ModuloBD.qSS2.Eof do begin

      if   UpperCase(copy(ModuloBD.qSS2.FieldByName('docu').asstring, 1, 4)) = 'BOLE'
      then t_boletas := ModuloBD.qSS2.FieldByName('monto').AsFloat + t_boletas;

      if   UpperCase(copy(ModuloBD.qSS2.FieldByName('docu').asstring, 1, 4)) = 'FACT'
      then t_facturas := ModuloBD.qSS2.FieldByName('monto').AsFloat + t_facturas;

      if   UpperCase(copy(ModuloBD.qSS2.FieldByName('docu').asstring, 1, 4)) = 'GUIA'
      then t_guias := ModuloBD.qSS2.FieldByName('monto').AsFloat + t_guias;

      ModuloBD.qSS2.next;

   end;

   if   id_turno <> 0
   then vid_turno := ' and da.id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and da.nombre_caja=''' + nombre_caja + ''' ';

   s := 'select da.monto, da.tipo_documento, td.documento from doctos_anul da, tipo_docto td '
      + 'where da.fecha=''' + fechaBD(Fecha) + ''''
      + ' and da.id_tipodocto=td.id_tipodocto ' + vid_turno + filtro_caja;
   PQueryADO(ModuloBD.qSS2, s, 'o', 'CD: Creando Reporte CD historica ');

   t_boletas_anul  := 0;
   t_facturas_anul := 0;
   t_guias_anul    := 0;

   while not(ModuloBD.qSS2.Eof) do begin

      if   UpperCase(copy(ModuloBD.qSS2.FieldByName('documento').asstring, 1, 4)) = 'BOLE'
      then t_boletas_anul := t_boletas_anul + ModuloBD.qSS2.FieldByName('monto').AsFloat;

      if   UpperCase(copy(ModuloBD.qSS2.FieldByName('documento').asstring, 1, 4)) = 'FACT'
      then t_facturas_anul := t_facturas_anul + ModuloBD.qSS2.FieldByName('monto').AsFloat;

      if   UpperCase(copy(ModuloBD.qSS2.FieldByName('documento').asstring, 1, 4)) = 'GUIA'
      then t_guias_anul := t_guias_anul + ModuloBD.qSS2.FieldByName('monto').AsFloat;

      ModuloBD.qSS2.next;

   end;

   // RESUMEN
   if   id_turno <> 0
   then vid_turno := ' and m.id_turno=' + inttostr(id_turno)
   else vid_turno := '';

   filtro_caja := '';

   if   nombre_caja <> ''
   then filtro_caja := ' and m.nombre_caja = ''' + nombre_caja + ''' ';

   if DATOS_HISTORICOS then begin

      s := 'SELECT sum(monto) as TotalCaja FROM FPago_mesaHist f, Mesahist m where monto>=0 and m.fecha=''' + fechaBD(Fecha) + ''''
         + ' and f.id_mesa=m.id_mesa ' + vid_turno + filtro_caja;

   end
   else begin

      s := 'SELECT sum(monto) as TotalCaja FROM FPago_mesa f, Mesa m where monto>=0 and f.cierre_fiscal=1 and m.cierre_fiscal=1 and f.id_mesa=m.id_mesa '
         + filtro_caja;

   end;

   // REPORTE DE TRANSACCIONES
   application.createform(TFrmRptTranOper, FrmRptTranOper);

   if   USA_TRANSACCIONES_VENTA_OT
   then FiltroTransaccionesOp := '  and t.id_mesa is not null '
   else FiltroTransaccionesOp := '';

   if id_turno <> 0 then begin

      Filtro_TurnoOp := ' and t.turno = ' + inttostr(id_turno);
      FrmRptTranOper.QRL_Turno.caption := inttostr(id_turno);

   end
   else begin

      Filtro_TurnoOp := '';
      FrmRptTranOper.QRL_Turno.caption := 'TODOS';

   end;

   if DATOS_HISTORICOS then begin

      s := 'select t.id_operador, o.nombre, t.observacion, t.fecha, convert(varchar,t.hora_digitado,8) as [hora_digitado], convert(varchar,t.hora,8) as [hora], '
         + 'convert(varchar,m.cerrada,8) as [cerrada] from operador o, tipo_registro r, operador_transaccion t LEFT JOIN mesahist m ON t.ID_MESA=m.ID_MESA '
         + 'where t.id_operador=o.id_operador and  t.id_tipo_registro=r.id_tipo_registro '
         + 'and t.fecha=''' + fechaBD(Fecha) + '''' + Filtro_TurnoOp
         + FiltroTransaccionesOp + ' order by o.id_operador, t.ID_TRANSACCION';

   end
   else begin

      s := 'select t.id_operador, o.nombre, t.observacion, t.fecha, convert(varchar,t.hora_digitado,8) as [hora_digitado], convert(varchar,t.hora,8) as [hora], '
          + 'convert(varchar,m.cerrada,8) as [cerrada] '
          + 'from operador o, tipo_registro r, operador_transaccion t LEFT JOIN mesa m ON t.ID_MESA=m.ID_MESA '
          + 'where t.id_operador=o.id_operador and  t.id_tipo_registro=r.id_tipo_registro '
          + 'and m.cierre_fiscal=1 and t.fecha=''' + fechaBD(Fecha) + ''' '
          + 'order by o.id_operador, t.ID_TRANSACCION';

   end;

   FrmRptTranOper.ADOQuery1.close;
   FrmRptTranOper.ADOQuery1.sql.Clear;
   FrmRptTranOper.ADOQuery1.sql.add(s);
   FrmRptTranOper.ADOQuery1.open;

   if   FrmRptTranOper.ADOQuery1.Eof
   then mesg := mesg + ' Transacciones Operador,';

   FormatSettings.ShortDateFormat := VSDFRPT;

   if   MostrarReporteCierreCaja(mainform.login) = False
   then MOSTRAR_REPORTE_CIERRE_CAJA := False;

   if MOSTRAR_NO_MOSTRAR_CUADRATURA then begin

      if MOSTRAR_REPORTE_CIERRE_CAJA then begin

         if TIPO_CIERRE_GLOBAL = 1 then begin { CIERRE TURNO }

            s := 'select o.id_perfil, p.id_privilegio from operador o INNER JOIN perfil_privilegio p ON o.id_perfil=p.id_perfil '
               + ' where o.id_operador=' + ID_OPERADOR_GLOBAL + ' and p.id_privilegio=220';
            PQueryADO(ModuloBD.qSS2, s, 'o', '');

            if   ModuloBD.qSS2.FieldByName('id_privilegio').asstring <> ''
            then ShowCReport(mainform.qrcompositereport1);

         end;

         if TIPO_CIERRE_GLOBAL = 2 then begin { CIERRE DIARIO }

            s := 'select o.id_perfil, p.id_privilegio from operador o INNER JOIN perfil_privilegio p ON o.id_perfil=p.id_perfil '
               + ' where o.id_operador=' + ID_OPERADOR_GLOBAL + ' and p.id_privilegio=221';
            PQueryADO(ModuloBD.qSS2, s, 'o', '');

            if   ModuloBD.qSS2.FieldByName('id_privilegio').asstring <> ''
            then ShowCReport(mainform.qrcompositereport1);

         end;

      end;

   end
   else begin

      // se agregan validaciones del sistema de mysql. 04/03/2025
      if MOSTRAR_REPORTE_CIERRE_CAJA then begin

         //FrmRptCDiariaHist.Enabled  :=  False;

         ShowCReport(MainForm.QrCompositeReport1);

         //FrmRptCDiariaHist.Enabled  :=  True;

      end;

   end;

   if exporta then begin

      mainform.SaveDialog1.FileName := 'Cuadratura_' + DateToSTr(Fecha);

      if   mainform.SaveDialog1.Execute
      then NombreExportacion := mainform.SaveDialog1.FileName;

      if   not Assigned(mainform.gtQRExportInterface1)
      then mainform.gtQRExportInterface1 := TgtQRExportInterface.Create(nil);

      if   not Assigned(mainform.gtExcelEngine1)
      then mainform.gtExcelEngine1 := TgtExcelEngine.Create(nil);

      // Asignar el motor al exportador
      mainform.gtQRExportInterface1.Engine := mainform.gtExcelEngine1;

      // Configurar el nombre del archivo
      IgtDocumentEngine(mainform.gtQRExportInterface1.Engine).FileName := NombreExportacion;

      mainform.gtExcelEngine1.Preferences.ShowSetupDialog := False;//True;
      mainform.gtQRExportInterface1.DoBeginDoc := False;
      mainform.gtQRExportInterface1.DoEndDoc := False;

      IgtDocumentEngine(mainform.gtQRExportInterface1.Engine).FileName := NombreExportacion;
      IgtDocumentEngine(mainform.gtQRExportInterface1.Engine).BeginDoc;

      try

         mainform.qrcompositereport1.Prepare;
         // 25/02/2025
         mainform.gtQRExportInterface1.Engine.PagesToRender := '2-10';
         mainform.gtQRExportInterface1.RenderDocument(mainform.qrcompositereport1, False);


      except
      end;

      if   Assigned(mainform.gtQRExportInterface1) and Assigned(mainform.gtQRExportInterface1.Engine)
      then IgtDocumentEngine(mainform.gtQRExportInterface1.Engine).EndDoc;

      FreeAndNil(mainform.gtQRExportInterface1);

   end;

   // GENERANDO EL ARCHIVO DE CUADRATURA EN PDF
   if GENERA_CUADRATURA_PDF then begin

      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
      mainform.sd_pdf.FileName := 'Cuadratura_' + DateToSTr(Fecha);

      if   mainform.sd_pdf.Execute
      then NombreExportacion := mainform.sd_pdf.FileName;

      if   not Assigned(mainform.gtQRExportInterface2)
      then mainform.gtQRExportInterface2 := TgtQRExportInterface.Create(nil);

      if   not Assigned(mainform.gtPDFEngine1)
      then mainform.gtPDFEngine1 := TgtPDFEngine.Create(nil);

      // Asignar el motor al exportador
      mainform.gtQRExportInterface2.Engine := mainform.gtPDFEngine1;

      // Configurar el nombre del archivo
      IgtDocumentEngine(mainform.gtQRExportInterface2.Engine).FileName := NombreExportacion;

      mainform.gtPDFEngine1.Preferences.ShowSetupDialog := False;//True;
      mainform.gtQRExportInterface2.DoBeginDoc := False;
      mainform.gtQRExportInterface2.DoEndDoc := False;

      IgtDocumentEngine(mainform.gtQRExportInterface2.Engine).FileName := NombreExportacion;
      IgtDocumentEngine(mainform.gtQRExportInterface2.Engine).BeginDoc;

      try

         mainform.qrcompositereport1.Prepare;
         // 25/02/2025
         mainform.gtQRExportInterface2.Engine.PagesToRender := '2-10';
         mainform.gtQRExportInterface2.RenderDocument(mainform.qrcompositereport1, False);

      except
      end;


      if   Assigned(mainform.gtQRExportInterface2) and Assigned(mainform.gtQRExportInterface2.Engine)
      then IgtDocumentEngine(mainform.gtQRExportInterface2.Engine).EndDoc;

      FreeAndNil(mainform.gtQRExportInterface2);

   end;

   // GENERANDO EL ARCHIVO DE CUADRATURA EN PDF
   if GENERA_ARCHIVO_CUADRATURA then begin

      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
      mainform.gtPDFEngine1.Preferences.ShowSetupDialog := False;
      mainform.gtQRExportInterface2.DoBeginDoc := False;
      mainform.gtQRExportInterface2.DoEndDoc := False;

      IgtDocumentEngine(mainform.gtQRExportInterface2.Engine).FileName := 'CUADRATURA_' + DateToSTr(Fecha) + '.PDF';
      IgtDocumentEngine(mainform.gtQRExportInterface2.Engine).Preferences.OpenAfterCreate := False;
      IgtDocumentEngine(mainform.gtQRExportInterface2.Engine).BeginDoc;

      try

         mainform.qrcompositereport1.Prepare;
         mainform.gtQRExportInterface2.RenderDocument(mainform.qrcompositereport1, False);

      except
      end;

      IgtDocumentEngine(mainform.gtQRExportInterface2.Engine).EndDoc;

   end;

   PreparaConsultaCierreHist := True;

end;

procedure TFrmRptCDiariaHist.FormCreate(Sender: TObject);
begin
  qSS_turno.close;
  qSS_turno.open;

  cbturno.Items.Clear;
  cbturno.Items.add('Todos');

  qSS_turno.First;
  while not qSS_turno.Eof do
  begin
    cbturno.Items.add(inttostr(qSS_turno.FieldByName('ID_Turno').asinteger));
    qSS_turno.next;
  end;

  cbturno.ItemIndex := 0;
end;

procedure TFrmRptCDiariaHist.FormShow(Sender: TObject);
var
  s: string;
begin

  qSS_Caja.close;
  qSS_Caja.sql.Clear;
  qSS_Caja.sql.add('select SUBSTRING(DOCUMENTO,8,50) as NOMBRE from tipo_docto where upper(documento) LIKE ''BOLETA%''');
  qSS_Caja.open;

  cb_caja.Items.add('TODAS');
  while not(qSS_Caja.Eof) do
  begin
    cb_caja.Items.add(qSS_Caja.FieldByName('nombre').asstring);

    qSS_Caja.next;
  end;

  cb_caja.ItemIndex := 0;

  FormatSettings.ShortDateFormat:='dd-mm-yyyy';

  s:='select diafiscal from conf_sistema';
  PQueryADO(ModuloBD.qSS1,s,'o','');

  Fecha.date:=ModuloBD.qSS1.FieldByName('diafiscal').AsDateTime;

end;

end.
