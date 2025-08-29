unit UFrmRptRanchoAvanzado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QRCtrls, QuickRpt, Vcl.ExtCtrls,
  Data.DB, Data.Win.ADODB;

type
  TFrmRptRanchoAvanzado = class(TForm)
    QR_Rancho: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    fecha: TQRLabel;
    filtro: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText6: TQRDBText;
    QRLabel9: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRBand5: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel8: TQRLabel;
    GProd: TQRGroup;
    QRBand4: TQRBand;
    QRBand6: TQRBand;
    QRLabel13: TQRLabel;
    QRExpr5: TQRExpr;
    Detail: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText5: TQRDBText;
    Query1: TADOQuery;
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
    QRLabel3: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel6: TQRLabel;
    hoja_resumen: TQuickRep;
    QRBand3: TQRBand;
    QRLabel7: TQRLabel;
    QRDBImage2: TQRDBImage;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRGroup2: TQRGroup;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRBand7: TQRBand;
    QRExpr2: TQRExpr;
    QRLabel19: TQRLabel;
    QRGroup3: TQRGroup;
    QRBand8: TQRBand;
    QRBand9: TQRBand;
    QRLabel20: TQRLabel;
    QRExpr3: TQRExpr;
    QRBand10: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel22: TQRLabel;
    QRBand11: TQRBand;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRBand2: TQRBand;
    QRSysData2: TQRSysData;
    QRLabel12: TQRLabel;
    QRPreviewController1: TQRPreviewController;
    ChildBand1: TQRChildBand;
    QRLabel37: TQRLabel;
    qrl_jefe3: TQRLabel;
    qrl_bodeguero2: TQRLabel;
    QRLabel36: TQRLabel;
    qrl_solicitante1: TQRLabel;
    QRLabel38: TQRLabel;
    ChildBand2: TQRChildBand;
    QRLabel21: TQRLabel;
    qrl_jefe: TQRLabel;
    qrl_bodeguero: TQRLabel;
    QRLabel25: TQRLabel;
    qrl_solicitante: TQRLabel;
    QRLabel28: TQRLabel;
    procedure ChildBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptRanchoAvanzado: TFrmRptRanchoAvanzado;

implementation

uses  DmBD, DecGral, Shared;
{$R *.dfm}

procedure TFrmRptRanchoAvanzado.ChildBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin

     if PIE_FIRMA_CARABINEROS then begin

      qrl_solicitante1.Caption := 'ENCARGADO DE BODEGA';

      qrl_bodeguero2.Caption   := 'JEFE DE COMISION';

      qrl_jefe3.Caption        := 'JEFE ADMINISTRATIVO';

   end;

   if PIE_FIRMA_FACH then begin

      qrl_solicitante1.Caption := 'SOLICITANTE';

      qrl_bodeguero2.Caption   := 'BODEGUERO';

      qrl_jefe3.Caption        := 'SUPERVISOR DE BODEGA';

   end;

end;

procedure TFrmRptRanchoAvanzado.ChildBand2BeforePrint(Sender: TQRCustomBand;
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
