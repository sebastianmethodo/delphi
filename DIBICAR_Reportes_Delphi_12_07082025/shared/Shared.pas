unit Shared;

interface

uses
   Windows, Messages, System.SysUtils, System.Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, DMBD, quickrpt,
   Printers, mask, Db, Math, ufrmutilitarios, numwords, numw, filectrl, WinApi.Winsock, StrUtils, Data.Win.ADODB,
   System.Win.ComObj, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
   FireDAC.Phys.Intf, FireDAC.Phys.MySQLWrapper, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
   FireDAC.Comp.Client;


type
   ActualizaCPPArtElaborados = record
      id_articulo: integer;
      cantidad: real;
      cpp_actual: real;
      recetaxinv: real;
      porcionamiento: real;
   end;

   TProdConv = record
      uid: integer;
      descripcion: string;
      Precio1, Precio2, Precio3: real;
      FamReq: integer;
      ProdFamReq, ClaseProducto: integer;

   end;

   TCliente = record
      id_cliente: integer;
      NroTarjeta: string;
      empleado, empresa, msg: string;
      bloqEmpleado, BloqEmpresa: boolean;
      Producto: array [1 .. 5] of TProdConv;
   end;

   ChRest = record
      codigo: string;
      ano: string;
      vigenciaini, vigenciafin: string;
      nroticket: string;
      valorticket: longint;
      reservado, dv: integer;
   end;

   // DECLARACION DE PROCEDIMIENTOS
   procedure SetFormats;
   function FechaCh(Fecha: TDAtetime): string;
   function Fechabd(Fecha: TDAtetime): string;
   function isRut(rut, dv: integer): boolean;
   function MontoPalabras(TOT: real): String;
   function isnumber(s: string): boolean;
   function s2sn(s: String): String;
   function stn(s: string): real;
   function DiaFiscalCory: string;
   Procedure SetDocto_cliente(id_cliente, id_mesa, id_tipoDocto, Ndocto: integer; Monto: real);
   function FnSaldoArt(id_articulo: integer): real;
   function FnSaldoArtid_mov(id_articulo, id_mov: integer): real;
   function FnCostoActualArt(id_articulo: integer): real;
   Procedure PConsumoArt(borigen, id_centroIngreso, mov, id_mov, id_articulo: integer; cant: real; Tipo: String);
   Procedure PMovArtBodega(borigen, bdestino, id_articulo: integer; cant: real);
   Procedure PMovSubrecetaBodega(borigen, bdestino, id_subreceta: integer; cant: real);
   Procedure PDetMovArt(borigen, id_centroIngreso, mov, id_mov, id_articulo: integer; cant: real);
   Procedure PActMovArt(borigen, id_centroIngreso, mov, id_mov, id_articulo: integer; cant, enstock: real);
   Procedure LogTransaccion(id_operador, id_tipoRegistro: integer; glosa: string; id_mesa, id_producto, id_turno: integer);
   Procedure FileCopy(Const sourcefilename, targetfilename: String);
   function FnSaldoArtBod(id_articulo, id_bodega: integer): real;
   function CalculaCPP(id_articulo: integer; cant, punit: real): real;
   function CalculaCPPElaborado(id_articulo: integer; cant, punit: real): real;
   function CostoAnteriorArtElaborado(id_mov, id_receta, id_articulo: integer): real;
   function StockOculto(id_articulo: integer): real;
   function FnCostoPromArtInv(id_articulo: integer): real;
   function RecalculaCPP(id_articulo: integer; id_mov: integer): real;
   function RecalculaElaboradosCPP(id_articulo: integer; id_mov: integer): real;
   function VerificaNotaAjuste(id_articulo: integer; id_mov: integer): boolean;
   function FnActualizaStockDespuesDeRecalculo(id_articulo: integer; SReal: real): real;
   function PreparaImpDocto(id_mesa, id_tipoDocto: integer): integer;
   Procedure ShowReport(Rpt: TQuickRep);
   Procedure ShowCReport(Rpt: TQRCompositeReport);
   function ImprimeDocto(id_cliente, id_docto, Ndoc, NRows, invitados, id_mesa, Nmesa: integer; Consumo: real; Comentario: string): boolean;
   function ImprimeDoctoGuiaTransferencia(id_cliente, id_docto, Ndoc, NRows, invitados, id_mesa, Nmesa: integer; Consumo: real; Comentario: string) : boolean;
   function PreparaImpGuiaTR(id_tipopago, id_tipoDocto, id_mesa: integer): integer;
   function PreparaGuiaDev(id_mesa, id_transferencia, id_tipoDocto : integer): integer;
   function PreparaGuiaElectronica(id_mesa, id_transferencia, id_tipoDocto: integer; Folio: string): integer;
   function DiaFiscalBD: string;
   function DiaFiscalR: string;
   function LocalPrintIdx(vPrinter: string): integer;
   procedure LlenarCombo(Combo: TComboBox; table, campo: string);
   function DtoS(Date: TDate): string;
   function CheckRut(rut: string): boolean;
   function cod_ChRest(codigo: string): ChRest;
   function cod_sodexho(codigo: string): ChRest;
   function GetCorrelativoDocto(id_docto: integer): integer;
   Procedure SetCorrelativo(var id_tipoDocto, Ndoc: integer);
   function PQueryADO(var query: TADOQuery; sql: string; Tipo: char; enCasodeError: string): boolean;
   function Text2BD(s, Dato: String): String;
   function N2BD(number: real): string;
   function e2bd(s: String): String;
   function nUnidInvArt(id_articulo: integer): string;
   function isBDIntegra: boolean;
   function UnidRec2Inv(id_articulo: integer): real;
   function FnSaldoArtBodId_mov(id_articulo, id_bodega, id_mov: integer): real;
   function FnCostoActualArtid_mov(id_articulo, id_mov: integer): real;
   function FnId_movCP: integer;
   Procedure NotaAjusteArt(vBOrigen, vBDestino: string; borigen, id_centroIngreso, mov, id_mov, id_articulo: integer; cant, pUnitcompra: real; nac: integer);
   Procedure SetSaldoArtBodega(borigen, id_articulo: integer; cant: real);
   Procedure Costomedio2art(id_articulo: integer; cpp: real);
   function TienePrivilegio(id_operador, id_privilegio: integer): boolean;
   function FnSelectTurno: integer;
   function FnIniciaTurno: integer;
   function FnCierraTurno: boolean;
   function FnNuevoIdCierre: longint;
   Procedure PMovArtBodegaND(borigen, bdestino, id_articulo: integer; cant: real);
   procedure SetParametros;
   Procedure AgregaAStockBodega(articulo: string; cantidad: real);
   Procedure AgregaAStockBodegaBodega(articulo: string; cantidad: real; id_bodega: string);
   // usar cantidad en unidades de inventario, usa bodega señalada
   Procedure SumaStockBodega(articulo: string; bodega: string; cantidad: real);
   // usar cantidad en unidades de inventario
   procedure RebajaStockBodega(articulo: integer; bodega: integer; cantidad: real);
   Procedure ActualizaStockBodega(articulo: string; bodega: string; cantidad: real);
   function StrOKorNull(cadena: string): string;
   function ImprimeDirecto(port, Data: String): boolean;
   function AlinearTexto(alineacion, largo: integer; texto: string): string;
   // alineacion: 0=izquierda  1=derecha
   function EasyPos_Caducado: boolean;
   function PuedeEditarDocumento(login: string): boolean;
   function MostrarReporteCierreCaja(login: string): boolean;
   function FnInvXCompArt(id_articulo: integer): real;
   function FnImp2Art(id_articulo: integer): real;
   function RoundN(X: Extended): Extended;
   function GetIP(var HostName, IPaddr, WSAErr: string): boolean;
   function FnExistenFacturas: integer;
   function FnIdFactura: integer;
   function FnExistenTransferencias: integer;
   function FnIdTransferencia: integer;
   function FnExistenCD: integer;
   function FnIdCD: integer;
   function FnExistenNC: integer;
   function FnIdNC: integer;
   function FnExistenProducciones: integer;
   function FnIdProduccion: integer;
   function FnExistenGuias: integer;
   function FnIdGuia: integer;
   function FnBuscaUnidad(id_articulo: integer): string;
   function FnBuscaNombre(id_articulo: integer): string;
   function FnCostoProducto(id_producto: integer): real;
   procedure LiberarMemoria;
   Procedure ActualizaFoliosAsi;
   function RevisaFoliosOK(nFolio, Tipo: integer; Caja: string): integer;
   function NombreDoctoElectronico(rut, Tipo, NUMFOLIO: string): string;
   function Brush(Kind: byte; const s: string; n: byte): string;
   function LBrush(const s: string; n: byte): string;
   function RBrush(const s: string; n: byte): string;
   function CBrush(const s: string; n: byte): string;
   function Fill(const c: char; n: integer): string;
   function NombrePC: string;
   function StreamToString(Stream: TStream): String;
   function DevuelveDia(i: integer): string;
   function CenterString(aStr: String; Len: integer): String;
   function HoraDB(hora: string): string;
   procedure ActualizaCostosRebajesEventos;
   procedure ActualizaNotaCreditoOperador;
   procedure ActualizaConsumoDirectos;
   procedure ActualizaTransferencias;
   procedure ActualizaCostosEventos;
   function SumarColumnaEntera(MemTable: TADOQuery; const NombreColumna: variant) : real;
   function RestarColumnaEntera(MemTable : TFDDataSet; const NombreColumna1 : string; const NombreColumna2 : string) : real;

var

   UltimoCPP, CPPRecalculado, PrecioUnitario, cantidad, TotalStock, CPPSinRecalculo, Imp2, CantComprada, StockAntes,
   StockRecalculado, gIVA, iva, VALOR_TIPO_CAMBIO, PRINTCTAGRUPO : real;

   VSDFBD, VSDFRPT, NSERVIDOR, LOGIN_USUARIO, NOMBRE_USUARIO, LOCALETIQUETA, COMPUTERNAME, Caja, TIPO_EASYPOS, Host, IP,
   Err, PC_NAME, NOMBRE_HOST, ABREV_MONEDA_EXTRANJERA, NOMBRE_SERVIDOR, ConnectionString, CARPETA_DOCTO_ELECTRONICO,
   RESOLUCION_SII, URL_CONSULTA_BOLETA, ID_OPERADOR_GLOBAL, URL_CODIGO_QR, ID_LOCAL_SCOTIAPUNTOS, URL_SERVICIO, RUTA_LECTOR,
   URL_FACTURADOR_ACEPTA, DiaFiscal, URL_API_FUNCIONARIOS, PIE_METHODO : string;

   MotorBD, TIPOCOSTEO, MESES_DETMOVART, CANTIDAD_DECIMALES, COSTO_DECIMALES, PORCENTAJE_DECIMALES, PRECIERRE,
   VersionEasyPOS, VersionSW, MARGEN_TOP, TIPO_CIERRE_GLOBAL, FACTURADOR_ELECTRONICO, ID_TURNO_CUADRATURA,
   NUMERO_FOLIO_DIARIO_TURNO, ID_OPERADOR_CIERRE, NUMERO_FOLIO_RANCHO, NUMERO_DIAS_CIERRE : integer;

   vClientes: array [1 .. 1500] of TCliente;

   ACTUALIZA_ELABORADOS: array [0 .. 500] of ActualizaCPPArtElaborados;

   arch: textfile;

   PUEDE_EDITAR, MOSTRAR_REPORTE_CIERRE_CAJA, USAR_ULTPRECIO, USAR_INVPARCIAL, ARQUEO_CAJA, CIERRE_SIMPLE, USAR_DECIMALES, MULTIPLES_CAJAS,
   USA_BALANZA, USA_BODEGA_COMPRA, CAMBIA_PRECIO, MANTIENE_PRECIO_CPP, ULTPRECIOGUIATRANSFERENCIA, USA_WEBSERVICE, VersionOk, MUESTRA_ALARMA,
   TABLA_CONSTANTE1_ACTUALIZADA, TABLA_CONSTANTE2_ACTUALIZADA, TABLA_CONSTANTE3_ACTUALIZADA, USA_SINCRONIZADOR, MUESTRA_ALARMA_VENCIMIENTO,
   NuevoId, USA_BODEGA_EXTERNA, USA_REPORTES_X_MAIL, USA_BIOMETRICO, LOGEO, USA_CENTRO_COSTO_FAMILIA, MANDA_MENSAJE, GENERA_ARCHIVO_CUADRATURA,
   GENERA_CUADRATURA_PDF, USA_EASYCLOUD, USA_MULTIUSUARIO, USA_MONITOR_COCINA, USA_BOLETA_ELECTRONICA, USA_FACTURA_ELECTRONICA, USA_GUIA_ELECTRONICA,
   USA_TRANSACCIONES_VENTA_OT, USA_VISUALIZADOR_COMANDAS, MOSTRAR_NO_MOSTRAR_CUADRATURA, USA_ACCESORIOS_DELY, USA_PROPINA_EFECTIVO,
   MUESTRA_RPT_PROPINA_EFECTIVO, USA_SCOTIAPUNTOS, SALTA_ESTADO_MESA, CREACION_ARTICULOS_DOC, USA_BIOMETRICO_NUEVO, FLAG_BIOMETRICO, APAGA_PDV,
   USA_PROPINA_COMPANIA, USA_REPORTE_CUADRATURA, ENVIA_RPT_CRUDO, USA_CIERRE_PERIODO_SIN_CD, USA_CIERRE_CI, USA_HR_ENVIO, NO_USA_RESTA_EFECTIVO,
   USA_CIERRE_PERIODO_ESTABLO, USA_PAUSA_INVENTARIO, NO_HACER_REBAJES_VENTA, USA_CIERRE_DIA_FISCAL, USA_SUMA_PROPINA_EFECTIVO,
   USA_CUADRO_RESUMEN_CUADRATURA, TRASPASO_HISTORICOS, DATOS_HISTORICOS, USA_NUEVO_REPORTE_CUADRATURA, USA_COSTO_TEORICO, SUBE_RECAUDACION_ARQUEO,
   USA_FECHA_SISTEMA, USA_RANCHOS_AVANZADO, PCTADEFAULT, ELIMINAR_DECIMALES_COMANDA_PRECTA, USA_TITULO_PRECUENTA_ALCIERRE, PRECUENTA_FINAL,
   USA_PRECUENTAS_SIN_VALOR, PCTAPRECIOCERO, CUENTA_AGRUPADA, SEPARA_PEDIDO_HAPPY_HOUR, USA_RESALTA_TOTAL_PRCTA, USA_PROPINA_TOTALDESCUENTO,
   PAGO_RANCHO, USA_NO_REALIZAR_CP_MAS_1VEZ, CANCELA_CIERRE_DIARIO_TURNO, USA_DETALLE_CUADRATURA_DIEGO_PIZZA : boolean; PIE_FIRMA_CARABINEROS,
   PIE_FIRMA_FACH : boolean;

const
   BDPARADOX = 1;
   BDMYSQL = 2;
   CPM = 1;
   cpp = 2;
   CLIFO = 3;
   TMA_CIERRE = 0;
   TMA_FACTURA = 1;
   TMA_GUIA = 4;
   TMA_REBAJE = 10;
   TMA_PRODUCCION = 21;
   TRANSFERENCIA = 2;
   TMA_CONSUMO_DIRECTO = 3;

   // GENERALES
   NOTA_CREDITO = 0;
   NOTA_DEBITO = 1;
   NOTA_AJUSTE = 8;
   // SUBCLASIFICACIONES
   NOTA_CREDITO_CANT = 5;
   NOTA_CREDITO_PREC = 6;
   NOTA_DEBITO_CANT = 11;
   NOTA_DEBITO_PREC = 7;
   NOTA_AJUSTE_CANT = 8;
   NOTA_AJUSTE_PREC = 12;

implementation

function HoraDB(hora: string): string;
var
   ArregloHora: array [0 .. 2] of string;
   i, j: integer;
begin
   i := 1;
   j := 0;
   while i <= Length(hora) do
   begin
      if copy(hora, i, 1) <> ':' then
         ArregloHora[j] := ArregloHora[j] + Trim(copy(hora, i, 1))
      else
         j := j + 1;

      i := i + 1;
   end;

   for i := 0 to 2 do
      if Length(Trim(ArregloHora[i])) = 1 then
         ArregloHora[i] := '0' + Trim(ArregloHora[i]);

   HoraDB := ArregloHora[0] + ':' + ArregloHora[1] + ':' + ArregloHora[2];
end;

function CenterString(aStr: String; Len: integer): String;
var
   posStr: integer;
begin
   if Length(aStr) > Len then
      Result := copy(aStr, 1, Len)
   else
   begin
      posStr := (Len - Length(aStr)) div 2;
      Result := Format('%*s', [Len, aStr + Format('%-*s', [posStr, ''])]);
   end;
end;

function StreamToString(Stream: TStream): String;
begin
   with TStringStream.Create('') do
      try
         CopyFrom(Stream, Stream.Size - Stream.Position);
         Result := DataString;
      finally
         Free;
      end;
end;

function DevuelveDia(i: integer): string;
begin
   case i of
      1:
         DevuelveDia := 'dom';
      2:
         DevuelveDia := 'lun';
      3:
         DevuelveDia := 'mar';
      4:
         DevuelveDia := 'mie';
      5:
         DevuelveDia := 'jue';
      6:
         DevuelveDia := 'vie';
      7:
         DevuelveDia := 'sab';
   end;
end;

function PQueryADO(var query: TADOQuery; sql: string; Tipo: char; enCasodeError: string): boolean;
var

   arch: textfile;
   q: TADOQuery;
   s: string;

begin

   query.sql.Clear;
   query.sql.Add(sql);
   PQueryADO := true;

   try

      if Tipo = 'o' then
         query.Open;
      if Tipo = 'e' then
         query.ExecSQL;

   except

      on E: EOleException do
      begin

         AssignFile(arch, 'vigilante.txt');
            {$I-}
         append(arch);
            {$I+}

         if   IOResult <> 0
         then Rewrite(arch);

         Writeln(arch, '************************************************');
         Writeln(arch, 'Fecha: ' + DateTimeToStr(Now));
         Writeln(arch, 'Nombre Query: ' + query.name);
         Writeln(arch, 'Sentencia: ' + sql);
         Writeln(arch, '');
         Writeln(arch, 'Mensaje Error: ');
         Writeln(arch, E.message);
         Writeln(arch, '');
         Writeln(arch, 'Acción Realizada: ' + enCasodeError);
         Writeln(arch, '************************************************');
         Writeln(arch, '');

         CloseFile(arch);

         PQueryADO := false;

      end;

   end;

end;


// Código para sumar una columna entera en una TFDMemTable

function SumarColumnaEntera(MemTable: TADOQuery; const NombreColumna: variant) : real;
begin

   Result := 0;

   MemTable.First;

   while not MemTable.Eof do begin

      Result := Result + MemTable.FieldByName(NombreColumna).Value;

      MemTable.Next;

   end;

end;


// Código para restar una columna entera en una TFDMemTable

function RestarColumnaEntera(MemTable : TFDDataSet; const NombreColumna1 : string; const NombreColumna2 : string) : real;
var
   i: Integer;
begin

   Result := 0;

   MemTable.First;

   while not MemTable.Eof do begin

      Result := Result - (MemTable.FieldByName(NombreColumna1).AsFloat - MemTable.FieldByName(NombreColumna2).AsFloat) ;

      MemTable.Next;

   end;

end;


procedure ActualizaNotaCreditoOperador;
var

   s, IdOpNC : string;

