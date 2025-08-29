unit UFrmRptDifInventario;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, QuickRpt, QRCtrls, DB, Data.Win.ADODB;

type
  TFrmRptDifInventario = class(TForm)
    Rpt: TQuickRep;
    QRBand4: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel7: TQRLabel;
    qr_fecha: TQRLabel;
    QRGroup1: TQRGroup;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel11: TQRLabel;
    QRBand3: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText12: TQRDBText;
    QRBand2: TQRBand;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRLabel18: TQRLabel;
    QRDBText18: TQRDBText;
    QRBand5: TQRBand;
    QRLabel19: TQRLabel;
    QRExpr6: TQRExpr;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRBand6: TQRBand;
    QRLabel20: TQRLabel;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRLabel21: TQRLabel;
    QRDBText19: TQRDBText;
    QRExpr17: TQRExpr;
    QRExpr18: TQRExpr;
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
    QRPreviewController1: TQRPreviewController;
    ChildBand2: TQRChildBand;
    QRLabel34: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel38: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptDifInventario: TFrmRptDifInventario;


implementation

{$R *.dfm}

end.
