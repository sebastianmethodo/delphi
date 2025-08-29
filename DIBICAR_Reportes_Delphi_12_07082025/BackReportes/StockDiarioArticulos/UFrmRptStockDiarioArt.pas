unit UFrmRptStockDiarioArt;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, QuickRpt,
  QRCtrls, Vcl.ExtCtrls;

type
  TFrmRptStockDiarioArt = class(TForm)
    RptStockDiarioBod: TQuickRep;
    QRBand11: TQRBand;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRExpr3: TQRExpr;
    QRDBText1: TQRDBText;
    QRBand12: TQRBand;
    QRLabel28: TQRLabel;
    QRDBImage3: TQRDBImage;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRLabel38: TQRLabel;
    QRDBText25: TQRDBText;
    fecha: TQRLabel;
    QRBand13: TQRBand;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel1: TQRLabel;
    QRBand15: TQRBand;
    QRLabel79: TQRLabel;
    QRExpr79: TQRExpr;
    QRBand16: TQRBand;
    QRLabel80: TQRLabel;
    QRExpr80: TQRExpr;
    QRBand17: TQRBand;
    QRSysData3: TQRSysData;
    QRLabel81: TQRLabel;
    QRGroup5: TQRGroup;
    QRDBText26: TQRDBText;
    QRLabel77: TQRLabel;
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
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRDBText2: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr4: TQRExpr;
    QRPreviewController1: TQRPreviewController;
    ChildBand1: TQRChildBand;
    qrl_jefe: TQRLabel;
    QRLabel37: TQRLabel;
    qrl_bodeguero: TQRLabel;
    QRLabel36: TQRLabel;
    qrl_solicitante: TQRLabel;
    QRLabel7: TQRLabel;
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptStockDiarioArt: TFrmRptStockDiarioArt;

implementation
uses  DmBD, DecGral, Shared;
{$R *.dfm}

procedure TFrmRptStockDiarioArt.ChildBand1BeforePrint(Sender: TQRCustomBand;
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
