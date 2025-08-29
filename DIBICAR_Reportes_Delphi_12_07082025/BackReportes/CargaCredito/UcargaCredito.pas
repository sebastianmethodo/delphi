unit UcargaCredito;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, QuickRpt, Db, DBTables, QRCtrls;

type
  TfrmRptCargaCredito = class(TForm)
    reportecredito: TQuickRep;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRBand4: TQRBand;
    Q1: TQuery;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    n_boletas: TQRLabel;
    n_rest: TQRLabel;
    QRLabel15: TQRLabel;
    n_norest: TQRLabel;
    QRLabel17: TQRLabel;
    n_rest_norest: TQRLabel;
    asdasd: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    f_fecha: TQRLabel;
    f_cliente: TQRLabel;
    f_centro: TQRLabel;
    f_operador: TQRLabel;
    f_tipo: TQRLabel;
    QRExpr2: TQRExpr;
    QRDBText11: TQRDBText;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRExpr3: TQRExpr;
    QRDBText12: TQRDBText;
    QRDBImage1: TQRDBImage;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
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
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRptCargaCredito: TfrmRptCargaCredito;

implementation

{$R *.DFM}

procedure TfrmRptCargaCredito.FormShow(Sender: TObject);
begin
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';
end;

end.
