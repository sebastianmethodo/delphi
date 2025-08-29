unit UFrmRptResumenMesa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QRCtrls, QuickRpt, Vcl.ExtCtrls,
  Data.DB, Data.Win.ADODB;

type
  TFrmRptResumenMesa = class(TForm)
    QR: TQuickRep;
    Resumen: TQRBand;
    QRLabel5: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr14: TQRExpr;
    QRBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    fecha: TQRLabel;
    TipoMesa: TQRLabel;
    QRBand2: TQRBand;
    QRLabel4: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel1: TQRLabel;
    C: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRBand5: TQRBand;
    QRSysData3: TQRSysData;
    QRLabel21: TQRLabel;
    QRBand3: TQRBand;
    QRDBText12: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRExpr11: TQRExpr;
    QRDBText18: TQRDBText;
    QRExpr13: TQRExpr;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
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
    QRLabel6: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRLabel13: TQRLabel;
    QRLabel16: TQRLabel;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRPreviewController1: TQRPreviewController;
    ChildBand1: TQRChildBand;
    QRLabel20: TQRLabel;
    qrl_solicitante: TQRLabel;
    qrl_jefe: TQRLabel;
    QRLabel26: TQRLabel;
    qrl_bodeguero: TQRLabel;
    QRLabel28: TQRLabel;
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptResumenMesa: TFrmRptResumenMesa;

implementation
uses  DmBD, DecGral, Shared;
{$R *.dfm}

procedure TFrmRptResumenMesa.ChildBand1BeforePrint(Sender: TQRCustomBand;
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
