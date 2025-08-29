unit UFrmNFacturaSG;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, Db, DBGrids, ComCtrls, shared, decgral,
  ufrmutilitarios, REST.Types, EncdDecd, json, math,
  Buttons, Sndkey32, DBCtrls, Vcl.ExtCtrls, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdHTTP, IdIOHandler, IdIOHandlerStream,
  IdIOHandlerSocket, IdIOHandlerStack, IdSSL, IdSSLOpenSSL, System.StrUtils,
  Data.Win.ADODB, IPPeerClient, REST.Client, Data.Bind.Components,
  Data.Bind.ObjectScope, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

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
    Qprov: TADOQuery;
    Qinserta: TADOQuery;
    Qartprov: TADOQuery;
    QartprovId_Tabla: TIntegerField;
    QartprovId_Proveedor: TIntegerField;
    QartprovID_Articulo: TIntegerField;
    QartprovPrecio: TCurrencyField;
    QartprovCantidad: TStringField;
    QartprovUnidad_compra: TStringField;
    Qartprov1: TADOQuery;
    Qartprov1Id_articulo: TIntegerField;
    Qartprov1Nombre: TStringField;
    Qartprov1Precio: TCurrencyField;
    Qartprov1Id_bodega: TIntegerField;
    Qartprov1Id_grupo: TIntegerField;
    Qartprov1Descripcion: TStringField;
    Qartprov1Periodo: TIntegerField;
    Aceptar: TButton;
    Cancelar: TButton;
    GroupBox1: TGroupBox;
    label2: TLabel;
    Factura: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    Prov: TEdit;
    Qart: TADOQuery;
    QartId_articulo: TIntegerField;
    QartNombre: TStringField;
    QartPrecio: TCurrencyField;
    QartId_bodega: TIntegerField;
    QartId_grupo: TIntegerField;
    QartDescripcion: TStringField;
    QartPeriodo: TIntegerField;
    Orden: TEdit;
    Qlee: TADOQuery;
    Label6: TLabel;
    Qguarda: TADOQuery;
    Qlee1: TADOQuery;
    QleeId_conversion: TIntegerField;
    Qleeid_articulo: TIntegerField;
    Qleeid_unid_compra: TIntegerField;
    QleeId_unid_inventario: TIntegerField;
    QleeId_unid_receta: TIntegerField;
    QleePrecio: TCurrencyField;
    Qleeid_unidad: TIntegerField;
    QleeNombre: TStringField;
    QleeAbrev: TStringField;
    QinsertaId_orden: TIntegerField;
    QinsertaNorden: TIntegerField;
    QinsertaId_proveedor: TIntegerField;
    QinsertaFecha_Creacion: TDateField;
    QinsertaEstado: TStringField;
    QinsertaObservacion: TStringField;
    QinsertaFecha_Modificacion: TDateField;
    QinsertaId_operador: TIntegerField;
    QinsertaTotal_Orden: TCurrencyField;
    NFactura: TADOQuery;
    NFacturaId_factura: TIntegerField;
    NFacturaNFactura: TStringField;
    NFacturaId_proveedor: TIntegerField;
    NFacturaFecha: TDateField;
    NFacturaTotal: TCurrencyField;
    Label1: TLabel;
    CodProv: TEdit;
    Label7: TLabel;
    Fecha: TDateTimePicker;
    Label8: TLabel;
    Edit1: TEdit;
    Label9: TLabel;
    NFacturaObservacion: TStringField;
    NFacturaObservacionUsuario: TStringField;
    Qguarda1: TADOQuery;
    Rut: TEdit;
    Dv: TEdit;
    QleeInvXCompra: TFloatField;
    QleeRecetaXInv: TFloatField;
    Button1: TButton;
    QartSmin: TFloatField;
    QartSmax: TFloatField;
    QartSfinal: TFloatField;
    QartMarca: TIntegerField;
    QartImpuesto1: TFloatField;
    QartImpuesto2: TFloatField;
    Articulo: TADOTable;
    sImp1: TLabel;
    SImp2: TLabel;
    SubT: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Config: TADOTable;
    BElimina: TButton;
    TFactura: TADOTable;
    Oper: TADOTable;
    Qart2: TADOQuery;
    Qart2id_articulo: TIntegerField;
    Qart2Nombre: TStringField;
    Qart2Precio: TCurrencyField;
    Qart2Id_bodega: TIntegerField;
    Qart2Id_grupo: TIntegerField;
    Qart2Descripcion: TStringField;
    Qart2Periodo: TIntegerField;
    Qart2Marca: TIntegerField;
    Qart2id_proveedor: TIntegerField;
    Qart2Giro: TStringField;
    Qart2Direccion: TStringField;
    Qart2Comuna: TStringField;
    Qart2Ciudad: TStringField;
    Qart2Telefono_Op1: TStringField;
    Qart2Telefono_Op2: TStringField;
    Qart2Fecha_ingreso: TStringField;
    Qart2Fecha_mod: TDateField;
    Qart2Id_Tabla: TIntegerField;
    Qart2id_proveedor_1: TIntegerField;
    Qart2id_articulo_1: TIntegerField;
    Qart2Precio_1: TCurrencyField;
    Qart2Cantidad: TStringField;
    Qart2Unidad_compra: TStringField;
    Qart2Nombre_1: TStringField;
    Qart2Rut: TIntegerField;
    Qart2Dv: TStringField;
    Qart2Sinicial: TFloatField;
    Qart2Smin: TFloatField;
    Qart2Smax: TFloatField;
    Qart2Sfinal: TFloatField;
    Qart2Impuesto1: TFloatField;
    Qart2Impuesto2: TFloatField;
    QActPrecio: TADOQuery;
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
    QBarra: TADOQuery;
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
    Q1: TADOQuery;
    Q2: TADOQuery;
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
    Q_Clasificacion: TADOQuery;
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
    QShowFactura: TADOQuery;
    QlockFactura: TADOQuery;
    id_facturaImprimir: TEdit;
    TFlete: TLabel;
    Label23: TLabel;
    Label22: TLabel;
    Bawi: TIdHTTP;
    QuerySofland: TADOQuery;
    QueryDetalle: TADOQuery;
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
    Qart2flete: TFloatField;
    GroupBox4: TGroupBox;
    reduce_Imp: TRadioButton;
    reduce_ninguno: TRadioButton;
    Reduce_Harina: TRadioButton;
    Reduce_Carnes: TRadioButton;
    fecha_valida: TDateTimePicker;
    Qprovid_proveedor: TAutoIncField;
    QprovRUT: TIntegerField;
    QprovDV: TWideStringField;
    QprovNOMBRE: TWideStringField;
    QprovGIRO: TWideStringField;
    QprovDIRECCION: TWideStringField;
    QprovCOMUNA: TWideStringField;
    QprovCIUDAD: TWideStringField;
    QprovTELEFONO_OP1: TWideStringField;
    QprovTELEFONO_OP2: TWideStringField;
    QprovFECHA_INGRESO: TWideStringField;
    QprovFECHA_MOD: TDateField;
    Qprovid_local: TIntegerField;
    QprovSUBIDA_CLOUD: TIntegerField;
    ArticuloID_ARTICULO: TAutoIncField;
    ArticuloNOMBRE: TWideStringField;
    Articuloprecio: TBCDField;
    ArticuloSINICIAL: TFloatField;
    ArticuloSMIN: TFloatField;
    ArticuloSMAX: TFloatField;
    ArticuloID_BODEGA: TIntegerField;
    ArticuloID_GRUPO: TIntegerField;
    ArticuloDESCRIPCION: TWideStringField;
    ArticuloSFINAL: TFloatField;
    ArticuloPERIODO: TIntegerField;
    ArticuloMARCA: TIntegerField;
    ArticuloIMPUESTO1: TFloatField;
    ArticuloIMPUESTO2: TFloatField;
    Articuloactivo: TIntegerField;
    ArticuloULTPRECIO: TFloatField;
    ArticuloID_RECETA: TIntegerField;
    Articulocostoini: TBCDField;
    Articulocostoini_anterior: TBCDField;
    Articuloid_artpadre: TIntegerField;
    ArticuloCODIGO_BARRA_UCOMPRA: TWideStringField;
    ArticuloCODIGO_BARRA_UINVENTARIO: TWideStringField;
    ArticuloDIAS_REFRIGERADO: TIntegerField;
    ArticuloDIAS_DESCONGELACION: TIntegerField;
    ArticuloDIAS_CONGELACION: TIntegerField;
    ArticuloDIAS_SECO: TIntegerField;
    Articulocodigo_softland: TWideStringField;
    Articuloflete: TBCDField;
    ArticuloTRANSFORMADO: TIntegerField;
    Articuloreduce_imp: TIntegerField;
    ArticuloSUBIDA_CLOUD: TIntegerField;
    ArticuloELIMINADO: TIntegerField;
    ArticuloDIAS_VENCIMIENTO: TIntegerField;
    OperID_TRANSACCION: TAutoIncField;
    OperID_OPERADOR: TIntegerField;
    OperLOGIN: TWideStringField;
    OperID_TIPO_REGISTRO: TIntegerField;
    OperN_REGISTRO: TIntegerField;
    OperFECHA: TDateField;
    OperOBSERVACION: TWideStringField;
    OperHORA: TBytesField;
    OperID_MESA: TIntegerField;
    OperID_producto: TIntegerField;
    OperTURNO: TIntegerField;
    OperNUMERO_IP: TWideStringField;
    OperSUBIDA_CLOUD: TIntegerField;
    OperHORA_DIGITADO: TBytesField;
    OperESTADO: TWideStringField;
    TFacturaID_FACTURA: TAutoIncField;
    TFacturaNFACTURA: TWideStringField;
    TFacturaID_PROVEEDOR: TIntegerField;
    TFacturaFECHA: TDateField;
    TFacturaTOTAL: TFloatField;
    TFacturaOBSERVACION: TWideStringField;
    TFacturaOBSERVACIONUSUARIO: TWideStringField;
    TFacturaIMP1: TFloatField;
    TFacturaIMP2: TFloatField;
    TFacturaPAGADO: TIntegerField;
    TFacturaCOMENTARIO: TWideStringField;
    TFacturatipopago: TWideStringField;
    TFacturaID_MOV: TIntegerField;
    TFacturaFecha_Sistema: TDateField;
    TFacturaDESC_PORCENT: TIntegerField;
    TFacturadesc_monto: TBCDField;
    TFacturaRECARGO_PORCENT: TIntegerField;
    TFacturarecargo_monto: TBCDField;
    TFacturaFECHA_VENCIMIENTO: TDateField;
    TFacturaID_CLASIFICACIONCOMPRA: TIntegerField;
    TFacturaID_ORDEN: TIntegerField;
    TFacturaID_FACTURACENTRALIZADOR: TIntegerField;
    TFacturaESTADOCENTRALIZADOR: TWideStringField;
    TFacturaSUBIDA_CLOUD: TIntegerField;
    TFacturabanco: TWideStringField;
    TFacturanumero_cuenta: TWideStringField;
    TFacturanumero_documento: TWideStringField;
    TFacturafecha_pago: TDateField;
    TFacturatotalflete: TBCDField;
    TFacturareduce_imp: TIntegerField;
    ConfigID_CONF: TAutoIncField;
    ConfigRUT: TWideStringField;
    ConfigNOMBRE: TWideStringField;
    ConfigDIRECCION: TWideStringField;
    Configsincronizador: TIntegerField;
    ConfigTELEFONO: TWideStringField;
    ConfigFAX: TWideStringField;
    Configemail: TWideStringField;
    ConfigLOGO: TBlobField;
    ConfigRUTCONTACTO: TWideStringField;
    ConfigCONTACTO: TWideStringField;
    ConfigTEL_CONTACTO: TWideStringField;
    ConfigOBSERVACION: TWideStringField;
    ConfigDIAFISCAL: TDateField;
    ConfigCOMISION: TFloatField;
    ConfigERROR: TWideStringField;
    ConfigIMP: TFloatField;
    ConfigPIE1: TWideStringField;
    ConfigPIE2: TWideStringField;
    ConfigPIE3: TWideStringField;
    ConfigPIE4: TWideStringField;
    ConfigPIE5: TWideStringField;
    ConfigPIE6: TWideStringField;
    ConfigPIE7: TWideStringField;
    ConfigPIE8: TWideStringField;
    ConfigPIE9: TWideStringField;
    ConfigPIE10: TWideStringField;
    ConfigCUENTACIERRE: TIntegerField;
    ConfigBD: TIntegerField;
    Configversion: TIntegerField;
    Configcodigo: TWideStringField;
    Configw: TIntegerField;
    Configcosteo: TIntegerField;
    Configarqueo: TIntegerField;
    ConfigIVA: TFloatField;
    Confignservidor: TWideStringField;
    Configid_local: TIntegerField;
    Configglosa_convenio: TWideStringField;
    Configpie_adicional: TWideMemoField;
    ConfigFOLIO: TIntegerField;
    ConfigCIERRE_INICIADO: TIntegerField;
    Configcierre_turno: TIntegerField;
    Configcierre_diario: TIntegerField;
    ConfigPRECIERRE: TIntegerField;
    ConfigNOMBRE_CLIENTE: TWideStringField;
    ConfigRUT_CLIENTE: TIntegerField;
    ConfigDV_CLIENTE: TWideStringField;
    ConfigVALOR_TIPO_CAMBIO: TFloatField;
    ConfigFOLIO_MONITOR: TIntegerField;
    ConfigCOMUNA: TWideStringField;
    ConfigCIUDAD: TWideStringField;
    ConfigACTIVIDAD_ECONOMICA: TWideStringField;
    ConfigID_LOCAL_SII: TIntegerField;
    ConfigRUT_DOCTO_ELECTRONICO: TIntegerField;
    ConfigDV_DOCTO_ELECTRONICO: TWideStringField;
    ConfigNOMBRE_DOCTO_ELECTRONICO: TWideStringField;
    ConfigGIRO_DOCTO_ELECTRONICO: TWideStringField;
    ConfigCARPETA_DOCTO_ELECTRONICO: TWideStringField;
    ConfigOFICINA_SII_DOCTO_ELECTRONICO: TWideStringField;
    ConfigRESOLUCION_SII: TWideStringField;
    ConfigURL_CONSULTA_BOLETA: TWideStringField;
    ConfigURL_SERVICIO_SCOTIAPESOS: TWideStringField;
    ConfigCASA_MATRIZ_DTE: TWideStringField;
    ConfigCALLE_CASA_MATRIZ_DTE: TWideStringField;
    ConfigCOMUNA_CASA_MATRIZ_DTE: TWideStringField;
    ConfigCIUDAD_CASA_MATRIZ_DTE: TWideStringField;
    ConfigURL_FACTURACION_ACEPTA: TWideStringField;
    ConfigURL_ECOMMERCE: TWideStringField;
    ConfigURL_SERVIDOR_IMPRESION: TWideStringField;
    ConfigPUERTO_SERVIDOR_IMPRESION: TWideStringField;
    ConfigURL_SERVIDOR_SUBE_CLOUD: TWideStringField;
    Configtiempo_alert_1: TIntegerField;
    Configtiempo_alert_2: TIntegerField;
    Configtiempo_alert_3: TIntegerField;
    ConfigSUBE_COSTOS_STOCK: TIntegerField;
    ConfigCOMUNA_LOCAL: TWideStringField;
    ConfigCIUDAD_LOCAL: TWideStringField;
    ConfigCODIGO_VERSION: TWideStringField;
    Configruta_transformacion: TWideStringField;
    ConfigVERSION_MINIMA_TABLET: TWideStringField;
    ConfigVERSION_ACTUAL_TABLET: TWideStringField;
    ConfigESTADO_CLIENTE_PAGO: TIntegerField;
    ConfigFBH_ID: TIntegerField;
    Configid_cloud: TWideStringField;
    Configv_servicios_bajada: TWideStringField;
    Configv_servicios_subida: TWideStringField;
    Configurl_onepay: TWideStringField;
    ConfigURL_SERVIDOR_BAJA_CLOUD: TWideStringField;
    Configestado_sincronizacion: TIntegerField;
    Configultima_sincronizacion: TDateTimeField;
    ConfigCONEX_CLOUD: TIntegerField;
    ConfigURL_SERVIDOR_WS: TWideStringField;
    ConfigCIERREDIAFISCAL: TDateField;
    ConfigKEY_AUTORIZACION_TBK: TWideStringField;
    ConfigURL_POS_TBK: TWideStringField;
    ConfigCAMPO_DOCUMENTO_MAQUIPAN: TWideStringField;
    ConfigCAMPO_DOCUMENTO_TRANSBANK: TWideStringField;
    ConfigSUBIDA_CLOUD: TIntegerField;
    ConfigZONA_HORARIA: TWideStringField;
    ConfigURL_TIMEZONE_API: TWideStringField;
    ConfigDIFERENCIA_MIN_WAR: TIntegerField;
    ConfigDIFERENCIA_MIN_APK: TIntegerField;
    ConfigURL_CENTRAL: TWideStringField;
    ConfigURL_SERVICIO_IMPRESION: TWideStringField;
    ConfigURL_API_FUNCIONARIOS_PDV: TStringField;
    ConfigID_COMISION: TStringField;
    ConfigAPI_KEY_FUNCIONARIOS: TStringField;
    ConfigURL_API_HOTELES_PDV: TStringField;
    ConfigAPI_KEY_HOTELES: TStringField;
    ConfigTOKEN_HOTELES: TStringField;
    btnsubriocenpdf: TButton;
    RESTClient: TRESTClient;
    RESTRequest: TRESTRequest;
    RESTResponse: TRESTResponse;
    OpenDialog1: TOpenDialog;
    btndescargaroc: TButton;
    memartborrar: TFDMemTable;
    memartborrarcodart: TStringField;
    memartborrarcant: TFloatField;
    reduce_otros: TRadioButton;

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
    procedure Edit1Exit(Sender: TObject);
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
    procedure btnsubriocenpdfClick(Sender: TObject);
    procedure btndescargarocClick(Sender: TObject);
    procedure reduce_otrosClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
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
    function LogFactura(squery, detalle: string): Boolean;
    function LastId: integer;
    function semodificodetalle(codigo, cantidad: string): Boolean;
    procedure traerreduceimp(elidart: string);
    function reduceimpuesto(elidart: string): Boolean;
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
  USA_RECALCULO_COSTO: Boolean;

Procedure ActTotales;
procedure SetProveedor;

// procedure calcTotales;
function CorrelativoFactura: integer;

implementation

uses UFrmMArticulos, UFrmMProv, UFrmMFactura, UFormArticulo1, UFrmIngArt, MAIN,
     DmBD, UFormNuevaGuia, UFrmAyuda, EasyCloud, UFrmRptFacturaD,
     UfrmSelecOCFactura, UFormFacturaOC,
     FrmAlertaInvPausado, UDescargasOC;

{$R *.DFM}

var
  ID_FacturaTxt: String;
  paso: Boolean;
  impuesto_editado: integer;

function EncodeFile(const FileName: string): AnsiString;
var
  stream: TMemoryStream;
begin
  stream := TMemoryStream.Create;
  try
    stream.LoadFromFile(FileName);
    result := EncodeBase64(stream.Memory, stream.Size);
  finally
    stream.Free;
  end;
end;

procedure DecodeFile(const base64: AnsiString; const FileName: string);
var
  stream: TBytesStream;
begin
  stream := TBytesStream.Create(DecodeBase64(base64));
  try
    stream.SaveToFile(FileName);
  finally
    stream.Free;
  end;
end;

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
  s, sql, ss, IdFactura: string;
