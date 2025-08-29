unit UFrmDetalleDescuentos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, QuickRpt, Qrctrls, Db, Data.Win.ADODB;

type
  TFrmDetalleDescuentos = class(TForm)
    QuickRep1: TQuickRep;
    ColumnHeaderBand1: TQRBand;
    DetailBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel2: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRShape3: TQRShape;
    PageHeaderBand1: TQRBand;
    Q1: TADOQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmDetalleDescuentos: TFrmDetalleDescuentos;

implementation

{$R *.DFM}

end.
