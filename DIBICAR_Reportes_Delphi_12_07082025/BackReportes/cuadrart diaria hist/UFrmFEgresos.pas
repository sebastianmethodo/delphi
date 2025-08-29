unit UFrmFEgresos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Qrctrls, quickrpt, ExtCtrls;

type
  TFrmRptFEgresos = class(TFrmRptFDescuento)
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRDBText1: TQRDBText;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptFEgresos: TFrmRptFEgresos;

implementation

{$R *.DFM}







end.
