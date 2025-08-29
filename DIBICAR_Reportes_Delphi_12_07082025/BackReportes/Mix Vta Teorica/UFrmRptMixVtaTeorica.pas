unit UFrmRptMixVtaTeorica;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, Data.Win.ADODB;

type
  TFrmRptMixVtaTeorica = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    fecha: TQRLabel;
    filtro: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText6: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel15: TQRLabel;
    QRBand5: TQRBand;
    QRExpr7: TQRExpr;
    QRLabel4: TQRLabel;
    QRExpr6: TQRExpr;
    QRLabel8: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr13: TQRExpr;
    QRLabel17: TQRLabel;
    GProd: TQRGroup;
    QRBand4: TQRBand;
    QRBand6: TQRBand;
    QRLabel13: TQRLabel;
    QRLabel5: TQRLabel;
    QRExpr5: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr14: TQRExpr;
    QRLabel18: TQRLabel;
    QRBand2: TQRBand;
    QRSysData2: TQRSysData;
    QRLabel20: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel21: TQRLabel;
    Detail: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText11: TQRDBText;
    QRExpr2: TQRExpr;
    QRLabel14: TQRLabel;
    QRExpr12: TQRExpr;
    QRLabel16: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRExpr4: TQRExpr;
    QRLabel25: TQRLabel;
    QRDBText14: TQRDBText;
    QRExpr8: TQRExpr;
    QRLabel26: TQRLabel;
    QRDBText15: TQRDBText;
    QRExpr3: TQRExpr;
    Query1: TADOQuery;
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
    Query2: TADOQuery;
    Query3: TADOQuery;
    QRExpr9: TQRExpr;
    QRExpr17: TQRExpr;
    QRPreviewController1: TQRPreviewController;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptMixVtaTeorica: TFrmRptMixVtaTeorica;

implementation

{$R *.dfm}

end.
