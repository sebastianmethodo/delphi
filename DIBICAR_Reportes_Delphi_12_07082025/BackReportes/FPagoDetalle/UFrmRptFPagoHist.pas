unit UFrmRptFPagoHist;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, ExtCtrls, QuickRpt, Qrctrls;

type
  TFrmRptFPagoHist = class(TForm)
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
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRDBImage1: TQRDBImage;
    QRDBText1: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRLabel2: TQRLabel;
    QFpago: TQuery;
    QRBand2: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRBand3: TQRBand;
    Fpago: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRGroup1: TQRGroup;
    GFooter: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel4: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptFPagoHist: TFrmRptFPagoHist;

implementation

{$R *.DFM}

end.
