unit UFrmRptVentaFamiliaAll;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, DBTables;

type
  TFrmRptVtaFamiliaAll = class(TForm)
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
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel2: TQRLabel;
    QRBand5: TQRBand;
    QRExpr7: TQRExpr;
    QRLabel4: TQRLabel;
    QRExpr6: TQRExpr;
    QRLabel8: TQRLabel;
    QRExpr1: TQRExpr;
    GProd: TQRGroup;
    QRBand4: TQRBand;
    QRBand6: TQRBand;
    QRLabel13: TQRLabel;
    QRExpr3: TQRExpr;
    QRLabel5: TQRLabel;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRBand2: TQRBand;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel21: TQRLabel;
    QRSysData4: TQRSysData;
    Detail: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText11: TQRDBText;
    QRExpr2: TQRExpr;
    QRLabel14: TQRLabel;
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
    Query1: TQuery;
    Query2: TQuery;
    QLb_Operador: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptVtaFamiliaAll: TFrmRptVtaFamiliaAll;

implementation

{$R *.dfm}

end.
