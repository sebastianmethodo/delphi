unit ufrmRptNC;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, QuickRpt, QRCtrls, Db, StdCtrls, Data.Win.ADODB;

type
  TfrmRptNotaCredito = class(TForm)
    RPT1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    Filtro1: TQRLabel;
    Filtro2: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel2: TQRLabel;
    QRBand4: TQRBand;
    QRDBText3: TQRDBText;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText5: TQRDBText;
    SubTotal: TQRExpr;
    QRBand2: TQRBand;
    QRExpr3: TQRExpr;
    QRLabel10: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel11: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    ADOQuery1: TADOQuery;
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
    QRBand5: TQRBand;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    HojaFactura: TQuickRep;
    QRBand3: TQRBand;
    QRLabel38: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel35: TQRLabel;
    QRBand6: TQRBand;
    Pag: TQRLabel;
    QRSysData4: TQRSysData;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel13: TQRLabel;
    QRDBText6: TQRDBText;
    QRLabel15: TQRLabel;
    QRExpr2: TQRExpr;
    QRPreviewController1: TQRPreviewController;
    ChildBand1: TQRChildBand;
    qrl_bodeguero: TQRLabel;
    QRLabel17: TQRLabel;
    qrl_jefe: TQRLabel;
    QRLabel19: TQRLabel;
    qrl_solicitante: TQRLabel;
    QRLabel21: TQRLabel;
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRptNotaCredito: TfrmRptNotaCredito;

implementation
uses  DmBD, DecGral, Shared;
{$R *.DFM}

procedure TfrmRptNotaCredito.ChildBand1BeforePrint(Sender: TQRCustomBand;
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
