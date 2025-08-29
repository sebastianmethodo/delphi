unit UFrmFDescuento;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, Db, DBTables, ExtCtrls, Data.Win.ADODB;

type
  TFrmRptFDescuento = class(TForm)
    QuickRep1: TQuickRep;
    Query1: TQuery;
    QRGroup2: TQRGroup;
    QRDBText10: TQRDBText;
    QRBand2: TQRBand;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand4: TQRBand;
    QRExpr1: TQRExpr;
    SubtotalCI: TQRLabel;
    QRBand5: TQRBand;
    QRExpr2: TQRExpr;
    QRLabel1: TQRLabel;
    QRBand1: TQRBand;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    ADOQuery1: TADOQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptFDescuento: TFrmRptFDescuento;

implementation

{$R *.DFM}


















end.
