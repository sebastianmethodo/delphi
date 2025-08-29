unit UFrmRptFacturaD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  quickrpt, Db, DBTables, ExtCtrls, Qrctrls, Grids, DBGrids, StdCtrls,
  DBCtrls, shared, Data.Win.ADODB;

type
  TFrmRptFacturaD = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRBand3: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel5: TQRLabel;
    QRGroup1: TQRGroup;
    QRDBText1: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel4: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText10: TQRDBText;
    QRBand2: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText7: TQRDBText;
    QRGroup2: TQRGroup;
    QRBand4: TQRBand;
    QRDBText9: TQRDBText;
    QRLabel18: TQRLabel;
    QRDBText18: TQRDBText;
    QRLabel2: TQRLabel;
    QRExpr2: TQRExpr;
    QRLabel6: TQRLabel;
    QRShape1: TQRShape;
    QRLabel7: TQRLabel;
    fecha: TQRLabel;
    QRBand5: TQRBand;
    QRSysData1: TQRSysData;
    QRLabel17: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel12: TQRLabel;
    QRSysData3: TQRSysData;
    QRShape2: TQRShape;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel19: TQRLabel;
    QRExpr8: TQRExpr;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRExpr12: TQRExpr;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRLabel22: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRLabel25: TQRLabel;
    QRExpr3: TQRExpr;
    QRLabel26: TQRLabel;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr11: TQRExpr;
    rptfechavenc: TQRLabel;
    QRDBText21: TQRDBText;
    Label1: TLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRDBText22: TQRDBText;
    QRLabel28: TQRLabel;
    QRExpr7: TQRExpr;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRDBText23: TQRDBText;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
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
    QRLabel33: TQRLabel;
    QRDBText24: TQRDBText;
    QRLabel27: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRtotal: TQRLabel;
    QRLabel39: TQRLabel;
    qrlabelidcd: TQRLabel;
    procedure FormCreate(Sender: TObject);
    procedure QRDBText24Print(sender: TObject; var Value: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptFacturaD: TFrmRptFacturaD;
  total: longint;

implementation

{$R *.DFM}

procedure TFrmRptFacturaD.FormCreate(Sender: TObject);
begin
  if USA_FLETE = False then
  begin
    FrmRptFacturaD.QRLabel28.Enabled := False;
    FrmRptFacturaD.QRExpr7.Enabled := False;
    FrmRptFacturaD.QRLabel31.Enabled := False;
    FrmRptFacturaD.QRLabel32.Enabled := False;
    FrmRptFacturaD.QRDBText23.Enabled := False;
    FrmRptFacturaD.QRExpr10.Enabled := False;
  end;
end;

procedure TFrmRptFacturaD.QRDBText24Print(sender: TObject; var Value: string);
begin

 if ADOQuery1.FieldByName('Fecha_Vencimiento').IsNull then
    value:='';

end;

end.
