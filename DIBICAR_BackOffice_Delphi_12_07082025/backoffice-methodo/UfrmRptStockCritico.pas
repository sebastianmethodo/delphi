unit UfrmRptStockCritico;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QRCtrls, QuickRpt, Vcl.ExtCtrls,
  Bde.DBTables, Data.DB, DmBD, Data.Win.ADODB;

type
  TFrmRptStockCritico = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel8: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRBand5: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel17: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel14: TQRLabel;
    QRBand2: TQRBand;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText4: TQRDBText;
      QRLabel6: TQRLabel;
      qSS_Query1: TADOQuery;
    tSSTable1: TADOTable;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptStockCritico: TFrmRptStockCritico;

implementation

{$R *.dfm}

end.
