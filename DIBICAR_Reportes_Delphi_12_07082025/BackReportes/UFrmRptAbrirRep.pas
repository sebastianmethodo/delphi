unit UFrmRptAbrirRep;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, gtCstPlnEng, gtCstPDFEng,
  gtExPDFEng, gtPDFEng, gtCstDocEng, gtCstSpdEng, gtCstXLSEng, gtExXLSEng,
  gtXLSEng, gtClasses3, gtXportIntf, gtQRXportIntf, Bde.DBTables;

type
  TFrmRptAbrirRep = class(TForm)
    QR: TQuickRep;
    QRBand2: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptAbrirRep: TFrmRptAbrirRep;

implementation

{$R *.DFM}

end.
