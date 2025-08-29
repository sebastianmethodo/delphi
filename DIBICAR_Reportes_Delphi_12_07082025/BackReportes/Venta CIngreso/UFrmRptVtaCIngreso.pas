unit UFrmRptVtaCIngreso;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  quickrpt, Db, ExtCtrls, Qrctrls, Grids, DBGrids, QRExport,
  QRWebFilt, Data.Win.ADODB;

type
  TFrmRptVtaCIngreso = class(TForm)
    qr1: TQuickRep;
    QRBand2: TQRBand;
    QRLabel3: TQRLabel;
    QRDBImage2: TQRDBImage;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText9: TQRDBText;
    fecha: TQRLabel;
    gf: TQRBand;
    QRExpr8: TQRExpr;
    QRLabel5: TQRLabel;
    gh: TQRGroup;
    QRExpr6: TQRExpr;
    d: TQRBand;
    QRExpr7: TQRExpr;
    QRExpr9: TQRExpr;
    qrc: TQRCompositeReport;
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
    Q1: TADOQuery;
    QRPreviewController1: TQRPreviewController;
    procedure qrCAddReports(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptVtaCIngreso: TFrmRptVtaCIngreso;
  total: longint;
implementation
  uses UfrmFiltroVtaOp, UFrmRptCostoCIngreso;
{$R *.DFM}



 procedure TFrmRptVtaCIngreso.qrCAddReports(Sender: TObject);
begin
qrC.Reports.add(qr1);
qrC.Reports.add(FrmRptCostoCIngreso.qr3);
end;

end.
