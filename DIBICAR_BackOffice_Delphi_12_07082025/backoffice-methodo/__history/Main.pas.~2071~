unit Main;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, Menus,
  StdCtrls, Dialogs, Buttons, Messages, ExtCtrls, ComCtrls, Db,
  DateUtils, DBCtrls, consts, shellapi, shared, ufrmmcd, Printers, uGuias, ufrmNuevaGuia,
  jpeg, XPMan, Encryp, ScktComp, QuickRpt, ufrmutilitarios, StrUtils, Variants,
  Vcl.Imaging.pngimage, UFrmAcepta, Data.Win.ADODB, Vcl.AppEvnts, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons, cxClasses,
  dxAlertWindow, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  System.ImageList, Vcl.ImgList, cxImageList, cxLocalization;

type
  TMainForm = class(TForm)
    SpeedPanel: TPanel;
    ExitBtn: TSpeedButton;
    QRCompositeReport1: TQRCompositeReport;
    ado: TDBImage;
    DataSource1: TDataSource;
    Timer1: TTimer;
    Image1: TImage;
    XPManifest1: TXPManifest;
    Encrip: TTomEncryption;
    MainMenu1: TMainMenu;
    BD1: TMenuItem;
    Artculos1: TMenuItem;
    Normales1: TMenuItem;
    ArticuloProductounoauno1: TMenuItem;
    PeriodicidaddeInventario1: TMenuItem;
    SubRecetas1: TMenuItem;
    Recetas1: TMenuItem;
    N4: TMenuItem;
    Proveedores1: TMenuItem;
    N2: TMenuItem;
    Unidades1: TMenuItem;
    Bodegas1: TMenuItem;
    GruposArtculos1: TMenuItem;
    MayorArtculo1: TMenuItem;
    GruposMayores1: TMenuItem;
    CentroIngreso1: TMenuItem;
    ClaseProductoCFG1: TMenuItem;
    ClaseProducto1: TMenuItem;
    FormasdePago1: TMenuItem;
    PeriodosdeAtencion1: TMenuItem;
    PerodosdeVenta1: TMenuItem;
    PuntajesyPremios1: TMenuItem;
    Puntajes1: TMenuItem;
    Premios1: TMenuItem;
    Razonesdeeliminacin1: TMenuItem;
    MantenedordeestadosenCocina1: TMenuItem;
    ModificadoresdeProductos1: TMenuItem;
    ConfiguraHoraSubidaDoctosElectrnicos1: TMenuItem;
    ConfSistema1: TMenuItem;
    Operadores1: TMenuItem;
    Perfiles1: TMenuItem;
    Operadores2: TMenuItem;
    Cocineros1: TMenuItem;
    N5: TMenuItem;
    Familias1: TMenuItem;
    frmProductoStock: TMenuItem;
    AsociacinCdigosdeBarra1: TMenuItem;
    AsociacionModificadores1: TMenuItem;
    MenuComidaChina1: TMenuItem;
    ConfiguraColoresalosProductos1: TMenuItem;
    N6: TMenuItem;
    Configuracin1: TMenuItem;
    ConfiguracinSalon1: TMenuItem;
    Datos1: TMenuItem;
    Factura: TMenuItem;
    Estndar1: TMenuItem;
    ArticulosFaltantes1: TMenuItem;
    GuaDespacho1: TMenuItem;
    ConOrdendeCompra1: TMenuItem;
    SinOrdendeCompra1: TMenuItem;
    Factura1: TMenuItem;
    Congua1: TMenuItem;
    Singua1: TMenuItem;
    ConOrdendeCompra2: TMenuItem;
    PagoFacturas1: TMenuItem;
    Cotizaciones1: TMenuItem;
    RegistrarImagenEgresos1: TMenuItem;
    N3: TMenuItem;
    Transferencias1: TMenuItem;
    ConsumoDirecto: TMenuItem;
    NotadeCrdito1: TMenuItem;
    NotadeDbito1: TMenuItem;
    AjusteBodega1: TMenuItem;
    Produccin1: TMenuItem;
    ConsumoInterno1: TMenuItem;
    N1: TMenuItem;
    NotasCrditoVenta1: TMenuItem;
    FacturacinGuasDespacho1: TMenuItem;
    NotadeCrditoGlosaLibre1: TMenuItem;
    NotadeDbitoGlosaLibre1: TMenuItem;
    N8: TMenuItem;
    ArtculosenStockCrtico1: TMenuItem;
    N9: TMenuItem;
    Arqueodecaja1: TMenuItem;
    Window1: TMenuItem;
    WindowCascadeItem: TMenuItem;
    WindowTileItem: TMenuItem;
    WindowArrangeItem: TMenuItem;
    WindowMinimizeItem: TMenuItem;
    Help1: TMenuItem;
    HelpAboutItem: TMenuItem;
    Ayuda1: TMenuItem;
    File1: TMenuItem;
    FileExitItem: TMenuItem;
    Descongelamiento1: TMenuItem;
    Etiquetaarticulosnormales1: TMenuItem;
    MonedasExtranjera: TMenuItem;
    A1: TMenuItem;
    N10: TMenuItem;
    NotadePedidoBodega1: TMenuItem;
    CentroEntrega1: TMenuItem;
    Clasificaciondecompra1: TMenuItem;
    ConfRazonesdeMerma1: TMenuItem;
    ransformacion1: TMenuItem;
    Ttransformacion: TTimer;
    OpenDialog1: TOpenDialog;
    Impresora1: TMenuItem;
    HorariosdeAperturayCierre1: TMenuItem;
    N7: TMenuItem;
    ConfiguracinPantallaVentaDirecta1: TMenuItem;
    DescuentosenEfectivo1: TMenuItem;
    MensajesTablet1: TMenuItem;
    ValidaPausa: TcxButton;
    VentaFutura1: TMenuItem;
    GrupoMayorFamilia1: TMenuItem;
    NotaCredtioVenta1: TMenuItem;
    ReferenciaSII1: TMenuItem;
    ValidoCloud: TcxButton;
    Image2: TImage;
    Txt_version: TEdit;
    CashDro1: TMenuItem;
    StockMinimoMaximo1: TMenuItem;
    AsocinCdigosBarra1: TMenuItem;
    GenerarCdigosdeBarra1: TMenuItem;
    ImpresionMultiple1: TMenuItem;
    Panel1: TPanel;
    tSSTable1: TADOTable;
    tSSRpt: TADOTable;
    tSSRptNREP: TIntegerField;
    tSSTable1ID_CONF: TAutoIncField;
    tSSTable1RUT: TWideStringField;
    tSSTable1NOMBRE: TWideStringField;
    tSSTable1DIRECCION: TWideStringField;
    tSSTable1TELEFONO: TWideStringField;
    tSSTable1FAX: TWideStringField;
    tSSTable1email: TWideStringField;
    tSSTable1LOGO: TBlobField;
    tSSTable1RUTCONTACTO: TWideStringField;
    tSSTable1CONTACTO: TWideStringField;
    tSSTable1TEL_CONTACTO: TWideStringField;
    tSSTable1OBSERVACION: TWideStringField;
    tSSTable1DIAFISCAL: TDateField;
    tSSTable1COMISION: TFloatField;
    tSSTable1ERROR: TWideStringField;
    tSSTable1IMP: TFloatField;
    tSSTable1PIE1: TWideStringField;
    tSSTable1PIE2: TWideStringField;
    tSSTable1PIE3: TWideStringField;
    tSSTable1PIE4: TWideStringField;
    tSSTable1PIE5: TWideStringField;
    tSSTable1PIE6: TWideStringField;
    tSSTable1PIE7: TWideStringField;
    tSSTable1PIE8: TWideStringField;
    tSSTable1PIE9: TWideStringField;
    tSSTable1PIE10: TWideStringField;
    tSSTable1CUENTACIERRE: TIntegerField;
    tSSTable1BD: TIntegerField;
    tSSTable1version: TIntegerField;
    tSSTable1codigo: TWideStringField;
    tSSTable1w: TIntegerField;
    tSSTable1costeo: TIntegerField;
    tSSTable1IVA: TFloatField;
    tSSTable1nservidor: TWideStringField;
    tSSTable1arqueo: TIntegerField;
    tSSTable1id_local: TIntegerField;
    tSSTable1glosa_convenio: TWideStringField;
    tSSTable1pie_adicional: TWideMemoField;
    tSSTable1FOLIO: TIntegerField;
    tSSTable1CIERRE_INICIADO: TIntegerField;
    tSSTable1cierre_turno: TIntegerField;
    tSSTable1cierre_diario: TIntegerField;
    tSSTable1PRECIERRE: TIntegerField;
    tSSTable1sincronizador: TIntegerField;
    tSSTable1NOMBRE_CLIENTE: TWideStringField;
    tSSTable1RUT_CLIENTE: TIntegerField;
    tSSTable1DV_CLIENTE: TWideStringField;
    tSSTable1VALOR_TIPO_CAMBIO: TFloatField;
    tSSTable1FOLIO_MONITOR: TIntegerField;
    tSSTable1COMUNA: TWideStringField;
    tSSTable1CIUDAD: TWideStringField;
    tSSTable1ACTIVIDAD_ECONOMICA: TWideStringField;
    tSSTable1ID_LOCAL_SII: TIntegerField;
    tSSTable1RUT_DOCTO_ELECTRONICO: TIntegerField;
    tSSTable1DV_DOCTO_ELECTRONICO: TWideStringField;
    tSSTable1NOMBRE_DOCTO_ELECTRONICO: TWideStringField;
    tSSTable1GIRO_DOCTO_ELECTRONICO: TWideStringField;
    tSSTable1CARPETA_DOCTO_ELECTRONICO: TWideStringField;
    tSSTable1OFICINA_SII_DOCTO_ELECTRONICO: TWideStringField;
    tSSTable1RESOLUCION_SII: TWideStringField;
    tSSTable1URL_CONSULTA_BOLETA: TWideStringField;
    tSSTable1URL_SERVICIO_SCOTIAPESOS: TWideStringField;
    tSSTable1CASA_MATRIZ_DTE: TWideStringField;
    tSSTable1CALLE_CASA_MATRIZ_DTE: TWideStringField;
    tSSTable1COMUNA_CASA_MATRIZ_DTE: TWideStringField;
    tSSTable1CIUDAD_CASA_MATRIZ_DTE: TWideStringField;
    tSSTable1URL_FACTURACION_ACEPTA: TWideStringField;
    tSSTable1URL_ECOMMERCE: TWideStringField;
    tSSTable1URL_SERVIDOR_IMPRESION: TWideStringField;
    tSSTable1PUERTO_SERVIDOR_IMPRESION: TWideStringField;
    tSSTable1URL_SERVIDOR_SUBE_CLOUD: TWideStringField;
    tSSTable1tiempo_alert_1: TIntegerField;
    tSSTable1tiempo_alert_2: TIntegerField;
    tSSTable1tiempo_alert_3: TIntegerField;
    tSSTable1SUBE_COSTOS_STOCK: TIntegerField;
    tSSTable1COMUNA_LOCAL: TWideStringField;
    tSSTable1CIUDAD_LOCAL: TWideStringField;
    tSSTable1CODIGO_VERSION: TWideStringField;
    tSSTable1RUTA_TRANSFORMACION: TWideStringField;
    tSSTable1VERSION_MINIMA_TABLET: TWideStringField;
    tSSTable1VERSION_ACTUAL_TABLET: TWideStringField;
    tSSTable1ESTADO_CLIENTE_PAGO: TIntegerField;
    tSSTable1FBH_ID: TIntegerField;
    tSSTable1id_cloud: TWideStringField;
    tSSTable1v_servicios_bajada: TWideStringField;
    tSSTable1v_servicios_subida: TWideStringField;
    tSSTable1url_onepay: TWideStringField;
    tSSTable1URL_SERVIDOR_BAJA_CLOUD: TWideStringField;
    tSSTable1estado_sincronizacion: TIntegerField;
    tSSTable1ultima_sincronizacion: TDateTimeField;
    tSSTable1CONEX_CLOUD: TIntegerField;
    tSSTable1URL_SERVIDOR_WS: TWideStringField;
    tSSTable1CIERREDIAFISCAL: TDateField;
    tSSTable1KEY_AUTORIZACION_TBK: TWideStringField;
    tSSTable1URL_POS_TBK: TWideStringField;
    tSSTable1CAMPO_DOCUMENTO_MAQUIPAN: TWideStringField;
    tSSTable1CAMPO_DOCUMENTO_TRANSBANK: TWideStringField;
    tSSTable1SUBIDA_CLOUD: TIntegerField;
    tSSTable1ZONA_HORARIA: TWideStringField;
    tSSTable1URL_TIMEZONE_API: TWideStringField;
    tSSTable1DIFERENCIA_MIN_WAR: TIntegerField;
    tSSTable1DIFERENCIA_MIN_APK: TIntegerField;
    tSSTable1URL_CENTRAL: TWideStringField;
    tSSTable1URL_SERVICIO_IMPRESION: TStringField;
    tSSTable1URL_API_FUNCIONARIOS_PDV: TStringField;
    tSSTable1ID_COMISION: TStringField;
    tSSTable1API_KEY_FUNCIONARIOS: TStringField;
    ApplicationEvents1: TApplicationEvents;
    ipoCarta1: TMenuItem;
    Clientes1: TMenuItem;
    a2: TMenuItem;
    CargaClientes1: TMenuItem;
    CentroGasto1: TMenuItem;
    AsistenciaFuncionarios1: TMenuItem;
    RecetasNP1: TMenuItem;
    qryeventos: TADOQuery;
    RebajesporImpresora1: TMenuItem;
    BoletaCompra1: TMenuItem;
    NombrePDVporCentroIngreso1: TMenuItem;
    ComparacionOCvsFacturasGuias1: TMenuItem;
    ExportarLibrodeComprasaTXT1: TMenuItem;
    Manuales1: TMenuItem;
    CambiarEstadodeRanchosPagados1: TMenuItem;
    RazonesAjustebodega1: TMenuItem;
    CambiarEstadodePorFacturar1: TMenuItem;
    Exentas1: TMenuItem;
    Label1: TLabel;
    BodegasPerimetrales1: TMenuItem;
    ConfiguaciondeMargen1: TMenuItem;
    AlertMargen: TdxAlertWindowManager;
    ilMedium: TcxImageList;
    AlertEventosAbiertos: TdxAlertWindowManager;
    QAlarms: TADOQuery;
    ADOQuery1: TADOQuery;
    AlertStockCritico: TdxAlertWindowManager;
    AlertNotaPedido: TdxAlertWindowManager;
    AlertNotaAjuste: TdxAlertWindowManager;
    AlertFrmVencimientoProductos: TdxAlertWindowManager;
    AlertFactura: TdxAlertWindowManager;
    AlertProductoSinReceta: TdxAlertWindowManager;
    AlertProduccion: TdxAlertWindowManager;
    cxLocalizer1: TcxLocalizer;
    procedure FormCreate(Sender: TObject);
    procedure FileNewItemClick(Sender: TObject);
    procedure WindowCascadeItemClick(Sender: TObject);
    procedure WindowTileItemClick(Sender: TObject);
    procedure WindowArrangeItemClick(Sender: TObject);
    procedure FileCloseItemClick(Sender: TObject);
    procedure FileExitItemClick(Sender: TObject);
    procedure FileSaveItemClick(Sender: TObject);
    procedure FileSaveAsItemClick(Sender: TObject);
    procedure CutItemClick(Sender: TObject);
    procedure CopyItemClick(Sender: TObject);
    procedure PasteItemClick(Sender: TObject);
    procedure WindowMinimizeItemClick(Sender: TObject);
    procedure HelpAboutItemClick(Sender: TObject);
    procedure Perfiles1Click(Sender: TObject);
    procedure Recetas1Click(Sender: TObject);
    procedure Unidades1Click(Sender: TObject);
    procedure GruposArtculos1Click(Sender: TObject);
    procedure Bodegas1Click(Sender: TObject);
    procedure Transferencias1Click(Sender: TObject);
    procedure SubRecetas1Click(Sender: TObject);
    procedure Proveedores1Click(Sender: TObject);
    procedure Operadores2Click(Sender: TObject);
    procedure ArticulosFaltantes1Click(Sender: TObject);
    procedure Estndar1Click(Sender: TObject);
    procedure Congua1Click(Sender: TObject);
    procedure Singua1Click(Sender: TObject);
    procedure Cotizaciones1Click(Sender: TObject);
    procedure Configuracin1Click(Sender: TObject);
    procedure ConfSistema1Click(Sender: TObject);
    procedure GruposMayores1Click(Sender: TObject);
    procedure Familias1Click(Sender: TObject);
    procedure CentroIngreso1Click(Sender: TObject);
    procedure ClaseProductoCFG1Click(Sender: TObject);
    procedure ClaseProducto1Click(Sender: TObject);
    procedure PeriodosdeAtencion1Click(Sender: TObject);
    procedure FormasdePago1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Ayuda1Click(Sender: TObject);
    procedure PagoFacturas1Click(Sender: TObject);
    procedure MayorArtculo1Click(Sender: TObject);
    procedure ConsumoDirectoClick(Sender: TObject);
    procedure NotadeCrdito1Click(Sender: TObject);
    procedure NotadeDbito1Click(Sender: TObject);
    procedure AjusteBodega1Click(Sender: TObject);
    procedure SinOrdendeCompra1Click(Sender: TObject);
    procedure ConOrdendeCompra1Click(Sender: TObject);
    procedure PerodosdeVenta1Click(Sender: TObject);
    procedure frmProductoStockClick(Sender: TObject);
    procedure Produccin1Click(Sender: TObject);
    procedure Razonesdeeliminacin1Click(Sender: TObject);
    procedure NotasCrditoVenta1Click(Sender: TObject);
    procedure FacturacinGuasDespacho1Click(Sender: TObject);
    procedure NotadeCrditoGlosaLibre1Click(Sender: TObject);
    procedure NotadeDbitoGlosaLibre1Click(Sender: TObject);
    procedure ConOrdendeCompra2Click(Sender: TObject);
    procedure ConfRazonesdeMerma1Click(Sender: TObject);
    procedure MantenedordeHorariodeCierre1Click(Sender: TObject);
    procedure Arqueodecaja1Click(Sender: TObject);
    procedure ArtculosenStockCrtico1Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure MantenedordeestadosenCocina1Click(Sender: TObject);
    procedure Normales1Click(Sender: TObject);
    procedure ArticuloProductounoauno1Click(Sender: TObject);
    procedure ModificadoresdeProductos1Click(Sender: TObject);
    procedure AsociacionModificadores1Click(Sender: TObject);
    procedure MenuComidaChina1Click(Sender: TObject);
    procedure ConfiguracinSalon1Click(Sender: TObject);
    procedure PeriodicidaddeInventario1Click(Sender: TObject);
    procedure ConfiguraHoraSubidaDoctosElectrnicos1Click(Sender: TObject);
    procedure ConsumoInterno1Click(Sender: TObject);
    procedure ConfiguraColoresalosProductos1Click(Sender: TObject);
    procedure Cocineros1Click(Sender: TObject);
    procedure RegistrarImagenEgresos1Click(Sender: TObject);
    procedure Descongelamiento1Click(Sender: TObject);
    procedure Etiquetaarticulosnormales1Click(Sender: TObject);
    procedure MonedasExtranjeraClick(Sender: TObject);
    procedure A1Click(Sender: TObject);
    procedure NotadePedidoBodega1Click(Sender: TObject);
    procedure CentroEntrega1Click(Sender: TObject);
    procedure Clasificaciondecompra1Click(Sender: TObject);
    procedure Merma1Click(Sender: TObject);
    procedure TtransformacionTimer(Sender: TObject);
    procedure ransformacion1Click(Sender: TObject);
    procedure Impresora1Click(Sender: TObject);
    procedure PausaInventario1Click(Sender: TObject);
    procedure TpausaTimer(Sender: TObject);
    procedure HorariosdeAperturayCierre1Click(Sender: TObject);
    procedure ConfiguracinPantallaVentaDirecta1Click(Sender: TObject);
    procedure DescuentosenEfectivo1Click(Sender: TObject);
    procedure MensajesTablet1Click(Sender: TObject);
    procedure ValidaPausaClick(Sender: TObject);
    procedure GuaDespacho1Click(Sender: TObject);
    procedure Factura1Click(Sender: TObject);
    procedure Artculos1Click(Sender: TObject);
    procedure FacturaClick(Sender: TObject);
    procedure VentaFutura1Click(Sender: TObject);
    procedure ReferenciaSII1Click(Sender: TObject);
    procedure ValidoCloudClick(Sender: TObject);
    procedure Image2Click(Sender: TObject);
    procedure CashDro1Click(Sender: TObject);
    procedure StockMinimoMaximo1Click(Sender: TObject);
    procedure AsocinCdigosBarra1Click(Sender: TObject);
    procedure GenerarCdigosdeBarra1Click(Sender: TObject);
    procedure ImpresionMultiple1Click(Sender: TObject);
    procedure ApplicationEvents1Exception(Sender: TObject; E: Exception);
    procedure ipoCarta1Click(Sender: TObject);
    procedure a2Click(Sender: TObject);
    procedure CargaClientes1Click(Sender: TObject);
    procedure GrupoMayorFamilia1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CentroGasto1Click(Sender: TObject);
    procedure AsistenciaFuncionarios1Click(Sender: TObject);
    procedure RecetasNP1Click(Sender: TObject);
    procedure RebajesporImpresora1Click(Sender: TObject);
    procedure BoletaCompra1Click(Sender: TObject);
    procedure NombrePDVporCentroIngreso1Click(Sender: TObject);
    procedure ComparacionOCvsFacturasGuias1Click(Sender: TObject);
    procedure ExportarLibrodeComprasaTXT1Click(Sender: TObject);
    procedure Manuales1Click(Sender: TObject);
    procedure CambiarEstadodeRanchosPagados1Click(Sender: TObject);
    procedure NotaCredtioVenta1Click(Sender: TObject);
    procedure RazonesAjustebodega1Click(Sender: TObject);
    procedure CambiarEstadodePorFacturar1Click(Sender: TObject);
    procedure Exentas1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure BodegasPerimetrales1Click(Sender: TObject);
    procedure ConfiguaciondeMargen1Click(Sender: TObject);
    procedure AlertMargenButtonClick(Sender: TObject;
      AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);
    procedure AlertEventosAbiertosButtonClick(Sender: TObject;
      AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);
    procedure AlertStockCriticoButtonClick(Sender: TObject;
      AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);
    procedure AlertNotaPedidoButtonClick(Sender: TObject;
      AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);
    procedure AlertNotaAjusteButtonClick(Sender: TObject;
      AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);
    procedure AlertFrmVencimientoProductosButtonClick(Sender: TObject;
      AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);
    procedure AlertFacturaButtonClick(Sender: TObject;
      AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);
    procedure AlertProductoSinRecetaButtonClick(Sender: TObject;
      AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);
    procedure AlertProduccionButtonClick(Sender: TObject;
      AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);

  private
    { Private declarations }
    procedure CreateMDIChild(const Name: string);
    procedure ShowHint(Sender: TObject);

  public
    { Public declarations }

    AAlertWindow: TdxAlertWindow;

    login: string;

    function alertamargenes:boolean;

  end;

