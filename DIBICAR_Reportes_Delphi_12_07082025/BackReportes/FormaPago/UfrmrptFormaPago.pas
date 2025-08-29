unit UfrmrptFormaPago;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, DBTables, Db, QuickRpt, ExtCtrls;

type
  TfrmRptFormaPago = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRBand2: TQRBand;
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
    Query1: TQuery;
    QRBand5: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel17: TQRLabel;
    QRSysData5: TQRSysData;
    QRLabel12: TQRLabel;
    QRSysData6: TQRSysData;
    periodo: TQRLabel;
    QRGroup1: TQRGroup;
    Lfecha: TQRLabel;
    Fecha: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRGroup2: TQRGroup;
    QRBand6: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText9: TQRDBText;
    QRExpr3: TQRExpr;
    QRBand3: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel2: TQRLabel;
    Lbl_Turno: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRptFormaPago: TfrmRptFormaPago;

implementation

{$R *.DFM}

end.
