unit UfrmRptEventosPend;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QRCtrls, QuickRpt, Vcl.ExtCtrls,
  Data.DB, DmBD, Data.Win.ADODB, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TFrmRptEventosPend = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel8: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRLabel4: TQRLabel;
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
    tSSTable1: TADOTable;
    memeventos: TFDMemTable;
    memeventosnumero: TIntegerField;
    memeventosfecha_expiracion: TDateField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptEventosPend: TFrmRptEventosPend;

implementation

{$R *.dfm}

end.
