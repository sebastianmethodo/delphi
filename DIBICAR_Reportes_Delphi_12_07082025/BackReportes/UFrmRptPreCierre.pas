unit UFrmRptPreCierre;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  quickrpt, Db, ExtCtrls, Qrctrls, Data.Win.ADODB;

type
  TFrmRptPreCierre = class(TForm)
    ADOQuery1: TADOQuery;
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
    Cierre_A4: TQuickRep;
    QRBand12: TQRBand;
    QRLabel28: TQRLabel;
    QRDBImage3: TQRDBImage;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRLabel38: TQRLabel;
    QRDBText25: TQRDBText;
    QRLabel52: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRBand16: TQRBand;
    QRExpr71: TQRExpr;
    QRLabel80: TQRLabel;
    QRExpr72: TQRExpr;
    QRExpr73: TQRExpr;
    QRExpr75: TQRExpr;
    QRExpr80: TQRExpr;
    QRBand15: TQRBand;
    QRExpr65: TQRExpr;
    QRLabel79: TQRLabel;
    QRExpr66: TQRExpr;
    QRExpr68: TQRExpr;
    QRExpr79: TQRExpr;
    QRExpr83: TQRExpr;
    QRExpr84: TQRExpr;
    QRBand14: TQRBand;
    QRExpr59: TQRExpr;
    QRLabel78: TQRLabel;
    QRExpr60: TQRExpr;
    QRExpr62: TQRExpr;
    QRExpr78: TQRExpr;
    QRExpr81: TQRExpr;
    QRExpr82: TQRExpr;
    QRBand11: TQRBand;
    QRDBText19: TQRDBText;
    QRExpr46: TQRExpr;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRExpr47: TQRExpr;
    QRExpr48: TQRExpr;
    QRExpr49: TQRExpr;
    QRExpr50: TQRExpr;
    QRExpr51: TQRExpr;
    QRExpr52: TQRExpr;
    QRExpr53: TQRExpr;
    QRExpr55: TQRExpr;
    QRExpr57: TQRExpr;
    QRExpr58: TQRExpr;
    QRExpr77: TQRExpr;
    QRExpr56: TQRExpr;
    QRExpr64: TQRExpr;
    QRExpr70: TQRExpr;
    QRExpr74: TQRExpr;
    QRExpr54: TQRExpr;
    QRGroup6: TQRGroup;
    QRDBText27: TQRDBText;
    QRGroup5: TQRGroup;
    QRDBText26: TQRDBText;
    QRLabel77: TQRLabel;
    QRBand13: TQRBand;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel72: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel74: TQRLabel;
    QRLabel82: TQRLabel;
    QRLabel83: TQRLabel;
    QRLabel84: TQRLabel;
    QRLabel85: TQRLabel;
    QRLabel86: TQRLabel;
    QRLabel87: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel88: TQRLabel;
    QRLabel89: TQRLabel;
    QRLabel90: TQRLabel;
    QRPreviewController1: TQRPreviewController;

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptPreCierre: TFrmRptPreCierre;

implementation

{$R *.DFM}

BEGIN

end.
