unit UFrmRptTotalTrans;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, Db, ExtCtrls, StdCtrls, QRExport, Data.Win.ADODB,
  gtClasses3, gtCstDocEng, gtCstSpdEng, gtCstXLSEng, gtExXLSEng, gtXLSEng,
  gtXportIntf, gtQRXportIntf, gtCstPlnEng, gtCstPDFEng, gtExPDFEng, gtPDFEng;

type
  TFrmRptTotalTransfer = class(TForm)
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
    QRBand4: TQRBand;
    meth: TQRGroup;
    QRBand2: TQRBand;
    Label1: TLabel;
    fecha: TQRLabel;
    QRBand5: TQRBand;
    QRSysData4: TQRSysData;
    Pag: TQRLabel;
    QRLabel4: TQRLabel;
    QRExpr2: TQRExpr;
    QRBand6: TQRBand;
    QRExpr4: TQRExpr;
    QRLabel6: TQRLabel;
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
    QRExpr6: TQRExpr;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel5: TQRLabel;
    FechaP: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRDBText10: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRGroup1: TQRGroup;
    QRShape4: TQRShape;
    QRLabel10: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel18: TQRLabel;
    QRDBText14: TQRDBText;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRBand7: TQRBand;
    QRLabel1: TQRLabel;
    QRExpr1: TQRExpr;
    QRShape3: TQRShape;
    QRDBText3: TQRDBText;
    QRDBText13: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel17: TQRLabel;
    QRDBText2: TQRDBText;
    QRShape5: TQRShape;
    QRPreviewController1: TQRPreviewController;
    ChildBand1: TQRChildBand;
    qrl_jefe: TQRLabel;
    QRLabel37: TQRLabel;
    qrl_bodeguero: TQRLabel;
    QRLabel36: TQRLabel;
    qrl_solicitante: TQRLabel;
    QRLabel38: TQRLabel;
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptTotalTransfer: TFrmRptTotalTransfer;

implementation
uses  DmBD, DecGral, Shared;
{$R *.DFM}

procedure TFrmRptTotalTransfer.ChildBand1BeforePrint(Sender: TQRCustomBand;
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
