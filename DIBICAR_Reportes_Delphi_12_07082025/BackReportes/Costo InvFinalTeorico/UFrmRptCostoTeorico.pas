unit UFrmRptCostoTeorico;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QRCtrls, QuickRpt, Vcl.ExtCtrls,
  Data.DB, Data.Win.ADODB;

type
  TFrmRptCostoTeorico = class(TForm)
    RptCostoTeorico: TQuickRep;
    QRBand11: TQRBand;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRExpr52: TQRExpr;
    QRExpr53: TQRExpr;
    QRExpr54: TQRExpr;
    QRExpr55: TQRExpr;
    QRExpr58: TQRExpr;
    QRExpr77: TQRExpr;
    QRExpr70: TQRExpr;
    QRExpr74: TQRExpr;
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
    QRLabel67: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel72: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel74: TQRLabel;
    QRLabel82: TQRLabel;
    QRLabel83: TQRLabel;
    QRLabel84: TQRLabel;
    QRLabel85: TQRLabel;
    QRLabel86: TQRLabel;
    QRLabel87: TQRLabel;
    QRGroup5: TQRGroup;
    QRDBText26: TQRDBText;
    QRLabel77: TQRLabel;
    QRGroup6: TQRGroup;
    QRDBText27: TQRDBText;
    QRBand14: TQRBand;
    QRExpr59: TQRExpr;
    QRLabel78: TQRLabel;
    QRExpr60: TQRExpr;
    QRExpr61: TQRExpr;
    QRExpr62: TQRExpr;
    QRExpr63: TQRExpr;
    QRExpr78: TQRExpr;
    QRExpr81: TQRExpr;
    QRExpr82: TQRExpr;
    QRBand15: TQRBand;
    QRExpr65: TQRExpr;
    QRLabel79: TQRLabel;
    QRExpr66: TQRExpr;
    QRExpr67: TQRExpr;
    QRExpr68: TQRExpr;
    QRExpr69: TQRExpr;
    QRExpr79: TQRExpr;
    QRExpr83: TQRExpr;
    QRExpr84: TQRExpr;
    QRBand16: TQRBand;
    QRLabel80: TQRLabel;
    QRExpr80: TQRExpr;
    QRBand17: TQRBand;
    QRSysData3: TQRSysData;
    QRLabel81: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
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
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRPreviewController1: TQRPreviewController;
    ChildBand1: TQRChildBand;
    qrl_bodeguero: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    qrl_jefe: TQRLabel;
    qrl_solicitante: TQRLabel;
    QRLabel12: TQRLabel;
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptCostoTeorico: TFrmRptCostoTeorico;

implementation
uses  DmBD, DecGral, Shared;
{$R *.dfm}

procedure TFrmRptCostoTeorico.ChildBand1BeforePrint(Sender: TQRCustomBand;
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
