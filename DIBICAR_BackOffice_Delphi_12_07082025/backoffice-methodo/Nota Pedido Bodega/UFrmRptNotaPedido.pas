unit UFrmRptNotaPedido;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Db, quickrpt, ComCtrls, FileCtrl, backup,DecGral,Shared,Mask,
  QRExport, jpeg, ImgList, ComObj, OleServer,
  TabNotBk, Encryp, ScktComp, IdMessage, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdMessageClient, IdSMTP, IdEMailAddress, DateUtils,
  gtRTFEng, gtCstPlnEng, gtCstPDFEng, gtExPDFEng, gtPDFEng, gtCstDocEng, gtCstSpdEng,
  gtCstXLSEng, gtExXLSEng, gtXLSEng, gtClasses3, gtXportIntf, gtQRXportIntf, IdSSLOpenSSL,
  QRWebFilt, QRPDFFilt, IdExplicitTLSClientServerBase, IdSMTPBase, IdAttachmentFile, System.JSON,
  IdHTTP,Printers,QRCtrls, Data.Win.ADODB;

type
  TFrmRptNotaPedido = class(TForm)
    QuickRep1: TQuickRep;
    Table1: TADOTable;
    Q1: TADOQuery;
    QRBand3: TQRBand;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText14: TQRDBText;
    Q2: TADOQuery;
    ChildBand1: TQRChildBand;
    DataSource1: TDataSource;
    Table1ID_CONF: TIntegerField;
    Table1RUT: TStringField;
    Table1NOMBRE: TStringField;
    Table1DIRECCION: TStringField;
    Table1TELEFONO: TStringField;
    Table1FAX: TStringField;
    Table1email: TStringField;
    Table1LOGO: TBlobField;
    Table1RUTCONTACTO: TStringField;
    Table1CONTACTO: TStringField;
    Table1TEL_CONTACTO: TStringField;
    Table1OBSERVACION: TStringField;
    Table1DIAFISCAL: TDateField;
    Table1COMISION: TFloatField;
    Table1IVA: TFloatField;
    Table1COMUNA: TStringField;
    Table1CIUDAD: TStringField;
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
    Q1id: TAutoIncField;
    Q1nombre: TWideStringField;
    Q1cantidad: TBCDField;
    Q1unidad: TWideStringField;
    Q1costo: TBCDField;
    Q1total: TFMTBCDField;
    QRLabel28: TQRLabel;
    qrlabelidcd: TQRLabel;
    QRLabel29: TQRLabel;
    QRDBText19: TQRDBText;
    Q1cantidad_entregada: TBCDField;
    QRChildBand1: TQRChildBand;
    QRLabel21: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel26: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptNotaPedido: TFrmRptNotaPedido;

implementation

{$R *.dfm}

uses DmBD;

end.