var
  MainForm: TMainForm;

  // estas variables se usan para indicar si la forma se esta mostrando o no. La propiedad visible de las formas a veces funciona mal. comprobado.

  _FrmGuias: boolean;
  LineNumber: Integer;
  _FrmNuevaGuia: boolean;
  _FrmNotaajuste: boolean;
  _FrmConsumoDirecto: boolean;
  _FormProd: boolean;
  _FormAGProductos: boolean;
  _FrmERecetas: boolean;
  _FrmRecetas: boolean;
  _FrmESubRecetas: boolean;
  _FrmSubRecetas: boolean;
  _FrmnFacturaSG: boolean;
  _FrmnBoletaCompra: boolean;
  _FormArticulo1: boolean;
  _FrmFacturaExenta: boolean;
  _FrmRecetaNP: boolean;

  AlertaPosicion : integer = 0;
  Calculo_receta, DIFERENCIA_MERMA: boolean;

implementation

uses ChildWin, About, UFrmPrefil, UFrmIngArt,
  UReceta, UFrmMrecetas, UFrmMArticulos, UFrmMFacturas, UFrmUnid,
  DmBD, UFrmMensaje, UFrmSubRecetas, UFrmMSubRecetas,
  UFrmMProv, UFormOrdencompra, UFormMGuia, UFrmMFactura,
  UFrmOperadores, UFormOrdencompra1,
  UFormMCotizacion, UFormMConfigPantalla,
  UFrmMUnidades, UFrmMPerfil, UFrmMOperador,
  UFrmMGrupoMay, UFrmMGrupoArt, UFrmMBodega, UFormMFamilia, UFrmRegistro,
  UfrmBCentroIngreso, UfrmCentroIngreso,
  UFrmMCentroIngreso, UFrmBClase_Producto, UFrmMClase_Producto,
  UFrmClase_Producto,
  UFrmClase_Producto_cfg, UFrmMClase_Producto_cfg, UFrmBClase_Producto_cfg,
  UFrmEPeriodoAtencion, UFrmMPeriodoAtencion, UfrmmFormapago,
  UfrmFormapago, UFrmLogin,
  UFormPrintHarticulo, UFormprintHProv, UFrmMTransferencias, UFrmRegistra,
  UFrmMConfigPantalla, UfrmFactProv, UFrmGMayorArt, UFrmConsumodirecto,
  UFrmNotaAjuste, UFrmMNotaAjuste, frmMGuiasSinOrden, UFrmMPeriodoVenta,
  UConfProductosLineaStock, Unit1,
  UProductosAsociados, URazones, uEmiteNotaCredito, uFacturaGuias,
  UProduccionArticulos, UnotacreditoGL_main, UnotadebitoGL_main,
  UFormMermas, UfrmHoraCierre, UFrmAyuda, UFrmMArqueoCaja,
  UFrmRptArticulosStockCritico, UFrmAlarmaStockCritico,
  UFrmMantCocina, UfrmModificadores, UfrmProductoModificador,
  UFrmAdminComidaChina, UFrmMenuComidaChina, UFormMConfigSalon,
  UFrmPeriodicidadArticulos, UFrmAlertaFactura, UFrmMinventarioParcial,
  Frm_Config, UFrmConsumoInterno, UFrmMantVisualizador, frm_agrega,
  UFrmMenuRegEgresos, FrmEcongelados, UFrmVencimientoProductos, FrmEtiquetado,
  UFrmMMonedaExtranjera, UFrmNotaPedidoBodega, Registry, UfrmCentroEntrega,
  UFrmclasificacionCompra, AlertaNotaPedido, AlertaProductoSinReceta,
  UFrmconfImpresoras, FrmPausaInventario, FrmAlertaInvPausado,
  UfrmMantenedorPantallaVentaDirecta,
  FrmMantenerDescuentoCash, UFrmVentaFutura, UfrmRptVentaFutura,
  UFrmReferenciaSii, UFrmCashDro, UFrmMantenedorStock,
  FrmMensajesTablet, UFrmAlertaProduccion, UFrmGeneraCodigo,
  UFrmImpresionMasivaCodigo, UFrmMTipoCarta, UadminClientes_v2, FrmCargaCliente,
  UfrmCentroGasto, UFrmMAsistenciaFunciopas, FrmCargaCliente1,
  UFrmMRanchosDiarios, URecetasNotaPed, UFrmAlarmaEventosAbiertos,
  UFrmMRebajesImpre, UFrmMBoletaCompra, UFrmMPDVCIngre, UfrmComparaOCvsFact,
  UComprasVentas, UFrmMCambiaEstadoRanchosPag, UFrmMAnulaVtaDiasAnt,
  UFrmMRazonesajustebodega, AlertaNotaAjuste, UFrmCambiaXFacturar, UFrmFacturaExenta,
  UFrmBodegaPerimetral, UFormMConfMargenes, UFormAlertaBajoMargen,
  UfrmRptEventosPend,UFrmRptStockCritico,Ufrmrptproductosvencidos, RptProductoSinReceta,
  UFrmAlertaProdSinReceta, UFrmAlertaProdVencimiento;

{$R *.DFM}


procedure OnAssert(const Message, Filename: string; LineNumber: Integer;
  ErrorAddr: Pointer);
begin
  ShowMessage(Format('Assert in file "%s" at line %d.',
    [Filename, LineNumber]));
end;

function GetFileVersion(exeName: string): string;
const
  c_StringInfo = 'StringFileInfo\040904E4\FileVersion';
var
  n, Len: cardinal;
  Buf, Value: PChar;
begin
  Result := '';
  n := GetFileVersionInfoSize(PChar(exeName), n);
  if n > 0 then
  begin
    Buf := AllocMem(n);
    try
      GetFileVersionInfo(PChar(exeName), 0, n, Buf);
      if VerQueryValue(Buf, PChar(c_StringInfo), Pointer(Value), Len) then
      begin
        Result := Trim(Value);
      end;
    finally
      FreeMem(Buf, n);
    end;
  end;
end;


procedure TMainForm.FormClose(Sender: TObject; var Action: TCloseAction);
var

   s : string;

begin

   //variable ID_NOTAPEDIDO
   if ID_NOTAPEDIDO_EXCEPTION <> '' then begin

      s := 'update nota_pedido set nota_abierta=0 where id_pedido=' + ID_NOTAPEDIDO_EXCEPTION;
      ModuloBD.qSS_ExcepNP.close;
      ModuloBD.qSS_ExcepNP.SQL.Add(s);
      ModuloBD.qSS_ExcepNP.ExecSQL;

   end;

end;

procedure TMainForm.FormCreate(Sender: TObject);
var

  sdecimal, Sthousand, sMonTh, sMonDe, NombreLog: String;
  flag: boolean;
  Info: TShellExecuteInfo;
  Sem: THandle;
  nombre_programa: PChar;
  s, Path: string;
  ProgramName: String;
  json: TextFile;

