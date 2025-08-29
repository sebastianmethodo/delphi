unit UFrmRptDetMovArtOK;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, QuickRpt, QRCtrls, ExtCtrls;

type
  TFrmRptDetMovArtOK = class(TForm)
    QR: TQuickRep;
    QRBand4: TQRBand;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr20: TQRExpr;
    QRExpr21: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr22: TQRExpr;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    fecha: TQRLabel;
    lbod: TQRLabel;
    fl: TQRLabel;
    QRBand2: TQRBand;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRSysData4: TQRSysData;
    Pag: TQRLabel;
    QRBand3: TQRBand;
    ga: TQRGroup;
    QRExpr14: TQRExpr;
    fga: TQRBand;
    QRExpr10: TQRExpr;
    QRExpr15: TQRExpr;
    QRGroup1: TQRGroup;
    QRExpr11: TQRExpr;
    QRGroup2: TQRGroup;
    QRExpr9: TQRExpr;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    fgma: TQRBand;
    fgm: TQRBand;
    Query1: TQuery;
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
    Query1id_mov: TIntegerField;
    Query1fecha: TDateField;
    Query1tipo: TIntegerField;
    Query1id_articulo: TIntegerField;
    Query1cant: TFloatField;
    Query1mov: TIntegerField;
    Query1preciounit: TFloatField;
    Query1ENTRADA: TFloatField;
    Query1SALIDA: TFloatField;
    Query1id_bodega: TIntegerField;
    Query1NUEVOCPP: TFloatField;
    Query1NUEVOSTOCK: TFloatField;
    Query1nombre: TStringField;
    Query1impuesto2: TFloatField;
    Query1id_unid_inventario: TIntegerField;
    Query1abrev: TStringField;
    Query1NOMBODEGA: TStringField;
    Query1NOMGRUPOARTICULO: TStringField;
    Query1NOMGRUPOMAYOR: TStringField;
    Query1NOMGMAYORART: TStringField;
    Query1TIPOREGISTRO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptDetMovArtOK: TFrmRptDetMovArtOK;

implementation

{$R *.dfm}

end.
