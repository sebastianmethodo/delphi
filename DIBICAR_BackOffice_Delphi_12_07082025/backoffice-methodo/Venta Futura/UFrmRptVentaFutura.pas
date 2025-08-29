unit UFrmRptVentaFutura;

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
  IdHTTP,Printers, QRCtrls, DmBD, Data.Win.ADODB;

type
  TFrmRptVentaFutura = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel8: TQRLabel;
    npedido: TQRDBText;
    QRGroup1: TQRGroup;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRBand3: TQRBand;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText14: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel13: TQRLabel;
    QRBand5: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel17: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel14: TQRLabel;
    QRSysData3: TQRSysData;
    ChildBand1: TQRChildBand;
    DataSource1: TDataSource;
    QRDBImage1: TQRDBImage;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRDBText17: TQRDBText;
    QRLabel9: TQRLabel;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel7: TQRLabel;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRLabel10: TQRLabel;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRLabel12: TQRLabel;
    QRDBText18: TQRDBText;
    QRLabel18: TQRLabel;
    QRDBText19: TQRDBText;
    qSS_Q1: TADOQuery;
    qSS_Q2: TADOQuery;
    tSSTable1: TADOTable;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptVentaFutura: TFrmRptVentaFutura;

implementation

{$R *.dfm}

end.
