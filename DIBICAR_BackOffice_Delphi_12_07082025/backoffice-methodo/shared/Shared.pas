unit Shared;

interface

uses
  Windows, Messages, System.SysUtils, System.Classes, Graphics, Controls, Forms,
  Dialogs,
  StdCtrls, DMBD, quickrpt, Printers, mask, Db, Math, ufrmutilitarios,
  System.Variants, registry,
  numwords, numw, filectrl, WinApi.Winsock, StrUtils, IdComponent,
  IdBaseComponent,
  IdTCPConnection, IdTCPClient, IdHTTP, IdIOHandler, IdIOHandlerStream,
  IWStandAloneServer,
  IdIOHandlerSocket, IdIOHandlerStack, IdSSL, IdSSLOpenSSL, Data.Win.ADODB,
  System.Win.ComObj;

Type
  TDSN_Type = (dtNone, dtUSER, dtSYSTEM);
  TDSN_Types = Set of TDSN_Type;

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
Function MontoPalabras(TOT: real): String;
function isnumber(s: string): boolean;
function s2sn(s: String): String;
function stn(s: string): real;
Function DiaFiscalCory: string;
Procedure SetDocto_cliente(id_cliente, id_mesa, id_tipoDocto, Ndocto: integer;
  Monto: real);
Function FnSaldoArt(id_articulo: integer): real;
Function FnSaldoArtid_mov(id_articulo, id_mov: integer): real;
Function FnCostoActualArt(id_articulo: integer): real;
Procedure PConsumoArt(borigen, id_cgast, id_centroIngreso, mov, id_mov,
  id_articulo: integer; cant: real; Tipo, nombrecgasto: String);
Procedure PMovArtBodega(borigen, bdestino, id_articulo: integer; cant: real);
Procedure PMovSubrecetaBodega(borigen, bdestino, id_subreceta: integer;
  cant: real);
Procedure PDetMovArt(borigen, id_centroIngreso, mov, id_mov,
  id_articulo: integer; cant: real);
Procedure PActMovArt(borigen, id_centroIngreso, mov, id_mov,
  id_articulo: integer; cant, enstock: real);
Procedure LogTransaccion(id_operador, id_tipoRegistro: integer; glosa: string;
  id_mesa, id_producto, id_turno: integer);
Procedure FileCopy(Const sourcefilename, targetfilename: String);
Function FnSaldoArtBod(id_articulo, id_bodega: integer): real;
Function CalculaCPP(id_articulo: integer; cant, punit: real): real;
Function CalculaCPPElaborado(id_articulo: integer; cant, punit: real): real;
Function CostoAnteriorArtElaborado(id_mov, id_receta,
  id_articulo: integer): real;
Function StockOculto(id_articulo: integer): real;
Function StockOculto2022(id_articulo: integer): real;
Function FnCostoSubReceta(id_subreceta: integer): real;
Function FnCostoSubSubReceta(id_subreceta: integer): real;
Function FnCostoPromArtRec(id_articulo: integer): real;
Function FnCostoPromArtInv(id_articulo: integer): real;
Function RecalculaCPP(id_articulo: integer; id_mov: integer): real;
Function RecalculaElaboradosCPP(id_articulo: integer; id_mov: integer): real;
Function VerificaNotaAjuste(id_articulo: integer; id_mov: integer): boolean;
Function FnActualizaStockDespuesDeRecalculo(id_articulo: integer;
  SReal: real): real;
Function PreparaImpDocto(id_mesa, id_tipoDocto: integer): integer;
Procedure ShowReport(Rpt: TQuickRep);
Procedure ShowCReport(Rpt: TQRCompositeReport);
Function ImprimeDocto(id_cliente, id_docto, Ndoc, NRows, invitados, id_mesa,
  Nmesa: integer; Consumo: real; Comentario: string): boolean;
Function ImprimeDoctoGuiaTransferencia(id_cliente, id_docto, Ndoc, NRows,
  invitados, id_mesa, Nmesa: integer; Consumo: real;
  Comentario: string): boolean;
Function PreparaImpGuiaTR(id_tipopago, id_tipoDocto, id_mesa: integer): integer;
Function PreparaGuiaDev(id_mesa, id_transferencia, id_tipoDocto
  : integer): integer;
Function PreparaGuiaElectronica(id_mesa, id_transferencia,
  id_tipoDocto: integer; Folio: string): integer;
Function DiaFiscalBD: string;
Function DiaFiscalR: string;
Function LocalPrintIdx(vPrinter: string): integer;
procedure LlenarCombo(Combo: TComboBox; table, campo: string);
Function articuloinactivo(codart: string): boolean;
Function articuloprecioencero(codart: string): boolean;

Function DtoS(Date: TDate): string;
Function CheckRut(rut: string): boolean;
function cod_ChRest(codigo: string): ChRest;
function cod_sodexho(codigo: string): ChRest;
function GetCorrelativoDocto(id_docto: integer): integer;
Procedure SetCorrelativo(var id_tipoDocto, Ndoc: integer);
Function PQueryADO(var query: TADOQuery; sql: string; Tipo: char;
  enCasodeError: string): boolean;
function Text2BD(s, Dato: String): String;
function N2BD(number: real): string;
function e2bd(s: String): String;
function nUnidInvArt(id_articulo: integer): string;
function isBDIntegra: boolean;
function UnidRec2Inv(id_articulo: integer): real;
Function FnSaldoArtBodId_mov(id_articulo, id_bodega, id_mov: integer): real;

Function FnCostoActualArtid_mov(id_articulo, id_mov: integer): real;
Function FnId_movCP: integer;
Procedure NotaAjusteArt(vBOrigen, vBDestino: string;
  borigen, id_centroIngreso, mov, id_mov, id_articulo: integer;
  cant, pUnitcompra: real; nac: integer; haydiferenciaprecio: boolean;
  precioant: real; id_factura:integer);
Procedure SetSaldoArtBodega(borigen, id_articulo: integer; cant: real);
Procedure Costomedio2art(id_articulo: integer; cpp: real);
function TienePrivilegio(id_operador, id_privilegio: integer): boolean;
function FnSelectTurno: integer;
function FnIniciaTurno: integer;
function FnCierraTurno: boolean;
Function FnNuevoIdCierre: longint;
Procedure PMovArtBodegaND(borigen, bdestino, id_articulo: integer; cant: real);
procedure SetParametros;
Procedure AgregaAStockBodega(articulo: string; cantidad: real);
Procedure AgregaAStockBodegaBodega(articulo: string; cantidad: real;
  id_bodega: string);
// usar cantidad en unidades de inventario, usa bodega señalada
Procedure SumaStockBodega(articulo: string; bodega: string; cantidad: real);
// usar cantidad en unidades de inventario
procedure RebajaStockBodega(articulo: string; bodega: string; cantidad: real);
Procedure ActualizaStockBodega(articulo: string; bodega: string;
  cantidad: real);
Function StrOKorNull(cadena: string): string;

function ImprimeDirecto(port, Data: String): boolean;
Function AlinearTexto(alineacion, largo: integer; texto: string): string;
// alineacion: 0=izquierda  1=derecha
function ActualizaVersion(version: integer): boolean;

Function EasyPos_Caducado: boolean;
function GetLocalIP: AnsiString;

function PuedeEditarDocumento(login: string): boolean;
function MostrarReporteCierreCaja(login: string): boolean;
function FnInvXCompArt(id_articulo: integer): real;
function FnImp2Art(id_articulo: integer): real;
Function RoundN(X: Extended): Extended;
function GetIP(var HostName, IPaddr, WSAErr: string): boolean;
Function FnExistenFacturas: integer;
Function FnIdFactura: integer;
Function FnExistenTransferencias: integer;
Function FnIdTransferencia: integer;
Function FnExistenCD: integer;
Function FnIdCD: integer;
Function FnExistenNC: integer;
Function FnIdNC: integer;
Function FnIdNC2: integer;
Function FnIdNC3: integer;
Function FnExistenProducciones: integer;
Function FnIdProduccion: integer;
Function FnExistenGuias: integer;
Function FnIdGuia: integer;
Function FnBuscaUnidad(id_articulo: integer): string;
Function FnBuscaNombre(id_articulo: integer): string;

procedure LiberarMemoria;

function NombreDoctoElectronico(rut, Tipo, NUMFOLIO: string): string;

function Brush(Kind: byte; const s: string; n: byte): string;
function LBrush(const s: string; n: byte): string;
function RBrush(const s: string; n: byte): string;
function CBrush(const s: string; n: byte): string;
function Fill(const c: char; n: integer): string;
function QuitarAcentos(const cadena: string): string;
Function LogInserta(nombrequery, sql, accion: string): boolean;

function NombrePC: string;
function LogNotAjuste(squery, detalle: string): boolean;
function LogConsumoDirecto(squery, detalle: string): boolean;
function obtenernrofolio(idtiporegistro, iddocumento: integer): string;
function obteneriddocfolio(idtiporegistro, iddocumento: integer): string;
function IIF(Expr1: boolean; Expr2, Expr3: Variant): Variant;
function GetODBCDriversList: TStrings;
function GetDSNList(aDSN_TYPES: TDSN_Types; aDriverFilter: String): TStrings;

Function existeODBC(dnsname: string): boolean;

VAR
  insertofolioinventario: boolean;

  // Variables Función de Recalculo
  UltimoCPP, CPPRecalculado, PrecioUnitario, cantidad, TotalStock: real;
  CPPSinRecalculo, Imp2, CantComprada, StockAntes, StockRecalculado: real;
  // --------------------------------------------------------------

  VSDFBD, VSDFRPT, NSERVIDOR: String; // Para fecha BD's
  LOGIN_USUARIO: string;
  NOMBRE_USUARIO, LOCALETIQUETA: STRING; // para la impresion etiquetas
  MotorBD: integer;
  vClientes: array [1 .. 1500] of TCliente;
  TIPOCOSTEO: integer;
  gIVA, iva: real;
  PUEDE_EDITAR: boolean; // para editar documentos
  MODIFICA_FLETE: boolean;
  MOSTRAR_REPORTE_CIERRE_CAJA: boolean;
  COMPUTERNAME: string;
  CAJA: string;
  USAR_ULTPRECIO: boolean;
  USAR_INVPARCIAL: boolean;
  ARQUEO_CAJA: boolean;
  CIERRE_SIMPLE: boolean;
  USAR_DECIMALES: boolean;
  // Para usar decimales en la tabla PRODUCTOS, campo PRECIO
  MULTIPLES_CAJAS: boolean;
  MESES_DETMOVART: integer;
  USA_BALANZA: boolean;
  USA_BODEGA_COMPRA: boolean;
  CANTIDAD_DECIMALES: integer;
  COSTO_DECIMALES: integer;
  PORCENTAJE_DECIMALES: integer;
  CAMBIA_PRECIO: boolean;
  PRECIERRE: integer;
  MANTIENE_PRECIO_CPP: boolean;
  ULTPRECIOGUIATRANSFERENCIA: boolean;
  USA_WEBSERVICE: boolean;
  VersionEasyPOS, VersionSW: integer;
  VersionOk: boolean;
  arch: textfile;
  TABLA_CONSTANTE1_ACTUALIZADA: boolean;
  TABLA_CONSTANTE2_ACTUALIZADA: boolean;
  TABLA_CONSTANTE3_ACTUALIZADA: boolean;
  ACTUALIZA_ELABORADOS: array [0 .. 500] of ActualizaCPPArtElaborados;
  TIPO_EASYPOS: string;
  USA_SINCRONIZADOR: boolean;
  MUESTRA_ALARMA: boolean;
  MUESTRA_ALARMA_EVENTOS: boolean;
  // alarma vencimiento de productos producidos (Etiquetas) By david rojo 2016-05-12
  MUESTRA_ALARMA_VENCIMIENTO: boolean;
  ALARMA_PRODUCTO_RECETA, ALARMA_STOCK_PRODUCCION, ALARMA_STOCK_CD: boolean;
  ALARMA_INVENTARIO_PAUSADO: boolean;

  // PARA OBTENER EL NUMERO IP
  Host, IP, Err: String;
  NuevoId: boolean;
  // -------------------------
  PC_NAME: String;
  NOMBRE_HOST: string;

  // --------------------------
  // BODEGAS EXIERNAS
  USA_BODEGA_EXTERNA: boolean;
  // --------------------------

  ABREV_MONEDA_EXTRANJERA: String;
  VALOR_TIPO_CAMBIO: real;

  // REPORTES QUIJOTE
  USA_REPORTES_X_MAIL: boolean;

  // USA BIOMETRICO PARA EASYPOS
  USA_BIOMETRICO: boolean;
  LOGEO: boolean;
  NOMBRE_SERVIDOR: String;
  ConnectionString: String;

  // USA CENTRO COSTO FAMILIA
  USA_CENTRO_COSTO_FAMILIA: boolean;

  MANDA_MENSAJE: boolean;

  GENERA_ARCHIVO_CUADRATURA: boolean;

  GENERA_CUADRATURA_PDF: boolean;

  USA_EASYCLOUD: boolean;

  USA_MULTIUSUARIO: boolean;

  DESHABILITA_OPERADOR: boolean;

  HABILITA_INVENTARIO: boolean;

  ALARMA_PENDIENTE_PRODUCCION: boolean;

  // USA MONITOR DE COCINA O VISUALIZADOR DE PRODUCTOS
  USA_MONITOR_COCINA: boolean;

  // AQUI VARIBLES DE DOCUMENTOS ELECTRONICOS
  USA_BOLETA_ELECTRONICA: boolean;
  USA_FACTURA_ELECTRONICA: boolean;
  USA_GUIA_ELECTRONICA: boolean;
  MARGEN_TOP: integer;
  CARPETA_DOCTO_ELECTRONICO: string;
  RESOLUCION_SII: string;
  URL_CONSULTA_BOLETA: string;

  // USA SOLO TRANSACCIONES DE VENTA EN EL REPORTE DE CUADRATURA (TRANSACCIONES OPERADOR)
  USA_TRANSACCIONES_VENTA_OT: boolean;

  // USA VISUALIZADOR DE COMANDAS
  USA_VISUALIZADOR_COMANDAS: boolean;

  // USA MOSTRAR NO MOSTRAR CUADRATURA
  MOSTRAR_NO_MOSTRAR_CUADRATURA: boolean;
  TIPO_CIERRE_GLOBAL: integer; { 1:Turno / 2:Diario }
  ID_OPERADOR_GLOBAL: String;

  // USA OBLIGA ACCESORIOS DELIVERY
  USA_ACCESORIOS_DELY: boolean;

  // USA PROPINA EFECTIVO
  USA_PROPINA_EFECTIVO: boolean;

  // USA SCOTIAPUNTOS CON ISC
  USA_SCOTIAPUNTOS: boolean;
  SALTA_ESTADO_MESA: boolean;
  URL_CODIGO_QR: String;
  ID_LOCAL_SCOTIAPUNTOS: String;
  URL_SERVICIO: string;

  // CREACION DE ARTICULOS DESDE DOCUMENTO

  CREACION_ARTICULOS_DOC: boolean;

  // USA LECTOR BIOMETRICO NUEVO MODELO
  USA_BIOMETRICO_NUEVO: boolean;
  FLAG_BIOMETRICO: boolean;
  RUTA_LECTOR: String;
  APAGA_PDV: boolean;

  // VARIABLES FACTURACION ELECTRONICA ACEPTA
  {
    0 : SIN ASIGNACION
    1 : DBNET
    2 : ACEPTA
  }
  FACTURADOR_ELECTRONICO: integer;
  URL_FACTURADOR_ACEPTA: string;

  USA_PROPINA_COMPANIA: boolean;
  USA_COVER_CLUB_CHOCOLATE: boolean;

  // CREA OPERADORES CON EL MISMO NIVEL
  CREA_OPERADOR_NIVEL: boolean;
  USA_PAUSA_INVENTARIO: boolean;

  // USA WS DOCUMENTOS SOFTLAND  //

  USA_WS_SOFTLAND: boolean;
  URL_WS_SOFTLAND: string;
  URL_WS_CENTRAL: string;
  Softland_factura_compra, Softland_moneda_id, Softland_tipo_doc: string;
  Softland_cuenta_recargo, Softland_cuenta_factura, Softland_cuenta_iva: string;
  // Validacion de campos inventario
  habilita_campos, deshabilita_campos: String;

  // USA REPORTE CUADRATURA POR IMPRESORA TERMICA
  USA_REPORTE_CUADRATURA: boolean;

  // NOTA PEDIDO INTERNA
  VALIDADO: boolean;

  // USA TBALET
  USA_TABLET: boolean;

  // Esconde RUT ALUMNOS
  ESCONDE_RUT: boolean;
  // USA FOLIADOR AUTOMATICO
  USA_FOLIADOR_AUTOMATICO, USA_FORMA_PAGO_FACTURA_ELECTRONICA,
    USA_REFERENCIA_FACTURA_ELECTRONICA: boolean;
  FOLIO_AUTOMATICO: integer;
  GUIAS_ELECTRONICAS_TICKET: boolean;
  MODO_PAGO_DOCTO_ELECTRONICO, FECHA_VCMTO_DOCTO_ELECTRONICO,
    TIPO_REFERENCIA_DOCTO_ELECTRONICO, NUMERO_REFERENCIA_DOCTO_ELECTRONICO,
    FECHA_REFERENCIA_DOCTO_ELECTRONICO, OBSERVACION_DOCTO_ELECTRONICO: String;
  HABILITADO_FOLIADOR: boolean;
  // Edicion de precios Perfil
  Edita_precio: boolean;
  // Muestra costo producto
  USA_COSTO_PRODUCTO: boolean;
  USA_RECALCULO_COSTO: boolean;
  USA_DESCTO: boolean;
  USA_CIERRE_CI: boolean;
  USA_CIERRE_PERIODO_SIN_CD: boolean;
  USA_CENTRO_REBAJE: boolean;
  USA_FLETE: boolean;
  EDITA_FLETE: boolean;
  USA_INTEGRACION_CLUB_NAVAL: boolean;
  USA_CLUB_ESTABLO: boolean;
  NOTA_CREDITO_DELIVERY: boolean;
  URL_SERVICIO_CLUB_ESTABLO: String;

  USA_EDICION_ARTICULO: boolean;

  // USA CENTRAL ABASTECIMIENTO
  USA_CENTRAL: boolean;
  KEYCLOUD, IDCLOUD, URL_CENTRAL, TIPO_DATO, CENTRAL_MODO: String;

  // Habilita Uso de SUBRECETAS
  HABILITA_SUBRECETAS: boolean;

  // Habilita UNIDAD DE COMPRA EN PRODUCCIÓN
  USA_COMPRA_PRODUCCION: boolean;
  // Fecha Vencimiento
  USA_FECHA_VENCIMIENTO: boolean;
  // DESPERDICIO EN EL ARTICULO
  USA_DESPERDICIO: boolean;

  // HABILITA ALARMA
  ALARMA_PRODUCCION: boolean;
  // CARGA DE INEVENTARIO
  CARGA_INVENTARIO: boolean;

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

/// / Funcion para reemplazar acentos tildes etc...
/// / By Drojo 2019-01-11

function GetODBCDriversList: TStrings;
var
  aStringList: TStringList;
  aRegistry: TRegistry;
Begin
  aStringList := TStringList.Create;
  aRegistry := TRegistry.Create;
  Result := TStringList.Create;

  with aRegistry do
  Begin
    RootKey := HKEY_LOCAL_MACHINE;
    OpenKey('Software\ODBC\ODBCINST.INI\ODBC Drivers', false);
    GetValueNames(aStringList);
  End;
  aRegistry.Free;
  aStringList.Sort;
  Result.AddStrings(aStringList);
  aStringList.Free;
end;

function GetDSNList(aDSN_TYPES: TDSN_Types; aDriverFilter: String): TStrings;
var
  aStringList: TStringList;

  aStrings1: TStrings;
  aStrings2: TStrings;
  aString: String;

  aRegistry: TRegistry;
  aInt: integer;
Begin
  aStringList := TStringList.Create;
  aStrings1 := TStringList.Create;
  aStrings2 := TStringList.Create;

  If dtUSER in aDSN_TYPES then
  Begin
    aRegistry := TRegistry.Create;
    With aRegistry do
    Begin
      RootKey := HKEY_CURRENT_USER;
      OpenKey('Software\ODBC\ODBC.INI\ODBC Data Sources', false);
      GetValueNames(aStrings1);
      for aInt := aStrings1.Count - 1 downto 0 do
      Begin
        aString := ReadString(aStrings1.Strings[aInt]);
        if ((Pos(aDriverFilter, aString) = 0) and (aDriverFilter = '')) then
          aStrings1.Delete(aInt);
      End;
    End;
    aRegistry.Free;
  end;

  If dtSYSTEM in aDSN_TYPES then
  Begin
    aRegistry := TRegistry.Create;
    With aRegistry do
    Begin
      RootKey := HKEY_LOCAL_MACHINE;
      OpenKey('Software\ODBC\ODBC.INI\ODBC Data Sources', false);
      GetValueNames(aStrings2);
      for aInt := aStrings2.Count - 1 downto 0 do
      Begin
        aString := ReadString(aStrings2.Strings[aInt]);
        if ((Pos(aDriverFilter, aString) = 0) and (aDriverFilter = '')) then
          aStrings2.Delete(aInt);
      End;
    End;
    aRegistry.Free;
  end;

  aStringList.AddStrings(aStrings1);
  aStrings1.Free;
  aStringList.AddStrings(aStrings2);
  aStrings2.Free;
  aStringList.Sort;
  Result := TStringList.Create;
  Result.Assign(aStringList);
end;

function QuitarAcentos(const cadena: string): string;
const
  CA = 'ÁÉÍÓÚÀÈÌÒÙÄËÏÖÜÂÊÎÔÛáéíóúàèìòùäëïöüâêîôûýÝ';
  CB = 'AEIOUAEIOUAEIOUAEIOUaeiouaeiouaeiouaeiouyY';
var
  Ch: char;
  L, P: integer;
  Source, Dest: PChar;
begin
  L := Length(cadena);
  SetLength(Result, L);
  Source := Pointer(cadena);
  Dest := Pointer(Result);
  while L <> 0 do
  begin
    Ch := Source^;
    P := Pos(Ch, CA);
    if P > 0 then
      Dest^ := CB[P]
    else
      Dest^ := Ch;
    Inc(Source);
    Inc(Dest);
    Dec(L);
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

function LogNotAjuste(squery, detalle: string): boolean;
Var
  ArchLog: textfile;
  NombreLog: String;
begin

  NombreLog := ExtractFilePath(ParamStr(0)) + 'LogNOTAAJUSTEPED.txt';
  AssignFile(ArchLog, NombreLog);
{$I-}
  append(ArchLog);
{$I+}
  if IOResult <> 0 then
    Rewrite(ArchLog);

  Writeln(ArchLog, DateToStr(Date) + ' - ' + TimeToStr(time));
  Writeln(ArchLog, detalle);

  Writeln(ArchLog, squery);

  Writeln(ArchLog,
    '--------------------------------------------------------------------------------------');
  CloseFile(ArchLog);
end;

function IIF(Expr1: boolean; Expr2, Expr3: Variant): Variant;
begin
  if Expr1 then
    Result := Expr2
  else
    Result := Expr3;
end;

function obteneriddocfolio(idtiporegistro, iddocumento: integer): string;
begin
  Result := '';
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.sql.Text :=
    'select ID_DOCUMENTO from folio_inventario where id_inventario=' +
    inttostr(iddocumento) + ' and ID_TIPO_REGISTRO=' + inttostr(idtiporegistro);
  ModuloBD.qSS_Query1.Open;

  if ModuloBD.qSS_Query1.RecordCount > 0 then
    Result := ModuloBD.qSS_Query1.FieldByName('ID_DOCUMENTO').AsString;

end;

function obtenernrofolio(idtiporegistro, iddocumento: integer): string;
begin
  Result := '';
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.sql.Text :=
    'select id_inventario,id_documento from folio_inventario where ID_DOCUMENTO='
    + inttostr(iddocumento) + ' and ID_TIPO_REGISTRO=' +
    inttostr(idtiporegistro);
  ModuloBD.qSS_Query1.Open;

  if ModuloBD.qSS_Query1.RecordCount > 0 then
    Result := ModuloBD.qSS_Query1.FieldByName('id_documento').AsString;

  // BY HSB modificado el 1/05/2022
  // Result := ModuloBD.qSS_Query1.FieldByName('id_inventario').AsString;

end;

function LogConsumoDirecto(squery, detalle: string): boolean;
Var
  ArchLog: textfile;
  NombreLog: String;
begin

  NombreLog := ExtractFilePath(ParamStr(0)) + 'LogCONSUMODIRECTO.txt';
  AssignFile(ArchLog, NombreLog);
{$I-}
  append(ArchLog);
{$I+}
  if IOResult <> 0 then
    Rewrite(ArchLog);

  Writeln(ArchLog, DateToStr(Date) + ' - ' + TimeToStr(time));
  Writeln(ArchLog, detalle);

  Writeln(ArchLog, squery);

  Writeln(ArchLog,
    '--------------------------------------------------------------------------------------');
  CloseFile(ArchLog);

end;

function Brush(Kind: byte; const s: string; n: byte): string;
var
  i, k: byte;
begin
  Result := s;
  Result := Trim(Result);
  Result := Copy(Result, 1, n);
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

