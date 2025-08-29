unit DmBD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, decgral, Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Comp.Client,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet, dxCore, cxClasses, cxContainer, cxEdit, cxLookAndFeels,
  dxSkinsForm;

type
  TModuloBD = class(TDataModule)
    DSPos1: TDataSource;
    DSFam: TDataSource;
    DSGral: TDataSource;
    DSBodega: TDataSource;
    DSUnid: TDataSource;
    DSGrArt: TDataSource;
    bd_sqlserver: TADOConnection;
    qSS1: TADOQuery;
    qSS2: TADOQuery;
    qSS3: TADOQuery;
    qSS: TADOQuery;
    SS_Sistema: TADOTable;
    SS_SistemaRUT: TWideStringField;
    SS_SistemaNOMBRE: TWideStringField;
    SS_SistemaDIRECCION: TWideStringField;
    SS_SistemaID_CONF: TAutoIncField;
    SS_SistemaTELEFONO: TWideStringField;
    SS_SistemaFAX: TWideStringField;
    SS_Sistemaemail: TWideStringField;
    SS_SistemaLOGO: TBlobField;
    SS_SistemaRUTCONTACTO: TWideStringField;
    SS_SistemaCONTACTO: TWideStringField;
    SS_SistemaTEL_CONTACTO: TWideStringField;
    SS_SistemaOBSERVACION: TWideStringField;
    SS_SistemaDIAFISCAL: TDateField;
    SS_SistemaCOMISION: TFloatField;
    SS_SistemaERROR: TWideStringField;
    SS_SistemaIMP: TFloatField;
    SS_SistemaPIE1: TWideStringField;
    SS_SistemaPIE2: TWideStringField;
    SS_SistemaPIE3: TWideStringField;
    SS_SistemaPIE4: TWideStringField;
    SS_SistemaPIE5: TWideStringField;
    SS_SistemaPIE6: TWideStringField;
    SS_SistemaPIE7: TWideStringField;
    SS_SistemaPIE8: TWideStringField;
    SS_SistemaPIE9: TWideStringField;
    SS_SistemaPIE10: TWideStringField;
    SS_SistemaCUENTACIERRE: TIntegerField;
    SS_SistemaBD: TIntegerField;
    SS_Sistemaversion: TIntegerField;
    SS_Sistemacodigo: TWideStringField;
    SS_Sistemaw: TIntegerField;
    SS_Sistemacosteo: TIntegerField;
    SS_SistemaIVA: TFloatField;
    SS_Sistemanservidor: TWideStringField;
    SS_Sistemaarqueo: TIntegerField;
    SS_Sistemaid_local: TIntegerField;
    SS_Sistemaglosa_convenio: TWideStringField;
    SS_Sistemapie_adicional: TWideMemoField;
    SS_SistemaFOLIO: TIntegerField;
    SS_SistemaCIERRE_INICIADO: TIntegerField;
    SS_Sistemacierre_turno: TIntegerField;
    SS_Sistemacierre_diario: TIntegerField;
    SS_SistemaPRECIERRE: TIntegerField;
    SS_Sistemasincronizador: TIntegerField;
    SS_SistemaNOMBRE_CLIENTE: TWideStringField;
    SS_SistemaRUT_CLIENTE: TIntegerField;
    SS_SistemaDV_CLIENTE: TWideStringField;
    SS_SistemaVALOR_TIPO_CAMBIO: TFloatField;
    SS_SistemaFOLIO_MONITOR: TIntegerField;
    SS_SistemaCOMUNA: TWideStringField;
    SS_SistemaCIUDAD: TWideStringField;
    SS_SistemaACTIVIDAD_ECONOMICA: TWideStringField;
    SS_SistemaID_LOCAL_SII: TIntegerField;
    SS_SistemaRUT_DOCTO_ELECTRONICO: TIntegerField;
    SS_SistemaDV_DOCTO_ELECTRONICO: TWideStringField;
    SS_SistemaNOMBRE_DOCTO_ELECTRONICO: TWideStringField;
    SS_SistemaGIRO_DOCTO_ELECTRONICO: TWideStringField;
    SS_SistemaCARPETA_DOCTO_ELECTRONICO: TWideStringField;
    SS_SistemaOFICINA_SII_DOCTO_ELECTRONICO: TWideStringField;
    SS_SistemaRESOLUCION_SII: TWideStringField;
    SS_SistemaURL_CONSULTA_BOLETA: TWideStringField;
    SS_SistemaURL_SERVICIO_SCOTIAPESOS: TWideStringField;
    SS_SistemaCASA_MATRIZ_DTE: TWideStringField;
    SS_SistemaCALLE_CASA_MATRIZ_DTE: TWideStringField;
    SS_SistemaCOMUNA_CASA_MATRIZ_DTE: TWideStringField;
    SS_SistemaCIUDAD_CASA_MATRIZ_DTE: TWideStringField;
    SS_SistemaURL_FACTURACION_ACEPTA: TWideStringField;
    SS_SistemaURL_ECOMMERCE: TWideStringField;
    SS_SistemaURL_SERVIDOR_IMPRESION: TWideStringField;
    SS_SistemaPUERTO_SERVIDOR_IMPRESION: TWideStringField;
    SS_SistemaURL_SERVIDOR_SUBE_CLOUD: TWideStringField;
    SS_Sistematiempo_alert_1: TIntegerField;
    SS_Sistematiempo_alert_2: TIntegerField;
    SS_Sistematiempo_alert_3: TIntegerField;
    SS_SistemaSUBE_COSTOS_STOCK: TIntegerField;
    SS_SistemaCOMUNA_LOCAL: TWideStringField;
    SS_SistemaCIUDAD_LOCAL: TWideStringField;
    SS_SistemaCODIGO_VERSION: TWideStringField;
    SS_SistemaRUTA_TRANSFORMACION: TWideStringField;
    SS_SistemaVERSION_MINIMA_TABLET: TWideStringField;
    SS_SistemaVERSION_ACTUAL_TABLET: TWideStringField;
    SS_SistemaESTADO_CLIENTE_PAGO: TIntegerField;
    SS_SistemaFBH_ID: TIntegerField;
    SS_Sistemaid_cloud: TWideStringField;
    SS_Sistemav_servicios_bajada: TWideStringField;
    SS_Sistemav_servicios_subida: TWideStringField;
    SS_Sistemaurl_onepay: TWideStringField;
    SS_SistemaURL_SERVIDOR_BAJA_CLOUD: TWideStringField;
    SS_Sistemaestado_sincronizacion: TIntegerField;
    SS_Sistemaultima_sincronizacion: TDateTimeField;
    SS_SistemaCONEX_CLOUD: TIntegerField;
    SS_SistemaURL_SERVIDOR_WS: TWideStringField;
    SS_SistemaCIERREDIAFISCAL: TDateField;
    SS_SistemaKEY_AUTORIZACION_TBK: TWideStringField;
    SS_SistemaURL_POS_TBK: TWideStringField;
    SS_SistemaCAMPO_DOCUMENTO_MAQUIPAN: TWideStringField;
    SS_SistemaCAMPO_DOCUMENTO_TRANSBANK: TWideStringField;
    SS_SistemaSUBIDA_CLOUD: TIntegerField;
    SS_SistemaZONA_HORARIA: TWideStringField;
    SS_SistemaURL_TIMEZONE_API: TWideStringField;
    SS_SistemaDIFERENCIA_MIN_WAR: TIntegerField;
    SS_SistemaDIFERENCIA_MIN_APK: TIntegerField;
    SS_SistemaURL_CENTRAL: TWideStringField;
    qSS4: TADOQuery;
    qSSArt: TADOQuery;
    qSS_QFac: TADOQuery;
    qSS_QBarra: TADOQuery;
    qSS_Q2: TADOQuery;
    qSS_Q3: TADOQuery;
    qSS_Query1: TADOQuery;
    qSS_Q1: TADOQuery;
    qSS_QOrden: TADOQuery;
    qSS_QLee1: TADOQuery;
    qSS_QBorr: TADOQuery;
    qSS_QCierraFn: TADOQuery;
    qSS_QLLena: TADOQuery;
    qSS_QLee: TADOQuery;
    qSS_Qiva: TADOQuery;
    qSS_Quita: TADOQuery;
    qSS_QAct: TADOQuery;
    qSS_QueryRec: TADOQuery;
    qSS_qDelArt1: TADOQuery;
    qSS_qDelArt2: TADOQuery;
    qSS_qDelArt3: TADOQuery;
    qSS_QARt: TADOQuery;
    qSS_Qinserta: TADOQuery;
    qSS_Q5: TADOQuery;
    qSS_QEstado: TADOQuery;
    qSS_QMod: TADOQuery;
    qSS_Qsel: TADOQuery;
    qSS_QProv: TADOQuery;
    qSS_Articulo: TADOQuery;
    qSS_QArtProv: TADOQuery;
    qSS_QArtProv1: TADOQuery;
    qSS_QShowFactura: TADOQuery;
    qSS_QLockFactura: TADOQuery;
    qSS_QGuarda1: TADOQuery;
    qSS_QGuarda: TADOQuery;
    qSS_QueryArt: TADOQuery;
    qSS_QProducto: TADOQuery;
    qSS_QLeerReceta: TADOQuery;
    qSS_NGuia: TADOQuery;
    qSS_NFactura: TADOQuery;
    qSS_QuerySoftland: TADOQuery;
    qSS_QueryDetalle: TADOQuery;
    qSS_qAdd: TADOQuery;
    qSS_Operador: TADOQuery;
    qSS_QNP: TADOQuery;
    qSS_Query2: TADOQuery;
    qSS_QLineaStock: TADOQuery;
    qSS_QFamilia: TADOQuery;
    qSS_QCargada: TADOQuery;
    qSS_QPedido: TADOQuery;
    qSS_QVentaHist: TADOQuery;
    qSS_Qtrans: TADOQuery;
    qSS_Qtransformacion: TADOQuery;
    qSS_QDettransformacion: TADOQuery;
    qSS_QFunInv: TADOQuery;
    qSS_QInserTrans: TADOQuery;
    qSS_QStock: TADOQuery;
    qSS_QSource: TADOQuery;
    qSS_QTarget: TADOQuery;
    qSS_Qimp: TADOQuery;
    qSS_Qwork: TADOQuery;
    qSS_Q4: TADOQuery;
    qSS_TUnidad: TADOQuery;
    qSS_SubReceta: TADOQuery;
    qSS_qm: TADOQuery;
    qSS_qRefDTE: TADOQuery;
    qSS_QExcel: TADOQuery;
    qSS_NP: TADOQuery;
    qSS_Query3: TADOQuery;
    qSS_Query5: TADOQuery;
    qSS_Qrebaje: TADOQuery;
    qSS_Query4: TADOQuery;
    qSS_qMoneda: TADOQuery;
    qSS_Q: TADOQuery;
    qSS_Q_MC: TADOQuery;
    qSS_QMenuChino: TADOQuery;
    qSS_QProdMod: TADOQuery;
    qSS_Query: TADOQuery;
    qSS_QModificador: TADOQuery;
    qSS_QCocinaEstados: TADOQuery;
    qSS_QStockRecetas: TADOQuery;
    qSS_QConversion: TADOQuery;
    qSS_QRecProduccion: TADOQuery;
    qSS_QAproduccion: TADOQuery;
    qSS_QProductoReceta: TADOQuery;
    qSS_QProductoStock: TADOQuery;
    qSS_QRazones: TADOQuery;
    qSS_QMaximo: TADOQuery;
    qSS_QPeriodoAtencion: TADOQuery;
    qSS_QImpresora: TADOQuery;
    qSS_QImpresoraCopia: TADOQuery;
    qSS_QImpresoraBackup: TADOQuery;
    qSS_QBodegas: TADOQuery;
    qSS_Qcpc: TADOQuery;
    qSS_QExiste: TADOQuery;
    qSS_QClaseProducto: TADOQuery;
    qSS_QEliminar: TADOQuery;
    qSS_QMonitor: TADOQuery;
    qSS_QParametro: TADOQuery;
    qSS_Qmail: TADOQuery;
    qSS_QSM: TADOQuery;
    qSS_QClaseProductoCFG: TADOQuery;
    qSS_QFPago: TADOQuery;
    qSS_QShared1: TADOQuery;
    qSS_Qlog: TADOQuery;
    qSS_QLlenaGr: TADOQuery;
    qSS_QP: TADOQuery;
    qSS_QProveedor: TADOQuery;
    qSS_QProductoExiste: TADOQuery;
    qSS_QDetalles: TADOQuery;
    qSS_QMermas: TADOQuery;
    qSS_QMaximo2: TADOQuery;
    qSS_QCodigos: TADOQuery;
    qSS_QActualiza: TADOQuery;
    qSS_QArt2: TADOQuery;
    qSS_QueryOC: TADOQuery;
    qSS_Impues2: TADOQuery;
    qSS_Table1: TADOQuery;
    qSS_QCompra: TADOQuery;
    qSS_QMod1: TADOQuery;
    qSS_QCli: TADOQuery;
    qSS_QOCFac: TADOQuery;
    qSS_QCaja: TADOQuery;
    qSS_QPantalla: TADOQuery;
    qSS_QFiltro: TADOQuery;
    qSS_QDetalleMesa: TADOQuery;
    qSS_QVentas: TADOQuery;
    qSS_QPCodigo: TADOQuery;
    qSS_QConf_sistema: TADOQuery;
    qSS_ConOC: TADOQuery;
    qSS_DetOrden: TADOQuery;
    qSS_QBode1: TADOQuery;
    qSS_QEdita1: TADOQuery;
    qSS_SQL: TADOQuery;
    qSS_QBode: TADOQuery;
    qSS_QBode2: TADOQuery;
    qSS_QEdita: TADOQuery;
    qSS_QCosto: TADOQuery;
    qSS_QPInv: TADOQuery;
    qSS_Qbusca: TADOQuery;
    qSS_Qguia: TADOQuery;
    qSS_QProd: TADOQuery;
    qSS_QArPr: TADOQuery;
    qSS_Qlee2: TADOQuery;
    qSS_qLlenatab: TADOQuery;
    qSS_qRoll: TADOQuery;
    qSS_qTodo: TADOQuery;
    qSS_QCom: TADOQuery;
    qSS_QEliminaOC: TADOQuery;
    qSS_QCompra1: TADOQuery;
    qSS_QRol: TADOQuery;
    qSS_Qinserta1: TADOQuery;
    qSS_qmin: TADOQuery;
    qSS_qSub: TADOQuery;
    qSS_QBorra: TADOQuery;
    qSS_qLlena1: TADOQuery;
    qSS_QCotizacion: TADOQuery;
    qSS_EditaPrecio: TADOQuery;
    qSS_QCEntrega: TADOQuery;
    qSS_QId_Centro: TADOQuery;
    qSS_QRazonMerma: TADOQuery;
    qSS_Sistema: TADOQuery;
    qSS_pantalla: TADOQuery;
    qSS_qRegEgreso: TADOQuery;
    qSS_QInsert: TADOQuery;
    qSS_Qsecuencia: TADOQuery;
    qSS_SS_Query1: TADOQuery;
    qDiaFiscal: TADOQuery;
    qSubReceta: TADOQuery;
    qSS_qTed: TADOQuery;
    qSS_QUnidad: TADOQuery;
    qSS_QBod: TADOQuery;
    qSS_QUpdate: TADOQuery;
    qSS_Qreceta: TADOQuery;
    qSS_QSelect: TADOQuery;
    qSS_QUpFamilia: TADOQuery;
    qSS_QArticulos: TADOQuery;
    qSS_QArqueo: TADOQuery;
    qSS_Q_IdClasificacion: TADOQuery;
    qSS_QElimina: TADOQuery;
    qSS_Qactive: TADOQuery;
    qSS_QMensaje: TADOQuery;
    qSS_QBmensaje: TADOQuery;
    qSS_QBode21: TADOQuery;
    qSS_QPausa: TADOQuery;
    tSSMov: TADOTable;
    tSSPerfil: TADOTable;
    tSSFamilia: TADOTable;
    tSSProducto: TADOTable;
    tSSBodega: TADOTable;
    tSSreceta: TADOTable;
    tSSGrArt: TADOTable;
    tSSingrediente: TADOTable;
    tSSMesa: TADOTable;
    tSSUnidad: TADOTable;
    tSSOper: TADOTable;
    tSSOperOBSERVACION: TWideStringField;
    tSSOperID_OPERADOR: TIntegerField;
    tSSOperLOGIN: TWideStringField;
    tSSOperID_TIPO_REGISTRO: TIntegerField;
    tSSOperN_REGISTRO: TIntegerField;
    tSSOperFECHA: TDateField;
    tSSOperHORA: TBytesField;
    tSSOperID_MESA: TIntegerField;
    tSSOperID_producto: TIntegerField;
    tSSMovid_mov: TAutoIncField;
    tSSMovdescripcion: TWideStringField;
    tSSMovfecha: TDateField;
    tSSMovborigen: TWideStringField;
    tSSMovbdestino: TWideStringField;
    tSSMovtipo: TIntegerField;
    tSSMesaID_MESA: TAutoIncField;
    tSSMesaCREADOR: TIntegerField;
    tSSMesaABIERTA: TBytesField;
    tSSMesaCERRADA: TBytesField;
    tSSMesaNUMERO: TIntegerField;
    tSSMesaINVITADOS: TIntegerField;
    tSSMesaCONSUMO: TIntegerField;
    tSSMesaDESCUENTO: TFloatField;
    tSSMesaPROPINA: TIntegerField;
    tSSMesaTIPO_DOCTO: TWideStringField;
    tSSMesaNDOC: TWideStringField;
    tSSMesaESTADO: TWideStringField;
    tSSMesaID_CLIENTE: TIntegerField;
    tSSMesaID_TIPOVENTA: TIntegerField;
    tSSMesaTDOCTO: TFloatField;
    tSSMesaMESAUNIDA: TIntegerField;
    qSS6: TADOQuery;
    qRecalculaRecetas: TADOQuery;
    qRecalculaRecetas2: TADOQuery;
    bd_sqlserver_Inosoft: TADOConnection;
    QryExecute: TADOQuery;
    Qss_execute: TADOQuery;
    qSS_ExcepNP: TADOQuery;
    FD_SqlServer: TFDConnection;
    FD_Inosoft: TFDConnection;
    qVacia3: TFDQuery;
    Qryexecute2: TFDQuery;
    fdQvacia: TFDQuery;
    dxSkinController1: TdxSkinController;
    cxEditStyleController1: TcxEditStyleController;
    procedure TblMovPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure TblMesaPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure bd_sqlserverDisconnect(Connection: TADOConnection; var EventStatus: TEventStatus);
    procedure bd_sqlserver_InosoftDisconnect(Connection: TADOConnection; var EventStatus: TEventStatus);
  private
    { Private declarations }

  public
    { Public declarations }

    sDriverID, sServer, sServer_Inosoft, sDatabase, sDatabase_Inosoft,
    sidcomision, sdatasource, sdatasourceino, sip, sip_inosoft, sPassword,
    sClaveBD : string;

  end;