begin

   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   s := 'select id_notacredito, id_operador, nc_fecha, nc_ndocto from nota_credito where id_operador is NULL or id_operador=0';
   PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

   while not(ModuloBD.qSS_Source.Eof) do
   begin

      if   ModuloBD.qSS_Source.fieldbyname('id_operador').asString = ''
      then begin

         s := 'select id_operador from operador_transaccion '
             +'where fecha='''+Fechabd(ModuloBD.qSS_Source.fieldbyname('nc_fecha').asDateTime)+''' '
             +' and id_tipo_registro=14 and n_registro='+ModuloBD.qSS_Source.fieldbyname('nc_ndocto').asString;
         PQueryADO(ModuloBD.qSS_Target, s, 'o', '');

         if   ModuloBD.qSS_Target.fieldbyname('id_operador').asString = ''
         then IdOpNC := '1'
         else IdOpNC := ModuloBD.qSS_Target.fieldbyname('id_operador').asString;

         s := 'update nota_credito set id_operador='+IdOpNC
             +' where id_notacredito='+ModuloBD.qSS_Source.fieldbyname('id_notacredito').asString;
         PQueryADO(ModuloBD.qSS_Target, s, 'e', '');

      end;

      ModuloBD.qSS_Source.Next;

   end;

   s := 'select id_notacredito, id_operador, nc_fecha, nc_ndocto from nota_credito_hist where id_operador is NULL or id_operador=0';
   PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

   while not(ModuloBD.qSS_Source.Eof) do
   begin

      if   ModuloBD.qSS_Source.fieldbyname('id_operador').asString = ''
      then begin

         s := 'select id_operador from operador_transaccion '
             +'where fecha='''+Fechabd(ModuloBD.qSS_Source.fieldbyname('nc_fecha').asDateTime)+''' '
             +' and id_tipo_registro=14 and n_registro='+ModuloBD.qSS_Source.fieldbyname('nc_ndocto').asString;
         PQueryADO(ModuloBD.qSS_Target, s, 'o', '');

         if   ModuloBD.qSS_Target.fieldbyname('id_operador').asString = ''
         then IdOpNC := '1'
         else IdOpNC := ModuloBD.qSS_Target.fieldbyname('id_operador').asString;

         s := 'update nota_credito_hist set id_operador=' + IdOpNC
             +' where id_notacredito='+ModuloBD.qSS_Source.fieldbyname('id_notacredito').asString;
         PQueryADO(ModuloBD.qSS_Target, s, 'e', '');

      end;

      ModuloBD.qSS_Source.Next;

   end;

end;

procedure ActualizaConsumoDirectos;
var

   s, IdOperador, HoraCD: string;

begin

   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   s := 'select id_consumodirecto, id_mov from consumo_directo where id_operador is null or id_operador=0';
   PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

   while not(ModuloBD.qSS_Source.Eof) do
   begin

      s := 'select id_operador, convert(varchar,hora,8) as [hora] from operador_transaccion where n_registro='
          +ModuloBD.qSS_Source.fieldbyname('id_mov').asString
          +' and (id_tipo_registro=42 or id_tipo_registro=43)';
      PQueryADO(ModuloBD.qSS_Target, s, 'o', '');

      IdOperador := ModuloBD.qSS_Target.fieldbyname('id_operador').asString;
      HoraCD     := ModuloBD.qSS_Target.fieldbyname('hora').asString;

      if   (IdOperador <> '') and (HoraCD <> '')
      then begin

         s := 'update consumo_directo set id_operador=' + IdOperador
             +', hora=''' + HoraCD + ''' '
             +' where id_consumodirecto='+ModuloBD.qSS_Source.fieldbyname('id_consumodirecto').asString;
         PQueryADO(ModuloBD.qSS_Target, s, 'e', '');

      end;

      ModuloBD.qSS_Source.Next;

   end;

   s := 'select id_consumodirecto, id_mov from consumo_directo_hist where id_operador is null or id_operador=0';
   PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

   while not(ModuloBD.qSS_Source.Eof) do
   begin

      s := 'select id_operador, convert(varchar,hora,8) as [hora] from operador_transaccion where n_registro='
          +ModuloBD.qSS_Source.fieldbyname('id_mov').asString
          +' and (id_tipo_registro=42 or id_tipo_registro=43)';
      PQueryADO(ModuloBD.qSS_Target, s, 'o', '');

      IdOperador := ModuloBD.qSS_Target.fieldbyname('id_operador').asString;
      HoraCD     := ModuloBD.qSS_Target.fieldbyname('hora').asString;

      if   (IdOperador <> '') and (HoraCD <> '')
      then begin

         s := 'update consumo_directo_hist set id_operador=' + IdOperador
             +', hora=''' + HoraCD + ''' '
             +' where id_consumodirecto='+ModuloBD.qSS_Source.fieldbyname('id_consumodirecto').asString;
         PQueryADO(ModuloBD.qSS_Target, s, 'e', '');

      end;

      ModuloBD.qSS_Source.Next;

   end;
end;

procedure ActualizaCostosEventos;
var

   s, IdEvento: string;

   CostoReceta, IvaCostoArt, CostoArt, TotalCosto, cant, Margen, TotalVTA: real;

begin

   s := 'select v.id, v.id_producto, v.cantidad, v.total, v.costo, v.total_costo, v.margen, v.id_mov, p.ID_RECETA '
       +'from ventahist_eventos v inner join producto p on v.ID_PRODUCTO=p.ID_PRODUCTO '
       +'where v.ACTUALIZA_COSTO=0 and v.id_mov is not null';

   PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

   while not(ModuloBD.qSS_Source.Eof) do
   begin

      IdEvento := ModuloBD.qSS_Source.fieldbyname('id').asString;
      TotalVTA := ModuloBD.qSS_Source.fieldbyname('total').AsFloat;
      cant     := ModuloBD.qSS_Source.fieldbyname('cantidad').AsFloat;

      s := 'select count(d.id_articulo) as cuantos, d.id_articulo, d.costounit, a.impuesto2 '
          +'from detmovart d inner join receta_ingrediente r on d.id_articulo=r.id_articulo '
          +'inner join articulo a on d.ID_articulo=a.ID_ARTICULO '
          +'where d.id_mov=' + ModuloBD.qSS_Source.fieldbyname('id_mov').asString
          +' and r.ID_RECETA=' + ModuloBD.qSS_Source.fieldbyname('id_receta').asString
          +' group by  d.id_articulo, d.costounit, a.impuesto2';

      PQueryADO(ModuloBD.qSS_Target, s, 'o', '');

      CostoReceta := 0;

      while not(ModuloBD.qSS_Target.Eof) do
      begin

         IvaCostoArt := (ModuloBD.qSS_Target.fieldbyname('costounit').AsFloat /
                        (1 + (ModuloBD.qSS_Target.fieldbyname('impuesto2').AsFloat / 100))) * 0.19;

         CostoArt    := IvaCostoArt + ModuloBD.qSS_Target.fieldbyname('costounit').AsFloat;

         CostoReceta := CostoReceta + CostoArt;

         ModuloBD.qSS_Target.Next

      end;

      TotalCosto := CostoReceta * cant;
      Margen     := TotalVTA - TotalCosto;

      s := 'update ventahist_eventos set costo=' + FloatToStr(CostoReceta)
          +',total_costo=' + FloatToStr(TotalCosto)
          +',margen=' + FloatToStr(Margen)
          +',actualiza_costo=1 where id=' + IdEvento;

      PQueryADO(ModuloBD.qSS_Target, s, 'e', '');

      ModuloBD.qSS_Source.Next;

   end;

end;

procedure ActualizaTransferencias;
var
   s: string;
   IdOperador, HoraTR: string;
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   s := 'select id_transferencia from transferencia where id_operador is null or id_operador=0';
   PQueryADO(ModuloBD.qSS_Source, s, 'o', '');
   while Not(ModuloBD.qSS_Source.Eof) do
   begin
      s := 'select id_operador, convert(varchar,hora,8) as [hora] from operador_transaccion where n_registro='
       + ModuloBD.qSS_Source.fieldbyname('id_transferencia').asString +
       ' and id_tipo_registro=17';
      PQueryADO(ModuloBD.qSS_Target, s, 'o', '');
      IdOperador := ModuloBD.qSS_Target.fieldbyname('id_operador').asString;
      HoraTR := ModuloBD.qSS_Target.fieldbyname('hora').asString;

      s := 'update transferencia set id_operador=' + IdOperador + ', hora=''' +
       HoraTR + ''' ' + ' where id_transferencia=' +
       ModuloBD.qSS_Source.fieldbyname('id_transferencia').asString;
      PQueryADO(ModuloBD.qSS_Target, s, 'e', '');

      ModuloBD.qSS_Source.Next;
   end;

   s := 'select id_transferencia from transferenciahist where id_operador is null or id_operador=0';
   PQueryADO(ModuloBD.qSS_Source, s, 'o', '');
   while Not(ModuloBD.qSS_Source.Eof) do
   begin
      s := 'select id_operador, convert(varchar,hora,8) as [hora] from operador_transaccion where n_registro='
       + ModuloBD.qSS_Source.fieldbyname('id_transferencia').asString +
       ' and id_tipo_registro=17';
      PQueryADO(ModuloBD.qSS_Target, s, 'o', '');
      IdOperador := ModuloBD.qSS_Target.fieldbyname('id_operador').asString;
      HoraTR := ModuloBD.qSS_Target.fieldbyname('hora').asString;

      s := 'update transferenciahist set id_operador=' + IdOperador +
       ', hora=''' + HoraTR + ''' ' + ' where id_transferencia=' +
       ModuloBD.qSS_Source.fieldbyname('id_transferencia').asString;
      PQueryADO(ModuloBD.qSS_Target, s, 'e', '');

      ModuloBD.qSS_Source.Next;
   end;
end;

procedure ActualizaCostosRebajesEventos;
var
   s: string;
   IdArticulo: string;
   IdMov, IdMovAnt, IdDetmovart: string;
   Fecha: string;
   PrecioUnitAnt, CostoUnit: real;
   IdPeriodoAnt: integer;
begin
   s := 'select max(id_mov) as id_mov from periodo';
   PQueryADO(ModuloBD.qSS1, s, 'o', '');
   IdMov := ModuloBD.qSS1.fieldbyname('id_mov').asString;

   if IdMov <> '' then
   begin
      s := 'select m.fecha, d.id_mov, d.id_articulo, d.id_detmovart, d.costounit from movart m, detmovart d '
       + 'where m.id_mov>' + IdMov +
       ' and  m.id_mov=d.id_mov and m.tipo=86 and d.costounit=0 ' +
       'order by d.id_detmovart';
      PQueryADO(ModuloBD.qSS1, s, 'o', '');
      while Not(ModuloBD.qSS1.Eof) do
      begin
         IdMovAnt := ModuloBD.qSS1.fieldbyname('id_mov').asString;
         IdArticulo := ModuloBD.qSS1.fieldbyname('id_articulo').asString;
         IdDetmovart := ModuloBD.qSS1.fieldbyname('id_detmovart').asString;
         Fecha := ModuloBD.qSS1.fieldbyname('fecha').asString;

         s := 'select top 1 id_articulo, costounit, preciounit from detmovart where id_mov<'
          + IdMovAnt + ' and id_articulo=' + IdArticulo +
          ' and costounit>0 order by id_detmovart desc';
         PQueryADO(ModuloBD.qSS2, s, 'o', '');

         if ModuloBD.qSS2.fieldbyname('preciounit').asString = '' then
            PrecioUnitAnt := 0
         else
            PrecioUnitAnt := ModuloBD.qSS2.fieldbyname('preciounit').AsFloat;

         if ModuloBD.qSS2.fieldbyname('costounit').asString = '' then
            CostoUnit := 0
         else
            CostoUnit := ModuloBD.qSS2.fieldbyname('costounit').AsFloat;

         s := 'update detmovart set preciounit=' + FloatToStr(PrecioUnitAnt) +
          ', costounitant=' + FloatToStr(CostoUnit) + ', costounit=' +
          FloatToStr(CostoUnit) + ' where id_detmovart=' + IdDetmovart;
         PQueryADO(ModuloBD.qSS2, s, 'e', '');

         ModuloBD.qSS1.Next;
      end;
   end;
end;

function NombrePC: string;
const
   LARGO_MAXIMO = 50;
var
   buffer: Array [0 .. LARGO_MAXIMO + 1] of char;
   largo: Cardinal;
begin
   largo := LARGO_MAXIMO + 1;
   NombrePC := '';
   If GetComputerName(buffer, largo) then
      NombrePC := buffer;
end;

function Brush(Kind: byte; const s: string; n: byte): string;
var
   i, k: byte;
begin
   Result := s;
   Result := Trim(Result);
   Result := copy(Result, 1, n);
   case Kind of
      0:
         while Length(Result) < n do
            Result := ' ' + Result;
      1:
         while Length(Result) < n do
            Result := Result + ' ';
      2:
         begin
            k := n - Length(Result);
            if k <= 0 then
               Exit;
            for i := 1 to k div 2 do
               Result := ' ' + Result;
            for i := 1 to (k div 2) + (k mod 2) do
               Result := Result + ' ';
         end;
   end;
end;

function FnCostoProducto(id_producto: integer): real;
var
   s: string;
begin
   s := 'select r.costoporcion ' +
    'from producto p, receta r where p.id_receta=r.id_receta and p.id_producto='
    + IntToStr(id_producto);
   PQueryADO(ModuloBD.qSS4, s, 'o', '');

   if ModuloBD.qSS4.fieldbyname('costoporcion').asString = '' then
      FnCostoProducto := 0
   else
      FnCostoProducto := ModuloBD.qSS4.fieldbyname('costoporcion').AsFloat;
end;

function LBrush(const s: string; n: byte): string;
begin
   Result := Brush(1, s, n);
end;

function RBrush(const s: string; n: byte): string;
begin
   Result := Brush(0, s, n);
end;

function CBrush(const s: string; n: byte): string;
begin
   Result := Brush(2, s, n);
end;

function Fill(const c: char; n: integer): string;
begin
   Result := '';
   while Length(Result) < n do
      Result := Result + c
end;

Procedure ActualizaFoliosAsi;
var
   s: string;
   Archivo: TSearchRec;
   Directorio, NombreArchivo: string;
   Resultado: integer;
   rut, Tipo, IniFolio, FinFolio: integer;
   RangoAsignado: integer;
   TipoDocto: string;
begin
   if FACTURADOR_ELECTRONICO = 1 then
      Directorio := IncludeTrailingBackslash('C:\suite\config\caf')
   else if FACTURADOR_ELECTRONICO = 2 then
      Directorio := IncludeTrailingBackslash('C:\FoliosAcepta\caf');

   Resultado := FindFirst(Directorio + '*.asi', faAnyFile, Archivo);
   while (Resultado = 0) do
   begin
      // ¿Ha encontrado un archivo y no es un directorio?
      if (Archivo.Attr and faArchive = faArchive) and
       (Archivo.Attr and faDirectory <> faDirectory) then
      begin
         NombreArchivo := Archivo.name;
         rut := StrToInt(copy(NombreArchivo, 2, 9));
         Tipo := StrToInt(copy(NombreArchivo, 12, 3));
         IniFolio := StrToInt(copy(NombreArchivo, 17, 10));
         FinFolio := StrToInt(copy(NombreArchivo, 29, 10));
         RangoAsignado := FinFolio - IniFolio;

         s := 'select rut_docto_electronico from conf_sistema where rut_docto_electronico = '
          + IntToStr(rut);
         PQueryADO(ModuloBD.qSS, s, 'o', '');
         if ModuloBD.qSS.fieldbyname('rut_docto_electronico').asString <> ''
         then
         begin
            case Tipo of
               33:
                  TipoDocto := 'FACTURA';
               39:
                  TipoDocto := 'BOLETA';
               52:
                  TipoDocto := 'GUIA';
               61:
                  TipoDocto := 'NOTA CREDITO';
            else
               TipoDocto := '';
            end;

            {
              Modificado 12/02/2016
              By Alex
            }
            s := 'update doctos_electronicos set maximo=' + IntToStr(FinFolio) +
             ', inicio_folio=' + IntToStr(IniFolio) + ', fin_folio=' +
             IntToStr(FinFolio) + ', rango_asignado=' + IntToStr(RangoAsignado)
             + ' where upper(nombre_caja)=''' + NombrePC +
             ''' and upper(nombre)=''' + TipoDocto + '''';
            PQueryADO(ModuloBD.qSS, s, 'e', '');
         end;
      end;

      Resultado := FindNext(Archivo);
   end;
end;

function NombreDoctoElectronico(rut, Tipo, NUMFOLIO: string): string;
begin
   rut := AnsiRightStr('000000000' + rut, 9);
   Tipo := AnsiRightStr('000' + Tipo, 3);
   NUMFOLIO := AnsiRightStr('0000000000' + NUMFOLIO, 10);

   NombreDoctoElectronico := 'E' + rut + 'T' + Tipo + 'F' + NUMFOLIO;
end;

function RevisaFoliosOK(nFolio, Tipo: integer; Caja: string): integer;
var
   s, TipoDocto: string;
   Maximo: integer;
   Porcentaje: real;
begin
   case Tipo of
      33:
         TipoDocto := 'FACTURA';
      39:
         TipoDocto := 'BOLETA';
      52:
         TipoDocto := 'GUIA';
      61:
         TipoDocto := 'NOTA CREDITO';
   end;

   s := 'select maximo from doctos_electronicos where upper(nombre)=''' +
    TipoDocto + ''' ' + ' and upper(nombre_caja)=''' + UpperCase(Caja) + '''';
   PQueryADO(ModuloBD.qSS, s, 'o', '');
   Maximo := ModuloBD.qSS.fieldbyname('maximo').AsInteger;
   Porcentaje := nFolio * 100 / Maximo;

   if (Porcentaje <= 85) then
      RevisaFoliosOK := 1
   else
      RevisaFoliosOK := 0;
end;

// PROCEDIMIENTO PARA LIBERAR MEMORIA....
procedure LiberarMemoria;
begin

   if Win32Platform = VER_PLATFORM_WIN32_NT then
      SetProcessWorkingSetSize(GetCurrentProcess, $FFFFFFFF, $FFFFFFFF);
end;
// --------------------------------------

Procedure SetParametros;
var
   s: string;
begin
   // ----------- PARAMETRO: USAR_ULTPRECIO -----------------
   s := 'SELECT valor FROM parametro WHERE codigo=1';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   If not ModuloBD.qSS.Eof then
      If ModuloBD.qSS.fieldbyname('valor').AsInteger = 1 then
         USAR_ULTPRECIO := true
      else
         USAR_ULTPRECIO := false;

   // ----------- PARAMETRO: USAR_INVENTARIO PARCIAL  -----------------
   s := 'Select valor FROM parametro WHERE codigo=12';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   If not ModuloBD.qSS.Eof then
      If ModuloBD.qSS.fieldbyname('valor').AsInteger = 1 then
         USAR_INVPARCIAL := true
      else
         USAR_INVPARCIAL := false;

   // ----------- PARAMETRO: ARQUEO_CAJA
   s := 'Select valor FROM parametro WHERE codigo=30';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   If not ModuloBD.qSS.Eof then
      If ModuloBD.qSS.fieldbyname('valor').AsInteger = 1 then
         ARQUEO_CAJA := true
      else
         ARQUEO_CAJA := false;

   // ----------- PARAMETRO: MULTIPLES_CAJAS
   s := 'Select valor FROM parametro WHERE codigo=57';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   If not ModuloBD.qSS.Eof then
      If ModuloBD.qSS.fieldbyname('valor').AsInteger = 1 then
         MULTIPLES_CAJAS := true
      else
         MULTIPLES_CAJAS := false;

   // ----------- PARAMETRO: MESES_DETMOVART
   s := 'Select valor FROM parametro WHERE codigo=39';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   If not ModuloBD.qSS.Eof then
      MESES_DETMOVART := ModuloBD.qSS.fieldbyname('valor').AsInteger
   else
      MESES_DETMOVART := 5;

   // ----------- PARAMETRO: USA BALANZA
   s := 'SELECT valor FROM parametro WHERE codigo=38';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   If not ModuloBD.qSS.Eof then
      If ModuloBD.qSS.fieldbyname('valor').AsInteger = 1 then
         USA_BALANZA := true
      else
         USA_BALANZA := false;

   // ----------- PARAMETRO: USA_BODEGA_COMPRA
   s := 'SELECT valor FROM parametro WHERE codigo=44';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   If not ModuloBD.qSS.Eof then
      If ModuloBD.qSS.fieldbyname('valor').AsInteger = 1 then
         USA_BODEGA_COMPRA := true
      else
         USA_BODEGA_COMPRA := false;

   // -----------PARAMETROS DECIMALES
   s := 'select valor from parametro where codigo = 46';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   CANTIDAD_DECIMALES := 2; // ModuloBD.qSS.fieldbyname('valor').asinteger;

   s := 'select valor from parametro where codigo = 47';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   COSTO_DECIMALES := 2; // ModuloBD.qSS.fieldbyname('valor').asinteger;

   s := 'select valor from parametro where codigo = 48';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   PORCENTAJE_DECIMALES := 2; // ModuloBD.qSS.fieldbyname('valor').asinteger;
   // -------------------------------

   // Parametro Modifica PrecioUnit en Facturas
   s := 'SELECT valor FROM parametro WHERE codigo=52';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   If not ModuloBD.qSS.Eof then
      If ModuloBD.qSS.fieldbyname('valor').AsInteger = 1 then
         CAMBIA_PRECIO := false
      else
         CAMBIA_PRECIO := true;
   // -----------------------------------------

   // Parametro Cierre Simple de Cierre Diario/Turno
   s := 'SELECT valor FROM parametro WHERE codigo=58';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   If not ModuloBD.qSS.Eof then
      If ModuloBD.qSS.fieldbyname('valor').AsInteger = 1 then
         CIERRE_SIMPLE := true
      else
         CIERRE_SIMPLE := false;
   // -----------------------------------------

   // Parametro mantiene el PRECIO como CPP, cuando el stock es negativo
   MANTIENE_PRECIO_CPP := false;
   s := 'SELECT valor FROM parametro WHERE codigo=59';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   If not ModuloBD.qSS.Eof then
      If ModuloBD.qSS.fieldbyname('valor').AsInteger = 1 then
         MANTIENE_PRECIO_CPP := true
      else
         MANTIENE_PRECIO_CPP := false;
   // -----------------------------------------

   // Parametro mantiene el ULTPRECIO para imprimir las GUIAS ke se generen en las TRANSFERENCIAS
   ULTPRECIOGUIATRANSFERENCIA := false;
   s := 'SELECT valor FROM parametro WHERE codigo=61';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   If not ModuloBD.qSS.Eof then
      If ModuloBD.qSS.fieldbyname('valor').AsInteger = 1 then
         ULTPRECIOGUIATRANSFERENCIA := true
      else
         ULTPRECIOGUIATRANSFERENCIA := false;
   // -----------------------------------------

   // Parametro USA WEBSERVICE
   USA_WEBSERVICE := false;
   s := 'SELECT valor FROM parametro WHERE codigo=100';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   If not ModuloBD.qSS.Eof then
      If ModuloBD.qSS.fieldbyname('valor').AsInteger = 1 then
         USA_WEBSERVICE := true
      else
         USA_WEBSERVICE := false;
   // -----------------------------------------

   // Parametro USA_SINCRONIZADOR
   USA_SINCRONIZADOR := false;
   s := 'SELECT valor FROM parametro WHERE codigo=66';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   If not ModuloBD.qSS.Eof then
      If ModuloBD.qSS.fieldbyname('valor').AsInteger = 1 then
         USA_SINCRONIZADOR := true
      else
         USA_SINCRONIZADOR := false;
   // -----------------------------------------

   // Parametro USA_BODEGA_EXTERNA
   USA_BODEGA_EXTERNA := false;
   s := 'SELECT valor FROM parametro WHERE codigo=75';
   PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
   If not ModuloBD.qSS.Eof then
      If ModuloBD.qSS.fieldbyname('valor').AsInteger = 1 then
         USA_BODEGA_EXTERNA := true
      else
         USA_BODEGA_EXTERNA := false;
   // -----------------------------------------

   // USA BIOMETRICO PARA EASYPOS
   s := 'select valor from parametro where codigo=95';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 95:USA_BIOMETRICO');
   try
      if ModuloBD.qSS.fieldbyname('valor').AsInteger = 1 then
      begin
         USA_BIOMETRICO := true;
      end
      else
         USA_BIOMETRICO := false;
   except
      USA_BIOMETRICO := false;
   end;
   // ---------------------------------------------------------------------------

   // PERMITE CREACION DE ARTICULOS DESDE DOCUMENTOS (FACTURAS, GUIAS ETC)............
   // David rojo 2016-06-23
   s := 'select valor from parametro where codigo=157';
   PQueryADO(ModuloBD.qSS, s, 'o',
    'Parametro 157:Creacion de articulos desde facturas');
   try
      if ModuloBD.qSS.fieldbyname('valor').AsInteger = 1 then
      begin
         CREACION_ARTICULOS_DOC := true;
      end
      else
         CREACION_ARTICULOS_DOC := false;
   except
      CREACION_ARTICULOS_DOC := false;
   end;

end;

procedure SetFormats;
var
   s, vfecha: string;
   t1, t2: TTimestamp;

begin
   TABLA_CONSTANTE1_ACTUALIZADA := false;
   TABLA_CONSTANTE2_ACTUALIZADA := false;
   TABLA_CONSTANTE3_ACTUALIZADA := false;

   FormatSettings.THOUSANDSEPARATOR := ',';
   FormatSettings.DecimalSeparator := '.';
   FormatSettings.CurrencyDecimals := 0;
   ModuloBD.qSS3.sql.Clear;
   ModuloBD.qSS3.sql.Add('select BD,costeo,nservidor from conf_sistema');
   ModuloBD.qSS3.Open;
   if (ModuloBD.qSS3.fieldbyname('costeo').AsInteger = cpp) then
      TIPOCOSTEO := cpp
   ELSE if (ModuloBD.qSS3.fieldbyname('costeo').AsInteger = CPM) then
      TIPOCOSTEO := CPM
   else
      TIPOCOSTEO := CLIFO;

   MotorBD := BDMYSQL;
   VSDFBD := 'YYYY-MM-DD';
   VSDFRPT := 'DD/MM/YYYY';
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat := VSDFBD;

   if (ModuloBD.qSS3.fieldbyname('nservidor').asString <> '') then
      NSERVIDOR := ModuloBD.qSS3.fieldbyname('nservidor').asString
   else
      NSERVIDOR := 'SERVER';

   s := 'Select iva from conf_sistema ';
   PQueryADO(ModuloBD.qSS5, s, 'o', 'ActualizaBD');
   gIVA := ModuloBD.qSS5.fieldbyname('iva').AsFloat;
   if gIVA = 0 then
      gIVA := 19;

   // CHEQUEO DE INVARIANTES  DE PROGRAMA
   s := 'select * from periodo';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Seleccionando periodo');
   if (ModuloBD.qSS.Eof) then
   begin
      s := 'insert into periodo (id_periodo,finicio) values (1,' + '''' +
       Fechabd(Date) + ''')';
      PQueryADO(ModuloBD.qSS, s, 'e', 'Seleccionando periodo');

   end;
   FormatSettings.CurrencyDecimals := 0;
   FormatSettings.CurrencyString := '';


end;

Procedure ShowReport(Rpt: TQuickRep);
begin
   FormatSettings.ShortDateFormat := VSDFRPT;
   Rpt.preview;
   FormatSettings.ShortDateFormat := VSDFBD;
end;

Procedure ShowCReport(Rpt: TQRCompositeReport);
begin
   FormatSettings.ShortDateFormat := VSDFRPT;
   Rpt.preview;
   FormatSettings.ShortDateFormat := VSDFBD;
end;

function FnActualizaStockDespuesDeRecalculo(id_articulo: integer;
 SReal: real): real;
Var
   s, id_bodega: string;
   Stock_Final: real;
begin
   s := 'select id_bodega from bodega where merma=1';
   PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando bodega de MERMAS');
   id_bodega := ModuloBD.qSS3.fieldbyname('id_bodega').asString;
   if id_bodega <> '' then
      s := 'select sum(cantidad) as total from stock_bodega ' +
       ' where id_bodega <> ' + id_bodega + ' and id_articulo = ' +
       IntToStr(id_articulo)
   else
      s := 'select sum(cantidad) as total from stock_bodega ' +
       ' where id_articulo = ' + IntToStr(id_articulo);

   PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando stock bodega');
   Stock_Final := ModuloBD.qSS3.fieldbyname('total').AsFloat - SReal;

   Result := Stock_Final;

end;


// **********************************************************************************************
// **********************************************************************************************
// ***************  FUNCIONES DISEÑADAS PARA NUEVO FORMATO DE OBTENBER EL CPP *******************
// ***************  SEPTIEMBRE 2009 *************************************************************
// **********************************************************************************************
// By ALEX NAHUELÑIR AEDO
// DESARROLLO ISC - METHODO

// ***********************************************************************
// Funcion StockOculto: Entrega el stock Recalculado.
// Funcion diseñada para el proceso de Reformulación del CPP
function StockOculto(id_articulo: integer): real;
var
   s, stock_oculto1, stock_oculto2: string;
begin
   s := 'select top 1 stock_total_oculto, stock_total_oculto2 from detmovart ' +
    'where id_articulo = ' + IntToStr(id_articulo) +
    ' and (stock_total_oculto is not null or stock_total_oculto2 is not null) '
    + ' order by id_detmovart desc';
   PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando SotckOculto');
   stock_oculto1 := ModuloBD.qSS3.fieldbyname('stock_total_oculto').asString;
   stock_oculto2 := ModuloBD.qSS3.fieldbyname('stock_total_oculto2').asString;

   if stock_oculto2 = '' then
      Result := StrToFloat(stock_oculto1)
   else
      Result := StrToFloat(stock_oculto2);
end;

// ***********************************************************************
// Funcion CalculaCPP: Entrega el CPP para el primer Ingreso
// Funcion diseñada para el proceso de Reformulación del CPP
function CalculaCPP(id_articulo: integer; cant, punit: real): real;
Var
   s: string;
   TotalSaldoAnt, CostoAnterior, Im2, cpp: real;
begin

   TotalSaldoAnt := FnSaldoArt(id_articulo);
   CostoAnterior := FnCostoActualArt(id_articulo);
   s := 'select impuesto2 from articulo where id_articulo= ' +
    IntToStr(id_articulo);
   PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando Imp2');
   Imp2 := (ModuloBD.qSS3.fieldbyname('impuesto2').AsFloat / 100) + 1;
   punit := punit * Imp2;
   if MANTIENE_PRECIO_CPP then
      if TotalSaldoAnt <= 0 then
         cpp := punit
      else
         cpp := ((TotalSaldoAnt * CostoAnterior) + (cant * punit)) /
          (TotalSaldoAnt + cant)
   else if (TotalSaldoAnt + cant) = 0 then
      cpp := punit
   else
      cpp := ((TotalSaldoAnt * CostoAnterior) + (cant * punit)) /
       (TotalSaldoAnt + cant);

   CalculaCPP := cpp;

end;

// ***************************************************************************
// Funcion CostoAnteriorArtElaborado: Entrega el costo anterior del Articulo Elaborado
// Funcion diseñada para el proceso de Reformulación del CPP
function CostoAnteriorArtElaborado(id_mov, id_receta,
 id_articulo: integer): real;
var
   s, UltimoIdMov, IdReceta, IdSubReceta: string;
   i, j, ArtIngrediente: integer;
   HuboCambios: boolean;
   CostoAnterior, CantReceta, recetaxinv, CantFinal: real;
   Porciones: real;
begin

   UltimoIdMov := IntToStr(id_mov);
   IdReceta := IntToStr(id_receta);

   // Consulto por los ingredientes del Elaborado para ese Mov
   s := 'select id_articulo,costounit,cpp_recalculado,cpp_recalculado2 from ' +
    'detmovart where id_mov=' + UltimoIdMov + ' and mov=-1';
   PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando ingredientes del Art.Elaborados');
   i := 0;
   HuboCambios := false;
   While Not ModuloBD.qSS3.Eof do
   begin
      if ModuloBD.qSS3.fieldbyname('cpp_recalculado2').asString <> '' then
      begin
         ACTUALIZA_ELABORADOS[i].id_articulo :=
          ModuloBD.qSS3.fieldbyname('id_articulo').AsInteger;
         ACTUALIZA_ELABORADOS[i].cpp_actual :=
          ModuloBD.qSS3.fieldbyname('cpp_recalculado2').AsFloat;
         HuboCambios := true;
      end
      else if ModuloBD.qSS3.fieldbyname('cpp_recalculado').asString <> '' then
      begin
         ACTUALIZA_ELABORADOS[i].id_articulo :=
          ModuloBD.qSS3.fieldbyname('id_articulo').AsInteger;
         ACTUALIZA_ELABORADOS[i].cpp_actual :=
          ModuloBD.qSS3.fieldbyname('cpp_recalculado').AsFloat;
         HuboCambios := true;
      end
      else
      begin
         ACTUALIZA_ELABORADOS[i].id_articulo :=
          ModuloBD.qSS3.fieldbyname('id_articulo').AsInteger;
         ACTUALIZA_ELABORADOS[i].cpp_actual :=
          ModuloBD.qSS3.fieldbyname('costounit').AsFloat;
      end;

      i := i + 1;
      ModuloBD.qSS3.Next;
   end;

   if HuboCambios then
   begin
      s := 'select r.id_articulo,r.cantidad,c.recetaxinv ' +
       ' from receta_ingrediente r, conversion_unid c where r.id_receta=' +
       IdReceta + ' and r.id_articulo=c.id_articulo';
      PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando receta del elaborado');
      while Not ModuloBD.qSS3.Eof do
      begin
         ArtIngrediente := ModuloBD.qSS3.fieldbyname('id_articulo').AsInteger;
         CantReceta := ModuloBD.qSS3.fieldbyname('cantidad').AsFloat;
         recetaxinv := ModuloBD.qSS3.fieldbyname('recetaxinv').AsFloat;
         for j := 0 to i do
            if ACTUALIZA_ELABORADOS[j].id_articulo = ArtIngrediente then
            begin
               ACTUALIZA_ELABORADOS[j].cantidad := CantReceta;
               ACTUALIZA_ELABORADOS[j].recetaxinv := recetaxinv;
               ACTUALIZA_ELABORADOS[j].porcionamiento := 1;
            end;

         i := i + 1;
         ModuloBD.qSS3.Next;
      end;

      { AKI SE DEBE OBTENER LA CONVERSION PARA LOS ARTICULOS
        KE VENIAN EN UNA SUBRECETA
        Pendiente: 06/04/2010
        Autor: Alex }
      s := 'select cantidad, id_subreceta from receta_ingrediente where id_receta = '
       + IdReceta + ' and id_subreceta is not null';
      PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando subreceta del elaborado');
      while Not ModuloBD.qSS3.Eof do
      begin
         CantReceta := ModuloBD.qSS3.fieldbyname('cantidad').AsFloat;
         IdSubReceta := ModuloBD.qSS3.fieldbyname('id_subreceta').asString;

         s := 'select sr.porciones, sri.id_articulo, sri.cantidad, c.recetaxinv '
          + ' from subreceta sr, subreceta_ingrediente sri, conversion_unid c '
          + ' where sr.id_subreceta=' + IdSubReceta +
          ' and sr.id_subreceta=sri.id_subreceta and sri.id_articulo=c.id_articulo';
         PQueryADO(ModuloBD.qSS2, s, 'o',
          'Buscando ingredientes subreceta y conversiones del elaborado');
         While Not ModuloBD.qSS2.Eof do
         begin
            CantFinal := CantReceta * ModuloBD.qSS2.fieldbyname
             ('cantidad').AsFloat;
            ArtIngrediente := ModuloBD.qSS2.fieldbyname('id_articulo')
             .AsInteger;
            recetaxinv := ModuloBD.qSS2.fieldbyname('recetaxinv').AsFloat;
            Porciones := ModuloBD.qSS2.fieldbyname('porciones').AsFloat;
            for j := 0 to i do
               if (ACTUALIZA_ELABORADOS[j].id_articulo = ArtIngrediente) and
                (ACTUALIZA_ELABORADOS[j].cantidad = 0) then
               begin
                  ACTUALIZA_ELABORADOS[j].cantidad := CantFinal;
                  ACTUALIZA_ELABORADOS[j].recetaxinv := recetaxinv;
                  ACTUALIZA_ELABORADOS[j].porcionamiento := Porciones;
               end;

            i := i + 1;
            ModuloBD.qSS2.Next;
         end;

         ModuloBD.qSS3.Next;
      end;

      // obtengo el CPP--->Corregido!!
      CostoAnterior := 0;
      for j := 0 to i do
         if ACTUALIZA_ELABORADOS[j].recetaxinv = 0 then
            CostoAnterior := CostoAnterior // + CostoAnterior
         else
            CostoAnterior :=
             (((ACTUALIZA_ELABORADOS[j].cantidad / ACTUALIZA_ELABORADOS[j]
             .recetaxinv) * ACTUALIZA_ELABORADOS[j].cpp_actual) /
             ACTUALIZA_ELABORADOS[j].porcionamiento) + CostoAnterior;
   end
   else
      CostoAnterior := FnCostoActualArt(id_articulo);

   Result := CostoAnterior;
end;

// ***************************************************************************
// Funcion CalculaCPPElaborado: Entrega el CPP para el ingreso de Articulos Elaborados
// Funcion diseñada para el proceso de Reformulación del CPP
function CalculaCPPElaborado(id_articulo: integer; cant, punit: real): real;
Var
   s: string;
   TotalSaldoAnt, CostoAnterior, Im2, cpp, CantReceta: real;
   i, j, ArtIngrediente, UltimoIdMov, IdReceta: integer;
   HuboCambios: boolean;
begin
   // Obtengo el Ultimo IdMov del articulo elaborado
   s := 'select top 1 id_mov from detmovart where id_articulo=' +
    IntToStr(id_articulo) + ' and id_tipo=21 order by id_mov desc';
   PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando ultimo IdMov del elaborado');
   UltimoIdMov := ModuloBD.qSS3.fieldbyname('id_mov').AsInteger;

   // Busco IdReceta del Elaborado
   s := 'select id_receta from articulo where id_articulo=' +
    IntToStr(id_articulo);
   PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando ultimo IdMov del elaborado');
   IdReceta := ModuloBD.qSS3.fieldbyname('id_receta').AsInteger;

   CostoAnterior := CostoAnteriorArtElaborado(UltimoIdMov, IdReceta,
    id_articulo);

   TotalSaldoAnt := FnSaldoArt(id_articulo);
   s := 'select impuesto2 from articulo where id_articulo= ' +
    IntToStr(id_articulo);
   PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando Imp2');
   Imp2 := (ModuloBD.qSS3.fieldbyname('impuesto2').AsFloat / 100) + 1;
   punit := punit * Imp2;
   if (TotalSaldoAnt + cant) = 0 then
      cpp := punit
   else
      cpp := ((TotalSaldoAnt * CostoAnterior) + (cant * punit)) /
       (TotalSaldoAnt + cant);

   CalculaCPPElaborado := cpp;

end;
// ***************************************************************************

// ***************************************************************************
// Funcion VerificaNotaAjuste: Revisa si existen notas de ajuste despues de la edicion
// Funcion diseñada para el proceso de Reformulación del CPP
function VerificaNotaAjuste(id_articulo: integer; id_mov: integer): boolean;
var
   s: string;
begin
   s := 'select DM.id_mov from detmovart DM, movart M  ' + 'where DM.id_mov>' +
    IntToStr(id_mov) + ' and DM.id_articulo=' + IntToStr(id_articulo) +
    ' and DM.id_mov=M.id_mov and M.tipo=8 order by DM.id_detmovart';
   PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando N.AJUSTE');
   if not ModuloBD.qSS3.Eof then
      Result := true
   else
      Result := false;

end;

// ***********************************************************************
// Funcion RecalculaElaboradosCPP: Entrega el CPP recalculado,
// para los articulos elaborados, dentro de un rango de movimientos
// Funcion diseñada para el proceso de Reformulación del CPP
function RecalculaElaboradosCPP(id_articulo: integer; id_mov: integer): real;
Var
   s, Id_DetMovArt, Id_MovLinea: string;
   TipoMov, mov, IdReceta: integer;
   ExisteRecalculoAnterior: boolean;
   Id_FacturaNC, Id_Fact, EsMerma: string;
begin
   if VerificaNotaAjuste(id_articulo, id_mov) then
   begin
      s := 'select top 1 costounit from detmovart where id_mov > ' +
       IntToStr(id_mov) + ' and id_articulo=' + IntToStr(id_articulo) +
       ' order by id_detmovart desc';
      PQueryADO(ModuloBD.qSS3, s, 'o', 'CPP ajustado por N.AJUSTE');
      CPPRecalculado := ModuloBD.qSS3.fieldbyname('costounit').AsFloat;

      s := 'update detmovart set cpp_recalculado=' +
       Format('%12.2f', [CPPRecalculado]) + ' where id_mov > ' +
       IntToStr(id_mov) + ' and id_articulo=' + IntToStr(id_articulo);
      PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualizando CPP Recalculado');
   end
   else
   begin
      s := 'select DM.cant,DM.enstock,M.tipo,DM.mov,DM.cpp_recalculado,' +
       ' DM.cpp_recalculado2,DM.stock_total_oculto,DM.stock_total_oculto2 from '
       + ' detmovart DM, movart M ' + ' where DM.id_mov=' + IntToStr(id_mov) +
       ' and DM.id_articulo=' + IntToStr(id_articulo) +
       ' and DM.id_mov=M.id_mov';
      PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando Cpp anterior');
      CantComprada := ModuloBD.qSS2.fieldbyname('cant').AsFloat;
      TipoMov := ModuloBD.qSS2.fieldbyname('tipo').AsInteger;
      mov := ModuloBD.qSS2.fieldbyname('mov').AsInteger;

      // Busco IdReceta del Elaborado
      s := 'select id_receta from articulo where id_articulo=' +
       IntToStr(id_articulo);
      PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando ultimo IdMov del elaborado');
      IdReceta := ModuloBD.qSS3.fieldbyname('id_receta').AsInteger;
      // --

      StockAntes := ModuloBD.qSS2.fieldbyname('enstock').AsFloat - CantComprada;
      UltimoCPP := CostoAnteriorArtElaborado(id_mov, IdReceta, id_articulo);

      if ModuloBD.qSS2.fieldbyname('cpp_recalculado').asString = '' then
      begin
         s := 'update detmovart set cpp_recalculado = ' +
          Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto = ' +
          Format('%12.2f', [StockAntes]) + ',' +
          'borigen=concat(''[E]-'',borigen)' + ' where id_mov = ' +
          IntToStr(id_mov) + ' and id_articulo = ' + IntToStr(id_articulo);
         PQueryADO(ModuloBD.qSS2, s, 'e', 'Actualizando CPP y STOCK ocultos');
      end
      else
      begin
         if ModuloBD.qSS2.fieldbyname('cpp_recalculado2').asString = '' then
         begin
            StockAntes := ModuloBD.qSS2.fieldbyname('stock_total_oculto')
             .AsFloat - CantComprada;

            s := 'update detmovart set cpp_recalculado2 = ' +
             Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto2 = ' +
             Format('%12.2f', [StockAntes]) + ',' +
             'borigen=concat(''[E]-'',borigen)' + ' where id_mov = ' +
             IntToStr(id_mov) + ' and id_articulo = ' + IntToStr(id_articulo);
            PQueryADO(ModuloBD.qSS2, s, 'e',
             'Actualizando CPP y STOCK ocultos');

            s := 'update detmovart set cpp_recalculado = ' +
             Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto = ' +
             Format('%12.2f', [StockAntes]) + ' where id_mov = ' +
             IntToStr(id_mov) + ' and id_articulo = ' + IntToStr(id_articulo);
            PQueryADO(ModuloBD.qSS2, s, 'e',
             'Actualizando CPP y STOCK ocultos');

         end
         else
         begin
            UltimoCPP := ModuloBD.qSS2.fieldbyname('cpp_recalculado2').AsFloat;
            StockAntes := ModuloBD.qSS2.fieldbyname
             ('stock_total_oculto2').AsFloat;
         end;
      end;

      s := 'select DM.id_detmovart,DM.id_mov,DM.preciounit,DM.cant,DM.enstock,'
       + ' DM.mov,DM.costounit,M.tipo,A.impuesto2,DM.cpp_recalculado,' +
       ' DM.cpp_recalculado2, DM.stock_total_oculto,DM.stock_total_oculto2' +
       ' from detmovart DM, movart M, articulo A ' + ' where DM.id_mov>' +
       IntToStr(id_mov) + ' and DM.id_articulo=' + IntToStr(id_articulo) +
       ' and DM.id_mov=M.id_mov and DM.id_articulo=A.id_articulo ' +
       ' and DM.borigen not like ''[E]%'' order by DM.id_detmovart';
      PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando Cpp anterior');

      StockRecalculado := StockAntes;
      CPPRecalculado := UltimoCPP;
      while not ModuloBD.qSS2.Eof do
      begin
         Id_DetMovArt := ModuloBD.qSS2.fieldbyname('id_detmovart').asString;
         TipoMov := ModuloBD.qSS2.fieldbyname('tipo').AsInteger;
         PrecioUnitario := ModuloBD.qSS2.fieldbyname('preciounit').AsFloat;
         cantidad := ModuloBD.qSS2.fieldbyname('cant').AsFloat;
         TotalStock := ModuloBD.qSS2.fieldbyname('enstock').AsFloat;
         mov := ModuloBD.qSS2.fieldbyname('mov').AsInteger;
         CPPSinRecalculo := ModuloBD.qSS2.fieldbyname('costounit').AsFloat;
         Imp2 := (ModuloBD.qSS2.fieldbyname('impuesto2').AsFloat / 100) + 1;
         Id_MovLinea := ModuloBD.qSS2.fieldbyname('id_mov').asString;

         case TipoMov of
            1: // Ingreso Factura
               begin
                  UltimoCPP := (CPPRecalculado * StockRecalculado) +
                   ((PrecioUnitario * Imp2) * cantidad);
                  Try
                     UltimoCPP := UltimoCPP / (StockRecalculado + cantidad);
                  except
                     UltimoCPP := UltimoCPP;
                  end;
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado + cantidad;
               end;
            2: // Transferencia
               begin
                  CPPRecalculado := UltimoCPP;
                  s := 'select D.id_boddestino, B.merma from detmovart D left join bodega B on D.id_boddestino = B.id_bodega  where D.id_detmovart = '
                   + Id_DetMovArt;
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando bodega de Merma en Recalculo');
                  EsMerma := ModuloBD.qSS.fieldbyname('merma').asString;
                  if (EsMerma <> '') and (EsMerma = '1') then
                     StockRecalculado := StockRecalculado - cantidad;
               end;
            4: // Ingreso Guia
               begin
                  UltimoCPP := (CPPRecalculado * StockRecalculado) +
                   ((PrecioUnitario * Imp2) * cantidad);
                  Try
                     UltimoCPP := UltimoCPP / (StockRecalculado + cantidad);
                  Except
                     UltimoCPP := UltimoCPP;
                  end;
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado + cantidad;
               end;
            5: // Ingreso Nota Credito X Cantidad
               begin
                  CPPRecalculado := UltimoCPP;
                  s := 'select id_factura from nota_credito where id_mov=' +
                   Id_MovLinea;
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando IDFACTURA desde NC');
                  Id_FacturaNC := ModuloBD.qSS.fieldbyname
                   ('id_factura').asString;

                  s := 'select id_factura from factura where id_mov = ' +
                   IntToStr(id_mov);
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando FACTURA para la NC');
                  Id_Fact := ModuloBD.qSS.fieldbyname('id_factura').asString;
                  IF Id_FacturaNC <> Id_Fact then
                  begin
                     // Recalcular CPP y el stock
                     UltimoCPP := (CPPRecalculado * StockRecalculado) +
                      ((PrecioUnitario * Imp2) * cantidad);
                     Try
                        UltimoCPP := UltimoCPP / (StockRecalculado + cantidad);
                     Except
                        UltimoCPP := UltimoCPP;
                     end;
                     CPPRecalculado := UltimoCPP;
                     StockRecalculado := StockRecalculado + cantidad;
                  end;
               end;
            6: // Ingreso Nota Credito X Precio
               begin
                  CPPRecalculado := UltimoCPP;
                  s := 'select id_factura from nota_credito where id_mov=' +
                   Id_MovLinea;
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando IDFACTURA desde NC');
                  Id_FacturaNC := ModuloBD.qSS.fieldbyname
                   ('id_factura').asString;

                  s := 'select id_factura from factura where id_mov = ' +
                   IntToStr(id_mov);
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando FACTURA para la NC');
                  Id_Fact := ModuloBD.qSS.fieldbyname('id_factura').asString;
                  IF Id_FacturaNC <> Id_Fact then
                  begin
                     // Recalcular CPP, ya que el stock no se ve alterado
                     UltimoCPP := (CPPRecalculado * StockRecalculado) +
                      ((PrecioUnitario * Imp2) * cantidad);
                     Try
                        UltimoCPP := UltimoCPP / StockRecalculado;
                     Except
                        UltimoCPP := UltimoCPP;
                     end;
                     CPPRecalculado := UltimoCPP;
                  end;
               end;
            7: // Ingreso Nota Debito X Precio
               begin
                  CPPRecalculado := UltimoCPP;
                  s := 'select id_factura from nota_credito where id_mov=' +
                   Id_MovLinea;
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando IDFACTURA desde ND');
                  Id_FacturaNC := ModuloBD.qSS.fieldbyname
                   ('id_factura').asString;

                  s := 'select id_factura from factura where id_mov = ' +
                   IntToStr(id_mov);
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando FACTURA para la ND');
                  Id_Fact := ModuloBD.qSS.fieldbyname('id_factura').asString;
                  IF Id_FacturaNC <> Id_Fact then
                  begin
                     // Cuando es ND X Precio sólo recalcular el CPP
                     UltimoCPP := (CPPRecalculado * StockRecalculado) +
                      ((PrecioUnitario * Imp2) * cantidad);
                     Try
                        UltimoCPP := UltimoCPP / StockRecalculado;
                     except
                        UltimoCPP := UltimoCPP;
                     end;
                     CPPRecalculado := UltimoCPP;
                  end;
               end;
            8: // Ingreso Nota Ajuste Bodega
               begin
                  CPPRecalculado := CPPSinRecalculo;
               end;
            9: // Edición Factura
               begin
                  UltimoCPP := (CPPRecalculado * StockRecalculado) +
                   ((PrecioUnitario * Imp2) * cantidad);
                  try
                     UltimoCPP := UltimoCPP / (StockRecalculado + cantidad);
                  except
                     UltimoCPP := UltimoCPP;
                  end;
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado + cantidad;
               end;
            10: // Rebaje X Receta
               begin
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado - cantidad;
               end;
            11: // Ingreso Nota Debito X Cantidad
               begin
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado + cantidad;
               end;
            21: // Ingreso Producción
               begin
                  // Tipo Mov = -1 //Rebaja del elaborado, puede ser ingrediente de otro elaborado
                  if mov = -1 then
                  begin
                     CPPRecalculado := UltimoCPP;
                     StockRecalculado := StockRecalculado - cantidad;
                  end
                  else if mov = 1 then
                  begin // se comporta igual ke una factura
                     UltimoCPP := (CPPRecalculado * StockRecalculado) +
                      ((PrecioUnitario * Imp2) * cantidad);
                     try
                        UltimoCPP := UltimoCPP / (StockRecalculado + cantidad);
                     except
                        UltimoCPP := UltimoCPP;
                     end;
                     CPPRecalculado := UltimoCPP;
                     StockRecalculado := StockRecalculado + cantidad;
                  end;
               end;
            23: // Edición Nota Credito X Cantidad
               begin
                  CPPRecalculado := UltimoCPP;
                  s := 'select id_factura from nota_credito where id_mov=' +
                   Id_MovLinea;
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando IDFACTURA desde NC');
                  Id_FacturaNC := ModuloBD.qSS.fieldbyname
                   ('id_factura').asString;

                  s := 'select id_factura from factura where id_mov = ' +
                   IntToStr(id_mov);
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando FACTURA para la NC');
                  Id_Fact := ModuloBD.qSS.fieldbyname('id_factura').asString;
                  IF Id_FacturaNC <> Id_Fact then
                  begin
                     // Recalcular CPP y el stock
                     UltimoCPP := (CPPRecalculado * StockRecalculado) +
                      ((PrecioUnitario * Imp2) * cantidad);
                     try
                        UltimoCPP := UltimoCPP / (StockRecalculado + cantidad);
                     except
                        UltimoCPP := UltimoCPP;
                     end;
                     CPPRecalculado := UltimoCPP;
                     StockRecalculado := StockRecalculado + cantidad;
                  end;
               end;
            32: // Edición Nota Debito X Cantidad
               begin
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado + cantidad;
               end;
            33: // Elimina Nota Credito/Debito
               begin
               end;
            34: // Elimina Factura
               begin
               end;
            39: // Elimina Guia
               begin
               end;
            40: // Ajuste de Mermas (Devoluciones)
               begin
                  CPPRecalculado := UltimoCPP;
               end;
            41: // Edición Guia
               begin
                  UltimoCPP := (CPPRecalculado * StockRecalculado) +
                   ((PrecioUnitario * Imp2) * cantidad);
                  try
                     UltimoCPP := UltimoCPP / (StockRecalculado + cantidad);
                  except
                     UltimoCPP := UltimoCPP;
                  end;
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado + cantidad;
               end;
            42: // Consumos Directos
               begin
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado - cantidad;
               end;
            43: // Edición Consumos Directos
               begin
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado - cantidad;
               end;
            44: // Elimina Consumo Directo
               begin
               end;
            45: // Edición Producción
               begin
                  UltimoCPP := (CPPRecalculado * StockRecalculado) +
                   ((PrecioUnitario * Imp2) * cantidad);
                  try
                     UltimoCPP := UltimoCPP / (StockRecalculado + cantidad);
                  except
                     UltimoCPP := UltimoCPP;
                  end;
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado + cantidad;
               end;
            46: // Edición Nota Credito X Precio
               begin
                  CPPRecalculado := UltimoCPP;
                  s := 'select id_factura from nota_credito where id_mov=' +
                   Id_MovLinea;
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando IDFACTURA desde NC');
                  Id_FacturaNC := ModuloBD.qSS.fieldbyname
                   ('id_factura').asString;

                  s := 'select id_factura from factura where id_mov = ' +
                   IntToStr(id_mov);
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando FACTURA para la NC');
                  Id_Fact := ModuloBD.qSS.fieldbyname('id_factura').asString;
                  IF Id_FacturaNC <> Id_Fact then
                  begin
                     // Recalcular CPP, ya que el stock no se ve alterado
                     UltimoCPP := (CPPRecalculado * StockRecalculado) +
                      ((PrecioUnitario * Imp2) * cantidad);
                     try
                        UltimoCPP := UltimoCPP / StockRecalculado;
                     except
                        UltimoCPP := UltimoCPP;
                     end;
                     CPPRecalculado := UltimoCPP;
                  end;
               end;
            47: // Edición Nota Debito X Precio
               begin
                  CPPRecalculado := UltimoCPP;
                  s := 'select id_factura from nota_credito where id_mov=' +
                   Id_MovLinea;
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando IDFACTURA desde ND');
                  Id_FacturaNC := ModuloBD.qSS.fieldbyname
                   ('id_factura').asString;

                  s := 'select id_factura from factura where id_mov = ' +
                   IntToStr(id_mov);
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando FACTURA para la ND');
                  Id_Fact := ModuloBD.qSS.fieldbyname('id_factura').asString;
                  IF Id_FacturaNC <> Id_Fact then
                  begin
                     // Cuando es ND X Precio sólo recalcular el CPP
                     UltimoCPP := (CPPRecalculado * StockRecalculado) +
                      ((PrecioUnitario * Imp2) * cantidad);
                     try
                        UltimoCPP := UltimoCPP / StockRecalculado;
                     except
                        UltimoCPP := UltimoCPP;
                     end;
                     CPPRecalculado := UltimoCPP;
                  end;
               end;
            48: // Ajuste por Rendimiento de Producciones
               begin

               end;
         end;

         if ModuloBD.qSS2.fieldbyname('cpp_recalculado').asString = '' then
         begin
            s := 'update detmovart set cpp_recalculado=' +
             Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto = ' +
             Format('%12.2f', [StockRecalculado]) + ' where id_detmovart=' +
             Id_DetMovArt;
            PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualizando CPP Recalculado');
         end
         else
         begin
            s := 'update detmovart set cpp_recalculado2=' +
             Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto2 = ' +
             Format('%12.2f', [StockRecalculado]) + ' where id_detmovart=' +
             Id_DetMovArt;
            PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualizando CPP Recalculado');

            s := 'update detmovart set cpp_recalculado=' +
             Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto = ' +
             Format('%12.2f', [StockRecalculado]) + ' where id_detmovart=' +
             Id_DetMovArt;
            PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualizando CPP Recalculado');

         end;
         ModuloBD.qSS2.Next;
      end;
   end;

   Result := CPPRecalculado;

end;

// ***********************************************************************
// Funcion RecalculaCPP: Entrega el CPP recalculado, dentro de un rango de movimientos
// Funcion diseñada para el proceso de Reformulación del CPP
function RecalculaCPP(id_articulo: integer; id_mov: integer): real;
Var
   s, Id_DetMovArt, Id_MovLinea: string;
   TipoMov, mov: integer;
   ExisteRecalculoAnterior: boolean;
   Id_FacturaNC, Id_Fact, EsMerma: string;
begin
   if VerificaNotaAjuste(id_articulo, id_mov) then
   begin
      s := 'select top 1 costounit from detmovart where id_mov > ' +
       IntToStr(id_mov) + ' and id_articulo=' + IntToStr(id_articulo) +
       ' order by id_detmovart desc';
      PQueryADO(ModuloBD.qSS3, s, 'o', 'CPP ajustado por N.AJUSTE');
      CPPRecalculado := ModuloBD.qSS3.fieldbyname('costounit').AsFloat;

      s := 'update detmovart set cpp_recalculado=' +
       Format('%12.2f', [CPPRecalculado]) + ' where id_mov > ' +
       IntToStr(id_mov) + ' and id_articulo=' + IntToStr(id_articulo);
      PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualizando CPP Recalculado');
   end
   else
   begin
      s := 'select DM.cant,DM.costounitant,DM.enstock,M.tipo,DM.mov,DM.cpp_recalculado,'
       + ' DM.cpp_recalculado2,DM.stock_total_oculto,DM.stock_total_oculto2 from '
       + ' detmovart DM, movart M ' + ' where DM.id_mov=' + IntToStr(id_mov)
      // solo pa'probar en duro ID_MOV = 33419
       + ' and DM.id_articulo=' + IntToStr(id_articulo) +
       ' and DM.id_mov=M.id_mov';
      PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando Cpp anterior');
      UltimoCPP := ModuloBD.qSS2.fieldbyname('costounitant').AsFloat;
      CantComprada := ModuloBD.qSS2.fieldbyname('cant').AsFloat;
      TipoMov := ModuloBD.qSS2.fieldbyname('tipo').AsInteger;
      mov := ModuloBD.qSS2.fieldbyname('mov').AsInteger;
      if (mov = -1) and ((TipoMov <> 2) and (TipoMov <> 6) and (TipoMov <> 7)
       and (TipoMov <> 11) and (TipoMov <> 5)) then
         StockAntes := ModuloBD.qSS2.fieldbyname('enstock').AsFloat +
          CantComprada
      else if (TipoMov = 2) or (TipoMov = 6) or (TipoMov = 7) then
         StockAntes := ModuloBD.qSS2.fieldbyname('enstock').AsFloat
      else
         StockAntes := ModuloBD.qSS2.fieldbyname('enstock').AsFloat -
          CantComprada;

      if ModuloBD.qSS2.fieldbyname('cpp_recalculado').asString = '' then
      begin
         // ShowMessage('no hay movimientos de recalculo');
         s := 'update detmovart set cpp_recalculado = ' +
          Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto = ' +
          Format('%12.2f', [StockAntes]) + ',' +
          'borigen=concat(''[E]-'',borigen)' + ' where id_mov = ' +
          IntToStr(id_mov) + ' and id_articulo = ' + IntToStr(id_articulo);
         PQueryADO(ModuloBD.qSS2, s, 'e', 'Actualizando CPP y STOCK ocultos');
      end
      else
      begin
         // ShowMessage('existen movimientos de recalculo');
         if ModuloBD.qSS2.fieldbyname('cpp_recalculado2').asString = '' then
         begin
            if (mov = -1) and ((TipoMov <> 2) and (TipoMov <> 6) and
             (TipoMov <> 7) and (TipoMov <> 11) and (TipoMov <> 5)) then
               StockAntes := ModuloBD.qSS2.fieldbyname('stock_total_oculto')
                .AsFloat + CantComprada
            else if (TipoMov = 2) or (TipoMov = 6) or (TipoMov = 7) then
               StockAntes := ModuloBD.qSS2.fieldbyname
                ('stock_total_oculto').AsFloat
            else
               StockAntes := ModuloBD.qSS2.fieldbyname('stock_total_oculto')
                .AsFloat - CantComprada;

            s := 'select top 1 cpp_recalculado from detmovart where id_mov<' +
             IntToStr(id_mov) + ' and id_articulo=' + IntToStr(id_articulo) +
             ' order by id_mov desc';
            PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando cpp_recalculado');
            UltimoCPP := ModuloBD.qSS2.fieldbyname('cpp_recalculado').AsFloat;

            s := 'update detmovart set cpp_recalculado2 = ' +
             Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto2 = ' +
             Format('%12.2f', [StockAntes]) + ',' +
             'borigen=concat(''[E]-'',borigen)' + ' where id_mov = ' +
             IntToStr(id_mov) + ' and id_articulo = ' + IntToStr(id_articulo);
            PQueryADO(ModuloBD.qSS2, s, 'e',
             'Actualizando CPP y STOCK ocultos');

            // Se debera también actualizar el CPP1 --> CPP2; STOCK1 --> STOCK2
            s := 'update detmovart set cpp_recalculado = ' +
             Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto = ' +
             Format('%12.2f', [StockAntes]) + ' where id_mov = ' +
             IntToStr(id_mov) + ' and id_articulo = ' + IntToStr(id_articulo);
            PQueryADO(ModuloBD.qSS2, s, 'e',
             'Actualizando CPP y STOCK ocultos');
         end
         else
         begin
            UltimoCPP := ModuloBD.qSS2.fieldbyname('cpp_recalculado2').AsFloat;
            StockAntes := ModuloBD.qSS2.fieldbyname
             ('stock_total_oculto2').AsFloat;
         end;
      end;

      s := 'select DM.id_detmovart,DM.id_mov,DM.preciounit,DM.cant,DM.enstock,'
       + ' DM.mov,DM.costounit,M.tipo,A.impuesto2,DM.cpp_recalculado,' +
       ' DM.cpp_recalculado2, DM.stock_total_oculto,DM.stock_total_oculto2' +
       ' from detmovart DM, movart M, articulo A ' + ' where DM.id_mov>' +
       IntToStr(id_mov) + ' and DM.id_articulo=' + IntToStr(id_articulo) +
       ' and DM.id_mov=M.id_mov and DM.id_articulo=A.id_articulo ' +
       ' and DM.borigen not like ''[E]%'' order by DM.id_detmovart';
      PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando Cpp anterior');

      StockRecalculado := StockAntes;
      CPPRecalculado := UltimoCPP;
      while not ModuloBD.qSS2.Eof do
      begin
         Id_DetMovArt := ModuloBD.qSS2.fieldbyname('id_detmovart').asString;
         TipoMov := ModuloBD.qSS2.fieldbyname('tipo').AsInteger;
         PrecioUnitario := ModuloBD.qSS2.fieldbyname('preciounit').AsFloat;
         cantidad := ModuloBD.qSS2.fieldbyname('cant').AsFloat;
         TotalStock := ModuloBD.qSS2.fieldbyname('enstock').AsFloat;
         mov := ModuloBD.qSS2.fieldbyname('mov').AsInteger;
         CPPSinRecalculo := ModuloBD.qSS2.fieldbyname('costounit').AsFloat;
         Imp2 := (ModuloBD.qSS2.fieldbyname('impuesto2').AsFloat / 100) + 1;
         Id_MovLinea := ModuloBD.qSS2.fieldbyname('id_mov').asString;

         case TipoMov of
            1: // Ingreso Factura
               begin
                  UltimoCPP := (CPPRecalculado * StockRecalculado) +
                   ((PrecioUnitario * Imp2) * cantidad);
                  Try
                     UltimoCPP := UltimoCPP / (StockRecalculado + cantidad);
                  except
                     UltimoCPP := UltimoCPP;
                  end;
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado + cantidad;
               end;
            2: // Transferencia
               begin
                  CPPRecalculado := UltimoCPP;
                  s := 'select D.id_boddestino, B.merma from detmovart D left join bodega B on D.id_boddestino = B.id_bodega  where D.id_detmovart = '
                   + Id_DetMovArt;
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando bodega de Merma en Recalculo');
                  EsMerma := ModuloBD.qSS.fieldbyname('merma').asString;
                  if (EsMerma <> '') and (EsMerma = '1') then
                     StockRecalculado := StockRecalculado - cantidad;
               end;
            4: // Ingreso Guia
               begin
                  UltimoCPP := (CPPRecalculado * StockRecalculado) +
                   ((PrecioUnitario * Imp2) * cantidad);
                  try
                     UltimoCPP := UltimoCPP / (StockRecalculado + cantidad);
                  except
                     UltimoCPP := UltimoCPP;
                  end;
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado + cantidad;
               end;
            5: // Ingreso Nota Credito X Cantidad
               begin
                  CPPRecalculado := UltimoCPP;
                  s := 'select id_factura from nota_credito where id_mov=' +
                   Id_MovLinea;
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando IDFACTURA desde NC');
                  Id_FacturaNC := ModuloBD.qSS.fieldbyname
                   ('id_factura').asString;

                  s := 'select id_factura from factura where id_mov = ' +
                   IntToStr(id_mov);
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando FACTURA para la NC');
                  Id_Fact := ModuloBD.qSS.fieldbyname('id_factura').asString;
                  IF Id_FacturaNC <> Id_Fact then
                  begin
                     // Recalcular CPP y el stock
                     UltimoCPP := (CPPRecalculado * StockRecalculado) +
                      ((PrecioUnitario * Imp2) * cantidad);
                     Try
                        UltimoCPP := UltimoCPP / (StockRecalculado + cantidad);
                     Except
                        UltimoCPP := UltimoCPP;
                     end;
                     CPPRecalculado := UltimoCPP;
                     StockRecalculado := StockRecalculado + cantidad;
                  end;
               end;
            6: // Ingreso Nota Credito X Precio
               begin
                  CPPRecalculado := UltimoCPP;
                  s := 'select id_factura from nota_credito where id_mov=' +
                   Id_MovLinea;
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando IDFACTURA desde NC');
                  Id_FacturaNC := ModuloBD.qSS.fieldbyname
                   ('id_factura').asString;

                  s := 'select id_factura from factura where id_mov = ' +
                   IntToStr(id_mov);
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando FACTURA para la NC');
                  Id_Fact := ModuloBD.qSS.fieldbyname('id_factura').asString;
                  IF Id_FacturaNC <> Id_Fact then
                  begin
                     // Recalcular CPP, ya que el stock no se ve alterado
                     UltimoCPP := (CPPRecalculado * StockRecalculado) +
                      ((PrecioUnitario * Imp2) * cantidad);
                     try
                        UltimoCPP := UltimoCPP / StockRecalculado;
                     Except
                        UltimoCPP := UltimoCPP;
                     end;
                     CPPRecalculado := UltimoCPP;
                  end;
               end;
            7: // Ingreso Nota Debito X Precio
               begin
                  CPPRecalculado := UltimoCPP;
                  s := 'select id_factura from nota_credito where id_mov=' +
                   Id_MovLinea;
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando IDFACTURA desde ND');
                  Id_FacturaNC := ModuloBD.qSS.fieldbyname
                   ('id_factura').asString;

                  s := 'select id_factura from factura where id_mov = ' +
                   IntToStr(id_mov);
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando FACTURA para la ND');
                  Id_Fact := ModuloBD.qSS.fieldbyname('id_factura').asString;
                  IF Id_FacturaNC <> Id_Fact then
                  begin
                     // Cuando es ND X Precio sólo recalcular el CPP
                     UltimoCPP := (CPPRecalculado * StockRecalculado) +
                      ((PrecioUnitario * Imp2) * cantidad);
                     Try
                        UltimoCPP := UltimoCPP / StockRecalculado;
                     Except
                        UltimoCPP := UltimoCPP;
                     end;
                     CPPRecalculado := UltimoCPP;
                  end;
               end;
            8: // Ingreso Nota Ajuste Bodega
               begin
                  CPPRecalculado := CPPSinRecalculo;
               end;
            9: // Edición Factura
               begin
                  UltimoCPP := (CPPRecalculado * StockRecalculado) +
                   ((PrecioUnitario * Imp2) * cantidad);
                  Try
                     UltimoCPP := UltimoCPP / (StockRecalculado + cantidad);
                  Except
                     UltimoCPP := UltimoCPP;
                  end;
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado + cantidad;
               end;
            10: // Rebaje X Receta
               begin
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado - cantidad;
               end;
            11: // Ingreso Nota Debito X Cantidad
               begin
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado + cantidad;
               end;
            21: // Ingreso Producción
               begin
                  // Tipo Mov = -1 //Rebaja del elaborado, puede ser ingrediente de otro elaborado
                  if mov = -1 then
                  begin
                     CPPRecalculado := UltimoCPP;
                     StockRecalculado := StockRecalculado - cantidad;
                  end
                  else if mov = 1 then
                  begin // se comporta igual ke una factura
                     UltimoCPP := (CPPRecalculado * StockRecalculado) +
                      ((PrecioUnitario * Imp2) * cantidad);
                     Try
                        UltimoCPP := UltimoCPP / (StockRecalculado + cantidad);
                     Except
                        UltimoCPP := UltimoCPP;
                     end;
                     CPPRecalculado := UltimoCPP;
                     StockRecalculado := StockRecalculado + cantidad;
                  end;
               end;
            23: // Edición Nota Credito X Cantidad
               begin
                  CPPRecalculado := UltimoCPP;
                  s := 'select id_factura from nota_credito where id_mov=' +
                   Id_MovLinea;
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando IDFACTURA desde NC');
                  Id_FacturaNC := ModuloBD.qSS.fieldbyname
                   ('id_factura').asString;

                  s := 'select id_factura from factura where id_mov = ' +
                   IntToStr(id_mov);
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando FACTURA para la NC');
                  Id_Fact := ModuloBD.qSS.fieldbyname('id_factura').asString;
                  IF Id_FacturaNC <> Id_Fact then
                  begin
                     // Recalcular CPP y el stock
                     UltimoCPP := (CPPRecalculado * StockRecalculado) +
                      ((PrecioUnitario * Imp2) * cantidad);
                     Try
                        UltimoCPP := UltimoCPP / (StockRecalculado + cantidad);
                     Except
                        UltimoCPP := UltimoCPP;
                     end;
                     CPPRecalculado := UltimoCPP;
                     StockRecalculado := StockRecalculado + cantidad;
                  end;
               end;
            29: // Transformación ARTICULO GENERICO
               begin
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado + cantidad;
               end;
            32: // Edición Nota Debito X Cantidad
               begin
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado + cantidad;
               end;
            33: // Elimina Nota Credito/Debito
               begin
               end;
            34: // Elimina Factura
               begin
                  CPPRecalculado := UltimoCPP;
                  // StockRecalculado:=StockRecalculado - Cantidad;
               end;
            39: // Elimina Guia
               begin
                  CPPRecalculado := UltimoCPP;
                  // StockRecalculado:=StockRecalculado - Cantidad;
               end;
            40: // Ajuste de Mermas (Devoluciones)
               begin
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado + cantidad;
               end;
            41: // Edición Guia
               begin
                  UltimoCPP := (CPPRecalculado * StockRecalculado) +
                   ((PrecioUnitario * Imp2) * cantidad);
                  Try
                     UltimoCPP := UltimoCPP / (StockRecalculado + cantidad);
                  Except
                     UltimoCPP := UltimoCPP;
                  end;
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado + cantidad;
               end;
            42: // Consumos Directos
               begin
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado - cantidad;
               end;
            43: // Edición Consumos Directos
               begin
                  CPPRecalculado := UltimoCPP;
                  StockRecalculado := StockRecalculado - cantidad;
               end;
            44: // Elimina Consumo Directo
               begin
               end;
            45: // Edición Producción
               begin

               end;
            46: // Edición Nota Credito X Precio
               begin
                  CPPRecalculado := UltimoCPP;
                  s := 'select id_factura from nota_credito where id_mov=' +
                   Id_MovLinea;
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando IDFACTURA desde NC');
                  Id_FacturaNC := ModuloBD.qSS.fieldbyname
                   ('id_factura').asString;

                  s := 'select id_factura from factura where id_mov = ' +
                   IntToStr(id_mov);
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando FACTURA para la NC');
                  Id_Fact := ModuloBD.qSS.fieldbyname('id_factura').asString;
                  IF Id_FacturaNC <> Id_Fact then
                  begin
                     // Recalcular CPP, ya que el stock no se ve alterado
                     UltimoCPP := (CPPRecalculado * StockRecalculado) +
                      ((PrecioUnitario * Imp2) * cantidad);
                     Try
                        UltimoCPP := UltimoCPP / StockRecalculado;
                     Except
                        UltimoCPP := UltimoCPP;
                     end;
                     CPPRecalculado := UltimoCPP;
                  end;
               end;
            47: // Edición Nota Debito X Precio
               begin
                  CPPRecalculado := UltimoCPP;
                  s := 'select id_factura from nota_credito where id_mov=' +
                   Id_MovLinea;
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando IDFACTURA desde ND');
                  Id_FacturaNC := ModuloBD.qSS.fieldbyname
                   ('id_factura').asString;

                  s := 'select id_factura from factura where id_mov = ' +
                   IntToStr(id_mov);
                  PQueryADO(ModuloBD.qSS, s, 'o',
                   'Buscando FACTURA para la ND');
                  Id_Fact := ModuloBD.qSS.fieldbyname('id_factura').asString;
                  IF Id_FacturaNC <> Id_Fact then
                  begin
                     // Cuando es ND X Precio sólo recalcular el CPP
                     UltimoCPP := (CPPRecalculado * StockRecalculado) +
                      ((PrecioUnitario * Imp2) * cantidad);
                     Try
                        UltimoCPP := UltimoCPP / StockRecalculado;
                     Except
                        UltimoCPP := UltimoCPP;
                     end;
                     CPPRecalculado := UltimoCPP;
                  end;
               end;
         end;

         if ModuloBD.qSS2.fieldbyname('cpp_recalculado').asString = '' then
         begin
            s := 'update detmovart set cpp_recalculado=' +
             Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto = ' +
             Format('%12.2f', [StockRecalculado]) + ' where id_detmovart=' +
             Id_DetMovArt;
            PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualizando CPP Recalculado');
         end
         else
         begin
            s := 'update detmovart set cpp_recalculado2=' +
             Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto2 = ' +
             Format('%12.2f', [StockRecalculado]) + ' where id_detmovart=' +
             Id_DetMovArt;
            PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualizando CPP Recalculado');

            // Tambien se debe actualizar el CPP1 ---> CPP2; STOCK1 ---> STOCK2
            s := 'update detmovart set cpp_recalculado=' +
             Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto = ' +
             Format('%12.2f', [StockRecalculado]) + ' where id_detmovart=' +
             Id_DetMovArt;
            PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualizando CPP Recalculado');

         end;

         ModuloBD.qSS2.Next;
      end;
   end;

   Result := CPPRecalculado;

end;
// **********************************************************************************************
// **********************************************************************************************
// **********************************************************************************************

// **** FUNCIONES QUE VERIFICAN SI EXISTEN DATOS EN LAS TABLAS DE INVENTARIO ********************//
function FnExistenGuias: integer;
var
   s: string;
begin
   s := 'select count(id_guia) as cuantos from guia';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Guias');

   FnExistenGuias := ModuloBD.qSS.fieldbyname('cuantos').AsInteger;
end;

function FnIdGuia: integer;
var
   s: string;
begin
   s := 'select max(id_guia) as maximo from guiahist';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Guias');

   FnIdGuia := ModuloBD.qSS.fieldbyname('maximo').AsInteger + 1;
end;

function FnExistenProducciones: integer;
var
   s: string;
begin
   s := 'select count(id_produccion) as cuantos from produccion';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Producciones');

   FnExistenProducciones := ModuloBD.qSS.fieldbyname('cuantos').AsInteger;
end;

function FnIdProduccion: integer;
var
   s: string;
begin
   s := 'select max(id_produccion) as maximo from produccion_hist';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Producciones');

   FnIdProduccion := ModuloBD.qSS.fieldbyname('maximo').AsInteger + 1;
end;

function FnExistenNC: integer;
var
   s: string;
begin
   s := 'select count(id_notacredito) as cuantos from nota_credito';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Notas Credito');

   FnExistenNC := ModuloBD.qSS.fieldbyname('cuantos').AsInteger;
end;

function FnIdNC: integer;
var
   s: string;
begin
   s := 'select max(id_notacredito) as maximo from nota_credito_hist';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Notas Credito');

   FnIdNC := ModuloBD.qSS.fieldbyname('maximo').AsInteger + 1;
end;

function FnExistenCD: integer;
var
   s: string;
begin
   s := 'select count(id_consumodirecto) as cuantos from consumo_directo';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Consumos Directos');

   FnExistenCD := ModuloBD.qSS.fieldbyname('cuantos').AsInteger;
end;

function FnIdCD: integer;
var
   s: string;
begin
   s := 'select max(id_consumodirecto) as maximo from consumo_directo_hist';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Consumos Directos');

   FnIdCD := ModuloBD.qSS.fieldbyname('maximo').AsInteger + 1;
end;

function FnExistenTransferencias: integer;
var
   s: string;
begin
   s := 'select count(id_transferencia) as cuantos from transferencia';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Transferencias');

   FnExistenTransferencias := ModuloBD.qSS.fieldbyname('cuantos').AsInteger;
end;

function FnIdTransferencia: integer;
var
   s: string;
begin
   s := 'select max(id_transferencia) as maximo from transferenciahist';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Transferencias');

   FnIdTransferencia := ModuloBD.qSS.fieldbyname('maximo').AsInteger + 1;

end;

function FnExistenFacturas: integer;
var
   s: string;
begin
   s := 'select count(id_factura) as cuantos from factura';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Facturas');

   FnExistenFacturas := ModuloBD.qSS.fieldbyname('cuantos').AsInteger;
end;

function FnIdFactura: integer;
var
   s: string;
begin
   s := 'select max(id_factura) as maximo from facturahist';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Facturas');

   FnIdFactura := ModuloBD.qSS.fieldbyname('maximo').AsInteger + 1;

end;
// **********************************************************************************************//

// Funcion a declarar en Shared del BackClientes
function RoundN(X: Extended): Extended;
begin
   Result := Int(X) + Int(Frac(X) * 2);
end;
// ---------------------------------------------

function MontoPalabras(TOT: real): String;
begin
   inwords.selectlocale(56, LANG_SPANISH);
   MontoPalabras := UpperCase(inwords.number(round(TOT), genNeuter) + ' Pesos');
end;

function AlinearTexto(alineacion, largo: integer; texto: string): string;
// alineacion: 0=izquierda  1=derecha
var
   s: string;
   i: integer;
begin
   s := '';
   for i := 1 to largo - Length(texto) do
      s := s + ' ';

   If alineacion = 0 then
      Result := texto + s
   else
      Result := s + texto;
end;

function ImprimeDirecto(port, Data: String): boolean;
var
   B: array [1 .. 100] of char;
   LPTHandle: integer;
   largo: integer;
begin
   FillChar(B, SizeOf(B), #0);
   largo := Length(Data) * 2;
   Move(Data[1], B[1], largo);
   try
      LPTHandle := FileOpen(port, fmOpenWrite);
      Result := FileWrite(LPTHandle, B, SizeOf(B)) <> -1;
   except
      ShowMessage('Error al Imprimir. No se tiene acceso al puerto ' + port);
   end;
   FileClose(LPTHandle);
end;

function ImprimeDocto(id_cliente, id_docto, Ndoc, NRows, invitados, id_mesa,
 Nmesa: integer; Consumo: real; Comentario: string): boolean;
var
   wcant, w, nroitemmax, nroitem, i, j, valor, nrodocto, flag, k: integer;
   h, lines, pu, pt, cod, cant, des, X, nrolineas, dx, dy, resto: integer;
   sql, T, desc, desc_prod, squery, nlocal, tp: String;
   Fecha: TDAtetime;
   Nitems, AnchoGlosa, ancho, cm, xx, dyy, yy, xpu, xcant, xtot,
    PtrIndex: integer;
   punit, cantidad, Total, Pneto, Neto, iva, smonto: real;
   c: char;
   RutMask: TMaskEdit;
   DiaFiscal, Nombre, MontoStr, PrinterName, direccion, rut, giro, vStr, comuna,
    ciudad, telefono, noperador: string;
   Pidx, id_operador: integer;
   vPrinting: boolean;
   puerto: string;
begin
   Nitems := 1;
   With ModuloBD.qSS do
   begin
      // RECUPERO DATOS CLIENTE
      if (id_cliente <> -1) then
      begin
         sql.Clear;
         sql.Add('select * from Clientes where id_cliente=' +
          IntToStr(id_cliente));
         Open;
         Nombre := fieldbyname('Nombre').asString;
         direccion := fieldbyname('Direccion').asString;
         rut := fieldbyname('rut').asString + fieldbyname('dv').asString;
         if (Length(rut) < 9) then
            rut := '0' + rut;
         RutMask := TMaskEdit.Create(application);
         RutMask.text := rut;
         RutMask.editMask := '99.999.999-C';
         giro := fieldbyname('Actividad').asString;
         comuna := fieldbyname('Comuna').asString;
         ciudad := fieldbyname('Ciudad').asString;
         telefono := fieldbyname('Telefono_casa').asString;
         close;
      end
      else
         id_cliente := 0;

      // RECUPERO DATOS DE LA MESA
      sql.Clear;
      sql.Add('Select ndoc,creador from Mesa where id_mesa=' +
       IntToStr(id_mesa));
      Open;

      if Trim(fieldbyname('ndoc').asString) = '' then
         nrodocto := 0
      else
         nrodocto := fieldbyname('ndoc').AsInteger;

      id_operador := fieldbyname('creador').AsInteger;
      close;

      sql.Clear;
      sql.Add('Select nombre from operador where id_operador=' +
       IntToStr(id_operador));
      Open;
      noperador := fieldbyname('nombre').asString;

      Neto := round(Consumo / ((100 + gIVA) / 100));
      iva := Consumo - Neto;

      // EXTRAER CONSUMO PARCILA DE ACUERDO A DOCUMENTO
      squery := 'select Sum(PrecioUnit*cantidad) as Neto from detalle_docto_cliente where id_mesa='
       + IntToStr(id_mesa) + ' and id_tipoDocto=' + IntToStr(id_docto) +
       ' and Ndoc=' + IntToStr(Ndoc);
      PQueryADO(ModuloBD.qSS2, squery, 'o',
       'ImprimeDocto:seleccionando Neto parcial');
      if (ModuloBD.qSS2.fieldbyname('Neto').asString <> '') then
      begin
         Neto := ModuloBD.qSS2.fieldbyname('Neto').AsFloat;
         Consumo := round(Neto * ((100 + gIVA) / 100));
         iva := Consumo - Neto;
         nrodocto := Ndoc;
      end;

      if (Consumo <= 0) then
         Consumo := 0;

      SetDocto_cliente(id_cliente, id_mesa, id_docto, Ndoc, Consumo);
      squery := 'select nombre from conf_sistema';
      PQueryADO(ModuloBD.qSS3, squery, 'o',
       'ImprimeDocto:seleccionando Neto parcial');
      nlocal := ModuloBD.qSS3.fieldbyname('nombre').asString;
      ModuloBD.qSS3.close;

      // NUMERO ITEMS
      ModuloBD.qSS2.sql.Clear;
      ModuloBD.qSS2.sql.Add
       ('select x,y from campo_documento where id_documento=' +
       IntToStr(id_docto) + ' and tipo=''m''');
      ModuloBD.qSS2.Open;
      Nitems := ModuloBD.qSS2.fieldbyname('x').AsInteger;
      if (ModuloBD.qSS2.fieldbyname('y').AsInteger > 0) then
         AnchoGlosa := ModuloBD.qSS2.fieldbyname('y').AsInteger
      else
         AnchoGlosa := 20;

      ModuloBD.qSS.sql.Clear;
      ModuloBD.qSS.sql.Add
       ('select x,y,descripcion from campo_documento where (tipo=''1'') and id_documento='
       + IntToStr(id_docto));
      ModuloBD.qSS.Open;

      // --------------------------------------------------------------------------------------------
      // IMPRESION DIRECTA AL PUERTO
      if (ModuloBD.qSS.fieldbyname('x').asString = '4') then
      begin
         puerto := ModuloBD.qSS.fieldbyname('descripcion').asString;
         If Trim(puerto) = '' then
            puerto := 'lpt1';

         ModuloBD.qSS.sql.Clear;
         ModuloBD.qSS.sql.Add
          ('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='
          + IntToStr(id_docto) + ' order by y,x,tipo');
         ModuloBD.qSS.Open;

         ImprimeDirecto(puerto, chr(27) + chr(33));
         ImprimeDirecto(puerto, chr(27) + 'g');
         ImprimeDirecto(puerto, chr(13));

         while not ModuloBD.qSS.Eof do
         begin
            T := fieldbyname('tipo').asString;
            desc := fieldbyname('Descripcion').asString;
            dx := fieldbyname('x').AsInteger;
            dy := fieldbyname('y').AsInteger;
            w := fieldbyname('w').AsInteger;

            if T = '0' then
            begin
               ImprimeDirecto(puerto, chr(13) + chr(10));
               for i := 1 to w do
                  ImprimeDirecto(puerto, chr(13) + chr(10));
            end;
            if T = '3' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, TimeToStr(Time)));
            // hora
            if T = '4' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, noperador));
            // nombre operador
            if T = '5' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, nlocal));
            // nombre local
            if T = '6' then
            begin // tipo de pago
               squery := 'select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
                + ' and t.factor<>6 and t.factor<>5 and ' + ' f.id_mesa=' +
                IntToStr(id_mesa);
               PQueryADO(ModuloBD.qSS3, squery, 'o',
                'ImprimeDocto:seleccionando Neto parcial');
               while not ModuloBD.qSS3.Eof do
               begin
                  tp := ModuloBD.qSS3.fieldbyname('tipo_pago').asString;
                  smonto := ModuloBD.qSS3.fieldbyname('Monto').AsFloat;
                  ImprimeDirecto(puerto, AlinearTexto(0, w, tp));
                  ModuloBD.qSS3.Next;
               end;
            end;
            if T = 'b' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, Nombre));
            // alineacion: 0=izquierda  1=derecha
            if T = 'c' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, comuna));
            if T = 'd' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, direccion));
            if T = 'e' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, telefono));
            if T = 'f' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, DiaFiscalR));
            if T = 'g' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, giro));
            if T = 'h' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, IntToStr(Nmesa)));
            if T = 'j' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, ciudad));
            if T = 'k' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, IntToStr(nrodocto)));
            if T = 'o' then
               ImprimeDirecto(puerto,
                AlinearTexto(1, w, Format('%15m', [Consumo])));
            if T = 'q' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, IntToStr(id_mesa)));
            if T = 'r' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, RutMask.text));
            if T = 'v' then
               ImprimeDirecto(puerto, ' ');
            if T = 'w' then
               ImprimeDirecto(puerto,
                AlinearTexto(1, w, Format('%15m',
                [Consumo - round(Consumo / ((100 + gIVA) / 100))])));
            if T = 'n' then
               ImprimeDirecto(puerto,
                AlinearTexto(1, w, Format('%15m', [Neto])));
            if T = 'x' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, desc));
            if T = 'z' then
               ImprimeDirecto(puerto,
                AlinearTexto(0, w, MontoPalabras(Consumo)));
            if T = 'l' then
            begin // GLOSA
               lines := 0;
               // X de Precio Unit
               xpu := -1;
               xtot := -1;
               xcant := -1;
               ModuloBD.qSS2.sql.Clear;
               ModuloBD.qSS2.sql.Add
                ('select x,y from campo_documento where id_documento=' +
                IntToStr(id_docto) + ' and tipo=''p''');
               ModuloBD.qSS2.Open;
               if not ModuloBD.qSS2.Eof then
               begin
                  xpu := ModuloBD.qSS2.fieldbyname('x').AsInteger * xx;
                  Pneto := ModuloBD.qSS2.fieldbyname('x').AsInteger;
               end;
               ModuloBD.qSS2.close;

               // X de Total
               ModuloBD.qSS2.sql.Clear;
               ModuloBD.qSS2.sql.Add
                ('select x from campo_documento where id_documento=' +
                IntToStr(id_docto) + ' and tipo=''t''');
               ModuloBD.qSS2.Open;
               if not ModuloBD.qSS2.Eof then
               begin
                  xtot := ModuloBD.qSS2.fieldbyname('x').AsInteger * xx;
               end;
               ModuloBD.qSS2.close;

               // X CANTIDAD
               ModuloBD.qSS2.sql.Clear;
               ModuloBD.qSS2.sql.Add
                ('select x,w from campo_documento where id_documento=' +
                IntToStr(id_docto) + ' and tipo=''a''');
               ModuloBD.qSS2.Open;
               if not ModuloBD.qSS2.Eof then
               begin
                  xcant := ModuloBD.qSS2.fieldbyname('x').AsInteger * xx;
                  wcant := ModuloBD.qSS2.fieldbyname('w').AsInteger;
               end;
               ModuloBD.qSS2.close;
               squery := 'select * from detalle_docto_cliente where id_mesa=' +
                IntToStr(id_mesa) + ' and id_tipoDocto=' + IntToStr(id_docto) +
                ' and Ndoc=' + IntToStr(Ndoc);
               PQueryADO(ModuloBD.qSS2, squery, 'o',
                'ImprimeDocto:seleccionando items de docto');
               if (Nitems <= 1) then
               begin // DOCUMENTOS SIN DETALLE
                  case dx of
                     1:
                        begin // ORDENAMIENTO CANT DESCP PRECIO TOTAL
                           lines := lines + 1;
                           if (xcant <> -1) then
                              ImprimeDirecto(puerto,
                               AlinearTexto(0, w, Format('%d', [invitados])));
                           if (Comentario = '') then
                              Comentario := 'CONSUMO ';
                           ImprimeDirecto(puerto,
                            AlinearTexto(0, w, Comentario));
                           if (xpu <> -1) then
                              ImprimeDirecto(puerto,
                               AlinearTexto(1, w,
                               Format('%15m', [Consumo / invitados])));
                           if (xtot <> -1) then
                              ImprimeDirecto(puerto,
                               AlinearTexto(1, w, Format('%15m', [Consumo])));
                           ImprimeDirecto(puerto, '  ');
                        end
                  end;
               end
               else
               begin
                  while ((Not ModuloBD.qSS2.Eof) and (Nitems <> 1)) do
                  begin
                     lines := lines + 1;
                     // imprimir consumo detallado en guia nro y precio unit y precio total
                     ModuloBD.qSS3.close;
                     ModuloBD.qSS3.sql.Clear;
                     ModuloBD.qSS3.sql.Add
                      ('select w from campo_documento where id_documento=' +
                      IntToStr(id_docto) + ' and tipo=''l''');
                     ModuloBD.qSS3.Open;
                     if not ModuloBD.qSS3.Eof then
                     begin
                        ancho := ModuloBD.qSS3.fieldbyname('w').AsInteger;
                     end;
                     ModuloBD.qSS3.close;
                     cantidad := ModuloBD.qSS2.fieldbyname('cantidad').AsFloat;
                     desc_prod := copy(ModuloBD.qSS2.fieldbyname('desc_prod')
                      .asString, 0, ancho);
                     // --------------------------
                     if (Pneto >= 1) then
                        punit := ModuloBD.qSS2.fieldbyname('PrecioUnit').AsFloat
                     else
                        punit := ModuloBD.qSS2.fieldbyname('PrecioUnit').AsFloat
                         * ((100 + gIVA) / 100);
                     Case dx of
                        1:
                           begin // ORDENAMIENTO CANT DESCP PRECIO TOTAL
                              ImprimeDirecto(puerto, StringOfChar(' ', wcant));
                              // margen
                              If (Frac(cantidad) <> 0) then
                                 ImprimeDirecto(puerto,
                                  AlinearTexto(1, wcant,
                                  Format('%6.2f ', [cantidad])))
                              else
                                 ImprimeDirecto(puerto,
                                  AlinearTexto(1, wcant,
                                  Format('%6.0f ', [cantidad])));
                              ImprimeDirecto(puerto, ' ');
                              ImprimeDirecto(puerto,
                               AlinearTexto(0, w, Format('%-s', [desc_prod])));
                              if (xpu <> -1) then
                              begin
                                 ImprimeDirecto(puerto,
                                  AlinearTexto(1, 9, Format('%15m', [punit])));
                                 ImprimeDirecto(puerto, ' ');
                              end;
                              if (xtot <> -1) then
                                 ImprimeDirecto(puerto,
                                  AlinearTexto(1, 9,
                                  Format('%15m', [punit * cantidad])));
                              ImprimeDirecto(puerto, chr(13) + chr(10));
                           end;
                        2:
                           begin // ORDENAMIENTO DESCP CANT PRECIO TOTAL
                              ImprimeDirecto(puerto, StringOfChar(' ', wcant));
                              // margen
                              ImprimeDirecto(puerto,
                               AlinearTexto(0, w, Format('%-s', [desc_prod])));
                              ImprimeDirecto(puerto, ' ');
                              If (Frac(cantidad) <> 0) then
                                 ImprimeDirecto(puerto,
                                  AlinearTexto(1, wcant,
                                  Format('%6.2f ', [cantidad])))
                              else
                                 ImprimeDirecto(puerto,
                                  AlinearTexto(1, wcant,
                                  Format('%6.0f ', [cantidad])));
                              if (xpu <> -1) then
                              begin
                                 ImprimeDirecto(puerto,
                                  AlinearTexto(1, w, Format('%15m', [punit])));
                                 ImprimeDirecto(puerto, ' ');
                              end;
                              if (xtot <> -1) then
                                 ImprimeDirecto(puerto,
                                  AlinearTexto(1, 9,
                                  Format('%15m', [punit * cantidad])));
                              ImprimeDirecto(puerto, chr(13) + chr(10));
                           end;
                     end;
                     ModuloBD.qSS2.Next;
                  end;
               end;
               for i := 1 to Nitems - lines do
                  ImprimeDirecto(puerto, chr(13) + chr(10));
            end; // del tipo L (detalle de productos)

            ModuloBD.qSS.Next;
         end; // del while
         Exit;
      end; // del tipo 4, impresion directa al puerto
      // --------------------------------------------------------------------------------------------

      // RECUPERO DATOS IMPRESORA
      sql.Clear;
      sql.Add('select * from Tipo_docto where id_tipodocto=' +
       IntToStr(id_docto));
      Open;
      PrinterName := '';
      k := 1;
      While (k <= Length(fieldbyname('Documento').asString)) and
       (fieldbyname('Documento').asString[k] <> '-') do
      begin
         PrinterName := PrinterName + fieldbyname('Documento').asString[k];
         k := k + 1;
      end;
      close;
      PtrIndex := LocalPrintIdx(PrinterName);
      If (PtrIndex <> -100) then
         Printer.printerindex := PtrIndex
      else
         Exit;
      vPrinting := Printer.printing;
      while vPrinting do
      begin
         vPrinting := Printer.printing;
      end;

      ModuloBD.qSS.sql.Clear;
      ModuloBD.qSS.sql.Add
       ('select x,y,descripcion from campo_documento where (tipo=''1'') and id_documento='
       + IntToStr(id_docto));
      ModuloBD.qSS.Open;

      // IMPRESION DIRECTA O CON DRIVER
      if (NOT ModuloBD.qSS.Eof) then
      begin
         // LPT1 X='' o X=1
         if (ModuloBD.qSS.fieldbyname('y').asString <> '') then
            h := ModuloBD.qSS.fieldbyname('y').AsInteger
         else
            h := 10;
         // VIA DRIVER CONSTRUYENDO STRINGS
         if (ModuloBD.qSS.fieldbyname('x').asString = '2') then
         begin
            ModuloBD.qSS3.sql.Clear;
            ModuloBD.qSS3.sql.Add
             ('select y from campo_documento where (tipo=''1'') and id_documento='
             + IntToStr(id_docto));
            ModuloBD.qSS3.Open;
            h := 10;
            if (not ModuloBD.qSS3.Eof) then
               if (ModuloBD.qSS3.fieldbyname('y').asString <> '') then
                  h := ModuloBD.qSS3.fieldbyname('y').AsInteger;
            // RECUPERO DATOS X,Y DE DOCUMENTO
            sql.Clear;
            sql.Add('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='
             + IntToStr(id_docto) + ' order by y,x,tipo');
            Open;
            ModuloBD.qSS2.close;
            Printer.BeginDoc;
            Printer.canvas.font.Size := 10;
            Printer.canvas.font.name := Printer.fonts[0];
            Pidx := 0;
            while not Eof do
            begin
               T := fieldbyname('tipo').asString;
               desc := fieldbyname('Descripcion').asString;
               dx := fieldbyname('x').AsInteger;
               dy := fieldbyname('y').AsInteger;
               w := fieldbyname('w').AsInteger;
               if T = '0' then
               begin
                  Printer.canvas.TextOut(0, Pidx, vStr);
                  Pidx := Pidx + h;
                  vStr := '';
                  for i := 1 to w do
                  begin
                     Printer.canvas.TextOut(0, Pidx, vStr);
                     Pidx := Pidx + h;
                  end;
               end;
               if T = '3' then
                  vStr := vStr + LBrush(TimeToStr(Time), w);
               if T = '4' then
                  vStr := vStr + LBrush(noperador, w);
               if T = '5' then
                  vStr := vStr + LBrush(nlocal, w);
               if T = '6' then
               begin // tipo de pago
                  squery := 'select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
                   + ' and t.factor<>6 and t.factor<>5 and ' + ' f.id_mesa=' +
                   IntToStr(id_mesa);
                  PQueryADO(ModuloBD.qSS3, squery, 'o',
                   'ImprimeDocto:seleccionando Neto parcial');
                  while not ModuloBD.qSS3.Eof do
                  begin
                     tp := ModuloBD.qSS3.fieldbyname('tipo_pago').asString;
                     smonto := ModuloBD.qSS3.fieldbyname('Monto').AsFloat;
                     vStr := vStr + tp;
                     ModuloBD.qSS3.Next;
                  end;
               end;
               if T = 'b' then
                  vStr := vStr + LBrush(Nombre, w);
               if T = 'c' then
                  vStr := vStr + LBrush(comuna, w);
               if T = 'd' then
                  vStr := vStr + LBrush(direccion, w);
               if T = 'e' then
                  vStr := vStr + LBrush(telefono, w);
               if T = 'f' then
                  vStr := vStr + LBrush(DiaFiscalR, w);
               if T = 'g' then
                  vStr := vStr + LBrush(giro, w);
               if T = 'h' then
                  vStr := vStr + LBrush(IntToStr(Nmesa), w);
               if T = 'j' then
                  vStr := vStr + LBrush(ciudad, w);
               if T = 'k' then
                  vStr := vStr + LBrush(IntToStr(nrodocto), w);
               if T = 'o' then
                  vStr := vStr + RBrush(Format('%15m', [Consumo]), w);
               if T = 'q' then
                  vStr := vStr + LBrush(IntToStr(id_mesa), w);
               if T = 'r' then
                  vStr := vStr + LBrush(RutMask.text, w);
               if T = 'v' then
                  vStr := vStr + Fill(' ', w);
               if T = 'w' then
                  vStr := vStr +
                   RBrush(Format('%15m',
                   [Consumo - round(Consumo / ((100 + gIVA) / 100))]), w);
               if T = 'n' then
                  vStr := vStr + RBrush(Format('%15m', [Neto]), w);
               if T = 'x' then
                  vStr := vStr + LBrush(desc, w);
               if T = 'z' then
                  vStr := vStr + LBrush(MontoPalabras(Consumo), w);
               if T = 'l' then
               begin // GLOSA
                  lines := 0;
                  // X de Precio Unit
                  xpu := -1;
                  xtot := -1;
                  xcant := -1;
                  ModuloBD.qSS2.sql.Clear;
                  ModuloBD.qSS2.sql.Add
                   ('select x,y from campo_documento where id_documento=' +
                   IntToStr(id_docto) + ' and tipo=''p''');
                  ModuloBD.qSS2.Open;
                  if not ModuloBD.qSS2.Eof then
                  begin
                     xpu := ModuloBD.qSS2.fieldbyname('x').AsInteger * xx;
                     Pneto := ModuloBD.qSS2.fieldbyname('x').AsInteger;
                  end;
                  ModuloBD.qSS2.close;

                  // X de Total
                  ModuloBD.qSS2.sql.Clear;
                  ModuloBD.qSS2.sql.Add
                   ('select x from campo_documento where id_documento=' +
                   IntToStr(id_docto) + ' and tipo=''t''');
                  ModuloBD.qSS2.Open;
                  if not ModuloBD.qSS2.Eof then
                  begin
                     xtot := ModuloBD.qSS2.fieldbyname('x').AsInteger * xx;
                  end;
                  ModuloBD.qSS2.close;

                  // X CANTIDAD
                  ModuloBD.qSS2.sql.Clear;
                  ModuloBD.qSS2.sql.Add
                   ('select x,w from campo_documento where id_documento=' +
                   IntToStr(id_docto) + ' and tipo=''a''');
                  ModuloBD.qSS2.Open;
                  if not ModuloBD.qSS2.Eof then
                  begin
                     xcant := ModuloBD.qSS2.fieldbyname('x').AsInteger * xx;
                     wcant := ModuloBD.qSS2.fieldbyname('w').AsInteger;
                  end;
                  ModuloBD.qSS2.close;
                  squery := 'select * from detalle_docto_cliente where id_mesa='
                   + IntToStr(id_mesa) + ' and id_tipoDocto=' +
                   IntToStr(id_docto) + ' and Ndoc=' + IntToStr(Ndoc);
                  PQueryADO(ModuloBD.qSS2, squery, 'o',
                   'ImprimeDocto:seleccionando items de docto');
                  if (Nitems <= 1) then
                  begin // DOCUMENTOS SIN DETALLE
                     case dx of
                        1:
                           begin // ORDENAMIENTO CANT DESCP PRECIO TOTAL
                              if (xcant <> -1) then
                                 vStr := LBrush(Format('%d', [invitados]), w);
                              if (Comentario = '') then
                                 Comentario := 'CONSUMO ';
                              vStr := vStr + LBrush(Comentario, w);
                              if (xpu <> -1) then
                                 vStr := vStr +
                                  RBrush(Format('%15m',
                                  [Consumo / invitados]), w);
                              if (xtot <> -1) then
                                 vStr := vStr +
                                  RBrush(Format('%15m', [Consumo]), w);
                              Printer.canvas.TextOut(0, Pidx, vStr);
                              Printer.canvas.TextOut(0, Pidx,
                               chr($96) + chr($97));
                              vStr := '';
                              Pidx := Pidx + h;
                           end
                     end;
                  end
                  else
                  begin
                     while ((Not ModuloBD.qSS2.Eof) and (Nitems <> 1)) do
                     begin
                        lines := lines + 1;
                        // imprimir consumo detallado en guia nro y precio unit y precio total
                        cantidad := ModuloBD.qSS2.fieldbyname
                         ('cantidad').AsFloat;
                        desc_prod := ModuloBD.qSS2.fieldbyname
                         ('desc_prod').asString;
                        if (Pneto >= 1) then
                           punit := ModuloBD.qSS2.fieldbyname
                            ('PrecioUnit').AsFloat
                        else
                           punit := ModuloBD.qSS2.fieldbyname('PrecioUnit')
                            .AsFloat * ((100 + gIVA) / 100);
                        Case dx of
                           1:
                              begin // ORDENAMIENTO CANT DESCP PRECIO TOTAL
                                 If (Frac(cantidad) <> 0) then
                                    vStr := vStr +
                                     RBrush(Format('%6.2f ', [cantidad]), wcant)
                                 else
                                    vStr := vStr +
                                     RBrush(Format('%6.0f ', [cantidad]
                                     ), wcant);
                                 vStr := vStr + '  ';
                                 vStr := vStr +
                                  LBrush(Format('%-s', [desc_prod]), w);
                                 if (xpu <> -1) then
                                 begin
                                    vStr := vStr +
                                     RBrush(Format('%15m', [punit]), 9);
                                    vStr := vStr + '  ';
                                 end;
                                 if (xtot <> -1) then
                                    vStr := vStr +
                                     RBrush(Format('%15m',
                                     [punit * cantidad]), 9);
                                 vStr := vStr + '  ';
                                 Printer.canvas.TextOut(0, Pidx, vStr);
                                 vStr := '';
                                 Pidx := Pidx + h;
                              end;
                           2:
                              begin // ORDENAMIENTO DESCP CANT PRECIO TOTAL
                                 vStr := vStr +
                                  LBrush(Format('%-s', [desc_prod]), w);
                                 vStr := vStr + '  ';
                                 If (Frac(cantidad) <> 0) then
                                    vStr := vStr +
                                     RBrush(Format('%6.2f ', [cantidad]), wcant)
                                 else
                                    vStr := vStr +
                                     RBrush(Format('%6.0f ', [cantidad]
                                     ), wcant);
                                 if (xpu <> -1) then
                                 begin
                                    vStr := vStr +
                                     RBrush(Format('%15m', [punit]), 9);
                                    vStr := vStr + '  ';
                                 end;
                                 if (xtot <> -1) then
                                    vStr := vStr +
                                     RBrush(Format('%15m',
                                     [punit * cantidad]), 9);
                                 vStr := vStr + ' ';
                                 Printer.canvas.TextOut(0, Pidx, vStr);
                                 Pidx := Pidx + h;
                                 vStr := '';
                              end;
                        end;
                        ModuloBD.qSS2.Next;
                     end;
                     for i := 1 to Nitems - lines do
                        Printer.canvas.TextOut(0, Pidx, vStr);
                     Pidx := Pidx + h;
                  end // else
               end; // GLOSA
               Next;
            end; // fin while encabezado
            Printer.enddoc;
         end; // Fin VIA DRIVERS
      end;
   end;
