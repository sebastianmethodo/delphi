unit UFrmRptResumen;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, QuickRpt, Db, Qrctrls, StdCtrls, Data.Win.ADODB;

type
  TFrmRptResumen = class(TForm)
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    Fecha: TQRLabel;
    QRBand5: TQRBand;
    QuickRep1: TQuickRep;
    QRDBImage1: TQRDBImage;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    footer: TQRBand;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel72: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel74: TQRLabel;
    QRLabel75: TQRLabel;
    VentaNeta: TQRLabel;
    Iva: TQRLabel;
    Total: TQRLabel;
    Descuentos: TQRLabel;
    QRLabel80: TQRLabel;
    DocAnul: TQRLabel;
    QRLabel82: TQRLabel;
    MontoProdAnul: TQRLabel;
    QRLabel84: TQRLabel;
    QRLabel85: TQRLabel;
    MontoDocAnul: TQRLabel;
    NumProdAnul: TQRLabel;
    QRLabel88: TQRLabel;
    QRLabel89: TQRLabel;
    NOrden: TQRLabel;
    QRLabel91: TQRLabel;
    MontoOrden: TQRLabel;
    QRLabel93: TQRLabel;
    QRLabel94: TQRLabel;
    NFacturas: TQRLabel;
    QRLabel96: TQRLabel;
    MFacturas: TQRLabel;
    QRLabel98: TQRLabel;
    QRLabel99: TQRLabel;
    QRLabel102: TQRLabel;
    QRShape3: TQRShape;
    Mesa1: TQRLabel;
    QRLabel2: TQRLabel;
    IngresoVta: TQRLabel;
    Compras: TQRLabel;
    QRShape1: TQRShape;
    QRLabel4: TQRLabel;
    Utilidad: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRBand2: TQRBand;
    QRDBText6: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText2: TQRDBText;
    QRLabel18: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRGroup2: TQRGroup;
    QRGroup3: TQRGroup;
    QRLabel17: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    ingventa: TQRExpr;
    QRLabel8: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel10: TQRLabel;
    imp1fact: TQRLabel;
    imp2fact: TQRLabel;
    totfact: TQRLabel;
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
    QRpt: TADOQuery;
    Query1: TADOQuery;
    Query2: TADOQuery;
    QRPreviewController1: TQRPreviewController;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptResumen: TFrmRptResumen;

implementation

{$R *.DFM}

end.