begin
  // USA_FECHA_VENCIMIENTO := True;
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
    Qart.sql.Clear;
    Qart.sql.Add('Select * from articulo order by nombre');
    Qart.open;
    Qprov.open;
    for I := 1 to SgIngredientes.RowCount do
    begin
      SgIngredientes.Rows[I].Clear;
    end;

    // BY HSB
    s := 'select codigo,valor,activo from parametro where codigo=248';
    ModuloBD.qSS_Query1.Close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    ModuloBD.qSS_Query1.open;

    if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then
    begin
      s := 'select diafiscal from conf_sistema ';
      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s);
      ModuloBD.qSS_Query1.open;

      Fecha.date := ModuloBD.qSS_Query1.FieldByName('diafiscal').Asdatetime;
      Fecha_Vcmto.date := ModuloBD.qSS_Query1.FieldByName('diafiscal')
        .Asdatetime;

    end
    else
    begin
      Fecha.date := date;
      Fecha_Vcmto.date := date;
    end;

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
      Label22.Visible := False;
      Label23.Visible := False;
      TFlete.Visible := False;
    end;
    If USA_FECHA_VENCIMIENTO = False Then
    Begin
      SgIngredientes.ColWidths[14] := -1;
    End;

    SgIngredientes.Rows[0] := sg;
    sgc.Rows[0] := sg;
    sg.Free;
    TabulaOC;
    if tipo = 'Editar' then
    begin
      Qprov.open;
      for I := 1 to SgIngredientes.RowCount do
      begin
        SgIngredientes.Rows[I].Clear;
      end;
      Fecha.date := date;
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
      SgIngredientes.FixedRows := 0;
      sgc.Rows[0] := sg;
      sg.Free;
      Qprov.Close;
      Qprov.open;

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

      Qlee1.sql.Clear;
      Qlee1.sql.Add('Select * from proveedor p, factura f where ' +
        ' f.id_factura = ' + IdFactura // FrmMFactura.QOrdenid_factura.AsString
        + ' and f.id_proveedor = p.id_proveedor');
      Qlee1.open;
      Impuesto1 := Qlee1.FieldByName('Imp1').AsFloat;
      Impuesto2 := Qlee1.FieldByName('Imp2').AsFloat;
      eId_mov.Text := Qlee1.FieldByName('id_mov').AsString;
      Fecha.date := Qlee1.FieldByName('fecha').Asdatetime;
      // FrmMFactura.qordenfecha.AsDateTime;
      Qprov.Filter := 'id_proveedor=' + Qlee1.FieldByName
        ('id_proveedor').AsString;
      Qprov.Filtered := True;
      if (Qprov.RecordCount > 0) and (Qprov.RecordCount < 2) then
      begin
        SetProveedor;
      end;

      Factura.Text := Qlee1.FieldByName('Nfactura').AsString;
      Tot := Qlee1.FieldByName('Total').AsFloat;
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

      if (ModuloBD.qSS4.FieldByName('desc_porcent').AsString <> '') and
        (ModuloBD.qSS4.FieldByName('desc_porcent').AsString <> '0') then
      begin
        optDescuentoTotal.Checked := True;
        txtDescuentoTotal.Text := ModuloBD.qSS4.FieldByName
          ('desc_porcent').AsString;
      end;
      if (ModuloBD.qSS4.FieldByName('desc_monto').AsString <> '') and
        (ModuloBD.qSS4.FieldByName('desc_monto').AsString <> '0') then
      begin
        optPesosTotal.Checked := True;
        txtPesosTotal.Text :=
          FloatToStr(ModuloBD.qSS4.FieldByName('desc_monto').AsFloat);
      end;
      if (ModuloBD.qSS4.FieldByName('recargo_porcent').AsString <> '') and
        (ModuloBD.qSS4.FieldByName('recargo_porcent').AsString <> '0') then
      begin
        optPorcentaje.Checked := True;
        txtRecargo.Text := ModuloBD.qSS4.FieldByName('recargo_porcent')
          .AsString;
      end;
      if (ModuloBD.qSS4.FieldByName('recargo_monto').AsString <> '') and
        (ModuloBD.qSS4.FieldByName('recargo_monto').AsString <> '0') then
      begin
        optPesos.Checked := True;
        txtRecargo.Text :=
          FloatToStr(ModuloBD.qSS4.FieldByName('recargo_monto').AsFloat);
      end;
      if (ModuloBD.qSS4.FieldByName('Fecha_vencimiento').AsString <> '') then
      begin
        Fecha_Vcmto.date :=
          StrToDate(ModuloBD.qSS4.FieldByName('Fecha_vencimiento').AsString);
      end;
      if (ModuloBD.qSS4.FieldByName('id_clasificacioncompra').AsString <> '')
      then
      begin
        cbx_clasificacion.KeyValue := ModuloBD.qSS4.FieldByName
          ('id_clasificacioncompra').AsInteger;
      end;
      if (ModuloBD.qSS4.FieldByName('id_orden').AsString <> '') and
        (ModuloBD.qSS4.FieldByName('id_orden').AsString <> '0') then
      begin
        vengo_deOC.Caption := ModuloBD.qSS4.FieldByName('id_orden').AsString;
      end;

      if (ModuloBD.qSS4.FieldByName('reduce_imp').AsInteger = 3) then
      begin
        reduce_Imp.Checked := True;
        impuesto_editado := 3;
      end;

      if (ModuloBD.qSS4.FieldByName('reduce_imp').AsInteger = 1) then
      begin
        Reduce_Carnes.Checked := True;
        impuesto_editado := 1;
      end;

      if (ModuloBD.qSS4.FieldByName('reduce_imp').AsInteger = 2) then
      begin
        Reduce_Harina.Checked := True;
        impuesto_editado := 2;
      end;

      if (ModuloBD.qSS4.FieldByName('reduce_imp').AsInteger = 4) then
      begin
        reduce_otros.Checked := True;
        impuesto_editado := 4;
      end;

      if (ModuloBD.qSS4.FieldByName('reduce_imp').AsInteger = 0) then
      begin
        reduce_ninguno.Checked := True;
        impuesto_editado := 0;
      end;

      Tabula;

      // ** fin recuperar datos

      Qlee1.sql.Clear;
      Qlee1.sql.Add
        ('Select * from detalle_factura d, articulo a, conversion_unid c,unidad u'
        + ' where id_factura = ' + IdFactura +
        ' and d.id_articulo = a.id_articulo and a.id_articulo= c.id_articulo' +
        '  and c.id_unid_compra = u.id_unidad');
      Qlee1.open;
      Qlee1.First;

      // LINEA AGREGADA
      txtID.Text := Qlee1.FieldByName('id_factura').AsString;
      txt_idfactura.Text := txtID.Text;
      for I := 1 to Qlee1.RecordCount do
      begin
        FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
        vimp2 := 0;
        vimp1 := 0;
        vSubtotal := Qlee1.FieldByName('precio').AsFloat *
          Qlee1.FieldByName('cantidad').AsFloat;
        vimp1 := Qlee1.FieldByName('Imp1').AsFloat;
        vimp2 := Qlee1.FieldByName('Imp2').AsFloat;
        porcent_descto := Qlee1.FieldByName('desc_porc').AsFloat;
        sg := TStringList.Create;
        with sg do
        begin
          Add(Qlee1.FieldByName('id_articulo').AsString);
          Add(Qlee1.FieldByName('nombre').AsString);
          Add(FloatToStr(StrToFloatdef(Qlee1.FieldByName('Cantidad')
            .AsString, 0)));
          Add(FloatToStr(StrToFloatdef(Qlee1.FieldByName('Precio')
            .AsString, 0)));
          Add(Qlee1.FieldByName('Abrev').AsString);
          Add(FloatToStr(vSubtotal));
          Add(FloatToStr(porcent_descto)); // LINEA AGREGADA
          Add(FloatToStr(Qlee1.FieldByName('desc_monto').AsFloat));
          // LINEA AGREGADA
          Add(FloatToStr(Qlee1.FieldByName('recargo_monto').AsFloat));
          // LINEA AGREGADA
          Add(FloatToStr(vimp1));
          Add(FloatToStr(vimp2));
          Add(IntToStr(Qlee1.FieldByName('fleteunit').AsInteger));
          Add(IntToStr(Qlee1.FieldByName('fleteunit').AsInteger *
            Qlee1.FieldByName('Cantidad').AsInteger));
          total1 := (vSubtotal + Qlee1.FieldByName('recargo_monto').AsFloat +
            vimp1 + vimp2) - Qlee1.FieldByName('desc_monto').AsFloat;
          Add(FloatToStr(total1));
          Add(formatdatetime('dd-mm-yyyy',
            Qlee1.FieldByName('Fecha_vencimiento').Asdatetime));
        end;

        vSubtotal := round(Tot);
        vimp1 := round(Impuesto1);
        vimp2 := round(Impuesto2);
        SubImp1 := vimp1;
        SubImp2 := vimp2;

        SgIngredientes.Rows[I] := sg;

        sgc.Rows[I] := sg;
        sg.Free;
        SgIngredientes.RowCount := SgIngredientes.RowCount + 1;
        sgc.RowCount := SgIngredientes.RowCount + 1;
        Qlee1.Next;
      end;

      // Sgc.RowCount:= SgIngredientes.RowCount-1;
      // SgIngredientes.RowCount:= SgIngredientes.RowCount-1;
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
  CalcTotales;

  if not Q_Clasificacion.Active then
    Q_Clasificacion.Active := True;

  if tipo <> 'Editar' then
    cbx_clasificacion.KeyValue := 3;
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

      // BY HSB
      if articuloinactivo(SgIngredientes.Rows[SgIngredientes.Row].strings[0])
      then
      begin
        SgIngredientes.Rows[SgIngredientes.Row].strings[1] := '';
        showmessage('El articulo esta inactivo!.');
        exit;
      end;

      // BY HSB
      // traerreduceimp(SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
      { reduce_ninguno.Checked := True;
        Reduce_Harina.Checked := False;
        Reduce_Carnes.Checked := False;
        reduce_Imp.Checked := False; }

      Articulo.open;
      Articulo.First;
      While (Not Articulo.Eof) and Sw3 Do
      begin
        if ArticuloID_ARTICULO.AsString = SgIngredientes.Rows
          [SgIngredientes.Row].strings[0] then
        begin
          if Id_Temp <> SgIngredientes.Rows[SgIngredientes.Row].strings[0] then
            SgIngredientes.Rows[SgIngredientes.Row].strings[3] :=
              FormatFloat('0.00', ArticuloULTPRECIO.AsFloat);

          SgIngredientes.Rows[SgIngredientes.Row].strings[0] :=
            ArticuloID_ARTICULO.AsString;
          SgIngredientes.Rows[SgIngredientes.Row].strings[1] :=
            ArticuloNOMBRE.AsString;

          if (SgIngredientes.Rows[SgIngredientes.Row].strings[11] = '') and
            (SgIngredientes.Rows[SgIngredientes.Row].strings[1] <> '') then
            SgIngredientes.Rows[SgIngredientes.Row].strings[11] :=
              Articuloflete.AsString;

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
                FormatFloat('0.00', Articulo.FieldByName('ultPrecio').AsFloat)
            else
              SgIngredientes.Rows[SgIngredientes.Row].strings[3] :=
                FormatFloat('0.00', Articulo.FieldByName('Precio').AsFloat);
          end;
          Imp1 := (ArticuloIMPUESTO1.AsFloat);
          Imp2 := (ArticuloIMPUESTO2.AsFloat);

          if (SgIngredientes.Cells[13, SgIngredientes.Row] = '') then
          // LINEA AGREGADA
          begin
            // If USAR_ULTPRECIO then
            if vengo_deOC.Caption = 'N' then
              Precio := Articulo.FieldByName('ultPrecio').AsFloat
            else
              Precio := Articulo.FieldByName('Precio').AsFloat;
          end;
          // fecha de vencimiento
          FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
          if (SgIngredientes.Cells[14, SgIngredientes.Row] = '') then
            // LINEA AGREGADA
            SgIngredientes.Rows[SgIngredientes.Row].strings[14] :=
              DateToStr(Fecha.date + ArticuloDIAS_VENCIMIENTO.AsInteger);
          {
            Se comenta este else, pq cambia la fecha de vencimiento
            10/11/2020
            by A.N.
            Else
            SgIngredientes.rows[SgIngredientes.Row].strings[14]:= DateToStr(Date()+ArticuloDIAS_VENCIMIENTO.AsInteger);
          }
          Qlee.Close;
          Qlee.Parameters[0].Value := ArticuloID_ARTICULO.AsInteger;
          Qlee.open;
          SgIngredientes.Rows[SgIngredientes.Row].strings[4] :=
            QleeAbrev.AsString;
          SgIngredientes.Col := 1;
          Sw3 := False;
          Sw := True;

          if memartborrar.Locate('codart',
            SgIngredientes.Rows[SgIngredientes.Row].strings[0], []) then
            memartborrar.Delete;
        end
        else
          Articulo.Next;
      end;
      Articulo.Close;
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
      if SgIngredientes.Row > 0 then
      begin
        showmessage('Ingrese sólo números, y mayor que Cero');
        SgIngredientes.Rows[SgIngredientes.Row].strings[0] := '';
        SgIngredientes.Col := 0;
      end;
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
  // and (Sw = False))
  // BY HSB si esta sw=false no muestra la busqueda de articulo por nombre si se busco primero por codigo
  if (Key in [VK_TAB]) and ((SgIngredientes.Col = 1)) then
  begin
    if (SgIngredientes.Rows[SgIngredientes.Row].strings[1] <> '') then
    begin
      Articulo.open;
      Articulo.First;
      Sw3 := True;
      While (Not Articulo.Eof) and Sw3 Do
      begin
        if UpperCase(ArticuloNOMBRE.AsString)
          = UpperCase(SgIngredientes.Rows[SgIngredientes.Row].strings[1]) then
        begin
          SgIngredientes.Rows[SgIngredientes.Row].strings[0] :=
            ArticuloID_ARTICULO.AsString;

          if memartborrar.Locate('codart',
            SgIngredientes.Rows[SgIngredientes.Row].strings[0], []) then
            memartborrar.Delete;

          SgIngredientes.Rows[SgIngredientes.Row].strings[1] :=
            ArticuloNOMBRE.AsString;

          if (SgIngredientes.Rows[SgIngredientes.Row].strings[11] = '') and
            (SgIngredientes.Rows[SgIngredientes.Row].strings[0] <> '') then
            SgIngredientes.Rows[SgIngredientes.Row].strings[11] :=
              Articuloflete.AsString;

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
                FormatFloat('0.00', Articulo.FieldByName('ultPrecio').AsFloat);
            // else
            // SgIngredientes.rows[SgIngredientes.Row].strings[3]:=Articulo.fieldbyname('Precio').AsString;
          end;

          SgIngredientes.Col := 1;
          Imp1 := (ArticuloIMPUESTO1.AsFloat);
          Imp2 := (ArticuloIMPUESTO2.AsFloat);

          if (SgIngredientes.Cells[13, SgIngredientes.Row] = '') then
          // LINEA AGREGADA
          begin
            // If USAR_ULTPRECIO then
            if vengo_deOC.Caption = 'N' then
              Precio := Articulo.FieldByName('ultPrecio').AsFloat;
            // else
            // Precio:=Articulo.fieldbyname('Precio').asfloat;
          end;
          // fecha de vencimiento
          FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
          if (SgIngredientes.Cells[14, SgIngredientes.Row] = '') then
          // LINEA AGREGADA
          begin
            SgIngredientes.Rows[SgIngredientes.Row].strings[14] :=
              DateToStr(date() + ArticuloDIAS_VENCIMIENTO.AsInteger);
          end;

          Sw := True;
          Sw3 := False;
        end
        else
          Articulo.Next;
      end;
      Articulo.Close;
      if Sw3 then
      begin
        FrmMArticulos.EPatron.Text := SgIngredientes.Rows[SgIngredientes.Row]
          .strings[1];

        if SgIngredientes.Row > 0 then
        begin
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
          FrmMArticulos.chkActivos.Visible := True;
          FrmMArticulos.ShowModal;
          FrmMArticulos.EPatron.Text := '';

          // BY HSB
          // traerreduceimp(SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
          { reduce_ninguno.Checked := True;
            Reduce_Harina.Checked := False;
            Reduce_Carnes.Checked := False;
            reduce_Imp.Checked := False; }

        end;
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
        { For j:=0 to 11 do
          Sgingredientes.Cells[j,FilaActual]:=''; }
        FilPinta := SgIngredientes.Row; // Fila a pinta en ROJO x Error
        ColPinta := 0;
        // SgIngredientes.Repaint;
        // SgIngredientes.col:=0;
        // MANDA_A_ELIMINAR:=True;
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
      // showmessage('Debe Ingresar cantidad valor >=0 ');
      // SgIngredientes.rows[SgIngredientes.Row].strings[2]:='';
      // SgIngredientes.col:=1;
      // exit;
    end
    else
      { if (Key in [VK_TAB]) then
        sgingredientes.col:=3
        else
        sgingredientes.col:=2; }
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
          Qlee.Close;
          Qlee.Parameters[0].Value :=
            strtoint(SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
          Qlee.open;
          SgIngredientes.Rows[SgIngredientes.Row].strings[4] :=
            QleeAbrev.AsString;
          Config.Close;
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
    {
      se comenta este trozo de codigo, ya que cambiaba la fecha de vencimiento
      10/11/2020
      by A.N.

      if (sgingredientes.rows[SgIngredientes.Row].strings[0]<>'') and (sgingredientes.rows[SgIngredientes.Row].strings[0]<>'') then
      begin
      try
      begin
      FormatSettings.ShortDateFormat:='DD-MM-YYYY';
      strtodate(sgingredientes.rows[SgIngredientes.Row].strings[14]);
      end;
      Except
      Begin
      FormatSettings.ShortDateFormat:='DD-MM-YYYY';
      s:='select DIAS_VENCIMIENTO from articulo where id_articulo='+sgingredientes.rows[SgIngredientes.Row].strings[0];
      Qlee1.Close;
      Qlee1.sql.clear;
      Qlee1.SQL.Add(s);
      Qlee1.Open;
      sgingredientes.rows[SgIngredientes.Row].strings[14]:= DateToStr(Date()+Qlee1.FieldByName('DIAS_VENCIMIENTO').AsInteger);
      End;
      end;
      end;
    }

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

  if tipo = 'Editar' then
  begin
    case Col of
      0, 1:
        begin
          if (SgIngredientes.Cells[Col, Row] <> '') then
          begin

            SgIngredientes.Options := [goVertLine, goHorzLine, goFixedHorzLine,
              goFixedVertLine, goTabs];
          end
          else
          begin
            SgIngredientes.Options := [goediting, goVertLine, goHorzLine,
              goFixedHorzLine, goFixedVertLine, goTabs];

          end;
        end
    else
      SgIngredientes.Options := [goediting, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];
    end;
  end
  else
  begin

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
      // 5: sgingredientes.options:=[goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine];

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
    with Qlee1 do
    begin
      sql.Clear;
      sql.Add('select impuesto1, impuesto2 from articulo where ' +
        'id_articulo=' + SgIngredientes.Rows[RowAnt].strings[0]);
      open;
      if not Eof then
      begin
        Imp1 := FieldByName('impuesto1').AsFloat / 100;
        Imp2 := FieldByName('impuesto2').AsFloat / 100;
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
      val(FloatToStr(StrToFloatdef(SgIngredientes.Rows[RowAnt].strings[3], 0)),
        vTotal, code);
      if ((code <> 0) and (SgIngredientes.Rows[RowAnt].strings[3] <> '') and
        (SgIngredientes.Rows[SgIngredientes.Row].strings[0] <> '')) then
      begin
        showmessage('Debe Ingresar un Precio numérico');
        SgIngredientes.Rows[RowAnt].strings[3] := '';
        SgIngredientes.Col := 2;
        exit;
      end;

      aux := StrToFloatdef(SgIngredientes.Rows[RowAnt].strings[2], 0);
      vTotal := StrToFloatdef(SgIngredientes.Rows[RowAnt].strings[3], 0);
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
    Q1.Close;
    Q1.sql.Clear;
    Q1.sql.Add(s);
    Q1.open;

    Impuesto := Q1.FieldByName('impuesto1').AsFloat / 100;
    Impuesto2 := Q1.FieldByName('impuesto2').AsFloat / 100;
    reduce_imp2 := Q1.FieldByName('reduce_imp').AsString;

    if Trim(SgIngredientes.Cells[12, SgIngredientes.Row]) = '' then
      SgIngredientes.Cells[12, SgIngredientes.Row] := '0.0';

    if (SgIngredientes.Col = 2) and (SgIngredientes.Cells[2, SgIngredientes.Row]
      <> '') and (SgIngredientes.Cells[11, SgIngredientes.Row] = '') and
      (SgIngredientes.Cells[0, SgIngredientes.Row] <> '') then
    begin
      SgIngredientes.Cells[11, SgIngredientes.Row] :=
        IntToStr(Q1.FieldByName('flete').AsInteger);
    end;
    if (Trim(SgIngredientes.Cells[11, SgIngredientes.Row]) <> '') and
      (Trim(SgIngredientes.Cells[12, SgIngredientes.Row]) <> '') then
      SgIngredientes.Cells[12, SgIngredientes.Row] :=
        Format('%12.2f',
        [(StrToFloatdef(SgIngredientes.Cells[11, SgIngredientes.Row],
        0) * StrToFloatdef(SgIngredientes.Cells[2, SgIngredientes.Row], 0))]);

    suma := 0.00;
    if (Trim(txtRecargo.Text) <> '') and (optPesos.Checked) then
    begin
      for I := 1 to SgIngredientes.RowCount - 1 do
      begin
        if (SgIngredientes.Cells[2, I] <> '') and
          (SgIngredientes.Cells[0, I] <> '') then
        begin
          cantidad := StrToFloatdef(SgIngredientes.Cells[2, I], 0);

          if Trim(SgIngredientes.Cells[3, I]) = '' then
            Precio := 0.00
          Else
            Precio := StrToFloatdef(SgIngredientes.Cells[3, I], 0);

          suma := suma + (cantidad * Precio);
        end;
      end;
      recargo_total := StrToFloatdef(txtRecargo.Text, 0) / suma;
      for I := 1 to SgIngredientes.RowCount - 1 do
        if (SgIngredientes.Cells[2, I] <> '') and
          (SgIngredientes.Cells[3, I] <> '') then
          SgIngredientes.Cells[8, I] :=
            Format('%12.2f', [(StrToFloatdef(SgIngredientes.Cells[2, I],
            0) * StrToFloatdef(SgIngredientes.Cells[3, I], 0)) *
            (recargo_total)]);
    end;

    if (Trim(txtRecargo.Text) <> '') and (optPorcentaje.Checked) then
    begin
      recargo_total := StrToFloatdef(txtRecargo.Text, 0) / 100;
      for I := 1 to SgIngredientes.RowCount - 1 do
        if (SgIngredientes.Cells[2, I] <> '') and
          (SgIngredientes.Cells[3, I] <> '') then
          SgIngredientes.Cells[8, I] :=
            Format('%12.2f', [(StrToFloatdef(SgIngredientes.Cells[2, I],
            0) * StrToFloatdef(SgIngredientes.Cells[3, I], 0)) *
            (recargo_total)]);
    end;

    /// /// SUB TOTAL CANTIDAD * PRECIO
    IF SgIngredientes.Cells[3, SgIngredientes.Row] = '' THEN
      SgIngredientes.Cells[5, SgIngredientes.Row] := '0.0'
    ELSE
      SgIngredientes.Cells[5, SgIngredientes.Row] :=
        Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[2,
        SgIngredientes.Row], 0) * StrToFloatdef(SgIngredientes.Cells[3,
        SgIngredientes.Row], 0)]);
    /// /// CALCULO EL DESCUENTO

    if (SgIngredientes.Cells[6, SgIngredientes.Row] <> '') and
      (SgIngredientes.Cells[6, SgIngredientes.Row] <> '0') then
    BEGIN
      // BY HSB si no se pone este if no deja ingresar valores en la columna $ dto
      if not optNinguno.Checked then
      begin
        SgIngredientes.Cells[7, SgIngredientes.Row] :=
          Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[5,
          SgIngredientes.Row], 0) * (StrToFloatdef(SgIngredientes.Cells[6,
          SgIngredientes.Row], 0) / 100)]);
        Desc := StrToFloatdef(SgIngredientes.Cells[7, SgIngredientes.Row], 0);
      end;
    END
    ELSE
    BEGIN
      SgIngredientes.Cells[7, SgIngredientes.Row] := '0.00';
      Desc := 0.00;
    END;

    SubTotal := StrToFloatdef(SgIngredientes.Cells[5, SgIngredientes.Row], 0) +
      StrToFloatdef(SgIngredientes.Cells[12, SgIngredientes.Row], 0) -
      StrToFloatdef(SgIngredientes.Cells[7, SgIngredientes.Row], 0);

    if SgIngredientes.Cells[8, SgIngredientes.Row] <> '' then
      recargo := StrToFloatdef(SgIngredientes.Cells[8, SgIngredientes.Row], 0)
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
        Q1.Close;
        Q1.sql.Clear;
        Q1.sql.Add(s);
        Q1.open;

        if SgIngredientes.Cells[7, j] = '' then
          Desc := 0.00
        Else
          Desc := StrToFloatdef(SgIngredientes.Cells[7, j], 0);

        if SgIngredientes.Cells[8, j] <> '' then
          recargo := StrToFloatdef(SgIngredientes.Cells[8, j], 0)
        Else
          recargo := 0.00;

        Impuesto := Q1.FieldByName('impuesto1').AsFloat / 100;
        Impuesto2 := Q1.FieldByName('impuesto2').AsFloat / 100;
        reduce_imp2 := Q1.FieldByName('reduce_imp').AsString;

        SubTotal := StrToFloatdef(SgIngredientes.Cells[12, j], 0) +
          StrToFloatdef(SgIngredientes.Cells[5, j], 0) -
          StrToFloatdef(SgIngredientes.Cells[7, j], 0);
        Iva := (SubTotal + recargo) * Impuesto;
        // if (opcion_reduce = strtoint(reduce_imp2)) and
        // (strtoint(reduce_imp2) > 0) or (opcion_reduce = 3) and
        // (reduce_imp2 <> '0') then
        if reduceimpuesto(SgIngredientes.Cells[0, j]) then
          ila := 0.0
        Else
          ila := (SubTotal) * Impuesto2;

        SgIngredientes.Cells[9, j] := Format('%12.2f', [Iva]);
        SgIngredientes.Cells[10, j] := Format('%12.2f', [ila]);;
        SgIngredientes.Cells[13, j] :=
          Format('%12.2f',
          [(SubTotal + ila + Iva + StrToFloatdef(SgIngredientes.Cells[12,
          j], 0))]);

        total_neto := (total_neto + StrToFloatdef(SgIngredientes.Cells[5, j], 0)
          + recargo) - Desc;
        total_iva := total_iva + StrToFloatdef(SgIngredientes.Cells[9, j], 0);
        total_ila := total_ila + StrToFloatdef(SgIngredientes.Cells[10, j], 0);
        TotalFlete := TotalFlete + StrToFloatdef
          (SgIngredientes.Cells[12, j], 0);
        Ttotal := total_neto + total_iva + total_ila + TotalFlete;

      end;
    end;
    TFlete.Caption := Format('%12.2m', [TotalFlete]);
    SubT.Caption := Format('%12.2m', [total_neto]);
    sImp1.Caption := Format('%12.2m', [total_iva]);
    SImp2.Caption := Format('%12.2m', [total_ila]);
    total.Caption := FormatFloat('0',
      round(total_neto + TotalFlete + total_iva + total_ila));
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

        // BY HSB
        LogFactura(s, 'Proceso: Edicion detalle_orden');

        Q1.Close;
        Q1.sql.Clear;
        Q1.sql.Add(s);
        Q1.ExecSQL;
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
  Qprov.Close;
  Qinserta.Close;
  Qartprov.Close;
  Qlee.Close;
  Qart.Close;
  Qlee1.Close;
  Qguarda.Close;
  NFactura.Close;
  Qinserta.Close;
  Qartprov1.Close;
  Qguarda1.Close;
  USA_RECALCULO_COSTO := False;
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
  Qprov.Filter := 'Nombre=' + #39 + Prov.Text + '*' + #39;
  // SI NOMBRE DE PROVEEDOR EXISTE Y ES UNICO
  if (Qprov.RecordCount = 1) then
  begin
    SetProveedor;
    Factura.SetFocus;
  end
  else
  begin
    // APLICO FILTRO AL ADM DE PROVEEDORES
    Application.CreateForm(TFormMProv, FormMProv);
    FormMProv.qSS_Qprov.open;
    FormMProv.qSS_Qprov.open;
    FormMProv.qSS_Qprov.Filter := 'Nombre=' + #39 + Prov.Text + '*' + #39;
    if FormMProv.qSS_Qprov.RecordCount <= 0 then
      FormMProv.qSS_Qprov.Filter := '';
    FormMProv.ShowModal;
    SetProveedor;
    FormMProv.qSS_Qprov.Close;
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
  Qprov.Filter := 'Rut=' + Rut.Text;
  // SI RUT DE PROVEEDOR EXISTE Y ES UNICO
  if (Qprov.RecordCount = 1) then
  begin
    SetProveedor;
    Factura.SetFocus;
  end
  else
  begin
    // APLICO FILTRO AL ADM DE PROVEEDORES
    // FormMProv.Qprov.Filter:='Rut='+Rut.text;
    // if FormMProv.Qprov.RecordCount > 0 then
    if Qprov.RecordCount > 0 then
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

function TFrmNFacturaSG.semodificodetalle(codigo, cantidad: string): Boolean;
var
  j: integer;
begin

  result := False;
  for j := 1 to Grilla.RowCount - 1 do
  begin
    if Grilla.Rows[j].strings[0] = codigo then
    begin
      if Grilla.Rows[j].strings[2] <> cantidad then
      begin
        result := True;
        break;
      end;
    end;
  end;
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
    Q2 := ModuloBD.qSS.FieldByName('cant').AsFloat;
    P2 := ModuloBD.qSS.FieldByName('preciounit').AsFloat;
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
  {
    Reproceso la grilla
    30/10/2020
    by A.N.
  }
  for I := 1 to SgIngredientes.RowCount - 1 do
    if SgIngredientes.Rows[I].strings[0] <> '' then
    begin
      SgIngredientes.Row := I;
      SgIngredientes.Col := 0;
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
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
      Qprov.Filter := 'id_Proveedor=' + CodProv.Text;
      if (Qprov.RecordCount > 0) and (CodProv.Text <> '') then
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
    CodProv.Text := Qprov.FieldByName('id_proveedor').AsString;
    Prov.Text := Qprov.FieldByName('nombre').AsString;
    Rut.Text := Qprov.FieldByName('Rut').AsString;
    Rut.Enabled := True;
    Dv.Text := Qprov.FieldByName('dv').AsString;
  end;
end;

procedure TFrmNFacturaSG.FacturaChange(Sender: TObject);
var
  I, code: integer;
begin

  if Length(Factura.Text) > 30 then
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
        Qguarda.sql.Clear;
        Qguarda.sql.Add('Select * from factura where id_proveedor=' +
          CodProv.Text + ' and Nfactura= ' + Char(39) + Factura.Text +
          Char(39));
        Qguarda.open;
        if (Qguarda.RecordCount > 0) and (Factura.Enabled = True) then
        begin
          showmessage('Número de factura ' + Factura.Text + ' para ' + Prov.Text
            + ' ' + chr(VK_RETURN) + ' ya ha sido ingresada');
          Factura.Clear;
          Factura.SetFocus;
        end
        else if (Factura.Text <> '') then
        begin
          Qguarda.sql.Clear;
          Qguarda.sql.Add('Select * from facturahist where id_proveedor=' +
            CodProv.Text + ' and Nfactura= ' + Char(39) + Factura.Text +
            Char(39));
          Qguarda.open;

          if (Qguarda.RecordCount > 0) and (Factura.Enabled = True) then
          begin
            showmessage('Factura se encuentra en los Registros Históricos');
            Factura.Clear;
            Factura.SetFocus;
          end
        End;
        // SgIngredientes.SetFocus;
      end;
    end
    else
    begin
      // ShowMessage('Correlartivo no valido');
      // Factura.Text:='';
      // Factura.SetFocus;
      // Exit;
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

          Imp1 := ModuloBD.qSS.FieldByName('impuesto1').AsFloat / 100;
          Imp2 := ModuloBD.qSS.FieldByName('impuesto2').AsFloat / 100;
          reduce_imp2 := ModuloBD.qSS.FieldByName('reduce_imp').AsInteger;

          if recalculo.Cells[7, I] <> '' then
            if StrToFloatdef(recalculo.Cells[7, I], 0) < 0 then
              recalculo.Cells[7, I] :=
                FloatToStr(StrToFloatdef(recalculo.Cells[6, I], 0) *
                StrToFloatdef(recalculo.Cells[5, I], 0))
            else
              recalculo.Cells[7, I] :=
                FloatToStr(StrToFloatdef(recalculo.Cells[6, I], 0) *
                (StrToFloatdef(recalculo.Cells[5, I], 0) / 100));
          recalculo.Cells[9, I] :=
            FloatToStr((StrToFloatdef(recalculo.Cells[5, I], 0) +
            StrToFloatdef(recalculo.Cells[8, I], 0) -
            StrToFloatdef(recalculo.Cells[7, I], 0)) * Imp1);

          if (reduce_ninguno.Checked) then
            reduce_op := 0;
          if (Reduce_Harina.Checked) then
            reduce_op := 2;
          if (Reduce_Carnes.Checked) then
            reduce_op := 1;
          if (reduce_Imp.Checked) then
            reduce_op := 3;
          if (reduce_otros.Checked) then
            reduce_op := 4;

          // if (reduce_imp2 = reduce_op) and (reduce_imp2 > 0) or (reduce_op = 3)
          // and (reduce_imp2 > 0) then
          if reduceimpuesto(recalculo.Cells[0, I]) then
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
  xx_total.Caption := FormatFloat('0', round(suma_rec + suma_rec1 + suma_rec2));
  rango := 100;

  diferencia := StrToFloatdef(rec_neto.Text, 0) -
    StrToFloatdef(xx_neto.Caption, 0);
  if diferencia < 0 then
    diferencia := diferencia * -1;

  if diferencia >= rango then
    valido := 1;

  diferencia := StrToFloatdef(rec_iva.Text, 0) -
    StrToFloatdef(xx_iva.Caption, 0);
  if diferencia < 0 then
    diferencia := diferencia * -1;

  if diferencia >= rango then
    valido := 1;

  diferencia := StrToFloatdef(rec_ila.Text, 0) -
    StrToFloatdef(xx_ila.Caption, 0);
  if diferencia = 0 then
    diferencia := diferencia * -1;

  if diferencia >= rango then
    valido := 1;

  diferencia := StrToFloatdef(rec_total.Text, 0) -
    StrToFloatdef(xx_total.Caption, 0);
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

  if StrToFloatdef(SImp2.Caption, 0) = 0 then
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
    NFactura.sql.Clear;
    NFactura.sql.Add('Select * from Factura order by id_factura');
    NFactura.open;
    NFactura.last;
    val(NFacturaId_factura.AsString, k, code);
    if code <> 0 then
    begin
      NFactura.sql.Clear;
      NFactura.sql.Add('Select * from Facturahist order by id_factura');
      NFactura.open;
      NFactura.last;
      if NFactura.RecordCount = 0 then
        k := 1
      else
        k := NFacturaId_factura.AsInteger + 1;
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
        auxDescuento := StrToFloatdef(Cells[7, I], 0);

      if Trim(Cells[8, I]) = '' then // recargos
        auxRecargo := 0.00
      else
        auxRecargo := StrToFloatdef(Cells[8, I], 0);

      if (Cells[5, I] <> '') then // subtotal
        vTotal := vTotal + (StrToFloatdef(Cells[5, I], 0) - auxDescuento +
          auxRecargo);
      if (Cells[9, I] <> '') then
        vimp1 := vimp1 + StrToFloatdef(Cells[9, I], 0); // ANTES 6
      if (Cells[10, I] <> '') then
        vimp2 := vimp2 + StrToFloatdef(Cells[10, I], 0); // ANTES 7
    end;
  end;

  vTotal := round(vTotal);
  vimp1 := round(vimp1);
  vimp2 := round(vimp2);

  FrmNFacturaSG.SubT.Caption := Format('%12.2m', [vTotal]);
  FrmNFacturaSG.sImp1.Caption := Format('%12.2m', [vimp1 + TotalFlete]);
  FrmNFacturaSG.SImp2.Caption := Format('%12.2m', [vimp2]);
  FrmNFacturaSG.total.Caption :=
    FormatFloat('0', round(vTotal + vimp1 + vimp2 + TotalFlete));
  FrmNFacturaSG.TFlete.Caption := Format('%12.2m', [TotalFlete]);

