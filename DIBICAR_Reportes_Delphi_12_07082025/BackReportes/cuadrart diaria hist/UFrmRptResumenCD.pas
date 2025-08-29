unit UFrmRptResumenCD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, quickrpt, Qrctrls, ExtCtrls;

type
  TFrmRptResumenCD = class(TForm)
    QCaja: TQuery;
    QVenta: TQuery;
    QDescto: TQuery;
    QBoletas: TQuery;
    QuickRep1: TQuickRep;
    gant: TQRGroup;
    QRLabel10: TQRLabel;
    QRBand2: TQRBand;
    QRDBText6: TQRDBText;
    QRBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    TotalCaja: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel1: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRLabel8: TQRLabel;
    QRLabel11: TQRLabel;
    QRShape3: TQRShape;
    QRArqueo: TQuickRep;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText7: TQRDBText;
    QRExpr1: TQRExpr;
    footer: TQRBand;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRBand5: TQRBand;
    QRLabel15: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel16: TQRLabel;
    QRLabel19: TQRLabel;
    QRSysData1: TQRSysData;
    QRGroup3: TQRGroup;
    QRDBText12: TQRDBText;
    QRGroup1: TQRGroup;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    footer2: TQRBand;
    QRLabel14: TQRLabel;
    summary: TQRBand;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRBoletas: TQuickRep;
    QRBand4: TQRBand;
    QRLabel17: TQRLabel;
    QRDBImage2: TQRDBImage;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRLabel18: TQRLabel;
    QRLabel20: TQRLabel;
    QRSysData2: TQRSysData;
    QArqueo: TQuery;
    QRBand6: TQRBand;
    QRExpr12: TQRExpr;
    QRExpr13: TQRExpr;
    QRExpr14: TQRExpr;
    QRBand8: TQRBand;
    QRExpr15: TQRExpr;
    QRGroup4: TQRGroup;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRExpr16: TQRExpr;
    QRLabel21: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel37: TQRLabel;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    TotalVenta: TQRLabel;
    TotalDescto: TQRLabel;
    PDescto: TQRLabel;
    IngresoVenta: TQRLabel;
    IngresoCaja: TQRLabel;
    DiferenciaCaja: TQRLabel;
    TotalInvitados: TQRLabel;
    CPromedio: TQRLabel;
    QRLabel2: TQRLabel;
    QRShape7: TQRShape;
    QRExpr5: TQRExpr;
    QRLabel26: TQRLabel;
    QRLabel28: TQRLabel;
    Exentos: TQRLabel;
    QRLabel30: TQRLabel;
    otros_ingresos: TQRLabel;
    QRLabel32: TQRLabel;
    total_ingresos: TQRLabel;
    QRShape8: TQRShape;
    QRLabel34: TQRLabel;
    VentaAfecta: TQRLabel;
    QRShape9: TQRShape;
    qdoctos_anul: TQuery;
    qrdoctos_anul: TQuickRep;
    QRBand7: TQRBand;
    QRLabel36: TQRLabel;
    QRGroup2: TQRGroup;
    QRBand9: TQRBand;
    QRLabel38: TQRLabel;
    QRExpr6: TQRExpr;
    QRLabel39: TQRLabel;
    QRExpr7: TQRExpr;
    QRLabel40: TQRLabel;
    QRExpr11: TQRExpr;
    QRLabel41: TQRLabel;
    QRExpr17: TQRExpr;
    QRLabel42: TQRLabel;
    QRExpr18: TQRExpr;
    QRBand10: TQRBand;
    qrTot_Docu: TQuickRep;
    QRBand13: TQRBand;
    QRBand14: TQRBand;
    QRLabel44: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    total_boletas: TQRLabel;
    tot_facturas: TQRLabel;
    tot_guias: TQRLabel;
    QRLabel47: TQRLabel;
    QRExpr19: TQRExpr;
    que_turno: TQRLabel;
    QRLabel48: TQRLabel;
    QRExpr20: TQRExpr;
    QRExpr21: TQRExpr;
    QRExpr22: TQRExpr;
    QRLabel49: TQRLabel;
    TotalExentos: TQRLabel;
    QR_DiegoPizza: TQuickRep;
    QRGroup5: TQRGroup;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRBand11: TQRBand;
    QRDBText17: TQRDBText;
    QRBand12: TQRBand;
    QRShape13: TQRShape;
    QRLabel59: TQRLabel;
    IngresoVentaDP: TQRLabel;
    TotalNeto: TQRLabel;
    QRShape17: TQRShape;
    QRLabel71: TQRLabel;
    QRLabel72: TQRLabel;
    TotalFinal: TQRLabel;
    QRLabel80: TQRLabel;
    TotalIVA: TQRLabel;
    QRShape14: TQRShape;
    QRLabel58: TQRLabel;
    TotalCigarros: TQRLabel;
    QRShape15: TQRShape;
    QRLabel65: TQRLabel;
    TotalFinalCigarros: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel60: TQRLabel;
    qr_HojaBlanca: TQuickRep;
    QRBand15: TQRBand;
    QRShape16: TQRShape;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptResumenCD: TFrmRptResumenCD;

implementation

{$R *.DFM}


































end.
