unit UFrmRptMesa;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, Db, ExtCtrls, StdCtrls, DmBD, Data.Win.ADODB;

type
  TFrmRptMesa = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand2: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    Resumen: TQRBand;
    detalle: TQRBand;
    QRDBText10: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRDBText14: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText2: TQRDBText;
    QRExpr5: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr3: TQRExpr;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel5: TQRLabel;
    fecha: TQRLabel;
    QRBand5: TQRBand;
    QRSysData2: TQRSysData;
    QRLabel20: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel21: TQRLabel;
    QRSysData4: TQRSysData;
    TDescuento: TQRLabel;
    TConsumo: TQRLabel;
    TPropina: TQRLabel;
    QRLabel1: TQRLabel;
    QRDBText5: TQRDBText;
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
  FrmRptMesa: TFrmRptMesa;

implementation

{$R *.DFM}

































end.