begin

   s := 'select nombre_pc from versiones_modulos where UPPER(nombre_pc)='''+uppercase(NombrePC)+'''';
   PQueryADO(ModuloBD.qSS_Query, s, 'o', '');

   if ModuloBD.qSS_Query.RecordCount = 1 then begin

      s := 'Update versiones_modulos set subida_cloud=0, backoffice='''+Trim(Txt_version.Text)+''' '
          +'Where nombre_pc=''' + uppercase(NombrePC) + ''' ';

      PQueryADO(ModuloBD.qSS_Query, s, 'e', '');

   end
   else begin


      s := 'insert into versiones_modulos (nombre_pc,backoffice) '
         + 'values ('
         + '''' + uppercase(NombrePC) + ''','
         + '''' + Trim(Txt_version.Text) + ''')';

      PQueryADO(ModuloBD.qSS_Query, s, 'e', '');

   end;

   NombreLog := ExtractFilePath(ParamStr(0)) + 'CambioConfRegional.txt';

   AssignFile(json, NombreLog);
      {$I-}
   append(json);
      {$I+}

   if   IOResult <> 0
   then Rewrite(json);

   Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) + ' Cambio Conf Regional');

   with TRegistry.Create do

   try

      RootKey := HKEY_CURRENT_USER;

      if   not OpenKey('\Control Panel\International', False)
      then raise Exception.Create('Error leyendo el registro');

      WriteString('sDecimal', '.'); // Numero simbolo decimal
      WriteString('sThousand', ','); // Numero simbolo miles
      WriteString('sCurrency', '$');
      WriteString('iCurrDigits', '2');
      WriteString('iDigits', '2');
      WriteString('sMonThousandSep', '.'); // Moneda simbolo separacion de miles
      WriteString('sMonDecimalSep', ','); // Moneda simbolo separacion decimales
      WriteString('sList', ';');

      sdecimal  := ReadString('sDecimal');
      Sthousand := ReadString('sThousand');
      sMonTh    := ReadString('sMonThousandSep');
      sMonDe    := ReadString('sMonDecimalSep');

      Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) + ' Fin Actualizo Conf Regional');

   finally

      CloseKey;
      Free;

   end;

   Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) + ' Fin Conf Regional');
   CloseFile(json);

   nombre_programa := PChar(ExtractFileName(Application.exeName));

   Sem := CreateSemaphore(nil, 0, 1, nombre_programa);

   if (Sem <> 0) and (GetLastError = ERROR_ALREADY_EXISTS) then begin

      CloseHandle(Sem);
      ShowMessage('Este programa ya se está ejecutando...');
      Halt;

   end;

   Path := ExtractFilePath(ParamStr(0));

   formatsettings.ShortDateFormat := 'yyyy-mm-dd';
   Application.OnHint := ShowHint;
   //Screen.OnActiveFormChange := UpdateMenuItems;
   formatsettings.THOUSANDSEPARATOR := ',';
   formatsettings.DecimalSeparator  := '.';

   SetFormats;

   SetParametros;

   if TIPO_EASYPOS = 'LITE EDITION' then begin

      MainMenu1.Items[0].Items[0].Visible := False;
      MainMenu1.Items[0].Items[1].Visible := False;
      MainMenu1.Items[0].Items[2].Visible := False;
      MainMenu1.Items[0].Items[3].Visible := False;
      MainMenu1.Items[0].Items[4].Visible := False;
      MainMenu1.Items[0].Items[5].Visible := False;
      MainMenu1.Items[0].Items[6].Visible := False;
      MainMenu1.Items[0].Items[7].Visible := False;
      MainMenu1.Items[0].Items[8].Visible := False;
      MainMenu1.Items[0].Items[9].Visible := False;
      MainMenu1.Items[0].Items[10].Visible := False;
      MainMenu1.Items[0].Items[19].Visible := False;

      MainMenu1.Items[2].Items[0].Visible := False;
      MainMenu1.Items[2].Items[1].Visible := False;
      MainMenu1.Items[2].Items[2].Visible := False;
      MainMenu1.Items[2].Items[3].Visible := False;
      MainMenu1.Items[2].Items[4].Visible := False;
      MainMenu1.Items[2].Items[5].Visible := False;
      MainMenu1.Items[2].Items[6].Visible := False;
      MainMenu1.Items[2].Items[7].Visible := False;
      MainMenu1.Items[2].Items[8].Visible := False;
      MainMenu1.Items[2].Items[9].Visible := False;
      MainMenu1.Items[2].Items[10].Visible := False;
      MainMenu1.Items[2].Items[11].Visible := False;
      MainMenu1.Items[2].Items[12].Visible := False;
      MainMenu1.Items[2].Items[18].Visible := False;

      MUESTRA_ALARMA := False;
      MUESTRA_ALARMA_VENCIMIENTO := False;
      MUESTRA_ALARMA_EVENTOS := False;

   end
   else begin

      MUESTRA_ALARMA := True;
      MUESTRA_ALARMA_VENCIMIENTO := True;
      MUESTRA_ALARMA_EVENTOS := True;

      MUESTRA_ALARMA_MARGENES:=True;

   end;

   BodegasPerimetrales1.Enabled:=True;

   if   not(ARQUEO_CAJA)
   then MainMenu1.Items[2].Items[20].Visible := False;

   s := 'select valor from parametro where codigo=100';
   PQueryADO(ModuloBD.qSS_Query, s, 'o', '');

   if   ModuloBD.qSS_Query.FieldByName('valor').AsInteger = 1
   then DESHABILITA_OPERADOR := True
   else DESHABILITA_OPERADOR := False;

   s := 'select valor from parametro where codigo=250';
   PQueryADO(ModuloBD.qSS_Query, s, 'o', '');

   if   ModuloBD.qSS_Query.FieldByName('valor').AsInteger = 1
   then NombrePDVporCentroIngreso1.Visible := True
   else NombrePDVporCentroIngreso1.Visible := False;

   s := 'select valor from parametro where codigo=177';
   PQueryADO(ModuloBD.qSS_Query, s, 'o', '');

   if   ModuloBD.qSS_Query.FieldByName('valor').AsInteger = 1
   then CREA_OPERADOR_NIVEL := True
   else CREA_OPERADOR_NIVEL := False;

   s := 'select valor from parametro where codigo=115';
   PQueryADO(ModuloBD.qSS_Query, s, 'o', '');

   if   ModuloBD.qSS_Query.FieldByName('valor').AsInteger = 1
   then USA_MULTIUSUARIO := True
   else USA_MULTIUSUARIO := False;

   s := 'select valor from parametro where codigo=222';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 222:USA_FOLIADOR_AUTOMATICO');

   if   ModuloBD.qSS.FieldByName('valor').AsInteger = 1
   then USA_FOLIADOR_AUTOMATICO := True
   else USA_FOLIADOR_AUTOMATICO := False;

   s := 'select valor from parametro where codigo=234';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 234: USA SUB RECETA');

   if   ModuloBD.qSS.FieldByName('valor').AsInteger = 1
   then HABILITA_SUBRECETAS := True
   else HABILITA_SUBRECETAS := False;

   if   HABILITA_SUBRECETAS
   then SubRecetas1.Visible := True
   else SubRecetas1.Visible := False;

   s := 'select valor from parametro where codigo=236';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 236: USA UNID COMPRA PRODUCCIÓN');

   if   ModuloBD.qSS.FieldByName('valor').AsInteger = 1
   then USA_COMPRA_PRODUCCION := True
   else USA_COMPRA_PRODUCCION := False;

   s := 'select validado from conf_correo';
   PQueryADO(ModuloBD.qSS_Query, s, 'o', '');

   if   ModuloBD.qSS_Query.FieldByName('validado').AsInteger = 1
   then VALIDADO := True
   else VALIDADO := False;

   s := 'update conf_sistema set costeo=2';
   ModuloBD.qSS_Qtransformacion.Close;
   ModuloBD.qSS_Qtransformacion.SQL.Clear;
   ModuloBD.qSS_Qtransformacion.SQL.add(s);
   ModuloBD.qSS_Qtransformacion.ExecSQL;

   // variables que indican si la ventana esta cerrada. Usadas por form articulos
   _FrmGuias := False;
   _FrmNuevaGuia := False;
   _FrmNotaajuste := False;
   _FrmConsumoDirecto := False;
   _FormProd := False;
   _FormAGProductos := False;
   _FrmERecetas := False;
   _FrmRecetas := False;
   _FrmESubRecetas := False;
   _FrmSubRecetas := False;
   _FrmnFacturaSG := False;
   _FrmFacturaExenta:=False;

   _FormArticulo1 := False;

   s := 'select valor from parametro where codigo=101';
   ModuloBD.qSS_Query.Close;
   ModuloBD.qSS_Query.SQL.Clear;
   ModuloBD.qSS_Query.SQL.add(s);
   ModuloBD.qSS_Query.Open;

   if   ModuloBD.qSS_Query.FieldByName('valor').AsInteger = 1
   then USA_CENTRO_COSTO_FAMILIA := True
   else USA_CENTRO_COSTO_FAMILIA := False;

   s := 'select valor from parametro where codigo=80';
   ModuloBD.qSS_Query.Close;
   ModuloBD.qSS_Query.SQL.Clear;
   ModuloBD.qSS_Query.SQL.add(s);
   ModuloBD.qSS_Query.Open;

   if   ModuloBD.qSS_Query.FieldByName('valor').AsInteger = 1
   then USA_MONITOR_COCINA := True
   else begin

      USA_MONITOR_COCINA := False;

      MainMenu1.Items[0].Items[21].Visible := False;
      MainMenu1.Items[0].Items[22].Visible := False;

   end;

   s := 'select valor from parametro where codigo=120';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 120:USA_FACTURA_ELECTRONICA');

   if ModuloBD.qSS.FieldByName('valor').AsInteger = 1 then begin

      USA_FACTURA_ELECTRONICA := True;
      s := 'select CARPETA_DOCTO_ELECTRONICO, resolucion_sii from conf_sistema';
      PQueryADO(ModuloBD.qSS, s, 'o', '');

      CARPETA_DOCTO_ELECTRONICO := ModuloBD.qSS.FieldByName('CARPETA_DOCTO_ELECTRONICO').AsString;
      CARPETA_DOCTO_ELECTRONICO := StringReplace(CARPETA_DOCTO_ELECTRONICO, '&', '\', [rfReplaceAll]);
      RESOLUCION_SII := ModuloBD.qSS.FieldByName('resolucion_sii').AsString;

   end
   else USA_FACTURA_ELECTRONICA := False;

   s := 'select valor, valor_str from parametro where codigo=121';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 121:USA_GUIA_ELECTRONICA');

   if ModuloBD.qSS.FieldByName('valor').AsInteger = 1 then begin

      USA_GUIA_ELECTRONICA := True;
      FACTURADOR_ELECTRONICO := ModuloBD.qSS.FieldByName('valor_str').AsInteger;

      s := 'select CARPETA_DOCTO_ELECTRONICO, resolucion_sii from conf_sistema';
      PQueryADO(ModuloBD.qSS, s, 'o', '');

      CARPETA_DOCTO_ELECTRONICO := ModuloBD.qSS.FieldByName('CARPETA_DOCTO_ELECTRONICO').AsString;
      CARPETA_DOCTO_ELECTRONICO := StringReplace(CARPETA_DOCTO_ELECTRONICO, '&', '\', [rfReplaceAll]);
      RESOLUCION_SII := ModuloBD.qSS.FieldByName('resolucion_sii').AsString;

   end
   else USA_GUIA_ELECTRONICA := False;

   s := 'select url_facturacion_acepta from conf_sistema';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   URL_FACTURADOR_ACEPTA := ModuloBD.qSS.FieldByName('url_facturacion_acepta').AsString;

   if (FACTURADOR_ELECTRONICO = 2) and (URL_FACTURADOR_ACEPTA = '') then begin

      ShowMessage('ERROR: Falta la URL del servidor de Facturación Electrónica de ACEPTA!');
      Exit;

   end;

   s := 'select valor from parametro where codigo=136';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 137:USA_VISUALIZADOR_COMANDAS');

   if   ModuloBD.qSS.FieldByName('valor').AsInteger = 1
   then USA_VISUALIZADOR_COMANDAS := True
   else begin

      USA_VISUALIZADOR_COMANDAS := False;

      MainMenu1.Items[1].Items[2].Visible := False;
      MainMenu1.Items[1].Items[9].Visible := False;
      MainMenu1.Items[2].Items[5].Visible := False;

   end;

   s := 'select valor from parametro where codigo=141';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 141:USA_ACCESORIOS_DELY');

   if   ModuloBD.qSS.FieldByName('valor').AsInteger = 1
   then USA_ACCESORIOS_DELY := True
   else USA_ACCESORIOS_DELY := False;

   s := 'select valor from parametro where codigo=167';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 167:USA_PROPINA_COMPANIA');

   if   ModuloBD.qSS.FieldByName('valor').AsInteger = 1
   then USA_PROPINA_COMPANIA := True
   else USA_PROPINA_COMPANIA := False;

   s := 'select valor from parametro where codigo=176';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 176:USA_COVER_CLUB_CHOCOLATE');

   if   ModuloBD.qSS.FieldByName('valor').AsInteger = 1
   then USA_COVER_CLUB_CHOCOLATE := True
   else USA_COVER_CLUB_CHOCOLATE := False;

   s := 'select valor from parametro where codigo=186';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 186:USA_TABLET');

   if   ModuloBD.qSS.FieldByName('valor').AsInteger = 1
   then USA_TABLET := True
   else USA_TABLET := False;

   s := 'select valor from parametro where codigo=188';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 188:USA_CENTRO_REBAJE');

   if   ModuloBD.qSS.FieldByName('valor').AsInteger = 1
   then USA_CENTRO_REBAJE := True
   else USA_CENTRO_REBAJE := False;

   s := 'select valor from parametro where codigo=191';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 191:USA_FLETE');

   if   ModuloBD.qSS.FieldByName('valor').AsInteger = 1
   then USA_FLETE := True
   else USA_FLETE := False;

   s := 'select valor from parametro where codigo=217';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 217:USA_PAUSA');

   if   ModuloBD.qSS.FieldByName('valor').AsInteger = 1
   then USA_PAUSA_INVENTARIO := True
   else USA_PAUSA_INVENTARIO := False;

   habilita_campos := 'update sesiones_abiertas set campo5=''0'',campo6=''0'',campo7=''0'',campo8=''0'',campo9=''0'',campo10=''0'''
                    + ',campo11=''0'',campo12=''0'',campo13=''0'',campo14=''0''';

   deshabilita_campos := 'update sesiones_abiertas set campo5=''1'',campo6=''1'',campo7=''1'',campo8=''1'',campo9=''1'',campo10=''1'''
                       + ',campo11=''1'',campo12=''1'',campo13=''1'',campo14=''1''';

   s := 'select valor,valor_str from parametro where codigo=170';
   ModuloBD.qSS_Query.Close;
   ModuloBD.qSS_Query.SQL.Clear;
   ModuloBD.qSS_Query.SQL.add(s);
   ModuloBD.qSS_Query.Open;

   if ModuloBD.qSS_Query.FieldByName('valor').AsInteger = 1 then begin

      USA_WS_SOFTLAND := True;
      URL_WS_SOFTLAND := ModuloBD.qSS_Query.FieldByName('valor_str').AsString;
      Softland_factura_compra := '05';
      Softland_moneda_id := '01';
      Softland_tipo_doc := '01';
      Softland_cuenta_recargo := '3-1-02-000019';
      Softland_cuenta_factura := '2-1-02-000005';
      Softland_cuenta_iva := '2-1-02-000001';

   end
   else USA_WS_SOFTLAND := False;

   if HABILITA_INVENTARIO = False then begin

      Datos1.Visible := False;
      Artculos1.Visible := False;
      SubRecetas1.Visible := False;
      Recetas1.Visible := False;
      Proveedores1.Visible := False;
      Unidades1.Visible := False;
      Bodegas1.Visible := False;
      GruposArtculos1.Visible := False;
      MayorArtculo1.Visible := False;
      Clasificaciondecompra1.Visible := False;
      ConfRazonesdeMerma1.Visible := False;
      //ConfiguracinRazonesdeMerma1.Visible := False;

   end;

   USA_RECALCULO_COSTO := True;

  s := 'select id_comision from conf_sistema';

  ModuloBD.qSS_Query.Close;
  ModuloBD.qSS_Query.SQL.Clear;
  ModuloBD.qSS_Query.SQL.add(s);
  ModuloBD.qSS_Query.Open;

  // variable global para el centralizado. 04/09/2024

  ID_COMISION_CENTRALIZADO := ModuloBD.qSS_Query.FieldByName('id_comision').AsString;

  // Localizer
  cxLocalizer1.LoadFromFile(ExtractFilePath(ParamStr(0)) + 'MethodoLocalizer.ini');

  cxLocalizer1.Locale := 22538;

  cxLocalizer1.Active := True;


end;

procedure TMainForm.FormDestroy(Sender: TObject);
begin
   Screen.OnActiveFormChange := nil;
end;

procedure TMainForm.ShowHint(Sender: TObject);
begin
  // StatusBar.Caption := Application.Hint;
end;

procedure TMainForm.CreateMDIChild(const Name: string);
var
  Child: TMDIChild;
begin
  { create a new MDI child window }
  Child := TMDIChild.Create(Application);
  Child.Caption := Name;
end;

procedure TMainForm.FileNewItemClick(Sender: TObject);
begin
  CreateMDIChild('NONAME' + IntToStr(MDIChildCount + 1));
end;

procedure TMainForm.FileCloseItemClick(Sender: TObject);
begin
  if ActiveMDIChild <> nil then
    ActiveMDIChild.Close;
end;

procedure TMainForm.FileSaveItemClick(Sender: TObject);
begin
  { save current file (ActiveMDIChild points to the window) }
end;

procedure TMainForm.FileSaveAsItemClick(Sender: TObject);
begin
  { save current file under new name }
end;

procedure TMainForm.FileExitItemClick(Sender: TObject);
var
  s1, SQL, s, s2, supdate, NombreLog: string;
  prod, fam: boolean;
  json: TextFile;
begin

   fam := False;
   prod := False;

   SQL := 'select fa1.id_familia as id,fa1.descripcion as des,fa.NOMBRE as nom,fa.DESCRIPCION as desc_p,fa.id_familia as codigo '
        + 'from familia fa,familia fa1 '
        + 'where fa.famreq=fa1.ID_FAMILIA and fa1.CLASE=2';
   ModuloBD.qSS_QDettransformacion.Close;
   ModuloBD.qSS_QDettransformacion.SQL.Clear;
   ModuloBD.qSS_QDettransformacion.SQL.add(SQL);
   ModuloBD.qSS_QDettransformacion.Open;

   NombreLog := ExtractFilePath(ParamStr(0)) + 'CorreccionFamilias.txt';

   AssignFile(json, NombreLog);
      {$I-}
   append(json);
      {$I+}

   if IOResult <> 0 then
     Rewrite(json);

   while not ModuloBD.qSS_QDettransformacion.Eof do begin

      fam := True;

      Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time())
                  + ' La Sub Familia ' + ModuloBD.qSS_QDettransformacion.FieldByName('des').AsString
                  + ' ID ' + ModuloBD.qSS_QDettransformacion.FieldByName('id').AsString
                  + ' fue desasociada  de la familia ' + ModuloBD.qSS_QDettransformacion.FieldByName('desc_p').AsString
                  + ' Codigo ' + ModuloBD.qSS_QDettransformacion.FieldByName('codigo').AsString);

      s := 'Update familia set famreq=NULL,maxreq=0 where famreq=' + ModuloBD.qSS_QDettransformacion.FieldByName('id').AsString;
      ModuloBD.qSS_Query2.Close;
      ModuloBD.qSS_Query2.SQL.Clear;
      ModuloBD.qSS_Query2.SQL.add(s);
      ModuloBD.qSS_Query2.ExecSQL;

      ModuloBD.qSS_QDettransformacion.Next;

   end;

   if fam then begin

      Application.Title := 'Aviso';
      ShowMessage('Se desasocian sub familias como requeridas ');

   end;

   SQL := 'Select fa.id_familia as id,fa.DESCRIPCION as des,pro.DESCRIPCION as desc_p,pro.ID_PRODUCTO  as producto'
        + ' from producto pro, familia fa '
        + 'where pro.prodFAMREQ=fa.id_familia and fa.CLASE=2 ';
   ModuloBD.qSS_QDettransformacion.Close;
   ModuloBD.qSS_QDettransformacion.SQL.Clear;
   ModuloBD.qSS_QDettransformacion.SQL.add(SQL);
   ModuloBD.qSS_QDettransformacion.Open;

   while not ModuloBD.qSS_QDettransformacion.Eof do begin

      prod := True;
      Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time())
                  + ' La Sub Familia ' + ModuloBD.qSS_QDettransformacion.FieldByName('des').AsString
                  + ' ID ' + ModuloBD.qSS_QDettransformacion.FieldByName('id').AsString
                  + ' fue desasociada  del Producto ' +  ModuloBD.qSS_QDettransformacion.FieldByName('desc_p').AsString
                  + ' Codigo ' + ModuloBD.qSS_QDettransformacion.FieldByName('producto').AsString);

      s := 'Update producto set prodfamreq=NULL,maxfamreq=0 where prodfamreq=' + ModuloBD.qSS_QDettransformacion.FieldByName('id').AsString;
      ModuloBD.qSS_Query2.Close;
      ModuloBD.qSS_Query2.SQL.Clear;
      ModuloBD.qSS_Query2.SQL.add(s);
      ModuloBD.qSS_Query2.ExecSQL;

      ModuloBD.qSS_QDettransformacion.Next;

   end;

   SQL := 'select fa1.id_familia as id,fa1.DESCRIPCION as fm,fa1.FAMREQ as id_req,fa.DESCRIPCION as fmr '
        + 'from familia fa, familia fa1,familia fa2 '
        + 'where fa1.FAMREQ=fa.ID_FAMILIA and fa.ID_FAMILIA=fa2.FAMBASE and fa.CLASE=1 '
        + 'group by fa1.ID_FAMILIA';

   ModuloBD.qSS_QDettransformacion.Close;
   ModuloBD.qSS_QDettransformacion.SQL.Clear;
   ModuloBD.qSS_QDettransformacion.SQL.add(SQL);
   ModuloBD.qSS_QDettransformacion.Open;

   while not ModuloBD.qSS_QDettransformacion.Eof do begin

      prod := True;
      Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time())
                  + ' Se desasocia la familia ' + ModuloBD.qSS_QDettransformacion.FieldByName('fmr').AsString
                  + ' ID ' + ModuloBD.qSS_QDettransformacion.FieldByName('id_req').AsString
                  + ' de la familia ' + ModuloBD.qSS_QDettransformacion.FieldByName('fm').AsString
                  + ' como requerida ' + ' Codigo ' + ModuloBD.qSS_QDettransformacion.FieldByName('id').AsString
                  + ' ya que posee sub familias');

      s := 'Update familia set famreq=NULL,maxreq=0 where id_Familia=' + ModuloBD.qSS_QDettransformacion.FieldByName('id').AsString;
      ModuloBD.qSS_Query2.Close;
      ModuloBD.qSS_Query2.SQL.Clear;
      ModuloBD.qSS_Query2.SQL.add(s);
      ModuloBD.qSS_Query2.ExecSQL;

      ModuloBD.qSS_QDettransformacion.Next;

   end;

   SQL := 'select fa1.ID_PRODUCTO as id,fa1.DESCRIPCION as fm,fa1.PRODFAMREQ as id_req,fa.DESCRIPCION as fmr '
        + 'from familia fa, producto fa1,familia fa2 '
        + 'where fa1.PRODFAMREQ=fa.ID_FAMILIA and fa.ID_FAMILIA=fa2.FAMBASE and fa.CLASE=1 '
        + 'group by fa1.ID_FAMILIA';
   ModuloBD.qSS_QDettransformacion.Close;
   ModuloBD.qSS_QDettransformacion.SQL.Clear;
   ModuloBD.qSS_QDettransformacion.SQL.add(SQL);
   ModuloBD.qSS_QDettransformacion.Open;

   while not ModuloBD.qSS_QDettransformacion.Eof do begin

      prod := True;

      Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time())
                  + ' Se desasocia la familia ' + ModuloBD.qSS_QDettransformacion.FieldByName('fmr').AsString
                  + ' ID ' + ModuloBD.qSS_QDettransformacion.FieldByName('id_req').AsString
                  + ' del producto ' + ModuloBD.qSS_QDettransformacion.FieldByName('fm').AsString
                  + ' como requerida ' + ' Codigo ' + ModuloBD.qSS_QDettransformacion.FieldByName('id').AsString
                  + ' ya que posee sub familias');

      s := 'Update producto set prodfamreq=NULL,maxfamreq=0 where id_Familia=' + ModuloBD.qSS_QDettransformacion.FieldByName('id').AsString;
      ModuloBD.qSS_Query2.Close;
      ModuloBD.qSS_Query2.SQL.Clear;
      ModuloBD.qSS_Query2.SQL.add(s);
      ModuloBD.qSS_Query2.ExecSQL;

      ModuloBD.qSS_QDettransformacion.Next;

   end;

   SQL := 'select fa.id_familia as id,fa.descripcion as familia,dp.ETIQUETA as etiqueta,p.NOMBRE as pantalla,'
        + 'p.id_pantalla as id_p,fa1.DESCRIPCION '
        + 'from familia fa, detalle_pantalla dp, pantalla p,familia fa1 '
        + 'where dp.FUNCION=8 and dp.VALOR=fa.id_familia and fa1.ID_FAMILIA=dp.VALOR '
        + 'and dp.valor<>'''' and p.ID_PANTALLA=dp.ID_PANTALLA and fa.CLASE=2';
   ModuloBD.qSS_QDettransformacion.Close;
   ModuloBD.qSS_QDettransformacion.SQL.Clear;
   ModuloBD.qSS_QDettransformacion.SQL.add(SQL);
   ModuloBD.qSS_QDettransformacion.Open;

   while not ModuloBD.qSS_QDettransformacion.Eof do begin

      prod := True;
      Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time())
                  + ' Se desasocia la sub familia ' + ModuloBD.qSS_QDettransformacion.FieldByName('familia').AsString
                  + ' ID ' + ModuloBD.qSS_QDettransformacion.FieldByName('id').AsString
                  + ' de la pantalla ' + ModuloBD.qSS_QDettransformacion.FieldByName('pantalla').AsString + ' '
                  + ' Codigo ' + ModuloBD.qSS_QDettransformacion.FieldByName('id_p').AsString
                  + ' Etiqueta ' + ModuloBD.qSS_QDettransformacion.FieldByName('etiqueta').AsString);

      s := 'Update detalle_pantalla set valor=NULL where funcion=8 and valor=' + ModuloBD.qSS_QDettransformacion.FieldByName('id').AsString
         + ' and id_pantalla=' + ModuloBD.qSS_QDettransformacion.FieldByName('id_p').AsString;
      ModuloBD.qSS_Query2.Close;
      ModuloBD.qSS_Query2.SQL.Clear;
      ModuloBD.qSS_Query2.SQL.add(s);
      ModuloBD.qSS_Query2.ExecSQL;

      ModuloBD.qSS_QDettransformacion.Next;

   end;

   CloseFile(json);

   if prod then begin

     Application.Title := 'Aviso';
     ShowMessage('Se desasocian sub familias como requeridas en productos ');

   end;

   Application.Terminate;

end;

procedure TMainForm.CutItemClick(Sender: TObject);
begin
  { cut selection to clipboard }
end;

procedure TMainForm.Descongelamiento1Click(Sender: TObject);
begin
   Application.CreateForm(TUfrmCongelados, UfrmCongelados);
   UfrmCongelados.ShowModal;
   UfrmCongelados.Destroy;
end;

procedure TMainForm.DescuentosenEfectivo1Click(Sender: TObject);
begin
   Application.CreateForm(TUFrmMantenerDescuentoCash, UFrmMantenerDescuentoCash);
   UFrmMantenerDescuentoCash.ShowModal;
   UFrmMantenerDescuentoCash.Destroy;
end;

procedure TMainForm.CopyItemClick(Sender: TObject);
begin
  { copy selection to clipboard }
end;

procedure TMainForm.PasteItemClick(Sender: TObject);
begin
  { paste from clipboard }
end;

procedure TMainForm.PausaInventario1Click(Sender: TObject);
begin
   Application.CreateForm(TUFrmPausaInventario, UFrmPausaInventario);
   UFrmPausaInventario.ShowModal;
   UFrmPausaInventario.Destroy;
end;

procedure TMainForm.WindowCascadeItemClick(Sender: TObject);
begin
  Cascade;
end;

procedure TMainForm.WindowTileItemClick(Sender: TObject);
begin
  Tile;
end;

procedure TMainForm.WindowArrangeItemClick(Sender: TObject);
begin
  ArrangeIcons;
end;

procedure TMainForm.WindowMinimizeItemClick(Sender: TObject);
var
  I: Integer;
begin
  { Must be done backwards through the MDIChildren array }
  for I := MDIChildCount - 1 downto 0 do
    MDIChildren[I].WindowState := wsMinimized;
end;

procedure TMainForm.ValidaPausaClick(Sender: TObject);
var
  s: String;
begin

   if USA_PAUSA_INVENTARIO then begin

      s := 'select cierre_iniciado from conf_sistema';
      ModuloBD.qSS_Qtransformacion.Close;
      ModuloBD.qSS_Qtransformacion.SQL.Clear;
      ModuloBD.qSS_Qtransformacion.SQL.add(s);
      ModuloBD.qSS_Qtransformacion.Open;

      if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').AsInteger = 1
      then
      begin
        Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
        UFrmAlertaInvPausado.ShowModal;
        UFrmAlertaInvPausado.Destroy;
        Exit;
      end;

   end;

end;

procedure TMainForm.ValidoCloudClick(Sender: TObject);
var
  sqlupdate: String;
begin

   sqlupdate := 'select conex_cloud from conf_sistema';
   ModuloBD.qSS_QDettransformacion.Close;
   ModuloBD.qSS_QDettransformacion.SQL.Clear;
   ModuloBD.qSS_QDettransformacion.SQL.add(sqlupdate);
   ModuloBD.qSS_QDettransformacion.Open;

   if ModuloBD.qSS_QDettransformacion.FieldByName('conex_cloud').AsInteger = 1 then begin

      Familias1.Enabled := False;
      Operadores2.Enabled := False;

   end
   else begin

      Familias1.Enabled := True;
      Operadores2.Enabled := True;

   end;

end;

procedure TMainForm.VentaFutura1Click(Sender: TObject);
begin
   Application.CreateForm(TFrmVentaFutura, FrmVentaFutura);
   FrmVentaFutura.ShowModal;
   FrmVentaFutura.Destroy;
end;

procedure TMainForm.HelpAboutItemClick(Sender: TObject);
begin
   Application.CreateForm(TAboutBox, AboutBox);
   AboutBox.ShowModal;
   AboutBox.release;
end;

procedure TMainForm.HorariosdeAperturayCierre1Click(Sender: TObject);
begin
   Application.CreateForm(TFrmHoraCierre, FrmHoraCierre);
   FrmHoraCierre.ShowModal;
   FrmHoraCierre.Destroy;
end;

procedure TMainForm.Image2Click(Sender: TObject);
var
  s1, SQL, s, s2, supdate, NombreLog: string;
  prod, fam: boolean;
  json: TextFile;
begin

   fam := False;
   prod := False;

   SQL := 'select fa1.id_familia as id,fa1.descripcion as des,fa.NOMBRE as nom,fa.DESCRIPCION as desc_p,fa.id_familia as codigo '
        + 'from familia fa,familia fa1 where fa.famreq=fa1.ID_FAMILIA and fa1.CLASE=2';

   ModuloBD.qSS_QDettransformacion.Close;
   ModuloBD.qSS_QDettransformacion.SQL.Clear;
   ModuloBD.qSS_QDettransformacion.SQL.add(SQL);
   ModuloBD.qSS_QDettransformacion.Open;

   NombreLog := ExtractFilePath(ParamStr(0)) + 'CorreccionFamilias.txt';

   AssignFile(json, NombreLog);
      {$I-}
   append(json);
      {$I+}

   if IOResult <> 0 then
     Rewrite(json);

   while not ModuloBD.qSS_QDettransformacion.Eof do begin

      fam := True;
      Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time())
                  + 'La Sub Familia ' + ModuloBD.qSS_QDettransformacion.FieldByName('des').AsString
                  + ' ID ' + ModuloBD.qSS_QDettransformacion.FieldByName('id').AsString
                  + ' fue desasociada  de la familia ' + ModuloBD.qSS_QDettransformacion.FieldByName('desc_p').AsString
                  + ' Codigo ' + ModuloBD.qSS_QDettransformacion.FieldByName('codigo').AsString);

      s := 'Update familia set famreq=NULL,maxreq=0 where famreq=' + ModuloBD.qSS_QDettransformacion.FieldByName('id').AsString;

      ModuloBD.qSS_Query2.Close;
      ModuloBD.qSS_Query2.SQL.Clear;
      ModuloBD.qSS_Query2.SQL.add(s);
      ModuloBD.qSS_Query2.ExecSQL;

      ModuloBD.qSS_QDettransformacion.Next;

   end;

   if fam then begin

      Application.Title := 'Aviso';
      ShowMessage('Se desasocian sub familias como requeridas ');

   end;

   SQL := 'Select fa.id_familia as id,fa.DESCRIPCION as des,pro.DESCRIPCION as desc_p,pro.ID_PRODUCTO  as producto '
        + 'from producto pro, familia fa '
        + 'where pro.prodFAMREQ=fa.id_familia and fa.CLASE=2 ';

   ModuloBD.qSS_QDettransformacion.Close;
   ModuloBD.qSS_QDettransformacion.SQL.Clear;
   ModuloBD.qSS_QDettransformacion.SQL.add(SQL);
   ModuloBD.qSS_QDettransformacion.Open;

   while not ModuloBD.qSS_QDettransformacion.Eof do begin

      prod := True;
      Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) + ' La Sub Familia ' + ModuloBD.qSS_QDettransformacion.FieldByName('des').AsString
                  + ' ID ' + ModuloBD.qSS_QDettransformacion.FieldByName('id').AsString
                  + ' fue desasociada  del Producto ' +  ModuloBD.qSS_QDettransformacion.FieldByName('desc_p').AsString
                  + ' Codigo ' + ModuloBD.qSS_QDettransformacion.FieldByName('producto').AsString);

      s := 'Update producto set prodfamreq=NULL,maxfamreq=0 where prodfamreq = ' + ModuloBD.qSS_QDettransformacion.FieldByName('id').AsString;

      ModuloBD.qSS_Query2.Close;
      ModuloBD.qSS_Query2.SQL.Clear;
      ModuloBD.qSS_Query2.SQL.add(s);
      ModuloBD.qSS_Query2.ExecSQL;

      ModuloBD.qSS_QDettransformacion.Next;

   end;

   SQL := 'select fa.id_familia as id,fa.descripcion as familia,dp.ETIQUETA as etiqueta,p.NOMBRE as pantalla, '
        + 'p.id_pantalla as id_p,fa1.DESCRIPCION '
        + 'from familia fa, detalle_pantalla dp, pantalla p,familia fa1 '
        + 'where dp.FUNCION=8 and dp.VALOR=fa.id_familia and fa1.ID_FAMILIA=dp.VALOR '
        + 'and dp.valor<>'''' and p.ID_PANTALLA=dp.ID_PANTALLA and fa.CLASE=2';

   ModuloBD.qSS_QDettransformacion.Close;
   ModuloBD.qSS_QDettransformacion.SQL.Clear;
   ModuloBD.qSS_QDettransformacion.SQL.add(SQL);
   ModuloBD.qSS_QDettransformacion.Open;

   while not ModuloBD.qSS_QDettransformacion.Eof do begin

      prod := True;
      Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) + 'Se desasocia la sub familia ' + ModuloBD.qSS_QDettransformacion.FieldByName('familia').AsString
                  + ' ID ' + ModuloBD.qSS_QDettransformacion.FieldByName('id').AsString
                  + ' de la pantalla ' + ModuloBD.qSS_QDettransformacion.FieldByName('pantalla').AsString + ' '
                  + ' Codigo ' + ModuloBD.qSS_QDettransformacion.FieldByName('id_p').AsString
                  + ' Etiqueta ' + ModuloBD.qSS_QDettransformacion.FieldByName('etiqueta').AsString);

      s := 'Update detalle_pantalla set valor=NULL where funcion=8 and valor=' + ModuloBD.qSS_QDettransformacion.FieldByName('id').AsString
         + ' and id_pantalla=' + ModuloBD.qSS_QDettransformacion.FieldByName('id_p').AsString;

      ModuloBD.qSS_Query2.Close;
      ModuloBD.qSS_Query2.SQL.Clear;
      ModuloBD.qSS_Query2.SQL.add(s);
      ModuloBD.qSS_Query2.ExecSQL;

      ModuloBD.qSS_QDettransformacion.Next;

   end;

   CloseFile(json);

   if prod then begin

     Application.Title := 'Aviso';
     ShowMessage('Se desasocian sub familias como requeridas en productos ');

   end;

   Application.Terminate;

   Halt(0);

end;

procedure TMainForm.ImpresionMultiple1Click(Sender: TObject);
begin
   Application.CreateForm(TFrmImpresionMasivaCodigo, FrmImpresionMasivaCodigo);
   FrmImpresionMasivaCodigo.ShowModal;
   FrmImpresionMasivaCodigo.Destroy;
end;

procedure TMainForm.Impresora1Click(Sender: TObject);
begin
   Application.CreateForm(TFrmconfImpresoras, FrmconfImpresoras);
   FrmconfImpresoras.ShowModal;
   FrmconfImpresoras.Destroy;
end;

