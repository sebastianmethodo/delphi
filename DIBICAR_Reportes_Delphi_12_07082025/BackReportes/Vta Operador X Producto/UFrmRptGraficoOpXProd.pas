unit UFrmRptGraficoOpXProd;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, DBTables, TeeProcs, TeEngine,
  Chart, DbChart, QRTEE, Series, VclTee.TeeGDIPlus;

type
  TFrmRptGraficoOpXProd = class(TForm)
    OpXProdGrafico: TQuickRep;
    QRBand4: TQRBand;
    Ven: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    Table1: TTable;
    QRDBChart1: TQRDBChart;
    grafico: TQRChart;
    Query1: TQuery;
    Series1: TBarSeries;
    Producto: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptGraficoOpXProd: TFrmRptGraficoOpXProd;

implementation

{$R *.dfm}

end.
