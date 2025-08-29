unit UFrmRptSotckCPXBodega;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.Win.ADODB, Data.DB, QRCtrls,
  QuickRpt, Vcl.ExtCtrls;

type
  TFrmRptSotckCPXBodega = class(TForm)
    RptStockBodega: TQuickRep;
    QRBand11: TQRBand;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRExpr77: TQRExpr;
    QRExpr1: TQRExpr;
    QRBand12: TQRBand;
    QRLabel28: TQRLabel;
    QRDBImage3: TQRDBImage;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRLabel38: TQRLabel;
    QRDBText25: TQRDBText;
    QRBand13: TQRBand;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel2: TQRLabel;
    QRDBText26: TQRDBText;
    QRLabel77: TQRLabel;
    QRBand15: TQRBand;
    QRLabel79: TQRLabel;
    QRExpr79: TQRExpr;
    QRBand16: TQRBand;
    QRLabel80: TQRLabel;
    QRExpr80: TQRExpr;
    QRBand17: TQRBand;
    QRSysData3: TQRSysData;
    QRLabel81: TQRLabel;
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
    ADOQuery1: TADOQuery;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRExpr2: TQRExpr;
    QRLabel5: TQRLabel;
    QRExpr3: TQRExpr;
    fecha: TQRLabel;
    QRExpr4: TQRExpr;
    QRDBText1: TQRDBText;
    QRLabel1: TQRLabel;
    QRPreviewController1: TQRPreviewController;
    ChildBand1: TQRChildBand;
    qrl_jefe: TQRLabel;
    QRLabel37: TQRLabel;
    qrl_bodeguero: TQRLabel;
    qrl_solicitante: TQRLabel;
    QRLabel6: TQRLabel;
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptSotckCPXBodega: TFrmRptSotckCPXBodega;

implementation

uses  DmBD, DecGral, Shared;
{$R *.dfm}

procedure TFrmRptSotckCPXBodega.ChildBand1BeforePrint(Sender: TQRCustomBand;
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
