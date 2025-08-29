unit UFrmRptVentaXReceta;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, QuickRpt, QRCtrls, ExtCtrls, qrpctrls, Data.Win.ADODB;

type
  TRptRebajeXVenta = class(TForm)
    QR: TQuickRep;
    QRBand4: TQRBand;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr21: TQRExpr;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    fecha: TQRLabel;
    QRBand3: TQRBand;
    ga: TQRGroup;
    QRExpr14: TQRExpr;
    fga: TQRBand;
    QRGroup1: TQRGroup;
    QRExpr11: TQRExpr;
    QRGroup2: TQRGroup;
    QRExpr9: TQRExpr;
    QRLabel11: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    fgma: TQRBand;
    fgm: TQRBand;
    QRExpr19: TQRExpr;
    QRExpr5: TQRExpr;
    QRLabel4: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel5: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRPBand1: TQRPBand;
    QRExpr6: TQRExpr;
    QRLabel10: TQRLabel;
    Query1: TADOQuery;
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
    QRLabel12: TQRLabel;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRBand2: TQRBand;
    QRSysData4: TQRSysData;
    Pag: TQRLabel;
    QRLabel8: TQRLabel;
    QRExpr77: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr20: TQRExpr;
    QRExpr22: TQRExpr;
    QRExpr23: TQRExpr;
    QRPreviewController1: TQRPreviewController;
    ChildBand1: TQRChildBand;
    Linea1: TQRLabel;
    qrl_solicitante: TQRLabel;
    qrl_bodeguero: TQRLabel;
    Linea3: TQRLabel;
    qrl_jefe: TQRLabel;
    Linea2: TQRLabel;
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  RptRebajeXVenta: TRptRebajeXVenta;

implementation

uses UFrmFirma,  DmBD, DecGral, Shared;

{$R *.dfm}

procedure TRptRebajeXVenta.ChildBand1BeforePrint(Sender: TQRCustomBand;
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

end.
