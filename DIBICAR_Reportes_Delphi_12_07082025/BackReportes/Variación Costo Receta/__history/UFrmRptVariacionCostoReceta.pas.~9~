unit UFrmRptVariacionCostoReceta;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, QRCtrls, QuickRpt, ExtCtrls, Data.Win.ADODB;

type
  TFrmRptVariacionCostoReceta = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText15: TQRDBText;
    QRBand4: TQRBand;
    QRGroup1: TQRGroup;
    QRDBText10: TQRDBText;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel9: TQRLabel;
    QRBand2: TQRBand;
    QRBand5: TQRBand;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRSysData4: TQRSysData;
    Pag: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText11: TQRDBText;
    QRLabel5: TQRLabel;
    QRDBText12: TQRDBText;
    QRLabel6: TQRLabel;
    QRDBText13: TQRDBText;
    QRLabel7: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr1: TQRExpr;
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
    QRExpr2: TQRExpr;
    QRExpr4: TQRExpr;
    SummaryBand1: TQRBand;
    QRChildBand1: TQRChildBand;
    qrl_solicitante: TQRLabel;
    qrl_bodeguero: TQRLabel;
    qrl_jefe: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    procedure QRChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptVariacionCostoReceta: TFrmRptVariacionCostoReceta;

implementation

uses UFrmFirma,  DmBD, DecGral, Shared;
{$R *.dfm}

procedure TFrmRptVariacionCostoReceta.QRChildBand1BeforePrint(
  Sender: TQRCustomBand; var PrintBand: Boolean);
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
