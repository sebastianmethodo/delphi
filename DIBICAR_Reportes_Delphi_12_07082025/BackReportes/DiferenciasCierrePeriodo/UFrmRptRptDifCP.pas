unit UFrmRptRptDifCP;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QRCtrls, QuickRpt, Vcl.ExtCtrls,
  Data.DB, Data.Win.ADODB;

type
  TFrmRptRptDifCP = class(TForm)
    Cierre_A4: TQuickRep;
    QRBand11: TQRBand;
    QRDBText19: TQRDBText;
    QRExpr46: TQRExpr;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRExpr47: TQRExpr;
    QRExpr48: TQRExpr;
    QRExpr50: TQRExpr;
    QRExpr51: TQRExpr;
    QRExpr53: TQRExpr;
    QRExpr57: TQRExpr;
    QRExpr77: TQRExpr;
    QRExpr56: TQRExpr;
    QRExpr64: TQRExpr;
    QRExpr54: TQRExpr;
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
    QRBand13: TQRBand;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel83: TQRLabel;
    QRLabel84: TQRLabel;
    QRLabel85: TQRLabel;
    QRLabel86: TQRLabel;
    QRLabel87: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel88: TQRLabel;
    QRGroup5: TQRGroup;
    QRDBText26: TQRDBText;
    QRLabel77: TQRLabel;
    QRGroup6: TQRGroup;
    QRDBText27: TQRDBText;
    QRBand14: TQRBand;
    QRLabel78: TQRLabel;
    QRExpr78: TQRExpr;
    QRBand15: TQRBand;
    QRLabel79: TQRLabel;
    QRExpr79: TQRExpr;
    QRBand17: TQRBand;
    QRSysData3: TQRSysData;
    QRLabel81: TQRLabel;
    QRLabel70: TQRLabel;
    QRBand16: TQRBand;
    QRLabel80: TQRLabel;
    QRExpr80: TQRExpr;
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
    QRLabel89: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel90: TQRLabel;
    QRLabel1: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel2: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRPreviewController1: TQRPreviewController;
    ChildBand1: TQRChildBand;
    qrl_bodeguero: TQRLabel;
    QRLabel7: TQRLabel;
    qrl_jefe: TQRLabel;
    QRLabel8: TQRLabel;
    qrl_solicitante: TQRLabel;
    QRLabel9: TQRLabel;
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptRptDifCP: TFrmRptRptDifCP;

implementation
uses  DmBD, DecGral, Shared;
{$R *.dfm}

procedure TFrmRptRptDifCP.ChildBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin

       if PIE_FIRMA_CARABINEROS then begin

      qrl_solicitante.Caption := 'ENCARGADO DE BODEGA';

      qrl_bodeguero.Caption   := 'JEFE DE COMISION';

      qrl_jefe.Caption        := 'JEFE ADMINISTRATIVO';

   end;

   if PIE_FIRMA_FACH then begin

      qrl_solicitante.Caption := 'SOLICITANTE';

      qrl_bodeguero.Caption   := 'BODEGUERO';

      qrl_jefe.Caption        := 'SUPERVISOR DE BODEGA';

   end;
end;

end.
