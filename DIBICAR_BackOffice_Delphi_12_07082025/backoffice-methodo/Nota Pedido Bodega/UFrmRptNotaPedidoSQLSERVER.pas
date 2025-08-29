unit UFrmRptNotaPedido;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Db, DBTables, quickrpt, ComCtrls, FileCtrl, backup,
  DecGral, Shared, Mask,
  QRExport, jpeg, ImgList, ComObj, OleServer,
  TabNotBk, Encryp, ScktComp, IdMessage, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdMessageClient, IdSMTP, IdEMailAddress,
  DateUtils,
  gtRTFEng, gtCstPlnEng, gtCstPDFEng, gtExPDFEng, gtPDFEng, gtCstDocEng,
  gtCstSpdEng,
  gtCstXLSEng, gtExXLSEng, gtXLSEng, gtClasses3, gtXportIntf, gtQRXportIntf,
  IdSSLOpenSSL,
  QRWebFilt, QRPDFFilt, IdExplicitTLSClientServerBase, IdSMTPBase,
  IdAttachmentFile, System.JSON,
  IdHTTP, Printers, frxClass, frxExportPDF, QRCtrls, DmBD, Data.Win.ADODB;

type
  TFrmRptNotaPedido = class(TForm)
    QuickRep1: TQuickRep;
    QRBand3: TQRBand;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText14: TQRDBText;
    ChildBand1: TQRChildBand;
    DataSource1: TDataSource;
    frxPDFExport1: TfrxPDFExport;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel20: TQRLabel;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel8: TQRLabel;
    npedido: TQRDBText;
    QRDBImage1: TQRDBImage;
    QRLabel9: TQRLabel;
    fecha: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel22: TQRLabel;
    QRDBText20: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel19: TQRLabel;
    QRDBText16: TQRDBText;
    QRLabel16: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel7: TQRLabel;
    QRDBText11: TQRDBText;
    QRLabel10: TQRLabel;
    QRDBText6: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText13: TQRDBText;
    QRLabel15: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel14: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    qSS_Q1: TADOQuery;
    qSS_Q2: TADOQuery;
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
    QRLabel21: TQRLabel;
    QRLabel23: TQRLabel;
    qSS_Q1id: TAutoIncField;
    qSS_Q1nombre: TWideStringField;
    qSS_Q1cantidad: TBCDField;
    qSS_Q1unidad: TWideStringField;
    qSS_Q1costo: TBCDField;
    qSS_Q1total: TFMTBCDField;
    procedure QRLabel12Print(sender: TObject; var Value: string);
    procedure QRLabel16Print(sender: TObject; var Value: string);
    procedure QRDBText15Print(sender: TObject; var Value: string);
    procedure QRDBText16Print(sender: TObject; var Value: string);
  private
    { Private declarations }
  public
    { Public declarations }
    Autorizada: String;
  end;

var
  FrmRptNotaPedido: TFrmRptNotaPedido;

implementation

{$R *.dfm}

procedure TFrmRptNotaPedido.QRDBText15Print(sender: TObject; var Value: string);
begin

  //BY HSB
  if Autorizada <> 'S' then begin
    QRDBText15.Visible := False ;
    Value:=' ';
  end;

end;

procedure TFrmRptNotaPedido.QRDBText16Print(sender: TObject; var Value: string);
begin
  //BY HSB
  if Autorizada <> 'S' then begin
    QRDBText16.Visible := False ;
    Value:=' ';
  end;

end;

procedure TFrmRptNotaPedido.QRLabel12Print(sender: TObject; var Value: string);
begin

  //BY HSB
  if Autorizada <> 'S' then begin
    QRLabel12.Visible := False ;
    Value:=' ';
  end
  else begin
    QRLabel12.Visible := True;
    Value:='Fecha Autorizacion';
  end;

end;

procedure TFrmRptNotaPedido.QRLabel16Print(sender: TObject; var Value: string);
begin
  //BY HSB
  if Autorizada <> 'S' then begin
    QRLabel16.Visible := False ;
    Value:=' ';
  end
  else begin
    QRLabel16.Visible := True;
    Value:='Hora Autorizacion';
  end;

end;

end.