var
  ModuloBD: TModuloBD;

implementation

{$R *.DFM}



procedure TModuloBD.TblMovPostError(DataSet: TDataSet; E: EDatabaseError; var Action: TDataAction);
var
   id_mov:integer;
begin

   id_mov:= FnNextIdMov;
   moduloBD.tSSMov.open;
   moduloBD.tSSMov.append;
   moduloBD.tSSMovid_mov.value:=id_mov;
   moduloBD.tSSMovfecha.value:=Time;
   moduloBD.tSSMov.fieldbyname('tipo').asInteger:=3;

   //     moduloBD.tblMovDescripcion.value:='Guia despacho Nº'+Guia.Text+ 'Proveedor Nº'+formnuevaguia.SinGuiaId_proveedor.AsString ;
   try
      moduloBD.tSSMov.post;
   except

   end;

   moduloBD.tSSMov.close;

end;



procedure TModuloBD.bd_sqlserverDisconnect(Connection: TADOConnection; var EventStatus: TEventStatus);
var

   ArchLog : TextFile;

begin

   EventStatus := esCancel; // Evita que Delphi marque la conexión como cerrada

   AssignFile(ArchLog, ExtractFilePath(ParamStr(0))+'LogConexionBD.txt');

      {$i-}

   Append(ArchLog);

      {$i+}

   if   IOResult <> 0
   then Rewrite(ArchLog);

   Writeln(ArchLog,'************************************************');

   Writeln(ArchLog,'Fecha: '+DateTimeToStr(Now));

   Writeln(ArchLog,'Hora desconexion: '+TimeToStr(Time));

   while not Connection.Connected do begin

      try

         Sleep(2000);

         ModuloBD.bd_sqlserver.ConnectionString := 'Provider=SQLNCLI11;Persist Security Info=False;User ID=sa;Password='+ModuloBD.sClaveBD+';Initial Catalog='+ModuloBD.sdatasource+';Data Source='+ModuloBD.sip+';TrustServerCertificate=Yes;';

         ModuloBD.bd_sqlserver.CommandTimeout    := 0;

         ModuloBD.bd_sqlserver.ConnectionTimeout := 0;

         ModuloBD.bd_sqlserver.Connected         := True;

         Writeln(ArchLog,'Hora reconexion: '+TimeToStr(Time));

         Writeln(ArchLog,'************************************************');

         CloseFile(ArchLog);

         Exit;

      except

         on E: Exception do
         begin

            ShowMessage('Error al reconectar: ' + E.Message);

            Writeln(ArchLog,'Error al reconectar. '+TimeToStr(Time));

            Writeln(ArchLog,'************************************************');

            CloseFile(ArchLog);

            Exit;

         end;

      end;

   end;