procedure TMainForm.ipoCarta1Click(Sender: TObject);
begin

   Application.CreateForm(TFrmMTipoCarta, FrmMTipoCarta);
   FrmMTipoCarta.ShowModal;
   FrmMTipoCarta.Destroy;

end;

procedure TMainForm.Perfiles1Click(Sender: TObject);
begin

   Application.CreateForm(TFrmMPerfil, FrmMPerfil);
   FrmMPerfil.ShowModal;
   FrmMPerfil.release;

end;

procedure TMainForm.RebajesporImpresora1Click(Sender: TObject);
begin
   Application.CreateForm(TFrmMRebajesImpre, FrmMRebajesImpre);
   FrmMRebajesImpre.ShowModal;
   FrmMRebajesImpre.Destroy;
end;

procedure TMainForm.Recetas1Click(Sender: TObject);
begin

   s := 'select codigo,valor,activo from parametro where codigo=244';
   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.add(s);
   ModuloBD.qSS_Query1.Open;

   if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then begin

      s := 'select conex_cloud from conf_sistema';
      ModuloBD.qSS_Query3.Close;
      ModuloBD.qSS_Query3.SQL.Clear;
      ModuloBD.qSS_Query3.SQL.add(s);
      ModuloBD.qSS_Query3.Open;

      if ModuloBD.qSS_Query3.FieldByName('conex_cloud').AsInteger = 1 then begin

         Application.Title := 'Aviso';
         ShowMessage('La Gestión de los RECETAS debe ser por el Cloud.');
         Exit;

      end;

   end;

   if USA_SINCRONIZADOR then begin

      ShowMessage('No puede ocupar este módulo. ' + chr(13) +
        'Para crear recetas lo debe realizar en el CENTRALIZADOR WEB');
      Exit;

   end
   else begin

      Application.CreateForm(TFrmMRecetas, FrmMRecetas);
      FrmMRecetas.ShowModal;
      FrmMRecetas.Destroy;

   end;

end;

procedure TMainForm.RecetasNP1Click(Sender: TObject);
var

   s: string;
   Disponible: boolean;

begin

   // ShowMessage('Esta opción, aun no esta valida para SQL SERVER');

   _FormArticulo1 := False;

   if USA_PAUSA_INVENTARIO then begin

      s := 'select cierre_iniciado from conf_sistema';

      ModuloBD.qSS_Qtransformacion.Close;
      ModuloBD.qSS_Qtransformacion.SQL.Clear;
      ModuloBD.qSS_Qtransformacion.SQL.add(s);
      ModuloBD.qSS_Qtransformacion.Open;

      if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').AsInteger = 1 then begin

         Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);

         UFrmAlertaInvPausado.ShowModal;

         UFrmAlertaInvPausado.Destroy;

         Exit;

      end;

   end;

   if USA_MULTIUSUARIO then begin

      Disponible := False;

      s := 'select campo13 from sesiones_abiertas';

      ModuloBD.qSS_QFunInv.Close;
      ModuloBD.qSS_QFunInv.SQL.Clear;
      ModuloBD.qSS_QFunInv.SQL.add(s);
      ModuloBD.qSS_QFunInv.Open;

      if ModuloBD.qSS_QFunInv.FieldByName('campo13').AsString = '' then begin

         s := deshabilita_campos;

         ModuloBD.qSS_QFunInv.Close;
         ModuloBD.qSS_QFunInv.SQL.Clear;
         ModuloBD.qSS_QFunInv.SQL.add(s);
         ModuloBD.qSS_QFunInv.ExecSQL;

         Disponible := True;

      end
      else
      if ModuloBD.qSS_QFunInv.FieldByName('campo13').AsString = '0' then begin

         s := deshabilita_campos;

         ModuloBD.qSS_QFunInv.Close;
         ModuloBD.qSS_QFunInv.SQL.Clear;
         ModuloBD.qSS_QFunInv.SQL.add(s);
         ModuloBD.qSS_QFunInv.ExecSQL;

         s := 'update conecciones set subestado2=13 where upper(nombre_pc) = ''' + uppercase(PC_NAME) + '''';

         ModuloBD.qSS_QFunInv.Close;
         ModuloBD.qSS_QFunInv.SQL.Clear;
         ModuloBD.qSS_QFunInv.SQL.add(s);
         ModuloBD.qSS_QFunInv.ExecSQL;

         Disponible := True;

      end
      else begin

         Application.Title := 'METHODO S.A.';

         ShowMessage('Existe otra sesión de BACKOFFICE ocupando la función de Recetas Nota Pedido');

         Disponible := False;

      end;

   end
   else Disponible := True;

   if Disponible then begin

      _FrmRecetaNP := True;

      Application.CreateForm(TFrmMRecetasNotaPed, FrmMRecetasNotaPed);

      FrmMRecetasNotaPed.ShowModal;

      FrmMRecetasNotaPed.Destroy;

   end;


end;

procedure TMainForm.ReferenciaSII1Click(Sender: TObject);
begin
   Application.CreateForm(TFrmReferenciaSII, FrmReferenciaSII);
   FrmReferenciaSII.ShowModal;
   FrmReferenciaSII.release;
end;

procedure TMainForm.RegistrarImagenEgresos1Click(Sender: TObject);
begin
   Application.CreateForm(TFrmMenuRegEgresos, FrmMenuRegEgresos);
   FrmMenuRegEgresos.ShowModal;
   FrmMenuRegEgresos.Destroy;
end;

procedure TMainForm.Unidades1Click(Sender: TObject);
begin

   if USA_SINCRONIZADOR then
   begin
     ShowMessage('No puede ocupar este modulo. ' + chr(13) +
       'Para crear unidades lo debe realizar en el CENTRALIZADOR WEB');
     Exit;
   end
   else
   begin
     Application.CreateForm(TFrmMUnidades, FrmMUnidades);
     FrmMUnidades.ShowModal;
     FrmMUnidades.Destroy;
   end;

end;

procedure TMainForm.GenerarCdigosdeBarra1Click(Sender: TObject);
begin
   Application.CreateForm(TFrmGeneraCodigo, FrmGeneraCodigo);
   FrmGeneraCodigo.ShowModal;
   FrmGeneraCodigo.Destroy;
end;

procedure TMainForm.GrupoMayorFamilia1Click(Sender: TObject);
var
  s: String;
begin
   // BY HSB
   s := 'select codigo,valor,activo from parametro where codigo=244';
   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.add(s);
   ModuloBD.qSS_Query1.Open;

   if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then
   begin

     s := 'select conex_cloud from conf_sistema';
     ModuloBD.qSS_Query3.Close;
     ModuloBD.qSS_Query3.SQL.Clear;
     ModuloBD.qSS_Query3.SQL.add(s);
     ModuloBD.qSS_Query3.Open;

     if ModuloBD.qSS_Query3.FieldByName('conex_cloud').AsInteger = 1 then
     begin
       Application.Title := 'Aviso';
       ShowMessage('La Gestión de FAMILIAS Y PRODUCTOS debe ser por el Cloud.');
       Exit;
     end;

   end;

   s := 'update producto set precio1=0 where precio1 is NULL';
   ModuloBD.qSS_QFunInv.Close;
   ModuloBD.qSS_QFunInv.SQL.Clear;
   ModuloBD.qSS_QFunInv.SQL.add(s);
   ModuloBD.qSS_QFunInv.ExecSQL;

   s := 'update producto set precio2=0 where precio2 is NULL';
   ModuloBD.qSS_QFunInv.Close;
   ModuloBD.qSS_QFunInv.SQL.Clear;
   ModuloBD.qSS_QFunInv.SQL.add(s);
   ModuloBD.qSS_QFunInv.ExecSQL;

   s := 'update producto set precio3=0 where precio3 is NULL';
   ModuloBD.qSS_QFunInv.Close;
   ModuloBD.qSS_QFunInv.SQL.Clear;
   ModuloBD.qSS_QFunInv.SQL.add(s);
   ModuloBD.qSS_QFunInv.ExecSQL;

   if USA_SINCRONIZADOR then
   begin
     Application.Title := 'METHODO S.A.';
     ShowMessage('No puede ocupar este módulo. ' + chr(13) +
       'Para crear familia producto lo debe realizar en el CENTRALIZADOR WEB');
     Exit;
   end
   else
   begin
     Application.CreateForm(TFormMFamilia, FormMFamilia);
     FormMFamilia.ShowModal;
     FormMFamilia.Destroy;
   end;

end;

procedure TMainForm.GruposArtculos1Click(Sender: TObject);
begin

   if USA_SINCRONIZADOR then  begin

      Application.Title := 'METHODO S.A.';
      ShowMessage('No puede ocupar este modulo. ' + chr(13)
                + 'Para crear grupo articulos lo debe realizar en el CENTRALIZADOR WEB');
      Exit;

   end
   else  begin

      Application.CreateForm(TFrmMGrupoArt, FrmMGrupoArt);
      FrmMGrupoArt.ShowModal;
      FrmMGrupoArt.Destroy;

   end;

end;

procedure TMainForm.Bodegas1Click(Sender: TObject);
begin

  Application.CreateForm(TFrmMBodega, FrmMBodega);
  FrmMBodega.ShowModal;
  FrmMBodega.Destroy;

end;

procedure TMainForm.BodegasPerimetrales1Click(Sender: TObject);
begin

   Application.CreateForm(TFrmBodegaPerimetral, FrmBodegaPerimetral);

   FrmBodegaPerimetral.ShowModal;

   FrmBodegaPerimetral.Release;

end;

procedure TMainForm.BoletaCompra1Click(Sender: TObject);
begin

   Application.CreateForm(TFrmMBoletaCompra, FrmMBoletaCompra);

   FrmMBoletaCompra.qSS_QOrden.Close;

   FrmMBoletaCompra.qSS_QOrden.SQL.Clear;

   FrmMBoletaCompra.qSS_QOrden.SQL.add('Select b.id_boletacompra,b.numero_boleta,b.id_proveedor,'
                                      +' b.fecha_compra,b.total+b.imp1+b.imp2 as Total,'
                                      +' p.rut,p.dv,p.nombre '
                                      +' from boleta_compra b , proveedor p where b.id_proveedor=p.id_proveedor'
                                      +' order by p.nombre,b.numero_boleta');

   s := FrmMBoletaCompra.qSS_QOrden.SQL.Text;

   FrmMBoletaCompra.qSS_QOrden.Open;

   FrmMBoletaCompra.marca.Text := '2';
   FrmMBoletaCompra.Caption := 'Administrador Boleta de Compra';
   FrmMBoletaCompra.ShowModal;
   FrmMBoletaCompra.Destroy;

end;

procedure TMainForm.Transferencias1Click(Sender: TObject);
var

   s: string;
   Disponible: boolean;

begin

   _FormArticulo1 := False;

   if USA_PAUSA_INVENTARIO then begin

      s := 'select cierre_iniciado from conf_sistema';

      ModuloBD.qSS_Qtransformacion.Close;
      ModuloBD.qSS_Qtransformacion.SQL.Clear;
      ModuloBD.qSS_Qtransformacion.SQL.add(s);
      ModuloBD.qSS_Qtransformacion.Open;

      if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').AsInteger = 1 then begin

         Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);

         UFrmAlertaInvPausado.ShowModal;
         UFrmAlertaInvPausado.Destroy;

         Exit;

      end;

   end;

   if USA_MULTIUSUARIO then begin

      Disponible := False;

      s := 'select campo8 from sesiones_abiertas';

      ModuloBD.qSS_QFunInv.Close;
      ModuloBD.qSS_QFunInv.SQL.Clear;
      ModuloBD.qSS_QFunInv.SQL.add(s);
      ModuloBD.qSS_QFunInv.Open;

      if ModuloBD.qSS_QFunInv.FieldByName('campo8').AsString = '' then begin

         s := deshabilita_campos;

         ModuloBD.qSS_QFunInv.Close;
         ModuloBD.qSS_QFunInv.SQL.Clear;
         ModuloBD.qSS_QFunInv.SQL.add(s);
         ModuloBD.qSS_QFunInv.ExecSQL;

         Disponible := True;

      end
      else
      if ModuloBD.qSS_QFunInv.FieldByName('campo8').AsString = '0' then begin

         s := deshabilita_campos;
         ModuloBD.qSS_QFunInv.Close;
         ModuloBD.qSS_QFunInv.SQL.Clear;
         ModuloBD.qSS_QFunInv.SQL.add(s);
         ModuloBD.qSS_QFunInv.ExecSQL;

         Disponible := True;

      end
      else begin

         Application.Title := 'Aviso';
         ShowMessage('Existe otra sesión de BACKOFFICE ocupando la función de Transferencias.');
         Disponible := False;

      end;

   end
   else Disponible := True;

   if Disponible then begin

      Application.CreateForm(TFrmmTransferencias, FrmmTransferencias);
      FrmmTransferencias.ShowModal;
      FrmmTransferencias.release;

   end;

end;

procedure TMainForm.TtransformacionTimer(Sender: TObject);
var
  Mango, cant_procesados, id_mov, bodega_destino, I: Integer;
  s, sdetalle, sbodega, Q, Articulos_transformados, Result, id_operador,
    quien_ingresa: string;
  stock_bodega, cantidad_bodega, stock_primario, cantidad_primario: Double;
  Buffer: array [0 .. MAX_COMPUTERNAME_LENGTH] of Char;
  Size: cardinal;
begin
  s := 'select * from operador where login =' + #39 + MainForm.login + #39;
  PQueryADO(ModuloBD.qSS, s, 'o', 'Ingresando transferencia');
  id_operador := ModuloBD.qSS.FieldByName('id_operador').AsString;

  Mango := FindWindow(nil, 'Modulo de Transformación');

  FillChar(Buffer, Sizeof(Buffer), 0);
  Size := Sizeof(Buffer);
  if GetComputerName(Buffer, Size) then
    Result := String(PChar(@Buffer))
  else
    Result := '';

  if Mango = 0 then
  begin
    Ttransformacion.Enabled := False;
    for I := 0 to MainMenu1.Items.Count - 1 do
      MainMenu1.Items[I].Enabled := True;
    ExitBtn.Enabled := True;
    Exit;
  end;

  if Mango > 0 then
  begin

    for I := 0 to MainMenu1.Items.Count - 1 do
      MainMenu1.Items[I].Enabled := False;
    ExitBtn.Enabled := False;
    /// // VALIDANDO ACCESO /////////
    ModuloBD.qSS_QShowFactura.Close;
    ModuloBD.qSS_QShowFactura.SQL.Clear;
    ModuloBD.qSS_QShowFactura.SQL.add
      ('SHOW OPEN TABLES WHERE In_use > 0 like ''guia'';');
    ModuloBD.qSS_QShowFactura.Open;

    if ModuloBD.qSS_QShowFactura.FieldByName('in_use').AsString = '1' then
    begin
      sleep(2501);
      ModuloBD.qSS_QlockFactura.Close;
      ModuloBD.qSS_QlockFactura.SQL.Clear;
      ModuloBD.qSS_QlockFactura.SQL.add('unlock tables;');
      ModuloBD.qSS_QlockFactura.ExecSQL;

    end
    else
    begin
      ModuloBD.qSS_QlockFactura.Close;
      ModuloBD.qSS_QlockFactura.SQL.Clear;
      ModuloBD.qSS_QlockFactura.SQL.add('lock tables guia write;');
      ModuloBD.qSS_QlockFactura.ExecSQL;
    end;

    sleep(1122);
    ModuloBD.qSS_QlockFactura.Close;
    ModuloBD.qSS_QlockFactura.SQL.Clear;
    ModuloBD.qSS_QlockFactura.SQL.add('unlock tables;');
    ModuloBD.qSS_QlockFactura.ExecSQL;
    /// //////////////////////////////////////////////////

    s := 'select tra.id as transformacion,tra.id_articuloprim as articulo,art.NOMBRE as nombre, '
      + 'tra.cant_transformada as cantidad,tra.cant_desperdicio as desperdicio,tra.costo as costo_porcion,'
      + ' tra.unidad as unidad,st.cantidad as stock,bo.NOMBRE as bodega, tra.id_bodega_origen as borigen'
      + ' from transformacion tra, articulo art,stock_bodega st, bodega bo ' +
      ' where tra.id_articuloprim=art.ID_ARTICULO and tra.estado=0' +
      ' and tra.id_bodega_origen=st.ID_BODEGA' +
      ' and tra.id_articuloprim=st.ID_ARTICULO' +
      ' and bo.id_bodega=tra.id_bodega_origen and tra.nombre_pc=''' +
      Result + '''';
    ModuloBD.qSS_Qtransformacion.Close;
    ModuloBD.qSS_Qtransformacion.SQL.Clear;
    ModuloBD.qSS_Qtransformacion.SQL.add(s);
    ModuloBD.qSS_Qtransformacion.Open;
    cant_procesados := ModuloBD.qSS_Qtransformacion.RecordCount;
    // id tipo registro 60

    while not ModuloBD.qSS_Qtransformacion.Eof do
    begin
      Articulos_transformados := '';

      s := 'insert into movart (tipo,fecha,descripcion,borigen,bdestino) values ('
        + '60,' + '''' + FechaBD(Date) + ''',' +
        '''Transformacion de articulos'',' + '''' +
        ModuloBD.qSS_Qtransformacion.FieldByName('bodega').AsString + ''',' +
        '''' + ModuloBD.qSS_Qtransformacion.FieldByName('bodega')
        .AsString + ''')';
      ModuloBD.qSS_QInserTrans.Close;
      ModuloBD.qSS_QInserTrans.SQL.Clear;
      ModuloBD.qSS_QInserTrans.SQL.add(s);
      try
        ModuloBD.qSS_QInserTrans.ExecSQL;
      except
        Exit;
      end;
      /// // ARTICULO PRIMARIO //////////////
      /// //////////////
      ///

      sbodega :=
        'select st.id_bodega as id_bodega,st.id_articulo as articulo,st.cantidad as stock,'
        + '(select sum(st.cantidad) from stock_bodega st, bodega bo ' +
        'where st.id_articulo=' + ModuloBD.qSS_Qtransformacion.FieldByName
        ('articulo').AsString + ' and bo.merma=0) as saldo ' +
        'from stock_bodega st ' + 'where st.id_bodega=' +
        ModuloBD.qSS_Qtransformacion.FieldByName('borigen').AsString +
        ' and st.id_articulo=' + ModuloBD.qSS_Qtransformacion.FieldByName
        ('articulo').AsString;

      ModuloBD.qSS_QInserTrans.Close;
      ModuloBD.qSS_QInserTrans.SQL.Clear;
      ModuloBD.qSS_QInserTrans.SQL.add(sbodega);
      try
        ModuloBD.qSS_QInserTrans.Open;
      except
        Exit;
      end;

      stock_primario := ModuloBD.qSS_QInserTrans.FieldByName('saldo').AsFloat;
      cantidad_primario := ModuloBD.qSS_QInserTrans.FieldByName
        ('stock').AsFloat;

      s := 'SELECT SCOPE_IDENTITY() AS ultimo';
      PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');
      id_mov := ModuloBD.qSS.FieldByName('ultimo').AsInteger;

      s := 'insert into detmovart' +
        ' (ID_mov,id_tipo,nmov,ID_articulo,PrecioUnit,Cant,enStock,ID_bodOrigen,'
        + ' ID_bodDestino,Mov,saldo,debe,haber,Total,CostoUnitAnt,StockAnt,id_bodega,'
        + ' costounit,id_centroingreso,borigen,bdestino,id_art_producido)' +
        ' values (' + '''' + IntToStr(id_mov) + ''',' + '60,' // tipo
        + '''' + IntToStr(id_mov) + ''',' // numero documento
        + '''' + ModuloBD.qSS_Qtransformacion.FieldByName('articulo').AsString +
        ''',' // articulo
        + '''' + Format('%12.5f',
        [ModuloBD.qSS_Qtransformacion.FieldByName('costo_porcion').AsFloat /
        ModuloBD.qSS_Qtransformacion.FieldByName('cantidad').AsFloat]) + ''','
      // Precio UNit
        + '''' + Format('%12.2f',
        [ModuloBD.qSS_Qtransformacion.FieldByName('cantidad').AsFloat +
        ModuloBD.qSS_Qtransformacion.FieldByName('desperdicio').AsFloat]) +
        ''',' // Cantidad
        + '''' + Format('%12.2f',
        [(stock_primario - ModuloBD.qSS_Qtransformacion.FieldByName('cantidad')
        .AsFloat)]) + ''',' // EnStock
        + ModuloBD.qSS_Qtransformacion.FieldByName('borigen').AsString + ','
      // Bodega Origen
        + ModuloBD.qSS_Qtransformacion.FieldByName('borigen').AsString + ','
      // Bodega Destino
        + '-1,' // MOvimiento
        + '''' + Format('%12.2f',
        [cantidad_primario - ModuloBD.qSS_Qtransformacion.FieldByName
        ('cantidad').AsFloat]) + ''',' // Saldo
        + '0,' // debe
        + '''' + Format('%12.2f',
        [ModuloBD.qSS_Qtransformacion.FieldByName('cantidad').AsFloat +
        ModuloBD.qSS_Qtransformacion.FieldByName('desperdicio').AsFloat]) +
        ''',' // haber
        + '''' + Format('%12.2f',
        [ModuloBD.qSS_Qtransformacion.FieldByName('cantidad').AsFloat +
        ModuloBD.qSS_Qtransformacion.FieldByName('desperdicio').AsFloat]) +
        ''',' // Total
        + '''' + Format('%12.2f',
        [ModuloBD.qSS_Qtransformacion.FieldByName('costo_porcion').AsFloat /
        (ModuloBD.qSS_Qtransformacion.FieldByName('cantidad').AsFloat +
        ModuloBD.qSS_Qtransformacion.FieldByName('desperdicio').AsFloat)]) +
        ''',' // CostoUnitAnt
        + '''' + Format('%12.4f', [ModuloBD.qSS_QInserTrans.FieldByName('stock')
        .AsFloat]) + ''',' // stock_anterior
        + '''' + ModuloBD.qSS_Qtransformacion.FieldByName('borigen').AsString +
        ''',' // Id_bodega
        + '''' + Format('%12.2f',
        [ModuloBD.qSS_Qtransformacion.FieldByName('costo_porcion').AsFloat -
        ModuloBD.qSS_Qtransformacion.FieldByName('cantidad').AsFloat]) + ''','
      // CostoUnit
        + '''1'',' // Cenetro ingreso
        + '''REBJ.TRANSFORMACION'',' // BOdega Origen
        + '''' + ModuloBD.qSS_Qtransformacion.FieldByName('bodega').AsString +
        ''',' // Nombre bodega destino
        + '''' + ModuloBD.qSS_Qtransformacion.FieldByName('articulo').AsString +
        ''')'; // Id_Articulo Producido
      ModuloBD.qSS_QInserTrans.Close;
      ModuloBD.qSS_QInserTrans.SQL.Clear;
      ModuloBD.qSS_QInserTrans.SQL.add(s);
      try
        ModuloBD.qSS_QInserTrans.ExecSQL;
      except
        Exit;
      end;

      s := 'update stock_bodega set subida_cloud=0, cantidad=' +
        FloatToStr(cantidad_primario - ModuloBD.qSS_Qtransformacion.FieldByName
        ('cantidad').AsFloat) + ' where id_bodega=' +
        ModuloBD.qSS_Qtransformacion.FieldByName('borigen').AsString +
        ' and id_articulo=' + ModuloBD.qSS_Qtransformacion.FieldByName
        ('articulo').AsString;
      ModuloBD.qSS_QInserTrans.Close;
      ModuloBD.qSS_QInserTrans.SQL.Clear;
      ModuloBD.qSS_QInserTrans.SQL.add(s);
      try
        ModuloBD.qSS_QInserTrans.ExecSQL;
      except
        Exit;
      end;

      sdetalle :=
        'select tra.id_articulo as articulo,art.NOMBRE as nombre, tra.cantidad as cantidad,'
        + 'st.unid as unidad,st.cantidad as stock,tra.costo as costo_porcion,bo.NOMBRE as bodega,tra.id_bodega_destino as destino '
        + 'from detalle_transformacion tra, articulo art,stock_bodega st, bodega bo '
        + ' where tra.id_articulo=art.ID_ARTICULO ' +
        'and tra.id_bodega_destino=st.ID_BODEGA ' +
        'and tra.id_articulo =st.ID_ARTICULO ' + 'and tra.id_transformacion=' +
        ModuloBD.qSS_Qtransformacion.FieldByName('transformacion').AsString +
        ' and bo.id_bodega=tra.id_bodega_destino';
      ModuloBD.qSS_QDettransformacion.Close;
      ModuloBD.qSS_QDettransformacion.SQL.Clear;
      ModuloBD.qSS_QDettransformacion.SQL.add(sdetalle);
      try
        ModuloBD.qSS_QDettransformacion.Open;
      except
        Exit;
      end;

      while not ModuloBD.qSS_QDettransformacion.Eof do
      begin

        if ModuloBD.qSS_QDettransformacion.FieldByName('cantidad').AsString = ''
        then
        begin
          ModuloBD.qSS_QDettransformacion.Next;
        end;

        sbodega :=
          'select st.id_bodega as id_bodega,st.id_articulo as articulo,st.cantidad as stock,'
          + '(select sum(st.cantidad) from stock_bodega st, bodega bo ' +
          'where st.id_articulo=' + ModuloBD.qSS_QDettransformacion.FieldByName
          ('articulo').AsString + ' and bo.merma=0) as saldo ' +
          'from stock_bodega st ' + 'where st.id_bodega=' +
          ModuloBD.qSS_QDettransformacion.FieldByName('destino').AsString +
          ' and st.id_articulo=' + ModuloBD.qSS_QDettransformacion.FieldByName
          ('articulo').AsString;

        ModuloBD.qSS_QInserTrans.Close;
        ModuloBD.qSS_QInserTrans.SQL.Clear;
        ModuloBD.qSS_QInserTrans.SQL.add(sbodega);
        try
          ModuloBD.qSS_QInserTrans.Open;
        except
          Exit;
        end;

        stock_bodega := ModuloBD.qSS_QInserTrans.FieldByName('stock').AsFloat;
        cantidad_bodega := ModuloBD.qSS_QDettransformacion.FieldByName
          ('cantidad').AsFloat;

        /// // REALIZO LA INSERCION DEL DETALLE MOVIMIENTO EN LA DETMOVART
        s := 'insert into detmovart' +
          ' (ID_mov,id_tipo,nmov,ID_articulo,PrecioUnit,Cant,enStock,ID_bodOrigen,'
          + ' ID_bodDestino,Mov,saldo,debe,haber,Total,CostoUnitAnt,StockAnt,id_bodega,'
          + ' costounit,id_centroingreso,borigen,bdestino,id_art_producido)' +
          ' values (' + '''' + IntToStr(id_mov) + ''',' + '60,' // tipo
          + '''' + IntToStr(id_mov) + ''',' // numero documento
          + '''' + ModuloBD.qSS_QDettransformacion.FieldByName('articulo')
          .AsString + ''',' // articulo
          + '''' + Format('%12.5f',
          [ModuloBD.qSS_Qtransformacion.FieldByName('costo_porcion').AsFloat /
          ModuloBD.qSS_Qtransformacion.FieldByName('cantidad').AsFloat]) + ''','
        // Precio UNit
          + '''' + Format('%12.2f',
          [ModuloBD.qSS_QDettransformacion.FieldByName('cantidad').AsFloat]) +
          ''',' // Cantidad
          + '''' + Format('%12.2f',
          [ModuloBD.qSS_QInserTrans.FieldByName('saldo').AsFloat +
          ModuloBD.qSS_QDettransformacion.FieldByName('cantidad').AsFloat]) +
          ''',' // EnStock
          + ModuloBD.qSS_Qtransformacion.FieldByName('borigen').AsString + ','
        // Bodega Origen
          + ModuloBD.qSS_QDettransformacion.FieldByName('destino').AsString +
          ',' // Bodega Destino
          + '1,' // MOvimiento
          + '''' + Format('%12.2f', [stock_bodega + cantidad_bodega]) + ''','
        // Saldo
          + '''' + Format('%12.2f',
          [ModuloBD.qSS_QDettransformacion.FieldByName('cantidad').AsFloat]) +
          ''',' // debe
          + '0,' // haber
          + '''' + Format('%12.2f',
          [ModuloBD.qSS_QDettransformacion.FieldByName('cantidad').AsFloat]) +
          ''',' // Total
          + '''' + Format('%12.2f',
          [ModuloBD.qSS_Qtransformacion.FieldByName('costo_porcion').AsFloat /
          ModuloBD.qSS_QDettransformacion.FieldByName('cantidad').AsFloat]) +
          ''',' // CostoUnitAnt
          + '''' + Format('%12.4f',
          [ModuloBD.qSS_QInserTrans.FieldByName('stock').AsFloat]) + ''','
        // stock_anterior
          + '''' + ModuloBD.qSS_QDettransformacion.FieldByName('destino')
          .AsString + ''',' // Id_bodega
          + '''' + Format('%12.2f',
          [ModuloBD.qSS_Qtransformacion.FieldByName('costo_porcion').AsFloat +
          ModuloBD.qSS_QDettransformacion.FieldByName('cantidad').AsFloat]) +
          ''',' // CostoUnit
          + '''1'',' // Cenetro ingreso
          + '''REBJ.TRANSFORMACION'',' // BOdega Origen
          + '''' + ModuloBD.qSS_QDettransformacion.FieldByName('bodega')
          .AsString + ''',' // Nombre bodega destino
          + '''' + ModuloBD.qSS_Qtransformacion.FieldByName('articulo').AsString
          + ''')'; // Id_Articulo Producido
        ModuloBD.qSS_QInserTrans.Close;
        ModuloBD.qSS_QInserTrans.SQL.Clear;
        ModuloBD.qSS_QInserTrans.SQL.add(s);
        try
          ModuloBD.qSS_QInserTrans.ExecSQL;
        except
          Exit;
        end;

        s := 'update stock_bodega set subida_cloud=0, cantidad=' +
          FloatToStr(stock_bodega + cantidad_bodega) + ' where id_bodega=' +
          ModuloBD.qSS_QDettransformacion.FieldByName('destino').AsString +
          ' and id_articulo=' + ModuloBD.qSS_QDettransformacion.FieldByName
          ('articulo').AsString;
        ModuloBD.qSS_QInserTrans.Close;
        ModuloBD.qSS_QInserTrans.SQL.Clear;
        ModuloBD.qSS_QInserTrans.SQL.add(s);
        try
          ModuloBD.qSS_QInserTrans.ExecSQL;
        except
          Exit;
        end;

        s := 'update articulo set precio=' +
          Format('%12.2f',
          [ModuloBD.qSS_Qtransformacion.FieldByName('costo_porcion').AsFloat /
          ModuloBD.qSS_Qtransformacion.FieldByName('cantidad').AsFloat]) +
          ', subida_cloud=0 ' + ' where id_articulo=' +
          ModuloBD.qSS_QDettransformacion.FieldByName('articulo').AsString;
        ModuloBD.qSS_QInserTrans.Close;
        ModuloBD.qSS_QInserTrans.SQL.Clear;
        ModuloBD.qSS_QInserTrans.SQL.add(s);
        try
          ModuloBD.qSS_QInserTrans.ExecSQL;
        except
          Exit;
        end;

        s := 'update transformacion set estado=1 where id=' +
          ModuloBD.qSS_Qtransformacion.FieldByName('transformacion').AsString;
        ModuloBD.qSS_QInserTrans.Close;
        ModuloBD.qSS_QInserTrans.SQL.Clear;
        ModuloBD.qSS_QInserTrans.SQL.add(s);
        try
          ModuloBD.qSS_QInserTrans.ExecSQL;
        except
          Exit;
        end;
        ModuloBD.qSS_QDettransformacion.Next;
      end;

      Articulos_transformados := Articulos_transformados + ' ' +
        ModuloBD.qSS_Qtransformacion.FieldByName('articulo').AsString;
      s := 'insert into operador_transaccion (id_operador,numero_ip,login,id_tipo_registro,n_registro,fecha,observacion,hora,turno) values '
        + '(' + id_operador + ',' + '''' + Result + ''',' + '''' +
        MainForm.login + ''',' + '60' + ',' + '''' + IntToStr(id_mov) + ''',' +
        '''' + FechaBD(Date) + ''',' + '''' + MainForm.login +
        ' Realizó Transformacion ' + Copy(Articulos_transformados, 1, 150) +
        '//  ' + 'bodega:' + ModuloBD.qSS_Qtransformacion.FieldByName('bodega')
        .AsString + ' // Desde : ' + Result + ''',' + '''' + TimeToStr(Time) +
        ''',' + '1' + ')';
      PQueryADO(ModuloBD.qSS, s, 'e', 'Ingresando Transfromacion');
      ModuloBD.qSS_Qtransformacion.Next;

    end;

  end;
