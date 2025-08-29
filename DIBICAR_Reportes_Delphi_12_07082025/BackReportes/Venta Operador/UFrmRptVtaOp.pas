unit UFrmRptVtaOp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  quickrpt, Db, DBTables, ExtCtrls, Qrctrls, Grids, DBGrids, Data.Win.ADODB;

type
  TFrmRptVtaOperador = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRSubDetail1: TQRSubDetail;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRBand2: TQRBand;
    QRLabel6: TQRLabel;
    Detail: TQRBand;
    QRDBText1: TQRDBText;
    QRExpr1: TQRExpr;
    Footer: TQRBand;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRExpr5: TQRExpr;
    QRLabel9: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr6: TQRExpr;
    QRLabel10: TQRLabel;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    fecha: TQRLabel;
    QRLabel7: TQRLabel;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRLabel11: TQRLabel;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRExpr14: TQRExpr;
    QRExpr15: TQRExpr;
    QRExpr16: TQRExpr;
    Fturno: TQRBand;
    QRLabel14: TQRLabel;
    QRExpr17: TQRExpr;
    QRExpr18: TQRExpr;
    QRExpr19: TQRExpr;
    QRExpr20: TQRExpr;
    QRExpr21: TQRExpr;
    QRExpr22: TQRExpr;
    QRExpr23: TQRExpr;
    QRLabel15: TQRLabel;
    QRExpr24: TQRExpr;
    QRExpr25: TQRExpr;
    QRExpr26: TQRExpr;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRExpr27: TQRExpr;
    QRExpr28: TQRExpr;
    QRExpr29: TQRExpr;
    QRExpr30: TQRExpr;
    exp1: TQRExpr;
    QRExpr31: TQRExpr;
    QRExpr32: TQRExpr;
    QRLabel18: TQRLabel;
    QTxt_NombreCaja: TQRExpr;
    QLbl_NombreCaja: TQRLabel;
    QRBand3: TQRBand;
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
    Query2: TADOQuery;
    Query3: TADOQuery;
    QRPreviewController1: TQRPreviewController;
    ChildBand1: TQRChildBand;
    qrl_jefe: TQRLabel;
    QRLabel37: TQRLabel;
    qrl_bodeguero: TQRLabel;
    QRLabel36: TQRLabel;
    qrl_solicitante: TQRLabel;
    QRLabel38: TQRLabel;
    QRBand4: TQRBand;
    QRSysData4: TQRSysData;
    Pag: TQRLabel;
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptVtaOperador: TFrmRptVtaOperador;
  total: longint;
implementation

uses UFrmFirma, DecGral, Shared, DmBD;

{$R *.DFM}
procedure TFrmRptVtaOperador.ChildBand1BeforePrint(Sender: TQRCustomBand;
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
