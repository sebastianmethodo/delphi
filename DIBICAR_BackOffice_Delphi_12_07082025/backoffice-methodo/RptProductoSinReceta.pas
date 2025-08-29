unit RptProductoSinReceta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QuickRpt, QRCtrls, Vcl.ExtCtrls,
  Data.DB, Data.Win.ADODB, DmBD;

type
  TUfrmRptProductoSinReceta = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel8: TQRLabel;
    QRDBImage1: TQRDBImage;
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
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    qSS_Query1: TADOQuery;
    tSSTable1: TADOTable;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  UfrmRptProductoSinReceta: TUfrmRptProductoSinReceta;

implementation

{$R *.dfm}

end.
