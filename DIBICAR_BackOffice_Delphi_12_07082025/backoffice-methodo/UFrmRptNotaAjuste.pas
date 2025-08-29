unit UFrmRptNotaAjuste;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, QRCtrls, QuickRpt, ExtCtrls, DmBD, Data.Win.ADODB;

type
  TFrmRptNotaAjuste = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRExpr3: TQRExpr;
    QRExpr1: TQRExpr;
    QRBand4: TQRBand;
    QRLabel6: TQRLabel;
    QRGroup1: TQRGroup;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel18: TQRLabel;
    QRDBText12: TQRDBText;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRBand2: TQRBand;
    QRBand5: TQRBand;
    QRSysData3: TQRSysData;
    Pnumber: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    nombre_bodega: TQRLabel;
    proveedor: TQRDBText;
    QRLabel9: TQRLabel;
    QRDBText3: TQRDBText;
    QRLabel10: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel16: TQRLabel;
    iva: TQRLabel;
    total: TQRLabel;
    subt: TQRLabel;
    QRLabel17: TQRLabel;
    QRDBText11: TQRDBText;
    QRLabel19: TQRLabel;
    QRDBText13: TQRDBText;
    qSS_Query1: TADOQuery;
    tSSTable1: TADOTable;
    tSSTable1ID_CONF: TAutoIncField;
    tSSTable1RUT: TWideStringField;
    tSSTable1NOMBRE: TWideStringField;
    tSSTable1DIRECCION: TWideStringField;
    tSSTable1sincronizador: TIntegerField;
    tSSTable1TELEFONO: TWideStringField;
    tSSTable1FAX: TWideStringField;
    tSSTable1email: TWideStringField;
    tSSTable1LOGO: TBlobField;
    tSSTable1RUTCONTACTO: TWideStringField;
    tSSTable1CONTACTO: TWideStringField;
    tSSTable1TEL_CONTACTO: TWideStringField;
    tSSTable1OBSERVACION: TWideStringField;
    tSSTable1DIAFISCAL: TDateField;
    tSSTable1COMISION: TFloatField;
    tSSTable1ERROR: TWideStringField;
    tSSTable1IMP: TFloatField;
    tSSTable1PIE1: TWideStringField;
    tSSTable1PIE2: TWideStringField;
    tSSTable1PIE3: TWideStringField;
    tSSTable1PIE4: TWideStringField;
    tSSTable1PIE5: TWideStringField;
    tSSTable1PIE6: TWideStringField;
    tSSTable1PIE7: TWideStringField;
    tSSTable1PIE8: TWideStringField;
    tSSTable1PIE9: TWideStringField;
    tSSTable1PIE10: TWideStringField;
    tSSTable1CUENTACIERRE: TIntegerField;
    tSSTable1BD: TIntegerField;
    tSSTable1version: TIntegerField;
    tSSTable1codigo: TWideStringField;
    tSSTable1w: TIntegerField;
    tSSTable1costeo: TIntegerField;
    tSSTable1arqueo: TIntegerField;
    tSSTable1IVA: TFloatField;
    tSSTable1nservidor: TWideStringField;
    tSSTable1id_local: TIntegerField;
    tSSTable1glosa_convenio: TWideStringField;
    tSSTable1pie_adicional: TWideMemoField;
    tSSTable1FOLIO: TIntegerField;
    tSSTable1CIERRE_INICIADO: TIntegerField;
    tSSTable1cierre_turno: TIntegerField;
    tSSTable1cierre_diario: TIntegerField;
    tSSTable1PRECIERRE: TIntegerField;
    tSSTable1NOMBRE_CLIENTE: TWideStringField;
    tSSTable1RUT_CLIENTE: TIntegerField;
    tSSTable1DV_CLIENTE: TWideStringField;
    tSSTable1VALOR_TIPO_CAMBIO: TFloatField;
    tSSTable1FOLIO_MONITOR: TIntegerField;
    tSSTable1COMUNA: TWideStringField;
    tSSTable1CIUDAD: TWideStringField;
    tSSTable1ACTIVIDAD_ECONOMICA: TWideStringField;
    tSSTable1ID_LOCAL_SII: TIntegerField;
    tSSTable1RUT_DOCTO_ELECTRONICO: TIntegerField;
    tSSTable1DV_DOCTO_ELECTRONICO: TWideStringField;
    tSSTable1NOMBRE_DOCTO_ELECTRONICO: TWideStringField;
    tSSTable1GIRO_DOCTO_ELECTRONICO: TWideStringField;
    tSSTable1CARPETA_DOCTO_ELECTRONICO: TWideStringField;
    tSSTable1OFICINA_SII_DOCTO_ELECTRONICO: TWideStringField;
    tSSTable1RESOLUCION_SII: TWideStringField;
    tSSTable1URL_CONSULTA_BOLETA: TWideStringField;
    tSSTable1URL_SERVICIO_SCOTIAPESOS: TWideStringField;
    tSSTable1CASA_MATRIZ_DTE: TWideStringField;
    tSSTable1CALLE_CASA_MATRIZ_DTE: TWideStringField;
    tSSTable1COMUNA_CASA_MATRIZ_DTE: TWideStringField;
    tSSTable1CIUDAD_CASA_MATRIZ_DTE: TWideStringField;
    tSSTable1URL_FACTURACION_ACEPTA: TWideStringField;
    tSSTable1URL_ECOMMERCE: TWideStringField;
    tSSTable1URL_SERVIDOR_IMPRESION: TWideStringField;
    tSSTable1PUERTO_SERVIDOR_IMPRESION: TWideStringField;
    tSSTable1URL_SERVIDOR_SUBE_CLOUD: TWideStringField;
    tSSTable1tiempo_alert_1: TIntegerField;
    tSSTable1tiempo_alert_2: TIntegerField;
    tSSTable1tiempo_alert_3: TIntegerField;
    tSSTable1SUBE_COSTOS_STOCK: TIntegerField;
    tSSTable1COMUNA_LOCAL: TWideStringField;
    tSSTable1CIUDAD_LOCAL: TWideStringField;
    tSSTable1CODIGO_VERSION: TWideStringField;
    tSSTable1ruta_transformacion: TWideStringField;
    tSSTable1VERSION_MINIMA_TABLET: TWideStringField;
    tSSTable1VERSION_ACTUAL_TABLET: TWideStringField;
    tSSTable1ESTADO_CLIENTE_PAGO: TIntegerField;
    tSSTable1FBH_ID: TIntegerField;
    tSSTable1id_cloud: TWideStringField;
    tSSTable1v_servicios_bajada: TWideStringField;
    tSSTable1v_servicios_subida: TWideStringField;
    tSSTable1url_onepay: TWideStringField;
    tSSTable1URL_SERVIDOR_BAJA_CLOUD: TWideStringField;
    tSSTable1estado_sincronizacion: TIntegerField;
    tSSTable1ultima_sincronizacion: TDateTimeField;
    tSSTable1CONEX_CLOUD: TIntegerField;
    tSSTable1URL_SERVIDOR_WS: TWideStringField;
    tSSTable1CIERREDIAFISCAL: TDateField;
    tSSTable1KEY_AUTORIZACION_TBK: TWideStringField;
    tSSTable1URL_POS_TBK: TWideStringField;
    tSSTable1CAMPO_DOCUMENTO_MAQUIPAN: TWideStringField;
    tSSTable1CAMPO_DOCUMENTO_TRANSBANK: TWideStringField;
    tSSTable1SUBIDA_CLOUD: TIntegerField;
    tSSTable1ZONA_HORARIA: TWideStringField;
    tSSTable1URL_TIMEZONE_API: TWideStringField;
    tSSTable1DIFERENCIA_MIN_WAR: TIntegerField;
    tSSTable1DIFERENCIA_MIN_APK: TIntegerField;
    tSSTable1URL_CENTRAL: TWideStringField;
    tSSTable1URL_SERVICIO_IMPRESION: TWideStringField;
    tSSTable1URL_API_FUNCIONARIOS_PDV: TStringField;
    tSSTable1ID_COMISION: TStringField;
    tSSTable1API_KEY_FUNCIONARIOS: TStringField;
    QRLabel27: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRDetalle: TQRLabel;
    QRidmov: TQRLabel;
    QRLabel20: TQRLabel;
    qrlabelidcd: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    qss_QueryDet: TADOQuery;
    qss_QueryDetID_NOTACREDITO: TIntegerField;
    qss_QueryDetid_articulo: TIntegerField;
    qss_QueryDetDNC_PRECIOUNIT: TBCDField;
    qss_QueryDetDNC_CANTIDAD: TBCDField;
    qss_QueryDetID_PROVEEDOR: TIntegerField;
    qss_QueryDetSUBIDA_CLOUD: TIntegerField;
    qss_QueryDetid_detallenc: TAutoIncField;
    qss_QueryDetDNC_DIFERENCIA: TBCDField;
    qss_QueryDetDNC_PRECIOUNIT_MODIFICADO: TBCDField;
    qss_QueryDetDNC_CANTIDAD_NUEVA: TBCDField;
    qss_QueryDetNOMBRE: TWideStringField;
    qss_QueryDetABREV: TWideStringField;
    QRDBText10: TQRDBText;
    QRLabel23: TQRLabel;
    QRExpr2: TQRExpr;
    QRLabel14: TQRLabel;
    lbldife: TQRLabel;
    QRLabel24: TQRLabel;
    procedure QRBand3BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptNotaAjuste: TFrmRptNotaAjuste;

implementation

{$R *.DFM}

procedure TFrmRptNotaAjuste.QRBand3BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  lbldife.Caption := FormatFloat('0.00', 0);
  if qss_QueryDet.FieldByName('DNC_CANTIDAD').AsFloat > qss_QueryDet.FieldByName
    ('DNC_CANTIDAD_NUEVA').AsFloat then

    lbldife.Caption := FormatFloat('0.00',
      qss_QueryDet.FieldByName('DNC_DIFERENCIA').AsFloat * -1)
  else
    lbldife.Caption := FormatFloat('0.00',
      qss_QueryDet.FieldByName('DNC_DIFERENCIA').AsFloat);

end;

end.
