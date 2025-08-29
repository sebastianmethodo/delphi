unit UfrmRepConsumo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, QuickRpt, QRCtrls, Db, ExtCtrls, DmBD, Data.Win.ADODB;

type
  TfrmRepConsumo = class(TForm)
    id_mov: TEdit;
    ReporteConsumo: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRBand2: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel9: TQRLabel;
    QRDBText8: TQRDBText;
    QRBand5: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel13: TQRLabel;
    QRBand4: TQRBand;
    QRSysData2: TQRSysData;
    QRLabel20: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel21: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    NComentario: TQRLabel;
    QRDBText9: TQRDBText;
    qSS_Query1: TADOQuery;
    qSS_Query2: TADOQuery;
    qSS_Query1id_articulo: TIntegerField;
    qSS_Query1nombre: TWideStringField;
    qSS_Query1precio: TBCDField;
    qSS_Query1cant: TFloatField;
    qSS_Query1SubTotal: TFloatField;
    qSS_Query1bdestino: TWideStringField;
    qSS_Query1abrev: TWideStringField;
    qSS_Query1NOM_OPERADOR: TWideStringField;
    qSS_Query2nombre: TWideStringField;
    QRLabelFecha: TQRLabel;
    QRLabelhora: TQRLabel;
    QRDBImage1: TQRDBImage;
    Table1: TADOTable;
    Table1ID_CONF: TIntegerField;
    Table1RUT: TStringField;
    Table1NOMBRE: TStringField;
    Table1DIRECCION: TStringField;
    Table1TELEFONO: TStringField;
    Table1FAX: TStringField;
    Table1email: TStringField;
    Table1LOGO: TBlobField;
    Table1RUTCONTACTO: TStringField;
    Table1CONTACTO: TStringField;
    Table1TEL_CONTACTO: TStringField;
    Table1OBSERVACION: TStringField;
    Table1DIAFISCAL: TDateField;
    Table1COMISION: TFloatField;
    Table1IVA: TFloatField;
    Table1COMUNA: TStringField;
    Table1CIUDAD: TStringField;
    QRLabel27: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel10: TQRLabel;
    qrlabelidcd: TQRLabel;
    QRbdestino: TQRLabel;
    qSS_Query1hora: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRepConsumo: TfrmRepConsumo;

implementation

{$R *.DFM}

end.
