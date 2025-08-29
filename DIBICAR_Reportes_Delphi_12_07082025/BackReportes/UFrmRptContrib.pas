unit UFrmRptContrib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,DMBD,
  ExtCtrls, quickrpt, Db, DBTables, Qrctrls;

type
  TFrmRptContrib = class(TForm)
    Query1: TQuery;
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRBand3: TQRBand;
    QRDBText2: TQRDBText;
    Query1id_producto: TIntegerField;
    Query1nombre: TStringField;
    Query1precio: TCurrencyField;
    Query1cant: TFloatField;
    QRDBText3: TQRDBText;
    QRExpr1: TQRExpr;
    QRBand2: TQRBand;
    titulo: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRBand4: TQRBand;
    Codigo: TQRLabel;
    Nombre: TQRLabel;
    Cantidad: TQRLabel;
    Precio: TQRLabel;
    Total: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptContrib: TFrmRptContrib;

implementation

{$R *.DFM}







end.
