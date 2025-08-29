unit UFrmRptVtaHorario;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, QuickRpt, QRCtrls, ExtCtrls, TeEngine, TeeFunci, Series,
  TeeProcs, Chart, DBChart, QrTee, VclTee.TeeGDIPlus, Data.Win.ADODB;

type
  TFrmRptVtaHorario = class(TForm)
    Rep: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    LTotal: TQRLabel;
    QRLabel2: TQRLabel;
    fecha: TQRLabel;
    QRBand3: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    XX1: TQRExpr;
    LFam: TQRLabel;
    LProd: TQRLabel;
    LFecha: TQRLabel;
    LHora: TQRLabel;
    QRLabel6: TQRLabel;
    QRDBText1: TQRDBText;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRLabel7: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    ADOTable1: TADOTable;
    ADOTable1ID_CONF: TAutoIncField;
    ADOTable1RUT: TWideStringField;
    ADOTable1NOMBRE: TWideStringField;
    ADOTable1DIRECCION: TWideStringField;
    ADOTable1TELEFONO: TWideStringField;
    ADOTable1FAX: TWideStringField;
    ADOTable1email: TWideStringField;
    ADOTable1LOGO: TBlobField;
    ADOTable1RUTCONTACTO: TWideStringField;
    ADOTable1CONTACTO: TWideStringField;
    ADOTable1TEL_CONTACTO: TWideStringField;
    ADOTable1OBSERVACION: TWideStringField;
    ADOTable1DIAFISCAL: TDateField;
    ADOQuery1: TADOQuery;
    QRPreviewController1: TQRPreviewController;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptVtaHorario: TFrmRptVtaHorario;

implementation

{$R *.DFM}

end.
