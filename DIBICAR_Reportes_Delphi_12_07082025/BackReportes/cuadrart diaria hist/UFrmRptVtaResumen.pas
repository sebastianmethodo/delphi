unit UFrmRptVtaResumen;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  quickrpt, Db, DBTables, ExtCtrls, Qrctrls, Grids, DBGrids;

type
  TFrmRptVtaFamiliaResumen = class(TForm)
    Query1: TQuery;
    Query2: TQuery;
    QuickRep1: TQuickRep;
    QRBand3: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr2: TQRExpr;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel5: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRDBText5: TQRDBText;
    QRLabel2: TQRLabel;
    QRDBText6: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel3: TQRLabel;
    QRSubDetail1: TQRSubDetail;
    Detail: TQRBand;
    QRExpr3: TQRExpr;
    QRDBText2: TQRDBText;
    QRExpr4: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRBand5: TQRBand;
    QRExpr7: TQRExpr;
    QRLabel4: TQRLabel;
    QRExpr6: TQRExpr;
    QRExpr8: TQRExpr;
    QRDBText14: TQRDBText;
    QRDBText12: TQRDBText;
    QRBand6: TQRBand;
    QRExpr12: TQRExpr;
    QRLabel15: TQRLabel;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    Total: TQRLabel;
    QRBand2: TQRBand;
    QRGroup3: TQRGroup;
    QRBand4: TQRBand;
    QRLabel16: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRSysData4: TQRSysData;
    Pag: TQRLabel;
    QRBand7: TQRBand;
    QRLabel17: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    fecha: TQRLabel;
    QRBand8: TQRBand;
    QRLabel18: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptVtaFamiliaResumen: TFrmRptVtaFamiliaResumen;
  total: longint;
implementation
{$R *.DFM}

















































end.
