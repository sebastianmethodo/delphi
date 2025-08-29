unit DmBD;
      {
  VERSION OPTIMIZADA PARA CONECTAR POR CLIENTE NATIVO DE SQLSERVER
  30/05/2022
}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Data.Win.ADODB;

type
  TModuloBD = class(TDataModule)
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
    qSS5: TADOQuery;
    SS_rpt: TADOTable;
    SS_rptNREP: TIntegerField;
    qEnviaRpt: TADOQuery;
    Q1: TADOQuery;
    Q2: TADOQuery;
    Q3: TADOQuery;
    qSS_MermaXProducto: TADOQuery;
    qSS_MermaXProducto2: TADOQuery;
    QTimOp: TADOQuery;
    qSS_CierraMesas: TADOQuery;
    qSS_Venta: TADOQuery;
    qSS_CierraMenu1: TADOQuery;
    qSS_CierraMenu2: TADOQuery;
    qSS_CierraMenu3: TADOQuery;
    qSS_Propinas1: TADOQuery;
    qSS_Propinas2: TADOQuery;
    SS_Query: TADOQuery;
    qSS_Rebaje: TADOQuery;
    qSS_FacturaCliente: TADOQuery;
    qSS_Propinas: TADOQuery;
    SS_Query1: TADOQuery;
    SS_Query2: TADOQuery;
    qSS_DiaFiscal: TADOQuery;
    SS_Query3: TADOQuery;
    qSS_Source: TADOQuery;
    qSS_Stock: TADOQuery;
    qSS_Target: TADOQuery;
    qCierreRanchos: TADOQuery;
    bd_sqlserver: TADOConnection;

  private
    { Private declarations }
  public
    { Public declarations }
    {
       variables para conexion ODBC
       14/04/2022
    }
    sdatasource,sdatasourceino,sip:string;
  end;

var
  ModuloBD: TModuloBD;
  Sem:THandle;
  nombre_programa:pchar;

implementation

{$R *.DFM}

begin
   //RUTINA PARA VALIDAR QUE SE HABRA SOLO UNA VEZ EL PDV O PDVFF ----------by Alex
   nombre_programa:=pchar(ExtractFileName(Application.Exename));
   Sem := CreateSemaphore(nil,0,1,nombre_programa);
   if (Sem <> 0) and (GetLastError = ERROR_ALREADY_EXISTS) then begin
       CloseHandle( Sem );
       ShowMessage('Este programa ya se está ejecutando...');
       Halt;
   end;
   //--------------------------------------------------------------------------------



end.
