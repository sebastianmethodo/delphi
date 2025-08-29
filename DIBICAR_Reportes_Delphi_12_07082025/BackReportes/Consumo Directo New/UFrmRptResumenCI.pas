unit UFrmRptResumenCI;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, Db, ExtCtrls, StdCtrls, QRExport, Data.Win.ADODB,
  gtClasses3, gtCstDocEng, gtCstSpdEng, gtCstXLSEng, gtExXLSEng, gtXLSEng,
  gtXportIntf, gtQRXportIntf, gtCstPlnEng, gtCstPDFEng, gtExPDFEng, gtPDFEng;

type
  TFrmRptResumenCI = class(TForm)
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
    QRBand2: TQRBand;
    Label1: TLabel;
    fecha: TQRLabel;
    QRBand5: TQRBand;
    QRSysData4: TQRSysData;
    Pag: TQRLabel;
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
    QRDBText10: TQRDBText;
    gtExcelEngine1: TgtExcelEngine;
    gtQRExportInterface1: TgtQRExportInterface;
    gtPDFEngine1: TgtPDFEngine;
    gtQRExportInterface2: TgtQRExportInterface;
    QRDBText5: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand7: TQRBand;
    QRLabel1: TQRLabel;
    QRExpr1: TQRExpr;
    QRShape3: TQRShape;
    QRGroup2: TQRGroup;
    QRShape2: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel16: TQRLabel;
    QRDBText12: TQRDBText;
    QRLabel17: TQRLabel;
    QRDBText2: TQRDBText;
    FirmaConsumoDirecto: TQuickRep;
    QRBand4: TQRBand;
    qrl_bodeguero: TQRLabel;
    QRLabel13: TQRLabel;
    qrl_jefe: TQRLabel;
    QRLabel10: TQRLabel;
    QRPreviewController1: TQRPreviewController;
    procedure QRBand4BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptResumenCI: TFrmRptResumenCI;

implementation
uses  DmBD, DecGral, Shared;
{$R *.DFM}

procedure TFrmRptResumenCI.QRBand4BeforePrint(Sender: TQRCustomBand;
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