end; // fin procedure

function ImprimeDoctoGuiaTransferencia(id_cliente, id_docto, Ndoc, NRows,
 invitados, id_mesa, Nmesa: integer; Consumo: real; Comentario: string)
 : boolean;
var
   wcant, w, nroitemmax, nroitem, i, j, valor, nrodocto, flag, k: integer;
   h, lines, pu, pt, cod, cant, des, X, nrolineas, dx, dy, resto: integer;
   sql, T, desc, desc_prod, squery, nlocal, tp, s, dd_prod: String;
   Fecha: TDAtetime;
   Nitems, AnchoGlosa, ancho, cm, xx, dyy, yy, xpu, xcant, xtot,
    PtrIndex: integer;
   punit, cantidad, Total, Pneto, Neto, iva, smonto, impuesto2: real;
   c: char;
   RutMask: TMaskEdit;
   DiaFiscal, Nombre, MontoStr, PrinterName, direccion, rut, giro, vStr, comuna,
    ciudad, telefono, noperador: string;
   Pidx, id_operador: integer;
   vPrinting: boolean;
   puerto: string;
begin
   Nitems := 1;
   With ModuloBD.qSS do
   begin
      // RECUPERO DATOS CLIENTE
      if (id_cliente <> -1) then
      begin
         sql.Clear;
         sql.Add('select * from Clientes where id_cliente=' +
          IntToStr(id_cliente));
         Open;
         Nombre := fieldbyname('Nombre').asString;
         direccion := fieldbyname('Direccion').asString;
         rut := fieldbyname('rut').asString + fieldbyname('dv').asString;
         if (Length(rut) < 9) then
            rut := '0' + rut;
         RutMask := TMaskEdit.Create(application);
         RutMask.text := rut;
         RutMask.editMask := '99.999.999-C';
         giro := fieldbyname('Actividad').asString;
         comuna := fieldbyname('Comuna').asString;
         ciudad := fieldbyname('Ciudad').asString;
         telefono := fieldbyname('Telefono_casa').asString;
         close;
      end
      else
         id_cliente := 0;

      // RECUPERO DATOS DE LA MESA
      sql.Clear;
      sql.Add('Select ndoc,creador from Mesa where id_mesa=' +
       IntToStr(id_mesa));
      Open;

      if Trim(fieldbyname('ndoc').asString) = '' then
         nrodocto := 0
      else
         nrodocto := fieldbyname('ndoc').AsInteger;

      id_operador := fieldbyname('creador').AsInteger;
      close;

      sql.Clear;
      sql.Add('Select nombre from operador where id_operador=' +
       IntToStr(id_operador));
      Open;
      noperador := fieldbyname('nombre').asString;

      Neto := round(Consumo / ((100 + gIVA) / 100));
      iva := Consumo - Neto;

      // EXTRAER CONSUMO PARCILA DE ACUERDO A DOCUMENTO
      squery := 'select Sum(PrecioUnit*cantidad) as Neto from detalle_docto_cliente where id_mesa='
       + IntToStr(id_mesa) + ' and id_tipoDocto=' + IntToStr(id_docto) +
       ' and Ndoc=' + IntToStr(Ndoc);
      PQueryADO(ModuloBD.qSS2, squery, 'o',
       'ImprimeDocto:seleccionando Neto parcial');
      if (ModuloBD.qSS2.fieldbyname('Neto').asString <> '') then
      begin
         Neto := ModuloBD.qSS2.fieldbyname('Neto').AsFloat;
         Consumo := round(Neto * ((100 + gIVA) / 100));
         iva := Consumo - Neto;
         nrodocto := Ndoc;
      end;

      if (Consumo <= 0) then
         Consumo := 0;

      SetDocto_cliente(id_cliente, id_mesa, id_docto, Ndoc, Consumo);

      // IMPUESTO 2
      s := 'select sum(dc.preciounit * dc.cantidad * ((a.impuesto2/100)+1)) as NetoImpuesto2 '
       + ' from detalle_docto_cliente dc, articulo a where dc.id_mesa=' +
       IntToStr(id_mesa) + ' and dc.id_articulo=a.id_articulo and dc.ndoc=' +
       IntToStr(Ndoc);
      PQueryADO(ModuloBD.qSS2, s, 'o', 'Obteniendo Impuesto2');
      if (ModuloBD.qSS2.fieldbyname('NetoImpuesto2').asString <> '') then
      begin
         impuesto2 := ModuloBD.qSS2.fieldbyname('NetoImpuesto2').AsFloat - Neto;
         Consumo := Consumo + impuesto2;
      end;

      squery := 'select nombre from conf_sistema';
      PQueryADO(ModuloBD.qSS3, squery, 'o',
       'ImprimeDocto:seleccionando Neto parcial');
      nlocal := ModuloBD.qSS3.fieldbyname('nombre').asString;
      ModuloBD.qSS3.close;

      // NUMERO ITEMS
      ModuloBD.qSS2.sql.Clear;
      ModuloBD.qSS2.sql.Add
       ('select x,y from campo_documento where id_documento=' +
       IntToStr(id_docto) + ' and tipo=''m''');
      ModuloBD.qSS2.Open;
      Nitems := ModuloBD.qSS2.fieldbyname('x').AsInteger;
      if (ModuloBD.qSS2.fieldbyname('y').AsInteger > 0) then
         AnchoGlosa := ModuloBD.qSS2.fieldbyname('y').AsInteger
      else
         AnchoGlosa := 20;

      ModuloBD.qSS.sql.Clear;
      ModuloBD.qSS.sql.Add
       ('select x,y,descripcion from campo_documento where (tipo=''1'') and id_documento='
       + IntToStr(id_docto));
      ModuloBD.qSS.Open;

      // --------------------------------------------------------------------------------------------
      // IMPRESION DIRECTA AL PUERTO
      if (ModuloBD.qSS.fieldbyname('x').asString = '4') then
      begin
         puerto := ModuloBD.qSS.fieldbyname('descripcion').asString;
         If Trim(puerto) = '' then
            puerto := 'lpt1';

         ModuloBD.qSS.sql.Clear;
         ModuloBD.qSS.sql.Add
          ('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='
          + IntToStr(id_docto) + ' order by y,x,tipo');
         ModuloBD.qSS.Open;

         ImprimeDirecto(puerto, chr(27) + chr(33));
         ImprimeDirecto(puerto, chr(27) + 'g');
         ImprimeDirecto(puerto, chr(13));

         while not ModuloBD.qSS.Eof do
         begin
            T := fieldbyname('tipo').asString;
            desc := fieldbyname('Descripcion').asString;
            dx := fieldbyname('x').AsInteger;
            dy := fieldbyname('y').AsInteger;
            w := fieldbyname('w').AsInteger;

            if T = '0' then
            begin
               ImprimeDirecto(puerto, chr(13) + chr(10));
               for i := 1 to w do
                  ImprimeDirecto(puerto, chr(13) + chr(10));
            end;
            if T = '3' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, TimeToStr(Time)));
            // hora
            if T = '4' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, noperador));
            // nombre operador
            if T = '5' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, nlocal));
            // nombre local
            if T = '6' then
            begin // tipo de pago
               squery := 'select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
                + ' and t.factor<>6 and t.factor<>5 and ' + ' f.id_mesa=' +
                IntToStr(id_mesa);
               PQueryADO(ModuloBD.qSS3, squery, 'o',
                'ImprimeDocto:seleccionando Neto parcial');
               while not ModuloBD.qSS3.Eof do
               begin
                  tp := ModuloBD.qSS3.fieldbyname('tipo_pago').asString;
                  smonto := ModuloBD.qSS3.fieldbyname('Monto').AsFloat;
                  ImprimeDirecto(puerto, AlinearTexto(0, w, tp));
                  ModuloBD.qSS3.Next;
               end;
            end;

            if T = '7' then
               ImprimeDirecto(puerto,
                AlinearTexto(1, w, Format('%15m', [impuesto2]))); // IMPUESTO2
            if T = 'b' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, Nombre));
            // alineacion: 0=izquierda  1=derecha
            if T = 'c' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, comuna));
            if T = 'd' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, direccion));
            if T = 'e' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, telefono));
            if T = 'f' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, DiaFiscalR));
            if T = 'g' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, giro));
            if T = 'h' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, IntToStr(Nmesa)));
            if T = 'j' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, ciudad));
            if T = 'k' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, IntToStr(nrodocto)));
            if T = 'o' then
               ImprimeDirecto(puerto,
                AlinearTexto(1, w, Format('%15m', [Consumo])));
            if T = 'q' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, IntToStr(id_mesa)));
            if T = 'r' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, RutMask.text));
            if T = 'v' then
               ImprimeDirecto(puerto, ' ');
            if T = 'w' then
               ImprimeDirecto(puerto,
                AlinearTexto(1, w, Format('%15m', [iva])));
            if T = 'n' then
               ImprimeDirecto(puerto,
                AlinearTexto(1, w, Format('%15m', [Neto])));
            if T = 'x' then
               ImprimeDirecto(puerto, AlinearTexto(0, w, desc));
            if T = 'z' then
               ImprimeDirecto(puerto,
                AlinearTexto(0, w, MontoPalabras(Consumo)));
            if T = 'l' then
            begin // GLOSA
               lines := 0;
               // X de Precio Unit
               xpu := -1;
               xtot := -1;
               xcant := -1;
               ModuloBD.qSS2.sql.Clear;
               ModuloBD.qSS2.sql.Add
                ('select x,y from campo_documento where id_documento=' +
                IntToStr(id_docto) + ' and tipo=''p''');
               ModuloBD.qSS2.Open;
               if not ModuloBD.qSS2.Eof then
               begin
                  xpu := ModuloBD.qSS2.fieldbyname('x').AsInteger * xx;
                  Pneto := ModuloBD.qSS2.fieldbyname('x').AsInteger;
               end;
               ModuloBD.qSS2.close;

               // X de Total
               ModuloBD.qSS2.sql.Clear;
               ModuloBD.qSS2.sql.Add
                ('select x from campo_documento where id_documento=' +
                IntToStr(id_docto) + ' and tipo=''t''');
               ModuloBD.qSS2.Open;
               if not ModuloBD.qSS2.Eof then
               begin
                  xtot := ModuloBD.qSS2.fieldbyname('x').AsInteger * xx;
               end;
               ModuloBD.qSS2.close;

               // X CANTIDAD
               ModuloBD.qSS2.sql.Clear;
               ModuloBD.qSS2.sql.Add
                ('select x,w from campo_documento where id_documento=' +
                IntToStr(id_docto) + ' and tipo=''a''');
               ModuloBD.qSS2.Open;
               if not ModuloBD.qSS2.Eof then
               begin
                  xcant := ModuloBD.qSS2.fieldbyname('x').AsInteger * xx;
                  wcant := ModuloBD.qSS2.fieldbyname('w').AsInteger;
               end;
               ModuloBD.qSS2.close;
               squery := 'select * from detalle_docto_cliente where id_mesa=' +
                IntToStr(id_mesa) + ' and id_tipoDocto=' + IntToStr(id_docto) +
                ' and Ndoc=' + IntToStr(Ndoc);
               PQueryADO(ModuloBD.qSS2, squery, 'o',
                'ImprimeDocto:seleccionando items de docto');
               if (Nitems <= 1) then
               begin // DOCUMENTOS SIN DETALLE
                  case dx of
                     1:
                        begin // ORDENAMIENTO CANT DESCP PRECIO TOTAL
                           lines := lines + 1;
                           if (xcant <> -1) then
                              ImprimeDirecto(puerto,
                               AlinearTexto(0, w, Format('%d', [invitados])));
                           if (Comentario = '') then
                              Comentario := 'CONSUMO ';
                           ImprimeDirecto(puerto,
                            AlinearTexto(0, w, Comentario));
                           if (xpu <> -1) then
                              ImprimeDirecto(puerto,
                               AlinearTexto(1, w,
                               Format('%15m', [Consumo / invitados])));
                           if (xtot <> -1) then
                              ImprimeDirecto(puerto,
                               AlinearTexto(1, w, Format('%15m', [Consumo])));
                           ImprimeDirecto(puerto, '  ');
                        end
                  end;
               end
               else
               begin
                  while ((Not ModuloBD.qSS2.Eof) and (Nitems <> 1)) do
                  begin
                     lines := lines + 1;
                     // imprimir consumo detallado en guia nro y precio unit y precio total
                     ModuloBD.qSS3.close;
                     ModuloBD.qSS3.sql.Clear;
                     ModuloBD.qSS3.sql.Add
                      ('select w from campo_documento where id_documento=' +
                      IntToStr(id_docto) + ' and tipo=''l''');
                     ModuloBD.qSS3.Open;
                     if not ModuloBD.qSS3.Eof then
                     begin
                        ancho := ModuloBD.qSS3.fieldbyname('w').AsInteger;
                     end;
                     ModuloBD.qSS3.close;
                     cantidad := ModuloBD.qSS2.fieldbyname('cantidad').AsFloat;
                     dd_prod := '(COD: ' +
                      Trim(ModuloBD.qSS2.fieldbyname('id_articulo').asString) +
                      ') ' + Trim(ModuloBD.qSS2.fieldbyname('desc_prod')
                      .asString);
                     desc_prod := copy(dd_prod, 0, ancho);
                     // --------------------------
                     if (Pneto >= 1) then
                        punit := ModuloBD.qSS2.fieldbyname('PrecioUnit').AsFloat
                     else
                        punit := ModuloBD.qSS2.fieldbyname('PrecioUnit').AsFloat
                         * ((100 + gIVA) / 100);
                     Case dx of
                        1:
                           begin // ORDENAMIENTO CANT DESCP PRECIO TOTAL
                              ImprimeDirecto(puerto, StringOfChar(' ', wcant));
                              // margen
                              If (Frac(cantidad) <> 0) then
                                 ImprimeDirecto(puerto,
                                  AlinearTexto(1, wcant,
                                  Format('%6.2f ', [cantidad])))
                              else
                                 ImprimeDirecto(puerto,
                                  AlinearTexto(1, wcant,
                                  Format('%6.0f ', [cantidad])));
                              ImprimeDirecto(puerto, ' ');
                              ImprimeDirecto(puerto,
                               AlinearTexto(0, w, Format('%-s', [desc_prod])));
                              if (xpu <> -1) then
                              begin
                                 ImprimeDirecto(puerto,
                                  AlinearTexto(1, 9, Format('%15m', [punit])));
                                 ImprimeDirecto(puerto, ' ');
                              end;
                              if (xtot <> -1) then
                                 ImprimeDirecto(puerto,
                                  AlinearTexto(1, 9,
                                  Format('%15m', [punit * cantidad])));
                              ImprimeDirecto(puerto, chr(13) + chr(10));
                           end;
                        2:
                           begin // ORDENAMIENTO DESCP CANT PRECIO TOTAL
                              ImprimeDirecto(puerto, StringOfChar(' ', wcant));
                              // margen
                              ImprimeDirecto(puerto,
                               AlinearTexto(0, w, Format('%-s', [desc_prod])));
                              ImprimeDirecto(puerto, ' ');
                              If (Frac(cantidad) <> 0) then
                                 ImprimeDirecto(puerto,
                                  AlinearTexto(1, wcant,
                                  Format('%6.2f ', [cantidad])))
                              else
                                 ImprimeDirecto(puerto,
                                  AlinearTexto(1, wcant,
                                  Format('%6.0f ', [cantidad])));
                              if (xpu <> -1) then
                              begin
                                 ImprimeDirecto(puerto,
                                  AlinearTexto(1, w, Format('%15m', [punit])));
                                 ImprimeDirecto(puerto, ' ');
                              end;
                              if (xtot <> -1) then
                                 ImprimeDirecto(puerto,
                                  AlinearTexto(1, 9,
                                  Format('%15m', [punit * cantidad])));
                              ImprimeDirecto(puerto, chr(13) + chr(10));
                           end;
                     end;
                     ModuloBD.qSS2.Next;
                  end;
               end;
               for i := 1 to Nitems - lines do
                  ImprimeDirecto(puerto, chr(13) + chr(10));
            end; // del tipo L (detalle de productos)

            ModuloBD.qSS.Next;
         end; // del while
         Exit;
      end; // del tipo 4, impresion directa al puerto
      // --------------------------------------------------------------------------------------------

      // RECUPERO DATOS IMPRESORA
      sql.Clear;
      sql.Add('select * from Tipo_docto where id_tipodocto=' +
       IntToStr(id_docto));
      Open;
      PrinterName := '';
      k := 1;
      While (k <= Length(fieldbyname('Documento').asString)) and
       (fieldbyname('Documento').asString[k] <> '-') do
      begin
         PrinterName := PrinterName + fieldbyname('Documento').asString[k];
         k := k + 1;
      end;
      close;
      PtrIndex := LocalPrintIdx(PrinterName);
      If (PtrIndex <> -100) then
         Printer.printerindex := PtrIndex
      else
         Exit;
      vPrinting := Printer.printing;
      while vPrinting do
      begin
         vPrinting := Printer.printing;
      end;

      ModuloBD.qSS.sql.Clear;
      ModuloBD.qSS.sql.Add
       ('select x,y,descripcion from campo_documento where (tipo=''1'') and id_documento='
       + IntToStr(id_docto));
      ModuloBD.qSS.Open;

      // IMPRESION DIRECTA O CON DRIVER
      if (NOT ModuloBD.qSS.Eof) then
      begin
         // LPT1 X='' o X=1
         if (ModuloBD.qSS.fieldbyname('y').asString <> '') then
            h := ModuloBD.qSS.fieldbyname('y').AsInteger
         else
            h := 10;
         // VIA DRIVER CONSTRUYENDO STRINGS
         if (ModuloBD.qSS.fieldbyname('x').asString = '2') then
         begin
            ModuloBD.qSS3.sql.Clear;
            ModuloBD.qSS3.sql.Add
             ('select y from campo_documento where (tipo=''1'') and id_documento='
             + IntToStr(id_docto));
            ModuloBD.qSS3.Open;
            h := 10;
            if (not ModuloBD.qSS3.Eof) then
               if (ModuloBD.qSS3.fieldbyname('y').asString <> '') then
                  h := ModuloBD.qSS3.fieldbyname('y').AsInteger;
            // RECUPERO DATOS X,Y DE DOCUMENTO
            sql.Clear;
            sql.Add('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='
             + IntToStr(id_docto) + ' order by y,x,tipo');
            Open;
            ModuloBD.qSS2.close;
            Printer.BeginDoc;
            Printer.canvas.font.Size := 10;
            Printer.canvas.font.name := Printer.fonts[0];
            Pidx := 0;
            while not Eof do
            begin
               T := fieldbyname('tipo').asString;
               desc := fieldbyname('Descripcion').asString;
               dx := fieldbyname('x').AsInteger;
               dy := fieldbyname('y').AsInteger;
               w := fieldbyname('w').AsInteger;
               if T = '0' then
               begin
                  Printer.canvas.TextOut(0, Pidx, vStr);
                  Pidx := Pidx + h;
                  vStr := '';
                  for i := 1 to w do
                  begin
                     Printer.canvas.TextOut(0, Pidx, vStr);
                     Pidx := Pidx + h;
                  end;
               end;
               if T = '3' then
                  vStr := vStr + LBrush(TimeToStr(Time), w);
               if T = '4' then
                  vStr := vStr + LBrush(noperador, w);
               if T = '5' then
                  vStr := vStr + LBrush(nlocal, w);
               if T = '6' then
               begin // tipo de pago
                  squery := 'select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
                   + ' and t.factor<>6 and t.factor<>5 and ' + ' f.id_mesa=' +
                   IntToStr(id_mesa);
                  PQueryADO(ModuloBD.qSS3, squery, 'o',
                   'ImprimeDocto:seleccionando Neto parcial');
                  while not ModuloBD.qSS3.Eof do
                  begin
                     tp := ModuloBD.qSS3.fieldbyname('tipo_pago').asString;
                     smonto := ModuloBD.qSS3.fieldbyname('Monto').AsFloat;
                     vStr := vStr + tp;
                     ModuloBD.qSS3.Next;
                  end;
               end;
               if T = '7' then
                  vStr := vStr + RBrush(Format('%15m', [impuesto2]), w);
               // IMPUESTO2
               if T = 'b' then
                  vStr := vStr + LBrush(Nombre, w);
               if T = 'c' then
                  vStr := vStr + LBrush(comuna, w);
               if T = 'd' then
                  vStr := vStr + LBrush(direccion, w);
               if T = 'e' then
                  vStr := vStr + LBrush(telefono, w);
               if T = 'f' then
                  vStr := vStr + LBrush(DiaFiscalR, w);
               if T = 'g' then
                  vStr := vStr + LBrush(giro, w);
               if T = 'h' then
                  vStr := vStr + LBrush(IntToStr(Nmesa), w);
               if T = 'j' then
                  vStr := vStr + LBrush(ciudad, w);
               if T = 'k' then
                  vStr := vStr + LBrush(IntToStr(nrodocto), w);
               if T = 'o' then
                  vStr := vStr + RBrush(Format('%15m', [Consumo]), w);
               if T = 'q' then
                  vStr := vStr + LBrush(IntToStr(id_mesa), w);
               if T = 'r' then
                  vStr := vStr + LBrush(RutMask.text, w);
               if T = 'v' then
                  vStr := vStr + Fill(' ', w);
               if T = 'w' then
                  vStr := vStr + RBrush(Format('%15m', [iva]), w);
               if T = 'n' then
                  vStr := vStr + RBrush(Format('%15m', [Neto]), w);
               if T = 'x' then
                  vStr := vStr + LBrush(desc, w);
               if T = 'z' then
                  vStr := vStr + LBrush(MontoPalabras(Consumo), w);
               if T = 'l' then
               begin // GLOSA
                  lines := 0;
                  // X de Precio Unit
                  xpu := -1;
                  xtot := -1;
                  xcant := -1;
                  ModuloBD.qSS2.sql.Clear;
                  ModuloBD.qSS2.sql.Add
                   ('select x,y from campo_documento where id_documento=' +
                   IntToStr(id_docto) + ' and tipo=''p''');
                  ModuloBD.qSS2.Open;
                  if not ModuloBD.qSS2.Eof then
                  begin
                     xpu := ModuloBD.qSS2.fieldbyname('x').AsInteger * xx;
                     Pneto := ModuloBD.qSS2.fieldbyname('x').AsInteger;
                  end;
                  ModuloBD.qSS2.close;

                  // X de Total
                  ModuloBD.qSS2.sql.Clear;
                  ModuloBD.qSS2.sql.Add
                   ('select x from campo_documento where id_documento=' +
                   IntToStr(id_docto) + ' and tipo=''t''');
                  ModuloBD.qSS2.Open;
                  if not ModuloBD.qSS2.Eof then
                  begin
                     xtot := ModuloBD.qSS2.fieldbyname('x').AsInteger * xx;
                  end;
                  ModuloBD.qSS2.close;

                  // X CANTIDAD
                  ModuloBD.qSS2.sql.Clear;
                  ModuloBD.qSS2.sql.Add
                   ('select x,w from campo_documento where id_documento=' +
                   IntToStr(id_docto) + ' and tipo=''a''');
                  ModuloBD.qSS2.Open;
                  if not ModuloBD.qSS2.Eof then
                  begin
                     xcant := ModuloBD.qSS2.fieldbyname('x').AsInteger * xx;
                     wcant := ModuloBD.qSS2.fieldbyname('w').AsInteger;
                  end;
                  ModuloBD.qSS2.close;
                  squery := 'select * from detalle_docto_cliente where id_mesa='
                   + IntToStr(id_mesa) + ' and id_tipoDocto=' +
                   IntToStr(id_docto) + ' and Ndoc=' + IntToStr(Ndoc);
                  PQueryADO(ModuloBD.qSS2, squery, 'o',
                   'ImprimeDocto:seleccionando items de docto');
                  if (Nitems <= 1) then
                  begin // DOCUMENTOS SIN DETALLE
                     case dx of
                        1:
                           begin // ORDENAMIENTO CANT DESCP PRECIO TOTAL
                              if (xcant <> -1) then
                                 vStr := LBrush(Format('%d', [invitados]), w);
                              if (Comentario = '') then
                                 Comentario := 'CONSUMO ';
                              vStr := vStr + LBrush(Comentario, w);
                              if (xpu <> -1) then
                                 vStr := vStr +
                                  RBrush(Format('%15m',
                                  [Consumo / invitados]), w);
                              if (xtot <> -1) then
                                 vStr := vStr +
                                  RBrush(Format('%15m', [Consumo]), w);
                              Printer.canvas.TextOut(0, Pidx, vStr);
                              Printer.canvas.TextOut(0, Pidx,
                               chr($96) + chr($97));
                              vStr := '';
                              Pidx := Pidx + h;
                           end
                     end;
                  end
                  else
                  begin
                     while ((Not ModuloBD.qSS2.Eof) and (Nitems <> 1)) do
                     begin
                        lines := lines + 1;
                        // imprimir consumo detallado en guia nro y precio unit y precio total
                        cantidad := ModuloBD.qSS2.fieldbyname
                         ('cantidad').AsFloat;
                        dd_prod := '(COD: ' +
                         Trim(ModuloBD.qSS2.fieldbyname('id_articulo').asString)
                         + ') ' + Trim(ModuloBD.qSS2.fieldbyname('desc_prod')
                         .asString);
                        desc_prod := copy(dd_prod, 0, ancho);
                        if (Pneto >= 1) then
                           punit := ModuloBD.qSS2.fieldbyname
                            ('PrecioUnit').AsFloat
                        else
                           punit := ModuloBD.qSS2.fieldbyname('PrecioUnit')
                            .AsFloat * ((100 + gIVA) / 100);
                        Case dx of
                           1:
                              begin // ORDENAMIENTO CANT DESCP PRECIO TOTAL
                                 If (Frac(cantidad) <> 0) then
                                    vStr := vStr +
                                     RBrush(Format('%6.2f ', [cantidad]), wcant)
                                 else
                                    vStr := vStr +
                                     RBrush(Format('%6.0f ', [cantidad]
                                     ), wcant);
                                 vStr := vStr + '  ';
                                 vStr := vStr +
                                  LBrush(Format('%-s', [desc_prod]), w);
                                 if (xpu <> -1) then
                                 begin
                                    vStr := vStr +
                                     RBrush(Format('%15m', [punit]), 9);
                                    vStr := vStr + '  ';
                                 end;
                                 if (xtot <> -1) then
                                    vStr := vStr +
                                     RBrush(Format('%15m',
                                     [punit * cantidad]), 9);
                                 vStr := vStr + '  ';
                                 Printer.canvas.TextOut(0, Pidx, vStr);
                                 vStr := '';
                                 Pidx := Pidx + h;
                              end;
                           2:
                              begin // ORDENAMIENTO DESCP CANT PRECIO TOTAL
                                 vStr := vStr +
                                  LBrush(Format('%-s', [desc_prod]), w);
                                 vStr := vStr + '  ';
                                 If (Frac(cantidad) <> 0) then
                                    vStr := vStr +
                                     RBrush(Format('%6.2f ', [cantidad]), wcant)
                                 else
                                    vStr := vStr +
                                     RBrush(Format('%6.0f ', [cantidad]
                                     ), wcant);
                                 if (xpu <> -1) then
                                 begin
                                    vStr := vStr +
                                     RBrush(Format('%15m', [punit]), 9);
                                    vStr := vStr + '  ';
                                 end;
                                 if (xtot <> -1) then
                                    vStr := vStr +
                                     RBrush(Format('%15m',
                                     [punit * cantidad]), 9);
                                 vStr := vStr + ' ';
                                 Printer.canvas.TextOut(0, Pidx, vStr);
                                 Pidx := Pidx + h;
                                 vStr := '';
                              end;
                        end;
                        ModuloBD.qSS2.Next;
                     end;
                     for i := 1 to Nitems - lines do
                        Printer.canvas.TextOut(0, Pidx, vStr);
                     Pidx := Pidx + h;
                  end // else
               end; // GLOSA
               Next;
            end; // fin while encabezado
            Printer.enddoc;
         end; // Fin VIA DRIVERS
      end;
   end;
