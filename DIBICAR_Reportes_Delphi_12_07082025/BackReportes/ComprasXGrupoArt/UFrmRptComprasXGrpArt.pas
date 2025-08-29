unit UFrmRptComprasXGrpArt;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, QRCtrls,
  QuickRpt, Vcl.ExtCtrls, Data.Win.ADODB;

type
  TFrmRptComprasXGrpArt = class(TForm)
    ComprasXPoveedor: TQuickRep;
    QRBand4: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    Fecha: TQRLabel;
    desde: TQRLabel;
    QRLabel11: TQRLabel;
    hasta: TQRLabel;
    QRGroup1: TQRGroup;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText10: TQRDBText;
    QRBand2: TQRBand;
    QRSysData2: TQRSysData;
    QRLabel12: TQRLabel;
    QRBand1: TQRBand;
    QRBand5: TQRBand;
    QRLabel6: TQRLabel;
    QRExpr1: TQRExpr;
    QRBand6: TQRBand;
    QRLabel13: TQRLabel;
    QRExpr10: TQRExpr;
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
    ADOQuery1: TADOQuery;
    QRPreviewController1: TQRPreviewController;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptComprasXGrpArt: TFrmRptComprasXGrpArt;

implementation

{$R *.dfm}

end.
