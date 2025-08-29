unit UFrmRptMermas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, Db, ExtCtrls, StdCtrls, Data.Win.ADODB;

type
  TFrmRptMermas = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText14: TQRDBText;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRBand4: TQRBand;
    QRGroup1: TQRGroup;
    QRLabel11: TQRLabel;
    QRDBText10: TQRDBText;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRDBText11: TQRDBText;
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
    QRSysData4: TQRSysData;
    Pag: TQRLabel;
    lbldescripcion: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText13: TQRDBText;
    QRBand6: TQRBand;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRDBText17: TQRDBText;
    QRLabel9: TQRLabel;
    QRDBText16: TQRDBText;
    QuickRep2: TQuickRep;
    QRBand7: TQRBand;
    QRLabel10: TQRLabel;
    QRBand8: TQRBand;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRExpr3: TQRExpr;
    QRBand9: TQRBand;
    QRLabel14: TQRLabel;
    QRExpr6: TQRExpr;
    QRGroup2: TQRGroup;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRDBText30: TQRDBText;
    QRDBText31: TQRDBText;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRDBText33: TQRDBText;
    QRLabel32: TQRLabel;
    QRDBText34: TQRDBText;
    QRBand10: TQRBand;
    QRBand11: TQRBand;
    QRLabel33: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData5: TQRSysData;
    QRSysData6: TQRSysData;
    QRLabel34: TQRLabel;
    QRBand12: TQRBand;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRShape1: TQRShape;
    QRLabel20: TQRLabel;
    QRLabel27: TQRLabel;
    QRShape2: TQRShape;
    Total_Cantidad: TQRLabel;
    Total_Valorizado: TQRLabel;
    ADOQuery1: TADOQuery;
    ADOTable1: TADOTable;
    ADOTable1ID_CONF: TAutoIncField;
    ADOTable1RUT: TWideStringField;
    ADOTable1NOMBRE: TWideStringField;
    ADOTable1DIRECCION: TWideStringField;
    ADOTable1TELEFONO: TWideStringField;
    ADOTable1FAX: TWideStringField;
    ADOTable1email: TWideStringField;
    ADOTable1LOGO: TBlobField;
    ADOTable1RUTCONTACTO: TWideStringField;
    ADOTable1CONTACTO: TWideStringField;
    ADOTable1TEL_CONTACTO: TWideStringField;
    ADOTable1OBSERVACION: TWideStringField;
    ADOTable1DIAFISCAL: TDateField;
    ADOQuery2: TADOQuery;
    QRLabel28: TQRLabel;
    QRLabel37: TQRLabel;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRLabel38: TQRLabel;
    QRDBText18: TQRDBText;
    QRPreviewController1: TQRPreviewController;
    qrc_RepMerma: TQRCompositeReport;
    procedure qrc_RepMermaAddReports(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptMermas: TFrmRptMermas;

implementation

uses UFrmFirma;


{$R *.DFM}

procedure TFrmRptMermas.qrc_RepMermaAddReports(Sender: TObject);
begin

  qrc_RepMerma.Reports.add(FrmRptMermas.QuickRep1);
  qrc_RepMerma.Reports.add(FrmFirma.qrp_Firma);

end;

end.