end; // fin procedure

function DiaFiscalBD: string;
begin
   with ModuloBD.qSS_DiaFiscal do
   begin
      sql.Clear;
      FormatSettings.ShortDateFormat := VSDFBD;
      sql.Add('select DiaFiscal from Conf_sistema');
      Open;
      DiaFiscalBD := fieldbyname('diafiscal').asString;
      close;
   end;
end;

function DiaFiscalCory: string;
begin
   with ModuloBD.qSS_DiaFiscal do
   begin
      sql.Clear;
      FormatSettings.ShortDateFormat := 'YYYYMMDD';
      sql.Add('select DiaFiscal  from Conf_sistema');
      Open;
      DiaFiscalCory := fieldbyname('diafiscal').asString;
      close;
      FormatSettings.ShortDateFormat := VSDFBD;
   end;
end;

function DiaFiscalR: string;

begin
   with ModuloBD.qSS_DiaFiscal do
   begin
      sql.Clear;
      FormatSettings.ShortDateFormat := VSDFRPT;
      sql.Add('select DiaFiscal  from Conf_sistema');
      Open;
      DiaFiscalR := fieldbyname('diafiscal').asString;
      close;
   end;
end;

function CheckRut(rut: string): boolean;
Var
   coma: string;
   Dest, Rutsdv: array [0 .. 11] of char;
   i, code, j, r: integer;
   dv: char;
   mascara: TMaskEdit;
