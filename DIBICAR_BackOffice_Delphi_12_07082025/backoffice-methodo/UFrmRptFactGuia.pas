unit UFrmRptFactGuia;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, QRCtrls, QuickRpt, ExtCtrls, DmBD, Data.Win.ADODB;

type
  TFrmrptFactGuia = class(TForm)
    qr: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    fecha: TQRLabel;
    QRGroup1: TQRGroup;
    QRShape2: TQRShape;
    QRDBText1: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText9: TQRDBText;
    QRLabel18: TQRLabel;
    QRDBText18: TQRDBText;
    QRBand2: TQRBand;
    QRDBText7: TQRDBText;
    QRGroup2: TQRGroup;
    QRBand4: TQRBand;
    QRBand5: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel17: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel12: TQRLabel;
    QRSysData3: TQRSysData;
    gfooter: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRExpr2: TQRExpr;
    QRLabel8: TQRLabel;
    QRExpr3: TQRExpr;
    QRLabel11: TQRLabel;
    QRLabel13: TQRLabel;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRLabel19: TQRLabel;
    QRExpr10: TQRExpr;
    QRLabel20: TQRLabel;
    QRExpr11: TQRExpr;
    QRLabel21: TQRLabel;
    QRExpr12: TQRExpr;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRExpr13: TQRExpr;
    qSS_Query1: TADOQuery;
    tSSTable1: TADOTable;
    QRLabel10: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel24: TQRLabel;
    qSS_Query1prov: TWideStringField;
    qSS_Query1rut: TIntegerField;
    qSS_Query1dv: TWideStringField;
    qSS_Query1nfactura: TWideStringField;
    qSS_Query1nguia: TWideStringField;
    qSS_Query1fecha: TDateField;
    qSS_Query1fletetotal: TBCDField;
    qSS_Query1total: TFloatField;
    qSS_Query1iva: TFloatField;
    qSS_Query1ila: TFloatField;
    qSS_Query1descuento: TFMTBCDField;
    qSS_Query1recargo: TFMTBCDField;
    qSS_Query1fecha_vencimiento: TDateField;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel39: TQRLabel;
    qrlabelidcd: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmrptFactGuia: TFrmrptFactGuia;

implementation

{$R *.DFM}

end.