end;

// **********************************************************************************//
procedure TFrmNFacturaSG.BEliminaClick(Sender: TObject);
var

   squery, s, bod_origen, bod_destino, valor1, valor2, id_bodega,
   id_operador: string;

   I, id_articulo, id_mov, id_articulo_eliminado, id_mov_modificado, xidfac,
   bodega_origen, bodega_destino, movimiento, id_centro_ingreso, fila: integer;

   inv_x_compra, cpp_anterior, precio_unit, cantidad_eliminada, En_stock,
   Saldo_en_bodega, total_dma, stock_ant, Impuesto2, CostoArtant, CostoArt: real;

begin

   FilPinta := -1;
   ColPinta := -1;

   SgIngredientes.Repaint;

   xidfac := 0;

   if   (tipo <> 'Editar')
   then begin

      for I := SgIngredientes.Row to SgIngredientes.RowCount - 1 do
      begin

         SgIngredientes.Rows[I] := SgIngredientes.Rows[I + 1];
         sgc.Rows[I] := sgc.Rows[I + 1];

      end;

      if   SgIngredientes.RowCount > 2
      then begin

         SgIngredientes.RowCount := SgIngredientes.RowCount - 1;
         sgc.RowCount := sgc.RowCount - 1;

      end;

      CalcTotales;

   end
   else
   begin

      if  ((SgIngredientes.Rows[SgIngredientes.Row].strings[0] <> '') and
          (SgIngredientes.Rows[SgIngredientes.Row].strings[1] <> '')) and
          ((SgIngredientes.Rows[SgIngredientes.Row].strings[2] <> '') and
          (SgIngredientes.Rows[SgIngredientes.Row].strings[3] <> '')) and
          ((SgIngredientes.Rows[SgIngredientes.Row].strings[4] <> '') and
          (SgIngredientes.Rows[SgIngredientes.Row].strings[5] <> '')) then
         if   MessageDlg('¿Está seguro que quiere eliminar ' + SgIngredientes.Rows
                          [SgIngredientes.Row].strings[1] + ' ?', mtConfirmation,
                          [mbYes, mbNo], 0) = mrYes
         then begin

            if   not(EsNuevo(SgIngredientes.Rows[SgIngredientes.Row].strings[0]))
            then begin

               if   flag.Caption = '-1'
               then fila := 0
               else fila := strtoint(flag.Caption);

               A_ELIMINAR[fila].id_articulo := strtoint(SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
               A_ELIMINAR[fila].id_mov := strtoint(eId_mov.Text);

               fila := fila + 1;
               flag.Caption := IntToStr(fila);

               // BY HSB
               if   not memartborrar.Locate('codart', SgIngredientes.Rows[SgIngredientes.Row].strings[0], [])
               then begin

                  memartborrar.append;

                  memartborrarcodart.AsString := SgIngredientes.Rows[SgIngredientes.Row].strings[0];
                  memartborrarcant.AsFloat := StrToFloatdef(SgIngredientes.Rows[SgIngredientes.Row].strings[2], 0);

                  memartborrar.Post;

               end;

            end;

            for I := SgIngredientes.Row to SgIngredientes.RowCount - 1 do
            begin

               SgIngredientes.Rows[I] := SgIngredientes.Rows[I + 1];
               sgc.Rows[I] := sgc.Rows[I + 1];

            end;

            if   SgIngredientes.RowCount > 2
            then begin

               SgIngredientes.RowCount := SgIngredientes.RowCount - 1;
               sgc.RowCount := sgc.RowCount - 1;

            end;

            ActTotales;
            CalcTotales;
            SgIngredientes.Col := 0;
            SgIngredientes.SetFocus;
            MANDA_A_ELIMINAR := False;

         end;

      if   MANDA_A_ELIMINAR
      then begin

         for I := SgIngredientes.Row to SgIngredientes.RowCount - 1 do
         begin

            SgIngredientes.Rows[I] := SgIngredientes.Rows[I + 1];
            sgc.Rows[I] := sgc.Rows[I + 1];

         end;

         if   SgIngredientes.RowCount > 2
         then begin

            SgIngredientes.RowCount := SgIngredientes.RowCount - 1;
            sgc.RowCount := sgc.RowCount - 1;

         end;

         CalcTotales;

         MANDA_A_ELIMINAR := False;

      end;

   end;

   // DEJAR EN CERO TOTALES
   if   SgIngredientes.RowCount = 2
   then begin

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
      CantAnt := StrToFloatdef(sgc.Rows[I].strings[2], 0) *
        StrToFloatdef(invxcompra, 0);
    end;

  result := CantAnt;

end;

procedure TFrmNFacturaSG.ImprimirClick(Sender: TObject);
var
  s, dfechavenc: string;

begin
  if Trim(id_facturaImprimir.Text) <> '' then
  begin

    Application.CreateForm(TFrmRptFacturaD, FrmRptFacturaD);

    { s := 'SELECT p.Nombre Proveedor,f.OBSERVACION,f.OBSERVACIONUSUARIO,p.rut,p.dv,f.id_factura, '
      + '(f.total) as total_neto,(f.imp1) as Imp_1,(f.imp2) as Imp_2,f.recargo_monto,'
      + 'f.nfactura,f.id_mov,f.fecha,f.fecha_sistema,f.pagado,f.tipopago, df.id_articulo,'
      + 'a.nombre, df.cantidad,df.Fecha_Vencimiento, df.precio Unitario,(df.precio*df.cantidad) Neto, df.imp1,'
      + 'df.imp2, (df.precio*df.cantidad)+df.imp1+df.imp2 Total, df.desc_monto as Descuento,'
      + 'un.abrev as abrev,df.fleteunit as flete,f.totalflete as tflete, df.recargo_monto as Recargo '
      + 'FROM factura f,detalle_factura df, articulo a, proveedor p, unidad un,conversion_unid cu '
      + 'Where f.nfactura=' + Factura.Text + ' and f.id_proveedor=' +
      CodProv.Text +
      ' and cu.ID_UNID_COMPRA=un.ID_UNIDAD and a.id_articulo=cu.id_articulo ' +
      'and f.id_factura=df.id_factura and df.id_articulo=a.id_articulo and f.id_proveedor=p.id_proveedor'
      + ' order by df.Fecha_Vencimiento desc';
      moduloBd.qSS1.close;
      moduloBd.qSS1.sql.Text := s;
      moduloBd.qSS1.open;

      dfechavenc := FormatDateTime('dd-mm-yyyy',
      moduloBd.qSS1.fieldbyname('Fecha_Vencimiento').asdatetime); }
    dfechavenc := formatdatetime('dd-mm-yyyy', Fecha.date);
    FrmRptFacturaD.rptfechavenc.Caption := 'Fecha Vencimiento: ' + dfechavenc;

    if FrmNFacturaSG.tipo = 'Editar' then
      FrmRptFacturaD.qrlabelidcd.Caption := txt_idfactura.Text
      // obtenernrofolio(1, strtoint(txt_idfactura.Text))
    else
      FrmRptFacturaD.qrlabelidcd.Caption := IntToStr(LastId);
    // obtenernrofolio(1, LastId);

    FrmRptFacturaD.ADOTable1.open;
    FrmRptFacturaD.Fecha.Caption := fechach(Fecha.date);
    FrmRptFacturaD.ADOQuery1.Close;
    FrmRptFacturaD.ADOQuery1.sql.Clear;
    s := 'SELECT p.Nombre Proveedor,f.OBSERVACION,f.OBSERVACIONUSUARIO,p.rut,p.dv,f.id_factura, '
      + '(f.total) as total_neto,(f.imp1) as Imp_1,(f.imp2) as Imp_2,f.recargo_monto,'
      + 'f.nfactura,f.id_mov,f.fecha,f.fecha_sistema,f.pagado,f.tipopago, df.id_articulo,'
      + 'a.nombre, df.cantidad,df.Fecha_Vencimiento, df.precio Unitario,(df.precio*df.cantidad) Neto, df.imp1,'
      + 'df.imp2, (df.precio*df.cantidad)+df.imp1+df.imp2 Total, df.desc_monto as Descuento,'
      + 'un.abrev as abrev,df.fleteunit as flete,f.totalflete as tflete, df.recargo_monto as Recargo '
      + 'FROM factura f,detalle_factura df, articulo a, proveedor p, unidad un,conversion_unid cu '
      + 'Where f.nfactura=' + quotedstr(Factura.Text) + ' and f.id_proveedor=' +
      CodProv.Text +
      ' and cu.ID_UNID_COMPRA=un.ID_UNIDAD and a.id_articulo=cu.id_articulo ' +
      'and f.id_factura=df.id_factura and df.id_articulo=a.id_articulo and f.id_proveedor=p.id_proveedor';
    FrmRptFacturaD.ADOQuery1.sql.Add(s);
    FrmRptFacturaD.ADOQuery1.open;

    FrmRptFacturaD.qrtotal.Caption :=
      FormatFloat('0', round(FrmRptFacturaD.ADOQuery1.FieldByName('total_neto')
      .AsFloat + FrmRptFacturaD.ADOQuery1.FieldByName('imp_1').AsFloat +
      FrmRptFacturaD.ADOQuery1.FieldByName('imp_2').AsFloat +
      FrmRptFacturaD.ADOQuery1.FieldByName('tflete').AsFloat));

    FrmRptFacturaD.quickrep1.preview;
  end
  else
  begin
    if Trim(txt_idfactura.Text) <> '' then
    begin
      Application.CreateForm(TFrmRptFacturaD, FrmRptFacturaD);
      { s := 'SELECT p.Nombre Proveedor,f.OBSERVACION,f.OBSERVACIONUSUARIO,p.rut,p.dv,f.id_factura, '
        + '(f.total) as total_neto,(f.imp1) as Imp_1,(f.imp2) as Imp_2,f.recargo_monto,'
        + 'f.nfactura,f.id_mov,f.fecha,f.fecha_sistema,f.pagado,f.tipopago, df.id_articulo,'
        + 'a.nombre, df.cantidad,df.Fecha_Vencimiento, df.precio Unitario,(df.precio*df.cantidad) Neto, df.imp1,'
        + 'df.imp2, (df.precio*df.cantidad)+df.imp1+df.imp2 Total, df.desc_monto as Descuento,'
        + 'un.abrev as abrev,df.fleteunit as flete,f.totalflete as tflete, df.recargo_monto as Recargo '
        + 'FROM factura f,detalle_factura df, articulo a, proveedor p, unidad un,conversion_unid cu '
        + 'Where f.nfactura=' + Factura.Text + ' and f.id_proveedor=' +
        CodProv.Text +
        ' and cu.ID_UNID_COMPRA=un.ID_UNIDAD and a.id_articulo=cu.id_articulo '
        + 'and f.id_factura=df.id_factura and df.id_articulo=a.id_articulo and f.id_proveedor=p.id_proveedor'
        + ' order by df.Fecha_Vencimiento desc';
        moduloBd.qSS1.close;
        moduloBd.qSS1.sql.Text := s;
        moduloBd.qSS1.open;

        dfechavenc := FormatDateTime('dd-mm-yyyy',
        moduloBd.qSS1.fieldbyname('Fecha_Vencimiento').asdatetime); }

      dfechavenc := formatdatetime('dd-mm-yyyy', Fecha.date);

      FrmRptFacturaD.rptfechavenc.Caption := 'Fecha Vencimiento: ' + dfechavenc;

      if FrmNFacturaSG.tipo = 'Editar' then
        FrmRptFacturaD.qrlabelidcd.Caption := txt_idfactura.Text
        // obtenernrofolio(1, strtoint(txt_idfactura.Text))
      else
        FrmRptFacturaD.qrlabelidcd.Caption := IntToStr(LastId);
      // obtenernrofolio(1, LastId);

      FrmRptFacturaD.ADOTable1.open;
      FrmRptFacturaD.Fecha.Caption := fechach(Fecha.date);
      FrmRptFacturaD.ADOQuery1.Close;
      FrmRptFacturaD.ADOQuery1.sql.Clear;
      s := 'SELECT p.Nombre Proveedor,f.OBSERVACION,f.OBSERVACIONUSUARIO,p.rut,p.dv,f.id_factura, '
        + '(f.total) as total_neto,(f.imp1) as Imp_1,(f.imp2) as Imp_2,f.recargo_monto,'
        + 'f.nfactura,f.id_mov,f.fecha,f.fecha_sistema,f.pagado,f.tipopago, df.id_articulo,'
        + 'a.nombre, df.cantidad,df.Fecha_Vencimiento, df.precio Unitario,(df.precio*df.cantidad) Neto, df.imp1,'
        + 'df.imp2, (df.precio*df.cantidad)+df.imp1+df.imp2 Total, df.desc_monto as Descuento,'
        + 'un.abrev as abrev,df.fleteunit as flete,f.totalflete as tflete, df.recargo_monto as Recargo '
        + 'FROM factura f,detalle_factura df, articulo a, proveedor p, unidad un,conversion_unid cu '
        + 'Where f.nfactura=' + quotedstr(Factura.Text) + ' and f.id_proveedor='
        + CodProv.Text +
        ' and cu.ID_UNID_COMPRA=un.ID_UNIDAD and a.id_articulo=cu.id_articulo '
        + 'and f.id_factura=df.id_factura and df.id_articulo=a.id_articulo and f.id_proveedor=p.id_proveedor';
      FrmRptFacturaD.ADOQuery1.sql.Add(s);
      FrmRptFacturaD.ADOQuery1.open;

      FrmRptFacturaD.qrtotal.Caption :=
        FormatFloat('0',
        round(FrmRptFacturaD.ADOQuery1.FieldByName('total_neto').AsFloat +
        FrmRptFacturaD.ADOQuery1.FieldByName('imp_1').AsFloat +
        FrmRptFacturaD.ADOQuery1.FieldByName('imp_2').AsFloat +
        FrmRptFacturaD.ADOQuery1.FieldByName('tflete').AsFloat));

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
  memartborrar.Close;
  memartborrar.open;
  memartborrar.EmptyDataSet;

end;

procedure TFrmNFacturaSG.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  _FrmnFacturaSG := False;
end;

procedure TFrmNFacturaSG.FormCreate(Sender: TObject);
begin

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
procedure TFrmNFacturaSG.traerreduceimp(elidart: string);

begin
  ModuloBD.QryExecute.Close;
  ModuloBD.QryExecute.sql.Text :=
    'select reduce_imp from articulo where id_articulo=' + elidart;
  ModuloBD.QryExecute.open;

  if (ModuloBD.QryExecute.FieldByName('reduce_imp').AsInteger = 3) then
  begin
    reduce_Imp.Checked := True;
    impuesto_editado := 3;
  end;

  if (ModuloBD.QryExecute.FieldByName('reduce_imp').AsInteger = 1) then
  begin
    Reduce_Carnes.Checked := True;
    impuesto_editado := 1;
  end;

  if (ModuloBD.QryExecute.FieldByName('reduce_imp').AsInteger = 2) then
  begin
    Reduce_Harina.Checked := True;
    impuesto_editado := 2;
  end;

  if (ModuloBD.QryExecute.FieldByName('reduce_imp').AsInteger = 4) then
  begin
    reduce_otros.Checked := True;
    impuesto_editado := 4;
  end;

  if (ModuloBD.QryExecute.FieldByName('reduce_imp').AsInteger = 0) then
  begin
    reduce_ninguno.Checked := True;
    impuesto_editado := 0;
  end;

end;

procedure TFrmNFacturaSG.txtCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Ord(Key) = 13 then
  begin
    btnEnterClick(Sender);
  end;
end;

// ****************************************************************************//
procedure TFrmNFacturaSG.btndescargarocClick(Sender: TObject);
begin
  Application.CreateForm(TFrmDescargasOC, FrmDescargasOC);
  FrmDescargasOC.ShowModal;

end;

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
    'WHERE codigo_barra_ucompra=' + quotedstr(Trim(txtCodigo.Text));
  PQueryADO(QBarra, sql, 'o', 'Consulta código de barra');
  if QBarra.Eof then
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
    NombreArticulo := QBarra.FieldByName('nombre').AsString;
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
    QBarra.FieldByName('id_articulo').AsString;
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

procedure TFrmNFacturaSG.btnsubriocenpdfClick(Sender: TObject);
var
  s, archivoenviar, Response: String;
  jsResponse: TJSONValue;
  jsRequest: TJSONObject;

Begin
  OpenDialog1.InitialDir := ExtractFilePath(Application.ExeName);

  if OpenDialog1.Execute then
  begin
    try
      s := 'select URL_UPLOAD_FILE from conf_sistema';
      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s);
      ModuloBD.qSS_Query1.open;

      RESTRequest.ResetToDefaults;
      RESTResponse.ResetToDefaults;
      RESTClient.ResetToDefaults;

      RESTClient.BaseURL := ModuloBD.qSS_Query1.FieldByName
        ('URL_UPLOAD_FILE').AsString;

      RESTRequest.Resource := 'upload';
      RESTRequest.Method := TRESTRequestMethod.rmPOST;
      RESTRequest.Response := RESTResponse;

      archivoenviar := EncodeFile(OpenDialog1.FileName);

      RESTRequest.ClearBody;
      jsRequest := TJSONObject.Create();
      jsRequest.AddPair('filebase', archivoenviar);
      jsRequest.AddPair('namefile', ExtractFileName(OpenDialog1.FileName));
      RESTRequest.AddBody(jsRequest);
      jsRequest.Free();

      RESTRequest.Execute;
      showmessage('Se envio correctamente el archivo: "' +
        ExtractFileName(OpenDialog1.FileName) + '"');

    except
      showmessage('Error al enviar archivo');
      // showmessage(RESTResponse.Content);

    end;
    // showmessage(RESTResponse.Content);

  end;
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
  txtRecargo.Text := '';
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
  txtRecargo.Text := '';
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
        Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[5, I],
        0) - StrToFloat(SgIngredientes.Cells[7, I]) +
        StrToFloatdef(SgIngredientes.Cells[8, I], 0) +
        StrToFloatdef(SgIngredientes.Cells[9, I], 0) +
        StrToFloatdef(SgIngredientes.Cells[10, I], 0)]);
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

      s := 'Select impuesto1,impuesto2,flete,reduce_imp from articulo where id_articulo='
        + SgIngredientes.Cells[0, j];
      Q1.Close;
      Q1.sql.Clear;
      Q1.sql.Add(s);
      Q1.open;

      if SgIngredientes.Cells[7, j] = '' then
        Desc := 0.00
      Else
        Desc := StrToFloatdef(SgIngredientes.Cells[7, j], 0);

      if SgIngredientes.Cells[8, j] <> '' then
        recargo := StrToFloatdef(SgIngredientes.Cells[8, j], 0)
      Else
        recargo := 0.00;

      Impuesto := Q1.FieldByName('impuesto1').AsFloat / 100;
      Impuesto2 := Q1.FieldByName('impuesto2').AsFloat / 100;
      reduce_imp2 := Q1.FieldByName('reduce_imp').AsString;

      if Trim(SgIngredientes.Cells[5, j]) = '' then
        SgIngredientes.Cells[5, j] := '0.0';

      if Trim(SgIngredientes.Cells[7, j]) = '' then
        SgIngredientes.Cells[7, j] := '0.0';

      if Trim(SgIngredientes.Cells[12, j]) = '' then
        SgIngredientes.Cells[12, j] := '0.0';

      SubTotal := StrToFloatdef(SgIngredientes.Cells[5, j], 0) -
        StrToFloatdef(SgIngredientes.Cells[7, j], 0);

      Iva := (SubTotal + recargo + StrToFloatdef(SgIngredientes.Cells[12, j], 0)
        ) * Impuesto;


      // if (opcion_reduce = strtoint(reduce_imp2)) and (strtoint(reduce_imp2) > 0)
      // or (opcion_reduce = 3) and (reduce_imp2 <> '0') then

      // if (reduce_Imp.Checked) or (Reduce_Harina.Checked) or
      // (Reduce_Carnes.Checked) or (reduce_otros.Checked) then
      if reduceimpuesto(SgIngredientes.Cells[0, j]) then
        ila := 0.0
      Else
        ila := (SubTotal) * Impuesto2;

      SgIngredientes.Cells[9, j] := Format('%12.2f', [Iva]);
      SgIngredientes.Cells[10, j] := Format('%12.2f', [ila]);;
      SgIngredientes.Cells[13, j] :=
        Format('%12.2f',
        [(SubTotal + ila + Iva + StrToFloatdef(SgIngredientes.Cells[8, j],
        0) + StrToFloatdef(SgIngredientes.Cells[12, j], 0))]);

      total_neto := (total_neto + StrToFloatdef(SgIngredientes.Cells[5, j], 0) +
        StrToFloatdef(SgIngredientes.Cells[8, j], 0)) - Desc;
      total_iva := total_iva + StrToFloatdef(SgIngredientes.Cells[9, j], 0);
      total_ila := total_ila + StrToFloatdef(SgIngredientes.Cells[10, j], 0);
      TotalFlete := TotalFlete + StrToFloatdef(SgIngredientes.Cells[12, j], 0);
      Ttotal := total_neto + total_iva + total_ila + TotalFlete;

    end;
  end;
  TFlete.Caption := Format('%12.2m', [TotalFlete]);
  SubT.Caption := Format('%12.2m', [total_neto]);
  sImp1.Caption := Format('%12.2m', [total_iva]);
  SImp2.Caption := Format('%12.2m', [total_ila]);
  total.Caption := FormatFloat('0', round(total_neto + TotalFlete + total_iva +
    total_ila));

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
          suma := suma + (StrToFloatdef(SgIngredientes.Cells[2, I], 0) *
            StrToFloatdef(SgIngredientes.Cells[3, I], 0));
          // suma cantidad por precio
          SgIngredientes.Cells[7, I] :=
            Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[2, I],
            0) * StrToFloatdef(SgIngredientes.Cells[3, I], 0) *
            (StrToFloatdef(txtDescuentoTotal.Text, 0) / 100)]);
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
          suma := suma + (StrToFloatdef(SgIngredientes.Cells[2, I], 0) *
            StrToFloatdef(SgIngredientes.Cells[3, I], 0));
      // suma total cantidad por precio

      if (suma <> 0) then
        divi := (StrToFloatdef(txtPesosTotal.Text, 0) * 100) / suma;
      // porcentaje

      for I := 1 to SgIngredientes.RowCount - 1 do // colocar % y $ por item
      begin
        if SgIngredientes.Cells[0, I] <> '' then
        begin
          SgIngredientes.Cells[6, I] := Format('%12.2f', [divi]); // %
          if (SgIngredientes.Cells[2, I] <> '') and
            (SgIngredientes.Cells[3, I] <> '') and
            (SgIngredientes.Cells[6, I] <> '') then
            SgIngredientes.Cells[7, I] :=
              Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[5, I],
              0) * (divi / 100)]); // $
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
          [(StrToFloatdef(SgIngredientes.Cells[2, SgIngredientes.Row],
          0) * StrToFloatdef(SgIngredientes.Cells[3, SgIngredientes.Row], 0)) *
          StrToFloatdef(SgIngredientes.Cells[6, SgIngredientes.Row], 0) / 100]);
      // $
      if SgIngredientes.Cells[7, SgIngredientes.Row] = '' then
        SgIngredientes.Cells[7, SgIngredientes.Row] := '0.00'
      else if (SgIngredientes.Cells[2, SgIngredientes.Row] <> '') and
        (SgIngredientes.Cells[3, SgIngredientes.Row] <> '') and
        (Trim(SgIngredientes.Cells[2, SgIngredientes.Row]) <> '0.00') and
        (Trim(SgIngredientes.Cells[3, SgIngredientes.Row]) <> '0.00') then
        SgIngredientes.Cells[6, SgIngredientes.Row] :=
          Format('%12.2f',
          [(StrToFloatdef(SgIngredientes.Cells[7, SgIngredientes.Row], 0) * 100)
          / (StrToFloatdef(SgIngredientes.Cells[2, SgIngredientes.Row],
          0) * StrToFloatdef(SgIngredientes.Cells[3, SgIngredientes.Row], 0))]);
      // %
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
        [(StrToFloatdef(SgIngredientes.Cells[7, SgIngredientes.Row], 0) * 100) /
        (StrToFloatdef(SgIngredientes.Cells[2, SgIngredientes.Row],
        0) * StrToFloatdef(SgIngredientes.Cells[3, SgIngredientes.Row], 0))]);
    // %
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
          suma := suma + (StrToFloatdef(SgIngredientes.Cells[2, I], 0) *
            StrToFloatdef(SgIngredientes.Cells[3, I], 0));
    // suma cantidad por precio

    // else
    // sgingredientes.cells[8,i]:='0.00';

    // CONVERSION PORCENTAJE A Nº
    if (SgIngredientes.Cells[2, SgIngredientes.Row] <> '') and
      (SgIngredientes.Cells[3, SgIngredientes.Row] <> '') then
    begin
      if optPorcentaje.Checked = True then
        conver := (StrToFloatdef(txtRecargo.Text, 0) / 100) * suma
      else if optPesos.Checked = True then
        // no hay conversion, sólo asignación
        conver := StrToFloatdef(txtRecargo.Text, 0)
      else if SgIngredientes.Cells[8, SgIngredientes.Row] <> '' then
        conver := StrToFloatdef(SgIngredientes.Cells[8, SgIngredientes.Row], 0);

      // DIVIDIR RECARGO / TOTAL

      // BY HSB se agrego and (txtRecargo.Text <> '0') porque sino prorratea con la opcion "ninguno"
      if ((txtRecargo.Text <> '') and (txtRecargo.Text <> '0')) and (suma <> 0)
      then
        divi := conver / suma;

      if (SgIngredientes.Cells[8, SgIngredientes.Row] = '') and
        (txtRecargo.Text = '') then // dejar en cero si no escribió nada
        SgIngredientes.Cells[8, SgIngredientes.Row] := '0.00';

      // CARGAR RECARGO EN LA GRILLA

      // BY HSB se agrego and (txtRecargo.Text <> '0') porque sino prorratea con la opcion "ninguno"
      if (txtRecargo.Text <> '') and (txtRecargo.Text <> '0') then
        for I := 1 to SgIngredientes.RowCount - 1 do
          if (SgIngredientes.Cells[2, I] <> '') and
            (SgIngredientes.Cells[3, I] <> '') then
            SgIngredientes.Cells[8, I] :=
              Format('%12.2f',
              [(StrToFloatdef(SgIngredientes.Cells[2, I],
              0) * StrToFloatdef(SgIngredientes.Cells[3, I], 0)) * (divi)]);

      // SUBTOTAL
      for I := 1 to SgIngredientes.RowCount - 1 do
        if (SgIngredientes.Cells[5, I] <> '') and
          (SgIngredientes.Cells[7, I] <> '') and
          (SgIngredientes.Cells[8, I] <> '') and
          (SgIngredientes.Cells[9, I] <> '') then
          SgIngredientes.Cells[13, I] :=
            Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[5, I],
            0) - StrToFloatdef(SgIngredientes.Cells[7, I], 0) +
            StrToFloatdef(SgIngredientes.Cells[8, I], 0) +
            StrToFloatdef(SgIngredientes.Cells[9, I], 0) +
            StrToFloatdef(SgIngredientes.Cells[10, I], 0)]);
      // +StrToFloat(sgingredientes.Cells[12,sgingredientes.row])]);
    end;
  end;

  // SUB TOTAL FILA COMPLETA (TOTAL-DESCUENTOS+RECARGOS+IVA+IMPVAR)
  if SgIngredientes.Col = 13 then
  begin
    {
      Se rediseña este proceso, para q recorra toda la grilla y ponga los voleres correctos
      02/11/2020
      by A.N.
    }
    for I := 1 to SgIngredientes.RowCount - 1 do
      if (SgIngredientes.Cells[5, I] <> '') and
        (SgIngredientes.Cells[7, I] <> '') and
        (SgIngredientes.Cells[8, I] <> '') and (SgIngredientes.Cells[9, I] <> '')
      then
        SgIngredientes.Cells[13, I] :=
          Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[5, I],
          0) - StrToFloatdef(SgIngredientes.Cells[7, I], 0) +
          StrToFloatdef(SgIngredientes.Cells[8, I], 0) +
          StrToFloatdef(SgIngredientes.Cells[9, I], 0) +
          StrToFloatdef(SgIngredientes.Cells[10, I], 0)

          ]);

  end;

  // ********************** COLOCAR SUBTOTAL
  suma := 0;
  for I := 1 to SgIngredientes.RowCount - 1 do
    if (SgIngredientes.Cells[13, I] <> '') then
      suma := suma + StrToFloatdef(SgIngredientes.Cells[13, I], 0);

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
          cant := StrToFloatdef(SgIngredientes.Cells[2, SgIngredientes.Row], 0);
        except
          cant := 0;
        end;

        try
          punit := StrToFloatdef(SgIngredientes.Cells[3,
            SgIngredientes.Row], 0);
        except
          punit := 0;
        end;

        try
          Desc := StrToFloatdef(SgIngredientes.Cells[7, SgIngredientes.Row], 0);
        except
          Desc := 0;
        end;

        Imp1 := ModuloBD.qSS.FieldByName('impuesto1').AsFloat / 100;
        Imp1b := Imp1;
        Imp2 := ModuloBD.qSS.FieldByName('impuesto2').AsFloat / 100;
        reduce := ModuloBD.qSS.FieldByName('reduce_imp').AsInteger;


        // sgingredientes.Cells[9,sgingredientes.row]:=Format('%12.2f',[(((cant*punit)-desc + StrToFloat(sgingredientes.Cells[8,sgingredientes.row]))*Imp1)]);
        // el iva se calcula excluyendo al recargo. by Alex 07-02-2008

        SgIngredientes.Cells[9, SgIngredientes.Row] :=
          Format('%12.2f',
          [((((cant * punit) + StrToFloatdef(SgIngredientes.Cells[12,
          SgIngredientes.Row], 0) + StrToFloatdef(SgIngredientes.Cells[8,
          SgIngredientes.Row], 0)) - Desc) * Imp1)]);
        // +StrToFloat(SGingredientes.Cells[12,sgingredientes.row]))-desc)*Imp1)]);
        // if (Reduce_Carnes.Checked) and (reduce = 1) or (reduce_Imp.Checked) and
        // (reduce > 0) or (Reduce_Harina.Checked) or (reduce_otros.Checked) and
        // (reduce = 2) then

        if reduceimpuesto(SgIngredientes.Cells[0, SgIngredientes.Row]) then
          // if (reduce_Imp.Checked) and (reduce=1) or (reduce_Imp.Checked) and (reduce=2)then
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

      suma := 0;
      Imp1 := 0;
      Imp2 := 0;

      for I := 1 to SgIngredientes.RowCount - 1 do
      begin

        if Trim(SgIngredientes.Cells[9, I]) <> '' then
        begin
          Imp1 := Imp1 + StrToFloatdef(SgIngredientes.Cells[9, I], 0);
        end;

        if Trim(SgIngredientes.Cells[10, I]) <> '' then
        begin
          Imp2 := Imp2 + StrToFloatdef(SgIngredientes.Cells[10, I], 0);
        end;

        if Trim(SgIngredientes.Cells[13, I]) <> '' then
        begin
          suma := suma + StrToFloatdef(SgIngredientes.Cells[13, I], 0);
        end;
      end;

      SubT.Caption := Format('%12.2m', [suma - Imp1 - Imp2]);
      sImp1.Caption := Format('%12.2m', [Imp1]);
      SImp2.Caption := Format('%12.2m', [Imp2]);
      total.Caption := FormatFloat('0', round(suma));
    end;

    // -- hacer que recorra los subtotales y sume en los captions

    suma := 0;
    for I := 1 to SgIngredientes.RowCount do
      if (SgIngredientes.Cells[5, I] <> '') then
        try
          suma := suma + (StrToFloatdef(SgIngredientes.Cells[5, I], 0) -
            StrToFloatdef(SgIngredientes.Cells[7, I], 0) +
            StrToFloatdef(SgIngredientes.Cells[8, I], 0));
        except
        end;

    sumaImp1 := 0;
    for I := 1 to SgIngredientes.RowCount do
      if (SgIngredientes.Cells[9, I] <> '') then
        try
          sumaImp1 := sumaImp1 + StrToFloatdef(SgIngredientes.Cells[9, I], 0);
        except
        end;

    sumaImp2 := 0;
    for I := 1 to SgIngredientes.RowCount do
      if (SgIngredientes.Cells[10, I] <> '') then
        try
          sumaImp2 := sumaImp2 + StrToFloatdef(SgIngredientes.Cells[10, I], 0);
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
    IvaRecargo := SumaRecargo * (ModuloBD.qSS.FieldByName('iva').AsFloat / 100);

    sImp1.Caption := Format('%12.2m', [sumaImp1]);
    TFlete.Caption := Format('%12.2m', [sumaFlete]);
    SImp2.Caption := Format('%12.2m', [sumaImp2]);
    total.Caption := FormatFloat('0',
      round(suma + sumaImp1 + sumaImp2 + sumaFlete));

  end;

