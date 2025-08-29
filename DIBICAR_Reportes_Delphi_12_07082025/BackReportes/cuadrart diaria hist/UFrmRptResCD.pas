unit UFrmRptResCD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  quickrpt, Qrctrls, Db, ExtCtrls, Data.Win.ADODB;

type
  TFrmRptCD = class(TForm)
    QrCDiaria: TQuickRep;
    QRBand3: TQRBand;
    QRExpr2: TQRExpr;
    QRLabel2: TQRLabel;
    QRExpr4: TQRExpr;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    Detalle: TQRBand;
    QRDBText3: TQRDBText;
    QRExpr8: TQRExpr;
    QRGroup2: TQRGroup;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRDBText2: TQRDBText;
    QRExpr5: TQRExpr;
    QRBand4: TQRBand;
    QRExpr3: TQRExpr;
    QRLabel1: TQRLabel;
    QRExpr7: TQRExpr;
    titulo: TQRBand;
    QRLabel3: TQRLabel;
    QRBand5: TQRBand;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    Query1: TADOQuery;
    QRPreviewController1: TQRPreviewController;
    procedure QrCDiariaAfterPreview(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptCD: TFrmRptCD;

implementation

{$R *.DFM}

















procedure TFrmRptCD.QrCDiariaAfterPreview(Sender: TObject);
begin
   {with QBorrapedido do
   begin
   sql.clear;
   sql.add('delete from pedido');
   execsql;
   end;}
end;




end.