begin
   mascara := TMaskEdit.Create(application);
   mascara.text := rut;
   mascara.editMask := '99.999.999-c';
   mascara.editMask := '';
   CheckRut := true;
   StrLCopy(Rutsdv, Pchar(rut), Length(rut) - 1);
   dv := rut[Length(rut)];
   Val(Rutsdv, i, code);
   if code <> 0 then
   begin
      ShowMessage('Debe escribir el Rut sin ''.'' ni ''-''');
      CheckRut := false;
      Exit;
   end;
   Dest[1] := '1';
   Dest[2] := '2';
   Dest[3] := '3';
   Dest[4] := '4';
   Dest[5] := '5';
   Dest[6] := '6';
   Dest[7] := '7';
   Dest[8] := '8';
   Dest[9] := '9';
   Dest[10] := 'k';
   Dest[11] := '0';
   j := (i div 1) mod 10 * 2;
   j := j + (i div 10) mod 10 * 3;
   j := j + (i div 100) mod 10 * 4;
   j := j + (i div 1000) mod 10 * 5;
   j := j + (i div 10000) mod 10 * 6;
   j := j + (i div 100000) mod 10 * 7;
   j := j + (i div 1000000) mod 10 * 2;
   j := j + (i div 10000000) mod 10 * 3;
   r := 11 - (j mod 11);
   if UpperCase(Dest[r]) <> UpperCase(dv) then
   begin
      ShowMessage('Digito verificador inválido');
      CheckRut := false;
   end;
