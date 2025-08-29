unit UFrmFPago;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Qrctrls, quickrpt, ExtCtrls, gtXportIntf, gtQRXportIntf,
  gtClasses3, gtCstDocEng, gtCstSpdEng, gtCstXLSEng, gtExXLSEng, gtXLSEng,
  qrpctrls, Data.Win.ADODB;

type
  TFrmRptFPago = class(TForm)
    qrInicioCaja: TQuickRep;
    QRBand15: TQRBand;
    QRLabel16: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    fecha: TQRLabel;
    lblTurno: TQRLabel;
    lblOperador: TQRLabel;
    QRLabel32: TQRLabel;
    lblHoraCierre: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel27: TQRLabel;
    QRGroup5: TQRGroup;
    QRDBText17: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText11: TQRDBText;
    recaudacion: TQuickRep;
    QRBand16: TQRBand;
    QRGroup6: TQRGroup;
    QRDBText12: TQRDBText;
    QRBand18: TQRBand;
    QRExpr7: TQRExpr;
    QRLabel31: TQRLabel;
    QRBand17: TQRBand;
    QRDBText13: TQRDBText;
    QRLabel12: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRPShape1: TQRPShape;
    QRPShape2: TQRPShape;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr15: TQRExpr;
    qrEgresos: TQuickRep;
    QRBand19: TQRBand;
    QRLabel33: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRBand20: TQRBand;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRBand21: TQRBand;
    QRExpr17: TQRExpr;
    QRLabel39: TQRLabel;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    qrDescuentos: TQuickRep;
    QRBand22: TQRBand;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRBand23: TQRBand;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRDBText28: TQRDBText;
    QRBand24: TQRBand;
    QRExpr18: TQRExpr;
    QRLabel45: TQRLabel;
    qrCuadroResumen: TQuickRep;
    QRBand25: TQRBand;
    QRLabel46: TQRLabel;
    QRShape7: TQRShape;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRShape2: TQRShape;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    TotalVenta: TQRLabel;
    TotalPropinas: TQRLabel;
    TotalEgresos: TQRLabel;
    TotalDescuentos: TQRLabel;
    TotalIngresoVta: TQRLabel;
    TotalCaja: TQRLabel;
    TotalVtaXFacturar: TQRLabel;
    TotalVtaExenta: TQRLabel;
    TotalVtaCDocto: TQRLabel;
    PorcentVta: TQRLabel;
    PorcentPropina: TQRLabel;
    PorcenEgresos: TQRLabel;
    PorcenDescto: TQRLabel;
    PorcenIngVta: TQRLabel;
    PorcenXFacturar: TQRLabel;
    PorcenExenta: TQRLabel;
    PorcenConDocto: TQRLabel;
    qrResumenDoctos: TQuickRep;
    QRBand26: TQRBand;
    QRLabel58: TQRLabel;
    QRGroup7: TQRGroup;
    QRBand27: TQRBand;
    QRBand28: TQRBand;
    QRExpr19: TQRExpr;
    QRLabel67: TQRLabel;
    QRBand29: TQRBand;
    QRExpr25: TQRExpr;
    QRLabel68: TQRLabel;
    QRDBText30: TQRDBText;
    QRDBText29: TQRDBText;
    QRLabel59: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel65: TQRLabel;
    QRDBText31: TQRDBText;
    QRDBText34: TQRDBText;
    QRDBText35: TQRDBText;
    QRDBText36: TQRDBText;
    QRExpr20: TQRExpr;
    QRExpr21: TQRExpr;
    QRExpr23: TQRExpr;
    QRExpr24: TQRExpr;
    QRExpr22: TQRExpr;
    QRExpr26: TQRExpr;
    QRBand30: TQRBand;
    qrDoctosAnulados: TQuickRep;
    QRBand31: TQRBand;
    QRLabel69: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel72: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel74: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel78: TQRLabel;
    QRBand32: TQRBand;
    QRDBText37: TQRDBText;
    QRBand33: TQRBand;
    QRExpr27: TQRExpr;
    QRLabel79: TQRLabel;
    QRDBText38: TQRDBText;
    QRDBText39: TQRDBText;
    QRDBText40: TQRDBText;
    QRDBText41: TQRDBText;
    QRDBText42: TQRDBText;
    QRDBText43: TQRDBText;
    QRDBText44: TQRDBText;
    QRDBText45: TQRDBText;
    QRExpr28: TQRExpr;
    QRExpr29: TQRExpr;
    qrProductosAnulados: TQuickRep;
    QRBand34: TQRBand;
    QRLabel80: TQRLabel;
    QRGroup8: TQRGroup;
    QRDBText46: TQRDBText;
    QRLabel81: TQRLabel;
    QRLabel82: TQRLabel;
    QRBand35: TQRBand;
    QRDBText47: TQRDBText;
    QRBand36: TQRBand;
    QRExpr30: TQRExpr;
    QRLabel83: TQRLabel;
    QRBand37: TQRBand;
    QRExpr34: TQRExpr;
    QRLabel84: TQRLabel;
    QRLabel85: TQRLabel;
    QRLabel86: TQRLabel;
    QRLabel87: TQRLabel;
    QRLabel88: TQRLabel;
    QRDBText48: TQRDBText;
    QRDBText49: TQRDBText;
    QRLabel89: TQRLabel;
    QRLabel90: TQRLabel;
    QRLabel91: TQRLabel;
    QRLabel92: TQRLabel;
    QRLabel93: TQRLabel;
    QRDBText50: TQRDBText;
    QRDBText51: TQRDBText;
    QRDBText52: TQRDBText;
    QRDBText53: TQRDBText;
    QRDBText54: TQRDBText;
    QRDBText55: TQRDBText;
    QRDBText56: TQRDBText;
    QRExpr31: TQRExpr;
    QRExpr32: TQRExpr;
    QRExpr33: TQRExpr;
    QRExpr35: TQRExpr;
    QRBand38: TQRBand;
    QRExpr36: TQRExpr;
    QRLabel94: TQRLabel;
    QRExpr37: TQRExpr;
    QRExpr38: TQRExpr;
    QRExpr39: TQRExpr;
    QRExpr40: TQRExpr;
    QRExpr41: TQRExpr;
    QRLabel42: TQRLabel;
    QRBand39: TQRBand;
    QRPShape3: TQRPShape;
    ADOTable1: TADOTable;
    ADOTable1ID_CONF: TAutoIncField;
    ADOTable1RUT: TWideStringField;
    ADOTable1NOMBRE: TWideStringField;
    ADOTable1DIRECCION: TWideStringField;
    ADOTable1TELEFONO: TWideStringField;
    ADOTable1FAX: TWideStringField;
    ADOTable1email: TWideStringField;
    ADOTable1LOGO: TBlobField;
    ADOTable1RUTCONTACTO: TWideStringField;
    ADOTable1CONTACTO: TWideStringField;
    ADOTable1TEL_CONTACTO: TWideStringField;
    ADOTable1OBSERVACION: TWideStringField;
    ADOTable1DIAFISCAL: TDateField;
    qInicioCaja: TADOQuery;
    qEgresos: TADOQuery;
    qRecaudacion: TADOQuery;
    qDescuentos: TADOQuery;
    qDoctosAnulados: TADOQuery;
    qProdAnulados: TADOQuery;
    qResumenDoctos: TADOQuery;
    QRDBText1: TQRDBText;
    QRLabel1: TQRLabel;
    Qlbl_NumFolio: TQRLabel;
    QRPreviewController1: TQRPreviewController;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptFPago: TFrmRptFPago;

implementation

{$R *.DFM}






















end.
