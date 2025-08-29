unit UfrmRepConsumo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, QuickRpt, QRCtrls, Db, DBTables, ExtCtrls;

type
  TfrmRepConsumo = class(TForm)
    ReporteConsumo: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText7: TQRDBText;
    consumo_directo: TQRGroup;
    fin_consumodirecto: TQRBand;
    QRExpr14: TQRExpr;
    QRLabel7: TQRLabel;
    QRExpr2: TQRExpr;
    QRLabel10: TQRLabel;
    QRLabel9: TQRLabel;
    QRExpr3: TQRExpr;
    cd_titulos: TQRGroup;
    QRLabel16: TQRLabel;
    Query1: TQuery;
    Query1id_mov: TIntegerField;
    Query1id_bodega: TIntegerField;
    Query1id_centroingreso: TIntegerField;
    Query1fecha: TDateField;
    Query1NomBodega: TStringField;
    Query1NomCentroIngreso: TStringField;
    Query1id_articulo: TIntegerField;
    Query1NomArticulo: TStringField;
    Query1cantidad: TFloatField;
    Query1costo: TFloatField;
    Query1nombre_unidad: TStringField;
    Query1total: TFloatField;
    Query1hora: TTimeField;
    Query1NomOperador: TStringField;
    QRExpr1: TQRExpr;
    QRExpr4: TQRExpr;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    fin_titulos: TQRBand;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRDBText6: TQRDBText;
    QRDBImage1: TQRDBImage;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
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
    QRBand2: TQRBand;
    QRLabel8: TQRLabel;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRepConsumo: TfrmRepConsumo;

implementation

{$R *.DFM}

end.
