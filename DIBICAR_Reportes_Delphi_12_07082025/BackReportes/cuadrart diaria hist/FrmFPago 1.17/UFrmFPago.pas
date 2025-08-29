unit UFrmFPago;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Qrctrls, quickrpt, ExtCtrls;

type
  TFrmRptFPago = class(TForm)
    Query1: TQuery;
    QuickRep1: TQuickRep;
    QRBand2: TQRBand;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRGroup2: TQRGroup;
    QRDBText10: TQRDBText;
    QRBand4: TQRBand;
    QRExpr1: TQRExpr;
    QRBand6: TQRBand;
    QRLabel3: TQRLabel;
    QRDBImage2: TQRDBImage;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    Fecha: TQRLabel;
    SubtotalCI: TQRLabel;
    Table1: TTable;
    lblturno: TQRLabel;
    lblOperador: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel5: TQRLabel;
    D_Propina: TQRDBText;
    D_Cigarros: TQRDBText;
    D_Diferencia: TQRDBText;
    S1_Propina: TQRExpr;
    S1_Cigarros: TQRExpr;
    S1_Diferencia: TQRExpr;
    Query2: TQuery;
    L_Propina: TQRLabel;
    L_Cigarros: TQRLabel;
    L_Diferencia: TQRLabel;
    PageFooterBand1: TQRBand;
    QRExpr2: TQRExpr;
    QRLabel1: TQRLabel;
    S2_Propina: TQRExpr;
    S2_Cigarros: TQRExpr;
    S2_Diferencia: TQRExpr;
    Q_InformeZ: TQuery;
    QuickRep2: TQuickRep;
    QRBand1: TQRBand;
    QRLabel17: TQRLabel;
    QRGroup4: TQRGroup;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRBand3: TQRBand;
    QRExpr12: TQRExpr;
    QRExpr14: TQRExpr;
    QRExpr16: TQRExpr;
    QRExpr13: TQRExpr;
    QRLabel23: TQRLabel;
    QRLabel22: TQRLabel;
    Q_InformeZDFECHA: TDateField;
    Q_InformeZNCAJA: TIntegerField;
    Q_InformeZNMONTO: TFloatField;
    Q_InformeZNBOLEINI: TFloatField;
    Q_InformeZNBOLEFIN: TFloatField;
    Q_InformeZCLOCAL: TStringField;
    Q_InformeZid_turno: TIntegerField;
    Q_InformeZtipo_documento: TStringField;
    Q_InformeZid: TIntegerField;
    Q_InformeZID_TIPODOCTO: TIntegerField;
    Q_InformeZDOCUMENTO: TStringField;
    Q_InformeZCORRELATIVO: TStringField;
    Q_InformeZtipo: TIntegerField;
    Q_InformeZtipo_cierrefiscal: TStringField;
    Q_InformeZTMP_CORRELATIVO_FISCAL: TIntegerField;
    Q_InformeZCOM_FISCAL: TIntegerField;
    Q_InformeZFACTOR: TIntegerField;
    Q_InformeZCIERRE_TURNO: TIntegerField;
    Q_InformeZCIERRE_DIARIO: TIntegerField;
    QuickRep3: TQuickRep;
    QRBand5: TQRBand;
    QRLabel4: TQRLabel;
    Total_Caja: TQRLabel;
    QRBand7: TQRBand;
    QRLabel8: TQRLabel;
    QRShape1: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptFPago: TFrmRptFPago;

implementation

{$R *.DFM}






















end.
