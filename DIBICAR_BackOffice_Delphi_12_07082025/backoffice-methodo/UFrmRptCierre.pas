unit UFrmRptCierre;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  quickrpt, Db, DBTables, ExtCtrls, Qrctrls;

type
  TFrmRptCierre = class(TForm)
    Qrcierre: TQuickRep;
    Query1: TQuery;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    ureal: TQRExpr;
    QRDBText5: TQRDBText;
    QRBand2: TQRBand;
    titulo: TQRLabel;
    QRBand3: TQRBand;
    Codigo: TQRLabel;
    Nombre: TQRLabel;
    sinicial: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText6: TQRDBText;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    uideal: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRLabel6: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr3: TQRExpr;
    QRLabel7: TQRLabel;
    QRExpr6: TQRExpr;
    QRLabel8: TQRLabel;
    Table1: TTable;
    QRDBImage1: TQRDBImage;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRLabel15: TQRLabel;
    QRDBText14: TQRDBText;
    QRExpr2: TQRExpr;
    Finicio: TQRLabel;
    QRLabel9: TQRLabel;
    ftermino: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRGroup1: TQRGroup;
    QRGroup2: TQRGroup;
    GFooter2: TQRBand;
    GFooter1: TQRBand;
    QRDBText2: TQRDBText;
    QRExpr7: TQRExpr;
    QRLabel12: TQRLabel;
    QRDBText3: TQRDBText;
    QRExpr8: TQRExpr;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRBand5: TQRBand;
    QRExpr11: TQRExpr;
    QRLabel18: TQRLabel;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRLabel19: TQRLabel;
    QRExpr18: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr20: TQRExpr;
    QRExpr21: TQRExpr;
    QRBand6: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel20: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel21: TQRLabel;
    QRSysData3: TQRSysData;
    procedure QrcierreAfterPreview(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptCierre: TFrmRptCierre;

implementation

{$R *.DFM}











































procedure TFrmRptCierre.QrcierreAfterPreview(Sender: TObject);
begin
with QRCierre do begin
  ShortDateFormat:='DDMMYY';
  QRPrinter.Save('Cierre'+DateToSTr(date)+'.qr');
end;


end;

end.
