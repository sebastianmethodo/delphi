unit UCompras;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, QuickRpt, Db, QRCtrls, ComCtrls, Data.Win.ADODB;

type
  TfrmCompras = class(TForm)
    rptCompras: TQuickRep;
    QRBand1: TQRBand;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    cTotal: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel1: TQRLabel;
    QRDBText5: TQRDBText;
    QRBand2: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRDBText9: TQRDBText;
    QRShape1: TQRShape;
    QRBand4: TQRBand;
    QRSumaNeto: TQRExpr;
    QRSumaIVA: TQRExpr;
    QRSumaTotal: TQRExpr;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRBand5: TQRBand;
    QRSysData2: TQRSysData;
    QRShape2: TQRShape;
    QRDBText6: TQRDBText;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRExpr1: TQRExpr;
    QRDBImage1: TQRDBImage;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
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
    QRPreviewController1: TQRPreviewController;
    ChildBand1: TQRChildBand;
    QRLabel38: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    qrl_solicitante: TQRLabel;
    qrl_bodeguero: TQRLabel;
    qrl_jefe: TQRLabel;
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCompras: TfrmCompras;

implementation
uses  DmBD, DecGral, Shared;
{$R *.DFM}


procedure TfrmCompras.ChildBand1BeforePrint(Sender: TQRCustomBand;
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
