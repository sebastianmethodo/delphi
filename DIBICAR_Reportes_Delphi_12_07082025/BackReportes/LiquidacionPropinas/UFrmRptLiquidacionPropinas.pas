unit UFrmRptLiquidacionPropinas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Bde.DBTables, QRCtrls,
  QuickRpt, Vcl.ExtCtrls;

type
  TFrmRptLiquidacionPropinas = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    fecha: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText6: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel7: TQRLabel;
    QRBand5: TQRBand;
    QRExpr7: TQRExpr;
    QRLabel4: TQRLabel;
    QRLabel8: TQRLabel;
    QRExpr10: TQRExpr;
    GProd: TQRGroup;
    QRBand4: TQRBand;
    QRBand6: TQRBand;
    QRLabel13: TQRLabel;
    QRExpr14: TQRExpr;
    QRLabel18: TQRLabel;
    QRBand2: TQRBand;
    QRSysData2: TQRSysData;
    QRLabel20: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel21: TQRLabel;
    QRSysData4: TQRSysData;
    Detail: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRExpr2: TQRExpr;
    QRLabel14: TQRLabel;
    QRDBText13: TQRDBText;
    Query1: TQuery;
    Query2: TQuery;
    Table1: TTable;
    Table1DiaFiscal: TDateField;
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
    QRLabel2: TQRLabel;
    QRDBText4: TQRDBText;
    QRExpr3: TQRExpr;
    Qrl_Turno: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptLiquidacionPropinas: TFrmRptLiquidacionPropinas;

implementation

{$R *.dfm}

end.
