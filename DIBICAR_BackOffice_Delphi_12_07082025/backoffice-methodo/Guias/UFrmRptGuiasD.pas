unit UFrmRptGuiasD;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QuickRpt, QRCtrls, Data.DB, Vcl.ExtCtrls, DmBD, Data.Win.ADODB;

type
  TFrmRptGuiasD = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRBand3: TQRBand;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel1: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText4: TQRDBText;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRDBText11: TQRDBText;
    QRLabel8: TQRLabel;
    QRDBText12: TQRDBText;
    QRLabel9: TQRLabel;
    QRDBText13: TQRDBText;
    QRExpr1: TQRExpr;
    QRBand4: TQRBand;
    QRLabel11: TQRLabel;
    QRBand5: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel17: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel12: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel2: TQRLabel;
    QRLabel10: TQRLabel;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    ChildBand1: TQRChildBand;
    QRDBImage1: TQRDBImage;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRDBText16: TQRDBText;
    QRExpr2: TQRExpr;
    QRExpr4: TQRExpr;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel19: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr5: TQRExpr;
    QRLabel18: TQRLabel;
    QRExpr6: TQRExpr;
    QRLabel20: TQRLabel;
    QRExpr7: TQRExpr;
    QRLabel21: TQRLabel;
    QRExpr8: TQRExpr;
    QRLabel22: TQRLabel;
    QRExpr9: TQRExpr;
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
    QRLabel23: TQRLabel;
    QRDBText17: TQRDBText;
    ADOQuery1id_guia: TAutoIncField;
    ADOQuery1nguia: TWideStringField;
    ADOQuery1nombre: TWideStringField;
    ADOQuery1id_proveedor: TIntegerField;
    ADOQuery1rut: TIntegerField;
    ADOQuery1dv: TWideStringField;
    ADOQuery1fecha: TDateField;
    ADOQuery1id_articulo: TIntegerField;
    ADOQuery1nombre_1: TWideStringField;
    ADOQuery1desc_monto: TBCDField;
    ADOQuery1recargo_monto: TBCDField;
    ADOQuery1cantidad2: TFloatField;
    ADOQuery1Fecha_Vencimiento: TDateField;
    ADOQuery1precio2: TFloatField;
    ADOQuery1total: TFloatField;
    ADOQuery1Ila: TFloatField;
    ADOQuery1Iva: TFloatField;
    ADOQuery1flete: TBCDField;
    ADOQuery1totalf: TBCDField;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel39: TQRLabel;
    qrlabelidcd: TQRLabel;
    procedure QRDBText17Print(sender: TObject; var Value: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptGuiasD: TFrmRptGuiasD;

implementation

{$R *.dfm}



procedure TFrmRptGuiasD.QRDBText17Print(sender: TObject; var Value: string);
begin

if ADOQuery1.FieldByName('Fecha_Vencimiento').IsNull then
   Value:='';


end;

end.
