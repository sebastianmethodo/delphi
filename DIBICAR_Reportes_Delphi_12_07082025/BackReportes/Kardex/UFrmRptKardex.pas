unit UFrmRptKardex;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, Db, ExtCtrls, StdCtrls, QRExport, Data.Win.ADODB,
  gtClasses3, gtCstDocEng, gtCstSpdEng, gtCstXLSEng, gtExXLSEng, gtXLSEng,
  gtXportIntf, gtQRXportIntf, gtCstPlnEng, gtCstPDFEng, gtExPDFEng, gtPDFEng;

type
  TFrmRptKardex = class(TForm)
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
    QRBand5: TQRBand;
    QRSysData4: TQRSysData;
    Pag: TQRLabel;
    QRBand6: TQRBand;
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
    QRDBText10: TQRDBText;
    gtExcelEngine1: TgtExcelEngine;
    gtQRExportInterface1: TgtQRExportInterface;
    gtPDFEngine1: TgtPDFEngine;
    gtQRExportInterface2: TgtQRExportInterface;
    QRDBText5: TQRDBText;
    QRGroup1: TQRGroup;
    QRDBText3: TQRDBText;
    QRBand2: TQRBand;
    ADOQuery2: TADOQuery;
    QRGroup2: TQRGroup;
    QRLabel4: TQRLabel;
    QRShape2: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel16: TQRLabel;
    lblnomart: TQRLabel;
    lblcodart: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel10: TQRLabel;
    QRDBText2: TQRDBText;
    QRBand7: TQRBand;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel1: TQRLabel;
    QRExpr4: TQRExpr;
    QRLabel6: TQRLabel;
    QRShape1: TQRShape;
    QRLabel13: TQRLabel;
    QryRptKardexSaldoIni: TADOQuery;
    QryExecute: TADOQuery;
    QryRptKardexSaldoIniID: TAutoIncField;
    QryRptKardexSaldoInimov: TWideStringField;
    QryRptKardexSaldoIninro_docto: TIntegerField;
    QryRptKardexSaldoInientrada: TBCDField;
    QryRptKardexSaldoInisalida: TBCDField;
    QryRptKardexSaldoInicosto: TBCDField;
    QryRptKardexSaldoInifecha: TDateTimeField;
    QryRptKardexSaldoInibodega: TWideStringField;
    QryRptKardexSaldoIniid_articulo: TIntegerField;
    QryRptKardexSaldoIniid_bodega: TIntegerField;
    QRShape3: TQRShape;
    QRLabel14: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr5: TQRExpr;
    QRLabel15: TQRLabel;
    QRExpr7: TQRExpr;
    lblbodega: TQRLabel;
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
  FrmRptKardex: TFrmRptKardex;

implementation
uses  DmBD, DecGral, Shared;
{$R *.DFM}

procedure TFrmRptKardex.ChildBand1BeforePrint(Sender: TQRCustomBand;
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
