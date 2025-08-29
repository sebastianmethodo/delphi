unit UFrmRptNotaPedido;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Db, DBTables, quickrpt, ComCtrls, FileCtrl, backup,DecGral,Shared,Mask,
  QRExport, jpeg, ImgList, ComObj, OleServer,
  TabNotBk, Encryp, ScktComp, IdMessage, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdMessageClient, IdSMTP, IdEMailAddress, DateUtils,
  gtRTFEng, gtCstPlnEng, gtCstPDFEng, gtExPDFEng, gtPDFEng, gtCstDocEng, gtCstSpdEng,
  gtCstXLSEng, gtExXLSEng, gtXLSEng, gtClasses3, gtXportIntf, IdSSLOpenSSL,
  QRWebFilt, QRPDFFilt, IdExplicitTLSClientServerBase, IdSMTPBase, IdAttachmentFile, System.JSON,
  IdHTTP,Printers, frxClass, frxExportPDF,QRCtrls;

type
  TFrmRptNotaPedido = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel8: TQRLabel;
    npedido: TQRDBText;
    Table1: TTable;
    Q1: TQuery;
    QRGroup1: TQRGroup;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRBand3: TQRBand;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText14: TQRDBText;
    QRLabel1: TQRLabel;
    Q2: TQuery;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText15: TQRDBText;
    QRBand5: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel17: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel14: TQRLabel;
    QRSysData3: TQRSysData;
    ChildBand1: TQRChildBand;
    QRDBImage1: TQRDBImage;
    Table1ID_CONF: TIntegerField;
    Table1RUT: TStringField;
    Table1NOMBRE: TStringField;
    Table1DIRECCION: TStringField;
    Table1TELEFONO: TStringField;
    Table1FAX: TStringField;
    Table1email: TStringField;
    Table1LOGO: TBlobField;
    Table1RUTCONTACTO: TStringField;
    Table1CONTACTO: TStringField;
    Table1TEL_CONTACTO: TStringField;
    Table1OBSERVACION: TStringField;
    Table1DIAFISCAL: TDateField;
    Table1COMISION: TFloatField;
    Table1ERROR: TStringField;
    Table1IMP: TFloatField;
    Table1PIE1: TStringField;
    Table1PIE2: TStringField;
    Table1PIE3: TStringField;
    Table1PIE4: TStringField;
    Table1PIE5: TStringField;
    Table1PIE6: TStringField;
    Table1PIE7: TStringField;
    Table1PIE8: TStringField;
    Table1PIE9: TStringField;
    Table1PIE10: TStringField;
    Table1CUENTACIERRE: TIntegerField;
    Table1BD: TIntegerField;
    Table1version: TIntegerField;
    Table1codigo: TStringField;
    Table1w: TIntegerField;
    Table1costeo: TIntegerField;
    Table1IVA: TFloatField;
    Table1nservidor: TStringField;
    Table1arqueo: TIntegerField;
    Table1id_local: TIntegerField;
    Table1glosa_convenio: TStringField;
    Table1pie_adicional: TMemoField;
    Table1FOLIO: TIntegerField;
    Table1CIERRE_INICIADO: TIntegerField;
    Table1cierre_turno: TIntegerField;
    Table1cierre_diario: TIntegerField;
    Table1PRECIERRE: TIntegerField;
    Table1sincronizador: TIntegerField;
    Table1NOMBRE_CLIENTE: TStringField;
    Table1RUT_CLIENTE: TIntegerField;
    Table1DV_CLIENTE: TStringField;
    Table1VALOR_TIPO_CAMBIO: TFloatField;
    Table1FOLIO_MONITOR: TIntegerField;
    Table1COMUNA: TStringField;
    Table1CIUDAD: TStringField;
    Table1ACTIVIDAD_ECONOMICA: TStringField;
    Table1ID_LOCAL_SII: TIntegerField;
    Table1RUT_DOCTO_ELECTRONICO: TIntegerField;
    Table1DV_DOCTO_ELECTRONICO: TStringField;
    Table1NOMBRE_DOCTO_ELECTRONICO: TStringField;
    Table1GIRO_DOCTO_ELECTRONICO: TStringField;
    Table1CARPETA_DOCTO_ELECTRONICO: TStringField;
    Table1OFICINA_SII_DOCTO_ELECTRONICO: TStringField;
    Table1RESOLUCION_SII: TStringField;
    Table1URL_CONSULTA_BOLETA: TStringField;
    Table1URL_SERVICIO_SCOTIAPESOS: TStringField;
    Table1CASA_MATRIZ_DTE: TStringField;
    Table1CALLE_CASA_MATRIZ_DTE: TStringField;
    Table1COMUNA_CASA_MATRIZ_DTE: TStringField;
    Table1CIUDAD_CASA_MATRIZ_DTE: TStringField;
    Table1URL_FACTURACION_ACEPTA: TStringField;
    Table1URL_ECOMMERCE: TStringField;
    Table1URL_SERVIDOR_IMPRESION: TStringField;
    Table1PUERTO_SERVIDOR_IMPRESION: TStringField;
    Table1URL_SERVIDOR_SUBE_CLOUD: TStringField;
    Table1tiempo_alert_1: TIntegerField;
    Table1tiempo_alert_2: TIntegerField;
    Table1tiempo_alert_3: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptNotaPedido: TFrmRptNotaPedido;

implementation

{$R *.dfm}

end.