end;

function LocalPrintIdx(vPrinter: string): integer;
var
   vPName, lPrinter: string;
   i: integer;
   // dPName:array[0..100] of char;
   dPName: Pchar;

begin
   LocalPrintIdx := -100;
   dPName := '0';
   with Printer do
   begin
      for i := 0 to Printers.count - 1 do
      begin
         vPName := StrScan(Pchar(Printers[i]), ' ');
         GetMem(dPName, 100 * SizeOf(char));
         StrPLCopy(dPName, Printers[i], StrLen(Pchar(Printers[i])) -
          StrLen(Pchar(vPName)));
         vPrinter := UpperCase(vPrinter);
         lPrinter := dPName;
         lPrinter := UpperCase(lPrinter);
         if (StrComp(Pchar(lPrinter), Pchar(vPrinter)) = 0) then
         begin
            LocalPrintIdx := i;
            Exit;
         end;
      end;

   end;

end;

function cod_ChRest(codigo: string): ChRest;
var
   Resultado: ChRest;
   aux: string;
begin
   try
      { resultado.codigo:=strtoint(copy(codigo,1,7));
        resultado.ano:=strtoint(copy(codigo,8,1));
        resultado.vigenciaini:=strtoint(copy(codigo,9,1));
        resultado.vigenciafin:=strtoint(copy(codigo,10,1));
        resultado.nroticket:=strtoint(copy(codigo,11,9));
        resultado.valorticket:=strtoint(copy(codigo,20,7));
        resultado.reservado:=strtoint(copy(codigo,27,1));
        resultado.dv:=strtoint(copy(codigo,28,1));
        cod_ChRest:=resultado; }
      Resultado.codigo := (copy(codigo, 1, 7));
      Resultado.ano := (copy(codigo, 8, 1));
      Resultado.vigenciaini := (copy(codigo, 9, 1));
      Resultado.vigenciafin := (copy(codigo, 10, 1));
      Resultado.nroticket := (copy(codigo, 11, 9));
      Resultado.valorticket := StrToInt(copy(codigo, 20, 7));
      Resultado.reservado := StrToInt(copy(codigo, 27, 1));
      Resultado.dv := StrToInt(copy(codigo, 28, 1));
      cod_ChRest := Resultado;
   except
      Resultado.valorticket := 99999;
      cod_ChRest := Resultado;
   end;
end;

function cod_sodexho(codigo: string): ChRest;
var
   Resultado: ChRest;
   aux: string;
begin
   try
      { resultado.codigo:=strtoint(copy(codigo,1,7));
        resultado.ano:=strtoint(copy(codigo,8,1));
        resultado.vigenciaini:=strtoint(copy(codigo,9,1));
        resultado.vigenciafin:=strtoint(copy(codigo,10,1));
        resultado.nroticket:=strtoint(copy(codigo,3,7));
        resultado.valorticket:=strtoint(copy(codigo,17,7));
        //resultado.reservado:=strtoint(copy(codigo,27,1));
        //resultado.dv:=strtoint(copy(codigo,28,1));
        cod_sodexho:=resultado; }
      Resultado.codigo := (copy(codigo, 1, 7));
      Resultado.ano := (copy(codigo, 8, 1));
      Resultado.vigenciaini := (copy(codigo, 9, 1));
      Resultado.vigenciafin := (copy(codigo, 10, 1));
      Resultado.nroticket := (copy(codigo, 3, 7));
      if (Length(codigo) = 22) then
      begin
         Resultado.nroticket := (copy(codigo, 1, 16));
         Resultado.codigo := (copy(codigo, 1, 16));
         Resultado.valorticket := StrToInt(copy(codigo, 17, 7))
      end
      else if (Length(codigo) = 24) then
      begin
         Resultado.nroticket := (copy(codigo, 1, 18));
         Resultado.codigo := (copy(codigo, 1, 18));
         Resultado.valorticket := StrToInt(copy(codigo, 19, 7));
      end;
      // resultado.reservado:=strtoint(copy(codigo,27,1));
      // resultado.dv:=strtoint(copy(codigo,28,1));
      cod_sodexho := Resultado;

   except
      Resultado.valorticket := 99999;
      cod_sodexho := Resultado;
   end;

end;

function GetCorrelativoDocto(id_docto: integer): integer;
begin
   with ModuloBD.qSS2 do
   begin
      sql.Clear;
      sql.Add('select Documento,correlativo from Tipo_docto where id_tipoDocto='
       + IntToStr(id_docto));
      Open;
      if (fieldbyname('correlativo').asString <> '') then
         GetCorrelativoDocto := fieldbyname('correlativo').AsInteger
      else
         GetCorrelativoDocto := -1;
   end;
end;

function PreparaImpDocto(id_mesa, id_tipoDocto: integer): integer;
var
   squery: string;
   Nitems, Ndocto, i, pie, count: integer;
   PUnitNeto, Descuento, Ticket: real;
   PrintDescto: boolean;
begin
   count := 1;
   Descuento := 0;
   Ticket := 0;
   PrintDescto := false;
   PreparaImpDocto := 1;
   Ndocto := GetCorrelativoDocto(id_tipoDocto) - 1;
   // Ya incremente el correlativo en PagarMesaBTn

   with ModuloBD.qSS do
   begin
      squery := 'select * from Campo_Documento where id_documento=' +
       IntToStr(id_tipoDocto) + ' and Tipo=''m''';
      PQueryADO(ModuloBD.qSS, squery, 'o',
       'PreparaImpDocto:Buscando número máximo items factura');
      if (not Eof) then
         Nitems := fieldbyname('x').AsInteger
      else
      begin
         Nitems := 1;
      end;
      if (Nitems > 1) then
      begin
         i := 0;
         pie := 0;

         // ACUMULO DESCUENTOS
         squery := 'select sum(Monto) as monto from FPago_mesa fp, Tipo_Pago tp '
          + 'where fp.id_tipoPago=tp.id_tipoPago and (Factor=5) and id_mesa=' +
          IntToStr(id_mesa);
         PQueryADO(ModuloBD.SS_Query3, squery, 'o',
          'PreparaImpDocto:Insertando descuentos');
         IF ModuloBD.SS_Query3.fieldbyname('monto').AsFloat <> 0 then
         begin
            Descuento := ModuloBD.SS_Query3.fieldbyname('monto').AsFloat /
             ((100 + gIVA) / 100);
            pie := pie + 1;
         End;
         // ACUMULO TICKET RESTAURANTES y convenios
         squery := 'select sum(Monto) as monto from FPago_mesa fp, Tipo_Pago tp '
          + 'where fp.id_tipoPago=tp.id_tipoPago and (Factor=3 or Factor=7 or Factor=9) and id_mesa='
          + IntToStr(id_mesa);
         PQueryADO(ModuloBD.SS_Query3, squery, 'o',
          'PreparaImpDocto:Insertando descuentos');
         IF ModuloBD.SS_Query3.fieldbyname('monto').AsFloat <> 0 then
         begin
            Ticket := ModuloBD.SS_Query3.fieldbyname('monto').AsFloat /
             ((100 + gIVA) / 100);
            Ticket := Ticket * -1;
            // cambio signo para que el total del documento sume hacia abajo
            pie := pie + 1;
         End;

         squery := 'select sum(cantidad) as Cantidad, descripcion, PrecioUnit from Pedido P, Producto S where s.id_producto=p.id_producto and id_mesa='
          + IntToStr(id_mesa) +
          ' group by descripcion,preciounit order by PrecioUnit desc';
         PQueryADO(ModuloBD.qSS, lowercase(squery), 'o',
          'PreparaImpDocto:Recuperando pedido de mesa');
         while not Eof do
         begin

            PUnitNeto := fieldbyname('PrecioUnit').AsFloat /
             ((100 + gIVA) / 100);
            squery := 'insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit)'
             + ' values (' + IntToStr(id_mesa) + ',' + IntToStr(id_tipoDocto) +
             ',' + IntToStr(Ndocto) + ',''' + fieldbyname('descripcion')
             .asString + ''',' + fieldbyname('cantidad').asString + ',' +
             FloatToStr(PUnitNeto) + ')';
            if PUnitNeto > 0 then
            // no es necesario poner el detalle de los productos en cero
               PQueryADO(ModuloBD.qSS2, squery, 'e',
                'PreparaImpDocto:Insertando detalle documento');
            inc(i);
            PreparaImpDocto := Ceil((i + pie) / Nitems);
            // Imp dectos para documentos de pocos items
            // tope nitems y estoy en 1a pag Ó   se me acabaron lo productos y estoy en la 1a pag
            if ((((i + pie) mod Nitems) = 0) or
             ((i = Recordcount) and ((i + pie) < Nitems))) then
            begin
               if (Ceil(i / Nitems) <= 1) then
               begin
                  if (Descuento <> 0) then
                  begin
                     squery := 'insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit)'
                      + ' values (' + IntToStr(id_mesa) + ',' +
                      IntToStr(id_tipoDocto) + ',' + IntToStr(Ndocto) +
                      ',''DESCUENTO '',' + '1,' + FloatToStr(Descuento) + ')';
                     PQueryADO(ModuloBD.qSS3, squery, 'e',
                      'PreparaImpDocto:Insertando detalle documento');
                  end;
                  if (Ticket <> 0) then
                  begin
                     squery := 'insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit)'
                      + ' values (' + IntToStr(id_mesa) + ',' +
                      IntToStr(id_tipoDocto) + ',' + IntToStr(Ndocto) +
                      ',''PAGO TICKET '',' + '1,' + FloatToStr(Ticket) + ')';
                     PQueryADO(ModuloBD.qSS3, squery, 'e',
                      'PreparaImpDocto:Insertando detalle documento');
                  end;

               end;
               if (((i + pie) mod Nitems) = 0) then
               begin
                  inc(Ndocto);
                  SetCorrelativo(id_tipoDocto, Ndocto);
               end;

            end;
            Next;
         end;
         if (((i + pie) mod Nitems) <> 0) then
         begin
            inc(Ndocto);
            SetCorrelativo(id_tipoDocto, Ndocto);
         end;
      end;

   end;
end;

Procedure SetCorrelativo(var id_tipoDocto, Ndoc: integer);
begin
   with ModuloBD.qSS3 do
   begin
      sql.Clear;
      sql.Add('update Tipo_Docto set correlativo=''' + IntToStr(Ndoc) + '''' +
       ' where id_tipodocto =' + IntToStr(id_tipoDocto));
      ExecSQL;
   end;
end;

Procedure SetDocto_cliente(id_cliente, id_mesa, id_tipoDocto, Ndocto: integer;
 Monto: real);
var
   s: string;
   id_turno: integer;
begin
   id_turno := FnSelectTurno;
   s := 'insert into docto_cliente (id_cliente,id_mesa,id_tipodocto,ndocto,fecha,monto,id_turno) values ('
    + IntToStr(id_cliente) + ',' + IntToStr(id_mesa) + ',' +
    IntToStr(id_tipoDocto) + ',''' + IntToStr(Ndocto) + ''',''' + DiaFiscalBD +
    ''',' + FloatToStr(Monto) + ',' + IntToStr(id_turno) + ')';
   PQueryADO(ModuloBD.qSS3, s, 'e', 'SetDocto_cliente:');

end;

function Text2BD(s, Dato: String): String;
var
   i, largo: integer;
   M: char;
   Palabra: String;
begin
   Palabra := '';
   i := 1;
   largo := Length(s);
   while (i <= largo) do
   begin
      M := s[i];
      if ((((Ord(M) >= 33) and (Ord(M) <= 45)) or ((Ord(M) >= 58) and
       (Ord(M) <= 64))) or (((Ord(M) >= 91) and (Ord(M) <= 96)) or
       ((M = '¿') or (M = '¡') or (Ord(M) = 39))) or
       (((Ord(M) >= 123) and (Ord(M) <= 163)) or ((Ord(M) >= 166) and
       (Ord(M) <= 208)))) or
       ((((Ord(M) >= 210) and (Ord(M) <= 240)) or ((Ord(M) >= 242) and
       (Ord(M) <= 254)))) then
      begin
         Palabra := M + Palabra;
         Delete(s, i, 1); // Borra del String S, la Posicion I un caracter
         Dec(largo); // Disminuye el Tamaño(Cifra) del String S
      end
      else
         inc(i);
   end;
   if Length(Palabra) > 1 then;
   // ShowMessage('Los Caracteres '+Palabra+' serán borrados de '+Dato);
   Text2BD := s;
end;

// Error to BD
function e2bd(s: String): String;
var
   i, largo: integer;
   M: char;
   Palabra: String;
begin
   Palabra := '';
   i := 1;
   largo := Length(s);
   while (i <= largo) do
   begin
      M := s[i];
      if M = ',' then
         s[i] := ';';
      if M = '''' then
         s[i] := '#';
      inc(i);
   end;
   e2bd := s;
end;

// STRING TO STRING NUMBER
function s2sn(s: String): String;
var
   i, largo: integer;
   M: char;
   Palabra: String;
begin
   Palabra := '';
   i := 1;
   largo := Length(s);
   while (i <= largo) do
   begin
      M := s[i];
      if M = ',' then
         s[i] := '.';
      inc(i);
   end;
   s2sn := s;
end;

procedure LlenarCombo(Combo: TComboBox; table, campo: string);
begin
   with ModuloBD.qSS do
   begin
      sql.Clear;
      sql.Add('select * from ' + table);
      Open;
      while not Eof do
      begin
         Combo.items.Add(fieldbyname(campo).asString);
         Next;
      end;
      close
   end;
end;

function FnCostoPromArtInv(id_articulo: integer): real;
var
   Precio, Costo, InvxCompra, scant, spq, recetaxinv, imp1, Imp2: real;
   squery: string;
begin
   with ModuloBD.qSS do
   begin
      sql.Clear;
      sql.Add('select * from Articulo A,Conversion_unid C where ' +
       'A.Id_articulo=C.id_articulo and A.id_articulo=' +
       IntToStr(id_articulo));
      Open;
      imp1 := fieldbyname('impuesto1').AsFloat / 100;
      Imp2 := fieldbyname('impuesto2').AsFloat / 100;
      Precio := fieldbyname('Precio').AsFloat;
      InvxCompra := fieldbyname('InvXcompra').AsFloat;
      recetaxinv := fieldbyname('RecetaxInv').AsFloat;
      close;
   end;

   case TIPOCOSTEO OF
      CLIFO:
         Begin
            If InvxCompra <> 0 then
               FnCostoPromArtInv := (1 + Imp2) * (Precio / (InvxCompra))
            else
               FnCostoPromArtInv := 0;
         end;
      cpp:
         Begin
            { squery:='select cant,CostoUnit,mov,d.id_articulo from  detmovart d, articulo a, conversion_unid c where enstock>0'
              +' and d.id_articulo=a.id_articulo and a.id_articulo=c.id_articulo '
              +' and a.id_articulo='+IntToStr(id_Articulo) +' and d.id_boddestino<>0 order by id_articulo';
              PQueryADO(ModuloBD.qSS3,squery,'o','Edición Artículo:seleccionando max secuencia');
              scant:=0;
              spq:=0;
              while not ModuloBD.qSS3.eof do begin
              scant:=scant+ModuloBD.qSS3.fieldbyname('cant').asFloat;
              spq:=spq+ModuloBD.qSS3.fieldbyname('mov').asFloat*ModuloBD.qSS3.fieldbyname('cant').asFloat*ModuloBD.qSS3.fieldbyname('CostoUnit').asFloat;
              ModuloBD.qSS3.next;
              end;
              if (scant>0) then
              FnCostoPromArtInv:=spq/scant
              else
              //             fnCostoPromArtInv:=(1+imp1+imp2)*(Precio/(InvXCompra));
              fnCostoPromArtInv:=0; }

            squery := 'select precio from articulo where id_articulo=' +
             IntToStr(id_articulo);
            PQueryADO(ModuloBD.qSS3, squery, 'o',
             'Edición Artículo:seleccionando max secuencia');
            If not ModuloBD.qSS3.Eof then
               FnCostoPromArtInv := ModuloBD.qSS3.fieldbyname('precio').AsFloat
            else
               FnCostoPromArtInv := 0;

         end;
      CPM:
         Begin
            Costo := 0;
            Costo := FnCostoActualArt(id_articulo);
            { if InvXCompra = 0 then //linea sólo para comprobar error.
              showmessage('InvXCompra es 0 y el id_articulo es '+IntToStr(id_articulo)); }

            if (Costo = 0) then
               FnCostoPromArtInv := (1 + Imp2) * (Precio / (InvxCompra))
            else
               FnCostoPromArtInv := Costo;

         end

   end;

end;

function FnBuscaUnidad(id_articulo: integer): string;
var
   s: string;
begin
   s := 'select u.abrev from conversion_unid cu, unidad u ' +
    ' where cu.id_articulo=' + IntToStr(id_articulo) +
    ' and cu.id_unid_inventario=u.id_unidad';
   PQueryADO(ModuloBD.SS_Query2, s, 'o', 'Buscando Abrev de articulo');
   if not(ModuloBD.SS_Query2.Eof) then
      FnBuscaUnidad := ModuloBD.SS_Query2.fieldbyname('abrev').asString
   else
      FnBuscaUnidad := 'ND';
end;

function FnBuscaNombre(id_articulo: integer): string;
var
   s: string;
begin
   s := 'select nombre from articulo ' + ' where id_articulo=' +
    IntToStr(id_articulo);
   PQueryADO(ModuloBD.SS_Query2, s, 'o', 'Buscando nombre de articulo');
   if not(ModuloBD.SS_Query2.Eof) then
      FnBuscaNombre := ModuloBD.SS_Query2.fieldbyname('nombre').asString
   else
      FnBuscaNombre := 'ND';
end;

function FnCostoActualArt(id_articulo: integer): real;
var

   squery, s: string;
   Ult_Precio, Imp2: real;

begin

   squery := 'select max(id_mov) as maximo from detmovart where id_articulo='+IntToStr(id_articulo);
   PQueryADO(ModuloBD.qSS3, squery, 'o', '');

   if Trim(ModuloBD.qSS3.fieldbyname('maximo').asString) <> '' then begin

      squery := 'select CostoUnit from detmovart where id_mov='+Trim(ModuloBD.qSS3.fieldbyname('maximo').asString)
               +' and id_articulo='+IntToStr(id_articulo);
      PQueryADO(ModuloBD.qSS3, squery, 'o', '');

      if   (ModuloBD.qSS3.fieldbyname('CostoUnit').AsFloat > 0)
      then FnCostoActualArt := ModuloBD.qSS3.fieldbyname('CostoUnit').AsFloat
      else begin

         s := 'select a.impuesto2, a.ultprecio, c.invxcompra from articulo a, conversion_unid c where a.id_articulo='+IntToStr(id_articulo)
            + ' and a.id_articulo = c.id_articulo';
         PQueryADO(ModuloBD.qSS3, s, 'o', 'buscando ultprecio');

         Ult_Precio := ModuloBD.qSS3.fieldbyname('ultprecio').AsFloat / ModuloBD.qSS3.fieldbyname('invxcompra').AsFloat;

         Imp2 := (ModuloBD.qSS3.fieldbyname('impuesto2').AsFloat / 100) + 1;

         FnCostoActualArt := Ult_Precio * Imp2;

      end;

   end
   else begin

      s := 'select precio from articulo where id_articulo='+IntToStr(id_articulo);
      PQueryADO(ModuloBD.qSS3, s, 'o', '');

      FnCostoActualArt := ModuloBD.qSS3.fieldbyname('precio').AsFloat;

   end;

end;

function FnNuevoIdCierre: longint;
Var
   s: string;
begin
   s := 'select max(id_cierre) as maximo from log_cierre';
   PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando Max IdLogCierre');
   If ModuloBD.qSS3.Eof then
      FnNuevoIdCierre := 1
   else
      FnNuevoIdCierre := ModuloBD.qSS3.fieldbyname('maximo').AsInteger + 1;

end;

function FnCostoActualArtid_mov(id_articulo, id_mov: integer): real;
var
   Precio, InvxCompra, scant, spq, recetaxinv, imp1, Imp2: real;
   squery: string;

begin
   squery := 'select id_mov,CostoUnit from detmovart ' + ' where id_articulo= '
    + IntToStr(id_articulo) + ' and id_mov<=' + IntToStr(id_mov) +
    ' order by id_mov  ';
   PQueryADO(ModuloBD.qSS3, squery, 'o',
    'Edición Artículo:seleccionando max secuencia');
   ModuloBD.qSS3.Last;
   FnCostoActualArtid_mov := ModuloBD.qSS3.fieldbyname('CostoUnit').AsFloat
end;

function FnId_movCP: integer;
var
   Precio, InvxCompra, scant, spq, recetaxinv, imp1, Imp2: real;
   squery: string;
   id_bodega: integer;

begin
   squery := 'select id_mov from movart where tipo=0';
   PQueryADO(ModuloBD.qSS3, squery, 'o',
    'Edición Artículo:seleccionando max secuencia');
   ModuloBD.qSS3.Last;

   FnId_movCP := ModuloBD.qSS3.fieldbyname('id_mov').AsInteger
end;

function FnSaldoArtBodId_mov(id_articulo, id_bodega, id_mov: integer): real;
var
   InvxCompra, scant, spq, recetaxinv, imp1, Imp2: real;
   squery: string;
begin
   FnSaldoArtBodId_mov := 0;
   squery := 'select id_mov,saldo from detmovart ' + ' where id_articulo= ' +
    IntToStr(id_articulo) + ' and id_Bodega=' + IntToStr(id_bodega) +
    ' and id_mov<=' + IntToStr(id_mov) + ' order by id_mov ';
   PQueryADO(ModuloBD.qSS3, squery, 'o',
    'Edición Artículo:seleccionando max secuencia');
   ModuloBD.qSS3.Last;
   FnSaldoArtBodId_mov := ModuloBD.qSS3.fieldbyname('saldo').AsFloat
end;

function FnSaldoArtBod(id_articulo, id_bodega: integer): real;
var
   InvxCompra, scant, spq, recetaxinv, imp1, Imp2: real;
   squery: string;
begin
   // FnSaldoArtbod:=0;
   squery := 'select cantidad as saldo from  Stock_bodega ' +
    ' where id_articulo= ' + IntToStr(id_articulo) + ' and id_bodega=' +
    IntToStr(id_bodega);
   PQueryADO(ModuloBD.qSS3, squery, 'o',
    'Edición Artículo:seleccionando max secuencia');
   if not(ModuloBD.qSS3.Eof) then
      FnSaldoArtBod := ModuloBD.qSS3.fieldbyname('saldo').AsFloat
   else
      FnSaldoArtBod := 0;
end;

function FnSaldoArt(id_articulo: integer): real;
var
   InvxCompra, scant, spq, recetaxinv, imp1, Imp2: real;
   squery: string;
begin
   FnSaldoArt := 0;
   { Query Antigua... hasta que se decidio cambiar a un movimiento de mermas
     squery:='select sum(cantidad) as saldo from  Stock_bodega '
     +' where id_articulo= '
     +intToStr(id_articulo);
   }
   squery := 'select sum(SB.cantidad) as saldo from ' +
    'stock_bodega SB, bodega B ' + 'where SB.id_articulo = ' +
    IntToStr(id_articulo) + ' and B.merma = 0 and SB.id_bodega = B.id_bodega';

   PQueryADO(ModuloBD.qSS3, squery, 'o',
    'Edición Artículo:seleccionando max secuencia');
   if not(ModuloBD.qSS3.Eof) then
      FnSaldoArt := ModuloBD.qSS3.fieldbyname('saldo').AsFloat
   else
      FnSaldoArt := 0;

end;

