unit UFrmRptCDStock;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Qrctrls, quickrpt, ExtCtrls;

type
  TFrmRptCDStock = class(TForm)
    QrCDiarioStock: TQuickRep;
    QRBand2: TQRBand;
    bTitulo: TQRLabel;
    QRExpr2: TQRExpr;
    Query1: TQuery;
    QRGroup1: TQRGroup;
    GrArticulo: TQRGroup;
    QRBand3: TQRBand;
    Detail: TQRBand;
    QRBand1: TQRBand;
    Query1Centro: TStringField;
    Query1id_articulo: TIntegerField;
    Query1nombre: TStringField;
    Query1cantReceta: TFloatField;
    Query1unidReceta: TStringField;
    Query1venta: TIntegerField;
    Query1Bodega: TStringField;
    Query1StockBodega: TFloatField;
    QRDBText2: TQRDBText;
    QRBand5: TQRBand;
    QRLabel1: TQRLabel;
    TReceta: TQRExpr;
    CanVend: TQRExpr;
    QRDBText1: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRExpr1: TQRExpr;
    Query1recetaxinv: TIntegerField;
    Query1unidInv: TStringField;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptCDStock: TFrmRptCDStock;

implementation

{$R *.DFM}






end.
