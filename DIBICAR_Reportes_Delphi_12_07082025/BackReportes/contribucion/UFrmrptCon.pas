unit UFrmrptCon;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, Db, quickrpt, ExtCtrls, gtXportIntf, gtQRXportIntf,
  gtCstPlnEng, gtCstPDFEng, gtExPDFEng, gtPDFEng, gtClasses3, gtCstDocEng,
  gtCstSpdEng, gtCstXLSEng, gtExXLSEng, gtXLSEng, Data.Win.ADODB;

type
  TFrmRptCon = class(TForm)
    QuickRep1: TQuickRep;
    QRGroup2: TQRGroup;
    QHeader: TQRGroup;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel19: TQRLabel;
    QRSysData1: TQRSysData;
    QRBand3: TQRBand;
    fecha: TQRLabel;
    QRGroup1: TQRGroup;
    QRGroup4: TQRGroup;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRSubDetail1: TQRSubDetail;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRBand2: TQRBand;
    TotalPorcentaje: TQRExpr;
    QRLabel6: TQRLabel;
    QRExpr2: TQRExpr;
    QRExpr7: TQRExpr;
    gtExcelEngine1: TgtExcelEngine;
    gtPDFEngine1: TgtPDFEngine;
    gtQRExportInterface1: TgtQRExportInterface;
    gtQRExportInterface2: TgtQRExportInterface;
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
    ADOQuery2: TADOQuery;
    QRBand6: TQRBand;
    QRDBText4: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText1: TQRDBText;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr1: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRPreviewController1: TQRPreviewController;
    ChildBand1: TQRChildBand;
    QRLabel17: TQRLabel;
    qrl_solicitante: TQRLabel;
    qrl_jefe: TQRLabel;
    QRLabel21: TQRLabel;
    qrl_bodeguero: TQRLabel;
    QRLabel23: TQRLabel;
    procedure ChildBand1AfterPrint(Sender: TQRCustomBand; BandPrinted: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptCon: TFrmRptCon;

implementation
uses DmBD, DecGral, Shared;

{$R *.DFM}



procedure TFrmRptCon.ChildBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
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