end;

procedure TModuloBD.bd_sqlserver_InosoftDisconnect(Connection: TADOConnection; var EventStatus: TEventStatus);
begin

   EventStatus := esCancel; // Evita que Delphi marque la conexión como cerrada

   ShowMessage('Conexión perdida, intentando reconectar a la base de datos...');

   while not Connection.Connected do begin

      try

         Sleep(2000);

         ModuloBD.bd_sqlserver_Inosoft.ConnectionString := 'Provider=SQLNCLI11;Persist Security Info=False;User ID=sa;Password='+ModuloBD.sClaveBD+';Initial Catalog='+ModuloBD.sdatasourceino+';Data Source='+ModuloBD.sip_inosoft+';TrustServerCertificate=Yes;';

         ModuloBD.bd_sqlserver_Inosoft.CommandTimeout    := 0;

         ModuloBD.bd_sqlserver_Inosoft.ConnectionTimeout := 0;

         ModuloBD.bd_sqlserver_Inosoft.Connected         := True;

         ShowMessage('¡Conexión restaurada!');

         Exit;

      except

         on E: Exception do
         begin

            ShowMessage('Error al reconectar: ' + E.Message);

            Exit;

         end;

      end;

   end;


end;

procedure TModuloBD.TblMesaPostError(DataSet: TDataSet; E: EDatabaseError; var Action: TDataAction);
var
   id_mesa:integer;
begin

   id_mesa:=FnNextIdMesa;
   ModuloBD.tSSMesa.close;
   ModuloBD.tSSMesa.open;
   ModuloBD.tSSMesa.append;
   ModuloBD.tSSMesaid_mesa.value:=id_mesa;
   ModuloBD.tSSMesaAbierta.value:=Time;
   ModuloBD.tSSMesaNumero.value:=0;
   ModuloBD.tSSMesaInvitados.value:=1;
   ModuloBD.tSSMesaCreador.value:=Operador;
   ModuloBD.tSSMesaConsumo.value:=0;
   ModuloBD.tSSMesaPropina.value:=0;
   ModuloBD.tSSMesaDescuento.value:=0;
   ModuloBD.tSSMesaid_TipoVenta.value:=0;

   try
      ModuloBD.tSSMesa.post;
   except

   end;

   ModuloBD.tSSMesa.close;

end;

end.
