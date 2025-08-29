unit UfrmRepComparaOC2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, QuickRpt, QRCtrls, Db, ExtCtrls, DmBD, Data.Win.ADODB;

type
  TfrmRepComparaOC2 = class(TForm)
    id_mov: TEdit;
    qSS_Query1: TADOQuery;
    qSS_Query2: TADOQuery;
    qSS_Query2nombre: TWideStringField;
    Table1: TADOTable;
    Table1ID_CONF: TIntegerField;
    Table1RUT: TStringField;
    Table1NOMBRE: TStringField;
    Table1DIRECCION: TStringField;
    Table1TELEFONO: TStringField;
    Table1FAX: TStringField;
    Table1email: TStringField;
    Table1LOGO: TBlobField;
    Table1RUTCONTACTO: TStringField;
    Table1CONTACTO: TStringField;
    Table1TEL_CONTACTO: TStringField;
    Table1OBSERVACION: TStringField;
    Table1DIAFISCAL: TDateField;
    Table1COMISION: TFloatField;
    Table1IVA: TFloatField;
    Table1COMUNA: TStringField;
    Table1CIUDAD: TStringField;
    qSS_Query1ID_DID: TAutoIncField;
    qSS_Query1ID_FACTURA: TIntegerField;
    qSS_Query1ID_GUIA: TIntegerField;
    qSS_Query1FECHA: TDateField;
    qSS_Query1TOTAL: TBCDField;
    qSS_Query1ID_ORDEN: TIntegerField;
    qSS_Query1FECHA_FACTURA: TDateField;
    qSS_Query1FECHA_GUIA: TDateField;
    qSS_Query1ID_ARTICULO: TIntegerField;
    qSS_Query1CANT_OC: TBCDField;
    qSS_Query1PRECIOUNIT: TBCDField;
    qSS_Query1CANT_FACTURA: TBCDField;
    qSS_Query1CANT_GUIA: TBCDField;
    qSS_Query1PROVEEDOR: TStringField;
    qSS_Query1NFACTURA: TWideStringField;
    qSS_Query1NORDEN: TIntegerField;
    qSS_Query1NGUIA: TWideStringField;
    ReporteConsumo: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRExpr2: TQRExpr;
    QRBand4: TQRBand;
    QRSysData2: TQRSysData;
    QRLabel20: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel21: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabelFecha: TQRLabel;
    QRLabelhora: TQRLabel;
    QRDBText17: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRGroup1: TQRGroup;
    QRLabel2: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel4: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel3: TQRLabel;
    qrband5: TQRBand;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRLabel13: TQRLabel;
    QRDBText9: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel15: TQRLabel;
    qSS_Query1PRECIO_OC: TBCDField;
    qSS_Query1PRECIO_FACTURA: TBCDField;
    qSS_Query1PRECIO_GUIA: TBCDField;
    QRExpr1: TQRExpr;
    QRLabel5: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel14: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText5: TQRDBText;
    qSS_Query1NOMBRE: TWideStringField;
    qSS_Query1FOLIO: TIntegerField;
    QRLabel16: TQRLabel;
    QRDBText10: TQRDBText;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRepComparaOC2: TfrmRepComparaOC2;

implementation

{$R *.DFM}

end.
