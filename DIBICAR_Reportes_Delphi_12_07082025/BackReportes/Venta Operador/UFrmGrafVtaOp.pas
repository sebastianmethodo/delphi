unit UFrmGrafVtaOp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, TeEngine, Series, Db, DBTables, ExtCtrls, TeeProcs, Chart,
  DBChart,quickrpt, QRCtrls, QrTee, VclTee.TeeGDIPlus, Data.Win.ADODB;

type
  TFrmGrafVtaop = class(TForm)
    QRope: TQuickRep;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRLabel1: TQRLabel;
    Label1: TQRLabel;
    Label2: TQRLabel;
    Label3: TQRLabel;
    ADOQuery1: TADOQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmGrafVtaop: TFrmGrafVtaop;

implementation

{$R *.DFM}


end.
