unit UFrmNewRptGestion;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QuickRpt, QRCtrls, Vcl.ExtCtrls,
  Data.DB, Bde.DBTables;

type
  TFrmNewRptGestion = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    Fecha: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRBand5: TQRBand;
    QRBand2: TQRBand;
    QRDBText6: TQRDBText;
    QRGroup2: TQRGroup;
    QRGroup3: TQRGroup;
    QRLabel17: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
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
    Table1Comision: TFloatField;
    QRpt: TQuery;
    QRLabel5: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmNewRptGestion: TFrmNewRptGestion;

implementation

{$R *.dfm}

end.