function NombreDoctoElectronico(rut, Tipo, NUMFOLIO: string): string;
begin
  rut := AnsiRightStr('000000000' + rut, 9);
  Tipo := AnsiRightStr('000' + Tipo, 3);
  NUMFOLIO := AnsiRightStr('0000000000' + NUMFOLIO, 10);

  NombreDoctoElectronico := 'E' + rut + 'T' + Tipo + 'F' + NUMFOLIO;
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
    If ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      USAR_ULTPRECIO := true
    else
      USAR_ULTPRECIO := false;

  // ----------- PARAMETRO: USAR_INVENTARIO PARCIAL  -----------------
  s := 'Select valor FROM parametro WHERE codigo=12';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  If not ModuloBD.qSS.Eof then
    If ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      USAR_INVPARCIAL := true
    else
      USAR_INVPARCIAL := false;

  // ----------- PARAMETRO: ARQUEO_CAJA
  s := 'Select valor FROM parametro WHERE codigo=30';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  If not ModuloBD.qSS.Eof then
    If ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      ARQUEO_CAJA := true
    else
      ARQUEO_CAJA := false;

  // ----------- PARAMETRO: MULTIPLES_CAJAS
  s := 'Select valor FROM parametro WHERE codigo=57';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  If not ModuloBD.qSS.Eof then
    If ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      MULTIPLES_CAJAS := true
    else
      MULTIPLES_CAJAS := false;

  // ----------- PARAMETRO: MESES_DETMOVART
  s := 'Select valor FROM parametro WHERE codigo=39';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  If not ModuloBD.qSS.Eof then
    MESES_DETMOVART := ModuloBD.qSS.FieldByName('valor').asinteger
  else
    MESES_DETMOVART := 5;

  // ----------- PARAMETRO: USA BALANZA
  s := 'SELECT valor FROM parametro WHERE codigo=38';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  If not ModuloBD.qSS.Eof then
    If ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      USA_BALANZA := true
    else
      USA_BALANZA := false;

  // ----------- PARAMETRO: USA_BODEGA_COMPRA
  s := 'SELECT valor FROM parametro WHERE codigo=44';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  If not ModuloBD.qSS.Eof then
    If ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      USA_BODEGA_COMPRA := true
    else
      USA_BODEGA_COMPRA := false;

  // -----------PARAMETROS DECIMALES
  s := 'select valor from parametro where codigo = 46';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  CANTIDAD_DECIMALES := 2; // ModuloBD.qSS.FieldByName('valor').asinteger;

  s := 'select valor from parametro where codigo = 47';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  COSTO_DECIMALES := 2; // ModuloBD.qSS.FieldByName('valor').asinteger;

  s := 'select valor from parametro where codigo = 48';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  PORCENTAJE_DECIMALES := 2; // ModuloBD.qSS.FieldByName('valor').asinteger;
  // -------------------------------

  // Parametro Modifica PrecioUnit en Facturas
  s := 'SELECT valor FROM parametro WHERE codigo=52';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  If not ModuloBD.qSS.Eof then
    If ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      CAMBIA_PRECIO := false
    else
      CAMBIA_PRECIO := true;
  // -----------------------------------------

  // Parametro Cierre Simple de Cierre Diario/Turno
  s := 'SELECT valor FROM parametro WHERE codigo=58';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  If not ModuloBD.qSS.Eof then
    If ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      CIERRE_SIMPLE := true
    else
      CIERRE_SIMPLE := false;
  // -----------------------------------------

  // Parametro mantiene el PRECIO como CPP, cuando el stock es negativo
  MANTIENE_PRECIO_CPP := false;
  s := 'SELECT valor FROM parametro WHERE codigo=59';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  If not ModuloBD.qSS.Eof then
    If ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      MANTIENE_PRECIO_CPP := true
    else
      MANTIENE_PRECIO_CPP := false;
  // -----------------------------------------

  // Parametro mantiene el ULTPRECIO para imprimir las GUIAS ke se generen en las TRANSFERENCIAS
  ULTPRECIOGUIATRANSFERENCIA := false;
  s := 'SELECT valor FROM parametro WHERE codigo=61';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  If not ModuloBD.qSS.Eof then
    If ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      ULTPRECIOGUIATRANSFERENCIA := true
    else
      ULTPRECIOGUIATRANSFERENCIA := false;
  // -----------------------------------------

  // Parametro USA WEBSERVICE
  USA_WEBSERVICE := false;
  s := 'SELECT valor FROM parametro WHERE codigo=100';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  If not ModuloBD.qSS.Eof then
    If ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      USA_WEBSERVICE := false
    else
      USA_WEBSERVICE := false;
  // -----------------------------------------

  // Parametro USA_SINCRONIZADOR
  USA_SINCRONIZADOR := false;
  s := 'SELECT valor FROM parametro WHERE codigo=66';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  If not ModuloBD.qSS.Eof then
    If ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      USA_SINCRONIZADOR := true
    else
      USA_SINCRONIZADOR := false;
  // -----------------------------------------

  // Parametro USA_BODEGA_EXTERNA
  USA_BODEGA_EXTERNA := false;
  s := 'SELECT valor FROM parametro WHERE codigo=75';
  PQueryADO(ModuloBD.qSS, s, 'o', 'SetParametros');
  If not ModuloBD.qSS.Eof then
    If ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      USA_BODEGA_EXTERNA := true
    else
      USA_BODEGA_EXTERNA := false;
  // -----------------------------------------

  // USA BIOMETRICO PARA EASYPOS
  s := 'select valor from parametro where codigo=95';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 95:USA_BIOMETRICO');
  try
    if ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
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
    if ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
    begin
      CREACION_ARTICULOS_DOC := true;
    end
    else
      CREACION_ARTICULOS_DOC := false;
  except
    CREACION_ARTICULOS_DOC := false;
  end;

  s := 'select valor from parametro where codigo=191';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 191:Flete en articulos');
  try
    if ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
    begin
      USA_FLETE := true;
    end
    else
      USA_FLETE := false;
  except
    USA_FLETE := false;
  end;

  s := 'select valor from parametro where codigo=196';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 196:Producto sin receta');
  try
    if ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      ALARMA_PRODUCTO_RECETA := true
    else
      ALARMA_PRODUCTO_RECETA := false;
  except
    ALARMA_PRODUCTO_RECETA := false;

  end;

  s := 'select valor from parametro where codigo=197';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 197:Stock Produccion');
  try
    if ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      ALARMA_STOCK_PRODUCCION := true
    else
      ALARMA_STOCK_PRODUCCION := false;
  except
    ALARMA_STOCK_PRODUCCION := false;

  end;

  s := 'select valor from parametro where codigo=198';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 198:Stock Consumo Directo');
  try
    if ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      ALARMA_STOCK_CD := true
    else
      ALARMA_STOCK_CD := false;
  except
    ALARMA_STOCK_CD := false;

  end;
  /// /// DESHABILITA INVENTARIO
  s := 'select valor from parametro where codigo=207';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 207:Usa Licencia de inventario');
  try
    if ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      HABILITA_INVENTARIO := true
    else
      HABILITA_INVENTARIO := false;
  except
    HABILITA_INVENTARIO := false;
  end;

  s := 'select valor from parametro where codigo=217';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 217:USA_PAUSA');
  if ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
    USA_PAUSA_INVENTARIO := true
  else
    USA_PAUSA_INVENTARIO := false;

  s := 'select valor from parametro where codigo=224';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 224:COSTOS EN LOS PRODUCTOS');
  if ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
    USA_COSTO_PRODUCTO := true
  else
    USA_COSTO_PRODUCTO := false;
  // Parametro Habilita Columna Descuento en Tabla Producto
  s := 'select valor from parametro where codigo=227';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 227:DESC EN LOS PRODUCTOS');
  if ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
    USA_DESCTO := true
  else
    USA_DESCTO := false;

  // Usa fecha de vecimiento

  s := 'select valor from parametro where codigo=238';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 238: Usa Fecha Vencimiento');
  try
    if ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      USA_FECHA_VENCIMIENTO := true
    else
      USA_FECHA_VENCIMIENTO := false;
  except
    USA_FECHA_VENCIMIENTO := false;
  end;

  // Usa desperdicio en articulos
  s := 'select valor from parametro where codigo=239';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 239: Usa Desperdicio Articulo');
  try
    if ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      USA_DESPERDICIO := true
    else
      USA_DESPERDICIO := false;
  except
    USA_DESPERDICIO := false;
  end;

  s := 'select valor from parametro where codigo=241';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 241: Carga Inventario');
  try
    if ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      CARGA_INVENTARIO := true
    else
      CARGA_INVENTARIO := false;
  except
    CARGA_INVENTARIO := false;
  end;

  s := 'select valor from parametro where codigo=243';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 243: Carga Inventario');
  try
    if ModuloBD.qSS.FieldByName('valor').asinteger = 1 then
      USA_EDICION_ARTICULO := true
    else
      USA_EDICION_ARTICULO := false;
  except
    USA_EDICION_ARTICULO := false;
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

  ModuloBD.qSS3.sql.clear;
  ModuloBD.qSS3.sql.add('select BD,costeo,nservidor from conf_sistema');
  ModuloBD.qSS3.Open;

  if ModuloBD.qSS3.FieldByName('costeo').AsString = '' then
  begin
    s := 'update conf_sistema set costeo=2';
    PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizo costeo');
  end;

  ModuloBD.qSS3.sql.clear;
  ModuloBD.qSS3.sql.add('select BD,costeo,nservidor from conf_sistema');
  ModuloBD.qSS3.Open;
  if (ModuloBD.qSS3.FieldByName('costeo').asinteger = cpp) then
    TIPOCOSTEO := cpp
  ELSE if (ModuloBD.qSS3.FieldByName('costeo').asinteger = CPM) then
    TIPOCOSTEO := cpp
  else
    TIPOCOSTEO := cpp;

  MotorBD := BDMYSQL;
  VSDFBD := 'YYYY-MM-DD';
  VSDFRPT := 'DD/MM/YYYY';
  FormatSettings.DateSeparator := '-';
  FormatSettings.ShortDateFormat := VSDFBD;

  if (ModuloBD.qSS3.FieldByName('nservidor').AsString <> '') then
    NSERVIDOR := ModuloBD.qSS3.FieldByName('nservidor').AsString
  else
    NSERVIDOR := 'SERVER';

  s := 'Select iva from conf_sistema ';
  PQueryADO(ModuloBD.qSS, s, 'o', 'ActualizaBD');
  gIVA := ModuloBD.qSS.FieldByName('iva').asFloat;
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

  // OBTIENE EL NOMBRE DEL SERVIDOR: PARA LECTORES BIOMETRICOS
  s := 'select valor_str from parametro where codigo=2';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 2:NOMBRE_SERVIDOR');
  NOMBRE_SERVIDOR := ModuloBD.qSS.FieldByName('valor_str').AsString;
  ConnectionString := 'Driver={MySQL ODBC 3.51 Driver};Server=' +
    NOMBRE_SERVIDOR
  // +';Database=BDPOS;USER=ODBC@localhost;PASSWORD=apolo532meth;Option=3';
    + ';Database=BDPOS;USER=ODBC@localhost;PASSWORD=Cr0n0s1163meth;Option=3';
  // ---------------------------------------------------------------------------------------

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

Function FnActualizaStockDespuesDeRecalculo(id_articulo: integer;
  SReal: real): real;
Var
  s, id_bodega: string;
  Stock_Final: real;
begin
  s := 'select id_bodega from bodega where merma=1';
  PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando bodega de MERMAS');
  id_bodega := ModuloBD.qSS3.FieldByName('id_bodega').AsString;
  if id_bodega <> '' then
    s := 'select sum(cantidad) as total from stock_bodega ' +
      ' where id_bodega <> ' + id_bodega + ' and id_articulo = ' +
      inttostr(id_articulo)
  else
    s := 'select sum(cantidad) as total from stock_bodega ' +
      ' where id_articulo = ' + inttostr(id_articulo);

  PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando stock bodega');
  Stock_Final := ModuloBD.qSS3.FieldByName('total').asFloat - SReal;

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

{
  AQUI VA LA MIGRACION A SQL SERVER
  21/10/2020
}

Function StockOculto2022(id_articulo: integer): real;
var
  fenstock, enstockant: real;
  s: string;
begin
  s :=
    'select id_detmovart,	id_articulo,	id_mov,	cant,	mov,	saldo,	enstock,	id_bodega,	borigen,	bdestino from detmovart '
    + 'where id_articulo = ' + inttostr(id_articulo) + ' and CHARINDEX(' +
    QuotedStr('[E]') + ', borigen) = 0 ' + ' and CHARINDEX(' + QuotedStr('[R]')
    + ', borigen) = 0 ' + ' order by id_mov';
  PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando SotckOculto 2022');

  ModuloBD.qSS3.First;
  while not ModuloBD.qSS3.Eof do
  begin

    enstockant := ModuloBD.qSS3.FieldByName('enstock').asFloat;

    enstockant := enstockant + (ModuloBD.qSS3.FieldByName('cant').asFloat *
      ModuloBD.qSS3.FieldByName('mov').asinteger);
    ModuloBD.qSS3.Next;
  end;

  Result := enstockant;
end;

Function StockOculto(id_articulo: integer): real;
var
  s, stock_oculto1, stock_oculto2: string;
begin
  s := 'select top 1 stock_total_oculto, stock_total_oculto2 from detmovart ' +
    'where id_articulo = ' + inttostr(id_articulo) +
    ' and (stock_total_oculto is not null or stock_total_oculto2 is not null) '
    + ' order by id_detmovart desc';
  PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando SotckOculto');
  stock_oculto1 := ModuloBD.qSS3.FieldByName('stock_total_oculto').AsString;
  stock_oculto2 := ModuloBD.qSS3.FieldByName('stock_total_oculto2').AsString;

  if stock_oculto1 = '' then
    stock_oculto1 := '0';

  if stock_oculto2 = '' then
    Result := StrToFloat(stock_oculto1)
  else
    Result := StrToFloat(stock_oculto2);
end;

// ***********************************************************************
// Funcion CalculaCPP: Entrega el CPP para el primer Ingreso
// Funcion diseñada para el proceso de Reformulación del CPP
Function CalculaCPP(id_articulo: integer; cant, punit: real): real;
Var
  s: string;
  TotalSaldoAnt, CostoAnterior, Im2, cpp: real;
begin

  TotalSaldoAnt := FnSaldoArt(id_articulo);
  CostoAnterior := FnCostoActualArt(id_articulo);
  s := 'select impuesto2 from articulo where id_articulo= ' +
    inttostr(id_articulo);
  PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando Imp2');
  Imp2 := (ModuloBD.qSS3.FieldByName('impuesto2').asFloat / 100) + 1;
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
Function CostoAnteriorArtElaborado(id_mov, id_receta,
  id_articulo: integer): real;
var
  s, UltimoIdMov, IdReceta, IdSubReceta: string;
  i, j, ArtIngrediente: integer;
  HuboCambios: boolean;
  CostoAnterior, CantReceta, recetaxinv, CantFinal: real;
  Porciones: real;
begin

  UltimoIdMov := inttostr(id_mov);
  IdReceta := inttostr(id_receta);

  // Consulto por los ingredientes del Elaborado para ese Mov
  s := 'select id_articulo,costounit,cpp_recalculado,cpp_recalculado2 from ' +
    'detmovart where id_mov=' + UltimoIdMov + ' and mov=-1';
  PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando ingredientes del Art.Elaborados');
  i := 0;
  HuboCambios := false;
  While Not ModuloBD.qSS3.Eof do
  begin
    if ModuloBD.qSS3.FieldByName('cpp_recalculado2').AsString <> '' then
    begin
      ACTUALIZA_ELABORADOS[i].id_articulo :=
        ModuloBD.qSS3.FieldByName('id_articulo').asinteger;
      ACTUALIZA_ELABORADOS[i].cpp_actual := ModuloBD.qSS3.FieldByName
        ('cpp_recalculado2').asFloat;
      HuboCambios := true;
    end
    else if ModuloBD.qSS3.FieldByName('cpp_recalculado').AsString <> '' then
    begin
      ACTUALIZA_ELABORADOS[i].id_articulo :=
        ModuloBD.qSS3.FieldByName('id_articulo').asinteger;
      ACTUALIZA_ELABORADOS[i].cpp_actual := ModuloBD.qSS3.FieldByName
        ('cpp_recalculado').asFloat;
      HuboCambios := true;
    end
    else
    begin
      ACTUALIZA_ELABORADOS[i].id_articulo :=
        ModuloBD.qSS3.FieldByName('id_articulo').asinteger;
      ACTUALIZA_ELABORADOS[i].cpp_actual := ModuloBD.qSS3.FieldByName
        ('costounit').asFloat;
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
      ArtIngrediente := ModuloBD.qSS3.FieldByName('id_articulo').asinteger;
      CantReceta := ModuloBD.qSS3.FieldByName('cantidad').asFloat;
      recetaxinv := ModuloBD.qSS3.FieldByName('recetaxinv').asFloat;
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
      CantReceta := ModuloBD.qSS3.FieldByName('cantidad').asFloat;
      IdSubReceta := ModuloBD.qSS3.FieldByName('id_subreceta').AsString;

      s := 'select sr.porciones, sri.id_articulo, sri.cantidad, c.recetaxinv ' +
        ' from subreceta sr, subreceta_ingrediente sri, conversion_unid c ' +
        ' where sr.id_subreceta=' + IdSubReceta +
        ' and sr.id_subreceta=sri.id_subreceta and sri.id_articulo=c.id_articulo';
      PQueryADO(ModuloBD.qSS2, s, 'o',
        'Buscando ingredientes subreceta y conversiones del elaborado');
      While Not ModuloBD.qSS2.Eof do
      begin
        CantFinal := CantReceta * ModuloBD.qSS2.FieldByName('cantidad').asFloat;
        ArtIngrediente := ModuloBD.qSS2.FieldByName('id_articulo').asinteger;
        recetaxinv := ModuloBD.qSS2.FieldByName('recetaxinv').asFloat;
        Porciones := ModuloBD.qSS2.FieldByName('porciones').asFloat;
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
Function CalculaCPPElaborado(id_articulo: integer; cant, punit: real): real;
Var
  s: string;
  TotalSaldoAnt, CostoAnterior, Im2, cpp, CantReceta: real;
  i, j, ArtIngrediente, UltimoIdMov, IdReceta: integer;
  HuboCambios: boolean;
begin
  // Obtengo el Ultimo IdMov del articulo elaborado
  s := 'select top 1 id_mov from detmovart where id_articulo=' +
    inttostr(id_articulo) + ' and id_tipo=21 order by id_mov desc ';
  PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando ultimo IdMov del elaborado');
  UltimoIdMov := ModuloBD.qSS3.FieldByName('id_mov').asinteger;

  // Busco IdReceta del Elaborado
  s := 'select id_receta from articulo where id_articulo=' +
    inttostr(id_articulo);
  PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando ultimo IdMov del elaborado');
  IdReceta := ModuloBD.qSS3.FieldByName('id_receta').asinteger;

  CostoAnterior := CostoAnteriorArtElaborado(UltimoIdMov, IdReceta,
    id_articulo);

  TotalSaldoAnt := FnSaldoArt(id_articulo);
  s := 'select impuesto2 from articulo where id_articulo= ' +
    inttostr(id_articulo);
  PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando Imp2');
  Imp2 := (ModuloBD.qSS3.FieldByName('impuesto2').asFloat / 100) + 1;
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
Function VerificaNotaAjuste(id_articulo: integer; id_mov: integer): boolean;
var
  s: string;
begin
  s := 'select DM.id_mov from detmovart DM, movart M  ' + 'where DM.id_mov>' +
    inttostr(id_mov) + ' and DM.id_articulo=' + inttostr(id_articulo) +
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
Function RecalculaElaboradosCPP(id_articulo: integer; id_mov: integer): real;
Var
  s, Id_DetMovArt, Id_MovLinea: string;
  TipoMov, mov, IdReceta: integer;
  ExisteRecalculoAnterior: boolean;
  Id_FacturaNC, Id_Fact, EsMerma: string;
begin
  if VerificaNotaAjuste(id_articulo, id_mov) then
  begin
    s := 'select top 1  costounit from detmovart where id_mov > ' +
      inttostr(id_mov) + ' and id_articulo=' + inttostr(id_articulo) +
      ' order by id_detmovart desc';
    PQueryADO(ModuloBD.qSS3, s, 'o', 'CPP ajustado por N.AJUSTE');
    CPPRecalculado := ModuloBD.qSS3.FieldByName('costounit').asFloat;

    s := 'update detmovart set cpp_recalculado=' +
      Format('%12.2f', [CPPRecalculado]) + ' where id_mov > ' + inttostr(id_mov)
      + ' and id_articulo=' + inttostr(id_articulo);
    PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualizando CPP Recalculado');
  end
  else
  begin
    s := 'select DM.cant,DM.enstock,M.tipo,DM.mov,DM.cpp_recalculado,' +
      ' DM.cpp_recalculado2,DM.stock_total_oculto,DM.stock_total_oculto2 from '
      + ' detmovart DM, movart M ' + ' where DM.id_mov=' + inttostr(id_mov) +
      ' and DM.id_articulo=' + inttostr(id_articulo) +
      ' and DM.id_mov=M.id_mov';
    PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando Cpp anterior');
    CantComprada := ModuloBD.qSS2.FieldByName('cant').asFloat;
    TipoMov := ModuloBD.qSS2.FieldByName('tipo').asinteger;
    mov := ModuloBD.qSS2.FieldByName('mov').asinteger;

    // Busco IdReceta del Elaborado
    s := 'select id_receta from articulo where id_articulo=' +
      inttostr(id_articulo);
    PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando ultimo IdMov del elaborado');
    IdReceta := ModuloBD.qSS3.FieldByName('id_receta').asinteger;
    // --

    StockAntes := ModuloBD.qSS2.FieldByName('enstock').asFloat - CantComprada;
    UltimoCPP := CostoAnteriorArtElaborado(id_mov, IdReceta, id_articulo);

    if ModuloBD.qSS2.FieldByName('cpp_recalculado').AsString = '' then
    begin
      s := 'update detmovart set cpp_recalculado = ' +
        Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto = ' +
        Format('%12.2f', [StockAntes]) + ',' +
        'borigen=concat(''[E]-'',borigen)' + ' where id_mov = ' +
        inttostr(id_mov) + ' and id_articulo = ' + inttostr(id_articulo);
      PQueryADO(ModuloBD.qSS2, s, 'e', 'Actualizando CPP y STOCK ocultos');
    end
    else
    begin
      if ModuloBD.qSS2.FieldByName('cpp_recalculado2').AsString = '' then
      begin
        StockAntes := ModuloBD.qSS2.FieldByName('stock_total_oculto').asFloat -
          CantComprada;

        s := 'update detmovart set cpp_recalculado2 = ' +
          Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto2 = ' +
          Format('%12.2f', [StockAntes]) + ',' +
          'borigen=concat(''[E]-'',borigen)' + ' where id_mov = ' +
          inttostr(id_mov) + ' and id_articulo = ' + inttostr(id_articulo);
        PQueryADO(ModuloBD.qSS2, s, 'e', 'Actualizando CPP y STOCK ocultos');

        s := 'update detmovart set cpp_recalculado = ' +
          Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto = ' +
          Format('%12.2f', [StockAntes]) + ' where id_mov = ' + inttostr(id_mov)
          + ' and id_articulo = ' + inttostr(id_articulo);
        PQueryADO(ModuloBD.qSS2, s, 'e', 'Actualizando CPP y STOCK ocultos');

      end
      else
      begin
        UltimoCPP := ModuloBD.qSS2.FieldByName('cpp_recalculado2').asFloat;
        StockAntes := ModuloBD.qSS2.FieldByName('stock_total_oculto2').asFloat;
      end;
    end;

    s := 'select DM.id_detmovart,DM.id_mov,DM.preciounit,DM.cant,DM.enstock,' +
      ' DM.mov,DM.costounit,M.tipo,A.impuesto2,DM.cpp_recalculado,' +
      ' DM.cpp_recalculado2, DM.stock_total_oculto,DM.stock_total_oculto2' +
      ' from detmovart DM, movart M, articulo A ' + ' where DM.id_mov>' +
      inttostr(id_mov) + ' and DM.id_articulo=' + inttostr(id_articulo) +
      ' and DM.id_mov=M.id_mov and DM.id_articulo=A.id_articulo ' +
      ' and DM.borigen not like ''[E]%'' order by DM.id_detmovart';
    PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando Cpp anterior');

    StockRecalculado := StockAntes;
    CPPRecalculado := UltimoCPP;
    while not ModuloBD.qSS2.Eof do
    begin
      Id_DetMovArt := ModuloBD.qSS2.FieldByName('id_detmovart').AsString;
      TipoMov := ModuloBD.qSS2.FieldByName('tipo').asinteger;
      PrecioUnitario := ModuloBD.qSS2.FieldByName('preciounit').asFloat;
      cantidad := ModuloBD.qSS2.FieldByName('cant').asFloat;
      TotalStock := ModuloBD.qSS2.FieldByName('enstock').asFloat;
      mov := ModuloBD.qSS2.FieldByName('mov').asinteger;
      CPPSinRecalculo := ModuloBD.qSS2.FieldByName('costounit').asFloat;
      Imp2 := (ModuloBD.qSS2.FieldByName('impuesto2').asFloat / 100) + 1;
      Id_MovLinea := ModuloBD.qSS2.FieldByName('id_mov').AsString;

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
            EsMerma := ModuloBD.qSS.FieldByName('merma').AsString;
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
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando IDFACTURA desde NC');
            Id_FacturaNC := ModuloBD.qSS.FieldByName('id_factura').AsString;

            s := 'select id_factura from factura where id_mov = ' +
              inttostr(id_mov);
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando FACTURA para la NC');
            Id_Fact := ModuloBD.qSS.FieldByName('id_factura').AsString;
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
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando IDFACTURA desde NC');
            Id_FacturaNC := ModuloBD.qSS.FieldByName('id_factura').AsString;

            s := 'select id_factura from factura where id_mov = ' +
              inttostr(id_mov);
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando FACTURA para la NC');
            Id_Fact := ModuloBD.qSS.FieldByName('id_factura').AsString;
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
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando IDFACTURA desde ND');
            Id_FacturaNC := ModuloBD.qSS.FieldByName('id_factura').AsString;

            s := 'select id_factura from factura where id_mov = ' +
              inttostr(id_mov);
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando FACTURA para la ND');
            Id_Fact := ModuloBD.qSS.FieldByName('id_factura').AsString;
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
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando IDFACTURA desde NC');
            Id_FacturaNC := ModuloBD.qSS.FieldByName('id_factura').AsString;

            s := 'select id_factura from factura where id_mov = ' +
              inttostr(id_mov);
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando FACTURA para la NC');
            Id_Fact := ModuloBD.qSS.FieldByName('id_factura').AsString;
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
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando IDFACTURA desde NC');
            Id_FacturaNC := ModuloBD.qSS.FieldByName('id_factura').AsString;

            s := 'select id_factura from factura where id_mov = ' +
              inttostr(id_mov);
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando FACTURA para la NC');
            Id_Fact := ModuloBD.qSS.FieldByName('id_factura').AsString;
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
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando IDFACTURA desde ND');
            Id_FacturaNC := ModuloBD.qSS.FieldByName('id_factura').AsString;

            s := 'select id_factura from factura where id_mov = ' +
              inttostr(id_mov);
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando FACTURA para la ND');
            Id_Fact := ModuloBD.qSS.FieldByName('id_factura').AsString;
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

      if ModuloBD.qSS2.FieldByName('cpp_recalculado').AsString = '' then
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
Function RecalculaCPP(id_articulo: integer; id_mov: integer): real;
Var
  s, Id_DetMovArt, Id_MovLinea: string;
  TipoMov, mov: integer;
  ExisteRecalculoAnterior: boolean;
  Id_FacturaNC, Id_Fact, EsMerma: string;
