unit UFrmRptListadoArticulos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, QuickRpt, DB, QRCtrls, DmBD, Data.Win.ADODB;

type
  TFrmRptListadoArticulos = class(TForm)
    ListadoClientes: TQuickRep;
    QRBand4: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand2: TQRBand;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRDBText10: TQRDBText;
    QRBand5: TQRBand;
    QRDBText11: TQRDBText;
    QRBand6: TQRBand;
    QRDBText13: TQRDBText;
    QRGroup2: TQRGroup;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRDBText12: TQRDBText;
    QRLabel8: TQRLabel;
    tSSTable1: TADOTable;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptListadoArticulos: TFrmRptListadoArticulos;

implementation

{$R *.dfm}

end.
