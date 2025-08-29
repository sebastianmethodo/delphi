unit UFrmRtpFacturas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  quickrpt, Db, DBTables, ExtCtrls, Qrctrls, Grids, DBGrids, StdCtrls,
  DBCtrls;

type
  TFrmRptFactura = class(TForm)
    Query1: TQuery;
    Table1: TTable;
    DataSource1: TDataSource;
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
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRBand3: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel5: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText10: TQRDBText;
    QRBand2: TQRBand;
    QRExpr3: TQRExpr;
    QRDBText2: TQRDBText;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRDBText7: TQRDBText;
    QRGroup2: TQRGroup;
    QRBand4: TQRBand;
    QRDBText9: TQRDBText;
    QRLabel18: TQRLabel;
    QRDBText18: TQRDBText;
    QRLabel2: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr4: TQRExpr;
    QRLabel6: TQRLabel;
    QRShape1: TQRShape;
    QRLabel7: TQRLabel;
    fecha: TQRLabel;
    QRBand5: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel17: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel12: TQRLabel;
    QRSysData3: TQRSysData;
    QRShape2: TQRShape;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptFactura: TFrmRptFactura;
  total: longint;
implementation
  uses UFrmFiltroFacturas;
{$R *.DFM}











































end.
