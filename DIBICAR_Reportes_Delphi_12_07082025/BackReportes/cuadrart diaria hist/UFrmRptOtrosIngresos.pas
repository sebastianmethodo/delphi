unit UFrmRptOtrosIngresos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, QRCtrls, QuickRpt, ExtCtrls, Data.Win.ADODB;

type
  TFrmRptOtrosIngresos = class(TForm)
    QuickRep1: TQuickRep;
    QRBand2: TQRBand;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand5: TQRBand;
    QRExpr2: TQRExpr;
    QRLabel1: TQRLabel;
    QRBand1: TQRBand;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    Query1: TADOQuery;
    QRPreviewController1: TQRPreviewController;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptOtrosIngresos: TFrmRptOtrosIngresos;

implementation

{$R *.DFM}

end.
