unit UListadoSubRecetas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, DBTables;

type
  TFrmRptSubRecetas2 = class(TForm)
    ListadoSubRec: TQuickRep;
    QRBand4: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText14: TQRDBText;
    QRBand1: TQRBand;
    Table1: TTable;
    qSubR: TQuery;
    QRGroup1: TQRGroup;
    QRExpr14: TQRExpr;
    QRBand3: TQRBand;
    QRExpr13: TQRExpr;
    QRBand2: TQRBand;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    fgma: TQRBand;
    qSubRid_subreceta: TIntegerField;
    qSubRnomSubRe: TStringField;
    qSubRnomReceta: TStringField;
    QRExpr1: TQRExpr;
    qSubRid_receta: TIntegerField;
    QRExpr2: TQRExpr;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptSubRecetas2: TFrmRptSubRecetas2;

implementation

{$R *.dfm}

end.