end;

procedure TMainForm.SubRecetas1Click(Sender: TObject);
begin
  if USA_SINCRONIZADOR then
  begin
    Application.Title := 'METHODO S.A.';
    ShowMessage('No puede ocupar este modulo. ' + chr(13) +
      'Para crear subrecetas lo debe realizar en el CENTRALIZADOR WEB');
    Exit;
  end
  else
  begin
    Application.CreateForm(TFrmMSubRecetas, FrmMSubRecetas);
    FrmMSubRecetas.ShowModal;
    FrmMSubRecetas.Destroy;
  end;
end;

procedure TMainForm.Proveedores1Click(Sender: TObject);
begin

   Application.CreateForm(TFormMProv, FormMProv);
   FormMProv.ShowModal;
   FormMProv.Destroy;

end;

procedure TMainForm.ransformacion1Click(Sender: TObject);
var
  Mango, I: Integer;
  ruta_transformacion, SQL, ruta, nombre_archivo: String;
  buttonSelected: Integer;
begin
  SQL := 'select ruta_transformacion from conf_sistema';
  ModuloBD.qSS_Qtransformacion.Close;
  ModuloBD.qSS_Qtransformacion.SQL.Clear;
  ModuloBD.qSS_Qtransformacion.SQL.add(SQL);

  try
    ModuloBD.qSS_Qtransformacion.Open;
  except

  end;

  Mango := FindWindow(nil, 'Modulo de Transformación');
  ruta_transformacion := AnsiReplaceStr(ModuloBD.qSS_Qtransformacion.FieldByName
    ('ruta_transformacion').AsString, '&', '\');

  if Mango = 0 then
  begin

    if FileExists(ruta_transformacion) then
    begin

      ShellExecute(0, nil, PChar(ruta_transformacion), nil, nil, SW_SHOWNORMAL);
      Ttransformacion.Enabled := True;
      Application.Minimize;
    end
    else
    begin

      buttonSelected :=
        messagedlg
        ('Archivo de transformación no existe, ¿Desea agregarlo ahora?',
        mtError, mbOKCancel, 0);

      if buttonSelected = mrOK then
      begin
        OpenDialog1.Execute;
        ruta := OpenDialog1.Filename;
        nombre_archivo := ExtractFileName(ruta);
        ruta_transformacion := ruta;

        if nombre_archivo = 'transformaciones.exe' then
        begin
          SQL := 'update conf_sistema set ruta_transformacion=''' +
            AnsiReplaceStr(ruta, '\', '&') + '''';
          ModuloBD.qSS_Qtransformacion.Close;
          ModuloBD.qSS_Qtransformacion.SQL.Clear;
          ModuloBD.qSS_Qtransformacion.SQL.add(SQL);
          ModuloBD.qSS_Qtransformacion.ExecSQL;

          ShellExecute(0, nil, PChar(ruta_transformacion), nil, nil,
            SW_SHOWNORMAL);
          Ttransformacion.Enabled := True;
          Application.Minimize;

        end
        else
        begin
          Exit;
        end;

      end;

      if buttonSelected = mrCancel then
      begin
        Application.Title := 'Aviso';
        ShowMessage('El modulo de transformación no ha sido cargado');
        Exit;
      end;
    end;
  end
  else
  begin
    Application.Title := 'Aviso';
    ShowMessage('El Modulo de transformación ya se está ejecutando...');
    Ttransformacion.Enabled := True;
    for I := 0 to MainMenu1.Items.Count - 1 do
      MainMenu1.Items[I].Enabled := False;
    ExitBtn.Enabled := False;
  end;

end;

procedure TMainForm.Operadores2Click(Sender: TObject);
var
  squery: string;
begin
  // BY HSB
  { s := 'select codigo,valor,activo from parametro where codigo=244';
    ModuloBD.qSS_Query1.Close;
    ModuloBD.qSS_Query1.SQL.Clear;
    ModuloBD.qSS_Query1.SQL.add(s);
    ModuloBD.qSS_Query1.Open;

    if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then
    begin

    s := 'select conex_cloud from conf_sistema';
    ModuloBD.qSS_Query3.Close;
    ModuloBD.qSS_Query3.SQL.Clear;
    ModuloBD.qSS_Query3.SQL.add(s);
    ModuloBD.qSS_Query3.Open;

    if ModuloBD.qSS_Query3.FieldByName('conex_cloud').AsInteger = 1 then
    begin
    // Application.Title := 'Aviso';
    // ShowMessage('Conexión cloud reestablecida' + chr(13) +
    // 'Debe crear los ARTÍCULOS desde la Web.');
    Application.Title := 'Aviso';
    ShowMessage('La Gestión de los OPERADORES debe ser por el Cloud.');
    Exit;
    end;

    end; }

  Application.CreateForm(TFrmMOperador, FrmMOperador);
  FrmMOperador.ShowModal;
  FrmMOperador.release;
end;

procedure TMainForm.ArticulosFaltantes1Click(Sender: TObject);
begin
  Application.CreateForm(TFormOrdencompra, FormOrdencompra);
  FormOrdencompra.ShowModal;
  FormOrdencompra.release;
end;

procedure TMainForm.Estndar1Click(Sender: TObject);
begin
  Application.CreateForm(TFormOrdencompra1, FormOrdencompra1);
  FormOrdencompra1.ShowModal;
  FormOrdencompra1.release;
end;

procedure TMainForm.Etiquetaarticulosnormales1Click(Sender: TObject);
begin
  Application.CreateForm(TUFrmEtiquetado, UFrmEtiquetado);
  UFrmEtiquetado.ShowModal;
  UFrmEtiquetado.Destroy;

end;

procedure TMainForm.Exentas1Click(Sender: TObject);
var
   s: string;
   Disponible: boolean;
begin

   Disponible := True;

   if Disponible then begin

      s := 'Select f.id_factura,f.nfactura,f.id_proveedor, f.fecha,ROUND(f.total-f.desc_monto+f.recargo_monto,0) as Total,'
          +'f.observacion,p.rut,p.dv,p.nombre '
          +'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.exenta=1 '
          +'order by p.nombre,f.nfactura';

      formatsettings.ShortDateFormat := VSDFRpt;
      Application.CreateForm(TUFrmFacturasExenta, UFrmFacturasExenta);

      UFrmFacturasExenta.qss_FactExE.Close;
      UFrmFacturasExenta.qss_FactExE.SQL.CLEAR;
      UFrmFacturasExenta.qss_FactExE.SQL.Add(s);
      UFrmFacturasExenta.qss_FactExe.Open;

      UFrmFacturasExenta.ShowModal;

      UFrmFacturasExenta.Destroy;

   end;

end;

procedure TMainForm.ExportarLibrodeComprasaTXT1Click(Sender: TObject);
begin
  Application.CreateForm(TfrmReporteComprasVentas, frmReporteComprasVentas);
  frmReporteComprasVentas.ShowModal;
  frmReporteComprasVentas.Destroy;
end;

procedure TMainForm.Congua1Click(Sender: TObject);
Var
   s, SQL : string;
   Disponible : boolean;
begin

   Disponible := True;

   if Disponible then begin

      Application.CreateForm(TFrmMFactura, FrmMFactura);
      FrmMFactura.qSS_QOrden.Close;
      FrmMFactura.qSS_QOrden.SQL.Clear;

      FrmMFactura.qSS_QOrden.SQL.add('Select f.id_factura,f.nfactura,f.id_proveedor, f.fecha,(f.total+f.imp1+f.imp2) as Total,'
                                    +'f.observacion, p.rut,p.dv,p.nombre,f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
                                    +'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.Observacion=''CON GUIA'' order by p.nombre,f.nfactura');

      s := 'update detalle_guia set desc_monto = 0 where desc_monto is null';
      PQueryADO(ModuloBD.qSS, s, 'e', 'Parchando para evitar mal calculo en guias');

      s := 'update detalle_guia set recargo_monto = 0 where recargo_monto is null';
      PQueryADO(ModuloBD.qSS, s, 'e', 'Parchando para evitar mal calculo en guias');

      FrmMFactura.qSS_QOrden.SQL.Text;
      FrmMFactura.qSS_QOrden.Open;
      FrmMFactura.Caption := FrmMFactura.Caption + ' Con Guias de Despacho';
      FrmMFactura.marca.Text := '1';
      FrmMFactura.ShowModal;
      FrmMFactura.Free;

   end;

end;

procedure TMainForm.Singua1Click(Sender: TObject);
var
   s : string;
   Disponible : boolean;
begin

   Disponible := True;

   if Disponible then begin

      formatsettings.ShortDateFormat := VSDFRpt;
      Application.CreateForm(TFrmMFactura, FrmMFactura);

      s := 'Select f.id_factura,f.nfactura,f.id_proveedor,f.fecha,f.total+f.imp1+f.imp2+f.totalflete as Total, '
          +'f.observacion,p.rut,p.dv,p.nombre,f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
          +'from factura f , proveedor p where f.id_proveedor=p.id_proveedor '
          +'and f.Observacion=''SIN GUIA'' and f.exenta=0 order by p.nombre,f.nfactura ';

      FrmMFactura.qSS_QOrden.Close;
      FrmMFactura.qSS_QOrden.SQL.Clear;
      FrmMFactura.qSS_QOrden.SQL.add(s);
      FrmMFactura.qSS_QOrden.Open;

      FrmMFactura.marca.Text := '2';
      FrmMFactura.Caption := FrmMFactura.Caption + ' Sin Guias de Despacho';

      FrmMFactura.ShowModal;
      FrmMFactura.Destroy;

   end;

end;

procedure TMainForm.Cotizaciones1Click(Sender: TObject);
begin

   Application.CreateForm(TFormMCotizacion, FormMCotizacion);
   FormMCotizacion.ShowModal;
   FormMCotizacion.Destroy;

end;

procedure TMainForm.Cocineros1Click(Sender: TObject);
begin

  if USA_VISUALIZADOR_COMANDAS then
  begin
    Application.CreateForm(Tfrmagrega, frmagrega);
    frmagrega.ShowModal;
    frmagrega.Destroy;
  end
  else
  begin
    ShowMessage('No esta disponible esta opción');
  end;

end;

procedure TMainForm.ComparacionOCvsFacturasGuias1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmComparaOCvsFact, FrmComparaOCvsFact);
  FrmComparaOCvsFact.ShowModal;
  FrmComparaOCvsFact.Destroy;
end;

procedure TMainForm.ConfiguaciondeMargen1Click(Sender: TObject);
begin

    Application.CreateForm(TFormMConfMargenes, FormMConfMargenes);

    FormMConfMargenes.ShowModal;

    FormMConfMargenes.Release;

end;

procedure TMainForm.Configuracin1Click(Sender: TObject);
begin

   Application.CreateForm(TFrmMConfigPantalla, FrmMConfigPantalla);
   FrmMConfigPantalla.ShowModal;
   FrmMConfigPantalla.Destroy;

end;


procedure TMainForm.ConfiguracinPantallaVentaDirecta1Click(Sender: TObject);
begin

  Application.CreateForm(TFrmConfPantallaVentaDirecta,
    FrmConfPantallaVentaDirecta);
  FrmConfPantallaVentaDirecta.ShowModal;
  FrmConfPantallaVentaDirecta.Destroy;
end;

procedure TMainForm.ConfSistema1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmRegistro, FrmRegistro);
  FrmRegistro.ShowModal;
  FrmRegistro.Destroy;
end;

procedure TMainForm.GruposMayores1Click(Sender: TObject);
begin

   if USA_SINCRONIZADOR then begin

      Application.Title := 'METHODO S.A.';
      ShowMessage('No puede ocupar este módulo. ' + chr(13)
                + 'Para crear grupos mayores lo debe realizar en el CENTRALIZADOR WEB');
      Exit;

   end
   else begin

      Application.CreateForm(TFrmMGrupoMay, FrmMGrupoMay);
      FrmMGrupoMay.ShowModal;
      FrmMGrupoMay.Destroy;

   end;

end;

procedure TMainForm.GuaDespacho1Click(Sender: TObject);
begin
  _FormArticulo1 := False;
  ValidaPausa.Click;
end;

procedure TMainForm.Familias1Click(Sender: TObject);
var
  s: String;
begin
  // BY HSB
  s := 'select codigo,valor,activo from parametro where codigo=244';
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.SQL.Clear;
  ModuloBD.qSS_Query1.SQL.add(s);
  ModuloBD.qSS_Query1.Open;

  if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then
  begin

    s := 'select conex_cloud from conf_sistema';
    ModuloBD.qSS_Query3.Close;
    ModuloBD.qSS_Query3.SQL.Clear;
    ModuloBD.qSS_Query3.SQL.add(s);
    ModuloBD.qSS_Query3.Open;

    if ModuloBD.qSS_Query3.FieldByName('conex_cloud').AsInteger = 1 then
    begin
      Application.Title := 'Aviso';
      ShowMessage('La Gestión de FAMILIAS Y PRODUCTOS debe ser por el Cloud.');
      Exit;
    end;

  end;

  s := 'update producto set precio1=0 where precio1 is NULL';
  ModuloBD.qSS_QFunInv.Close;
  ModuloBD.qSS_QFunInv.SQL.Clear;
  ModuloBD.qSS_QFunInv.SQL.add(s);
  ModuloBD.qSS_QFunInv.ExecSQL;

  s := 'update producto set precio2=0 where precio2 is NULL';
  ModuloBD.qSS_QFunInv.Close;
  ModuloBD.qSS_QFunInv.SQL.Clear;
  ModuloBD.qSS_QFunInv.SQL.add(s);
  ModuloBD.qSS_QFunInv.ExecSQL;

  s := 'update producto set precio3=0 where precio3 is NULL';
  ModuloBD.qSS_QFunInv.Close;
  ModuloBD.qSS_QFunInv.SQL.Clear;
  ModuloBD.qSS_QFunInv.SQL.add(s);
  ModuloBD.qSS_QFunInv.ExecSQL;

  if USA_SINCRONIZADOR then
  begin
    Application.Title := 'METHODO S.A.';
    ShowMessage('No puede ocupar este módulo. ' + chr(13) +
      'Para crear familia producto lo debe realizar en el CENTRALIZADOR WEB');
    Exit;
  end
  else
  begin
    Application.CreateForm(TFormMFamilia, FormMFamilia);
    FormMFamilia.ShowModal;
    FormMFamilia.Destroy;
  end;

end;

procedure TMainForm.CambiarEstadodePorFacturar1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmCambiaXFacturar, FrmCambiaXFacturar);
  FrmCambiaXFacturar.ShowModal;
  FrmCambiaXFacturar.Destroy;
end;

procedure TMainForm.CambiarEstadodeRanchosPagados1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMCambiaEstadoRanchosPag,
    FrmMCambiaEstadoRanchosPag);
  FrmMCambiaEstadoRanchosPag.ShowModal;
  FrmMCambiaEstadoRanchosPag.Destroy;

end;

procedure TMainForm.CargaClientes1Click(Sender: TObject);
var

   s: string;

begin

   // BY HSB
   s := 'select codigo,valor,activo from parametro where codigo=246';
   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.add(s);
   ModuloBD.qSS_Query1.Open;

   if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then begin

      s := 'Select count(id_mesa) as cuantos from fpago_mesa where tipo_pago='+QuotedStr('RANCHO');
      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.SQL.Clear;
      ModuloBD.qSS_Query1.SQL.add(s);
      ModuloBD.qSS_Query1.Open;

      if ModuloBD.qSS_Query1.FieldByName('cuantos').AsInteger > 0 then begin

         ShowMessage('Se comenzó con la venta de ranchos. No se puede usar esta opcion por el momento!.');
         Exit;

      end;

      Application.CreateForm(TFrmCargaClientes, FrmCargaClientes);
      FrmCargaClientes.ShowModal;
      FrmCargaClientes.Destroy;

   end
   else begin

      Application.CreateForm(TFrmCargaClientes1, FrmCargaClientes1);
      FrmCargaClientes1.ShowModal;
      FrmCargaClientes1.Destroy;

   end;

end;

procedure TMainForm.CashDro1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmCashDro, FrmCashDro);
  FrmCashDro.Panel2.SendToBack;
  FrmCashDro.Panel2.Visible := False;
  Try
    FrmCashDro.qSS_QCash.Open;
    FrmCashDro.ShowModal;
    FrmCashDro.Destroy;
  Except
    Application.Title := 'Advertencia';
    ShowMessage('Existe un error, para mostrar los datos');

  End;

end;

procedure TMainForm.CentroEntrega1Click(Sender: TObject);
begin

   Application.CreateForm(TFmrCentroEntrega, FmrCentroEntrega);
   FmrCentroEntrega.ShowModal;
   FmrCentroEntrega.Destroy;

end;

procedure TMainForm.CentroGasto1Click(Sender: TObject);
begin
  Application.CreateForm(TFmrCentroGasto, FmrCentroGasto);
  FmrCentroGasto.ShowModal;
  FmrCentroGasto.Destroy;

end;

procedure TMainForm.CentroIngreso1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMCentroIngreso, FrmMCentroIngreso);
  FrmMCentroIngreso.ShowModal;
  FrmMCentroIngreso.Destroy;
end;

procedure TMainForm.ClaseProductoCFG1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMClase_Producto_Cfg, FrmMClase_Producto_Cfg);
  FrmMClase_Producto_Cfg.ShowModal;
  FrmMClase_Producto_Cfg.Destroy;
end;

procedure TMainForm.Clasificaciondecompra1Click(Sender: TObject);
begin

  Application.CreateForm(TFrmClasificacionCompra, FrmClasificacionCompra);
  FrmClasificacionCompra.ShowModal;
  FrmClasificacionCompra.Destroy;

end;

procedure TMainForm.ClaseProducto1Click(Sender: TObject);
begin

   if USA_SINCRONIZADOR then begin

      Application.Title := 'METHODO S.A.';
      ShowMessage('No puede ocupar este modulo. ' + chr(13) +
        'Para crear clase producto lo debe realizar en el CENTRALIZADOR WEB');
      Exit;

   end
   else begin

      Application.CreateForm(TFrmMClase_Producto, FrmMClase_Producto);
      FrmMClase_Producto.ShowModal;
      FrmMClase_Producto.Destroy;

   end;

end;

procedure TMainForm.PeriodosdeAtencion1Click(Sender: TObject);
begin

   Application.CreateForm(TFrmMPeriodoAtencion, FrmMPeriodoAtencion);
   FrmMPeriodoAtencion.ShowModal;
   FrmMPeriodoAtencion.Destroy;

end;

procedure TMainForm.FormActivate(Sender: TObject);
var
  SQL, sqlupdate, NombreLog, IdArticulo, IDReceta, mensaje: string;
  I, Mango: Integer;
  fam, prod: boolean;
  Costo, unidad, cantidad_receta: real;
  s: string;
begin
{

   if USA_RECALCULO_COSTO then begin

      if messagedlg('Se va a ejecutar el proceso de Actualizacion de Costo de Recetas. '
                   +#13#13 + ' Este proceso demora mucho tiempo! ' + #13#13
                   +'  ¿Desea Continuar?', mtConfirmation, [mbYes, mbNo], 0, mbYes) = mrYes
      then begin

         mensaje := MainForm.Caption;

         MainForm.Caption := 'Actualizando Costo de Recetas.   Por Favor espere...';

         s := 'select id_receta from receta';

         PQueryADO(ModuloBD.qRecalculaRecetas, s, 'o', '');

         while not(ModuloBD.qRecalculaRecetas.Eof) do begin

           ActualizarCostoReceta(ModuloBD.qRecalculaRecetas.FieldByName('id_receta').AsString);

           s := 'update receta set costo_inicial = costoporcion, subida_cloud=0 where id_receta = ' + ModuloBD.qRecalculaRecetas.FieldByName('id_receta').AsString;

           PQueryADO(ModuloBD.qRecalculaRecetas2, s, 'e', 'Actualizando COSTO-RECETA');

           ModuloBD.qRecalculaRecetas.Next;

         end;

         s := 'select distinct(id_receta) as id from producto where id_receta is not NULL and id_receta<>0';

         PQueryADO(ModuloBD.qRecalculaRecetas, s, 'o', '');

         while not(ModuloBD.qRecalculaRecetas.Eof) do begin

           s := 'select costoporcion from receta where id_receta=' + ModuloBD.qRecalculaRecetas.FieldByName('id').AsString;

           PQueryADO(ModuloBD.qRecalculaRecetas2, s, 'o', '');

           s := 'update producto set subida_cloud=0, costo=' + ModuloBD.qRecalculaRecetas2.FieldByName('costoporcion').AsString
              + ' where id_receta=' + ModuloBD.qRecalculaRecetas.FieldByName('id').AsString;

           PQueryADO(ModuloBD.qRecalculaRecetas2, s, 'e', '');

           ModuloBD.qRecalculaRecetas.Next;

         end;

         MainForm.Caption := mensaje;

      end;

   end;
}

end;

procedure TMainForm.FormasdePago1Click(Sender: TObject);
begin
  Application.CreateForm(TfrmmFormapago, frmmFormapago);
  frmmFormapago.ShowModal;
  frmmFormapago.Destroy;
end;

procedure TMainForm.FormShow(Sender: TObject);
var
  s: string;
begin

   if ModuloBD.sip = '' then begin

     Caption := 'BackOffice ' + Txt_version.Text + ' - [06-08-2025] ';

   end
   else begin

     Caption := 'BackOffice ' + Txt_version.Text + ' - [06-08-2025] - IP: ' + ModuloBD.sip;

   end;

   FrmLogin.ShowModal;

   if   Salir = 1
   then Close;

   FrmLogin.Destroy;

   s := 'select valor from parametro where codigo=105';
   PQueryADO(ModuloBD.qSS_Q1, s, 'o', '');

   if   ModuloBD.qSS_Q1.FieldByName('valor').AsInteger = 1
   then MANDA_MENSAJE := True
   else MANDA_MENSAJE := False;

   s := 'select valor from parametro where codigo=253';
   PQueryADO(ModuloBD.qSS_Q1, s, 'o', '');

   if   ModuloBD.qSS_Q1.FieldByName('valor').AsInteger = 1
   then RazonesAjustebodega1.Visible := True
   else RazonesAjustebodega1.Visible := False;

   s := 'select valor from parametro where codigo=249';
   PQueryADO(ModuloBD.qSS_Q1, s, 'o', '');

   if   ModuloBD.qSS_Q1.FieldByName('valor').AsInteger = 1
   then RebajesporImpresora1.Visible := True
   else RebajesporImpresora1.Visible := False;

   if   not Timer1.Enabled
   then Timer1.Enabled := True;

   if   not tSSTable1.Active
   then tSSTable1.Active := True;


end;

procedure TMainForm.Ayuda1Click(Sender: TObject);
begin
  // Application.HelpJump('indice');
  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TMainForm.PagoFacturas1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmFactProv, FrmFactProv);
  FrmFactProv.ShowModal;
  FrmFactProv.Destroy;
end;

procedure TMainForm.MayorArtculo1Click(Sender: TObject);
begin

   Application.CreateForm(TfrmGMayorArt, frmGMayorArt);
   frmGMayorArt.ShowModal;
   frmGMayorArt.Destroy;

end;

procedure TMainForm.ConsumoDirectoClick(Sender: TObject);
Var
  s: string;
  Disponible: boolean;
begin

  _FormArticulo1 := False;

  if USA_PAUSA_INVENTARIO then begin

     s := 'select cierre_iniciado from conf_sistema';

     ModuloBD.qSS_Qtransformacion.Close;
     ModuloBD.qSS_Qtransformacion.SQL.Clear;
     ModuloBD.qSS_Qtransformacion.SQL.add(s);
     ModuloBD.qSS_Qtransformacion.Open;

     if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').AsInteger = 1 then begin

        Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
        UFrmAlertaInvPausado.ShowModal;
        UFrmAlertaInvPausado.Destroy;
        Exit;

     end;

  end;

  s := 'select cierre_iniciado from conf_sistema';

  ModuloBD.qSS_Qtransformacion.Close;
  ModuloBD.qSS_Qtransformacion.SQL.Clear;
  ModuloBD.qSS_Qtransformacion.SQL.add(s);
  ModuloBD.qSS_Qtransformacion.Open;

  if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').AsInteger = 1 then begin

     Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);

     UFrmAlertaInvPausado.ShowModal;
     UFrmAlertaInvPausado.Destroy;

     Exit;

  end;

  if USA_MULTIUSUARIO then begin

     Disponible := False;

     s := 'select campo9 from sesiones_abiertas';

     ModuloBD.qSS_QFunInv.Close;
     ModuloBD.qSS_QFunInv.SQL.Clear;
     ModuloBD.qSS_QFunInv.SQL.add(s);
     ModuloBD.qSS_QFunInv.Open;

     if ModuloBD.qSS_QFunInv.FieldByName('campo9').AsString = '' then begin

       s := deshabilita_campos;
       ModuloBD.qSS_QFunInv.Close;
       ModuloBD.qSS_QFunInv.SQL.Clear;
       ModuloBD.qSS_QFunInv.SQL.add(s);
       ModuloBD.qSS_QFunInv.ExecSQL;
       Disponible := True;

     end
     else
     if ModuloBD.qSS_QFunInv.FieldByName('campo9').AsString = '0' then begin

       s := deshabilita_campos;
       ModuloBD.qSS_QFunInv.Close;
       ModuloBD.qSS_QFunInv.SQL.Clear;
       ModuloBD.qSS_QFunInv.SQL.add(s);
       ModuloBD.qSS_QFunInv.ExecSQL;
       Disponible := True;

     end
     else begin

       Application.Title := 'METHODO S.A.';
       ShowMessage('Existe otra sesión de BACKOFFICE ocupando la función de Consumos Directos.');
       Disponible := False;

     end;

  end
  else Disponible := True;

  if Disponible then begin

    Application.CreateForm(TFrmMCD, FrmMCD);
    FrmMCD.ShowModal;
    FrmMCD.Free;

  end;

end;

procedure TMainForm.ConsumoInterno1Click(Sender: TObject);
begin

  ShowMessage('Proceso en construcción...');
  Exit;

  Application.CreateForm(TFrmConsumoInterno, FrmConsumoInterno);
  FrmConsumoInterno.ShowModal;
  FrmConsumoInterno.Destroy;
end;

procedure TMainForm.NotaCredtioVenta1Click(Sender: TObject);
begin

  Application.CreateForm(TFrmMAnulaVtaDiasAnt, FrmMAnulaVtaDiasAnt);
  FrmMAnulaVtaDiasAnt.ShowModal;
  FrmMAnulaVtaDiasAnt.Destroy;

end;

procedure TMainForm.NotadeCrdito1Click(Sender: TObject);
var

   s, finicio: string;
   Disponible: boolean;

begin

   ValidaPausa.Click;

   s := 'select cierre_iniciado from conf_sistema';
   ModuloBD.qSS_Qtransformacion.Close;
   ModuloBD.qSS_Qtransformacion.SQL.Clear;
   ModuloBD.qSS_Qtransformacion.SQL.add(s);
   ModuloBD.qSS_Qtransformacion.Open;

   if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').AsInteger = 1 then begin

      Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
      UFrmAlertaInvPausado.ShowModal;
      UFrmAlertaInvPausado.Destroy;

      Exit;

   end;

   if USA_MULTIUSUARIO then begin

      Disponible := False;

      s := 'select campo10 from sesiones_abiertas';
      ModuloBD.qSS_QFunInv.Close;
      ModuloBD.qSS_QFunInv.SQL.Clear;
      ModuloBD.qSS_QFunInv.SQL.add(s);
      ModuloBD.qSS_QFunInv.Open;

      if ModuloBD.qSS_QFunInv.FieldByName('campo10').AsString = '' then begin

         s := deshabilita_campos;
         ModuloBD.qSS_QFunInv.Close;
         ModuloBD.qSS_QFunInv.SQL.Clear;
         ModuloBD.qSS_QFunInv.SQL.add(s);
         ModuloBD.qSS_QFunInv.ExecSQL;

         Disponible := True;

      end
      else
      if ModuloBD.qSS_QFunInv.FieldByName('campo10').AsString = '0' then begin

         s := deshabilita_campos;
         ModuloBD.qSS_QFunInv.Close;
         ModuloBD.qSS_QFunInv.SQL.Clear;
         ModuloBD.qSS_QFunInv.SQL.add(s);
         ModuloBD.qSS_QFunInv.ExecSQL;

         Disponible := True;
      end
      else begin

         Application.Title := 'METHODO S.A.';
         ShowMessage('Existe otra sesión de BACKOFFICE ocupando la función de Notas de Crédito.');
         Disponible := False;

      end;

   end
   else Disponible := True;

   if Disponible then begin

      s := 'select * from periodo';
      PQueryADO(ModuloBD.qSS, s, 'o', 'Menu Nota de Credito:');

      ModuloBD.qSS.last;
      finicio := ' and m.fecha>=''' + FechaBD(ModuloBD.qSS.FieldByName('Finicio').AsDateTime) + '''';

      Application.CreateForm(TFrmNotaAjuste, FrmNotaAjuste);

      Application.CreateForm(TFrmMNotaAjuste, FrmMNotaAjuste);

      ModuloBD.qSS_Qm.Close;
      ModuloBD.qSS_Qm.SQL.Clear;
      ModuloBD.qSS_Qm.SQL.add('select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA,'
                             +'p.nombre, m.borigen, nc.nc_fecha '
                             +'from nota_credito nc, proveedor p, movart m '
                             +'where nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov and '
                             +'(nc.nc_clase=5 or nc.nc_clase=6)' + finicio
                             +' ORDER BY nc.id_mov DESC');
      ModuloBD.qSS_Qm.SQL.Text;
      ModuloBD.qSS_Qm.Open;

      FrmNotaAjuste.gbNota.Visible      := True;
      FrmNotaAjuste.rbCCantidad.Visible := True;
      FrmNotaAjuste.rbCPrecio.Visible   := True;
      FrmNotaAjuste.rbCCantidad.Checked := True;
      FrmNotaAjuste.tipoNotaAjuste      := NOTA_CREDITO;

      FrmMNotaAjuste.Caption := 'Notas de Crédito';

      FrmMNotaAjuste.Edit2.Text := habilita_campos;

      FrmMNotaAjuste.ShowModal;

      FrmMNotaAjuste.Destroy;
      FrmNotaAjuste.Destroy;

   end;

end;

procedure TMainForm.NotadeDbito1Click(Sender: TObject);
var
  s, finicio: string;
  Disponible: boolean;
begin

  if USA_MULTIUSUARIO then
  begin
    Disponible := False;
    s := 'select campo11 from sesiones_abiertas';
    ModuloBD.qSS_QFunInv.Close;
    ModuloBD.qSS_QFunInv.SQL.Clear;
    ModuloBD.qSS_QFunInv.SQL.add(s);
    ModuloBD.qSS_QFunInv.Open;

    if ModuloBD.qSS_QFunInv.FieldByName('campo11').AsString = '' then
    begin
      s := deshabilita_campos;
      ModuloBD.qSS_QFunInv.Close;
      ModuloBD.qSS_QFunInv.SQL.Clear;
      ModuloBD.qSS_QFunInv.SQL.add(s);
      ModuloBD.qSS_QFunInv.ExecSQL;
      Disponible := True;
    end
    else if ModuloBD.qSS_QFunInv.FieldByName('campo11').AsString = '0' then
    begin
      s := deshabilita_campos;
      ModuloBD.qSS_QFunInv.Close;
      ModuloBD.qSS_QFunInv.SQL.Clear;
      ModuloBD.qSS_QFunInv.SQL.add(s);
      ModuloBD.qSS_QFunInv.ExecSQL;
      Disponible := True;
    end
    else
    begin
      Application.Title := 'METHODO S.A.';
      ShowMessage
        ('Existe otra sesión de BACKOFFICE ocupando la función de Notas de Debito.');
      Disponible := False;
    end;
  end
  else
  begin
    Disponible := True;
  end;

  if Disponible then
  begin
    s := 'select * from periodo';
    PQueryADO(ModuloBD.qSS, s, 'o', 'Menu Nota de Credito:');
    ModuloBD.qSS.last;
    finicio := ' and m.fecha>=''' + FechaBD(ModuloBD.qSS.FieldByName('Finicio')
      .AsDateTime) + '''';

    Application.CreateForm(TFrmNotaAjuste, FrmNotaAjuste);
    Application.CreateForm(TFrmMNotaAjuste, FrmMNotaAjuste);

    ModuloBD.qSS_Qm.Close;
    ModuloBD.qSS_Qm.SQL.Clear;
    ModuloBD.qSS_Qm.SQL.add
      ('select cast(nc.id_mov as char) as id_mov, p.nombre, m.borigen, nc.nc_fecha '
      + ' from nota_credito nc, proveedor p, movart m where ' +
      ' nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov and ' +
      ' (nc.nc_clase=7 OR nc.nc_clase=11) ' + finicio +
      ' ORDER BY nc.id_mov DESC');
    ModuloBD.qSS_Qm.Open;

    FrmNotaAjuste.esNotaAjuste := False;
    FrmNotaAjuste.tipoNotaAjuste := NOTA_DEBITO;

    FrmMNotaAjuste.Caption := 'Notas de Débito';
    FrmNotaAjuste.Caption := 'Notas de Débito';
    // FrmMNotaAjuste.Edit2.Text:='update sesiones_abiertas set campo11="0"';
    FrmMNotaAjuste.Edit2.Text := habilita_campos;

    FrmMNotaAjuste.ShowModal;
    FrmMNotaAjuste.Destroy;
    FrmNotaAjuste.Destroy;
  end;
end;

procedure TMainForm.A1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmVencimientoProductos, FrmVencimientoProductos);
  FrmVencimientoProductos.ShowModal;
  FrmVencimientoProductos.Destroy;

end;

procedure TMainForm.a2Click(Sender: TObject);
begin
  Application.CreateForm(TfrmAdminClientes_v2, frmAdminClientes_v2);
  frmAdminClientes_v2.ShowModal;
  frmAdminClientes_v2.Destroy;
end;

procedure TMainForm.AjusteBodega1Click(Sender: TObject);
var
  s, finicio: string;
  Disponible: boolean;
begin

   // ShowMessage('Esta opción, aun no esta valida para SQL SERVER');

   _FormArticulo1 := False;

   if USA_PAUSA_INVENTARIO then begin

      s := 'select cierre_iniciado from conf_sistema';

      ModuloBD.qSS_Qtransformacion.Close;
      ModuloBD.qSS_Qtransformacion.SQL.Clear;
      ModuloBD.qSS_Qtransformacion.SQL.add(s);

      ModuloBD.qSS_Qtransformacion.Open;

      if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').AsInteger = 1 then begin

         Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
         UFrmAlertaInvPausado.ShowModal;
         UFrmAlertaInvPausado.Destroy;
         Exit;

      end;

   end;

   if USA_MULTIUSUARIO then begin

      Disponible := False;

      s := 'select campo12 from sesiones_abiertas';

      ModuloBD.qSS_QFunInv.Close;
      ModuloBD.qSS_QFunInv.SQL.Clear;
      ModuloBD.qSS_QFunInv.SQL.add(s);

      ModuloBD.qSS_QFunInv.Open;

      if ModuloBD.qSS_QFunInv.FieldByName('campo12').AsString = '' then begin

         s := deshabilita_campos;

         ModuloBD.qSS_QFunInv.Close;
         ModuloBD.qSS_QFunInv.SQL.Clear;
         ModuloBD.qSS_QFunInv.SQL.add(s);

         ModuloBD.qSS_QFunInv.ExecSQL;

         Disponible := True;

      end
      else
      if ModuloBD.qSS_QFunInv.FieldByName('campo12').AsString = '0' then begin

         s := deshabilita_campos;

         ModuloBD.qSS_QFunInv.Close;
         ModuloBD.qSS_QFunInv.SQL.Clear;
         ModuloBD.qSS_QFunInv.SQL.add(s);

         ModuloBD.qSS_QFunInv.ExecSQL;

         Disponible := True;

      end
      else begin

         Application.Title := 'METHODO S.A.';

         ShowMessage('Existe otra sesión de BACKOFFICE ocupando la función de Ajustes de Bodega.');

         Disponible := False;

      end;

   end
   else Disponible := True;

   if Disponible then begin

      s := 'select * from periodo';

      PQueryADO(ModuloBD.qSS, s, 'o', 'Menu Nota de Credito:');

      ModuloBD.qSS.last;

      finicio := ' and m.fecha>=''' + FechaBD(ModuloBD.qSS.FieldByName('Finicio').AsDateTime) + '''';

      Application.CreateForm(TFrmNotaAjuste, FrmNotaAjuste);

      Application.CreateForm(TFrmMNotaAjuste, FrmMNotaAjuste);

      FrmMNotaAjuste.Editar.Enabled := False;

      FrmMNotaAjuste.qSS_Qm.Close;
      FrmMNotaAjuste.qSS_Qm.SQL.Clear;
      FrmMNotaAjuste.qSS_Qm.SQL.add('select cast(nc.id_mov as char) as id_mov,nc.id_notacredito,nc.ESTADO_AJUSTE_BODEGA,  p.nombre, (m.bdestino) as borigen, nc.nc_fecha '
                                  + 'from nota_credito nc, proveedor p, movart m where '
                                  + 'nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov '
                                  + 'and (nc.nc_clase=8 or nc.nc_clase=12)' + finicio
                                  + ' ORDER BY nc.id_mov DESC');

      FrmMNotaAjuste.qSS_Qm.Open;

      FrmNotaAjuste.gbNota.Visible      := False;
      FrmNotaAjuste.esNotaAjuste        := True;
      FrmNotaAjuste.rbCCantidad.Checked := True;
      FrmNotaAjuste.tipoNotaAjuste      := NOTA_AJUSTE;

      FrmMNotaAjuste.Caption := 'Ajustes Bodega';

      FrmMNotaAjuste.Edit2.Text := habilita_campos;

      FrmMNotaAjuste.ShowModal;

      FrmMNotaAjuste.Destroy;

      FrmNotaAjuste.Destroy;

   end;

end;

function TMainForm.alertamargenes: boolean;
begin

  Result:=False;

  ModuloBD.Qryexecute2.Close;

  ModuloBD.Qryexecute2.SQL.Text :=
    '  SELECT  p.id_producto, p.descripcion, p.precio1,' +
    '    0 as precio2, 0 as precio3, r.id_receta,  r.costoporcion '
    + 'FROM                                                                              '
    + '    producto p                                                                    '
    + 'LEFT JOIN                                                                         '
    + '    receta r                                                                      '
    + '    ON p.id_receta = r.id_receta                                                  '
    + 'WHERE                                                                             '
    + '    r.costoporcion IS NOT NULL AND                                                '
    + '    ABS(p.precio1 - r.costoporcion) / NULLIF(r.costoporcion, 0) <= (select margen_precio1/100 from auditar_margen_familia) '
    + '    union                                                                                                             '
    + 'SELECT   p.id_producto, p.descripcion, 0 as precio1, p.precio2,' +
    '    0 as precio3,  r.id_receta, r.costoporcion '+
    'FROM                                                                 ' +
    '    producto p                                                       ' +
    'LEFT JOIN                                                            ' +
    '    receta r                                                         ' +
    '    ON p.id_receta = r.id_receta                                     ' +
    'WHERE                                                                ' +
    '    r.costoporcion IS NOT NULL AND                                   ' +
    '    ABS(p.precio2 - r.costoporcion) / NULLIF(r.costoporcion, 0) <= (select margen_precio2/100 from auditar_margen_familia) '
    + 'union                                                         ' +
    'SELECT   p.id_producto, p.descripcion,  0 as precio1,0 as precio2, ' +
    '   p.precio3,   r.id_receta,  r.costoporcion       '
    + 'FROM                                                                                 '
    + '    producto p                                                                       '
    + 'LEFT JOIN                                                                            '
    + '    receta r                                                                         '
    + '    ON p.id_receta = r.id_receta                                                     '
    + 'WHERE                                                                                '
    + '    r.costoporcion IS NOT NULL AND                                                    '
    + '    ABS(p.precio3 - r.costoporcion) / NULLIF(r.costoporcion, 0) <= (select margen_precio3/100 from auditar_margen_familia) ';

  ModuloBD.Qryexecute2.Open;

  if ModuloBD.Qryexecute2.RecordCount > 0 then
    Result := True;


end;

procedure TMainForm.AlertEventosAbiertosButtonClick(Sender: TObject;
  AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);

var
   mesactual: integer;
   eestado1, eestado2: string;
 begin
   case AButtonIndex of

     0:
       begin
         AlertEventosAbiertos.close(AAlertWindow);
       end;
     1:
       begin
         Application.CreateForm(TFrmRptEventosPend, FrmRptEventosPend);

         mesactual := MonthOf(Date);
         eestado1 := '3A06D7A6-3BA6-431C-BDA4-9B2F907C7F8E'; // aprobado
         eestado2 := 'A5EE060C-0783-422D-A4BC-A9A0E69AB11B'; // realizado

         FrmRptEventosPend.memeventos.close;
         FrmRptEventosPend.memeventos.Open;
         FrmRptEventosPend.memeventos.EmptyDataSet;

         // Query 1
         qryeventos.close;
         qryeventos.SQL.Text :=
           'SELECT  eventos.solicitud.*,  eventos.nota_de_pedido.id_nota_de_pedido '
           + 'FROM  eventos.solicitud ' +
           'LEFT OUTER JOIN eventos.nota_de_pedido ON (eventos.solicitud.id_solicitud = eventos.nota_de_pedido.id_solicitud) '
           + 'WHERE eventos.nota_de_pedido.estado=1 AND ' +
           'eventos.nota_de_pedido.id_nota_de_pedido is not null AND ' +
           'month(eventos.solicitud.fecha_expiracion)=' + IntToStr(mesactual) +
           ' AND eventos.solicitud.id_estado_solicitud =' + QuotedStr(eestado1);

         qryeventos.Open;

         qryeventos.first;

         while not qryeventos.Eof do
         begin

           FrmRptEventosPend.memeventos.append;

           FrmRptEventosPend.memeventosnumero.AsInteger :=
             qryeventos.FieldByName('correlativo').AsInteger;
           FrmRptEventosPend.memeventosfecha_expiracion.AsDateTime :=
             qryeventos.FieldByName('fecha_expiracion').AsDateTime;

           FrmRptEventosPend.memeventos.Post;

           qryeventos.Next;

         end;

         // Query 2
         qryeventos.close;
         qryeventos.SQL.Text :=
           'SELECT  eventos.solicitud.*,  eventos.nota_de_pedido.id_nota_de_pedido, eventos.devolucion.id_devolucion '
           + 'FROM  eventos.solicitud ' +
           'LEFT OUTER JOIN eventos.nota_de_pedido ON (eventos.solicitud.id_solicitud = eventos.nota_de_pedido.id_solicitud) '
           + 'LEFT OUTER JOIN eventos.devolucion ON (eventos.solicitud.id_solicitud = eventos.devolucion.id_solicitud) '
           + 'WHERE eventos.nota_de_pedido.estado=1 AND ' +
           'eventos.devolucion.id_devolucion IS NULL AND ' +
           'eventos.nota_de_pedido.id_nota_de_pedido is not null AND ' +
           'month(eventos.solicitud.fecha_expiracion)=' + IntToStr(mesactual) +
           ' AND  eventos.solicitud.id_estado_solicitud =' +
           QuotedStr(eestado2);

         qryeventos.Open;

         qryeventos.first;

         while not qryeventos.Eof do
         begin

           FrmRptEventosPend.memeventos.append;

           FrmRptEventosPend.memeventosnumero.AsInteger :=
             qryeventos.FieldByName('correlativo').AsInteger;
           FrmRptEventosPend.memeventosfecha_expiracion.AsDateTime :=
             qryeventos.FieldByName('fecha_expiracion').AsDateTime;

           FrmRptEventosPend.memeventos.Post;

           qryeventos.Next;

         end;

         FrmRptEventosPend.tSSTable1.close;

         FrmRptEventosPend.tSSTable1.Open;

         FrmRptEventosPend.memeventos.IndexFieldNames := 'fecha_expiracion';

         FrmRptEventosPend.memeventos.first;

         FrmRptEventosPend.quickrep1.preview;

         FreeAndNil(FrmRptEventosPend);

         FrmAlarmaEventosAbiertos.close;
       end;
   end;

 end;

 procedure TMainForm.AlertFacturaButtonClick(Sender: TObject;
  AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);
begin

  case AButtonIndex of
     0:
       begin
         AlertFactura.close(AAlertWindow);
      end;
  end;

end;

procedure TMainForm.AlertFrmVencimientoProductosButtonClick(Sender: TObject;
  AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);
begin
 case AButtonIndex of
     0:
       begin

        Application.CreateForm(TFrmAlertaProdVencimiento, FrmAlertaProdVencimiento);

        FrmAlertaProdVencimiento.show;

        AlertFrmVencimientoProductos.close(AAlertWindow);

 
       end;
     1:
       begin

         AlertFrmVencimientoProductos.close(AAlertWindow);

       end;
     2:
       begin
           Application.CreateForm(Trptproductosvencidos,rptproductosvencidos);
       s:=' select al.folio_produccion as folio, al.id_articulo as ID_ARTICULO,ar.nombre as NOMBRE, el.descripcion_elab as ESTADO,al.cantidad as cantidad,'
        +'un.nombre as unidad, al.fecha_vencimiento as vencimiento '
        +'from almacenamiento al, articulo ar, estado_elaboracion el, conversion_unid cu, unidad un where '
        +'ar.id_articulo=al.id_articulo and el.id_elaboracion=al.tipo_elaboracion and cu.id_articulo=al.id_articulo and al.fecha_vencimiento>='''+fechav+''''
        +' and fecha_vencimiento<='''+fechad+''' and un.id_unidad=cu.id_unid_inventario '
        +'order by al.folio_produccion asc ';

      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.SQL.Clear;
      ModuloBD.qSS_Query1.SQL.Add(s);
      ModuloBD.qSS_Query1.Open;
      rptproductosvencidos.QuickRep1.Preview;
      rptproductosvencidos.Destroy;
       end;
   end;

end;

procedure TMainForm.AlertMargenButtonClick(Sender: TObject;
  AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);
begin

 Application.CreateForm(TFormAlertaBajoMargenes, FormAlertaBajoMargenes);

 FormAlertaBajoMargenes.Show;

 AlertMargen.Close(AAlertWindow);

end;

procedure TMainForm.AlertNotaAjusteButtonClick(Sender: TObject;
  AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);
begin
 case AButtonIndex of
     0:
       begin
         AlertNotaAjuste.close(AAlertWindow);
       end;
     1:
       begin

       UFrmAlertaNotaAjuste.Close;
       Application.CreateForm(TUFrmAlertaNotaAjuste, UFrmAlertaNotaAjuste);
       //UFrmAlertaNotaAjuste.CheckBox1.Checked:=True;
       UFrmAlertaNotaAjuste.ShowModal;

       end;
   end;

end;

procedure TMainForm.AlertNotaPedidoButtonClick(Sender: TObject;
  AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);
begin
 case AButtonIndex of
     0:
       begin
         AlertNotaPedido.close(AAlertWindow);
       end;
     1:
       begin

       Application.CreateForm(TFrmNotaPedidoBodega, FrmNotaPedidoBodega);
       FrmNotaPedidoBodega.CheckBox1.Checked:=True;
       FrmNotaPedidoBodega.ShowModal;

       end;
   end;

end;

procedure TMainForm.AlertProduccionButtonClick(Sender: TObject;
  AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);
begin
  case AButtonIndex of
     0:
       begin
         AlertProduccion.close(AAlertWindow);
       end;
   end;

 end;

 procedure TMainForm.AlertProductoSinRecetaButtonClick(Sender: TObject;
  AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);
begin

 case AButtonIndex of
     0:
       begin

         Application.CreateForm(TFrmAlertaProdSinReceta, FrmAlertaProdSinReceta);

         FrmAlertaProdSinReceta.Show;

         AlertProductoSinReceta.close(AAlertWindow);


       end;
     1:
       begin

         AlertProductoSinReceta.close(AAlertWindow);

       end;
     2:
       begin

       Application.CreateForm(TUfrmRptProductoSinReceta,UFrmRptProductoSinReceta);
        UFrmRptProductoSinReceta.qSS_Query1.open;
        UFrmRptProductoSinReceta.quickrep1.preview;
        UFrmRptProductoSinReceta.free;
        UFrmRptProductoSinReceta.ShowModal;
       end;
   end;

end;

procedure TMainForm.AlertStockCriticoButtonClick(Sender: TObject;
  AAlertWindow: TdxAlertWindow; AButtonIndex: Integer);
begin


   case AButtonIndex of
     0:
       begin
         AlertStockCritico.close(AAlertWindow);
       end;
     1:
       begin

         Application.CreateForm(TFrmRptStockCritico, FrmRptStockCritico);
         FrmRptStockCritico.qSS_Query1.Open;
         FrmRptStockCritico.quickrep1.preview;
         FrmRptStockCritico.Free;
         FrmRptStockCritico.ShowModal;

       end;
   end;

 end;

 procedure TMainForm.ApplicationEvents1Exception(Sender: TObject; E: Exception);
var

   mensaje: string;
   Filename: string;
   LogFile: TextFile;

begin

   Filename := ExtractFilePath(ParamStr(0)) + 'Error.log';

   AssignFile(LogFile, Filename);

   if FileExists(Filename)
   then append(LogFile)
   else Rewrite(LogFile);

   Writeln(LogFile, DateTimeToStr(Now) + '  ==> ' + Screen.Activeform.Name + ': ' + E.Message);

   CloseFile(LogFile);

end;

procedure TMainForm.SinOrdendeCompra1Click(Sender: TObject);
var

  s: string;
  Disponible: boolean;

begin

   if USA_MULTIUSUARIO then begin

      Disponible := False;

      s := 'select campo7 from sesiones_abiertas';

      ModuloBD.qSS_QFunInv.Close;
      ModuloBD.qSS_QFunInv.SQL.Clear;
      ModuloBD.qSS_QFunInv.SQL.add(s);
      ModuloBD.qSS_QFunInv.Open;

      if ModuloBD.qSS_QFunInv.FieldByName('campo7').AsString = '' then begin

         ModuloBD.qSS_QFunInv.SQL.Clear;
         ModuloBD.qSS_QFunInv.SQL.add(s);
         ModuloBD.qSS_QFunInv.ExecSQL;
         Disponible := True;

      end
      else
      if ModuloBD.qSS_QFunInv.FieldByName('campo7').AsString = '0' then begin

         ModuloBD.qSS_QFunInv.Close;
         ModuloBD.qSS_QFunInv.SQL.Clear;
         ModuloBD.qSS_QFunInv.SQL.add(s);
         ModuloBD.qSS_QFunInv.ExecSQL;
         Disponible := True;

      end
      else begin

         Application.Title := 'METHODO S.A.';
         ShowMessage('Existe otra sesión de BACKOFFICE ocupando la función de Guías.');
         Disponible := False;

      end;

   end
   else Disponible := True;

   if Disponible then begin

      Application.CreateForm(TFrmMGuiasinOrden, FrmMGuiasinOrden);
      FrmMGuiasinOrden.ShowModal;
      FrmMGuiasinOrden.Destroy;

   end;

end;

procedure TMainForm.StockMinimoMaximo1Click(Sender: TObject);
begin

  Application.CreateForm(TFrmMantenedorStock, FrmMantenedorStock);
  FrmMantenedorStock.ShowModal;
  FrmMantenedorStock.Destroy;

end;

procedure TMainForm.ConOrdendeCompra1Click(Sender: TObject);
var

  s: string;
  Disponible: boolean;

begin

   Disponible := True;

   if Disponible then begin

      Application.CreateForm(TFormMGuia, FormMGuia);
      FormMGuia.ShowModal;
      FormMGuia.Destroy;

   end;

end;

procedure TMainForm.PerodosdeVenta1Click(Sender: TObject);
begin

   Application.CreateForm(TFrmMPeriodoVenta, FrmMPeriodoVenta);
   FrmMPeriodoVenta.ShowModal;
   FrmMPeriodoVenta.Destroy;

end;

procedure TMainForm.frmProductoStockClick(Sender: TObject);
begin
  Application.CreateForm(TfrmConfProductosLineaStock, frmConfProductosLineaStock);
  frmConfProductosLineaStock.ShowModal;
  frmConfProductosLineaStock.Destroy;
end;

procedure TMainForm.Produccin1Click(Sender: TObject);
var
  s: string;
  Disponible: boolean;
begin

   _FormArticulo1 := False;

   if USA_PAUSA_INVENTARIO then begin

      s := 'select cierre_iniciado from conf_sistema';

      ModuloBD.qSS_Qtransformacion.Close;
      ModuloBD.qSS_Qtransformacion.SQL.Clear;
      ModuloBD.qSS_Qtransformacion.SQL.add(s);
      ModuloBD.qSS_Qtransformacion.Open;

      if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').AsInteger = 1 then begin

         Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
         UFrmAlertaInvPausado.ShowModal;
         UFrmAlertaInvPausado.Destroy;
         Exit;

      end;

   end;

   if USA_MULTIUSUARIO then begin

      Disponible := False;

      s := 'select campo13 from sesiones_abiertas';

      ModuloBD.qSS_QFunInv.Close;
      ModuloBD.qSS_QFunInv.SQL.Clear;
      ModuloBD.qSS_QFunInv.SQL.add(s);
      ModuloBD.qSS_QFunInv.Open;

      if ModuloBD.qSS_QFunInv.FieldByName('campo13').AsString = '' then begin

         s := deshabilita_campos;

         ModuloBD.qSS_QFunInv.Close;
         ModuloBD.qSS_QFunInv.SQL.Clear;
         ModuloBD.qSS_QFunInv.SQL.add(s);
         ModuloBD.qSS_QFunInv.ExecSQL;

         Disponible := True;

      end
      else
      if ModuloBD.qSS_QFunInv.FieldByName('campo13').AsString = '0' then begin

         s := deshabilita_campos;

         ModuloBD.qSS_QFunInv.Close;
         ModuloBD.qSS_QFunInv.SQL.Clear;
         ModuloBD.qSS_QFunInv.SQL.add(s);
         ModuloBD.qSS_QFunInv.ExecSQL;

         s := 'update conecciones set subestado2=13 where upper(nombre_pc)='''+uppercase(PC_NAME)+'''';

         ModuloBD.qSS_QFunInv.Close;
         ModuloBD.qSS_QFunInv.SQL.Clear;
         ModuloBD.qSS_QFunInv.SQL.add(s);
         ModuloBD.qSS_QFunInv.ExecSQL;

         Disponible := True;

      end
      else begin

         Application.Title := 'METHODO S.A.';
         ShowMessage('Existe otra sesión de BACKOFFICE ocupando la función de Producción');
         Disponible := False;

      end;

   end
   else Disponible := True;

   if Disponible then begin

      Application.CreateForm(TFrmMProduccionArticulos, FrmMProduccionArticulos);
      FrmMProduccionArticulos.ShowModal;
      FrmMProduccionArticulos.Destroy;

   end;

end;

procedure TMainForm.RazonesAjustebodega1Click(Sender: TObject);
begin

  // razones ajustes de bodega
  Application.CreateForm(TFrmMRazonesAjustebodega, FrmMRazonesAjustebodega);
  FrmMRazonesAjustebodega.ShowModal;
  FrmMRazonesAjustebodega.Destroy;

end;

procedure TMainForm.Razonesdeeliminacin1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmRazones, FrmRazones);
  FrmRazones.ShowModal;
  FrmRazones.Destroy;
end;

procedure TMainForm.NotasCrditoVenta1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmEmiteNotaCredito, FrmEmiteNotaCredito);
  FrmEmiteNotaCredito.ShowModal;
  FrmEmiteNotaCredito.Destroy;
end;

procedure TMainForm.Factura1Click(Sender: TObject);
begin
  _FormArticulo1 := False;
  ValidaPausa.Click;
end;

procedure TMainForm.FacturacinGuasDespacho1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmFacturaGuias, FrmFacturaGuias);
  FrmFacturaGuias.ShowModal;
end;

procedure TMainForm.FacturaClick(Sender: TObject);
begin
  _FormArticulo1 := False;
end;

procedure TMainForm.NotadeCrditoGlosaLibre1Click(Sender: TObject);
begin
  Application.CreateForm(TfrmNotaCreditoGL_main, frmNotaCreditoGL_main);
  frmNotaCreditoGL_main.ShowModal;
  frmNotaCreditoGL_main.Destroy;
end;

procedure TMainForm.NotadeDbitoGlosaLibre1Click(Sender: TObject);
begin
  Application.CreateForm(TfrmNotaDebitoGL_main, frmNotaDebitoGL_main);
  frmNotaDebitoGL_main.ShowModal;
  frmNotaDebitoGL_main.Destroy;
end;

procedure TMainForm.NotadePedidoBodega1Click(Sender: TObject);
var

   s: string;

begin

   if   not DirectoryExists('Nota Pedido')
   then MKdir('Nota Pedido');

   VALIDADO := True;

   if VALIDADO = False then begin

      Application.Title := 'METHODO S.A.';
      if messagedlg('No ha sido validada la casilla de envio'
                   + #13#13
                   +' Las Notas de pedido seran '
                   + #13#13
                   +'enviadas desde servicios@methodo.cl '
                   + #13#13
                   + '  ¿Desea Continuar?',
                   mtConfirmation, [mbYes, mbNo], 0, mbYes) = mrYes
      then VALIDADO := True;

   end
   else VALIDADO := True;

   Application.CreateForm(TFrmNotaPedidoBodega, FrmNotaPedidoBodega);
   FrmNotaPedidoBodega.ShowModal;

end;

procedure TMainForm.ConOrdendeCompra2Click(Sender: TObject);
var
  s: string;
  Disponible: boolean;
begin

   formatsettings.ShortDateFormat := VSDFRpt;

   Application.CreateForm(TFrmMFactura, FrmMFactura);

   FrmMFactura.qSS_QOrden.Close;
   FrmMFactura.qSS_QOrden.SQL.Clear;
   FrmMFactura.qSS_QOrden.SQL.add('Select f.id_factura, f.nfactura, f.id_proveedor, f.fecha,f.total+f.imp1+f.imp2 as Total, '
                                + 'f.observacion, p.rut, p.dv, p.nombre, f.observacionUsuario, f.id_facturacentralizador, f.estadocentralizador '
                                + 'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.Observacion=''CON OC'' order by p.nombre,f.nfactura');

   FrmMFactura.qSS_QOrden.Open;

   FrmMFactura.marca.Text := '3';

   FrmMFactura.Caption := FrmMFactura.Caption + ' Con Orden de Compra';

   FrmMFactura.ShowModal;

   FrmMFactura.Destroy;

end;

procedure TMainForm.ConfRazonesdeMerma1Click(Sender: TObject);
begin

  // razones de merma (1)
  Application.CreateForm(TfrmMerma_main, frmMerma_main);
  frmMerma_main.ShowModal;
  frmMerma_main.Destroy;

end;

procedure TMainForm.MantenedordeHorariodeCierre1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmHoraCierre, FrmHoraCierre);
  FrmHoraCierre.ShowModal;
  FrmHoraCierre.Destroy;
end;

procedure TMainForm.Manuales1Click(Sender: TObject);
var
  Filename: string;
  Info: TShellExecuteInfo;
begin

  // Filename := 'https://drive.google.com/drive/folders/1dCYE74I4giUmWb1CfDJO2O5J1a1zLulo';
  s := 'select URL_MANUALES from conf_sistema';
  PQueryADO(ModuloBD.qSS, s, 'o', '');

  Filename := ModuloBD.qSS.FieldByName('URL_MANUALES').AsString;
  FillChar(Info, Sizeof(Info), #0);
  Info.cbSize := Sizeof(Info);
  Info.fMask := SEE_MASK_DEFAULT;
  Info.lpFile := PWideChar(Trim(Filename));
  Info.nShow := SW_NORMAL;
  Win32Check(ShellExecuteEx(@Info));

end;

procedure TMainForm.Arqueodecaja1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMArqueoCaja, FrmMArqueoCaja);
  FrmMArqueoCaja.ShowModal;
end;

procedure TMainForm.Artculos1Click(Sender: TObject);
begin
  // BY HSB
  s := 'select codigo,valor,activo from parametro where codigo=244';
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.SQL.Clear;
  ModuloBD.qSS_Query1.SQL.add(s);
  ModuloBD.qSS_Query1.Open;

  if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then
  begin

    s := 'select conex_cloud from conf_sistema';
    ModuloBD.qSS_Query3.Close;
    ModuloBD.qSS_Query3.SQL.Clear;
    ModuloBD.qSS_Query3.SQL.add(s);
    ModuloBD.qSS_Query3.Open;

    if ModuloBD.qSS_Query3.FieldByName('conex_cloud').AsInteger = 1 then
    begin
      // Application.Title := 'Aviso';
      // ShowMessage('Conexión cloud reestablecida' + chr(13) +
      // 'Debe crear los ARTÍCULOS desde la Web.');
      Application.Title := 'Aviso';
      ShowMessage('La Gestión de los ARTÍCULOS debe ser por el Cloud.');
      Exit;
    end;

  end;

  ValidaPausa.Click;
end;

procedure TMainForm.ArtculosenStockCrtico1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmRptArticulosStockCritico,
    FrmRptArticulosStockCritico);
  FrmRptArticulosStockCritico.qSS_qArtStockC.Open;
  FrmRptArticulosStockCritico.StockCritico.Preview;
end;

procedure TMainForm.Timer1Timer(Sender: TObject);
var

   sidcomision, eestado1, eestado2, s, fechav, fechad, NombreLog: string;
   fecha: Tdatetime;
   mesactual: Integer;
   mostraralerta: boolean;

begin

   // BY HSB
   Timer1.Enabled := False;
   fecha := Now;
   mesactual := MonthOf(Date);
   mostraralerta := False;

   // BY HSB EVENTOS ABIERTOS
   // A5EE060C-0783-422D-A4BC-A9A0E69AB11B:     Realizado
   // 7CD42EA1-52BE-4BEB-8888-FB3EDD7ECA70:     Realizado y no pagado

   // By HSB Alerta Margenes
   if (alertamargenes) and (MUESTRA_ALARMA_MARGENES)   then begin

      MUESTRA_ALARMA_MARGENES:=FALSE;

      AAlertWindow := AlertMargen.Show('Precios debajo del Margen Objetivo','Existen productos con precios por debajo del Margen Objetivo ', 0);

      AAlertWindow.Top := AAlertWindow.Top;

      AAlertWindow.Left := 1100;//AlertaPosicion - 140;

      AAlertWindow.Tag := 1;

   end;

   if MUESTRA_ALARMA_EVENTOS then begin

      MUESTRA_ALARMA_EVENTOS := False;

      eestado1 := '3A06D7A6-3BA6-431C-BDA4-9B2F907C7F8E'; // aprobado
      eestado2 := 'A5EE060C-0783-422D-A4BC-A9A0E69AB11B'; // realizado

      s := 'select ID_COMISION from conf_sistema';

      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.Clear;
      ModuloBD.qSS_Q1.SQL.add(s);
      ModuloBD.qSS_Q1.Open;

      sidcomision := ModuloBD.qSS_Q1.FieldByName('ID_COMISION').AsString;

      // sidcomision := '{E0047272-7D5D-4FA1-8D39-97263202DCB1}';

      // ModuloBD.bd_sqlserver_Inosoft.Connected := False;
      // ModuloBD.bd_sqlserver_Inosoft.Connected := True;

      // Query 1
      qryeventos.Close;
      qryeventos.SQL.Text := 'SELECT eventos.solicitud.*,  eventos.nota_de_pedido.id_nota_de_pedido '
                           + 'FROM eventos.solicitud '
                           + 'LEFT OUTER JOIN eventos.nota_de_pedido ON (eventos.solicitud.id_solicitud = eventos.nota_de_pedido.id_solicitud) '
                           + 'WHERE eventos.nota_de_pedido.estado=1 AND '
                           + 'eventos.nota_de_pedido.id_nota_de_pedido is not null AND '
                           + 'month(eventos.solicitud.fecha_expiracion)=' + IntToStr(mesactual)
                           + ' AND  eventos.solicitud.id_estado_solicitud =' + QuotedStr(eestado1);

      qryeventos.Open;

      if   qryeventos.RecordCount > 0
      then mostraralerta := True;

      // Query 2
      qryeventos.Close;
      qryeventos.SQL.Text := 'SELECT  eventos.solicitud.*,  eventos.nota_de_pedido.id_nota_de_pedido, eventos.devolucion.id_devolucion '
                           + 'FROM  eventos.solicitud '
                           + 'LEFT OUTER JOIN eventos.nota_de_pedido ON (eventos.solicitud.id_solicitud = eventos.nota_de_pedido.id_solicitud) '
                           + 'LEFT OUTER JOIN eventos.devolucion ON (eventos.solicitud.id_solicitud = eventos.devolucion.id_solicitud) '
                           + 'WHERE eventos.nota_de_pedido.estado=1 AND '
                           + 'eventos.devolucion.id_devolucion IS NULL AND '
                           + 'eventos.nota_de_pedido.id_nota_de_pedido is not null AND '
                           + 'month(eventos.solicitud.fecha_expiracion)=' + IntToStr(mesactual)
                           + ' AND eventos.solicitud.id_estado_solicitud =' + QuotedStr(eestado2);

      qryeventos.Open;

      if   qryeventos.RecordCount > 0
      then mostraralerta := True;

      if mostraralerta then begin

         AAlertWindow := AlertEventosAbiertos.Show('Eventos sin Terminar','Existen Eventos sin Terminar ', 0);

         AAlertWindow.Top := AAlertWindow.Top - 140;

         AAlertWindow.Left := 1100;//AlertaPosicion - 140;

         AlertaPosicion := AAlertWindow.Top;

         AAlertWindow.Tag := 2;

     //   Application.CreateForm(TFrmAlarmaEventosAbiertos, FrmAlarmaEventosAbiertos);

     //   FrmAlarmaEventosAbiertos.ShowModal;

      //  FrmAlarmaEventosAbiertos.Destroy;

      end;

   end;

   if MUESTRA_ALARMA then begin

      MUESTRA_ALARMA := False;

      s := 'SELECT sb.id_articulo, a.nombre, sb.cantidad, a.SMIN, b.NOMBRE '
         + 'FROM stock_bodega sb inner join articulo a on sb.id_articulo=a.id_articulo '
         + 'left join bodega b on sb.id_bodega=b.id_bodega '
         + 'inner join conversion_unid cu on cu.id_articulo=sb.id_articulo '
         + 'inner join unidad u on u.id_unidad=cu.id_unid_inventario '
         + 'where sb.cantidad<a.smin and b.merma<>1 and a.activo=1 and cu.id_articulo=a.id_articulo '
         + 'order by b.NOMBRE asc';

      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.Clear;
      ModuloBD.qSS_Q1.SQL.add(s);

      ModuloBD.qSS_Q1.Open;

      if not ModuloBD.qSS_Q1.Eof then begin

         AAlertWindow      := AlertStockCritico.Show('Stock crítico','Existen artículos en stock crítico ', 0);

         AAlertWindow.Top  := AAlertWindow.Top - 140;

         AAlertWindow.Left := 1100; //AlertaPosicion - 140;

         AlertaPosicion    := AAlertWindow.Top;

         AAlertWindow.Tag  := 3;

        //  Application.CreateForm(TFrmAlarmaStockCritico, FrmAlarmaStockCritico);
        //  FrmAlarmaStockCritico.ShowModal;

      end;

      ModuloBD.qSS_Q1.Close;

      s := 'select t.eliminado,t.id_pedido as PEDIDO, b.nombre as ORIGEN,bb.nombre as DESTINO,t.descripcion,t.observacion,'
         + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'' '
         + 'else ''Autorizada'' END) as AUTORIZA,(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END ) '
         + 'as ESTADO from nota_pedido t, bodega b,bodega bb,operador op '
         + 'where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa '
         + 'And t.estado=0 and t.eliminado=0';

      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.Clear;
      ModuloBD.qSS_Q1.SQL.add(s);

      ModuloBD.qSS_Q1.Open;

      if not ModuloBD.qSS_Q1.Eof then begin

         AAlertWindow := AlertNotaPedido.Show('Notas de Pedidos','Existen Notas de Pedidos Pendientes de Autorizacíon ', 0);

         AAlertWindow.Top := AlertaPosicion - 140;

         AAlertWindow.Left := 1100; //AlertaPosicion - 140;

         AlertaPosicion := AAlertWindow.Top;

         AAlertWindow.Tag := 4;

         //  Application.CreateForm(TUfrmAlertaNotaPedido, UFrmAlertaNotaPedido);
         //  UFrmAlertaNotaPedido.ShowModal;

      end;

      ModuloBD.qSS_Q1.Close;

      s := 'select cast(nc.id_mov as char) as id_mov,nc.ESTADO_AJUSTE_BODEGA, p.nombre, m.borigen, nc.nc_fecha '
         + 'from nota_credito nc, proveedor p, movart m where m.borigen=' + QuotedStr('N.AJUSTE')
         + ' and nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov and nc.ESTADO_AJUSTE_BODEGA=' + QuotedStr('P');

      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.Clear;
      ModuloBD.qSS_Q1.SQL.add(s);

      ModuloBD.qSS_Q1.Open;

      if not ModuloBD.qSS_Q1.Eof then begin

         AAlertWindow := AlertNotaAjuste.Show('Notas de Ajuste','Existen Notas de Ajuste sin Autorizacíon ', 0);

         AAlertWindow.Top := AlertaPosicion - 140;

         AAlertWindow.Left := 1100;//AlertaPosicion - 140;

         AlertaPosicion := AAlertWindow.Top;

         AAlertWindow.Tag := 5;

         //Application.CreateForm(TUfrmAlertaNotaAjuste, UFrmAlertaNotaAjuste);
         //UFrmAlertaNotaAjuste.ShowModal;

      end;

      ModuloBD.qSS_Q1.Close;

   end;

   formatsettings.ShortDateFormat := 'YYYY-MM-DD';

   fechav := DateToSTr(fecha - 2);
   fechad := DateToSTr(fecha);


   if MUESTRA_ALARMA_VENCIMIENTO then begin

      MUESTRA_ALARMA_VENCIMIENTO := False;

      s := 'select fecha_vencimiento from almacenamiento where fecha_vencimiento>=''' + fechav + ''' and fecha_vencimiento<=''' + fechad + '''';

      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.Clear;
      ModuloBD.qSS_Q1.SQL.add(s);

      ModuloBD.qSS_Q1.Open;

      if not ModuloBD.qSS_Q1.Eof then begin

         AAlertWindow := AlertFrmVencimientoProductos.Show('Artículos proximos a vencer','Existen artículos proximos a vencer ', 0);

         AAlertWindow.Top := AlertaPosicion - 140;

         AAlertWindow.Left := 1100;//AlertaPosicion - 140;

         AlertaPosicion := AAlertWindow.Top;

         AAlertWindow.Tag := 6;


       //  Application.CreateForm(TFrmVencimientoProductos, FrmVencimientoProductos);

      //   FrmVencimientoProductos.ShowModal;

      end;

      ModuloBD.qSS_Q1.Close;

   end;

   if MANDA_MENSAJE then begin

      MANDA_MENSAJE := False;

      s := 'select id_diafacturacion from dias_facturacion where numero_dia=' + IntToStr(DayOfTheMonth(Date));

      PQueryADO(ModuloBD.qSS_Q1, s, 'o', '');

      if ModuloBD.qSS_Q1.FieldByName('id_diafacturacion').AsString <> '' then begin

       AAlertWindow := AlertFactura.Show('¡¡¡ ATENCIÓN !!!','No olvide que hoy es día de Facturación ', 0);

         AAlertWindow.Top := AlertaPosicion - 140;

         AAlertWindow.Left := 1100;//AlertaPosicion - 140;

         AlertaPosicion := AAlertWindow.Top;

         AAlertWindow.Tag := 7;


      //  Application.CreateForm(TFrmAlertaFactura, FrmAlertaFactura);

      //   FrmAlertaFactura.ShowModal;

      //   FrmAlertaFactura.Destroy;

      end;

   end;



   if ALARMA_PRODUCTO_RECETA then begin

      ALARMA_PRODUCTO_RECETA := False;

      s := 'select count(id_producto) as total from PRODUCTO where ID_RECETA IS NULL';

      PQueryADO(ModuloBD.qSS_Q1, s, 'o', '');

      if ModuloBD.qSS_Q1.FieldByName('total').AsInteger > 0 then begin


         AAlertWindow := AlertProductoSinReceta.Show('Productos sin Rectas','Existen Productos sin Rectas Asociadas '+'Existen ' +  ModuloBD.qSS_Q1.FieldByName('total').AsString
         + ' Productos sin Rectas Asociadas', 0);

         AAlertWindow.Top := AlertaPosicion - 140;

         AAlertWindow.Left := 1100;//AlertaPosicion - 140;

         AlertaPosicion := AAlertWindow.Top;

         AAlertWindow.Tag := 8;

        // Application.CreateForm(TUfrmAlertaProductoSinReceta, UfrmAlertaProductoSinReceta);

        // UfrmAlertaProductoSinReceta.Label1.Caption := 'Existen ' +  ModuloBD.qSS_Q1.FieldByName('total').AsString
        //                                             + ' Productos sin Rectas Asociadas';

       //  UfrmAlertaProductoSinReceta.ShowModal;

       //  UfrmAlertaProductoSinReceta.Destroy;

      end;

   end;

   if ALARMA_PENDIENTE_PRODUCCION then begin

      ALARMA_PENDIENTE_PRODUCCION := False;

      s := 'select count(id_produccion) as total from produccion where estado=0';

      PQueryADO(ModuloBD.qSS_Q1, s, 'o', '');

      if ModuloBD.qSS_Q1.FieldByName('total').AsInteger > 0 then begin

        AAlertWindow := AlertProduccion.Show('Produccion','Existen Producciones Pendientes de Autorizar  ', 0);

         AAlertWindow.Top := AlertaPosicion - 140;

         AAlertWindow.Left := 1100;//AlertaPosicion - 140;

         AlertaPosicion := AAlertWindow.Top;

         AAlertWindow.Tag := 9;


        // Application.CreateForm(TFrmAlertaProduccion, FrmAlertaProduccion);

       //  FrmAlertaProduccion.ShowModal;

      //   FrmAlertaProduccion.Destroy;

      end;

   end;

   // BY HSB
   Timer1.Enabled := True;

end;

procedure TMainForm.TpausaTimer(Sender: TObject);
begin

   s := 'select * from pausa_inventario where fecha_fin is null and estado=0';
   PQueryADO(ModuloBD.qSS_Q1, s, 'o', '');

   if not ModuloBD.qSS_Q1.Eof then begin

      MainForm.MainMenu1.Items[2].Items[13].Enabled := False;
      ALARMA_INVENTARIO_PAUSADO := True;

   end
   else begin

      MainForm.MainMenu1.Items[2].Items[13].Enabled := True;
      ALARMA_INVENTARIO_PAUSADO := False;

   end;

end;

procedure TMainForm.MantenedordeestadosenCocina1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMantCocina, FrmMantCocina);
  FrmMantCocina.ShowModal;
  FrmMantCocina.Destroy;
end;

procedure TMainForm.NombrePDVporCentroIngreso1Click(Sender: TObject);
begin

  Application.CreateForm(TFrmMPDVCIngre, FrmMPDVCIngre);
  FrmMPDVCIngre.ShowModal;
  FrmMPDVCIngre.Destroy;

end;

procedure TMainForm.Normales1Click(Sender: TObject);
begin

   _FormArticulo1 := False;
   ValidaPausa.Click;

   if USA_SINCRONIZADOR then begin

      Application.Title := 'METHODO S.A.';

      ShowMessage('No puede ocupar este modulo. ' + chr(13)
                 +'Para crear articulos lo debe realizar en el CENTRALIZADOR WEB');
      Exit;

   end
   else begin

      Application.CreateForm(TFrmMArticulos, FrmMArticulos);

      FrmMArticulos.ShowModal;

   end;

end;

procedure TMainForm.ArticuloProductounoauno1Click(Sender: TObject);
begin
  if USA_SINCRONIZADOR then
  begin
    Application.Title := 'METHODO S.A.';
    ShowMessage('No puede ocupar este modulo. ' + chr(13) +
      'Para crear articulos lo debe realizar en el CENTRALIZADOR WEB');
    Exit;
  end
  else
  begin
  end;
end;

procedure TMainForm.ModificadoresdeProductos1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmModificadores, FrmModificadores);
  FrmModificadores.ShowModal;
  FrmModificadores.Destroy;
end;

procedure TMainForm.MonedasExtranjeraClick(Sender: TObject);
begin
  Application.CreateForm(TFrmMMonedaExtranjera, FrmMMonedaExtranjera);
  FrmMMonedaExtranjera.ShowModal;
  FrmMMonedaExtranjera.Destroy;
end;

procedure TMainForm.AsistenciaFuncionarios1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMAsistenciaFuncio, FrmMAsistenciaFuncio);
  FrmMAsistenciaFuncio.ShowModal;
  FrmMAsistenciaFuncio.Destroy;
end;

procedure TMainForm.AsociacionModificadores1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmProductoModificador, FrmProductoModificador);
  FrmProductoModificador.ShowModal;
  FrmProductoModificador.Destroy;
end;

procedure TMainForm.AsocinCdigosBarra1Click(Sender: TObject);
begin
  if USA_SINCRONIZADOR then
  begin
    Application.Title := 'METHODO S.A.';
    ShowMessage('No puede ocupar este modulo. ' + chr(13) +
      'Para crear asociaciones de codigo de barra lo debe realizar en el CENTRALIZADOR WEB');
    Exit;
  end
  else
  begin
    Application.CreateForm(TfrmConfigProductosAsociados,
      frmConfigProductosAsociados);
    frmConfigProductosAsociados.ShowModal;
    frmConfigProductosAsociados.Destroy;
  end;
end;

procedure TMainForm.MensajesTablet1Click(Sender: TObject);
begin
  Application.CreateForm(TUfrmMensajesTablet, UfrmMensajesTablet);
  UfrmMensajesTablet.ShowModal;
  UfrmMensajesTablet.Destroy;
end;

procedure TMainForm.MenuComidaChina1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMenuComidaChina, FrmMenuComidaChina);
  FrmMenuComidaChina.ShowModal;
  FrmMenuComidaChina.Destroy;
end;

procedure TMainForm.Merma1Click(Sender: TObject);
begin
  Application.CreateForm(TfrmMerma_main, frmMerma_main);
  frmMerma_main.ShowModal;
  frmMerma_main.Destroy;
end;

procedure TMainForm.ConfiguracinSalon1Click(Sender: TObject);
begin

   Application.CreateForm(TFrmMConfigSalon, FrmMConfigSalon);
   FrmMConfigSalon.ShowModal;
   FrmMConfigSalon.Destroy;

end;

procedure TMainForm.ConfiguraColoresalosProductos1Click(Sender: TObject);
begin
  if USA_VISUALIZADOR_COMANDAS then
  begin
    Application.CreateForm(Tfrmcomandas, frmcomandas);
    frmcomandas.ShowModal;
    frmcomandas.Destroy;
  end
  else
  begin
    ShowMessage('No esta disponible esta opción');
  end;
end;

procedure TMainForm.PeriodicidaddeInventario1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMInventarioParcial, FrmMInventarioParcial);
  FrmMInventarioParcial.ShowModal;
  FrmMInventarioParcial.Destroy;
end;

procedure TMainForm.ConfiguraHoraSubidaDoctosElectrnicos1Click(Sender: TObject);
begin
  Application.CreateForm(TFRMconfiguracion, FRMconfiguracion);
  FRMconfiguracion.ShowModal;
  FRMconfiguracion.Destroy;
end;

end.
