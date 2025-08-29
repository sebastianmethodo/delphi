unit UFrmRptVtaOpResumen;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  quickrpt, Db, ExtCtrls, Qrctrls, Grids, DBGrids, Data.Win.ADODB;

type
  TFrmRptVtaOperadorResumen = class(TForm)
    Query1: TADOQuery;
    Query2: TADOQuery;
    QuickRep1: TQuickRep;
    QRBand2: TQRBand;
    QRDBText4: TQRDBText;
    QRExpr2: TQRExpr;
    QRLabel6: TQRLabel;
    Titulo: TQRBand;
    QRLabel1: TQRLabel;
    QRGroup3: TQRGroup;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRGroup2: TQRGroup;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRExpr1: TQRExpr;
    QRDBText3: TQRDBText;
    QRBand1: TQRBand;
    QRLabel19: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    Pag: TQRLabel;
    QRBand4: TQRBand;
    QRBand3: TQRBand;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRExpr3: TQRExpr;
    QRPreviewController1: TQRPreviewController;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptVtaOperadorResumen: TFrmRptVtaOperadorResumen;
  total: longint;
implementation
{$R *.DFM}











































end.
