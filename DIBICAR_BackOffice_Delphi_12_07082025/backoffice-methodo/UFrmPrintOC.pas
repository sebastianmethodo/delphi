unit UFrmPrintOC;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, Db,  ExtCtrls, StdCtrls, shared, Data.Win.ADODB;

type
  TFrmPrintOC = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRLabel1: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel3: TQRLabel;
    QRShape1: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel15: TQRLabel;
    QRDBText6: TQRDBText;
    QRLabel16: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText12: TQRDBText;
    QRLabel20: TQRLabel;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRLabel22: TQRLabel;
    QRDBText15: TQRDBText;
    QRBand4: TQRBand;
    marca: TEdit;
    QRBand3: TQRBand;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRDBImage1: TQRDBImage;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText17: TQRDBText;
    QRLabel6: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel25: TQRLabel;
    Iv: TQRExpr;
    QRExpr3: TQRExpr;
    QRShape2: TQRShape;
    QRDBText18: TQRDBText;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    Im: TQRExpr;
    QRExpr2: TQRExpr;
    QRLabel21: TQRLabel;
    QRDBText16: TQRDBText;
    QRLabel28: TQRLabel;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    cantidad_pagina: TQRLabel;
    qSS_QueryOC: TADOQuery;
    tSSTable1: TADOTable;
    tSSTable1NOMBRE: TWideStringField;
    tSSTable1DIRECCION: TWideStringField;
    tSSTable1TELEFONO: TWideStringField;
    tSSTable1FAX: TWideStringField;
    tSSTable1LOGO: TBlobField;
    tSSTable1DIAFISCAL: TDateField;
    impues2: TADOQuery;
    qSS_QueryOCID_ORDEN: TIntegerField;
    qSS_QueryOCNORDEN: TIntegerField;
    qSS_QueryOCID_PROVEEDOR: TIntegerField;
    qSS_QueryOCFECHA_CREACION: TDateField;
    qSS_QueryOCESTADO: TWideStringField;
    qSS_QueryOCFECHA_MODIFICACION: TDateField;
    qSS_QueryOCID_OPERADOR: TIntegerField;
    qSS_QueryOCTOTAL_ORDEN: TFloatField;
    qSS_QueryOCGUIA: TWideStringField;
    qSS_QueryOCobservacion: TWideStringField;
    qSS_QueryOCEXTERNA: TIntegerField;
    qSS_QueryOCEXT_NOMBRE: TWideStringField;
    qSS_QueryOCEXT_DIRECCION: TWideStringField;
    qSS_QueryOCEXT_FONO: TWideStringField;
    qSS_QueryOCFACTURA: TWideStringField;
    qSS_QueryOCobservacion2: TWideStringField;
    qSS_QueryOCID_ORDEN_1: TIntegerField;
    qSS_QueryOCID_ARTICULO: TIntegerField;
    qSS_QueryOCCANTIDAD: TFloatField;
    qSS_QueryOCPRECIO: TFloatField;
    qSS_QueryOCESTADO_1: TIntegerField;
    qSS_QueryOCID_PROVEEDOR_1: TIntegerField;
    qSS_QueryOCNFACTURA: TWideStringField;
    qSS_QueryOCid_proveedor_2: TAutoIncField;
    qSS_QueryOCRUT: TIntegerField;
    qSS_QueryOCDV: TWideStringField;
    qSS_QueryOCNOMBRE: TWideStringField;
    qSS_QueryOCGIRO: TWideStringField;
    qSS_QueryOCDIRECCION: TWideStringField;
    qSS_QueryOCCOMUNA: TWideStringField;
    qSS_QueryOCCIUDAD: TWideStringField;
    qSS_QueryOCTELEFONO_OP1: TWideStringField;
    qSS_QueryOCTELEFONO_OP2: TWideStringField;
    qSS_QueryOCFECHA_INGRESO: TWideStringField;
    qSS_QueryOCFECHA_MOD: TDateField;
    qSS_QueryOCid_local: TIntegerField;
    qSS_QueryOCSUBIDA_CLOUD: TIntegerField;
    qSS_QueryOCID_ARTICULO_1: TAutoIncField;
    qSS_QueryOCNOMBRE_1: TWideStringField;
    qSS_QueryOCprecio_1: TBCDField;
    qSS_QueryOCSINICIAL: TFloatField;
    qSS_QueryOCSMIN: TFloatField;
    qSS_QueryOCSMAX: TFloatField;
    qSS_QueryOCID_BODEGA: TIntegerField;
    qSS_QueryOCID_GRUPO: TIntegerField;
    qSS_QueryOCDESCRIPCION: TWideStringField;
    qSS_QueryOCSFINAL: TFloatField;
    qSS_QueryOCPERIODO: TIntegerField;
    qSS_QueryOCMARCA: TIntegerField;
    qSS_QueryOCIMPUESTO1: TFloatField;
    qSS_QueryOCIMPUESTO2: TFloatField;
    qSS_QueryOCactivo: TIntegerField;
    qSS_QueryOCULTPRECIO: TFloatField;
    qSS_QueryOCID_RECETA: TIntegerField;
    qSS_QueryOCcostoini: TBCDField;
    qSS_QueryOCcostoini_anterior: TBCDField;
    qSS_QueryOCid_artpadre: TIntegerField;
    qSS_QueryOCCODIGO_BARRA_UCOMPRA: TWideStringField;
    qSS_QueryOCCODIGO_BARRA_UINVENTARIO: TWideStringField;
    qSS_QueryOCDIAS_REFRIGERADO: TIntegerField;
    qSS_QueryOCDIAS_DESCONGELACION: TIntegerField;
    qSS_QueryOCDIAS_CONGELACION: TIntegerField;
    qSS_QueryOCDIAS_SECO: TIntegerField;
    qSS_QueryOCcodigo_softland: TWideStringField;
    qSS_QueryOCflete: TBCDField;
    qSS_QueryOCTRANSFORMADO: TIntegerField;
    qSS_QueryOCreduce_imp: TIntegerField;
    qSS_QueryOCSUBIDA_CLOUD_1: TIntegerField;
    qSS_QueryOCELIMINADO: TIntegerField;
    qSS_QueryOCDIAS_VENCIMIENTO: TIntegerField;
    qSS_QueryOCID_CONVERSION: TIntegerField;
    qSS_QueryOCID_ARTICULO_2: TIntegerField;
    qSS_QueryOCID_UNID_COMPRA: TIntegerField;
    qSS_QueryOCID_UNID_INVENTARIO: TIntegerField;
    qSS_QueryOCID_UNID_RECETA: TIntegerField;
    qSS_QueryOCINVXCOMPRA: TFloatField;
    qSS_QueryOCRECETAXINV: TFloatField;
    qSS_QueryOCprecio_2: TBCDField;
    qSS_QueryOCSUBIDA_CLOUD_2: TIntegerField;
    qSS_QueryOCINVXUTILIZABLE: TFloatField;
    qSS_QueryOCID_UNIDAD: TIntegerField;
    qSS_QueryOCNOMBRE_2: TWideStringField;
    qSS_QueryOCABREV: TWideStringField;
    qSS_QueryOCSUBIDA_CLOUD_3: TIntegerField;
    qSS_QueryOCELIMINADO_1: TIntegerField;
    impues2id_orden: TIntegerField;
    impues2MontoImp2: TFloatField;
    impues2MontoImp1: TFloatField;
    QRLabel27: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel26: TQRLabel;
    qrlabelidcd: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
   
  end;

var
  FrmPrintOC: TFrmPrintOC;

implementation

uses UFormIngreso, DmBD;

{$R *.DFM}


















end.