end;

procedure TFrmNFacturaSG.SgIngredientesRowMoved(Sender: TObject;
  FromIndex, ToIndex: integer);
begin
  SgIngredientes.Cells[5, SgIngredientes.Row] :=
    Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[2, SgIngredientes.Row],
    0) * StrToFloatdef(SgIngredientes.Cells[3, SgIngredientes.Row], 0)]);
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
      sql := 'select impuesto1,impuesto2 from articulo where id_articulo="' +
        Trim(SgIngredientes.Cells[0, I]) + '"';
      PQueryADO(ModuloBD.qSS, sql, 'o',
        'Consulta imp1 e imp2 de tabla articulo');
      if ModuloBD.qSS.RecordCount <> 0 then
      begin
        try
          cant := StrToFloatdef(SgIngredientes.Cells[2, I], 0);
        except
          cant := 0;
        end;

        try
          punit := StrToFloatdef(SgIngredientes.Cells[3, I], 0);
        except
          punit := 0;
        end;

        try
          if SgIngredientes.Cells[7, I] = '' then
            // VALIDACION PARA EVITAR FLOATING POINT - BY ALEX
            Desc := 0
          else
            Desc := StrToFloatdef(SgIngredientes.Cells[7, I], 0);
        except
          Desc := 0;
        end;

        Imp1 := ModuloBD.qSS.FieldByName('impuesto1').AsFloat / 100;
        Imp2 := ModuloBD.qSS.FieldByName('impuesto2').AsFloat / 100;
        // sumaImp1:=sumaImp1+(StrToFloat(SG1.Cells[9,i])*Imp1);
        // sumaImp2:=sumaImp2+(StrToFloat(SG1.Cells[9,i])*Imp2);
        sumaImp1 := 0;
        sumaImp2 := 0;
        try
          if SgIngredientes.Cells[8, I] = '' then
            // VALIDACION PARA EVITAR EL FLOATING POINT - BY ALEX
            sumaImp1 := sumaImp1 +
              ((cant * punit) - Desc + StrToFloatdef(SgIngredientes.Cells
              [12, I], 0))
          else
            sumaImp1 := sumaImp1 +
              (((cant * punit) - Desc + StrToFloatdef(SgIngredientes.Cells[8,
              I], 0) + StrToFloatdef(SgIngredientes.Cells[12, I], 0)) * Imp1);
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
        suma := suma + (StrToFloatdef(SgIngredientes.Cells[5, I], 0) -
          StrToFloatdef(SgIngredientes.Cells[7, I], 0)) +
          StrToFloatdef(SgIngredientes.Cells[8, I], 0);
      except
      end;

  sumaImp1 := 0;
  for I := 1 to SgIngredientes.RowCount do
    if (SgIngredientes.Cells[9, I] <> '') then
      try
        sumaImp1 := sumaImp1 + StrToFloatdef(SgIngredientes.Cells[9, I], 0);
      except
      end;

  sumaImp2 := 0;
  for I := 1 to SgIngredientes.RowCount do
    if (SgIngredientes.Cells[10, I] <> '') then
      try
        sumaImp2 := sumaImp2 + StrToFloatdef(SgIngredientes.Cells[10, I], 0);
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
  total.Caption := FormatFloat('0', round(suma + sumaImp1 + sumaImp2));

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
    + '"' + DateToStr(Fecha.date) + '",' + '"Traspaso de A.Hijo Fact#' +
    Factura.Text + 'A.Padre ' + Id_Art_Padre + '")';
  PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

  s := 'select last_insert_id() as ultimo';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');
  id_mov := ModuloBD.qSS.FieldByName('ultimo').AsInteger;
  // ------------------------------------------------

  s := 'select id_bodega, cantidad from stock_bodega where id_articulo = ' +
    Id_Art_Hijo + ' and cantidad > 0';
  PQueryADO(ModuloBD.qSS, s, 'o', 'buscando bodegas donde este el art. hijo');
  while not ModuloBD.qSS.Eof do
  begin
    Cant_a_Transferir := ModuloBD.qSS.FieldByName('cantidad').AsString;
    id_bodega_Tmp := ModuloBD.qSS.FieldByName('id_bodega').AsString;

    // Nombre Bodega Tmp
    s := 'select nombre from bodega where id_bodega = ' + id_bodega_Tmp;
    PQueryADO(ModuloBD.qSS3, s, 'o', 'Nombre Bodega');
    Nombre_Bodega := ModuloBD.qSS3.FieldByName('nombre').AsString;

    // Calculos Art.Hijo
    // Costo_Articulo
    squery := 'select max(id_mov) as maximo from detmovart where id_articulo="'
      + Id_Art_Hijo + '"';
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    If Trim(ModuloBD.qSS3.FieldByName('maximo').AsString) <> '' then
    begin
      squery := 'select CostoUnit from detmovart where id_mov="' +
        Trim(ModuloBD.qSS3.FieldByName('maximo').AsString) +
        '" and id_articulo = "' + Id_Art_Hijo + '"';
      PQueryADO(ModuloBD.qSS3, squery, 'o',
        'Edición Artículo:seleccionando max secuencia');
      if (ModuloBD.qSS3.FieldByName('CostoUnit').AsFloat <> 0) then
        Costo_Art := ModuloBD.qSS3.FieldByName('CostoUnit').AsString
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
      Saldo_Art := ModuloBD.qSS3.FieldByName('saldo').AsString
    else
      Saldo_Art := '0';

    // Saldo total en bodegas
    squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Hijo;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_en_bodegas := ModuloBD.qSS3.FieldByName('saldo').AsString
    else
      Saldo_en_bodegas := '0';

    // variables para DetMovArt
    Stock_ArtAnt := Saldo_Art;
    Saldo_Art := FloatToStr
      ((StrToFloatdef(Saldo_Art, 0) - StrToFloatdef(Cant_a_Transferir, 0)));
    Costo_ArtAnt := Costo_Art;
    PUnitCompra := Costo_Art;
    En_stock := FloatToStr(StrToFloatdef(Saldo_en_bodegas, 0) -
      StrToFloatdef(Stock_ArtAnt, 0));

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
      + Format('%12.2f', [StrToFloatdef(Saldo_Art, 0) * StrToFloatdef(Costo_Art,
      0)]) + ',' + Format('%12.2f', [StrToFloatdef(Costo_ArtAnt, 0)]) + ',' +
      Format('%12.2f', [StrToFloatdef(Stock_ArtAnt, 0)]) + ',' +
      Format('%12.2f', [StrToFloatdef(Costo_Art, 0)]) +
      ',1,"TRANSF.ART.GENERICO","' + Nombre_Bodega + '")';

    LogFactura(s, 'Proceso: Inserta DetMovArt');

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
    Id_Bodega_Compra := ModuloBD.qSS3.FieldByName('id_bodega').AsString;
    // Bodega compra Art.Padre

    // Nombre Bodega Compra
    s := 'select nombre from bodega where id_bodega = ' + Id_Bodega_Compra;
    PQueryADO(ModuloBD.qSS3, s, 'o', 'Nombre Bodega');
    Nombre_Bodega := ModuloBD.qSS3.FieldByName('nombre').AsString;

    // Costo_Articulo
    squery := 'select max(id_mov) as maximo from detmovart where id_articulo="'
      + Id_Art_Padre + '"';
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    If Trim(ModuloBD.qSS3.FieldByName('maximo').AsString) <> '' then
    begin
      squery := 'select CostoUnit from detmovart where id_mov="' +
        Trim(ModuloBD.qSS3.FieldByName('maximo').AsString) +
        '" and id_articulo = "' + Id_Art_Padre + '"';
      PQueryADO(ModuloBD.qSS3, squery, 'o',
        'Edición Artículo:seleccionando max secuencia');
      if (ModuloBD.qSS3.FieldByName('CostoUnit').AsFloat <> 0) then
        Costo_Art := ModuloBD.qSS3.FieldByName('CostoUnit').AsString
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
      Saldo_Art := ModuloBD.qSS3.FieldByName('saldo').AsString
    else
      Saldo_Art := '0';

    // Saldo total en bodegas
    squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Padre;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_en_bodegas := ModuloBD.qSS3.FieldByName('saldo').AsString
    else
      Saldo_en_bodegas := '0';

    // variables para DetMovArt
    Stock_ArtAnt := Saldo_Art;
    Saldo_Art := FloatToStr
      ((StrToFloatdef(Saldo_Art, 0) + StrToFloatdef(Cant_a_Transferir, 0)));
    Costo_ArtAnt := Costo_Art;
    PUnitCompra := Costo_Art;
    En_stock := FloatToStr(StrToFloatdef(Saldo_en_bodegas, 0) +
      StrToFloatdef(Cant_a_Transferir, 0));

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
      + Format('%12.2f', [StrToFloatdef(Saldo_Art, 0) * StrToFloatdef(Costo_Art,
      0)]) + ',' + Format('%12.2f', [StrToFloatdef(Costo_ArtAnt, 0)]) + ',' +
      Format('%12.2f', [StrToFloatdef(Stock_ArtAnt, 0)]) + ',' +
      Format('%12.2f', [StrToFloatdef(Costo_Art, 0)]) +
      ',1,"TRANSF.ART.GENERICO","' + Nombre_Bodega + '")';

    LogFactura(squery, 'Proceso: Inserta DetMovArt');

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
  diferencia := StrToFloatdef(xx_ila.Caption, 0) -
    StrToFloatdef(rec_ila.Text, 0);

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
  diferencia := StrToFloatdef(xx_iva.Caption, 0) -
    StrToFloatdef(rec_iva.Text, 0);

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
  diferencia := StrToFloatdef(xx_neto.Caption, 0) -
    StrToFloatdef(rec_neto.Text, 0);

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
  diferencia := StrToFloatdef(xx_total.Caption, 0) -
    StrToFloatdef(rec_total.Text, 0);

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

function TFrmNFacturaSG.reduceimpuesto(elidart: string): Boolean;
var
  s: string;
begin
  //
  result := False;
  if (reduce_Imp.Checked) then
  begin
    s := 'Select reduce_imp from articulo where id_articulo=' + elidart;
    ModuloBD.QryExecute.Close;
    ModuloBD.QryExecute.sql.Clear;
    ModuloBD.QryExecute.sql.Add(s);
    ModuloBD.QryExecute.open;

    if (ModuloBD.QryExecute.FieldByName('reduce_imp').Value = 1) or
      (ModuloBD.QryExecute.FieldByName('reduce_imp').Value = 2) or
      (ModuloBD.QryExecute.FieldByName('reduce_imp').Value = 4) then
      result := True;

  end
  else if (Reduce_Harina.Checked) or (Reduce_Carnes.Checked) or
    (reduce_otros.Checked) then
  begin

    s := 'Select reduce_imp from articulo where id_articulo=' + elidart;
    ModuloBD.QryExecute.Close;
    ModuloBD.QryExecute.sql.Clear;
    ModuloBD.QryExecute.sql.Add(s);
    ModuloBD.QryExecute.open;

    if (ModuloBD.QryExecute.FieldByName('reduce_imp').Value = 1) and
      (Reduce_Carnes.Checked) then
      result := True;

    if (ModuloBD.QryExecute.FieldByName('reduce_imp').Value = 2) and
      (Reduce_Harina.Checked) then
      result := True;

    if (ModuloBD.QryExecute.FieldByName('reduce_imp').Value = 4) and
      (reduce_otros.Checked) then
      result := True;

  end;

end;

procedure TFrmNFacturaSG.Reduce_CarnesClick(Sender: TObject);
begin
  if (Reduce_Carnes.Checked) then
  begin
    reduce_ninguno.Checked := False;
    reduce_Imp.Checked := False;
    Reduce_Harina.Checked := False;
    reduce_otros.Checked := False;
    opcion_reduce := 1;
  end;
  // Tabula;
  CalcTotales;
end;

procedure TFrmNFacturaSG.Reduce_HarinaClick(Sender: TObject);
begin
  if (Reduce_Harina.Checked) then
  begin
    reduce_ninguno.Checked := False;
    Reduce_Carnes.Checked := False;
    reduce_Imp.Checked := False;
    reduce_otros.Checked := False;
    opcion_reduce := 2;
  end;
  // Tabula;
  CalcTotales;
end;

procedure TFrmNFacturaSG.reduce_ImpClick(Sender: TObject);
begin
  if (reduce_Imp.Checked) then
  begin
    reduce_ninguno.Checked := False;
    Reduce_Carnes.Checked := False;
    Reduce_Harina.Checked := False;
    reduce_otros.Checked := False;
    opcion_reduce := 3;
  end;
  // Tabula;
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
  // Tabula;
  CalcTotales;
end;

procedure TFrmNFacturaSG.reduce_otrosClick(Sender: TObject);
begin
  if (reduce_otros.Checked) then
  begin
    reduce_ninguno.Checked := False;
    Reduce_Carnes.Checked := False;
    reduce_Imp.Checked := False;
    Reduce_Harina.Checked := False;
    opcion_reduce := 4;
  end;
  // Tabula;
  CalcTotales;

end;

// ******************************************************************************************//
procedure TFrmNFacturaSG.AceptarClick(Sender: TObject);
var

   id_mov, I, code, k, id_factura, reduce_factura, var1, IncGrilla, id_mov_modificado,
   id_articulo_eliminado, id_articulo_modificado, bodega_origen, bodega_destino, movimiento,
   id_centro_ingreso, fila, id_turno, Id_MovEdicion, IdMovFactura, IdArtModificado, KeyLocal,
   neto, total_factura, recude_factura, recargo, z, impuesto_detalle, impuesto_detalle2,
   TipoAnio, xidfac, Columnas, JJ : integer;

   TSaldoartAnt, TSaldoart, enstock, SaldoArt, CostoArt, CostoArtant,
   STockArtAnt, PUnitCompra, cant_articulo, total1, j, l, Impuesto1, Impuesto2, NuevaCantidad,
   vimp1, vimp2, Impu1, Impu2, vaimp1, vaimp2, precioPonderado, var2, var3, var4,
   aux3, aux4, aux2, copiaaux3, Imp1, Imp2, inv_x_compra, precio_ajuste, cpp_anterior,
   precio_unit, cantidad_eliminada, Saldo_en_bodega, total_dma, stock_ant, nueva_cantidad,
   debe, haber, costo_art_ant, costo_art_nuevo, Costo_Art, cantidad_anterior, cantidad_articulo,
   CantDidArt, TotalDid, Valor, vSubtotal, porcent_descto, validomonto, cantidad_detalle, precio_detalle,
   total_detalle, ValorFlete, CPPflete, Impuesto2cabecera, cantanterior, cantunid, costoactual : real;

   vBDestino, id_centroingreso, squery, coma, id_bodega, invxcompra, id_operador,
   unidad, s, aux_id, aux_art, aux_precio, aux_imp1, aux_imp2, aux_cant,
   DescuentoPorcentaje, DescuentoPesos, RecargoPorcentaje, RecargoPesos, FleteTotal,
   Desc, reca, ID_FacturaTxt, aux, bod_origen, bod_destino, valor1, valor2, bo, bd,
   Id_Bodega_Compra, id1, id2, Id_Articulo_Padre, id_clasificacion, observacion_factura,
   ID_ORDEN, IdLocal, IdDid, RespDid, DetalleDid, NombreLocal, RutLocal, IdOrden,
   totalc, softland, moneda, Titulos, MaxPeriodo, NomLocal, linea, id_factura_WS, json1,
   llave_cierre, llave_apertura, factura_compra, opcion_documento, opcion_detalle,
   Direccion, IdCliente, Nombre, NombreLog, estado_envio, corchete_cierre, corchete_apertura,
   html, StrJson, FechaV, s2, anio, mes, dia, NuevaFecha : string;

   editada, EditadaXDid, Fila_Nueva, sqlOK, InserteEliminacion: Boolean;

   sg: TStringList;

   WS_EstadoFactura, Ws_Did: webServicePortType;

   json: TextFile;

   LHandler1: TIdSSLIOHandlerSocketOpenSSL;

   jsonToSendWS: TStringStream;

   Impuesto_corregido: double;

   Fecha_Venc: Tdate;

