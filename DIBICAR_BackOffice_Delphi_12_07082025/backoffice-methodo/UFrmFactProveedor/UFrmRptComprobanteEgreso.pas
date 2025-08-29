unit UFrmRptComprobanteEgreso;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, QuickRpt, QRCtrls, ExtCtrls;

type
  TFrmRptComEgreso = class(TForm)
    RPT1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel2: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    Table1: TTable;
    Table1Id_Conf: TAutoIncField;
    Table1Rut: TStringField;
    Table1Nombre: TStringField;
    Table1Direccion: TStringField;
    Table1Telefono: TStringField;
    Table1Fax: TStringField;
    Table1Email: TStringField;
    Table1Logo: TGraphicField;
    Table1RutContacto: TStringField;
    Table1Contacto: TStringField;
    Table1Tel_contacto: TStringField;
    Table1Observacion: TStringField;
    Table1DiaFiscal: TDateField;
    Q1: TQuery;
    PageFooterBand1: TQRBand;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRGroup1: TQRGroup;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRDBText6: TQRDBText;
    QRShape1: TQRShape;
    QRBand5: TQRBand;
    QRLabel9: TQRLabel;
    QRExpr2: TQRExpr;
    QRBand3: TQRBand;
    QRSysData2: TQRSysData;
    QRLabel20: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel21: TQRLabel;
    QRSysData4: TQRSysData;
    QRShape2: TQRShape;
    QRLabel10: TQRLabel;
    QRLabel8: TQRLabel;
    QRShape3: TQRShape;
    QRLabel11: TQRLabel;
    Q1id_factura: TIntegerField;
    Q1id_proveedor: TIntegerField;
    Q1total_a_pagar: TFloatField;
    Q1estado: TStringField;
    Q1nombre: TStringField;
    Q1rut: TIntegerField;
    Q1dv: TStringField;
    Q1nfactura: TStringField;
    Q1fecha_vencimiento: TDateField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptComEgreso: TFrmRptComEgreso;

implementation

{$R *.DFM}

end.