function FnSaldoArtid_mov(id_articulo, id_mov: integer): real;
var
   InvxCompra, scant, spq, recetaxinv, imp1, Imp2: real;
   squery: string;
begin
   squery := 'select id_mov,enstock from detmovart ' + ' where id_articulo= ' +
    IntToStr(id_articulo) + ' and id_mov<=' + IntToStr(id_mov) +
    ' order by id_mov';
   PQueryADO(ModuloBD.qSS3, squery, 'o',
    'Edición Artículo:seleccionando max secuencia');
   ModuloBD.qSS3.Last;
   FnSaldoArtid_mov := ModuloBD.qSS3.fieldbyname('enstock').AsFloat;

end;

function PreparaImpGuiaTR(id_tipopago, id_tipoDocto, id_mesa: integer): integer;
var
   squery: string;
   Nitems, Ndocto, i, count: integer;
   PUnitNeto: real;
   PrintDescto: boolean;
begin
   count := 1;
   PrintDescto := false;
   PreparaImpGuiaTR := 1;
   Ndocto := GetCorrelativoDocto(id_tipoDocto);
   with ModuloBD.qSS do
   begin
      squery := 'select * from Campo_Documento where id_documento=' +
       IntToStr(id_tipoDocto) + ' and Tipo=''m''';
      PQueryADO(ModuloBD.qSS, squery, 'o',
       'PreparaImpDocto:Buscando número máximo items factura');
      if (not Eof) then
         Nitems := fieldbyname('x').AsInteger
      else
      begin
         Nitems := 1;
      end;
      if (Nitems > 1) then
      begin
         Ndocto := GetCorrelativoDocto(id_tipoDocto);

         squery := 'select count(tipo_pago) as cant, tipo_pago, monto from fpago_mesa'
          + ' where id_tiPopago=' + IntToStr(id_tipopago) +
          ' group by tipo_pago,monto';
         PQueryADO(ModuloBD.qSS, squery, 'o',
          'PreparaImpGUIATR:Recuperando pedido de mesa');
         i := 0;
         while not Eof do
         begin
            PUnitNeto := fieldbyname('monto').AsFloat / ((100 + gIVA) / 100);
            squery := 'insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit)'
             + ' values (' + IntToStr(id_mesa) + ',' + IntToStr(id_tipoDocto) +
             ',' + IntToStr(Ndocto) + ',''' + fieldbyname('tipo_pago').asString
             + ''',' + fieldbyname('cant').asString + ',' +
             FloatToStr(PUnitNeto) + ')';
            PQueryADO(ModuloBD.qSS2, squery, 'e',
             'PreparaImpDocto:Insertando detalle documento');
            inc(i);
            PreparaImpGuiaTR := Ceil(i / Nitems);
            if (((i mod Nitems) = 0) or ((i = Recordcount) and (i < Nitems)))
            then
               if (Ceil(i / Nitems) <= 1) then
               begin
                  if (Recordcount > Nitems) then
                  begin
                     inc(Ndocto);
                     SetCorrelativo(id_tipoDocto, Ndocto);
                  end;
               end;
            Next;
         end;
         squery := 'update mesa set ndoc=''' + IntToStr(Ndocto) +
          ''' where id_mesa=' + IntToStr(id_mesa);
         PQueryADO(ModuloBD.qSS, squery, 'e',
          'PreparaImpGUIATR:seteando el ndoc de la mesa');

         inc(Ndocto);
         SetCorrelativo(id_tipoDocto, Ndocto);
      end;

   end;
end;

function PreparaGuiaDev(id_mesa, id_transferencia, id_tipoDocto
 : integer): integer;
var
   squery: string;
   Nitems, Ndocto, i, count: integer;
   PUnitNeto: real;
   PrintDescto: boolean;
begin
   count := 1;
   PrintDescto := false;
   PreparaGuiaDev := 1;
   with ModuloBD.qSS do
   begin
      squery := 'select * from Campo_Documento where id_documento=' +
       IntToStr(id_tipoDocto) + ' and Tipo=''m''';
      PQueryADO(ModuloBD.qSS, squery, 'o',
       'PreparaImpDocto:Buscando número máximo items factura');
      if (not Eof) then
         Nitems := fieldbyname('x').AsInteger
      else
      begin
         Nitems := 1;
      end;
      if (Nitems > 1) then
      begin
         Ndocto := GetCorrelativoDocto(id_tipoDocto);
         squery := 'select d.id_articulo,a.nombre, sum(d.cantidad) as cant,a.precio, a.ultprecio, c.invxcompra '
          + ' from Detalle_transferencia d, articulo a , conversion_unid c ' +
          ' where d.id_articulo=a.id_articulo and d.id_transferencia=' +
          IntToStr(id_transferencia) + ' and d.id_articulo=c.id_articulo ' +
          ' group by d.id_articulo,a.nombre,a.ultprecio, a.precio, c.invxcompra';
         PQueryADO(ModuloBD.qSS, squery, 'o',
          'PreparaGuiaDev:Recuperando pedido de mesa');
         i := 0;
         while not Eof do
         begin
            if ULTPRECIOGUIATRANSFERENCIA then
               PUnitNeto := fieldbyname('ultprecio').AsFloat /
                fieldbyname('invxcompra').AsFloat
            else
               PUnitNeto := fieldbyname('precio').AsFloat;

            squery := 'insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit,id_articulo)'
             + ' values (' + IntToStr(id_mesa) + ',' + IntToStr(id_tipoDocto) +
             ',' + IntToStr(Ndocto) + ',''' + fieldbyname('nombre').asString +
             ''',' + fieldbyname('cant').asString + ',' + FloatToStr(PUnitNeto)
             + ',' + fieldbyname('id_articulo').asString + ')';
            PQueryADO(ModuloBD.qSS2, squery, 'e',
             'PreparaImpDocto:Insertando detalle documento');
            inc(i);
            PreparaGuiaDev := Ceil(i / Nitems);
            if (((i mod Nitems) = 0) or ((i = Recordcount) and (i < Nitems)))
            then
               if (Ceil(i / Nitems) <= 1) then
               begin
                  if (Recordcount > Nitems) then
                  begin
                     inc(Ndocto);
                     SetCorrelativo(id_tipoDocto, Ndocto);
                  end;
               end;
            Next;
         end;
         inc(Ndocto);
         SetCorrelativo(id_tipoDocto, Ndocto);
      end;

   end;
end;

function PreparaGuiaElectronica(id_mesa, id_transferencia,
 id_tipoDocto: integer; Folio: string): integer;
var
   s: string;
   Nitems, Ndocto, i, count: integer;
   PUnitNeto: real;
   PrintDescto: boolean;
begin
   s := 'select d.id_articulo,a.nombre, sum(d.cantidad) as cant,a.precio, a.ultprecio, c.invxcompra '
    + ' from Detalle_transferencia d, articulo a , conversion_unid c ' +
    ' where d.id_articulo=a.id_articulo and d.id_transferencia=' +
    IntToStr(id_transferencia) + ' and d.id_articulo=c.id_articulo ' +
    ' group by d.id_articulo,a.nombre,a.ultprecio, a.precio, c.invxcompra ';
   PQueryADO(ModuloBD.qSS, s, 'o', '');
   while not ModuloBD.qSS.Eof do
   begin
      if ULTPRECIOGUIATRANSFERENCIA then
         PUnitNeto := ModuloBD.qSS.fieldbyname('ultprecio').AsFloat /
          ModuloBD.qSS.fieldbyname('invxcompra').AsFloat
      else
         PUnitNeto := ModuloBD.qSS.fieldbyname('precio').AsFloat;

      s := 'insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit,id_articulo)'
       + ' values (' + IntToStr(id_mesa) + ',' + IntToStr(id_tipoDocto) + ',' +
       Folio + ',''' + ModuloBD.qSS.fieldbyname('nombre').asString + ''',' +
       ModuloBD.qSS.fieldbyname('cant').asString + ',' + FloatToStr(PUnitNeto) +
       ',' + ModuloBD.qSS.fieldbyname('id_articulo').asString + ')';
      PQueryADO(ModuloBD.qSS2, s, 'e', '');

      ModuloBD.qSS.Next;
   end;
   PreparaGuiaElectronica := 1;
end;

Procedure FileCopy(Const sourcefilename, targetfilename: String);
Var
   s, T: TFileStream;
Begin
   s := TFileStream.Create(sourcefilename, fmOpenRead);
   try
      T := TFileStream.Create(targetfilename, fmOpenWrite or fmCreate);
      try
         T.CopyFrom(s, s.Size);
      finally
         T.Free;
      end;
   finally
      s.Free;
   end;
End;

Procedure LogTransaccion(id_operador, id_tipoRegistro: integer; glosa: string;
 id_mesa, id_producto, id_turno: integer);
var
   DiaFiscal: string;
begin

   with ModuloBD.SS_Query3 do
   begin
      FormatSettings.ShortDateFormat := VSDFBD;
      sql.Clear;
      sql.Add('select DiaFiscal  from Conf_sistema');
      Open;
      DiaFiscal := fieldbyname('diafiscal').asString;
      close;
      id_turno := FnSelectTurno;
      sql.Clear;
      sql.Add(Format('Insert into Operador_transaccion (id_operador,' +
       ' id_tipo_registro,Observacion,fecha,hora,id_mesa,id_producto,turno)' +
       ' values (%d,%d,''%s'',''%s'',''%s'',%d,%d,%d)',
       [id_operador, id_tipoRegistro, glosa, DiaFiscal, TimeToStr(Time),
       id_mesa, id_producto, id_turno]));
      ExecSQL;
      FormatSettings.ShortDateFormat := VSDFRPT;
   end;
end;

function DtoS(Date: TDate): string;
begin
   FormatSettings.ShortDateFormat := 'mm/dd/yyyy';
   DtoS := DateToStr(Date);
end;

Procedure PConsumoArt(borigen, id_centroIngreso, mov, id_mov,
 id_articulo: integer; cant: real; Tipo: String);
var
   enstock, pUnitcompra, CostoArt, saldoArt, StockARtAnt, CostoArtAnt: real;
   squery, vBOrigen, vBDestino, NombreBOrigen, NombreBDestino: string;
   Debe, Haber: String;
begin
   squery := 'select nombre from bodega where  id_bodega=' + IntToStr(borigen);
   PQueryADO(ModuloBD.qSS3, squery, 'o', 'Transferencia: bodega Origen');
   NombreBOrigen := ModuloBD.qSS3.fieldbyname('nombre').asString;
   if Tipo = '' then
      vBOrigen := NombreBOrigen
   else
      vBOrigen := Tipo;

   squery := 'select nombre from centro_ingreso where id_centroIngreso=' +
    IntToStr(id_centroIngreso);
   PQueryADO(ModuloBD.qSS3, squery, 'o', 'Transferencia: bodega Origen');
   NombreBDestino := ModuloBD.qSS3.fieldbyname('nombre').asString;
   if Tipo = '' then
      vBDestino := NombreBDestino
   else
      vBDestino := NombreBOrigen;

   // Costoart:=FnCostoActualArt(id_articulo);
   CostoArt := FnCostoPromArtInv(id_articulo);
   CostoArtAnt := CostoArt;
   saldoArt := FnSaldoArtBod(id_articulo, borigen) - cant;
   StockARtAnt := FnSaldoArtBod(id_articulo, borigen);
   squery := 'select preciounit, costounit from detmovart where id_articulo=' +
    IntToStr(id_articulo) + ' order by id_detmovart desc limit 1';
   PQueryADO(ModuloBD.qSS3, squery, 'o', 'Transferencia: bodega Origen');

   if not ModuloBD.qSS3.Eof then
   begin
      CostoArtAnt := ModuloBD.qSS3.fieldbyname('costounit').AsFloat;
      pUnitcompra := ModuloBD.qSS3.fieldbyname('preciounit').AsFloat;
   end
   else
   begin
      CostoArtAnt := CostoArt;
      pUnitcompra := CostoArt;
   end;

   if mov > 0 then
   begin
      cant := cant * -1;
      Debe := Format('%12.2f', [cant]);
      Haber := '0';
   end
   else
   begin
      Debe := '0';
      Haber := Format('%12.2f', [cant]);
   end;

   FormatSettings.DecimalSeparator := '.';

   enstock := FnSaldoArt(id_articulo) - cant;
   // bodega Origen
   squery := 'insert into detMovArt (id_mov, id_tipo,nmov,' +
    'id_articulo,PrecioUnit,cant,' + 'enstock,id_bodega,id_bodOrigen,' +
    ' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit,id_centroingreso,BOrigen,Bdestino)'
    + ' values (' + IntToStr(id_mov) + ',' + '42,' // Consumos Directos
    + IntToStr(id_mov) + ',' + IntToStr(id_articulo) + ',' + N2BD(pUnitcompra) +
    ',' + Format('%12.2f', [cant]) + ',' + N2BD(enstock) + ',' // enstock
    + IntToStr(borigen) + ',' + IntToStr(borigen) + ',' + IntToStr(0) + ',' +
    IntToStr(mov) + ',' + Format('%12.2f', [saldoArt]) + ',' + Debe + ','
   // DEBE
    + Haber + ',' // HABER
    + Format('%12.2f', [saldoArt * CostoArt]) + ',' +
    Format('%12.2f', [CostoArtAnt]) + ',' + Format('%12.2f', [StockARtAnt]) +
    ',' + Format('%12.2f', [CostoArt]) + ',' + IntToStr(id_centroIngreso) +
    ',''' + vBOrigen + ''',''' + vBDestino + '''' + ')';
   PQueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');
end;

Procedure NotaAjusteArt(vBOrigen, vBDestino: string;
 borigen, id_centroIngreso, mov, id_mov, id_articulo: integer;
 cant, pUnitcompra: real; nac: integer);
var
   enstock, CostoArt, saldoArt, Debe, Haber, StockARtAnt, CostoArtAnt,
    InvxCompra, Imp2: real;
   squery: string;
begin
   CostoArtAnt := FnCostoActualArt(id_articulo);
   StockARtAnt := FnSaldoArt(id_articulo);
   // FnSaldoArtBod(id_articulo,borigen);

   squery := 'select invxcompra,impuesto2 from articulo,conversion_unid where articulo.id_articulo='
    + IntToStr(id_articulo) +
    ' and articulo.id_articulo=conversion_unid.id_articulo';
   PQueryADO(ModuloBD.qSS3, squery, 'o', 'NotaAjuesteArt');
   If not ModuloBD.qSS3.Eof then
      InvxCompra := ModuloBD.qSS3.fieldbyname('invxcompra').AsFloat
   else
      InvxCompra := StrToFloat('1.0');
   Imp2 := ModuloBD.qSS3.fieldbyname('impuesto2').AsFloat / 100;

   case nac of
      NOTA_CREDITO_CANT:
         begin // NOTA DE CREDITO POR DIFERENCIA   (CONST 5)
            saldoArt := FnSaldoArtBod(id_articulo, borigen) -
             (cant * InvxCompra);
            enstock := FnSaldoArt(id_articulo) - (cant * InvxCompra);
            // Validacion x Edicion de NC by Alex. 23/07/2008
            if mov = 1 then
            begin
               Debe := cant * InvxCompra * -1;
               Haber := 0;
            end
            else
            begin
               Debe := 0;
               Haber := cant * InvxCompra;
            end;

            cant := cant * InvxCompra;

            if enstock <> 0 then
               CostoArt := (-1 * cant * (pUnitcompra * (1 + Imp2)) + StockARtAnt
                * CostoArtAnt) / enstock
            else
               CostoArt := pUnitcompra;
            // Costoart:=CostoArtAnt;

            squery := 'select * from stock_bodega where id_articulo=' +
             IntToStr(id_articulo) + ' and id_bodega=' + IntToStr(borigen);
            PQueryADO(ModuloBD.qSS3, squery, 'o', 'NotaAjuesteArt');
            If ModuloBD.qSS3.Eof then
               cant := ((cant * InvxCompra) * -1);

            PMovArtBodega(borigen, 1, id_articulo, (cant));
            cant := (cant) * -1;
            Costomedio2art(id_articulo, CostoArt);
            // es en unidades de inventario
         end;
      NOTA_DEBITO_CANT:
         begin // NOTA DE DEBITO POR CANT       (CONST 11)
            { //Se comenta las dos lineas siguientes, ya que se modifica el proceso de ND x CANTIDAD:
              Se concluye que las ND x CANTIDAD aumentaran los stock, pero mantendran los costos.- 22/07/2008 by Alex.
              SaldoArt:=FnSaldoArtBod(id_articulo,Borigen)-(Cant*invxcompra);
              enstock:=fnsaldoart(id_articulo)-(cant*invxcompra); }

            saldoArt := FnSaldoArtBod(id_articulo, borigen) +
             (cant * InvxCompra);
            enstock := FnSaldoArt(id_articulo) + (cant * InvxCompra);
            if mov = -1 then
            begin
               Debe := 0;
               Haber := cant * InvxCompra * -1;
            end
            else
            begin
               Debe := cant * InvxCompra;
               Haber := 0;
            end;
            cant := cant * InvxCompra;

            CostoArt := CostoArtAnt;

            squery := 'select * from stock_bodega where id_articulo=' +
             IntToStr(id_articulo) + ' and id_bodega=' + IntToStr(borigen);
            PQueryADO(ModuloBD.qSS3, squery, 'o', 'NotaAjuesteArt');
            If ModuloBD.qSS3.Eof then
               cant := cant * InvxCompra;

            PMovArtBodegaND(borigen, 1, id_articulo, (cant));
            // Funcion creada para establecer los Stock.
            // by Alex. 22/07/2008
            Costomedio2art(id_articulo, CostoArt);
            // es en unidades de inventario
            // actualiza en articulo el precio=cpp
            // Ahora multiplico la Cant * -1, si es (-)
            if mov = -1 then
               cant := cant * -1;

         end;

      NOTA_CREDITO_PREC:
         begin // NOTA DE CREDITO POR PRECIO   (CONST 6)
            saldoArt := FnSaldoArtBod(id_articulo, borigen);
            enstock := FnSaldoArt(id_articulo);
            Debe := 0; // cant*invxcompra;
            Haber := 0;
            pUnitcompra := pUnitcompra * -1;
            cant := cant * InvxCompra;
            If enstock <> 0 then
               CostoArt := (enstock * CostoArtAnt + cant * pUnitcompra *
                (1 + Imp2)) / enstock
            else
               CostoArt := pUnitcompra;

            Costomedio2art(id_articulo, CostoArt);
            // es en unidades de inventario

         end;
      NOTA_AJUSTE_PREC:
         begin // NOTA DE CREDITO POR PRECIO
            saldoArt := FnSaldoArtBod(id_articulo, borigen);
            enstock := FnSaldoArt(id_articulo);
            Debe := 0; // cant*invxcompra;
            Haber := 0;

            CostoArt := pUnitcompra;
            pUnitcompra := pUnitcompra / (1 + Imp2);
            Costomedio2art(id_articulo, CostoArt);
            // es en unidades de inventario

         end;
      NOTA_DEBITO_PREC:
         begin // NOTA POR PRECIO
            saldoArt := FnSaldoArtBod(id_articulo, borigen);
            enstock := FnSaldoArt(id_articulo);
            Debe := 0; // cant*invxcompra;
            Haber := 0;
            pUnitcompra := pUnitcompra;
            cant := cant * InvxCompra;
            If enstock <> 0 then
               CostoArt :=
                ((enstock * CostoArtAnt + cant * pUnitcompra * (1 + Imp2))
                / enstock)
            else
               CostoArt := pUnitcompra;

            Costomedio2art(id_articulo, CostoArt);
            // es en unidades de inventario

         end;
      NOTA_AJUSTE_CANT:
         begin // NOTA DE AJUSTE VIENE LA INFORMACIN EN UNID DE INVENARIO DIRECTO
            saldoArt := FnSaldoArtBod(id_articulo, borigen);
            Debe := 0;
            Haber := 0;
            CostoArt := pUnitcompra;
            CostoArtAnt := pUnitcompra;
            StockARtAnt := FnSaldoArt(id_articulo);
            enstock := FnSaldoArt(id_articulo) - saldoArt + cant;
            saldoArt := cant; // NUEVO SALDO EN BODEGA POR AJUSTE
            SetSaldoArtBodega(borigen, id_articulo, cant); // SETEA STOCK_BODEGA
            squery := 'update articulo set precio = ''' +
             Format('%12.2f', [pUnitcompra]) + ''' where id_articulo=' +
             IntToStr(id_articulo);
            PQueryADO(ModuloBD.qSS3, squery, 'e',
             ': actualizando precio de articulo');
            // se recalcula el punitcompra para efectos de impuesto2
            pUnitcompra := pUnitcompra / (1 + Imp2);

         end;

   end;

   // bodega Origen
   squery := 'insert into detMovArt (id_mov, id_tipo,nmov,' +
    'id_articulo,PrecioUnit,cant,' + 'enstock,id_bodega,id_bodOrigen,' +
    ' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit,id_centroingreso,BOrigen,Bdestino)'
    + ' values (' + IntToStr(id_mov) + ',' + IntToStr(nac) + ',' +
    IntToStr(id_mov) + ',' + IntToStr(id_articulo) + ',' + N2BD(pUnitcompra) +
    ',' + Format('%12.2f', [cant]) + ',' + N2BD(enstock) + ',' // enstock
    + IntToStr(borigen) + ',' + IntToStr(0) + ',' + IntToStr(1) + ',' +
    IntToStr(mov) + ',' + Format('%12.2f', [saldoArt]) + ',' +
    Format('%12.2f', [Debe]) + ',' // DEBE
    + Format('%12.2f', [Haber]) + ',' // HABER
    + Format('%12.2f', [saldoArt * CostoArt]) + ',' +
    Format('%12.2f', [CostoArtAnt]) + ',' + Format('%12.2f', [StockARtAnt]) +
    ',' + Format('%12.2f', [CostoArt]) + ',' // costo unitario
    + IntToStr(id_centroIngreso) + ',''' + vBOrigen + ''',''' + vBDestino +
    '''' + ')';
   PQueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');

   // actualizando ultimo precio de compra

end;

Procedure PDetMovArt(borigen, id_centroIngreso, mov, id_mov,
 id_articulo: integer; cant: real);
var
   pUnitcompra, CostoArt, saldoArt, StockARtAnt, CostoArtAnt: real;
   squery, vBOrigen, vBDestino: string;
begin
   squery := 'update Stock_bodega set cantidad=cantidad-' + FloatToStr(cant) +
    ', subida_cloud=0 ' + ' where id_bodega=' + IntToStr(borigen) +
    ' and id_articulo=' + IntToStr(id_articulo);
   PQueryADO(ModuloBD.qSS3, squery, 'e', 'PTransferArtBodega');

   squery := 'select nombre from bodega where  id_bodega=' + IntToStr(borigen);
   PQueryADO(ModuloBD.qSS3, squery, 'o', 'Transferencia: bodega Origen');
   vBOrigen := ModuloBD.qSS3.fieldbyname('nombre').asString;

   squery := 'select nombre from centro_ingreso where id_centroIngreso=' +
    IntToStr(id_centroIngreso);
   PQueryADO(ModuloBD.qSS3, squery, 'o', 'Transferencia: bodega Origen');
   vBDestino := ModuloBD.qSS3.fieldbyname('nombre').asString;

   CostoArt := FnCostoActualArt(id_articulo);
   CostoArtAnt := CostoArt;
   saldoArt := FnSaldoArtBod(id_articulo, borigen) - cant;
   StockARtAnt := FnSaldoArtBod(id_articulo, borigen);
   CostoArtAnt := CostoArt;
   pUnitcompra := CostoArt;
   // bodega Origen
   squery := 'insert into detMovArt (id_mov, id_tipo,nmov,' +
    'id_articulo,PrecioUnit,cant,' + 'enstock,id_bodega,id_bodOrigen,' +
    ' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit,id_centroingreso,BOrigen,Bdestino)'
    + ' values (' + IntToStr(id_mov) + ',' + '1,' + IntToStr(id_mov) + ',' +
    IntToStr(id_articulo) + ',' + N2BD(pUnitcompra) + ',' +
    Format('%12.2f', [cant]) + ',' + '0,' // enstock
    + IntToStr(borigen) + ',' + IntToStr(borigen) + ',' +
    IntToStr(id_centroIngreso) + ',' + IntToStr(mov) + ',' +
    Format('%12.2f', [saldoArt]) + ',' + '0,' // DEBE
    + Format('%12.2f', [cant]) + ',' // HABER
    + Format('%12.2f', [saldoArt * CostoArt]) + ',' +
    Format('%12.2f', [CostoArtAnt]) + ',' + Format('%12.2f', [StockARtAnt]) +
    ',' + Format('%12.2f', [CostoArt]) + ',' + IntToStr(id_centroIngreso) +
    ',''' + vBOrigen + ''',''' + vBDestino + '''' + ')';
   PQueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');
end;

// Se crea este procedimiento para las NOTAS DE DEBITO. by Alex 22/07/2008
Procedure PMovArtBodegaND(borigen, bdestino, id_articulo: integer; cant: real);
var
   pUnitcompra, CostoArt, saldoArt, StockARtAnt, CostoArtAnt: real;
   s, nart, unidart: string;
begin
   s := 'select * from stock_bodega where id_bodega=' + IntToStr(borigen) +
    ' and id_articulo=' + IntToStr(id_articulo);
   PQueryADO(ModuloBD.qSS3, s, 'o', 'PTransferArtBodega');
   if not(ModuloBD.qSS3.Eof) then
   begin
      s := 'update Stock_bodega set cantidad=cantidad +' + FloatToStr(cant) +
       ', subida_cloud=0 ' + ' where id_bodega=' + IntToStr(borigen) +
       ' and id_articulo=' + IntToStr(id_articulo);
      PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');
   end
   else
   begin
      s := 'select * from articulo where id_articulo=' + IntToStr(id_articulo);
      PQueryADO(ModuloBD.qSS3, s, 'o', 'PTransferArtBodega');
      nart := ModuloBD.qSS3.fieldbyname('nombre').asString;
      s := 'insert into Stock_bodega (id_bodega,id_articulo,nombre,cantidad,unid,subida_cloud)'
       + ' values (' + IntToStr(borigen) + ',' + IntToStr(id_articulo) + ',''' +
       nart + ''',' + N2BD(cant) + ',''' + nUnidInvArt(id_articulo) + ''',0)';
      PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');
   end;
end;
// --Fin procedimiento by Alex.

Procedure PMovArtBodega(borigen, bdestino, id_articulo: integer; cant: real);
var
   pUnitcompra, CostoArt, saldoArt, StockARtAnt, CostoArtAnt: real;
   s, nart, unidart: string;
begin
   { s:='update Stock_bodega set cantidad=cantidad-'+ FloatToStr(cant)
     +' where id_bodega='+intToStr(Borigen)+ ' and id_articulo='+IntToStr(id_articulo);
     PQueryADO(ModuloBD.qSS3,s,'e','PTransferArtBodega');
   }
   s := 'select * from stock_bodega where id_bodega=' + IntToStr(borigen) +
    ' and id_articulo=' + IntToStr(id_articulo);
   PQueryADO(ModuloBD.qSS3, s, 'o', 'PTransferArtBodega');
   if not(ModuloBD.qSS3.Eof) then
   begin
      s := 'update Stock_bodega set cantidad=cantidad-' + FloatToStr(cant) +
       ', subida_cloud=0 ' + ' where id_bodega=' + IntToStr(borigen) +
       ' and id_articulo=' + IntToStr(id_articulo);
      PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');
   end
   else
   begin
      s := 'select * from articulo where id_articulo=' + IntToStr(id_articulo);
      PQueryADO(ModuloBD.qSS3, s, 'o', 'PTransferArtBodega');
      nart := ModuloBD.qSS3.fieldbyname('nombre').asString;
      s := 'insert into Stock_bodega (id_bodega,id_articulo,nombre,cantidad,unid,subida_cloud)'
       + ' values (' + IntToStr(borigen) + ',' + IntToStr(id_articulo) + ',''' +
       nart + ''',' + N2BD(cant) + ',''' + nUnidInvArt(id_articulo) + ''',0)';
      PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');

   end;

end;

Procedure SetSaldoArtBodega(borigen, id_articulo: integer; cant: real);
var
   pUnitcompra, CostoArt, saldoArt, StockARtAnt, CostoArtAnt: real;
   s, nart, unidart: string;
begin
   s := 'select * from stock_bodega where id_bodega=' + IntToStr(borigen) +
    ' and id_articulo=' + IntToStr(id_articulo);
   PQueryADO(ModuloBD.qSS3, s, 'o', 'PTransferArtBodega');
   if not(ModuloBD.qSS3.Eof) then
   begin
      s := 'update Stock_bodega set cantidad=' + FloatToStr(cant) +
       ', subida_cloud=0 ' + ' where id_bodega=' + IntToStr(borigen) +
       ' and id_articulo=' + IntToStr(id_articulo);
      PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');
   end
   else
   begin
      s := 'select * from articulo where id_articulo=' + IntToStr(id_articulo);
      PQueryADO(ModuloBD.qSS3, s, 'o', 'PTrangsferArtBodega');
      nart := ModuloBD.qSS3.fieldbyname('nombre').asString;
      s := 'insert into Stock_bodega (id_bodega,id_articulo,nombre,cantidad,unid,subida_cloud)'
       + ' values (' + IntToStr(borigen) + ',' + IntToStr(id_articulo) + ',''' +
       nart + ''',' + N2BD(cant) + ',''' + nUnidInvArt(id_articulo) + ''',0)';
      PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');

   end;

end;

Procedure PMovSubrecetaBodega(borigen, bdestino, id_subreceta: integer;
 cant: real);
var
   pUnitcompra, CostoArt, saldoArt, StockARtAnt, CostoArtAnt: real;
   s, nsubreceta, unidad: string;
begin
   s := 'select * from subreceta_ingrediente where id_subreceta=' +
    IntToStr(id_subreceta);
   PQueryADO(ModuloBD.qSS2, s, 'o', 'PTransferArtBodega');
   while not ModuloBD.qSS2.Eof do
   begin
      // cantidad exacta de articulos a mover en Stock_bodega definda en Cant
      s := 'update Stock_bodega set cantidad=cantidad-' + FloatToStr(cant) +
       ', subida_cloud=0 ' + ' where id_bodega=' + IntToStr(borigen) +
       ' and id_articulo=' + ModuloBD.qSS2.fieldbyname('id_articulo').asString;
      PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');
      ModuloBD.qSS2.Next;
   end;

   s := 'select * from stock_bodega where id_bodega=' + IntToStr(bdestino) +
    ' and id_subreceta=' + IntToStr(id_subreceta);
   PQueryADO(ModuloBD.qSS3, s, 'o', 'PTransferArtBodega');
   if not(ModuloBD.qSS3.Eof) then
   begin
      s := 'update Stock_bodega set cantidad=cantidad+' + N2BD(cant) +
       ', subida_cloud=0 ' + ' where id_bodega=' + IntToStr(bdestino) +
       ' and id_subreceta=' + IntToStr(id_subreceta);
      PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');
   end
   else
   begin
      s := 'select s.nombre as nombre, u.nombre as unidad  from subreceta s,unidad u where s.unidProd=u.id_unidad and id_subreceta='
       + IntToStr(id_subreceta);
      PQueryADO(ModuloBD.qSS3, s, 'o', 'PTransferArtBodega');
      nsubreceta := ModuloBD.qSS3.fieldbyname('nombre').asString;
      unidad := ModuloBD.qSS3.fieldbyname('unidad').asString;

      s := 'insert into Stock_bodega (id_bodega,id_subreceta,nombre,cantidad,unid,subida_cloud)'
       + ' values (' + IntToStr(bdestino) + ',' + IntToStr(id_subreceta) + ','''
       + nsubreceta + ''',' + N2BD(cant) + ',''' + unidad + ''',0)';
      PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');

   end;

end;

function N2BD(number: real): string;
begin
   N2BD := Format('%12.2f', [number]);
end;

function stn(s: string): real;
begin
   try
      stn := StrToFloat(s);
   except
      FormatSettings.DecimalSeparator := ',';
      stn := StrToFloat(s);
   end;
end;

function isnumber(s: string): boolean;
var
   n: real;
   code: integer;
begin
   FormatSettings.DecimalSeparator := '.';
   FormatSettings.THOUSANDSEPARATOR := ',';
   Val(s, n, code);
   if (code <> 0) then
   begin
      FormatSettings.DecimalSeparator := ',';
      FormatSettings.THOUSANDSEPARATOR := '.';
      Val(s, n, code);
      if (code <> 0) then
         isnumber := false
      else
         isnumber := true
   end
   else
      isnumber := true;

end;

function nUnidInvArt(id_articulo: integer): string;
var
   s: string;
begin
   s := 'select u.nombre as unidad from conversion_unid c, unidad u where ' +
    ' c.id_unid_inventario=u.id_unidad and c.id_articulo=' +
    IntToStr(id_articulo);
   PQueryADO(ModuloBD.qSS3, s, 'o', 'nUnidInvArt');
   nUnidInvArt := ModuloBD.qSS3.fieldbyname('unidad').asString;
end;

function isBDIntegra: boolean;
var
   s: string;
   id_factura: integer;
   vtotal, vimp1, vimp2: real;
begin

   isBDIntegra := true;
   // totales factura
   s := 'select id_factura,total from factura where total=0';
   PQueryADO(ModuloBD.qSS, s, 'o',
    'FormEOrd: ingresando detalle movimientos articulos');
   if ModuloBD.qSS.Recordcount >= 1 then
      while not ModuloBD.qSS.Eof do
      begin
         id_factura := ModuloBD.qSS.fieldbyname('id_factura').AsInteger;
         s := 'select sum(cantidad*precio) total , sum(imp1) imp1, sum(imp2) imp2 from detalle_factura where id_factura='
          + IntToStr(id_factura);
         PQueryADO(ModuloBD.qSS3, s, 'o',
          'FormEOrd: ingresando detalle movimientos articulos');
         vtotal := ModuloBD.qSS3.fieldbyname('total').AsFloat;
         vimp1 := ModuloBD.qSS3.fieldbyname('imp1').AsFloat;
         vimp2 := ModuloBD.qSS3.fieldbyname('imp2').AsFloat;
         s := 'update factura set' + ' total=' + N2BD(vtotal) + ', imp1=' +
          N2BD(vimp1) + ', imp2=' + N2BD(vimp2) + ' where id_factura=' +
          IntToStr(id_factura);
         PQueryADO(ModuloBD.qSS3, s, 'e',
          'FormEOrd: ingresando detalle movimientos articulos');
         ModuloBD.qSS.Next;
      end;
   { s:='select * from articulo where id_articulo not in (select id_articulo from conversion_unid)';
     PQueryADO(ModuloBD.qSS3,s,'o','CHkBDIntegridad');
     if not (ModuloBD.qSS3.eof)then
     FrmUtilitarios.Cunidad.click;
     s:='select * from articulo where id_articulo not in (select id_articulo from cIngreso_bodega)';
     PQueryADO(ModuloBD.qSS3,s,'o','CHkBDIntegridad');
     if not (ModuloBD.qSS3.eof)then
     FrmUtilitarios.CIngBodega.click; }
   s := 'select a.nombre,a.id_articulo from articulo a, conversion_unid c where a.id_articulo=c.id_articulo '
    + 'and (c.recetaxinv=0 or c.invxcompra=0)';
   PQueryADO(ModuloBD.qSS3, s, 'o', 'CHkBDIntegridad');
   while not(ModuloBD.qSS3.Eof) do
   begin
      ShowMessage('Artículo: (' + ModuloBD.qSS3.fieldbyname('id_articulo')
       .asString + ') ' + ModuloBD.qSS3.fieldbyname('nombre').asString +
       ' tiene conversiones de unidad mal definidas. ' + chr(13) +
       '                   Por favor, corregir antes de continuar con el cierre');
      isBDIntegra := false;
      ModuloBD.qSS3.Next;
   end;

end;

function UnidRec2Inv(id_articulo: integer): real;
var
   s: string;
begin
   s := 'select RecetaXInv from conversion_unid where id_articulo=' +
    IntToStr(id_articulo);
   PQueryADO(ModuloBD.qSS3, s, 'o', 'Proceso Recetas:');
   UnidRec2Inv := 1 / ModuloBD.qSS3.fieldbyname('RecetaxInv').AsFloat;
end;

procedure PActMovArt(borigen, id_centroIngreso, mov, id_mov, id_articulo: integer; cant, enstock: real);
var

   pUnitcompra, CostoArt, saldoArt, StockARtAnt, CostoArtAnt: real;

   squery, vBOrigen, vBDestino, s, IDCOMISION : string;

begin

   s := 'select id_comision from conf_sistema';
   PQueryADO(ModuloBD.qSS3, s, 'o', '');

   IDCOMISION := ModuloBD.qSS3.FieldByName('id_comision').AsString;



   squery := 'select nombre from bodega where  id_bodega=' + IntToStr(borigen);
   PQueryADO(ModuloBD.qSS3, squery, 'o', 'Transferencia: bodega Origen');

   vBOrigen := ModuloBD.qSS3.fieldbyname('nombre').asString;

   vBDestino := 'CIERRE PERIODO';

   CostoArt    := FnCostoActualArt(id_articulo);

   if IsNan(CostoArt) then begin

      CostoArt    := 0;
      CostoArtAnt := CostoArt;
      saldoArt    := cant;
      StockARtAnt := 0;
      CostoArtAnt := CostoArt;
      pUnitcompra := CostoArt;

   end
   else begin

      CostoArtAnt := CostoArt;
      saldoArt    := cant;
      StockARtAnt := 0;
      CostoArtAnt := CostoArt;
      pUnitcompra := CostoArt;

   end;


   s := 'select impuesto2 from articulo where id_articulo='+IntToStr(id_articulo);
   PQueryADO(ModuloBD.qSS3, s, 'o', '');

   if   ModuloBD.qSS3.fieldbyname('impuesto2').AsFloat > 0
   then pUnitcompra := CostoArt / (1 + (ModuloBD.qSS3.fieldbyname('impuesto2').AsFloat / 100));

   // bodega Origen
   squery := 'insert into detMovArt (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant, enstock, id_bodega,'
            +'id_bodOrigen, id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt, StockAnt, costoUnit,'
            +'id_centroingreso, BOrigen, Bdestino, id_comision, centralizado) values ('
            + IntToStr(id_mov) + ','
            + '1,'
            + IntToStr(id_mov) + ','
            + IntToStr(id_articulo) + ','
            + N2BD(pUnitcompra) + ','
            + Format('%12.2f', [cant]) + ','
            + N2BD(enstock) + ','
            + IntToStr(borigen) + ','
            + IntToStr(borigen) + ','
            + IntToStr(id_centroIngreso) + ','
            + IntToStr(mov) + ','
            + Format('%12.2f', [saldoArt]) + ','
            + '0,' // DEBE
            + Format('%12.2f', [0.0]) + ',' // HABER
            + Format('%12.2f', [saldoArt * CostoArt]) + ','
            + Format('%12.2f', [CostoArtAnt]) + ','
            + Format('%12.2f', [StockARtAnt]) + ','
            + Format('%12.2f', [CostoArt]) + ','
            + IntToStr(id_centroIngreso) + ','
            + '''' + vBOrigen + ''','
            + '''' + vBDestino + ''','
            + '''' + IDCOMISION + ''', 1)';
   PQueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');

