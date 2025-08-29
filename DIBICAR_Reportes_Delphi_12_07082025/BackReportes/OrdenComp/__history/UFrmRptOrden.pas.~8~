unit UFrmRptOrden;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  quickrpt, Db, ExtCtrls, Qrctrls, Grids, DBGrids, Data.Win.ADODB;

type
  TFrmRptOrdComp = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRLabel18: TQRLabel;
    QRBand3: TQRBand;
    QRExpr5: TQRExpr;
    QRDBText4: TQRDBText;
    QRExpr1: TQRExpr;
    QRLabel5: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText9: TQRDBText;
    QRLabel14: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText3: TQRDBText;
    QRLabel8: TQRLabel;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRBand2: TQRBand;
    QRExpr3: TQRExpr;
    QRDBText2: TQRDBText;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRDBText7: TQRDBText;
    QRGroup2: TQRGroup;
    QRBand4: TQRBand;
    fecha: TQRLabel;
    QRLabel17: TQRLabel;
    QRDBText18: TQRDBText;
    QRBand5: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel2: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel12: TQRLabel;
    QRSysData4: TQRSysData;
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
    SummaryBand1: TQRBand;
    QRLabel37: TQRLabel;
    qrl_jefe: TQRLabel;
    qrl_bodeguero: TQRLabel;
    QRLabel36: TQRLabel;
    qrl_solicitante: TQRLabel;
    QRLabel38: TQRLabel;
    procedure SummaryBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptOrdComp: TFrmRptOrdComp;
  total: longint;
implementation
uses ufrmfiltroorden, DmBD, DecGral, Shared;
{$R *.DFM}


procedure TFrmRptOrdComp.SummaryBand1BeforePrint(Sender: TQRCustomBand;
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
