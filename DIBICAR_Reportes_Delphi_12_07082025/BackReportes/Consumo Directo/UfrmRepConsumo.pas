unit UfrmRepConsumo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, QuickRpt, QRCtrls, Db, ExtCtrls, Data.Win.ADODB;

type
  TfrmRepConsumo = class(TForm)
    id_mov: TEdit;
    ReporteConsumo: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText7: TQRDBText;
    consumo_directo: TQRGroup;
    fin_consumodirecto: TQRBand;
    QRExpr14: TQRExpr;
    QRLabel7: TQRLabel;
    QRExpr2: TQRExpr;
    QRLabel10: TQRLabel;
    QRLabel9: TQRLabel;
    QRExpr3: TQRExpr;
    cd_titulos: TQRGroup;
    QRLabel16: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr4: TQRExpr;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    fin_titulos: TQRBand;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRDBText6: TQRDBText;
    QRDBImage1: TQRDBImage;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRBand2: TQRBand;
    QRLabel8: TQRLabel;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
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
    QRSysData4: TQRSysData;
    Pag: TQRLabel;
    QRLabel12: TQRLabel;
    QRExpr10: TQRExpr;
    QRLabel13: TQRLabel;
    QRExpr11: TQRExpr;
    FirmaConsumoDirecto: TQuickRep;
    QRBand4: TQRBand;
    QRLabel14: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel11: TQRLabel;
    QRPreviewController1: TQRPreviewController;
    ChildBand1: TQRChildBand;
    QRLabel17: TQRLabel;
    qrl_jefe: TQRLabel;
    qrl_bodeguero: TQRLabel;
    QRLabel20: TQRLabel;
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRepConsumo: TfrmRepConsumo;

implementation
uses DmBD, DecGral, Shared;
{$R *.DFM}

procedure TfrmRepConsumo.ChildBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin

     if PIE_FIRMA_CARABINEROS then begin


      qrl_bodeguero.Caption   := 'JEFE DE COMISION';

      qrl_jefe.Caption        := 'JEFE ADMINISTRATIVO';

   end;

   if PIE_FIRMA_FACH then begin

      qrl_bodeguero.Caption   := 'BODEGUERO';

      qrl_jefe.Caption        := 'SUPERVISOR DE BODEGA';

   end;
end;

end.
