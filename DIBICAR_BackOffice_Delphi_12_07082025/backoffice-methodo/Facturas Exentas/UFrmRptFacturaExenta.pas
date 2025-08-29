unit UFrmRptFacturaExenta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, QRCtrls,
  Vcl.StdCtrls, QuickRpt, Vcl.ExtCtrls;

type
  TFrmRptFacturaExenta = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    fecha: TQRLabel;
    QRLabel39: TQRLabel;
    qrlabelidcd: TQRLabel;
    QRBand3: TQRBand;
    QRShape1: TQRShape;
    QRExpr1: TQRExpr;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel25: TQRLabel;
    QRExpr3: TQRExpr;
    QRLabel26: TQRLabel;
    QRExpr5: TQRExpr;
    QRGroup1: TQRGroup;
    Label1: TLabel;
    QRShape2: TQRShape;
    QRDBText1: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText9: TQRDBText;
    QRLabel18: TQRLabel;
    QRDBText18: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRExpr12: TQRExpr;
    QRLabel22: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRExpr11: TQRExpr;
    rptfechavenc: TQRLabel;
    QRDBText21: TQRDBText;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel33: TQRLabel;
    QRBand2: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRExpr6: TQRExpr;
    QRDBText22: TQRDBText;
    QRExpr9: TQRExpr;
    QRDBText24: TQRDBText;
    QRGroup2: TQRGroup;
    QRBand4: TQRBand;
    QRBand5: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel17: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel12: TQRLabel;
    QRSysData3: TQRSysData;
    QRLabel27: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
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
    procedure QRDBText24Print(sender: TObject; var Value: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptFacturaExenta: TFrmRptFacturaExenta;

implementation

{$R *.dfm}

procedure TFrmRptFacturaExenta.QRDBText24Print(sender: TObject;
  var Value: string);
begin

 if ADOQuery1.FieldByName('Fecha_Vencimiento').IsNull then
    value:='';

end;

end.
