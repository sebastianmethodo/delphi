unit UFrmRptArticulosStockCritico;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ExtCtrls, QuickRpt, QRCtrls, QRExport, DmBD,
  Data.Win.ADODB;

type
  TFrmRptArticulosStockCritico = class(TForm)
    StockCritico: TQuickRep;
    QRBand4: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText14: TQRDBText;
    QRBand1: TQRBand;
    QRGroup1: TQRGroup;
    QRLabel2: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel4: TQRLabel;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRBand2: TQRBand;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel3: TQRLabel;
    QRLabel7: TQRLabel;
    QRDBText10: TQRDBText;
    QRExcelFilter1: TQRExcelFilter;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    qSS_qArtStockC: TADOQuery;
    tSSTable1: TADOTable;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptArticulosStockCritico: TFrmRptArticulosStockCritico;

implementation

{$R *.dfm}

end.
