unit ufrmRptGuiasDetalle;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, QRCtrls, ExtCtrls, Db, DBTables;

type
  TfrmRptGuiaDetalle = class(TForm)
    RPT1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRBand2: TQRBand;
    QRGroup1: TQRGroup;
    Q1: TQuery;
    QRLabel2: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel3: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel4: TQRLabel;
    QRDBText3: TQRDBText;
    QRLabel5: TQRLabel;
    QRDBText4: TQRDBText;
    QRBand3: TQRBand;
    QRDBText5: TQRDBText;
    QRLabel6: TQRLabel;
    QRDBText6: TQRDBText;
    QRLabel7: TQRLabel;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRBand4: TQRBand;
    QRExpr1: TQRExpr;
    QRBand5: TQRBand;
    QRExpr2: TQRExpr;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRExpr3: TQRExpr;
    Filtro: TQRLabel;
    QRLabel13: TQRLabel;
    QRDBText12: TQRDBText;
    Q2: TQuery;
    QRDBText13: TQRDBText;
    QRDBImage1: TQRDBImage;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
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
    Q1id_guia: TIntegerField;
    Q1nguia: TStringField;
    Q1fecha: TDateField;
    Q1estado: TStringField;
    Q1id_proveedor: TIntegerField;
    Q1NomOperador: TStringField;
    Q1id_articulo: TIntegerField;
    Q1cantidad: TFloatField;
    Q1precio: TFloatField;
    Q1cantidad2: TFloatField;
    Q1precio2: TFloatField;
    Q1nombre: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRptGuiaDetalle: TfrmRptGuiaDetalle;

implementation

{$R *.DFM}

end.
