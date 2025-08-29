unit UFrmGrafVtaOpBarra;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, TeeProcs, TeEngine, Chart, DBChart, QrTee, QuickRpt, Db,
  DBTables, Series, StdCtrls, QRCtrls, VclTee.TeeGDIPlus, Data.Win.ADODB;

type
  TFrmGrafVtaopBarra = class(TForm)
    QRopebarra: TQuickRep;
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
  FrmGrafVtaopBarra: TFrmGrafVtaopBarra;

implementation

USES DmBD;

{$R *.DFM}

end.
