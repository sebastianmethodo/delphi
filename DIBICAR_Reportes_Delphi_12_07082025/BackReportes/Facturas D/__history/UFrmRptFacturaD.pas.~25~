unit UFrmRptFacturaD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  quickrpt, Db, ExtCtrls, Qrctrls, Grids, DBGrids, StdCtrls,
  DBCtrls, Data.Win.ADODB;

type
  TFrmRptFacturaD = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRBand3: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel5: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText10: TQRDBText;
    QRBand2: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText7: TQRDBText;
    QRGroup2: TQRGroup;
    QRBand4: TQRBand;
    QRDBText9: TQRDBText;
    QRLabel18: TQRLabel;
    QRDBText18: TQRDBText;
    QRLabel2: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr4: TQRExpr;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    fecha: TQRLabel;
    QRBand5: TQRBand;
    QRSysData2: TQRSysData;
    QRLabel12: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel19: TQRLabel;
    QRExpr8: TQRExpr;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText16: TQRDBText;
    QRLabel22: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel23: TQRLabel;
    QRDBText19: TQRDBText;
    QRLabel25: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr6: TQRExpr;
    Cl_Compra: TQRLabel;
    QRLabel27: TQRLabel;
    QRDBText17: TQRDBText;
    QRDBText21: TQRDBText;
    QRLabel28: TQRLabel;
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
    HojaFactura: TQuickRep;
    QRBand6: TQRBand;
    QRLabel38: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel35: TQRLabel;
    QRExpr9: TQRExpr;
    QRPreviewController1: TQRPreviewController;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    qrl_bodeguero: TQRLabel;
    qrl_jefe: TQRLabel;
    QRLabel26: TQRLabel;
    qrl_solicitante: TQRLabel;
    QRLabel30: TQRLabel;
    procedure SummaryBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptFacturaD: TFrmRptFacturaD;
  total: longint;
implementation

uses  DmBD, DecGral, Shared;
{$R *.DFM}


procedure TFrmRptFacturaD.SummaryBand1BeforePrint(Sender: TQRCustomBand;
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


