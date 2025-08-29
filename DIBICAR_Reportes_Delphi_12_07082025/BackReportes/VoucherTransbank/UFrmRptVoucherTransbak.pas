unit UFrmRptVoucherTransbak;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QRCtrls, QuickRpt, Vcl.ExtCtrls,
  Bde.DBTables, Data.DB;

type
  TUFrmRptVoucherTransbank = class(TForm)
    VoucherTransbank: TQuickRep;
    QRBand4: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    Fecha: TQRLabel;
    desde: TQRLabel;
    QRLabel11: TQRLabel;
    hasta: TQRLabel;
    QRGroup1: TQRGroup;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel5: TQRLabel;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText13: TQRDBText;
    QRBand2: TQRBand;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel12: TQRLabel;
    QRBand1: TQRBand;
    QRBand5: TQRBand;
    QRLabel6: TQRLabel;
    QRExpr1: TQRExpr;
    qVoucher: TQuery;
    Table1: TTable;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRDBText5: TQRDBText;
    QRDBText10: TQRDBText;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  UFrmRptVoucherTransbank: TUFrmRptVoucherTransbank;

implementation

{$R *.dfm}

end.