begin
  if VerificaNotaAjuste(id_articulo, id_mov) then
  begin
    s := 'select top 1 costounit from detmovart where id_mov > ' +
      inttostr(id_mov) + ' and id_articulo=' + inttostr(id_articulo) +
      ' order by id_detmovart desc ';
    PQueryADO(ModuloBD.qSS3, s, 'o', 'CPP ajustado por N.AJUSTE');
    CPPRecalculado := ModuloBD.qSS3.FieldByName('costounit').asFloat;

    s := 'update detmovart set cpp_recalculado=' +
      Format('%12.2f', [CPPRecalculado]) + ' where id_mov > ' + inttostr(id_mov)
      + ' and id_articulo=' + inttostr(id_articulo);
    PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualizando CPP Recalculado');
  end
  else
  begin
    s := 'select DM.cant,DM.costounitant,DM.enstock,M.tipo,DM.mov,DM.cpp_recalculado,'
      + ' DM.cpp_recalculado2,DM.stock_total_oculto,DM.stock_total_oculto2 from '
      + ' detmovart DM, movart M ' + ' where DM.id_mov=' + inttostr(id_mov)
    // solo pa'probar en duro ID_MOV = 33419
      + ' and DM.id_articulo=' + inttostr(id_articulo) +
      ' and DM.id_mov=M.id_mov';
    PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando Cpp anterior');
    UltimoCPP := ModuloBD.qSS2.FieldByName('costounitant').asFloat;
    CantComprada := ModuloBD.qSS2.FieldByName('cant').asFloat;
    TipoMov := ModuloBD.qSS2.FieldByName('tipo').asinteger;
    mov := ModuloBD.qSS2.FieldByName('mov').asinteger;
    if (mov = -1) and ((TipoMov <> 2) and (TipoMov <> 6) and (TipoMov <> 7) and
      (TipoMov <> 11) and (TipoMov <> 5)) then
      StockAntes := ModuloBD.qSS2.FieldByName('enstock').asFloat + CantComprada
    else if (TipoMov = 2) or (TipoMov = 6) or (TipoMov = 7) then
      StockAntes := ModuloBD.qSS2.FieldByName('enstock').asFloat
    else
      StockAntes := ModuloBD.qSS2.FieldByName('enstock').asFloat - CantComprada;

    if ModuloBD.qSS2.FieldByName('cpp_recalculado').AsString = '' then
    begin
      // ShowMessage('no hay movimientos de recalculo');
      s := 'update detmovart set cpp_recalculado = ' +
        Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto = ' +
        Format('%12.2f', [StockAntes]) + ',' +
        'borigen=concat(''[E]-'',borigen)' + ' where id_mov = ' +
        inttostr(id_mov) + ' and id_articulo = ' + inttostr(id_articulo);
      PQueryADO(ModuloBD.qSS2, s, 'e', 'Actualizando CPP y STOCK ocultos');
    end
    else
    begin
      // ShowMessage('existen movimientos de recalculo');
      if ModuloBD.qSS2.FieldByName('cpp_recalculado2').AsString = '' then
      begin
        if (mov = -1) and ((TipoMov <> 2) and (TipoMov <> 6) and (TipoMov <> 7)
          and (TipoMov <> 11) and (TipoMov <> 5)) then
          StockAntes := ModuloBD.qSS2.FieldByName('stock_total_oculto').asFloat
            + CantComprada
        else if (TipoMov = 2) or (TipoMov = 6) or (TipoMov = 7) then
          StockAntes := ModuloBD.qSS2.FieldByName('stock_total_oculto').asFloat
        else
          StockAntes := ModuloBD.qSS2.FieldByName('stock_total_oculto').asFloat
            - CantComprada;

        s := 'select top 1 cpp_recalculado from detmovart where id_mov<' +
          inttostr(id_mov) + ' and id_articulo=' + inttostr(id_articulo) +
          ' order by id_mov desc ';
        PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando cpp_recalculado');
        UltimoCPP := ModuloBD.qSS2.FieldByName('cpp_recalculado').asFloat;

        s := 'update detmovart set cpp_recalculado2 = ' +
          Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto2 = ' +
          Format('%12.2f', [StockAntes]) + ',' +
          'borigen=concat(''[E]-'',borigen)' + ' where id_mov = ' +
          inttostr(id_mov) + ' and id_articulo = ' + inttostr(id_articulo);
        PQueryADO(ModuloBD.qSS2, s, 'e', 'Actualizando CPP y STOCK ocultos');

        // Se debera también actualizar el CPP1 --> CPP2; STOCK1 --> STOCK2
        s := 'update detmovart set cpp_recalculado = ' +
          Format('%12.2f', [UltimoCPP]) + ',' + 'stock_total_oculto = ' +
          Format('%12.2f', [StockAntes]) + ' where id_mov = ' + inttostr(id_mov)
          + ' and id_articulo = ' + inttostr(id_articulo);
        PQueryADO(ModuloBD.qSS2, s, 'e', 'Actualizando CPP y STOCK ocultos');
      end
      else
      begin
        UltimoCPP := ModuloBD.qSS2.FieldByName('cpp_recalculado2').asFloat;
        StockAntes := ModuloBD.qSS2.FieldByName('stock_total_oculto2').asFloat;
      end;
    end;

    s := 'select DM.id_detmovart,DM.id_mov,DM.preciounit,DM.cant,DM.enstock,' +
      ' DM.mov,DM.costounit,M.tipo,A.impuesto2,DM.cpp_recalculado,' +
      ' DM.cpp_recalculado2, DM.stock_total_oculto,DM.stock_total_oculto2' +
      ' from detmovart DM, movart M, articulo A ' + ' where DM.id_mov>' +
      inttostr(id_mov) + ' and DM.id_articulo=' + inttostr(id_articulo) +
      ' and DM.id_mov=M.id_mov and DM.id_articulo=A.id_articulo ' +
      ' and DM.borigen not like ''[E]%'' order by DM.id_detmovart';
    PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando Cpp anterior');

    StockRecalculado := StockAntes;
    CPPRecalculado := UltimoCPP;
    while not ModuloBD.qSS2.Eof do
    begin
      Id_DetMovArt := ModuloBD.qSS2.FieldByName('id_detmovart').AsString;
      TipoMov := ModuloBD.qSS2.FieldByName('tipo').asinteger;
      PrecioUnitario := ModuloBD.qSS2.FieldByName('preciounit').asFloat;
      cantidad := ModuloBD.qSS2.FieldByName('cant').asFloat;
      TotalStock := ModuloBD.qSS2.FieldByName('enstock').asFloat;
      mov := ModuloBD.qSS2.FieldByName('mov').asinteger;
      CPPSinRecalculo := ModuloBD.qSS2.FieldByName('costounit').asFloat;
      Imp2 := (ModuloBD.qSS2.FieldByName('impuesto2').asFloat / 100) + 1;
      Id_MovLinea := ModuloBD.qSS2.FieldByName('id_mov').AsString;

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
            EsMerma := ModuloBD.qSS.FieldByName('merma').AsString;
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
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando IDFACTURA desde NC');
            Id_FacturaNC := ModuloBD.qSS.FieldByName('id_factura').AsString;

            s := 'select id_factura from factura where id_mov = ' +
              inttostr(id_mov);
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando FACTURA para la NC');
            Id_Fact := ModuloBD.qSS.FieldByName('id_factura').AsString;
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
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando IDFACTURA desde NC');
            Id_FacturaNC := ModuloBD.qSS.FieldByName('id_factura').AsString;

            s := 'select id_factura from factura where id_mov = ' +
              inttostr(id_mov);
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando FACTURA para la NC');
            Id_Fact := ModuloBD.qSS.FieldByName('id_factura').AsString;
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
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando IDFACTURA desde ND');
            Id_FacturaNC := ModuloBD.qSS.FieldByName('id_factura').AsString;

            s := 'select id_factura from factura where id_mov = ' +
              inttostr(id_mov);
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando FACTURA para la ND');
            Id_Fact := ModuloBD.qSS.FieldByName('id_factura').AsString;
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
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando IDFACTURA desde NC');
            Id_FacturaNC := ModuloBD.qSS.FieldByName('id_factura').AsString;

            s := 'select id_factura from factura where id_mov = ' +
              inttostr(id_mov);
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando FACTURA para la NC');
            Id_Fact := ModuloBD.qSS.FieldByName('id_factura').AsString;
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
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando IDFACTURA desde NC');
            Id_FacturaNC := ModuloBD.qSS.FieldByName('id_factura').AsString;

            s := 'select id_factura from factura where id_mov = ' +
              inttostr(id_mov);
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando FACTURA para la NC');
            Id_Fact := ModuloBD.qSS.FieldByName('id_factura').AsString;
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
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando IDFACTURA desde ND');
            Id_FacturaNC := ModuloBD.qSS.FieldByName('id_factura').AsString;

            s := 'select id_factura from factura where id_mov = ' +
              inttostr(id_mov);
            PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando FACTURA para la ND');
            Id_Fact := ModuloBD.qSS.FieldByName('id_factura').AsString;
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

      if ModuloBD.qSS2.FieldByName('cpp_recalculado').AsString = '' then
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
Function FnExistenGuias: integer;
var
  s: string;
begin
  s := 'select count(id_guia) as cuantos from guia';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Guias');

  FnExistenGuias := ModuloBD.qSS.FieldByName('cuantos').asinteger;
end;

Function FnIdGuia: integer;
var
  s: string;
begin
  s := 'select max(id_guia) as maximo from guiahist';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Guias');

  FnIdGuia := ModuloBD.qSS.FieldByName('maximo').asinteger + 1;
end;

Function FnExistenProducciones: integer;
var
  s: string;
begin
  s := 'select count(id_produccion) as cuantos from produccion';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Producciones');

  FnExistenProducciones := ModuloBD.qSS.FieldByName('cuantos').asinteger;
end;

Function FnIdProduccion: integer;
var
  s: string;
begin
  s := 'select max(id_produccion) as maximo from produccion_hist';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Producciones');

  FnIdProduccion := ModuloBD.qSS.FieldByName('maximo').asinteger + 1;
end;

Function FnExistenNC: integer;
var
  s: string;
begin
  s := 'select count(id_notacredito) as cuantos from nota_credito';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Notas Credito');

  FnExistenNC := ModuloBD.qSS.FieldByName('cuantos').asinteger;
end;

// BY HSB
Function FnIdNC2: integer;
var
  s: string;
begin
  Result := 0;
  s := 'select IDENT_CURRENT(' + QuotedStr('nota_credito') + ') as lastid';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Notas Credito');

  Result := ModuloBD.qSS.FieldByName('lastid').asinteger + 1;

end;

Function FnIdNC3: integer;
var
  s: string;
begin
  Result := 0;
  s := 'select IDENT_CURRENT(' + QuotedStr('nota_credito') + ') as lastid';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Notas Credito');

  Result := ModuloBD.qSS.FieldByName('lastid').asinteger;

end;

Function FnIdNC: integer;
var
  s: string;
begin
  s := 'select max(id_notacredito) as maximo from nota_credito';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Notas Credito');

  if ModuloBD.qSS.FieldByName('maximo').asinteger = 0 then
  begin
    s := 'select max(id_notacredito) as maximo from nota_credito_hist';
    PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Notas Credito');
  end;

  FnIdNC := ModuloBD.qSS.FieldByName('maximo').asinteger + 1;
end;

Function FnExistenCD: integer;
var
  s: string;
begin
  s := 'select count(id_consumodirecto) as cuantos from consumo_directo';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Consumos Directos');

  FnExistenCD := ModuloBD.qSS.FieldByName('cuantos').asinteger;
end;

Function FnIdCD: integer;
var
  s: string;
begin
  s := 'select max(id_consumodirecto) as maximo from consumo_directo';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Consumos Directos');

  FnIdCD := ModuloBD.qSS.FieldByName('maximo').asinteger ;
end;

Function FnExistenTransferencias: integer;
var
  s: string;
begin
  s := 'select count(id_transferencia) as cuantos from transferencia';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Transferencias');

  FnExistenTransferencias := ModuloBD.qSS.FieldByName('cuantos').asinteger;
end;

Function FnIdTransferencia: integer;
var
  s: string;
begin
  s := 'select max(id_transferencia) as maximo from transferenciahist';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Transferencias');

  FnIdTransferencia := ModuloBD.qSS.FieldByName('maximo').asinteger + 1;

end;

Function FnExistenFacturas: integer;
var
  s: string;
begin
  s := 'select count(id_factura) as cuantos from factura';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Facturas');

  FnExistenFacturas := ModuloBD.qSS.FieldByName('cuantos').asinteger;
end;

Function FnIdFactura: integer;
var
  s: string;
begin
  s := 'select max(id_factura) as maximo from facturahist';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Facturas');

  FnIdFactura := ModuloBD.qSS.FieldByName('maximo').asinteger + 1;

end;
// **********************************************************************************************//

// Funcion a declarar en Shared del BackClientes
Function RoundN(X: Extended): Extended;
begin
  Result := Int(X) + Int(Frac(X) * 2);
end;
// ---------------------------------------------

Function MontoPalabras(TOT: real): String;
begin
  inwords.selectlocale(56, LANG_SPANISH);
  MontoPalabras := uppercase(inwords.number(round(TOT), genNeuter) + ' Pesos');
end;

Function AlinearTexto(alineacion, largo: integer; texto: string): string;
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

