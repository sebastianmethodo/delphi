unit UFrmRptRecetaProd;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, Data.Win.ADODB;

type
  TFrmRptRecetaProd = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    Lit: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    nombre_bodega: TQRLabel;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText2: TQRDBText;
    QRBand4: TQRBand;
    QRGroup1: TQRGroup;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    NomElaborado: TQRLabel;
    QRLabel10: TQRLabel;
    QRBand2: TQRBand;
    QRBand5: TQRBand;
    QRSysData3: TQRSysData;
    Pnumber: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRSysData1: TQRSysData;
    Query1: TADOQuery;
    Table1: TADOTable;
    QRLabel2: TQRLabel;
    QRDBText10: TQRDBText;
    CantElaborar: TQRLabel;
    num_folio: TQRLabel;
    Table1ID_CONF: TAutoIncField;
    Table1RUT: TWideStringField;
    Table1NOMBRE: TWideStringField;
    Table1DIRECCION: TWideStringField;
    Table1sincronizador: TIntegerField;
    Table1TELEFONO: TWideStringField;
    Table1FAX: TWideStringField;
    Table1email: TWideStringField;
    Table1LOGO: TBlobField;
    Table1RUTCONTACTO: TWideStringField;
    Table1CONTACTO: TWideStringField;
    Table1TEL_CONTACTO: TWideStringField;
    Table1OBSERVACION: TWideStringField;
    Table1DIAFISCAL: TDateField;
    Table1COMISION: TFloatField;
    Table1ERROR: TWideStringField;
    Table1IMP: TFloatField;
    Table1PIE1: TWideStringField;
    Table1PIE2: TWideStringField;
    Table1PIE3: TWideStringField;
    Table1PIE4: TWideStringField;
    Table1PIE5: TWideStringField;
    Table1PIE6: TWideStringField;
    Table1PIE7: TWideStringField;
    Table1PIE8: TWideStringField;
    Table1PIE9: TWideStringField;
    Table1PIE10: TWideStringField;
    Table1CUENTACIERRE: TIntegerField;
    Table1BD: TIntegerField;
    Table1version: TIntegerField;
    Table1codigo: TWideStringField;
    Table1w: TIntegerField;
    Table1costeo: TIntegerField;
    Table1arqueo: TIntegerField;
    Table1IVA: TFloatField;
    Table1nservidor: TWideStringField;
    Table1id_local: TIntegerField;
    Table1glosa_convenio: TWideStringField;
    Table1pie_adicional: TWideMemoField;
    Table1FOLIO: TIntegerField;
    Table1CIERRE_INICIADO: TIntegerField;
    Table1cierre_turno: TIntegerField;
    Table1cierre_diario: TIntegerField;
    Table1PRECIERRE: TIntegerField;
    Table1NOMBRE_CLIENTE: TWideStringField;
    Table1RUT_CLIENTE: TIntegerField;
    Table1DV_CLIENTE: TWideStringField;
    Table1VALOR_TIPO_CAMBIO: TFloatField;
    Table1FOLIO_MONITOR: TIntegerField;
    Table1COMUNA: TWideStringField;
    Table1CIUDAD: TWideStringField;
    Table1ACTIVIDAD_ECONOMICA: TWideStringField;
    Table1ID_LOCAL_SII: TIntegerField;
    Table1RUT_DOCTO_ELECTRONICO: TIntegerField;
    Table1DV_DOCTO_ELECTRONICO: TWideStringField;
    Table1NOMBRE_DOCTO_ELECTRONICO: TWideStringField;
    Table1GIRO_DOCTO_ELECTRONICO: TWideStringField;
    Table1CARPETA_DOCTO_ELECTRONICO: TWideStringField;
    Table1OFICINA_SII_DOCTO_ELECTRONICO: TWideStringField;
    Table1RESOLUCION_SII: TWideStringField;
    Table1URL_CONSULTA_BOLETA: TWideStringField;
    Table1URL_SERVICIO_SCOTIAPESOS: TWideStringField;
    Table1CASA_MATRIZ_DTE: TWideStringField;
    Table1CALLE_CASA_MATRIZ_DTE: TWideStringField;
    Table1COMUNA_CASA_MATRIZ_DTE: TWideStringField;
    Table1CIUDAD_CASA_MATRIZ_DTE: TWideStringField;
    Table1URL_FACTURACION_ACEPTA: TWideStringField;
    Table1URL_ECOMMERCE: TWideStringField;
    Table1URL_SERVIDOR_IMPRESION: TWideStringField;
    Table1PUERTO_SERVIDOR_IMPRESION: TWideStringField;
    Table1URL_SERVIDOR_SUBE_CLOUD: TWideStringField;
    Table1tiempo_alert_1: TIntegerField;
    Table1tiempo_alert_2: TIntegerField;
    Table1tiempo_alert_3: TIntegerField;
    Table1SUBE_COSTOS_STOCK: TIntegerField;
    Table1COMUNA_LOCAL: TWideStringField;
    Table1CIUDAD_LOCAL: TWideStringField;
    Table1CODIGO_VERSION: TWideStringField;
    Table1ruta_transformacion: TWideStringField;
    Table1VERSION_MINIMA_TABLET: TWideStringField;
    Table1VERSION_ACTUAL_TABLET: TWideStringField;
    Table1ESTADO_CLIENTE_PAGO: TIntegerField;
    Table1FBH_ID: TIntegerField;
    Table1id_cloud: TWideStringField;
    Table1v_servicios_bajada: TWideStringField;
    Table1v_servicios_subida: TWideStringField;
    Table1url_onepay: TWideStringField;
    Table1URL_SERVIDOR_BAJA_CLOUD: TWideStringField;
    Table1estado_sincronizacion: TIntegerField;
    Table1ultima_sincronizacion: TDateTimeField;
    Table1CONEX_CLOUD: TIntegerField;
    Table1URL_SERVIDOR_WS: TWideStringField;
    Table1CIERREDIAFISCAL: TDateField;
    Table1KEY_AUTORIZACION_TBK: TWideStringField;
    Table1URL_POS_TBK: TWideStringField;
    Table1CAMPO_DOCUMENTO_MAQUIPAN: TWideStringField;
    Table1CAMPO_DOCUMENTO_TRANSBANK: TWideStringField;
    Table1SUBIDA_CLOUD: TIntegerField;
    Table1ZONA_HORARIA: TWideStringField;
    Table1URL_TIMEZONE_API: TWideStringField;
    Table1DIFERENCIA_MIN_WAR: TIntegerField;
    Table1DIFERENCIA_MIN_APK: TIntegerField;
    Table1URL_CENTRAL: TWideStringField;
    Table1URL_SERVICIO_IMPRESION: TWideStringField;
    Table1URL_API_FUNCIONARIOS_PDV: TStringField;
    Table1ID_COMISION: TStringField;
    Table1API_KEY_FUNCIONARIOS: TStringField;
    Table1URL_API_HOTELES_PDV: TStringField;
    Table1API_KEY_HOTELES: TStringField;
    Table1TOKEN_HOTELES: TStringField;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel23: TQRLabel;
    nombreoperador: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptRecetaProd: TFrmRptRecetaProd;

implementation

{$R *.dfm}

uses DmBD;

end.
