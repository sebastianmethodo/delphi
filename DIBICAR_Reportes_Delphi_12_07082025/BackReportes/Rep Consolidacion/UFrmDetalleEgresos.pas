unit UFrmDetalleEgresos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, QuickRpt, Qrctrls, Db, Data.Win.ADODB;

type
  TFrmDetalleEgresos = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    PageHeaderBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRDBText1: TQRDBText;
    QRExpr1: TQRExpr;
    QRShape3: TQRShape;
    QRExpr2: TQRExpr;
    ColumnHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    Q1: TADOQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmDetalleEgresos: TFrmDetalleEgresos;

implementation

uses DmBD;

{$R *.DFM}

end.