end;

Procedure Costomedio2art(id_articulo: integer; cpp: real);
var
   s: string;
   imp: real;
begin
   { s:='select impuesto2 as imp from articulo where id_articulo='+ InttoStr(id_articulo);
     PQueryADO(ModuloBD.qSS,s,'o','Calculando CPP');
     imp:=ModuloBD.qSS.fieldbyname('imp').asfloat;
     If ModuloBD.qSS.fieldbyname('imp').asinteger=0 then begin
     s:='update articulo set Precio='+n2BD(cpp)+' where id_articulo='+ InttoStr(id_articulo);
     PQueryADO(ModuloBD.qSS,s,'e','Calculando CPP');
     exit;
     end;

     s:='select ((impuesto2 + 1 ) * '+n2BD(cpp)+') as tmp from articulo where id_articulo='+ InttoStr(id_articulo);
     PQueryADO(ModuloBD.qSS,s,'o','Calculando CPP'); }

   s := 'update articulo set Precio=''' + N2BD(cpp) + ''' where id_articulo='''
    + IntToStr(id_articulo) + '''';
   PQueryADO(ModuloBD.qSS, s, 'e', 'Calculando CPP');

end;

function TienePrivilegio(id_operador, id_privilegio: integer): boolean;
var
   s: string;
begin
   s := 'select * from operador o, perfil p, perfil_privilegio pp where o.id_operador='
    + IntToStr(id_operador) + ' and o.id_perfil=p.id_perfil' +
    ' and p.id_perfil=pp.id_perfil' + ' and pp.id_privilegio=' +
    IntToStr(id_privilegio);
   PQueryADO(ModuloBD.qSS, s, 'o',
    'Edición Artículo:seleccionando max secuencia');
   if ModuloBD.qSS.Recordcount > 0 then
      TienePrivilegio := true
   else
      TienePrivilegio := false;
end;

function FechaCh(Fecha: TDAtetime): string;
begin
   FormatSettings.ShortDateFormat := 'DD/MM/YYYY';
   FechaCh := DateToStr(Fecha);
   FormatSettings.ShortDateFormat := 'MM/DD/YYYY';
end;

function Fechabd(Fecha: TDAtetime): string;
begin
   FormatSettings.ShortDateFormat := VSDFBD;
   Fechabd := DateToStr(Fecha);
   FormatSettings.ShortDateFormat := VSDFRPT;
end;

function isRut(rut, dv: integer): boolean;
var
   coma: string;
   Dest: array [0 .. 11] of char;
   Hola: Pchar;
   j, i, r, code: integer;
begin
   isRut := true;
   i := rut;
   Dest[1] := '1';
   Dest[2] := '2';
   Dest[3] := '3';
   Dest[4] := '4';
   Dest[5] := '5';
   Dest[6] := '6';
   Dest[7] := '7';
   Dest[8] := '8';
   Dest[9] := '9';
   Dest[10] := 'k';
   Dest[11] := '0';
   j := (i div 1) mod 10 * 2;
   j := j + (i div 10) mod 10 * 3;
   j := j + (i div 100) mod 10 * 4;
   j := j + (i div 1000) mod 10 * 5;
   j := j + (i div 10000) mod 10 * 6;
   j := j + (i div 100000) mod 10 * 7;
   j := j + (i div 1000000) mod 10 * 2;
   j := j + (i div 10000000) mod 10 * 3;
   r := 11 - (j mod 11);
   if StrToInt(Dest[r]) <> dv then
      isRut := false;

end;

function FnSelectTurno: integer;
var
   s: string;
   id_turno: integer;
begin
   s := 'select id_turno from turno where termino is null and fecha=''' +
    DiaFiscalBD + '''';
   PQueryADO(ModuloBD.Q1, s, 'o', 'Cierre Diario:Arqueo');
   if not ModuloBD.Q1.Eof then
      FnSelectTurno := ModuloBD.Q1.fieldbyname('id_turno').AsInteger
   else
      FnSelectTurno := FnIniciaTurno;

end;

function GetIP(var HostName, IPaddr, WSAErr: string): boolean;
type
   name = array [0 .. 100] of AnsiChar;
   PName = ^Name;
var
   HEnt: pHostEnt;
   HName: PName;
   WSAData: TWSAData;
   i: integer;
begin
   Result := false;
   if WSAStartup($0101, WSAData) <> 0 then
   begin
      WSAErr := 'Winsock is not responding.''';
      Exit;
   end;
   IPaddr := '';
   New(HName);
   if GetHostName(HName^, SizeOf(Name)) = 0 then
   begin
      HostName := StrPas(HName^);
      HEnt := GetHostByName(HName^);
      for i := 0 to HEnt^.h_length - 1 do
         IPaddr := Concat(IPaddr, IntToStr(Ord(HEnt^.h_addr_list^[i])) + '.');
      SetLength(IPaddr, Length(IPaddr) - 1);
      Result := true;
   end
   else
   begin
      case WSAGetLastError of
         WSANOTINITIALISED:
            WSAErr := 'WSANotInitialised';
         WSAENETDOWN:
            WSAErr := 'WSAENetDown';
         WSAEINPROGRESS:
            WSAErr := 'WSAEInProgress';
      end;
   end;
   Dispose(HName);
   WSACleanup;
end;

function FnIniciaTurno: integer;
var
   s: string;
   id_turno: integer;
begin
   s := 'select max(id_turno) as id_turno from turno where termino is not null and fecha='''
    + DiaFiscalBD + '''';
   PQueryADO(ModuloBD.Q1, s, 'o', 'Cierre Diario:Arqueo');
   id_turno := ModuloBD.Q1.fieldbyname('id_turno').AsInteger + 1;
   s := 'insert into turno(fecha,id_turno,inicio,caja) values (' + '''' +
    DiaFiscalBD + ''',' + IntToStr(id_turno) + ',' + '''' + TimeToStr(Time) +
    ''',' + '''' + COMPUTERNAME + ''')';
   PQueryADO(ModuloBD.Q1, s, 'e', 'Cierre Diario:Arqueo');
   FnIniciaTurno := id_turno;
end;

function FnCierraTurno: boolean;
var
   s: string;
   id_turno: integer;
begin
   s := 'select max(id_turno) as id_turno from turno where termino is null and fecha='''
    + DiaFiscalBD + '''';
   PQueryADO(ModuloBD.Q1, s, 'o', 'Cierre Diario:Arqueo');
   id_turno := ModuloBD.Q1.fieldbyname('id_turno').AsInteger;

   s := 'UPDATE turno set termino=''' + TimeToStr(Time) + ''', subida_cloud=0' +
    ' where id_turno=' + IntToStr(id_turno) + ' and fecha=''' +
    DiaFiscalBD + '''';
   PQueryADO(ModuloBD.Q1, s, 'e', 'Cierre Diario:Arqueo');
   FnCierraTurno := true;
end;

Procedure AgregaAStockBodegaBodega(articulo: string; cantidad: real;
 id_bodega: string);
// usar cantidad en unidades de inventario, usa bodega señalada
var
   Nombre, unidad: string;
begin
   PQueryADO(ModuloBD.qSS,
    'SELECT id_bodega,nombre FROM articulo WHERE id_articulo=''' + articulo +
    '''', 'o', 'Agregando al Stock (shared)');
   If Trim(id_bodega) = '' then
      id_bodega := ModuloBD.qSS.fieldbyname('id_bodega').asString;

   Nombre := ModuloBD.qSS.fieldbyname('nombre').asString;

   PQueryADO(ModuloBD.qSS, ' SELECT nombre FROM unidad u,conversion_unid c ' +
    ' WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo =''' + articulo
    + '''', 'o', 'Agregando al Stock (shared)');
   If ModuloBD.qSS.Eof then
      unidad := 'Sin Unidad'
   else
      unidad := ModuloBD.qSS.fieldbyname('nombre').asString;

   PQueryADO(ModuloBD.qSS, 'SELECT * FROM stock_bodega WHERE id_articulo=''' +
    articulo + ''' AND id_bodega=''' + id_bodega + '''', 'o',
    'Agregando al Stock (shared)');
   If ModuloBD.qSS.Eof then
      PQueryADO(ModuloBD.qSS,
       'INSERT INTO stock_bodega (ID_BODEGA,ID_ARTICULO,CANTIDAD,UNID,NOMBRE) VALUES ('
       + '''' + id_bodega + ''',' + '''' + articulo + ''',' + '''' +
       Format('%12.2f', [cantidad]) + ''',' + '''' + unidad + ''',' + '''' +
       Nombre + ''')', 'e', 'Agregando al Stock (shared)')
   else
      PQueryADO(ModuloBD.qSS, 'UPDATE stock_bodega SET cantidad = cantidad + '''
       + Format('%12.2f', [cantidad]) + ''', subida_cloud=0 ' +
       ' WHERE id_articulo=''' + articulo + ''' AND id_bodega=''' + id_bodega +
       '''', 'e', 'Agregando al Stock (shared)')

end;

Procedure AgregaAStockBodega(articulo: string; cantidad: real);
// usar cantidad en unidades de inventario
var
   bodega, Nombre, unidad: string;
begin
   PQueryADO(ModuloBD.qSS,
    'SELECT id_bodega,nombre FROM articulo WHERE id_articulo=''' + articulo +
    '''', 'o', 'Agregando al Stock (shared)');
   bodega := ModuloBD.qSS.fieldbyname('id_bodega').asString;
   Nombre := ModuloBD.qSS.fieldbyname('nombre').asString;

   PQueryADO(ModuloBD.qSS, ' SELECT nombre FROM unidad u,conversion_unid c ' +
    ' WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo =''' + articulo
    + '''', 'o', 'Agregando al Stock (shared)');
   If ModuloBD.qSS.Eof then
      unidad := 'Sin Unidad'
   else
      unidad := ModuloBD.qSS.fieldbyname('nombre').asString;

   PQueryADO(ModuloBD.qSS, 'SELECT * FROM stock_bodega WHERE id_articulo=''' +
    articulo + ''' AND id_bodega=''' + bodega + '''', 'o',
    'Agregando al Stock (shared)');
   If ModuloBD.qSS.Eof then
      PQueryADO(ModuloBD.qSS,
       'INSERT INTO stock_bodega (ID_BODEGA,ID_ARTICULO,CANTIDAD,UNID,NOMBRE) VALUES ('
       + '''' + bodega + ''',' + '''' + articulo + ''',' + '''' +
       Format('%12.2f', [cantidad]) + ''',' + '''' + unidad + ''',' + '''' +
       Nombre + ''')', 'e', 'Agregando al Stock (shared)')
   else
      PQueryADO(ModuloBD.qSS, 'UPDATE stock_bodega SET cantidad = cantidad + '''
       + Format('%12.2f', [cantidad]) + ''', subida_cloud=0 ' +
       ' WHERE id_articulo=''' + articulo + ''' AND id_bodega=''' + bodega +
       '''', 'e', 'Agregando al Stock (shared)')

end;

Procedure SumaStockBodega(articulo: string; bodega: string; cantidad: real);
// usar cantidad en unidades de inventario
var
   Nombre, unidad: string;
begin
   PQueryADO(ModuloBD.qSS, 'SELECT nombre FROM articulo WHERE id_articulo=''' +
    articulo + '''', 'o', 'Sumando al Stock (shared)');
   Nombre := ModuloBD.qSS.fieldbyname('nombre').asString;

   PQueryADO(ModuloBD.qSS, ' SELECT nombre FROM unidad u,conversion_unid c ' +
    ' WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo =''' + articulo
    + '''', 'o', 'Sumando al Stock (shared)');
   If ModuloBD.qSS.Eof then
      unidad := 'Sin Unidad'
   else
      unidad := ModuloBD.qSS.fieldbyname('nombre').asString;

   PQueryADO(ModuloBD.qSS, 'SELECT * FROM stock_bodega WHERE id_articulo=''' +
    articulo + ''' AND id_bodega=''' + bodega + '''', 'o',
    'Sumando al Stock (shared)');
   If ModuloBD.qSS.Eof then
      PQueryADO(ModuloBD.qSS,
       'INSERT INTO stock_bodega (ID_BODEGA,ID_ARTICULO,CANTIDAD,UNID,NOMBRE) VALUES ('
       + '''' + bodega + ''',' + '''' + articulo + ''',' + '''' +
       Format('%12.2f', [cantidad]) + ''',' // cantidad positiva
       + '''' + unidad + ''',' + '''' + Nombre + ''')', 'e',
       'Sumando al Stock (shared)')
   else
      PQueryADO(ModuloBD.qSS, 'UPDATE stock_bodega SET cantidad = cantidad + '''
       + Format('%12.2f', [cantidad]) + ''', subida_cloud=0 ' +
       ' WHERE id_articulo=''' + articulo + ''' AND id_bodega=''' + bodega +
       '''', 'e', 'Sumando al Stock (shared)')

end;

Procedure RebajaStockBodega(articulo: integer; bodega: integer; cantidad: real);
var
   Nombre, unidad, s : string;
begin

   s := 'SELECT nombre FROM articulo WHERE id_articulo=' + IntToStr(articulo);

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   Nombre := ModuloBD.qSS.fieldbyname('nombre').asString;

   s := 'SELECT nombre FROM unidad u,conversion_unid c WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo =' + IntToStr(articulo);

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   if   ModuloBD.qSS.Eof
   then unidad := 'Sin Unidad'
   else unidad := ModuloBD.qSS.fieldbyname('nombre').asString;

   s := 'SELECT * FROM stock_bodega WHERE id_articulo=' + IntToStr(articulo) + ' AND id_bodega=' + IntToStr(bodega);

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   if ModuloBD.qSS.Eof then begin

      s := 'INSERT INTO stock_bodega (ID_BODEGA, ID_ARTICULO, CANTIDAD, UNID, NOMBRE) VALUES ('
         + IntToStr(bodega) + ','
         + IntToStr(articulo) + ','
         + Format('%12.2f', [cantidad * -1]) + ',' // cantidad negativa
         + '''' + unidad + ''','
         + '''' + Nombre + ''')';

      PQueryADO(ModuloBD.qSS, s, 'e', '');

   end
   else begin

      s := 'UPDATE stock_bodega SET cantidad = cantidad - ' + Format('%12.2f', [cantidad]) + ', subida_cloud=0 '
          +' WHERE id_articulo=' + IntToStr(articulo) + ' AND id_bodega=' + IntToStr(bodega);

      PQueryADO(ModuloBD.qSS, s, 'e', '');

   end;

end;

Procedure ActualizaStockBodega(articulo: string; bodega: string;
 cantidad: real); // usar cantidad en unidades de inventario
var
   Nombre, unidad: string;
begin
   PQueryADO(ModuloBD.qSS, 'SELECT nombre FROM articulo WHERE id_articulo=''' +
    articulo + '''', 'o', 'Actualizando Stock (shared)');
   Nombre := ModuloBD.qSS.fieldbyname('nombre').asString;

   PQueryADO(ModuloBD.qSS, ' SELECT nombre FROM unidad u,conversion_unid c ' +
    ' WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo =''' + articulo
    + '''', 'o', 'Actualizando Stock (shared)');
   If ModuloBD.qSS.Eof then
      unidad := 'Sin Unidad'
   else
      unidad := ModuloBD.qSS.fieldbyname('nombre').asString;

   PQueryADO(ModuloBD.qSS, 'SELECT * FROM stock_bodega WHERE id_articulo=''' +
    articulo + ''' AND id_bodega=''' + bodega + '''', 'o',
    'Actualizando Stock (shared)');
   If ModuloBD.qSS.Eof then
      PQueryADO(ModuloBD.qSS,
       'INSERT INTO stock_bodega (ID_BODEGA,ID_ARTICULO,CANTIDAD,UNID,NOMBRE) VALUES ('
       + '''' + bodega + ''',' + '''' + articulo + ''',' + '''' +
       Format('%12.2f', [cantidad]) + ''',' // cantidad actual
       + '''' + unidad + ''',' + '''' + Nombre + ''')', 'e',
       'Actualiza Stock (shared)')
   else
      PQueryADO(ModuloBD.qSS, 'UPDATE stock_bodega SET cantidad = ''' +
       Format('%12.2f', [cantidad]) + ''', subida_cloud=0 ' +
       ' WHERE id_articulo=''' + articulo + ''' AND id_bodega=''' + bodega +
       '''', 'e', 'Actualiza Stock (shared)')

end;

function StrOKorNull(cadena: string): string;
var
   tmp: string;
begin
   tmp := Trim(cadena);
   tmp := StringReplace(tmp, chr(34), '', [rfReplaceAll]);
   tmp := StringReplace(tmp, chr(39), '', [rfReplaceAll]);

   If (tmp = '') then
   begin
      Result := 'null';
   end
   else
   begin
      Result := '''' + tmp + '''';
   end;
end;

function EasyPos_Caducado: boolean;
var
   resto: integer;
begin
   Result := false;
   ModuloBD.qSS3.sql.Clear;
   ModuloBD.qSS3.sql.Add('SELECT folio FROM conf_sistema');

   try
      ModuloBD.qSS3.Open;
   except
      ModuloBD.qSS3.close;
      Exit;
   end;

   if Trim(ModuloBD.qSS3.fieldbyname('folio').asString) = '' then
   begin
      ModuloBD.qSS3.close;
      Exit;
   end;

   resto := ModuloBD.qSS3.fieldbyname('folio').AsInteger;

   If resto <= 0 then
   begin
      ShowMessage('EL PROGRAMA HA CADUCADO Y SE CERRARÁ.' + #13#13 +
       'COMUNIQUESE CON METHODO LTDA.');
      Result := true;
   end
   else If resto <= 3 then
   begin
      ModuloBD.qSS3.close;
      ShowMessage('SE LE INFORMA QUE QUEDAN ' + IntToStr(resto) +
       ' DIAS PARA QUE CADUQUE EL PROGRAMA.' + #13#13 +
       'COMUNIQUESE CON METHODO LTDA.');
   end;

   ModuloBD.qSS3.close;
end;

// ********************************************************************************//
function PuedeEditarDocumento(login: string): boolean;
var
   sql: string;
   operador: string;
   id_perfil: string;
begin
   operador := login;

   sql := 'select id_perfil from operador where login=''' +
    Trim(operador) + '''';
   PQueryADO(ModuloBD.qSS, sql, 'o', 'Consulta id_perfil');
   id_perfil := ModuloBD.qSS.fieldbyname('id_perfil').asString;

   sql := 'select * from perfil_privilegio where id_perfil=''' + Trim(id_perfil)
    + ''' and id_privilegio=140';
   PQueryADO(ModuloBD.qSS, sql, 'o',
    'Consulta privilegio 140 - edicion documentos');

   // SI ES EL USUARIO ACTUAL Y TIENE PRIVILEGIO
   if Not ModuloBD.qSS.Eof then
   begin
      PUEDE_EDITAR := true;
      Result := true
   end
   else
   begin
      PUEDE_EDITAR := false;
      Result := false
   end;
end;

// ********************************************************************************//
function MostrarReporteCierreCaja(login: string): boolean;
var
   sql: string;
   operador: string;
   id_perfil: string;
begin
   operador := login;

   sql := 'select id_perfil from operador where login=''' +
    Trim(operador) + '''';
   PQueryADO(ModuloBD.qSS, sql, 'o', 'Consulta id_perfil');
   id_perfil := ModuloBD.qSS.fieldbyname('id_perfil').asString;

   sql := 'select * from perfil_privilegio where id_perfil=''' + Trim(id_perfil)
    + ''' and id_privilegio=141';
   PQueryADO(ModuloBD.qSS, sql, 'o',
    'Consulta privilegio 141 - Mostrar reporte cierre caja');

   // SI ES EL USUARIO ACTUAL Y TIENE PRIVILEGIO
   if Not ModuloBD.qSS.Eof then
   begin
      MOSTRAR_REPORTE_CIERRE_CAJA := true;
      Result := true
   end
   else
   begin
      MOSTRAR_REPORTE_CIERRE_CAJA := false;
      Result := false
   end;
end;

function FnInvXCompArt(id_articulo: integer): real;
var
   InvxCompra: real;
   s: string;
begin
   s := 'select invxcompra from articulo,conversion_unid where articulo.id_articulo='
    + IntToStr(id_articulo) +
    ' and articulo.id_articulo=conversion_unid.id_articulo';
   PQueryADO(ModuloBD.qSS3, s, 'o', 'Proceso Recetas:');
   If not ModuloBD.qSS3.Eof then
      InvxCompra := ModuloBD.qSS3.fieldbyname('invxcompra').AsFloat
   else
      InvxCompra := StrToFloat('1.0');
   FnInvXCompArt := InvxCompra;
end;

function FnImp2Art(id_articulo: integer): real;
var
   Imp2: real;
   s: string;
begin
   s := 'select impuesto2 from articulo,conversion_unid where articulo.id_articulo='
    + IntToStr(id_articulo) +
    ' and articulo.id_articulo=conversion_unid.id_articulo';
   PQueryADO(ModuloBD.qSS3, s, 'o', 'Proceso Recetas:');
   If not ModuloBD.qSS3.Eof then
      Imp2 := ModuloBD.qSS3.fieldbyname('impuesto2').AsFloat
   else
      Imp2 := StrToFloat('0');
   FnImp2Art := Imp2 / 100;
end;

// ********************************************************************************//
end.