begin

   Aceptar.Enabled := False;

   if   not ModuloBD.bd_sqlserver.InTransaction
   then ModuloBD.bd_sqlserver.BeginTrans;

   try

      Columnas := 12;

      for I := 1 to SgIngredientes.RowCount - 1 do
      begin

         for JJ := 1 to Columnas - 1 do
         begin

            if   (SgIngredientes.Cells[0, I] <> '') and
                 (SgIngredientes.Cells[JJ, I] = '') or
                 (SgIngredientes.Cells[1, I] <> '') and
                 (SgIngredientes.Cells[JJ, I] = '')
            then begin

               Application.Title := 'Aviso';

               SgIngredientes.Cells[2, I];
               SgIngredientes.SetFocus;

               showmessage('Existe un error en el cálculo, para el' + chr(13)
                          +'Artículo ' + SgIngredientes.Cells[1, I]);

               exit;

            end;

         end;

      end;

      for I := 1 to SgIngredientes.RowCount - 1 do
      begin

         if   (SgIngredientes.Cells[0, I] <> '') and
              (SgIngredientes.Cells[1, I] <> '')
         then begin

            FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
            FormatSettings.DateSeparator := '-';

            if   USA_FECHA_VENCIMIENTO
            then begin

               try
                  {
                    Validar el campo fecha, en un formato valido
                    aaaa-mm-dd

                    14/10/2020
                    by A.N.
                  }
                  anio := Copy(SgIngredientes.Rows[I].strings[14], 7, 4);
                  mes := Copy(SgIngredientes.Rows[I].strings[14], 4, 2);
                  dia := Copy(SgIngredientes.Rows[I].strings[14], 1, 2);

                  fecha_valida.date := StrToDate(anio + '-' + mes + '-' + dia);
                  SgIngredientes.Rows[I].strings[14] := Fechabd(fecha_valida.date);

               except

                  begin

                     s := 'select DIAS_VENCIMIENTO from articulo where id_articulo='+SgIngredientes.Rows[I].strings[0];
                     Qlee1.Close;
                     Qlee1.sql.Clear;
                     Qlee1.sql.Add(s);
                     Qlee1.open;

                     SgIngredientes.Rows[I].strings[14] := DateToStr(date() + Qlee1.FieldByName('DIAS_VENCIMIENTO').AsInteger);

                  end;

               end;

            end;

         end;

      end;

      linea := '';
      llave_apertura := '{';
      llave_cierre := '},';
      corchete_apertura := '[';
      corchete_cierre := ']';
      TabulaOC;
      Tabula;

      CalcTotales;

      USA_RECALCULO_COSTO := True;

      Aceptar.Enabled := False;
      sqlOK := True;

      Sw2 := False; // SW PARA INSERTAR NEGATIVOS

      if   pase = False
      then CalcTotales;

      Application.ProcessMessages;

      totalc := StringReplace(total.Caption, ' ', '', [rfReplaceAll]);
      totalc := StringReplace(totalc, ',', '.', [rfReplaceAll]);

      Application.Title := 'Aviso';

      if   recalcula = False
      then begin

         if   MessageDlg('EL TOTAL DEL DOCUMENTO ES ' + '$ ' + totalc + '' + #13 + #13
                     + '¿ESTÁ CORRECTO?', mtCustom, [mbYes, mbNo], 0) = mrNo
         then begin

            Aceptar.Enabled := True;

            {
            Aqui se debe re-formatear la columna 14 de la fecha de vencimiento de la grilla

            14/10/2020
            by A.N.
            }

            if USA_FECHA_VENCIMIENTO then
               for I := 1 to SgIngredientes.RowCount - 1 do
                  if   (SgIngredientes.Cells[0, I] <> '') and
                       (SgIngredientes.Cells[1, I] <> '')
                  then begin

                     anio := Copy(SgIngredientes.Rows[I].strings[14], 1, 4);
                     mes := Copy(SgIngredientes.Rows[I].strings[14], 6, 2);
                     dia := Copy(SgIngredientes.Rows[I].strings[14], 9, 2);

                     SgIngredientes.Rows[I].strings[14] := dia + '-' + mes + '-' + anio;
                  end;

            exit;

         end;

      end;

      observacion_factura := 'SIN GUIA';

      // BY HSB
      ModuloBD.qSS_Q2.Close;
      ModuloBD.qSS_Q2.sql.Text := 'select id_factura from factura where nfactura='+quotedstr(Factura.Text);
      ModuloBD.qSS_Q2.open;

      xidfac := ModuloBD.qSS_Q2.FieldByName('id_factura').AsInteger;

      memartborrar.First;

      while not memartborrar.Eof do
      begin

         s := 'delete from detalle_factura where id_factura=' + IntToStr(xidfac) +
              ' and id_articulo=' + Trim(memartborrarcodart.AsString);
         PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Borrando articulo factura sin guia');

         s := 'select id_bodega from articulo where id_articulo='+Trim(memartborrarcodart.AsString);
         PQueryADO(ModuloBD.qSS3, s, 'o', 'buscando bodega compra articulo padre');

         Id_Bodega_Compra := ModuloBD.qSS3.FieldByName('id_bodega').AsString;

         s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad - '
             +FloatToStr(memartborrarcant.AsFloat)
             +' where id_articulo='+Trim(memartborrarcodart.AsString)
             +' and id_bodega='+Id_Bodega_Compra;

         sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualizando los saldos en bodega compra');

         memartborrar.Next;

      end;

      memartborrar.EmptyDataSet;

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

      if   (recalcula = True) and (pase = False)
      then begin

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

               if   (SgIngredientes.Cells[0, I] <> '')
               then begin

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

         validomonto := StrToFloatdef(total.Caption, 0);

      except

         showmessage('Error en el descuento');
         Aceptar.Enabled := True;

         exit;

      end;

      if   FrmMFactura.marca.Text = '3'
      then begin

         IncGrilla := 1;

         while IncGrilla < SgIngredientes.RowCount do
         begin

           if   SgIngredientes.Cells[0, IncGrilla] <> ''
           then begin

              s := 'update detalle_orden set estado=1,nfactura=''' + Factura.Text +
               ''',id_proveedor=' + CodProv.Text + ' where id_orden = ' +
               vengo_deOC.Caption + ' and id_articulo=' + SgIngredientes.Cells
               [0, IncGrilla];

              // BY HSB
              LogFactura(s, 'Proceso: Edicion detalle_orden');

              Qlee1.Close;
              Qlee1.sql.Clear;
              Qlee1.sql.Add(s);
              Qlee1.ExecSQL;

              try
                 // BY HSB

                 s := 'update orden set factura=''S'',id_proveedor=' + CodProv.Text +
                      ' where id_orden = ' + vengo_deOC.Caption;

                 // BY HSB
                 LogFactura(s, 'Proceso: Edicion orden');

                 Qlee1.Close;
                 Qlee1.sql.Clear;
                 Qlee1.sql.Add(s);
                 Qlee1.ExecSQL;

              except
              end;

           end;

           IncGrilla := IncGrilla + 1;

         end;

         s := 'select * from detalle_orden where id_orden = ' + vengo_deOC.Caption + ' and nfactura is null';
         Qlee1.Close;
         Qlee1.sql.Clear;
         Qlee1.sql.Add(s);
         Qlee1.open;

         if   Qlee1.RecordCount = 0
         then begin

            s := 'update orden set factura=''S'',id_proveedor=' + CodProv.Text + ' where id_orden = ' + vengo_deOC.Caption;
            Qlee1.Close;
            Qlee1.sql.Clear;
            Qlee1.sql.Add(s);
            Qlee1.ExecSQL;

         end;

         if   tipo = 'Editar'
         then begin

            s := 'update orden set factura = ''S'' where id_orden = ' + vengo_deOC.Caption;

            // BY HSB
            LogFactura(s, 'Proceso: Edicion Factura');

            Qlee1.Close;
            Qlee1.sql.Clear;
            Qlee1.sql.Add(s);
            Qlee1.ExecSQL;
            observacion_factura := 'CON OC';

            s := 'update orden set factura = ''S'' where id_orden = ' + vengo_deOC.Caption;

            // BY HSB
            LogFactura(s, 'Proceso: Edicion Factura con Orden');

            Qlee1.Close;
            Qlee1.sql.Clear;
            Qlee1.sql.Add(s);

            try

               Qlee1.ExecSQL;

            except

               showmessage('Error en la Factura, FALTA LA ORDEN DE COMPRA' + chr(13)
                         + 'Comuniquese con Soporte Methodo');

               Aceptar.Enabled := True;

               exit;

            end;

         end;

         observacion_factura := 'CON OC';

      end;

      if   (reduce_Imp.Checked)
      then reduce_factura := 3;

      if   (Reduce_Carnes.Checked)
      then reduce_factura := 1;

      if   (Reduce_Harina.Checked)
      then reduce_factura := 2;

      if   (reduce_ninguno.Checked)
      then reduce_factura := 0;

      if   (reduce_otros.Checked)
      then reduce_factura := 4;

      DescuentoPorcentaje := txtDescuentoTotal.Text;
      DescuentoPesos := txtPesosTotal.Text;

      if   optPorcentaje.Checked = True
      then RecargoPorcentaje := txtRecargo.Text
      else RecargoPorcentaje := '';

      if   optPesos.Checked = True
      then RecargoPesos := txtRecargo.Text
      else RecargoPesos := '';

      if   cbx_clasificacion.Text <> ''
      then id_clasificacion := IntToStr(cbx_clasificacion.KeyValue)
      else id_clasificacion := '0';

      if   Trim(SgIngredientes.Cells[0, 1]) = ''
      then begin

         showmessage('No se han indicado artículos.');
         Aceptar.Enabled := True;

         exit;

      end;

      for I := 1 to SgIngredientes.RowCount - 1 do
      begin

         if   ((SgIngredientes.Rows[I].strings[0] <> '') and
              (SgIngredientes.Rows[I].strings[1] <> '') and
              (SgIngredientes.Rows[I].strings[2] <> '') And
              (SgIngredientes.Rows[I].strings[3] <> '')) and
              ((SgIngredientes.Rows[I].strings[4] <> '') And
              (SgIngredientes.Rows[I].strings[5] <> '') and
              (SgIngredientes.Rows[I].strings[6] <> '') And
              (SgIngredientes.Rows[I].strings[7] <> ''))
         then begin

            val(SgIngredientes.Rows[I].strings[0], l, code);

            if   code <> 0
            then begin

               showmessage('El código debe ser numérico');
               Aceptar.Enabled := True;

               exit;

            end;

         end;

      end;

      for I := 1 to SgIngredientes.RowCount - 1 do
      begin

         if   ((SgIngredientes.Rows[I].strings[0] <> '') and
              (SgIngredientes.Rows[I].strings[1] <> '') and
              (SgIngredientes.Rows[I].strings[2] <> '') And
              (SgIngredientes.Rows[I].strings[3] <> '')) and
              ((SgIngredientes.Rows[I].strings[4] <> '') And
              (SgIngredientes.Rows[I].strings[5] <> '') and
              (SgIngredientes.Rows[I].strings[6] <> '') And
              (SgIngredientes.Rows[I].strings[7] <> ''))
         then begin

            val(SgIngredientes.Rows[I].strings[2], l, code);

            if   code <> 0
            then begin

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
                  if   (strtoint(SgIngredientes.Rows[I].strings[0]) =
                       strtoint(SgIngredientes.Rows[fila].strings[0]))
                  then begin

                     showmessage('Se ha encontrado un error. Existe un articulo que tiene'
                                +chr(13)
                                +'DOBLE entrada en el detalle de la Factura ('
                                +SgIngredientes.Rows[I].strings[1] + ')' + chr(13)
                                +'Favor corrija el problema.');

                     Aceptar.Enabled := True;

                     pase := False;

                     exit;

                  end;

            end;

      end;

      Impu1 := 0;
      Impu2 := 0;

      // PARCHE PARA CHEKEAR QUE NO SE HAYA ELIMINADO UNA FILA Y NUEVAMENTE SER INGRESADA.
      RevisaArregloEliminacion;

      // ***EDITAR FACTURA
      if   tipo = 'Editar'
      then begin
         // COMPARAR AMBAS GRILLAS
         editada := False;
         EditadaXDid := False;

         if   impuesto_editado <> reduce_factura
         then editada := True;

         for I := 0 to SgIngredientes.RowCount - 1 do
         begin

            if   Trim(SgIngredientes.Cells[0, I]) <> ''
            then begin

               if   Trim(SgIngredientes.Cells[0, I]) <> Trim(Grilla.Cells[0, I])
               then editada := True;

               if   Trim(SgIngredientes.Cells[1, I]) <> Trim(Grilla.Cells[1, I])
               then editada := True;

               if   Trim(SgIngredientes.Cells[2, I]) <> Trim(Grilla.Cells[2, I])
               then begin

                  editada := True;
                  EditadaXDid := True;

               end;

               if   Trim(SgIngredientes.Cells[3, I]) <> Trim(Grilla.Cells[3, I])
               then editada := True;

               if   FormatFloat('0.00', StrToFloatdef(Trim(SgIngredientes.Cells[5, I]), 0)) <>
                    FormatFloat('0.00', StrToFloatdef(Trim(Grilla.Cells[5, I]), 0))
               then editada := True;

               if   FormatFloat('0.00', StrToFloatdef(Trim(SgIngredientes.Cells[6, I]), 0)) <>
                    FormatFloat('0.00', StrToFloatdef(Trim(Grilla.Cells[6, I]), 0))
               then editada := True;

               if   FormatFloat('0.00', StrToFloatdef(Trim(SgIngredientes.Cells[7, I]), 0)) <>
                    FormatFloat('0.00', StrToFloatdef(Trim(Grilla.Cells[7, I]), 0))
               then editada := True;

               if   FormatFloat('0.00', StrToFloatdef(Trim(SgIngredientes.Cells[8, I]), 0)) <>
                    FormatFloat('0.00', StrToFloatdef(Trim(Grilla.Cells[8, I]), 0))
               then editada := True;

            end;

         end;

         // Se debe actualizar la Fecha de Vencimiento y el id_clasificacion
         // by Alex 24/06/2008
         // tb se debe actualizar la fecha de ingreso de la factura
         s := 'update factura set Fecha_Vencimiento = ''' + Fechabd(Fecha_Vcmto.date) + ''', '
             +'SUBIDA_CLOUD=0, id_clasificacioncompra = ' + id_clasificacion + ', '
             +'fecha =''' + Fechabd(Fecha.date) + ''' where id_factura='+FrmMFactura.qSS_QOrdenid_factura.AsString;

         // BY HSB
         LogFactura(s, 'Proceso: Edicion Factura Cabecera');

         Qlee1.sql.Clear;
         Qlee1.sql.Add(s);
         Qlee1.ExecSQL;

         if   (editada = False) and (Txt_Estado.Text = '')
         then begin

            Close;
            Aceptar.Enabled := True;
            exit;

         end;

         Qlee1.sql.Clear;
         Qlee1.sql.Add('Select * from detalle_factura where id_factura ='+FrmMFactura.qSS_QOrdenid_factura.AsString);
         Qlee1.open;
         Qlee1.First;
         I := 0;

         while I < Qlee1.RecordCount do
         begin

            Qguarda1.sql.Clear;
            Qguarda1.sql.Add('select invxcompra from conversion_unid where id_articulo =' + Qlee1.FieldByName('id_Articulo').AsString);
            Qguarda1.open;

            invxcompra := Qguarda1.FieldByName('invxcompra').AsString;
            Qguarda1.sql.Clear;
            Qguarda1.sql.Add('select id_bodega from articulo where id_articulo =' + Qlee1.FieldByName('id_Articulo').AsString);
            Qguarda1.open;

            id_bodega := Qguarda1.FieldByName('id_bodega').AsString;

            I := I + 1;
            Qlee1.Next;

         end;

      end; // ----------------- FIN EDITAR -------------------------

      total1 := 0;
      coma := Char(39);

      if   Factura.Text <= ''
      then begin

         showmessage('N° Factura no válido');
         Factura.SetFocus;
         Aceptar.Enabled := True;
         exit;

      end
      else
      begin

         val(Factura.Text, j, code);
         if   code <> 0
         then begin

            showmessage('N° Factura no válido');
            Factura.SetFocus;
            Aceptar.Enabled := True;
            exit;

         end

      end;

      if   Rut.Text <= ''
      then begin

         showmessage('Rut no válido');
         Rut.SetFocus;
         Aceptar.Enabled := True;
         exit;

      end
      else
      begin

         val(Rut.Text, j, code);
         if   code <> 0
         then begin

            showmessage('Rut no válido');
            Rut.SetFocus;
            Aceptar.Enabled := True;
            exit;

         end;

         if   Dv.Text <= ''
         then begin

            showmessage('Falta dígito verificador');
            Dv.SetFocus;
            Aceptar.Enabled := True;
            exit;

         end;

      end;

      if   vengo_deOC.Caption = 'N'
      then ID_ORDEN := '0'
      else ID_ORDEN := vengo_deOC.Caption;

      Qprov.Filter := 'rut=' + Rut.Text;
      Qguarda.Close;

      Qlee1.sql.Clear;
      Qlee1.sql.Add('select * from operador where login =' + #39 + mainform.login + #39);
      Qlee1.open;

      id_operador := Qlee1.FieldByName('id_operador').AsString;

      // Actualizo ArtProv
      for I := 1 to SgIngredientes.RowCount - 1 do
         if   Trim(SgIngredientes.Cells[0, I]) <> ''
         then begin

            Qguarda.Close;
            Qguarda.sql.Clear;
            Qguarda.sql.Add('select * from artprov where id_proveedor='+CodProv.Text
                          + ' and id_articulo=' + SgIngredientes.Rows[I].strings[0]);
            Qguarda.open;

            // EXISTENCIA ARTICULO POR PROVEEDOR
            if   Qguarda.RecordCount = 0
            then begin

               Qguarda.Close;
               Qguarda.sql.Clear;
               Qguarda.sql.Add('insert into artprov(id_proveedor,id_articulo,precio) values('
                                          + CodProv.Text + ','
                                          + SgIngredientes.Rows[I].strings[0] + ','
                                          + SgIngredientes.Rows[I].strings[3] + ')');
               Qguarda.ExecSQL;

            end
            else
            begin

               s := 'update artprov set precio=' + SgIngredientes.Rows[I].strings[3]
                   +' where id_articulo=' + SgIngredientes.Rows[I].strings[0] + ' and id_proveedor=' + CodProv.Text;
               PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando PRECIO en ARTPROV');

            end;

         end;

      // Movimiento en Operador Transacción
      id_turno := FnSelectTurno;

      if GetIP(Host, IP, Err)
      then IP := IP
      else IP := '';

      s := 'INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,N_REGISTRO,'
          +'FECHA,OBSERVACION,HORA,turno,NUMERO_IP) VALUES ('
          + id_operador + ','
          + '''' + mainform.login + ''','
          + '1,'
          + '''' + Factura.Text + ''','
          + '''' + Fechabd(date) + ''','
          + '''INGRESO FACTURA s/guia Nº ' + Factura.Text + ', Prov: ' + CodProv.Text + ''','
          + '''' + TimeToStr(time) + ''','
          + IntToStr(id_turno) + ','
          + '''' + IP + ''')';
      PQueryADO(ModuloBD.qSS, s, 'e', 'Ingresando en OperadorTransaccion');
      tipo := 'Centralizador';

      // Genero MovArt ---> Para el Detalle de Movimientos
      if   (tipo = 'Nueva') or (tipo = 'Centralizador')
      then begin

         FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

         s := 'insert into movart (tipo,fecha,descripcion) values ('
             + IntToStr(TMA_FACTURA) + ','
             + '''' + DateToStr(Fecha.date) + ''','
             + '''Factura Nº ' + Factura.Text + ' Proveedor Nº ' + CodProv.Text + ''')';
         PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

         s := 'SELECT @@IDENTITY AS ultimo';
         PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');

         id_mov := ModuloBD.qSS.FieldByName('ultimo').AsInteger;

      end;

      // ------//NUEVA   FACTURA -------------------------
      if   tipo = 'Nueva'
      then begin // 1º IF

         if   Qprov.RecordCount < 0
         then begin

            Qguarda.sql.Clear;
            Qguarda.sql.Add('Insert into proveedor(rut,dv,Nombre) values('
                            +Rut.Text + ','
                            +''''+ Dv.Text + ''','
                            +''''+ Prov.Text +''')'
                           );
            Qguarda.ExecSQL;

         end;

         if   Trim(DescuentoPorcentaje) = ''
         then DescuentoPorcentaje := '';

         if   Trim(DescuentoPesos) = ''
         then DescuentoPesos := '';

         if   Trim(RecargoPorcentaje) = ''
         then RecargoPorcentaje := '';

         if   Trim(RecargoPesos) = ''
         then RecargoPesos := '';

         Impu1 := StrToFloatdef(StringReplace(sImp1.Caption, ',', '', [rfReplaceAll]), 0);
         Impu2 := StrToFloatdef(StringReplace(SImp2.Caption, ',', '', [rfReplaceAll]), 0);

         SubT.Caption := StringReplace(SubT.Caption, ',', '', [rfReplaceAll]);
         vTotal := StrToFloatdef(Trim(SubT.Caption), 0);

         TFlete.Caption := StringReplace(TFlete.Caption, ',', '', [rfReplaceAll]);
         toflete := StrToFloatdef(Trim(TFlete.Caption), 0);

         // BY HSB 25/05/2022
         // ***TABLA FACTURA
         if   FnExistenFacturas > 0
         then begin

            NuevoId := False;

            s := 'insert into factura (nfactura,id_proveedor,fecha,fecha_sistema,total,observacion,observacionusuario,'
                +'id_mov,imp1,imp2,desc_porcent,desc_monto,recargo_porcent,recargo_monto,fecha_vencimiento,id_clasificacioncompra,'
                +'totalflete,reduce_imp,id_orden,subida_cloud,exenta) values ('
                +''''+Factura.Text+''','
                +CodProv.Text+','
                +''''+Fechabd(Fecha.date)+''','
                +''''+Fechabd(date)+''','
                +n2bd(vTotal)+','
                +''''+observacion_factura+''','
                +''''+Edit1.Text+''','
                +IntToStr(id_mov)+','
                +n2bd(Impu1)+','
                +n2bd(Impu2)+','
                +StrOkOrNull(DescuentoPorcentaje)+','
                +StrOkOrNull(DescuentoPesos)+','
                +StrOkOrNull(RecargoPorcentaje)+','
                +StrOkOrNull(RecargoPesos)+','
                +''''+Fechabd(Fecha.date)+''','
                +id_clasificacion+','
                +n2bd(toflete)+','
                +IntToStr(reduce_factura)+','
                +ID_ORDEN+',0,0)';

         end
         else
         begin

            NuevoId := True;

            s := 'insert into factura (nfactura,id_proveedor,fecha,fecha_sistema,total,observacion,observacionusuario,id_mov,imp1,imp2,'
                +'desc_porcent,desc_monto,recargo_porcent,recargo_monto,fecha_vencimiento,id_clasificacioncompra,totalflete,reduce_imp,'
                +'id_orden,subida_cloud,exenta) values ('
                +''''+Factura.Text+''','
                +CodProv.Text+','
                +''''+Fechabd(Fecha.date)+''','
                +''''+Fechabd(date)+''','
                +n2bd(vTotal)+','''
                +observacion_factura+''','
                +''''+Edit1.Text+''','
                +IntToStr(id_mov)+','
                +n2bd(Impu1)+','
                +n2bd(Impu2)+','
                +StrOkOrNull(DescuentoPorcentaje)+','
                +StrOkOrNull(DescuentoPesos)+','
                +StrOkOrNull(RecargoPorcentaje)+','
                +StrOkOrNull(RecargoPesos)+','
                +''''+Fechabd(Fecha.date)+''','
                +id_clasificacion+','
                +n2bd(toflete)+','
                +IntToStr(reduce_factura)+','
                +ID_ORDEN+',0,0)';

         end;

         // BY HSB
         LogFactura(s, 'Proceso: Inserta en Factura');

         if   (sqlOK) // alejandra commit
         then sqlOK := PQueryADO(ModuloBD.qSS, s, 'e', 'ingresando factura sin guia')
         else
         begin

            FrmNFacturaSG.Close;
            showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
            exit;

         end;

         s := 'SELECT @@IDENTITY AS ultimo';
         PQueryADO(ModuloBD.qSS, s, 'o', 'Obteniendo ultimo ID_FACTURA');

         ID_FacturaTxt := ModuloBD.qSS.FieldByName('ultimo').AsString;
         id_facturaImprimir.Text := ID_FacturaTxt;

         // BY HSB FOLIO_INVENTARIO
         if   (FrmNFacturaSG.Caption = 'Facturas con OC') or
              (FrmNFacturaSG.Caption = 'Factura con orden de compra')
         then begin

            insertofolioinventario := False;

            repeat

               ModuloBD.qSS_Query1.Close;

               s := 'insert into folio_inventario (ID_DOCUMENTO,ID_MOV,ID_TIPO_REGISTRO,DESCRIPCION,FECHA) values ('
                   + ID_FacturaTxt + ','
                   + IntToStr(id_mov) + ','
                   + '1,'
                   + quotedstr('Factura con OC') + ','
                   + quotedstr(Fechabd(Fecha.date)) + ')';

               ModuloBD.qSS_Query1.sql.Text := s;
               ModuloBD.qSS_Query1.ExecSQL;

               ModuloBD.QryExecute.Close;
               ModuloBD.QryExecute.sql.Text := 'select ID_DOCUMENTO from folio_inventario where ID_DOCUMENTO='+ID_FacturaTxt;
               ModuloBD.QryExecute.open;

               if   ModuloBD.QryExecute.RecordCount > 0
               then insertofolioinventario := True;

            until insertofolioinventario;

         end
         else
         begin

            insertofolioinventario := False;

            repeat

               ModuloBD.qSS_Query1.Close;
               s := 'insert into folio_inventario (ID_DOCUMENTO,ID_MOV,ID_TIPO_REGISTRO,DESCRIPCION,FECHA) values ('
                  + ID_FacturaTxt + ','
                  + IntToStr(id_mov) + ','
                  + '1,'
                  + quotedstr('Factura SIN ORDEN') + ','
                  + quotedstr(Fechabd(Fecha.date)) + ')';

               ModuloBD.qSS_Query1.sql.Text := s;

               ModuloBD.qSS_Query1.ExecSQL;

               ModuloBD.QryExecute.Close;
               ModuloBD.QryExecute.sql.Text := 'select ID_DOCUMENTO from folio_inventario where ID_DOCUMENTO='+ID_FacturaTxt;
               ModuloBD.QryExecute.open;

               if   ModuloBD.QryExecute.RecordCount > 0
               then insertofolioinventario := True;

            until insertofolioinventario;

         end;

         Impuesto2cabecera := 0;

         for I := 1 to SgIngredientes.RowCount - 1 do
         begin

            if   ((SgIngredientes.Rows[I].strings[0] <> '') and
                 (SgIngredientes.Rows[I].strings[1] <> '') and
                 (SgIngredientes.Rows[I].strings[2] <> '') And
                 (SgIngredientes.Rows[I].strings[3] <> '')) and
                 ((SgIngredientes.Rows[I].strings[4] <> '') And
                 (SgIngredientes.Rows[I].strings[5] <> '') and
                 (SgIngredientes.Rows[I].strings[6] <> '') And
                 (SgIngredientes.Rows[I].strings[7] <> ''))
            then begin

               Qguarda.Close;
               Qguarda.sql.Clear;
               Qguarda.sql.Add('Select * From Articulo Where Id_Articulo='+SgIngredientes.Rows[I].strings[0]);
               Qguarda.open;

               if   Qguarda.RecordCount > 0
               then begin

                  Impuesto1 := 0;
                  Impuesto2 := 0;
                  Impuesto1 := (StrToFloatdef(SgIngredientes.Rows[I].strings[5], 0) +
                               StrToFloatdef(SgIngredientes.Rows[I].strings[12], 0) +
                               StrToFloatdef(SgIngredientes.Rows[I].strings[8], 0) -
                               StrToFloatdef(SgIngredientes.Rows[I].strings[7], 0)) *
                               ((Qguarda.FieldByName('Impuesto1').AsFloat) / 100);
                  Impu1 := Impu1 + Impuesto1;

                  // BY HSB se saca el recargo del calculo de impuesto 2 - 14/04/2022 pedido por Alex
                  Impuesto2 := (StrToFloatdef(SgIngredientes.Rows[I].strings[5], 0) -
                               StrToFloatdef(SgIngredientes.Rows[I].strings[7], 0)) *
                               ((Qguarda.FieldByName('Impuesto2').AsFloat) / 100);

                  Impu2 := Impu2;

               end;

               if   (Trim(SgIngredientes.Cells[7, I]) <> '0.00') or
                    (Trim(SgIngredientes.Cells[7, I]) <> '')
               then Desc := SgIngredientes.Cells[7, I]
               else Desc := '';

               if   (Trim(SgIngredientes.Cells[8, I]) <> '0.00') or
                    (Trim(SgIngredientes.Cells[8, I]) <> '')
               then reca := SgIngredientes.Cells[8, I]
               else reca := '';

               {
                 Aqui debe haber una validacion extra para la fecha
                 19/10/2020 - by A.N.
               }
               val(Copy(SgIngredientes.Rows[I].strings[14], 1, 4), TipoAnio, code);
               if   code <> 0
               then NuevaFecha := Copy(SgIngredientes.Rows[I].strings[14], 7, 4) + '-' +
                                  Copy(SgIngredientes.Rows[I].strings[14], 4, 2) + '-' +
                                  Copy(SgIngredientes.Rows[I].strings[14], 1, 2)
               else NuevaFecha := SgIngredientes.Rows[I].strings[14];

               if   (opcion_reduce <> 0) and
                    (reduceimpuesto(SgIngredientes.Cells[0, I]))
               then begin

                  Impuesto2 := 0;

               end;

               s := 'insert into detalle_factura (Id_factura,SUBIDA_CLOUD,id_articulo,cantidad,precio,Imp1,Imp2,'
                  + 'DESC_MONTO,fleteunit,desc_porc,RECARGO_MONTO,fecha_vencimiento)'
                  + 'values ('
                  + ID_FacturaTxt + ','
                  + '0,'
                  + SgIngredientes.Rows[I].strings[0] + ','
                  + SgIngredientes.Rows[I].strings[2] + ','
                  + SgIngredientes.Rows[I].strings[3] + ','
                  + FloatToStr(Impuesto1) + ','
                  + FloatToStr(Impuesto2) + ','
                  + Desc + ','
                  + SgIngredientes.Rows[I].strings[11] + ','
                  + SgIngredientes.Rows[I].strings[6] + ','
                  + reca + ','''
                  + NuevaFecha + ''')';

               // BY HSB
               LogFactura(s, 'Proceso: Inserta en Detalle_Factura');

               Impuesto2cabecera := Impuesto2cabecera + Impuesto2;

               if   SgIngredientes.Rows[I].strings[0] > ''
               then begin

                  if (sqlOK) then // alejandra commit
                     sqlOK := PQueryADO(ModuloBD.qSS, s, 'e', 'ingresando detalle defactura sin guia')
                  else
                  begin

                     // PQueryADO(Q1, 'rollback', 'e', 'transac factura');
                     FrmNFacturaSG.Close;
                     showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                     Aceptar.Enabled := True;

                     exit;

                  end;

                  total1 := total1 + StrToFloatdef(SgIngredientes.Rows[I].strings[5], 0);

               end;

               Qguarda.Close;
               Qguarda.sql.Clear;
               Qguarda.sql.Add('select * from artprov where id_proveedor = ' + CodProv.Text
                             + ' and id_articulo=' + SgIngredientes.Rows[I].strings[0]);
               Qguarda.open;

               // EXISTENCIA ARTICULO POR PROVEEDOR
               if   Qguarda.RecordCount = 0
               then begin

                  Qguarda.Close;
                  Qguarda.sql.Clear;
                  Qguarda.sql.Add('insert into artprov(id_proveedor,id_articulo,precio)'
                                 +' values(' + CodProv.Text + ','
                                 + SgIngredientes.Rows[I].strings[0] + ','
                                 + SgIngredientes.Rows[I].strings[3] + ')'
                                 );

                  Qguarda.ExecSQL;

               end
               else
               begin

                  s := 'update artprov set precio=' + SgIngredientes.Rows[I].strings[3]
                     + ' where id_articulo=' + SgIngredientes.Rows[I].strings[0] + ' and id_proveedor=' + CodProv.Text;
                  PQueryADO(ModuloBD.qSS, s, 'e', 'ingresando factura sin guia');

               end;

            end;

         end; // for FIN INSERTAR EN DETALLE_FACTURA

         // BY HSB 14/04/2022 pedido por Alex
         s2 := ' update factura set imp2=' + FloatToStr(Impuesto2cabecera) + ' where id_factura=' + ID_FacturaTxt;
         ModuloBD.QryExecute.Close;
         ModuloBD.QryExecute.sql.Text := s2;
         ModuloBD.QryExecute.ExecSQL;

         id_turno := FnSelectTurno;

         if   GetIP(Host, IP, Err)
         then IP := IP
         else IP := '';

         s := ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,N_REGISTRO,'
            + 'FECHA,OBSERVACION,HORA,turno,NUMERO_IP) VALUES (' + id_operador + ','
            + '''' + mainform.login + ''',' + '8,' + '''' + Factura.Text + ''','
            + '''' + Fechabd(date) + ''',' + '''INGRESO FACTURA s/guia Nº '
            + Factura.Text + ', Prov: ' + CodProv.Text + ''',' + ''''
            + TimeToStr(time) + ''',' + IntToStr(id_turno) + ',' + ''''
            + IP + ''')';

         PQueryADO(ModuloBD.qSS, s, 'e', 'ingresando factura sin guia');

      end; // fin ENCABEZADO NUEVO FACTURA // FIN 1º IF

      if   tipo = 'Editar'
      then begin

         // insertamos movimiento en la MovArt
         FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
         s := 'insert into movart (tipo,fecha,descripcion) values (' + '9,'
            + '''' + DateToStr(Fecha.date) + ''',' + '''Edita Factura Nº '
            + Factura.Text + ' Proveedor Nº ' + CodProv.Text + ''')';
         PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

         s := 'SELECT @@IDENTITY AS ultimo';
         PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');

         Id_MovEdicion := ModuloBD.qSS.FieldByName('ultimo').AsInteger;
         InserteEliminacion := False;

      end;

      ValorFlete := 0;
      // EDICION DE ACTUALIZACIÓN DE STOCK-BODEGA Y MOVIMIENTO DE ARTICULOS
      for I := 1 to SgIngredientes.RowCount - 1 do
      begin

         if   ((SgIngredientes.Rows[I].strings[0] <> '') and
              (SgIngredientes.Rows[I].strings[1] <> '') and
              (SgIngredientes.Rows[I].strings[2] <> '') And
              (SgIngredientes.Rows[I].strings[3] <> '')) and
              ((SgIngredientes.Rows[I].strings[4] <> '') And
              (SgIngredientes.Rows[I].strings[5] <> '') and
              (SgIngredientes.Rows[I].strings[6] <> '') And
              (SgIngredientes.Rows[I].strings[7] <> ''))
         then begin

            Qlee1.sql.Clear;
            Qlee1.sql.Add('select invxcompra,id_unid_inventario,invxcompra from conversion_unid where '
                        + 'id_articulo =' + SgIngredientes.Rows[I].strings[0]);
            Qlee1.open;

            invxcompra := Qlee1.FieldByName('invxcompra').AsString;
            unidad := Qlee1.FieldByName('id_unid_inventario').AsString;
            CPPflete := StrToFloatdef(Qlee1.FieldByName('invxcompra').AsString, 0);
            ValorFlete := StrToFloatdef(SgIngredientes.Rows[I].strings[11], 0) / CPPflete;

            Qlee1.sql.Clear;
            Qlee1.sql.Add('select id_bodega,impuesto1,impuesto2 from articulo where id_articulo = '''
                         + SgIngredientes.Rows[I].strings[0] + '''');
            Qlee1.open;

            vaimp1 := ((Qlee1.FieldByName('impuesto1').AsFloat) / 100);
            vaimp2 := ((Qlee1.FieldByName('impuesto2').AsFloat) / 100);

            id_bodega := Qlee1.FieldByName('id_bodega').AsString;

            Qlee1.sql.Clear;
            Qlee1.sql.Add('select nombre from bodega where id_bodega ='+id_bodega);
            Qlee1.open;

            vBDestino := Qlee1.FieldByName('nombre').AsString;

            Qlee1.sql.Clear;
            Qlee1.sql.Add('select id_centroIngreso from cingreso_bodega where id_articulo =' + SgIngredientes.Rows[I].strings[0]
                         +' and id_bodega=' + id_bodega);
            Qlee1.open;

            if   (Qlee1.FieldByName('id_centroingreso').AsString <> '')
            then id_centroingreso := Qlee1.FieldByName('id_centroingreso').AsString
            else id_centroingreso := '1';

            // NUEVA FACTURA
            if   (tipo = 'Nueva') or (tipo = 'Centralizador')
            then begin

               id_articulo := strtoint(SgIngredientes.Rows[I].strings[0]);
               cant_articulo := StrToFloat(SgIngredientes.Rows[I].strings[2]) * StrToFloat(invxcompra);
               SaldoArt := FnSaldoArtBod(id_articulo, strtoint(id_bodega)) + cant_articulo;
               STockArtAnt := FnSaldoArtBod(id_articulo, strtoint(id_bodega));

               // trae stock de la bodega indicada
               CostoArtant := FnCostoActualArt(id_articulo);
               TSaldoartAnt := FnSaldoArt(id_articulo);

               // trae stock de todas las bodegas
               enstock := TSaldoartAnt + cant_articulo;
               if   (TSaldoartAnt < 0)
               then TSaldoartAnt := 0;

               TSaldoart := TSaldoartAnt + cant_articulo;
               Imp1 := 0;
               Imp2 := 0;

               s := 'select impuesto1,impuesto2,id_bodega,id_ArtPadre,reduce_imp from articulo where id_articulo=''' + IntToStr(id_articulo) + '''';
               PQueryADO(ModuloBD.qSS, s, 'o', 'Consulta imp1 e imp2 de tabla articulo');

               if   ModuloBD.qSS.RecordCount <> 0
               then begin

                  Imp1 := ModuloBD.qSS.FieldByName('impuesto1').AsFloat / 100;
                  Imp2 := ModuloBD.qSS.FieldByName('impuesto2').AsFloat / 100;
                  Id_Bodega_Compra := ModuloBD.qSS.FieldByName('id_bodega').AsString;
                  Id_Articulo_Padre := ModuloBD.qSS.FieldByName('id_ArtPadre').AsString;

               end;

               if   (reduce_Imp.Checked) and
                    (ModuloBD.qSS.FieldByName('reduce_imp').AsInteger = 2)
               then Imp2 := 0;

               if   (reduce_Imp.Checked) and
                    (ModuloBD.qSS.FieldByName('reduce_imp').AsInteger = 1)
               then Imp2 := 0;

               if   (Reduce_Harina.Checked) and
                    (ModuloBD.qSS.FieldByName('reduce_imp').AsInteger = 2)
               then Imp2 := 0;

               if   (reduce_otros.Checked) and
                    (ModuloBD.qSS.FieldByName('reduce_imp').AsInteger = 4)
               then Imp2 := 0;

               if   (Reduce_Carnes.Checked) and
                    (ModuloBD.qSS.FieldByName('reduce_imp').AsInteger = 1)
               then Imp2 := 0;

               PUnitCompra := (StrToFloatdef(SgIngredientes.Rows[I].strings[5], 0) -
                              StrToFloatdef(SgIngredientes.Rows[I].strings[7], 0)) +
                              StrToFloatdef(SgIngredientes.Rows[I].strings[8], 0) / (1 + (Imp2));
               PUnitCompra := PUnitCompra / StrToFloatdef(SgIngredientes.Rows[I].strings[2], 0);
               PUnitCompra := PUnitCompra * (1 + (Imp2));
               PUnitCompra := PUnitCompra / StrToFloatdef(invxcompra, 0);
               ValorFlete := ValorFlete / (1 + (Imp2));

               case TIPOCOSTEO OF

                  CLIFO: CostoArt := PUnitCompra;

                  CPP:
                  begin
                     // AKI NUEVA FUNCION CPP GENERIKA
                     // Costoart:=(TSaldoArtAnt*CostoArtAnt+cant_articulo*(PUnitCompra + (PUnitCompra * imp2)))/TSaldoArt;
                     CostoArt := CalculaCPP(id_articulo, cant_articulo, ValorFlete + (PUnitCompra / (1 + (Imp2))));
                     // CostoArt:=CalculaCPP(id_articulo,cant_articulo,ValorFlete+punitcompra);
                  end;

                  CPM: CostoArt := (TSaldoartAnt * CostoArtant + cant_articulo * (PUnitCompra + (PUnitCompra * Imp2))) / TSaldoart;

                  else CostoArt := (TSaldoartAnt * CostoArtant + cant_articulo * (PUnitCompra + (PUnitCompra + StrToFloatdef(SgIngredientes.Rows[I].strings[12], 0) * Imp2))) / TSaldoart;

               end;

               // BY HSB se actualiza costocpp en receta_ingrediente  y receta
               s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo='+IntToStr(id_articulo);
               ModuloBD.qSS4.sql.Clear;
               ModuloBD.qSS4.sql.Add(s);
               ModuloBD.qSS4.open;

               ModuloBD.qSS4.First;

               while not ModuloBD.qSS4.Eof do
               begin

                  s := 'select RECETAXINV from conversion_unid where id_articulo='+IntToStr(id_articulo);
                  ModuloBD.qSS2.sql.Clear;
                  ModuloBD.qSS2.sql.Add(s);
                  ModuloBD.qSS2.open;

                  cantunid := ModuloBD.qSS4.FieldByName('cantidad').AsFloat / ModuloBD.qSS2.FieldByName('RECETAXINV').AsFloat;
                  costoactual := CostoArt * cantunid;

                  ModuloBD.QryExecute.Close;
                  ModuloBD.QryExecute.sql.Text := 'update receta_ingrediente set costo=' + n2bd(costoactual)
                                                 +' where id_articulo=' + IntToStr(id_articulo)
                                                 +' and id_receta=' + IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
                  ModuloBD.QryExecute.ExecSQL;

                  s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='
                      +IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
                  ModuloBD.qSS2.sql.Clear;
                  ModuloBD.qSS2.sql.Add(s);
                  ModuloBD.qSS2.open;

                  ModuloBD.QryExecute.Close;
                  ModuloBD.QryExecute.sql.Text := 'update receta set costoporcion='+n2bd(ModuloBD.qSS2.FieldByName('elcostoporcion').AsFloat)
                                                 +' where id_receta='+IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
                  ModuloBD.QryExecute.ExecSQL;

                  ModuloBD.qSS4.Next;

               end;

               // DETMOVART NUEVA FACTURA
               squery := 'insert into detMovArt (id_mov, id_tipo,nmov, id_articulo,PrecioUnit,cant,'
                        +'enstock,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,'
                        +'CostoUnit,StockAnt,id_bodega,id_centroingreso,borigen,bdestino) '
                        +' values ('
                        +IntToStr(id_mov) + ','
                        +IntToStr(TMA_FACTURA) + ','
                        +Factura.Text + ',' // NMOV
                        +IntToStr(id_articulo) + ','
                        +n2bd((ValorFlete + (PUnitCompra) / (1 + (Imp2)))) + ','
                        +n2bd(cant_articulo) + ','
                        +n2bd(enstock) + ',' // enstock
                        +'0,'
                        +id_bodega + ','
                        +'1,'
                        +Format('%12.2f', [SaldoArt]) + ','
                        +n2bd(cant_articulo) + ','
                        +'0,'
                        +Format('%12.2f', [SaldoArt * (CostoArt)]) + ','
                        +Format('%12.2f', [CostoArtant]) + ','
                        +Format('%12.2f', [CostoArt]) + ','
                        +Format('%12.2f', [STockArtAnt]) + ','
                        +id_bodega + ','
                        +id_centroingreso + ','''
                        +'[F] ' + Prov.Text + ''','''
                        + vBDestino + ''''
                        + ')';

               LogFactura(squery, 'Proceso: Inserta DetMovArt');

               if (sqlOK) then
                  sqlOK := PQueryADO(ModuloBD.qSS3, squery, 'e', 'FormEOrd: ingresando detalle movimientos articulos')
               else
               begin

                  FrmNFacturaSG.Close;
                  showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                  Aceptar.Enabled := True;
                  exit;

               end;

               // Implementada nueva función by Alex. 30/05/2008
               s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad + ' + FloatToStr(cant_articulo)
                   +' where id_articulo = ' + IntToStr(id_articulo)
                   +' and id_bodega = ' + Id_Bodega_Compra;

               if (sqlOK) then
                  sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualizando los saldos en bodega compra')
               else
               begin

                  FrmNFacturaSG.Close;
                  showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                  Aceptar.Enabled := True;
                  exit;

               end;

               if   (Id_Articulo_Padre <> '') and (Id_Articulo_Padre <> '0')
               then RecalculaArtGenerico(IntToStr(id_articulo), Id_Articulo_Padre);

               // Actualizo UltPrecio
               s := 'UPDATE ARTICULO' + ' SET ultprecio=' + FloatToStr(StrToFloatdef(SgIngredientes.Cells[3, I], 0))
                   +', subida_cloud=0 ' + ' WHERE id_articulo=''' + SgIngredientes.Cells[0, I] + '''';

               if (sqlOK) then // alejandra commit
                  sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualiza articulo')
               else
               begin

                  PQueryADO(ModuloBD.qSS3, 'rollback', 'e', 'Actualiza articulo');
                  FrmNFacturaSG.Close;
                  showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                  Aceptar.Enabled := True;
                  exit;

               end;

               // Actualizo Precio
               s := 'UPDATE ARTICULO' + ' SET precio=' + Format('%12.2f', [CostoArt])
                  + ', subida_cloud=0 ' + ' WHERE id_articulo=''' + SgIngredientes.Cells[0, I] + '''';

               if (sqlOK) then // alejandra commit
                  sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualiza articulo')
               else
               begin

                  FrmNFacturaSG.Close;
                  showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                  Aceptar.Enabled := True;
                  exit;

               end;

            end // Fin de la nueva factura
            else
            begin

               IdMovFactura := strtoint(eId_mov.Text);
               if   (flag.Caption <> '-1') and Not(InserteEliminacion)
               then begin

                  for fila := 0 to strtoint(flag.Caption) - 1 do
                     if   A_ELIMINAR[fila].id_articulo <> 0 then
                        if   VerificaNotaAjuste(A_ELIMINAR[fila].id_articulo, IdMovFactura)
                        then begin

                           s := 'update DetMovArt set borigen=concat(''[E]-'',borigen) where id_mov='+IntToStr(IdMovFactura)
                               +' and id_articulo='+IntToStr(A_ELIMINAR[fila].id_articulo);

                           // BY HSB
                           LogFactura(s, 'Proceso: Edicion DetMovArt');

                           PQueryADO(Q2, s, 'e', 'Linea en detmovart [E]');
                        end
                        else
                        begin

                           CostoPP := RecalculaCPP(A_ELIMINAR[fila].id_articulo, IdMovFactura);

                           // buscamos la linea a eliminar en DetMovArt
                           //agrego el campo COSTOUNIT a la query 12/10/2022
                           s := 'select preciounit,costounitant,cant,id_bodorigen,id_boddestino,costounit, '
                               +'id_centroingreso,borigen,bdestino,id_bodega from detmovart '
                               +'where id_articulo='+IntToStr(A_ELIMINAR[fila].id_articulo)
                               +' and id_mov='+IntToStr(IdMovFactura);
                           PQueryADO(Q2, s, 'o','buscando ultimo cpp del articulo en detmovart');

                           precio_unit := Q2.FieldByName('preciounit').AsFloat;
                           cpp_anterior := Q2.FieldByName('costounitant').AsFloat;
                           cantidad_eliminada := Q2.FieldByName('cant').AsFloat;
                           bodega_origen := Q2.FieldByName('id_bodorigen').AsInteger;
                           bodega_destino := Q2.FieldByName('id_boddestino').AsInteger;
                           id_centro_ingreso := Q2.FieldByName('id_centroingreso').AsInteger;
                           bod_origen := Q2.FieldByName('borigen').AsString;
                           bod_destino := Q2.FieldByName('bdestino').AsString;
                           id_bodega := Q2.FieldByName('id_bodega').AsString;

                           //Nueva linea --> 12/10/2022
                           CostoPP := Q2.FieldByName('costounit').AsFloat;

                           // Busco si tiene padre el articulo!!!
                           s := 'select id_artpadre from articulo where id_articulo='+IntToStr(A_ELIMINAR[fila].id_articulo);
                           PQueryADO(Q2, s, 'o', 'Buscando ArtPadre en EliminaFactura');

                           if   Trim(Q2.FieldByName('id_artpadre').AsString) <> ''
                           then begin

                              id_articulo_eliminado := Q2.FieldByName('id_artpadre').AsInteger;

                              s := 'select top 1 costounitant from detmovart where id_mov < '+IntToStr(IdMovFactura)
                                  +' and id_articulo='+IntToStr(id_articulo_eliminado) + ' ';
                              PQueryADO(Q2, s, 'o', 'Busco Cpp anterior a la eliminacion del ARt.Padre');

                              cpp_anterior := Q2.FieldByName('costounitant').AsFloat;
                           end;

                           En_stock := StockOculto(A_ELIMINAR[fila].id_articulo);

                           // BY HSB 2022
                           // En_stock := StockOculto2022(A_ELIMINAR[fila].id_articulo);
                           {
                              ya viene eliminado desde arriba
                              12/10/2022
                           }
                           movimiento := -1;
                           Saldo_en_bodega := FnSaldoArtBod(A_ELIMINAR[fila].id_articulo, strtoint(id_bodega));
                           total_dma := cantidad_eliminada * CostoPP;

                           CostoArt := CostoPP;
                           // El nuevo CPP va a corresponder al que nos entregue la función de Re-Calculo
                           CostoArtant := CostoArt;
                           stock_ant := Saldo_en_bodega;

                           // BY HSB se actualiza costocpp en receta_ingrediente  y receta
                           s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo='
                               +IntToStr(A_ELIMINAR[fila].id_articulo);
                           ModuloBD.qSS4.sql.Clear;
                           ModuloBD.qSS4.sql.Add(s);
                           ModuloBD.qSS4.open;

                           ModuloBD.qSS4.First;
                           while not ModuloBD.qSS4.Eof do
                           begin

                              s := 'select RECETAXINV from conversion_unid where id_articulo='+IntToStr(A_ELIMINAR[fila].id_articulo);
                              ModuloBD.qSS2.sql.Clear;
                              ModuloBD.qSS2.sql.Add(s);
                              ModuloBD.qSS2.open;

                              cantunid := ModuloBD.qSS4.FieldByName('cantidad').AsFloat / ModuloBD.qSS2.FieldByName('RECETAXINV').AsFloat;
                              costoactual := CostoArt * cantunid;

                              ModuloBD.QryExecute.Close;
                              ModuloBD.QryExecute.sql.Text := 'update receta_ingrediente set costo=' + n2bd(costoactual)
                                                            + ' where id_articulo=' + IntToStr(A_ELIMINAR[fila].id_articulo)
                                                            + ' and id_receta=' + IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
                              ModuloBD.QryExecute.ExecSQL;

                              s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='+IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
                              ModuloBD.qSS2.sql.Clear;
                              ModuloBD.qSS2.sql.Add(s);
                              ModuloBD.qSS2.open;

                              ModuloBD.QryExecute.Close;
                              ModuloBD.QryExecute.sql.Text := 'update receta set costoporcion='+n2bd(ModuloBD.qSS2.FieldByName('elcostoporcion').AsFloat)
                                                            + ' where id_receta='+IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
                              ModuloBD.QryExecute.ExecSQL;

                              ModuloBD.qSS4.Next;

                           end;

                           // insercion en la demovart
                           squery := 'insert into detMovArt (id_mov,id_tipo,nmov, id_articulo,PrecioUnit,cant,enstock,id_bodOrigen,'
                                    +'id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,CostoUnit,StockAnt,id_bodega,'
                                    +'id_centroingreso,borigen,bdestino) '
                                    +' values ('
                                    +IntToStr(Id_MovEdicion) + ','
                                    +IntToStr(9) + ',' // Edicion de Factura (Eliminando una FILA)
                                    +Factura.Text + ',' // Numero de Factura ke se edita
                                    +IntToStr(A_ELIMINAR[fila].id_articulo) + ','
                                    +n2bd((ValorFlete + PUnitCompra) / (1 + (Imp2))) + ','
                                    +n2bd(cantidad_eliminada) + ','
                                    +n2bd(En_stock) + ','
                                    +IntToStr(bodega_origen) + ','
                                    +IntToStr(bodega_destino) + ','
                                    +IntToStr(movimiento) + ','
                                    +FloatToStr(Saldo_en_bodega) + ','
                                    +'0,'
                                    +n2bd(cantidad_eliminada) + ','
                                    +Format('%12.2f', [total_dma]) + ','
                                    +Format('%12.2f', [cpp_anterior]) + ','
                                    +Format('%12.2f', [CostoArt]) + ','
                                    +Format('%12.2f', [stock_ant]) + ','
                                    +id_bodega + ','
                                    +IntToStr(id_centro_ingreso) + ','
                                    +'''[R]-Elim.Art #Fact: ' + Factura.Text + ''','
                                    +''''+bod_destino + ''''
                                    + ')';

                           LogFactura(squery, 'Proceso: Inserta DetMovArt');

                           if (sqlOK) then
                              sqlOK := PQueryADO(Q2, squery, 'e', 'FormEOrd: ingresando detalle movimientos articulos')
                           else
                           begin

                              FrmNFacturaSG.Close;
                              showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                              Aceptar.Enabled := True;
                              exit;

                           end;

                           // Actualizo el precio
                           s := 'update articulo set precio='+Format('%12.2f', [CostoArt])
                               +', subida_cloud=0 where id_articulo='+IntToStr(A_ELIMINAR[fila].id_articulo);
                           PQueryADO(Q2, s, 'e', 'Actualiza valor del articulo');

                           // BY HSB FOLIO_INVENTARIO
                           ModuloBD.qSS_Query1.Close;
                           s := 'update folio_inventario set ID_MOV='+IntToStr(Id_MovEdicion)
                               +' where ID_DOCUMENTO='+Factura.Text
                               +' and id_tipo_registro=1';
                           ModuloBD.qSS_Query1.sql.Text := s;
                           ModuloBD.qSS_Query1.ExecSQL;

                           // Actualizo CPP_RECALCULADO y STOCK_TOTAL_OCULTO
                           s := 'update detmovart set cpp_recalculado = '+Format('%12.2f', [CostoArt]) + ','
                               +' stock_total_oculto='+Format('%12.2f', [En_stock])
                               +' where id_mov='+IntToStr(Id_MovEdicion)
                               +' and id_articulo='+IntToStr(A_ELIMINAR[fila].id_articulo);

                           // BY HSB
                           LogFactura(s, 'Proceso: Edicion DetMovArt');

                           if (sqlOK) then
                              sqlOK := PQueryADO(Q2, s, 'e', 'Actualizando campos ocultos de la detmovart')
                           else
                           begin

                              FrmNFacturaSG.Close;
                              showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                              Aceptar.Enabled := True;
                              exit;

                           end;

                        end;

                  InserteEliminacion := True;

               end;

               if   VerificaNotaAjuste(strtoint(SgIngredientes.Rows[I].strings[0]), IdMovFactura)
               then begin

                  s := 'update DetMovArt set borigen=concat(''[E]-'',borigen)'
                      +' where id_mov = ' + IntToStr(IdMovFactura)
                      +' and id_articulo = ' + SgIngredientes.Rows[I].strings[0];

                  // BY HSB
                  LogFactura(s, 'Proceso: Edicion DetMovArt');

                  PQueryADO(Q2, s, 'e', 'Linea en detmovart [E]');

               end
               else if   EsNuevo(SgIngredientes.Rows[I].strings[0])
                    then begin

                       // Inserto como Nuevo
                       id_articulo := strtoint(SgIngredientes.Rows[I].strings[0]);
                       cant_articulo := StrToFloatdef(SgIngredientes.Rows[I].strings[2], 0) * StrToFloatdef(invxcompra, 0);
                       SaldoArt := FnSaldoArtBod(id_articulo, strtoint(id_bodega)) + cant_articulo;
                       STockArtAnt := FnSaldoArtBod(id_articulo, strtoint(id_bodega));

                       // trae stock de la bodega indicada
                       CostoArtant := FnCostoActualArt(id_articulo);
                       TSaldoartAnt := FnSaldoArt(id_articulo);

                       // trae stock de todas las bodegas
                       enstock := TSaldoartAnt + cant_articulo;

                       if   (TSaldoartAnt < 0)
                       then TSaldoartAnt := 0;

                       TSaldoart := TSaldoartAnt + cant_articulo;
                       Imp1 := 0;
                       Imp2 := 0;

                       s := 'select impuesto1,impuesto2,id_bodega,id_ArtPadre,reduce_imp from articulo where id_articulo='''
                           +IntToStr(id_articulo) + '''';
                       PQueryADO(ModuloBD.qSS, s, 'o', 'Consulta imp1 e imp2 de tabla articulo');

                       if   ModuloBD.qSS.RecordCount <> 0
                       then begin

                          Imp1 := ModuloBD.qSS.FieldByName('impuesto1').AsFloat / 100;
                          Imp2 := ModuloBD.qSS.FieldByName('impuesto2').AsFloat / 100;
                          Id_Bodega_Compra := ModuloBD.qSS.FieldByName('id_bodega').AsString;
                          Id_Articulo_Padre := ModuloBD.qSS.FieldByName('id_ArtPadre').AsString;

                       end;

                       if   (reduce_Imp.Checked) and (ModuloBD.qSS.FieldByName('reduce_imp').AsInteger = 2)
                       then Imp2 := 0;

                       if   (reduce_Imp.Checked) and (ModuloBD.qSS.FieldByName('reduce_imp').AsInteger = 1)
                       then Imp2 := 0;

                       if   (Reduce_Harina.Checked) and (ModuloBD.qSS.FieldByName('reduce_imp').AsInteger = 2)
                       then Imp2 := 0;

                       if   (reduce_otros.Checked) and (ModuloBD.qSS.FieldByName('reduce_imp').AsInteger = 4)
                       then Imp2 := 0;

                       if   (Reduce_Carnes.Checked) and (ModuloBD.qSS.FieldByName('reduce_imp').AsInteger = 1)
                       then Imp2 := 0;

                       PUnitCompra := StrToFloatdef(SgIngredientes.Rows[I].strings[5], 0) -
                                      StrToFloatdef(SgIngredientes.Rows[I].strings[7], 0) +
                                      StrToFloatdef(SgIngredientes.Rows[I].strings[8], 0) +
                                      StrToFloatdef(SgIngredientes.Rows[I].strings[10], 0);
                       PUnitCompra := PUnitCompra / StrToFloatdef(SgIngredientes.Rows[I].strings[2], 0);
                       PUnitCompra := PUnitCompra / (1 + (Imp2));
                       PUnitCompra := PUnitCompra / StrToFloatdef(invxcompra, 0);

                       CostoArt := CalculaCPP(id_articulo, cant_articulo, PUnitCompra);

                       // BY HSB se actualiza costocpp en receta_ingrediente  y receta
                       s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo='+IntToStr(A_ELIMINAR[fila].id_articulo);
                       ModuloBD.qSS4.sql.Clear;
                       ModuloBD.qSS4.sql.Add(s);
                       ModuloBD.qSS4.open;

                       ModuloBD.qSS4.First;
                       while not ModuloBD.qSS4.Eof do
                       begin

                          s := 'select RECETAXINV from conversion_unid where id_articulo='+IntToStr(A_ELIMINAR[fila].id_articulo);
                          ModuloBD.qSS2.sql.Clear;
                          ModuloBD.qSS2.sql.Add(s);
                          ModuloBD.qSS2.open;

                          cantunid := ModuloBD.qSS4.FieldByName('cantidad').AsFloat / ModuloBD.qSS2.FieldByName('RECETAXINV').AsFloat;
                          costoactual := CostoArt * cantunid;

                          ModuloBD.QryExecute.Close;
                          ModuloBD.QryExecute.sql.Text := 'update receta_ingrediente set costo=' + n2bd(costoactual)
                                                         +' where id_articulo='+IntToStr(A_ELIMINAR[fila].id_articulo)
                                                         +' and id_receta='+IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
                          ModuloBD.QryExecute.ExecSQL;

                          s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='+IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
                          ModuloBD.qSS2.sql.Clear;
                          ModuloBD.qSS2.sql.Add(s);
                          ModuloBD.qSS2.open;

                          ModuloBD.QryExecute.Close;
                          ModuloBD.QryExecute.sql.Text := 'update receta set costoporcion=' + n2bd(ModuloBD.qSS2.FieldByName('elcostoporcion').AsFloat)
                                                         +' where id_receta=' + IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
                          ModuloBD.QryExecute.ExecSQL;

                          ModuloBD.qSS4.Next;

                       end;

                       // DETMOVART NUEVA FACTURA

                       squery := 'insert into detMovArt (id_mov, id_tipo,nmov,id_articulo,PrecioUnit,cant,enstock,id_bodOrigen,'
                                +'id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,CostoUnit,StockAnt,id_bodega,id_centroingreso,'
                                +'borigen,bdestino)'
                                +' values ('
                                +IntToStr(Id_MovEdicion) + ','
                                +IntToStr(9) + ','
                                +Factura.Text + ',' // NMOV
                                +IntToStr(id_articulo) + ','
                                +n2bd(PUnitCompra) + ','
                                +n2bd(cant_articulo) + ','
                                +n2bd(enstock) + ',' // enstock
                                +'0,'
                                +id_bodega + ','
                                +'1,'
                                +Format('%12.2f', [SaldoArt]) + ','
                                +n2bd(cant_articulo) + ','
                                +'0,'
                                +Format('%12.2f', [SaldoArt * CostoArt]) + ','
                                +Format('%12.2f', [CostoArtant]) + ','
                                +Format('%12.2f', [CostoArt]) + ','
                                +Format('%12.2f', [STockArtAnt]) + ','
                                +id_bodega + ','
                                +id_centroingreso + ',''[R]-AgregaArt #Fact: ' + Factura.Text + ''','''
                                + vBDestino + ''''
                                + ')';

                       LogFactura(squery, 'Proceso: Inserta DetMovArt');

                       if (sqlOK) then
                          sqlOK := PQueryADO(ModuloBD.qSS3, squery, 'e', 'Agrega linea a Factura ya ingresada')
                       else
                       begin

                          FrmNFacturaSG.Close;
                          showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                          Aceptar.Enabled := True;
                          exit;

                       end;

                       // Actualizamos el STOCK en BODEGA
                       s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad + '
                           +FloatToStr(cant_articulo)
                           +' where id_articulo = '+IntToStr(id_articulo)
                           +' and id_bodega = ' + Id_Bodega_Compra;

                       if (sqlOK) then
                          sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualizando los saldos en bodega compra')
                       else
                       begin

                          FrmNFacturaSG.Close;
                          showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                          Aceptar.Enabled := True;
                          exit;

                       end;

                       if   (Id_Articulo_Padre <> '') and (Id_Articulo_Padre <> '0')
                       then RecalculaArtGenerico(IntToStr(id_articulo), Id_Articulo_Padre);

                       // Actualizo Precio y UltPrecio
                       s := 'UPDATE ARTICULO SET ultprecio='+FloatToStr(StrToFloatdef(SgIngredientes.Cells[3, I], 0)) + ','
                           +' precio=' + Format('%12.2f', [CostoArt]) + ', subida_cloud=0 '
                           +' WHERE id_articulo=''' + SgIngredientes.Cells[0, I] + '''';

                       if (sqlOK) then
                          sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualiza articulo')
                       else
                       begin

                          FrmNFacturaSG.Close;
                          showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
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
                          + ' where CU.id_articulo = ' + IntToStr(IdArtModificado)
                          + ' and CU.id_articulo= A.id_articulo '
                          + ' and CI.id_articulo = A.id_articulo and A.id_bodega=B.id_bodega '
                          + ' and A.id_bodega=CI.id_bodega';
                       PQueryADO(Q2, s, 'o', 'Buscando Propiedades Articulo en Edic.Factura');

                       try

                          invxcompra := Q2.FieldByName('invxcompra').AsString;
                          vBDestino := Q2.FieldByName('nombre').AsString;
                          id_centroingreso := Q2.FieldByName('id_centroingreso').AsString;
                          Impuesto2 := (Q2.FieldByName('impuesto2').AsFloat / 100) + 1;
                          id_bodega := Q2.FieldByName('id_bodega').AsString;
                          Id_Articulo_Padre := Q2.FieldByName('id_ArtPadre').AsString;

                       except

                          showmessage('Falta una propiedad para el artículo: ' + chr(13)
                                     +SgIngredientes.Rows[I].strings[1] + chr(13)
                                     +'Corriga el problema e intentelo nuevamente');
                          Aceptar.Enabled := True;
                          exit;

                       end;

                       Imp1 := 0;
                       Imp2 := 0;

                       s := 'select impuesto1,impuesto2 from articulo where id_articulo='''
                           + IntToStr(IdArtModificado) + '''';
                       PQueryADO(Q2, s, 'o', 'Consulta imp1 e imp2 de tabla articulo');

                       if   Q2.RecordCount <> 0
                       then begin

                          Imp1 := Q2.FieldByName('impuesto1').AsFloat / 100;
                          Imp2 := Q2.FieldByName('impuesto2').AsFloat / 100;

                       end;

                       if   invxcompra = ''
                       then begin

                          showmessage('Falta una propiedad para el artículo: ' + chr(13)
                                     +SgIngredientes.Rows[I].strings[1] + chr(13)
                                     +'Corriga el problema e intentelo nuevamente');

                          s := 'Select id_bodega from articulo where id_articulo='+IntToStr(IdArtModificado);
                          PQueryADO(Q2, s, 'o', 'Se agrega propiedad cingreso');

                          s := 'insert into cingreso_bodega (id_articulo,id_centroingreso,id_bodega) values ('
                              + IntToStr(IdArtModificado)
                              + ',1,'
                              + ModuloBD.qSS_Q2.FieldByName('id_bodega').AsString + ')';
                          PQueryADO(Q2, s, 'e', 'Edicion de Factura');

                          Aceptar.Enabled := True;

                          exit;

                       end;

                       ValorFlete := StrToFloatdef(SgIngredientes.Rows[I].strings[11], 0) / Impuesto2;

                       ValorFlete := ValorFlete / StrToFloatdef(invxcompra, 0);

                       NuevaCantidad := StrToFloatdef(SgIngredientes.Rows[I].strings[2], 0) * StrToFloatdef(invxcompra, 0);

                       /// / REVISAR AQUI 2019-04-09
                       PUnitCompra := StrToFloatdef(SgIngredientes.Rows[I].strings[5], 0) -
                                      StrToFloatdef(SgIngredientes.Rows[I].strings[7], 0) +
                                     (StrToFloatdef(SgIngredientes.Rows[I].strings[8], 0) / 1 + (Imp2));

                       PUnitCompra := PUnitCompra / StrToFloatdef(SgIngredientes.Rows[I].strings[2], 0);

                       PUnitCompra := PUnitCompra / StrToFloatdef(invxcompra, 0);

                       PUnitCompra := (PUnitCompra) + ValorFlete;

                       NuevoCPP := (En_stock * CostoPP) + ((PUnitCompra * Impuesto2) * NuevaCantidad);

                       StockRecalculado := En_stock + NuevaCantidad;

                       if StockRecalculado = 0
                       then NuevoCPP := NuevoCPP
                       else NuevoCPP := (NuevoCPP / StockRecalculado);

                       // REVISAR para el 15/09
                       CostoArtant := CostoPP;
                       STockArtAnt := FnSaldoArtBod(IdArtModificado, strtoint(id_bodega));
                       SaldoArt := STockArtAnt - FnCantidadAnterior(IdArtModificado, invxcompra);

                       // BY HSB 08/04/2022   error detectado por JEAN
                       // SaldoArt := SaldoArt + NuevaCantidad;

                       // Nuevo Saldo, en caso que haya edición
                       // BY HSB FOLIO_INVENTARIO
                       ModuloBD.qSS_Query1.Close;
                       s := 'update folio_inventario set ID_MOV=' + IntToStr(Id_MovEdicion)
                          + ' where ID_DOCUMENTO=' + Factura.Text
                          + ' and id_tipo_registro=1';
                       ModuloBD.qSS_Query1.sql.Text := s;
                       ModuloBD.qSS_Query1.ExecSQL;

                       // BY HSB se actualiza costocpp en receta_ingrediente  y receta
                       s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo='+IntToStr(IdArtModificado);
                       ModuloBD.qSS4.sql.Clear;
                       ModuloBD.qSS4.sql.Add(s);
                       ModuloBD.qSS4.open;

                       ModuloBD.qSS4.First;
                       while not ModuloBD.qSS4.Eof do
                       begin

                          s := 'select RECETAXINV from conversion_unid where id_articulo='+IntToStr(IdArtModificado);
                          ModuloBD.qSS2.sql.Clear;
                          ModuloBD.qSS2.sql.Add(s);
                          ModuloBD.qSS2.open;

                          cantunid := ModuloBD.qSS4.FieldByName('cantidad').AsFloat / ModuloBD.qSS2.FieldByName('RECETAXINV').AsFloat;
                          costoactual := NuevoCPP * cantunid;

                          ModuloBD.QryExecute.Close;
                          ModuloBD.QryExecute.sql.Text := 'update receta_ingrediente set costo=' + n2bd(costoactual)
                                                         +' where id_articulo='+IntToStr(IdArtModificado)
                                                         +' and id_receta='+IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
                          ModuloBD.QryExecute.ExecSQL;

                          s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='
                              + IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
                          ModuloBD.qSS2.sql.Clear;
                          ModuloBD.qSS2.sql.Add(s);
                          ModuloBD.qSS2.open;

                          ModuloBD.QryExecute.Close;
                          ModuloBD.QryExecute.sql.Text := 'update receta set costoporcion='+n2bd(ModuloBD.qSS2.FieldByName('elcostoporcion').AsFloat)
                                                         +' where id_receta='+IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
                          ModuloBD.QryExecute.ExecSQL;

                          ModuloBD.qSS4.Next;

                       end;

                       // BY HSB verifico si hay cambios en el detalle para grabar o no en detmovart

                       if   semodificodetalle(SgIngredientes.Rows[I].strings[0],
                            SgIngredientes.Rows[I].strings[2])
                       then begin

                          // BY HSB  busco cantidad anterior para poder usarla en la formula
                          // cuyo resultado se graba en el campo cantidad de stock_bodega
                          cantanterior := 0;
                          for z := 1 to Grilla.RowCount - 1 do
                          begin

                             if   Grilla.Rows[z].strings[0] = SgIngredientes.Rows[I].strings[0]
                             then begin

                                if   Grilla.Rows[z].strings[2] <> SgIngredientes.Rows[I].strings[2]
                                then begin

                                   cantanterior := strtoint(Grilla.Rows[z].strings[2]);
                                   break;

                                end;

                             end;

                          end;

                          // BY HSB modificado el 20/04/2022
                          if   SaldoArt = 0
                          then SaldoArt := NuevaCantidad
                          else SaldoArt := STockArtAnt - cantanterior + NuevaCantidad;

                          s := 'insert into detMovArt (id_mov, id_tipo,nmov,id_articulo,PrecioUnit,cant,enstock,id_bodOrigen,id_bodDestino,mov,'
                              +'saldo,debe,haber,total,CostoUnitAnt,CostoUnit,StockAnt,id_bodega,id_centroingreso,borigen,bdestino)'
                              +' values ('
                              +IntToStr(Id_MovEdicion) + ','
                              +IntToStr(9) + ','
                              +Factura.Text + ',' // NUMERO DE LA FACTURA EDITADA
                              +IntToStr(IdArtModificado) + ','
                              +n2bd(PUnitCompra) + ','
                              +n2bd(NuevaCantidad) + ','
                              +n2bd(StockRecalculado) + ','
                              +'0,'
                              +id_bodega + ','
                              +'1,'
                              +Format('%12.2f', [SaldoArt]) + ','
                              +n2bd(NuevaCantidad) + ','
                              +'0,'
                              +Format('%12.2f', [SaldoArt * NuevoCPP]) + ','
                              +Format('%12.2f', [CostoArtant]) + ','
                              +Format('%12.2f', [NuevoCPP]) + ','
                              +Format('%12.2f', [STockArtAnt]) + ','
                              +id_bodega + ','
                              +id_centroingreso + ',''[R]-EditaArt #Fact: ' + Factura.Text
                              +''',''' + vBDestino + ''''
                              +')';

                          LogFactura(s, 'Proceso: Inserta DetMovArt');

                          sqlOK := PQueryADO(Q2, s, 'e', 'Edicion de Factura');

                          // Actualizar PRECIO y ULTPRECIO en articulo
                          s := 'update articulo set precio=' + Format('%12.2f', [NuevoCPP])
                             + ', ultprecio=' + SgIngredientes.Cells[3, I]
                             + ', subida_cloud=0 where id_articulo='+IntToStr(IdArtModificado);

                          PQueryADO(Q2, s, 'e', 'Actualiza precio y ultprecio del articulo');

                          // Actualiza Stock en la bodega de compra
                          s := 'update stock_bodega set subida_cloud=0, cantidad=' + n2bd(SaldoArt)
                              +' where id_articulo = ' + IntToStr(IdArtModificado) + ' and id_bodega = ' + id_bodega;

                          if (sqlOK) then
                             sqlOK := PQueryADO(Q2, s, 'e', 'Actualizando los saldos en bodega compra')
                          else
                          begin

                             FrmNFacturaSG.Close;
                             showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                             Aceptar.Enabled := True;
                             exit;

                          end;

                          // Actualizo CPP_RECALCULADO y STOCK_TOTAL_OCULTO
                          s := 'update detmovart set cpp_recalculado = ' + Format('%12.2f', [NuevoCPP]) + ','
                              +' stock_total_oculto = ' + Format('%12.2f', [StockRecalculado])
                              +' where id_mov = ' + IntToStr(Id_MovEdicion) + ' and id_articulo = ' + IntToStr(IdArtModificado);

                          // BY HSB
                          LogFactura(s, 'Proceso: Edicion DetMovArt');

                          if (sqlOK) then
                             sqlOK := PQueryADO(Q2, s, 'e', 'Actualizando campos ocultos de la detmovart')
                          else
                          begin

                             PQueryADO(Q2, 'rollback', 'e', 'Actualizando campos ocultos de la detmovart');
                             FrmNFacturaSG.Close;
                             showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                             Aceptar.Enabled := True;
                             exit;

                          end;

                       end
                       else
                       begin

                          // DETMOVART
                          s := 'insert into detMovArt (id_mov, id_tipo,nmov,id_articulo,PrecioUnit,cant,enstock,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,CostoUnit,StockAnt,'
                             + 'id_bodega,id_centroingreso,borigen,bdestino)'
                             + ' values ('
                             + IntToStr(Id_MovEdicion) + ','
                             + IntToStr(9) + ','   // EDICION DE LA FACTURA
                             + Factura.Text + ','  // NUMERO DE LA FACTURA EDITADA
                             + IntToStr(IdArtModificado) + ','
                             + n2bd(PUnitCompra) + ','
                             + n2bd(NuevaCantidad) + ','
                             + n2bd(StockRecalculado) + ',' // enstock
                             + '0,'
                             + id_bodega + ','
                             + '1,'
                             + Format('%12.2f', [SaldoArt]) + ','
                             + n2bd(NuevaCantidad) + ','
                             + '0,'
                             + Format('%12.2f', [SaldoArt]) + ','
                             + Format('%12.2f', [CostoArtant]) + ','
                             + Format('%12.2f', [NuevoCPP]) + ','
                             + Format('%12.2f', [STockArtAnt]) + ','
                             + id_bodega + ','
                             + id_centroingreso + ','
                             +'''[R]-EditaArt #Fact: ' + Factura.Text + ''','
                             +'''' + vBDestino + ''''
                             + ')';

                          LogFactura(s, 'Proceso: Inserta DetMovArt');

                          if (sqlOK) then
                             sqlOK := PQueryADO(Q2, s, 'e', 'Edicion de Factura')
                          else
                          begin

                             FrmNFacturaSG.Close;
                             showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                             Aceptar.Enabled := True;
                             exit;

                          end;

                       end;

                       if   (Id_Articulo_Padre <> '') and (Id_Articulo_Padre <> '0')
                       then RecalculaArtGenerico(IntToStr(IdArtModificado), Id_Articulo_Padre);

                    end; // End del Else EsNuevo()

            end; // End del Else Editar

         end; // End del IF <> ''

      end; // CIERRE FOR

      // Guardar cambios en Detalle_factura, si es ke se edito!!!
      if   tipo = 'Editar'
      then begin

         squery := 'select sum(cantidad*precio) total , sum(imp1) imp1, sum(imp2) imp2 from detalle_factura where id_factura='
                  + FrmMFactura.qSS_QOrdenid_factura.AsString;
         PQueryADO(ModuloBD.qSS3, squery, 'o', 'FormEOrd: ingresando detalle movimientos articulos');

         vTotal := ModuloBD.qSS3.FieldByName('total').AsFloat;
         vimp1 := ModuloBD.qSS3.FieldByName('imp1').AsFloat;
         vimp2 := ModuloBD.qSS3.FieldByName('imp2').AsFloat;

         Impu1 := StrToFloatdef(StringReplace(sImp1.Caption, ',', '', [rfReplaceAll]), 0);
         Impu2 := StrToFloatdef(StringReplace(SImp2.Caption, ',', '', [rfReplaceAll]), 0);

         vTotal := StrToFloatdef(StringReplace(SubT.Caption, ',', '', [rfReplaceAll]), 0);

         SubT.Caption := StringReplace(SubT.Caption, ',', '', [rfReplaceAll]);

         vTotal := StrToFloatdef(Trim(SubT.Caption), 0);

         TFlete.Caption := StringReplace(TFlete.Caption, ',', '', [rfReplaceAll]);

         toflete := StrToFloatdef(Trim(TFlete.Caption), 0);

         // BY HSB
         if   DescuentoPorcentaje = ''
         then DescuentoPorcentaje := '0.00';

         if   RecargoPorcentaje = ''
         then RecargoPorcentaje := '0.00';

         if   DescuentoPesos = ''
         then DescuentoPesos := '0.00';

         if   RecargoPesos = ''
         then RecargoPesos := '0.00';

         // BY HSB FOLIO_INVENTARIO
         ModuloBD.qSS_Query1.Close;

         s := 'update folio_inventario set ID_MOV=' + IntToStr(Id_MovEdicion) + ' where ID_DOCUMENTO=' + FrmMFactura.qSS_QOrdenid_factura.AsString
             +' and id_tipo_registro=1';

         ModuloBD.qSS_Query1.sql.Text := s;

         ModuloBD.qSS_Query1.ExecSQL;

         squery := 'update factura set' + ' total=' + n2bd(vTotal)
                  +', imp1='+n2bd(Impu1)
                  +', imp2='+n2bd(Impu2)
                  +', fecha=''' + Fechabd(Fecha.date) + ''','
                  +' desc_porcent=' + DescuentoPorcentaje + ','
                  +' desc_monto=' + DescuentoPesos + ','
                  +' recargo_porcent=' + RecargoPorcentaje + ','
                  +' recargo_monto=' + RecargoPesos + ','
                  +' totalflete=' + n2bd(toflete) + ','
                  +' reduce_imp=' + IntToStr(reduce_factura) + ','
                  +' id_mov=' + IntToStr(Id_MovEdicion)
                  +' where id_factura=' + FrmMFactura.qSS_QOrdenid_factura.AsString;

         // BY HSB
         LogFactura(squery, 'Proceso: Edicion Factura Cabecera');

         if (sqlOK) then
            sqlOK := PQueryADO(ModuloBD.qSS3, squery, 'e', 'FormEOrd: ingresando detalle movimientos articulos')
         else
         begin

            FrmNFacturaSG.Close;
            showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
            Aceptar.Enabled := True;
            exit;

         end;

         squery := 'delete from detalle_factura where id_factura=' + FrmMFactura.qSS_QOrdenid_factura.AsString;

         // BY HSB
         LogFactura(squery, 'Proceso: Modo Edicion, Borra Detalle_Factura para luego insertar');

         PQueryADO(ModuloBD.qSS1, squery, 'e', 'FormEOrd: ingresando detalle factura');

         for I := 1 to (SgIngredientes.RowCount - 1) do
         begin

            if   Trim(SgIngredientes.Cells[0, I]) <> ''
            then begin

               aux_id := FrmMFactura.qSS_QOrdenid_factura.AsString;
               aux_art := Trim(SgIngredientes.Cells[0, I]);
               aux_cant := Trim(SgIngredientes.Cells[2, I]);
               aux_precio := Trim(SgIngredientes.Cells[3, I]);
               aux_imp1 := Trim(SgIngredientes.Cells[9, I]);
               aux_imp2 := Trim(SgIngredientes.Cells[10, I]);

               if   (Trim(SgIngredientes.Cells[7, I]) <> '0.00') or
                    (Trim(SgIngredientes.Cells[7, I]) <> '')
               then Desc := SgIngredientes.Cells[7, I]
               else Desc := '0.00';

               if   (Trim(SgIngredientes.Cells[8, I]) <> '0.00') or
                    (Trim(SgIngredientes.Cells[8, I]) <> '')
               then reca := SgIngredientes.Cells[8, I]
               else reca := '0.00';

               if   Trim(reca) = '0'
               then reca := '0.00';

               {
                  Aqui debe haber una validacion extra para la fecha
                  19/10/2020 - by A.N.
               }
               val(Copy(SgIngredientes.Rows[I].strings[14], 1, 4), TipoAnio, code);

               if   code <> 0
               then NuevaFecha := Copy(SgIngredientes.Rows[I].strings[14], 7, 4) + '-' +
                                  Copy(SgIngredientes.Rows[I].strings[14], 4, 2) + '-' +
                                  Copy(SgIngredientes.Rows[I].strings[14], 1, 2)
               else NuevaFecha := SgIngredientes.Rows[I].strings[14];

               squery := 'INSERT INTO detalle_factura (ID_FACTURA,SUBIDA_CLOUD, ID_ARTICULO, CANTIDAD, PRECIO, IMP1, IMP2,DESC_MONTO,'
                       + 'FLETEUNIT,desc_porc,RECARGO_MONTO,fecha_vencimiento) VALUES ('
                       + aux_id + ','
                       + '0,'
                       + aux_art + ','
                       + aux_cant + ','
                       + aux_precio + ','
                       + aux_imp1 + ','
                       + aux_imp2 + ','
                       + Desc + ','
                       + SgIngredientes.Rows[I].strings[11] + ','
                       + SgIngredientes.Rows[I].strings[6] + ','
                       + reca + ','
                       +'''' + NuevaFecha + ''')';

               // BY HSB
               LogFactura(squery, 'Proceso: Inserta en modo Edicion en Detalle_Factura');

               if (sqlOK) then
                  sqlOK := PQueryADO(ModuloBD.qSS1, squery, 'e',
                    'FormEOrd: ingresando detalle factura')
               else
               begin

                  FrmNFacturaSG.Close;
                  showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                  Aceptar.Enabled := True;
                  exit;

               end;

               // actualizo ultimo precio de compra en tabla articulo - by Alex 23-11-2007
               s := 'UPDATE ARTICULO' + ' SET ultprecio=' + aux_precio + ', subida_cloud=0 '
                  + ' WHERE id_articulo=' + aux_art;

               if (sqlOK) then
                  sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualiza articulo')
               else
               begin

                  FrmNFacturaSG.Close;
                  showmessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                  Aceptar.Enabled := True;
                  exit;

               end;

               if   (tipo = 'Editar') and (Sw2 = False)
               then Sw2 := True;

            end;

         end;

         Q2.sql.Clear;
         Q2.sql.Add('select * from operador where login =' + #39 + mainform.login + #39);
         Q2.open;

         id_operador := Q2.FieldByName('id_operador').AsString;

         FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

         id_turno := FnSelectTurno;

         if   GetIP(Host, IP, Err)
         then IP := IP
         else IP := '';

         Q2.sql.Clear;

         Q2.sql.Add('insert into operador_transaccion'
                   +'(id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,NUMERO_IP) '
                   +' values('
                   + id_operador + ','
                   + #39 + mainform.login + #39 + ','
                   + IntToStr(9) + ',' // EDICION DE UNA FACTURA
                   + Factura.Text + ','
                   + #39 + Fechabd(date) + #39 + ','
                   + #39 + ' EDITA la Factura N° ' + Factura.Text + ' del proveedor ' + Prov.Text + #39 + ','
                   + #39 + TimeToStr(time) + #39 + ',' + IntToStr(id_turno) + ','
                   + '''' + IP + ''')');

         Q2.ExecSQL;

      end;

      if   ModuloBD.bd_sqlserver.InTransaction
      then ModuloBD.bd_sqlserver.CommitTrans;

      Imprimir.Click;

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

      FrmMFactura.qSS_QOrden.Close;
      FrmMFactura.qSS_QOrden.open;
      tipo := '';
      Qprov.Close;
      Qinserta.Close;
      Qartprov.Close;
      Qlee.Close;
      Qart.Close;
      Qlee1.Close;
      Qguarda.Close;
      NFactura.Close;
      Qinserta.Close;
      Qartprov1.Close;
      Qguarda1.Close;
      USA_RECALCULO_COSTO := True;
      Aceptar.Enabled := True;

   except

     if   ModuloBD.bd_sqlserver.InTransaction
     then begin

        ModuloBD.bd_sqlserver.RollbackTrans;
        showmessage('Error al grabar registro!');

     end;

   end;


   pase := False;
   Aceptar.Enabled := True;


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
  numeroFactura, id_proveedor, NFactura, numArticulo, aux5, aux6: string;
  cantidad, Precio, aux7: real;
  t: integer;
  sql: string;
  id_turno: integer;
begin

  // INSERTAR VALORES NEGATIVOS SI SE EDITA LA GRILLA ***************************
  if tipo = 'Editar' then
  begin
    numeroFactura := Trim(Factura.Text);

    PQueryADO(Q1, 'SELECT id_proveedor,nfactura FROM factura WHERE id_factura="'
      + txtID.Text + '"', 'o', 'Consulta factura');
    id_proveedor := Q1.FieldByName('id_proveedor').AsString;
    NFactura := Q1.FieldByName('nfactura').AsString;

    // movart
    PQueryADO(Q1, 'select max(id_mov) as maximo from movart', 'o',
      'Eliminando factura sin guía');
    id_mov := Q1.FieldByName('maximo').AsInteger + 1;

    PQueryADO(Q1, 'insert into movart' + ' (ID_mov,descripcion,fecha,tipo)' +
      ' values(' + IntToStr(id_mov) + ',' + '"Elimina Factura nº ' +
      numeroFactura + ' Proveedor nº ' + id_proveedor + '",' + '"' +
      Fechabd(Fecha.date) + '",' + '6)', 'e', 'Borrando factura sin guía');

    // detmovart
    PQueryADO(Q2, ' SELECT id_articulo,cantidad,precio FROM detalle_factura ' +
      ' WHERE id_factura="' + Trim(txtID.Text) + '"', 'o',
      'Borrando factura sin guía');

    // INSERCION DE VALORES NEGATIVOS SI SE EDITA LA GRILLA
    While not Q2.Eof do
    begin
      // --------
      numArticulo := Q2.FieldByName('id_articulo').AsString;
      cantidad := Q2.FieldByName('cantidad').AsFloat;
      Precio := Q2.FieldByName('precio').AsFloat;

      PQueryADO(Q1, ' select invxcompra from conversion_unid ' +
        ' WHERE id_articulo ="' + numArticulo + '"', 'o',
        'Borrando factura sin guía');
      invxcompra := Q1.FieldByName('invxcompra').AsString;

      PQueryADO(Q1, ' select sum(cantidad) as lasuma from stock_bodega ' +
        ' WHERE id_articulo="' + numArticulo + '"', 'o',
        'Borrando factura sin guía');
      aux7 := Q1.FieldByName('lasuma').AsFloat;
      // suma cantidad articulos en todas las bodegas

      PQueryADO(Q1, ' select sum(cantidad) as lasuma from stock_bodega ' +
        ' WHERE id_articulo="' + numArticulo + '" and id_bodega="' + aux + '"',
        'o', 'Borrando factura sin guía');
      aux2 := Q1.FieldByName('lasuma').AsFloat;
      // suma cantidad articulos en la bodega

      PQueryADO(Q1, ' select id_bodega,precio from articulo WHERE id_articulo="'
        + numArticulo + '"', 'o', 'Borrando factura sin guía');
      aux := Q1.FieldByName('id_bodega').AsString; // bodega compra
      aux4 := Q1.FieldByName('precio').AsFloat;

      // AgregaAStockBodega(numArticulo,cantidad*StrToFloat(invxcompra)*-1);


      // PQueryADO(Q1,' select id_bodega,precio from articulo WHERE id_articulo="'+id_articulo+'"','o','Borrando factura sin guía');
      // aux:=Q1.fieldbyname('id_bodega').asstring; // bodega compra
      // aux4:=Q1.fieldbyname('precio').asfloat;

      // PQueryADO(Q1,' select sum(cantidad) as lasuma from stock_bodega '
      // +' WHERE id_articulo="'+id_articulo+'" and id_bodega="'+aux+'"','o','Borrando factura sin guía');
      // aux2:=Q1.fieldbyname('lasuma').asfloat;  // suma cantidad articulos en la bodega

      // AgregaAStockBdega(numArticulo,cantidad*StrToFloat(invxcompra)*-1);
      PQueryADO(Q1, ' select sum(cantidad) as lasuma from stock_bodega ' +
        ' WHERE id_articulo="' + Trim(numArticulo) + '"', 'o',
        'Borrando factura sin guía');
      aux3 := Q1.FieldByName('lasuma').AsFloat;
      // suma cantidad articulos en todas las bodegas
      RebajaStockBodega(numArticulo, '0',
        (cantidad) * StrToFloatdef(invxcompra, 0) * -1);

      PQueryADO(Q1, ' select id_centroingreso from cingreso_bodega ' +
        ' WHERE id_articulo="' + Trim(numArticulo) + '" and id_bodega="' + aux +
        '"', 'o', 'Borrando factura sin guía');
      aux5 := Q1.FieldByName('id_centroingreso').AsString;

      PQueryADO(Q1, 'select nombre from bodega WHERE id_bodega="' + aux + '"',
        'o', 'Ingresando factura sin guía');
      If Q1.Eof then
        aux6 := 'No existe Bodega = ' + aux
      else
        aux6 := Q1.FieldByName('nombre').AsString;

      // PQueryADO(Q1,' select invxcompra from conversion_unid '
      // + ' WHERE id_articulo ="'+id_articulo+'"','o','Borrando factura sin guía');
      // invxcompra:=Q1.fieldbyname('invxcompra').asfloat;


      // RebajaStockBodega(numarticulo,'0',(cantidad)*StrToFloat(invxcompra)*-1);

      { PQueryADO(Q1,' select sum(cantidad) as lasuma from stock_bodega '
        +' WHERE id_articulo="'+numArticulo+'"','o','Borrando factura sin guía');
        aux3:=Q1.fieldbyname('lasuma').asfloat; // suma cantidad articulos en todas las bodegas }

      // AgregaAStockBodega(numArticulo,cantidad*StrToFloat(invxcompra)*-1);
      LogFactura('insert into detmovart' +
        ' (ID_mov,id_tipo,nmov,ID_articulo,PrecioUnit,Cant,enStock,ID_bodOrigen,ID_bodDestino,Mov,saldo,debe,haber,Total,CostoUnitAnt,StockAnt,id_bodega,costounit,id_centroingreso,borigen,bdestino)'
        + ' values(' + '"' + IntToStr(id_mov) + '",' + '1,' + '"' + NFactura +
        '",' + '"' + numArticulo + '",' + '"' + Format('%12.2f',
        [Precio / StrToFloatdef(invxcompra, 0)]) + '",' + '"' + Format('%12.2f',
        [cantidad * StrToFloatdef(invxcompra, 0)]) + '",' + '"' +
        Format('%12.2f', [aux7 - cantidad * StrToFloatdef(invxcompra, 0)]) +
        '",' + '0,' + '"' + aux + '",' + '"-1",' + '"' + Format('%12.2f',
        [aux7 - cantidad * StrToFloatdef(invxcompra, 0)]) + '",'
        // + '"'+ Format('%11.2f',[aux2-cantidad*invxcompra])+ '",'     //ANTES    LA 11
        + '"0",' + '"' + Format('%12.2f', [cantidad * StrToFloatdef(invxcompra,
        0)]) + '",' + '"' + Format('%12.2f',
        [aux3 * Precio / StrToFloatdef(invxcompra, 0)]) + '",' // total
        // + '"'+ Format('%11.2f',[(cantidad*StrToFloat(invxcompra)) * (precio/StrToFloat(invxcompra))])+'",' //ANTES LA 14
        + '"' + Format('%12.2f', [aux4]) + '",' + '"' + Format('%12.2f', [aux3])
        + '",' + '"' + aux + '",' + '"' + Format('%12.2f',
        [Precio / StrToFloatdef(invxcompra, 0)]) + '",' + StrOkOrNull(aux5) +
        ',' + '"' + aux6 + '",' + 'NULL)', 'Proceso: Inserta DetMovArt');

      PQueryADO(Q1, 'insert into detmovart' +
        ' (ID_mov,id_tipo,nmov,ID_articulo,PrecioUnit,Cant,enStock,ID_bodOrigen,ID_bodDestino,Mov,saldo,debe,haber,Total,CostoUnitAnt,StockAnt,id_bodega,costounit,id_centroingreso,borigen,bdestino)'
        + ' values(' + '"' + IntToStr(id_mov) + '",' + '1,' + '"' + NFactura +
        '",' + '"' + numArticulo + '",' + '"' + Format('%12.2f',
        [Precio / StrToFloatdef(invxcompra, 0)]) + '",' + '"' + Format('%12.2f',
        [cantidad * StrToFloatdef(invxcompra, 0)]) + '",' + '"' +
        Format('%12.2f', [aux7 - cantidad * StrToFloatdef(invxcompra, 0)]) +
        '",' + '0,' + '"' + aux + '",' + '"-1",' + '"' + Format('%12.2f',
        [aux7 - cantidad * StrToFloatdef(invxcompra, 0)]) + '",'
        // + '"'+ Format('%11.2f',[aux2-cantidad*invxcompra])+ '",'     //ANTES    LA 11
        + '"0",' + '"' + Format('%12.2f', [cantidad * StrToFloatdef(invxcompra,
        0)]) + '",' + '"' + Format('%12.2f',
        [aux3 * Precio / StrToFloatdef(invxcompra, 0)]) + '",' // total
        // + '"'+ Format('%11.2f',[(cantidad*StrToFloat(invxcompra)) * (precio/StrToFloat(invxcompra))])+'",' //ANTES LA 14
        + '"' + Format('%12.2f', [aux4]) + '",' + '"' + Format('%12.2f', [aux3])
        + '",' + '"' + aux + '",' + '"' + Format('%12.2f',
        [Precio / StrToFloatdef(invxcompra, 0)]) + '",' + StrOkOrNull(aux5) +
        ',' + '"' + aux6 + '",' + 'NULL)', 'e', 'Borrando factura sin guía');

      AgregaAStockBodega(numArticulo,
        cantidad * StrToFloatdef(invxcompra, 0) * -1);

      Q2.Next;
    end; // FIN WHILE

    DetMovArtARTStock(strtoint(numArticulo), Fnid_movcp, 0);
    DetMovArtenStock(strtoint(numArticulo), Fnid_movcp, 0);

    // PQueryADO(Q1,'DELETE FROM guia WHERE id_guia="'+numeroguia+'"','e','Borrando factura sin guía');
    // PQueryADO(Q1,'DELETE FROM detalle_guia WHERE id_guia="'+numeroguia+'"','e','Borrando factura sin guía');

    // transaccion
    PQueryADO(Q1, 'select * from operador where login = "' + mainform.login +
      '"', 'o', 'Borrando factura sin guía');
    id_operador := Q1.FieldByName('id_operador').AsString;
    id_turno := FnSelectTurno;
    if GetIP(Host, IP, Err) then
      IP := IP
    ELSE
      IP := '';
    sql := 'insert into operador_transaccion' +
      ' (id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,NUMERO_IP)'
      + ' values(' + id_operador + ',' + #39 + mainform.login + #39 + ',' +
      IntToStr(6) + ',' + '"' + Factura.Text + '",' + #39 + Fechabd(date) + #39
      + ',' + #39 + ' Eliminó la factura N° "' + Factura.Text +
      '" sin guía asociada' + ' del proveedor ' + id_proveedor + #39 + ',' + #39
      + TimeToStr(time) + #39 + ',' + IntToStr(id_turno) + ',' + '"' +
      IP + '")';

    PQueryADO(Q1, sql, 'e', 'Borrando factura sin guía');

  end; // FIN INSERTAR NEGATIVOS EN DETMOVART

end;

function TFrmNFacturaSG.LastId: integer;
begin
  result := 0;
  ModuloBD.qSS1.Close;
  ModuloBD.qSS1.sql.Text := 'select IDENT_CURRENT(' + quotedstr('factura') +
    ') as lastid';
  ModuloBD.qSS1.open;
  result := ModuloBD.qSS1.FieldByName('lastid').AsInteger;

end;

function TFrmNFacturaSG.LogFactura(squery, detalle: string): Boolean;
Var
  ArchLog: TextFile;
  NombreLog: String;
begin

  NombreLog := ExtractFilePath(ParamStr(0)) + 'LogFACTURA.txt';
  AssignFile(ArchLog, NombreLog);
{$I-}
  append(ArchLog);
{$I+}
  if IOResult <> 0 then
    Rewrite(ArchLog);

  Writeln(ArchLog, DateToStr(date) + ' - ' + TimeToStr(time));
  Writeln(ArchLog, detalle);

  Writeln(ArchLog, squery);

  Writeln(ArchLog,
    '--------------------------------------------------------------------------------------');
  CloseFile(ArchLog);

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
        suma := suma + (StrToFloatdef(SgIngredientes.Cells[2, I], 0) *
          StrToFloatdef(SgIngredientes.Cells[3, I], 0));
        // suma cantidad por precio
        SgIngredientes.Cells[7, I] :=
          Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[2, I],
          0) * StrToFloatdef(SgIngredientes.Cells[3, I], 0) *
          (StrToFloatdef(txtDescuentoTotal.Text, 0) / 100)]);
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
          cant := StrToFloatdef(SgIngredientes.Cells[2, I], 0);
        except
          cant := 0;
        end;

        try
          punit := StrToFloatdef(SgIngredientes.Cells[3, I], 0);
        except
          punit := 0;
        end;

        try
          if SgIngredientes.Cells[7, I] = '' then
            // VALIDACION PARA EVITAR FLOATING POINT - BY ALEX
            Desc := 0
          else
            Desc := StrToFloatdef(SgIngredientes.Cells[7, I], 0);
        except
          Desc := 0;
        end;

        Imp1 := ModuloBD.qSS.FieldByName('impuesto1').AsFloat / 100;
        Imp2 := ModuloBD.qSS.FieldByName('impuesto2').AsFloat / 100;
        // sumaImp1:=sumaImp1+(StrToFloat(SG1.Cells[9,i])*Imp1);
        // sumaImp2:=sumaImp2+(StrToFloat(SG1.Cells[9,i])*Imp2);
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
        suma := suma + (StrToFloatdef(SgIngredientes.Cells[5, I], 0) -
          StrToFloatdef(SgIngredientes.Cells[7, I], 0)) +
          StrToFloatdef(SgIngredientes.Cells[8, I], 0);
      except
      end;

  sumaImp1 := 0;
  for I := 1 to SgIngredientes.RowCount do
    if (SgIngredientes.Cells[9, I] <> '') then
      try
        sumaImp1 := sumaImp1 + StrToFloatdef(SgIngredientes.Cells[9, I], 0);
      except
      end;

  sumaImp2 := 0;
  for I := 1 to SgIngredientes.RowCount do
    if (SgIngredientes.Cells[10, I] <> '') then
      try
        sumaImp2 := sumaImp2 + StrToFloatdef(SgIngredientes.Cells[10, I], 0);
      except
      end;

  // SUBTOTAL
  for I := 1 to SgIngredientes.RowCount - 1 do
    if (SgIngredientes.Cells[5, I] <> '') and (SgIngredientes.Cells[7, I] <> '')
      and (SgIngredientes.Cells[8, I] <> '') and
      (SgIngredientes.Cells[9, I] <> '') then
      SgIngredientes.Cells[13, I] :=
        Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[5, I],
        0) - StrToFloatdef(SgIngredientes.Cells[7, I], 0) +
        StrToFloatdef(SgIngredientes.Cells[8, I], 0)
        // +StrToFloat(sgingredientes.Cells[9,i])+StrToFloat(sgingredientes.Cells[10,i])+StrToFloat(sgingredientes.Cells[10,i])]);
        + StrToFloatdef(SgIngredientes.Cells[9, I], 0) +
        StrToFloatdef(SgIngredientes.Cells[10, I], 0)]);

  lblT.Caption := Format('%12.2f', [suma]);

  SubT.Caption := Format('%12.2m', [suma]);
  sImp1.Caption := Format('%12.2m', [sumaImp1]);
  SImp2.Caption := Format('%12.2m', [sumaImp2]);
  total.Caption := FormatFloat('0', round(suma + sumaImp1 + sumaImp2));

  SgIngredientes.Refresh;
  CalcTotales;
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
        suma := suma + (StrToFloatdef(SgIngredientes.Cells[2, I], 0) *
          StrToFloatdef(SgIngredientes.Cells[3, I], 0));
    // suma total cantidad por precio

    if (suma <> 0) then
      divi := (StrToFloatdef(txtPesosTotal.Text, 0) * 100) / suma;
    // porcentaje

    for I := 1 to SgIngredientes.RowCount - 1 do // colocar % y $ por item
    begin
      if SgIngredientes.Cells[0, I] <> '' then
      begin
        SgIngredientes.Cells[6, I] := Format('%12.2f', [divi]); // %
        if (SgIngredientes.Cells[2, I] <> '') and
          (SgIngredientes.Cells[3, I] <> '') and
          (SgIngredientes.Cells[6, I] <> '') then
          SgIngredientes.Cells[7, I] :=
            Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[5, I],
            0) * (divi / 100)]); // $
      end;
    end;
  end;
  // ********************* COLOCAR IMPUESTOS Y TOTAL

  for I := 1 to SgIngredientes.RowCount do
  begin
    if (SgIngredientes.Cells[0, I] <> '') then
    begin
      sql := 'select impuesto1,impuesto2 from articulo where id_articulo=' +
        quotedstr(Trim(SgIngredientes.Cells[0, I]));
      PQueryADO(ModuloBD.qSS, sql, 'o',
        'Consulta imp1 e imp2 de tabla articulo');
      if ModuloBD.qSS.RecordCount <> 0 then
      begin
        try
          cant := StrToFloatdef(SgIngredientes.Cells[2, I], 0);
        except
          cant := 0;
        end;

        try
          punit := StrToFloatdef(SgIngredientes.Cells[3, I], 0);
        except
          punit := 0;
        end;

        try
          if SgIngredientes.Cells[7, I] = '' then
            // VALIDACION PARA EVITAR FLOATING POINT - BY ALEX
            Desc := 0
          else
            Desc := StrToFloatdef(SgIngredientes.Cells[7, I], 0);
        except
          Desc := 0;
        end;

        Imp1 := ModuloBD.qSS.FieldByName('impuesto1').AsFloat / 100;
        Imp2 := ModuloBD.qSS.FieldByName('impuesto2').AsFloat / 100;
        // sumaImp1:=sumaImp1+(StrToFloat(SG1.Cells[9,i])*Imp1);
        // sumaImp2:=sumaImp2+(StrToFloat(SG1.Cells[9,i])*Imp2);
        sumaImp1 := 0;
        sumaImp2 := 0;
        try
          if SgIngredientes.Cells[8, I] = '' then
            // VALIDACION PARA EVITAR EL FLOATING POINT - BY ALEX
            sumaImp1 := sumaImp1 + ((cant * punit) - Desc)
          else
            sumaImp1 := sumaImp1 +
              (((cant * punit) - Desc + StrToFloatdef(SgIngredientes.Cells[8,
              I], 0)) * Imp1); // LINEA ORIGINAL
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
        suma := suma + (StrToFloatdef(SgIngredientes.Cells[5, I], 0) -
          StrToFloatdef(SgIngredientes.Cells[7, I], 0)) +
          StrToFloatdef(SgIngredientes.Cells[8, I], 0);
      except
      end;

  sumaImp1 := 0;
  for I := 1 to SgIngredientes.RowCount do
    if (SgIngredientes.Cells[9, I] <> '') then
      try
        sumaImp1 := sumaImp1 + StrToFloatdef(SgIngredientes.Cells[9, I], 0);
      except
      end;

  sumaImp2 := 0;
  for I := 1 to SgIngredientes.RowCount do
    if (SgIngredientes.Cells[10, I] <> '') then
      try
        sumaImp2 := sumaImp2 + StrToFloatdef(SgIngredientes.Cells[10, I], 0);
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
  // +StrToFloat(sgingredientes.Cells[9,i])+StrToFloat(sgingredientes.Cells[10,i])+StrToFloat(sgingredientes.Cells[10,i])]);

  lblT.Caption := Format('%12.2f', [suma]);

  SubT.Caption := Format('%12.2m', [suma]);
  sImp1.Caption := Format('%12.2m', [sumaImp1]);
  SImp2.Caption := Format('%12.2m', [sumaImp2]);
  total.Caption := FormatFloat('0', round(suma + sumaImp1 + sumaImp2));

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
        suma := suma + (StrToFloatdef(SgIngredientes.Cells[2, I], 0) *
          StrToFloatdef(SgIngredientes.Cells[3, I], 0));
  // suma cantidad por precio

  if (optPorcentaje.Checked = True) and (txtRecargo.Text <> '') then
    conver := (StrToFloatdef(txtRecargo.Text, 0) / 100) * suma
  else if (optPesos.Checked = True) and (txtRecargo.Text <> '') then
    // no hay conversion, sólo asignación
    conver := StrToFloatdef(txtRecargo.Text, 0)
  else if SgIngredientes.Cells[8, SgIngredientes.Row] <> '' then
    conver := StrToFloatdef(SgIngredientes.Cells[8, SgIngredientes.Row], 0);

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
          Format('%12.2f', [(StrToFloatdef(SgIngredientes.Cells[2, I],
          0) * StrToFloatdef(SgIngredientes.Cells[3, I], 0)) * (divi)]);

  // SUBTOTAL
  for I := 1 to SgIngredientes.RowCount - 1 do
    if (SgIngredientes.Cells[5, I] <> '') and (SgIngredientes.Cells[7, I] <> '')
      and (SgIngredientes.Cells[8, I] <> '') and
      (SgIngredientes.Cells[9, I] <> '') then
      SgIngredientes.Cells[13, I] :=
        Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[5, I],
        0) - StrToFloatdef(SgIngredientes.Cells[7, I], 0)
        // +StrToFloat(sgingredientes.Cells[8,i])
        // +StrToFloat(sgingredientes.Cells[9,i])+StrToFloat(sgingredientes.Cells[10,i])+StrToFloat(sgingredientes.Cells[10,i])]);
        + StrToFloatdef(SgIngredientes.Cells[9, I], 0) +
        StrToFloatdef(SgIngredientes.Cells[10, I], 0)]);

  SgIngredientes.Refresh;
  // CalcTotales;
  CalcTotales;

