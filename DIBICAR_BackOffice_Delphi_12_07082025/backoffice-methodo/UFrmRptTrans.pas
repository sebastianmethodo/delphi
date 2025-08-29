unit UFrmRptTrans;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, Db,  ExtCtrls, StdCtrls, DmBD, Data.Win.ADODB;

type
  TFrmRptTransfer = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRBand4: TQRBand;
    QRGroup1: TQRGroup;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRDBText12: TQRDBText;
    QRLabel19: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRBand2: TQRBand;
    QRBand5: TQRBand;
    Pnumber: TQRSysData;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRDBText13: TQRDBText;
    QRExpr3: TQRExpr;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    qSS_Query1: TADOQuery;
    tSSTable1: TADOTable;
    qSS_Query1id_articulo: TAutoIncField;
    qSS_Query1id_mov: TAutoIncField;
    qSS_Query1fecha: TDateField;
    qSS_Query1unid: TWideStringField;
    qSS_Query1cant: TFloatField;
    qSS_Query1nombre: TWideStringField;
    qSS_Query1borigen: TWideStringField;
    qSS_Query1bdestino: TWideStringField;
    qSS_Query1costounit: TFloatField;
    QRLabelfechapie: TQRLabel;
    QRLabelGlosa: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel26: TQRLabel;
    qrlabelidcd: TQRLabel;
    QRLabel8: TQRLabel;
    QRDBText10: TQRDBText;
    qSS_Query1ID_MERMA: TIntegerField;
    qSS_Query1TIPO: TWideStringField;
    procedure QRBand5BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptTransfer: TFrmRptTransfer;

implementation

{$R *.DFM}

procedure TFrmRptTransfer.QRBand5BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  QRLabelfechapie.Caption := FormatDateTime('dd-mm-yyyy', date);
end;

end.
