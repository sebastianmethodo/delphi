unit Ufrmrptdetmovart;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Qrctrls, QuickRpt, ExtCtrls, Data.Win.ADODB, qrpctrls;
type
  TFrmRptDetMovArt = class(TForm)
    QR: TQuickRep;
    QRBand4: TQRBand;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    fecha: TQRLabel;
    QRBand2: TQRBand;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRSysData4: TQRSysData;
    Pag: TQRLabel;
    QRExpr1: TQRExpr;
    QRBand3: TQRBand;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    fga: TQRBand;
    QRExpr9: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr14: TQRExpr;
    fgma: TQRBand;
    fgm: TQRBand;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel2: TQRLabel;
    QRExpr20: TQRExpr;
    QRExpr21: TQRExpr;
    QRLabel3: TQRLabel;
    lbod: TQRLabel;
    QRExpr10: TQRExpr;
    QRExpr15: TQRExpr;
    fl: TQRLabel;
    QRLabel15: TQRLabel;
    QRExpr18: TQRExpr;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRExpr23: TQRExpr;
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
    QRLabel7: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel21: TQRLabel;
    QRExpr16: TQRExpr;
    QRExpr17: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr22: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr24: TQRExpr;
    QRPreviewController1: TQRPreviewController;
    qrc_detmovart: TQRCompositeReport;
    qrl_solicitante: TQRLabel;
    qrl_bodeguero: TQRLabel;
    qrl_jefe: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRChildband1: TQRChildBand;
    QRPBand1: TQRPBand;
    procedure qrc_detmovartAddReports(Sender: TObject);
    procedure QRChildband1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptDetMovArt: TFrmRptDetMovArt;

implementation

{$R *.DFM}

uses UFrmFirma,  DmBD, DecGral, Shared;



procedure TFrmRptDetMovArt.QRChildband1BeforePrint(Sender: TQRCustomBand;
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

procedure TFrmRptDetMovArt.qrc_detmovartAddReports(Sender: TObject);
begin

   qrc_detmovart.Reports.Add(FrmRptDetMovArt.qr);
   qrc_detmovart.Reports.Add(FrmFirma.HojaApaisada);

end;

end.
