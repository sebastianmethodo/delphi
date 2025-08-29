unit UFrmRptFacturaR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  quickrpt, Db, ExtCtrls, Qrctrls, Grids, DBGrids, StdCtrls,
  DBCtrls, Data.Win.ADODB;

type
  TFrmRptFacturaR = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRGroup1: TQRGroup;
    QRGroup2: TQRGroup;
    QRBand4: TQRBand;
    fecha: TQRLabel;
    QRBand5: TQRBand;
    QRSysData2: TQRSysData;
    QRLabel12: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel15: TQRLabel;
    RProveedor: TQRBand;
    QRTotal: TQRBand;
    QRExpr3: TQRExpr;
    Total: TQRLabel;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRLabel6: TQRLabel;
    QRDBText8: TQRDBText;
    QRExpr2: TQRExpr;
    QRBand2: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRExpr1: TQRExpr;
    QRLabel11: TQRLabel;
    Cl_compra: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel13: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel14: TQRLabel;
    QRLabel16: TQRLabel;
    QRDBText9: TQRDBText;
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
    QRBand3: TQRBand;
    QRPreviewController1: TQRPreviewController;
    ChildBand1: TQRChildBand;
    QRLabel2: TQRLabel;
    qrl_solicitante: TQRLabel;
    qrl_jefe: TQRLabel;
    QRLabel18: TQRLabel;
    qrl_bodeguero: TQRLabel;
    QRLabel20: TQRLabel;
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptFacturaR: TFrmRptFacturaR;
  total: longint;
implementation
uses  DmBD, DecGral, Shared;
{$R *.DFM}

procedure TFrmRptFacturaR.ChildBand1BeforePrint(Sender: TQRCustomBand;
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
