unit UFrmRptMesaAlCierre;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QRCtrls, QuickRpt, Vcl.ExtCtrls,
  Data.DB, Bde.DBTables;

type
  TFrmRptMesaAlCierre = class(TForm)
    QuickRep1: TQuickRep;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText2: TQRDBText;
    QRExpr5: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr3: TQRExpr;
    QRDBText5: TQRDBText;
    detalle: TQRBand;
    QRDBText10: TQRDBText;
    QRDBText14: TQRDBText;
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
    QRBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptMesaAlCierre: TFrmRptMesaAlCierre;

implementation

{$R *.dfm}

end.
