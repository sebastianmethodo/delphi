unit UFrmNFacturaSG;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, Db, DBTables, DBGrids, ComCtrls, shared, decgral,
  ufrmutilitarios,
  Buttons, Sndkey32, DBCtrls, Vcl.ExtCtrls, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdHTTP, IdIOHandler, IdIOHandlerStream,
  IdIOHandlerSocket, IdIOHandlerStack, IdSSL, IdSSLOpenSSL, System.StrUtils,
  Data.Win.ADODB;

type
  ParaInsertarDetMovArt = record
    id_mov: string;
    id_tipo: string;
    nmov: string;
    id_articulo: string;
    preciounit: string;
    cant: string;
    enstock: string;
    id_bodorigen: string;
    id_boddestino: string;
    mov: string;
    saldo: string;
    debe: string;
    haber: string;
    total: string;
    costounitant: string;
    costounit: string;
    stockant: string;
    id_bodega: string;
    id_centroingreso: string;
    borigen: string;
    bdestino: string;
  end;

  ParaUpdatearStockBodega = record
    id_articulo: string;
    id_bodega: string;
    cantidad: string;
  end;

  NuevoEstiloEliminaLinea = record
    id_articulo: integer;
    id_mov: integer;
  end;

  TFrmNFacturaSG = class(TForm)
    SgIngredientes: TStringGrid;
    Aceptar: TButton;
    Cancelar: TButton;
    GroupBox1: TGroupBox;
    label2: TLabel;
    Factura: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    Prov: TEdit;
    Orden: TEdit;
    Label6: TLabel;
    Label1: TLabel;
    CodProv: TEdit;
    Label7: TLabel;
    Fecha: TDateTimePicker;
    Label8: TLabel;
    Edit1: TEdit;
    Label9: TLabel;
    Rut: TEdit;
    Dv: TEdit;
    Button1: TButton;
    sImp1: TLabel;
    SImp2: TLabel;
    SubT: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    BElimina: TButton;
    sgc: TStringGrid;
    eId_mov: TEdit;
    Label13: TLabel;
    Imprimir: TBitBtn;
    chkActivarCodigoBarra: TCheckBox;
    grpCodigoBarra: TGroupBox;
    lblCodigo: TLabel;
    txtCodigo: TEdit;
    btnEnter: TBitBtn;
    chkIngresarCantidad: TCheckBox;
    GroupBox2: TGroupBox;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    optDescuentoTotal: TRadioButton;
    optNinguno: TRadioButton;
    txtDescuentoTotal: TEdit;
    optPesosTotal: TRadioButton;
    txtPesosTotal: TEdit;
    GroupBox3: TGroupBox;
    optPesos: TRadioButton;
    optPorcentaje: TRadioButton;
    txtRecargo: TEdit;
    optNada: TRadioButton;
    lbl_Total: TLabel;
    txtID: TEdit;
    Grilla: TStringGrid;
    Label3: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    total: TLabel;
    lblT: TLabel;
    txt_idfactura: TEdit;
    flag: TLabel;
    Label17: TLabel;
    Fecha_Vcmto: TDateTimePicker;
    DataSource1: TDataSource;
    Label21: TLabel;
    cbx_clasificacion: TDBLookupComboBox;
    LblValorAnt: TLabel;
    Flag2: TLabel;
    vengo_deOC: TLabel;
    Txt_Estado: TEdit;
    Txt_IdFacturaCentralizador: TEdit;
    Bt_Rechaza: TButton;
    Panel1: TPanel;
    Label29: TLabel;
    id_facturaImprimir: TEdit;
    TFlete: TLabel;
    Label23: TLabel;
    Label22: TLabel;
    Panel2: TPanel;
    recalculo: TStringGrid;
    Panel3: TPanel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    rec_neto: TEdit;
    rec_iva: TEdit;
    rec_ila: TEdit;
    rec_total: TEdit;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    xx_neto: TLabel;
    xx_iva: TLabel;
    xx_ila: TLabel;
    xx_total: TLabel;
    GroupBox4: TGroupBox;
    reduce_Imp: TRadioButton;
    reduce_ninguno: TRadioButton;
    Reduce_Harina: TRadioButton;
    Reduce_Carnes: TRadioButton;
    fecha_valida: TDateTimePicker;
    qSS_Qprov: TADOQuery;
    qSS_Qart: TADOQuery;
    qSS_Qartprov: TADOQuery;
    qSS_Qart2: TADOQuery;
    qSS_Qartprov1: TADOQuery;
    qSS_Qlee: TADOQuery;
    qSS_QActPrecio: TADOQuery;
    qSS_NFactura: TADOQuery;
    qSS_Qinserta: TADOQuery;
    tSSTFactura: TADOTable;
    tSSConfig: TADOTable;
    tSSArticulo: TADOTable;
    tSSOper: TADOTable;
    tSSArticuloID_ARTICULO: TAutoIncField;
    tSSArticuloNOMBRE: TWideStringField;
    tSSArticuloprecio: TBCDField;
    tSSArticuloSINICIAL: TFloatField;
    tSSArticuloSMIN: TFloatField;
    tSSArticuloSMAX: TFloatField;
    tSSArticuloID_BODEGA: TIntegerField;
    tSSArticuloID_GRUPO: TIntegerField;
    tSSArticuloDESCRIPCION: TWideStringField;
    tSSArticuloSFINAL: TFloatField;
    tSSArticuloPERIODO: TIntegerField;
    tSSArticuloMARCA: TIntegerField;
    tSSArticuloIMPUESTO1: TFloatField;
    tSSArticuloIMPUESTO2: TFloatField;
    tSSArticuloactivo: TIntegerField;
    tSSArticuloULTPRECIO: TFloatField;
    tSSArticuloID_RECETA: TIntegerField;
    tSSArticulocostoini: TBCDField;
    tSSArticulocostoini_anterior: TBCDField;
    tSSArticuloid_artpadre: TIntegerField;
    tSSArticuloCODIGO_BARRA_UCOMPRA: TWideStringField;
    tSSArticuloCODIGO_BARRA_UINVENTARIO: TWideStringField;
    tSSArticuloDIAS_REFRIGERADO: TIntegerField;
    tSSArticuloDIAS_DESCONGELACION: TIntegerField;
    tSSArticuloDIAS_CONGELACION: TIntegerField;
    tSSArticuloDIAS_SECO: TIntegerField;
    tSSArticulocodigo_softland: TWideStringField;
    tSSArticuloflete: TBCDField;
    tSSArticuloTRANSFORMADO: TIntegerField;
    tSSArticuloreduce_imp: TIntegerField;
    tSSArticuloSUBIDA_CLOUD: TIntegerField;
    tSSArticuloELIMINADO: TIntegerField;
    tSSArticuloDIAS_VENCIMIENTO: TIntegerField;
    tSSTFacturaID_FACTURA: TAutoIncField;
    tSSTFacturaNFACTURA: TWideStringField;
    tSSTFacturaID_PROVEEDOR: TIntegerField;
    tSSTFacturaFECHA: TDateField;
    tSSTFacturaTOTAL: TFloatField;
    tSSTFacturaOBSERVACION: TWideStringField;
    tSSTFacturaOBSERVACIONUSUARIO: TWideStringField;
    tSSTFacturaIMP1: TFloatField;
    tSSTFacturaIMP2: TFloatField;
    tSSTFacturaPAGADO: TIntegerField;
    tSSTFacturaCOMENTARIO: TWideStringField;
    tSSTFacturatipopago: TWideStringField;
    tSSTFacturaID_MOV: TIntegerField;
    tSSTFacturaFecha_Sistema: TDateField;
    tSSTFacturaDESC_PORCENT: TIntegerField;
    tSSTFacturadesc_monto: TBCDField;
    tSSTFacturaRECARGO_PORCENT: TIntegerField;
    tSSTFacturarecargo_monto: TBCDField;
    tSSTFacturaFECHA_VENCIMIENTO: TDateField;
    tSSTFacturaID_CLASIFICACIONCOMPRA: TIntegerField;
    tSSTFacturaID_ORDEN: TIntegerField;
    tSSTFacturaID_FACTURACENTRALIZADOR: TIntegerField;
    tSSTFacturaESTADOCENTRALIZADOR: TWideStringField;
    tSSTFacturaSUBIDA_CLOUD: TIntegerField;
    tSSTFacturabanco: TWideStringField;
    tSSTFacturanumero_cuenta: TWideStringField;
    tSSTFacturanumero_documento: TWideStringField;
    tSSTFacturafecha_pago: TDateField;
    tSSTFacturatotalflete: TBCDField;
    tSSTFacturareduce_imp: TIntegerField;
    tSSConfigID_CONF: TAutoIncField;
    tSSConfigRUT: TWideStringField;
    tSSConfigNOMBRE: TWideStringField;
    tSSConfigDIRECCION: TWideStringField;
    tSSConfigTELEFONO: TWideStringField;
    tSSConfigFAX: TWideStringField;
    tSSConfigemail: TWideStringField;
    tSSConfigLOGO: TBlobField;
    tSSConfigRUTCONTACTO: TWideStringField;
    tSSConfigCONTACTO: TWideStringField;
    tSSConfigTEL_CONTACTO: TWideStringField;
    tSSConfigOBSERVACION: TWideStringField;
    tSSConfigDIAFISCAL: TDateField;
    tSSConfigCOMISION: TFloatField;
    tSSConfigERROR: TWideStringField;
    tSSConfigIMP: TFloatField;
    tSSConfigPIE1: TWideStringField;
    tSSConfigPIE2: TWideStringField;
    tSSConfigPIE3: TWideStringField;
    tSSConfigPIE4: TWideStringField;
    tSSConfigPIE5: TWideStringField;
    tSSConfigPIE6: TWideStringField;
    tSSConfigPIE7: TWideStringField;
    tSSConfigPIE8: TWideStringField;
    tSSConfigPIE9: TWideStringField;
    tSSConfigPIE10: TWideStringField;
    tSSConfigCUENTACIERRE: TIntegerField;
    tSSConfigBD: TIntegerField;
    tSSConfigversion: TIntegerField;
    tSSConfigcodigo: TWideStringField;
    tSSConfigw: TIntegerField;
    tSSConfigcosteo: TIntegerField;
    tSSConfigIVA: TFloatField;
    tSSConfignservidor: TWideStringField;
    tSSConfigarqueo: TIntegerField;
    tSSConfigid_local: TIntegerField;
    tSSConfigglosa_convenio: TWideStringField;
    tSSConfigpie_adicional: TWideMemoField;
    tSSConfigFOLIO: TIntegerField;
    tSSConfigCIERRE_INICIADO: TIntegerField;
    tSSConfigcierre_turno: TIntegerField;
    tSSConfigcierre_diario: TIntegerField;
    tSSConfigPRECIERRE: TIntegerField;
    tSSConfigsincronizador: TIntegerField;
    tSSConfigNOMBRE_CLIENTE: TWideStringField;
    tSSConfigRUT_CLIENTE: TIntegerField;
    tSSConfigDV_CLIENTE: TWideStringField;
    tSSConfigVALOR_TIPO_CAMBIO: TFloatField;
    tSSConfigFOLIO_MONITOR: TIntegerField;
    tSSConfigCOMUNA: TWideStringField;
    tSSConfigCIUDAD: TWideStringField;
    tSSConfigACTIVIDAD_ECONOMICA: TWideStringField;
    tSSConfigID_LOCAL_SII: TIntegerField;
    tSSConfigRUT_DOCTO_ELECTRONICO: TIntegerField;
    tSSConfigDV_DOCTO_ELECTRONICO: TWideStringField;
    tSSConfigNOMBRE_DOCTO_ELECTRONICO: TWideStringField;
    tSSConfigGIRO_DOCTO_ELECTRONICO: TWideStringField;
    tSSConfigCARPETA_DOCTO_ELECTRONICO: TWideStringField;
    tSSConfigOFICINA_SII_DOCTO_ELECTRONICO: TWideStringField;
    tSSConfigRESOLUCION_SII: TWideStringField;
    tSSConfigURL_CONSULTA_BOLETA: TWideStringField;
    tSSConfigURL_SERVICIO_SCOTIAPESOS: TWideStringField;
    tSSConfigCASA_MATRIZ_DTE: TWideStringField;
    tSSConfigCALLE_CASA_MATRIZ_DTE: TWideStringField;
    tSSConfigCOMUNA_CASA_MATRIZ_DTE: TWideStringField;
    tSSConfigCIUDAD_CASA_MATRIZ_DTE: TWideStringField;
    tSSConfigURL_FACTURACION_ACEPTA: TWideStringField;
    tSSConfigURL_ECOMMERCE: TWideStringField;
    tSSConfigURL_SERVIDOR_IMPRESION: TWideStringField;
    tSSConfigPUERTO_SERVIDOR_IMPRESION: TWideStringField;
    tSSConfigURL_SERVIDOR_SUBE_CLOUD: TWideStringField;
    tSSConfigtiempo_alert_1: TIntegerField;
    tSSConfigtiempo_alert_2: TIntegerField;
    tSSConfigtiempo_alert_3: TIntegerField;
    tSSConfigSUBE_COSTOS_STOCK: TIntegerField;
    tSSConfigCOMUNA_LOCAL: TWideStringField;
    tSSConfigCIUDAD_LOCAL: TWideStringField;
    tSSConfigCODIGO_VERSION: TWideStringField;
    tSSConfigRUTA_TRANSFORMACION: TWideStringField;
    tSSConfigVERSION_MINIMA_TABLET: TWideStringField;
    tSSConfigVERSION_ACTUAL_TABLET: TWideStringField;
    tSSConfigESTADO_CLIENTE_PAGO: TIntegerField;
    tSSConfigFBH_ID: TIntegerField;
    tSSConfigid_cloud: TWideStringField;
    tSSConfigv_servicios_bajada: TWideStringField;
    tSSConfigv_servicios_subida: TWideStringField;
    tSSConfigurl_onepay: TWideStringField;
    tSSConfigURL_SERVIDOR_BAJA_CLOUD: TWideStringField;
    tSSConfigestado_sincronizacion: TIntegerField;
    tSSConfigultima_sincronizacion: TDateTimeField;
    tSSConfigCONEX_CLOUD: TIntegerField;
    tSSConfigURL_SERVIDOR_WS: TWideStringField;
    tSSConfigCIERREDIAFISCAL: TDateField;
    tSSConfigKEY_AUTORIZACION_TBK: TWideStringField;
    tSSConfigURL_POS_TBK: TWideStringField;
    tSSConfigCAMPO_DOCUMENTO_MAQUIPAN: TWideStringField;
    tSSConfigCAMPO_DOCUMENTO_TRANSBANK: TWideStringField;
    tSSConfigSUBIDA_CLOUD: TIntegerField;
    tSSConfigZONA_HORARIA: TWideStringField;
    tSSConfigURL_TIMEZONE_API: TWideStringField;
    tSSConfigDIFERENCIA_MIN_WAR: TIntegerField;
    tSSConfigDIFERENCIA_MIN_APK: TIntegerField;
    tSSConfigURL_CENTRAL: TWideStringField;
    tSSConfigURL_SERVICIO_IMPRESION: TStringField;
    tSSConfigURL_API_FUNCIONARIOS_PDV: TStringField;
    tSSConfigID_COMISION: TStringField;
    tSSConfigAPI_KEY_FUNCIONARIOS: TStringField;
    tSSOperID_TRANSACCION: TAutoIncField;
    tSSOperID_OPERADOR: TIntegerField;
    tSSOperLOGIN: TWideStringField;
    tSSOperID_TIPO_REGISTRO: TIntegerField;
    tSSOperN_REGISTRO: TIntegerField;
    tSSOperFECHA: TDateField;
    tSSOperOBSERVACION: TWideStringField;
    tSSOperHORA: TBytesField;
    tSSOperID_MESA: TIntegerField;
    tSSOperID_producto: TIntegerField;
    tSSOperTURNO: TIntegerField;
    tSSOperNUMERO_IP: TWideStringField;
    tSSOperSUBIDA_CLOUD: TIntegerField;
    tSSOperHORA_DIGITADO: TBytesField;
    tSSOperESTADO: TWideStringField;
    qSS_QleeID_CONVERSION: TIntegerField;
    qSS_QleeID_ARTICULO: TIntegerField;
    qSS_QleeID_UNID_COMPRA: TIntegerField;
    qSS_QleeID_UNID_INVENTARIO: TIntegerField;
    qSS_QleeID_UNID_RECETA: TIntegerField;
    qSS_QleeINVXCOMPRA: TFloatField;
    qSS_QleeRECETAXINV: TFloatField;
    qSS_Qleeprecio: TBCDField;
    qSS_QleeSUBIDA_CLOUD: TIntegerField;
    qSS_QleeINVXUTILIZABLE: TFloatField;
    qSS_QleeID_UNIDAD: TIntegerField;
    qSS_QleeNOMBRE: TWideStringField;
    qSS_QleeABREV: TWideStringField;
    qSS_QleeSUBIDA_CLOUD_1: TIntegerField;
    qSS_QleeELIMINADO: TIntegerField;
    qSS_NFacturaID_FACTURA: TAutoIncField;
    qSS_NFacturaNFACTURA: TWideStringField;
    qSS_NFacturaID_PROVEEDOR: TIntegerField;
    qSS_NFacturaFECHA: TDateField;
    qSS_NFacturaTOTAL: TFloatField;
    qSS_NFacturaOBSERVACION: TWideStringField;
    qSS_NFacturaOBSERVACIONUSUARIO: TWideStringField;
    qSS_NFacturaIMP1: TFloatField;
    qSS_NFacturaIMP2: TFloatField;
    qSS_NFacturaPAGADO: TIntegerField;
    qSS_NFacturaCOMENTARIO: TWideStringField;
    qSS_NFacturatipopago: TWideStringField;
    qSS_NFacturaID_MOV: TIntegerField;
    qSS_NFacturaFecha_Sistema: TDateField;
    qSS_NFacturaDESC_PORCENT: TIntegerField;
    qSS_NFacturadesc_monto: TBCDField;
    qSS_NFacturaRECARGO_PORCENT: TIntegerField;
    qSS_NFacturarecargo_monto: TBCDField;
    qSS_NFacturaFECHA_VENCIMIENTO: TDateField;
    qSS_NFacturaID_CLASIFICACIONCOMPRA: TIntegerField;
    qSS_NFacturaID_ORDEN: TIntegerField;
    qSS_NFacturaID_FACTURACENTRALIZADOR: TIntegerField;
    qSS_NFacturaESTADOCENTRALIZADOR: TWideStringField;
    qSS_NFacturaSUBIDA_CLOUD: TIntegerField;
    qSS_NFacturabanco: TWideStringField;
    qSS_NFacturanumero_cuenta: TWideStringField;
    qSS_NFacturanumero_documento: TWideStringField;
    qSS_NFacturafecha_pago: TDateField;
    qSS_NFacturatotalflete: TBCDField;
    qSS_NFacturareduce_imp: TIntegerField;
    qSS_QartID_ARTICULO: TAutoIncField;
    qSS_QartNOMBRE: TWideStringField;
    qSS_Qartprecio: TBCDField;
    qSS_QartSINICIAL: TFloatField;
    qSS_QartSMIN: TFloatField;
    qSS_QartSMAX: TFloatField;
    qSS_QartID_BODEGA: TIntegerField;
    qSS_QartID_GRUPO: TIntegerField;
    qSS_QartDESCRIPCION: TWideStringField;
    qSS_QartSFINAL: TFloatField;
    qSS_QartPERIODO: TIntegerField;
    qSS_QartMARCA: TIntegerField;
    qSS_QartIMPUESTO1: TFloatField;
    qSS_QartIMPUESTO2: TFloatField;
    qSS_Qartactivo: TIntegerField;
    qSS_QartULTPRECIO: TFloatField;
    qSS_QartID_RECETA: TIntegerField;
    qSS_Qartcostoini: TBCDField;
    qSS_Qartcostoini_anterior: TBCDField;
    qSS_Qartid_artpadre: TIntegerField;
    qSS_QartCODIGO_BARRA_UCOMPRA: TWideStringField;
    qSS_QartCODIGO_BARRA_UINVENTARIO: TWideStringField;
    qSS_QartDIAS_REFRIGERADO: TIntegerField;
    qSS_QartDIAS_DESCONGELACION: TIntegerField;
    qSS_QartDIAS_CONGELACION: TIntegerField;
    qSS_QartDIAS_SECO: TIntegerField;
    qSS_Qartcodigo_softland: TWideStringField;
    qSS_Qartflete: TBCDField;
    qSS_QartTRANSFORMADO: TIntegerField;
    qSS_Qartreduce_imp: TIntegerField;
    qSS_QartSUBIDA_CLOUD: TIntegerField;
    qSS_QartELIMINADO: TIntegerField;
    qSS_QartDIAS_VENCIMIENTO: TIntegerField;
    qSS_qClasificacion: TADOQuery;
    procedure FormActivate(Sender: TObject);
    procedure SgIngredientesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SgIngredientesSelectCell(Sender: TObject; Col, Row: integer;
      var CanSelect: Boolean);
    procedure CancelarClick(Sender: TObject);
    procedure FacturaExit(Sender: TObject);
    procedure ProvExit(Sender: TObject);
    procedure RutExit(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
    procedure DvExit(Sender: TObject);
    procedure CodProvExit(Sender: TObject);
    procedure FacturaChange(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure BEliminaClick(Sender: TObject);
    procedure ImprimirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure chkActivarCodigoBarraClick(Sender: TObject);
    procedure txtCodigoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnEnterClick(Sender: TObject);
    procedure chkIngresarCantidadClick(Sender: TObject);
    procedure optDescuentoTotalClick(Sender: TObject);
    procedure txtDescuentoTotalKeyPress(Sender: TObject; var Key: Char);
    procedure optPesosTotalClick(Sender: TObject);
    procedure txtPesosTotalKeyPress(Sender: TObject; var Key: Char);
    procedure txtRecargoKeyPress(Sender: TObject; var Key: Char);
    procedure optPesosClick(Sender: TObject);
    procedure optPorcentajeClick(Sender: TObject);
    procedure optNadaClick(Sender: TObject);
    procedure SgIngredientesKeyPress(Sender: TObject; var Key: Char);
    procedure optNingunoClick(Sender: TObject);
    procedure txtDescuentoTotalExit(Sender: TObject);
    procedure txtPesosTotalExit(Sender: TObject);
    procedure txtRecargoExit(Sender: TObject);
    procedure cbx_clasificacionExit(Sender: TObject);
    procedure SgIngredientesClick(Sender: TObject);
    procedure SgIngredientesDblClick(Sender: TObject);
    procedure Fecha_VcmtoExit(Sender: TObject);
    procedure SgIngredientesDrawCell(Sender: TObject; ACol, ARow: integer;
      Rect: TRect; State: TGridDrawState);
    Function EsNuevo(id: string): Boolean;
    Function ExisteCambio(id: string): Boolean;
    Function FnCantidadAnterior(id: integer; invxcompra: string): real;
    procedure Bt_RechazaClick(Sender: TObject);
    Procedure RevisaArregloEliminacion;
    procedure Label20Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure rec_netoExit(Sender: TObject);
    procedure rec_ivaExit(Sender: TObject);
    procedure rec_ilaExit(Sender: TObject);
    procedure rec_totalExit(Sender: TObject);
    procedure txtRecargoKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure reduce_ningunoClick(Sender: TObject);
    procedure reduce_ImpClick(Sender: TObject);
    procedure Reduce_CarnesClick(Sender: TObject);
    procedure Reduce_HarinaClick(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure SgIngredientesColumnMoved(Sender: TObject;
      FromIndex, ToIndex: integer);
    procedure SgIngredientesExit(Sender: TObject);
    procedure SgIngredientesRowMoved(Sender: TObject;
      FromIndex, ToIndex: integer);
    procedure SgIngredientesSetEditText(Sender: TObject; ACol, ARow: integer;
      const Value: string);
    procedure FacturaKeyPress(Sender: TObject; var Key: Char);
    procedure rec_netoKeyPress(Sender: TObject; var Key: Char);
    procedure rec_ivaKeyPress(Sender: TObject; var Key: Char);
    procedure rec_ilaKeyPress(Sender: TObject; var Key: Char);
    procedure rec_totalKeyPress(Sender: TObject; var Key: Char);
    procedure SgIngredientesGetEditMask(Sender: TObject; ACol, ARow: integer;
      var Value: string);
  private
    { Private declarations }
    function PPP(id_articulo: integer; enstock: real; preciounit: real;
      cant: real): real;
  public
    tipo: string;
    Sw, Sw2: Boolean;
    ValImp1, ValImp2, Imp1, Imp2, Precio, SubImp1, SubImp2: real;
    PrimeraVez: Boolean;
    DETMOVART: array [0 .. 500] of ParaInsertarDetMovArt;
    A_ELIMINAR: array [0 .. 500] of NuevoEstiloEliminaLinea;
    STOCKBODEGA: array [0 .. 500] of ParaUpdatearStockBodega;

    procedure CalcTotales;
    procedure Tabula;
    procedure TabulaOC;
    procedure InsertarNegativos;
    Procedure RecalculaArtGenerico(Const Id_Art_Hijo: string;
      Id_Art_Padre: string);
    { Public declarations }
  end;

var
  FrmNFacturaSG: TFrmNFacturaSG;
  vTotal, TotalFlete, toflete: real;
  RowAnt: integer;
  FilPinta, ColPinta: integer;
  Cpp2, CostoPP, En_stock, NuevoCPP, StockRecalculado: real;
  MANDA_A_ELIMINAR: Boolean;
  recalcula: Boolean;
  pase: Boolean;
  opcion_reduce: integer;
  Id_Temp: String;

Procedure ActTotales;
procedure SetProveedor;

// procedure calcTotales;
function CorrelativoFactura: integer;

implementation

uses UFrmMArticulos, UFrmMProv, UFrmMFactura, UFormArticulo1, UFrmIngArt, Main,
  DmBD, UFormNuevaGuia, UFrmRptFacturaD, UFrmAyuda, EasyCloud,
  UfrmSelecOCFactura, UFormFacturaOC,
  FrmAlertaInvPausado;

{$R *.DFM}

var
  ID_FacturaTxt: String;
  paso: Boolean;
  impuesto_editado: integer;

function NumOrga(NEnc: String): integer;
var
  I, Num: integer;
begin
  Num := 0;
  for I := 1 to Length(NEnc) do
    Num := Num + Ord(NEnc[I]);
  NumOrga := Num;
end;

// ************************************************************************************************//
procedure TFrmNFacturaSG.FormActivate(Sender: TObject);
var
  Sg2, sg: TStringList;
  I, id_mov: integer;
  total1, Tot, FTotal: real;
  Impu2: real;
  Valor, vSubtotal, vimp1, vimp2: real;
  Impuesto1, Impuesto2, porcent_descto: real;
  sql, ss, IdFactura: string;

begin
  opcion_reduce := 0;
  _FormArticulo1 := False;
  paso := True;
  FilPinta := -1;
  ColPinta := -1;

  Sg2 := TStringList.Create;
  with Sg2 do
  begin
    Add('Cód');
    Add('Nombre');
    Add('Cant');
    Add('Precio Nto');
    Add('Unid');
    Add('Sub Total');
    Add('% Desc.');
    Add('Desc.$');
    Add('Recargos');
    Add('I.V.A');
    Add('Imp Var.');
    Add('Total');
    Add('Vencimiento');
  end;

  recalculo.Rows[0] := Sg2;

  IF vengo_deOC.Caption = 'N' then
  begin
    PrimeraVez := True;
    flag.Caption := '-1';
    SgIngredientes.RowCount := 2;
    ValImp1 := 0;
    ValImp2 := 0;
    Imp1 := 0;
    Imp2 := 0;
    Precio := 0;
    SubImp1 := 0;
    SubImp2 := 0;
    txt_idfactura.Text := '';
    // Cargo articulos para grilla
    Sw := False;
    qSS_Qart.sql.Clear;
    qSS_Qart.sql.Add('Select * from articulo order by nombre');
    qSS_Qart.open;
    qSS_Qprov.open;
    for I := 1 to SgIngredientes.RowCount do
    begin
      SgIngredientes.Rows[I].Clear;
    end;
    Fecha.Date := Date;
    Fecha_Vcmto.Date := Date;
    sg := TStringList.Create;
    with sg do
    begin
      Add('Cód');
      Add('Nombre');
      Add('Cant');
      Add('Precio Nto');
      Add('Unid');
      Add('Sub Total');
      Add('% Desc.');
      Add('Desc.$');
      Add('Recargos');
      Add('I.V.A');
      Add('Imp Var.');
      Add('Flete');
      Add('Total Flete');
      Add('Total');
      Add('Vencimiento');
    end;

    if USA_FLETE = False then
    begin
      SgIngredientes.ColWidths[11] := -1;
      SgIngredientes.ColWidths[12] := -1;
      Label23.Visible := False;
    end;
    If USA_FECHA_VENCIMIENTO = False Then
    Begin
      SgIngredientes.ColWidths[14] := -1;
    End;

    SgIngredientes.Rows[0] := sg;
    sgc.Rows[0] := sg;
    sg.free;
    TabulaOC;
    if tipo = 'Editar' then
    begin
      qSS_Qprov.open;
      for I := 1 to SgIngredientes.RowCount do
      begin
        SgIngredientes.Rows[I].Clear;
      end;
      Fecha.Date := Date;
      sg := TStringList.Create;
      with sg do
      begin
        Add('Cód');
        Add('Nombre');
        Add('Cant');
        Add('Precio Nto');
        Add('Unid');
        Add('Sub Total');
        Add('% Desc.');
        Add('Desc.$');
        Add('Recargos');
        Add('I.V.A');
        Add('Imp Var.');
        Add('Flete');
        Add('Total Flete');
        Add('Total');
        Add('Vencimiento');
      end;
      SgIngredientes.Rows[0] := sg;
      sgc.Rows[0] := sg;
      sg.free;
      qSS_Qprov.close;
      qSS_Qprov.open;

      if USA_FLETE = False then
      begin
        SgIngredientes.ColWidths[11] := -1;
        SgIngredientes.ColWidths[12] := -1;
      end;
      If USA_FECHA_VENCIMIENTO = False Then
      Begin
        SgIngredientes.ColWidths[14] := -1;
      End;

      for I := 1 to recalculo.RowCount do
      begin
        recalculo.Rows[I].Clear;
      end;

      Edit1.Text := FrmMFactura.qSS_QOrdenobservacionUsuario.AsString;
      IdFactura := FrmMFactura.qSS_QOrdenid_factura.AsString;
      Txt_IdFacturaCentralizador.Text :=
        FrmMFactura.qSS_QOrdenid_facturacentralizador.AsString;
      if Txt_IdFacturaCentralizador.Text <> '' then
      begin
        Bt_Rechaza.Visible := True;
        Txt_Estado.Text := FrmMFactura.qSS_QOrdenEstadoCentralizador.AsString;
      end
      else
      begin
        Bt_Rechaza.Visible := False;
        Txt_Estado.Text := '';
      end;

      ModuloBD.qSS_Qlee1.sql.Clear;
      ModuloBD.qSS_Qlee1.sql.Add('Select * from proveedor p, factura f where ' +
        ' f.id_factura = ' + IdFactura // FrmMFactura.QOrdenid_factura.AsString
        + ' and f.id_proveedor = p.id_proveedor');
      ModuloBD.qSS_Qlee1.open;
      Impuesto1 := ModuloBD.qSS_Qlee1.fieldbyname('Imp1').AsFloat;
      Impuesto2 := ModuloBD.qSS_Qlee1.fieldbyname('Imp2').AsFloat;
      eId_mov.Text := ModuloBD.qSS_Qlee1.fieldbyname('id_mov').AsString;
      Fecha.Date := ModuloBD.qSS_Qlee1.fieldbyname('fecha').asdatetime;
      // FrmMFactura.qordenfecha.AsDateTime;
      qSS_Qprov.Filter := 'id_proveedor=' + ModuloBD.qSS_Qlee1.fieldbyname
        ('id_proveedor').AsString;
      qSS_Qprov.Filtered := True;
      if (qSS_Qprov.RecordCount > 0) and (qSS_Qprov.RecordCount < 2) then
      begin
        SetProveedor;
      end;

      Factura.Text := ModuloBD.qSS_Qlee1.fieldbyname('Nfactura').AsString;
      Tot := ModuloBD.qSS_Qlee1.fieldbyname('Total').AsFloat;
      CodProv.Enabled := False;
      Prov.Enabled := False;
      Factura.Enabled := False;
      Rut.Enabled := False;
      Dv.Enabled := False;

      // ** RECUPERAR DESCUENTOS, RECARGOS DE LA FACTURA, FECHA VCMTO Y CLASIFICACION DE COMPRA
      sql := 'SELECT desc_porcent, desc_monto, recargo_porcent, recargo_monto, '
        + 'fecha_vencimiento,id_clasificacioncompra,id_orden,reduce_imp ' +
        ' FROM factura WHERE id_factura = ''' + IdFactura + '''';
      PQueryADO(ModuloBD.qSS4, sql, 'o', 'Consulta descuento y recargo');

      if (ModuloBD.qSS4.fieldbyname('desc_porcent').AsString <> '') then
      begin
        optDescuentoTotal.Checked := True;
        txtDescuentoTotal.Text := ModuloBD.qSS4.fieldbyname
          ('desc_porcent').AsString;
      end;
      if (ModuloBD.qSS4.fieldbyname('desc_monto').AsString <> '') then
      begin
        optPesosTotal.Checked := True;
        txtPesosTotal.Text :=
          FloatToStr(ModuloBD.qSS4.fieldbyname('desc_monto').AsFloat);
      end;
      if (ModuloBD.qSS4.fieldbyname('recargo_porcent').AsString <> '') then
      begin
        optPorcentaje.Checked := True;
        txtRecargo.Text := ModuloBD.qSS4.fieldbyname('recargo_porcent')
          .AsString;
      end;
      if (ModuloBD.qSS4.fieldbyname('recargo_monto').AsString <> '') then
      begin
        optPesos.Checked := True;
        txtRecargo.Text :=
          FloatToStr(ModuloBD.qSS4.fieldbyname('recargo_monto').AsFloat);
      end;
      if (ModuloBD.qSS4.fieldbyname('Fecha_vencimiento').AsString <> '') then
      begin
        Fecha_Vcmto.Date :=
          StrToDate(ModuloBD.qSS4.fieldbyname('Fecha_vencimiento').AsString);
      end;
      if (ModuloBD.qSS4.fieldbyname('id_clasificacioncompra').AsString <> '')
      then
      begin
        cbx_clasificacion.KeyValue := ModuloBD.qSS4.fieldbyname
          ('id_clasificacioncompra').AsInteger;
      end;
      if (ModuloBD.qSS4.fieldbyname('id_orden').AsString <> '') and
        (ModuloBD.qSS4.fieldbyname('id_orden').AsString <> '0') then
      begin
        vengo_deOC.Caption := ModuloBD.qSS4.fieldbyname('id_orden').AsString;
      end;

      if (ModuloBD.qSS4.fieldbyname('reduce_imp').AsInteger = 3) then
      begin
        reduce_Imp.Checked := True;
        impuesto_editado := 3;
      end;

      if (ModuloBD.qSS4.fieldbyname('reduce_imp').AsInteger = 1) then
      begin
        Reduce_Carnes.Checked := True;
        impuesto_editado := 1;
      end;

      if (ModuloBD.qSS4.fieldbyname('reduce_imp').AsInteger = 2) then
      begin
        Reduce_Harina.Checked := True;
        impuesto_editado := 2;
      end;

      if (ModuloBD.qSS4.fieldbyname('reduce_imp').AsInteger = 0) then
      begin
        reduce_ninguno.Checked := True;
        impuesto_editado := 0;
      end;

      Tabula;

      // ** fin recuperar datos

      ModuloBD.qSS_Qlee1.sql.Clear;
      ModuloBD.qSS_Qlee1.sql.Add
        ('Select * from detalle_factura d, articulo a, conversion_unid c,unidad u'
        + ' where id_factura = ' + IdFactura +
        ' and d.id_articulo = a.id_articulo and a.id_articulo= c.id_articulo' +
        '  and c.id_unid_compra = u.id_unidad');
      ModuloBD.qSS_Qlee1.open;
      ModuloBD.qSS_Qlee1.First;

      // LINEA AGREGADA
      txtID.Text := ModuloBD.qSS_Qlee1.fieldbyname('id_factura').AsString;
      txt_idfactura.Text := txtID.Text;
      for I := 1 to ModuloBD.qSS_Qlee1.RecordCount do
      begin
        FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
        vimp2 := 0;
        vimp1 := 0;
        vSubtotal := ModuloBD.qSS_Qlee1.fieldbyname('precio').AsFloat *
          ModuloBD.qSS_Qlee1.fieldbyname('cantidad').AsFloat;
        vimp1 := ModuloBD.qSS_Qlee1.fieldbyname('Imp1').AsFloat;
        vimp2 := ModuloBD.qSS_Qlee1.fieldbyname('Imp2').AsFloat;
        porcent_descto := ModuloBD.qSS_Qlee1.fieldbyname('desc_porc').AsFloat;
        sg := TStringList.Create;
        with sg do
        begin
          Add(ModuloBD.qSS_Qlee1.fieldbyname('id_articulo').AsString);
          Add(ModuloBD.qSS_Qlee1.fieldbyname('nombre').AsString);
          Add(FloatToStr(StrToFloat(ModuloBD.qSS_Qlee1.fieldbyname('Cantidad')
            .AsString)));
          Add(FloatToStr(StrToFloat(ModuloBD.qSS_Qlee1.fieldbyname('Precio')
            .AsString)));
          Add(ModuloBD.qSS_Qlee1.fieldbyname('Abrev').AsString);
          Add(FloatToStr(vSubtotal));
          Add(FloatToStr(porcent_descto)); // LINEA AGREGADA
          Add(FloatToStr(ModuloBD.qSS_Qlee1.fieldbyname('desc_monto').AsFloat));
          // LINEA AGREGADA
          Add(FloatToStr(ModuloBD.qSS_Qlee1.fieldbyname('recargo_monto')
            .AsFloat)); // LINEA AGREGADA
          Add(FloatToStr(vimp1));
          Add(FloatToStr(vimp2));
          Add(IntToStr(ModuloBD.qSS_Qlee1.fieldbyname('fleteunit').AsInteger));
          Add(IntToStr(ModuloBD.qSS_Qlee1.fieldbyname('fleteunit').AsInteger *
            ModuloBD.qSS_Qlee1.fieldbyname('Cantidad').AsInteger));
          total1 := (vSubtotal + ModuloBD.qSS_Qlee1.fieldbyname('recargo_monto')
            .AsFloat + vimp1 + vimp2) - ModuloBD.qSS_Qlee1.fieldbyname
            ('desc_monto').AsFloat;
          Add(FloatToStr(total1));
          Add(ModuloBD.qSS_Qlee1.fieldbyname('Fecha_vencimiento').AsString)
        end;

        vSubtotal := round(Tot);
        vimp1 := round(Impuesto1);
        vimp2 := round(Impuesto2);
        SubImp1 := vimp1;
        SubImp2 := vimp2;

        SgIngredientes.Rows[I] := sg;

        sgc.Rows[I] := sg;
        sg.free;
        SgIngredientes.RowCount := SgIngredientes.RowCount + 1;
        sgc.RowCount := SgIngredientes.RowCount + 1;
        ModuloBD.qSS_Qlee1.Next;
      end;
      CalcTotales;
      Application.ProcessMessages;

    end // FIN EDITAR
    else
    begin
      CodProv.Enabled := True;
      Prov.Enabled := True;
      Factura.Enabled := True;
      Rut.Enabled := True;
      Dv.Enabled := True;
    end;

    // ActTotales;
    PrimeraVez := False;
    SgIngredientes.Row := SgIngredientes.RowCount - 1;
    SgIngredientes.Col := 0;

    // AGREGADO
    Grilla.RowCount := SgIngredientes.RowCount;
    For I := 0 to (SgIngredientes.RowCount - 1) do
    begin
      Grilla.Cells[0, I] := SgIngredientes.Cells[0, I];
      Grilla.Cells[1, I] := SgIngredientes.Cells[1, I];
      Grilla.Cells[2, I] := SgIngredientes.Cells[2, I];
      Grilla.Cells[3, I] := SgIngredientes.Cells[3, I];
      Grilla.Cells[4, I] := SgIngredientes.Cells[4, I];
      Grilla.Cells[5, I] := SgIngredientes.Cells[5, I];
      Grilla.Cells[6, I] := SgIngredientes.Cells[6, I];
      Grilla.Cells[7, I] := SgIngredientes.Cells[7, I];
      Grilla.Cells[8, I] := SgIngredientes.Cells[8, I];
      Grilla.Cells[9, I] := SgIngredientes.Cells[9, I];
      Grilla.Cells[10, I] := SgIngredientes.Cells[10, I];
      Grilla.Cells[11, I] := SgIngredientes.Cells[11, I];
      Grilla.Cells[12, I] := SgIngredientes.Cells[12, I];
      Grilla.Cells[13, I] := SgIngredientes.Cells[13, I];
    end;
    // SGIngredientes.RowCount:=SgIngredientes.RowCount-1;
  end
  else

    for I := 1 to SgIngredientes.RowCount do
    begin
      if SgIngredientes.Cells[0, I] <> '' then
      begin
        SgIngredientes.Row := I;
        SgIngredientes.Col := 0;
        SgIngredientes.SetFocus;
      end;
    end;

  //
  Tabula;

  // BY HSB
  if not qSS_qClasificacion.Active then
    qSS_qClasificacion.Active := True;

  CalcTotales;
end;

// *********************************************************************************************//
procedure TFrmNFacturaSG.SgIngredientesKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  code: integer;
  vTotal, aux, A, toflete: real;
  coma, s: string;
  I: real;
  Sw3: Boolean;
  Valor, FTotal, vSubtotal, vimp1, vimp2, Imp1, Imp2, Columna8: real;
  Cont, FilaActual, j: integer;
  Alineacion: TAlignment;
begin
  Alineacion := taRightJustify;

  // inicio Alejandra    guarda valor de la celda
  if (Key in [VK_TAB]) and (SgIngredientes.Col = 2) then
    LblValorAnt.Caption := SgIngredientes.Rows[SgIngredientes.Row].strings[3];
  // fin Alejandra

  Sw3 := True;
  coma := Char(39);
  if CodProv.Text <= '' then
  begin
    showmessage('Elija un proveedor');
    // sgingredientes.rows[sgingredientes.row].clear;
    SgIngredientes.Col := 1;
    CodProv.SetFocus;
    exit;
  end;

  if (Key in [VK_TAB]) and ((SgIngredientes.Col = 0)) then
  // or (Sgingredientes.col=1))) then
  begin
    val(SgIngredientes.Rows[SgIngredientes.Row].strings[0], I, code);
    if (code = 0) then // BUSCA POR CODIGO
    begin
      tSSArticulo.open;
      tSSArticulo.First;
      While (Not tSSArticulo.Eof) and Sw3 Do
      begin
        if tSSArticuloID_ARTICULO.AsString = SgIngredientes.Rows
          [SgIngredientes.Row].strings[0] then
        begin
          if Id_Temp <> SgIngredientes.Rows[SgIngredientes.Row].strings[0] then
            SgIngredientes.Rows[SgIngredientes.Row].strings[3] :=
              tSSArticuloULTPRECIO.AsString;

          SgIngredientes.Rows[SgIngredientes.Row].strings[0] :=
            tSSArticuloID_ARTICULO.AsString;
          SgIngredientes.Rows[SgIngredientes.Row].strings[1] :=
            tSSArticuloNOMBRE.AsString;

          if (SgIngredientes.Rows[SgIngredientes.Row].strings[11] = '') and
            (SgIngredientes.Rows[SgIngredientes.Row].strings[1] <> '') then
            SgIngredientes.Rows[SgIngredientes.Row].strings[11] :=
              tSSArticuloflete.AsString;

          if SgIngredientes.Rows[1].strings[2] = '0.00' then
            SgIngredientes.Rows[SgIngredientes.Row].strings[2] := '';

          if USA_FLETE = False then
          begin
            SgIngredientes.Rows[SgIngredientes.Row].strings[11] := '0.00';
            SgIngredientes.Rows[SgIngredientes.Row].strings[12] := '0.00';
          end;

          if (SgIngredientes.Cells[13, SgIngredientes.Row] = '') then
          // LINEA AGREGADA
          begin
            // If USAR_ULTPRECIO then
            if vengo_deOC.Caption = 'N' then
              SgIngredientes.Rows[SgIngredientes.Row].strings[3] :=
                tSSArticulo.fieldbyname('ultPrecio').AsString
            else
              SgIngredientes.Rows[SgIngredientes.Row].strings[3] :=
                tSSArticulo.fieldbyname('Precio').AsString;
          end;
          Imp1 := (tSSArticuloIMPUESTO1.AsFloat);
          Imp2 := (tSSArticuloIMPUESTO2.AsFloat);

          if (SgIngredientes.Cells[13, SgIngredientes.Row] = '') then
          // LINEA AGREGADA
          begin
            // If USAR_ULTPRECIO then
            if vengo_deOC.Caption = 'N' then
              Precio := tSSArticulo.fieldbyname('ultPrecio').AsFloat
            else
              Precio := tSSArticulo.fieldbyname('Precio').AsFloat;
          end;
          // fecha de vencimiento
          FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
          if (SgIngredientes.Cells[14, SgIngredientes.Row] = '') then
            // LINEA AGREGADA
            SgIngredientes.Rows[SgIngredientes.Row].strings[14] :=
              DateToStr(Date() + tSSArticuloDIAS_VENCIMIENTO.AsInteger)
          Else
            SgIngredientes.Rows[SgIngredientes.Row].strings[14] :=
              DateToStr(Date() + tSSArticuloDIAS_VENCIMIENTO.AsInteger);
          qSS_Qlee.close;
          qSS_Qlee.Parameters[0].Value := tSSArticuloID_ARTICULO.AsInteger;
          qSS_Qlee.open;
          SgIngredientes.Rows[SgIngredientes.Row].strings[4] :=
            qSS_QleeABREV.AsString;
          SgIngredientes.Col := 1;
          Sw3 := False;
          Sw := True;
        end
        else
          tSSArticulo.Next;
      end;
      tSSArticulo.close;
      if Sw3 then
        FrmMArticulos.ShowModal;
      if Sw = False then
      begin
        SgIngredientes.Col := 0;
        Imp1 := 0;
        Imp2 := 0;
        Precio := 0;
      end
      else
      begin
        Imp1 := Imp1 / 100;
        Imp2 := Imp2 / 100;
      end;
      if (Key in [VK_TAB]) then
        SgIngredientes.Col := 1
      else
        SgIngredientes.Col := 2;
    end
    else if (code <> 0) and (SgIngredientes.Rows[SgIngredientes.Row].strings[0]
      <> '') then
    begin // BUSCANDO POR NOMBRE
      showmessage('Ingrese sólo números, y mayor que Cero');
      SgIngredientes.Rows[SgIngredientes.Row].strings[0] := '';
      SgIngredientes.Col := 0;
    end;
    // Validación en FILA, en caso que ingrese un artículo ya ingresado
    // validación más fina que al hecer click en el boton "Grabar"... by Alex
    Cont := 0;
    FilaActual := SgIngredientes.Row;
    For j := 1 to SgIngredientes.RowCount - 1 do
      if Trim(SgIngredientes.Rows[FilaActual].strings[0])
        = Trim(SgIngredientes.Rows[j].strings[0]) then
        Cont := Cont + 1;

    if Cont > 1 then
    begin

      showmessage('Este Artículo ya fue ingresado en el' + chr(13) +
        'detalle de la factura. Favor corrija el problema' + chr(13) +
        'eliminando la fila resaltada');
      MANDA_A_ELIMINAR := True;
      BElimina.Click;
      exit;
    end;
    // Fin....

  end;

  // *********************************
  if (Key in [VK_TAB]) and ((SgIngredientes.Col = 1)) and (Sw = False) then
  begin
    if (SgIngredientes.Rows[SgIngredientes.Row].strings[1] <> '') then
    begin
      tSSArticulo.open;
      tSSArticulo.First;
      Sw3 := True;
      While (Not tSSArticulo.Eof) and Sw3 Do
      begin
        if UpperCase(tSSArticuloNOMBRE.AsString)
          = UpperCase(SgIngredientes.Rows[SgIngredientes.Row].strings[1]) then
        begin
          SgIngredientes.Rows[SgIngredientes.Row].strings[0] :=
            tSSArticuloID_ARTICULO.AsString;
          SgIngredientes.Rows[SgIngredientes.Row].strings[1] :=
            tSSArticuloNOMBRE.AsString;

          if (SgIngredientes.Rows[SgIngredientes.Row].strings[11] = '') and
            (SgIngredientes.Rows[SgIngredientes.Row].strings[0] <> '') then
            SgIngredientes.Rows[SgIngredientes.Row].strings[11] :=
              tSSArticuloflete.AsString;

          if USA_FLETE = False then
          begin
            SgIngredientes.Rows[SgIngredientes.Row].strings[11] := '0.00';
            SgIngredientes.Rows[SgIngredientes.Row].strings[12] := '0.00';
          end;

          if (SgIngredientes.Cells[13, SgIngredientes.Row] = '') then
          // LINEA AGREGADA
          begin
            // If (USAR_ULTPRECIO) then
            if vengo_deOC.Caption = 'N' then
              SgIngredientes.Rows[SgIngredientes.Row].strings[3] :=
                tSSArticulo.fieldbyname('ultPrecio').AsString;

          end;

          SgIngredientes.Col := 1;
          Imp1 := (tSSArticuloIMPUESTO1.AsFloat);
          Imp2 := (tSSArticuloIMPUESTO2.AsFloat);

          if (SgIngredientes.Cells[13, SgIngredientes.Row] = '') then
          // LINEA AGREGADA
          begin
            // If USAR_ULTPRECIO then
            if vengo_deOC.Caption = 'N' then
              Precio := tSSArticulo.fieldbyname('ultPrecio').AsFloat;
            // else
            // Precio:=Articulo.fieldbyname('Precio').asfloat;
          end;
          // fecha de vencimiento
          FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
          if (SgIngredientes.Cells[14, SgIngredientes.Row] = '') then
          // LINEA AGREGADA
          begin
            SgIngredientes.Rows[SgIngredientes.Row].strings[14] :=
              DateToStr(Date() + tSSArticuloDIAS_VENCIMIENTO.AsInteger);
          end;

          Sw := True;
          Sw3 := False;
        end
        else
          tSSArticulo.Next;
      end;
      tSSArticulo.close;
      if Sw3 then
      begin
        FrmMArticulos.EPatron.Text := SgIngredientes.Rows[SgIngredientes.Row]
          .strings[1];
        {
          Aqui se llama al fitro de articulo

        }
        if CREACION_ARTICULOS_DOC = False then
        begin
          FrmMArticulos.Nuevo.Enabled := False;
          FrmMArticulos.Editar.Enabled := False;
          FrmMArticulos.Borrar.Enabled := False;
          FrmMArticulos.Nuevo1.Enabled := False;
          FrmMArticulos.Editar1.Enabled := False;
          FrmMArticulos.Borrar1.Enabled := False;
        end
        else if CREACION_ARTICULOS_DOC = True then
        begin
          FrmMArticulos.Nuevo.Enabled := True;
          FrmMArticulos.Editar.Enabled := False;
          FrmMArticulos.Borrar.Enabled := False;
          FrmMArticulos.Nuevo1.Enabled := True;
          FrmMArticulos.Editar1.Enabled := False;
          FrmMArticulos.Borrar1.Enabled := False;
        end;
        FrmMArticulos.chkActivos.Visible := False;
        FrmMArticulos.ShowModal;
        FrmMArticulos.EPatron.Text := '';
      end;
      if Sw = False then
      begin
        SgIngredientes.Col := SgIngredientes.Col - 1;
        Imp1 := 0;
        Imp2 := 0;
        Precio := 0;
      end
      else
      begin
        Imp1 := Imp1 / 100;
        Imp2 := Imp2 / 100;

      end;
      // Showmessage('pase por la columna de nombre');

      // Validación en FILA, en caso que ingrese un artículo ya ingresado
      // validación más fina que al hecer click en el boton "Grabar"... by Alex
      Cont := 0;
      FilaActual := SgIngredientes.Row;
      For j := 1 to SgIngredientes.RowCount - 1 do
        if Trim(SgIngredientes.Rows[FilaActual].strings[0])
          = Trim(SgIngredientes.Rows[j].strings[0]) then
          Cont := Cont + 1;

      if Cont > 1 then
      begin
        showmessage('Este Artículo ya fue ingresado en el' + chr(13) +
          'detalle de la factura. Favor corrija el problema' + chr(13) +
          'eliminando la fila resaltada');
        BElimina.SetFocus;
        FilPinta := SgIngredientes.Row; // Fila a pinta en ROJO x Error
        ColPinta := 0;
        MANDA_A_ELIMINAR := True;
        BElimina.Click;
        exit;
      end;
      // Fin....

    end;
  end;

  if (Key in [VK_TAB]) and (SgIngredientes.Col = 2) or
    (SgIngredientes.Rows[SgIngredientes.Row].strings[2] <> '') then
  begin
    val(SgIngredientes.Rows[SgIngredientes.Row].strings[2], A, code);
    if ((code <> 0) and (SgIngredientes.Rows[SgIngredientes.Row].strings[2]
      = '')) or (A <= 0) then
    begin
    end
    else
  end;

  if (Key in [VK_TAB]) and (SgIngredientes.Col = 3) or
    (SgIngredientes.Rows[SgIngredientes.Row].strings[3] <> '') then
  begin
    val(SgIngredientes.Rows[SgIngredientes.Row].strings[3], A, code);
    if ((code <> 0) and (SgIngredientes.Rows[SgIngredientes.Row].strings[0] <>
      '') and (SgIngredientes.Rows[SgIngredientes.Row].strings[3] = '')) then
    begin
      showmessage('Debe Ingresar un Precio numérico');
      SgIngredientes.Rows[SgIngredientes.Row].strings[3] := '';
      SgIngredientes.Col := 2;
      exit;
    end
    else // inicio Alejandra
      if (SgIngredientes.Rows[SgIngredientes.Row].strings[3] = '0') or
        (Trim(SgIngredientes.Rows[SgIngredientes.Row].strings[3]) = '') and
        (Trim(SgIngredientes.Rows[SgIngredientes.Row].strings[0]) <> '') then
      begin
        showmessage('El valor debe ser mayor que cero y/o distinto de blanco');
        SgIngredientes.Rows[SgIngredientes.Row].strings[3] :=
          LblValorAnt.Caption;
        LblValorAnt.Caption := SgIngredientes.Rows[SgIngredientes.Row]
          .strings[3];
        SgIngredientes.Col := 2;
        exit;
      end
      else
        // fin Alejandra
        if (Key in [VK_TAB]) and (SgIngredientes.Col = 3) and
          (SgIngredientes.Rows[SgIngredientes.Row].strings[3] <> '')
        // and (Sw=True) //se comenta esta variable, para que pueda recalcular 02/09/2008
          and (SgIngredientes.Rows[SgIngredientes.Row].strings[2] <> '') then
        begin
          Sw := False;
          qSS_Qlee.close;
          qSS_Qlee.Parameters[0].Value :=
            strtoint(SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
          qSS_Qlee.open;
          SgIngredientes.Rows[SgIngredientes.Row].strings[4] :=
            qSS_QleeNOMBRE.AsString;
          tSSConfig.close;
        end
  end;

  if ((Key in [VK_TAB]) and (SgIngredientes.Col = 1)) and (Sw = False) then
    SgIngredientes.Col := SgIngredientes.Col - 1;
  RowAnt := SgIngredientes.Row;
  if ((Key in [VK_TAB]) and (SgIngredientes.Col = 12)) then
  begin
    CalcTotales;
  end;

  if (Key in [VK_TAB]) and ((SgIngredientes.Col = 14)) then
  Begin

    if (SgIngredientes.Rows[SgIngredientes.Row].strings[0] <> '') and
      (SgIngredientes.Rows[SgIngredientes.Row].strings[0] <> '') then
    begin
      try
        begin
          FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
          StrToDate(SgIngredientes.Rows[SgIngredientes.Row].strings[14]);
        end;
      Except
        Begin
          FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
          s := 'select DIAS_VENCIMIENTO from articulo where id_articulo=' +
            SgIngredientes.Rows[SgIngredientes.Row].strings[0];
          ModuloBD.qSS_Qlee1.close;
          ModuloBD.qSS_Qlee1.sql.Clear;
          ModuloBD.qSS_Qlee1.sql.Add(s);
          ModuloBD.qSS_Qlee1.open;
          SgIngredientes.Rows[SgIngredientes.Row].strings[14] :=
            DateToStr(Date() + ModuloBD.qSS_Qlee1.fieldbyname
            ('DIAS_VENCIMIENTO').AsInteger);
        End;
      end;
    end;

  End;

end;

// *********************************************************************************************//
procedure TFrmNFacturaSG.SgIngredientesSelectCell(Sender: TObject;
  Col, Row: integer; var CanSelect: Boolean);
var
  aux: real;
  I: integer;

  Alineacion: TAlignment;
begin
  Alineacion := taRightJustify;
  if (Row = 0) then
  begin
    SgIngredientes.Options := SgIngredientes.Options - [goediting];
    exit;
  end;

  if RowAnt = 0 then
    RowAnt := 1;

  case Col of
    0:
      SgIngredientes.Options := [goediting, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];
    1:
      SgIngredientes.Options := [goediting, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];
    2:
      SgIngredientes.Options := [goediting, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];
    3:
      if CAMBIA_PRECIO then
        SgIngredientes.Options := [goediting, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs]
      else
        SgIngredientes.Options := [goVertLine, goHorzLine, goFixedHorzLine,
          goFixedVertLine, goTabs];
    6:
      SgIngredientes.Options := [goediting, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];
    7:
      SgIngredientes.Options := [goediting, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];
    8:
      SgIngredientes.Options := [goediting, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];

    11:
      if MODIFICA_FLETE = False then
        SgIngredientes.Options := [goediting, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs]
      else
        SgIngredientes.Options := [goVertLine, goHorzLine, goFixedHorzLine,
          goFixedVertLine, goTabs];
    12:
      if MODIFICA_FLETE = False then
        SgIngredientes.Options := [goediting, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs]
      else
        SgIngredientes.Options := [goVertLine, goHorzLine, goFixedHorzLine,
          goFixedVertLine, goTabs];
    14:
      SgIngredientes.Options := [goediting, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];
  else
    SgIngredientes.Options := [goVertLine, goHorzLine, goFixedHorzLine,
      goFixedVertLine, goTabs];
  end;

  // inicio Alejandra valida que el campo valor unitario no sea 0
  if (LblValorAnt.Caption <> '') and (Col <> 3) then
  begin
    for I := 1 to SgIngredientes.RowCount - 1 do
    begin
      if (SgIngredientes.Rows[I].strings[3] = '0') then
      begin
        SgIngredientes.Rows[I].strings[3] := LblValorAnt.Caption;
        exit;
      end;
    end;
    exit;
  end;
  // fin Alejandra

  if (Col = 3) and (Trim(SgIngredientes.Cells[0, SgIngredientes.Row]) <> '') and
    (Trim(SgIngredientes.Cells[1, SgIngredientes.Row]) <> '') and
    (Trim(SgIngredientes.Cells[2, SgIngredientes.Row]) = '') then
  begin
    showmessage('Debe Ingresar una cantidad');
    SgIngredientes.SetFocus;
    Application.ProcessMessages;
    SgIngredientes.Col := 1;
    exit;
  end;

  if Trim(SgIngredientes.Rows[RowAnt].strings[11]) = '' then
    SgIngredientes.Rows[RowAnt].strings[11] := '0.0';

  if ((SgIngredientes.Rows[RowAnt].strings[2] <> '') and
    (SgIngredientes.Rows[RowAnt].strings[1] <> '')) and
    ((SgIngredientes.Rows[RowAnt].strings[3] <> '') and
    (SgIngredientes.Rows[RowAnt].strings[4] <> '')) then
  // and ((sgingredientes.col=2) or (sgingredientes.col=3) or (sgingredientes.col=8) or (sgingredientes.col=9)  or (sgingredientes.col=10)) then
  begin
    with ModuloBD.qSS_Qlee1 do
    begin
      sql.Clear;
      sql.Add('select impuesto1, impuesto2 from articulo where ' +
        'id_articulo=' + SgIngredientes.Rows[RowAnt].strings[0]);
      open;
      if not Eof then
      begin
        Imp1 := fieldbyname('impuesto1').AsFloat / 100;
        Imp2 := fieldbyname('impuesto2').AsFloat / 100;
      end;
    end;
    val(SgIngredientes.Rows[RowAnt].strings[2], aux, code);
    // ----- inicio Alejandra
    if ((code <> 0) and (SgIngredientes.Rows[RowAnt].strings[2] <> '')) or
      (aux <= 0) then
    // ----- fin Alejandra decia Aux<0 y lo corregi por Aux<=0
    begin
      showmessage('Debe Ingresar un valor Numérico, y Mayor que Cero');
      SgIngredientes.Rows[RowAnt].strings[2] := '1';
      // <---- inicio fin Alejandra
      SgIngredientes.Col := 1;
      exit;
    end;
    code := 0;
    if (SgIngredientes.Rows[RowAnt].strings[3] <> '-') then
    begin
      val(FloatToStr(StrToFloat(SgIngredientes.Rows[RowAnt].strings[3])),
        vTotal, code);
      if ((code <> 0) and (SgIngredientes.Rows[RowAnt].strings[3] <> '') and
        (SgIngredientes.Rows[SgIngredientes.Row].strings[0] <> '')) then
      begin
        showmessage('Debe Ingresar un Precio numérico');
        SgIngredientes.Rows[RowAnt].strings[3] := '';
        SgIngredientes.Col := 2;
        exit;
      end;

      aux := StrToFloat(SgIngredientes.Rows[RowAnt].strings[2]);
      vTotal := StrToFloat(SgIngredientes.Rows[RowAnt].strings[3]);
      SgIngredientes.Rows[RowAnt].strings[5] :=
        Format('%12.2f', [vTotal * aux]);

      if SgIngredientes.Cells[7, SgIngredientes.Row] = '' then
        SgIngredientes.Cells[7, SgIngredientes.Row] := '0.00';
      if SgIngredientes.Cells[8, SgIngredientes.Row] = '' then
        SgIngredientes.Cells[8, SgIngredientes.Row] := '0.00';

    end;
  end;

end;

procedure TFrmNFacturaSG.SgIngredientesSetEditText(Sender: TObject;
  ACol, ARow: integer; const Value: string);
var
  Impuesto, Impuesto2, SubTotal, recargo, Desc, ila, Iva, cantidad, Precio,
    suma, FleteU, recargo_total, total_neto, total_iva, total_ila, Ttotal,
    TotalFlete: real;
  I, j: integer;
  s, reduce_imp2: String;
begin
  total_neto := 0.00;
  total_iva := 0.00;
  total_ila := 0.00;
  Ttotal := 0.00;

  if (SgIngredientes.Col = 2) and (SgIngredientes.Cells[2, SgIngredientes.Row]
    <> '') and (SgIngredientes.Cells[0, SgIngredientes.Row] <> '') or
    (SgIngredientes.Col = 3) and (SgIngredientes.Cells[2, SgIngredientes.Row] <>
    '') and (SgIngredientes.Cells[0, SgIngredientes.Row] <> '') or
    (SgIngredientes.Col = 6) and (SgIngredientes.Cells[2, SgIngredientes.Row] <>
    '') and (SgIngredientes.Cells[0, SgIngredientes.Row] <> '') or
    (SgIngredientes.Col = 8) and (SgIngredientes.Cells[2, SgIngredientes.Row] <>
    '') and (SgIngredientes.Cells[0, SgIngredientes.Row] <> '') or
    (SgIngredientes.Col = 11) and (SgIngredientes.Cells[2, SgIngredientes.Row]
    <> '') and (SgIngredientes.Cells[0, SgIngredientes.Row] <> '') then
  begin
    s := 'Select impuesto1,impuesto2,flete,reduce_imp from articulo where id_articulo='
      + SgIngredientes.Cells[0, SgIngredientes.Row];
    ModuloBD.qSS_Q1.close;
    ModuloBD.qSS_Q1.sql.Clear;
    ModuloBD.qSS_Q1.sql.Add(s);
    ModuloBD.qSS_Q1.open;

    Impuesto := ModuloBD.qSS_Q1.fieldbyname('impuesto1').AsFloat / 100;
    Impuesto2 := ModuloBD.qSS_Q1.fieldbyname('impuesto2').AsFloat / 100;
    reduce_imp2 := ModuloBD.qSS_Q1.fieldbyname('reduce_imp').AsString;

    if Trim(SgIngredientes.Cells[12, SgIngredientes.Row]) = '' then
      SgIngredientes.Cells[12, SgIngredientes.Row] := '0.0';

    if (SgIngredientes.Col = 2) and (SgIngredientes.Cells[2, SgIngredientes.Row]
      <> '') and (SgIngredientes.Cells[11, SgIngredientes.Row] = '') and
      (SgIngredientes.Cells[0, SgIngredientes.Row] <> '') then
    begin
      SgIngredientes.Cells[11, SgIngredientes.Row] :=
        IntToStr(ModuloBD.qSS_Q1.fieldbyname('flete').AsInteger);
    end;
    if (Trim(SgIngredientes.Cells[11, SgIngredientes.Row]) <> '') and
      (Trim(SgIngredientes.Cells[12, SgIngredientes.Row]) <> '') then
      SgIngredientes.Cells[12, SgIngredientes.Row] :=
        Format('%12.2f',
        [(StrToFloat(SgIngredientes.Cells[11, SgIngredientes.Row]) *
        StrToFloat(SgIngredientes.Cells[2, SgIngredientes.Row]))]);

    suma := 0.00;
    if (Trim(txtRecargo.Text) <> '') and (optPesos.Checked) then
    begin
      for I := 1 to SgIngredientes.RowCount - 1 do
      begin
        if (SgIngredientes.Cells[2, I] <> '') and
          (SgIngredientes.Cells[0, I] <> '') then
        begin
          cantidad := StrToFloat(SgIngredientes.Cells[2, I]);

          if Trim(SgIngredientes.Cells[3, I]) = '' then
            Precio := 0.00
          Else
            Precio := StrToFloat(SgIngredientes.Cells[3, I]);

          suma := suma + (cantidad * Precio);
        end;
      end;
      recargo_total := StrToFloat(txtRecargo.Text) / suma;
      for I := 1 to SgIngredientes.RowCount - 1 do
        if (SgIngredientes.Cells[2, I] <> '') and
          (SgIngredientes.Cells[3, I] <> '') then
          SgIngredientes.Cells[8, I] :=
            Format('%12.2f',
            [(StrToFloat(SgIngredientes.Cells[2, I]) *
            StrToFloat(SgIngredientes.Cells[3, I])) * (recargo_total)]);
    end;

    if (Trim(txtRecargo.Text) <> '') and (optPorcentaje.Checked) then
    begin
      recargo_total := StrToFloat(txtRecargo.Text) / 100;
      for I := 1 to SgIngredientes.RowCount - 1 do
        if (SgIngredientes.Cells[2, I] <> '') and
          (SgIngredientes.Cells[3, I] <> '') then
          SgIngredientes.Cells[8, I] :=
            Format('%12.2f',
            [(StrToFloat(SgIngredientes.Cells[2, I]) *
            StrToFloat(SgIngredientes.Cells[3, I])) * (recargo_total)]);
    end;

    /// /// SUB TOTAL CANTIDAD * PRECIO
    IF SgIngredientes.Cells[3, SgIngredientes.Row] = '' THEN
      SgIngredientes.Cells[5, SgIngredientes.Row] := '0.0'
    ELSE
      SgIngredientes.Cells[5, SgIngredientes.Row] :=
        Format('%12.2f', [StrToFloat(SgIngredientes.Cells[2, SgIngredientes.Row]
        ) * StrToFloat(SgIngredientes.Cells[3, SgIngredientes.Row])]);
    /// /// CALCULO EL DESCUENTO
    if SgIngredientes.Cells[6, SgIngredientes.Row] <> '' then
    BEGIN
      SgIngredientes.Cells[7, SgIngredientes.Row] :=
        Format('%12.2f', [StrToFloat(SgIngredientes.Cells[5, SgIngredientes.Row]
        ) * (StrToFloat(SgIngredientes.Cells[6, SgIngredientes.Row]) / 100)]);
      Desc := StrToFloat(SgIngredientes.Cells[7, SgIngredientes.Row]);
    END
    ELSE
    BEGIN
      SgIngredientes.Cells[7, SgIngredientes.Row] := '0.00';
      Desc := 0.00;
    END;

    SubTotal := StrToFloat(SgIngredientes.Cells[5, SgIngredientes.Row]) +
      StrToFloat(SgIngredientes.Cells[12, SgIngredientes.Row]) -
      StrToFloat(SgIngredientes.Cells[7, SgIngredientes.Row]);

    if SgIngredientes.Cells[8, SgIngredientes.Row] <> '' then
      recargo := StrToFloat(SgIngredientes.Cells[8, SgIngredientes.Row])
    Else
      recargo := 0.00;

    Iva := (SubTotal + recargo) * Impuesto;
    SgIngredientes.Cells[9, SgIngredientes.Row] := Format('%12.2f', [Iva]);

    ila := 0.0;
    if (opcion_reduce = strtoint(reduce_imp2)) and (strtoint(reduce_imp2) > 0)
      or (opcion_reduce = 3) and (reduce_imp2 <> '0') then
      ila := 0.0
    Else
      ila := (SubTotal) * Impuesto2;

    SgIngredientes.Cells[10, SgIngredientes.Row] := Format('%12.2f', [ila]);
    SgIngredientes.Cells[13, SgIngredientes.Row] :=
      Format('%12.2f', [(SubTotal + Iva + ila + recargo)]);

    Iva := 0.0;
    ila := 0.0;
    j := 0;

    for j := 1 to SgIngredientes.RowCount - 1 do
    begin
      if SgIngredientes.Cells[0, j] <> '' then
      begin
        // if Trim(sgingredientes.Cells[11,SgIngredientes.Row])='' then
        // sgingredientes.Cells[11,SgIngredientes.Row]:='0.00';

        s := 'Select impuesto1,impuesto2,flete,reduce_imp from articulo where id_articulo='
          + SgIngredientes.Cells[0, j];
        ModuloBD.qSS_Q1.close;
        ModuloBD.qSS_Q1.sql.Clear;
        ModuloBD.qSS_Q1.sql.Add(s);
        ModuloBD.qSS_Q1.open;

        if SgIngredientes.Cells[7, j] = '' then
          Desc := 0.00
        Else
          Desc := StrToFloat(SgIngredientes.Cells[7, j]);

        if SgIngredientes.Cells[8, j] <> '' then
          recargo := StrToFloat(SgIngredientes.Cells[8, j])
        Else
          recargo := 0.00;

        Impuesto := ModuloBD.qSS_Q1.fieldbyname('impuesto1').AsFloat / 100;
        Impuesto2 := ModuloBD.qSS_Q1.fieldbyname('impuesto2').AsFloat / 100;
        reduce_imp2 := ModuloBD.qSS_Q1.fieldbyname('reduce_imp').AsString;

        SubTotal := StrToFloat(SgIngredientes.Cells[12, j]) +
          StrToFloat(SgIngredientes.Cells[5, j]) -
          StrToFloat(SgIngredientes.Cells[7, j]);

        Iva := (SubTotal + recargo) * Impuesto;
        if (opcion_reduce = strtoint(reduce_imp2)) and
          (strtoint(reduce_imp2) > 0) or (opcion_reduce = 3) and
          (reduce_imp2 <> '0') then
          ila := 0.0
        Else
          ila := (SubTotal) * Impuesto2;

        SgIngredientes.Cells[9, j] := Format('%12.2f', [Iva]);
        SgIngredientes.Cells[10, j] := Format('%12.2f', [ila]);;
        SgIngredientes.Cells[13, j] :=
          Format('%12.2f',
          [(SubTotal + ila + Iva + StrToFloat(SgIngredientes.Cells[12, j]))]);

        total_neto := (total_neto + StrToFloat(SgIngredientes.Cells[5, j]) +
          recargo) - Desc;
        total_iva := total_iva + StrToFloat(SgIngredientes.Cells[9, j]);
        total_ila := total_ila + StrToFloat(SgIngredientes.Cells[10, j]);
        TotalFlete := TotalFlete + StrToFloat(SgIngredientes.Cells[12, j]);
        Ttotal := total_neto + total_iva + total_ila + TotalFlete;

      end;
    end;
    TFlete.Caption := Format('%12.2m', [TotalFlete]);

    // BY HSB SubTotal Correcto
    SubT.Caption := Format('%12.2m', [total_neto]);
    sImp1.Caption := Format('%12.2m', [total_iva]);
    SImp2.Caption := Format('%12.2m', [total_ila]);
    total.Caption := Format('%12.2m',
      [total_neto + TotalFlete + total_iva + total_ila]);
  end;
end;

// ***********************************************************************************************************//
procedure TFrmNFacturaSG.CancelarClick(Sender: TObject);
var
  coma, s: string;
  I: integer;
begin
  pase := False;
  if vengo_deOC.Caption <> 'N' then
  begin
    // Actualizamos la grilla de detalle_orden
    For I := 1 to (SgIngredientes.RowCount - 1) do
      If Trim(SgIngredientes.Cells[0, I]) <> '' then
      begin
        s := 'update detalle_orden set cantidad = ' + SgIngredientes.Cells[2, I]
          + ' where id_orden = ' + vengo_deOC.Caption + ' and id_articulo = ' +
          SgIngredientes.Cells[0, I];
        ModuloBD.qSS_Q1.close;
        ModuloBD.qSS_Q1.sql.Clear;
        ModuloBD.qSS_Q1.sql.Add(s);
        ModuloBD.qSS_Q1.ExecSQL;
      end;
  end;
  coma := Char(39);
  modalresult := 1;
  Orden.Clear;
  Prov.Clear;
  Dv.Clear;
  Factura.Clear;
  CodProv.Clear;
  total.Caption := '0';
  Rut.Clear;
  for I := 1 to SgIngredientes.RowCount - 2 do
  begin
    SgIngredientes.Rows[I].Clear;
  end;
  SgIngredientes.RowCount := 2;

  tipo := '';
  qSS_Qprov.close;
  qSS_Qinserta.close;
  qSS_Qartprov.close;
  ModuloBD.qSS_Qlee.close;
  qSS_Qart.close;
  ModuloBD.qSS_Qlee1.close;
  ModuloBD.qSS_Qguarda.close;
  qSS_NFactura.close;
  qSS_Qinserta.close;
  qSS_Qartprov1.close;
  ModuloBD.qSS_Qguarda1.close;
end;

procedure TFrmNFacturaSG.FacturaExit(Sender: TObject);
var
  I, code: integer;
begin
  val(Factura.Text, I, code);
  if (code <> 0) and (Factura.Text > '') then
  begin
    showmessage('N° factura no válido');
    Factura.SetFocus;
  end
  else
  begin
    // total.SetFocus;
  end;

end;

procedure TFrmNFacturaSG.FacturaKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8)]) then
    Key := chr(0);
end;

procedure TFrmNFacturaSG.ProvExit(Sender: TObject);
begin
  qSS_Qprov.Filter := 'Nombre like ' + #39 + Prov.Text + '*' + #39;
  // SI NOMBRE DE PROVEEDOR EXISTE Y ES UNICO
  if (qSS_Qprov.RecordCount = 1) then
  begin
    SetProveedor;
    Factura.SetFocus;
  end
  else
  begin
    // APLICO FILTRO AL ADM DE PROVEEDORES
    Application.CreateForm(TFormMProv, FormMProv);
    FormMProv.qSS_Qprov.open;
    FormMProv.qSS_Qprov.Filter := 'Nombre=' + #39 + Prov.Text + '*' + #39;
    if FormMProv.qSS_Qprov.RecordCount <= 0 then
      FormMProv.qSS_Qprov.Filter := '';
    FormMProv.ShowModal;
    SetProveedor;
    FormMProv.qSS_Qprov.close;
    if (Prov.Text <> '') and (Rut.Text <> '') then
      Factura.SetFocus;
    FormMProv.Destroy;
    // Application.CreateForm(TFormMProv, FormMProv);
  end;

end;

procedure TFrmNFacturaSG.RutExit(Sender: TObject);
var
  I, code: integer;
begin
  if Rut.Text = '' then
    exit;
  qSS_Qprov.Filter := 'Rut=' + Rut.Text;
  // SI RUT DE PROVEEDOR EXISTE Y ES UNICO
  if (qSS_Qprov.RecordCount = 1) then
  begin
    SetProveedor;
    Factura.SetFocus;
  end
  else
  begin
    // APLICO FILTRO AL ADM DE PROVEEDORES
    // FormMProv.Qprov.Filter:='Rut='+Rut.text;
    // if FormMProv.Qprov.RecordCount > 0 then
    if qSS_Qprov.RecordCount > 0 then
    begin
      FormMProv.ShowModal;
      SetProveedor;
    end
    else
    begin
      // FormMProv.Qprov.Filter:='';
      FormMProv.ShowModal;
      SetProveedor;
    end;
    if (Prov.Text <> '') and (Rut.Text <> '') then
      Factura.SetFocus
  end;
  val(Rut.Text, I, code);
  if (code <> 0) and (Rut.Text > '') then
  begin
    showmessage('Ingrese rut proveedor');
    Rut.SetFocus;
  end
  else
    Dv.SetFocus;
end;

// ***************************************************************************************************//
function TFrmNFacturaSG.PPP(id_articulo: integer; enstock: real;
  preciounit: real; cant: real): real;
var
  Q1, Q2, P1, P2, PT: real;
  sql: string;
begin
  // *****************************************************************//
  // FUNCION QUE CALCULA EL PRECIO PROMEDIO PONDERADO DE UN ARTICULO  //
  // *****************************************************************//
  // PT  = (Q1 * P1) + (Q2 * P2)                    //
  // PPP = PT / (Q1+Q2)                             //
  // ** Q1 = DETMOVART --> campo enStock    --> buscar el penúltimo  //
  // ** P1 = DETMOVART --> campo precioUnit --> buscar el penúltimo  //
  // ** Q2 = DETMOVART --> campo cantidad   --> buscar el último     //
  // ** P2 = DETMOVART --> campo precioUnit --> buscar el último     //
  // *****************************************************************9//

  // ****************** Q1,P1,Q2,P2
  sql := 'SELECT top 1 enstock,preciounit,cant FROM detmovart WHERE id_articulo='''
    + IntToStr(id_articulo) + '''' + ' ORDER BY id_detmovart DESC';

  PQueryADO(ModuloBD.qSS, sql, 'o', 'Consulta detmovart');

  if (ModuloBD.qSS.RecordCount = 1) then
  begin
    Q2 := ModuloBD.qSS.fieldbyname('cant').AsFloat;
    P2 := ModuloBD.qSS.fieldbyname('preciounit').AsFloat;
    Q1 := enstock;
    P1 := preciounit;
  end
  else if (ModuloBD.qSS.RecordCount = 0) then
  begin
    result := 0;
    exit;
  end;

  PT := ((Q1 * P1) + (Q2 * P2));
  if (Q1 + Q2) = 0 then
    result := P1
  Else
    result := ((PT) / (Q1 + Q2));
end;

// *****************************************************************************************************//
procedure TFrmNFacturaSG.DvExit(Sender: TObject);
begin
  if (Dv.Text <= '') and (Rut.Text > '') then
  begin
    showmessage('Ingrese digito proveedor');
    Dv.SetFocus;
  end
  else
  begin
    SgIngredientes.SetFocus;
  end;

end;

procedure TFrmNFacturaSG.Tabula;
Var
  j, I: integer;
begin
  for I := 1 to SgIngredientes.RowCount do
  begin
    SgIngredientes.Refresh;
    if (SgIngredientes.Cells[0, I] <> '') then
    begin
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[0, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[1, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[2, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[3, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[4, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[5, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[6, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[7, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[8, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[9, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[10, I];
      SgIngredientes.Cells[11, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[12, I];
    end;
    SgIngredientes.Refresh;
  end;

end;

procedure TFrmNFacturaSG.TabulaOC;
Var
  I: integer;
begin
  for I := 1 to SgIngredientes.RowCount do
  begin
    if (SgIngredientes.Cells[0, I] <> '') then
    begin
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[0, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[1, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[2, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[3, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[4, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[5, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[6, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[7, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[8, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[9, I];
      SendKeys('{TAB}', False);
      SgIngredientes.Cells[10, I];
    end;
  end;

end;

procedure TFrmNFacturaSG.CodProvExit(Sender: TObject);
var
  code, I: integer;
begin
  if CodProv.Text <> '' then
  // exit;
  begin
    val(CodProv.Text, I, code);
    if (code <> 0) and (CodProv.Text <> '') then
    begin
      showmessage('Ingrese solo números');
      CodProv.SetFocus;
      exit;
    end
    else
    begin
      qSS_Qprov.Filter := 'id_Proveedor=' + CodProv.Text;
      if (qSS_Qprov.RecordCount > 0) and (CodProv.Text <> '') then
      begin
        SetProveedor;
        Factura.SetFocus;
      end
      else IF vengo_deOC.Caption = 'N' then
      begin
        CodProv.Clear;
        Application.CreateForm(TFormMProv, FormMProv);
        FormMProv.ShowModal;
        FormMProv.Destroy;
        SetProveedor;
        if CodProv.Text <> '' then
          Factura.SetFocus
      end
      else
      begin
        // Factura.SetFocus;
        SgIngredientes.SetFocus;
        // Tabula;

      end;
    end;
  end;
end;

procedure SetProveedor;
var
  RutAux: String;
  vRut, dvRut: array [0 .. 9] of Char;
begin
  with FrmNFacturaSG do
  begin
    CodProv.Text := qSS_Qprov.fieldbyname('id_proveedor').AsString;
    Prov.Text := qSS_Qprov.fieldbyname('nombre').AsString;
    Rut.Text := qSS_Qprov.fieldbyname('Rut').AsString;
    Rut.Enabled := True;
    Dv.Text := qSS_Qprov.fieldbyname('dv').AsString;
  end;
end;

procedure TFrmNFacturaSG.FacturaChange(Sender: TObject);
var
  I, code: integer;
begin

  if Length(Factura.Text) > 20 then
  begin
    showmessage('Correlartivo no valido');
    Factura.Text := '';
    Factura.SetFocus;
  end;

  if Trim(Factura.Text) = '0' then
  begin
    showmessage('El número de Factura no puede ser 0');
    Factura.SetFocus;
    exit;
  end;

  if Trim(Factura.Text) = '' then
  begin
    showmessage('El número de Factura no es válido');
    Factura.SetFocus;
    exit;
  end;

  if Factura.Text <> '' then
  begin
    val(Factura.Text, I, code);
    if code = 0 then
    begin
      if (I < 0) then
      begin
        showmessage('Ingrese números mayores que cero');
        Factura.Text := '';
        exit;
      end
      else if CodProv.Text <> '' then
      begin
        ModuloBD.qSS_Qguarda.sql.Clear;
        ModuloBD.qSS_Qguarda.sql.Add('Select * from factura where id_proveedor='
          + CodProv.Text + ' and Nfactura= ' + Char(39) + Factura.Text +
          Char(39));
        ModuloBD.qSS_Qguarda.open;
        if (ModuloBD.qSS_Qguarda.RecordCount > 0) and (Factura.Enabled = True)
        then
        begin
          showmessage('Número de factura ' + Factura.Text + ' para ' + Prov.Text
            + ' ' + chr(VK_RETURN) + ' ya ha sido ingresada');
          Factura.Clear;
          Factura.SetFocus;
        end
        else if (Factura.Text <> '') then
        begin
          ModuloBD.qSS_Qguarda.sql.Clear;
          ModuloBD.qSS_Qguarda.sql.Add
            ('Select * from facturahist where id_proveedor=' + CodProv.Text +
            ' and Nfactura= ' + Char(39) + Factura.Text + Char(39));
          ModuloBD.qSS_Qguarda.open;

          if (ModuloBD.qSS_Qguarda.RecordCount > 0) and (Factura.Enabled = True)
          then
          begin
            showmessage('Factura se encuentra en los Registros Históricos');
            Factura.Clear;
            Factura.SetFocus;
          end
        End;
      end;
    end
    else
    begin
    end;
  end;
end;

procedure TFrmNFacturaSG.Button1Click(Sender: TObject);
begin
  // Application.HelpJump('factura');
  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFrmNFacturaSG.Button2Click(Sender: TObject);
var
  dif_neto, dif_iva, dif_ila, dif_total, I, valido, reduce_imp2,
    reduce_op: integer;
  rec_Imp1, rec_Imp2, suma_rec, suma_rec1, suma_rec2, diferencia, rango: real;
  sql: string;
begin
  valido := 0;
  Button3.Enabled := True;
  rec_iva.Text := sImp1.Caption;
  rec_neto.Text := SubT.Caption;
  rec_total.Text := total.Caption;
  I := 1;

  if (recalculo.Cells[0, I] <> '') then
  begin
    for I := 1 to recalculo.RowCount do
    begin

      if recalculo.Cells[5, I] <> '' then
      begin
        sql := 'select impuesto1,impuesto2,reduce_imp from articulo where id_articulo='''
          + Trim(recalculo.Cells[0, I]) + '''';
        PQueryADO(ModuloBD.qSS, sql, 'o',
          'Consulta imp1 e imp2 de tabla articulo');
        if ModuloBD.qSS.RecordCount <> 0 then
        begin

          Imp1 := ModuloBD.qSS.fieldbyname('impuesto1').AsFloat / 100;
          Imp2 := ModuloBD.qSS.fieldbyname('impuesto2').AsFloat / 100;
          reduce_imp2 := ModuloBD.qSS.fieldbyname('reduce_imp').AsInteger;

          if recalculo.Cells[7, I] <> '' then
            if StrToFloat(recalculo.Cells[7, I]) < 0 then
              recalculo.Cells[7, I] :=
                FloatToStr(StrToFloat(recalculo.Cells[6, I]) *
                StrToFloat(recalculo.Cells[5, I]))
            else
              recalculo.Cells[7, I] :=
                FloatToStr(StrToFloat(recalculo.Cells[6, I]) *
                (StrToFloat(recalculo.Cells[5, I]) / 100));
          recalculo.Cells[9, I] :=
            FloatToStr((StrToFloat(recalculo.Cells[5, I]) +
            StrToFloat(recalculo.Cells[8, I]) - StrToFloat(recalculo.Cells[7, I]
            )) * Imp1);

          if (reduce_ninguno.Checked) then
            reduce_op := 0;
          if (Reduce_Harina.Checked) then
            reduce_op := 2;
          if (Reduce_Carnes.Checked) then
            reduce_op := 1;
          if (reduce_Imp.Checked) then
            reduce_op := 3;

          if (reduce_imp2 = reduce_op) and (reduce_imp2 > 0) or (reduce_op = 3)
            and (reduce_imp2 > 0) then
            recalculo.Cells[10, I] := '0.0'
          Else
            recalculo.Cells[10, I] :=
              FloatToStr((StrToFloat(recalculo.Cells[5, I]) -
              StrToFloat(recalculo.Cells[7, I])) * Imp2);

          recalculo.Cells[3, I] := FloatToStr(StrToFloat(recalculo.Cells[5, I])
            / StrToFloat(recalculo.Cells[2, I]));
        end;
        suma_rec := suma_rec +
          ((StrToFloat(recalculo.Cells[5, I]) - StrToFloat(recalculo.Cells[7, I]
          )) + StrToFloat(recalculo.Cells[8, I]));
        suma_rec1 := suma_rec1 + StrToCurr(recalculo.Cells[9, I]);
        suma_rec2 := suma_rec2 + StrToCurr(recalculo.Cells[10, I]);

      end;
    end;
  end;
  xx_neto.Caption := FloatToStr(suma_rec);
  xx_iva.Caption := FloatToStr(suma_rec1);
  xx_ila.Caption := FloatToStr(suma_rec2);
  xx_total.Caption := Format('%12.2f', [suma_rec + suma_rec1 + suma_rec2]);
  rango := 100;

  diferencia := StrToFloat(rec_neto.Text) - StrToFloat(xx_neto.Caption);
  if diferencia < 0 then
    diferencia := diferencia * -1;

  if diferencia >= rango then
    valido := 1;

  diferencia := StrToFloat(rec_iva.Text) - StrToFloat(xx_iva.Caption);
  if diferencia < 0 then
    diferencia := diferencia * -1;

  if diferencia >= rango then
    valido := 1;

  diferencia := StrToFloat(rec_ila.Text) - StrToFloat(xx_ila.Caption);
  if diferencia = 0 then
    diferencia := diferencia * -1;

  if diferencia >= rango then
    valido := 1;

  diferencia := StrToFloat(rec_total.Text) - StrToFloat(xx_total.Caption);
  if diferencia < 0 then
    diferencia := diferencia * -1;

  if diferencia >= rango then
    valido := 1;

  if valido = 1 then
  begin
    showmessage('Existe una diferencia la suma de los Totales mayor a $' +
      FloatToStr(rango));
    Button3.Enabled := False;
    exit;
  end;

  if StrToFloat(SImp2.Caption) = 0 then
    rec_ila.Enabled := False;

  rec_neto.Text := xx_neto.Caption;
  rec_iva.Text := xx_iva.Caption;
  rec_ila.Text := xx_ila.Caption;
  rec_total.Text := xx_total.Caption;

  recalcula := False;
end;

procedure TFrmNFacturaSG.Button3Click(Sender: TObject);
var
  dif_neto, dif_iva, dif_ila, dif_total, I: integer;
  rec_Imp1, rec_Imp2, suma_rec, suma_rec1, suma_rec2, diferencia: real;
  sql: string;

begin
  pase := True;
  for I := 1 to recalculo.RowCount do
  begin
    if recalculo.Cells[5, I] <> '' then
    begin
      SgIngredientes.Cells[2, I] := recalculo.Cells[2, I];
      SgIngredientes.Cells[3, I] := recalculo.Cells[3, I];
      SgIngredientes.Cells[5, I] := recalculo.Cells[5, I];
      SgIngredientes.Cells[6, I] := recalculo.Cells[6, I];
      SgIngredientes.Cells[7, I] := recalculo.Cells[7, I];
      SgIngredientes.Cells[8, I] := recalculo.Cells[8, I];
      SgIngredientes.Cells[9, I] := recalculo.Cells[9, I];
      SgIngredientes.Cells[10, I] := recalculo.Cells[10, I];
      SgIngredientes.Cells[11, I] := recalculo.Cells[11, I];

    end;
  end;

  SubT.Caption := rec_neto.Text;
  sImp1.Caption := rec_iva.Text;
  SImp2.Caption := rec_ila.Text;
  total.Caption := rec_total.Text;

  Aceptar.Click;

end;

procedure TFrmNFacturaSG.Button4Click(Sender: TObject);
begin
  Panel2.Visible := False;
  recalcula := True;
end;

procedure TFrmNFacturaSG.Button5Click(Sender: TObject);
begin
  Tabula;
end;

procedure TFrmNFacturaSG.Button6Click(Sender: TObject);
begin
  TabulaOC;
end;

function CorrelativoFactura: integer;
var
  k: integer;
begin
  with FrmNFacturaSG do
  begin
    qSS_NFactura.sql.Clear;
    qSS_NFactura.sql.Add('Select * from Factura order by id_factura');
    qSS_NFactura.open;
    qSS_NFactura.last;
    val(qSS_NFacturaID_FACTURA.AsString, k, code);
    if code <> 0 then
    begin
      qSS_NFactura.sql.Clear;
      qSS_NFactura.sql.Add('Select * from Facturahist order by id_factura');
      qSS_NFactura.open;
      qSS_NFactura.last;
      if qSS_NFactura.RecordCount = 0 then
        k := 1
      else
        k := qSS_NFacturaID_FACTURA.AsInteger + 1;
    end
    else
    begin
      k := k + 1;
    end;
  end;
  CorrelativoFactura := k;
end;

// **********************************************************************************//
Procedure ActTotales;
var
  I: integer;
  vimp1, vimp2: real;
  auxDescuento: real;
  auxRecargo: real;
begin

  vTotal := 0;
  with FrmNFacturaSG.SgIngredientes do
  begin
    for I := 1 to RowCount - 1 do
    begin
      if Trim(Cells[7, I]) = '' then // descuentos
        auxDescuento := 0.00
      else
        auxDescuento := StrToFloat(Cells[7, I]);

      if Trim(Cells[8, I]) = '' then // recargos
        auxRecargo := 0.00
      else
        auxRecargo := StrToFloat(Cells[8, I]);

      if (Cells[5, I] <> '') then // subtotal
        vTotal := vTotal + (StrToFloat(Cells[5, I]) - auxDescuento +
          auxRecargo);
      if (Cells[9, I] <> '') then
        vimp1 := vimp1 + StrToFloat(Cells[9, I]); // ANTES 6
      if (Cells[10, I] <> '') then
        vimp2 := vimp2 + StrToFloat(Cells[10, I]); // ANTES 7
    end;
  end;

  vTotal := round(vTotal);
  vimp1 := round(vimp1);
  vimp2 := round(vimp2);

  FrmNFacturaSG.SubT.Caption := Format('%12.2m', [vTotal]);
  FrmNFacturaSG.sImp1.Caption := Format('%12.2m', [vimp1 + TotalFlete]);
  FrmNFacturaSG.SImp2.Caption := Format('%12.2m', [vimp2]);
  FrmNFacturaSG.total.Caption :=
    Format('%12.2m', [vTotal + vimp1 + vimp2 + TotalFlete]);
  FrmNFacturaSG.TFlete.Caption := Format('%12.2m', [TotalFlete]);

end;

// **********************************************************************************//
procedure TFrmNFacturaSG.BEliminaClick(Sender: TObject);
var
  squery, s: string;
  I, id_articulo, id_mov: integer;
  id_articulo_eliminado: integer;
  inv_x_compra: real;
  bod_origen, bod_destino, valor1, valor2, id_bodega, id_operador: string;
  id_mov_modificado: integer;
  cpp_anterior, precio_unit, cantidad_eliminada, En_stock, Saldo_en_bodega,
    total_dma, stock_ant: real;
  bodega_origen, bodega_destino, movimiento, id_centro_ingreso, fila: integer;
  Impuesto2, CostoArtant, CostoArt: real;

begin
  FilPinta := -1;
  ColPinta := -1;
  SgIngredientes.Repaint;

  if (tipo <> 'Editar') then
  begin
    for I := SgIngredientes.Row to SgIngredientes.RowCount - 1 do
    begin
      SgIngredientes.Rows[I] := SgIngredientes.Rows[I + 1];
      sgc.Rows[I] := sgc.Rows[I + 1];
    end;
    if SgIngredientes.RowCount > 2 then
    begin
      SgIngredientes.RowCount := SgIngredientes.RowCount - 1;
      sgc.RowCount := sgc.RowCount - 1;
    end;
    CalcTotales;
  end
  else
  begin
    if ((SgIngredientes.Rows[SgIngredientes.Row].strings[0] <> '') and
      (SgIngredientes.Rows[SgIngredientes.Row].strings[1] <> '')) and
      ((SgIngredientes.Rows[SgIngredientes.Row].strings[2] <> '') and
      (SgIngredientes.Rows[SgIngredientes.Row].strings[3] <> '')) and
      ((SgIngredientes.Rows[SgIngredientes.Row].strings[4] <> '') and
      (SgIngredientes.Rows[SgIngredientes.Row].strings[5] <> '')) then
      if MessageDlg('¿Está seguro que quiere eliminar ' + SgIngredientes.Rows
        [SgIngredientes.Row].strings[1] + ' ?', mtConfirmation, [mbYes, mbNo],
        0) = mrYes then
      begin

        if NOT(EsNuevo(SgIngredientes.Rows[SgIngredientes.Row].strings[0])) then
        begin
          if flag.Caption = '-1' then
            fila := 0
          else
            fila := strtoint(flag.Caption);

          A_ELIMINAR[fila].id_articulo :=
            strtoint(SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
          A_ELIMINAR[fila].id_mov := strtoint(eId_mov.Text);

          fila := fila + 1;
          flag.Caption := IntToStr(fila);
        end;

        for I := SgIngredientes.Row to SgIngredientes.RowCount - 1 do
        begin
          SgIngredientes.Rows[I] := SgIngredientes.Rows[I + 1];
          sgc.Rows[I] := sgc.Rows[I + 1];
        end;

        if SgIngredientes.RowCount > 2 then
        begin
          SgIngredientes.RowCount := SgIngredientes.RowCount - 1;
          sgc.RowCount := sgc.RowCount - 1;
        end;

        ActTotales;
        CalcTotales;
        SgIngredientes.Col := 0;
        SgIngredientes.SetFocus;
        MANDA_A_ELIMINAR := False;
      end;

    if MANDA_A_ELIMINAR then
    begin
      for I := SgIngredientes.Row to SgIngredientes.RowCount - 1 do
      begin
        SgIngredientes.Rows[I] := SgIngredientes.Rows[I + 1];
        sgc.Rows[I] := sgc.Rows[I + 1];
      end;
      if SgIngredientes.RowCount > 2 then
      begin
        SgIngredientes.RowCount := SgIngredientes.RowCount - 1;
        sgc.RowCount := sgc.RowCount - 1;
      end;
      CalcTotales;

      MANDA_A_ELIMINAR := False;
    end;
  end;


  // BY HSB PORQUE????

  // DEJAR EN CERO TOTALES
  if SgIngredientes.RowCount = 2 then
  begin
    SubT.Caption := '0.00';
    sImp1.Caption := '0.00';
    SImp2.Caption := '0.00';
    total.Caption := '0.00';
  end;
end;

Function TFrmNFacturaSG.ExisteCambio(id: string): Boolean;
var
  I: integer;
  Precio1, Cant1, Precio2, Cant2: string;
begin
  // Recorro grilla de respaldo
  I := 1;
  While I <= sgc.RowCount - 1 do
  begin
    if Trim(id) = Trim(sgc.Rows[I].strings[0]) then
    begin
      Precio1 := sgc.Rows[I].strings[3];
      Cant1 := sgc.Rows[I].strings[2];
      I := sgc.RowCount + 1;
    end;
    I := I + 1;
  end;

  // Recorro grilla original
  I := 1;
  While I <= SgIngredientes.RowCount - 1 do
  begin
    if Trim(id) = Trim(SgIngredientes.Rows[I].strings[0]) then
    begin
      Precio2 := SgIngredientes.Rows[I].strings[3];
      Cant2 := SgIngredientes.Rows[I].strings[2];
      I := SgIngredientes.RowCount + 1;
    end;
    I := I + 1;
  end;

  if (Precio1 = Precio2) and (Cant1 = Cant2) then
    result := False
  else
    result := True;

end;

Function TFrmNFacturaSG.EsNuevo(id: string): Boolean;
Var
  I, encontre: integer;
begin
  encontre := 0;
  For I := 1 to Grilla.RowCount - 1 do
    if Trim(id) = Trim(Grilla.Rows[I].strings[0]) then
      encontre := 1;

  if encontre = 1 then
    result := False
  else
    result := True;

end;

Function TFrmNFacturaSG.FnCantidadAnterior(id: integer;
  invxcompra: string): real;
var
  I: integer;
  CantAnt: real;
begin
  CantAnt := 0;
  For I := 1 to sgc.RowCount - 1 do
    if IntToStr(id) = Trim(sgc.Rows[I].strings[0]) then
    begin
      CantAnt := StrToFloat(sgc.Rows[I].strings[2]) * StrToFloat(invxcompra);
    end;

  result := CantAnt;

end;

procedure TFrmNFacturaSG.ImprimirClick(Sender: TObject);
var
  s: string;

begin
  if Trim(id_facturaImprimir.Text) <> '' then
  begin
    Application.CreateForm(TFrmRptFacturaD, FrmRptFacturaD);
    FrmRptFacturaD.ADOTable1.open;
    FrmRptFacturaD.Fecha.Caption := fechach(Date);
    FrmRptFacturaD.ADOQuery1.close;
    FrmRptFacturaD.ADOQuery1.sql.Clear;
    s := 'SELECT p.Nombre Proveedor,f.OBSERVACION,f.OBSERVACIONUSUARIO,p.rut,p.dv,f.id_factura, '
      + '(f.total) as total_neto,(f.imp1) as Imp_1,(f.imp2) as Imp_2,f.recargo_monto,'
      + 'f.nfactura,f.id_mov,f.fecha,f.fecha_sistema,f.pagado,f.tipopago, df.id_articulo,'
      + 'a.nombre, df.cantidad, df.precio Unitario,(df.precio*df.cantidad) Neto, df.imp1,'
      + 'df.imp2, (df.precio*df.cantidad)+df.imp1+df.imp2 Total, df.desc_monto as Descuento,'
      + 'un.abrev as abrev,df.fleteunit as flete,f.totalflete as tflete, df.recargo_monto as Recargo '
      + 'FROM factura f,detalle_factura df, articulo a, proveedor p, unidad un,conversion_unid cu '
      + 'Where f.nfactura=' + Factura.Text + ' and f.id_proveedor=' +
      CodProv.Text +
      ' and cu.ID_UNID_COMPRA=un.ID_UNIDAD and a.id_articulo=cu.id_articulo ' +
      'and f.id_factura=df.id_factura and df.id_articulo=a.id_articulo and f.id_proveedor=p.id_proveedor';
    FrmRptFacturaD.ADOQuery1.sql.Add(s);
    FrmRptFacturaD.ADOQuery1.open;
    FrmRptFacturaD.quickrep1.preview;
  end
  else
  begin
    if Trim(txt_idfactura.Text) <> '' then
    begin
      Application.CreateForm(TFrmRptFacturaD, FrmRptFacturaD);
      Application.CreateForm(TFrmRptFacturaD, FrmRptFacturaD);
      FrmRptFacturaD.ADOTable1.open;
      FrmRptFacturaD.Fecha.Caption := fechach(Date);
      FrmRptFacturaD.ADOQuery1.close;
      FrmRptFacturaD.ADOQuery1.sql.Clear;
      s := 'SELECT p.Nombre Proveedor,f.OBSERVACION,f.OBSERVACIONUSUARIO,p.rut,p.dv,f.id_factura, '
        + '(f.total) as total_neto,(f.imp1) as Imp_1,(f.imp2) as Imp_2,f.recargo_monto,'
        + 'f.nfactura,f.id_mov,f.fecha,f.fecha_sistema,f.pagado,f.tipopago, df.id_articulo,'
        + 'a.nombre, df.cantidad, df.precio Unitario,(df.precio*df.cantidad) Neto, df.imp1,'
        + 'df.imp2, (df.precio*df.cantidad)+df.imp1+df.imp2 Total, df.desc_monto as Descuento,'
        + 'un.abrev as abrev,df.fleteunit as flete,f.totalflete as tflete, df.recargo_monto as Recargo '
        + 'FROM factura f,detalle_factura df, articulo a, proveedor p, unidad un,conversion_unid cu '
        + 'Where f.nfactura=' + Factura.Text + ' and f.id_proveedor=' +
        CodProv.Text +
        ' and cu.ID_UNID_COMPRA=un.ID_UNIDAD and a.id_articulo=cu.id_articulo '
        + 'and f.id_factura=df.id_factura and df.id_articulo=a.id_articulo and f.id_proveedor=p.id_proveedor';
      FrmRptFacturaD.ADOQuery1.sql.Add(s);
      FrmRptFacturaD.ADOQuery1.open;
      FrmRptFacturaD.quickrep1.preview;

    end
    else
    begin
      Application.Title := 'Aviso';
      showmessage
        ('Primero grabe la Factura, luego podrá imprimirla, editándola.');
      exit;
    end;
  end;

end;

procedure TFrmNFacturaSG.FormShow(Sender: TObject);
begin
  _FrmnFacturaSG := True;
end;

procedure TFrmNFacturaSG.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  _FrmnFacturaSG := False;
end;

// ****************************************************************************//
procedure TFrmNFacturaSG.chkActivarCodigoBarraClick(Sender: TObject);
begin
  if chkActivarCodigoBarra.Checked = True then
  begin
    grpCodigoBarra.Enabled := True;
    lblCodigo.Enabled := True;
    txtCodigo.Enabled := True;
    btnEnter.Enabled := True;
    chkIngresarCantidad.Enabled := True;
    txtCodigo.SetFocus;
  end
  else
  begin
    grpCodigoBarra.Enabled := False;
    lblCodigo.Enabled := False;
    txtCodigo.Enabled := False;
    btnEnter.Enabled := False;
    chkIngresarCantidad.Enabled := False;
  end;
end;

// ****************************************************************************//
procedure TFrmNFacturaSG.txtCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Ord(Key) = 13 then
  begin
    btnEnterClick(Sender);
  end;
end;

// ****************************************************************************//
procedure TFrmNFacturaSG.btnEnterClick(Sender: TObject);
var
  sql: string;
  cantidad: string;
  I, code: integer;
  F: extended;
  NombreArticulo: string;
begin

  // PARCHE POR SI SE ESTA POSICIONADO EN LA COLUMNA CERO (EN LOS TITULOS)
  if RowAnt = 0 then
    RowAnt := 1;

  if CodProv.Text = '' then
  begin
    Application.MessageBox('¡Ingrese código de proveedor!', 'Error',
      MB_ICONERROR);
    CodProv.SetFocus;
    exit;
  end;

  if Prov.Text = '' then
  begin
    Application.MessageBox('¡Ingrese nombre de proveedor!', 'Error',
      MB_ICONERROR);
    Prov.SetFocus;
    exit;
  end;

  if Rut.Text = '' then
  begin
    Application.MessageBox('¡Ingrese rut de proveedor!', 'Error', MB_ICONERROR);
    Rut.SetFocus;
    exit;
  end;

  if Dv.Text = '' then
  begin
    Application.MessageBox('¡Ingrese dígito verificador!', 'Error',
      MB_ICONERROR);
    Dv.SetFocus;
    exit;
  end;

  if Factura.Text = '' then
  begin
    Application.MessageBox('¡Ingrese nº de factura!', 'Error', MB_ICONERROR);
    Factura.SetFocus;
    exit;
  end;

  if txtCodigo.Text = '' then
  begin
    txtCodigo.SetFocus;
    exit;
  end;

  // BUSCAR EL CODIGO DE BARRA
  sql := 'SELECT id_articulo, nombre FROM articulo ' +
    'WHERE codigo_barra_ucompra=''' + Trim(txtCodigo.Text) + '''';
  PQueryADO(ModuloBD.qSS_QBarra, sql, 'o', 'Consulta código de barra');
  if ModuloBD.qSS_QBarra.Eof then
  begin
    Application.MessageBox('¡Código de barra no existe!', 'Error',
      MB_ICONERROR);
    cantidad := '';
    txtCodigo.Text := '';
    txtCodigo.SetFocus;
    exit;
  end;

  // SI ES QUE HAY QUE INGRESAR CANTIDAD AL TIRO
  if chkIngresarCantidad.Checked = True then
  begin
    code := 1;
    NombreArticulo := ModuloBD.qSS_QBarra.fieldbyname('nombre').AsString;
    while code <> 0 do
    begin
      cantidad := InputBox('BackOffice',
        NombreArticulo + ' - Ingrese cantidad : ', '');
      val(Trim(cantidad), F, code);
      // BOTON ESCAPE
      if cantidad = '' then
      begin
        code := 0;
        txtCodigo.Text := '';
        txtCodigo.SetFocus;
        exit;
      end;
      // VALIDAR CANTIDAD
      if code <> 0 then
        MessageDlg('¡Ingrese una cantidad válida!', mtError, [mbOk], 0);
    end;
  end;

  SgIngredientes.Row := SgIngredientes.RowCount - 1;
  SgIngredientes.Col := 0;
  SgIngredientes.Cells[SgIngredientes.Col, SgIngredientes.Row] :=
    ModuloBD.qSS_QBarra.fieldbyname('id_articulo').AsString;
  SendKeys('{TAB}', False);
  SendKeys('{TAB}', False);
  SendKeys('{TAB}', False);
  SendKeys('{TAB}', False);
  SendKeys('{TAB}', False);
  SendKeys('{TAB}', False);
  SendKeys('{TAB}', False);
  SendKeys('{TAB}', False);

  if cantidad <> '' then
    SgIngredientes.Cells[2, SgIngredientes.Row] := Trim(cantidad)
  else
    SgIngredientes.Cells[2, SgIngredientes.Row] := '1';

  SgIngredientes.SetFocus;
  txtCodigo.Text := '';

end;

// ****************************************************************************//

procedure TFrmNFacturaSG.chkIngresarCantidadClick(Sender: TObject);
begin
  txtCodigo.SetFocus;
end;

// *********************************************************************//
procedure TFrmNFacturaSG.optDescuentoTotalClick(Sender: TObject);
begin
  txtDescuentoTotal.Enabled := True;
  txtDescuentoTotal.Color := clWhite;
  txtDescuentoTotal.Text := '';
  txtPesosTotal.Text := '';

  txtPesosTotal.Color := clBtnFace;
  txtPesosTotal.Enabled := False;

  CalcTotales;
  txtDescuentoTotal.SetFocus;
end;

// **************************************a*******************************//
procedure TFrmNFacturaSG.txtDescuentoTotalKeyPress(Sender: TObject;
  var Key: Char);
begin

  if (Ord(Key) in [13]) then
  begin
    CalcTotales;
    exit;
  end;

  if not(Ord(Key) in [48 .. 57, 8]) then
  begin
    Key := chr(0);
    exit;
  end;
end;

// *********************************************************************//
procedure TFrmNFacturaSG.optPesosTotalClick(Sender: TObject);
begin
  txtPesosTotal.Enabled := True;
  txtPesosTotal.Color := clWhite;
  txtPesosTotal.Text := '';
  txtDescuentoTotal.Text := '';

  txtDescuentoTotal.Color := clBtnFace;
  txtDescuentoTotal.Enabled := False;

  CalcTotales;

  txtPesosTotal.SetFocus;
end;

// *********************************************************************//
procedure TFrmNFacturaSG.txtPesosTotalKeyPress(Sender: TObject; var Key: Char);
begin
  if (Ord(Key) in [13]) then
  begin
    CalcTotales;
    exit;
  end;

  if not(Ord(Key) in [48 .. 57, 8]) then
  begin
    Key := chr(0);
    exit;
  end;
end;
// *********************************************************************//

Procedure TFrmNFacturaSG.RevisaArregloEliminacion;
var
  I, j: integer;
begin
  if flag.Caption <> '-1' then
    For I := 1 to SgIngredientes.RowCount - 1 do
      For j := 0 to strtoint(flag.Caption) - 1 do
        if Trim(SgIngredientes.Rows[I].strings[0])
          = IntToStr(A_ELIMINAR[j].id_articulo) then
        begin
          A_ELIMINAR[j].id_articulo := 0;
          A_ELIMINAR[j].id_mov := 0;
        end;

  For I := 0 to strtoint(flag.Caption) - 1 do
    For j := I + 1 to strtoint(flag.Caption) - 1 do
      if A_ELIMINAR[I].id_articulo = A_ELIMINAR[j].id_articulo then
      begin
        A_ELIMINAR[j].id_articulo := 0;
        A_ELIMINAR[j].id_mov := 0;
      end;

end;

// *********************************************************************//
procedure TFrmNFacturaSG.txtRecargoKeyPress(Sender: TObject; var Key: Char);
begin
  if (Ord(Key) in [13]) then
  begin
    Tabula;
    CalcTotales;
    exit;
  end;

  if not(Ord(Key) in [48 .. 57, 8]) then
  begin
    Key := chr(0);
    exit;
  end;
end;

procedure TFrmNFacturaSG.txtRecargoKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

end;

// *********************************************************************//
procedure TFrmNFacturaSG.optPesosClick(Sender: TObject);
begin
  txtRecargo.Enabled := True;
  txtRecargo.Color := clWhite;
  txtRecargo.SetFocus;
  // btnCalcularClick(Sender);
end;

// *********************************************************************//
procedure TFrmNFacturaSG.optPorcentajeClick(Sender: TObject);
begin
  // btnCalcularClick(Sender);
  txtRecargo.Enabled := True;
  txtRecargo.Color := clWhite;
  txtRecargo.SetFocus;
end;

// *********************************************************************//
procedure TFrmNFacturaSG.optNadaClick(Sender: TObject);
var
  I: integer;
begin
  Tabula;
  txtRecargo.Color := clBtnFace;
  txtRecargo.Enabled := False;
  txtRecargo.Text := '0';
  for I := 1 to SgIngredientes.RowCount - 1 do
    if (SgIngredientes.Cells[0, I] <> '') and (SgIngredientes.Cells[8, I] <> '')
    then
      SgIngredientes.Cells[8, I] := '0.00';

  // SUBTOTAL
  for I := 1 to SgIngredientes.RowCount - 1 do
    if (SgIngredientes.Cells[5, I] <> '') and (SgIngredientes.Cells[7, I] <> '')
      and (SgIngredientes.Cells[8, I] <> '') and
      (SgIngredientes.Cells[9, I] <> '') then
      SgIngredientes.Cells[13, I] :=
        Format('%12.2f', [StrToFloat(SgIngredientes.Cells[5, I]) -
        StrToFloat(SgIngredientes.Cells[7, I]) + StrToFloat(SgIngredientes.Cells
        [8, I]) + StrToFloat(SgIngredientes.Cells[9, I]) +
        StrToFloat(SgIngredientes.Cells[10, I])]);
  // +StrToFloat(sgingredientes.Cells[12,i])]);

  SgIngredientes.Refresh;
  CalcTotales;
  // CalcTotales;

end;

// *********************************************************************//
procedure TFrmNFacturaSG.CalcTotales;
var
  I, reduce: integer;
  // total:real;
  suma, resu, sumaImp1, sumaImp2, cant, punit, Desc, IvaRecargo, SumaRecargo,
    sumaflete2, sst: real;
  Impuesto, Impuesto2, ila, TotalFlete, recargo, SubTotal, total_neto,
    total_iva, total_ila, Ttotal: double;
  j: integer;
  porcentaje, sql, s, reduce_imp2: string;
begin

  Iva := 0.0;
  ila := 0.0;
  j := 0;

  for j := 1 to SgIngredientes.RowCount - 1 do
  begin
    if SgIngredientes.Cells[0, j] <> '' then
    begin
      // if Trim(sgingredientes.Cells[11,SgIngredientes.Row])='' then
      // sgingredientes.Cells[11,SgIngredientes.Row]:='0.00';

      // BY HSB
      // if SgIngredientes.Cells[6, J] = '' then
      // SgIngredientes.Cells[6, J] := '0.00';
      if SgIngredientes.Cells[7, j] = '' then
        SgIngredientes.Cells[7, j] := '0.00';
      if SgIngredientes.Cells[8, j] = '' then
        SgIngredientes.Cells[8, j] := '0.00';

      s := 'Select impuesto1,impuesto2,flete,reduce_imp from articulo where id_articulo='
        + SgIngredientes.Cells[0, j];
      ModuloBD.qSS_Q1.close;
      ModuloBD.qSS_Q1.sql.Clear;
      ModuloBD.qSS_Q1.sql.Add(s);
      ModuloBD.qSS_Q1.open;

      if SgIngredientes.Cells[7, j] = '' then
        Desc := 0.00
      Else
        Desc := StrToFloat(SgIngredientes.Cells[7, j]);

      if SgIngredientes.Cells[8, j] <> '' then
        recargo := StrToFloat(SgIngredientes.Cells[8, j])
      Else
        recargo := 0.00;

      Impuesto := ModuloBD.qSS_Q1.fieldbyname('impuesto1').AsFloat / 100;
      Impuesto2 := ModuloBD.qSS_Q1.fieldbyname('impuesto2').AsFloat / 100;
      reduce_imp2 := ModuloBD.qSS_Q1.fieldbyname('reduce_imp').AsString;

      if Trim(SgIngredientes.Cells[5, j]) = '' then
        SgIngredientes.Cells[5, j] := '0.0';

      if Trim(SgIngredientes.Cells[7, j]) = '' then
        SgIngredientes.Cells[7, j] := '0.0';

      if Trim(SgIngredientes.Cells[12, j]) = '' then
        SgIngredientes.Cells[12, j] := '0.0';

      SubTotal := StrToFloat(SgIngredientes.Cells[5, j]) -
        StrToFloat(SgIngredientes.Cells[7, j]);

      Iva := (SubTotal + recargo + StrToFloat(SgIngredientes.Cells[12, j]))
        * Impuesto;

      if (opcion_reduce = strtoint(reduce_imp2)) and (strtoint(reduce_imp2) > 0)
        or (opcion_reduce = 3) and (reduce_imp2 <> '0') then
        ila := 0.0
      Else
        ila := (SubTotal) * Impuesto2;

      SgIngredientes.Cells[9, j] := Format('%12.2f', [Iva]);
      SgIngredientes.Cells[10, j] := Format('%12.2f', [ila]);;

      SgIngredientes.Cells[13, j] :=
        Format('%12.2f',
        [(SubTotal + ila + Iva + StrToFloat(SgIngredientes.Cells[8, j]) +
        StrToFloat(SgIngredientes.Cells[12, j]))]);

      // BY HSB
      total_neto := total_neto + StrToFloat(SgIngredientes.Cells[5, j]);

      // total_neto:=(total_neto+StrToFloat(sgingredientes.Cells[5,J])+StrToFloat(sgingredientes.Cells[8,J]))-desc;
      total_iva := total_iva + StrToFloat(SgIngredientes.Cells[9, j]);
      total_ila := total_ila + StrToFloat(SgIngredientes.Cells[10, j]);
      TotalFlete := TotalFlete + StrToFloat(SgIngredientes.Cells[12, j]);
      Ttotal := total_neto + total_iva + total_ila + TotalFlete;

    end;
  end;


  TFlete.Caption := Format('%12.2m', [TotalFlete]);
  SubT.Caption := Format('%12.2m', [total_neto]);
  sImp1.Caption := Format('%12.2m', [total_iva]);
  SImp2.Caption := Format('%12.2m', [total_ila]);
  total.Caption := Format('%12.2m',
    [total_neto + TotalFlete + total_iva + total_ila]);

end;

// *********************************************************************//
procedure TFrmNFacturaSG.SgIngredientesKeyPress(Sender: TObject; var Key: Char);
var
  I, code, reduce: integer;
  porcentaje, sql: string;
  recargo: real;
  suma: real;
  conver: real;
  divi: real;
  aux: real;
  sumaImp1, sumaImp2, Imp1, Imp2, cant, punit, Desc, Imp1b, IvaRecargo,
    SumaRecargo, sumaFlete: real;
  Alineacion: TAlignment;
begin

  if SgIngredientes.Row = 0 then
    exit;

  Alineacion := taRightJustify;

  If Key = chr(13) then
    Key := chr(0);

  If SgIngredientes.Col = 0 then
  begin
    If not(Key in ['0' .. '9', chr(8)]) then
      Key := chr(0);
  end
  else if SgIngredientes.Col = 2 then
  begin
    If not(Key in ['0' .. '9', chr(8), '.']) then
      Key := chr(0);
  end
  else if SgIngredientes.Col = 3 then
  begin
    If not(Key in ['0' .. '9', chr(8), '.']) then
      Key := chr(0);
  end
  else if SgIngredientes.Col = 4 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SgIngredientes.Col = 5 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SgIngredientes.Col = 6 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SgIngredientes.Col = 7 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SgIngredientes.Col = 8 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SgIngredientes.Col = 9 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SgIngredientes.Col = 11 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SgIngredientes.Col = 14 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end;
  // **********************NO DEBE INGRESAR CANTIDADES 0 (CERO)
  if (SgIngredientes.Col = 3) and
    ((SgIngredientes.Cells[4, SgIngredientes.Row] = '0') or
    (SgIngredientes.Cells[4, SgIngredientes.Row] = '0.00')) then
    SgIngredientes.Cells[2, SgIngredientes.Row] := '1';

  // ********************** DESCUENTOS
  if (SgIngredientes.Col = 7) then
  begin
    // HAY DESCUENTO % TOTAL
    if txtDescuentoTotal.Text <> '' then
    begin
      // sgingredientes.EditCol[6]:=False;
      // sgingredientes.EditCol[7]:=False;
      SgIngredientes.Cells[6, SgIngredientes.Row] :=
        Trim(txtDescuentoTotal.Text);
      suma := 0;
      for I := 1 to SgIngredientes.RowCount - 1 do
      begin
        if (SgIngredientes.Cells[2, I] <> '') and
          (SgIngredientes.Cells[3, I] <> '') then
        begin
          suma := suma + (StrToFloat(SgIngredientes.Cells[2, I]) *
            StrToFloat(SgIngredientes.Cells[3, I])); // suma cantidad por precio
          SgIngredientes.Cells[7, I] :=
            Format('%12.2f', [StrToFloat(SgIngredientes.Cells[2, I]) *
            StrToFloat(SgIngredientes.Cells[3, I]) *
            (StrToFloat(txtDescuentoTotal.Text) / 100)]);
        end;
      end;
    end;
    // HAY DESCUENTO $ TOTAL
    if txtPesosTotal.Text <> '' then
    begin
      // sgingredientes.EditCol[6]:=False;
      // sgingredientes.EditCol[7]:=False;
      suma := 0;
      for I := 1 to SgIngredientes.RowCount - 1 do // suma total
        if (SgIngredientes.Cells[2, I] <> '') and
          (SgIngredientes.Cells[3, I] <> '') then
          suma := suma + (StrToFloat(SgIngredientes.Cells[2, I]) *
            StrToFloat(SgIngredientes.Cells[3, I]));
      // suma total cantidad por precio

      if (suma <> 0) then
        divi := (StrToFloat(txtPesosTotal.Text) * 100) / suma; // porcentaje

      for I := 1 to SgIngredientes.RowCount - 1 do // colocar % y $ por item
      begin
        if SgIngredientes.Cells[0, I] <> '' then
        begin
          SgIngredientes.Cells[6, I] := Format('%12.2f', [divi]); // %
          if (SgIngredientes.Cells[2, I] <> '') and
            (SgIngredientes.Cells[3, I] <> '') and
            (SgIngredientes.Cells[6, I] <> '') then
            SgIngredientes.Cells[7, I] :=
              Format('%12.2f', [StrToFloat(SgIngredientes.Cells[5, I]) *
              (divi / 100)]); // $
        end;
      end;
    end;

    // NO HAY DESCUENTO O HAY DESCUENTO INDIVIDUAL
    if (SgIngredientes.Cells[2, SgIngredientes.Row] = '0') or
      (SgIngredientes.Cells[2, SgIngredientes.Row] = '0.00') or
      (SgIngredientes.Cells[2, SgIngredientes.Row] = '0.') or
      (SgIngredientes.Cells[2, SgIngredientes.Row] = '0.000') then
      SgIngredientes.Cells[2, SgIngredientes.Row] := '1';
    if (SgIngredientes.Cells[3, SgIngredientes.Row] = '0') or
      (SgIngredientes.Cells[3, SgIngredientes.Row] = '0.00') or
      (SgIngredientes.Cells[3, SgIngredientes.Row] = '0.') or
      (SgIngredientes.Cells[3, SgIngredientes.Row] = '0.000') then
      SgIngredientes.Cells[3, SgIngredientes.Row] := '1';
    if (txtDescuentoTotal.Text = '') and (txtPesosTotal.Text = '') and (Key = '')
    then
    begin
      // sgingredientes.EditCol[6]:=True;
      // sgingredientes.EditCol[7]:=True;
      if SgIngredientes.Cells[6, SgIngredientes.Row] = '' then
        SgIngredientes.Cells[6, SgIngredientes.Row] := '0.00'
      else if (SgIngredientes.Cells[2, SgIngredientes.Row] <> '') and
        (SgIngredientes.Cells[3, SgIngredientes.Row] <> '') then
        SgIngredientes.Cells[7, SgIngredientes.Row] :=
          Format('%12.2f',
          [(StrToFloat(SgIngredientes.Cells[2, SgIngredientes.Row]) *
          StrToFloat(SgIngredientes.Cells[3, SgIngredientes.Row])) *
          StrToFloat(SgIngredientes.Cells[6, SgIngredientes.Row]) / 100]); // $
      if SgIngredientes.Cells[7, SgIngredientes.Row] = '' then
        SgIngredientes.Cells[7, SgIngredientes.Row] := '0.00'
      else if (SgIngredientes.Cells[2, SgIngredientes.Row] <> '') and
        (SgIngredientes.Cells[3, SgIngredientes.Row] <> '') and
        (Trim(SgIngredientes.Cells[2, SgIngredientes.Row]) <> '0.00') and
        (Trim(SgIngredientes.Cells[3, SgIngredientes.Row]) <> '0.00') then
        SgIngredientes.Cells[6, SgIngredientes.Row] :=
          Format('%12.2f',
          [(StrToFloat(SgIngredientes.Cells[7, SgIngredientes.Row]) * 100) /
          (StrToFloat(SgIngredientes.Cells[2, SgIngredientes.Row]) *
          StrToFloat(SgIngredientes.Cells[3, SgIngredientes.Row]))]); // %
    end;
  end;
  // DESCUENTO INDIVIDUAL (COLOCAR % CUANDO ESTA EN LA COLUMNA 8)
  if SgIngredientes.Col = 8 then
  begin
    if SgIngredientes.Cells[7, SgIngredientes.Row] = '' then
      SgIngredientes.Cells[7, SgIngredientes.Row] := '0.00'
    else if (SgIngredientes.Cells[2, SgIngredientes.Row] <> '') and
      (SgIngredientes.Cells[3, SgIngredientes.Row] <> '') and
      (SgIngredientes.Cells[7, SgIngredientes.Row] <> '') and
      (Trim(SgIngredientes.Cells[2, SgIngredientes.Row]) <> '0.00') and
      (Trim(SgIngredientes.Cells[3, SgIngredientes.Row]) <> '0.00') then
      SgIngredientes.Cells[6, SgIngredientes.Row] :=
        Format('%12.2f',
        [(StrToFloat(SgIngredientes.Cells[7, SgIngredientes.Row]) * 100) /
        (StrToFloat(SgIngredientes.Cells[2, SgIngredientes.Row]) *
        StrToFloat(SgIngredientes.Cells[3, SgIngredientes.Row]))]); // %
  End;

  // ********************** RECARGOS   Y SUBTOTAL
  // if txtRecargo.Text<>'' then //activa o desactiva columna recargos
  // sgingredientes.EditCol[8]:=False
  // else
  // sgingredientes.EditCol[8]:=True;

  if (SgIngredientes.Col = 9) then
  begin
    if txtRecargo.Text <> '' then
      for I := 1 to SgIngredientes.RowCount - 1 do
        if (SgIngredientes.Cells[2, I] <> '') and
          (SgIngredientes.Cells[3, I] <> '') then
          suma := suma + (StrToFloat(SgIngredientes.Cells[2, I]) *
            StrToFloat(SgIngredientes.Cells[3, I])); // suma cantidad por precio

    // else
    // sgingredientes.cells[8,i]:='0.00';

    // CONVERSION PORCENTAJE A Nº
    if (SgIngredientes.Cells[2, SgIngredientes.Row] <> '') and
      (SgIngredientes.Cells[3, SgIngredientes.Row] <> '') then
    begin
      if optPorcentaje.Checked = True then
        conver := (StrToFloat(txtRecargo.Text) / 100) * suma
      else if optPesos.Checked = True then // no hay conversion, sólo asignación
        conver := StrToFloat(txtRecargo.Text)
      else if SgIngredientes.Cells[8, SgIngredientes.Row] <> '' then
        conver := StrToFloat(SgIngredientes.Cells[8, SgIngredientes.Row]);

      // DIVIDIR RECARGO / TOTAL
      if (txtRecargo.Text <> '') and (suma <> 0) then
        divi := conver / suma;

      if (SgIngredientes.Cells[8, SgIngredientes.Row] = '') and
        (txtRecargo.Text = '') then // dejar en cero si no escribió nada
        SgIngredientes.Cells[8, SgIngredientes.Row] := '0.00';

      // CARGAR RECARGO EN LA GRILLA
      if txtRecargo.Text <> '' then
        for I := 1 to SgIngredientes.RowCount - 1 do
          if (SgIngredientes.Cells[2, I] <> '') and
            (SgIngredientes.Cells[3, I] <> '') then
            SgIngredientes.Cells[8, I] :=
              Format('%12.2f',
              [(StrToFloat(SgIngredientes.Cells[2, I]) *
              StrToFloat(SgIngredientes.Cells[3, I])) * (divi)]);

      // SUBTOTAL
      for I := 1 to SgIngredientes.RowCount - 1 do
        if (SgIngredientes.Cells[5, I] <> '') and
          (SgIngredientes.Cells[7, I] <> '') and
          (SgIngredientes.Cells[8, I] <> '') and
          (SgIngredientes.Cells[9, I] <> '') then
          SgIngredientes.Cells[13, I] :=
            Format('%12.2f', [StrToFloat(SgIngredientes.Cells[5, I]) -
            StrToFloat(SgIngredientes.Cells[7, I])
            // +StrToFloat(sgingredientes.Cells[8,i])
            + StrToFloat(SgIngredientes.Cells[9, I]) +
            StrToFloat(SgIngredientes.Cells[10, I])]);
      // +StrToFloat(sgingredientes.Cells[12,sgingredientes.row])]);
    end;
  end;

  // SUB TOTAL FILA COMPLETA (TOTAL-DESCUENTOS+RECARGOS+IVA+IMPVAR)
  if SgIngredientes.Col = 13 then
  begin
    SgIngredientes.Cells[13, SgIngredientes.Row] :=
      Format('%12.2f', [StrToFloat(SgIngredientes.Cells[5, SgIngredientes.Row])
      - StrToFloat(SgIngredientes.Cells[7, SgIngredientes.Row]) +
      // StrToFloat(sgingredientes.cells[8,sgingredientes.row])+
      StrToFloat(SgIngredientes.Cells[9, SgIngredientes.Row]) +
      StrToFloat(SgIngredientes.Cells[10, SgIngredientes.Row])]);
    // +StrToFloat(sgingredientes.Cells[12,sgingredientes.row])]);
  end;

  // ********************** COLOCAR SUBTOTAL
  suma := 0;
  for I := 1 to SgIngredientes.RowCount - 1 do
    if (SgIngredientes.Cells[13, I] <> '') then
      // BY HSB
      suma := suma + StrToFloat(SgIngredientes.Cells[5, I]);
  // suma := suma + StrToFloat(SgIngredientes.Cells[13, I]);

  // ********************* COLOCAR IMPUESTOS Y TOTAL
  if (SgIngredientes.Col = 9) or (SgIngredientes.Col = 10) then
  begin
    // sumaImp1:=0;
    // sumaImp2:=0;

    if (SgIngredientes.Cells[0, SgIngredientes.Row] <> '') then
    begin
      sql := 'select impuesto1,impuesto2,reduce_imp from articulo where id_articulo='''
        + Trim(SgIngredientes.Cells[0, SgIngredientes.Row]) + '''';
      PQueryADO(ModuloBD.qSS, sql, 'o',
        'Consulta imp1 e imp2 de tabla articulo');
      if ModuloBD.qSS.RecordCount <> 0 then
      begin
        try
          cant := StrToFloat(SgIngredientes.Cells[2, SgIngredientes.Row]);
        except
          cant := 0;
        end;

        try
          punit := StrToFloat(SgIngredientes.Cells[3, SgIngredientes.Row]);
        except
          punit := 0;
        end;

        try
          Desc := StrToFloat(SgIngredientes.Cells[7, SgIngredientes.Row]);
        except
          Desc := 0;
        end;

        Imp1 := ModuloBD.qSS.fieldbyname('impuesto1').AsFloat / 100;
        Imp1b := Imp1;
        Imp2 := ModuloBD.qSS.fieldbyname('impuesto2').AsFloat / 100;
        reduce := ModuloBD.qSS.fieldbyname('reduce_imp').AsInteger;

        SgIngredientes.Cells[9, SgIngredientes.Row] :=
          Format('%12.2f',
          [((((cant * punit) + StrToFloat(SgIngredientes.Cells[12,
          SgIngredientes.Row]) + StrToFloat(SgIngredientes.Cells[8,
          SgIngredientes.Row])) - Desc) * Imp1)]);

        if (Reduce_Carnes.Checked) and (reduce = 1) or (reduce_Imp.Checked) and
          (reduce > 0) or (Reduce_Harina.Checked) and (reduce = 2) then
          SgIngredientes.Cells[10, SgIngredientes.Row] := '0.00'
        else
          SgIngredientes.Cells[10, SgIngredientes.Row] :=
            Format('%12.2f', [(((cant * punit) - Desc) * Imp2)]);

        sumaImp1 := sumaImp1 +
          (((cant * punit) - Desc + StrToFloat(SgIngredientes.Cells[8,
          SgIngredientes.Row])) * Imp1);
        sumaImp2 := sumaImp2 + (((cant * punit) - Desc) * Imp2);
      end;
    end;

    // subT.Caption:=Format('%6.2f',[suma-sumaImp1]);
    // sImp1.Caption :=Format('%12.2m',[sumaImp1]);
    // sImp2.Caption :=Format('%12.2m',[sumaImp2]);
    // Total.caption :=Format('%12.2m',[suma]);
  end;

  // AGREGAR NUEVA LINEA
  if SgIngredientes.Col = 12 then
  begin
    if (SgIngredientes.RowCount) = (SgIngredientes.Row + 1) then
    begin
      SgIngredientes.RowCount := SgIngredientes.RowCount + 1;
      SgIngredientes.Col := 0;
      SgIngredientes.Row := SgIngredientes.RowCount - 1;
      SgIngredientes.SetFocus;
      CalcTotales;
      SgIngredientes.Refresh;
      Sw := False;
      // se vuelve a falso esta variable, para evitar no falle el filtro de articulos. 22/04/2008

      if chkActivarCodigoBarra.Checked then
        // Para dejar el FOCO en el text de codigo de barra
        txtCodigo.SetFocus;

      // estudiando comportamiento. comentado para vitar efecto raro en la grilla  - by Alex - 26/11/2007
      // CalcTotales;
      // sgingredientes.Refresh;

      suma := 0;
      Imp1 := 0;
      Imp2 := 0;

      for I := 1 to SgIngredientes.RowCount - 1 do
      begin

        if Trim(SgIngredientes.Cells[9, I]) <> '' then
        begin
          Imp1 := Imp1 + StrToFloat(SgIngredientes.Cells[9, I]);
        end;

        if Trim(SgIngredientes.Cells[10, I]) <> '' then
        begin
          Imp2 := Imp2 + StrToFloat(SgIngredientes.Cells[10, I]);
        end;

        if Trim(SgIngredientes.Cells[13, I]) <> '' then
        begin
          suma := suma + StrToFloat(SgIngredientes.Cells[13, I]);
        end;
      end;

      SubT.Caption := Format('%12.2m', [suma - Imp1 - Imp2]);
      sImp1.Caption := Format('%12.2m', [Imp1]);
      SImp2.Caption := Format('%12.2m', [Imp2]);
      total.Caption := Format('%12.2m', [suma]);
    end;

    // -- hacer que recorra los subtotales y sume en los captions

    suma := 0;
    for I := 1 to SgIngredientes.RowCount do
      if (SgIngredientes.Cells[5, I] <> '') then
        try
          suma := suma + (StrToFloat(SgIngredientes.Cells[5, I]) -
            StrToFloat(SgIngredientes.Cells[7, I]) +
            StrToFloat(SgIngredientes.Cells[8, I]));
        except
        end;

    sumaImp1 := 0;
    for I := 1 to SgIngredientes.RowCount do
      if (SgIngredientes.Cells[9, I] <> '') then
        try
          sumaImp1 := sumaImp1 + StrToFloat(SgIngredientes.Cells[9, I]);
        except
        end;

    sumaImp2 := 0;
    for I := 1 to SgIngredientes.RowCount do
      if (SgIngredientes.Cells[10, I] <> '') then
        try
          sumaImp2 := sumaImp2 + StrToFloat(SgIngredientes.Cells[10, I]);
        except
        end;

    lblT.Caption := Format('%12.2f', [suma]);

    SubT.Caption := Format('%12.2m', [suma]);
    SumaRecargo := 0;
    for I := 1 to SgIngredientes.RowCount do
      if (SgIngredientes.Cells[8, I] <> '') then
        try
          SumaRecargo := SumaRecargo + StrToFloat(SgIngredientes.Cells[8, I]);
        except
        end;
    sumaFlete := 0;
    for I := 1 to SgIngredientes.RowCount do
      if (SgIngredientes.Cells[12, I] <> '') then
        try
          sumaFlete := sumaFlete + StrToFloat(SgIngredientes.Cells[12, I]);
        except
        end;

    sql := 'select iva from conf_sistema';
    PQueryADO(ModuloBD.qSS, sql, 'o', 'Consulta iva de la conf_sistema');
    IvaRecargo := SumaRecargo * (ModuloBD.qSS.fieldbyname('iva').AsFloat / 100);
    sImp1.Caption := Format('%12.2m', [sumaImp1]);
    TFlete.Caption := Format('%12.2m', [sumaFlete]);
    SImp2.Caption := Format('%12.2m', [sumaImp2]);
    total.Caption := Format('%12.2m', [suma + sumaImp1 + sumaImp2 + sumaFlete]);

  end;

end;

procedure TFrmNFacturaSG.SgIngredientesRowMoved(Sender: TObject;
  FromIndex, ToIndex: integer);
begin
  SgIngredientes.Cells[5, SgIngredientes.Row] :=
    Format('%12.2f', [StrToFloat(SgIngredientes.Cells[2, SgIngredientes.Row]) *
    StrToFloat(SgIngredientes.Cells[3, SgIngredientes.Row])]);
end;

// ***********************************************************************************************//
procedure TFrmNFacturaSG.optNingunoClick(Sender: TObject);
var
  I: integer;
  sql: string;
  cant, punit, Desc, sumaImp1, sumaImp2, suma, Flete2: real;
begin
  txtDescuentoTotal.Enabled := False;
  txtDescuentoTotal.Color := clBtnFace;
  txtPesosTotal.Enabled := False;
  txtPesosTotal.Color := clBtnFace;
  txtDescuentoTotal.Text := '';
  txtPesosTotal.Text := '';

  for I := 1 to SgIngredientes.RowCount - 1 do
  begin
    if SgIngredientes.Cells[0, I] <> '' then
    begin
      SgIngredientes.Cells[6, I] := '0.00';
      SgIngredientes.Cells[7, I] := '0.00';
      // sgingredientes.Cells[11,i]:='0.00';
      SgIngredientes.Cells[13, I] := '0.00';
    end;
  end;

  // ********************* COLOCAR IMPUESTOS Y TOTAL

  for I := 1 to SgIngredientes.RowCount do
  begin
    if (SgIngredientes.Cells[0, I] <> '') then
    begin
      sql := 'select impuesto1,impuesto2 from articulo where id_articulo=''' +
        Trim(SgIngredientes.Cells[0, I]) + '''';
      PQueryADO(ModuloBD.qSS, sql, 'o',
        'Consulta imp1 e imp2 de tabla articulo');
      if ModuloBD.qSS.RecordCount <> 0 then
      begin
        try
          cant := StrToFloat(SgIngredientes.Cells[2, I]);
        except
          cant := 0;
        end;

        try
          punit := StrToFloat(SgIngredientes.Cells[3, I]);
        except
          punit := 0;
        end;

        try
          if SgIngredientes.Cells[7, I] = '' then
            // VALIDACION PARA EVITAR FLOATING POINT - BY ALEX
            Desc := 0
          else
            Desc := StrToFloat(SgIngredientes.Cells[7, I]);
        except
          Desc := 0;
        end;

        Imp1 := ModuloBD.qSS.fieldbyname('impuesto1').AsFloat / 100;
        Imp2 := ModuloBD.qSS.fieldbyname('impuesto2').AsFloat / 100;
        sumaImp1 := 0;
        sumaImp2 := 0;
        try
          if SgIngredientes.Cells[8, I] = '' then
            // VALIDACION PARA EVITAR EL FLOATING POINT - BY ALEX
            sumaImp1 := sumaImp1 +
              ((cant * punit) - Desc + StrToFloat(SgIngredientes.Cells[12, I]))
          else
            sumaImp1 := sumaImp1 +
              (((cant * punit) - Desc + StrToFloat(SgIngredientes.Cells[8, I]) +
              StrToFloat(SgIngredientes.Cells[12, I])) * Imp1);
          // LINEA ORIGINAL
        except
        end;

        try
          sumaImp2 := sumaImp2 + (((cant * punit) - Desc) * Imp2);
        except
        end;

        SgIngredientes.Cells[9, I] := Format('%12.2f', [sumaImp1]);
        SgIngredientes.Cells[10, I] := Format('%12.2f', [sumaImp2]);

      end;
    end;
    Application.ProcessMessages;
  end;
  // ********************** COLOCAR SUBTOTAL
  suma := 0;
  for I := 1 to SgIngredientes.RowCount do
    if (SgIngredientes.Cells[5, I] <> '') then
      try
        suma := suma + (StrToFloat(SgIngredientes.Cells[5, I]) -
          StrToFloat(SgIngredientes.Cells[7, I])) +
          StrToFloat(SgIngredientes.Cells[8, I]);
      except
      end;

  sumaImp1 := 0;
  for I := 1 to SgIngredientes.RowCount do
    if (SgIngredientes.Cells[9, I] <> '') then
      try
        sumaImp1 := sumaImp1 + StrToFloat(SgIngredientes.Cells[9, I]);
      except
      end;

  sumaImp2 := 0;
  for I := 1 to SgIngredientes.RowCount do
    if (SgIngredientes.Cells[10, I] <> '') then
      try
        sumaImp2 := sumaImp2 + StrToFloat(SgIngredientes.Cells[10, I]);
      except
      end;

  Flete2 := 0;
  for I := 1 to SgIngredientes.RowCount do
    if (SgIngredientes.Cells[10, I] <> '') then
      try
        Flete2 := Flete2 + StrToFloat(SgIngredientes.Cells[12, I]);
      except
      end;

  // SUBTOTAL
  for I := 1 to SgIngredientes.RowCount - 1 do
    if (SgIngredientes.Cells[5, I] <> '') and (SgIngredientes.Cells[7, I] <> '')
      and (SgIngredientes.Cells[8, I] <> '') and
      (SgIngredientes.Cells[9, I] <> '') and (SgIngredientes.Cells[10, I] <> '')
    then
      SgIngredientes.Cells[13, I] :=
        Format('%12.2f', [StrToFloat(SgIngredientes.Cells[5, I]) -
        StrToFloat(SgIngredientes.Cells[7, I]) + StrToFloat(SgIngredientes.Cells
        [8, I]) + StrToFloat(SgIngredientes.Cells[9, I]) +
        StrToFloat(SgIngredientes.Cells[10, I])]);
  // +StrToFloat(sgingredientes.Cells[12,i])]);

  lblT.Caption := Format('%12.2f', [suma]);

  SubT.Caption := Format('%12.2m', [suma]);
  sImp1.Caption := Format('%12.2m', [sumaImp1]);
  SImp2.Caption := Format('%12.2m', [sumaImp2]);
  TFlete.Caption := Format('%12.2m', [Flete2]);
  total.Caption := Format('%12.2m', [suma + sumaImp1 + sumaImp2]);

  SgIngredientes.Refresh;
  CalcTotales;

end;
// *******************************************************************************************

Procedure TFrmNFacturaSG.RecalculaArtGenerico(Const Id_Art_Hijo: string;
  Id_Art_Padre: string);
var
  s, Cant_a_Transferir, id_bodega_Tmp, squery, Costo_ArtAnt: string;
  Costo_Art, Saldo_Art, Saldo_en_bodegas, Stock_ArtAnt: string;
  PUnitCompra, En_stock, Nombre_Bodega, Id_Bodega_Compra: string;
  id_mov: integer;
begin
  // ----
  // Creando el ID_MOV en MovArt
  // ------------------------------------------------
  FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
  s := 'insert into movart (tipo,fecha,descripcion) values (' + '29,'
  // Transformación de Articulo Generico
    + '''' + DateToStr(Date) + ''',' + '''Traspaso de A.Hijo Fact#' +
    Factura.Text + 'A.Padre ' + Id_Art_Padre + ''')';
  PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

  s := 'SELECT @@IDENTITY AS ultimo';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');
  id_mov := ModuloBD.qSS.fieldbyname('ultimo').AsInteger;
  // ------------------------------------------------

  s := 'select id_bodega, cantidad from stock_bodega where id_articulo = ' +
    Id_Art_Hijo + ' and cantidad > 0';
  PQueryADO(ModuloBD.qSS, s, 'o', 'buscando bodegas donde este el art. hijo');
  while not ModuloBD.qSS.Eof do
  begin
    Cant_a_Transferir := ModuloBD.qSS.fieldbyname('cantidad').AsString;
    id_bodega_Tmp := ModuloBD.qSS.fieldbyname('id_bodega').AsString;

    // Nombre Bodega Tmp
    s := 'select nombre from bodega where id_bodega = ' + id_bodega_Tmp;
    PQueryADO(ModuloBD.qSS3, s, 'o', 'Nombre Bodega');
    Nombre_Bodega := ModuloBD.qSS3.fieldbyname('nombre').AsString;

    // Calculos Art.Hijo
    // Costo_Articulo
    squery := 'select max(id_mov) as maximo from detmovart where id_articulo='''
      + Id_Art_Hijo + '''';
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    If Trim(ModuloBD.qSS3.fieldbyname('maximo').AsString) <> '' then
    begin
      squery := 'select CostoUnit from detmovart where id_mov=''' +
        Trim(ModuloBD.qSS3.fieldbyname('maximo').AsString) +
        ''' and id_articulo = ''' + Id_Art_Hijo + '''';
      PQueryADO(ModuloBD.qSS3, squery, 'o',
        'Edición Artículo:seleccionando max secuencia');
      if (ModuloBD.qSS3.fieldbyname('CostoUnit').AsFloat <> 0) then
        Costo_Art := ModuloBD.qSS3.fieldbyname('CostoUnit').AsString
      else
        Costo_Art := '0';
    end
    else
    begin
      Costo_Art := '0';
    end;
    // Saldo_actual en bodega
    Saldo_Art := '0';
    squery := 'select cantidad as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Hijo + ' and id_bodega=' + id_bodega_Tmp;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_Art := ModuloBD.qSS3.fieldbyname('saldo').AsString
    else
      Saldo_Art := '0';

    // Saldo total en bodegas
    squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Hijo;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_en_bodegas := ModuloBD.qSS3.fieldbyname('saldo').AsString
    else
      Saldo_en_bodegas := '0';

    // variables para DetMovArt
    Stock_ArtAnt := Saldo_Art;
    Saldo_Art := FloatToStr
      ((StrToFloat(Saldo_Art) - StrToFloat(Cant_a_Transferir)));
    Costo_ArtAnt := Costo_Art;
    PUnitCompra := Costo_Art;
    En_stock := FloatToStr(StrToFloat(Saldo_en_bodegas) -
      StrToFloat(Stock_ArtAnt));

    // Inserto en DetMovArt - Art.Hijo (-)
    squery := 'insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,'
      + 'enstock,id_bodega,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,'
      + 'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino)' +
      ' values (' + IntToStr(id_mov) + ',' + '29,'
    // Transformación de Articulo Generico
      + IntToStr(id_mov) + ',' + Id_Art_Hijo + ',' + PUnitCompra + ',' +
      Cant_a_Transferir + ',' + En_stock + ',' // enstock
      + id_bodega_Tmp + ',' + id_bodega_Tmp + ',' + id_bodega_Tmp + ',' + '-1,'
      + Saldo_Art + ',' + '0,' // DEBE
      + Cant_a_Transferir + ',' // HABER
      + Format('%12.2f', [StrToFloat(Saldo_Art) * StrToFloat(Costo_Art)]) + ','
      + Format('%12.2f', [StrToFloat(Costo_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Stock_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Costo_Art)]) + ',1,"TRANSF.ART.GENERICO",'''
      + Nombre_Bodega + ''')';
    PQueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');
    // Fin DetMovArt

    // Actualizamos Stock en Stock_bodega del Art.Hijo
    s := 'update stock_bodega set cantidad = ' + Saldo_Art +
      ', subida_cloud=0 where id_articulo = ' + Id_Art_Hijo +
      ' and id_bodega = ' + id_bodega_Tmp;
    PQueryADO(ModuloBD.qSS3, s, 'e',
      'updateando los stock bodega del articulo hijo');

    // -------------------------------------------------------------------------------

    // Calculos Art.Padre
    // updateo los stock bodega del Art.Padre
    s := 'select id_bodega from articulo where id_articulo = ' + Id_Art_Padre;
    PQueryADO(ModuloBD.qSS3, s, 'o', 'buscando bodega compra articulo padre');
    Id_Bodega_Compra := ModuloBD.qSS3.fieldbyname('id_bodega').AsString;
    // Bodega compra Art.Padre

    // Nombre Bodega Compra
    s := 'select nombre from bodega where id_bodega = ' + Id_Bodega_Compra;
    PQueryADO(ModuloBD.qSS3, s, 'o', 'Nombre Bodega');
    Nombre_Bodega := ModuloBD.qSS3.fieldbyname('nombre').AsString;

    // Costo_Articulo
    squery := 'select max(id_mov) as maximo from detmovart where id_articulo='''
      + Id_Art_Padre + '''';
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    If Trim(ModuloBD.qSS3.fieldbyname('maximo').AsString) <> '' then
    begin
      squery := 'select CostoUnit from detmovart where id_mov=''' +
        Trim(ModuloBD.qSS3.fieldbyname('maximo').AsString) +
        ''' and id_articulo = ''' + Id_Art_Padre + '''';
      PQueryADO(ModuloBD.qSS3, squery, 'o',
        'Edición Artículo:seleccionando max secuencia');
      if (ModuloBD.qSS3.fieldbyname('CostoUnit').AsFloat <> 0) then
        Costo_Art := ModuloBD.qSS3.fieldbyname('CostoUnit').AsString
      else
        Costo_Art := '0';
    end
    else
    begin
      Costo_Art := '0';
    end;
    // Saldo_actual en bodega
    Saldo_Art := '0';
    squery := 'select cantidad as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Padre + ' and id_bodega=' + Id_Bodega_Compra;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_Art := ModuloBD.qSS3.fieldbyname('saldo').AsString
    else
      Saldo_Art := '0';

    // Saldo total en bodegas
    squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Padre;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_en_bodegas := ModuloBD.qSS3.fieldbyname('saldo').AsString
    else
      Saldo_en_bodegas := '0';

    // variables para DetMovArt
    Stock_ArtAnt := Saldo_Art;
    Saldo_Art := FloatToStr
      ((StrToFloat(Saldo_Art) + StrToFloat(Cant_a_Transferir)));
    Costo_ArtAnt := Costo_Art;
    PUnitCompra := Costo_Art;
    En_stock := FloatToStr(StrToFloat(Saldo_en_bodegas) +
      StrToFloat(Cant_a_Transferir));

    // Inserto en DetMovArt - Art.Padre (+)
    squery := 'insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,'
      + 'enstock,id_bodega,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,'
      + 'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino)' +
      ' values (' + IntToStr(id_mov) + ',' + '29,'
    // Transformación de Articulo Generico
      + IntToStr(id_mov) + ',' + Id_Art_Padre + ',' + PUnitCompra + ',' +
      Cant_a_Transferir + ',' + En_stock + ',' // enstock
      + Id_Bodega_Compra + ',' + Id_Bodega_Compra + ',' + Id_Bodega_Compra + ','
      + '1,' + Saldo_Art + ',' + Cant_a_Transferir + ',' // DEBE
      + '0,' // HABER
      + Format('%12.2f', [StrToFloat(Saldo_Art) * StrToFloat(Costo_Art)]) + ','
      + Format('%12.2f', [StrToFloat(Costo_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Stock_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Costo_Art)]) + ',1,"TRANSF.ART.GENERICO",'''
      + Nombre_Bodega + ''')';
    PQueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');
    // Fin DetMovArt

    // Actualizamos los Stock en Art.Padre
    s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad + ' +
      Cant_a_Transferir + ' where id_articulo = ' + Id_Art_Padre +
      ' and id_bodega = ' + Id_Bodega_Compra;
    PQueryADO(ModuloBD.qSS3, s, 'e', 'actualizando bodega compra Art.Padre');

    ModuloBD.qSS.Next;
  end;

  // ----
end;

procedure TFrmNFacturaSG.rec_ilaExit(Sender: TObject);
var
  diferencia: real;
begin
  diferencia := StrToFloat(xx_ila.Caption) - StrToFloat(rec_ila.Text);

  if diferencia < 0 then
    diferencia := diferencia * -1;

  if diferencia > 100 then
  begin
    showmessage('La difrencia es superior a 100');
    Button3.Enabled := False;
    exit;
  end;

end;

procedure TFrmNFacturaSG.rec_ilaKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8)]) then
    Key := chr(0);
end;

procedure TFrmNFacturaSG.rec_ivaExit(Sender: TObject);
var
  diferencia: real;
begin
  diferencia := StrToFloat(xx_iva.Caption) - StrToFloat(rec_iva.Text);

  if diferencia < 0 then
    diferencia := diferencia * -1;

  if diferencia > 100 then
  begin
    showmessage('La difrencia es superior a 100');
    Button3.Enabled := False;
    exit;
  end;

end;

procedure TFrmNFacturaSG.rec_ivaKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8)]) then
    Key := chr(0);
end;

procedure TFrmNFacturaSG.rec_netoExit(Sender: TObject);
var
  diferencia: real;
begin
  diferencia := StrToFloat(xx_neto.Caption) - StrToFloat(rec_neto.Text);

  if diferencia < 0 then
    diferencia := diferencia * -1;

  if diferencia > 100 then
  begin
    showmessage('La difrencia es superior a 100');
    Button3.Enabled := False;
    exit;
  end;
end;

procedure TFrmNFacturaSG.rec_netoKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8)]) then
    Key := chr(0);
end;

procedure TFrmNFacturaSG.rec_totalExit(Sender: TObject);
var
  diferencia: real;
begin
  diferencia := StrToFloat(xx_total.Caption) - StrToFloat(rec_total.Text);

  if diferencia < 0 then
    diferencia := diferencia * -1;

  if diferencia > 100 then
  begin
    showmessage('La difrencia es superior a 100');
    Button3.Enabled := False;
    exit;
  end;

end;

procedure TFrmNFacturaSG.rec_totalKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8)]) then
    Key := chr(0);
end;

procedure TFrmNFacturaSG.Reduce_CarnesClick(Sender: TObject);
begin
  if (Reduce_Carnes.Checked) then
  begin
    reduce_ninguno.Checked := False;
    reduce_Imp.Checked := False;
    Reduce_Harina.Checked := False;
    opcion_reduce := 1;
  end;
  Tabula;
  CalcTotales;
end;

procedure TFrmNFacturaSG.Reduce_HarinaClick(Sender: TObject);
begin
  if (Reduce_Harina.Checked) then
  begin
    reduce_ninguno.Checked := False;
    Reduce_Carnes.Checked := False;
    reduce_Imp.Checked := False;
    opcion_reduce := 2;
  end;
  Tabula;
  CalcTotales;
end;

procedure TFrmNFacturaSG.reduce_ImpClick(Sender: TObject);
begin
  if (reduce_Imp.Checked) then
  begin
    reduce_ninguno.Checked := False;
    Reduce_Carnes.Checked := False;
    Reduce_Harina.Checked := False;
    opcion_reduce := 3;
  end;
  Tabula;
  CalcTotales;
end;

procedure TFrmNFacturaSG.reduce_ningunoClick(Sender: TObject);
begin
  if (reduce_ninguno.Checked) then
  begin
    reduce_Imp.Checked := False;
    Reduce_Harina.Checked := False;
    Reduce_Carnes.Checked := False;
    opcion_reduce := 0;
  end;
  Tabula;
  CalcTotales;
end;

// ******************************************************************************************//
procedure TFrmNFacturaSG.AceptarClick(Sender: TObject);
var
  id_mov, I, code, k, id_factura, reduce_factura: integer;
  TSaldoartAnt, TSaldoart, enstock, SaldoArt, CostoArt, CostoArtant,
    STockArtAnt, PUnitCompra, cant_articulo, total1, j, l: real;
  vBDestino, id_centroingreso, squery, coma, id_bodega, invxcompra, id_operador,
    unidad, s: string;
  Impuesto1, Impuesto2, NuevaCantidad: real;
  vimp1, vimp2, Impu1, Impu2, vaimp1, vaimp2: real;
  aux_id, aux_art, aux_precio, aux_imp1, aux_imp2, aux_cant: string;
  DescuentoPorcentaje, DescuentoPesos, RecargoPorcentaje, RecargoPesos,
    FleteTotal: string;
  Desc, reca, ID_FacturaTxt: string;
  precioPonderado: real;
  var1, IncGrilla: integer;
  var2, var3, var4: real;
  aux3, aux4, aux2: real;
  copiaaux3, Imp1, Imp2, inv_x_compra, precio_ajuste: real;
  aux, bod_origen, bod_destino, valor1, valor2, bo, bd,
    Id_Bodega_Compra: string;
  editada, EditadaXDid: Boolean;
  id_mov_modificado, id_articulo_eliminado, id_articulo_modificado: integer;
  cpp_anterior, precio_unit, cantidad_eliminada, Saldo_en_bodega, total_dma,
    stock_ant: real;
  bodega_origen, bodega_destino, movimiento, id_centro_ingreso: integer;
  nueva_cantidad, debe, haber, costo_art_ant, costo_art_nuevo, Costo_Art,
    cantidad_anterior: real;
  cantidad_articulo: real;
  fila: integer;
  id1, id2, Id_Articulo_Padre, id_clasificacion, observacion_factura,
    ID_ORDEN: string;
  Fila_Nueva, sqlOK, InserteEliminacion: Boolean;
  id_turno, Id_MovEdicion, IdMovFactura, IdArtModificado: integer;
  CantDidArt, TotalDid: real;
  IdLocal, IdDid: string;
  Valor, vSubtotal, porcent_descto, validomonto: real;
  sg: TStringList;
  WS_EstadoFactura, Ws_Did: webServicePortType;
  RespDid, DetalleDid, NombreLocal, RutLocal, IdOrden: String;
  KeyLocal: integer;
  totalc: string;

  // Integracion softland
  softland: string;
  moneda, Titulos, MaxPeriodo, NomLocal, linea, id_factura_WS: string;
  neto, total_factura, recude_factura: integer;
  recargo: integer;
  impuesto_detalle, impuesto_detalle2: integer;
  cantidad_detalle, precio_detalle: real;
  total_detalle, ValorFlete, CPPflete: real;
  json1, llave_cierre, llave_apertura: string;
  factura_compra, opcion_documento, opcion_detalle: string;
  Direccion, IdCliente: string;
  Nombre: string;
  json: TextFile;
  NombreLog, estado_envio: String;
  corchete_cierre, corchete_apertura: string;
  html: string;
  LHandler1: TIdSSLIOHandlerSocketOpenSSL;
  StrJson: string;
  jsonToSendWS: TStringStream;
  Impuesto_corregido: double;
  Columnas, JJ: integer;
  Fecha_Venc: Tdate;
  FechaV: String;

  anio, mes, dia, NuevaFecha: string;
  TipoAnio: integer;

begin
  Columnas := 12;

  for I := 1 to SgIngredientes.RowCount - 1 do
  begin
    for JJ := 1 to Columnas - 1 do
    begin
      if (SgIngredientes.Cells[0, I] <> '') and
        (SgIngredientes.Cells[JJ, I] = '') or (SgIngredientes.Cells[1, I] <> '')
        and (SgIngredientes.Cells[JJ, I] = '') then
      Begin
        Application.Title := 'Aviso';
        SgIngredientes.Cells[2, I];
        SgIngredientes.SetFocus;
        showmessage('Existe un error en el cálculo, para el' + chr(13) +
          'Artículo ' + SgIngredientes.Cells[1, I]);
        exit;
      End;

    end;
  end;

  for I := 1 to SgIngredientes.RowCount - 1 do
  Begin
    if (SgIngredientes.Cells[0, I] <> '') and (SgIngredientes.Cells[1, I] <> '')
    then
    begin
      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
      FormatSettings.DateSeparator := '-';
      if USA_FECHA_VENCIMIENTO then
      begin
        Try
          {
            Validar el campo fecha, en un formato valido
            aaaa-mm-dd

            14/10/2020
            by A.N.
          }
          anio := Copy(SgIngredientes.Rows[I].strings[14], 7, 4);
          mes := Copy(SgIngredientes.Rows[I].strings[14], 4, 2);
          dia := Copy(SgIngredientes.Rows[I].strings[14], 1, 2);

          fecha_valida.Date := StrToDate(anio + '-' + mes + '-' + dia);
          SgIngredientes.Rows[I].strings[14] := Fechabd(fecha_valida.Date);
        Except
          Begin
            s := 'select DIAS_VENCIMIENTO from articulo where id_articulo=' +
              SgIngredientes.Rows[I].strings[0];
            ModuloBD.qSS_Qlee1.close;
            ModuloBD.qSS_Qlee1.sql.Clear;
            ModuloBD.qSS_Qlee1.sql.Add(s);
            ModuloBD.qSS_Qlee1.open;
            SgIngredientes.Rows[I].strings[14] :=
              DateToStr(Date() + ModuloBD.qSS_Qlee1.fieldbyname
              ('DIAS_VENCIMIENTO').AsInteger);
          End;
        End;
      end;
    end;
  End;

  if USA_PAUSA_INVENTARIO then
  Begin

    s := 'select cierre_iniciado from conf_sistema';
    ModuloBD.qSS_Qtransformacion.close;
    ModuloBD.qSS_Qtransformacion.sql.Clear;
    ModuloBD.qSS_Qtransformacion.sql.Add(s);
    ModuloBD.qSS_Qtransformacion.open;

    if ModuloBD.qSS_Qtransformacion.fieldbyname('cierre_iniciado').AsInteger = 1
    then
    begin
      Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
      UFrmAlertaInvPausado.ShowModal;
      UFrmAlertaInvPausado.Destroy;
      exit;
    end;

  End;

  /// ///Variables Softland

  if (USA_WS_SOFTLAND = True) then
    recalcula := True;

  linea := '';
  llave_apertura := '{';
  llave_cierre := '},';
  corchete_apertura := '[';
  corchete_cierre := ']';
  TabulaOC;
  Tabula;

  // BY HSB
  CalcTotales;

  Aceptar.Enabled := False;
  sqlOK := True;
  {
    PQueryADO(ModuloBD.qSS_Q1,'begin','e','transac guia'); //---------alejandra commit
  }

  Sw2 := False; // SW PARA INSERTAR NEGATIVOS

  // BY HSB
  if pase = False then
  begin
    CalcTotales;
  end;

  Application.ProcessMessages;

  totalc := StringReplace(total.Caption, ' ', '', [rfReplaceAll]);
  totalc := StringReplace(totalc, ',', '.', [rfReplaceAll]);
  Application.Title := 'Aviso';
  if recalcula = False then
  begin
    if MessageDlg('EL TOTAL DEL DOCUMENTO ES ' + '$ ' + totalc + '' + #13 + #13
      + '¿ESTÁ CORRECTO?', mtCustom, [mbYes, mbNo], 0) = mrNo then
    begin
      Aceptar.Enabled := True;
      {
        Aqui se debe re-formatear la columna 14 de la fecha de vencimiento de la grilla

        14/10/2020
        by A.N.
      }
      if USA_FECHA_VENCIMIENTO then
        for I := 1 to SgIngredientes.RowCount - 1 do
          if (SgIngredientes.Cells[0, I] <> '') and
            (SgIngredientes.Cells[1, I] <> '') then
          begin
            anio := Copy(SgIngredientes.Rows[I].strings[14], 1, 4);
            mes := Copy(SgIngredientes.Rows[I].strings[14], 6, 2);
            dia := Copy(SgIngredientes.Rows[I].strings[14], 9, 2);

            SgIngredientes.Rows[I].strings[14] := dia + '-' + mes + '-' + anio;
          end;

      exit;
    end;
  end;

  {
    ///// VALIDANDO ACCESO /////////
    ModuloBD.qSS_QShowFactura.Close;
    ModuloBD.qSS_QShowFactura.SQL.Clear;
    ModuloBD.qSS_QShowFactura.SQL.Add('SHOW OPEN TABLES WHERE In_use > 0 like ''guia'';');
    ModuloBD.qSS_QShowFactura.open;


    if (ModuloBD.qSS_QShowFactura.FieldByName('in_use').AsString='1') and (ModuloBD.qSS_QShowFactura.FieldByName('database').AsString='bdpos') then
    begin
    panel1.Visible:=True;
    sleep (5000);
    panel1.Visible:=False;
    ModuloBD.qSS_QlockFactura.Close;
    ModuloBD.qSS_QlockFactura.SQL.Clear;
    ModuloBD.qSS_QlockFactura.SQL.Add('unlock tables;');
    ModuloBD.qSS_QlockFactura.ExecSQL;
    Aceptar.Click;
    end
    else
    begin
    ModuloBD.qSS_QlockFactura.Close;
    ModuloBD.qSS_QlockFactura.SQL.Clear;
    ModuloBD.qSS_QlockFactura.SQL.Add('lock tables guia write;');
    ModuloBD.qSS_QlockFactura.ExecSQL;
    end;

    sleep (5022);
    ModuloBD.qSS_QlockFactura.Close;
    ModuloBD.qSS_QlockFactura.SQL.Clear;
    ModuloBD.qSS_QlockFactura.SQL.Add('unlock tables;');
    ModuloBD.qSS_QlockFactura.ExecSQL;
    /////////////////////////////////////////////////////
  }

  observacion_factura := 'SIN GUIA';

  // Limpia los caption
  SubT.Caption := StringReplace(SubT.Caption, ',', '', [rfReplaceAll]);
  SubT.Caption := StringReplace(SubT.Caption, '$', '', [rfReplaceAll]);
  SubT.Caption := Trim(SubT.Caption);

  sImp1.Caption := StringReplace(sImp1.Caption, ',', '', [rfReplaceAll]);
  sImp1.Caption := StringReplace(sImp1.Caption, '$', '', [rfReplaceAll]);
  sImp1.Caption := Trim(sImp1.Caption);

  SImp2.Caption := StringReplace(SImp2.Caption, ',', '', [rfReplaceAll]);
  SImp2.Caption := StringReplace(SImp2.Caption, '$', '', [rfReplaceAll]);
  SImp2.Caption := Trim(SImp2.Caption);

  total.Caption := StringReplace(total.Caption, ',', '', [rfReplaceAll]);
  total.Caption := StringReplace(total.Caption, '$', '', [rfReplaceAll]);
  total.Caption := Trim(total.Caption);

  TFlete.Caption := StringReplace(TFlete.Caption, ',', '', [rfReplaceAll]);
  TFlete.Caption := StringReplace(TFlete.Caption, '$', '', [rfReplaceAll]);
  TFlete.Caption := Trim(TFlete.Caption);
  // ------------------

  if (recalcula = True) and (pase = False) then
  begin
    if MessageDlg('EL ACTUAL DOCUMENTO ESTA VALORIZADO EN:' + #13#13 +
      'Neto  $  ' + SubT.Caption + #13 + 'I.V.A $  ' + sImp1.Caption + #13 +
      'I.L.A $  ' + SImp2.Caption + #13 + 'Total $  ' + total.Caption +
      #13#13' ¿ESTA CORRECTO?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
    begin
      Aceptar.Enabled := True;
      xx_iva.Caption := sImp1.Caption;
      xx_neto.Caption := SubT.Caption;
      xx_ila.Caption := SImp2.Caption;
      xx_total.Caption := total.Caption;

      for I := 1 to SgIngredientes.RowCount do
      begin
        if (SgIngredientes.Cells[0, I] <> '') then
        begin
          recalculo.Canvas.Brush.Color := $00940A4B;
          recalculo.Repaint;
          recalculo.Cells[0, I] := SgIngredientes.Cells[0, I];
          recalculo.Cells[1, I] := SgIngredientes.Cells[1, I];
          recalculo.Cells[2, I] := SgIngredientes.Cells[2, I];
          recalculo.Cells[3, I] := SgIngredientes.Cells[3, I];
          recalculo.Cells[4, I] := SgIngredientes.Cells[4, I];
          recalculo.Cells[5, I] := SgIngredientes.Cells[5, I];
          recalculo.Cells[6, I] := SgIngredientes.Cells[6, I];
          recalculo.Cells[7, I] := SgIngredientes.Cells[7, I];
          recalculo.Cells[8, I] := SgIngredientes.Cells[8, I];
          recalculo.Cells[9, I] := SgIngredientes.Cells[9, I];
          recalculo.Cells[10, I] := SgIngredientes.Cells[10, I];
          recalculo.Cells[11, I] := SgIngredientes.Cells[11, I];
        end;
        recalculo.RowCount := recalculo.RowCount + 1;
      end;

      Panel2.Visible := True;
      exit;
    end;
  end;

  try
    validomonto := StrToFloat(total.Caption);
  Except
    showmessage('Error en el descuento');
    Aceptar.Enabled := True;
    exit;
  end;

  if FrmMFactura.marca.Text = '3' then
  begin
    IncGrilla := 1;
    while IncGrilla < SgIngredientes.RowCount do
    begin
      if SgIngredientes.Cells[0, IncGrilla] <> '' then
      begin
        s := 'update detalle_orden set estado=1,nfactura=''' + Factura.Text +
          ''',id_proveedor=' + CodProv.Text + ' where id_orden = ' +
          vengo_deOC.Caption + ' and id_articulo=' + SgIngredientes.Cells
          [0, IncGrilla];
        ModuloBD.qSS_Qlee1.close;
        ModuloBD.qSS_Qlee1.sql.Clear;
        ModuloBD.qSS_Qlee1.sql.Add(s);
        ModuloBD.qSS_Qlee1.ExecSQL;

        try

          if FrmFacturaconOC.CheckBox1.Checked = False then
          begin
            s := 'update orden set factura=''S'',id_proveedor=' + CodProv.Text +
              ' where id_orden = ' + vengo_deOC.Caption;
            ModuloBD.qSS_Qlee1.close;
            ModuloBD.qSS_Qlee1.sql.Clear;
            ModuloBD.qSS_Qlee1.sql.Add(s);
            ModuloBD.qSS_Qlee1.ExecSQL;
          end;
        except

        end;

      end;
      IncGrilla := IncGrilla + 1;
    end;

    s := 'select * from detalle_orden where id_orden = ' + vengo_deOC.Caption +
      ' and nfactura is null';
    ModuloBD.qSS_Qlee1.close;
    ModuloBD.qSS_Qlee1.sql.Clear;
    ModuloBD.qSS_Qlee1.sql.Add(s);
    ModuloBD.qSS_Qlee1.open;

    if ModuloBD.qSS_Qlee1.RecordCount = 0 then
    begin
      s := 'update orden set factura=''S'',id_proveedor=' + CodProv.Text +
        ' where id_orden = ' + vengo_deOC.Caption;
      ModuloBD.qSS_Qlee1.close;
      ModuloBD.qSS_Qlee1.sql.Clear;
      ModuloBD.qSS_Qlee1.sql.Add(s);
      ModuloBD.qSS_Qlee1.ExecSQL;
    end;

    if tipo = 'Editar' then
    Begin
      s := 'update orden set factura = ''S'' where id_orden = ' +
        vengo_deOC.Caption;
      ModuloBD.qSS_Qlee1.close;
      ModuloBD.qSS_Qlee1.sql.Clear;
      ModuloBD.qSS_Qlee1.sql.Add(s);
      ModuloBD.qSS_Qlee1.ExecSQL;
      observacion_factura := 'CON OC';
      s := 'update orden set factura = ''S'' where id_orden = ' +
        vengo_deOC.Caption;
      ModuloBD.qSS_Qlee1.close;
      ModuloBD.qSS_Qlee1.sql.Clear;
      ModuloBD.qSS_Qlee1.sql.Add(s);
      Try
        ModuloBD.qSS_Qlee1.ExecSQL;
      Except
        showmessage('Error en la Factura, FALTA LA ORDEN DE COMPRA' + chr(13) +
          'Comuniquese con Soporte Methodo');
        Aceptar.Enabled := True;
        exit;
      end;
    End;
    observacion_factura := 'CON OC';
  end;
  if (reduce_Imp.Checked) then
    reduce_factura := 3;
  if (Reduce_Carnes.Checked) then
    reduce_factura := 1;
  if (Reduce_Harina.Checked) then
    reduce_factura := 2;
  if (reduce_ninguno.Checked) then
    reduce_factura := 0;

  DescuentoPorcentaje := txtDescuentoTotal.Text;
  DescuentoPesos := txtPesosTotal.Text;

  if optPorcentaje.Checked = True then
    RecargoPorcentaje := txtRecargo.Text
  else
    RecargoPorcentaje := '';

  if optPesos.Checked = True then
    RecargoPesos := txtRecargo.Text
  else
    RecargoPesos := '';

  if cbx_clasificacion.Text <> '' then
    id_clasificacion := IntToStr(cbx_clasificacion.KeyValue)
  else
    id_clasificacion := '0';

  // VALIDACIONES
  if Factura.Text <> '' then
  begin
    val(Factura.Text, I, code);
    if code <> 0 then
    begin
      showmessage('Número factura debe ser numérico');
      Factura.SetFocus;
      Aceptar.Enabled := True;
      exit;
    end;
  end;

  if Trim(SgIngredientes.Cells[0, 1]) = '' then
  begin
    showmessage('No se han indicado artículos.');
    Aceptar.Enabled := True;
    exit;
  end;

  for I := 1 to SgIngredientes.RowCount - 1 do
  begin
    if ((SgIngredientes.Rows[I].strings[0] <> '') and
      (SgIngredientes.Rows[I].strings[1] <> '') and
      (SgIngredientes.Rows[I].strings[2] <> '') And
      (SgIngredientes.Rows[I].strings[3] <> '')) and
      ((SgIngredientes.Rows[I].strings[4] <> '') And
      (SgIngredientes.Rows[I].strings[5] <> '') and
      (SgIngredientes.Rows[I].strings[6] <> '') And
      (SgIngredientes.Rows[I].strings[7] <> '')) then
    begin
      val(SgIngredientes.Rows[I].strings[0], l, code);
      if code <> 0 then
      begin
        showmessage('El código debe ser numérico');
        Aceptar.Enabled := True;
        exit;
      end;
    end;
  end;
  for I := 1 to SgIngredientes.RowCount - 1 do
  begin
    if ((SgIngredientes.Rows[I].strings[0] <> '') and
      (SgIngredientes.Rows[I].strings[1] <> '') and
      (SgIngredientes.Rows[I].strings[2] <> '') And
      (SgIngredientes.Rows[I].strings[3] <> '')) and
      ((SgIngredientes.Rows[I].strings[4] <> '') And
      (SgIngredientes.Rows[I].strings[5] <> '') and
      (SgIngredientes.Rows[I].strings[6] <> '') And
      (SgIngredientes.Rows[I].strings[7] <> '')) then
    begin
      val(SgIngredientes.Rows[I].strings[2], l, code);
      if code <> 0 then
      begin
        showmessage('Existe error en Cantidad de Artículo, debe ser numérico');
        Aceptar.Enabled := True;
        exit;
      end;
    end;
  end;

  // Validación para impedir doble entrada de un articulo en la grilla
  for I := 1 to SgIngredientes.RowCount - 1 do
  begin
    if Trim(SgIngredientes.Rows[I].strings[0]) <> '' then
      for fila := I + 1 to SgIngredientes.RowCount - 1 do
      begin
        if Trim(SgIngredientes.Rows[fila].strings[0]) <> '' then
          if (strtoint(SgIngredientes.Rows[I].strings[0])
            = strtoint(SgIngredientes.Rows[fila].strings[0])) then
          begin
            showmessage
              ('Se ha encontrado un error. Existe un articulo que tiene' +
              chr(13) + 'DOBLE entrada en el detalle de la Factura (' +
              SgIngredientes.Rows[I].strings[1] + ')' + chr(13) +
              'Favor corrija el problema.');
            Aceptar.Enabled := True;
            pase := False;
            exit;
          end;
      end;
  end;

  Impu1 := 0;
  Impu2 := 0;

  // *********************************************END VALIDACIONES

  // PARCHE PARA CHEKEAR QUE NO SE HAYA ELIMINADO UNA FILA Y NUEVAMENTE SER INGRESADA.
  RevisaArregloEliminacion;

  // ***EDITAR FACTURA
  if tipo = 'Editar' then
  begin
    // COMPARAR AMBAS GRILLAS
    editada := False;
    EditadaXDid := False;

    { If (SgIngredientes.RowCount)<>(Grilla.RowCount) then begin
      editada:=true
      end
      else begin }

    if impuesto_editado <> reduce_factura then
      editada := True;

    for I := 0 to SgIngredientes.RowCount - 1 do
    begin
      if Trim(SgIngredientes.Cells[0, I]) <> '' then
      begin
        If Trim(SgIngredientes.Cells[0, I]) <> Trim(Grilla.Cells[0, I]) then
          editada := True;
        If Trim(SgIngredientes.Cells[1, I]) <> Trim(Grilla.Cells[1, I]) then
          editada := True;
        If Trim(SgIngredientes.Cells[2, I]) <> Trim(Grilla.Cells[2, I]) then
        begin
          editada := True;
          EditadaXDid := True;
        end;
        If Trim(SgIngredientes.Cells[3, I]) <> Trim(Grilla.Cells[3, I]) then
          editada := True;
        If Trim(SgIngredientes.Cells[5, I]) <> Trim(Grilla.Cells[5, I]) then
          editada := True;
        If Trim(SgIngredientes.Cells[6, I]) <> Trim(Grilla.Cells[6, I]) then
          editada := True;
        If Trim(SgIngredientes.Cells[7, I]) <> Trim(Grilla.Cells[7, I]) then
          editada := True;
      end;
    end;
    // end;

    // Se debe actualizar la Fecha de Vencimiento y el id_clasificacion
    // by Alex 24/06/2008
    // tb se debe actualizar la fecha de ingreso de la factura
    s := 'update factura set Fecha_Vencimiento = ''' + Fechabd(Fecha_Vcmto.Date)
      + ''', ' + 'id_clasificacioncompra = ' + id_clasificacion + ', ' +
      'fecha =''' + Fechabd(Fecha.Date) + ''' where id_factura = ' +
      FrmMFactura.qSS_QOrdenid_factura.AsString;
    ModuloBD.qSS_Qlee1.sql.Clear;
    ModuloBD.qSS_Qlee1.sql.Add(s);
    ModuloBD.qSS_Qlee1.ExecSQL;

    if (editada = False) and (Txt_Estado.Text = '') then
    begin
      close;
      Aceptar.Enabled := True;
      exit;
    end;

    ModuloBD.qSS_Qlee1.sql.Clear;
    ModuloBD.qSS_Qlee1.sql.Add
      ('Select * from detalle_factura where id_factura =' +
      FrmMFactura.qSS_QOrdenid_factura.AsString);
    ModuloBD.qSS_Qlee1.open;
    ModuloBD.qSS_Qlee1.First;
    I := 0;

    while I < ModuloBD.qSS_Qlee1.RecordCount do
    begin
      ModuloBD.qSS_Qguarda1.sql.Clear;
      ModuloBD.qSS_Qguarda1.sql.Add
        ('select invxcompra from conversion_unid where ' + 'id_articulo =' +
        ModuloBD.qSS_Qlee1.fieldbyname('id_Articulo').AsString);
      ModuloBD.qSS_Qguarda1.open;
      invxcompra := ModuloBD.qSS_Qguarda1.fieldbyname('invxcompra').AsString;
      ModuloBD.qSS_Qguarda1.sql.Clear;
      ModuloBD.qSS_Qguarda1.sql.Add('select id_bodega from articulo where ' +
        'id_articulo =' + ModuloBD.qSS_Qlee1.fieldbyname('id_Articulo')
        .AsString);
      ModuloBD.qSS_Qguarda1.open;
      id_bodega := ModuloBD.qSS_Qguarda1.fieldbyname('id_bodega').AsString;
      I := I + 1;
      ModuloBD.qSS_Qlee1.Next;
    end;
  end; // ----------------- FIN EDITAR -------------------------

  total1 := 0;
  coma := Char(39);
  If Factura.Text <= '' then
  begin
    showmessage('N° Factura no válido');
    Factura.SetFocus;
    Aceptar.Enabled := True;
    exit;
  end
  else
  begin
    val(Factura.Text, j, code);
    if code <> 0 then
    begin
      showmessage('N° Factura no válido');
      Factura.SetFocus;
      Aceptar.Enabled := True;
      exit;
    end
  end;

  if Rut.Text <= '' then
  begin
    showmessage('Rut no válido');
    Rut.SetFocus;
    Aceptar.Enabled := True;
    exit;
  end
  else
  begin
    val(Rut.Text, j, code);
    if code <> 0 then
    begin
      showmessage('Rut no válido');
      Rut.SetFocus;
      Aceptar.Enabled := True;
      exit;
    end;
    if Dv.Text <= '' then
    begin
      showmessage('Falta dígito verificador');
      Dv.SetFocus;
      Aceptar.Enabled := True;
      exit;
    end;
  end;

  if vengo_deOC.Caption = 'N' then
    ID_ORDEN := '0'
  else
    ID_ORDEN := vengo_deOC.Caption;

  qSS_Qprov.Filter := 'rut=' + Rut.Text;
  ModuloBD.qSS_Qguarda.close;

  ModuloBD.qSS_Qlee1.sql.Clear;
  ModuloBD.qSS_Qlee1.sql.Add('select * from operador where login =' + #39 +
    mainform.login + #39);
  ModuloBD.qSS_Qlee1.open;
  id_operador := ModuloBD.qSS_Qlee1.fieldbyname('id_operador').AsString;

  // Revisamos si la Factura viene desde el Centralizador via WS
  if (Txt_IdFacturaCentralizador.Text <> '') and (Txt_Estado.Text = 'P') then
  begin
    // Id_local
    s := 'select id_local,nombre,rut from conf_sistema';
    PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando IDLOCAL');
    IdLocal := ModuloBD.qSS.fieldbyname('id_local').AsString;
    NombreLocal := ModuloBD.qSS.fieldbyname('nombre').AsString;
    RutLocal := ModuloBD.qSS.fieldbyname('rut').AsString;

    KeyLocal := NumOrga(UpperCase(IdLocal + NombreLocal + RutLocal));

    if EditadaXDid then
    begin
      // Genero el DID
      s := 'insert into did (id_facturacentralizador,id_factura,fecha) values ('
        + Txt_IdFacturaCentralizador.Text + ',' + txt_idfactura.Text + ',' +
        '''' + Fechabd(Fecha.Date) + ''')';
      PQueryADO(ModuloBD.qSS, s, 'e', 'Generando DID');

      s := 'SELECT @@IDENTITY AS ultimo';
      PQueryADO(ModuloBD.qSS, s, 'o', 'Obteniendo ultimo ID_DID');
      IdDid := ModuloBD.qSS.fieldbyname('ultimo').AsString;

      DetalleDid := '';
      TotalDid := 0;
      for I := 1 to SgIngredientes.RowCount - 1 do
        If (Trim(SgIngredientes.Cells[2, I]) <> Trim(Grilla.Cells[2, I])) and
          (Trim(SgIngredientes.Cells[0, I]) <> '') then
        begin
          CantDidArt := StrToFloat(Grilla.Cells[2, I]) -
            StrToFloat(SgIngredientes.Cells[2, I]);

          TotalDid := TotalDid +
            (CantDidArt * StrToFloat(SgIngredientes.Rows[I].strings[3]));
          // Genero Detalle DID
          s := 'insert into detalle_did (id_did, id_articulo,cantidad,preciounit) values ('
            + IdDid + ',' + SgIngredientes.Rows[I].strings[0] + ',' +
            Format('%12.2f', [CantDidArt]) + ',' + SgIngredientes.Rows[I]
            .strings[3] + ')';
          PQueryADO(ModuloBD.qSS, s, 'e', 'Generando DETALLE_DID');

          DetalleDid := DetalleDid + SgIngredientes.Rows[I].strings[0] + '|' +
            Trim(Format('%12.2f', [CantDidArt])) + '|' + SgIngredientes.Rows[I]
            .strings[3] + '|';

        end;
      DetalleDid := Copy(DetalleDid, 1, Length(DetalleDid) - 1);

      // Llama a WebService RecibeDID
      Ws_Did := GetwebServicePortType();
      RespDid := Ws_Did.RecibeDID(IntToStr(KeyLocal), IdLocal, IdDid,
        txt_idfactura.Text, '0', Fechabd(Fecha.Date), FloatToStr(TotalDid),
        Txt_IdFacturaCentralizador.Text, '0');

      if RespDid = 'NOK' then
        showmessage('No se logro insertar la cabecera del DID en EasyCloud');

      RespDid := Ws_Did.RecibeDetalleDID(IntToStr(KeyLocal), IdLocal, IdDid,
        DetalleDid);

      if RespDid = 'NOK' then
        showmessage('No se logro insertar el detalle del DID en EasyCloud');

      s := 'UPDATE did SET total=' + Format('%12.2f', [TotalDid]) +
        ' WHERE id_did=' + IdDid;
      PQueryADO(ModuloBD.qSS, s, 'e', '');

      // Vuelvo la Grilla de Respaldo (NO EDITADA) a la ORIGINAL.
      for I := 1 to SgIngredientes.RowCount do
        SgIngredientes.Rows[I].Clear;
      SgIngredientes.RowCount := 2;

      s := 'Select * from detalle_factura d, articulo a, conversion_unid c,unidad u'
        + ' where id_factura = ' + txt_idfactura.Text +
        ' and d.id_articulo = a.id_articulo and a.id_articulo= c.id_articulo' +
        '  and c.id_unid_compra = u.id_unidad';
      PQueryADO(ModuloBD.qSS, s, 'o',
        'Reconstruyendo Grilla FacturaCentralizador');

      for I := 1 to ModuloBD.qSS.RecordCount do
      begin
        vSubtotal := ModuloBD.qSS.fieldbyname('precio').AsFloat *
          ModuloBD.qSS.fieldbyname('cantidad').AsFloat;
        vimp1 := ModuloBD.qSS.fieldbyname('Imp1').AsFloat;
        vimp2 := ModuloBD.qSS.fieldbyname('Imp2').AsFloat;
        porcent_descto := (ModuloBD.qSS.fieldbyname('desc_monto').AsFloat * 100)
          / vSubtotal;
        sg := TStringList.Create;
        with sg do
        begin
          Add(ModuloBD.qSS.fieldbyname('id_articulo').AsString);
          Add(ModuloBD.qSS.fieldbyname('nombre').AsString);
          Add(FloatToStr(StrToFloat(ModuloBD.qSS.fieldbyname('Cantidad')
            .AsString)));
          Add(FloatToStr(StrToFloat(ModuloBD.qSS.fieldbyname('Precio')
            .AsString)));
          Add(ModuloBD.qSS.fieldbyname('Abrev').AsString);
          Add(FloatToStr(vSubtotal));
          Add(FloatToStr(porcent_descto));
          Add(FloatToStr(ModuloBD.qSS.fieldbyname('desc_monto').AsFloat));
          Add(FloatToStr(ModuloBD.qSS.fieldbyname('recargo_monto').AsFloat));
          Add(FloatToStr(vimp1));
          Add(FloatToStr(vimp2));
          Add(IntToStr(ModuloBD.qSS_Qlee1.fieldbyname('fleteunit').AsInteger));
          Add(IntToStr(ModuloBD.qSS_Qlee1.fieldbyname('fleteunit').AsInteger *
            ModuloBD.qSS_Qlee1.fieldbyname('Cantidad').AsInteger));
          total1 := (vSubtotal + ModuloBD.qSS.fieldbyname('recargo_monto')
            .AsFloat + vimp1 + vimp2) - ModuloBD.qSS.fieldbyname
            ('desc_monto').AsFloat;
          Add(FloatToStr(total1));
        end;

        SgIngredientes.Rows[I] := sg;
        sg.free;
        SgIngredientes.RowCount := SgIngredientes.RowCount + 1;
        ModuloBD.qSS.Next;
      end;
    end;

    // Actualizo ArtProv
    for I := 1 to SgIngredientes.RowCount - 1 do
      if Trim(SgIngredientes.Cells[0, I]) <> '' then
      begin
        ModuloBD.qSS_Qguarda.close;
        ModuloBD.qSS_Qguarda.sql.Clear;
        ModuloBD.qSS_Qguarda.sql.Add
          ('select * from artprov where id_proveedor = ' + CodProv.Text +
          ' and id_articulo=' + SgIngredientes.Rows[I].strings[0]);
        ModuloBD.qSS_Qguarda.open;
        // EXISTENCIA ARTICULO POR PROVEEDOR
        if ModuloBD.qSS_Qguarda.RecordCount = 0 then
        begin
          ModuloBD.qSS_Qguarda.close;
          ModuloBD.qSS_Qguarda.sql.Clear;
          ModuloBD.qSS_Qguarda.sql.Add
            ('insert into artprov(id_proveedor,id_articulo,precio) values(' +
            CodProv.Text + ',' + SgIngredientes.Rows[I].strings[0] + ',' +
            SgIngredientes.Rows[I].strings[3] + ')');
          ModuloBD.qSS_Qguarda.ExecSQL;
        end
        else
        begin
          s := 'update artprov set precio=' + SgIngredientes.Rows[I].strings[3]
            + ' where id_articulo=' + SgIngredientes.Rows[I].strings[0] +
            ' and ' + ' id_proveedor=' + CodProv.Text;
          PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando PRECIO en ARTPROV');
        end;
      end;

    // Movimiento en Operador Transacción
    id_turno := FnSelectTurno;
    if GetIP(Host, IP, Err) then
      IP := IP
    ELSE
      IP := '';
    s := ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,N_REGISTRO,'
      + 'FECHA,OBSERVACION,HORA,turno,NUMERO_IP) VALUES (' + id_operador + ',' +
      '''' + mainform.login + ''',' + '1,' + '''' + Factura.Text + ''',' + ''''
      + Fechabd(Date) + ''',' + '''INGRESO FACTURA s/guia Nº ' + Factura.Text +
      ', Prov: ' + CodProv.Text + ''',' + '''' + TimeToStr(time) + ''',' +
      IntToStr(id_turno) + ',' + '''' + IP + ''')';
    PQueryADO(ModuloBD.qSS, s, 'e', 'Ingresando en OperadorTransaccion');
    tipo := 'Centralizador';
  end;
  // ------------------

  // Genero MovArt ---> Para el Detalle de Movimientos
  if (tipo = 'Nueva') or (tipo = 'Centralizador') then
  begin
    FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
    s := 'insert into movart (tipo,fecha,descripcion) values (' +
      IntToStr(TMA_FACTURA) + ',' + '''' + DateToStr(Date) + ''',' +
      '''Factura Nº ' + Factura.Text + ' Proveedor Nº ' + CodProv.Text + ''')';
    PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

    s := 'SELECT @@IDENTITY AS ultimo';
    PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');
    id_mov := ModuloBD.qSS.fieldbyname('ultimo').AsInteger;
  end;

  // ------//NUEVA   FACTURA -------------------------
  if tipo = 'Nueva' then
  begin // 1º IF
    if qSS_Qprov.RecordCount < 0 then
    begin
      ModuloBD.qSS_Qguarda.sql.Clear;
      ModuloBD.qSS_Qguarda.sql.Add
        ('Insert into proveedor(rut,dv,Nombre) values(' + Rut.Text + ',' + #39 +
        Dv.Text + coma + ',' + coma + Prov.Text + coma + ')');
      ModuloBD.qSS_Qguarda.ExecSQL;
    end;

    if Trim(DescuentoPorcentaje) = '' then
      DescuentoPorcentaje := '';
    if Trim(DescuentoPesos) = '' then
      DescuentoPesos := '';
    if Trim(RecargoPorcentaje) = '' then
      RecargoPorcentaje := '';
    if Trim(RecargoPesos) = '' then
      RecargoPesos := '';

    Impu1 := StrToFloat(StringReplace(sImp1.Caption, ',', '', [rfReplaceAll]));
    Impu2 := StrToFloat(StringReplace(SImp2.Caption, ',', '', [rfReplaceAll]));

    SubT.Caption := StringReplace(SubT.Caption, ',', '', [rfReplaceAll]);
    // subT.caption:=StringReplace(subT.caption,'.','',[rfReplaceall]);
    vTotal := StrToFloat(Trim(SubT.Caption));

    TFlete.Caption := StringReplace(TFlete.Caption, ',', '', [rfReplaceAll]);
    // tflete.caption:=StringReplace(tflete.caption,'.','',[rfReplaceall]);
    toflete := StrToFloat(Trim(TFlete.Caption));

    // ***TABLA FACTURA
    if FnExistenFacturas > 0 then
    begin
      NuevoId := False;
      s := 'insert into factura (nfactura,id_proveedor,fecha, fecha_sistema ' +
        ',total,observacion,observacionusuario,id_mov,imp1,imp2,desc_porcent,desc_monto '
        + ', recargo_porcent,recargo_monto,fecha_vencimiento,id_clasificacioncompra,totalflete,reduce_imp,id_orden) values ('
        + '''' + Factura.Text + ''',' + CodProv.Text + ',' + '''' +
        Fechabd(Fecha.Date) + ''',' + '''' + Fechabd(Date) + ''',' +
        n2bd(vTotal) + ',''' + observacion_factura + ''',' + '''' + Edit1.Text +
        ''',' + IntToStr(id_mov) + ',' + n2bd(Impu1) + ',' + n2bd(Impu2) + ',' +
        StrOkOrNull(DescuentoPorcentaje) + ',' + StrOkOrNull(DescuentoPesos) +
        ',' + StrOkOrNull(RecargoPorcentaje) + ',' + StrOkOrNull(RecargoPesos) +
        ',' + '''' + Fechabd(Fecha_Vcmto.Date) + ''',' + id_clasificacion + ','
        + n2bd(toflete) + ',' + IntToStr(reduce_factura) + ',' + ID_ORDEN + ')';
    end
    else
    begin
      NuevoId := True;
      s := 'insert into factura (nfactura,id_proveedor,fecha, fecha_sistema ' +
        ',total,observacion,observacionusuario,id_mov,imp1,imp2,desc_porcent,desc_monto '
        + ', recargo_porcent,recargo_monto,fecha_vencimiento,id_clasificacioncompra,totalflete,reduce_imp,id_orden) values ('
        + '''' + Factura.Text + ''',' + CodProv.Text + ',' + '''' +
        Fechabd(Fecha.Date) + ''',' + '''' + Fechabd(Date) + ''',' +
        n2bd(vTotal) + ',''' + observacion_factura + ''',' + '''' + Edit1.Text +
        ''',' + IntToStr(id_mov) + ',' + n2bd(Impu1) + ',' + n2bd(Impu2) + ',' +
        StrOkOrNull(DescuentoPorcentaje) + ',' + StrOkOrNull(DescuentoPesos) +
        ',' + StrOkOrNull(RecargoPorcentaje) + ',' + StrOkOrNull(RecargoPesos) +
        ',' + '''' + Fechabd(Fecha_Vcmto.Date) + ''',' + id_clasificacion + ','
        + n2bd(toflete) + ',' + IntToStr(reduce_factura) + ',' + ID_ORDEN + ')';
    end;

    if (sqlOK) then // alejandra commit
      sqlOK := PQueryADO(ModuloBD.qSS, s, 'e', 'ingresando factura sin guia')
    else
    begin
      // PQueryADO(ModuloBD.qSS_Q1,'rollback','e','transac factura');
      FrmNFacturaSG.close;
      showmessage
        ('No fue posible realizar la operacion. Favor intentar nuevamente.');
      exit;
    end;

    {
      if NuevoId then
      ID_FacturaTxt:=IntToStr(FnIdFactura)
      else begin
    }
    s := 'SELECT @@IDENTITY AS ultimo';
    PQueryADO(ModuloBD.qSS, s, 'o', 'Obteniendo ultimo ID_FACTURA');
    ID_FacturaTxt := ModuloBD.qSS.fieldbyname('ultimo').AsString;
    // end;
    id_facturaImprimir.Text := ID_FacturaTxt;
    for I := 1 to SgIngredientes.RowCount - 1 do
    begin
      if ((SgIngredientes.Rows[I].strings[0] <> '') and
        (SgIngredientes.Rows[I].strings[1] <> '') and
        (SgIngredientes.Rows[I].strings[2] <> '') And
        (SgIngredientes.Rows[I].strings[3] <> '')) and
        ((SgIngredientes.Rows[I].strings[4] <> '') And
        (SgIngredientes.Rows[I].strings[5] <> '') and
        (SgIngredientes.Rows[I].strings[6] <> '') And
        (SgIngredientes.Rows[I].strings[7] <> '')) then
      begin
        ModuloBD.qSS_Qguarda.close;
        ModuloBD.qSS_Qguarda.sql.Clear;
        ModuloBD.qSS_Qguarda.sql.Add('Select * From Articulo Where Id_Articulo='
          + SgIngredientes.Rows[I].strings[0]);
        ModuloBD.qSS_Qguarda.open;
        if ModuloBD.qSS_Qguarda.RecordCount > 0 then
        begin
          Impuesto1 := 0;
          Impuesto2 := 0;
          Impuesto1 := (StrToFloat(SgIngredientes.Rows[I].strings[5]) +
            StrToFloat(SgIngredientes.Rows[I].strings[12]) +
            StrToFloat(SgIngredientes.Rows[I].strings[8]) -
            StrToFloat(SgIngredientes.Rows[I].strings[7])) *
            ((ModuloBD.qSS_Qguarda.fieldbyname('Impuesto1').AsFloat) / 100);
          Impu1 := Impu1 + Impuesto1;
          Impuesto2 := (StrToFloat(SgIngredientes.Rows[I].strings[5]) -
            StrToFloat(SgIngredientes.Rows[I].strings[7]) +
            StrToFloat(SgIngredientes.Rows[I].strings[8])) *
            ((ModuloBD.qSS_Qguarda.fieldbyname('Impuesto2').AsFloat) / 100);
          Impu2 := Impu2;
          // Impu2:=Impu2+Impuesto2;
        end;

        if (Trim(SgIngredientes.Cells[7, I]) <> '0.00') or
          (Trim(SgIngredientes.Cells[7, I]) <> '') then
          Desc := SgIngredientes.Cells[7, I]
        else
          Desc := '0';

        if (Trim(SgIngredientes.Cells[8, I]) <> '0.00') or
          (Trim(SgIngredientes.Cells[8, I]) <> '') then
          reca := SgIngredientes.Cells[8, I]
        else
          reca := '0';

        {
          Aqui debe haber una validacion extra para la fecha

          19/10/2020
          by A.N.
        }
        val(Copy(SgIngredientes.Rows[I].strings[14], 1, 4), TipoAnio, code);
        if code <> 0 then
          NuevaFecha := Copy(SgIngredientes.Rows[I].strings[14], 7, 4) + '-' +
            Copy(SgIngredientes.Rows[I].strings[14], 4, 2) + '-' +
            Copy(SgIngredientes.Rows[I].strings[14], 1, 2)
        else
          NuevaFecha := SgIngredientes.Rows[I].strings[14];

        s := 'insert into detalle_factura (Id_factura,id_articulo,cantidad,precio,Imp1,Imp2,'
          + 'DESC_MONTO,fleteunit,desc_porc,RECARGO_MONTO,fecha_vencimiento)' +
          'values (' + ID_FacturaTxt + ',' + SgIngredientes.Rows[I].strings[0] +
          ',' + SgIngredientes.Rows[I].strings[2] + ',' + SgIngredientes.Rows[I]
          .strings[3] + ',' + FloatToStr(Impuesto1) + ',' +
          FloatToStr(Impuesto2) + ',' + Desc + ',' + SgIngredientes.Rows[I]
          .strings[11] + ',' + SgIngredientes.Rows[I].strings[6] + ',' + reca +
          ',''' + NuevaFecha + ''')';
        if SgIngredientes.Rows[I].strings[0] > '' then
        begin
          if (sqlOK) then // alejandra commit
            sqlOK := PQueryADO(ModuloBD.qSS, s, 'e',
              'ingresando detalle defactura sin guia')
          else
          begin
            // PQueryADO(ModuloBD.qSS_Q1,'rollback','e','transac factura');
            FrmNFacturaSG.close;
            showmessage
              ('No fue posible realizar la operacion. Favor intentar nuevamente.');
            Aceptar.Enabled := True;
            exit;
          end;
          total1 := total1 + StrToFloat(SgIngredientes.Rows[I].strings[5]);
        end;
        ModuloBD.qSS_Qguarda.close;
        ModuloBD.qSS_Qguarda.sql.Clear;
        ModuloBD.qSS_Qguarda.sql.Add
          ('select * from artprov where id_proveedor = ' + CodProv.Text +
          ' and id_articulo=' + SgIngredientes.Rows[I].strings[0]);
        ModuloBD.qSS_Qguarda.open;
        // EXISTENCIA ARTICULO POR PROVEEDOR
        if ModuloBD.qSS_Qguarda.RecordCount = 0 then
        begin
          ModuloBD.qSS_Qguarda.close;
          ModuloBD.qSS_Qguarda.sql.Clear;
          ModuloBD.qSS_Qguarda.sql.Add
            ('insert into artprov(id_proveedor,id_articulo,precio)' + ' values('
            + CodProv.Text + ',' + SgIngredientes.Rows[I].strings[0] + ',' +
            SgIngredientes.Rows[I].strings[3] + ')');
          ModuloBD.qSS_Qguarda.ExecSQL;
        end
        else
        begin
          s := 'update artprov set precio=' + SgIngredientes.Rows[I].strings[3]
            + ' where id_articulo=' + SgIngredientes.Rows[I].strings[0] +
            ' and ' + ' id_proveedor=' + CodProv.Text;
          PQueryADO(ModuloBD.qSS, s, 'e', 'ingresando factura sin guia');
        end;

      end;
    end; // for FIN INSERTAR EN DETALLE_FACTURA

    id_turno := FnSelectTurno;
    if GetIP(Host, IP, Err) then
      IP := IP
    ELSE
      IP := '';
    s := ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,N_REGISTRO,'
      + 'FECHA,OBSERVACION,HORA,turno,NUMERO_IP) VALUES (' + id_operador + ',' +
      '''' + mainform.login + ''',' + '8,' + '''' + Factura.Text + ''',' + ''''
      + Fechabd(Date) + ''',' + '''INGRESO FACTURA s/guia Nº ' + Factura.Text +
      ', Prov: ' + CodProv.Text + ''',' + '''' + TimeToStr(time) + ''',' +
      IntToStr(id_turno) + ',' + '''' + IP + ''')';
    PQueryADO(ModuloBD.qSS, s, 'e', 'ingresando factura sin guia');
  end; // fin ENCABEZADO NUEVO FACTURA // FIN 1º IF

  if tipo = 'Editar' then
  begin
    // insertamos movimiento en la MovArt
    FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
    s := 'insert into movart (tipo,fecha,descripcion) values (' + '9,'
    // Factura modificada
      + '''' + DateToStr(Date) + ''',' + '''Edita Factura Nº ' + Factura.Text +
      ' Proveedor Nº ' + CodProv.Text + ''')';
    PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

    s := 'SELECT @@IDENTITY AS ultimo';
    PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');
    Id_MovEdicion := ModuloBD.qSS.fieldbyname('ultimo').AsInteger;
    InserteEliminacion := False;
  end;
  ValorFlete := 0;
  // EDICION DE ACTUALIZACIÓN DE STOCK-BODEGA Y MOVIMIENTO DE ARTICULOS
  for I := 1 to SgIngredientes.RowCount - 1 do
  begin
    if ((SgIngredientes.Rows[I].strings[0] <> '') and
      (SgIngredientes.Rows[I].strings[1] <> '') and
      (SgIngredientes.Rows[I].strings[2] <> '') And
      (SgIngredientes.Rows[I].strings[3] <> '')) and
      ((SgIngredientes.Rows[I].strings[4] <> '') And
      (SgIngredientes.Rows[I].strings[5] <> '') and
      (SgIngredientes.Rows[I].strings[6] <> '') And
      (SgIngredientes.Rows[I].strings[7] <> '')) then
    begin
      ModuloBD.qSS_Qlee1.sql.Clear;
      ModuloBD.qSS_Qlee1.sql.Add
        ('select invxcompra,id_unid_inventario,invxcompra from conversion_unid where '
        + 'id_articulo =' + SgIngredientes.Rows[I].strings[0]);
      ModuloBD.qSS_Qlee1.open;

      invxcompra := ModuloBD.qSS_Qlee1.fieldbyname('invxcompra').AsString;
      unidad := ModuloBD.qSS_Qlee1.fieldbyname('id_unid_inventario').AsString;
      CPPflete := StrToFloat(ModuloBD.qSS_Qlee1.fieldbyname('invxcompra')
        .AsString);
      ValorFlete := StrToFloat(SgIngredientes.Rows[I].strings[11]) / CPPflete;
      // ValorFlete:=StrToFloat(sgingredientes.Rows[i].strings[11]);
      ModuloBD.qSS_Qlee1.sql.Clear;
      ModuloBD.qSS_Qlee1.sql.Add
        ('select id_bodega,impuesto1,impuesto2 from articulo where id_articulo = '''
        + SgIngredientes.Rows[I].strings[0] + '''');
      ModuloBD.qSS_Qlee1.open;

      vaimp1 := ((ModuloBD.qSS_Qlee1.fieldbyname('impuesto1').AsFloat) / 100);
      vaimp2 := ((ModuloBD.qSS_Qlee1.fieldbyname('impuesto2').AsFloat) / 100);
      id_bodega := ModuloBD.qSS_Qlee1.fieldbyname('id_bodega').AsString;
      ModuloBD.qSS_Qlee1.sql.Clear;
      ModuloBD.qSS_Qlee1.sql.Add('select nombre from bodega where ' +
        'id_bodega =' + id_bodega);
      ModuloBD.qSS_Qlee1.open;
      vBDestino := ModuloBD.qSS_Qlee1.fieldbyname('nombre').AsString;

      ModuloBD.qSS_Qlee1.sql.Clear;
      ModuloBD.qSS_Qlee1.sql.Add
        ('select id_centroIngreso from cingreso_bodega where ' + 'id_articulo ='
        + SgIngredientes.Rows[I].strings[0] + ' and id_bodega=' + id_bodega);
      ModuloBD.qSS_Qlee1.open;
      if (ModuloBD.qSS_Qlee1.fieldbyname('id_centroingreso').AsString <> '')
      then
        id_centroingreso := ModuloBD.qSS_Qlee1.fieldbyname
          ('id_centroingreso').AsString
      else
        id_centroingreso := '1';

      // NUEVA FACTURA
      if (tipo = 'Nueva') or (tipo = 'Centralizador') then
      begin
        id_articulo := strtoint(SgIngredientes.Rows[I].strings[0]);
        cant_articulo := StrToFloat(SgIngredientes.Rows[I].strings[2]) *
          StrToFloat(invxcompra);
        SaldoArt := FnSaldoArtBod(id_articulo, strtoint(id_bodega)) +
          cant_articulo;
        STockArtAnt := FnSaldoArtBod(id_articulo, strtoint(id_bodega));
        // trae stock de la bodega indicada
        CostoArtant := FnCostoActualArt(id_articulo);
        TSaldoartAnt := FnSaldoArt(id_articulo);
        // trae stock de todas las bodegas
        enstock := TSaldoartAnt + cant_articulo;
        if (TSaldoartAnt < 0) then
          TSaldoartAnt := 0;

        TSaldoart := TSaldoartAnt + cant_articulo;
        Imp1 := 0;
        Imp2 := 0;
        s := 'select impuesto1,impuesto2,id_bodega,id_ArtPadre,reduce_imp from articulo where id_articulo='''
          + IntToStr(id_articulo) + '''';
        PQueryADO(ModuloBD.qSS, s, 'o',
          'Consulta imp1 e imp2 de tabla articulo');
        if ModuloBD.qSS.RecordCount <> 0 then
        begin
          Imp1 := ModuloBD.qSS.fieldbyname('impuesto1').AsFloat / 100;
          Imp2 := ModuloBD.qSS.fieldbyname('impuesto2').AsFloat / 100;
          Id_Bodega_Compra := ModuloBD.qSS.fieldbyname('id_bodega').AsString;
          Id_Articulo_Padre := ModuloBD.qSS.fieldbyname('id_ArtPadre').AsString;
        end;

        if (reduce_Imp.Checked) and
          (ModuloBD.qSS.fieldbyname('reduce_imp').AsInteger = 2) then
          Imp2 := 0;

        if (reduce_Imp.Checked) and
          (ModuloBD.qSS.fieldbyname('reduce_imp').AsInteger = 1) then
          Imp2 := 0;

        if (Reduce_Harina.Checked) and
          (ModuloBD.qSS.fieldbyname('reduce_imp').AsInteger = 2) then
          Imp2 := 0;

        if (Reduce_Carnes.Checked) and
          (ModuloBD.qSS.fieldbyname('reduce_imp').AsInteger = 1) then
          Imp2 := 0;

        PUnitCompra := (StrToFloat(SgIngredientes.Rows[I].strings[5]) -
          StrToFloat(SgIngredientes.Rows[I].strings[7])) +
          StrToFloat(SgIngredientes.Rows[I].strings[8]) / (1 + (Imp2));
        PUnitCompra := PUnitCompra /
          StrToFloat(SgIngredientes.Rows[I].strings[2]);
        PUnitCompra := PUnitCompra * (1 + (Imp2));
        PUnitCompra := PUnitCompra / StrToFloat(invxcompra);
        ValorFlete := ValorFlete / (1 + (Imp2));

        case TIPOCOSTEO OF
          CLIFO:
            CostoArt := PUnitCompra;
          CPP:
            begin
              // AKI NUEVA FUNCION CPP GENERIKA
              // Costoart:=(TSaldoArtAnt*CostoArtAnt+cant_articulo*(PUnitCompra + (PUnitCompra * imp2)))/TSaldoArt;
              CostoArt := CalculaCPP(id_articulo, cant_articulo,
                ValorFlete + (PUnitCompra / (1 + (Imp2))));
              // CostoArt:=CalculaCPP(id_articulo,cant_articulo,ValorFlete+punitcompra);
            end;
          CPM:
            CostoArt := (TSaldoartAnt * CostoArtant + cant_articulo *
              (PUnitCompra + (PUnitCompra * Imp2))) / TSaldoart;
        else
          CostoArt := (TSaldoartAnt * CostoArtant + cant_articulo *
            (PUnitCompra + (PUnitCompra + StrToFloat(SgIngredientes.Rows[I]
            .strings[12]) * Imp2))) / TSaldoart;
        end;
        // valorflete:=valorflete/(1+ (Imp2);
        // DETMOVART NUEVA FACTURA
        squery := 'insert into detMovArt (id_mov, id_tipo,nmov,' +
          'id_articulo,PrecioUnit,cant,' + 'enstock,id_bodOrigen,' +
          ' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,CostoUnit,StockAnt,id_bodega,id_centroingreso,'
          + 'borigen,bdestino)' + ' values (' + IntToStr(id_mov) + ',' +
          IntToStr(TMA_FACTURA) + ',' + Factura.Text + ',' // NMOV
          + IntToStr(id_articulo) + ',' +
          n2bd((ValorFlete + (PUnitCompra) / (1 + (Imp2)))) + ','
        // + n2bd(Punitcompra/(1+ (Imp2)))+','
          + n2bd(cant_articulo) + ',' + n2bd(enstock) + ',' // enstock
          + '0,' + id_bodega + ',' + '1,' + Format('%12.2f', [SaldoArt]) + ',' +
          n2bd(cant_articulo) + ',' + '0,' +
          Format('%12.2f', [SaldoArt * (CostoArt)]) + ',' +
          Format('%12.2f', [CostoArtant]) + ',' + Format('%12.2f', [CostoArt]) +
          ',' + Format('%12.2f', [STockArtAnt]) + ',' + id_bodega + ',' +
          id_centroingreso + ',''' + Prov.Text + ' [F]' + ''',''' + vBDestino +
          '''' + ')';
        if (sqlOK) then
          sqlOK := PQueryADO(ModuloBD.qSS3, squery, 'e',
            'FormEOrd: ingresando detalle movimientos articulos')
        else
        begin
          // PQueryADO(ModuloBD.qSS_Q1,'rollback','e','FormEOrd: ingresando detalle movimientos articulos');
          FrmNFacturaSG.close;
          showmessage
            ('No fue posible realizar la operacion. Favor intentar nuevamente.');
          Aceptar.Enabled := True;
          exit;
        end;
        // Implementada nueva función by Alex. 30/05/2008
        s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad + ' +
          FloatToStr(cant_articulo) + ' where id_articulo = ' +
          IntToStr(id_articulo) + ' and id_bodega = ' + Id_Bodega_Compra;
        if (sqlOK) then
          sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e',
            'Actualizando los saldos en bodega compra')
        else
        begin
          // PQueryADO(ModuloBD.qSS_Q1,'rollback','e','Actualizando los saldos en bodega compra');
          FrmNFacturaSG.close;
          showmessage
            ('No fue posible realizar la operacion. Favor intentar nuevamente.');
          Aceptar.Enabled := True;
          exit;
        end;

        if (Id_Articulo_Padre <> '') and (Id_Articulo_Padre <> '0') then
          RecalculaArtGenerico(IntToStr(id_articulo), Id_Articulo_Padre);

        // Actualizo UltPrecio
        s := 'UPDATE ARTICULO' + ' SET ultprecio=' +
          FloatToStr(StrToFloat(SgIngredientes.Cells[3, I])) +
          ', subida_cloud=0 ' + ' WHERE id_articulo=''' + SgIngredientes.Cells
          [0, I] + '''';
        if (sqlOK) then // alejandra commit
          sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualiza articulo')
        else
        begin
          // PQueryADO(MODULOBD.qSS3,'rollback','e','Actualiza articulo');
          FrmNFacturaSG.close;
          showmessage
            ('No fue posible realizar la operacion. Favor intentar nuevamente.');
          Aceptar.Enabled := True;
          exit;
        end;

        // Actualizo Precio
        s := 'UPDATE ARTICULO' + ' SET precio=' + Format('%12.2f', [CostoArt]) +
          ', subida_cloud=0 ' + ' WHERE id_articulo=''' + SgIngredientes.Cells
          [0, I] + '''';
        if (sqlOK) then // alejandra commit
          sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualiza articulo')
        else
        begin
          // PQueryADO(MODULOBD.qSS3,'rollback','e','Actualiza articulo');
          FrmNFacturaSG.close;
          showmessage
            ('No fue posible realizar la operacion. Favor intentar nuevamente.');
          Aceptar.Enabled := True;
          exit;
        end;
      end // Fin de la nueva factura
      else
      begin
        // EDITAR FACTURA *** REFORMULADO: 13/09/2009
        // ShowMessage('Proceso en RE-FORMULACION...');
        IdMovFactura := strtoint(eId_mov.Text);
        if (flag.Caption <> '-1') and Not(InserteEliminacion) then
        begin
          for fila := 0 to strtoint(flag.Caption) - 1 do
            if A_ELIMINAR[fila].id_articulo <> 0 then
              if VerificaNotaAjuste(A_ELIMINAR[fila].id_articulo, IdMovFactura)
              then
              begin
                s := 'update DetMovArt set borigen=concat(''[E]-'',borigen)' +
                  ' where id_mov = ' + IntToStr(IdMovFactura) +
                  ' and id_articulo = ' +
                  IntToStr(A_ELIMINAR[fila].id_articulo);
                PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Linea en detmovart [E]');
              end
              else
              begin
                CostoPP := RecalculaCPP(A_ELIMINAR[fila].id_articulo,
                  IdMovFactura);

                // buscamos la linea a eliminar en DetMovArt
                s := 'select preciounit,costounitant,cant,id_bodorigen,id_boddestino,'
                  + ' id_centroingreso,borigen,bdestino,id_bodega from detmovart '
                  + ' where id_articulo = ' +
                  IntToStr(A_ELIMINAR[fila].id_articulo) + ' and id_mov = ' +
                  IntToStr(IdMovFactura);
                PQueryADO(ModuloBD.qSS_Q2, s, 'o',
                  'buscando ultimo cpp del articulo en detmovart');
                precio_unit := ModuloBD.qSS_Q2.fieldbyname
                  ('preciounit').AsFloat;
                cpp_anterior := ModuloBD.qSS_Q2.fieldbyname
                  ('costounitant').AsFloat;
                cantidad_eliminada := ModuloBD.qSS_Q2.fieldbyname
                  ('cant').AsFloat;
                bodega_origen := ModuloBD.qSS_Q2.fieldbyname('id_bodorigen')
                  .AsInteger;
                bodega_destino := ModuloBD.qSS_Q2.fieldbyname('id_boddestino')
                  .AsInteger;
                id_centro_ingreso := ModuloBD.qSS_Q2.fieldbyname
                  ('id_centroingreso').AsInteger;
                bod_origen := ModuloBD.qSS_Q2.fieldbyname('borigen').AsString;
                bod_destino := ModuloBD.qSS_Q2.fieldbyname('bdestino').AsString;
                id_bodega := ModuloBD.qSS_Q2.fieldbyname('id_bodega').AsString;

                // Busco si tiene padre el articulo!!!
                s := 'select id_artpadre from articulo where id_articulo=' +
                  IntToStr(A_ELIMINAR[fila].id_articulo);
                PQueryADO(ModuloBD.qSS_Q2, s, 'o',
                  'Buscando ArtPadre en EliminaFactura');
                if Trim(ModuloBD.qSS_Q2.fieldbyname('id_artpadre').AsString) <> ''
                then
                begin
                  id_articulo_eliminado := ModuloBD.qSS_Q2.fieldbyname
                    ('id_artpadre').AsInteger;
                  s := 'select top 1 costounitant from detmovart where id_mov < '
                    + IntToStr(IdMovFactura) + ' and id_articulo=' +
                    IntToStr(id_articulo_eliminado) + ' ';
                  PQueryADO(ModuloBD.qSS_Q2, s, 'o',
                    'Busco Cpp anterior a la eliminacion del ARt.Padre');
                  cpp_anterior := ModuloBD.qSS_Q2.fieldbyname
                    ('costounitant').AsFloat;
                end;

                En_stock := StockOculto(A_ELIMINAR[fila].id_articulo);

                movimiento := -1;
                Saldo_en_bodega := FnSaldoArtBod(A_ELIMINAR[fila].id_articulo,
                  strtoint(id_bodega)) - cantidad_eliminada;
                total_dma := cantidad_eliminada * CostoPP;

                CostoArt := CostoPP;
                // El nuevo CPP va a corresponder al que nos entregue la función de Re-Calculo
                CostoArtant := CostoArt;
                stock_ant := Saldo_en_bodega;
                // insercion en la demovart
                squery := 'insert into detMovArt (id_mov,id_tipo,nmov,' +
                  'id_articulo,PrecioUnit,cant,' + 'enstock,id_bodOrigen,' +
                  'id_bodDestino,mov,saldo,debe,haber,total,' +
                  'CostoUnitAnt,CostoUnit,StockAnt,id_bodega,id_centroingreso,borigen,bdestino)'
                  + ' values (' + IntToStr(Id_MovEdicion) + ',' + IntToStr(9) +
                  ',' // Edicion de Factura (Eliminando una FILA)
                  + Factura.Text + ',' // Numero de Factura ke se edita
                  + IntToStr(A_ELIMINAR[fila].id_articulo) + ','
                // + n2bd(precio_unit)+','
                  + n2bd((ValorFlete + PUnitCompra) / (1 + (Imp2))) + ',' +
                  n2bd(cantidad_eliminada) + ',' + n2bd(En_stock) + ','
                // enstock
                  + IntToStr(bodega_origen) + ',' + IntToStr(bodega_destino) +
                  ',' + IntToStr(movimiento) + ',' + FloatToStr(Saldo_en_bodega)
                  + ',' + '0,' + n2bd(cantidad_eliminada) + ',' +
                  Format('%12.2f', [total_dma]) + ',' // total
                  + Format('%12.2f', [cpp_anterior]) + ',' +
                  Format('%12.2f', [CostoArt]) + ',' +
                  Format('%12.2f', [stock_ant]) + ',' // StockAnt
                  + id_bodega + ',' + IntToStr(id_centro_ingreso) +
                  ',''[R]-Elim.Art #Fact: ' + Factura.Text + ''',''' +
                  bod_destino + '''' + ')';
                if (sqlOK) then
                  sqlOK := PQueryADO(ModuloBD.qSS_Q2, squery, 'e',
                    'FormEOrd: ingresando detalle movimientos articulos')
                else
                begin
                  // PQueryADO(ModuloBD.qSS_Q1,'rollback','e','FormEOrd: ingresando detalle movimientos articulos');
                  FrmNFacturaSG.close;
                  showmessage
                    ('No fue posible realizar la operacion. Favor intentar nuevamente.');
                  Aceptar.Enabled := True;
                  exit;
                end;

                // Actualizo el precio
                s := 'update articulo set precio=' + Format('%12.2f', [CostoArt]
                  ) + ', subida_cloud=0 ' + ' where id_articulo=' +
                  IntToStr(A_ELIMINAR[fila].id_articulo);
                PQueryADO(ModuloBD.qSS_Q2, s, 'e',
                  'Actualiza valor del articulo');

                // Actualizar la bodega de compra
                s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad - '
                  + n2bd(cantidad_eliminada) + ' where id_articulo = ' +
                  IntToStr(A_ELIMINAR[fila].id_articulo) + ' and id_bodega = ' +
                  id_bodega;
                if (sqlOK) then
                  sqlOK := PQueryADO(ModuloBD.qSS_Q2, s, 'e',
                    'Actualizando los saldos en bodega compra')
                else
                begin
                  // PQueryADO(ModuloBD.qSS_Q2,'rollback','e','Actualizando los saldos en bodega compra');
                  FrmNFacturaSG.close;
                  showmessage
                    ('No fue posible realizar la operacion. Favor intentar nuevamente.');
                  Aceptar.Enabled := True;
                  exit;
                end;

                // Actualizo CPP_RECALCULADO y STOCK_TOTAL_OCULTO
                s := 'update detmovart set cpp_recalculado = ' +
                  Format('%12.2f', [CostoArt]) + ',' + ' stock_total_oculto = '
                  + Format('%12.2f', [En_stock]) + ' where id_mov = ' +
                  IntToStr(Id_MovEdicion) + ' and id_articulo = ' +
                  IntToStr(A_ELIMINAR[fila].id_articulo);
                if (sqlOK) then
                  sqlOK := PQueryADO(ModuloBD.qSS_Q2, s, 'e',
                    'Actualizando campos ocultos de la detmovart')
                else
                begin
                  // PQueryADO(ModuloBD.qSS_Q2,'rollback','e','Actualizando campos ocultos de la detmovart');
                  FrmNFacturaSG.close;
                  showmessage
                    ('No fue posible realizar la operacion. Favor intentar nuevamente.');
                  Aceptar.Enabled := True;
                  exit;
                end;
              end;

          InserteEliminacion := True;
        end;

        if VerificaNotaAjuste(strtoint(SgIngredientes.Rows[I].strings[0]),
          IdMovFactura) then
        begin
          s := 'update DetMovArt set borigen=concat(''[E]-'',borigen)' +
            ' where id_mov = ' + IntToStr(IdMovFactura) + ' and id_articulo = '
            + SgIngredientes.Rows[I].strings[0];
          PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Linea en detmovart [E]');
        end
        else If EsNuevo(SgIngredientes.Rows[I].strings[0]) then
        begin
          // Inserto como Nuevo
          id_articulo := strtoint(SgIngredientes.Rows[I].strings[0]);
          cant_articulo := StrToFloat(SgIngredientes.Rows[I].strings[2]) *
            StrToFloat(invxcompra);
          SaldoArt := FnSaldoArtBod(id_articulo, strtoint(id_bodega)) +
            cant_articulo;
          STockArtAnt := FnSaldoArtBod(id_articulo, strtoint(id_bodega));
          // trae stock de la bodega indicada
          CostoArtant := FnCostoActualArt(id_articulo);
          TSaldoartAnt := FnSaldoArt(id_articulo);
          // trae stock de todas las bodegas
          enstock := TSaldoartAnt + cant_articulo;
          if (TSaldoartAnt < 0) then
            TSaldoartAnt := 0;

          TSaldoart := TSaldoartAnt + cant_articulo;
          Imp1 := 0;
          Imp2 := 0;
          s := 'select impuesto1,impuesto2,id_bodega,id_ArtPadre,reduce_imp from articulo where id_articulo='''
            + IntToStr(id_articulo) + '''';
          PQueryADO(ModuloBD.qSS, s, 'o',
            'Consulta imp1 e imp2 de tabla articulo');
          if ModuloBD.qSS.RecordCount <> 0 then
          begin
            Imp1 := ModuloBD.qSS.fieldbyname('impuesto1').AsFloat / 100;
            Imp2 := ModuloBD.qSS.fieldbyname('impuesto2').AsFloat / 100;
            Id_Bodega_Compra := ModuloBD.qSS.fieldbyname('id_bodega').AsString;
            Id_Articulo_Padre := ModuloBD.qSS.fieldbyname
              ('id_ArtPadre').AsString;
          end;

          if (reduce_Imp.Checked) and
            (ModuloBD.qSS.fieldbyname('reduce_imp').AsInteger = 2) then
            Imp2 := 0;

          if (reduce_Imp.Checked) and
            (ModuloBD.qSS.fieldbyname('reduce_imp').AsInteger = 1) then
            Imp2 := 0;

          if (Reduce_Harina.Checked) and
            (ModuloBD.qSS.fieldbyname('reduce_imp').AsInteger = 2) then
            Imp2 := 0;

          if (Reduce_Carnes.Checked) and
            (ModuloBD.qSS.fieldbyname('reduce_imp').AsInteger = 1) then
            Imp2 := 0;

          PUnitCompra := StrToFloat(SgIngredientes.Rows[I].strings[5]) -
            StrToFloat(SgIngredientes.Rows[I].strings[7]) +
            StrToFloat(SgIngredientes.Rows[I].strings[8]) +
            StrToFloat(SgIngredientes.Rows[I].strings[10]);
          PUnitCompra := PUnitCompra /
            StrToFloat(SgIngredientes.Rows[I].strings[2]);
          PUnitCompra := PUnitCompra / (1 + (Imp2));
          PUnitCompra := PUnitCompra / StrToFloat(invxcompra);

          // CostoArt:=CalculaCPP(id_articulo,cant_articulo,punitcompra);
          CostoArt := CalculaCPP(id_articulo, cant_articulo, PUnitCompra);

          // DETMOVART NUEVA FACTURA
          squery := 'insert into detMovArt (id_mov, id_tipo,nmov,' +
            'id_articulo,PrecioUnit,cant,' + 'enstock,id_bodOrigen,' +
            'id_bodDestino,mov,saldo,debe,haber,total,' +
            'CostoUnitAnt,CostoUnit,StockAnt,id_bodega,' +
            'id_centroingreso,borigen,bdestino)' + ' values (' +
            IntToStr(Id_MovEdicion) + ',' + IntToStr(9) + ',' + Factura.Text +
            ',' // NMOV
            + IntToStr(id_articulo) + ',' + n2bd(PUnitCompra) + ',' +
            n2bd(cant_articulo) + ',' + n2bd(enstock) + ',' // enstock
            + '0,' + id_bodega + ',' + '1,' + Format('%12.2f', [SaldoArt]) + ','
            + n2bd(cant_articulo) + ',' + '0,' +
            Format('%12.2f', [SaldoArt * CostoArt]) + ',' +
            Format('%12.2f', [CostoArtant]) + ',' + Format('%12.2f', [CostoArt])
            + ',' + Format('%12.2f', [STockArtAnt]) + ',' + id_bodega + ',' +
            id_centroingreso + ',''[R]-AgregaArt #Fact: ' + Factura.Text +
            ''',''' + vBDestino + '''' + ')';
          if (sqlOK) then
            sqlOK := PQueryADO(ModuloBD.qSS3, squery, 'e',
              'Agrega linea a Factura ya ingresada')
          else
          begin
            PQueryADO(ModuloBD.qSS_Q1, 'rollback', 'e',
              'RollBack Edicion Factura');
            FrmNFacturaSG.close;
            showmessage
              ('No fue posible realizar la operacion. Favor intentar nuevamente.');
            Aceptar.Enabled := True;
            exit;
          end;

          // Actualizamos el STOCK en BODEGA
          s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad + ' +
            FloatToStr(cant_articulo) + ' where id_articulo = ' +
            IntToStr(id_articulo) + ' and id_bodega = ' + Id_Bodega_Compra;
          if (sqlOK) then
            sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e',
              'Actualizando los saldos en bodega compra')
          else
          begin
            PQueryADO(ModuloBD.qSS_Q1, 'rollback', 'e',
              'Actualizando los saldos en bodega compra');
            FrmNFacturaSG.close;
            showmessage
              ('No fue posible realizar la operacion. Favor intentar nuevamente.');
            Aceptar.Enabled := True;
            exit;
          end;

          if (Id_Articulo_Padre <> '') and (Id_Articulo_Padre <> '0') then
            RecalculaArtGenerico(IntToStr(id_articulo), Id_Articulo_Padre);

          // Actualizo Precio y UltPrecio
          s := 'UPDATE ARTICULO' + ' SET ultprecio=' +
            FloatToStr(StrToFloat(SgIngredientes.Cells[3, I])) + ',' +
            ' precio=' + Format('%12.2f', [CostoArt]) + ', subida_cloud=0 ' +
            ' WHERE id_articulo=''' + SgIngredientes.Cells[0, I] + '''';
          if (sqlOK) then
            sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualiza articulo')
          else
          begin
            PQueryADO(ModuloBD.qSS3, 'rollback', 'e', 'Actualiza articulo');
            FrmNFacturaSG.close;
            showmessage
              ('No fue posible realizar la operacion. Favor intentar nuevamente.');
            Aceptar.Enabled := True;
            exit;
          end;
        end
        else
        begin
          // Recalculo e Inserto nuevamente
          IdArtModificado := strtoint(SgIngredientes.Rows[I].strings[0]);
          CostoPP := RecalculaCPP(IdArtModificado, IdMovFactura);
          // CPP ACTUALIZADO
          En_stock := StockOculto(IdArtModificado); // STOCK OCULTO

          s := 'select CU.invxcompra, A.impuesto2, A.id_bodega, A.id_artpadre, B.nombre, CI.id_centroingreso '
            + ' from conversion_unid CU, articulo A, cingreso_bodega CI, bodega B '
            + ' where CU.id_articulo = ' + IntToStr(IdArtModificado) +
            ' and CU.id_articulo= A.id_articulo ' +
            ' and CI.id_articulo = A.id_articulo and A.id_bodega=B.id_bodega ' +
            ' and A.id_bodega=CI.id_bodega';
          PQueryADO(ModuloBD.qSS_Q2, s, 'o',
            'Buscando Propiedades Articulo en Edic.Factura');

          try
            invxcompra := ModuloBD.qSS_Q2.fieldbyname('invxcompra').AsString;
            vBDestino := ModuloBD.qSS_Q2.fieldbyname('nombre').AsString;
            id_centroingreso := ModuloBD.qSS_Q2.fieldbyname
              ('id_centroingreso').AsString;
            Impuesto2 := (ModuloBD.qSS_Q2.fieldbyname('impuesto2').AsFloat
              / 100) + 1;
            id_bodega := ModuloBD.qSS_Q2.fieldbyname('id_bodega').AsString;
            Id_Articulo_Padre := ModuloBD.qSS_Q2.fieldbyname
              ('id_ArtPadre').AsString;
          except
            // Application.Title:='BACKOFFICE 1.15';
            showmessage('Falta una propiedad para el artículo: ' + chr(13) +
              SgIngredientes.Rows[I].strings[1] + chr(13) +
              'Corriga el problema e intentelo nuevamente');
            Aceptar.Enabled := True;
            exit;
          end;

          Imp1 := 0;
          Imp2 := 0;
          s := 'select impuesto1,impuesto2 from articulo where id_articulo=''' +
            IntToStr(IdArtModificado) + '''';
          PQueryADO(ModuloBD.qSS_Q2, s, 'o',
            'Consulta imp1 e imp2 de tabla articulo');
          if ModuloBD.qSS_Q2.RecordCount <> 0 then
          begin
            Imp1 := ModuloBD.qSS_Q2.fieldbyname('impuesto1').AsFloat / 100;
            Imp2 := ModuloBD.qSS_Q2.fieldbyname('impuesto2').AsFloat / 100;
          end;
          if invxcompra = '' then
          begin
            showmessage('Falta una propiedad para el artículo: ' + chr(13) +
              SgIngredientes.Rows[I].strings[1] + chr(13) +
              'Corriga el problema e intentelo nuevamente');

            s := 'Select id_bodega from articulo where id_articulo=' +
              IntToStr(IdArtModificado);
            PQueryADO(ModuloBD.qSS_Q2, s, 'o', 'Se agrega propiedad cingreso');

            s := 'insert into cingreso_bodega (id_articulo,id_centroingreso,id_bodega) values '
              + '(' + IntToStr(IdArtModificado) + ',1,' +
              ModuloBD.qSS_Q2.fieldbyname('id_bodega').AsString + ')';
            PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Edicion de Factura');

            Aceptar.Enabled := True;
            exit;
          end;
          ValorFlete := StrToFloat(SgIngredientes.Rows[I].strings[11]) /
            Impuesto2;
          ValorFlete := ValorFlete / StrToFloat(invxcompra);
          NuevaCantidad := StrToFloat(SgIngredientes.Rows[I].strings[2]) *
            StrToFloat(invxcompra);
          /// / REVISAR AQUI 2019-04-09
          PUnitCompra := StrToFloat(SgIngredientes.Rows[I].strings[5]) -
            StrToFloat(SgIngredientes.Rows[I].strings[7]) +
            (StrToFloat(SgIngredientes.Rows[I].strings[8]) / (1 + (Imp2)));
          PUnitCompra := PUnitCompra /
            StrToFloat(SgIngredientes.Rows[I].strings[2]);
          // Punitcompra:=PUnitCompra / ( 1 + (Imp2) );
          PUnitCompra := PUnitCompra / StrToFloat(invxcompra);

          PUnitCompra := (PUnitCompra) + ValorFlete;
          NuevoCPP := (En_stock * CostoPP) +
            ((PUnitCompra * Impuesto2) * NuevaCantidad);
          // NuevoCPP:=(En_stock * CostoPP) + (((PUnitCompra* Impuesto2) * NuevaCantidad);
          StockRecalculado := En_stock + NuevaCantidad;
          if StockRecalculado = 0 then
            NuevoCPP := NuevoCPP
          else
            NuevoCPP := (NuevoCPP / StockRecalculado);

          // AKI REVISAR para el 15/09
          CostoArtant := CostoPP;
          STockArtAnt := FnSaldoArtBod(IdArtModificado, strtoint(id_bodega));
          SaldoArt := STockArtAnt - FnCantidadAnterior(IdArtModificado,
            invxcompra);
          SaldoArt := SaldoArt + NuevaCantidad;
          // Nuevo Saldo, en caso ke haya edición

          // DETMOVART
          s := 'insert into detMovArt (id_mov, id_tipo,nmov,id_articulo,PrecioUnit,cant,enstock,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,CostoUnit,StockAnt,'
            + 'id_bodega,id_centroingreso,borigen,bdestino)' + ' values (' +
            IntToStr(Id_MovEdicion) + ',' + IntToStr(9) + ','
          // EDICION DE LA FACTURA
            + Factura.Text + ',' // NUMERO DE LA FACTURA EDITADA
            + IntToStr(IdArtModificado) + ',' + n2bd(PUnitCompra) + ',' +
            n2bd(NuevaCantidad) + ',' + n2bd(StockRecalculado) + ',' // enstock
            + '0,' + id_bodega + ',' + '1,' + Format('%12.2f', [SaldoArt]) + ','
            + n2bd(NuevaCantidad) + ',' + '0,' + Format('%12.2f', [SaldoArt]) +
            ',' + Format('%12.2f', [CostoArtant]) + ',' +
            Format('%12.2f', [NuevoCPP]) + ',' + Format('%12.2f', [STockArtAnt])
            + ',' + id_bodega + ',' + id_centroingreso +
            ',''[R]-EditaArt #Fact: ' + Factura.Text + ''',''' + vBDestino +
            '''' + ')';
          if (sqlOK) then
            sqlOK := PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Edicion de Factura')
          else
          begin
            // PQueryADO(ModuloBD.qSS_Q1,'rollback','e','Edicion de Factura');
            FrmNFacturaSG.close;
            showmessage
              ('No fue posible realizar la operacion. Favor intentar nuevamente.');
            Aceptar.Enabled := True;
            exit;
          end;

          // Actualizar PRECIO y ULTPRECIO en articulo
          s := 'update articulo set precio=' + Format('%12.2f', [NuevoCPP]) +
            ', ultprecio=' + SgIngredientes.Cells[3, I] + ', subida_cloud=0 ' +
            ' where id_articulo=' + IntToStr(IdArtModificado);
          PQueryADO(ModuloBD.qSS_Q2, s, 'e',
            'Actualiza precio y ultprecio del articulo');

          // Actualiza Stock en la bodega de compra
          s := 'update stock_bodega set subida_cloud=0, cantidad=' +
            n2bd(SaldoArt) + ' where id_articulo = ' + IntToStr(IdArtModificado)
            + ' and id_bodega = ' + id_bodega;
          if (sqlOK) then
            sqlOK := PQueryADO(ModuloBD.qSS_Q2, s, 'e',
              'Actualizando los saldos en bodega compra')
          else
          begin
            // PQueryADO(ModuloBD.qSS_Q2,'rollback','e','Actualizando los saldos en bodega compra');
            FrmNFacturaSG.close;
            showmessage
              ('No fue posible realizar la operacion. Favor intentar nuevamente.');
            Aceptar.Enabled := True;
            exit;
          end;

          // Actualizo CPP_RECALCULADO y STOCK_TOTAL_OCULTO
          s := 'update detmovart set cpp_recalculado = ' +
            Format('%12.2f', [NuevoCPP]) + ',' + ' stock_total_oculto = ' +
            Format('%12.2f', [StockRecalculado]) + ' where id_mov = ' +
            IntToStr(Id_MovEdicion) + ' and id_articulo = ' +
            IntToStr(IdArtModificado);
          if (sqlOK) then
            sqlOK := PQueryADO(ModuloBD.qSS_Q2, s, 'e',
              'Actualizando campos ocultos de la detmovart')
          else
          begin
            // PQueryADO(ModuloBD.qSS_Q2,'rollback','e','Actualizando campos ocultos de la detmovart');
            FrmNFacturaSG.close;
            showmessage
              ('No fue posible realizar la operacion. Favor intentar nuevamente.');
            Aceptar.Enabled := True;
            exit;
          end;

          if (Id_Articulo_Padre <> '') and (Id_Articulo_Padre <> '0') then
            RecalculaArtGenerico(IntToStr(IdArtModificado), Id_Articulo_Padre);
        end; // End del Else EsNuevo()
      end; // End del Else Editar
    end; // End del IF <> ''

  end; // CIERRE FOR

  // Guardar cambios en Detalle_factura, si es ke se edito!!!
  if tipo = 'Editar' then
  begin
    squery := 'select sum(cantidad*precio) total , sum(imp1) imp1, sum(imp2) imp2 from detalle_factura where id_factura='
      + FrmMFactura.qSS_QOrdenid_factura.AsString;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'FormEOrd: ingresando detalle movimientos articulos');

    vTotal := ModuloBD.qSS3.fieldbyname('total').AsFloat;
    vimp1 := ModuloBD.qSS3.fieldbyname('imp1').AsFloat;
    vimp2 := ModuloBD.qSS3.fieldbyname('imp2').AsFloat;

    Impu1 := StrToFloat(StringReplace(sImp1.Caption, ',', '', [rfReplaceAll]));
    Impu2 := StrToFloat(StringReplace(SImp2.Caption, ',', '', [rfReplaceAll]));

    vTotal := StrToFloat(StringReplace(SubT.Caption, ',', '', [rfReplaceAll]));
    // parche

    SubT.Caption := StringReplace(SubT.Caption, ',', '', [rfReplaceAll]);
    // subT.caption:=StringReplace(subT.caption,'.','',[rfReplaceall]);
    vTotal := StrToFloat(Trim(SubT.Caption));

    TFlete.Caption := StringReplace(TFlete.Caption, ',', '', [rfReplaceAll]);
    // Tflete.caption:=StringReplace(Tflete.caption,'.','',[rfReplaceall]);
    toflete := StrToFloat(Trim(TFlete.Caption));

    if DescuentoPorcentaje = '' then
      DescuentoPorcentaje := '0';

    if DescuentoPesos = '' then
      DescuentoPesos := '0';

    if RecargoPorcentaje = '' then
      RecargoPorcentaje := '0';

    if RecargoPesos = '' then
      RecargoPesos := '0';

    squery := 'update factura set' + ' total=' + n2bd(vTotal) + ', imp1=' +
      n2bd(Impu1) + ', imp2=' + n2bd(Impu2) + ', fecha=''' + Fechabd(Fecha.Date)
      + ''',' + ' desc_porcent=' + DescuentoPorcentaje + ',' + ' desc_monto=' +
      DescuentoPesos + ',' + ' recargo_porcent=' + RecargoPorcentaje + ',' +
      ' recargo_monto=' + RecargoPesos + ',' + 'totalflete=' + n2bd(toflete) +
      ',' + 'reduce_imp=' + IntToStr(reduce_factura) + ',' + ' id_mov=' +
      IntToStr(Id_MovEdicion) + ' where id_factura=' +
      FrmMFactura.qSS_QOrdenid_factura.AsString;
    if (sqlOK) then
      sqlOK := PQueryADO(ModuloBD.qSS3, squery, 'e',
        'FormEOrd: ingresando detalle movimientos articulos')
    else
    begin
      // PQueryADO(MODULOBD.qSS3,'rollback','e','FormEOrd: ingresando detalle movimientos articulos');    //alejandra commit
      FrmNFacturaSG.close;
      showmessage
        ('No fue posible realizar la operacion. Favor intentar nuevamente.');
      Aceptar.Enabled := True;
      exit;
    end;

    squery := 'delete from detalle_factura where id_factura=' +
      FrmMFactura.qSS_QOrdenid_factura.AsString;
    PQueryADO(ModuloBD.qSS1, squery, 'e',
      'FormEOrd: ingresando detalle factura');

    For I := 1 to (SgIngredientes.RowCount - 1) do
    begin
      If Trim(SgIngredientes.Cells[0, I]) <> '' then
      begin
        aux_id := FrmMFactura.qSS_QOrdenid_factura.AsString;
        aux_art := Trim(SgIngredientes.Cells[0, I]);
        aux_cant := Trim(SgIngredientes.Cells[2, I]);
        aux_precio := Trim(SgIngredientes.Cells[3, I]);
        aux_imp1 := Trim(SgIngredientes.Cells[9, I]);
        aux_imp2 := Trim(SgIngredientes.Cells[10, I]);

        if (Trim(SgIngredientes.Cells[7, I]) <> '0.00') or
          (Trim(SgIngredientes.Cells[7, I]) <> '') then
          Desc := SgIngredientes.Cells[7, I]
        else
          Desc := '0';

        if (Trim(SgIngredientes.Cells[8, I]) <> '0.00') or
          (Trim(SgIngredientes.Cells[8, I]) <> '') then
          reca := SgIngredientes.Cells[8, I]
        else
          reca := '0';

        {
          Aqui debe haber una validacion extra para la fecha

          19/10/2020
          by A.N.
        }
        val(Copy(SgIngredientes.Rows[I].strings[14], 1, 4), TipoAnio, code);
        if code <> 0 then
          NuevaFecha := Copy(SgIngredientes.Rows[I].strings[14], 7, 4) + '-' +
            Copy(SgIngredientes.Rows[I].strings[14], 4, 2) + '-' +
            Copy(SgIngredientes.Rows[I].strings[14], 1, 2)
        else
          NuevaFecha := SgIngredientes.Rows[I].strings[14];

        squery := 'INSERT INTO detalle_factura (ID_FACTURA, ID_ARTICULO, CANTIDAD, PRECIO, IMP1, IMP2,DESC_MONTO,'
          + 'FLETEUNIT,desc_porc,RECARGO_MONTO,fecha_vencimiento) VALUES (' +
          aux_id + ',' + aux_art + ',' + aux_cant + ',' + aux_precio + ',' +
          aux_imp1 + ',' + aux_imp2 + ',' + Desc + ',' + SgIngredientes.Rows[I]
          .strings[11] + ',' + SgIngredientes.Rows[I].strings[6] + ',' + reca +
          ',''' + NuevaFecha + ''')';
        if (sqlOK) then
          sqlOK := PQueryADO(ModuloBD.qSS1, squery, 'e',
            'FormEOrd: ingresando detalle factura')
        else
        begin
          // PQueryADO(ModuloBd.qSS1,'rollback','e','FormEOrd: ingresando detalle factura');    //alejandra commit
          FrmNFacturaSG.close;
          showmessage
            ('No fue posible realizar la operacion. Favor intentar nuevamente.');
          Aceptar.Enabled := True;
          exit;
        end;

        // actualizo ultimo precio de compra en tabla articulo - by Alex 23-11-2007
        s := 'UPDATE ARTICULO' + ' SET ultprecio=' + aux_precio +
          ', subida_cloud=0 ' + ' WHERE id_articulo=' + aux_art;
        if (sqlOK) then
          sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualiza articulo')
        else
        begin
          // PQueryADO(MODULOBD.qSS3,'rollback','e','Actualiza articulo');    //alejandra commit
          FrmNFacturaSG.close;
          showmessage
            ('No fue posible realizar la operacion. Favor intentar nuevamente.');
          Aceptar.Enabled := True;
          exit;
        end;
        // --------Fin actualización----------------

        if (tipo = 'Editar') and (Sw2 = False) then
        begin
          // InsertarNegativos;
          Sw2 := True;
        end;
      end;
    end;
    ModuloBD.qSS_Q2.sql.Clear;
    ModuloBD.qSS_Q2.sql.Add('select * from operador where login =' + #39 +
      mainform.login + #39);
    ModuloBD.qSS_Q2.open;
    id_operador := ModuloBD.qSS_Q2.fieldbyname('id_operador').AsString;
    FormatSettings.ShortDateFormat := 'MM/DD/YYYY';
    id_turno := FnSelectTurno;
    if GetIP(Host, IP, Err) then
      IP := IP
    ELSE
      IP := '';
    ModuloBD.qSS_Q2.sql.Clear;
    ModuloBD.qSS_Q2.sql.Add('insert into operador_transaccion' +
      '(id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,NUMERO_IP)'
      + ' values(' + id_operador + ',' + #39 + mainform.login + #39 + ',' +
      IntToStr(9) + ',' // EDICION DE UNA FACTURA
      + Factura.Text + ',' + #39 + Fechabd(Date) + #39 + ',' + #39 +
      ' EDITA la Factura N° ' + Factura.Text + ' del proveedor ' + Prov.Text +
      #39 + ',' + #39 + TimeToStr(time) + #39 + ',' + IntToStr(id_turno) + ',' +
      '''' + IP + ''')');
    ModuloBD.qSS_Q2.ExecSQL;

  end;
  // ------------------------

  if tipo = 'Centralizador' then
  begin
    s := 'update factura set id_mov=' + IntToStr(id_mov) +
      ', estadocentralizador=''A'', ' + ' fecha_sistema = ''' + Fechabd(Date) +
      ''' ' + ' where id_factura=' + txt_idfactura.Text;
    PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando Factura');

    // Falta agregar el campo KEY
    s := 'select id_local,nombre,rut from conf_sistema';
    PQueryADO(ModuloBD.qSS, s, 'o', 'ID_LOCAL OC: WebService');
    IdLocal := ModuloBD.qSS.fieldbyname('id_local').AsString;
    NombreLocal := ModuloBD.qSS.fieldbyname('nombre').AsString;
    RutLocal := ModuloBD.qSS.fieldbyname('rut').AsString;

    KeyLocal := NumOrga(UpperCase(IdLocal + NombreLocal + RutLocal));

    WS_EstadoFactura := GetwebServicePortType();
    WS_EstadoFactura.RecibeEstadoFactura(IntToStr(KeyLocal),
      Txt_IdFacturaCentralizador.Text, IdLocal, '2');

    // enganchar la orden de compra
    s := 'select id_orden from factura where id_factura=' + txt_idfactura.Text;
    PQueryADO(ModuloBD.qSS, s, 'o', '');

    IdOrden := ModuloBD.qSS.fieldbyname('id_orden').AsString;

    s := 'UPDATE orden set factura=''E'' where id_orden=' + IdOrden;
    PQueryADO(ModuloBD.qSS, s, 'e', '');

  end;

  {
    if (sqlOK) then  //------------- alejandra    commit
    begin
    PQueryADO(ModuloBD.qSS_Q1,'commit','e','factura');
    end
    else
    begin
    PQueryADO(ModuloBD.qSS_Q1,'rollback','e','factura');
    FrmNFacturaSG.Close;
    showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
    Aceptar.Enabled:=True;
    exit;
    end;
  }

  for I := 1 to SgIngredientes.RowCount - 1 do
  begin
    if SgIngredientes.Cells[0, I] <> '' then
      Actualizareceta(Trim(SgIngredientes.Cells[0, I]));
  end;

  /// ////// IMPRIMO LA Factura ////////////
  Imprimir.Click;
  /// //////////////////////////////////////

  Orden.Clear;
  Prov.Clear;
  Dv.Clear;
  Factura.Clear;
  total.Caption := '0';
  Rut.Clear;
  for I := 1 to SgIngredientes.RowCount - 1 do
    SgIngredientes.Rows[I].Clear;

  SgIngredientes.RowCount := 2;
  sgc.RowCount := 2;
  modalresult := 1;
  FrmMFactura.qSS_QOrden.close;
  FrmMFactura.qSS_QOrden.open;
  tipo := '';
  qSS_Qprov.close;
  qSS_Qinserta.close;
  qSS_Qartprov.close;
  qSS_Qlee.close;
  qSS_Qart.close;
  ModuloBD.qSS_Qlee1.close;
  ModuloBD.qSS_Qguarda.close;
  qSS_NFactura.close;
  qSS_Qartprov1.close;
  ModuloBD.qSS_Qguarda1.close;
  Aceptar.Enabled := True;

  id_factura_WS := ID_FacturaTxt;

  if id_factura_WS = '' then
    id_factura_WS := txt_idfactura.Text;

  json1 := '';

  pase := False;
  /// ////////////////////////////////////////////////////////////////////////////////////

end;

// ***********************************************************************************************************//
procedure TFrmNFacturaSG.InsertarNegativos;
var
  I: integer;
  id_operador: string;
  editada: Boolean;
  aux: string;
  aux4, aux2: real;
  matriz: array of array of real; // dinámica          in
  // variables de factura

  id_mov, code, k, id_factura, id_articulo: integer;
  TSaldoartAnt, TSaldoart, enstock, SaldoArt, CostoArt, CostoArtant,
    STockArtAnt, PUnitCompra, cant_articulo, total1, j, l: real;
  vBDestino, id_centroingreso, squery, coma, id_bodega, invxcompra, unidad,
    s: string;
  Impuesto1, Impuesto2: real;
  vimp1, vimp2, Impu1, Impu2, vaimp1, vaimp2: real;
  aux_id, aux_art, aux_precio, aux_imp1, aux_imp2, aux_cant: string;
  aux3: real;
  suma, resu: real;
  DescuentoPorcentaje, DescuentoPesos, RecargoPorcentaje, RecargoPesos: string;
  Desc, reca: string;
  precioPonderado: real;
  filas: integer;
  FilaActual, columnaActual: integer;
  codArticulo: real;
  x, y, Sw: integer;
  sumCantidad: real;
  tot_articulo: real;
  numeroFactura, id_proveedor, nfactura, numArticulo, aux5, aux6: string;
  cantidad, Precio, aux7: real;
  t: integer;
  sql: string;
  id_turno: integer;
begin

  // INSERTAR VALORES NEGATIVOS SI SE EDITA LA GRILLA ***************************
  if tipo = 'Editar' then
  begin
    numeroFactura := Trim(Factura.Text);

    PQueryADO(ModuloBD.qSS_Q1,
      'SELECT id_proveedor,nfactura FROM factura WHERE id_factura=''' +
      txtID.Text + '''', 'o', 'Consulta factura');
    id_proveedor := ModuloBD.qSS_Q1.fieldbyname('id_proveedor').AsString;
    nfactura := ModuloBD.qSS_Q1.fieldbyname('nfactura').AsString;

    // movart
    PQueryADO(ModuloBD.qSS_Q1, 'select max(id_mov) as maximo from movart', 'o',
      'Eliminando factura sin guía');
    id_mov := ModuloBD.qSS_Q1.fieldbyname('maximo').AsInteger + 1;

    PQueryADO(ModuloBD.qSS_Q1, 'insert into movart' +
      ' (ID_mov,descripcion,fecha,tipo)' + ' values(' + IntToStr(id_mov) + ',' +
      '''Elimina Factura nº ' + numeroFactura + ' Proveedor nº ' + id_proveedor
      + ''',' + '''' + Fechabd(Date) + ''',' + '6)', 'e',
      'Borrando factura sin guía');

    // detmovart
    PQueryADO(ModuloBD.qSS_Q2,
      ' SELECT id_articulo,cantidad,precio FROM detalle_factura ' +
      ' WHERE id_factura=''' + Trim(txtID.Text) + '''', 'o',
      'Borrando factura sin guía');

    // INSERCION DE VALORES NEGATIVOS SI SE EDITA LA GRILLA
    While not ModuloBD.qSS_Q2.Eof do
    begin
      // --------
      numArticulo := ModuloBD.qSS_Q2.fieldbyname('id_articulo').AsString;
      cantidad := ModuloBD.qSS_Q2.fieldbyname('cantidad').AsFloat;
      Precio := ModuloBD.qSS_Q2.fieldbyname('precio').AsFloat;

      PQueryADO(ModuloBD.qSS_Q1, ' select invxcompra from conversion_unid ' +
        ' WHERE id_articulo =''' + numArticulo + '''', 'o',
        'Borrando factura sin guía');
      invxcompra := ModuloBD.qSS_Q1.fieldbyname('invxcompra').AsString;

      PQueryADO(ModuloBD.qSS_Q1,
        ' select sum(cantidad) as lasuma from stock_bodega ' +
        ' WHERE id_articulo=''' + numArticulo + '''', 'o',
        'Borrando factura sin guía');
      aux7 := ModuloBD.qSS_Q1.fieldbyname('lasuma').AsFloat;
      // suma cantidad articulos en todas las bodegas

      PQueryADO(ModuloBD.qSS_Q1,
        ' select sum(cantidad) as lasuma from stock_bodega ' +
        ' WHERE id_articulo=''' + numArticulo + ''' and id_bodega=''' + aux +
        '''', 'o', 'Borrando factura sin guía');
      aux2 := ModuloBD.qSS_Q1.fieldbyname('lasuma').AsFloat;
      // suma cantidad articulos en la bodega

      PQueryADO(ModuloBD.qSS_Q1,
        ' select id_bodega,precio from articulo WHERE id_articulo=''' +
        numArticulo + '''', 'o', 'Borrando factura sin guía');
      aux := ModuloBD.qSS_Q1.fieldbyname('id_bodega').AsString; // bodega compra
      aux4 := ModuloBD.qSS_Q1.fieldbyname('precio').AsFloat;

      PQueryADO(ModuloBD.qSS_Q1,
        ' select sum(cantidad) as lasuma from stock_bodega ' +
        ' WHERE id_articulo=''' + Trim(numArticulo) + '''', 'o',
        'Borrando factura sin guía');
      aux3 := ModuloBD.qSS_Q1.fieldbyname('lasuma').AsFloat;
      // suma cantidad articulos en todas las bodegas
      RebajaStockBodega(numArticulo, '0',
        (cantidad) * StrToFloat(invxcompra) * -1);

      PQueryADO(ModuloBD.qSS_Q1,
        ' select id_centroingreso from cingreso_bodega ' +
        ' WHERE id_articulo=''' + Trim(numArticulo) + ''' and id_bodega=''' +
        aux + '''', 'o', 'Borrando factura sin guía');
      aux5 := ModuloBD.qSS_Q1.fieldbyname('id_centroingreso').AsString;

      PQueryADO(ModuloBD.qSS_Q1, 'select nombre from bodega WHERE id_bodega='''
        + aux + '''', 'o', 'Ingresando factura sin guía');
      If ModuloBD.qSS_Q1.Eof then
        aux6 := 'No existe Bodega = ' + aux
      else
        aux6 := ModuloBD.qSS_Q1.fieldbyname('nombre').AsString;

      PQueryADO(ModuloBD.qSS_Q1, 'insert into detmovart' +
        ' (ID_mov,id_tipo,nmov,ID_articulo,PrecioUnit,Cant,enStock,ID_bodOrigen,ID_bodDestino,Mov,saldo,debe,haber,Total,CostoUnitAnt,StockAnt,id_bodega,costounit,id_centroingreso,borigen,bdestino)'
        + ' values(' + '''' + IntToStr(id_mov) + ''',' + '1,' + '''' + nfactura
        + ''',' + '''' + numArticulo + ''',' + '''' + Format('%12.2f',
        [Precio / StrToFloat(invxcompra)]) + ''',' + '''' + Format('%12.2f',
        [cantidad * StrToFloat(invxcompra)]) + ''',' + '''' + Format('%12.2f',
        [aux7 - cantidad * StrToFloat(invxcompra)]) + ''',' + '0,' + '''' + aux
        + ''',' + '''-1'',' + '''' + Format('%12.2f',
        [aux7 - cantidad * StrToFloat(invxcompra)]) + ''',' + '''0'',' + '''' +
        Format('%12.2f', [cantidad * StrToFloat(invxcompra)]) + ''',' + '''' +
        Format('%12.2f', [aux3 * Precio / StrToFloat(invxcompra)]) + ''','
        // total
        + '''' + Format('%12.2f', [aux4]) + ''',' + '''' + Format('%12.2f',
        [aux3]) + ''',' + '''' + aux + ''',' + '''' + Format('%12.2f',
        [Precio / StrToFloat(invxcompra)]) + ''',' + aux5 + ',' + '''' + aux6 +
        ''',' + 'NULL)', 'e', 'Borrando factura sin guía');

      AgregaAStockBodega(numArticulo, cantidad * StrToFloat(invxcompra) * -1);

      ModuloBD.qSS_Q2.Next;
    end; // FIN WHILE

    DetMovArtARTStock(strtoint(numArticulo), Fnid_movcp, 0);
    DetMovArtenStock(strtoint(numArticulo), Fnid_movcp, 0);

    // PQuery(Q1,'DELETE FROM guia WHERE id_guia="'+numeroguia+'"','e','Borrando factura sin guía');
    // PQuery(Q1,'DELETE FROM detalle_guia WHERE id_guia="'+numeroguia+'"','e','Borrando factura sin guía');

    // transaccion
    PQueryADO(ModuloBD.qSS_Q1, 'select * from operador where login = ''' +
      mainform.login + '''', 'o', 'Borrando factura sin guía');
    id_operador := ModuloBD.qSS_Q1.fieldbyname('id_operador').AsString;
    id_turno := FnSelectTurno;
    if GetIP(Host, IP, Err) then
      IP := IP
    ELSE
      IP := '';
    sql := 'insert into operador_transaccion' +
      ' (id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,NUMERO_IP)'
      + ' values(' + id_operador + ',' + #39 + mainform.login + #39 + ',' +
      IntToStr(6) + ',' + '''' + Factura.Text + ''',' + #39 + Fechabd(Date) +
      #39 + ',' + #39 + ' Eliminó la factura N° ''' + Factura.Text +
      ''' sin guía asociada' + ' del proveedor ' + id_proveedor + #39 + ',' +
      #39 + TimeToStr(time) + #39 + ',' + IntToStr(id_turno) + ',' + '''' +
      IP + ''')';

    PQueryADO(ModuloBD.qSS_Q1, sql, 'e', 'Borrando factura sin guía');

  end; // FIN INSERTAR NEGATIVOS EN DETMOVART

end;

procedure TFrmNFacturaSG.Label20Click(Sender: TObject);
begin

end;

// ******************************************************************************************//
procedure TFrmNFacturaSG.txtDescuentoTotalExit(Sender: TObject);
var
  suma, cant, punit, Desc, sumaImp1, sumaImp2: real;
  I: integer;
  sql: string;

begin
  Tabula;
  Tabula;
  Tabula;
  if Trim(txtDescuentoTotal.Text) = '' then
  begin
    txtDescuentoTotal.Text := '0';
  end;

  if optDescuentoTotal.Checked = True then
  begin
    if strtoint(txtDescuentoTotal.Text) > 100 then
    begin
      Application.Title := 'Advertencia';
      showmessage(' El descuento no puede ser superior a 100 %');
      txtDescuentoTotal.Text := '0';
      exit;
    end;

  end;

  // HAY DESCUENTO % TOTAL
  if txtDescuentoTotal.Text <> '' then
  begin
    // sgingredientes.Cells[6,sgingredientes.Row]:=Trim(txtDescuentoTotal.Text);
    suma := 0;
    for I := 1 to SgIngredientes.RowCount - 1 do
    begin
      if (SgIngredientes.Cells[2, I] <> '') and
        (SgIngredientes.Cells[3, I] <> '') then
      begin
        SgIngredientes.Cells[6, I] := Trim(txtDescuentoTotal.Text);
        suma := suma + (StrToFloat(SgIngredientes.Cells[2, I]) *
          StrToFloat(SgIngredientes.Cells[3, I])); // suma cantidad por precio
        SgIngredientes.Cells[7, I] :=
          Format('%12.2f', [StrToFloat(SgIngredientes.Cells[2, I]) *
          StrToFloat(SgIngredientes.Cells[3, I]) *
          (StrToFloat(txtDescuentoTotal.Text) / 100)]);
      end;
    end;
  end;


  // ********************* COLOCAR IMPUESTOS Y TOTAL

  for I := 1 to SgIngredientes.RowCount do
  begin
    if (SgIngredientes.Cells[0, I] <> '') then
    begin
      sql := 'select impuesto1,impuesto2 from articulo where id_articulo=''' +
        Trim(SgIngredientes.Cells[0, I]) + '''';
      PQueryADO(ModuloBD.qSS, sql, 'o',
        'Consulta imp1 e imp2 de tabla articulo');
      if ModuloBD.qSS.RecordCount <> 0 then
      begin
        try
          cant := StrToFloat(SgIngredientes.Cells[2, I]);
        except
          cant := 0;
        end;

        try
          punit := StrToFloat(SgIngredientes.Cells[3, I]);
        except
          punit := 0;
        end;

        try
          if SgIngredientes.Cells[7, I] = '' then
            // VALIDACION PARA EVITAR FLOATING POINT - BY ALEX
            Desc := 0
          else
            Desc := StrToFloat(SgIngredientes.Cells[7, I]);
        except
          Desc := 0;
        end;

        Imp1 := ModuloBD.qSS.fieldbyname('impuesto1').AsFloat / 100;
        Imp2 := ModuloBD.qSS.fieldbyname('impuesto2').AsFloat / 100;
        sumaImp1 := 0;
        sumaImp2 := 0;
        try
          if SgIngredientes.Cells[8, I] = '' then
            // VALIDACION PARA EVITAR EL FLOATING POINT - BY ALEX
            sumaImp1 := sumaImp1 + ((cant * punit) - Desc)
          else
            sumaImp1 := sumaImp1 +
              (((cant * punit) - Desc + StrToFloat(SgIngredientes.Cells[8, I]))
              * Imp1); // LINEA ORIGINAL
        except
        end;

        try
          sumaImp2 := sumaImp2 + (((cant * punit) - Desc) * Imp2);
        except
        end;

        SgIngredientes.Cells[9, I] := Format('%12.2f', [sumaImp1]);
        SgIngredientes.Cells[10, I] := Format('%12.2f', [sumaImp2]);

      end;
    end;
    Application.ProcessMessages;
  end;
  // ********************** COLOCAR SUBTOTAL
  suma := 0;
  for I := 1 to SgIngredientes.RowCount do
    if (SgIngredientes.Cells[5, I] <> '') then
      try
        suma := suma + (StrToFloat(SgIngredientes.Cells[5, I]) -
          StrToFloat(SgIngredientes.Cells[7, I])) +
          StrToFloat(SgIngredientes.Cells[8, I]);
      except
      end;

  sumaImp1 := 0;
  for I := 1 to SgIngredientes.RowCount do
    if (SgIngredientes.Cells[9, I] <> '') then
      try
        sumaImp1 := sumaImp1 + StrToFloat(SgIngredientes.Cells[9, I]);
      except
      end;

  sumaImp2 := 0;
  for I := 1 to SgIngredientes.RowCount do
    if (SgIngredientes.Cells[10, I] <> '') then
      try
        sumaImp2 := sumaImp2 + StrToFloat(SgIngredientes.Cells[10, I]);
      except
      end;

  // SUBTOTAL
  for I := 1 to SgIngredientes.RowCount - 1 do
    if (SgIngredientes.Cells[5, I] <> '') and (SgIngredientes.Cells[7, I] <> '')
      and (SgIngredientes.Cells[8, I] <> '') and
      (SgIngredientes.Cells[9, I] <> '') then
      SgIngredientes.Cells[13, I] :=
        Format('%12.2f', [StrToFloat(SgIngredientes.Cells[5, I]) -
        StrToFloat(SgIngredientes.Cells[7, I]) + StrToFloat(SgIngredientes.Cells
        [8, I]) + StrToFloat(SgIngredientes.Cells[9, I]) +
        StrToFloat(SgIngredientes.Cells[10, I])]);

  lblT.Caption := Format('%12.2f', [suma]);

  SubT.Caption := Format('%12.2m', [suma]);
  sImp1.Caption := Format('%12.2m', [sumaImp1]);
  SImp2.Caption := Format('%12.2m', [sumaImp2]);
  total.Caption := Format('%12.2m', [suma + sumaImp1 + sumaImp2]);

  SgIngredientes.Refresh;

  // BY HSB para que 2 veces
  // CalcTotales;
  CalcTotales;
end;

procedure TFrmNFacturaSG.txtPesosTotalExit(Sender: TObject);
var
  I: integer;
  divi: real;
  sql: string;
  suma, cant, punit, Desc, sumaImp1, sumaImp2: real;
begin
  if txtPesosTotal.Text = '' then
  begin
    txtPesosTotal.Text := '0';
  end;

  // HAY DESCUENTO $ TOTAL
  if txtPesosTotal.Text <> '' then
  begin
    suma := 0;
    for I := 1 to SgIngredientes.RowCount - 1 do // suma total
      if (SgIngredientes.Cells[2, I] <> '') and
        (SgIngredientes.Cells[3, I] <> '') then
        suma := suma + (StrToFloat(SgIngredientes.Cells[2, I]) *
          StrToFloat(SgIngredientes.Cells[3, I]));
    // suma total cantidad por precio

    if (suma <> 0) then
      divi := (StrToFloat(txtPesosTotal.Text) * 100) / suma; // porcentaje

    for I := 1 to SgIngredientes.RowCount - 1 do // colocar % y $ por item
    begin
      if SgIngredientes.Cells[0, I] <> '' then
      begin
        SgIngredientes.Cells[6, I] := Format('%12.2f', [divi]); // %
        if (SgIngredientes.Cells[2, I] <> '') and
          (SgIngredientes.Cells[3, I] <> '') and
          (SgIngredientes.Cells[6, I] <> '') then
          SgIngredientes.Cells[7, I] :=
            Format('%12.2f', [StrToFloat(SgIngredientes.Cells[5, I]) *
            (divi / 100)]); // $
      end;
    end;
  end;
  // ********************* COLOCAR IMPUESTOS Y TOTAL

  for I := 1 to SgIngredientes.RowCount do
  begin
    if (SgIngredientes.Cells[0, I] <> '') then
    begin
      sql := 'select impuesto1,impuesto2 from articulo where id_articulo=''' +
        Trim(SgIngredientes.Cells[0, I]) + '''';
      PQueryADO(ModuloBD.qSS, sql, 'o',
        'Consulta imp1 e imp2 de tabla articulo');
      if ModuloBD.qSS.RecordCount <> 0 then
      begin
        try
          cant := StrToFloat(SgIngredientes.Cells[2, I]);
        except
          cant := 0;
        end;

        try
          punit := StrToFloat(SgIngredientes.Cells[3, I]);
        except
          punit := 0;
        end;

        try
          if SgIngredientes.Cells[7, I] = '' then
            // VALIDACION PARA EVITAR FLOATING POINT - BY ALEX
            Desc := 0
          else
            Desc := StrToFloat(SgIngredientes.Cells[7, I]);
        except
          Desc := 0;
        end;

        Imp1 := ModuloBD.qSS.fieldbyname('impuesto1').AsFloat / 100;
        Imp2 := ModuloBD.qSS.fieldbyname('impuesto2').AsFloat / 100;
        sumaImp1 := 0;
        sumaImp2 := 0;
        try
          if SgIngredientes.Cells[8, I] = '' then
            // VALIDACION PARA EVITAR EL FLOATING POINT - BY ALEX
            sumaImp1 := sumaImp1 + ((cant * punit) - Desc)
          else
            sumaImp1 := sumaImp1 +
              (((cant * punit) - Desc + StrToFloat(SgIngredientes.Cells[8, I]))
              * Imp1); // LINEA ORIGINAL
        except
        end;

        try
          sumaImp2 := sumaImp2 + (((cant * punit) - Desc) * Imp2);
        except
        end;

        SgIngredientes.Cells[9, I] := Format('%12.2f', [sumaImp1]);
        SgIngredientes.Cells[10, I] := Format('%12.2f', [sumaImp2]);

      end;
    end;
    Application.ProcessMessages;
  end;
  // ********************** COLOCAR SUBTOTAL
  suma := 0;
  for I := 1 to SgIngredientes.RowCount do
    if (SgIngredientes.Cells[5, I] <> '') then
      try
        suma := suma + (StrToFloat(SgIngredientes.Cells[5, I]) -
          StrToFloat(SgIngredientes.Cells[7, I])) +
          StrToFloat(SgIngredientes.Cells[8, I]);
      except
      end;

  sumaImp1 := 0;
  for I := 1 to SgIngredientes.RowCount do
    if (SgIngredientes.Cells[9, I] <> '') then
      try
        sumaImp1 := sumaImp1 + StrToFloat(SgIngredientes.Cells[9, I]);
      except
      end;

  sumaImp2 := 0;
  for I := 1 to SgIngredientes.RowCount do
    if (SgIngredientes.Cells[10, I] <> '') then
      try
        sumaImp2 := sumaImp2 + StrToFloat(SgIngredientes.Cells[10, I]);
      except
      end;

  // SUBTOTAL
  for I := 1 to SgIngredientes.RowCount - 1 do
    if (SgIngredientes.Cells[5, I] <> '') and (SgIngredientes.Cells[7, I] <> '')
      and (SgIngredientes.Cells[8, I] <> '') and
      (SgIngredientes.Cells[9, I] <> '') then
      SgIngredientes.Cells[13, I] :=
        Format('%12.2f', [StrToFloat(SgIngredientes.Cells[5, I]) -
        StrToFloat(SgIngredientes.Cells[7, I]) + StrToFloat(SgIngredientes.Cells
        [8, I]) + StrToFloat(SgIngredientes.Cells[9, I]) +
        StrToFloat(SgIngredientes.Cells[10, I])]);

  lblT.Caption := Format('%12.2f', [suma]);

  SubT.Caption := Format('%12.2m', [suma]);
  sImp1.Caption := Format('%12.2m', [sumaImp1]);
  SImp2.Caption := Format('%12.2m', [sumaImp2]);
  total.Caption := Format('%12.2m', [suma + sumaImp1 + sumaImp2]);

  SgIngredientes.Refresh;
  CalcTotales;
  CalcTotales;

end;

procedure TFrmNFacturaSG.txtRecargoExit(Sender: TObject);
var
  recargo: real;
  suma: real;
  conver: real;
  divi: real;
  aux: real;
  I: integer;
begin
  Tabula;

  if txtRecargo.Text = '' then
  begin
    txtRecargo.Text := '0';
  end;

  if optPorcentaje.Checked = True then
  begin
    if strtoint(txtRecargo.Text) > 100 then
    begin
      Application.Title := 'Advertencia';
      showmessage(' El recargo no puede ser superior a 100 %');
      txtRecargo.Text := '0';
      exit;
    end;
  end;
  if txtRecargo.Text <> '' then
    for I := 1 to SgIngredientes.RowCount - 1 do
      if (SgIngredientes.Cells[2, I] <> '') and
        (SgIngredientes.Cells[3, I] <> '') then
        suma := suma + (StrToFloat(SgIngredientes.Cells[2, I]) *
          StrToFloat(SgIngredientes.Cells[3, I])); // suma cantidad por precio

  if (optPorcentaje.Checked = True) and (txtRecargo.Text <> '') then
    conver := (StrToFloat(txtRecargo.Text) / 100) * suma
  else if (optPesos.Checked = True) and (txtRecargo.Text <> '') then
    // no hay conversion, sólo asignación
    conver := StrToFloat(txtRecargo.Text)
  else if SgIngredientes.Cells[8, SgIngredientes.Row] <> '' then
    conver := StrToFloat(SgIngredientes.Cells[8, SgIngredientes.Row]);

  // DIVIDIR RECARGO / TOTAL
  if (txtRecargo.Text <> '') and (suma <> 0) then
    divi := conver / suma;

  if (SgIngredientes.Cells[8, SgIngredientes.Row] = '') and
    (txtRecargo.Text = '') then // dejar en cero si no escribió nada
    SgIngredientes.Cells[8, SgIngredientes.Row] := '0.00';

  // CARGAR RECARGO EN LA GRILLA
  if txtRecargo.Text <> '' then
    for I := 1 to SgIngredientes.RowCount - 1 do
      if (SgIngredientes.Cells[2, I] <> '') and
        (SgIngredientes.Cells[3, I] <> '') then
        SgIngredientes.Cells[8, I] :=
          Format('%12.2f',
          [(StrToFloat(SgIngredientes.Cells[2, I]) *
          StrToFloat(SgIngredientes.Cells[3, I])) * (divi)]);

  // SUBTOTAL
  for I := 1 to SgIngredientes.RowCount - 1 do
    if (SgIngredientes.Cells[5, I] <> '') and (SgIngredientes.Cells[7, I] <> '')
      and (SgIngredientes.Cells[8, I] <> '') and
      (SgIngredientes.Cells[9, I] <> '') then
      SgIngredientes.Cells[13, I] :=
        Format('%12.2f', [StrToFloat(SgIngredientes.Cells[5, I]) -
        StrToFloat(SgIngredientes.Cells[7, I])
         +StrToFloat(sgingredientes.Cells[8,i])
        + StrToFloat(SgIngredientes.Cells[9, I]) +
        StrToFloat(SgIngredientes.Cells[10, I])]);

  SgIngredientes.Refresh;
  CalcTotales;

end;

procedure TFrmNFacturaSG.cbx_clasificacionExit(Sender: TObject);
begin
  SgIngredientes.SetFocus;
end;

procedure TFrmNFacturaSG.SgIngredientesClick(Sender: TObject);
var
  id, ila, Iva, ult_precio, s, ucompra, ureceta: String;
  utilizable, cantidad: real;
begin
  Id_Temp := SgIngredientes.Rows[SgIngredientes.Row].strings[0];

  LblValorAnt.Caption := SgIngredientes.Rows[SgIngredientes.Row].strings[3];
  if USA_DESPERDICIO = True then
  Begin
    if (SgIngredientes.Row > 0) and
      (SgIngredientes.Rows[SgIngredientes.Row].strings[0] <> '') then
    Begin
      s := 'select id_Articulo,impuesto1,impuesto2,precio from articulo where id_articulo='
        + SgIngredientes.Rows[SgIngredientes.Row].strings[0];
      PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'ID_LOCAL OC: WebService');

      ila := ModuloBD.qSS_Q1.fieldbyname('impuesto2').AsString;
      Iva := ModuloBD.qSS_Q1.fieldbyname('impuesto1').AsString;
      ult_precio := ModuloBD.qSS_Q1.fieldbyname('precio').AsString;
      id := ModuloBD.qSS_Q1.fieldbyname('id_articulo').AsString;

      s := 'select cu.INVXUTILIZABLE as usa,u.ABREV as unid,' +
        'u2.NOMBRE as compra,u3.nombre as receta ' +
        'from conversion_unid cu,unidad u,unidad u2, unidad u3 ' +
        'where cu.ID_UNID_INVENTARIO=u.ID_UNIDAD and cu.ID_UNID_COMPRA=u2.ID_UNIDAD '
        + 'and cu.ID_UNID_RECETA=u3.ID_UNIDAD ' + 'and cu.id_articulo=' +
        SgIngredientes.Rows[SgIngredientes.Row].strings[0];
      PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'ID_LOCAL OC: WebService');
      if Trim(SgIngredientes.Rows[SgIngredientes.Row].strings[2]) = '' then
        cantidad := 0
      Else
        cantidad := StrToFloat(SgIngredientes.Rows[SgIngredientes.Row]
          .strings[2]);

      utilizable := ModuloBD.qSS_Q1.fieldbyname('usa').AsFloat * cantidad;
      ucompra := ModuloBD.qSS_Q1.fieldbyname('compra').AsString;
      ureceta := ModuloBD.qSS_Q1.fieldbyname('receta').AsString;
      SgIngredientes.ShowHint := True;
      SgIngredientes.Hint := 'Articulo : ' + id + chr(13) + 'Costo : ' +
        ult_precio + chr(13) + 'Iva : ' + Iva + chr(13) + 'Ila : ' + ila +
        chr(13) + 'Unidad Inv : ' + ModuloBD.qSS_Q1.fieldbyname('unid').AsString
        + chr(13) + 'Utilizable : ' + FloatToStr(utilizable) + chr(13) +
        'Unid. Compra : ' + ucompra + chr(13) + 'Unid. Receta : ' + ureceta;
    End;
  End;
end;

procedure TFrmNFacturaSG.SgIngredientesColumnMoved(Sender: TObject;
  FromIndex, ToIndex: integer);
begin
  if SgIngredientes.Col = 2 then
    showmessage('Salgo de la columna 2');

end;

procedure TFrmNFacturaSG.SgIngredientesDblClick(Sender: TObject);
var
  Alineacion: TAlignment;
begin
  Alineacion := taRightJustify; // inicio Alejandra
  LblValorAnt.Caption := SgIngredientes.Rows[SgIngredientes.Row].strings[3];
  // fin Alejandra
end;

procedure TFrmNFacturaSG.Fecha_VcmtoExit(Sender: TObject);
Var
  fecha1, fecha2: string;
  dia1, dia2: TDateTime;
begin

  FormatSettings.DateSeparator := '-';
  FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

  fecha1 := DateToStr(Fecha.DateTime);
  fecha2 := DateToStr(Fecha_Vcmto.DateTime);
  dia1 := EncodeDate(strtoint(Copy(fecha1, 1, 4)), strtoint(Copy(fecha1, 6, 2)),
    strtoint(Copy(fecha1, 9, 2)));
  dia2 := EncodeDate(strtoint(Copy(fecha2, 1, 4)), strtoint(Copy(fecha2, 6, 2)),
    strtoint(Copy(fecha2, 9, 2)));

  if dia2 < dia1 then
  begin
    showmessage
      ('La fecha de vencimiento no puede ser menor que la fecha de emisión');
    Fecha_Vcmto.SetFocus;
  end;
end;

procedure TFrmNFacturaSG.SgIngredientesDrawCell(Sender: TObject;
  ACol, ARow: integer; Rect: TRect; State: TGridDrawState);
var
  Alineacion: TAlignment;
begin
  Alineacion := taRightJustify;

  if (ARow = FilPinta) then
  begin
    SgIngredientes.Canvas.Brush.Color := ClRed;
    SgIngredientes.Canvas.FillRect(SgIngredientes.CellRect(ACol, FilPinta));
  end;
end;

procedure TFrmNFacturaSG.SgIngredientesExit(Sender: TObject);
var
  fechaVencimiento: Tdate;
begin
  if SgIngredientes.Row = 0 then
    exit;

  if (Trim(SgIngredientes.Cells[2, SgIngredientes.Row]) <> '') and
    (SgIngredientes.Cells[3, SgIngredientes.Row] <> '') then
  begin
    SgIngredientes.Cells[5, SgIngredientes.Row] :=
      Format('%12.2f', [StrToFloat(SgIngredientes.Cells[2, SgIngredientes.Row])
      * StrToFloat(SgIngredientes.Cells[3, SgIngredientes.Row])]);
  end;

  if SgIngredientes.Cells[1, SgIngredientes.Row] = '' then
    SgIngredientes.Cells[2, SgIngredientes.Row] := '0.00';

end;

procedure TFrmNFacturaSG.SgIngredientesGetEditMask(Sender: TObject;
  ACol, ARow: integer; var Value: string);
begin
  if ACol = 14 then
    Value := '##-##-####';
end;

procedure TFrmNFacturaSG.Bt_RechazaClick(Sender: TObject);
Var
  s, IdLocal: string;
  WS_EstadoFactura: webServicePortType;
  I, KeyLocal: integer;
  NombreLocal, RutLocal, IdOrden: string;
begin
  if MessageDlg
    ('¿Está seguro que quiere RECHAZAR la factura enviada de EasyCloud?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
    s := 'select id_local,nombre,rut from conf_sistema';
    PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'ID_LOCAL OC: WebService');
    IdLocal := ModuloBD.qSS_Q1.fieldbyname('id_local').AsString;
    NombreLocal := ModuloBD.qSS_Q1.fieldbyname('nombre').AsString;
    RutLocal := ModuloBD.qSS_Q1.fieldbyname('rut').AsString;

    KeyLocal := NumOrga(UpperCase(IdLocal + NombreLocal + RutLocal));

    WS_EstadoFactura := GetwebServicePortType();
    WS_EstadoFactura.RecibeEstadoFactura(IntToStr(KeyLocal),
      Txt_IdFacturaCentralizador.Text, IdLocal, '5');

    // enganchar la orden de compra
    s := 'select id_orden from factura where id_factura=' + txt_idfactura.Text;
    PQueryADO(ModuloBD.qSS, s, 'o', '');
    IdOrden := ModuloBD.qSS.fieldbyname('id_orden').AsString;

    s := 'UPDATE orden set factura=''E'' where id_orden=' + IdOrden;
    PQueryADO(ModuloBD.qSS, s, 'e', '');

    // Eliminar la factura de las tablas: FACTURA ---> DETALLE_FACTURA
    s := 'delete from factura where id_factura = ' + txt_idfactura.Text;
    PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Eliminando factura rechazada');

    s := 'delete from detalle_factura where id_factura = ' + txt_idfactura.Text;
    PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Eliminando factura rechazada');

    Orden.Clear;
    Prov.Clear;
    Dv.Clear;
    Factura.Clear;
    total.Caption := '0';
    Rut.Clear;
    for I := 1 to SgIngredientes.RowCount - 1 do
      SgIngredientes.Rows[I].Clear;

    SgIngredientes.RowCount := 2;
    sgc.RowCount := 2;
    modalresult := 1;
    FrmMFactura.qSS_QOrden.close;
    FrmMFactura.qSS_QOrden.open;
    tipo := '';
    qSS_Qprov.close;
    qSS_Qinserta.close;
    qSS_Qartprov.close;
    qSS_Qlee.close;
    qSS_Qart.close;
    ModuloBD.qSS_Qlee1.close;
    ModuloBD.qSS_Qguarda.close;
    qSS_NFactura.close;
    qSS_Qartprov1.close;
    ModuloBD.qSS_Qguarda1.close;
  end;

end;

end.