end;

procedure TFrmNFacturaSG.Edit1Exit(Sender: TObject);
begin
  // SgIngredientes.SetFocus;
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
      PQueryADO(Q1, s, 'o', 'ID_LOCAL OC: WebService');

      ila := Q1.FieldByName('impuesto2').AsString;
      Iva := Q1.FieldByName('impuesto1').AsString;
      ult_precio := Q1.FieldByName('precio').AsString;
      id := Q1.FieldByName('id_articulo').AsString;

      s := 'select cu.INVXUTILIZABLE as usa,u.ABREV as unid,' +
        'u2.NOMBRE as compra,u3.nombre as receta ' +
        'from conversion_unid cu,unidad u,unidad u2, unidad u3 ' +
        'where cu.ID_UNID_INVENTARIO=u.ID_UNIDAD and cu.ID_UNID_COMPRA=u2.ID_UNIDAD '
        + 'and cu.ID_UNID_RECETA=u3.ID_UNIDAD ' + 'and cu.id_articulo=' +
        SgIngredientes.Rows[SgIngredientes.Row].strings[0];
      PQueryADO(Q1, s, 'o', 'ID_LOCAL OC: WebService');
      if Trim(SgIngredientes.Rows[SgIngredientes.Row].strings[2]) = '' then
        cantidad := 0
      Else
        cantidad := StrToFloatdef(SgIngredientes.Rows[SgIngredientes.Row]
          .strings[2], 0);

      utilizable := Q1.FieldByName('usa').AsFloat * cantidad;
      ucompra := Q1.FieldByName('compra').AsString;
      ureceta := Q1.FieldByName('receta').AsString;
      SgIngredientes.ShowHint := True;
      SgIngredientes.Hint := 'Articulo : ' + id + chr(13) + 'Costo : ' +
        ult_precio + chr(13) + 'Iva : ' + Iva + chr(13) + 'Ila : ' + ila +
        chr(13) + 'Unidad Inv : ' + Q1.FieldByName('unid').AsString + chr(13) +
        'Utilizable : ' + FloatToStr(utilizable) + chr(13) + 'Unid. Compra : ' +
        ucompra + chr(13) + 'Unid. Receta : ' + ureceta;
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
      Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[2,
      SgIngredientes.Row], 0) * StrToFloatdef(SgIngredientes.Cells[3,
      SgIngredientes.Row], 0)]);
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
    PQueryADO(Q1, s, 'o', 'ID_LOCAL OC: WebService');
    IdLocal := Q1.FieldByName('id_local').AsString;
    NombreLocal := Q1.FieldByName('nombre').AsString;
    RutLocal := Q1.FieldByName('rut').AsString;

    KeyLocal := NumOrga(UpperCase(IdLocal + NombreLocal + RutLocal));

    WS_EstadoFactura := GetwebServicePortType();
    WS_EstadoFactura.RecibeEstadoFactura(IntToStr(KeyLocal),
      Txt_IdFacturaCentralizador.Text, IdLocal, '5');

    // enganchar la orden de compra
    s := 'select id_orden from factura where id_factura=' + txt_idfactura.Text;
    PQueryADO(ModuloBD.qSS, s, 'o', '');
    IdOrden := ModuloBD.qSS.FieldByName('id_orden').AsString;

    s := 'UPDATE orden set factura=''E'' where id_orden=' + IdOrden;
    PQueryADO(ModuloBD.qSS, s, 'e', '');

    // Eliminar la factura de las tablas: FACTURA ---> DETALLE_FACTURA
    s := 'delete from factura where id_factura = ' + txt_idfactura.Text;
    PQueryADO(Q1, s, 'e', 'Eliminando factura rechazada');

    s := 'delete from detalle_factura where id_factura = ' + txt_idfactura.Text;
    PQueryADO(Q1, s, 'e', 'Eliminando factura rechazada');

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
    FrmMFactura.qSS_QOrden.Close;
    FrmMFactura.qSS_QOrden.open;
    tipo := '';
    Qprov.Close;
    Qinserta.Close;
    Qartprov.Close;
    Qlee.Close;
    Qart.Close;
    Qlee1.Close;
    Qguarda.Close;
    NFactura.Close;
    Qinserta.Close;
    Qartprov1.Close;
    Qguarda1.Close;
  end;

end;

end.
