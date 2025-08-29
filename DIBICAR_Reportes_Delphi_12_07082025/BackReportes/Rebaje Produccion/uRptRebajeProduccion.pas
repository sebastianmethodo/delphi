unit uRptRebajeProduccion;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, QuickRpt, Db, QRCtrls, Data.Win.ADODB;

type
  TfrmRebajeProduccion = class(TForm)
    Rpt: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRBand2: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRBand3: TQRBand;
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
    QRDBText11: TQRDBText;
    QRLabel13: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    desde: TQRLabel;
    hasta: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    bodega: TQRLabel;
    articulo: TQRLabel;
    QRBand4: TQRBand;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRLabel19: TQRLabel;
    Base: TQRDBText;
    QRDBImage1: TQRDBImage;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    Q1: TADOQuery;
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
    Q2: TADOQuery;
    ChildBand1: TQRChildBand;
    qrl_jefe: TQRLabel;
    QRLabel37: TQRLabel;
    qrl_bodeguero: TQRLabel;
    QRLabel36: TQRLabel;
    qrl_solicitante: TQRLabel;
    QRLabel38: TQRLabel;
    QRPreviewController1: TQRPreviewController;
    procedure Q1CalcFields(DataSet: TDataSet);
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRebajeProduccion: TfrmRebajeProduccion;

implementation

uses DmBD, DecGral, Shared;

{$R *.DFM}

//*********************************************************************//
procedure TfrmRebajeProduccion.ChildBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin

    if PIE_FIRMA_CARABINEROS then begin

      qrl_solicitante.Caption := 'ENCARGADO DE BODEGA';

      qrl_bodeguero.Caption   := 'JEFE DE COMISION';

      qrl_jefe.Caption        := 'JEFE ADMINISTRATIVO';

   end;

   if PIE_FIRMA_FACH then begin

      qrl_solicitante.Caption := 'SOLICITANTE';

      qrl_bodeguero.Caption   := 'BODEGUERO';

      qrl_jefe.Caption        := 'SUPERVISOR DE BODEGA';

   end;
end;

procedure TfrmRebajeProduccion.Q1CalcFields(DataSet: TDataSet);
var
  sql:string;
begin

  sql:='select nombre from articulo where id_articulo='+q1.fieldbyname('id_art_producido').asstring;

  Q2.SQL.clear;
  Q2.SQL.Add(sql);
  Q2.Open;
  Q1.FieldByName('art_producido').asstring := Q2.FieldByName('nombre').asstring;

  Application.ProcessMessages;

end;
//*********************************************************************//
end.