Function ImprimeDocto(id_cliente, id_docto, Ndoc, NRows, invitados, id_mesa,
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
      sql.clear;
      sql.add('select * from Clientes where id_cliente=' +
        inttostr(id_cliente));
      Open;
      Nombre := FieldByName('Nombre').AsString;
      direccion := FieldByName('Direccion').AsString;
      rut := FieldByName('rut').AsString + FieldByName('dv').AsString;
      if (Length(rut) < 9) then
        rut := '0' + rut;
      RutMask := TMaskEdit.Create(application);
      RutMask.Text := rut;
      RutMask.editMask := '99.999.999-C';
      giro := FieldByName('Actividad').AsString;
      comuna := FieldByName('Comuna').AsString;
      ciudad := FieldByName('Ciudad').AsString;
      telefono := FieldByName('Telefono_casa').AsString;
      Close;
    end
    else
      id_cliente := 0;

    // RECUPERO DATOS DE LA MESA
    sql.clear;
    sql.add('Select ndoc,creador from Mesa where id_mesa=' + inttostr(id_mesa));
    Open;

    if Trim(FieldByName('ndoc').AsString) = '' then
      nrodocto := 0
    else
      nrodocto := FieldByName('ndoc').asinteger;

    id_operador := FieldByName('creador').asinteger;
    Close;

    sql.clear;
    sql.add('Select nombre from operador where id_operador=' +
      inttostr(id_operador));
    Open;
    noperador := FieldByName('nombre').AsString;

    Neto := round(Consumo / ((100 + gIVA) / 100));
    iva := Consumo - Neto;

    // EXTRAER CONSUMO PARCILA DE ACUERDO A DOCUMENTO
    squery := 'select Sum(PrecioUnit*cantidad) as Neto from detalle_docto_cliente where id_mesa='
      + inttostr(id_mesa) + ' and id_tipoDocto=' + inttostr(id_docto) +
      ' and Ndoc=' + inttostr(Ndoc);
    PQueryADO(ModuloBD.qSS2, squery, 'o',
      'ImprimeDocto:seleccionando Neto parcial');
    if (ModuloBD.qSS2.FieldByName('Neto').AsString <> '') then
    begin
      Neto := ModuloBD.qSS2.FieldByName('Neto').asFloat;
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
    nlocal := ModuloBD.qSS3.FieldByName('nombre').AsString;
    ModuloBD.qSS3.Close;

    // NUMERO ITEMS
    ModuloBD.qSS2.sql.clear;
    ModuloBD.qSS2.sql.add('select x,y from campo_documento where id_documento='
      + inttostr(id_docto) + ' and tipo=''m''');
    ModuloBD.qSS2.Open;
    Nitems := ModuloBD.qSS2.FieldByName('x').asinteger;
    if (ModuloBD.qSS2.FieldByName('y').asinteger > 0) then
      AnchoGlosa := ModuloBD.qSS2.FieldByName('y').asinteger
    else
      AnchoGlosa := 20;

    ModuloBD.qSS.sql.clear;
    ModuloBD.qSS.sql.add
      ('select x,y,descripcion from campo_documento where (tipo=''1'') and id_documento='
      + inttostr(id_docto));
    ModuloBD.qSS.Open;

    // --------------------------------------------------------------------------------------------
    // IMPRESION DIRECTA AL PUERTO
    if (ModuloBD.qSS.FieldByName('x').AsString = '4') then
    begin
      puerto := ModuloBD.qSS.FieldByName('descripcion').AsString;
      If Trim(puerto) = '' then
        puerto := 'lpt1';

      ModuloBD.qSS.sql.clear;
      ModuloBD.qSS.sql.add
        ('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='
        + inttostr(id_docto) + ' order by y,x,tipo');
      ModuloBD.qSS.Open;

      ImprimeDirecto(puerto, chr(27) + chr(33));
      ImprimeDirecto(puerto, chr(27) + 'g');
      ImprimeDirecto(puerto, chr(13));

      while not ModuloBD.qSS.Eof do
      begin
        T := FieldByName('tipo').AsString;
        desc := FieldByName('Descripcion').AsString;
        dx := FieldByName('x').asinteger;
        dy := FieldByName('y').asinteger;
        w := FieldByName('w').asinteger;

        if T = '0' then
        begin
          ImprimeDirecto(puerto, chr(13) + chr(10));
          for i := 1 to w do
            ImprimeDirecto(puerto, chr(13) + chr(10));
        end;
        if T = '3' then
          ImprimeDirecto(puerto, AlinearTexto(0, w, TimeToStr(time))); // hora
        if T = '4' then
          ImprimeDirecto(puerto, AlinearTexto(0, w, noperador));
        // nombre operador
        if T = '5' then
          ImprimeDirecto(puerto, AlinearTexto(0, w, nlocal)); // nombre local
        if T = '6' then
        begin // tipo de pago
          squery := 'select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
            + ' and t.factor<>6 and t.factor<>5 and ' + ' f.id_mesa=' +
            inttostr(id_mesa);
          PQueryADO(ModuloBD.qSS3, squery, 'o',
            'ImprimeDocto:seleccionando Neto parcial');
          while not ModuloBD.qSS3.Eof do
          begin
            tp := ModuloBD.qSS3.FieldByName('tipo_pago').AsString;
            smonto := ModuloBD.qSS3.FieldByName('Monto').asFloat;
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
          ImprimeDirecto(puerto, AlinearTexto(0, w, inttostr(Nmesa)));
        if T = 'j' then
          ImprimeDirecto(puerto, AlinearTexto(0, w, ciudad));
        if T = 'k' then
          ImprimeDirecto(puerto, AlinearTexto(0, w, inttostr(nrodocto)));
        if T = 'o' then
          ImprimeDirecto(puerto, AlinearTexto(1, w, Format('%15m', [Consumo])));
        if T = 'q' then
          ImprimeDirecto(puerto, AlinearTexto(0, w, inttostr(id_mesa)));
        if T = 'r' then
          ImprimeDirecto(puerto, AlinearTexto(0, w, RutMask.Text));
        if T = 'v' then
          ImprimeDirecto(puerto, ' ');
        if T = 'w' then
          ImprimeDirecto(puerto, AlinearTexto(1, w,
            Format('%15m', [Consumo - round(Consumo / ((100 + gIVA) / 100))])));
        if T = 'n' then
          ImprimeDirecto(puerto, AlinearTexto(1, w, Format('%15m', [Neto])));
        if T = 'x' then
          ImprimeDirecto(puerto, AlinearTexto(0, w, desc));
        if T = 'z' then
          ImprimeDirecto(puerto, AlinearTexto(0, w, MontoPalabras(Consumo)));
        if T = 'l' then
        begin // GLOSA
          lines := 0;
          // X de Precio Unit
          xpu := -1;
          xtot := -1;
          xcant := -1;
          ModuloBD.qSS2.sql.clear;
          ModuloBD.qSS2.sql.add
            ('select x,y from campo_documento where id_documento=' +
            inttostr(id_docto) + ' and tipo=''p''');
          ModuloBD.qSS2.Open;
          if not ModuloBD.qSS2.Eof then
          begin
            xpu := ModuloBD.qSS2.FieldByName('x').asinteger * xx;
            Pneto := ModuloBD.qSS2.FieldByName('x').asinteger;
          end;
          ModuloBD.qSS2.Close;

          // X de Total
          ModuloBD.qSS2.sql.clear;
          ModuloBD.qSS2.sql.add
            ('select x from campo_documento where id_documento=' +
            inttostr(id_docto) + ' and tipo=''t''');
          ModuloBD.qSS2.Open;
          if not ModuloBD.qSS2.Eof then
          begin
            xtot := ModuloBD.qSS2.FieldByName('x').asinteger * xx;
          end;
          ModuloBD.qSS2.Close;

          // X CANTIDAD
          ModuloBD.qSS2.sql.clear;
          ModuloBD.qSS2.sql.add
            ('select x,w from campo_documento where id_documento=' +
            inttostr(id_docto) + ' and tipo=''a''');
          ModuloBD.qSS2.Open;
          if not ModuloBD.qSS2.Eof then
          begin
            xcant := ModuloBD.qSS2.FieldByName('x').asinteger * xx;
            wcant := ModuloBD.qSS2.FieldByName('w').asinteger;
          end;
          ModuloBD.qSS2.Close;
          squery := 'select * from detalle_docto_cliente where id_mesa=' +
            inttostr(id_mesa) + ' and id_tipoDocto=' + inttostr(id_docto) +
            ' and Ndoc=' + inttostr(Ndoc);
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
                  ImprimeDirecto(puerto, AlinearTexto(0, w, Comentario));
                  if (xpu <> -1) then
                    ImprimeDirecto(puerto,
                      AlinearTexto(1, w, Format('%15m',
                      [Consumo / invitados])));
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
              ModuloBD.qSS3.Close;
              ModuloBD.qSS3.sql.clear;
              ModuloBD.qSS3.sql.add
                ('select w from campo_documento where id_documento=' +
                inttostr(id_docto) + ' and tipo=''l''');
              ModuloBD.qSS3.Open;
              if not ModuloBD.qSS3.Eof then
              begin
                ancho := ModuloBD.qSS3.FieldByName('w').asinteger;
              end;
              ModuloBD.qSS3.Close;
              cantidad := ModuloBD.qSS2.FieldByName('cantidad').asFloat;
              desc_prod := Copy(ModuloBD.qSS2.FieldByName('desc_prod').AsString,
                0, ancho);
              // --------------------------
              if (Pneto >= 1) then
                punit := ModuloBD.qSS2.FieldByName('PrecioUnit').asFloat
              else
                punit := ModuloBD.qSS2.FieldByName('PrecioUnit').asFloat *
                  ((100 + gIVA) / 100);
              Case dx of
                1:
                  begin // ORDENAMIENTO CANT DESCP PRECIO TOTAL
                    ImprimeDirecto(puerto, StringOfChar(' ', wcant)); // margen
                    If (Frac(cantidad) <> 0) then
                      ImprimeDirecto(puerto, AlinearTexto(1, wcant,
                        Format('%6.2f ', [cantidad])))
                    else
                      ImprimeDirecto(puerto, AlinearTexto(1, wcant,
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
                        AlinearTexto(1, 9, Format('%15m', [punit * cantidad])));
                    ImprimeDirecto(puerto, chr(13) + chr(10));
                  end;
                2:
                  begin // ORDENAMIENTO DESCP CANT PRECIO TOTAL
                    ImprimeDirecto(puerto, StringOfChar(' ', wcant)); // margen
                    ImprimeDirecto(puerto,
                      AlinearTexto(0, w, Format('%-s', [desc_prod])));
                    ImprimeDirecto(puerto, ' ');
                    If (Frac(cantidad) <> 0) then
                      ImprimeDirecto(puerto, AlinearTexto(1, wcant,
                        Format('%6.2f ', [cantidad])))
                    else
                      ImprimeDirecto(puerto, AlinearTexto(1, wcant,
                        Format('%6.0f ', [cantidad])));
                    if (xpu <> -1) then
                    begin
                      ImprimeDirecto(puerto,
                        AlinearTexto(1, w, Format('%15m', [punit])));
                      ImprimeDirecto(puerto, ' ');
                    end;
                    if (xtot <> -1) then
                      ImprimeDirecto(puerto,
                        AlinearTexto(1, 9, Format('%15m', [punit * cantidad])));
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
    sql.clear;
    sql.add('select * from Tipo_docto where id_tipodocto=' +
      inttostr(id_docto));
    Open;
    PrinterName := '';
    k := 1;
    While (k <= Length(FieldByName('Documento').AsString)) and
      (FieldByName('Documento').AsString[k] <> '-') do
    begin
      PrinterName := PrinterName + FieldByName('Documento').AsString[k];
      k := k + 1;
    end;
    Close;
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

    ModuloBD.qSS.sql.clear;
    ModuloBD.qSS.sql.add
      ('select x,y,descripcion from campo_documento where (tipo=''1'') and id_documento='
      + inttostr(id_docto));
    ModuloBD.qSS.Open;

    // IMPRESION DIRECTA O CON DRIVER
    if (NOT ModuloBD.qSS.Eof) then
    begin
      // LPT1 X='' o X=1
      if (ModuloBD.qSS.FieldByName('y').AsString <> '') then
        h := ModuloBD.qSS.FieldByName('y').asinteger
      else
        h := 10;
      // VIA DRIVER CONSTRUYENDO STRINGS
      if (ModuloBD.qSS.FieldByName('x').AsString = '2') then
      begin
        ModuloBD.qSS3.sql.clear;
        ModuloBD.qSS3.sql.add
          ('select y from campo_documento where (tipo=''1'') and id_documento='
          + inttostr(id_docto));
        ModuloBD.qSS3.Open;
        h := 10;
        if (not ModuloBD.qSS3.Eof) then
          if (ModuloBD.qSS3.FieldByName('y').AsString <> '') then
            h := ModuloBD.qSS3.FieldByName('y').asinteger;
        // RECUPERO DATOS X,Y DE DOCUMENTO
        sql.clear;
        sql.add('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='
          + inttostr(id_docto) + ' order by y,x,tipo');
        Open;
        ModuloBD.qSS2.Close;
        Printer.BeginDoc;
        Printer.canvas.font.size := 10;
        Printer.canvas.font.name := Printer.fonts[0];
        Pidx := 0;
        while not Eof do
        begin
          T := FieldByName('tipo').AsString;
          desc := FieldByName('Descripcion').AsString;
          dx := FieldByName('x').asinteger;
          dy := FieldByName('y').asinteger;
          w := FieldByName('w').asinteger;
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
            vStr := vStr + LBrush(TimeToStr(time), w);
          if T = '4' then
            vStr := vStr + LBrush(noperador, w);
          if T = '5' then
            vStr := vStr + LBrush(nlocal, w);
          if T = '6' then
          begin // tipo de pago
            squery := 'select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
              + ' and t.factor<>6 and t.factor<>5 and ' + ' f.id_mesa=' +
              inttostr(id_mesa);
            PQueryADO(ModuloBD.qSS3, squery, 'o',
              'ImprimeDocto:seleccionando Neto parcial');
            while not ModuloBD.qSS3.Eof do
            begin
              tp := ModuloBD.qSS3.FieldByName('tipo_pago').AsString;
              smonto := ModuloBD.qSS3.FieldByName('Monto').asFloat;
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
            vStr := vStr + LBrush(inttostr(Nmesa), w);
          if T = 'j' then
            vStr := vStr + LBrush(ciudad, w);
          if T = 'k' then
            vStr := vStr + LBrush(inttostr(nrodocto), w);
          if T = 'o' then
            vStr := vStr + RBrush(Format('%15m', [Consumo]), w);
          if T = 'q' then
            vStr := vStr + LBrush(inttostr(id_mesa), w);
          if T = 'r' then
            vStr := vStr + LBrush(RutMask.Text, w);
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
            ModuloBD.qSS2.sql.clear;
            ModuloBD.qSS2.sql.add
              ('select x,y from campo_documento where id_documento=' +
              inttostr(id_docto) + ' and tipo=''p''');
            ModuloBD.qSS2.Open;
            if not ModuloBD.qSS2.Eof then
            begin
              xpu := ModuloBD.qSS2.FieldByName('x').asinteger * xx;
              Pneto := ModuloBD.qSS2.FieldByName('x').asinteger;
            end;
            ModuloBD.qSS2.Close;

            // X de Total
            ModuloBD.qSS2.sql.clear;
            ModuloBD.qSS2.sql.add
              ('select x from campo_documento where id_documento=' +
              inttostr(id_docto) + ' and tipo=''t''');
            ModuloBD.qSS2.Open;
            if not ModuloBD.qSS2.Eof then
            begin
              xtot := ModuloBD.qSS2.FieldByName('x').asinteger * xx;
            end;
            ModuloBD.qSS2.Close;

            // X CANTIDAD
            ModuloBD.qSS2.sql.clear;
            ModuloBD.qSS2.sql.add
              ('select x,w from campo_documento where id_documento=' +
              inttostr(id_docto) + ' and tipo=''a''');
            ModuloBD.qSS2.Open;
            if not ModuloBD.qSS2.Eof then
            begin
              xcant := ModuloBD.qSS2.FieldByName('x').asinteger * xx;
              wcant := ModuloBD.qSS2.FieldByName('w').asinteger;
            end;
            ModuloBD.qSS2.Close;
            squery := 'select * from detalle_docto_cliente where id_mesa=' +
              inttostr(id_mesa) + ' and id_tipoDocto=' + inttostr(id_docto) +
              ' and Ndoc=' + inttostr(Ndoc);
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
                        RBrush(Format('%15m', [Consumo / invitados]), w);
                    if (xtot <> -1) then
                      vStr := vStr + RBrush(Format('%15m', [Consumo]), w);
                    Printer.canvas.TextOut(0, Pidx, vStr);
                    Printer.canvas.TextOut(0, Pidx, chr($96) + chr($97));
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
                cantidad := ModuloBD.qSS2.FieldByName('cantidad').asFloat;
                desc_prod := ModuloBD.qSS2.FieldByName('desc_prod').AsString;
                if (Pneto >= 1) then
                  punit := ModuloBD.qSS2.FieldByName('PrecioUnit').asFloat
                else
                  punit := ModuloBD.qSS2.FieldByName('PrecioUnit').asFloat *
                    ((100 + gIVA) / 100);
                Case dx of
                  1:
                    begin // ORDENAMIENTO CANT DESCP PRECIO TOTAL
                      If (Frac(cantidad) <> 0) then
                        vStr := vStr +
                          RBrush(Format('%6.2f ', [cantidad]), wcant)
                      else
                        vStr := vStr +
                          RBrush(Format('%6.0f ', [cantidad]), wcant);
                      vStr := vStr + '  ';
                      vStr := vStr + LBrush(Format('%-s', [desc_prod]), w);
                      if (xpu <> -1) then
                      begin
                        vStr := vStr + RBrush(Format('%15m', [punit]), 9);
                        vStr := vStr + '  ';
                      end;
                      if (xtot <> -1) then
                        vStr := vStr +
                          RBrush(Format('%15m', [punit * cantidad]), 9);
                      vStr := vStr + '  ';
                      Printer.canvas.TextOut(0, Pidx, vStr);
                      vStr := '';
                      Pidx := Pidx + h;
                    end;
                  2:
                    begin // ORDENAMIENTO DESCP CANT PRECIO TOTAL
                      vStr := vStr + LBrush(Format('%-s', [desc_prod]), w);
                      vStr := vStr + '  ';
                      If (Frac(cantidad) <> 0) then
                        vStr := vStr +
                          RBrush(Format('%6.2f ', [cantidad]), wcant)
                      else
                        vStr := vStr +
                          RBrush(Format('%6.0f ', [cantidad]), wcant);
                      if (xpu <> -1) then
                      begin
                        vStr := vStr + RBrush(Format('%15m', [punit]), 9);
                        vStr := vStr + '  ';
                      end;
                      if (xtot <> -1) then
                        vStr := vStr +
                          RBrush(Format('%15m', [punit * cantidad]), 9);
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

Function ImprimeDoctoGuiaTransferencia(id_cliente, id_docto, Ndoc, NRows,
  invitados, id_mesa, Nmesa: integer; Consumo: real;
  Comentario: string): boolean;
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
      sql.clear;
      sql.add('select * from Clientes where id_cliente=' +
        inttostr(id_cliente));
      Open;
      Nombre := FieldByName('Nombre').AsString;
      direccion := FieldByName('Direccion').AsString;
      rut := FieldByName('rut').AsString + FieldByName('dv').AsString;
      if (Length(rut) < 9) then
        rut := '0' + rut;
      RutMask := TMaskEdit.Create(application);
      RutMask.Text := rut;
      RutMask.editMask := '99.999.999-C';
      giro := FieldByName('Actividad').AsString;
      comuna := FieldByName('Comuna').AsString;
      ciudad := FieldByName('Ciudad').AsString;
      telefono := FieldByName('Telefono_casa').AsString;
      Close;
    end
    else
      id_cliente := 0;

    // RECUPERO DATOS DE LA MESA
    sql.clear;
    sql.add('Select ndoc,creador from Mesa where id_mesa=' + inttostr(id_mesa));
    Open;

    if Trim(FieldByName('ndoc').AsString) = '' then
      nrodocto := 0
    else
      nrodocto := FieldByName('ndoc').asinteger;

    id_operador := FieldByName('creador').asinteger;
    Close;

    sql.clear;
    sql.add('Select nombre from operador where id_operador=' +
      inttostr(id_operador));
    Open;
    noperador := FieldByName('nombre').AsString;

    Neto := round(Consumo / ((100 + gIVA) / 100));
    iva := Consumo - Neto;

    // EXTRAER CONSUMO PARCILA DE ACUERDO A DOCUMENTO
    // squery:='select Sum(PrecioUnit*cantidad) as Neto from detalle_docto_cliente where id_mesa='
    squery := 'select Sum(PrecioUnit*cantidad) as Neto from detalle_docto_transferencia where id_mesa='
      + inttostr(id_mesa) + ' and id_tipoDocto=' + inttostr(id_docto) +
      ' and Ndoc=' + inttostr(Ndoc);
    PQueryADO(ModuloBD.qSS2, squery, 'o',
      'ImprimeDocto:seleccionando Neto parcial');
    if (ModuloBD.qSS2.FieldByName('Neto').AsString <> '') then
    begin
      Neto := ModuloBD.qSS2.FieldByName('Neto').asFloat;
      Consumo := round(Neto * ((100 + gIVA) / 100));
      iva := Consumo - Neto;
      nrodocto := Ndoc;
    end;

    if (Consumo <= 0) then
      Consumo := 0;

    SetDocto_cliente(id_cliente, id_mesa, id_docto, Ndoc, Consumo);

    // IMPUESTO 2
    s := 'select sum(dc.preciounit * dc.cantidad * ((a.impuesto2/100)+1)) as NetoImpuesto2 '
    // +' from detalle_docto_cliente dc, articulo a where dc.id_mesa='+IntToStr(id_mesa)
      + ' from detalle_docto_transferencia dc, articulo a where dc.id_mesa=' +
      inttostr(id_mesa) + ' and dc.id_articulo=a.id_articulo and dc.ndoc=' +
      inttostr(Ndoc);
    PQueryADO(ModuloBD.qSS2, s, 'o', 'Obteniendo Impuesto2');
    if (ModuloBD.qSS2.FieldByName('NetoImpuesto2').AsString <> '') then
    begin
      impuesto2 := ModuloBD.qSS2.FieldByName('NetoImpuesto2').asFloat - Neto;
      Consumo := Consumo + impuesto2;
    end;

    squery := 'select nombre from conf_sistema';
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'ImprimeDocto:seleccionando Neto parcial');
    nlocal := ModuloBD.qSS3.FieldByName('nombre').AsString;
    ModuloBD.qSS3.Close;

    // NUMERO ITEMS
    ModuloBD.qSS2.sql.clear;
    ModuloBD.qSS2.sql.add('select x,y from campo_documento where id_documento='
      + inttostr(id_docto) + ' and tipo=''m''');
    ModuloBD.qSS2.Open;
    Nitems := ModuloBD.qSS2.FieldByName('x').asinteger;
    if (ModuloBD.qSS2.FieldByName('y').asinteger > 0) then
      AnchoGlosa := ModuloBD.qSS2.FieldByName('y').asinteger
    else
      AnchoGlosa := 20;

    ModuloBD.qSS.sql.clear;
    ModuloBD.qSS.sql.add
      ('select x,y,descripcion from campo_documento where (tipo=''1'') and id_documento='
      + inttostr(id_docto));
    ModuloBD.qSS.Open;

    // --------------------------------------------------------------------------------------------
    // IMPRESION DIRECTA AL PUERTO
    if (ModuloBD.qSS.FieldByName('x').AsString = '4') then
    begin
      puerto := ModuloBD.qSS.FieldByName('descripcion').AsString;
      If Trim(puerto) = '' then
        puerto := 'lpt1';

      ModuloBD.qSS.sql.clear;
      ModuloBD.qSS.sql.add
        ('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='
        + inttostr(id_docto) + ' order by y,x,tipo');
      ModuloBD.qSS.Open;

      ImprimeDirecto(puerto, chr(27) + chr(33));
      ImprimeDirecto(puerto, chr(27) + 'g');
      ImprimeDirecto(puerto, chr(13));

      while not ModuloBD.qSS.Eof do
      begin
        T := FieldByName('tipo').AsString;
        desc := FieldByName('Descripcion').AsString;
        dx := FieldByName('x').asinteger;
        dy := FieldByName('y').asinteger;
        w := FieldByName('w').asinteger;

        if T = '0' then
        begin
          ImprimeDirecto(puerto, chr(13) + chr(10));
          for i := 1 to w do
            ImprimeDirecto(puerto, chr(13) + chr(10));
        end;
        if T = '3' then
          ImprimeDirecto(puerto, AlinearTexto(0, w, TimeToStr(time))); // hora
        if T = '4' then
          ImprimeDirecto(puerto, AlinearTexto(0, w, noperador));
        // nombre operador
        if T = '5' then
          ImprimeDirecto(puerto, AlinearTexto(0, w, nlocal)); // nombre local
        if T = '6' then
        begin // tipo de pago
          squery := 'select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
            + ' and t.factor<>6 and t.factor<>5 and ' + ' f.id_mesa=' +
            inttostr(id_mesa);
          PQueryADO(ModuloBD.qSS3, squery, 'o',
            'ImprimeDocto:seleccionando Neto parcial');
          while not ModuloBD.qSS3.Eof do
          begin
            tp := ModuloBD.qSS3.FieldByName('tipo_pago').AsString;
            smonto := ModuloBD.qSS3.FieldByName('Monto').asFloat;
            ImprimeDirecto(puerto, AlinearTexto(0, w, tp));
            ModuloBD.qSS3.Next;
          end;
        end;

        if T = '7' then
          ImprimeDirecto(puerto, AlinearTexto(1, w, Format('%15m', [impuesto2]))
            ); // IMPUESTO2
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
          ImprimeDirecto(puerto, AlinearTexto(0, w, inttostr(Nmesa)));
        if T = 'j' then
          ImprimeDirecto(puerto, AlinearTexto(0, w, ciudad));
        if T = 'k' then
          ImprimeDirecto(puerto, AlinearTexto(0, w, inttostr(nrodocto)));
        if T = 'o' then
          ImprimeDirecto(puerto, AlinearTexto(1, w, Format('%15m', [Consumo])));
        if T = 'q' then
          ImprimeDirecto(puerto, AlinearTexto(0, w, inttostr(id_mesa)));
        if T = 'r' then
          ImprimeDirecto(puerto, AlinearTexto(0, w, RutMask.Text));
        if T = 'v' then
          ImprimeDirecto(puerto, ' ');
        if T = 'w' then
          ImprimeDirecto(puerto, AlinearTexto(1, w, Format('%15m', [iva])));
        if T = 'n' then
          ImprimeDirecto(puerto, AlinearTexto(1, w, Format('%15m', [Neto])));
        if desc <> '' then
        begin
          if T = 'x' then
            ImprimeDirecto(puerto, AlinearTexto(0, w, desc));
          if T = 'z' then
            ImprimeDirecto(puerto, AlinearTexto(0, w, MontoPalabras(Consumo)));
        end;
        if T = 'l' then
        begin // GLOSA
          lines := 0;
          // X de Precio Unit
          xpu := -1;
          xtot := -1;
          xcant := -1;
          ModuloBD.qSS2.sql.clear;
          ModuloBD.qSS2.sql.add
            ('select x,y from campo_documento where id_documento=' +
            inttostr(id_docto) + ' and tipo=''p''');
          ModuloBD.qSS2.Open;
          if not ModuloBD.qSS2.Eof then
          begin
            xpu := ModuloBD.qSS2.FieldByName('x').asinteger * xx;
            Pneto := ModuloBD.qSS2.FieldByName('x').asinteger;
          end;
          ModuloBD.qSS2.Close;

          // X de Total
          ModuloBD.qSS2.sql.clear;
          ModuloBD.qSS2.sql.add
            ('select x from campo_documento where id_documento=' +
            inttostr(id_docto) + ' and tipo=''t''');
          ModuloBD.qSS2.Open;
          if not ModuloBD.qSS2.Eof then
          begin
            xtot := ModuloBD.qSS2.FieldByName('x').asinteger * xx;
          end;
          ModuloBD.qSS2.Close;

          // X CANTIDAD
          ModuloBD.qSS2.sql.clear;
          ModuloBD.qSS2.sql.add
            ('select x,w from campo_documento where id_documento=' +
            inttostr(id_docto) + ' and tipo=''a''');
          ModuloBD.qSS2.Open;
          if not ModuloBD.qSS2.Eof then
          begin
            xcant := ModuloBD.qSS2.FieldByName('x').asinteger * xx;
            wcant := ModuloBD.qSS2.FieldByName('w').asinteger;
          end;
          ModuloBD.qSS2.Close;
          // squery:='select * from detalle_docto_cliente where id_mesa='
          squery := 'select * from detalle_docto_transferencia where id_mesa=' +
            inttostr(id_mesa) + ' and id_tipoDocto=' + inttostr(id_docto) +
            ' and Ndoc=' + inttostr(Ndoc);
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
                  ImprimeDirecto(puerto, AlinearTexto(0, w, Comentario));
                  if (xpu <> -1) then
                    ImprimeDirecto(puerto,
                      AlinearTexto(1, w, Format('%15m',
                      [Consumo / invitados])));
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
              ModuloBD.qSS3.Close;
              ModuloBD.qSS3.sql.clear;
              ModuloBD.qSS3.sql.add
                ('select w from campo_documento where id_documento=' +
                inttostr(id_docto) + ' and tipo=''l''');
              ModuloBD.qSS3.Open;
              if not ModuloBD.qSS3.Eof then
              begin
                ancho := ModuloBD.qSS3.FieldByName('w').asinteger;
              end;
              ModuloBD.qSS3.Close;
              cantidad := ModuloBD.qSS2.FieldByName('cantidad').asFloat;
              dd_prod := '(COD: ' +
                Trim(ModuloBD.qSS2.FieldByName('id_articulo').AsString) + ') ' +
                Trim(ModuloBD.qSS2.FieldByName('desc_prod').AsString);
              desc_prod := Copy(dd_prod, 0, ancho);
              // --------------------------
              if (Pneto >= 1) then
                punit := ModuloBD.qSS2.FieldByName('PrecioUnit').asFloat
              else
                punit := ModuloBD.qSS2.FieldByName('PrecioUnit').asFloat *
                  ((100 + gIVA) / 100);
              Case dx of
                1:
                  begin // ORDENAMIENTO CANT DESCP PRECIO TOTAL
                    ImprimeDirecto(puerto, StringOfChar(' ', wcant)); // margen
                    If (Frac(cantidad) <> 0) then
                      ImprimeDirecto(puerto, AlinearTexto(1, wcant,
                        Format('%6.2f ', [cantidad])))
                    else
                      ImprimeDirecto(puerto, AlinearTexto(1, wcant,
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
                        AlinearTexto(1, 9, Format('%15m', [punit * cantidad])));
                    ImprimeDirecto(puerto, chr(13) + chr(10));
                  end;
                2:
                  begin // ORDENAMIENTO DESCP CANT PRECIO TOTAL
                    ImprimeDirecto(puerto, StringOfChar(' ', wcant)); // margen
                    ImprimeDirecto(puerto,
                      AlinearTexto(0, w, Format('%-s', [desc_prod])));
                    ImprimeDirecto(puerto, ' ');
                    If (Frac(cantidad) <> 0) then
                      ImprimeDirecto(puerto, AlinearTexto(1, wcant,
                        Format('%6.2f ', [cantidad])))
                    else
                      ImprimeDirecto(puerto, AlinearTexto(1, wcant,
                        Format('%6.0f ', [cantidad])));
                    if (xpu <> -1) then
                    begin
                      ImprimeDirecto(puerto,
                        AlinearTexto(1, w, Format('%15m', [punit])));
                      ImprimeDirecto(puerto, ' ');
                    end;
                    if (xtot <> -1) then
                      ImprimeDirecto(puerto,
                        AlinearTexto(1, 9, Format('%15m', [punit * cantidad])));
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
    sql.clear;
    sql.add('select * from Tipo_docto where id_tipodocto=' +
      inttostr(id_docto));
    Open;
    PrinterName := '';
    k := 1;
    While (k <= Length(FieldByName('Documento').AsString)) and
      (FieldByName('Documento').AsString[k] <> '-') do
    begin
      PrinterName := PrinterName + FieldByName('Documento').AsString[k];
      k := k + 1;
    end;
    Close;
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

    ModuloBD.qSS.sql.clear;
    ModuloBD.qSS.sql.add
      ('select x,y,descripcion from campo_documento where (tipo=''1'') and id_documento='
      + inttostr(id_docto));
    ModuloBD.qSS.Open;

    // IMPRESION DIRECTA O CON DRIVER
    if (NOT ModuloBD.qSS.Eof) then
    begin
      // LPT1 X='' o X=1
      if (ModuloBD.qSS.FieldByName('y').AsString <> '') then
        h := ModuloBD.qSS.FieldByName('y').asinteger
      else
        h := 10;
      // VIA DRIVER CONSTRUYENDO STRINGS
      if (ModuloBD.qSS.FieldByName('x').AsString = '2') then
      begin
        ModuloBD.qSS3.sql.clear;
        ModuloBD.qSS3.sql.add
          ('select y from campo_documento where (tipo=''1'') and id_documento='
          + inttostr(id_docto));
        ModuloBD.qSS3.Open;
        h := 10;
        if (not ModuloBD.qSS3.Eof) then
          if (ModuloBD.qSS3.FieldByName('y').AsString <> '') then
            h := ModuloBD.qSS3.FieldByName('y').asinteger;
        // RECUPERO DATOS X,Y DE DOCUMENTO
        sql.clear;
        sql.add('Select x,y,w,tipo,descripcion from Campo_documento where id_documento='
          + inttostr(id_docto) + ' order by y,x,tipo');
        Open;
        ModuloBD.qSS2.Close;
        Printer.BeginDoc;
        Printer.canvas.font.size := 10;
        Printer.canvas.font.name := Printer.fonts[0];
        Pidx := 0;
        while not Eof do
        begin
          T := FieldByName('tipo').AsString;
          desc := FieldByName('Descripcion').AsString;
          dx := FieldByName('x').asinteger;
          dy := FieldByName('y').asinteger;
          w := FieldByName('w').asinteger;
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
            vStr := vStr + LBrush(TimeToStr(time), w);
          if T = '4' then
            vStr := vStr + LBrush(noperador, w);
          if T = '5' then
            vStr := vStr + LBrush(nlocal, w);
          if T = '6' then
          begin // tipo de pago
            squery := 'select tipo_pago,monto  from fpago_mesa f, tipo_pago t where t.id_tipopago=f.id_tipopago'
              + ' and t.factor<>6 and t.factor<>5 and ' + ' f.id_mesa=' +
              inttostr(id_mesa);
            PQueryADO(ModuloBD.qSS3, squery, 'o',
              'ImprimeDocto:seleccionando Neto parcial');
            while not ModuloBD.qSS3.Eof do
            begin
              tp := ModuloBD.qSS3.FieldByName('tipo_pago').AsString;
              smonto := ModuloBD.qSS3.FieldByName('Monto').asFloat;
              vStr := vStr + tp;
              ModuloBD.qSS3.Next;
            end;
          end;
          if T = '7' then
            vStr := vStr + RBrush(Format('%15m', [impuesto2]), w); // IMPUESTO2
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
            vStr := vStr + LBrush(inttostr(Nmesa), w);
          if T = 'j' then
            vStr := vStr + LBrush(ciudad, w);
          if T = 'k' then
            vStr := vStr + LBrush(inttostr(nrodocto), w);
          if T = 'o' then
            vStr := vStr + RBrush(Format('%15m', [Consumo]), w);
          if T = 'q' then
            vStr := vStr + LBrush(inttostr(id_mesa), w);
          if T = 'r' then
            vStr := vStr + LBrush(RutMask.Text, w);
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
            ModuloBD.qSS2.sql.clear;
            ModuloBD.qSS2.sql.add
              ('select x,y from campo_documento where id_documento=' +
              inttostr(id_docto) + ' and tipo=''p''');
            ModuloBD.qSS2.Open;
            if not ModuloBD.qSS2.Eof then
            begin
              xpu := ModuloBD.qSS2.FieldByName('x').asinteger * xx;
              Pneto := ModuloBD.qSS2.FieldByName('x').asinteger;
            end;
            ModuloBD.qSS2.Close;

            // X de Total
            ModuloBD.qSS2.sql.clear;
            ModuloBD.qSS2.sql.add
              ('select x from campo_documento where id_documento=' +
              inttostr(id_docto) + ' and tipo=''t''');
            ModuloBD.qSS2.Open;
            if not ModuloBD.qSS2.Eof then
            begin
              xtot := ModuloBD.qSS2.FieldByName('x').asinteger * xx;
            end;
            ModuloBD.qSS2.Close;

            // X CANTIDAD
            ModuloBD.qSS2.sql.clear;
            ModuloBD.qSS2.sql.add
              ('select x,w from campo_documento where id_documento=' +
              inttostr(id_docto) + ' and tipo=''a''');
            ModuloBD.qSS2.Open;
            if not ModuloBD.qSS2.Eof then
            begin
              xcant := ModuloBD.qSS2.FieldByName('x').asinteger * xx;
              wcant := ModuloBD.qSS2.FieldByName('w').asinteger;
            end;
            ModuloBD.qSS2.Close;
            // squery:='select * from detalle_docto_cliente where id_mesa='
            squery := 'select * from detalle_docto_transferencia where id_mesa='
              + inttostr(id_mesa) + ' and id_tipoDocto=' + inttostr(id_docto) +
              ' and Ndoc=' + inttostr(Ndoc);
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
                        RBrush(Format('%15m', [Consumo / invitados]), w);
                    if (xtot <> -1) then
                      vStr := vStr + RBrush(Format('%15m', [Consumo]), w);
                    Printer.canvas.TextOut(0, Pidx, vStr);
                    Printer.canvas.TextOut(0, Pidx, chr($96) + chr($97));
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
                cantidad := ModuloBD.qSS2.FieldByName('cantidad').asFloat;
                dd_prod := '(COD: ' +
                  Trim(ModuloBD.qSS2.FieldByName('id_articulo').AsString) + ') '
                  + Trim(ModuloBD.qSS2.FieldByName('desc_prod').AsString);
                desc_prod := Copy(dd_prod, 0, ancho);
                if (Pneto >= 1) then
                  punit := ModuloBD.qSS2.FieldByName('PrecioUnit').asFloat
                else
                  punit := ModuloBD.qSS2.FieldByName('PrecioUnit').asFloat *
                    ((100 + gIVA) / 100);
                Case dx of
                  1:
                    begin // ORDENAMIENTO CANT DESCP PRECIO TOTAL
                      If (Frac(cantidad) <> 0) then
                        vStr := vStr +
                          RBrush(Format('%6.2f ', [cantidad]), wcant)
                      else
                        vStr := vStr +
                          RBrush(Format('%6.0f ', [cantidad]), wcant);
                      vStr := vStr + '  ';
                      vStr := vStr + LBrush(Format('%-s', [desc_prod]), w);
                      if (xpu <> -1) then
                      begin
                        vStr := vStr + RBrush(Format('%15m', [punit]), 9);
                        vStr := vStr + '  ';
                      end;
                      if (xtot <> -1) then
                        vStr := vStr +
                          RBrush(Format('%15m', [punit * cantidad]), 9);
                      vStr := vStr + '  ';
                      Printer.canvas.TextOut(0, Pidx, vStr);
                      vStr := '';
                      Pidx := Pidx + h;
                    end;
                  2:
                    begin // ORDENAMIENTO DESCP CANT PRECIO TOTAL
                      vStr := vStr + LBrush(Format('%-s', [desc_prod]), w);
                      vStr := vStr + '  ';
                      If (Frac(cantidad) <> 0) then
                        vStr := vStr +
                          RBrush(Format('%6.2f ', [cantidad]), wcant)
                      else
                        vStr := vStr +
                          RBrush(Format('%6.0f ', [cantidad]), wcant);
                      if (xpu <> -1) then
                      begin
                        vStr := vStr + RBrush(Format('%15m', [punit]), 9);
                        vStr := vStr + '  ';
                      end;
                      if (xtot <> -1) then
                        vStr := vStr +
                          RBrush(Format('%15m', [punit * cantidad]), 9);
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

Function DiaFiscalBD: string;
begin
  with ModuloBD.qDiaFiscal do
  begin
    sql.clear;
    FormatSettings.ShortDateFormat := VSDFBD;
    sql.add('select DiaFiscal from Conf_sistema');
    Open;
    DiaFiscalBD := FieldByName('diafiscal').AsString;
    Close;
  end;
end;

Function DiaFiscalCory: string;
begin
  with ModuloBD.qDiaFiscal do
  begin
    sql.clear;
    FormatSettings.ShortDateFormat := 'YYYYMMDD';
    sql.add('select DiaFiscal  from Conf_sistema');
    Open;
    DiaFiscalCory := FieldByName('diafiscal').AsString;
    Close;
    FormatSettings.ShortDateFormat := VSDFBD;
  end;
end;

Function DiaFiscalR: string;

begin
  with ModuloBD.qDiaFiscal do
  begin
    sql.clear;
    FormatSettings.ShortDateFormat := VSDFRPT;
    sql.add('select DiaFiscal  from Conf_sistema');
    Open;
    DiaFiscalR := FieldByName('diafiscal').AsString;
    Close;
  end;
end;

Function CheckRut(rut: string): boolean;
Var
  coma: string;
  Dest, Rutsdv: array [0 .. 11] of char;
  i, code, j, r: integer;
  dv: char;
  mascara: TMaskEdit;
begin
  mascara := TMaskEdit.Create(application);
  mascara.Text := rut;
  mascara.editMask := '99.999.999-c';
  mascara.editMask := '';
  CheckRut := true;
  StrLCopy(Rutsdv, PChar(rut), Length(rut) - 1);
  dv := rut[Length(rut)];
  Val(Rutsdv, i, code);
  if code <> 0 then
  begin
    ShowMessage('Debe escribir el Rut sin "." ni "-"');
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
  if uppercase(Dest[r]) <> uppercase(dv) then
  begin
    ShowMessage('Digito verificador inválido');
    CheckRut := false;
  end;
end;

Function LocalPrintIdx(vPrinter: string): integer;
var
  vPName, lPrinter: string;
  i: integer;
  // dPName:array[0..100] of char;
  dPName: PChar;

begin
  LocalPrintIdx := -100;
  dPName := '0';
  with Printer do
  begin
    for i := 0 to Printers.Count - 1 do
    begin
      vPName := StrScan(PChar(Printers[i]), ' ');
      GetMem(dPName, 100 * SizeOf(char));
      StrPLCopy(dPName, Printers[i], StrLen(PChar(Printers[i])) -
        StrLen(PChar(vPName)));
      vPrinter := uppercase(vPrinter);
      lPrinter := dPName;
      lPrinter := uppercase(lPrinter);
      if (StrComp(PChar(lPrinter), PChar(vPrinter)) = 0) then
      begin
        LocalPrintIdx := i;
        Exit;
      end;
    end;

  end;

end;

function cod_ChRest(codigo: string): ChRest;
var
  resultado: ChRest;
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
    resultado.codigo := (Copy(codigo, 1, 7));
    resultado.ano := (Copy(codigo, 8, 1));
    resultado.vigenciaini := (Copy(codigo, 9, 1));
    resultado.vigenciafin := (Copy(codigo, 10, 1));
    resultado.nroticket := (Copy(codigo, 11, 9));
    resultado.valorticket := strtoint(Copy(codigo, 20, 7));
    resultado.reservado := strtoint(Copy(codigo, 27, 1));
    resultado.dv := strtoint(Copy(codigo, 28, 1));
    cod_ChRest := resultado;
  except
    resultado.valorticket := 99999;
    cod_ChRest := resultado;
  end;
end;

function cod_sodexho(codigo: string): ChRest;
var
  resultado: ChRest;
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
    resultado.codigo := (Copy(codigo, 1, 7));
    resultado.ano := (Copy(codigo, 8, 1));
    resultado.vigenciaini := (Copy(codigo, 9, 1));
    resultado.vigenciafin := (Copy(codigo, 10, 1));
    resultado.nroticket := (Copy(codigo, 3, 7));
    if (Length(codigo) = 22) then
    begin
      resultado.nroticket := (Copy(codigo, 1, 16));
      resultado.codigo := (Copy(codigo, 1, 16));
      resultado.valorticket := strtoint(Copy(codigo, 17, 7))
    end
    else if (Length(codigo) = 24) then
    begin
      resultado.nroticket := (Copy(codigo, 1, 18));
      resultado.codigo := (Copy(codigo, 1, 18));
      resultado.valorticket := strtoint(Copy(codigo, 19, 7));
    end;
    // resultado.reservado:=strtoint(copy(codigo,27,1));
    // resultado.dv:=strtoint(copy(codigo,28,1));
    cod_sodexho := resultado;

  except
    resultado.valorticket := 99999;
    cod_sodexho := resultado;
  end;

end;

function GetCorrelativoDocto(id_docto: integer): integer;
begin
  with ModuloBD.qSS2 do
  begin
    sql.clear;
    sql.add('select Documento,correlativo from Tipo_docto where id_tipoDocto=' +
      inttostr(id_docto));
    Open;
    if (FieldByName('correlativo').AsString <> '') then
      GetCorrelativoDocto := FieldByName('correlativo').asinteger
    else
      GetCorrelativoDocto := -1;
  end;
end;

Function PreparaImpDocto(id_mesa, id_tipoDocto: integer): integer;
var
  squery: string;
  Nitems, Ndocto, i, pie, Count: integer;
  PUnitNeto, Descuento, Ticket: real;
  PrintDescto: boolean;
begin
  Count := 1;
  Descuento := 0;
  Ticket := 0;
  PrintDescto := false;
  PreparaImpDocto := 1;
  Ndocto := GetCorrelativoDocto(id_tipoDocto) - 1;
  // Ya incremente el correlativo en PagarMesaBTn

  with ModuloBD.qSS do
  begin
    squery := 'select * from Campo_Documento where id_documento=' +
      inttostr(id_tipoDocto) + ' and Tipo=''m''';
    PQueryADO(ModuloBD.qSS, squery, 'o',
      'PreparaImpDocto:Buscando número máximo items factura');
    if (not Eof) then
      Nitems := FieldByName('x').asinteger
    else
    begin
      Nitems := 1;
    end;
    if (Nitems > 1) then
    begin
      i := 0;
      pie := 0;

      // ACUMULO DESCUENTOS
      squery := 'select sum(Monto) as monto from FPago_mesa fp, Tipo_Pago tp ' +
        'where fp.id_tipoPago=tp.id_tipoPago and (Factor=5) and id_mesa=' +
        inttostr(id_mesa);
      PQueryADO(ModuloBD.qSS_QFPago, squery, 'o',
        'PreparaImpDocto:Insertando descuentos');
      IF ModuloBD.qSS_QFPago.FieldByName('monto').asFloat <> 0 then
      begin
        Descuento := ModuloBD.qSS_QFPago.FieldByName('monto').asFloat /
          ((100 + gIVA) / 100);
        pie := pie + 1;
      End;
      // ACUMULO TICKET RESTAURANTES y convenios
      squery := 'select sum(Monto) as monto from FPago_mesa fp, Tipo_Pago tp ' +
        'where fp.id_tipoPago=tp.id_tipoPago and (Factor=3 or Factor=7 or Factor=9) and id_mesa='
        + inttostr(id_mesa);
      PQueryADO(ModuloBD.qSS_QFPago, squery, 'o',
        'PreparaImpDocto:Insertando descuentos');
      IF ModuloBD.qSS_QFPago.FieldByName('monto').asFloat <> 0 then
      begin
        Ticket := ModuloBD.qSS_QFPago.FieldByName('monto').asFloat /
          ((100 + gIVA) / 100);
        Ticket := Ticket * -1;
        // cambio signo para que el total del documento sume hacia abajo
        pie := pie + 1;
      End;

      squery := 'select sum(cantidad) as Cantidad, descripcion, PrecioUnit from Pedido P, Producto S where s.id_producto=p.id_producto and id_mesa='
        + inttostr(id_mesa) +
        ' group by descripcion,preciounit order by PrecioUnit desc';
      PQueryADO(ModuloBD.qSS, lowercase(squery), 'o',
        'PreparaImpDocto:Recuperando pedido de mesa');
      while not Eof do
      begin

        PUnitNeto := FieldByName('PrecioUnit').asFloat / ((100 + gIVA) / 100);
        squery := 'insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit)'
          + ' values (' + inttostr(id_mesa) + ',' + inttostr(id_tipoDocto) + ','
          + inttostr(Ndocto) + ',''' + FieldByName('descripcion').AsString +
          ''',' + FieldByName('cantidad').AsString + ',' +
          FloatToStr(PUnitNeto) + ')';
        if PUnitNeto > 0 then
          // no es necesario poner el detalle de los productos en cero
          PQueryADO(ModuloBD.qSS2, squery, 'e',
            'PreparaImpDocto:Insertando detalle documento');
        Inc(i);
        PreparaImpDocto := Ceil((i + pie) / Nitems);
        // Imp dectos para documentos de pocos items
        // tope nitems y estoy en 1a pag Ó   se me acabaron lo productos y estoy en la 1a pag
        if ((((i + pie) mod Nitems) = 0) or ((i = RecordCount) and
          ((i + pie) < Nitems))) then
        begin
          if (Ceil(i / Nitems) <= 1) then
          begin
            if (Descuento <> 0) then
            begin
              squery := 'insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit)'
                + ' values (' + inttostr(id_mesa) + ',' + inttostr(id_tipoDocto)
                + ',' + inttostr(Ndocto) + ',''DESCUENTO '',' + '1,' +
                FloatToStr(Descuento) + ')';
              PQueryADO(ModuloBD.qSS3, squery, 'e',
                'PreparaImpDocto:Insertando detalle documento');
            end;
            if (Ticket <> 0) then
            begin
              squery := 'insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit)'
                + ' values (' + inttostr(id_mesa) + ',' + inttostr(id_tipoDocto)
                + ',' + inttostr(Ndocto) + ',''PAGO TICKET '',' + '1,' +
                FloatToStr(Ticket) + ')';
              PQueryADO(ModuloBD.qSS3, squery, 'e',
                'PreparaImpDocto:Insertando detalle documento');
            end;

          end;
          if (((i + pie) mod Nitems) = 0) then
          begin
            Inc(Ndocto);
            SetCorrelativo(id_tipoDocto, Ndocto);
          end;

        end;
        Next;
      end;
      if (((i + pie) mod Nitems) <> 0) then
      begin
        Inc(Ndocto);
        SetCorrelativo(id_tipoDocto, Ndocto);
      end;
    end;

  end;
end;

Procedure SetCorrelativo(var id_tipoDocto, Ndoc: integer);
begin
  with ModuloBD.qSS3 do
  begin
    sql.clear;
    sql.add('update Tipo_Docto set correlativo=''' + inttostr(Ndoc) + '''' +
      ' where id_tipodocto =' + inttostr(id_tipoDocto));
    execsql;
  end;
end;

Procedure SetDocto_cliente(id_cliente, id_mesa, id_tipoDocto, Ndocto: integer;
  Monto: real);
var
  s: string;
  id_turno: integer;
begin
  id_turno := FnSelectTurno;
  /// //// INSERTO DOCTO CLIENTE TRANSFERENCIA
  s := 'insert into docto_cliente_transferencia (id_cliente,id_mesa,id_tipodocto,ndocto,fecha,monto,id_turno) values ('
    + inttostr(id_cliente) + ',' + inttostr(id_mesa) + ',''' +
    inttostr(id_tipoDocto) + ''',''' + inttostr(Ndocto) + ''',''' + DiaFiscalBD
    + ''',' + FloatToStr(Monto) + ',' + inttostr(id_turno) + ')';
  PQueryADO(ModuloBD.qSS3, s, 'e', 'SetDocto_cliente:');

end;

// by HSB
Function LogInserta(nombrequery, sql, accion: string): boolean;
var
  E: Exception;
begin

  AssignFile(arch, 'LogInserta.txt');
{$I-}
  append(arch);
{$I+}
  if IOResult <> 0 then
    Rewrite(arch);

  Writeln(arch, '************************************************');
  Writeln(arch, 'Fecha: ' + DateTimeToStr(Now));
  Writeln(arch, 'Nombre Query: ' + nombrequery);
  Writeln(arch, 'Sentencia: ' + sql);
  Writeln(arch, '');
  Writeln(arch, 'Mensaje Error: ');
  Writeln(arch, E.message);
  Writeln(arch, '');
  Writeln(arch, 'Acción Realizada: ' + accion);
  Writeln(arch, '************************************************');
  Writeln(arch, '');
  CloseFile(arch);

end;

Function PQueryADO(var query: TADOQuery; sql: string; Tipo: char;
  enCasodeError: string): boolean;
var
  arch: textfile;
  q: TADOQuery;
begin
  query.sql.clear;
  query.sql.add(sql);
  PQueryADO := true;

  Try
    if Tipo = 'o' then
      query.Open;
    if Tipo = 'e' then
      query.execsql;
  Except
    // on E: EOleException do
    on E: Exception do
    begin
      if ModuloBD.bd_sqlserver.InTransaction then
      begin
        ModuloBD.bd_sqlserver.RollbackTrans;
        ShowMessage('Error al grabar registro!');
      end;

      AssignFile(arch, 'vigilante.txt');
{$I-}
      append(arch);
{$I+}
      if IOResult <> 0 then
        Rewrite(arch);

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
      Inc(i);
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
    if M = '"' then
      s[i] := '#';
    Inc(i);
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
    Inc(i);
  end;
  s2sn := s;
end;

procedure LlenarCombo(Combo: TComboBox; table, campo: string);
begin
  with ModuloBD.qSS do
  begin
    sql.clear;
    sql.add('select * from ' + table);
    Open;
    while not Eof do
    begin
      Combo.items.add(FieldByName(campo).AsString);
      Next;
    end;
    Close
  end;
end;

Function articuloprecioencero(codart: string): boolean;
begin
  Result := false;
  ModuloBD.qSS.Close;
  ModuloBD.qSS.sql.Text := 'select precio  from articulo where id_articulo=' +
    codart + ' and precio=0';
  ModuloBD.qSS.Open;
  if ModuloBD.qSS.RecordCount > 0 then
    Result := true;

end;

Function articuloinactivo(codart: string): boolean;
begin
  Result := false;
  ModuloBD.qSS.Close;
  ModuloBD.qSS.sql.Text := 'select activo  from articulo where id_articulo=' +
    codart + ' and activo=0';
  ModuloBD.qSS.Open;
  if ModuloBD.qSS.RecordCount > 0 then
    Result := true;

end;

Function FnCostoPromArtRec(id_articulo: integer): real;
var
  Precio, costo, InvxCompra, scant, spq, recetaxinv, imp1, Imp2: real;
  squery: string;
begin
  with ModuloBD.qSS do
  begin
    sql.clear;
    sql.add('select * from Articulo A,Conversion_unid C where ' +
      'A.Id_articulo=C.id_articulo and A.id_articulo=' + inttostr(id_articulo));
    Open;
    imp1 := FieldByName('impuesto1').asFloat / 100;
    Imp2 := FieldByName('impuesto2').asFloat / 100;
    Precio := FieldByName('Precio').asFloat;
    InvxCompra := FieldByName('InvXcompra').asFloat;
    recetaxinv := FieldByName('RecetaxInv').asFloat;

    if USA_DESPERDICIO then
      recetaxinv := FieldByName('invxutilizable').asFloat
    Else
      recetaxinv := FieldByName('RecetaxInv').asFloat;

    if (InvxCompra = 0) then
      InvxCompra := 1;
    if (recetaxinv = 0) then
      recetaxinv := 1;
    Close;
  end;

  case TIPOCOSTEO OF
    CLIFO:
      Begin
        // fnCostoPromArtRec:=(1+imp2)*(Precio/(InvXCompra*RecetaxInv));
        FnCostoPromArtRec := (Precio / (recetaxinv));
      end;
    cpp:
      Begin
        FnCostoPromArtRec := (Precio / (recetaxinv));

      end;

    CPM:
      Begin
        // fnCostoPromArtRec:=(1+imp2)*(Precio/(InvXCompra*RecetaxInv))
        FnCostoPromArtRec := (Precio / (recetaxinv))

      end

  end;

end;

Function FnCostoPromArtInv(id_articulo: integer): real;
var
  Precio, costo, InvxCompra, scant, spq, recetaxinv, imp1, Imp2: real;
  squery: string;
begin
  with ModuloBD.qSS do
  begin
    sql.clear;
    sql.add('select * from Articulo A,Conversion_unid C where ' +
      'A.Id_articulo=C.id_articulo and A.id_articulo=' + inttostr(id_articulo));
    Open;
    imp1 := FieldByName('impuesto1').asFloat / 100;
    Imp2 := FieldByName('impuesto2').asFloat / 100;
    Precio := FieldByName('Precio').asFloat;
    InvxCompra := FieldByName('InvXcompra').asFloat;
    recetaxinv := FieldByName('RecetaxInv').asFloat;
    Close;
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
        squery := 'select precio from articulo where id_articulo=' +
          inttostr(id_articulo);
        PQueryADO(ModuloBD.qSS3, squery, 'o',
          'Edición Artículo:seleccionando max secuencia');
        If not ModuloBD.qSS3.Eof then
          FnCostoPromArtInv := ModuloBD.qSS3.FieldByName('precio').asFloat
        else
          FnCostoPromArtInv := 0;

      end;
    CPM:
      Begin
        costo := 0;
        costo := FnCostoActualArt(id_articulo);
        if (costo = 0) then
          FnCostoPromArtInv := (1 + Imp2) * (Precio / (InvxCompra))
        else
          FnCostoPromArtInv := costo;
      end

  end;

end;

Function FnBuscaUnidad(id_articulo: integer): string;
var
  s: string;
begin
  s := 'select u.abrev from conversion_unid cu, unidad u ' +
    ' where cu.id_articulo=' + inttostr(id_articulo) +
    ' and cu.id_unid_inventario=u.id_unidad';
  PQueryADO(ModuloBD.qSS_QShared1, s, 'o', 'Buscando Abrev de articulo');
  if not(ModuloBD.qSS_QShared1.Eof) then
    FnBuscaUnidad := ModuloBD.qSS_QShared1.FieldByName('abrev').AsString
  else
    FnBuscaUnidad := 'ND';
end;

Function FnBuscaNombre(id_articulo: integer): string;
var
  s: string;
begin
  s := 'select nombre from articulo ' + ' where id_articulo=' +
    inttostr(id_articulo);
  PQueryADO(ModuloBD.qSS_QShared1, s, 'o', 'Buscando nombre de articulo');
  if not(ModuloBD.qSS_QShared1.Eof) then
    FnBuscaNombre := ModuloBD.qSS_QShared1.FieldByName('nombre').AsString
  else
    FnBuscaNombre := 'ND';
end;

Function FnCostoActualArt(id_articulo: integer): real;
// detmovart.id_articulo debe estar indexado
var
  squery, s: string;
  Ult_Precio, Imp2: real;
begin
  squery := 'select max(id_mov) as maximo from detmovart where id_articulo=''' +
    inttostr(id_articulo) + '''';
  PQueryADO(ModuloBD.qSS3, squery, 'o',
    'Edición Artículo:seleccionando max secuencia');

  If Trim(ModuloBD.qSS3.FieldByName('maximo').AsString) <> '' then
  begin

    squery := 'select CostoUnit from detmovart where id_mov=''' +
      Trim(ModuloBD.qSS3.FieldByName('maximo').AsString) +
      ''' and id_articulo = ''' + inttostr(id_articulo) + '''';
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');

    if (ModuloBD.qSS3.FieldByName('CostoUnit').asFloat > 0) then
      FnCostoActualArt := ModuloBD.qSS3.FieldByName('CostoUnit').asFloat
    else
    begin
      s := 'select a.impuesto2, a.ultprecio, c.invxcompra ' +
        ' from articulo a, conversion_unid c ' + ' where a.id_articulo = ' +
        inttostr(id_articulo) + ' and a.id_articulo = c.id_articulo';
      PQueryADO(ModuloBD.qSS3, s, 'o', 'buscando ultprecio');
      Ult_Precio := ModuloBD.qSS3.FieldByName('ultprecio').asFloat /
        ModuloBD.qSS3.FieldByName('invxcompra').asFloat;
      Imp2 := (ModuloBD.qSS3.FieldByName('impuesto2').asFloat / 100) + 1;
      FnCostoActualArt := Ult_Precio * Imp2;
    end;
  end
  else
  begin
    s := 'select precio from articulo where id_articulo=''' +
      inttostr(id_articulo) + '''';
    PQueryADO(ModuloBD.qSS3, s, 'o',
      'Edición Artículo:seleccionando max secuencia');
    FnCostoActualArt := ModuloBD.qSS3.FieldByName('precio').asFloat;
  end;
end;

Function FnNuevoIdCierre: longint;
Var
  s: string;
begin
  s := 'select max(id_cierre) as maximo from log_cierre';
  PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando Max IdLogCierre');
  If ModuloBD.qSS3.Eof then
    FnNuevoIdCierre := 1
  else
    FnNuevoIdCierre := ModuloBD.qSS3.FieldByName('maximo').asinteger + 1;

end;

Function FnCostoActualArtid_mov(id_articulo, id_mov: integer): real;
var
  Precio, InvxCompra, scant, spq, recetaxinv, imp1, Imp2: real;
  squery: string;

begin
  squery := 'select id_mov,CostoUnit from detmovart ' + ' where id_articulo= ' +
    inttostr(id_articulo) + ' and id_mov<=' + inttostr(id_mov) +
    ' order by id_mov  ';
  PQueryADO(ModuloBD.qSS3, squery, 'o',
    'Edición Artículo:seleccionando max secuencia');
  ModuloBD.qSS3.Last;
  FnCostoActualArtid_mov := ModuloBD.qSS3.FieldByName('CostoUnit').asFloat
end;

Function FnId_movCP: integer;
var
  Precio, InvxCompra, scant, spq, recetaxinv, imp1, Imp2: real;
  squery: string;
  id_bodega: integer;

begin
  squery := 'select id_mov from movart where tipo=0';
  PQueryADO(ModuloBD.qSS3, squery, 'o',
    'Edición Artículo:seleccionando max secuencia');
  ModuloBD.qSS3.Last;
  FnId_movCP := ModuloBD.qSS3.FieldByName('id_mov').asinteger
end;

Function FnCostoSubReceta(id_subreceta: integer): real;
var
  SubTotal: real;
begin
  SubTotal := 0;
  with ModuloBD.qSubReceta do
  begin
    sql.clear;
    sql.add(lowercase
      ('select id_articulo,cantidad,porciones from Receta_Ingrediente si, Receta S where '
      + 'si.id_receta=s.id_receta and ' + 's.id_receta=' +
      inttostr(id_subreceta)));
    Open;
    while not Eof do
    begin
      SubTotal := SubTotal + FnCostoPromArtRec(FieldByName('id_articulo')
        .asinteger) * FieldByName('Cantidad').asFloat;
      Next;

    end;
    FnCostoSubReceta := SubTotal / FieldByName('porciones').asFloat;
    // showmessage(FloatToStr(SubTotal/fieldbyname('porciones').asFloat));
    Close;

  end;
end;

Function FnCostoSubSubReceta(id_subreceta: integer): real;
var
  SubTotal: real;
begin
  SubTotal := 0;
  with ModuloBD.qSS_SubReceta do
  begin
    sql.clear;
    sql.add(lowercase
      ('select id_articulo,cantidad,porciones from SubReceta_Ingrediente si, SubReceta S where '
      + 'si.id_subreceta=s.id_subreceta and ' + 's.id_subreceta=' +
      inttostr(id_subreceta)));
    Open;
    while not Eof do
    begin
      SubTotal := SubTotal + FnCostoPromArtRec(FieldByName('id_articulo')
        .asinteger) * FieldByName('Cantidad').asFloat;
      Next;

    end;
    FnCostoSubSubReceta := SubTotal / FieldByName('porciones').asFloat;
    Close;

  end;
end;

Function FnSaldoArtBodId_mov(id_articulo, id_bodega, id_mov: integer): real;
var
  InvxCompra, scant, spq, recetaxinv, imp1, Imp2: real;
  squery: string;
begin
  FnSaldoArtBodId_mov := 0;
  squery := 'select id_mov,saldo from detmovart ' + ' where id_articulo= ' +
    inttostr(id_articulo) + ' and id_Bodega=' + inttostr(id_bodega) +
    ' and id_mov<=' + inttostr(id_mov) + ' order by id_mov ';
  PQueryADO(ModuloBD.qSS3, squery, 'o',
    'Edición Artículo:seleccionando max secuencia');
  ModuloBD.qSS3.Last;
  FnSaldoArtBodId_mov := ModuloBD.qSS3.FieldByName('saldo').asFloat
end;

// BY HSB verifica si existe el DNS ODBC
Function existeODBC(dnsname: string): boolean;
var
  listaodbc: TStringList;
begin
  Result := false;
  listaodbc := TStringList.Create;
  listaodbc.AddStrings(GetDSNList([dtNone, dtUSER, dtSYSTEM], 'SQL Server'));
  if listaodbc.IndexOf(dnsname) <> -1 then
  begin
    Result := true;
  end;
  listaodbc.Free;

end;

Function FnSaldoArtBod(id_articulo, id_bodega: integer): real;
var
  InvxCompra, scant, spq, recetaxinv, imp1, Imp2: real;
  squery: string;
begin
  // FnSaldoArtbod:=0;
  squery := 'select cantidad as saldo from  Stock_bodega ' +
    ' where id_articulo= ' + inttostr(id_articulo) + ' and id_bodega=' +
    inttostr(id_bodega);
  PQueryADO(ModuloBD.qSS3, squery, 'o',
    'Edición Artículo:seleccionando max secuencia');
  if not(ModuloBD.qSS3.Eof) then
    FnSaldoArtBod := ModuloBD.qSS3.FieldByName('saldo').asFloat
  else
    FnSaldoArtBod := 0;
end;

Function FnSaldoArt(id_articulo: integer): real;
var
  InvxCompra, scant, spq, recetaxinv, imp1, Imp2: real;
  squery: string;
begin
  FnSaldoArt := 0;
  squery := 'select sum(SB.cantidad) as saldo from ' +
    'stock_bodega SB, bodega B ' + 'where SB.id_articulo = ' +
    inttostr(id_articulo) + ' and B.merma = 0 and SB.id_bodega = B.id_bodega';

  PQueryADO(ModuloBD.qSS3, squery, 'o',
    'Edición Artículo:seleccionando max secuencia');
  if not(ModuloBD.qSS3.Eof) then
    FnSaldoArt := ModuloBD.qSS3.FieldByName('saldo').asFloat
  else
    FnSaldoArt := 0;

end;

Function FnSaldoArtid_mov(id_articulo, id_mov: integer): real;
var
  InvxCompra, scant, spq, recetaxinv, imp1, Imp2: real;
  squery: string;
begin
  squery := 'select id_mov,enstock from detmovart ' + ' where id_articulo= ' +
    inttostr(id_articulo) + ' and id_mov<=' + inttostr(id_mov) +
    ' order by id_mov';
  PQueryADO(ModuloBD.qSS3, squery, 'o',
    'Edición Artículo:seleccionando max secuencia');
  ModuloBD.qSS3.Last;
  FnSaldoArtid_mov := ModuloBD.qSS3.FieldByName('enstock').asFloat;

end;

Function PreparaImpGuiaTR(id_tipopago, id_tipoDocto, id_mesa: integer): integer;
var
  squery: string;
  Nitems, Ndocto, i, Count: integer;
  PUnitNeto: real;
  PrintDescto: boolean;
begin
  Count := 1;
  PrintDescto := false;
  PreparaImpGuiaTR := 1;
  Ndocto := GetCorrelativoDocto(id_tipoDocto);
  with ModuloBD.qSS do
  begin
    squery := 'select * from Campo_Documento where id_documento=' +
      inttostr(id_tipoDocto) + ' and Tipo=''m''';
    PQueryADO(ModuloBD.qSS, squery, 'o',
      'PreparaImpDocto:Buscando número máximo items factura');
    if (not Eof) then
      Nitems := FieldByName('x').asinteger
    else
    begin
      Nitems := 1;
    end;
    if (Nitems > 1) then
    begin
      Ndocto := GetCorrelativoDocto(id_tipoDocto);

      squery := 'select count(tipo_pago) as cant, tipo_pago, monto from fpago_mesa'
        + ' where id_tiPopago=' + inttostr(id_tipopago) +
        ' group by tipo_pago,monto';
      PQueryADO(ModuloBD.qSS, squery, 'o',
        'PreparaImpGUIATR:Recuperando pedido de mesa');
      i := 0;
      while not Eof do
      begin
        PUnitNeto := FieldByName('monto').asFloat / ((100 + gIVA) / 100);
        squery := 'insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit)'
          + ' values (' + inttostr(id_mesa) + ',' + inttostr(id_tipoDocto) + ','
          + inttostr(Ndocto) + ',''' + FieldByName('tipo_pago').AsString + ''','
          + FieldByName('cant').AsString + ',' + FloatToStr(PUnitNeto) + ')';
        PQueryADO(ModuloBD.qSS2, squery, 'e',
          'PreparaImpDocto:Insertando detalle documento');
        Inc(i);
        PreparaImpGuiaTR := Ceil(i / Nitems);
        if (((i mod Nitems) = 0) or ((i = RecordCount) and (i < Nitems))) then
          if (Ceil(i / Nitems) <= 1) then
          begin
            if (RecordCount > Nitems) then
            begin
              Inc(Ndocto);
              SetCorrelativo(id_tipoDocto, Ndocto);
            end;
          end;
        Next;
      end;
      squery := 'update mesa set ndoc=''' + inttostr(Ndocto) +
        ''' where id_mesa=' + inttostr(id_mesa);
      PQueryADO(ModuloBD.qSS, squery, 'e',
        'PreparaImpGUIATR:seteando el ndoc de la mesa');

      Inc(Ndocto);
      SetCorrelativo(id_tipoDocto, Ndocto);
    end;

  end;
end;

Function PreparaGuiaDev(id_mesa, id_transferencia, id_tipoDocto
  : integer): integer;
var
  squery: string;
  Nitems, Ndocto, i, Count: integer;
  PUnitNeto: real;
  PrintDescto: boolean;
begin
  Count := 1;
  PrintDescto := false;
  PreparaGuiaDev := 1;
  with ModuloBD.qSS do
  begin
    squery := 'select * from Campo_Documento where id_documento=' +
      inttostr(id_tipoDocto) + ' and Tipo=''m''';
    PQueryADO(ModuloBD.qSS, squery, 'o',
      'PreparaImpDocto:Buscando número máximo items factura');
    if (not Eof) then
      Nitems := FieldByName('x').asinteger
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
        inttostr(id_transferencia) + ' and d.id_articulo=c.id_articulo ' +
        ' group by d.id_articulo,a.nombre,a.ultprecio';
      PQueryADO(ModuloBD.qSS, squery, 'o',
        'PreparaGuiaDev:Recuperando pedido de mesa');
      i := 0;
      while not Eof do
      begin
        if ULTPRECIOGUIATRANSFERENCIA then
          PUnitNeto := FieldByName('ultprecio').asFloat /
            FieldByName('invxcompra').asFloat
        else
          PUnitNeto := FieldByName('precio').asFloat;

        /// // SE AGREGA DETALLE DOCTO TRANSFERENCIA
        ///
        squery := 'insert into Detalle_Docto_transferencia (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit,id_articulo)'
          + ' values ('
        // +IntToStr(ndocto)+','
          + inttostr(id_mesa) + ',' + inttostr(id_tipoDocto) + ',' +
          inttostr(Ndocto) + ',''' + FieldByName('nombre').AsString + ''',' +
          FieldByName('cant').AsString + ',' + FloatToStr(PUnitNeto) + ',' +
          FieldByName('id_articulo').AsString + ')';
        PQueryADO(ModuloBD.qSS2, squery, 'e',
          'PreparaImpDocto:Insertando detalle documento');

        Inc(i);
        PreparaGuiaDev := Ceil(i / Nitems);
        if (((i mod Nitems) = 0) or ((i = RecordCount) and (i < Nitems))) then
          if (Ceil(i / Nitems) <= 1) then
          begin
            if (RecordCount > Nitems) then
            begin
              Inc(Ndocto);
              SetCorrelativo(id_tipoDocto, Ndocto);
            end;
          end;
        Next;
      end;
      Inc(Ndocto);
      SetCorrelativo(id_tipoDocto, Ndocto);
    end;

  end;
end;

Function PreparaGuiaElectronica(id_mesa, id_transferencia,
  id_tipoDocto: integer; Folio: string): integer;
var
  s: string;
  Nitems, Ndocto, i, Count: integer;
  PUnitNeto: real;
  PrintDescto: boolean;
begin
  s := 'select d.id_articulo,a.nombre, sum(d.cantidad) as cant,a.precio, a.ultprecio, c.invxcompra '
    + ' from Detalle_transferencia d, articulo a , conversion_unid c ' +
    ' where d.id_articulo=a.id_articulo and d.id_transferencia=' +
    inttostr(id_transferencia) + ' and d.id_articulo=c.id_articulo ' +
    ' group by d.id_articulo,a.nombre,a.ultprecio';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  while not ModuloBD.qSS.Eof do
  begin
    if ULTPRECIOGUIATRANSFERENCIA then
      PUnitNeto := ModuloBD.qSS.FieldByName('ultprecio').asFloat /
        ModuloBD.qSS.FieldByName('invxcompra').asFloat
    else
      PUnitNeto := ModuloBD.qSS.FieldByName('precio').asFloat;

    s := 'insert into Detalle_Docto_cliente (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit,id_articulo)'
      + ' values (' + inttostr(id_mesa) + ',' + inttostr(id_tipoDocto) + ',' +
      Folio + ',''' + ModuloBD.qSS.FieldByName('nombre').AsString + ''',' +
      ModuloBD.qSS.FieldByName('cant').AsString + ',' + FloatToStr(PUnitNeto) +
      ',' + ModuloBD.qSS.FieldByName('id_articulo').AsString + ')';
    PQueryADO(ModuloBD.qSS2, s, 'e', '');

    s := 'insert into Detalle_Docto_transferencia (id_mesa,id_tipoDocto,Ndoc,desc_prod,cantidad,precioUnit,id_articulo)'
      + ' values (' + inttostr(id_mesa) + ',' + inttostr(id_tipoDocto) + ',' +
      Folio + ',''' + ModuloBD.qSS.FieldByName('nombre').AsString + ''',' +
      ModuloBD.qSS.FieldByName('cant').AsString + ',' + FloatToStr(PUnitNeto) +
      ',' + ModuloBD.qSS.FieldByName('id_articulo').AsString + ')';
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
      T.CopyFrom(s, s.size);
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

  with ModuloBD.qSS_Qlog do
  begin
    FormatSettings.ShortDateFormat := VSDFBD;
    sql.clear;
    sql.add('select DiaFiscal  from Conf_sistema');
    Open;
    DiaFiscal := FieldByName('diafiscal').AsString;
    Close;
    id_turno := FnSelectTurno;
    sql.clear;
    sql.add(Format('Insert into Operador_transaccion (id_operador,' +
      ' id_tipo_registro,Observacion,fecha,hora,id_mesa,id_producto,turno)' +
      ' values (%d,%d,''%s'',''%s'',''%s'',%d,%d,%d)',
      [id_operador, id_tipoRegistro, glosa, DiaFiscal, TimeToStr(time), id_mesa,
      id_producto, id_turno]));
    execsql;
    FormatSettings.ShortDateFormat := VSDFRPT;
  end;
end;

Function DtoS(Date: TDate): string;
begin
  FormatSettings.ShortDateFormat := 'mm/dd/yyyy';
  DtoS := DateToStr(Date);
end;

Procedure PConsumoArt(borigen, id_cgast, id_centroIngreso, mov, id_mov,
  id_articulo: integer; cant: real; Tipo, nombrecgasto: String);
var
  enstock, pUnitcompra, costoArt, saldoArt, StockARtAnt, CostoArtAnt: real;
  squery, vBOrigen, vBDestino, NombreBOrigen, NombreBDestino: string;
  Debe, Haber: String;
begin
  squery := 'select nombre from bodega where  id_bodega=' + inttostr(borigen);
  PQueryADO(ModuloBD.qSS3, squery, 'o', 'Transferencia: bodega Origen');
  NombreBOrigen := ModuloBD.qSS3.FieldByName('nombre').AsString;
  if Tipo = '' then
    vBOrigen := NombreBOrigen
  else
    vBOrigen := Tipo;

  // BY HSB ahora se usa el nombre del centro de gasto
  { squery := 'select nombre from centro_ingreso where id_centroIngreso=' +
    IntToStr(id_centroIngreso);
    PQueryADO(ModuloBD.qSS3, squery, 'o', 'Transferencia: bodega Origen');
    NombreBDestino := ModuloBD.qSS3.FieldByName('nombre').AsString;
    if Tipo = '' then
    vBDestino := NombreBDestino
    else
    vBDestino := NombreBOrigen; }

  vBDestino := nombrecgasto;

  // Costoart:=FnCostoActualArt(id_articulo);
  costoArt := FnCostoPromArtInv(id_articulo);
  CostoArtAnt := costoArt;
  saldoArt := FnSaldoArtBod(id_articulo, borigen) - cant;
  StockARtAnt := FnSaldoArtBod(id_articulo, borigen);
  squery := 'select top 1 preciounit, costounit from detmovart where id_articulo='
    + inttostr(id_articulo) + ' order by id_detmovart desc';
  PQueryADO(ModuloBD.qSS3, squery, 'o', 'Transferencia: bodega Origen');

  if not ModuloBD.qSS3.Eof then
  begin
    CostoArtAnt := ModuloBD.qSS3.FieldByName('costounit').asFloat;
    pUnitcompra := ModuloBD.qSS3.FieldByName('preciounit').asFloat;
  end
  else
  begin
    CostoArtAnt := costoArt;
    pUnitcompra := costoArt;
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
    + ' values (' + inttostr(id_mov) + ',' + '42,' // Consumos Directos
    + inttostr(id_mov) + ',' + inttostr(id_articulo) + ',' + N2BD(pUnitcompra) +
    ',' + Format('%12.2f', [cant]) + ',' + N2BD(enstock) + ',' // enstock
    + inttostr(borigen) + ',' + inttostr(borigen) + ',' + inttostr(id_cgast) +
    ',' + inttostr(mov) + ',' + Format('%12.2f', [saldoArt]) + ',' + Debe + ','
  // DEBE
    + Haber + ',' // HABER
    + Format('%12.2f', [saldoArt * costoArt]) + ',' +
    Format('%12.2f', [CostoArtAnt]) + ',' + Format('%12.2f', [StockARtAnt]) +
    ',' + Format('%12.2f', [costoArt]) + ',' + inttostr(id_centroIngreso) +
    ',''' + '[CD] ' + vBOrigen + ''',''' + vBDestino + '''' + ')';

  LogConsumoDirecto(squery, 'Proceso: Inserta en DetMovArt ');
  PQueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');
end;




Procedure NotaAjusteArt(vBOrigen, vBDestino: string;
  borigen, id_centroIngreso, mov, id_mov, id_articulo: integer;
  cant, pUnitcompra: real; nac: integer; haydiferenciaprecio: boolean;
  precioant: real; id_factura:integer);
var
  enstock, costoArt, saldoArt, Debe, Haber, StockARtAnt, CostoArtAnt,
    InvxCompra, Imp2: real;
  s, squery: string;
  xcostounit, xpreciounit, impx: real;
  cantunid, costoactual: real;
  CPP_NC,PrecioCompra,CantCompra:Real;
  CantNueva:real;
begin
  CostoArtAnt := FnCostoActualArt(id_articulo);
  StockARtAnt := FnSaldoArt(id_articulo); // FnSaldoArtBod(id_articulo,borigen);

  squery := 'select invxcompra,impuesto2 from articulo,conversion_unid where articulo.id_articulo='
    + inttostr(id_articulo) +
    ' and articulo.id_articulo=conversion_unid.id_articulo';
  PQueryADO(ModuloBD.qSS3, squery, 'o', 'NotaAjuesteArt');
  If not ModuloBD.qSS3.Eof then
    InvxCompra := ModuloBD.qSS3.FieldByName('invxcompra').asFloat
  else
    InvxCompra := StrToFloat('1.0');
  Imp2 := ModuloBD.qSS3.FieldByName('impuesto2').asFloat / 100;

  case nac of
    NOTA_CREDITO_CANT:
      begin // NOTA DE CREDITO POR DIFERENCIA   (CONST 5)
        saldoArt := FnSaldoArtBod(id_articulo, borigen) - (cant * InvxCompra);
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
        begin
          costoArt := (-1 * cant * (pUnitcompra * (1 + Imp2)) + StockARtAnt *
            CostoArtAnt) / enstock;
          xpreciounit := pUnitcompra;
          xcostounit := costoArt;
        end
        else
        begin
          costoArt := pUnitcompra;
          xpreciounit := pUnitcompra / (1 + Imp2);
          xcostounit := costoArt;
        end;

        // Costoart:=CostoArtAnt;

        squery := 'select * from stock_bodega where id_articulo=' +
          inttostr(id_articulo) + ' and id_bodega=' + inttostr(borigen);
        PQueryADO(ModuloBD.qSS3, squery, 'o', 'NotaAjuesteArt');

        If ModuloBD.qSS3.Eof then
          cant := ((cant * InvxCompra) * -1);

        PMovArtBodega(borigen, 1, id_articulo, (cant));
        cant := (cant) * -1;
        Costomedio2art(id_articulo, costoArt); // es en unidades de inventario
      end;

    {
      Nuevo proceso
      25/05/2022

      modificada nuevamente por erres. me apoyare en la tabla detalle_factura
      26/05/2022
    }
    NOTA_CREDITO_AMBAS: begin
        saldoArt := FnSaldoArtBod(id_articulo, borigen) - (cant * InvxCompra);
        enstock := FnSaldoArt(id_articulo) - (cant * InvxCompra);

        {
           Aqui debo obtener el precio y la cantidad q se digito en la factura
           26/05/2022
        }
        s:='select precio, cantidad from detalle_factura where id_factura='+IntToStr(id_factura)+' and id_articulo='+IntToStr(id_articulo);
        PQueryADO(ModuloBD.qSS3, s, 'o', '');
        PrecioCompra:=ModuloBD.qSS3.FieldByName('precio').AsFloat;
        CantCompra:=ModuloBD.qSS3.FieldByName('cantidad').AsFloat;
        CantNueva:=(CantCompra*InvxCompra)-(Cant*InvxCompra);
        if mov = 1 then  begin
            Debe := cant * InvxCompra * -1;
            Haber := 0;
        end
        else begin
              Debe := 0;
              Haber := cant * InvxCompra;
        end;

        cant := cant * InvxCompra;
        if enstock <> 0 then  begin
            //costoArt := (-1 * cant * (pUnitcompra * (1 + Imp2)) + StockARtAnt * CostoArtAnt) / enstock;
            CPP_NC:=((-1*Cant*PrecioCompra)+(StockArtAnt*CostoArtAnt))/enStock;
            CostoArt:=((-1*CantNueva*(pUnitcompra*(1+Imp2)))+(CPP_NC*enStock))/enStock;
            xpreciounit := pUnitcompra;
            xcostounit := costoArt;
        end
        else begin
              costoArt := pUnitcompra;
              xpreciounit := pUnitcompra / (1 + Imp2);
              xcostounit := costoArt;
        end;

        squery := 'select * from stock_bodega where id_articulo='+inttostr(id_articulo)+' and id_bodega=' + inttostr(borigen);
        PQueryADO(ModuloBD.qSS3, squery, 'o', 'NotaAjuesteArt');
        If ModuloBD.qSS3.Eof then
          cant := ((cant * InvxCompra) * -1);

        PMovArtBodega(borigen, 1, id_articulo, (cant));
        cant := (cant) * -1;
        Costomedio2art(id_articulo, costoArt); // es en unidades de inventario
    end;

    NOTA_DEBITO_CANT:
      begin // NOTA DE DEBITO POR CANT       (CONST 11)
        saldoArt := FnSaldoArtBod(id_articulo, borigen) + (cant * InvxCompra);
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

        costoArt := CostoArtAnt;

        squery := 'select * from stock_bodega where id_articulo=' +
          inttostr(id_articulo) + ' and id_bodega=' + inttostr(borigen);
        PQueryADO(ModuloBD.qSS3, squery, 'o', 'NotaAjuesteArt');
        If ModuloBD.qSS3.Eof then
          cant := cant * InvxCompra;

        PMovArtBodegaND(borigen, 1, id_articulo, (cant));
        // Funcion creada para establecer los Stock.
        // by Alex. 22/07/2008
        Costomedio2art(id_articulo, costoArt); // es en unidades de inventario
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
        begin
          costoArt := (enstock * CostoArtAnt + cant * pUnitcompra * (1 + Imp2))
            / enstock;
          xpreciounit := pUnitcompra;
          xcostounit := costoArt;

        end
        else
        begin
          costoArt := pUnitcompra;
          xpreciounit := pUnitcompra / (1 + Imp2);
          xcostounit := costoArt;
        end;
        Costomedio2art(id_articulo, costoArt); // es en unidades de inventario

      end;
    NOTA_AJUSTE_PREC:
      begin // NOTA DE CREDITO POR PRECIO
        saldoArt := FnSaldoArtBod(id_articulo, borigen);
        enstock := FnSaldoArt(id_articulo);
        Debe := 0; // cant*invxcompra;
        Haber := 0;

        costoArt := pUnitcompra;
        pUnitcompra := pUnitcompra / (1 + Imp2);
        Costomedio2art(id_articulo, costoArt); // es en unidades de inventario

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
          costoArt := ((enstock * CostoArtAnt + cant * pUnitcompra * (1 + Imp2))
            / enstock)
        else
          costoArt := pUnitcompra;

        Costomedio2art(id_articulo, costoArt); // es en unidades de inventario

      end;
    NOTA_AJUSTE_CANT:
      begin // NOTA DE AJUSTE VIENE LA INFORMACIN EN UNID DE INVENARIO DIRECTO
        saldoArt := FnSaldoArtBod(id_articulo, borigen);
        Debe := 0;
        Haber := 0;
        // costoArt := pUnitcompra * (1 + Imp2);
        costoArt := pUnitcompra;
        // CostoArtAnt := pUnitcompra;

        CostoArtAnt := precioant;
        StockARtAnt := FnSaldoArt(id_articulo);
        enstock := FnSaldoArt(id_articulo) - saldoArt + cant;
        saldoArt := cant; // NUEVO SALDO EN BODEGA POR AJUSTE
        SetSaldoArtBodega(borigen, id_articulo, cant); // SETEA STOCK_BODEGA

        // BY HSB
        if haydiferenciaprecio then
        begin

          squery := 'update articulo set SUBIDA_CLOUD=0,ultprecio= ''' +
            Format('%12.2f', [pUnitcompra / (1 + Imp2)]) + ''',precio = ''' +
            Format('%12.2f', [pUnitcompra]) + ''' where id_articulo=' +
            inttostr(id_articulo);

          PQueryADO(ModuloBD.qSS3, squery, 'e',
            ': actualizando precio de articulo');
          // se recalcula el punitcompra para efectos de impuesto2
          // pUnitcompra := pUnitcompra / (1 + Imp2);

          xcostounit := costoArt;
          pUnitcompra := pUnitcompra / (1 + Imp2);
          // xpreciounit := pUnitcompra * (1 + Imp2);
          xpreciounit := pUnitcompra;

        end
        else
        begin

          { squery := 'update articulo set SUBIDA_CLOUD=0,ultprecio= ''' +
            Format('%12.2f', [pUnitcompra]) + ''',precio = ''' +
            Format('%12.2f', [pUnitcompra * (1 + Imp2)]) + ''' where id_articulo='
            + IntToStr(id_articulo); }

          xcostounit := costoArt;
          pUnitcompra := pUnitcompra / (1 + Imp2);
          xpreciounit := pUnitcompra;
        end;

      end;

  end;

  // BY HSB se actualiza costocpp en receta_ingrediente  y receta
  s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo='
    + inttostr(id_articulo);
  ModuloBD.qSS4.sql.clear;
  ModuloBD.qSS4.sql.add(s);
  ModuloBD.qSS4.Open;

  ModuloBD.qSS4.First;
  While not ModuloBD.qSS4.Eof do
  begin

    s := 'select RECETAXINV from conversion_unid where id_articulo=' +
      inttostr(id_articulo);
    ModuloBD.qSS2.sql.clear;
    ModuloBD.qSS2.sql.add(s);
    ModuloBD.qSS2.Open;

    cantunid := ModuloBD.qSS4.FieldByName('cantidad').asFloat /
      ModuloBD.qSS2.FieldByName('RECETAXINV').asFloat;
    costoactual := xcostounit * cantunid;

    ModuloBD.qryexecute.Close;
    ModuloBD.qryexecute.sql.Text := 'update receta_ingrediente set costo=' +
      N2BD(costoactual) + ' where id_articulo=' + inttostr(id_articulo) +
      ' and id_receta=' + inttostr(ModuloBD.qSS4.FieldByName('id_receta')
      .asinteger);
    ModuloBD.qryexecute.execsql;

    s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='
      + inttostr(ModuloBD.qSS4.FieldByName('id_receta').asinteger);
    ModuloBD.qSS2.sql.clear;
    ModuloBD.qSS2.sql.add(s);
    ModuloBD.qSS2.Open;

    ModuloBD.qryexecute.Close;
    ModuloBD.qryexecute.sql.Text := 'update receta set costoporcion=' +
      N2BD(ModuloBD.qSS2.FieldByName('elcostoporcion').asFloat) +
      ' where id_receta=' + inttostr(ModuloBD.qSS4.FieldByName('id_receta')
      .asinteger);
    ModuloBD.qryexecute.execsql;

    ModuloBD.qSS4.Next;
  end;

  /// ////////////////////////////////////////////

  // bodega Origen

  squery := 'insert into detMovArt (id_mov, id_tipo,nmov,' +
    'id_articulo,PrecioUnit,cant,' + 'enstock,id_bodega,id_bodOrigen,' +
    ' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit,id_centroingreso,BOrigen,Bdestino)'
    + ' values (' + inttostr(id_mov) + ',' + inttostr(nac) + ',' +
    inttostr(id_mov) + ',' + inttostr(id_articulo) + ',' +
    N2BD(xpreciounit) + ','
  // + N2BD(Punitcompra*(1+imp2))+','
    + Format('%12.2f', [cant]) + ',' + N2BD(enstock) + ',' // enstock
    + inttostr(borigen) + ',' + inttostr(0) + ',' + inttostr(1) + ',' +
    inttostr(mov) + ',' + Format('%12.2f', [saldoArt]) + ',' +
    Format('%12.2f', [Debe]) + ',' // DEBE
    + Format('%12.2f', [Haber]) + ',' // HABER
    + Format('%12.2f', [saldoArt * costoArt]) + ',' +
    Format('%12.2f', [CostoArtAnt]) + ',' + Format('%12.2f', [StockARtAnt]) +
    ',' + Format('%12.2f', [xcostounit]) + ',' // costo unitario
    + inttostr(id_centroIngreso) + ',''' + vBOrigen + ''',''' + vBDestino +
    '''' + ')';

  LogNotAjuste(squery, 'Proceso: Inserta en DetMovArt');
  PQueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');

  // actualizando ultimo precio de compra

end;

//{Procedure NotaAjusteArt(vBOrigen, vBDestino: string;
//  borigen, id_centroIngreso, mov, id_mov, id_articulo: integer;
//  cant, pUnitcompra: real; nac: integer; haydiferenciaprecio: boolean;
//  precioant: real);
//var
//  enstock, costoArt, saldoArt, Debe, Haber, StockARtAnt, CostoArtAnt,
//    InvxCompra, Imp2: real;
//  s, squery: string;
//  xcostounit, xpreciounit, impx: real;
//  cantunid, costoactual: real;
//begin
//  CostoArtAnt := FnCostoActualArt(id_articulo);
//  StockARtAnt := FnSaldoArt(id_articulo); // FnSaldoArtBod(id_articulo,borigen);
//
//  squery := 'select invxcompra,impuesto2 from articulo,conversion_unid where articulo.id_articulo='
//    + inttostr(id_articulo) +
//    ' and articulo.id_articulo=conversion_unid.id_articulo';
//  PQueryADO(ModuloBD.qSS3, squery, 'o', 'NotaAjuesteArt');
//  If not ModuloBD.qSS3.Eof then
//    InvxCompra := ModuloBD.qSS3.FieldByName('invxcompra').asFloat
//  else
//    InvxCompra := StrToFloat('1.0');
//  Imp2 := ModuloBD.qSS3.FieldByName('impuesto2').asFloat / 100;
//
//  case nac of
//    NOTA_CREDITO_CANT, NOTA_CREDITO_AMBAS:
//      begin // NOTA DE CREDITO POR DIFERENCIA   (CONST 5)
//        saldoArt := FnSaldoArtBod(id_articulo, borigen) - (cant * InvxCompra);
//        enstock := FnSaldoArt(id_articulo) - (cant * InvxCompra);
//        // Validacion x Edicion de NC by Alex. 23/07/2008
//        if mov = 1 then
//        begin
//          Debe := cant * InvxCompra * -1;
//          Haber := 0;
//        end
//        else
//        begin
//          Debe := 0;
//          Haber := cant * InvxCompra;
//        end;
//
//        cant := cant * InvxCompra;
//
//        if enstock <> 0 then
//        begin
//          costoArt := (-1 * cant * (pUnitcompra * (1 + Imp2)) + StockARtAnt *
//            CostoArtAnt) / enstock;
//          xpreciounit := pUnitcompra;
//          xcostounit := costoArt;
//        end
//        else
//        begin
//          costoArt := pUnitcompra;
//          xpreciounit := pUnitcompra / (1 + Imp2);
//          xcostounit := costoArt;
//        end;
//
//        // Costoart:=CostoArtAnt;
//
//        squery := 'select * from stock_bodega where id_articulo=' +
//          inttostr(id_articulo) + ' and id_bodega=' + inttostr(borigen);
//        PQueryADO(ModuloBD.qSS3, squery, 'o', 'NotaAjuesteArt');
//        If ModuloBD.qSS3.Eof then
//          cant := ((cant * InvxCompra) * -1);
//
//        PMovArtBodega(borigen, 1, id_articulo, (cant));
//        cant := (cant) * -1;
//        Costomedio2art(id_articulo, costoArt); // es en unidades de inventario
//      end;
//    NOTA_DEBITO_CANT:
//      begin // NOTA DE DEBITO POR CANT       (CONST 11)
//        saldoArt := FnSaldoArtBod(id_articulo, borigen) + (cant * InvxCompra);
//        enstock := FnSaldoArt(id_articulo) + (cant * InvxCompra);
//        if mov = -1 then
//        begin
//          Debe := 0;
//          Haber := cant * InvxCompra * -1;
//        end
//        else
//        begin
//          Debe := cant * InvxCompra;
//          Haber := 0;
//        end;
//        cant := cant * InvxCompra;
//
//        costoArt := CostoArtAnt;
//
//        squery := 'select * from stock_bodega where id_articulo=' +
//          inttostr(id_articulo) + ' and id_bodega=' + inttostr(borigen);
//        PQueryADO(ModuloBD.qSS3, squery, 'o', 'NotaAjuesteArt');
//        If ModuloBD.qSS3.Eof then
//          cant := cant * InvxCompra;
//
//        PMovArtBodegaND(borigen, 1, id_articulo, (cant));
//        // Funcion creada para establecer los Stock.
//        // by Alex. 22/07/2008
//        Costomedio2art(id_articulo, costoArt); // es en unidades de inventario
//        // actualiza en articulo el precio=cpp
//        // Ahora multiplico la Cant * -1, si es (-)
//        if mov = -1 then
//          cant := cant * -1;
//
//      end;
//
//    NOTA_CREDITO_PREC:
//      begin // NOTA DE CREDITO POR PRECIO   (CONST 6)
//        saldoArt := FnSaldoArtBod(id_articulo, borigen);
//        enstock := FnSaldoArt(id_articulo);
//        Debe := 0; // cant*invxcompra;
//        Haber := 0;
//        pUnitcompra := pUnitcompra * -1;
//        cant := cant * InvxCompra;
//        If enstock <> 0 then
//        begin
//          costoArt := (enstock * CostoArtAnt + cant * pUnitcompra * (1 + Imp2))
//            / enstock;
//          xpreciounit := pUnitcompra;
//          xcostounit := costoArt;
//
//        end
//        else
//        begin
//          costoArt := pUnitcompra;
//          xpreciounit := pUnitcompra / (1 + Imp2);
//          xcostounit := costoArt;
//        end;
//        Costomedio2art(id_articulo, costoArt); // es en unidades de inventario
//
//      end;
//    NOTA_AJUSTE_PREC:
//      begin // NOTA DE CREDITO POR PRECIO
//        saldoArt := FnSaldoArtBod(id_articulo, borigen);
//        enstock := FnSaldoArt(id_articulo);
//        Debe := 0; // cant*invxcompra;
//        Haber := 0;
//
//        costoArt := pUnitcompra;
//        pUnitcompra := pUnitcompra / (1 + Imp2);
//        Costomedio2art(id_articulo, costoArt); // es en unidades de inventario
//
//      end;
//    NOTA_DEBITO_PREC:
//      begin // NOTA POR PRECIO
//        saldoArt := FnSaldoArtBod(id_articulo, borigen);
//        enstock := FnSaldoArt(id_articulo);
//        Debe := 0; // cant*invxcompra;
//        Haber := 0;
//        pUnitcompra := pUnitcompra;
//        cant := cant * InvxCompra;
//        If enstock <> 0 then
//          costoArt := ((enstock * CostoArtAnt + cant * pUnitcompra * (1 + Imp2))
//            / enstock)
//        else
//          costoArt := pUnitcompra;
//
//        Costomedio2art(id_articulo, costoArt); // es en unidades de inventario
//
//      end;
//    NOTA_AJUSTE_CANT:
//      begin // NOTA DE AJUSTE VIENE LA INFORMACIN EN UNID DE INVENARIO DIRECTO
//        saldoArt := FnSaldoArtBod(id_articulo, borigen);
//        Debe := 0;
//        Haber := 0;
//        // costoArt := pUnitcompra * (1 + Imp2);
//        costoArt := pUnitcompra;
//        // CostoArtAnt := pUnitcompra;
//
//        CostoArtAnt := precioant;
//        StockARtAnt := FnSaldoArt(id_articulo);
//        enstock := FnSaldoArt(id_articulo) - saldoArt + cant;
//        saldoArt := cant; // NUEVO SALDO EN BODEGA POR AJUSTE
//        SetSaldoArtBodega(borigen, id_articulo, cant); // SETEA STOCK_BODEGA
//
//        // BY HSB
//        if haydiferenciaprecio then
//        begin
//
//          squery := 'update articulo set SUBIDA_CLOUD=0,ultprecio= ''' +
//            Format('%12.2f', [pUnitcompra / (1 + Imp2)]) + ''',precio = ''' +
//            Format('%12.2f', [pUnitcompra]) + ''' where id_articulo=' +
//            inttostr(id_articulo);
//
//          PQueryADO(ModuloBD.qSS3, squery, 'e',
//            ': actualizando precio de articulo');
//          // se recalcula el punitcompra para efectos de impuesto2
//          // pUnitcompra := pUnitcompra / (1 + Imp2);
//
//          xcostounit := costoArt;
//          pUnitcompra := pUnitcompra / (1 + Imp2);
//          // xpreciounit := pUnitcompra * (1 + Imp2);
//          xpreciounit := pUnitcompra;
//
//        end
//        else
//        begin
//
//          { squery := 'update articulo set SUBIDA_CLOUD=0,ultprecio= ''' +
//            Format('%12.2f', [pUnitcompra]) + ''',precio = ''' +
//            Format('%12.2f', [pUnitcompra * (1 + Imp2)]) + ''' where id_articulo='
//            + IntToStr(id_articulo); }
//
//          xcostounit := costoArt;
//          pUnitcompra := pUnitcompra / (1 + Imp2);
//          xpreciounit := pUnitcompra;
//        end;
//
//      end;
//
//  end;
//
//  // BY HSB se actualiza costocpp en receta_ingrediente  y receta
//  s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo='
//    + inttostr(id_articulo);
//  ModuloBD.qSS4.sql.clear;
//  ModuloBD.qSS4.sql.add(s);
//  ModuloBD.qSS4.Open;
//
//  ModuloBD.qSS4.First;
//  While not ModuloBD.qSS4.Eof do
//  begin
//
//    s := 'select RECETAXINV from conversion_unid where id_articulo=' +
//      inttostr(id_articulo);
//    ModuloBD.qSS2.sql.clear;
//    ModuloBD.qSS2.sql.add(s);
//    ModuloBD.qSS2.Open;
//
//    cantunid := ModuloBD.qSS4.FieldByName('cantidad').asFloat /
//      ModuloBD.qSS2.FieldByName('RECETAXINV').asFloat;
//    costoactual := xcostounit * cantunid;
//
//    ModuloBD.qryexecute.Close;
//    ModuloBD.qryexecute.sql.Text := 'update receta_ingrediente set costo=' +
//      N2BD(costoactual) + ' where id_articulo=' + inttostr(id_articulo) +
//      ' and id_receta=' + inttostr(ModuloBD.qSS4.FieldByName('id_receta')
//      .asinteger);
//    ModuloBD.qryexecute.execsql;
//
//    s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='
//      + inttostr(ModuloBD.qSS4.FieldByName('id_receta').asinteger);
//    ModuloBD.qSS2.sql.clear;
//    ModuloBD.qSS2.sql.add(s);
//    ModuloBD.qSS2.Open;
//
//    ModuloBD.qryexecute.Close;
//    ModuloBD.qryexecute.sql.Text := 'update receta set costoporcion=' +
//      N2BD(ModuloBD.qSS2.FieldByName('elcostoporcion').asFloat) +
//      ' where id_receta=' + inttostr(ModuloBD.qSS4.FieldByName('id_receta')
//      .asinteger);
//    ModuloBD.qryexecute.execsql;
//
//    ModuloBD.qSS4.Next;
//  end;
//
//  /// ////////////////////////////////////////////
//
//  // bodega Origen
//
//  squery := 'insert into detMovArt (id_mov, id_tipo,nmov,' +
//    'id_articulo,PrecioUnit,cant,' + 'enstock,id_bodega,id_bodOrigen,' +
//    ' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit,id_centroingreso,BOrigen,Bdestino)'
//    + ' values (' + inttostr(id_mov) + ',' + inttostr(nac) + ',' +
//    inttostr(id_mov) + ',' + inttostr(id_articulo) + ',' +
//    N2BD(xpreciounit) + ','
//  // + N2BD(Punitcompra*(1+imp2))+','
//    + Format('%12.2f', [cant]) + ',' + N2BD(enstock) + ',' // enstock
//    + inttostr(borigen) + ',' + inttostr(0) + ',' + inttostr(1) + ',' +
//    inttostr(mov) + ',' + Format('%12.2f', [saldoArt]) + ',' +
//    Format('%12.2f', [Debe]) + ',' // DEBE
//    + Format('%12.2f', [Haber]) + ',' // HABER
//    + Format('%12.2f', [saldoArt * costoArt]) + ',' +
//    Format('%12.2f', [CostoArtAnt]) + ',' + Format('%12.2f', [StockARtAnt]) +
//    ',' + Format('%12.2f', [xcostounit]) + ',' // costo unitario
//    + inttostr(id_centroIngreso) + ',''' + vBOrigen + ''',''' + vBDestino +
//    '''' + ')';
//
//  LogNotAjuste(squery, 'Proceso: Inserta en DetMovArt');
//  PQueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');
//
//  // actualizando ultimo precio de compra
//
//end;

Procedure PDetMovArt(borigen, id_centroIngreso, mov, id_mov,
  id_articulo: integer; cant: real);
var
  pUnitcompra, costoArt, saldoArt, StockARtAnt, CostoArtAnt: real;
  squery, vBOrigen, vBDestino: string;
begin
  squery := 'update Stock_bodega set SUBIDA_CLOUD=0,cantidad=cantidad-' +
    FloatToStr(cant) + ' where id_bodega=' + inttostr(borigen) +
    ' and id_articulo=' + inttostr(id_articulo);
  PQueryADO(ModuloBD.qSS3, squery, 'e', 'PTransferArtBodega');

  squery := 'select nombre from bodega where  id_bodega=' + inttostr(borigen);
  PQueryADO(ModuloBD.qSS3, squery, 'o', 'Transferencia: bodega Origen');
  vBOrigen := ModuloBD.qSS3.FieldByName('nombre').AsString;

  squery := 'select nombre from centro_ingreso where id_centroIngreso=' +
    inttostr(id_centroIngreso);
  PQueryADO(ModuloBD.qSS3, squery, 'o', 'Transferencia: bodega Origen');
  vBDestino := ModuloBD.qSS3.FieldByName('nombre').AsString;

  costoArt := FnCostoActualArt(id_articulo);
  CostoArtAnt := costoArt;
  saldoArt := FnSaldoArtBod(id_articulo, borigen) - cant;
  StockARtAnt := FnSaldoArtBod(id_articulo, borigen);
  CostoArtAnt := costoArt;
  pUnitcompra := costoArt;
  // bodega Origen
  squery := 'insert into detMovArt (id_mov, id_tipo,nmov,' +
    'id_articulo,PrecioUnit,cant,' + 'enstock,id_bodega,id_bodOrigen,' +
    ' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit,id_centroingreso,BOrigen,Bdestino)'
    + ' values (' + inttostr(id_mov) + ',' + '1,' + inttostr(id_mov) + ',' +
    inttostr(id_articulo) + ',' + N2BD(pUnitcompra) + ',' +
    Format('%12.2f', [cant]) + ',' + '0,' // enstock
    + inttostr(borigen) + ',' + inttostr(borigen) + ',' +
    inttostr(id_centroIngreso) + ',' + inttostr(mov) + ',' +
    Format('%12.2f', [saldoArt]) + ',' + '0,' // DEBE
    + Format('%12.2f', [cant]) + ',' // HABER
    + Format('%12.2f', [saldoArt * costoArt]) + ',' +
    Format('%12.2f', [CostoArtAnt]) + ',' + Format('%12.2f', [StockARtAnt]) +
    ',' + Format('%12.2f', [costoArt]) + ',' + inttostr(id_centroIngreso) +
    ',''' + vBOrigen + ''',''' + vBDestino + '''' + ')';
  PQueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');
end;

// Se crea este procedimiento para las NOTAS DE DEBITO. by Alex 22/07/2008
Procedure PMovArtBodegaND(borigen, bdestino, id_articulo: integer; cant: real);
var
  pUnitcompra, costoArt, saldoArt, StockARtAnt, CostoArtAnt: real;
  s, nart, unidart: string;
begin
  s := 'select * from stock_bodega where id_bodega=' + inttostr(borigen) +
    ' and id_articulo=' + inttostr(id_articulo);
  PQueryADO(ModuloBD.qSS3, s, 'o', 'PTransferArtBodega');
  if not(ModuloBD.qSS3.Eof) then
  begin
    s := 'update Stock_bodega set SUBIDA_CLOUD=0,cantidad=cantidad +' +
      FloatToStr(cant) + ' where id_bodega=' + inttostr(borigen) +
      ' and id_articulo=' + inttostr(id_articulo);
    PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');
  end
  else
  begin
    s := 'select * from articulo where id_articulo=' + inttostr(id_articulo);
    PQueryADO(ModuloBD.qSS3, s, 'o', 'PTransferArtBodega');
    nart := ModuloBD.qSS3.FieldByName('nombre').AsString;
    s := 'insert into Stock_bodega (id_bodega,id_articulo,nombre,cantidad,unid)'
      + ' values (' + inttostr(borigen) + ',' + inttostr(id_articulo) + ',''' +
      nart + ''',' + N2BD(cant) + ',''' + nUnidInvArt(id_articulo) + ''')';
    PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');
  end;
end;
// --Fin procedimiento by Alex.

Procedure PMovArtBodega(borigen, bdestino, id_articulo: integer; cant: real);
var
  pUnitcompra, costoArt, saldoArt, StockARtAnt, CostoArtAnt: real;
  s, nart, unidart: string;
begin
  s := 'select * from stock_bodega where id_bodega=' + inttostr(borigen) +
    ' and id_articulo=' + inttostr(id_articulo);
  PQueryADO(ModuloBD.qSS3, s, 'o', 'PTransferArtBodega');
  if not(ModuloBD.qSS3.Eof) then
  begin
    s := 'update Stock_bodega set SUBIDA_CLOUD=0,cantidad=cantidad-' +
      FloatToStr(cant) + ' where id_bodega=' + inttostr(borigen) +
      ' and id_articulo=' + inttostr(id_articulo);
    PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');
  end
  else
  begin
    s := 'select * from articulo where id_articulo=' + inttostr(id_articulo);
    PQueryADO(ModuloBD.qSS3, s, 'o', 'PTransferArtBodega');
    nart := ModuloBD.qSS3.FieldByName('nombre').AsString;
    s := 'insert into Stock_bodega (id_bodega,id_articulo,nombre,cantidad,unid)'
      + ' values (' + inttostr(borigen) + ',' + inttostr(id_articulo) + ',''' +
      nart + ''',' + N2BD(cant) + ',''' + nUnidInvArt(id_articulo) + ''')';
    PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');

  end;

end;

Procedure SetSaldoArtBodega(borigen, id_articulo: integer; cant: real);
var
  pUnitcompra, costoArt, saldoArt, StockARtAnt, CostoArtAnt: real;
  s, nart, unidart: string;
begin
  s := 'select * from stock_bodega where id_bodega=' + inttostr(borigen) +
    ' and id_articulo=' + inttostr(id_articulo);
  PQueryADO(ModuloBD.qSS3, s, 'o', 'PTransferArtBodega');
  if not(ModuloBD.qSS3.Eof) then
  begin
    s := 'update Stock_bodega set SUBIDA_CLOUD=0,cantidad=' + FloatToStr(cant) +
      ' where id_bodega=' + inttostr(borigen) + ' and id_articulo=' +
      inttostr(id_articulo);
    PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');
  end
  else
  begin
    s := 'select * from articulo where id_articulo=' + inttostr(id_articulo);
    PQueryADO(ModuloBD.qSS3, s, 'o', 'PTrangsferArtBodega');
    nart := ModuloBD.qSS3.FieldByName('nombre').AsString;
    s := 'insert into Stock_bodega (id_bodega,id_articulo,nombre,cantidad,unid)'
      + ' values (' + inttostr(borigen) + ',' + inttostr(id_articulo) + ',''' +
      nart + ''',' + N2BD(cant) + ',''' + nUnidInvArt(id_articulo) + ''')';
    PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');

  end;

end;

Procedure PMovSubrecetaBodega(borigen, bdestino, id_subreceta: integer;
  cant: real);
var
  pUnitcompra, costoArt, saldoArt, StockARtAnt, CostoArtAnt: real;
  s, nsubreceta, unidad: string;
begin
  s := 'select * from subreceta_ingrediente where id_subreceta=' +
    inttostr(id_subreceta);
  PQueryADO(ModuloBD.qSS2, s, 'o', 'PTransferArtBodega');
  while not ModuloBD.qSS2.Eof do
  begin
    // cantidad exacta de articulos a mover en Stock_bodega definda en Cant
    s := 'update Stock_bodega set SUBIDA_CLOUD=0,cantidad=cantidad-' +
      FloatToStr(cant) + ' where id_bodega=' + inttostr(borigen) +
      ' and id_articulo=' + ModuloBD.qSS2.FieldByName('id_articulo').AsString;
    PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');
    ModuloBD.qSS2.Next;
  end;

  s := 'select * from stock_bodega where id_bodega=' + inttostr(bdestino) +
    ' and id_subreceta=' + inttostr(id_subreceta);
  PQueryADO(ModuloBD.qSS3, s, 'o', 'PTransferArtBodega');
  if not(ModuloBD.qSS3.Eof) then
  begin
    s := 'update Stock_bodega set SUBIDA_CLOUD=0,cantidad=cantidad+' +
      N2BD(cant) + ' where id_bodega=' + inttostr(bdestino) +
      ' and id_subreceta=' + inttostr(id_subreceta);
    PQueryADO(ModuloBD.qSS3, s, 'e', 'PTransferArtBodega');
  end
  else
  begin
    s := 'select s.nombre as nombre, u.nombre as unidad  from subreceta s,unidad u where s.unidProd=u.id_unidad and id_subreceta='
      + inttostr(id_subreceta);
    PQueryADO(ModuloBD.qSS3, s, 'o', 'PTransferArtBodega');
    nsubreceta := ModuloBD.qSS3.FieldByName('nombre').AsString;
    unidad := ModuloBD.qSS3.FieldByName('unidad').AsString;

    s := 'insert into Stock_bodega (id_bodega,id_subreceta,nombre,cantidad,unid)'
      + ' values (' + inttostr(bdestino) + ',' + inttostr(id_subreceta) + ','''
      + nsubreceta + ''',' + N2BD(cant) + ',''' + unidad + ''')';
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
    inttostr(id_articulo);
  PQueryADO(ModuloBD.qSS3, s, 'o', 'nUnidInvArt');
  nUnidInvArt := ModuloBD.qSS3.FieldByName('unidad').AsString;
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
  if ModuloBD.qSS.RecordCount >= 1 then
    while not ModuloBD.qSS.Eof do
    begin
      id_factura := ModuloBD.qSS.FieldByName('id_factura').asinteger;
      s := 'select sum(cantidad*precio) total , sum(imp1) imp1, sum(imp2) imp2 from detalle_factura where id_factura='
        + inttostr(id_factura);
      PQueryADO(ModuloBD.qSS3, s, 'o',
        'FormEOrd: ingresando detalle movimientos articulos');
      vtotal := ModuloBD.qSS3.FieldByName('total').asFloat;
      vimp1 := ModuloBD.qSS3.FieldByName('imp1').asFloat;
      vimp2 := ModuloBD.qSS3.FieldByName('imp2').asFloat;
      s := 'update factura set SUBIDA_CLOUD=0,' + ' total=' + N2BD(vtotal) +
        ', imp1=' + N2BD(vimp1) + ', imp2=' + N2BD(vimp2) + ' where id_factura='
        + inttostr(id_factura);
      PQueryADO(ModuloBD.qSS3, s, 'e',
        'FormEOrd: ingresando detalle movimientos articulos');
      ModuloBD.qSS.Next;
    end;
  s := 'select a.nombre,a.id_articulo from articulo a, conversion_unid c where a.id_articulo=c.id_articulo '
    + 'and (c.recetaxinv=0 or c.invxcompra=0)';
  PQueryADO(ModuloBD.qSS3, s, 'o', 'CHkBDIntegridad');
  while not(ModuloBD.qSS3.Eof) do
  begin
    ShowMessage('Artículo: (' + ModuloBD.qSS3.FieldByName('id_articulo')
      .AsString + ') ' + ModuloBD.qSS3.FieldByName('nombre').AsString +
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
    inttostr(id_articulo);
  PQueryADO(ModuloBD.qSS3, s, 'o', 'Proceso Recetas:');
  UnidRec2Inv := 1 / ModuloBD.qSS3.FieldByName('RecetaxInv').asFloat;
end;

Procedure PActMovArt(borigen, id_centroIngreso, mov, id_mov,
  id_articulo: integer; cant, enstock: real);
var
  pUnitcompra, costoArt, saldoArt, StockARtAnt, CostoArtAnt: real;
  squery, vBOrigen, vBDestino: string;
begin

  squery := 'select nombre from bodega where  id_bodega=' + inttostr(borigen);
  PQueryADO(ModuloBD.qSS3, squery, 'o', 'Transferencia: bodega Origen');
  vBOrigen := ModuloBD.qSS3.FieldByName('nombre').AsString;

  vBDestino := 'CIERRE PERIODO';

  costoArt := FnCostoActualArt(id_articulo);
  CostoArtAnt := costoArt;
  saldoArt := cant;
  StockARtAnt := 0; // FnSaldoArtBod(id_articulo,bOrigen);
  CostoArtAnt := costoArt;
  pUnitcompra := costoArt;
  // bodega Origen
  squery := 'insert into detMovArt (id_mov, id_tipo,nmov,' +
    'id_articulo,PrecioUnit,cant,' + 'enstock,id_bodega,id_bodOrigen,' +
    ' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit,id_centroingreso,BOrigen,Bdestino)'
    + ' values (' + inttostr(id_mov) + ',' + '1,' + inttostr(id_mov) + ',' +
    inttostr(id_articulo) + ',' + N2BD(pUnitcompra) + ',' +
    Format('%12.2f', [cant]) + ',' + N2BD(enstock) + ',' + inttostr(borigen) +
    ',' + inttostr(borigen) + ',' + inttostr(id_centroIngreso) + ',' +
    inttostr(mov) + ',' + Format('%12.2f', [saldoArt]) + ',' + '0,' // DEBE
    + Format('%12.2f', [0.0]) + ',' // HABER
    + Format('%12.2f', [saldoArt * costoArt]) + ',' +
    Format('%12.2f', [CostoArtAnt]) + ',' + Format('%12.2f', [StockARtAnt]) +
    ',' + Format('%12.2f', [costoArt]) + ',' + inttostr(id_centroIngreso) +
    ',''' + vBOrigen + ''',''' + vBDestino + '''' + ')';
  PQueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');

end;

Procedure Costomedio2art(id_articulo: integer; cpp: real);
var
  s: string;
  imp: real;
begin
  s := 'update articulo set Precio=' + N2BD(cpp) +
    ', subida_cloud=0 where id_articulo=''' + inttostr(id_articulo) + '''';
  PQueryADO(ModuloBD.qSS, s, 'e', 'Calculando CPP');

end;

function TienePrivilegio(id_operador, id_privilegio: integer): boolean;
var
  s: string;
begin
  s := 'select * from operador o, perfil p, perfil_privilegio pp where o.id_operador='
    + inttostr(id_operador) + ' and o.id_perfil=p.id_perfil' +
    ' and p.id_perfil=pp.id_perfil' + ' and pp.id_privilegio=' +
    inttostr(id_privilegio);
  PQueryADO(ModuloBD.qSS, s, 'o',
    'Edición Artículo:seleccionando max secuencia');
  if ModuloBD.qSS.RecordCount > 0 then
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
  Hola: PChar;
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
  if strtoint(Dest[r]) <> dv then
    isRut := false;

end;

function FnSelectTurno: integer;
var
  s: string;
  id_turno: integer;
begin
  s := 'select id_turno from turno where termino is null and fecha=''' +
    DiaFiscalBD + '''';
  PQueryADO(ModuloBD.qSS_Qwork, s, 'o', 'Cierre Diario:Arqueo');
  if not ModuloBD.qSS_Qwork.Eof then
    FnSelectTurno := ModuloBD.qSS_Qwork.FieldByName('id_turno').asinteger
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
      IPaddr := Concat(IPaddr, inttostr(Ord(HEnt^.h_addr_list^[i])) + '.');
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
  CAJA: String;
begin
  s := 'select max(id_turno) as id_turno from turno where termino is not null and fecha='''
    + DiaFiscalBD + '''';
  PQueryADO(ModuloBD.qSS_Qwork, s, 'o', 'Cierre Diario:Arqueo');
  id_turno := ModuloBD.qSS_Qwork.FieldByName('id_turno').asinteger + 1;
  s := 'insert into turno(fecha,id_turno,inicio,caja) values (' + '''' +
    DiaFiscalBD + ''',' + inttostr(id_turno) + ',' + '''' + TimeToStr(time) +
    ''',''' + CAJA + ''')';
  PQueryADO(ModuloBD.qSS_Qwork, s, 'e', 'Cierre Diario:Arqueo');
  FnIniciaTurno := id_turno;
end;

function FnCierraTurno: boolean;
var
  s: string;
  id_turno: integer;
begin
  s := 'select max(id_turno) as id_turno from turno where termino is null and fecha='''
    + DiaFiscalBD + '''';
  PQueryADO(ModuloBD.qSS_Qwork, s, 'o', 'Cierre Diario:Arqueo');
  id_turno := ModuloBD.qSS_Qwork.FieldByName('id_turno').asinteger;

  s := 'UPDATE turno set termino=''' + TimeToStr(time) + '''' +
    ' where id_turno=' + inttostr(id_turno) + ' and fecha=''' +
    DiaFiscalBD + '''';
  PQueryADO(ModuloBD.qSS_Qwork, s, 'e', 'Cierre Diario:Arqueo');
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
    id_bodega := ModuloBD.qSS.FieldByName('id_bodega').AsString;

  Nombre := ModuloBD.qSS.FieldByName('nombre').AsString;

  PQueryADO(ModuloBD.qSS, ' SELECT nombre FROM unidad u,conversion_unid c ' +
    ' WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo =''' + articulo
    + '''', 'o', 'Agregando al Stock (shared)');
  If ModuloBD.qSS.Eof then
    unidad := 'Sin Unidad'
  else
    unidad := ModuloBD.qSS.FieldByName('nombre').AsString;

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
    PQueryADO(ModuloBD.qSS,
      'UPDATE stock_bodega SET SUBIDA_CLOUD=0,cantidad = cantidad + ''' +
      Format('%12.2f', [cantidad]) + ''' ' + ' WHERE id_articulo=''' + articulo
      + ''' AND id_bodega=''' + id_bodega + '''', 'e',
      'Agregando al Stock (shared)')

end;

Procedure AgregaAStockBodega(articulo: string; cantidad: real);
// usar cantidad en unidades de inventario
var
  bodega, Nombre, unidad: string;
begin
  PQueryADO(ModuloBD.qSS,
    'SELECT id_bodega,nombre FROM articulo WHERE id_articulo=''' + articulo +
    '''', 'o', 'Agregando al Stock (shared)');
  bodega := ModuloBD.qSS.FieldByName('id_bodega').AsString;
  Nombre := ModuloBD.qSS.FieldByName('nombre').AsString;

  PQueryADO(ModuloBD.qSS, ' SELECT nombre FROM unidad u,conversion_unid c ' +
    ' WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo =''' + articulo
    + '''', 'o', 'Agregando al Stock (shared)');
  If ModuloBD.qSS.Eof then
    unidad := 'Sin Unidad'
  else
    unidad := ModuloBD.qSS.FieldByName('nombre').AsString;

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
    PQueryADO(ModuloBD.qSS,
      'UPDATE stock_bodega SET SUBIDA_CLOUD=0, cantidad = cantidad + ''' +
      Format('%12.2f', [cantidad]) + ''' ' + ' WHERE id_articulo=''' + articulo
      + ''' AND id_bodega=''' + bodega + '''', 'e',
      'Agregando al Stock (shared)')

end;

Procedure SumaStockBodega(articulo: string; bodega: string; cantidad: real);
// usar cantidad en unidades de inventario
var
  Nombre, unidad: string;
begin
  PQueryADO(ModuloBD.qSS, 'SELECT nombre FROM articulo WHERE id_articulo=''' +
    articulo + '''', 'o', 'Sumando al Stock (shared)');
  Nombre := ModuloBD.qSS.FieldByName('nombre').AsString;

  PQueryADO(ModuloBD.qSS, ' SELECT nombre FROM unidad u,conversion_unid c ' +
    ' WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo =''' + articulo
    + '''', 'o', 'Sumando al Stock (shared)');
  If ModuloBD.qSS.Eof then
    unidad := 'Sin Unidad'
  else
    unidad := ModuloBD.qSS.FieldByName('nombre').AsString;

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
    PQueryADO(ModuloBD.qSS,
      'UPDATE stock_bodega SET SUBIDA_CLOUD=0,cantidad = cantidad + ''' +
      Format('%12.2f', [cantidad]) + ''' ' + ' WHERE id_articulo=''' + articulo
      + ''' AND id_bodega=''' + bodega + '''', 'e', 'Sumando al Stock (shared)')

end;

Procedure RebajaStockBodega(articulo: string; bodega: string; cantidad: real);
// usar cantidad en unidades de inventario
var
  Nombre, unidad: string;
begin
  PQueryADO(ModuloBD.qSS, 'SELECT nombre FROM articulo WHERE id_articulo=''' +
    articulo + '''', 'o', 'Rebajando al Stock (shared)');
  Nombre := ModuloBD.qSS.FieldByName('nombre').AsString;

  PQueryADO(ModuloBD.qSS, ' SELECT nombre FROM unidad u,conversion_unid c ' +
    ' WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo =''' + articulo
    + '''', 'o', 'Rebajando al Stock (shared)');
  If ModuloBD.qSS.Eof then
    unidad := 'Sin Unidad'
  else
    unidad := ModuloBD.qSS.FieldByName('nombre').AsString;

  PQueryADO(ModuloBD.qSS, 'SELECT * FROM stock_bodega WHERE id_articulo=''' +
    articulo + ''' AND id_bodega=''' + bodega + '''', 'o',
    'Rebajando al Stock (shared)');
  If ModuloBD.qSS.Eof then
    PQueryADO(ModuloBD.qSS,
      'INSERT INTO stock_bodega (ID_BODEGA,ID_ARTICULO,CANTIDAD,UNID,NOMBRE) VALUES ('
      + '''' + bodega + ''',' + '''' + articulo + ''',' + '''' +
      Format('%12.2f', [cantidad * -1]) + ''',' // cantidad negativa
      + '''' + unidad + ''',' + '''' + Nombre + ''')', 'e',
      'Rebajando al Stock (shared)')
  else
    PQueryADO(ModuloBD.qSS,
      'UPDATE stock_bodega SET SUBIDA_CLOUD=0,cantidad = cantidad - ''' +
      Format('%12.2f', [cantidad]) + ''' ' + ' WHERE id_articulo=''' + articulo
      + ''' AND id_bodega=''' + bodega + '''', 'e',
      'Rebajando al Stock (shared)')

end;

Procedure ActualizaStockBodega(articulo: string; bodega: string;
  cantidad: real); // usar cantidad en unidades de inventario
var
  Nombre, unidad: string;
begin
  PQueryADO(ModuloBD.qSS, 'SELECT nombre FROM articulo WHERE id_articulo=''' +
    articulo + '''', 'o', 'Actualizando Stock (shared)');
  Nombre := ModuloBD.qSS.FieldByName('nombre').AsString;

  PQueryADO(ModuloBD.qSS, ' SELECT nombre FROM unidad u,conversion_unid c ' +
    ' WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo =''' + articulo
    + '''', 'o', 'Actualizando Stock (shared)');
  If ModuloBD.qSS.Eof then
    unidad := 'Sin Unidad'
  else
    unidad := ModuloBD.qSS.FieldByName('nombre').AsString;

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
    PQueryADO(ModuloBD.qSS,
      'UPDATE stock_bodega SET SUBIDA_CLOUD=0,cantidad = ''' + Format('%12.2f',
      [cantidad]) + ''' ' + ' WHERE id_articulo=''' + articulo +
      ''' AND id_bodega=''' + bodega + '''', 'e', 'Actualiza Stock (shared)')

end;

Function StrOKorNull(cadena: string): string;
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
    Result := QuotedStr(tmp);
  end;
end;

function GetLocalIP: AnsiString;
type
  TaPInAddr = array [0 .. 10] of PInAddr;
  PaPInAddr = ^TaPInAddr;
var
  phe: pHostEnt;
  pptr: PaPInAddr;
  buffer: array [0 .. 63] of AnsiChar; // PAnsiChar;
  i: integer;
  GInitData: TWSAData;
begin
  WSAStartup($101, GInitData);
  Result := '';
  GetHostName(buffer, SizeOf(buffer));
  phe := GetHostByName(buffer);
  if phe = nil then
    Exit;
  pptr := PaPInAddr(phe^.h_addr_list);
  i := 0;
  while pptr^[i] <> nil do
  begin
    Result := AnsiString(inet_ntoa(pptr^[i]^));
    Inc(i);
  end;
  WSACleanup;
end;

Function EasyPos_Caducado: boolean;
var
  resto: integer;
begin
  Result := false;
  ModuloBD.qSS3.sql.clear;
  ModuloBD.qSS3.sql.add('SELECT folio FROM conf_sistema');

  try
    ModuloBD.qSS3.Open;
  except
    ModuloBD.qSS3.Close;
    Exit;
  end;

  if Trim(ModuloBD.qSS.FieldByName('folio').AsString) = '' then
  begin
    ModuloBD.qSS3.Close;
    Exit;
  end;

  resto := ModuloBD.qSS3.FieldByName('folio').asinteger;

  If resto <= 0 then
  begin
    ShowMessage('EL PROGRAMA HA CADUCADO Y SE CERRARÁ.' + #13#13 +
      'COMUNIQUESE CON METHODO LTDA.');
    Result := true;
  end
  else If resto <= 3 then
  begin
    ModuloBD.qSS3.Close;
    ShowMessage('SE LE INFORMA QUE QUEDAN ' + inttostr(resto) +
      ' DIAS PARA QUE CADUQUE EL PROGRAMA.' + #13#13 +
      'COMUNIQUESE CON METHODO LTDA.');
  end;

  ModuloBD.qSS3.Close;
end;

function ActualizaVersion(version: integer): boolean;
var
  s: string;
begin
  // frmregistra.SBAR.SimpleText:='ACTUALIZANDO VERSIÓN...POR FAVOR ESPERE';
  case version of
    20030510:
      begin
        s := 'alter table rptcingreso add  ingresoci numeric';
        VersionOk := PQueryADO(ModuloBD.qSS_qAdd, s, 'e', 'ActualizaBD') and
          VersionOk;
        if not VersionOk then
          Writeln(arch, 'Error ' + inttostr(VersionEasyPOS) + ':' + s);
        s := 'update detmovart set id_boddestino=0 where bdestino like ''CI%''';
        VersionOk := PQueryADO(ModuloBD.qSS_qAdd, s, 'e', 'ActualizaBD') and
          VersionOk;
        if not VersionOk then
          Writeln(arch, 'Error ' + inttostr(VersionEasyPOS) + ':' + s);
      end;
    20060517:
      begin
        s := ' ALTER TABLE stock_bodega ADD STOCKINI decimal(11,2) default null;';
        VersionOk := PQueryADO(ModuloBD.qSS_qAdd, s, 'e', 'ActualizaBD');
        if not VersionOk then
          Writeln(arch, 'Error:' + s);
      end;
    20060714:
      begin
        s := ' ALTER TABLE ventahist ADD preciounitneto float';
        VersionOk := PQueryADO(ModuloBD.qSS_qAdd, s, 'e', 'ActualizaBD') and
          VersionOk;
        if not VersionOk then
          Writeln(arch, 'Error ' + inttostr(VersionEasyPOS) + ':' + s);
        s := 'select iva from conf_sistema';
        PQueryADO(ModuloBD.qSS_qAdd, s, 'o', 'ActualizaBD');
        iva := 1 + ModuloBD.qSS_qAdd.FieldByName('iva').asFloat / 100;
        s := 'update ventahist set preciounitneto=preciounit/' + N2BD(iva);
        VersionOk := PQueryADO(ModuloBD.qSS_qAdd, s, 'e', 'ActualizaBD') and
          VersionOk;
        if not VersionOk then
          Writeln(arch, 'Error ' + inttostr(VersionEasyPOS) + ':' + s);
      end;
    20061226:
      begin
        s := ' ALTER TABLE rptStockPer ADD id_periodo Integer';
        VersionOk := PQueryADO(ModuloBD.qSS_qAdd, s, 'e', 'ActualizaBD') and
          VersionOk;
        s := ' ALTER TABLE Periodo ADD Estado char, add Id_mov Integer';
        VersionOk := PQueryADO(ModuloBD.qSS_qAdd, s, 'e', 'ActualizaBD') and
          VersionOk;
        if not VersionOk then
          Writeln(arch, 'Error ' + inttostr(VersionEasyPOS) + ':' + s);
        s := 'alter table rptstockper add foreign key(id_periodo) references Periodo(id_periodo);';
        VersionOk := PQueryADO(ModuloBD.qSS_qAdd, s, 'e', 'ActualizaBD') and
          VersionOk;
        if not VersionOk then
          Writeln(arch, 'Error ' + inttostr(VersionEasyPOS) + ':' + s);
        s := 'update movart set tipo=10 where descripcion like ''rebaje%''';
        VersionOk := PQueryADO(ModuloBD.qSS_qAdd, s, 'e', 'ActualizaBD') and
          VersionOk;
        if not VersionOk then
          Writeln(arch, 'Error ' + inttostr(VersionEasyPOS) + ':' + s);

      end;

  end;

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
  id_perfil := ModuloBD.qSS.FieldByName('id_perfil').AsString;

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

  sql := 'select * from perfil_privilegio where id_perfil=''' + Trim(id_perfil)
    + ''' and id_privilegio=243';
  PQueryADO(ModuloBD.qSS, sql, 'o',
    'Consulta privilegio 243 - edicion documentos');

  // SI ES EL USUARIO ACTUAL Y TIENE PRIVILEGIO
  if Not ModuloBD.qSS.Eof then
  begin
    Edita_precio := true;

  end
  else
  begin
    Edita_precio := false;

  end;

  sql := 'select * from perfil_privilegio where id_perfil=''' + Trim(id_perfil)
    + ''' and id_privilegio=249';
  PQueryADO(ModuloBD.qSS, sql, 'o',
    'Consulta privilegio 249 -No Modifica flete');
  if not ModuloBD.qSS.Eof then
    MODIFICA_FLETE := true
  else
    MODIFICA_FLETE := false;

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
  id_perfil := ModuloBD.qSS.FieldByName('id_perfil').AsString;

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
    + inttostr(id_articulo) +
    ' and articulo.id_articulo=conversion_unid.id_articulo';
  PQueryADO(ModuloBD.qSS3, s, 'o', 'Proceso Recetas:');
  If not ModuloBD.qSS3.Eof then
    InvxCompra := ModuloBD.qSS3.FieldByName('invxcompra').asFloat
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
    + inttostr(id_articulo) +
    ' and articulo.id_articulo=conversion_unid.id_articulo';
  PQueryADO(ModuloBD.qSS3, s, 'o', 'Proceso Recetas:');
  If not ModuloBD.qSS3.Eof then
    Imp2 := ModuloBD.qSS3.FieldByName('impuesto2').asFloat
  else
    Imp2 := StrToFloat('0');
  FnImp2Art := Imp2 / 100;
end;

// ********************************************************************************//
end.
