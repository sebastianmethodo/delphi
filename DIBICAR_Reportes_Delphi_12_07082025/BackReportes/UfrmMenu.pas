unit UfrmMenu;
{
  VERSION OPTIMIZADA PARA CONECTAR POR CLIENTE NATIVO DE SQLSERVER
  30/05/2022
}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Db, quickrpt, ComCtrls, FileCtrl, backup,
  DecGral, Shared, Mask, QRExport, jpeg, ImgList, ComObj, OleServer,
  TabnotBk, Encryp, ScktComp, IdMessage, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdMessageClient, IdSMTP, IdEMailAddress,
  DateUtils, ShellAPI, gtRTFEng, gtCstPlnEng, gtCstPDFEng, gtExPDFEng,
  gtPDFEng, gtCstDocEng, strutils,
  gtCstSpdEng, gtCstXLSEng, gtExXLSEng, gtXLSEng, gtClasses3, gtXportIntf,
  gtQRXportIntf,
  IdSSLOpenSSL, QRWebFilt, QRPDFFilt, IdExplicitTLSClientServerBase,
  IdSMTPBase,
  IdAttachmentFile, System.JSON, IdHTTP, Printers, Registry, Vcl.Buttons,
  Vcl.Grids, Data.Win.ADODB,
  Vcl.AppEvnts, dxBarBuiltInMenu, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, cxPC, Vcl.Menus, cxButtons,
  cxClasses, cxLocalization, dxUIAClasses, REST.Types, Data.Bind.Components,
  Data.Bind.ObjectScope, REST.Client, dxNavBarStyles, dxNavBarCollns,
  dxNavBarBase, dxNavBar, dxLayoutLookAndFeels, System.ImageList, cxImageList,
  dxGDIPlusClasses;

type

  LineaDMA = Record

    Id_Art: integer;
    Can_Art: real;
    InvXrcta: real;
    Can_rebaje: real;
    Porciones: real;

  end;

  Producto_Rancho = Record

    id_producto: integer;
    id_receta: integer;

  end;

  TurnosXCaja = record

    nombre_caja: string;
    id_turno: integer;

  end;

  ProductoReceta = record

    id_producto: integer;
    costo_receta: real;

  end;

  TMainForm = class(TForm)
    GroupBox3: TGroupBox;
    Memo1: TMemo;
    QRCompositeReport1: TQRCompositeReport;
    ProgressBar: TProgressBar;
    ListBox1: TListBox;
    BackupFile1: TBackupFile;
    StatusBar1: TStatusBar;
    Timer1: TTimer;
    txt_idcierre: TEdit;
    Encrip: TTomEncryption;
    IdSMTP1: TIdSMTP;
    IdMessage1: TIdMessage;
    gtPDFEngine1: TgtPDFEngine;
    SaveDialog1: TSaveDialog;
    Timer3: TTimer;
    TimerPausaInventario: TTimer;
    sd_pdf: TSaveDialog;
    GrillaCajas: TstringGrid;
    Txt_IdCierreDiaFiscal: TEdit;
    GrillaArqueo: TstringGrid;
    ApplicationEvents1: TApplicationEvents;
    gtQRExportInterface2: TgtQRExportInterface;
    gtExcelEngine1: TgtExcelEngine;
    gtQRExportInterface1: TgtQRExportInterface;
    Button85: TButton;
    cxLocalizer1: TcxLocalizer;
    RESTClient: TRESTClient;
    RESTRequest: TRESTRequest;
    RESTResponse: TRESTResponse;
    Memo2: TMemo;
    dxLayoutLookAndFeelList1: TdxLayoutLookAndFeelList;
    dxLayoutCxLookAndFeel1: TdxLayoutCxLookAndFeel;
    ilLarge: TcxImageList;
    ilMedium: TcxImageList;
    ilSmall: TcxImageList;
    dxNavBar1: TdxNavBar;
    nbgReportes: TdxNavBarGroup;
    dxNavBarManuales: TdxNavBarGroup;
    dxNavBarEstadisticos: TdxNavBarGroup;
    nbsalir: TdxNavBarGroup;
    dxNavBarAdministracion: TdxNavBarGroup;
    dxNavBarCierres: TdxNavBarGroup;
    dxNavBarBalance: TdxNavBarGroup;
    dxNavBarItem137: TdxNavBarItem;
    dxNavBarItem140: TdxNavBarItem;
    dxNavBarItem141: TdxNavBarItem;
    dxNavBar1Item2: TdxNavBarItem;
    dxNavBar1Item3: TdxNavBarItem;
    dxNavBar1Item6: TdxNavBarItem;
    dxNavBar1Item7: TdxNavBarItem;
    dxNavBar1Item10: TdxNavBarItem;
    dxNavBar1Item11: TdxNavBarItem;
    dxNavBar1Item13: TdxNavBarItem;
    dxNavBar1Item14: TdxNavBarItem;
    dxNavBar1Item15: TdxNavBarItem;
    dxNavBar1Item16: TdxNavBarItem;
    dxNavBar1Item17: TdxNavBarItem;
    dxNavBar1Item20: TdxNavBarItem;
    dxNavBar1Item21: TdxNavBarItem;
    dxNavBar1Item22: TdxNavBarItem;
    dxNavBar1Item23: TdxNavBarItem;
    dxNavBar1Item25: TdxNavBarItem;
    dxNavBar1Item27: TdxNavBarItem;
    dxNavBar1Item36: TdxNavBarItem;
    dxNavBar1Item37: TdxNavBarItem;
    dxNavBar1Item39: TdxNavBarItem;
    dxNavBar1Item41: TdxNavBarItem;
    dxNavBar1Item72: TdxNavBarItem;
    dxNavBar1Item74: TdxNavBarItem;
    dxNavBar1Item75: TdxNavBarItem;
    dxNavBar1Item78: TdxNavBarItem;
    dxNavBar1Item82: TdxNavBarItem;
    dxNavBar1Item83: TdxNavBarItem;
    dxNavBar1Item84: TdxNavBarItem;
    dxNavBar1Item87: TdxNavBarItem;
    dxNavBar1Item88: TdxNavBarItem;
    dxNavBar1Item90: TdxNavBarItem;
    dxNavBar1Item91: TdxNavBarItem;
    dxNavBar1Item94: TdxNavBarItem;
    dxNavBar1Item95: TdxNavBarItem;
    dxNavBar1Item96: TdxNavBarItem;
    dxNavBar1Item97: TdxNavBarItem;
    dxNavBar1Item98: TdxNavBarItem;
    dxNavBar1Item100: TdxNavBarItem;
    dxNavBar1Item101: TdxNavBarItem;
    dxNavBar1Item102: TdxNavBarItem;
    dxNavBar1Item103: TdxNavBarItem;
    dxNavBar1Item104: TdxNavBarItem;
    dxNavBar1Item114: TdxNavBarItem;
    dxNavBar1Item115: TdxNavBarItem;
    dxNavBar1Item116: TdxNavBarItem;
    dxNavBar1Item12: TdxNavBarItem;
    dxNavBar1Item18: TdxNavBarItem;
    dxNavBar1Item19: TdxNavBarItem;
    dxNavBar1Item32: TdxNavBarItem;
    dxNavBar1Item34: TdxNavBarItem;
    dxNavBar1Item35: TdxNavBarItem;
    dxNavBar1StyleItem1: TdxNavBarStyleItem;
    dxNavBar1StyleItem2: TdxNavBarStyleItem;
    dxNavBar1Item42: TdxNavBarItem;
    PanelBuscador: TPanel;
    BotonBuscar: TSpeedButton;
    edbuscamenu: TEdit;
    dxNavBar1Item43: TdxNavBarItem;
    dxNavBar1Item44: TdxNavBarItem;
    dxNavBar1Item45: TdxNavBarItem;
    dxNavBar1Item46: TdxNavBarItem;
    dxNavBar1Item47: TdxNavBarItem;
    dxNavBar1Item48: TdxNavBarItem;
    dxNavBar1Item49: TdxNavBarItem;
    dxNavBar1Item51: TdxNavBarItem;
    dxNavBar1Item52: TdxNavBarItem;
    dxNavBar1Item53: TdxNavBarItem;
    dxNavBar1Item54: TdxNavBarItem;
    dxNavBar1Item55: TdxNavBarItem;
    dxNavBar1Item56: TdxNavBarItem;
    dxNavBar1Item57: TdxNavBarItem;
    Panel5: TPanel;
    dxNavBar1Item1: TdxNavBarItem;
    Image1: TImage;
    dxNavBar1Item4: TdxNavBarItem;
    dxNavBar1Item5: TdxNavBarItem;
    dxNavBar1Item50: TdxNavBarItem;
    dxNavBar1Item8: TdxNavBarItem;
    procedure button1MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button2MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button3MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button4MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button5MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure button6MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure button7MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure button8MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button9MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button10MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button11MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button12MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button13MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button14MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button15MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button16MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button17MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button18MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button19MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button20MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button21MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button22MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button23MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure QRCompositeReport1AddReports(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: integer);
    procedure GroupBox2MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure FormCreate(Sender: TObject);
    procedure Button26MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button31MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Timer1Timer(Sender: TObject);
    procedure Button22Click(Sender: TObject);
    procedure Button42Click(Sender: TObject);
    procedure btnRebajeProduccionClick(Sender: TObject);
    procedure Button50MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button52MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button60Click(Sender: TObject);
    procedure Button25MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button32MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure BtnVtaCIngresoMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button38MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button60MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button41MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button43MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button54MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure BtnFpagoMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure btnRebajeProduccionMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button55MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button42MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button36MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button40MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button37MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button51MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button30MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button53MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button61MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure btnCierreMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button39MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button29MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button62MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button27MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button57MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button58MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button59MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button56MouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: integer);
    procedure Button72Click(Sender: TObject);
    procedure Timer3Timer(Sender: TObject);
    procedure Button79Click(Sender: TObject);
    procedure Button85Click(Sender: TObject);
    procedure TimerPausaInventarioTimer(Sender: TObject);
    procedure TraspasaPedidoAVentaHist(DiaFiscalSTR: string;
      DiaFiscalDT: TDateTime);
    procedure TraspasaFpagoAFpagoMesaHist(DiaFiscalSTR: string);

    procedure Button18Click(Sender: TObject);
    procedure ApplicationEvents1Exception(Sender: TObject; E: Exception);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure nbsalirClick(Sender: TObject);
    procedure dxNavBar1Item41Click(Sender: TObject);
    procedure dxNavBar1Item39Click(Sender: TObject);
    procedure dxNavBar1Item36Click(Sender: TObject);
    procedure dxNavBar1Item42Click(Sender: TObject);
    procedure dxNavBar1Item37Click(Sender: TObject);
    procedure edbuscamenuKeyPress(Sender: TObject; var Key: Char);
    procedure edbuscamenuClick(Sender: TObject);
    procedure edbuscamenuEnter(Sender: TObject);
    procedure edbuscamenuExit(Sender: TObject);
    procedure BotonBuscarClick(Sender: TObject);
    procedure dxNavBar1Item2Click(Sender: TObject);
    procedure dxNavBar1Item21Click(Sender: TObject);
    procedure dxNavBar1Item11Click(Sender: TObject);
    procedure dxNavBar1Item6Click(Sender: TObject);
    procedure dxNavBar1Item10Click(Sender: TObject);
    procedure dxNavBar1Item14Click(Sender: TObject);
    procedure dxNavBar1Item23Click(Sender: TObject);
    procedure dxNavBar1Item7Click(Sender: TObject);
    procedure dxNavBar1Item13Click(Sender: TObject);
    procedure dxNavBar1Item15Click(Sender: TObject);
    procedure dxNavBar1Item20Click(Sender: TObject);
    procedure dxNavBar1Item72Click(Sender: TObject);
    procedure dxNavBar1Item25Click(Sender: TObject);
    procedure dxNavBar1Item27Click(Sender: TObject);
    procedure dxNavBar1Item17Click(Sender: TObject);
    procedure dxNavBar1Item16Click(Sender: TObject);
    procedure dxNavBar1Item84Click(Sender: TObject);
    procedure dxNavBarItem140Click(Sender: TObject);
    procedure dxNavBarItem141Click(Sender: TObject);
    procedure dxNavBar1Item43Click(Sender: TObject);
    procedure dxNavBar1Item44Click(Sender: TObject);
    procedure dxNavBar1Item78Click(Sender: TObject);
    procedure dxNavBar1Item45Click(Sender: TObject);
    procedure dxNavBar1Item18Click(Sender: TObject);
    procedure dxNavBar1Item46Click(Sender: TObject);
    procedure dxNavBar1Item34Click(Sender: TObject);
    procedure dxNavBar1Item12Click(Sender: TObject);
    procedure dxNavBar1Item47Click(Sender: TObject);
    procedure dxNavBar1Item19Click(Sender: TObject);
    procedure dxNavBar1Item32Click(Sender: TObject);
    procedure dxNavBar1Item103Click(Sender: TObject);
    procedure dxNavBar1Item88Click(Sender: TObject);
    procedure dxNavBar1Item35Click(Sender: TObject);
    procedure dxNavBar1Item90Click(Sender: TObject);
    procedure dxNavBar1Item74Click(Sender: TObject);
    procedure dxNavBar1Item82Click(Sender: TObject);
    procedure dxNavBar1Item94Click(Sender: TObject);
    procedure dxNavBar1Item48Click(Sender: TObject);
    procedure dxNavBar1Item91Click(Sender: TObject);
    procedure dxNavBar1Item49Click(Sender: TObject);
    procedure dxNavBar1Item50Click(Sender: TObject);
    procedure dxNavBar1Item87Click(Sender: TObject);
    procedure dxNavBar1Item114Click(Sender: TObject);
    procedure dxNavBar1Item83Click(Sender: TObject);
    procedure dxNavBar1Item104Click(Sender: TObject);
    procedure dxNavBar1Item97Click(Sender: TObject);
    procedure dxNavBar1Item3Click(Sender: TObject);
    procedure dxNavBar1Item51Click(Sender: TObject);
    procedure dxNavBar1Item52Click(Sender: TObject);
    procedure dxNavBar1Item53Click(Sender: TObject);
    procedure dxNavBar1Item98Click(Sender: TObject);
    procedure dxNavBar1Item115Click(Sender: TObject);
    procedure dxNavBar1Item54Click(Sender: TObject);
    procedure dxNavBar1Item75Click(Sender: TObject);
    procedure dxNavBar1Item55Click(Sender: TObject);
    procedure dxNavBar1Item101Click(Sender: TObject);
    procedure dxNavBar1Item116Click(Sender: TObject);
    procedure dxNavBar1Item102Click(Sender: TObject);
    procedure dxNavBar1Item100Click(Sender: TObject);
    procedure dxNavBar1Item96Click(Sender: TObject);
    procedure dxNavBar1Item95Click(Sender: TObject);
    procedure dxNavBar1Item56Click(Sender: TObject);
    procedure dxNavBar1Item57Click(Sender: TObject);
    procedure dxNavBarManualesClick(Sender: TObject);
    procedure dxNavBar1Item1Click(Sender: TObject);
    procedure dxNavBar1Item4Click(Sender: TObject);
    procedure dxNavBar1Item8Click(Sender: TObject);
  private
    { Private declarations }
    procedure CierreDiarioTurno(tipo: string);
    function GetButtonIndexInGroup(AGroup: TdxNavBarGroup;
      AButton: TdxNavBarItem): integer;

  public
    { Public declarations }
    login: string;
    directorio: string;
    Progreso, INVPARCIAL_REALIZADO: Boolean;
    COSTO_RECETAS_UPDATE: Boolean;

    function ComparaStr1(s1, s2: string): Boolean;
    procedure HabilitarOpcionesMenu(padre: TWinControl; modulo: string);

    procedure DetmovartTmp_a_Detmovart;
    procedure Procesa_Inventario_Parcial;
    function SumaTotalEntradas(Id_Articulo, Fecha: string): real;
    procedure Consolidacion_Mermas;
    procedure GeneraArchivoMontana;
    procedure GeneraReportes;
    procedure LimpiaArchivoLlamadas;
    procedure PrintCuadratura;
    procedure InsertaRebajeRancho(IdMesaR, id_producto, IdBodegaR: integer;
      CantARebajar: real; NombreCaja: string);
    procedure InsertaRebajeNoAplica(IdMesaR, id_producto, IdBodegaR: integer;
      CantARebajar: real; NombreCaja: string);
    procedure TraspasaRebajesNoAplica;
    procedure PrintCuenta(id_mesa_rancho: integer);
    procedure PrintEncabezado(id_mesa: integer);
    procedure PrintPiePagina(id_mesa: integer);
  end;

var
  MainForm: TMainForm;
  BDPath: string;
  Ingresos, Egresos, Descuentos, Venta, propina, total_exento, total_otros_ingresos, Costoart, SaldoArt, StockArtant,
  CostoArtAnt, PUnitCompra, enstock: real;
  Invitados, id_turno: integer;
  PARAMETROS: array [0 .. 100] of string;
  ARREGLO_COSTOS: array [0 .. 1000] of ProductoReceta;
  LlenaLineaDMA: array [0 .. 80] of LineaDMA;
  ProdRancho: array [0 .. 10] of Producto_Rancho;

function FiscalEnLinea(): Boolean;
procedure Genera_Archivos_Cory;
procedure Genera_Tabla_Boletas(Turno: integer);
function ExecAndWait(ExecFile: PChar; TimeOut: Word; AllowKill: Boolean;
  Show: Boolean): integer;

// function WinExecAndWait32(Path: PChar; Visibility: Word; Timeout : DWORD): integer;

implementation

uses UFrmRptCDiariaHist, DmBD, UFrmFPago, UFrmRptMesa, UFrmRptTranOper,
  UFrmRptResCD, UFrmRptVtaOpResumen, UFrmFiltroVtaGrupo,
  UFrmrptCon, UFrmRptTrans, UFrmRptTomaInv, UFrmRptSmin, UFrmRptSmax,
  UFrmRptOrden, UFrmCierrePeriodo, Ufrmlogin, UFrmRptVtaOp,
  UFrmFiltroConsumoMesa, UFrmUtilitarios,
  UFrmFiltroDocAnul, UFrmRegistra,
  UFrmFiltroFacturaD, UFrmFiltroFacturaR,
  UFrmFiltroRepConsol, UFrmRptAbrirRep, FrmArqueoCaja, UFrmRptDocAnul,
  UfrmFiltroDetmovart, UFrmFiltroVtaCentroIngreso, Ufrmrptdetmovart,
  UFrmFiltroVtaHorario, ufrmFiltroNC, UComprasVentas, UventaPromedio, uFiltroProduccion, uRptProduccion,
  uFiltroRebajeProduccion, uRptRebajeProduccion, UCierreCiego,
  UFrmRptOtrosIngresos, UFrmRptCierre,
  UrptPeriodosAnteriores, Udetmovarthist,
  UFrmFiltroRazEliminacion, UFrmFiltroStockOnLine, UFrmPreCierrePeriodo,
  UFrmFiltroMermas, UFrmDetMovartCorregido, UFrmFiltroVentaXReceta,
  FrmListadoArt, UFrmRptListadoProd, UListadoSubRecetas,
  UFrmRptListadoClientes, UFrmvariacionCostoReceta, UFrmFiltroStockCritico,
  UFrmFiltroRptConsumoDirecto,  UFrmFiltrovariacionPlatos, UFrmRptFacturaD,
  UFrmRptFacturaR, UFrmFiltroRankingProductos,
  UFrmRptDevolucionProd, UFrmFiltroRebajesStock, UFrmRptRankingProductos,
  UFrmQrpDevolucionProd, UFrmRptRebajeStock,
  UFrmFiltroVentaMenu,
  UFrmAlertaFactura, UFrmFiltroDifInventario,
  UFrmFiltroListaArt, UFrmFiltroRptStockProd, UFrmFiltroMixVtaTeorica,
  UFrmFiltroVtaMenuConsolidado, FrmRptDifInventarioAutoriza,
  UFrmFiltroComprasProveedor, UFrmFiltroArtXProveedor,
  UFrmFiltroComprasXGrpArt, UFrmFiltroAnulaEliminaProd,
  UFrmVtaProductoMensual, UFrmFiltroCentroEntrega, UFrmFiltronotaPedido,
  UFrmFiltronotasAjuste, UFrmFiltroTotalesTrans, UFrmFiltroResumenCI,
  FrmAlertaInvPausado, UFrmRptMesaAlCierre, UFrmFirma, UFrmFiltroResumenMesa,
  UFrmFiltroRecetas, UFrmFiltroArtxrec, UFrmControlStock,
  UFrmFiltroRebajesVenta,
  UFrmFiltroKardex, UFrmFiltroCostoTeorico, UFrmFiltroStockCPeriodoXBodega,
  UFrmFiltroStockDiarioArt, UFrmFiltroRptDifCP, UFrmFiltroRanchoAvanzado,
  UFrmRptResumenMesa, UFrmRptnotaPedido, UFrmRptnotaAjuste,
  UFrmRptComprasProveedor, UFrmRptArtXProveedor, UFrmRptComprasXGrpArt,
  UFrmRptAnulaEliminaProd, UFrmRptRancho, UFrmRptArtxrec,
  UFrmRptControlStockHistoria, UFrmRptRebajesVenta, UFrmRptTotalTrans,
  UFrmRptRazonesEliminacion, UFrmRptPreCierre, FuncionesGenericasMethodo,
  UFrmRptvariacionCostoReceta, UFrmRptArticulosStockCritico, UfrmRepConsumo,
  UFrmRptKardex, UFrmRptRecetas, UFrmRptResumenCI, UFrmRptRptDifCP,
  UFrmRptVentaMenu, UFrmRptDifInventario, UFrmRptCostoTeorico,
  UFrmRptSotckCPXBodega, UFrmRptStockDiarioArt, UFrmRptStockProd,
  UFrmRptMixVtaTeorica, UFrmRptVtaMenuConsolidado, UFrmRptStockOnLine,
  UFrmFiltroBoletaCompra, UFrmRptBoletaCompra, ufrmRptGuiasDetalle, ufrmRptNC,
  UFrmRptRanchoAvanzado, UFrmRptMermas, UFrmRptVentaXReceta,
  UFrmRptVtaCIngreso,
  UFrmRptCostoCIngreso, Ureporteventapromedio, UFrmRptConsumoMesa,
  UFrmRptResumen, UFrmDetalleEgresos,
  UFrmDetalleDescuentos, FrmAlertaPrimeraEtapa, UFrmFiltroGastronomico,
  UFrmRptComensales, UFrmRankingCompras, UFrmFiltroRankingCompras,
  Ufrmfiltrovta, Ufrmfiltrovtamenu, Ufrmfiltrovtaop,
  Ufrmfiltrogrupomay, Ufrmfiltromesa, Ufrmfiltrocontrib, Ufrmfiltrotrans,
  Ufrmtomainv, UfrmfiltroSmax, UfrmfiltroSmin, Ufrmfiltroorden, UFrmguiadesp,
  Ufrmfiltrotransoper, UFrmFiltroRancho, UFrmGraficosVtaGrupo, UFrmActualizandoRecetas,
  UFrmGraficosVtaHorario, Urptboletas, RptFormBoletas,frmnotapedido,Filtronpedido;

{$R *.DFM}

procedure TMainForm.PrintPiePagina(id_mesa: integer);
var
  vfmtstr, squery: string;
  adicional: TMemo;
  j: integer;
  ValorDelDolar, TotalConDolar, restot: real;
  vfmtStrDolar: string;
  vfmtstr_cant: string;
  vfmtStrTotalResaltado, vfmtstr2: string;
  propina: real;
  tmp_size: integer;
  tmp_font: string;
  s, NombreMoneda: string;
  DespachoDelivery: real;
  ValorTipoCambio, TotalTipoCambio, Descuento, Consumo: real;
  PropinaCompania: real;
  ValorStrPropinaCompania: string;
  vfmtStrPropinaResaltado: string;
  vfmtStrTotalPropResaltado: string;
  vfmtStrDesctoResaltado: string;
  vfmtStrDespachoResaltado: string;
  ColPCP, ColPS, nmesa: integer;
  vFmtStrDesctoProducto, tipo_pago: string;
  monto: real;
begin
  Case PrintType of

    TMT88II:
      begin
        vfmtstr_cant := '%27s %12.0f';
        vfmtstr := '%27s %12m';
        vfmtStrTotalResaltado := '%8s %18m';
        vfmtStrDesctoResaltado := '%10s %16m';
        vfmtStrDespachoResaltado := '%11s %17m';
        vfmtStrPropinaResaltado := '%13s %13m';
        vfmtStrTotalPropResaltado := '%16s %10m';

        vfmtStrDolar := '%27s %12.0f';
      end;
    TMU200D:
      begin
        vfmtstr_cant := '%17s %12.0f';
        vfmtstr := '%17s %12m';
        vfmtStrTotalResaltado := '%8s %18m';
        vfmtStrDesctoResaltado := '%10s %16m';
        vfmtStrDespachoResaltado := '%11s %17m';
        vfmtStrPropinaResaltado := '%13s %13m';
        vfmtStrTotalPropResaltado := '%16s %10m';

        vfmtStrDolar := '%27s %12.0f';
      end;
    SAMSUNG:
      begin
        vfmtstr_cant := '%27s %12.0f';
        vfmtstr := '%27s %12m';
        vfmtStrTotalResaltado := '%8s %18m';
        vfmtStrDesctoResaltado := '%10s %16m';
        vfmtStrDespachoResaltado := '%11s %17m';
        vfmtStrPropinaResaltado := '%13s %13m';
        vfmtStrTotalPropResaltado := '%16s %10m';

        vfmtStrDolar := '%27s %12.0f';
      end;
    SRP270:
      begin
        vfmtstr_cant := '%27s %12.0f';
        vfmtstr := '%27s %12m';
        vFmtStrDesctoProducto := '%40s %12m';
        vfmtStrTotalResaltado := '%8s %18m';
        vfmtStrDesctoResaltado := '%10s %16m';
        vfmtStrDespachoResaltado := '%11s %17m';
        vfmtStrPropinaResaltado := '%13s %13m';
        vfmtStrTotalPropResaltado := '%16s %10m';

        vfmtStrDolar := '%27s %12.0f';
      end;
    SRP270C2:
      begin
        vfmtstr_cant := '%27s %10.0f';
        vfmtstr := '%27s %10m';
        vfmtStrTotalResaltado := '%8s %18m';
        vfmtStrDesctoResaltado := '%10s %16m';
        vfmtStrDespachoResaltado := '%11s %17m';
        vfmtStrPropinaResaltado := '%13s %13m';
        vfmtStrTotalPropResaltado := '%16s %10m';

        vfmtStrDolar := '%27s %10m';
      end;
    EPSON_SRP:
      begin
        vfmtstr_cant := '%17s %12.0f';
        vfmtstr := '%17s %12m';
        vfmtStrTotalResaltado := '%8s %18m';
        vfmtStrDesctoResaltado := '%10s %16m';
        vfmtStrDespachoResaltado := '%11s %17m';
        vfmtStrPropinaResaltado := '%13s %13m';
        vfmtStrTotalPropResaltado := '%16s %10m';
      end;
    OTRO:
      begin
        vfmtstr_cant := '%17s %12.0f';
        vfmtstr := '%17s %12m';
        vfmtStrTotalResaltado := '%8s %18m';
        vfmtStrDesctoResaltado := '%10s %16m';
        vfmtStrDespachoResaltado := '%11s %17m';
        vfmtStrPropinaResaltado := '%13s %13m';
        vfmtStrTotalPropResaltado := '%16s %10m';
      end;
  else
    begin
      vfmtstr_cant := '%17s %12.0f';
      vfmtstr := '%17s %12m';
      vfmtStrDolar := '%27s %12.0f';

      vfmtStrTotalResaltado := '%8s %18m';
      vfmtStrDesctoResaltado := '%10s %16m';
      vfmtStrDespachoResaltado := '%11s %17m';
      vfmtStrPropinaResaltado := '%13s %13m';
      vfmtStrTotalPropResaltado := '%16s %10m';
    end;
  end;

  tmp_size := Printer.canvas.font.Size;
  tmp_font := Printer.canvas.font.name;

  s := 'select consumo, descuento from mesa where id_mesa=' + IntToStr(id_mesa);
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  Consumo := ModuloBD.qSS3.FieldByName('consumo').AsFloat;
  Descuento := ModuloBD.qSS3.FieldByName('descuento').AsFloat;

  squery := 'select valor_tipo_cambio, pie1, pie2, pie3, pie4, pie5, pie6, pie7, pie8, pie9, pie10, pie_adicional from conf_sistema';
  PQueryADO(ModuloBD.qSS3, squery, 'o',
    'Cerrar Mesa: Extrayendo Tope Credito para cliente');
  ValorDelDolar := ModuloBD.qSS3.FieldByName('valor_tipo_cambio').AsFloat;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '----------------------------------------');

  PrintIdx := PrintIdx + 2;
  if not(USA_PRECUENTAS_SIN_VALOR) then
  begin
    if USA_RESALTA_TOTAL_PRCTA then
    begin
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        Format(vfmtstr, ['CONSUMO:', Consumo]));
      PrintIdx := PrintIdx + 1;
      if (Descuento <> 0) then
      begin
        if PrintType = OTRO then
          PrintIdx := PrintIdx + 1;
        PrintIdx := PrintIdx + 1;
        Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
          Format(vfmtstr, ['DESCUENTO:', Descuento]));
        PrintIdx := PrintIdx + 1;
      end;

      if PrintType = OTRO then
        PrintIdx := PrintIdx + 1;

      if PrintType = OTRO then
      begin
        PrintIdx := PrintIdx - 6;
        Printer.canvas.font.name := Printer.Fonts[1];
      end;

      restot := roundn(Consumo + Descuento);

      PrintIdx := PrintIdx + 8;
      Printer.canvas.font.name := Printer.Fonts[13];

      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        Format(vfmtStrTotalResaltado, ['TOTAL:', restot]));
      PrintIdx := PrintIdx + 2;
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        '                          ');
      PrintIdx := PrintIdx + 8;

      if PrintType = OTRO then
      begin
        PrintIdx := PrintIdx - 6;
        Printer.canvas.font.name := Printer.Fonts[1];
      end
      else
      begin
        Printer.canvas.font.Size := tmp_size;
        Printer.canvas.font.name := tmp_font;
        Printer.canvas.font.style := [];
      end;
      Printer.canvas.font.name := Printer.Fonts[15];
    end
    else
    begin
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        Format(vfmtstr, ['CONSUMO:', Consumo]));

      PrintIdx := PrintIdx + 1;
      if (Descuento <> 0) then
      begin
        if PrintType = OTRO then
          PrintIdx := PrintIdx + 1;

        PrintIdx := PrintIdx + 1;

        Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
          Format(vfmtstr, ['DESCUENTO:', Descuento]));
      end;

      if PrintType = OTRO then
        PrintIdx := PrintIdx + 1;

      PrintIdx := PrintIdx + 1;
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        Format(vfmtstr, ['TOTAL:', Consumo + Descuento]));
      PrintIdx := PrintIdx + 1;
      if PrintType = OTRO then
        PrintIdx := PrintIdx + 1;
    end;

    // Calculo propina a total - descuento o segun consumo
    if USA_PROPINA_TOTALDESCUENTO then
      propina := (Consumo + Descuento) * 0.1
    else
      propina := (Consumo) * 0.1;
    // ---------------------------------------------------
    Printer.canvas.font.Size := tmp_size;
    Printer.canvas.font.name := tmp_font;
    Printer.canvas.font.style := [];

    PrintIdx := PrintIdx + 4;
    if PrintType = OTRO then
    begin
      PrintIdx := PrintIdx - 2;
      Printer.canvas.font.Size := 9;
    end;

    PrintIdx := PrintIdx + 1;
    if PrintType = OTRO then
      PrintIdx := PrintIdx + 1;

    PrintIdx := PrintIdx + 1;
    Printer.canvas.font.Size := tmp_size;
    Printer.canvas.font.name := tmp_font;
    Printer.canvas.font.style := [];

    s := 'select fpm.tipo_pago, fpm.monto from Fpago_mesa fpm,Tipo_Pago tp ' +
      'where fpm.id_mesa=' + IntToStr(id_mesa) + ' and tp.factor<>' +
      IntToStr(TPDESCUENTO) + ' and tp.id_tipoPago=fpm.id_tipoPago';
    PQueryADO(ModuloBD.qSS2, s, 'o', '');
    if not(ModuloBD.qSS2.Eof) then
    begin
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        '----------------------------------------');
      PrintIdx := PrintIdx + 2;
    end;
    while not(ModuloBD.qSS2.Eof) do
    begin
      tipo_pago := ModuloBD.qSS2.FieldByName('Tipo_pago').asstring;
      monto := ModuloBD.qSS2.FieldByName('monto').AsFloat;
      if monto > 0 then
      begin
        Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
          Format('%18s %12m', [tipo_pago, monto]));

        PrintIdx := PrintIdx + 1;
      end;

      ModuloBD.qSS2.Next;
    end;
  end;

  if PrintType = OTRO then
  begin
    PrintIdx := PrintIdx - 1;
    Printer.canvas.font.Size := 8;
  end;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '----------------------------------------');

  PrintIdx := PrintIdx + 1;

  if PrintType = OTRO then
    Printer.canvas.font.Size := 8;

  if not ModuloBD.qSS3.Eof then
  begin
    if ModuloBD.qSS3.FieldByName('pie1').asstring <> '' then
    begin
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        ModuloBD.qSS3.FieldByName('pie1').asstring);
      PrintIdx := PrintIdx + 2;
    end;

    if ModuloBD.qSS3.FieldByName('pie2').asstring <> '' then
    begin
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        ModuloBD.qSS3.FieldByName('pie2').asstring);
      PrintIdx := PrintIdx + 2;
    end;

    if ModuloBD.qSS3.FieldByName('pie3').asstring <> '' then
    begin
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        ModuloBD.qSS3.FieldByName('pie3').asstring);
      PrintIdx := PrintIdx + 2;
    end;

    if ModuloBD.qSS3.FieldByName('pie4').asstring <> '' then
    begin
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        ModuloBD.qSS3.FieldByName('pie4').asstring);
      PrintIdx := PrintIdx + 2;
    end;

    if ModuloBD.qSS3.FieldByName('pie5').asstring <> '' then
    begin
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        ModuloBD.qSS3.FieldByName('pie5').asstring);
      PrintIdx := PrintIdx + 2;
    end;

    if ModuloBD.qSS3.FieldByName('pie6').asstring <> '' then
    begin
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        ModuloBD.qSS3.FieldByName('pie6').asstring);
      PrintIdx := PrintIdx + 2;
    end;

    if ModuloBD.qSS3.FieldByName('pie7').asstring <> '' then
    begin
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        ModuloBD.qSS3.FieldByName('pie7').asstring);
      PrintIdx := PrintIdx + 2;
    end;

    if ModuloBD.qSS3.FieldByName('pie8').asstring <> '' then
    begin
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        ModuloBD.qSS3.FieldByName('pie8').asstring);
      PrintIdx := PrintIdx + 2;
    end;

    if ModuloBD.qSS3.FieldByName('pie9').asstring <> '' then
    begin
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        ModuloBD.qSS3.FieldByName('pie9').asstring);
      PrintIdx := PrintIdx + 2;
    end;

    if ModuloBD.qSS3.FieldByName('pie10').asstring <> '' then
    begin
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        ModuloBD.qSS3.FieldByName('pie10').asstring);
      PrintIdx := PrintIdx + 2;
    end;

    if PrintType = OTRO then
    begin
      PrintIdx := PrintIdx - 2;
      Printer.canvas.font.name := Printer.Fonts[1];
    end;

    if PrintType = OTRO then
      Printer.canvas.font.Size := 10;

    if PrintType = OTRO then
      PrintIdx := PrintIdx - 5;

    if PAGO_RANCHO then
    begin
      PrintIdx := PrintIdx + 30;
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        '                     -------------------');
      PrintIdx := PrintIdx + 1;
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        '                       VºBº Funcionario ');
      PrintIdx := PrintIdx + 1;
    end;

    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, PIE_METHODO);
    PrintIdx := PrintIdx + 2;
  end;

  Printer.EndDoc;
end;

procedure TMainForm.PrintEncabezado(id_mesa: integer);
var
  Nombre, s, Dircliente, Direccion, Telefono, vOperador, Puntaje_actual: string;
  LPidx, i, dmax, lmax: integer;
  NumeroRut: string;
  DescripTipoCuenta: string;
  NumeroTicket: integer;
  tmp_size: integer;
  tmp_font: string;
  NAME_IMPRESORA_DELY: string;
  NumMes, NumDia1, NumDia2, NumMes2: integer;
  FechaCumple: string;
  HoraMesa: string;
  IdFuncionario: string;
  NombreFuncionario, NombreRango, NombreReparticion: string;
  NombreAltaReparticion, NombreTipoFuncionario, NombreEscalafon: string;
  RUTFuncionario, NombreDepto: string;
  FolioAImprimir: string;
begin
  PrintIdx := 0;
  PrintHeight := 10;
  s := 'select nombre,direccion,telefono,diafiscal from Conf_sistema';
  PQueryADO(ModuloBD.qSS1, s, 'o', '');
  Nombre := trim(ModuloBD.qSS1.FieldByName('nombre').asstring);
  Direccion := ModuloBD.qSS1.FieldByName('direccion').asstring;
  Telefono := ModuloBD.qSS1.FieldByName('telefono').asstring;

  s := 'select nombre from Operador where id_operador=' +
    IntToStr(ID_OPERADOR_CIERRE);
  PQueryADO(ModuloBD.qSS1, s, 'o', '');
  vOperador := ModuloBD.qSS1.FieldByName('nombre').asstring;

  NAME_IMPRESORA_DELY := 'CUENTA';

  s := 'select * from Impresora where UPPER(nombre)=''' +
    NAME_IMPRESORA_DELY + '''';
  PQueryADO(ModuloBD.qSS1, s, 'o', '');
  PrintType := ModuloBD.qSS1.FieldByName('Tipo').asInteger;
  LPidx := LocalPrintIdx(NAME_IMPRESORA_DELY);
  if (LPidx <> -100) then
  begin // IMPRESORA DEFINIDA EXISTE EN SISTEMA
    Printer.Printerindex := LPidx;
    Case PrintType of
      TMT88II:
        begin
          PrintHeight := 10;
          Printer.canvas.font.name := '15 cpi';
        end;
      TMU200D:
        begin
          PrintHeight := 10;
          Printer.canvas.font.name := '13.3 cpi';
        end;
      IBM4610:
        begin
          PrintHeight := 10;
          Printer.canvas.font.name := '20 cpi';
        end;
      PTRSTD:
        begin
          PrintHeight := 20;
          Printer.canvas.font.name := Printer.Fonts[0];
        end;
      SAMSUMG:
        begin
          PrintHeight := 20;
          Printer.canvas.font.name := '13.3 cpi';
        end;
      SAMSUNG:
        begin
          Printer.canvas.font.name := 'FontA1x1';
        end;
      SRP270:
        begin
          PrintHeight := 12;
          Printer.canvas.font.name := 'FontA1x1';
        end;
      SRP270C2:
        begin
          Printer.canvas.font.name := 'FontA1x1';
        end;
      SAMSUNG_ESP:
        begin
          Printer.canvas.font.name := 'FontA1x1';
        end;
      EPSON_SRP:
        begin
          PrintHeight := 10;
          Printer.canvas.font.name := Printer.Fonts[0];
        end;
      OTRO:
        begin
          PrintHeight := 25;
          PrintIdx := 0;
          Printer.canvas.font.Size := 10;
          Printer.canvas.font.name := Printer.Fonts[1];
        end;
    else
      begin
        PrintHeight := PrintType;
        Printer.canvas.font.name := Printer.Fonts[0];
      end;
    end;
  end;

  s := 'select convert(varchar,abierta,8) as [abierta] from mesa where id_mesa='
    + IntToStr(id_mesa);
  PQueryADO(ModuloBD.qSS1, s, 'o', '');
  if ModuloBD.qSS1.FieldByName('abierta').asstring = '' then
    HoraMesa := TimeToStr(time)
  else
    HoraMesa := ModuloBD.qSS1.FieldByName('abierta').asstring;

  Printer.beginDoc;
  PrintIdx := PrintIdx + 1;

  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, Nombre);
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, Direccion);
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, 'FONO:' + Telefono);
  PrintIdx := PrintIdx + 2;

  if PrintType = SAMSUNG then
    Printer.canvas.font.name := 'FontB2x2';

  if PrintType = OTRO then
  begin
    Printer.canvas.font.Size := 13;
    Printer.canvas.font.style := [fsBold];
    Printer.canvas.font.name := Printer.Fonts[1];
  end;

  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, 'C O N S U M O');
  PrintIdx := PrintIdx + 3;

  if PrintType = SAMSUNG then
    Printer.canvas.font.name := 'FontA1x1';

  if PrintType = OTRO then
  begin
    Printer.canvas.font.Size := 10;
    Printer.canvas.font.style := [];
    Printer.canvas.font.name := Printer.Fonts[1];
    PrintHeight := 22;
  end;

  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, '' + DiaFiscalR + '  ' +
    TimeToStr(time));
  PrintIdx := PrintIdx + 1;

  if PrintType = OTRO then
    PrintIdx := PrintIdx + 1;

  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, 'OPERADOR: ' + vOperador);
  PrintIdx := PrintIdx + 1;

  if PrintType = OTRO then
    PrintIdx := PrintIdx + 1;

  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    'CUENTA: ' + IntToStr(id_mesa));
  PrintIdx := PrintIdx + 1;

  if PrintType = OTRO then
    PrintIdx := PrintIdx + 1;

  FolioAImprimir := 'Nº FOLIO: ' + IntToStr(NUMERO_FOLIO_RANCHO);
  PrintIdx := PrintIdx + 2;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    Centerstring(FolioAImprimir, 40));
  PrintIdx := PrintIdx + 2;
  s := 'update mesa set numero_folio=' + IntToStr(NUMERO_FOLIO_RANCHO) +
    ' where id_mesa=' + IntToStr(id_mesa);
  PQueryADO(ModuloBD.qSS1, s, 'e', '');

  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '----------------------------------------');
  PrintIdx := PrintIdx + 1;
  PrintIdx := PrintIdx + 2;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    Centerstring('** FUNCIONARIO **', 40));
  PrintIdx := PrintIdx + 2;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, 'DIBICAR');
  PrintIdx := PrintIdx + 1;

  s := 'select nombre,RUT, DV from clientes where id_cliente=1';
  PQueryADO(ModuloBD.qSS1, s, 'o', '');
  NombreFuncionario := ModuloBD.qSS1.FieldByName('nombre').asstring;
  RUTFuncionario := ModuloBD.qSS1.FieldByName('rut').asstring + '-' +
    ModuloBD.qSS1.FieldByName('dv').asstring;

  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, NombreFuncionario);
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, RUTFuncionario);
  PrintIdx := PrintIdx + 1;

  s := 'select cc.NOMBRE from credito_cliente cr, centro_costo cc where cr.ID_CENTROCOSTO=cc.ID_CENTROCOSTO and cr.ID_MESA='
    + IntToStr(id_mesa);
  PQueryADO(ModuloBD.qSS1, s, 'o', '');
  NombreDepto := ModuloBD.qSS1.FieldByName('nombre').asstring;

  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, 'Depto.:' + NombreDepto);
  PrintIdx := PrintIdx + 1;

  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '----------------------------------------');
  PrintIdx := PrintIdx + 5;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, 'MESA:' + IntToStr(1) +
    '             CLIENTES: 1');
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, Format('CUENTA: %-12d %8s',
    [id_mesa, HoraMesa]));
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '----------------------------------------');
  PrintIdx := PrintIdx + 2;
end;

procedure TMainForm.PrintCuenta(id_mesa_rancho: integer);
var
  i, d, cant: integer;
  Consumo, cantidad, precio, stotal: real;
  PtrCuenta, montorec: integer;
  s, id_mesa, Nombre, vfmtstr, vfmtdsc, vfmtstr2, vfmtstotal, gnombre, agrupa,
    linea_imprimir: string;
  Prod_Entra, Prod_Sale, LineaPrintCambio, vfmtstrCambio: string;
  DiferenciaMenuChino: real;
  HuboCambios: Boolean;
  IdProdSale, horaenv: string;
  vfmtstrSinPrecio: string;
  vfmtstrSinPrecio2: string;
  vFmtStrDesctoProd, vFmtStrDesctoTotal: string;
  DesctoProducto: real;

  { Log para ver que pasa en los insaciables }
  ArchLog: textfile;
  NombreLog: string;

  ContadorFilas, Pagina: integer;

  ADevice, ADriver, APort: array [0 .. 255] of Char;
  DevMode: THandle;
  PtrDevMode: PDevMode;
  PaperWidth, PaperLength, PaperSize: integer;
  ImprimeRancho: Boolean;
begin
  FormatSettings.Currencystring := '$';
  FormatSettings.THOUSANDSEPARATOR := ',';
  FormatSettings.CurrencyFormat := 2;
  FormatSettings.CurrencyDecimals := 0;
  FormatSettings.NegCurrFormat := 12;

  Consumo := 0;
  d := 1;
  if (Printer.printing) then
    exit;

  PtrCuenta := LocalPrintIdx('CUENTA');
  if (PtrCuenta <> -100) then
    Printer.Printerindex := PtrCuenta
  else if PCTADEFAULT then
    Printer.Printerindex := -1
  else
    exit;

  {
    Rutina Para Imprimir los documentos electrónicos
    ocupando una impresora que no este predertminada
    03/04/2019
    By A.N.
  }
  PaperWidth := 90000;
  PaperLength := 90000;
  PaperSize := 90000;

  Printer.GetPrinter(ADevice, ADriver, APort, DevMode);

  if DevMode <> 0 then
  begin
    PtrDevMode := GlobalLock(DevMode);
    with PtrDevMode^ do
    begin
      strcopy(dmDevicename, ADevice);
      dmFields := dmFields or DM_PAPERWIDTH or DM_PAPERLENGTH or DM_PAPERSIZE;
      dmPaperWidth := PaperWidth;
      dmPaperLength := PaperLength;
      dmPaperSize := PaperSize;
    end;
    GlobalUnlock(DevMode);
    Printer.Printerindex := PtrCuenta;
  end;

  PrintEncabezado(id_mesa_rancho);

  Case PrintType of
    TMT88II:
      begin
        if ELIMINAR_DECIMALES_COMANDA_PRECTA then
        begin
          vfmtstr := '%3.0f %-23.23s%12m';
          vfmtstr2 := '%3.0f %-23.23s%-3s%10m';
          vfmtstrCambio := '%3.0f %-23.23s';
        end
        else
        begin
          vfmtstr := '%3.2f %-23.23s%12m';
          vfmtstr2 := '%3.2f %-20.13s %-3.10s%12m';
          vfmtstrCambio := '%3.2f %-23.23s';
        end;
        vfmtdsc := '     %-23.23s%12m';
        vfmtstotal := '     %-23.23s%12m';
        vfmtstrSinPrecio := '%3.2f %-23.23s';
        vfmtstrSinPrecio2 := '%3.2f %-20.13s %-3.10s';
      end;
    TMU200D:
      begin
        PrintHeight := 10;
        if ELIMINAR_DECIMALES_COMANDA_PRECTA then
        begin
          vfmtstr := '%3.0f %-13.13s%12m';
          vfmtstr2 := '%3.0f %-10.03s %-3.10s%12m';
          vfmtstrCambio := '%3.0f %-13.13s';
        end
        else
        begin
          vfmtstr := '%3.2f %-13.13s%12m';
          vfmtstr2 := '%3.2f %-10.03s %-3.10s%12m';
          vfmtstrCambio := '%3.2f %-13.13s';
        end;
        vfmtdsc := '     %-13.13s%12m';
        vfmtstotal := '     %-13.13s%12m';
        vfmtstrSinPrecio := '%3.2f %-13.13s';
        vfmtstrSinPrecio2 := '%3.2f %-10.03s %-3.10s';
      end;
    PTRSTD:
      begin
        PrintHeight := 20;
        if ELIMINAR_DECIMALES_COMANDA_PRECTA then
        begin
          vfmtstr := '%3.0f %-13.13s%12m';
          vfmtstr2 := '%3.0f %-10.03s %-3.10s%12m';
          vfmtstrCambio := '%3.0f %-13.13s';
        end
        else
        begin
          vfmtstr := '%3.2f %-13.13s%12m';
          vfmtstr2 := '%3.2f %-10.03s %-3.10s%12m';
          vfmtstrCambio := '%3.2f %-13.13s';
        end;
        vfmtdsc := '     %-13.13s%12m';
        vfmtstotal := '     %-13.13s%12m';
        vfmtstrSinPrecio := '%3.2f %-13.13s';
        vfmtstrSinPrecio2 := '%3.2f %-10.03s %-3.10s';
      end;
    SAMSUMG:
      begin
        PrintHeight := 20;
        Printer.canvas.font.name := '13.3 cpi';
        if ELIMINAR_DECIMALES_COMANDA_PRECTA then
        begin
          vfmtstr := '%3.0f %-13.13s%12m';
          vfmtstr2 := '%3.0f %-10.03s %-3.10s%12m';
          vfmtstrCambio := '%3.0f %-13.13s';
        end
        else
        begin
          vfmtstr := '%3.2f %-13.13s%12m';
          vfmtstr2 := '%3.2f %-10.03s %-3.10s%12m';
          vfmtstrCambio := '%3.2f %-13.13s';
        end;
        vfmtdsc := '     %-13.13s%12m';
        vfmtstotal := '     %-13.13s%12m';
        vfmtstrSinPrecio := '%3.2f %-13.13s';
        vfmtstrSinPrecio2 := '%3.2f %-10.03s %-3.10s';
      end;
    SAMSUNG:
      begin
        Printer.canvas.font.name := 'FontA1x1';
        if ELIMINAR_DECIMALES_COMANDA_PRECTA then
        begin
          vfmtstr := '%3.0f %-28s%7m';
          vfmtstr2 := '3.0f %-24s %4s%7m';
          vfmtstrCambio := '%3.0f %-28s';
        end
        else
        begin
          vfmtstr := '%3.2f %-28s%7m';
          vfmtstr2 := '3.2f %-24s %-4s%7m';
          vfmtstrCambio := '%3.2f %-28s';
        end;
        vfmtdsc := '     %-28s%7m';
        vfmtstotal := '     %-7.7s%7m';
        vfmtstrSinPrecio := '%3.2f %-28s';
        vfmtstrSinPrecio2 := '%3.2f %-24s %-4s';
      end;
    SRP270:
      begin
        PrintHeight := 12;
        if ELIMINAR_DECIMALES_COMANDA_PRECTA then
        begin
          vfmtstr := '%3.0f %-23.23s%10m';
          vfmtstr2 := '%3.0f %-12.11s %-4.5s%11m';
          vfmtstrCambio := '%3.0f %-23.23s';
          vFmtStrDesctoProd := '%3.0f %-28.28s%10m%10m';
        end
        else
        begin
          vfmtstr := '%3.2f %-23.23s%10m';
          vfmtstr2 := '%3.2f %-14.11s %-4.5s%11m';
          vfmtstrCambio := '%3.2f %-23.23s';
          vFmtStrDesctoProd := '%3.2f %-28.28s%10m%10m';
        end;
        vFmtStrDesctoTotal := '     %-28.28s%10m';
        vfmtdsc := '     %-23.23s%10m';
        vfmtstotal := '     %-23.23s%10m';
        vfmtstrSinPrecio := '%3.2f %-23.23s';
        vfmtstrSinPrecio2 := '%3.2f %-20s %-3s';
      end;
    SRP270C2:
      begin
        Printer.canvas.font.name := 'FontA1x1';
        if ELIMINAR_DECIMALES_COMANDA_PRECTA then
        begin
          vfmtstr := '%3.0f %-23.23s%10m';
          vfmtstr2 := '%3.0f %-10.03s %-3.10s%10m';
          vfmtstrCambio := '%3.0f %-23.23s';
        end
        else
        begin
          vfmtstr := '%3.2f %-23.23s%10m';
          vfmtstr2 := '%3.2f %-10.03s %-3.10s%10m';
          vfmtstrCambio := '%3.2f %-23.23s';
        end;
        vfmtdsc := '     %-23.23s%10m';
        vfmtstotal := '     %-23.23s%10m';
        vfmtstrSinPrecio := '%3.2f %-23.23s';
        vfmtstrSinPrecio2 := '%3.2f %-20.03s %-3.10s';
      end;
    SAMSUNG_ESP:
      begin
        Printer.canvas.font.name := 'FontA1x1';
        if ELIMINAR_DECIMALES_COMANDA_PRECTA then
        begin
          vfmtstr := '%3.0f %-21s%7m';
          vfmtstr2 := '%3.0f %-17s%-4s%7m';
          vfmtstrCambio := '%3.0f %-21s';
        end
        else
        begin
          vfmtstr := '%3.2f %-21s%7m';
          vfmtstr2 := '%3.2f %-17s%-4s%7m';
          vfmtstrCambio := '%3.2f %-21s';
        end;
        vfmtdsc := '     %-21s%7m'; // estaba en 21
        vfmtstotal := '     %-7.7s%7m';
        vfmtstrSinPrecio := '%3.2f %-21s';
        vfmtstrSinPrecio2 := '%3.2f %-17s %-4s';
      end;
    EPSON_SRP:
      begin
        PrintHeight := 10;
        if ELIMINAR_DECIMALES_COMANDA_PRECTA then
        begin
          vfmtstr := '%3.0f %-13.13s%12m';
          vfmtstr2 := '%3.0f %-10.03s %-3.10%12m';
          vfmtstrCambio := '%3.0f %-13.13s';
        end
        else
        begin
          vfmtstr := '%3.2f %-13.13s%12m';
          vfmtstr2 := '%3.2f %-10.03s %-3.10%12m';
          vfmtstrCambio := '%3.2f %-13.13s';
        end;
        vfmtdsc := '     %-13.13s%12m';
        vfmtstotal := '     %-13.13s%12m';
        vfmtstrSinPrecio := '%3.2f %13.13s';
        vfmtstrSinPrecio2 := '%3.2f %10.03s %-3.10s'
      end;
    OTRO:
      begin
        if ELIMINAR_DECIMALES_COMANDA_PRECTA then
        begin
          vfmtstr := '%3.0f %-13.13s%20m';
          vfmtstr2 := '%3.0f %-10.03s %-3.10%20m';
          vfmtstrCambio := '%3.0f %-13.13s';
        end
        else
        begin
          vfmtstr := '%3.2f %-13.13s%20m';
          vfmtstr2 := '%3.2f %-10.03s %-3.10%20m';
          vfmtstrCambio := '%3.2f %-13.13s';
        end;
        vfmtdsc := '     %-13.13s%12m';
        vfmtstotal := '     %-13.13s%12m';
        vfmtstrSinPrecio := '%3.2f %13.13s';
        vfmtstrSinPrecio2 := '%3.2f %10.03s %-3.10';
      end;
  else
    begin
      PrintHeight := PrintType;
      if ELIMINAR_DECIMALES_COMANDA_PRECTA then
      begin
        vfmtstr := '%3.0f %-23.23s%20m';
        vfmtstrCambio := '%3.0f %-23.23s';
      end
      else
      begin
        vfmtstr := '%3.2f %-23.23s%20m';
        vfmtstrCambio := '%3.2f %-23.23s';
      end;
      vfmtdsc := '     %-23.23s%20m';
      vfmtstotal := '     %-23.23s%15m';
      vfmtstrSinPrecio := '%3.2f %-23.23s';
    end;
  end;

  id_mesa := IntToStr(id_mesa_rancho);
  Consumo := 0;
  if PrintType = OTRO then
  begin
    PrintIdx := PrintIdx + 1;
    Printer.canvas.font.name := Printer.Fonts[1];
  end;

  {
    Revisar si es una precuenta al cierre para escribir un titulo
    19/12/2018
  }
  if USA_TITULO_PRECUENTA_ALCIERRE then
  begin
    s := 'select tipo_pago from fpago_mesa where id_mesa=' + id_mesa;
    PQueryADO(ModuloBD.qSS1, s, 'o', '');
    if ModuloBD.qSS1.FieldByName('tipo_pago').asstring <> '' then
    begin
      PrintIdx := PrintIdx + 2;
      ImprimeRancho := True;
      { se deja en TRUE para imprimir los productos de rancho 04/05/2021 }
      PRECUENTA_FINAL := True;
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        Centerstring('CUENTA FINAL CERRADA', 40));
      PrintIdx := PrintIdx + 2;
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        '----------------------------------------');
      PrintIdx := PrintIdx + 1;
    end
    else
    begin
      PrintIdx := PrintIdx + 2;
      ImprimeRancho := True;
      PRECUENTA_FINAL := False;
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        Centerstring('PRECUENTA', 40));
      PrintIdx := PrintIdx + 2;
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        '----------------------------------------');
      PrintIdx := PrintIdx + 1;
    end;
  end;

  {
    Aqui estaba todo lo concerniente al MENU CHIO. Pero sa saco, ya que en carabineros no se usara
    18/04/2021
    by A.N.
  }

  if (PRINTCTAGRUPO > 1) then
  begin
    s := 'select g.pOrden,g.nombre as gnombre,pr.descripcion as nombre,sum(p.cantidad) as cantidad,'
      + ' round(sum(p.cantidad*p.preciounit),1) as precio, convert(varchar,p.hora,8) as [hora], pr.id_familia '
      + ' from pedido p, producto pr,familia f, grupomayor g ' +
      ' where p.id_producto=pr.id_producto and pr.id_familia=f.id_familia ' +
      ' and g.id_grupomayor=f.id_grupomayor ' + ' and p.id_Mesa=' + id_mesa +
      ' and p.id_menuespecial=0 ' +
      'group by g.porden,g.nombre,p.id_pedido,pr.id_producto,pr.descripcion,p.hora,pr.id_familia '
      + 'order by g.porden,g.nombre,p.id_pedido,pr.id_producto,pr.descripcion asc';
    PQueryADO(ModuloBD.qSS3, s, 'o',
      'Cerrar Mesa: Extrayendo Tope Credito para cliente');
    gnombre := ModuloBD.qSS3.FieldByName('gnombre').asstring;
    PrintIdx := PrintIdx + 1;
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format('%-23.23s', [gnombre]));
    PrintIdx := PrintIdx + 1;

    {
      ciclo que imprime los productos agrupados
    }
    ContadorFilas := 0;
    Pagina := 1;
    while not ModuloBD.qSS3.Eof do
    begin
      {
        Validamos que el producto que se imprima NO CORRESPONDA A RANCHO
        21/04/2021
        BY A.N.
      }
      s := 'select tc.id_tipo_carta from tipo_carta tc, detalle_tipo_carta dc '
        + 'where tc.id_tipo_carta=dc.id_tipo_carta and upper(tc.nombre)=''RANCHO'' '
        + 'and dc.ID_FAMILIA=' + ModuloBD.qSS3.FieldByName
        ('id_familia').asstring;
      PQueryADO(ModuloBD.qSS4, s, 'o', '');
      if (ModuloBD.qSS4.FieldByName('id_tipo_carta').asstring = '') or
        (ImprimeRancho) then
      begin
        cantidad := ModuloBD.qSS3.FieldByName('cantidad').AsFloat;
        Nombre := ModuloBD.qSS3.FieldByName('nombre').asstring;
        precio := ModuloBD.qSS3.FieldByName('precio').AsFloat;
        horaenv := HoraDB(ModuloBD.qSS3.FieldByName('hora').asstring);
        if (gnombre <> ModuloBD.qSS3.FieldByName('gnombre').asstring) then
        begin
          if not(USA_PRECUENTAS_SIN_VALOR) then
          begin
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
              Format(vfmtstotal, ['SUBTOTAL', stotal]));
            PrintIdx := PrintIdx + 1;

            if PrintType = OTRO then
            begin
              PrintIdx := PrintIdx + 1;
              Printer.canvas.font.name := Printer.Fonts[1];
            end;
          end;

          gnombre := ModuloBD.qSS3.FieldByName('gnombre').asstring;
          Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
            Format('%-23.23s', [gnombre]));
          PrintIdx := PrintIdx + 1;

          if PrintType = OTRO then
          begin
            PrintIdx := PrintIdx + 1;
            Printer.canvas.font.name := Printer.Fonts[1];
          end;

          stotal := 0;
        end;
        if (precio <> 0) or (PCTAPRECIOCERO) then
        begin
          if not(USA_PRECUENTAS_SIN_VALOR) then
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
              Format(vfmtstr, [cantidad, Nombre, precio]))
          else
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
              Format(vfmtstrSinPrecio, [cantidad, Nombre]));

          PrintIdx := PrintIdx + 1;

          if PrintType = OTRO then
          begin
            PrintIdx := PrintIdx + 1;
            Printer.canvas.font.name := Printer.Fonts[1];
          end;

          Consumo := roundn(Consumo + precio);
          stotal := stotal + precio;
        end;
        ContadorFilas := ContadorFilas + 1;
      end;

      ModuloBD.qSS3.Next;
    end;
    if not(USA_PRECUENTAS_SIN_VALOR) then
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        Format(vfmtstotal, ['SUBTOTAL', stotal]));

    PrintIdx := PrintIdx + 1;

    if PrintType = OTRO then
    begin
      PrintIdx := PrintIdx + 2;
      Printer.canvas.font.name := Printer.Fonts[1];
    end;

    gnombre := ModuloBD.qSS3.FieldByName('gnombre').asstring;

    s := 'select tipo_pago, monto from fpago_mesa where monto<0 and id_mesa='
      + id_mesa;
    PQueryADO(ModuloBD.qSS3, s, 'o',
      'Cerrar Mesa: Extrayendo Tope Credito para cliente');
    while not ModuloBD.qSS3.Eof do
    begin
      Nombre := ModuloBD.qSS3.FieldByName('tipo_pago').asstring;
      precio := ModuloBD.qSS3.FieldByName('monto').AsFloat;
      if not(USA_PRECUENTAS_SIN_VALOR) then
        Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
          Format(vfmtdsc, [Nombre, precio]))
      else
        Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
          Format('%-23.23s', [Nombre]));

      PrintIdx := PrintIdx + 1;

      if PrintType = OTRO then
      begin
        PrintIdx := PrintIdx + 2;
        Printer.canvas.font.name := Printer.Fonts[1];
      end;

      ModuloBD.qSS3.Next;
    end;
  end
  else
  begin
    if CUENTA_AGRUPADA then
      agrupa := ' group by prod.id_producto,p.id_producto, prod.descripcion, p.preciounit, p.hora, p.id_pedido, prod.id_familia '
    else
      agrupa := ' group by prod.id_producto,p.hora, prod.descripcion, p.preciounit, p.id_producto, p.id_pedido, prod.id_familia ';

    if SEPARA_PEDIDO_HAPPY_HOUR then
    begin
      s := 'select sum(cantidad) as cantidad, prod.descripcion as nombre, round(sum(preciounit*cantidad),1) as precio, '
        + 'prod.id_producto, convert(varchar,p.hora,8) as [hora], prod.id_familia '
        + 'from pedido p, producto prod ' +
        'where p.id_producto=prod.id_producto ' + 'and p.id_mesa=' + id_mesa +
        ' and p.id_menuespecial=0 ' + agrupa +
        ' order by p.id_pedido, prod.id_producto,p.id_producto, prod.descripcion, p.preciounit, p.hora';
      PQueryADO(ModuloBD.qSS3, s, 'o', '');
    end
    else
    begin
      s := 'select sum(cantidad) as cantidad, prod.descripcion as nombre, round(sum(preciounit*cantidad),1) as precio, '
        + 'prod.id_producto, convert(varchar,p.hora,8) as [hora], prod.id_familia '
        + 'from pedido p, producto prod ' +
        'where p.id_producto=prod.id_producto ' + 'and p.id_mesa=' + id_mesa +
        ' and p.id_menuespecial=0 ' + agrupa +
        ' order by p.id_pedido, prod.id_producto,p.id_producto, prod.descripcion, p.preciounit, p.hora';
      PQueryADO(ModuloBD.qSS3, s, 'o',
        'Cerrar Mesa: Extrayendo Tope Credito para cliente');
    end;

    if PrintType = OTRO then
      Printer.canvas.font.name := Printer.Fonts[1];

    {
      Ciclo que imprime el detalle de los productos
    }
    ContadorFilas := 0;
    Pagina := 1;
    while not ModuloBD.qSS3.Eof do
    begin
      {
        Validamos que el producto que se imprima NO CORRESPONDA A RANCHO
        21/04/2021
        BY A.N.
      }
      s := 'select tc.id_tipo_carta from tipo_carta tc, detalle_tipo_carta dc '
        + 'where tc.id_tipo_carta=dc.id_tipo_carta and upper(tc.nombre)=''RANCHO'' '
        + 'and dc.ID_FAMILIA=' + ModuloBD.qSS3.FieldByName
        ('id_familia').asstring;
      PQueryADO(ModuloBD.qSS4, s, 'o', '');
      if (ModuloBD.qSS4.FieldByName('id_tipo_carta').asstring = '') or
        (ImprimeRancho) then
      begin
        cantidad := ModuloBD.qSS3.FieldByName('cantidad').AsFloat;
        horaenv := HoraDB(ModuloBD.qSS3.FieldByName('hora').asstring);
        if PrintType = SAMSUNG_ESP then
          Nombre := copy(ModuloBD.qSS3.FieldByName('nombre').asstring, 1, 21)
        else
          Nombre := ModuloBD.qSS3.FieldByName('nombre').asstring;

        precio := ModuloBD.qSS3.FieldByName('precio').AsFloat;
        {
          DESCUENTO AL PRODUCTO
          vFmtStrDesctoProd
          30/10/2019
          by A.N.
        }
        DesctoProducto := 0;
        if (precio <> 0) or (PCTAPRECIOCERO) then
        begin
          if not(USA_PRECUENTAS_SIN_VALOR) then
            linea_imprimir := Format(vfmtstr, [cantidad, Nombre, precio])
          else
            linea_imprimir := Format(vfmtstrSinPrecio, [cantidad, Nombre]);

          Printer.canvas.TextOut(0, PrintIdx * PrintHeight, linea_imprimir);
          PrintIdx := PrintIdx + 1;

          if PrintType = OTRO then
          begin
            PrintIdx := PrintIdx + 1;
            Printer.canvas.font.name := Printer.Fonts[1];
          end;
          Consumo := roundn(Consumo + precio);
        end;

        ContadorFilas := ContadorFilas + 1;
      end;

      ModuloBD.qSS3.Next;
    end;

    s := 'select tipo_pago, monto from fpago_mesa where monto<0 and id_mesa='
      + id_mesa;
    PQueryADO(ModuloBD.qSS3, s, 'o',
      'Cerrar Mesa: Extrayendo Tope Credito para cliente');
    while not ModuloBD.qSS3.Eof do
    begin
      Nombre := ModuloBD.qSS3.FieldByName('tipo_pago').asstring;
      precio := ModuloBD.qSS3.FieldByName('monto').AsFloat;
      if not(USA_PRECUENTAS_SIN_VALOR) then
        Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
          Format(vfmtdsc, [Nombre, precio]))
      else
        Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
          Format('%-23.23s', [Nombre]));

      PrintIdx := PrintIdx + 1;
      ModuloBD.qSS3.Next;
    end;

  end;

  PrintPiePagina(id_mesa_rancho);
end;

procedure TMainForm.TraspasaRebajesNoAplica;
var
  s, n_id_mov, dia_fiscal, Id_Articulo, cant, id_bodega, bodega, centro_ingreso,
    precio, nuevo_enstock, costounit, nuevo_saldo, nuevo_total, stock_ant,
    IdUnidInventario, id_centroingreso: string;
begin
  FormatSettings.shortdateformat := 'yyyy-mm-dd';
  s := 'select id_articulo, id_bodega, sum(cantidad) as cant, id_centroingreso '
    + 'from detmovart_tmp group by id_articulo, id_bodega, id_centroingreso';
  PQueryADO(ModuloBD.qSS_Rebaje, s, 'o', '');
  if not ModuloBD.qSS_Rebaje.Eof then
  begin
    s := 'select diafiscal,id_local from conf_sistema';
    PQueryADO(ModuloBD.qSS4, s, 'o', '');
    dia_fiscal := ModuloBD.qSS4.FieldByName('diafiscal').asstring;

    s := 'insert into movart (tipo,fecha,descripcion) ' + 'values (10,' + '''' +
      dia_fiscal + ''',' + '''Rebaje Inventario Prod.NoAplica: ' +
      dia_fiscal + ''')';
    PQueryADO(ModuloBD.qSS4, s, 'e', 'Generando Movimiento en Movart');

    s := 'SELECT @@IDENTITY AS ultimo';
    PQueryADO(ModuloBD.qSS4, s, 'o', 'Generando Movimiento en Movart');
    n_id_mov := IntToStr(ModuloBD.qSS4.FieldByName('ultimo').asInteger);
  end
  else
    exit;

  while not(ModuloBD.qSS_Rebaje.Eof) do
  begin
    Id_Articulo := ModuloBD.qSS_Rebaje.FieldByName('id_articulo').asstring;
    cant := ModuloBD.qSS_Rebaje.FieldByName('cant').asstring;
    id_bodega := ModuloBD.qSS_Rebaje.FieldByName('id_bodega').asstring;
    id_centroingreso := ModuloBD.qSS_Rebaje.FieldByName
      ('id_centroingreso').asstring;

    if StrToFloat(cant) <> 0 then
    begin
      s := 'select id_unid_inventario from conversion_unid where id_articulo=' +
        Id_Articulo;
      PQueryADO(ModuloBD.qSS4, s, 'o', '');
      IdUnidInventario := ModuloBD.qSS4.FieldByName
        ('id_unid_inventario').asstring;

      s := 'select nombre from bodega where id_bodega=' + id_bodega;
      PQueryADO(ModuloBD.qSS4, s, 'o', '');
      if not ModuloBD.qSS4.Eof then
        bodega := ModuloBD.qSS4.FieldByName('nombre').asstring
      else
        bodega := 'Rebaje';

      s := 'select nombre from centro_ingreso where id_centroingreso=' +
        id_centroingreso;
      PQueryADO(ModuloBD.qSS4, s, 'o', '');
      if not ModuloBD.qSS4.Eof then
        centro_ingreso := ModuloBD.qSS4.FieldByName('nombre').asstring
      else
        centro_ingreso := 'Rebaje';

      s := 'select top 1 preciounit,enstock,costounit from detmovart where id_articulo='
        + Id_Articulo + ' order by id_detmovart desc';
      PQueryADO(ModuloBD.qSS4, s, 'o', '');
      if not ModuloBD.qSS4.Eof then
      begin
        precio := ModuloBD.qSS4.FieldByName('preciounit').asstring;
        nuevo_enstock := Format('%8.2f',
          [ModuloBD.qSS4.FieldByName('enstock').AsFloat +
          ModuloBD.qSS_Rebaje.FieldByName('cant').AsFloat]);

        costounit := Format('%12.2f',
          [FnCostoActualArt(strtoint(Id_Articulo))]);
        if StrToFloat(precio) < 0 then
        begin
          s := 'select a.impuesto2, a.ultprecio, c.invxcompra from articulo a, conversion_unid c where a.id_articulo='
            + Id_Articulo + ' and a.id_articulo = c.id_articulo';
          PQueryADO(ModuloBD.qSS4, s, 'o', '');
          precio := Format('%12.2f',
            [ModuloBD.qSS4.FieldByName('ultprecio').AsFloat /
            ModuloBD.qSS4.FieldByName('invxcompra').AsFloat]);

          // EL cpp --> precio NO PUEDE SER NEGATIVO, se actualiza
          s := 'update articulo set precio=' +
            Format('%12.2f', [FnCostoActualArt(strtoint(Id_Articulo))]) +
            ' where id_articulo=' + Id_Articulo;
          PQueryADO(ModuloBD.qSS4, s, 'e', 'Actualizando PRECIO en Rebajes');
        end;
      end
      else
      begin
        nuevo_enstock := Format('%8.2f',
          [ModuloBD.qSS_Rebaje.FieldByName('cant').AsFloat]);
        s := 'select precio from articulo where id_articulo=' + Id_Articulo;
        PQueryADO(ModuloBD.qSS4, s, 'o', '');
        if not(ModuloBD.qSS4.Eof) then
        begin
          costounit := ModuloBD.qSS4.FieldByName('precio').asstring;
          precio := costounit;
        end
        else
        begin
          costounit := '0';
          precio := costounit;
        end;
      end;

      s := 'select top 1 saldo from detmovart where id_articulo=' + Id_Articulo
        + ' and id_bodega=' + id_bodega + ' order by id_detmovart desc';
      PQueryADO(ModuloBD.qSS4, s, 'o', '');
      if not(ModuloBD.qSS4.Eof) then
      begin
        nuevo_saldo := Format('%8.2f',
          [ModuloBD.qSS4.FieldByName('saldo').AsFloat +
          ModuloBD.qSS_Rebaje.FieldByName('cant').AsFloat]);
      end
      else
      begin
        nuevo_saldo := Format('%8.2f',
          [ModuloBD.qSS_Rebaje.FieldByName('cant').AsFloat]);
      end;

      nuevo_total := Format('%8.2f',
        [StrToFloat(nuevo_saldo) * StrToFloat(precio)]);
      stock_ant := Format('%8.2f',
        [ModuloBD.qSS4.FieldByName('saldo').AsFloat]);

      s := 'insert into detmovart (id_mov,id_tipo,nmov,id_articulo, preciounit, cant, enstock,id_bodorigen,'
        + 'id_boddestino,mov,saldo,debe,haber,total, costounitant,stockant,id_bodega,costounit,id_centroingreso,'
        + 'borigen,bdestino) values (' + n_id_mov + ',1,' + n_id_mov + ',' +
        Id_Articulo + ',''' + precio + ''',''' +
        Format('%8.2f', [StrToFloat(cant) * -1]) + ''',' + '''' + nuevo_enstock
        + ''',' + id_bodega + ',0,-1,''' + nuevo_saldo + ''',0,''' +
        Format('%8.2f', [StrToFloat(cant) * -1]) + ''',''' + nuevo_total + ''','
        + '''' + costounit + ''',''' + stock_ant + ''',' + id_bodega + ',''' +
        costounit + ''',' + id_centroingreso + ',''' + bodega + ''',''' +
        centro_ingreso + ''')';
      PQueryADO(ModuloBD.qSS4, s, 'e', '');

      s := 'insert into rebaje (id_articulo, cantidad, fecha, tipo_rebaje,id_unid_inventario,id_borigen,descripcion) '
        + 'values (' + Id_Articulo + ',' +
        Format('%8.2f', [StrToFloat(cant) * -1]) + ',' + '''' + dia_fiscal +
        ''',' + '10,' + IdUnidInventario + ',' + id_bodega + ',' +
        '''Rebaje X Ventas'')';
      PQueryADO(ModuloBD.qSS4, s, 'e', '');

      //RebajaStockBodega(Id_Articulo, id_bodega, StrToFloat(cant) * -1);
    end;
    ModuloBD.qSS_Rebaje.Next;
  end;

  s := 'select id_detmovart_tmp, id_mesa, id_producto, id_articulo, cantidad, id_bodega,'
    + 'fecha, convert(varchar,hora,8) as [hora], nombre_caja, id_pedido, id_centroingreso '
    + 'from detmovart_tmp order by id_detmovart_tmp';
  PQueryADO(ModuloBD.qSS_Rebaje, s, 'o', '');
  while not(ModuloBD.qSS_Rebaje.Eof) do
  begin
    s := 'insert into detmovart_tmphist (id_detmovart_tmp,id_mesa,id_producto,id_articulo,'
      + 'cantidad,id_bodega,fecha,hora,nombre_caja,id_pedido,id_centroingreso,costo) values ('
      + ModuloBD.qSS_Rebaje.FieldByName('id_detmovart_tmp').asstring + ',' +
      ModuloBD.qSS_Rebaje.FieldByName('id_mesa').asstring + ',' +
      ModuloBD.qSS_Rebaje.FieldByName('id_producto').asstring + ',' +
      ModuloBD.qSS_Rebaje.FieldByName('id_articulo').asstring + ',' +
      ModuloBD.qSS_Rebaje.FieldByName('cantidad').asstring + ',' +
      ModuloBD.qSS_Rebaje.FieldByName('id_bodega').asstring + ',' + '''' +
      ModuloBD.qSS_Rebaje.FieldByName('fecha').asstring + ''',' + '''' +
      ModuloBD.qSS_Rebaje.FieldByName('hora').asstring + ''',' + '''' +
      ModuloBD.qSS_Rebaje.FieldByName('nombre_caja').asstring + ''',' +
      IntToStr(ModuloBD.qSS_Rebaje.FieldByName('id_pedido').asInteger) + ',' +
      IntToStr(ModuloBD.qSS_Rebaje.FieldByName('id_centroingreso').asInteger) +
      ',' + FloatToStr(FnCostoActualArt(ModuloBD.qSS_Rebaje.FieldByName
      ('id_articulo').asInteger)) + ')';
    PQueryADO(ModuloBD.qSS4, s, 'e', '');

    ModuloBD.qSS_Rebaje.Next;
  end;

  s := 'delete from detmovart_tmp';
  PQueryADO(ModuloBD.qSS4, s, 'e', '');
end;

procedure TMainForm.InsertaRebajeNoAplica(IdMesaR, id_producto,
  IdBodegaR: integer; CantARebajar: real; NombreCaja: string);
var
  i, j: integer;
  s: string;
begin
  for i := 0 to 80 do
  begin
    LlenaLineaDMA[i].Id_Art := 0;
    LlenaLineaDMA[i].Can_Art := 0;
    LlenaLineaDMA[i].InvXrcta := 0;
    LlenaLineaDMA[i].Can_rebaje := 0;
    LlenaLineaDMA[i].Porciones := 1;
  end;

  if id_producto <> 0 then
  begin
    s := 'select a.id_producto,a.id_receta,b.id_articulo, b.cantidad,c.recetaxinv, r.porciones '
      + 'from producto a, receta_ingrediente b, conversion_unid c, receta r ' +
      ' where a.id_producto=' + IntToStr(id_producto) +
      ' and a.id_receta = b.id_receta ' +
      ' and b.id_articulo = c.id_articulo and a.id_receta=r.id_receta and b.estado=1';
    PQueryADO(ModuloBD.qSS3, s, 'o', 'buscando articulos por productos');
    i := 0;
    while not ModuloBD.qSS3.Eof do
    begin
      LlenaLineaDMA[i].Id_Art := ModuloBD.qSS3.FieldByName('id_articulo')
        .asInteger;
      LlenaLineaDMA[i].Can_Art := ModuloBD.qSS3.FieldByName('cantidad').AsFloat;
      LlenaLineaDMA[i].InvXrcta := ModuloBD.qSS3.FieldByName
        ('recetaxinv').AsFloat;

      if LlenaLineaDMA[i].Porciones <> 0 then
        LlenaLineaDMA[i].Can_rebaje :=
          (CantARebajar * -1 * (LlenaLineaDMA[i].Can_Art / LlenaLineaDMA[i]
          .InvXrcta)) / LlenaLineaDMA[i].Porciones
      else
        LlenaLineaDMA[i].Can_rebaje := CantARebajar * -1 *
          (LlenaLineaDMA[i].Can_Art / LlenaLineaDMA[i].InvXrcta);

      s := 'INSERT INTO detmovart_tmp (id_mesa,id_producto,id_pedido,id_articulo,cantidad,id_bodega,'
        + 'fecha,hora,nombre_caja,id_centroingreso) VALUES (' +
        IntToStr(IdMesaR) + ',' + FloatToStr(id_producto) + ',' + '1,' +
        IntToStr(LlenaLineaDMA[i].Id_Art) + ',' +
        FloatToStr(LlenaLineaDMA[i].Can_rebaje) + ',' + IntToStr(IdBodegaR) +
        ',' + '''' + DiaFiscalBD + ''',' + '''' + TimeToStr(time) + ''',' + ''''
        + NombreCaja + ''',' + '1)';
      PQueryADO(ModuloBD.qSS4, s, 'e', '');

      ModuloBD.qSS3.Next;
      i := i + 1;
    end;
  end;
end;

procedure TMainForm.InsertaRebajeRancho(IdMesaR, id_producto,
  IdBodegaR: integer; CantARebajar: real; NombreCaja: string);
var
  i, j: integer;
  s: string;
begin
  {
    Aqui rebajar la matriz del rancho con familias requeridas
    05/04/2022
  }
  for j := 0 to 10 do
  begin
    for i := 0 to 80 do
    begin
      LlenaLineaDMA[i].Id_Art := 0;
      LlenaLineaDMA[i].Can_Art := 0;
      LlenaLineaDMA[i].InvXrcta := 0;
      LlenaLineaDMA[i].Can_rebaje := 0;
      LlenaLineaDMA[i].Porciones := 1;
    end;

    if (ProdRancho[j].id_producto <> 0) and (ProdRancho[j].id_receta <> 0) then
    begin
      // Proceso las recetas por id_producto
      s := 'select a.id_producto,a.id_receta,b.id_articulo, b.cantidad,c.recetaxinv, r.porciones '
        + 'from producto a, receta_ingrediente b, conversion_unid c, receta r '
        + ' where a.id_producto=' + IntToStr(ProdRancho[j].id_producto) +
        ' and a.id_receta = b.id_receta ' +
        ' and b.id_articulo = c.id_articulo and a.id_receta=r.id_receta and b.estado=1';
      PQueryADO(ModuloBD.qSS3, s, 'o', 'buscando articulos por productos');
      i := 0;
      while not ModuloBD.qSS3.Eof do
      begin
        LlenaLineaDMA[i].Id_Art := ModuloBD.qSS3.FieldByName('id_articulo')
          .asInteger;
        LlenaLineaDMA[i].Can_Art := ModuloBD.qSS3.FieldByName
          ('cantidad').AsFloat;
        LlenaLineaDMA[i].InvXrcta := ModuloBD.qSS3.FieldByName
          ('recetaxinv').AsFloat;

        if LlenaLineaDMA[i].Porciones <> 0 then
          LlenaLineaDMA[i].Can_rebaje :=
            (CantARebajar * -1 * (LlenaLineaDMA[i].Can_Art / LlenaLineaDMA[i]
            .InvXrcta)) / LlenaLineaDMA[i].Porciones
        else
          LlenaLineaDMA[i].Can_rebaje := CantARebajar * -1 *
            (LlenaLineaDMA[i].Can_Art / LlenaLineaDMA[i].InvXrcta);

        s := 'INSERT INTO detmovart_tmp (id_mesa,id_producto,id_pedido,id_articulo,cantidad,id_bodega,'
          + 'fecha,hora,nombre_caja,id_centroingreso) VALUES (' +
          IntToStr(IdMesaR) + ',' + FloatToStr(ProdRancho[j].id_producto) + ','
          + '1,' + IntToStr(LlenaLineaDMA[i].Id_Art) + ',' +
          FloatToStr(LlenaLineaDMA[i].Can_rebaje) + ',' + IntToStr(IdBodegaR) +
          ',' + '''' + DiaFiscalBD + ''',' + '''' + TimeToStr(time) + ''',' +
          '''' + NombreCaja + ''',' + '1)';
        PQueryADO(ModuloBD.qSS4, s, 'e', '');

        ModuloBD.qSS3.Next;
        i := i + 1;
      end;
    end;
  end;
  DetmovartTmp_a_Detmovart;
end;

procedure TMainForm.TraspasaFpagoAFpagoMesaHist(DiaFiscalSTR: string);
var
  s: string;
  VueltoEfectivo, MontoMonedaExt: string;
  IdTurno: integer;
  FechaAHistorico, FechaActualFiscal: string;
begin
  FormatSettings.shortdateformat := 'yyyy-mm-dd';
  s := 'select id,id_mesa,tipo_pago,monto,id_tipopago,infopago,id_centroingreso,puntos_premio,'
    + 'vueltoefectivo,cuenta_corriente,banco,num_serie_cheque,nombre_caja,monto_moneda_extranjera,'
    + 'rut,dv,cingreso_pos,prop_pag,subida_cloud,id_mesaventadirecta,id_operador '
    + 'from fpago_mesa where cierre_fiscal=1';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  while not(ModuloBD.qSS.Eof) do
  begin
    FechaActualFiscal := DiaFiscalSTR;
    if ModuloBD.qSS.FieldByName('vueltoefectivo').asstring = '' then
      VueltoEfectivo := '0'
    else
      VueltoEfectivo := ModuloBD.qSS.FieldByName('vueltoefectivo').asstring;

    s := 'select id_turno, fecha from fpago_mesahist where id_mesa=' +
      ModuloBD.qSS.FieldByName('id_mesa').asstring;
    PQueryADO(ModuloBD.qSS2, s, 'o', '');
    if ModuloBD.qSS2.FieldByName('id_turno').asstring <> '' then
    begin
      IdTurno := ModuloBD.qSS2.FieldByName('id_turno').asInteger;
      FechaAHistorico := ModuloBD.qSS2.FieldByName('fecha').asstring;
    end
    else
    begin
      s := 'select id_turno, fecha from mesahist where id_mesa=' +
        ModuloBD.qSS.FieldByName('id_mesa').asstring;
      PQueryADO(ModuloBD.qSS2, s, 'o', '');
      if ModuloBD.qSS2.FieldByName('id_turno').asstring <> '' then
      begin
        IdTurno := ModuloBD.qSS2.FieldByName('id_turno').asInteger;
        FechaAHistorico := ModuloBD.qSS2.FieldByName('fecha').asstring;
      end
      else
        IdTurno := 0;
    end;

    if ModuloBD.qSS.FieldByName('monto_moneda_extranjera').asstring = '' then
      MontoMonedaExt := '0'
    else
      MontoMonedaExt := ModuloBD.qSS.FieldByName
        ('monto_moneda_extranjera').asstring;

    if FechaActualFiscal <> FechaAHistorico then
      FechaActualFiscal := FechaAHistorico;

    if IdTurno > 0 then
    begin
      s := 'insert into FPago_mesaHist (id_mesa,Tipo_pago,Monto,Fecha,id_TipoPago,infoPago,'
        + 'id_centroIngreso,id_turno, puntos_premio,vueltoefectivo,cuenta_corriente,banco,num_serie_cheque,'
        + 'nombre_caja,monto_moneda_extranjera,rut,dv,cingreso_pos,prop_pag,subida_cloud,id_mesaventadirecta,'
        + 'id_operador) values (' + ModuloBD.qSS.FieldByName('id_mesa').asstring
        + ',' + '''' + ModuloBD.qSS.FieldByName('Tipo_pago').asstring + ''',' +
        ModuloBD.qSS.FieldByName('Monto').asstring + ',' + '''' +
        FechaActualFiscal + ''',' + ModuloBD.qSS.FieldByName('id_tipoPago')
        .asstring + ',' + '''' + ModuloBD.qSS.FieldByName('infoPago').asstring +
        ''',' + ModuloBD.qSS.FieldByName('id_centroIngreso').asstring + ',' +
        IntToStr(IdTurno) + ',' + ModuloBD.qSS.FieldByName('puntos_premio')
        .asstring + ',' + VueltoEfectivo + ',' + '''' + ModuloBD.qSS.FieldByName
        ('cuenta_corriente').asstring + ''',' + '''' + ModuloBD.qSS.FieldByName
        ('banco').asstring + ''',' + '''' + ModuloBD.qSS.FieldByName
        ('num_serie_cheque').asstring + ''',' + '''' + ModuloBD.qSS.FieldByName
        ('nombre_caja').asstring + ''',' + MontoMonedaExt + ',' + '''' +
        ModuloBD.qSS.FieldByName('rut').asstring + ''',' + '''' +
        ModuloBD.qSS.FieldByName('dv').asstring + ''',' +
        ModuloBD.qSS.FieldByName('cingreso_pos').asstring + ',' +
        ModuloBD.qSS.FieldByName('prop_pag').asstring + ',' +
        ModuloBD.qSS.FieldByName('subida_cloud').asstring + ',' +
        ModuloBD.qSS.FieldByName('id_mesaventadirecta').asstring + ',' +
        ModuloBD.qSS.FieldByName('id_operador').asstring + ')';
      PQueryADO(ModuloBD.qSS2, s, 'e', '');
    end;

    ModuloBD.qSS.Next;
  end;

  s := 'delete from fpago_mesa where cierre_fiscal=1';
  PQueryADO(ModuloBD.qSS2, s, 'e', '');
end;

procedure TMainForm.TraspasaPedidoAVentaHist(DiaFiscalSTR: string;
  DiaFiscalDT: TDateTime);
var
  s: string;
  DescripcionProducto, IdPeriodo, IdFamilia: string;
  IdCentroIngreso, PagoPrepago: string;
  IdTurno, NumeroDia: integer;
  PrecioUnitNeto: real;
  FechaAHistorico, FechaActualFiscal: string;
  CostoProducto: real;
  i, IdxCosto: integer;
  CostoReceta, costounit: real;
  IdArt: string;
  cant, RecXInv: real;
  IvaCostoArt, Costoart: real;
  TotalCosto, Margen, TotalVTA: real;

begin
  FormatSettings.shortdateformat := 'yyyy-mm-dd';
  s := 'select max(id_periodo) as id_periodo from periodo';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  if ModuloBD.qSS.FieldByName('id_periodo').asstring = '' then
    IdPeriodo := '1'
  else
    IdPeriodo := ModuloBD.qSS.FieldByName('id_periodo').asstring;

  {
    Se obtienen primero todos los productos del dia, y despues se actualizan los costos
    16/09/2021
    by A.N.
  }
  for i := 0 to 1000 do
  begin
    ARREGLO_COSTOS[i].id_producto := 0;
    ARREGLO_COSTOS[i].costo_receta := 0;
  end;

  s := 'select distinct(v.id_producto) as id_producto, p.id_receta ' +
    'from pedido v LEFT JOIN producto p ON v.id_producto=p.id_producto ' +
    'order by id_producto';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  IdxCosto := 0;
  while not(ModuloBD.qSS.Eof) do
  begin
    if ModuloBD.qSS.FieldByName('id_receta').asstring <> '' then
    begin
      { 11/04/2022 }
      s := 'select d.id_articulo, count(d.id_articulo) as cuantos, d.costo, a.IMPUESTO1, a.IMPUESTO2 '
        + 'from detmovart_tmphist d, articulo a ' +
        'where d.ID_ARTICULO=a.ID_ARTICULO and d.id_producto=' +
        ModuloBD.qSS.FieldByName('id_producto').asstring + 'and d.fecha=''' +
        DiaFiscalSTR + ''' ' +
        ' group by d.id_articulo, d.costo, a.impuesto1, a.impuesto2';
      PQueryADO(ModuloBD.qSS1, s, 'o', '');
      CostoReceta := 0;
      while not(ModuloBD.qSS1.Eof) do
      begin
        IvaCostoArt := (ModuloBD.qSS1.FieldByName('costo').AsFloat /
          (1 + (ModuloBD.qSS1.FieldByName('impuesto2').AsFloat / 100))) * 0.19;
        Costoart := IvaCostoArt + ModuloBD.qSS1.FieldByName('costo').AsFloat;
        CostoReceta := CostoReceta + Costoart;

        ModuloBD.qSS1.Next
      end;

      ARREGLO_COSTOS[IdxCosto].id_producto :=
        ModuloBD.qSS.FieldByName('id_producto').asInteger;
      ARREGLO_COSTOS[IdxCosto].costo_receta := CostoReceta;

      IdxCosto := IdxCosto + 1;
    end;

    ModuloBD.qSS.Next;
  end;

  s := 'select id_pedido, id_mesa, id_operador, id_producto, preciounit, cantidad, convert(varchar,hora,8) as [hora], '
    + 'id_centroingreso, nsilla, estado, id_periodoatencion, puntos_premio, id_bodega, pago_prepago, productohijo, '
    + 'id_productopadre, producto_padrereq, estado_cocina, convert(varchar,hora_fin_preparacion,8) as [hora_fin_preparacion], '
    + 'id_pedidopadre, id_menuespecial, id_pedido_me, id_cocinero, est_visualizador, extra, cliente, producto_rebajado, id_centroentrega, '
    + 'precuenta, transferido, subida_cloud, id_cambio ' +
    'from pedido where cierre_fiscal=1';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  while not(ModuloBD.qSS.Eof) do
  begin
    FechaActualFiscal := DiaFiscalSTR;
    s := 'select descripcion, id_familia from producto where id_producto=' +
      ModuloBD.qSS.FieldByName('id_producto').asstring;
    PQueryADO(ModuloBD.qSS2, s, 'o', '');
    DescripcionProducto := ModuloBD.qSS2.FieldByName('descripcion').asstring;
    IdFamilia := ModuloBD.qSS2.FieldByName('id_familia').asstring;

    if ModuloBD.qSS.FieldByName('id_centroingreso').asstring = '' then
      IdCentroIngreso := '1'
    else
      IdCentroIngreso := ModuloBD.qSS.FieldByName('id_centroingreso').asstring;

    if ModuloBD.qSS.FieldByName('pago_prepago').asstring = '' then
      PagoPrepago := '0'
    else
      PagoPrepago := ModuloBD.qSS.FieldByName('pago_prepago').asstring;

    s := 'select id_turno, fecha from mesahist where id_mesa=' +
      ModuloBD.qSS.FieldByName('id_mesa').asstring;
    PQueryADO(ModuloBD.qSS2, s, 'o', '');
    if ModuloBD.qSS2.FieldByName('id_turno').asstring <> '' then
    begin
      IdTurno := ModuloBD.qSS2.FieldByName('id_turno').asInteger;
      FechaAHistorico := ModuloBD.qSS2.FieldByName('fecha').asstring;
    end
    else
    begin
      s := 'select id_turno, fecha from ventahist where id_mesa=' +
        ModuloBD.qSS.FieldByName('id_mesa').asstring;
      PQueryADO(ModuloBD.qSS2, s, 'o', '');
      IdTurno := ModuloBD.qSS2.FieldByName('id_turno').asInteger;
      FechaAHistorico := ModuloBD.qSS2.FieldByName('fecha').asstring;
    end;

    s := 'select exenta from familia where id_familia=' + IdFamilia;
    PQueryADO(ModuloBD.qSS2, s, 'o', '');
    if ModuloBD.qSS2.FieldByName('exenta').asInteger = 1 then
      PrecioUnitNeto := ModuloBD.qSS.FieldByName('preciounit').AsFloat
    else
      PrecioUnitNeto := ModuloBD.qSS.FieldByName('preciounit').AsFloat /
        ((gIVA / 100) + 1);

    if FechaActualFiscal <> FechaAHistorico then
      FechaActualFiscal := FechaAHistorico;

    NumeroDia := DayOfWeek(DiaFiscalDT);

    {
      Se agrega el costo del producto a la tabla ventahist
      15/09/2021
      by A.N.
    }
    CostoProducto := 0;
    for i := 0 to 1000 do
      if ARREGLO_COSTOS[i].id_producto = ModuloBD.qSS.FieldByName('id_producto')
        .asInteger then
      begin
        CostoProducto := ARREGLO_COSTOS[i].costo_receta;
        Break;
      end;

    if IdTurno > 0 then
    begin
      s := 'insert into ventahist (ID_MESA,ID_OPERADOR,ID_PRODUCTO,DESC_PROD,PRECIOUNIT,cantidad,HORA,FECHA,ID_PERIODO,'
        + 'ID_FAMILIA,CENTROINGRESO,ID_TURNO,PUNTOS_PREMIO,preciounitneto,ID_BODEGA,PAGO_PREPAGO,PRODUCTOHIJO,'
        + 'ID_PRODUCTOPADRE,PRODUCTO_PADREREQ,ESTADO_COCINA,HORA_FIN_PREPARACION,ID_PEDIDOPADRE,ID_MENUESPECIAL,ID_PEDIDO_ME,'
        + 'ID_CAMBIO,NUMERO_DIA,id_centroentrega,SUBIDA_CLOUD,ID_PERIODOATENCION,costo) values ('
        + ModuloBD.qSS.FieldByName('id_mesa').asstring + ',' +
        ModuloBD.qSS.FieldByName('id_operador').asstring + ',' +
        ModuloBD.qSS.FieldByName('id_producto').asstring + ',' + '''' +
        DescripcionProducto + ''',' + ModuloBD.qSS.FieldByName('preciounit')
        .asstring + ',' + ModuloBD.qSS.FieldByName('cantidad').asstring + ',' +
        '''' + ModuloBD.qSS.FieldByName('hora').asstring + ''',' + '''' +
        FechaActualFiscal + ''',' + IdPeriodo + ',' + IdFamilia + ',' +
        IdCentroIngreso + ',' + IntToStr(IdTurno) + ',' +
        ModuloBD.qSS.FieldByName('puntos_premio').asstring + ',' +
        Format('%8.2f', [PrecioUnitNeto]) + ',' + ModuloBD.qSS.FieldByName
        ('id_bodega').asstring + ',' + PagoPrepago + ',' +
        ModuloBD.qSS.FieldByName('productohijo').asstring + ',' +
        ModuloBD.qSS.FieldByName('id_productopadre').asstring + ',' +
        ModuloBD.qSS.FieldByName('producto_padrereq').asstring + ',' +
        ModuloBD.qSS.FieldByName('estado_cocina').asstring + ',' + '''' +
        ModuloBD.qSS.FieldByName('hora_fin_preparacion').asstring + ''',' +
        ModuloBD.qSS.FieldByName('id_pedidopadre').asstring + ',' +
        ModuloBD.qSS.FieldByName('id_menuespecial').asstring + ',' +
        ModuloBD.qSS.FieldByName('id_pedido_me').asstring + ',' +
        ModuloBD.qSS.FieldByName('id_cambio').asstring + ',' +
        IntToStr(NumeroDia) + ',' + ModuloBD.qSS.FieldByName('id_centroentrega')
        .asstring + ',' + ModuloBD.qSS.FieldByName('subida_cloud').asstring +
        ',' + ModuloBD.qSS.FieldByName('id_periodoatencion').asstring + ',' +
        FloatToStr(CostoProducto) + ')';
      PQueryADO(ModuloBD.qSS2, s, 'e', '');
    end;

    ModuloBD.qSS.Next;
  END;

  s := 'delete from pedido where cierre_fiscal=1';
  PQueryADO(ModuloBD.qSS2, s, 'e', '');
end;

procedure TMainForm.LimpiaArchivoLlamadas;
var
  s: string;
  archivo: string;
  F: textfile;
begin

  archivo := ExtractFilePath(ParamStr(0)) + 'PDV\llamadas.txt';

  DeleteFile(archivo);

  AssignFile(F, archivo);

  if FileExists(archivo) then
    Append(F)
  else
    Rewrite(F);

  WriteLn(F, '');
  CloseFile(F);

end;

procedure TMainForm.nbsalirClick(Sender: TObject);
begin

   try

      if IsForm('TFrmRptCD')
      then FreeAndNil(FrmRptCD);

      if IsForm('TFrmRptDocAnul')
      then FreeAndNil(FrmRptDocAnul);

      if IsForm('TFrmrptcd')
      then FreeAndNil(Frmrptcd);

      if IsForm('TFrmRptVtaGrupo')
      then FreeAndNil(FrmRptVtaGrupo);

      if IsForm('TFrmRptMesaAlCierre')
      then FreeAndNil(FrmRptMesaAlCierre);

      if IsForm('TFrmfiltrocontrib')
      then FreeAndNil(Frmfiltrocontrib);

      if IsForm('TFrmrptcon')
      then FreeAndNil(Frmrptcon);

      if IsForm('TFrmRptTransfer')
      then FreeAndNil(FrmRptTransfer);

      if IsForm('TFrmrptTominv')
      then FreeAndNil(FrmrptTominv);

      if IsForm('TFrmrptstockmin')
      then FreeAndNil(Frmrptstockmin);

      if IsForm('TFrmRptOrdComp')
      then FreeAndNil(FrmRptOrdComp);

      if IsForm('TFrmRptFPago') then begin

         FreeAndNil(FrmRptFPago.qrInicioCaja);
         FreeAndNil(FrmRptFPago.recaudacion);
         FreeAndNil(FrmRptFPago.qrEgresos);
         FreeAndNil(FrmRptFPago.qrDescuentos);
         FreeAndNil(FrmRptFPago.qrCuadroResumen);
         FreeAndNil(FrmRptFPago.qrResumenDoctos);
         FreeAndNil(FrmRptFPago.qrDoctosAnulados);
         FreeAndNil(FrmRptFPago.qrProductosAnulados);
         FreeAndNil(FrmRptFPago);

      end;

      if IsForm('TFrmRptVtaOperadorResumen')
      then FreeAndNil(FrmRptVtaOperadorResumen);

      if IsForm('TFrmRptDocAnul')
      then FreeAndNil(FrmRptDocAnul);

      if IsForm('TFrmRptMesa')
      then FreeAndNil(FrmRptMesa);

      if IsForm('TFrmRptMesaAlCierre')
      then FreeAndNil(FrmRptMesaAlCierre);

      if IsForm('TFrmRptMermas')
      then FreeAndNil(FrmRptMermas);

      if IsForm('TFrmRptTranOper') then begin

         FreeAndNil(FrmRptTranOper.QuickRep1);
         FreeAndNil(FrmRptTranOper);

      end;

      if IsForm('TFrmRptCierre') then begin

         FreeAndNil(FrmRptCierre.Qrcierre);
         FreeAndNil(FrmRptCierre.Cierre_A4);
         FreeAndNil(FrmRptCierre.qrproduccion);
         FreeAndNil(FrmRptCierre);

      end;


   finally

      Application.Terminate;

      Application.ProcessMessages;

      Halt;

   end;

end;

procedure TMainForm.PrintCuadratura;
var

  Nombre, s, s2, Dircliente, Direccion, Telefono, vOperador, Puntaje_actual: string;
  LPidx, i, X, dmax, lmax, Can_Cingreso, count, cant_rpt: integer;
  NumeroRut, IdTurno, Hact, nombci, tpago: string;
  idcenin, id_cingreso, codtp, ncaja: integer;
  DBFechaSII, DTDiaFiscal: TDate;
  Nom_ci, vfmtsbt, vfmttotal, vfmtstotal: string;
  vfmtstr1, vfmtstr2, vfmCstr1, vfmCstr2, vfmtstr: string;
  vfmCstr, vfmCstr3, vfmtstr3, vfmtstr4: string;
  tpmonto, STCi, retotal, res: real;
  Mdesc, Mconv, MExento, MEgreso, MEdenred: string;
  MSodexo, MAmipass, Moting, Mprop, convert, Mticket: string;
  res1, res2, nmonto, ingven, sumdoc, resv: real;
  PROBOL, PROFAC, PROGUI: real;
  TBOL, TFAC, TGUI: string;
  BOL, FAC, GUI: string;
  ini, fin, tdocto, invit: string;
  Hora, restime: TTime;
  id_cliente: integer;
  tmp_size: integer;
  tmp_font, datefor, termino, datef: string;

  PtrCuenta: integer;
  ADevice, ADriver, APort: array [0 .. 3276] of Char;
  DevMode: THandle;
  PtrDevMode: PDevMode;
  PaperWidth, PaperLength, PaperSize: integer;

  { variables Diego Pizza }
  Propinas, Exentos, NuevoIngresoXVenta, TotalDescto, TotalFactor7: real;
  FactorIVA, NetoIngreso, IVAIngreso, TotalFinal, VentaAfecta: real;
  NombreOp: string;
  PropinaXOP: real;
  mIdTurno, pIdTurno: string;
  FiltroTurno, FiltroTurnoF7, FiltroTurnoBoletas: string;

begin

  PrintIdx := 0;
  PrintHeight := 1;

  if   Printer.printing
  then exit;

  PtrCuenta := LocalPrintIdx('CUENTA');

  if   PtrCuenta <> -100
  then Printer.Printerindex := PtrCuenta;

  FormatSettings.shortdateformat := 'DD-MM-YYYY';
  // EXTRAE DATOS DE CONF SISTEMA
  s := 'select nombre,direccion,telefono,diafiscal from Conf_sistema';
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  Nombre := ModuloBD.qSS3.FieldByName('nombre').asstring;
  Direccion := ModuloBD.qSS3.FieldByName('direccion').asstring;
  Telefono := ModuloBD.qSS3.FieldByName('telefono').asstring;
  datef := ModuloBD.qSS3.FieldByName('diafiscal').asstring;

  FormatSettings.shortdateformat := 'YYYY-MM-DD';

  datefor := ModuloBD.qSS3.FieldByName('diafiscal').asstring;

  // --------------------------------------------------------------------------------
  // extrae turno y toma la hora de cierre para validar que el cierre no es de
  // otra fecha o turno
  s := 'select id_turno, termino from turno where fecha=''' + datefor + '''';
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  // idturno:=ModuloBD.qSS3.FieldByName('id_turno').Asstring;
  termino := ModuloBD.qSS3.FieldByName('termino').asstring;

  IdTurno := IntToStr(ID_TURNO_CUADRATURA);
  // idturno:='3';
  if IdTurno = '0' then begin

    FiltroTurno := '';
    FiltroTurnoF7 := '';
    FiltroTurnoBoletas := '';

  end
  else begin

    FiltroTurno := ' and id_turno=' + IdTurno;
    FiltroTurnoF7 := ' and FP.id_turno=' + IdTurno;
    FiltroTurnoBoletas := ' and b.id_turno=' + IdTurno;

  end;

  if USA_DETALLE_CUADRATURA_DIEGO_PIZZA then begin

    s := 'select top 1 l.id_operador, o.NOMBRE ' +
      'from log_cierre l, operador o ' +
      'where l.id_operador=o.ID_OPERADOR and fecha=''' + datefor + ''' ' +
      ' order by l.id_cierre desc';
    PQueryADO(ModuloBD.qSS3, s, 'o', '');
    vOperador := ModuloBD.qSS3.FieldByName('nombre').asstring;

  end;

  // Queres que extraen informacion de la tabla fpago_mesahist y mesahist
  s := 'SELECT sum(monto) as descuento FROM fpago_mesahist where monto<0 and fecha=''' + datefor + '''' + FiltroTurno;
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  Mdesc := ModuloBD.qSS3.FieldByName('descuento').asstring;
  TotalDescto := ModuloBD.qSS3.FieldByName('descuento').AsFloat;

  s := 'SELECT COUNT(*) AS BOL FROM MESAHIST WHERE TIPO_DOCTO LIKE ''BOLETA%'' AND fecha='''
    + datefor + '''' + FiltroTurno;
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  TBOL := ModuloBD.qSS3.FieldByName('BOL').asstring;

  s := 'SELECT COUNT(*) AS FAC FROM MESAHIST WHERE TIPO_DOCTO LIKE ''FACTURA%'' AND fecha='''
    + datefor + '''' + FiltroTurno;
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  TFAC := ModuloBD.qSS3.FieldByName('FAC').asstring;

  s := 'SELECT COUNT(*) AS GUI FROM MESAHIST WHERE TIPO_DOCTO LIKE ''GUIA%'' AND fecha='''
    + datefor + '''' + FiltroTurno;
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  TGUI := ModuloBD.qSS3.FieldByName('GUI').asstring;

  s := 'SELECT sum(monto) as convenio FROM fpago_mesahist  where id_tipopago between 5000 and 5999 and fecha='''
    + datefor + '''' + FiltroTurno;
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  Mconv := ModuloBD.qSS3.FieldByName('convenio').asstring;

  s := 'SELECT sum(monto) as propina FROM fpago_mesahist  where id_tipopago between 7000 and 7999 and fecha='''
    + datefor + '''' + FiltroTurno;
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  Mprop := ModuloBD.qSS3.FieldByName('propina').asstring;
  Propinas := ModuloBD.qSS3.FieldByName('propina').AsFloat;

  s := 'SELECT sum(monto) as exento FROM fpago_mesahist where id_tipopago=10000 and fecha='''
    + datefor + '''' + FiltroTurno;
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  MExento := ModuloBD.qSS3.FieldByName('exento').asstring;
  Exentos := ModuloBD.qSS3.FieldByName('exento').AsFloat;

  s := 'SELECT sum(monto) as egreso FROM fpago_mesahist where tipo_pago=''Egreso'' and fecha='''
    + datefor + '''' + FiltroTurno;
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  MEgreso := ModuloBD.qSS3.FieldByName('egreso').asstring;

  s := 'SELECT sum(monto) as Edenred FROM fpago_mesahist where tipo_pago=''Edenred'' and fecha='''
    + datefor + '''' + FiltroTurno;
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  MEdenred := ModuloBD.qSS3.FieldByName('Edenred').asstring;

  s := 'SELECT sum(monto) as Sodexo FROM fpago_mesahist where tipo_pago=''Sodexo'' and fecha='''
    + datefor + '''' + FiltroTurno;
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  MSodexo := ModuloBD.qSS3.FieldByName('Sodexo').asstring;

  s := 'SELECT sum(monto) as Amipass FROM fpago_mesahist where tipo_pago=''Amipass'' and fecha='''
    + datefor + '''' + FiltroTurno;
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  MAmipass := ModuloBD.qSS3.FieldByName('Amipass').asstring;

  s := 'SELECT sum(monto) as Ingresos FROM fpago_mesahist where tipo_pago=''Otros Ingresos'' and fecha='''
    + datefor + '''' + FiltroTurno;
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  Moting := ModuloBD.qSS3.FieldByName('Ingresos').asstring;

  s := 'SELECT sum(monto) as Ticket FROM fpago_mesahist where id_tipopago between 4000 and 4999 and fecha='''
    + datefor + '''' + FiltroTurno;
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  Mticket := ModuloBD.qSS3.FieldByName('TiCket').asstring;

  { Factor 7 }
  s := 'select sum(monto) as total from fpago_mesahist FP, tipo_pago TP ' +
    'where FP.id_tipopago = TP.id_tipopago and TP.factor = 7 and FP.fecha=''' +
    datefor + '''' + FiltroTurnoF7;
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  TotalFactor7 := 0;

  if not(ModuloBD.qSS3.Eof) then begin

    if trim(ModuloBD.qSS3.FieldByName('total').asstring) <> '' then
      TotalFactor7 := ModuloBD.qSS3.FieldByName('total').AsFloat
    else
      TotalFactor7 := 0;

  end;

  // SE selecciona impresora donde se imprime el reporte
  s := 'select tipo from Impresora where UPPER(nombre)=''CUENTA''';
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  PrintType := ModuloBD.qSS3.FieldByName('Tipo').asInteger;
  LPidx := LocalPrintIdx('CUENTA');

  // extrae cantidad de centros de ingreso que existen
  s2 := 'select count(*) as cuantos from centro_ingreso';
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  Can_Cingreso := ModuloBD.qSS3.FieldByName('cuantos').asInteger;

  // extrae informacion de los medios de pago de la tabla rptcuadratura
  s := 'select id_centroingreso, nombre, tipo_pago, monto from rptcuadratura';
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  idcenin := ModuloBD.qSS3.FieldByName('id_centroingreso').asInteger;

  // aqui se extrae resumen de documentos

  s := 'SELECT b.ncaja as caja,b.nboleini as ini,' +
    ' b.nbolefin as fin, b.tipo_documento as tdoc' +
    ' FROM boletas b inner join centro_ingreso c' +
    ' on b.ncaja=c.id_centroingreso where b.dfecha=''' + datefor + '''' +

    FiltroTurnoBoletas;

  PQueryADO(ModuloBD.qSS3, s, 'o', '');

  ncaja := ModuloBD.qSS3.FieldByName('caja').asInteger;

  s := 'select Sum(invitados) as Invitados from MesaHist where fecha=''' +
    datefor + '''' + FiltroTurno;
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  invit := ModuloBD.qSS3.FieldByName('Invitados').asstring;

  Hora := time();
  Hact := TimeToStr(Hora);

  if (LPidx <> -100) then begin // IMPRESORA DEFINIDA EXISTE EN SISTEMA

    PaperWidth := 2000;
    PaperLength := 10000;
    PaperSize := 10000;

    Printer.GetPrinter(ADevice, ADriver, APort, DevMode);
    if DevMode <> 0 then
    begin
      PtrDevMode := GlobalLock(DevMode);
      with PtrDevMode^ do
      begin
        strcopy(dmDevicename, ADevice);
        dmFields := dmFields or DM_PAPERWIDTH or DM_PAPERLENGTH or DM_PAPERSIZE;
        dmPaperWidth := PaperWidth;
        dmPaperLength := PaperLength;
        dmPaperSize := PaperSize;
      end;
      GlobalUnlock(DevMode);
      Printer.Printerindex := PtrCuenta;
    end;

    Case PrintType of
      TMT88II:
        begin
          vfmtstr := '%3.2f %-23.23s%10m';
          vfmCstr := '%-5s %-24s %-10s';
          vfmtsbt := '%-15s%10m';
          vfmttotal := '%-28s%10m';
          vfmtstotal := '                           %-10s%10m';
          vfmtstr1 := '           %8.2f   x%15m';
          vfmtstr2 := '%-35s %15m';
          vfmCstr1 := '%-45s %-10s';
          vfmCstr2 := '%-35s %-10s';
          vfmCstr3 := '%-25s %-9s %-9s %-5s';
          vfmtstr3 := '%-35s %15s';
          vfmtstr4 := '%-21s %9s %9s %9m';
          Printer.canvas.font.name := '15 cpi';
        end;
      TMU200D:
        begin
          vfmtstr := '%3.2f %-23.23s%10m';
          vfmCstr := '%-5s %-24s %-10s';
          vfmtsbt := '%-15s%10m';
          vfmttotal := '%-28s%10m';
          vfmtstotal := '                           %-10s%10m';
          vfmtstr1 := '           %8.2f   x%15m';
          vfmtstr2 := '%-35s %15m';
          vfmCstr1 := '%-45s %-10s';
          vfmCstr2 := '%-35s %-10s';
          vfmCstr3 := '%-25s %-9s %-9s %-5s';
          vfmtstr3 := '%-35s %15s';
          vfmtstr4 := '%-21s %9s %9s %9m';
          Printer.canvas.font.name := '13.3 cpi';
        end;
      IBM4610:
        begin
          vfmtstr := '%3.2f %-23.23s%10m';
          vfmCstr := '%-5s %-24s %-10s';
          vfmtsbt := '%-15s%10m';
          vfmttotal := '%-28s%10m';
          vfmtstotal := '                           %-10s%10m';
          vfmtstr1 := '           %8.2f   x%15m';
          vfmtstr2 := '%-35s %15m';
          vfmCstr1 := '%-45s %-10s';
          vfmCstr2 := '%-35s %-10s';
          vfmCstr3 := '%-25s %-9s %-9s %-5s';
          vfmtstr3 := '%-35s %15s';
          vfmtstr4 := '%-21s %9s %9s %9m';

          Printer.canvas.font.name := '20 cpi';
        end;
      PTRSTD:
        begin
          vfmtstr := '%3.2f %-23.23s%10m';
          vfmCstr := '%-5s %-24s %-10s';
          vfmtsbt := '%-15s%10m';
          vfmttotal := '%-28s%10m';
          vfmtstotal := '                           %-10s%10m';
          vfmtstr1 := '           %8.2f   x%15m';
          vfmtstr2 := '%-35s %15m';
          vfmCstr1 := '%-45s %-10s';
          vfmCstr2 := '%-35s %-10s';
          vfmCstr3 := '%-25s %-9s %-9s %-5s';
          vfmtstr3 := '%-35s %15s';
          vfmtstr4 := '%-21s %9s %9s %9m';

          Printer.canvas.font.name := Printer.Fonts[0];
        end;
      SAMSUMG:
        begin
          vfmtstr := '%3.2f %-23.23s%10m';
          vfmCstr := '%-5s %-24s %-10s';
          vfmtsbt := '%-15s%10m';
          vfmttotal := '%-28s%10m';
          vfmtstotal := '                           %-10s%10m';
          vfmtstr1 := '           %8.2f   x%15m';
          vfmtstr2 := '%-35s %15m';
          vfmCstr1 := '%-45s %-10s';
          vfmCstr2 := '%-35s %-10s';
          vfmCstr3 := '%-25s %-9s %-9s %-5s';
          vfmtstr3 := '%-35s %15s';
          vfmtstr4 := '%-21s %9s %9s %9m';

          Printer.canvas.font.name := '13.3 cpi';
        end;
      SAMSUNG:
        begin

          vfmtstr := '%3.2f %-23.23s%10m';
          vfmCstr := '%-5s %-24s %-10s';
          vfmtsbt := '%-15s%10m';
          vfmttotal := '%-28s%10m';
          vfmtstotal := '                           %-10s%10m';
          vfmtstr1 := '           %8.2f   x%15m';
          vfmtstr2 := '%-35s %15m';
          vfmCstr1 := '%-45s %-10s';
          vfmCstr2 := '%-35s %-10s';
          vfmCstr3 := '%-25s %-9s %-9s %-5s';
          vfmtstr3 := '%-35s %15s';
          vfmtstr4 := '%-21s %9s %9s %9m';
          Printer.canvas.font.name := 'FontB1x1';
        end;
      SRP270:
        begin

          Printer.canvas.font.name := 'FontB1x1';
          vfmtstr := '%3.2f %-23.23s%10m';
          vfmCstr := '%-5s %-24s %-10s';
          vfmtsbt := '%-15s%10m';
          vfmttotal := '%-28s%10m';
          vfmtstotal := '                           %-10s%10m';
          vfmtstr1 := '           %8.2f   x%15m';
          vfmtstr2 := '%-35s %15m';
          vfmCstr1 := '%-45s %-10s';
          vfmCstr2 := '%-35s %-10s';
          vfmCstr3 := '%-25s %-9s %-9s %-5s';
          vfmtstr3 := '%-35s %15s';
          vfmtstr4 := '%-21s %9s %9s %9m';
        end;
      SRP270C2:
        begin

          Printer.canvas.font.name := 'FontB1x1';
          vfmtstr := '%3.2f %-23.23s%10m';
          vfmCstr := '%-5s %-24s %-10s';
          vfmtsbt := '%-15s%10m';
          vfmttotal := '%-28s%10m';
          vfmtstotal := '                           %-10s%10m';
          vfmtstr1 := '           %8.2f   x%15m';
          vfmtstr2 := '%-35s %15m';
          vfmCstr1 := '%-45s %-10s';
          vfmCstr2 := '%-35s %-10s';
          vfmCstr3 := '%-25s %-9s %-9s %-5s';
          vfmtstr3 := '%-35s %15s';
          vfmtstr4 := '%-21s %9s %9s %9m';
        end;
      SAMSUNG_ESP:
        begin

          Printer.canvas.font.name := 'FontB1x1';
          vfmtstr := '%3.2f %-23.23s%10m';
          vfmCstr := '%-5s %-24s %-10s';
          vfmtsbt := '%-15s%10m';
          vfmttotal := '%-28s%10m';
          vfmtstotal := '                           %-10s%10m';
          vfmtstr1 := '           %8.2f   x%15m';
          vfmtstr2 := '%-35s %15m';
          vfmCstr1 := '%-45s %-10s';
          vfmCstr2 := '%-35s %-10s';
          vfmCstr3 := '%-25s %-9s %-9s %-5s';
          vfmtstr3 := '%-35s %15s';
          vfmtstr4 := '%-21s %9s %9s %9m';
        end;
      OTRO:
        begin
          vfmtstr := '%3.2f %-23.23s%10m';
          vfmCstr := '%-5s %-24s %-10s';
          vfmtsbt := '%-15s%10m';
          vfmttotal := '%-28s%10m';
          vfmtstotal := '                           %-10s%10m';
          vfmtstr1 := '           %8.2f   x%15m';
          vfmtstr2 := '%-35s %15m';
          vfmCstr1 := '%-45s %-10s';
          vfmCstr2 := '%-35s %-10s';
          vfmCstr3 := '%-25s %-9s %-9s %-5s';
          vfmtstr3 := '%-35s %15s';
          vfmtstr4 := '%-21s %9s %9s %9m';
          // PrintHeight:=12;
          Printer.canvas.font.name := 'FontB1x1';
          // Printer.canvas.font.name:='Calibri';
        end
    else
      begin
        PrintHeight := PrintType;
        Printer.canvas.font.name := Printer.Fonts[0];
      end;

    end;

  end;

  Printer.beginDoc;
  PrintIdx := PrintIdx + 1;
  Printer.canvas.font.name := 'FontA1x1';
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '_________________________________________');
  PrintIdx := PrintIdx + 1;
  // Printer.canvas.font.name:='FontB2x1';
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '           CUADRATURA DIARIA ');
  PrintIdx := PrintIdx + 1;
  Printer.canvas.font.name := 'FontA1x1';
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '_________________________________________');
  Printer.canvas.font.name := 'FontB1x1';
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, Centerstring(Nombre, 50));
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
  FormatSettings.shortdateformat := 'dddddd';
  DBFechaSII := strtodate(datef);
  datef := datetostr(DBFechaSII);
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, Centerstring(datef, 50));
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, 'Turno: ' + IdTurno +
    '                     Hora: ' + Hact);
  if USA_DETALLE_CUADRATURA_DIEGO_PIZZA then
  begin
    PrintIdx := PrintIdx + 1;
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, 'Operador: ' + vOperador);
  end;

  PrintIdx := PrintIdx + 1;
  Printer.canvas.font.name := 'FontA1x1';
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '_________________________________________');
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');

  Printer.canvas.font.name := 'FontB1x1';
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    Centerstring('RECAUDACION', 50));
  PrintIdx := PrintIdx + 1;

  for i := 1 to Can_Cingreso do
  begin
    STCi := 0;
    Printer.canvas.font.name := 'FontB1x1';
    s2 := 'select id_centroingreso, nombre from centro_ingreso where id_centroingreso='
      + i.Tostring + '';
    PQueryADO(ModuloBD.qSS3, s2, 'o', '');
    Nom_ci := ModuloBD.qSS3.FieldByName('nombre').asstring;
    id_cingreso := ModuloBD.qSS3.FieldByName('id_centroingreso').asInteger;

    if idcenin = id_cingreso then
    begin
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight, Nom_ci);
      PrintIdx := PrintIdx + 1;
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        Format(vfmCstr1, ['Tipo Pago', 'Total']));
      PrintIdx := PrintIdx + 1;
      Printer.canvas.font.name := 'FontA1x1';
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        '_________________________________________');
      PrintIdx := PrintIdx + 1;

      s := 'select id_centroingreso, nombre, tipo_pago, id_tipopago, monto from rptcuadratura';
      PQueryADO(ModuloBD.qSS3, s, 'o', '');

      while not ModuloBD.qSS3.Eof do
      begin

        idcenin := ModuloBD.qSS3.FieldByName('id_centroingreso').asInteger;
        nombci := ModuloBD.qSS3.FieldByName('nombre').asstring;
        tpago := ModuloBD.qSS3.FieldByName('tipo_pago').asstring;
        tpmonto := ModuloBD.qSS3.FieldByName('monto').asInteger;

        if idcenin = id_cingreso then
        begin
          // if codtp<4000 then begin
          Printer.canvas.font.name := 'FontB1x1';
          Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
          Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
            Format(vfmtstr2, [tpago, tpmonto]));
          PrintIdx := PrintIdx + 1;

          STCi := STCi + tpmonto;
          // end;
        end;

        ModuloBD.qSS3.Next;
      end;
      Printer.canvas.font.name := 'FontA1x1';
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        '_________________________________________');
      PrintIdx := PrintIdx + 1;
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
      Printer.canvas.font.name := 'FontB1x1';
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        Format(vfmtstotal, ['SUBTOTAL:', STCi]));
      PrintIdx := PrintIdx + 1;
      Printer.canvas.font.name := 'FontA1x1';
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        '_________________________________________');
      PrintIdx := PrintIdx + 1;

      retotal := retotal + STCi;
    end;

  end;

  Printer.canvas.font.name := 'FontA1x1';
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    Format(vfmttotal, ['TOTAL RECAUDACION:', retotal]));
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '_________________________________________');
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '_________________________________________');
  PrintIdx := PrintIdx + 1;

  Printer.canvas.font.name := 'FontB1x1';
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    Centerstring('RESUMEN OTROS', 52));
  PrintIdx := PrintIdx + 1;

  Printer.canvas.font.name := 'FontA1x1';
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '_________________________________________');
  PrintIdx := PrintIdx + 1;

  Printer.canvas.font.name := 'FontB1x1';

  if Mdesc <> '' then
  begin
    res := strtoint(Mdesc) * -1;
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr2, ['TOTAL DESCUENTO:', res]));
    PrintIdx := PrintIdx + 1;
  end;

  if Mprop <> '' then
  begin
    res := strtoint(Mprop);
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr2, ['TOTAL PROPINA:', res]));
    PrintIdx := PrintIdx + 1;
  end;

  if MEgreso <> '' then
  begin
    res := strtoint(MEgreso);
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr2, ['TOTAL EGRESO:', res]));
    PrintIdx := PrintIdx + 1;
  end;

  if Moting <> '' then
  begin
    res := strtoint(Moting);
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr2, ['TOTAL OTROS INGRE.:', res]));
    PrintIdx := PrintIdx + 1;
  end;

  if Mticket <> '' then
  begin
    res := strtoint(Mticket);
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr2, ['TOTAL TICKET:', res]));
    PrintIdx := PrintIdx + 1;
  end;

  if not(USA_DETALLE_CUADRATURA_DIEGO_PIZZA) then
    if Mconv <> '' then
    begin
      res := strtoint(Mconv);
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        Format(vfmtstr2, ['TOTAL CONVENIO:', res]));
      PrintIdx := PrintIdx + 1;
    end;

  Printer.canvas.font.name := 'FontA1x1';
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '_________________________________________');
  PrintIdx := PrintIdx + 1;

  if Mprop = '' then
    Mprop := '0';

  ingven := retotal - strtoint(Mprop);

  if USA_DETALLE_CUADRATURA_DIEGO_PIZZA then
  begin
    PrintIdx := PrintIdx + 1;

    NuevoIngresoXVenta := ingven - Exentos - TotalFactor7;
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmttotal, ['INGRESO X VENTA:', NuevoIngresoXVenta]));
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      '(recaudacion-descuentos-propina');
    PrintIdx := PrintIdx + 1;
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, '(-exentos-convenios)');
    PrintIdx := PrintIdx + 1;

    s := 'select iva from conf_sistema';
    PQueryADO(ModuloBD.qSS, s, 'o', '');
    FactorIVA := (ModuloBD.qSS.FieldByName('iva').AsFloat / 100) + 1;

    TotalFinal := NuevoIngresoXVenta;
    NetoIngreso := roundn(TotalFinal / FactorIVA);
    IVAIngreso := TotalFinal - NetoIngreso;

    Printer.canvas.font.name := 'FontB1x1';
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr2, ['NETO', NetoIngreso]));
    PrintIdx := PrintIdx + 1;

    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr2, ['IVA', IVAIngreso]));
    PrintIdx := PrintIdx + 1;

    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr2, ['TOTAL', TotalFinal]));
    PrintIdx := PrintIdx + 1;

    Printer.canvas.font.name := 'FontA1x1';
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, 'VENTA EXENTA');
    PrintIdx := PrintIdx + 1;
    Printer.canvas.font.name := 'FontB1x1';
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr2, ['Cigarros', Exentos]));
    PrintIdx := PrintIdx + 1;

    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr2, ['Total', Exentos]));
    PrintIdx := PrintIdx + 1;

    { VentaAfecta:=NuevoIngresoXVenta-Exentos; }
    VentaAfecta := ingven - Exentos;
  end
  else
  begin
    PrintIdx := PrintIdx + 1;
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmttotal, ['INGRESO X VENTA:', ingven]));
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      '(Recaudacion - Propina)');
    PrintIdx := PrintIdx + 1;

    VentaAfecta := ingven - Exentos;
  end;

  Printer.canvas.font.name := 'FontA1x1';
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '_________________________________________');
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '_________________________________________');
  PrintIdx := PrintIdx + 1;

  Printer.canvas.font.name := 'FontB1x1';
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    Centerstring('RESUMEN DOCUMENTOS', 50));
  PrintIdx := PrintIdx + 1;
  Printer.canvas.font.name := 'FontA1x1';
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '_________________________________________');
  PrintIdx := PrintIdx + 1;

  Printer.canvas.font.name := 'FontB1x1';
  if TBOL <> '' then
  begin
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr3, ['CANT. DE BOLETAS:', TBOL]));
    PrintIdx := PrintIdx + 1;
  END
  ELSE
  begin
    TBOL := '0';
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr3, ['CANT. DE BOLETAS:', TBOL]));
    PrintIdx := PrintIdx + 1;
  END;

  if TFAC < '' then
  begin
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr3, ['CANT. DE FACTURAS:', TFAC]));
    PrintIdx := PrintIdx + 1;
  END
  ELSE
  begin
    TFAC := '0';
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr3, ['CANT. DE FACTURAS:', TFAC]));
    PrintIdx := PrintIdx + 1;
  END;

  if TGUI <> '' then
  begin
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr3, ['CANT. DE GUIAS:', TGUI]));
    PrintIdx := PrintIdx + 1;
  END
  ELSE
  begin
    TGUI := '0';
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr3, ['CANT. DE GUIAS:', TGUI]));
    PrintIdx := PrintIdx + 1;
  END;

  Printer.canvas.font.name := 'FontA1x1';
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '_________________________________________');
  PrintIdx := PrintIdx + 1;

  // Mustra muetra folio inicio y fin de los documentos
  for i := 1 to Can_Cingreso do
  begin
    s2 := 'select id_centroingreso, nombre from centro_ingreso where id_centroingreso='
      + i.Tostring + '';
    PQueryADO(ModuloBD.qSS3, s2, 'o', '');
    Nom_ci := ModuloBD.qSS3.FieldByName('nombre').asstring;
    id_cingreso := ModuloBD.qSS3.FieldByName('id_centroingreso').asInteger;

    // aqui se extrae resumen de documentos
    s := 'SELECT b.ncaja as caja,b.nboleini as ini,' +
      ' b.nbolefin as fin, b.tipo_documento as tdoc, nmonto' +
      ' FROM boletas b inner join centro_ingreso c' +
      ' on b.ncaja=c.id_centroingreso where ncaja=' + i.Tostring +
      ' and b.dfecha=''' + datefor + ''' and b.id_turno=''' + IdTurno + '''';
    PQueryADO(ModuloBD.qSS3, s, 'o', '');
    ncaja := ModuloBD.qSS3.FieldByName('caja').asInteger;

    if ncaja = id_cingreso then
    begin
      Printer.canvas.font.name := 'FontB1x1';
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight, Nom_ci);
      PrintIdx := PrintIdx + 1;
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        Format(vfmCstr3, ['DOCUMENTO', 'Ini', 'Fin', 'MONTO']));
      PrintIdx := PrintIdx + 1;
      Printer.canvas.font.name := 'FontA1x1';
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        '_________________________________________');
      PrintIdx := PrintIdx + 1;
      while not ModuloBD.qSS3.Eof do
      begin
        Printer.canvas.font.name := 'FontB1x1';
        ini := ModuloBD.qSS3.FieldByName('ini').asstring;
        fin := ModuloBD.qSS3.FieldByName('fin').asstring;
        tdocto := ModuloBD.qSS3.FieldByName('tdoc').asstring;
        nmonto := ModuloBD.qSS3.FieldByName('nmonto').asInteger;

        if ncaja = id_cingreso then
        begin
          Printer.canvas.font.name := 'FontB1x1';
          if tdocto = 'BOLETAS FISCALES' then
          begin
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
              Format(vfmtstr4, [tdocto, ini, fin, nmonto]));
            PrintIdx := PrintIdx + 1;
            sumdoc := sumdoc + nmonto;
            PROBOL := PROBOL + nmonto;
          end;

          if tdocto = 'BOLETAS MANUALES' then
          begin
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
              Format(vfmtstr4, [tdocto, ini, fin, nmonto]));
            PrintIdx := PrintIdx + 1;
            sumdoc := sumdoc + nmonto;
            PROBOL := PROBOL + nmonto;
          end;

          if tdocto = 'BOLETAS ELECTRONICAS' then
          begin
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
              Format(vfmtstr4, [tdocto, ini, fin, nmonto]));
            PrintIdx := PrintIdx + 2;
            sumdoc := sumdoc + nmonto;
            PROBOL := PROBOL + nmonto;
          end;

          if tdocto = 'FACTURAS MANUALES' then
          begin
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
              Format(vfmtstr4, [tdocto, ini, fin, nmonto]));
            PrintIdx := PrintIdx + 1;
            sumdoc := sumdoc + nmonto;
            PROFAC := PROFAC + nmonto;
          end;

          if tdocto = 'FACTURAS ELECTRONICAS' then
          begin
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
              Format(vfmtstr4, [tdocto, ini, fin, nmonto]));
            PrintIdx := PrintIdx + 1;
            sumdoc := sumdoc + nmonto;
            PROFAC := PROFAC + nmonto;
          end;

          if tdocto = 'GUIAS MANUALES' then
          begin
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
              Format(vfmtstr4, [tdocto, ini, fin, nmonto]));
            PrintIdx := PrintIdx + 1;
            sumdoc := sumdoc + nmonto;
            PROGUI := PROGUI + nmonto;
          end;

          if tdocto = 'GUIAS ELECTRONICAS' then
          begin
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
            Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
              Format(vfmtstr4, [tdocto, ini, fin, nmonto]));
            PrintIdx := PrintIdx + 1;
            sumdoc := sumdoc + nmonto;
            PROGUI := PROGUI + nmonto;
          end;
        end;
        ModuloBD.qSS3.Next;
      end;
      Printer.canvas.font.name := 'FontA1x1';
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        '_________________________________________');
      PrintIdx := PrintIdx + 1;
      Printer.canvas.font.name := 'FontB1x1';
    end;
    resv := sumdoc + resv;
  end;

  Printer.canvas.font.name := 'FontA1x1';
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    Format(vfmttotal, ['TOTAL VENTA AFECTA:', VentaAfecta]));
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '_________________________________________');
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '_________________________________________');
  PrintIdx := PrintIdx + 1;
  Printer.canvas.font.name := 'FontB1x1';

  if trim(invit) = '' then
    invit := '0';

  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    Format(vfmtstr3, ['CANTIDAD DE INV.:', invit]));
  PrintIdx := PrintIdx + 1;

  res1 := strtoint(invit);
  if res1 = 0 then
    res2 := ingven
  else
    res2 := ingven / res1;

  Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    Format(vfmtstr2, ['CONSUMO PROMEDIO:', res2]));
  PrintIdx := PrintIdx + 1;

  Printer.canvas.font.name := 'FontA1x1';
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '_________________________________________');
  PrintIdx := PrintIdx + 1;
  Printer.canvas.font.name := 'FontB1x1';

  if (TBOL <> '') and (TBOL <> '0') then
  begin
    res1 := strtoint(TBOL);
    res2 := PROBOL / res1;

    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr2, ['PROMEDIO X BOLETA:', res2]));
    PrintIdx := PrintIdx + 1;
  END;

  if (TFAC <> '') and (TFAC <> '0') then
  begin
    res1 := strtoint(TFAC);
    res2 := PROFAC / res1;

    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr2, ['PROMEDIO X FACTURA:', res2]));
    PrintIdx := PrintIdx + 1;
  END;

  if (TGUI <> '') and (TGUI <> '0') then
  begin
    res1 := strtoint(TGUI);
    res2 := PROGUI / res1;

    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      Format(vfmtstr2, ['PROMEDIO X GUIA:', res2]));
    PrintIdx := PrintIdx + 1;
  END;
  Printer.canvas.font.name := 'FontA1x1';
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '_________________________________________');
  PrintIdx := PrintIdx + 1;
  Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
    '_________________________________________');
  PrintIdx := PrintIdx + 1;

  if USA_DETALLE_CUADRATURA_DIEGO_PIZZA then
  begin
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      '           PROPINAS GARZONES');
    PrintIdx := PrintIdx + 1;
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      '_________________________________________');
    PrintIdx := PrintIdx + 1;
    Printer.canvas.font.name := 'FontB1x1';
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      'Nombre Garzón                     Propinas Pagadas');
    PrintIdx := PrintIdx + 1;
    Printer.canvas.font.name := 'FontA1x1';
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      '_________________________________________');
    PrintIdx := PrintIdx + 1;

    Printer.canvas.font.name := 'FontB1x1';

    s := 'delete from propinas_pagadas';
    PQueryADO(ModuloBD.qSS, s, 'e', '');

    if (IdTurno <> '') then
    begin
      mIdTurno := ' and m.id_turno=' + IdTurno;
      pIdTurno := ' and c.id_turno=' + IdTurno;
    end
    else
    begin
      mIdTurno := '';
      pIdTurno := '';
    end;

    s := 'select m.creador, o.NOMBRE, sum(f.monto) as total ' +
      'from mesahist m, operador o, fpago_mesahist f ' +
      'where m.creador=o.ID_OPERADOR and m.fecha=''' + datefor + ''' ' +
      'and f.id_tipopago>=7000 and f.id_tipopago<=7999 and m.ID_MESA=f.ID_MESA '
      + mIdTurno + ' group by m.CREADOR, o.NOMBRE';
    PQueryADO(ModuloBD.qSS, s, 'o', '');
    while not(ModuloBD.qSS.Eof) do
    begin
      s := 'insert into propinas_pagadas (id_operador, nombre_operador, total_pagado) values ('
        + ModuloBD.qSS.FieldByName('creador').asstring + ',' + '''' +
        ModuloBD.qSS.FieldByName('nombre').asstring + ''',' +
        ModuloBD.qSS.FieldByName('total').asstring + ')';
      PQueryADO(ModuloBD.qSS2, s, 'e', '');

      ModuloBD.qSS.Next
    end;

    s := 'select sum(c.monto_propina) as total, o.nombre, m.CREADOR ' +
      'from control_propinas_hist c, operador o, mesahist m ' +
      'where c.fecha=''' + datefor +
      ''' and m.CREADOR=o.ID_OPERADOR and c.ID_MESA=m.ID_MESA ' + pIdTurno +
      ' Group by m.creador, o.nombre';
    PQueryADO(ModuloBD.qSS, s, 'o', '');
    while not(ModuloBD.qSS.Eof) do
    begin
      s := 'select id_propinaspagadas, nombre_operador from propinas_pagadas where id_operador='
        + ModuloBD.qSS.FieldByName('creador').asstring;
      PQueryADO(ModuloBD.qSS2, s, 'o', '');

      if ModuloBD.qSS2.FieldByName('nombre_operador').asstring = '' then
      begin
        s := 'insert into propinas_pagadas (id_operador, nombre_operador, total_pagado) values ('
          + ModuloBD.qSS.FieldByName('creador').asstring + ',' + '''' +
          ModuloBD.qSS.FieldByName('nombre').asstring + ''',' +
          ModuloBD.qSS.FieldByName('total').asstring + ')';
        PQueryADO(ModuloBD.qSS4, s, 'e', '');
      end
      else
      begin
        s := 'update propinas_pagadas set total_pagado=total_pagado+' +
          ModuloBD.qSS.FieldByName('total').asstring +
          ' where id_propinaspagadas=' + ModuloBD.qSS2.FieldByName
          ('id_propinaspagadas').asstring;
        PQueryADO(ModuloBD.qSS4, s, 'e', '');
      end;
      ModuloBD.qSS.Next
    end;

    s := 'select nombre_operador, total_pagado from propinas_pagadas';
    PQueryADO(ModuloBD.qSS, s, 'o', '');
    while not(ModuloBD.qSS.Eof) do
    begin
      NombreOp := ModuloBD.qSS.FieldByName('nombre_operador').asstring;
      PropinaXOP := ModuloBD.qSS.FieldByName('total_pagado').AsFloat;
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight, ' ');
      Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
        Format(vfmtstr2, [NombreOp, PropinaXOP]));
      PrintIdx := PrintIdx + 1;

      ModuloBD.qSS.Next;
    end;
    PrintIdx := PrintIdx + 1;
    Printer.canvas.font.name := 'FontA1x1';
    Printer.canvas.TextOut(0, PrintIdx * PrintHeight,
      '_________________________________________');

  end;

  Printer.EndDoc;

end;

procedure TMainForm.GeneraReportes;
var

  s, Fecha, tipo, Adjunto1, Adjunto2, Adjunto3, Adjunto4, Adjunto5, Adjunto6, Adjunto7, Adjunto8, Adjunto9, Adjunto10,
  Adjunto11, Adjunto12, Correo, Ruta, Archivo1 : string;

  Contador, SumaSalon, SumaDelivery, SumaVentaDirecta : integer;

  TotalFinal, PorcentAcumulado, PorcentParticipacion, Descuento : real;

begin

   Fecha := DiaFiscalBD;

   Ruta := ExtractFilePath(ParamStr(0));

   s := 'select nrep from rptcierrediariomail';
   PQueryADO(ModuloBD.qEnviaRpt, s, 'o', '');

   while not(ModuloBD.qEnviaRpt.Eof) do begin

      case ModuloBD.qEnviaRpt.FieldByName('nrep').asInteger of

         74:
         begin

            try

              StatusBar1.SimpleText := 'GENERANDO ARCHIVO PLANO: TRANSFERENCIAS...';

              if   not IsForm('TFrmRptTransfer')
              then Application.CreateForm(TFrmRptTransfer, FrmRptTransfer);

              s := 'SELECT DISTINCT transferencia.id_transferencia, transferencia.Descripcion, transferencia.Fecha, '
                + 'detalle_transferencia.ID_ARTICULO, articulo.NOMBRE, detalle_transferencia.CANTIDAD, unidad.ABREV, '
                + '(detmovart.costounit) as costounit, (detalle_transferencia.CANTIDAD*detmovart.costounit) as SubTotal, '
                + 'o.NOMBRE AS Bodega_Origen, d.NOMBRE AS Bodega_Destino ' +
                'FROM transferencia Left Join detalle_transferencia ON transferencia.ID_TRANSFERENCIA = detalle_transferencia.ID_TRANSFERENCIA '
                + 'Left Join articulo ON detalle_transferencia.ID_ARTICULO = articulo.ID_ARTICULO '
                + 'Left Join detmovart ON transferencia.id_mov = detmovart.ID_mov AND detmovart.ID_articulo = detalle_transferencia.ID_ARTICULO '
                + 'Left Join conversion_unid ON articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO '
                + 'Left Join unidad ON conversion_unid.ID_UNID_INVENTARIO = unidad.ID_UNIDAD '
                + 'Left Join bodega o ON transferencia.ID_BORIGEN = o.ID_BODEGA '
                + 'Left Join bodega d ON transferencia.ID_BDESTINO = d.ID_BODEGA '
                + 'WHERE detmovart.Mov = ''1'' and transferencia.fecha=''' + Fecha
                + ''' order by transferencia.id_transferencia';



              FrmRptTransfer.ADOQuery1.Close;
              FrmRptTransfer.ADOQuery1.sql.clear;
              FrmRptTransfer.ADOQuery1.sql.add(s);
              FrmRptTransfer.ADOQuery1.open;
              FrmRptTransfer.ADOtable1.open;

              FrmRptTransfer.QuickRep1.ExportToFilter(TQRPDFDocumentFilter.Create('TRANSFERENCIAS_' + Fecha + '.PDF'));
              Adjunto1 := Ruta + 'TRANSFERENCIAS_' + Fecha + '.PDF';

            finally

              FrmRptTransfer.Free;

            end;

         end;

         102:
         begin

            try

              StatusBar1.SimpleText := 'GENERANDO ARCHIVO PLANO: OPERADOR TRANSACCION...';

              if   not IsForm('TFrmRptTranOperr')
              then Application.CreateForm(TFrmRptTranOper, FrmRptTranOper);

              s := 'select * from operador_transaccion t , operador o, tipo_registro r '
                + ' where t.id_operador=o.id_operador and  t.id_tipo_registro=r.id_tipo_registro '
                + ' and t.fecha =''' + Fecha + '''  order by o.id_operador';

              FrmRptTranOper.ADOQuery1.Close;
              FrmRptTranOper.ADOQuery1.sql.clear;
              FrmRptTranOper.ADOQuery1.sql.add(s);
              FrmRptTranOper.ADOQuery1.open;
              FrmRptTranOper.ADOtable1.open;

              FrmRptTranOper.QRL_Turno.Caption := 'TODOS';

              FrmRptTranOper.QuickRep1.ExportToFilter
                (TQRPDFDocumentFilter.Create('TRANSAC_OPERADOR_' + Fecha
                + '.PDF'));
              Adjunto2 := Ruta + 'TRANSAC_OPERADOR_' + Fecha + '.PDF';

            finally

              FrmRptTranOper.Free;

            end;

         end;

         77:
         begin

            StatusBar1.SimpleText := 'GENERANDO ARCHIVO PLANO: DETALLE FACTURAS...';

            if   not IsForm('TFrmRptFacturaD')
            then Application.CreateForm(TFrmRptFacturaD, FrmRptFacturaD);

            s := 'SELECT  p.Nombre Proveedor,p.rut,p.dv,f.id_factura,(f.total) as total_neto,(f.imp1) as Imp_1, '
              + '(f.imp2) as Imp_2,f.recargo_monto,(f.nfactura+0) as nfactura,f.id_mov,f.fecha,f.fecha_sistema, '
              + 'f.pagado,f.tipopago,df.id_articulo, a.nombre, df.cantidad, df.precio Unitario, '
              + '(df.precio*df.cantidad) Neto, df.imp1, df.imp2,(df.precio*df.cantidad)+df.imp1+df.imp2 Total, '
              + 'df.desc_monto as Descuento, df.recargo_monto as Recargo ' +
              'FROM factura f,detalle_factura df, articulo a, proveedor p ' +
              'Where f.id_factura=df.id_factura and f.id_proveedor=p.id_proveedor and df.id_articulo=a.id_articulo '
              + 'and f.fecha=''' + Fecha + ''' ' + ' UNION ALL ' +
              'SELECT p.Nombre Proveedor,p.rut,p.dv,f.id_factura,(f.total) as total_neto,(f.imp1) as Imp_1,(f.imp2) as Imp_2, '
              + 'f.recargo_monto,  (f.nfactura+0) as nfactura,f.id_mov,f.fecha,f.fecha_sistema,f.pagado,f.tipopago, '
              + 'df.id_articulo, a.nombre, df.cantidad, df.precio Unitario, (df.precio*df.cantidad) Neto, df.imp1, df.imp2, '
              + '(df.precio*df.cantidad)+df.imp1+df.imp2 Total, df.desc_monto as Descuento, df.recargo_monto as Recargo '
              + 'FROM facturahist f,detalle_facturahist df, articulo a, proveedor p '
              + 'Where f.id_factura=df.id_factura and f.id_proveedor=p.id_proveedor '
              + 'and df.id_articulo=a.id_articulo and f.fecha=''' + Fecha + ''' '
              + 'ORDER BY nfactura';
            FrmRptFacturaD.ADOtable1.open;
            FrmRptFacturaD.ADOQuery1.Close;
            FrmRptFacturaD.ADOQuery1.sql.clear;
            FrmRptFacturaD.ADOQuery1.sql.add(s);
            FrmRptFacturaD.ADOQuery1.open;

            FrmRptFacturaD.cl_compra.Caption := 'CLASifICACION DE LA COMPRA: TODAS';
            FrmRptFacturaD.Fecha.Caption := 'Desde: ' + Fecha + ' - Hasta: ' + Fecha;

            FrmRptFacturaD.QuickRep1.ExportToFilter(TQRPDFDocumentFilter.Create('DETALLE_FACTURA_' + Fecha + '.PDF'));
            Adjunto3 := Ruta + 'DETALLE_FACTURA_' + Fecha + '.PDF';

            FrmRptFacturaD.Free;

         end;

         82:
         begin

            StatusBar1.SimpleText := 'GENERANDO ARCHIVO PLANO: FACTURAS...';

            if   not IsForm('TFrmRptFacturaR')
            then Application.CreateForm(TFrmRptFacturaR, FrmRptFacturaR);

            s := 'select p.id_proveedor,nombre,id_factura,nfactura,fecha,rut,dv,total,imp1,imp2,pagado,tipopago '
              + 'from factura f, proveedor p ' +
              'where ( p.id_proveedor = f.id_proveedor ) and fecha=''' + Fecha +
              ''' ' + ' union all ' +
              'select p.id_proveedor,nombre,id_factura,nfactura,fecha,rut,dv,total,imp1,imp2,pagado,tipopago '
              + 'from facturahist f, proveedor p ' +
              'where ( p.id_proveedor = f.id_proveedor ) and fecha=''' + Fecha +
              ''' ' + 'order by id_factura';
            FrmRptFacturaR.ADOtable1.open;
            FrmRptFacturaR.ADOQuery1.Close;
            FrmRptFacturaR.ADOQuery1.sql.clear;
            FrmRptFacturaR.ADOQuery1.sql.add(s);
            FrmRptFacturaR.ADOQuery1.open;

            FrmRptFacturaR.cl_compra.Caption :='CLASifICACION DE LA COMPRA: TODAS';
            FrmRptFacturaR.Fecha.Caption := 'Desde: ' + Fecha + ' - Hasta: ' + Fecha;

            FrmRptFacturaR.QuickRep1.ExportToFilter(TQRPDFDocumentFilter.Create('FACTURAS_' + Fecha + '.PDF'));
            Adjunto4 := Ruta + 'FACTURAS_' + Fecha + '.PDF';

            FrmRptFacturaR.Free;

         end;

         76:
         begin

            StatusBar1.SimpleText := 'GENERANDO ARCHIVO PLANO: STOCK MINIMO...';

            s := 'delete from rptstockminimo';
            PQueryADO(ModuloBD.Q1, s, 'e', '');

            s := 'select a.id_articulo,a.nombre,a.smin,a.smax,sum(s.cantidad) as ''cant_total'' ,a.descripcion,a.id_grupo '
              + 'from stock_bodega s, articulo a, bodega b ' +
              'where a.id_articulo=s.id_articulo and b.merma <> 1 and s.id_bodega=b.id_bodega and a.activo=1 '
              + 'group by a.id_articulo,a.id_grupo,a.nombre,a.smin,a.smax,a.descripcion '
              + 'order by a.id_articulo';
            PQueryADO(ModuloBD.Q1, s, 'o', '');

            while not(ModuloBD.Q1.Eof) do begin

              s := 'INSERT INTO rptstockminimo (id_articulo, nombre, smin, smax, cantidad, '
                + 'descripcion, id_grupo) values (' + ModuloBD.Q1.FieldByName
                ('id_articulo').asstring + ',' + '''' + ModuloBD.Q1.FieldByName
                ('nombre').asstring + ''',' + ModuloBD.Q1.FieldByName('smin')
                .asstring + ',' + ModuloBD.Q1.FieldByName('smax').asstring + ',' +
                ModuloBD.Q1.FieldByName('cant_total').asstring + ',' + '''' +
                ModuloBD.Q1.FieldByName('descripcion').asstring + ''',' +
                ModuloBD.Q1.FieldByName('id_grupo').asstring + ')';
              PQueryADO(ModuloBD.Q2, s, 'e', '');

              ModuloBD.Q1.Next;

            end;

            if   not IsForm('TFrmRptStockMin')
            then Application.CreateForm(TFrmRptStockMin, FrmRptStockMin);

            FrmRptStockMin.ADOQuery1.Close;
            FrmRptStockMin.ADOQuery1.sql.clear;
            FrmRptStockMin.ADOQuery1.sql.add('select * from rptstockminimo where cantidad < smin');
            FrmRptStockMin.ADOQuery1.open;
            FrmRptStockMin.ADOtable1.open;

            FrmRptStockMin.QuickRep1.ExportToFilter(TQRPDFDocumentFilter.Create('STOCK_MINIMO_' + Fecha + '.PDF'));
            Adjunto5 := Ruta + 'STOCK_MINIMO_' + Fecha + '.PDF';

            FrmRptStockMin.Free;

         end;

         189:
         begin

            StatusBar1.SimpleText := 'GENERANDO ARCHIVO PLANO: RANKING PRODUCTOS...';

            s := 'delete from rptrankingproductos';
            PQueryADO(ModuloBD.Q1, s, 'e', '');

            s := 'select id_producto, desc_prod as ''descripcion'', preciounit, sum(cantidad) as ''Tot_Cantidad'','
              + 'sum(cantidad*preciounit) as ''Tot_Venta'' ' + 'from ventahist ' +
              'where fecha=''' + Fecha + ''' ' +
              ' group by id_producto, desc_prod, preciounit ' +
              ' order by Tot_Venta DESC';
            PQueryADO(ModuloBD.Q1, s, 'o', '');

            Contador := 1;
            while not(ModuloBD.Q1.Eof) do begin

              s := 'INSERT INTO rptrankingproductos (numero_ranking,id_producto,descripcion,'
                + 'cantidad_vendidas,total_venta)' + ' VALUES (' +
                IntToStr(Contador) + ',' + ModuloBD.Q1.FieldByName('id_producto')
                .asstring + ',' + '''' + ModuloBD.Q1.FieldByName('descripcion')
                .asstring + ''',' + ModuloBD.Q1.FieldByName('tot_cantidad')
                .asstring + ',' + ModuloBD.Q1.FieldByName('tot_venta')
                .asstring + ')';
              PQueryADO(ModuloBD.Q2, s, 'e', '');

              ModuloBD.Q1.Next;
              Contador := Contador + 1;

            end;

            s := 'select sum(total_venta) as total_final from rptrankingproductos';
            PQueryADO(ModuloBD.Q1, s, 'o', '');

            TotalFinal := ModuloBD.Q1.FieldByName('total_final').AsFloat;

            s := 'select numero_ranking, total_venta from rptrankingproductos';
            PQueryADO(ModuloBD.Q1, s, 'o', '');

            PorcentAcumulado := 0;

            while not(ModuloBD.Q1.Eof) do begin

              PorcentParticipacion := (ModuloBD.Q1.FieldByName('total_venta').AsFloat * 100) / TotalFinal;
              PorcentAcumulado := PorcentAcumulado + PorcentParticipacion;

              s := 'UPDATE rptrankingproductos set porcent_participacion=' +
                Format('%12.2f', [PorcentParticipacion]) + ',porcent_acumulado=' +
                Format('%12.2f', [PorcentAcumulado]) + ' where numero_ranking=' +
                ModuloBD.Q1.FieldByName('numero_ranking').asstring;
              PQueryADO(ModuloBD.Q2, s, 'e', '');

              ModuloBD.Q1.Next;

            end;

            if   not IsForm('TFrmRptRankingProd')
            then Application.CreateForm(TFrmRptRankingProd, FrmRptRankingProd);

            FrmRptRankingProd.desde.Caption := Fecha;
            FrmRptRankingProd.hasta.Caption := Fecha;

            FrmRptRankingProd.QRanking.Close;
            FrmRptRankingProd.QRanking.sql.clear;
            s := 'select * from rptrankingproductos';
            FrmRptRankingProd.QRanking.sql.add(s);
            FrmRptRankingProd.QRanking.open;
            FrmRptRankingProd.ADOtable1.open;

            FrmRptRankingProd.ListadoProd.ExportToFilter(TQRPDFDocumentFilter.Create('RANKING_PRODUCTOS_' + Fecha + '.PDF'));
            Adjunto6 := Ruta + 'RANKING_PRODUCTOS_' + Fecha + '.PDF';

            FrmRptRankingProd.Free;

         end;

         191:
         begin

            StatusBar1.SimpleText := 'GENERANDO ARCHIVO PLANO: DEVOLUCION DE PRODUCTOS...';

            if   not IsForm('TFrmRptDevolucionProd')
            then Application.CreateForm(TFrmRptDevolucionProd, FrmRptDevolucionProd);

            s := 'select p.id_mesa,p.id_operador,p.id_producto,p.preciounit,p.cantidad,m.fecha as ''fecha'', '
              + 'convert(varchar,p.hora,8) as [hora],' +
              'p.id_razon,pr.descripcion as ''nombre_producto'', r.descripcion as ''nombre_razon'','
              + 'o.nombre as ''nombre_operador'' ' +
              'from pedido_anul p, mesahist m, producto pr, razones r, operador o '
              + 'where p.id_mesa=m.id_mesa and p.id_producto=pr.id_producto ' +
              'and p.id_razon=r.id_razon and p.id_operador=o.id_operador ' +
              'and m.fecha=''' + Fecha + '''';

            FrmRptDevolucionProd.desde.Caption := Fecha;
            FrmRptDevolucionProd.hasta.Caption := Fecha;

            FrmRptDevolucionProd.ADOQuery1.Close;
            FrmRptDevolucionProd.ADOQuery1.sql.clear;
            FrmRptDevolucionProd.ADOQuery1.sql.add(s);
            FrmRptDevolucionProd.ADOQuery1.open;
            FrmRptDevolucionProd.ADOtable1.open;

            FrmRptDevolucionProd.ListadoProd.ExportToFilter(TQRPDFDocumentFilter.Create('DEVOLUCION_PRODUCTOS_' + Fecha + '.PDF'));
            Adjunto8 := Ruta + 'DEVOLUCION_PRODUCTOS_' + Fecha + '.PDF';

            FrmRptDevolucionProd.Free;

         end;

         192:
         begin

            StatusBar1.SimpleText := 'GENERANDO ARCHIVO PLANO: REBAJES V/S STOCK...';

            if   not IsForm('TFrmRptRebajeStock')
            then Application.CreateForm(TFrmRptRebajeStock, FrmRptRebajeStock);

            s := 'select r.id_articulo, r.id_unid_inventario, r.cantidad, r.fecha, r.id_borigen,'
              + 'a.nombre as ''nom_articulo'', b.nombre as ''nom_bodega'', u.nombre as ''nom_unidad'','
              + 's.cantidad as ''cant_bodega'' ' +
              'from rebaje r, articulo a, bodega b, unidad u, stock_bodega s ' +
              'where r.id_articulo=a.id_articulo and r.id_borigen=b.id_bodega and r.tipo_rebaje=10 '
              + 'and r.id_unid_inventario=u.id_unidad and r.id_borigen=s.id_bodega and r.id_articulo=s.id_articulo '
              + 'and r.fecha=''' + Fecha + '''';

            FrmRptRebajeStock.ADOQuery1.Close;
            FrmRptRebajeStock.ADOQuery1.sql.clear;
            FrmRptRebajeStock.ADOQuery1.sql.add(s);
            FrmRptRebajeStock.ADOQuery1.open;
            FrmRptRebajeStock.ADOtable1.open;

            FrmRptRebajeStock.desde.Caption := Fecha;
            FrmRptRebajeStock.hasta.Caption := Fecha;

            FrmRptRebajeStock.ListadoProd.ExportToFilter(TQRPDFDocumentFilter.Create('REBAJES_STOCK_' + Fecha + '.PDF'));
            Adjunto9 := Ruta + 'REBAJES_STOCK_' + Fecha + '.PDF';

            FrmRptRebajeStock.Free;

         end;

      end;

      ModuloBD.qEnviaRpt.Next;

   end;

   Adjunto11 := Ruta + 'CUADRATURA_' + Fecha + '.PDF';

   StatusBar1.SimpleText := 'ENVIADO POR MAIL LOS ARCHIVOS GENERADOR... FAVOR ESPERE.';

   s := 'select email from conf_sistema';
   PQueryADO(ModuloBD.qSS1, s, 'o', '');

   Correo := ModuloBD.qSS1.FieldByName('email').asstring;

   IdMessage1 := TIdMessage.Create(Self);

   if   IdMessage1.ContentType = ''
   then IdMessage1.ContentType := 'multipart/mixed';

   IdMessage1.CharSet := 'ANSI_X3_4_1968';

   IdMessage1.Body.clear;

   IdMessage1.Body.Text := 'Estimados Señores,' + chr(13) + chr(13) +
     'Junto con saludar, se adjuntan archivos generados por METHODO POS, para el dia: '
     + datetostr(date) + chr(13) + chr(13) +
     'Esta es una cuenta generica. En caso de problemas, por favor comuniquese con SOPORTE.'
     + chr(13) + chr(13) + 'Atentamente,' + chr(13) + 'METHODO S.A.';

   IdMessage1.From.Text := 'servicios@methodo.cl';
   IdMessage1.Recipients.EMailAddresses := Correo;

   IdMessage1.Subject := 'ADJUNTO ARCHIVOS DINAMICOS ---> GENERADOR POR METHODO POS';
   IdMessage1.Priority := TidMessagePriority(mpNormal);


   // TIdAttachment se le agrega file para que compile  y en uses se agrega IdAttachmentFile

   if   Adjunto1 <> ''
   then TIdAttachmentfile.Create(IdMessage1.MessageParts, Adjunto1);

   if   Adjunto2 <> ''
   then TIdAttachmentfile.Create(IdMessage1.MessageParts, Adjunto2);

   if   Adjunto3 <> ''
   then TIdAttachmentfile.Create(IdMessage1.MessageParts, Adjunto3);

   if   Adjunto4 <> ''
   then TIdAttachmentfile.Create(IdMessage1.MessageParts, Adjunto4);

   if   Adjunto5 <> ''
   then TIdAttachmentfile.Create(IdMessage1.MessageParts, Adjunto5);

   if   Adjunto6 <> ''
   then TIdAttachmentfile.Create(IdMessage1.MessageParts, Adjunto6);

   if   Adjunto7 <> ''
   then TIdAttachmentfile.Create(IdMessage1.MessageParts, Adjunto7);

   if   Adjunto8 <> ''
   then TIdAttachmentfile.Create(IdMessage1.MessageParts, Adjunto8);

   if   Adjunto9 <> ''
   then TIdAttachmentfile.Create(IdMessage1.MessageParts, Adjunto9);

   if   Adjunto10 <> ''
   then TIdAttachmentfile.Create(IdMessage1.MessageParts, Adjunto10);

   if   Adjunto11 <> ''
   then TIdAttachmentfile.Create(IdMessage1.MessageParts, Adjunto11);

   if   ENVIA_RPT_CRUDO
   then TIdAttachmentfile.Create(IdMessage1.MessageParts, Adjunto12);

   IdSMTP1 := TIdSMTP.Create(Self);

   if   IdSMTP1.AuthType = satNone
   then IdSMTP1.AuthType := satDefault; // IdSMTP1.AuthenticationType:=atLogin;

   IdSMTP1.Username := 'servicios@methodo.cl';
   IdSMTP1.Password := 'Pass0203';
   IdSMTP1.Host     := 'webmail.methodo.cl';
   IdSMTP1.Port     := 25;

   try

      IdSMTP1.Connect;
      IdSMTP1.Send(IdMessage1);
      IdSMTP1.Disconnect;
      StatusBar1.SimpleText := 'CORREO ENVIADO.';

   except

      ShowMessage('No se logro enviar el correo');

   end;

   IdSMTP1.Free;
   IdMessage1.Free;

   StatusBar1.SimpleText := 'CORREO ENVIADO.';

end;

function TMainForm.GetButtonIndexInGroup(AGroup: TdxNavBarGroup;
  AButton: TdxNavBarItem): integer;
var
  i: integer;
begin

  Result := -1;

  if not Assigned(AGroup) or not Assigned(AButton) then
    exit;

  for i := 0 to AGroup.LinkCount - 1 do

    if AGroup.Links[i].Item = AButton then
    begin

      Result := i;

      Break;

    end;

end;

procedure TMainForm.GeneraArchivoMontana;
begin
end;

function LargoCad(s: string): integer;
var
  i: integer;
  cuenta: Boolean;
begin
  i := 1;
  cuenta := True;
  while cuenta do
  begin
    if copy(s, i, 1) = '=' then
      cuenta := False;
    i := i + 1;
  end;
  LargoCad := i;
end;

procedure PreparaConsultaCierre;
var
  ss: string;
begin
  {
    Este proceso lo eliminare solo para probar, si funciona bien
    26/10/2020
    by A.N.
  }
end;

function ExecAndWait(ExecFile: PChar; TimeOut: Word; AllowKill: Boolean;
  Show: Boolean): integer;
var
  PROCESSINFO: TProcessInformation;
  STARTUPINFO: TStartupInfo;
  lpExitCode: Cardinal;
  Msg: TMsg;
  sTime: TDateTime;
  hrs, mins, secs, msecs: Word;

begin
  sTime := SysUtils.time;
  Result := 0;
  With STARTUPINFO do
  begin
    cb := SizeOf(STARTUPINFO);
    lpReserved := nil;
    lpDesktop := nil;
    lpTitle := nil;
    dwFlags := STARTF_USESHOWWINDOW;
    lpReserved := nil;
    cbReserved2 := 0;
    lpReserved2 := nil;
    if Show then
      wShowWindow := SW_NORMAL
    else
      wShowWindow := SW_HIDE;
  end;
  if CreateProcess(nil, ExecFile, nil, nil, False, NORMAL_PRIORITY_CLASS, nil,
    nil, STARTUPINFO, PROCESSINFO) then
  begin
    Repeat
      while PeekMessage(Msg, 0, 0, 0, PM_REMOVE) do
      begin
        if Msg.message = WM_QUIT then
          Halt(Msg.wParam);
        TranslateMessage(Msg);
        DispatchMessage(Msg);
      end;
      GetExitCodeProcess(PROCESSINFO.hProcess, lpExitCode);
      decodetime(SysUtils.time - sTime, hrs, mins, secs, msecs);
      hrs := hrs * 60 + mins;
      hrs := hrs * 60 + secs;
      if (TimeOut > 0) and (TimeOut < hrs) then
      begin
        Result := 1;
        if AllowKill then
        begin
          if TerminateProcess(PROCESSINFO.hProcess, 0) then
            Result := 2
          else
            Result := 3;
        end;
        Break;
      end;
    Until lpExitCode <> STILL_ACTIVE;
    With PROCESSINFO do
    begin
      CloseHandle(hThread);
      CloseHandle(hProcess);
    end;
    if Result = 0 then
      Result := lpExitCode;
  end
  else
    Result := GetLastError;
end;

function FiscalEnLinea(): Boolean;
begin
  Result := False;
end;

procedure BorraRespaldos(interpreteCMD: string);
var
  s, comodin: string;
  ano, mes, dia: Word;
begin
  DecodeDate(Now, ano, mes, dia);

  if dia > 5 then
  begin

    if mes = 1 then
    begin
      ano := ano - 1;
      mes := 13;
    end;

    comodin := IntToStr(ano);
    if Length(IntToStr(mes)) = 2 then
      comodin := '*' + comodin + IntToStr(mes - 1) + '*.gz'
    else
      comodin := '*' + comodin + '0' + IntToStr(mes - 1) + '*.gz';

    s := interpreteCMD + ' /C DEL C:\respaldo\' + comodin;
    s := IntToStr(ExecAndWait(PChar(s), 0, False, False));

    // ------------------

    s := interpreteCMD + ' /C DEL C:\respaldo\*2003*.gz';
    s := IntToStr(ExecAndWait(PChar(s), 0, False, False));

    s := interpreteCMD + ' /C DEL C:\respaldo\*2002*.gz';
    s := IntToStr(ExecAndWait(PChar(s), 0, False, False));

    s := interpreteCMD + ' /C DEL C:\respaldo\*2003*.bck';
    s := IntToStr(ExecAndWait(PChar(s), 0, False, False));

    s := interpreteCMD + ' /C DEL C:\respaldo\*2002*.bck';
    s := IntToStr(ExecAndWait(PChar(s), 0, False, False));
  end;

end;

function TMainForm.SumaTotalEntradas(Id_Articulo, Fecha: string): real;
var
  s: string;
  SumaEntradas: real;
begin
  SumaEntradas := 0;
  // Sumo todas las facturas para el día
  s := 'select DF.id_articulo,SUM(DF.cantidad) as cant ' +
    ' from factura F, detalle_factura DF ' + ' where F.fecha = ''' + Fecha +
    ''' and F.observacion = ''SIN GUIA'' and DF.id_factura = F.id_factura ' +
    ' and DF.id_articulo = ' + Id_Articulo + ' group by DF.id_articulo';
  PQueryADO(ModuloBD.qSS2, s, 'o', 'Suma Facturas para InvParcial');
  SumaEntradas := ModuloBD.qSS2.FieldByName('cant').AsFloat + SumaEntradas;

  // SUMA LAS GUIAS (+)
  s := 'select DG.id_articulo,SUM(DG.cantidad2) as cant ' +
    ' from guia G, detalle_guia DG ' + ' where G.fecha=''' + Fecha +
    ''' and G.id_factura is null and G.id_guia = DG.id_guia ' +
    ' and DG.id_articulo = ' + Id_Articulo + ' group by DG.id_articulo ';
  PQueryADO(ModuloBD.qSS2, s, 'o', 'Suma Guias para InvParcial');
  SumaEntradas := ModuloBD.qSS2.FieldByName('cant').AsFloat + SumaEntradas;

  // SUMA LAS notAS DE DEBITO (+)
  s := 'select DNC.id_articulo,SUM(DNC.dnc_cantidad) as cant ' +
    ' from nota_credito NC, detalle_nc DNC ' + ' where NC.nc_fecha = ''' + Fecha
    + ''' and NC.nc_clase = 11 and NC.id_notacredito = DNC.id_notacredito ' +
    ' and DNC.id_articulo = ' + Id_Articulo + ' group by DNC.id_articulo ';
  PQueryADO(ModuloBD.qSS2, s, 'o', 'Suma notas Debito para InvParcial');
  SumaEntradas := ModuloBD.qSS2.FieldByName('cant').AsFloat + SumaEntradas;

  // SUMA LAS notAS DE CREDITO (-)
  s := 'select DNC.id_articulo,SUM(DNC.dnc_cantidad) as cant ' +
    ' from nota_credito NC, detalle_nc DNC ' + ' where NC.nc_fecha = ''' + Fecha
    + ''' and NC.nc_clase = 5 and NC.id_notacredito = DNC.id_notacredito ' +
    ' and DNC.id_articulo = ' + Id_Articulo + ' group by DNC.id_articulo ';
  PQueryADO(ModuloBD.qSS2, s, 'o', 'Resto las notas Credito para InvParcial');
  SumaEntradas := SumaEntradas - ModuloBD.qSS2.FieldByName('cant').AsFloat;

  // SUMA LAS PRODUCCIONES DE LOS ARTICULOS ELABORADOS (+)
  s := 'select dp.id_articulo, SUM(dp.rendimiento) as cant ' +
    'from produccion p, detalle_produccion dp ' + 'where p.fecha=''' + Fecha +
    ''' and p.id_produccion=dp.id_produccion ' + 'and dp.id_articulo=' +
    Id_Articulo + ' group by dp.id_articulo';
  PQueryADO(ModuloBD.qSS2, s, 'o', 'Suma LAS PRODUCCIONES para InvParcial');
  SumaEntradas := ModuloBD.qSS2.FieldByName('cant').AsFloat + SumaEntradas;

  SumaTotalEntradas := SumaEntradas;
end;

procedure TMainForm.Procesa_Inventario_Parcial;
var
  s, aux, ArticuloHijo: string;
  Id_Articulo_InvP, IdBodegaInvParcial, IdBodegaCompra: string;
  SumaEntradas, Stock_Real, Costo: real;
begin

  FormatSettings.DateSeparator := '-';
  FormatSettings.shortdateformat := 'yyyy-mm-dd';

  s := 'delete from rptcierretmp';
  PQueryADO(ModuloBD.qSS, s, 'e', 'Borrando tabla RptCierreTmp - Inv.Parcial');

  // ---------- ACTUALIZA TABLA INVENTARIO PARCIAL    CAMPO: STOCK_TEORICO ----
  aux := DiaFiscalBD;
  StatusBar1.SimpleText :=
    UpperCase('Actualizando Tablas de Inventario Parcial');

  s := 'SELECT id_bodega,id_articulo,cantidad FROM stock_bodega';
  PQueryADO(ModuloBD.qSS, s, 'o',
    'Actualiza stock teorico (tabla inventario_parcial');

  ProgressBar.max := ModuloBD.qSS.RecordCount;

  while not ModuloBD.qSS.Eof do
  begin
    IdBodegaInvParcial := ModuloBD.qSS.FieldByName('id_bodega').asstring;
    Id_Articulo_InvP := ModuloBD.qSS.FieldByName('id_articulo').asstring;
    s := 'select id_bodega from articulo where id_articulo=' + Id_Articulo_InvP;
    PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando bodega de compras del Articulo');
    IdBodegaCompra := ModuloBD.qSS2.FieldByName('id_bodega').asstring;

    SumaEntradas := 0;
    ProgressBar.StepIt;

    if IdBodegaCompra = IdBodegaInvParcial then
    begin
      // Revsiso si el Articulo, tiene HIJOS para sumar las entradas
      s := 'select id_articulo from articulo where id_artpadre=' +
        Id_Articulo_InvP;
      PQueryADO(ModuloBD.qSS3, s, 'o',
        'Buscando Articulos hijos en el INV.PARCIAL');
      SumaEntradas := 0;
      if not ModuloBD.qSS3.Eof then // Tiene Hijos
        while not ModuloBD.qSS3.Eof do
        begin
          ArticuloHijo := ModuloBD.qSS3.FieldByName('id_articulo').asstring;
          SumaEntradas := SumaTotalEntradas(ArticuloHijo, aux) + SumaEntradas;

          ModuloBD.qSS3.Next;
        end
      else
        SumaEntradas := SumaTotalEntradas(Id_Articulo_InvP, aux) + SumaEntradas;
    end;

    // s:='select ultprecio from articulo where id_articulo='+Id_Articulo_InvP;
    s := 'select precio from articulo where id_articulo=' + Id_Articulo_InvP;
    // PRECIO --> CPP
    PQueryADO(ModuloBD.qSS2, s, 'o', 'Busco UltPrecio del articulo');
    Costo := ModuloBD.qSS2.FieldByName('precio').AsFloat;

    // Saco el StockReal, para setearlo como Stock Inicial
    s := 'select top 1 stock_real from inventario_parcial ' +
      ' where fecha < ''' + aux + ''' and id_articulo = ' + Id_Articulo_InvP +
      ' and id_bodega = ' + IdBodegaInvParcial + ' order by id desc';
    PQueryADO(ModuloBD.qSS2, s, 'o', 'Busco SI para SR para InvParcial');
    Stock_Real := ModuloBD.qSS2.FieldByName('Stock_Real').AsFloat;

    s := ' UPDATE inventario_parcial SET ' + '   stock_teorico=''' +
      ModuloBD.qSS.FieldByName('cantidad').asstring + ''',' + '   compras=' +
      Format('%12.2f', [SumaEntradas]) + ',' + '   stock_ini=' +
      Format('%12.2f', [Stock_Real]) + ',' + '   costo=' +
      Format('%12.2f', [Costo]) + ' WHERE ' + '   id_bodega=''' +
      IdBodegaInvParcial + ''' AND ' + '   id_articulo=''' + Id_Articulo_InvP +
      ''' AND' + '   fecha=''' + aux + '''';
    PQueryADO(ModuloBD.qSS2, s, 'e',
      'Actualiza stock teorico (tabla inventario_parcial');

    ModuloBD.qSS.Next;
  end;

  // Finalizo el bloque
  ModuloBD.Q3.Close;
  ModuloBD.Q3.sql.clear;
  ModuloBD.Q3.sql.add('Commit');
  ModuloBD.Q3.ExecSQL;
  // -------------------

end;

procedure TMainForm.HabilitarOpcionesMenu(padre: TWinControl; modulo: string);
var
   j, i: Integer;
   id_operadorau, id_perfil, s: string;
begin

   s := 'select id_operador,id_perfil from operador where login=' +

   QuotedStr(MainForm.login);

   ModuloBD.QryExecute.close;

   ModuloBD.QryExecute.sql.Clear;

  ModuloBD.QryExecute.sql.Add(s);

  ModuloBD.QryExecute.open;

   id_operadorau :=ModuloBD.QryExecute.FieldByName('id_operador').AsString;
   id_perfil := ModuloBD.QryExecute.FieldByName('id_perfil').AsString;

   for i := 0 to padre.ControlCount - 1 do begin

      if (padre.Controls[i] is TdxNavBar) then begin

         for j := 0 to (padre.Controls[i] as TdxNavBar).Items.Count - 1 do begin

             ModuloBD.QryExecute.close;

             ModuloBD.QryExecute.sql.Text := 'SELECT  privilegio.ID_PRIVILEGIO, privilegio.caption,  privilegio.MENU,  perfil_privilegio.ID_PERFIL '
                                           + 'FROM  perfil_privilegio '
                                           + 'LEFT OUTER JOIN privilegio ON (perfil_privilegio.ID_PRIVILEGIO = privilegio.ID_PRIVILEGIO) '
                                           + 'WHERE privilegio.ID_PRIVILEGIO = ' + inttostr((padre.Controls[i] as TdxNavBar).Items[j].Tag)
                                           + ' AND perfil_privilegio.ID_PERFIL = ' + id_perfil;

             ModuloBD.QryExecute.open;

             if   ModuloBD.QryExecute.RecordCount > 0
             then (padre.Controls[i] as TdxNavBar).Items[j].Visible := True
             else (padre.Controls[i] as TdxNavBar).Items[j].Visible := False;

         end;

      end;

   end;

end;

function TMainForm.ComparaStr1(s1, s2: string): Boolean;
begin

  Result := False;

  s1 := AnsiReplaceStr(s1, 'í', 'i');
  s1 := AnsiReplaceStr(s1, 'á', 'a');
  s1 := AnsiReplaceStr(s1, 'é', 'e');
  s1 := AnsiReplaceStr(s1, 'ó', 'o');
  s1 := AnsiReplaceStr(s1, 'ú', 'u');

  s2 := AnsiReplaceStr(s2, 'í', 'i');
  s2 := AnsiReplaceStr(s2, 'á', 'a');
  s2 := AnsiReplaceStr(s2, 'é', 'e');
  s2 := AnsiReplaceStr(s2, 'ó', 'o');
  s2 := AnsiReplaceStr(s2, 'ú', 'u');

  Result := AnsiContainsStr(lowercase(s2), lowercase(s1));

end;

procedure TMainForm.Consolidacion_Mermas;
var
  s, IdBodegaMerma, IdBodegaDetMovart, IdCentroIngreso: string;
  cant: real;
  Id_Mov: integer;
  IdMerma, IdBodDetMovart, IdArticulo, IDTransferencia: string;
  IdOp, LoginOp, BodegaRebaje, Abrev, NombreArticulo: string;
  NroFolio: integer;
begin
  // showmessage('consolidando mermas');
  // BODEGA Y RAZON DE MERMAS, ID Y LOGIN OPERADOR
  s := 'select id_bodega from bodega where merma=1';
  PQueryADO(ModuloBD.qSS_MermaXProducto, s, 'o', 'Buscando bodega de MERMAS');
  if not ModuloBD.qSS_MermaXProducto.Eof then
    IdBodegaMerma := ModuloBD.qSS_MermaXProducto.FieldByName
      ('id_bodega').asstring
  else
  begin
    ShowMessage('ERROR!!!. Bodega de MERMAS no especificada');
    exit;
  end;

  s := 'select id_merma from merma where tipo=''MERMA x PRODUCTO''';
  PQueryADO(ModuloBD.qSS_MermaXProducto, s, 'o',
    'Buscando ID_MERMA merma x producto');
  if not ModuloBD.qSS_MermaXProducto.Eof then
    IdMerma := ModuloBD.qSS_MermaXProducto.FieldByName('id_merma').asstring
  else
  begin
    s := 'insert into merma (tipo,descripcion,activo,comentario) ' + ' values '
      + ' (''MERMA x PRODUCTO'',''MERMA DESDE EL PDV x PRODUCTO'',1,0)';
    PQueryADO(ModuloBD.qSS_MermaXProducto, s, 'e',
      'Grabando Razon de Merma x Producto');

    s := 'SELECT @@IDENTITY AS ultimo';
    PQueryADO(ModuloBD.qSS_MermaXProducto, s, 'o',
      'Obteniendo ultimo ID_MERMA');
    IdMerma := ModuloBD.qSS_MermaXProducto.FieldByName('ultimo').asstring;
  end;

  // Operador y login
  s := 'select id_operador, login from operador where login = ''' +
    FrmLogin.Edit1.Text + '''';
  PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'o', 'Buscando IdOp, login');
  IdOp := ModuloBD.qSS_MermaXProducto2.FieldByName('id_operador').asstring;
  LoginOp := ModuloBD.qSS_MermaXProducto2.FieldByName('login').asstring;
  // ---------------------------------------------------------------------------------

  s := 'select id_articulo, sum(cantidad) as total, id_bodega, id_centroingreso '
    + 'from consolida_mermas ' +
    'group by id_articulo,id_bodega,id_centroingreso ' +
    'order by id_bodega,id_articulo';
  PQueryADO(ModuloBD.qSS_MermaXProducto, s, 'o', 'Consolidando Mermas');

  // Genero Transferencia e ID_MOV
  if ModuloBD.qSS_MermaXProducto.RecordCount > 0 then
  begin
    // ID_MOV:
    IdBodDetMovart := ModuloBD.qSS_MermaXProducto.FieldByName
      ('id_bodega').asstring;
    s := 'insert into movart (tipo,fecha,descripcion) values (' + '2,'
    // Transferencia
      + '''' + DiaFiscalBD + ''',' +
      '''Transferencia generadad desde el PDV'')';
    PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'e',
      'Generando Movimiento en Movart');

    s := 'SELECT @@IDENTITY AS ultimo';
    PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'o',
      'Generando Movimiento en Movart');
    Id_Mov := ModuloBD.qSS_MermaXProducto2.FieldByName('ultimo').asInteger;

    // TRANSFERENCIA:
    s := 'insert into transferencia (fecha,descripcion,id_mov,id_merma,id_borigen,id_bdestino) '
      + ' values (' + '''' + DiaFiscalBD + ''',' +
      '''MERMA x PRODUCTO - DESDE EL PDV'',' + IntToStr(Id_Mov) + ',' + IdMerma
      + ',' + ModuloBD.qSS_MermaXProducto.FieldByName('id_bodega').asstring +
      ',' + IdBodegaMerma + ')';
    PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'e', 'Ingresando transferencia');

    s := 'SELECT @@IDENTITY AS ultimo';
    PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'o',
      'Obteniendo ultimo ID_TRANSFERENCIA');
    IDTransferencia := ModuloBD.qSS_MermaXProducto2.FieldByName
      ('ultimo').asstring;

    {
      obtengo el numero de folio para transferencia
      11/01/2022
    }
    s := 'insert into folio_inventario (id_documento,id_mov,id_tipo_registro,descripcion,fecha) '
      + 'values (' + IDTransferencia + ',' + IntToStr(Id_Mov) + ',' + '20,' +
      '''Transferencia: Merma desde el PDV'',' + '''' + DiaFiscalBD + ''')';
    PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'e', '');

    if GetIP(Host, IP, Err) then
      IP := IP
    else
      IP := '';

    // Operador Transaccion:
    s := 'INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
      + 'N_REGISTRO,FECHA,OBSERVACION,HORA,TURNO,numero_ip) VALUES (' + IdOp +
      ',' + '''' + LoginOp + ''',' + '17,' + '''' + IDTransferencia + ''',' +
      '''' + DiaFiscalBD + ''',' +
      '''Realizó MERMAxPRODUCTO ID Transferencia nº ' + IDTransferencia +
      '. Desde el PDV'',' + '''' + TimeToStr(time) + ''',' + IntToStr(id_turno)
      + ',' + '''' + IP + ''')';
    PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'e',
      'Ingresando merma x producto en Oper.Transaccion');
  end;
  // --------------------------------------------------------------------------------

  while not ModuloBD.qSS_MermaXProducto.Eof do
  begin
    IdArticulo := ModuloBD.qSS_MermaXProducto.FieldByName
      ('id_articulo').asstring;
    IdBodegaDetMovart := ModuloBD.qSS_MermaXProducto.FieldByName
      ('id_bodega').asstring;
    IdCentroIngreso := ModuloBD.qSS_MermaXProducto.FieldByName
      ('id_centroingreso').asstring;
    cant := ModuloBD.qSS_MermaXProducto.FieldByName('total').AsFloat;

    // BODEGA DE REBAJES
    s := 'select nombre from bodega where id_bodega=' + IdBodegaDetMovart;
    PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'o',
      'nombre bodega origen - merma x producto');
    BodegaRebaje := ModuloBD.qSS_MermaXProducto2.FieldByName('nombre').asstring;

    if IdBodDetMovart <> IdBodegaDetMovart then
    begin // Nueva Transferencia
      // ID_MOV:
      IdBodDetMovart := ModuloBD.qSS_MermaXProducto.FieldByName
        ('id_bodega').asstring;
      s := 'insert into movart (tipo,fecha,descripcion) values (' + '2,'
      // Transferencia
        + '''' + DiaFiscalBD + ''',' +
        '''Transferencia generadad desde el PDV'')';
      PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'e',
        'Generando Movimiento en Movart');

      s := 'SELECT @@IDENTITY AS ultimo';
      PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'o',
        'Generando Movimiento en Movart');
      Id_Mov := ModuloBD.qSS_MermaXProducto2.FieldByName('ultimo').asInteger;

      // TRANSFERENCIA:
      s := 'insert into transferencia (fecha,descripcion,id_mov,id_merma,id_borigen,id_bdestino) '
        + ' values (' + '''' + DiaFiscalBD + ''',' +
        '''MERMA x PRODUCTO - DESDE EL PDV'',' + IntToStr(Id_Mov) + ',' +
        IdMerma + ',' + IdBodegaDetMovart + ',' + IdBodegaMerma + ')';
      PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'e',
        'Ingresando transferencia');

      s := 'SELECT @@IDENTITY AS ultimo';
      PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'o',
        'Obteniendo ultimo ID_TRANSFERENCIA');
      IDTransferencia := ModuloBD.qSS_MermaXProducto2.FieldByName
        ('ultimo').asstring;

      if GetIP(Host, IP, Err) then
        IP := IP
      else
        IP := '';

      // Operador Transaccion:
      s := 'INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
        + 'N_REGISTRO,FECHA,OBSERVACION,HORA,TURNO,numero_ip) VALUES (' + IdOp +
        ',' + '''' + LoginOp + ''',' + '17,' + '''' + IDTransferencia + ''',' +
        '''' + DiaFiscalBD + ''',' +
        '''Realizó MERMAxPRODUCTO ID Transferencia nº ' + IDTransferencia +
        '. Desde el PDV'',' + '''' + TimeToStr(time) + ''',' +
        IntToStr(id_turno) + ',' + '''' + IP + ''')';
      PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'e',
        'Ingresando merma x producto en Oper.Transaccion');
    end;

    // Insert en DetMovart:
    {
      Se debe obtener el ultimo PRECIOUNIT de la tabla DETMOvarT
      13/04/2022
    }
    s := 'SELECT top 1 preciounit from detmovart where id_articulo=' +
      IdArticulo + ' order by id_detmovart desc';
    PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'o', '');
    PUnitCompra := ModuloBD.qSS_MermaXProducto2.FieldByName
      ('preciounit').AsFloat;

    Costoart := FnCostoActualArt(strtoint(IdArticulo));
    SaldoArt := FnSaldoArtBod(strtoint(IdArticulo),
      strtoint(IdBodegaDetMovart)) - cant;
    StockArtant := FnSaldoArtBod(strtoint(IdArticulo),
      strtoint(IdBodegaDetMovart));
    CostoArtAnt := Costoart;

    enstock := FnSaldoArt(strtoint(IdArticulo)) - cant;

    s := 'insert into detMovart (id_mov, id_tipo,nmov,id_articulo,PrecioUnit,cant,enstock,id_bodega,id_bodOrigen,'
      + 'id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino)'
      + ' values (' + IntToStr(Id_Mov) + ',' + '2,' // Tipo Transferencia
      + IntToStr(Id_Mov) + ',' + IdArticulo + ',' + FloatToStr(PUnitCompra) +
      ',' + FloatToStr(cant) + ',' + n2bd(enstock) + ',' + IdBodegaDetMovart +
      ',' + IdBodegaDetMovart + ',' + IdBodegaMerma + ',' + '-1,' +
      Format('%12.2f', [SaldoArt]) + ',' + '0,' // DEBE
      + FloatToStr(cant) + ',' // HABER
      + Format('%12.2f', [SaldoArt * Costoart]) + ',' +
      Format('%12.2f', [CostoArtAnt]) + ',' + Format('%12.2f', [StockArtant]) +
      ',' + Format('%12.2f', [Costoart]) + ',' + IdCentroIngreso + ',' +
      '''MERMAxPRODUCTO'',' + '''MERMA'')';
    PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'e',
      'Insert DetMovart: MermaXProd');

    Abrev := FnBuscaUnidad(strtoint(IdArticulo));
    NombreArticulo := FnBuscaNombre(strtoint(IdArticulo));

    // Rebajo de la bodega origen
    s := 'select id_articulo from stock_bodega where id_bodega=' +
      IdBodegaDetMovart + ' and id_articulo=' + IdArticulo;
    PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'o',
      'buscando bodega de rebaje');
    if ModuloBD.qSS_MermaXProducto2.Eof then
    begin // No Existe, se Crea
      s := 'insert into Stock_bodega (id_bodega,id_articulo,nombre,cantidad,unid) '
        + ' values (' + IdBodegaDetMovart + ',' + IdArticulo + ',' + '''' +
        NombreArticulo + ''',' + Format('%12.2f', [cant * -1]) + ',' + '''' +
        Abrev + ''')';
      PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'e',
        'Creando articulo en stock bodega');
    end
    else
    begin
      s := 'update stock_bodega set cantidad = cantidad - ' + FloatToStr(cant) +
        ', subida_cloud=0 ' + ' where id_bodega = ' + IdBodegaDetMovart +
        ' and id_articulo = ' + IdArticulo;
      PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'e',
        'Creando articulo en stock bodega');
    end;

    // subo la bodega de mermas
    s := 'select id_articulo from stock_bodega where id_bodega=' + IdBodegaMerma
      + ' and id_articulo=' + IdArticulo;
    PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'o',
      'buscando bodega de rebaje');
    if ModuloBD.qSS_MermaXProducto2.Eof then
    begin // No Existe, se Crea
      s := 'insert into Stock_bodega (id_bodega,id_articulo,nombre,cantidad,unid) '
        + ' values (' + IdBodegaMerma + ',' + IdArticulo + ',' + '''' +
        NombreArticulo + ''',' + Format('%12.2f', [cant]) + ',' + '''' +
        Abrev + ''')';
      PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'e',
        'Creando articulo en stock bodega');
    end
    else
    begin
      s := 'update stock_bodega set cantidad = cantidad + ' + FloatToStr(cant) +
        ', subida_cloud=0 ' + ' where id_bodega=' + IdBodegaMerma +
        ' and id_articulo=' + IdArticulo;
      PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'e',
        'Creando articulo en stock bodega');
    end;

    // Grabo en Detalle_Transferencia
    s := 'insert into Detalle_transferencia (id_transferencia,id_articulo,cantidad,unid)'
      + ' values (' + IDTransferencia + ',' + IdArticulo + ',' +
      FloatToStr(cant) + ',''' + Abrev + ''')';
    PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'e',
      'Grabando en Detalle Transferencia');

    ModuloBD.qSS_MermaXProducto.Next;
  end;

  // Limpio la tabla de Consolidacion de MERMAS
  s := 'delete from consolida_mermas';
  PQueryADO(ModuloBD.qSS_MermaXProducto2, s, 'e',
    'Limpiando Tabla de Consolidacion de MERMAS');
end;

procedure TMainForm.DetmovartTmp_a_Detmovart;
var

  s, n_id_mov, dia_fiscal, Id_Articulo, cant, id_bodega, bodega, centro_ingreso,
    precio, nuevo_enstock, costounit, nuevo_saldo, nuevo_total, stock_ant,
    IdLocal: string;
  error: Boolean;
  IdUnidInventario, id_centroingreso: string;

begin

  FormatSettings.shortdateformat := 'yyyy-mm-dd';

  s := 'select id_articulo, id_bodega, sum(cantidad) as cant, id_centroingreso '
    + ' from detmovart_tmp group by id_articulo, id_bodega, id_centroingreso';
  PQueryADO(ModuloBD.qSS_Rebaje, s, 'o', '');
  if not ModuloBD.qSS_Rebaje.Eof then
  begin
    s := ' select diafiscal,id_local from conf_sistema';
    ModuloBD.qSS4.sql.clear;
    ModuloBD.qSS4.sql.add(s);
    ModuloBD.qSS4.open;
    dia_fiscal := ModuloBD.qSS4.FieldByName('diafiscal').asstring;

    // Nuevo estilo para obtener el ID_MOV. 23/12/2008
    // By Alex.

    FormatSettings.shortdateformat := 'yyyy-mm-dd';
    s := 'insert into movart (tipo,fecha,descripcion) values (' + '10,'
    // Rebaje Inventario ventas
      + '''' + dia_fiscal + ''',' + '''Rebaje Inventario ventas: ' +
      dia_fiscal + ''')';
    PQueryADO(ModuloBD.qSS4, s, 'e', 'Generando Movimiento en Movart');

    s := 'SELECT @@IDENTITY AS ultimo';
    PQueryADO(ModuloBD.qSS4, s, 'o', 'Generando Movimiento en Movart');
    n_id_mov := IntToStr(ModuloBD.qSS4.FieldByName('ultimo').asInteger);
    // ------------------------------------------------
  end
  else
  begin
    exit;
  end;

  error := False;
  while not ModuloBD.qSS_Rebaje.Eof do
  begin
    Application.ProcessMessages;

    Id_Articulo := ModuloBD.qSS_Rebaje.FieldByName('id_articulo').asstring;
    cant := ModuloBD.qSS_Rebaje.FieldByName('cant').asstring;
    id_bodega := ModuloBD.qSS_Rebaje.FieldByName('id_bodega').asstring;
    id_centroingreso := ModuloBD.qSS_Rebaje.FieldByName
      ('id_centroingreso').asstring;

    if StrToFloat(cant) <> 0 then
    begin
      // Unidad de Inventario
      s := 'select id_unid_inventario from conversion_unid where id_articulo=' +
        Id_Articulo;
      ModuloBD.qSS4.sql.clear;
      ModuloBD.qSS4.sql.add(s);
      ModuloBD.qSS4.open;
      IdUnidInventario := ModuloBD.qSS4.FieldByName
        ('id_unid_inventario').asstring;

      // bodega
      s := ' select nombre from bodega where id_bodega=' + id_bodega;
      ModuloBD.qSS4.sql.clear;
      ModuloBD.qSS4.sql.add(s);
      ModuloBD.qSS4.open;
      if not ModuloBD.qSS4.Eof then
        bodega := ModuloBD.qSS4.FieldByName('nombre').asstring
      else
        bodega := 'Rebaje';

      // Centro de Ingreso
      s := ' select nombre from centro_ingreso where id_centroingreso=' +
        id_centroingreso;
      ModuloBD.qSS4.sql.clear;
      ModuloBD.qSS4.sql.add(s);
      ModuloBD.qSS4.open;
      if not ModuloBD.qSS4.Eof then
        centro_ingreso := ModuloBD.qSS4.FieldByName('nombre').asstring
      else
        centro_ingreso := 'Rebaje';

      // enstock
      s := ' select top 1 preciounit,enstock,costounit from detmovart where id_articulo = '
        + Id_Articulo + ' order by id_detmovart desc';
      ModuloBD.qSS4.sql.clear;
      ModuloBD.qSS4.sql.add(s);
      ModuloBD.qSS4.open;
      if not ModuloBD.qSS4.Eof then
      begin
        precio := ModuloBD.qSS4.FieldByName('preciounit').asstring;
        nuevo_enstock := Format('%8.2f',
          [ModuloBD.qSS4.FieldByName('enstock').AsFloat +
          ModuloBD.qSS_Rebaje.FieldByName('cant').AsFloat]);
        // costounit:=ModuloBD.qSS4.fieldbyname('costounit').asstring;
        costounit := Format('%12.2f',
          [FnCostoActualArt(strtoint(Id_Articulo))]);
        if StrToFloat(precio) < 0 then
        begin
          s := 'select a.impuesto2, a.ultprecio, c.invxcompra ' +
            ' from articulo a, conversion_unid c ' + ' where a.id_articulo = ' +
            Id_Articulo + ' and a.id_articulo = c.id_articulo';
          PQueryADO(ModuloBD.qSS4, s, 'o', 'buscando ultprecio');
          precio := Format('%12.2f',
            [ModuloBD.qSS4.FieldByName('ultprecio').AsFloat /
            ModuloBD.qSS4.FieldByName('invxcompra').AsFloat]);

          // EL cpp --> precio NO PUEDE SER NEGATIVO, se actualiza
          s := 'update articulo set precio = ' +
            Format('%12.2f', [FnCostoActualArt(strtoint(Id_Articulo))]) +
            ' where id_articulo = ' + Id_Articulo;
          PQueryADO(ModuloBD.qSS4, s, 'e', 'Actualizando PRECIO en Rebajes');
        end;

      end
      else
      begin
        nuevo_enstock := Format('%8.2f',
          [ModuloBD.qSS_Rebaje.FieldByName('cant').AsFloat]);

        // Saco el precio y costounit de la tabla articulo. by Alex 03/12/2008
        s := 'select precio from articulo where id_articulo = ' + Id_Articulo;
        ModuloBD.qSS4.sql.clear;
        ModuloBD.qSS4.sql.add(s);
        ModuloBD.qSS4.open;
        if not ModuloBD.qSS4.Eof then
        begin
          costounit := ModuloBD.qSS4.FieldByName('precio').asstring;
          // linea original
          precio := costounit;
        end
        else
        begin
          costounit := '0';
          precio := costounit;
        end;
      end;

      // saldo
      s := ' select top 1 saldo from detmovart where id_articulo = ' +
        Id_Articulo + ' and id_bodega=' + id_bodega +
        ' order by id_detmovart desc';
      ModuloBD.qSS4.sql.clear;
      ModuloBD.qSS4.sql.add(s);
      ModuloBD.qSS4.open;
      if not ModuloBD.qSS4.Eof then
      begin
        nuevo_saldo := Format('%8.2f',
          [ModuloBD.qSS4.FieldByName('saldo').AsFloat +
          ModuloBD.qSS_Rebaje.FieldByName('cant').AsFloat]);
      end
      else
      begin
        nuevo_saldo := Format('%8.2f',
          [ModuloBD.qSS_Rebaje.FieldByName('cant').AsFloat]);
      end;

      nuevo_total := Format('%8.2f',
        [StrToFloat(nuevo_saldo) * StrToFloat(precio)]);
      stock_ant := Format('%8.2f',
        [ModuloBD.qSS4.FieldByName('saldo').AsFloat]);

      s := ' insert into detmovart (id_mov,id_tipo,nmov,id_articulo, preciounit, '
        + ' cant, enstock,id_bodorigen,id_boddestino,mov,saldo,debe,haber,total,'
        + ' costounitant,stockant,id_bodega,costounit,id_centroingreso,borigen,bdestino) values '
        + ' (' + n_id_mov + ',1,' + n_id_mov + ',' + Id_Articulo + ',''' +
        precio + ''',''' + Format('%8.2f', [StrToFloat(cant) * -1]) + ''',' +
        ' ''' + nuevo_enstock + ''',' + id_bodega + ',0,-1,''' + nuevo_saldo +
        ''',0,''' + Format('%8.2f', [StrToFloat(cant) * -1]) + ''',''' +
        nuevo_total + ''',' + ' ''' + costounit + ''',''' + stock_ant + ''',' +
        id_bodega + ',''' + costounit + ''',' + id_centroingreso + ',''' +
        bodega + ''',''' + centro_ingreso + ''')';
      ModuloBD.qSS4.sql.clear;
      ModuloBD.qSS4.sql.add(s);
      try
        ModuloBD.qSS4.ExecSQL;
      except
        error := True;
        Break;
      end;

      // Inserto en Rebaje ---> Los tipo 10: Rebaje X Ventas
      s := 'insert into rebaje (id_articulo, cantidad, fecha, tipo_rebaje,' +
        'id_unid_inventario, id_borigen,descripcion) values (' + Id_Articulo +
        ',' + Format('%8.2f', [StrToFloat(cant) * -1]) + ',' + '''' + dia_fiscal
        + ''',' + '10,' + IdUnidInventario + ',' + id_bodega + ',' +
        '''Rebaje X Ventas'')';
      ModuloBD.qSS4.sql.clear;
      ModuloBD.qSS4.sql.add(s);
      try
        ModuloBD.qSS4.ExecSQL;
      except
        error := True;
        Break;
      end;
      // ---------------------------------------------------

      // --------- Rebajando el stock bodega ------------------------------
      //RebajaStockBodega(Id_Articulo, id_bodega, StrToFloat(cant) * -1);
    end;
    ModuloBD.qSS_Rebaje.Next;
  end;

  if not error then
  begin
    {
      Se debe pasar a historico la tabla detmovart_tmp -> detmovart_tmphist
      04/03/2022
      by A.N.
    }
    s := 'select id_detmovart_tmp, id_mesa, id_producto, id_articulo, cantidad, id_bodega,'
      + 'fecha, convert(varchar,hora,8) as [hora], nombre_caja, id_pedido, id_centroingreso '
      + 'from detmovart_tmp order by id_detmovart_tmp';
    PQueryADO(ModuloBD.qSS_Rebaje, s, 'o', '');
    while not(ModuloBD.qSS_Rebaje.Eof) do
    begin
      s := 'insert into detmovart_tmphist (id_detmovart_tmp,id_mesa,id_producto,id_articulo,'
        + 'cantidad,id_bodega,fecha,hora,nombre_caja,id_pedido,id_centroingreso,costo) values ('
        + ModuloBD.qSS_Rebaje.FieldByName('id_detmovart_tmp').asstring + ',' +
        ModuloBD.qSS_Rebaje.FieldByName('id_mesa').asstring + ',' +
        ModuloBD.qSS_Rebaje.FieldByName('id_producto').asstring + ',' +
        ModuloBD.qSS_Rebaje.FieldByName('id_articulo').asstring + ',' +
        ModuloBD.qSS_Rebaje.FieldByName('cantidad').asstring + ',' +
        ModuloBD.qSS_Rebaje.FieldByName('id_bodega').asstring + ',' + '''' +
        ModuloBD.qSS_Rebaje.FieldByName('fecha').asstring + ''',' + '''' +
        ModuloBD.qSS_Rebaje.FieldByName('hora').asstring + ''',' + '''' +
        ModuloBD.qSS_Rebaje.FieldByName('nombre_caja').asstring + ''',' +
        IntToStr(ModuloBD.qSS_Rebaje.FieldByName('id_pedido').asInteger) + ',' +
        IntToStr(ModuloBD.qSS_Rebaje.FieldByName('id_centroingreso').asInteger)
        + ',' + FloatToStr
        (FnCostoActualArt(ModuloBD.qSS_Rebaje.FieldByName('id_articulo')
        .asInteger)) + ')';
      PQueryADO(ModuloBD.qSS4, s, 'e', '');

      ModuloBD.qSS_Rebaje.Next;
    end;

    s := 'delete from detmovart_tmp';
    ModuloBD.qSS4.sql.clear;
    ModuloBD.qSS4.sql.add(s);
    try
      ModuloBD.qSS4.ExecSQL;
    except
    end;
  end
  else
  begin
    StatusBar1.SimpleText :=
      UpperCase(
      'Problema al traspasar movimientos temporales. Comuniquese con soporte');
    sleep(4000);
  end;
end;

procedure TMainForm.dxNavBar1Item100Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmFiltroDocAnul')
    then Application.CreateForm(TFrmFiltroDocAnul, FrmFiltroDocAnul);

    if   not IsForm('TFrmRptDocAnul')
    then Application.CreateForm(TFrmRptDocAnul, FrmRptDocAnul);

    FrmFiltroDocAnul.ShowModal;

  finally

    FrmFiltroDocAnul.Free;
    FrmRptDocAnul.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item101Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmGuiaDesp')
    then Application.CreateForm(TFrmGuiaDesp, FrmGuiaDesp);

    if   not IsForm('TfrmRptGuiaDetalle')
    then Application.CreateForm(TfrmRptGuiaDetalle, frmRptGuiaDetalle);

    FrmGuiaDesp.ShowModal;

  finally

    FrmGuiaDesp.Free;
    frmRptGuiaDetalle.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item102Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmFiltroOrden')
    then Application.CreateForm(TFrmFiltroOrden, FrmFiltroOrden);

    if   not IsForm('TFrmRptOrdComp')
    then Application.CreateForm(TFrmRptOrdComp, FrmRptOrdComp);

    FrmFiltroOrden.ShowModal;

  finally

    FrmFiltroOrden.Free;
    FrmRptOrdComp.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item103Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRptnotaAjuste')
    then Application.CreateForm(TFrmRptnotaAjuste, FrmRptnotaAjuste);

    if   not IsForm('TFrmFiltronotasAjuste')
    then Application.CreateForm(TFrmFiltronotasAjuste, FrmFiltronotasAjuste);

    FrmFiltronotasAjuste.ShowModal;

  finally

    FrmRptnotaAjuste.Free;
    FrmFiltronotasAjuste.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item104Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRptnotaPedido')
    then Application.CreateForm(TFrmRptnotaPedido, FrmRptnotaPedido);

    if   not IsForm('TFrmFiltronotaPedido')
    then Application.CreateForm(TFrmFiltronotaPedido, FrmFiltronotaPedido);

    FrmFiltronotaPedido.ShowModal;

  finally

    FrmRptnotaPedido.Free;
    FrmFiltronotaPedido.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item10Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmRptvariacionCostoReceta')
    then Application.CreateForm(TFrmRptvariacionCostoReceta, FrmRptvariacionCostoReceta);

    if   not IsForm('TFrmFiltrovarCostoReceta')
    then Application.CreateForm(TFrmFiltrovarCostoReceta, FrmFiltrovarCostoReceta);

    FrmFiltrovarCostoReceta.ShowModal;

  finally

    FrmFiltrovarCostoReceta.Free;
    FrmRptvariacionCostoReceta.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item114Click(Sender: TObject);
var
  s: string;
begin

  // validar respuesta. 29/01/2025

   if MessageDlg('Se recalcularan las recetas. Esto puede tardar unos minutos. ¿Esta seguro de realizar este proceso?',
                 mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      Application.CreateForm(TFrmActualizandoRecetas, FrmActualizandoRecetas);

      s := 'select id_receta from receta order by id_receta';

      PQueryADO(ModuloBD.qSS1, s, 'o', '');

      FrmActualizandoRecetas.ProgressBar1.Position := 0;

      FrmActualizandoRecetas.ProgressBar1.Min := 0;

      FrmActualizandoRecetas.ProgressBar1.Max := ModuloBD.qSS1.RecordCount;

      FrmActualizandoRecetas.Show;

      while not(ModuloBD.qSS1.Eof) do begin

        ActualizarCostoReceta(ModuloBD.qSS1.FieldByName('id_receta').asstring);

        FrmActualizandoRecetas.ProgressBar1.StepBy(1);

        ModuloBD.qSS1.Next;

      end;

      FrmActualizandoRecetas.ProgressBar1.Position := 0;

      FrmActualizandoRecetas.Close;

      FrmActualizandoRecetas.release;

      // Creamos Form

      try

        if   not IsForm('TFrmRptArtxRec')
        then Application.CreateForm(TFrmRptArtxRec, FrmRptArtxRec);

        if   not IsForm('TFrmFiltroArtxRec')
        then Application.CreateForm(TFrmFiltroArtxRec, FrmFiltroArtxRec);

        FrmFiltroArtxRec.ShowModal;

      finally

        FrmRptArtxRec.Free;
        FrmFiltroArtxRec.Free;

      end;

   end;

end;

procedure TMainForm.dxNavBar1Item115Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmListaArt')
    then Application.CreateForm(TFrmListaArt, FrmListaArt);

    if   not IsForm('TFrmFiltroListaArt')
    then Application.CreateForm(TFrmFiltroListaArt, FrmFiltroListaArt);

    FrmFiltroListaArt.ShowModal;

  finally

    FrmListaArt.Free;
    FrmFiltroListaArt.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item116Click(Sender: TObject);
var

  s : string;

begin

   // 29/01/2025

   if MessageDlg('Se recalcularan las recetas. Esto puede tardar unos minutos. ¿Esta seguro de realizar este proceso?',
                 mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      Application.CreateForm(TFrmActualizandoRecetas, FrmActualizandoRecetas);

      s := 'select id_receta from receta order by id_receta';

      PQueryADO(ModuloBD.qSS1, s, 'o', '');

      FrmActualizandoRecetas.ProgressBar1.Position := 0;

      FrmActualizandoRecetas.ProgressBar1.Min := 0;

      FrmActualizandoRecetas.ProgressBar1.Max := ModuloBD.qSS1.RecordCount;

      FrmActualizandoRecetas.Show;

      while not(ModuloBD.qSS1.Eof) do begin

        ActualizarCostoReceta(ModuloBD.qSS1.FieldByName('id_receta').asstring);

        FrmActualizandoRecetas.ProgressBar1.StepBy(1);

        ModuloBD.qSS1.Next;

      end;

      FrmActualizandoRecetas.ProgressBar1.Position := 0;

      FrmActualizandoRecetas.Close;

      FrmActualizandoRecetas.release;

      // Creamos Form

      try

        if   not IsForm('TFrmRptRecetas')
        then Application.CreateForm(TFrmRptRecetas, FrmRptRecetas);

        if   not IsForm('TFrmFiltroRecetas')
        then Application.CreateForm(TFrmFiltroRecetas, FrmFiltroRecetas);

        FrmFiltroRecetas.ShowModal;

      finally

        FrmRptRecetas.Free;
        FrmFiltroRecetas.Free;

      end;


   end;

end;

procedure TMainForm.dxNavBar1Item11Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmFiltroCentroEntrega')
    then Application.CreateForm(TFrmFiltroCentroEntrega, FrmFiltroCentroEntrega);

    FrmFiltroCentroEntrega.ShowModal;

  finally

    FrmFiltroCentroEntrega.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item12Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmRptResumenCI')
    then Application.CreateForm(TFrmRptResumenCI, FrmRptResumenCI);

    if   not IsForm('TFrmFiltroResumenCI')
    then Application.CreateForm(TFrmFiltroResumenCI, FrmFiltroResumenCI);

    FrmFiltroResumenCI.ShowModal;

  finally

    FrmRptResumenCI.Free;
    FrmFiltroResumenCI.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item13Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRptDetMovart')
    then Application.CreateForm(TFrmRptDetMovart, FrmRptDetMovart);

    if   not IsForm('TFrmDetMovart')
    then Application.CreateForm(TFrmDetMovart, FrmDetMovart);

    FrmDetMovart.ShowModal;

  finally

    FrmRptDetMovart.Free;
    FrmDetMovart.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item14Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmVtaProductoMensual')
    then Application.CreateForm(TFrmVtaProductoMensual, FrmVtaProductoMensual);

    FrmVtaProductoMensual.ShowModal;

  finally

    FrmVtaProductoMensual.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item15Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmVentaPromedio')
    then Application.CreateForm(TFrmVentaPromedio, FrmVentaPromedio);

    if   not IsForm('TfrmReporteventapromedio')
    then Application.CreateForm(TfrmReporteventapromedio, frmReporteventapromedio);

    FrmVentaPromedio.ShowModal;

  finally

    FrmVentaPromedio.Free;
    frmReporteventapromedio.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item16Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRebajeProduccion')
    then Application.CreateForm(TFrmRebajeProduccion, FrmRebajeProduccion);

    if   not IsForm('TFrmFiltroRebajeProduccion')
    then Application.CreateForm(TFrmFiltroRebajeProduccion, FrmFiltroRebajeProduccion);

    FrmFiltroRebajeProduccion.ShowModal;

  finally

    FrmRebajeProduccion.Free;
    FrmFiltroRebajeProduccion.Free;

  end;
end;

procedure TMainForm.dxNavBar1Item17Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmRptRankingProd')
    then Application.CreateForm(TFrmRptRankingProd, FrmRptRankingProd);

    if   not IsForm('TFrmFiltroRankingProd')
    then Application.CreateForm(TFrmFiltroRankingProd, FrmFiltroRankingProd);

    FrmFiltroRankingProd.ShowModal;

  finally

    FrmRptRankingProd.Free;
    FrmFiltroRankingProd.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item18Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TfrmReporteComprasVentas')
    then Application.CreateForm(TfrmReporteComprasVentas, FrmReporteComprasVentas);

    FrmReporteComprasVentas.ShowModal;

  finally

    FrmReporteComprasVentas.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item19Click(Sender: TObject);
var
  s, URL: string;
begin

  s := 'select url_api_funcionarios_pdv from conf_sistema';

  PQueryADO(ModuloBD.qSS1, s, 'o', '');

  URL := ModuloBD.qSS1.FieldByName('url_api_funcionarios_pdv').asstring;
  URL := URL + '/CuentaCorriente/reporteVentas';

  if   Application.MessageBox('¿Esta seguro de abrir este reporte?', 'CONFIRME', mb_YesNO) = IDYES
  then ShellExecute(Handle, 'open', PWideChar(URL), nil, nil, SW_SHOWMAXIMIZED);

end;

procedure TMainForm.dxNavBar1Item1Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TfrmRepConsumo')
    then Application.CreateForm(TfrmRepConsumo, FrmRepConsumo);

    if   not IsForm('TFrmFiltroRptConsumoDirecto')
    then Application.CreateForm(TFrmFiltroRptConsumoDirecto, FrmFiltroRptConsumoDirecto);

    FrmFiltroRptConsumoDirecto.ShowModal;

  finally

    FrmRepConsumo.Free;
    FrmFiltroRptConsumoDirecto.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item20Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmFiltroVtaOp')
    then Application.CreateForm(TFrmFiltroVtaOp, FrmFiltroVtaOp);

    if   not IsForm('TFrmRptVtaOperador')
    then Application.CreateForm(TFrmRptVtaOperador, FrmRptVtaOperador);

    FrmFiltroVtaOp.ShowModal;

  finally

    FrmFiltroVtaOp.Free;
    FrmRptVtaOperador.Free;

  end;
end;

procedure TMainForm.dxNavBar1Item21Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmFiltroVentaXReceta')
    then Application.CreateForm(TFrmFiltroVentaXReceta, FrmFiltroVentaXReceta);

    if   not IsForm('TRptRebajeXVenta')
    then Application.CreateForm(TRptRebajeXVenta, RptRebajeXVenta);

    FrmFiltroVentaXReceta.ShowModal;

  finally

    FrmFiltroVentaXReceta.Free;
    RptRebajeXVenta.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item23Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmFiltroVtaCIngreso')
    then Application.CreateForm(TFrmFiltroVtaCIngreso, FrmFiltroVtaCIngreso);

    if   not IsForm('TFrmRptVtaCIngreso')
    then Application.CreateForm(TFrmRptVtaCIngreso, FrmRptVtaCIngreso);

    if   not IsForm('TFrmRptCostoCIngreso')
    then Application.CreateForm(TFrmRptCostoCIngreso, FrmRptCostoCIngreso);

    FrmFiltroVtaCIngreso.ShowModal;

  finally

    FrmFiltroVtaCIngreso.Free;
    FrmRptVtaCIngreso.Free;
    FrmRptCostoCIngreso.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item25Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmFiltroVtaHorario')
    then Application.CreateForm(TFrmFiltroVtaHorario, FrmFiltroVtaHorario);

    FrmFiltroVtaHorario.ShowModal;

  finally

    FrmFiltroVtaHorario.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item27Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmFiltroGrupoMay')
    then Application.CreateForm(TFrmFiltroGrupoMay, FrmFiltroGrupoMay);

    if   not IsForm('TFrmGraficoVtaMay')
    then Application.CreateForm(TFrmGraficoVtaMay, FrmGraficoVtaMay);

    if   not IsForm('TFrmRptVtaGrupo')
    then Application.CreateForm(TFrmRptVtaGrupo, FrmRptVtaGrupo);

    FrmFiltroGrupoMay.ShowModal;

  finally

    FrmFiltroGrupoMay.Free;
    FrmGraficoVtaMay.Free;
    FrmRptVtaGrupo.Free;

  end;
end;

procedure TMainForm.dxNavBar1Item2Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmRptCDiariaHist')
    then Application.CreateForm(TFrmRptCDiariaHist, FrmRptCDiariaHist);

    FrmRptCDiariaHist.ShowModal;

  finally

    FrmRptCDiariaHist.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item32Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRptRptDifCP')
    then Application.CreateForm(TFrmRptRptDifCP, FrmRptRptDifCP);

    if   not IsForm('TFrmFiltroRptDifCP')
    then Application.CreateForm(TFrmFiltroRptDifCP, FrmFiltroRptDifCP);

    FrmFiltroRptDifCP.ShowModal;

  finally

    FrmRptRptDifCP.Free;
    FrmFiltroRptDifCP.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item34Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRptTotalTransfer')
    then Application.CreateForm(TFrmRptTotalTransfer, FrmRptTotalTransfer);

    if   not IsForm('TFrmFiltroTotalesTrans')
    then Application.CreateForm(TFrmFiltroTotalesTrans, FrmFiltroTotalesTrans);

    FrmFiltroTotalesTrans.ShowModal;

  finally

    FrmRptTotalTransfer.Free;
    FrmFiltroTotalesTrans.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item35Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRptKardex')
    then Application.CreateForm(TFrmRptKardex, FrmRptKardex);

    if   not IsForm('TFrmFiltroKardex')
    then Application.CreateForm(TFrmFiltroKardex, FrmFiltroKardex);

    FrmFiltroKardex.ShowModal;

  finally

    FrmRptKardex.Free;
    FrmFiltroKardex.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item36Click(Sender: TObject);
var
  s: string;
  Texto, Cajas, Id_Operador: string;
  CajasAbiertas, TiroMensaje, FilaEfectivo: Boolean;
  DescripcionProducto, IdPeriodo, IdFamilia: string;
  IdTurno, NumeroDia: integer;
  PrecioUnitNeto: real;
  IdCentroIngreso, PagoPrepago, DiaFiscalSTR: string;
  DiaFiscalDT, FechaSistema: TDateTime;
  VueltoEfectivo, MontoMonedaExt: string;
  IdCliente, tdocto, NombreCaja: string;
  ECommerce: integer;
  Fila: TstringList;
  MaxFila, i: integer;
  MontoSistema, MontoCaja: real;
  ArregloTurno: Array [0 .. 20] of TurnosXCaja;
  IdxTurno: integer;
begin
  FormatSettings.shortdateformat := 'yyyy-mm-dd';
  s := 'select diafiscal from conf_sistema';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  DiaFiscalSTR := ModuloBD.qSS.FieldByName('diafiscal').asstring;
  DiaFiscalDT := ModuloBD.qSS.FieldByName('diafiscal').AsDateTime;

  for i := 0 to 20 do
  begin
    ArregloTurno[i].nombre_caja := '';
    ArregloTurno[i].id_turno := 0;
  end;

  for i := 1 to GrillaCajas.RowCount - 1 do
    GrillaCajas.Rows[i].clear;

  GrillaCajas.RowCount := 2;

  s := 'select id_tipodocto,SUBstring(DOCUMENTO,8,50) as NOMBRE ' +
    'from tipo_docto where upper(documento) LIKE ''BOLETA%'' order by nombre';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  MaxFila := 1;
  while not(ModuloBD.qSS.Eof) do
  begin
    Fila := TstringList.Create;
    with Fila do
    begin
      add(ModuloBD.qSS.FieldByName('id_tipodocto').asstring);
      add(ModuloBD.qSS.FieldByName('nombre').asstring);
    end;
    GrillaCajas.Rows[MaxFila] := Fila;
    GrillaCajas.RowCount := GrillaCajas.RowCount + 1;

    Fila.Free;
    MaxFila := MaxFila + 1;

    ModuloBD.qSS.Next;
  end;

  s := 'select count(id_mesa) as cuantos from mesa where cerrada is NULL';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  if ModuloBD.qSS.FieldByName('cuantos').asInteger >= 1 then
  begin
    ShowMessage('Aun existen mesas abiertas.');
    // Button94.Enabled := True;
    exit;
  end;

  CajasAbiertas := False;
  s := 'select distinct(nombre_caja) as nombre from mesa';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  Cajas := '';
  while not(ModuloBD.qSS.Eof) do
  begin
    Cajas := Cajas + '* ' + UpperCase(ModuloBD.qSS.FieldByName('nombre')
      .asstring) + chr(13);

    ModuloBD.qSS.Next;
  end;
  if Cajas <> '' then
  begin
    Texto := 'Aun existen cajas que no han cerrado:' + chr(13) + Cajas;

    if MessageDlg(Texto + '¿Desea realizar cierre fiscal de estas cajas?',
      mtConfirmation, [mbYes, mbNo], 0) = mrNo then
    begin
      // Button94.Enabled := True;
      exit;
    end;
    CajasAbiertas := True;
  end;

  {
    Validación tablas limpias
    23/12/2019
    by A.N.
  }
  if not(CajasAbiertas) then
  begin
    s := 'select count(id_pedido) as cuantos from pedido';
    PQueryADO(ModuloBD.qSS, s, 'o', '');
    if ModuloBD.qSS.FieldByName('cuantos').asInteger = 0 then
      TiroMensaje := True
    else
      TiroMensaje := False;

    s := 'select count(id) as cuantos from fpago_mesa';
    PQueryADO(ModuloBD.qSS, s, 'o', '');
    if ModuloBD.qSS.FieldByName('cuantos').asInteger = 0 then
      TiroMensaje := True
    else
      TiroMensaje := False;

    if TiroMensaje then
    begin

      Application.CreateForm(tFrmRptFPago, FrmRptFPago);

      FrmRptFPago.Fecha.Caption := 'Dia Reporte:' + DiaFiscalSTR;

      ModuloBD.SS_rpt.open;

      DATOS_HISTORICOS := True;

      PreparaConsultaCierrehist(DiaFiscalDT, 0, '', False, 0);

      { ESTA FUNCION AUN NO SE MIGRA - TODO }

      // Button94.Enabled := True;

      exit;

    end;

  end;

  StatusBar1.SimpleText :=
    'REALIZANDO EL CIERRE DIA FISCAL....................... ESPERE.';

  // Obtengo el ID_OPERADOR
  s := 'select id_operador from operador where login=''' +
    MainForm.login + '''';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  Id_Operador := ModuloBD.qSS.FieldByName('id_operador').asstring;

  if GetIP(Host, IP, Err) then
    IP := IP
  else
    IP := '';

  s := 'insert into operador_transaccion (id_operador,login,id_tipo_registro,' +
    'fecha,observacion,hora,numero_ip) values (' + Id_Operador + ',' + '''' +
    MainForm.login + ''',' + '73,' { TIPO REGISTRO: CIERRE DIA FISCAL }
    + '''' + DiaFiscalSTR + ''',' + '''El operador ' + MainForm.login +
    ' ha intentado hacer un cierre dia fiscal desde el PC: ' + COMPUTERNAME +
    ''',' + '''' + TimeToStr(time) + ''',' + '''' + IP + ''')';
  PQueryADO(ModuloBD.qSS, s, 'e', '');

  s := 'insert into log_cierre (id_operador,fecha,hora_inicio,tipo_cierre,caja) VALUES ('
    + Id_Operador + ',' + '''' + DiaFiscalSTR + ''',' + '''' + TimeToStr(time) +
    ''',' + '''CIERRE DIA FISCAL'',' + '''' + COMPUTERNAME + ''')';
  PQueryADO(ModuloBD.qSS, s, 'e', '');

  s := 'SELECT @@IDENTITY AS ultimo';
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  Txt_IdCierreDiaFiscal.Text := IntToStr(ModuloBD.qSS3.FieldByName('ultimo')
    .asInteger);

  s := 'update conf_sistema set cierrediafiscal=''' + DiaFiscalSTR + '''';
  PQueryADO(ModuloBD.qSS, s, 'e', '');

  {
    Se mueven a historicas todas las transacciones que han quedado en las tablas de ventas diarias.
    18/12/2019
    by A.N.
  }
  if not(CajasAbiertas) then
  begin
    { Tabla: Pedido }
    TraspasaPedidoAVentaHist(DiaFiscalSTR, DiaFiscalDT);

    { Tabla FPago_Mesa }
    TraspasaFpagoAFpagoMesaHist(DiaFiscalSTR);
  end
  else
  begin
    {
      Proceso de cierre de las cajas que estan pendientes por cerrar
      23/12/2019
      by A.N.
    }
    {
      Tabla:mesa

      modificado para actualizar campo CIERRE_FISCAL
      27/05/2020
    }
    s := 'update mesa set cierre_fiscal=1';
    PQueryADO(ModuloBD.qSS2, s, 'e', '');

    s := 'update pedido set cierre_fiscal=1';
    PQueryADO(ModuloBD.qSS2, s, 'e', '');

    s := 'update fpago_mesa set cierre_fiscal=1';
    PQueryADO(ModuloBD.qSS2, s, 'e', '');

  end;

  {
    Traspaso a historicas tablas no habituales:
    cambio_producto --> cambio_productohist
    pedido_menu_especial --> venta_menuespecial_hist
    control_propinas --> control_propinas_hist
    descuentos_nc_docto_electronico --> descuentos_nc_docto_electronico_hist
    descto_x_producto --> descto_x_productohist
    venta_docto_electronico --> venta_docto_electronico_hist

    26/12/2019
    by A.N.
  }
  s := 'select id,id_mesa,id_menuespecial,id_producto_entra,id_producto_sale,' +
    'precio_producto_entra,precio_producto_sale,estado from cambio_producto';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  while not(ModuloBD.qSS.Eof) do
  begin
    s := 'insert into cambio_productohist (id,id_mesa,id_menuespecial,id_producto_entra,'
      + 'id_producto_sale,precio_producto_entra,precio_producto_sale,fecha) values ('
      + ModuloBD.qSS.FieldByName('id').asstring + ',' + ModuloBD.qSS.FieldByName
      ('id_mesa').asstring + ',' + ModuloBD.qSS.FieldByName('id_menuespecial')
      .asstring + ',' + ModuloBD.qSS.FieldByName('id_producto_entra').asstring +
      ',' + ModuloBD.qSS.FieldByName('id_producto_sale').asstring + ',' +
      ModuloBD.qSS.FieldByName('precio_producto_entra').asstring + ',' +
      ModuloBD.qSS.FieldByName('precio_producto_sale').asstring + ',' + '''' +
      DiaFiscalSTR + ''')';
    PQueryADO(ModuloBD.qSS2, s, 'e', '');

    ModuloBD.qSS.Next;
  end;
  s := 'delete from cambio_producto';
  PQueryADO(ModuloBD.qSS, s, 'e', '');

  s := 'select id_pedido_me,id_mesa,id_operador,id_menuespecial,preciounit,' +
    'cantidad,hora,id_centroingreso,nsilla,estado from pedido_menu_especial';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  while not(ModuloBD.qSS.Eof) do
  begin
    s := 'insert into venta_menuespecial_hist (id_pedido_me,id_mesa,id_operador,id_menuespecial,'
      + 'preciounit,cantidad,hora,fecha,id_centroingreso,nsilla,estado) values ('
      + ModuloBD.qSS.FieldByName('id_pedido_me').asstring + ',' +
      ModuloBD.qSS.FieldByName('id_mesa').asstring + ',' +
      ModuloBD.qSS.FieldByName('id_operador').asstring + ',' +
      ModuloBD.qSS.FieldByName('id_menuespecial').asstring + ',' +
      ModuloBD.qSS.FieldByName('preciounit').asstring + ',' +
      ModuloBD.qSS.FieldByName('cantidad').asstring + ',' + '''' +
      ModuloBD.qSS.FieldByName('hora').asstring + ''',' + '''' + DiaFiscalSTR +
      ''',' + ModuloBD.qSS.FieldByName('id_centroingreso').asstring + ',' +
      ModuloBD.qSS.FieldByName('nsilla').asstring + ',' + '''' +
      ModuloBD.qSS.FieldByName('estado').asstring + ''')';
    PQueryADO(ModuloBD.qSS2, s, 'e', '');

    ModuloBD.qSS.Next;
  end;
  s := 'delete from pedido_menu_especial';
  PQueryADO(ModuloBD.qSS, s, 'e', '');

  s := 'select id_controlpropina,id_mesa,id_operador,monto_propina,caja,id_turno,'
    + 'prop_pag from control_propinas';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  while not(ModuloBD.qSS.Eof) do
  begin
    {
      Se debe obtener el id_turno, de la tabla fpago_mesahist por el id_mesa
      26/12/2019

      se modifica por el tratamiento de historicos
      27/05/2020
    }
    // s:='select id_turno from fpago_mesahist where id_mesa='+ModuloBD.qSS.FieldByName('id_mesa').Asstring;
    s := 'select id_turno from turno where fecha=''' + DiaFiscalSTR +
      ''' and upper(caja)=''BOLETA-' +
      UpperCase(ModuloBD.qSS.FieldByName('caja').asstring) + ''' ' +
      ' and termino is NULL';
    PQueryADO(ModuloBD.qSS2, s, 'o', '');
    IdTurno := ModuloBD.qSS2.FieldByName('id_turno').asInteger;

    s := 'insert into control_propinas_hist (id_controlpropinahist,id_mesa,id_operador,'
      + 'monto_propina,fecha,caja,id_turno,prop_pag) values (' +
      ModuloBD.qSS.FieldByName('id_controlpropina').asstring + ',' +
      ModuloBD.qSS.FieldByName('id_mesa').asstring + ',' +
      ModuloBD.qSS.FieldByName('id_operador').asstring + ',' +
      ModuloBD.qSS.FieldByName('monto_propina').asstring + ',' + '''' +
      DiaFiscalSTR + ''',' + '''' + ModuloBD.qSS.FieldByName('caja').asstring +
      ''',' + IntToStr(IdTurno) + ',' + ModuloBD.qSS.FieldByName('prop_pag')
      .asstring + ')';
    PQueryADO(ModuloBD.qSS2, s, 'e', '');

    ModuloBD.qSS.Next;
  end;
  s := 'delete from control_propinas';
  PQueryADO(ModuloBD.qSS, s, 'e', '');

  s := 'select id_desctonc,id_mesa,monto,total_x_vuelta,vuelta,numero_folio ' +
    'from descuentos_nc_docto_electronico';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  while not(ModuloBD.qSS.Eof) do
  begin
    s := 'insert into descuentos_nc_docto_electronico_hist (id_desctonc,id_mesa,'
      + 'monto,total_x_vuelta,vuelta,numero_folio,fecha) values (' +
      ModuloBD.qSS.FieldByName('id_desctonc').asstring + ',' +
      ModuloBD.qSS.FieldByName('id_mesa').asstring + ',' +
      ModuloBD.qSS.FieldByName('monto').asstring + ',' +
      ModuloBD.qSS.FieldByName('total_x_vuelta').asstring + ',' +
      ModuloBD.qSS.FieldByName('vuelta').asstring + ',' +
      ModuloBD.qSS.FieldByName('numero_folio').asstring + ',' + '''' +
      DiaFiscalSTR + ''')';
    PQueryADO(ModuloBD.qSS2, s, 'e', '');

    ModuloBD.qSS.Next;
  end;
  s := 'delete from descuentos_nc_docto_electronico';
  PQueryADO(ModuloBD.qSS, s, 'e', '');

  s := 'select id_desctoproducto,id_mesa,id_producto,monto_descto,fecha,hora,' +
    'id_operador,id_pedido,ventadirecta from descto_x_producto';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  while not(ModuloBD.qSS.Eof) do
  begin
    s := 'insert into descto_x_productohist (id_desctoproducto,id_mesa,id_producto,'
      + 'monto_descto,fecha,hora,id_operador,id_pedido,ventadirecta) values (' +
      ModuloBD.qSS.FieldByName('id_desctoproducto').asstring + ',' +
      ModuloBD.qSS.FieldByName('id_mesa').asstring + ',' +
      ModuloBD.qSS.FieldByName('id_producto').asstring + ',' +
      ModuloBD.qSS.FieldByName('monto_descto').asstring + ',' + '''' +
      ModuloBD.qSS.FieldByName('fecha').asstring + ''',' + '''' +
      ModuloBD.qSS.FieldByName('hora').asstring + ''',' +
      ModuloBD.qSS.FieldByName('id_operador').asstring + ',' +
      ModuloBD.qSS.FieldByName('id_pedido').asstring + ',' +
      ModuloBD.qSS.FieldByName('ventadirecta').asstring + ')';
    PQueryADO(ModuloBD.qSS2, s, 'e', '');

    ModuloBD.qSS.Next;
  end;
  s := 'delete from descto_x_producto';
  PQueryADO(ModuloBD.qSS, s, 'e', '');

  s := 'select id_producto,preciounit,cantidad,descripcion,vuelta,id_mesa ' +
    'from venta_docto_electronico';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  while not(ModuloBD.qSS.Eof) do
  begin
    s := 'insert into venta_docto_electronico_hist (id_producto,preciounit,cantidad,'
      + 'descripcion,vuelta,id_mesa,fecha) values (' + ModuloBD.qSS.FieldByName
      ('id_producto').asstring + ',' + ModuloBD.qSS.FieldByName('preciounit')
      .asstring + ',' + ModuloBD.qSS.FieldByName('cantidad').asstring + ',' +
      '''' + ModuloBD.qSS.FieldByName('descripcion').asstring + ''',' +
      ModuloBD.qSS.FieldByName('vuelta').asstring + ',' +
      ModuloBD.qSS.FieldByName('id_mesa').asstring + ',' + '''' +
      DiaFiscalSTR + ''')';
    PQueryADO(ModuloBD.qSS2, s, 'e', '');

    ModuloBD.qSS.Next;
  end;
  s := 'delete from venta_docto_electronico';
  PQueryADO(ModuloBD.qSS, s, 'e', '');

  {
    Genera CIERRE CAJA Parametro 30
    26/12/2019
    by A.N.
  }
  s := 'select id_turno, SUBstring(caja,8,50) as caja from turno where termino is NULL';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  IdxTurno := 0;
  while not(ModuloBD.qSS.Eof) do
  begin
    ArregloTurno[IdxTurno].nombre_caja :=
      UpperCase(ModuloBD.qSS.FieldByName('caja').asstring);
    ArregloTurno[IdxTurno].id_turno := IdTurno;

    IdxTurno := IdxTurno + 1;
    ModuloBD.qSS.Next;
  end;

  if ARQUEO_CAJA then
  begin
    for i := 1 to GrillaArqueo.RowCount - 1 do
      GrillaArqueo.Rows[i].clear;

    GrillaArqueo.RowCount := 2;

    s := 'select id_turno, SUBstring(caja,8,50) as caja from turno where termino is NULL';
    PQueryADO(ModuloBD.qSS, s, 'o', '');
    FilaEfectivo := True;
    NombreCaja := UpperCase(ModuloBD.qSS.FieldByName('caja').asstring);

    MaxFila := 1;
    while not(ModuloBD.qSS.Eof) do
    begin
      IdTurno := ModuloBD.qSS.FieldByName('id_turno').asInteger;
      if NombreCaja <> UpperCase(ModuloBD.qSS.FieldByName('caja').asstring) then
      begin
        FilaEfectivo := True;
        NombreCaja := UpperCase(ModuloBD.qSS.FieldByName('caja').asstring);
      end;

      if FilaEfectivo then
      begin
        {
          se modifica la ModuloBD.SS_Query por tratamiento de historicos
          27/05/2020
          by A.N.
        }
        s := 'select sum(monto) as montosistema from fpago_mesa ' +
          'where id_tipopago>=1000 and id_tipopago<=1999 ' +
          'and upper(nombre_caja)=''' + NombreCaja + ''' ' +
          'and cierre_fiscal=1';
        PQueryADO(ModuloBD.qSS2, s, 'o', '');
        MontoSistema := ModuloBD.qSS2.FieldByName('montosistema').AsFloat;
        MontoCaja := MontoSistema;

        Fila := TstringList.Create;
        with Fila do
        begin
          add('1000');
          add(FloatToStr(MontoSistema));
          add(FloatToStr(MontoCaja));
          add(NombreCaja);
          add(IntToStr(IdTurno));
        end;
        GrillaArqueo.Rows[MaxFila] := Fila;
        GrillaArqueo.RowCount := GrillaArqueo.RowCount + 1;

        Fila.Free;
        MaxFila := MaxFila + 1;
        FilaEfectivo := False;
      end;

      s := 'select id_tipopago from tipo_pago ' +
        ' where id_tipopago >= 2000 and id_tipopago <= 5999 order by id_tipopago';
      PQueryADO(ModuloBD.qSS2, s, 'o', '');
      while not(ModuloBD.qSS2.Eof) do
      begin
        {
          se modifica la ModuloBD.SS_Query por tratamiento de historicos
          27/05/2020
          by A.N.
        }
        s := 'select sum(monto) as montosistema from fpago_mesa ' +
          'where id_tipopago=' + ModuloBD.qSS2.FieldByName('id_tipopago')
          .asstring + ' and upper(nombre_caja)=''' + NombreCaja +
          ''' and cierre_fiscal=1 ';
        PQueryADO(ModuloBD.qSS3, s, 'o', '');
        MontoSistema := ModuloBD.qSS3.FieldByName('montosistema').AsFloat;
        MontoCaja := MontoSistema;

        Fila := TstringList.Create;
        with Fila do
        begin
          add(ModuloBD.qSS2.FieldByName('id_tipopago').asstring);
          add(FloatToStr(MontoSistema));
          add(FloatToStr(MontoCaja));
          add(NombreCaja);
          add(IntToStr(IdTurno));
        end;
        GrillaArqueo.Rows[MaxFila] := Fila;
        GrillaArqueo.RowCount := GrillaArqueo.RowCount + 1;

        Fila.Free;
        MaxFila := MaxFila + 1;

        ModuloBD.qSS2.Next;
      end;

      ModuloBD.qSS.Next;
    end;
    {
      Aqui se graban los datos de la GrillaArqueo
    }
    for i := 1 to GrillaArqueo.RowCount - 1 do
      if GrillaArqueo.Rows[i].strings[0] <> '' then
      begin
        s := 'insert into cierre_caja (fecha,id_turno,id_operador,id_tipopago,'
          + 'montocaja,montosistema,diferencia,nombre_caja) values(' + '''' +
          DiaFiscalSTR + ''',' + GrillaArqueo.Rows[i].strings[4] + ',' +
          Id_Operador + ',' + GrillaArqueo.Rows[i].strings[0] + ',' +
          GrillaArqueo.Rows[i].strings[1] + ',' + GrillaArqueo.Rows[i].strings
          [2] + ',' + '0,' + '''' + GrillaArqueo.Rows[i].strings[3] + ''')';
        PQueryADO(ModuloBD.qSS, s, 'e', '');
      end;
  end;

  {
    Se cierran las horas de los turnos que estan abiertos
    26/12/2019
    by A.N.
  }
  s := 'update turno set termino=''' + TimeToStr(time) +
    ''', subida_cloud=0 where fecha=''' + DiaFiscalSTR + '''';
  PQueryADO(ModuloBD.qSS, s, 'e', '');

  {
    Manda orden de Z Fiscal
  }
  for i := 1 to GrillaCajas.RowCount - 1 do
    if GrillaCajas.Rows[i].strings[0] <> '' then
    begin
      s := 'select tipo,com_fiscal from tipo_docto where id_tipodocto=' +
        GrillaCajas.Rows[i].strings[0];
      PQueryADO(ModuloBD.qSS, s, 'o', '');
      if (ModuloBD.qSS.FieldByName('tipo').asInteger > 0) and
        (ModuloBD.qSS.FieldByName('com_fiscal').asstring <> '') then
      begin
        s := 'update tipo_docto set tipo_cierrefiscal=''Z'' where id_tipodocto='
          + GrillaCajas.Rows[i].strings[0];
        PQueryADO(ModuloBD.qSS, s, 'e', '');
      end;
    end;

  {
    Rebajes de inventario
    27/12/2019
    by A.N.
  }
  DetmovartTmp_a_Detmovart;

  Application.CreateForm(tFrmRptFPago, FrmRptFPago);

  FrmRptFPago.Fecha.Caption := 'Dia Reporte:' + DiaFiscalSTR;
  DATOS_HISTORICOS := False;
  PreparaConsultaCierrehist(DiaFiscalDT, 0, '', False, 0);

  {
    Aqui mover a historicos si corresponde
    27/05/2020
    by A.N.
  }
  if TRASPASO_HISTORICOS then
  begin
    s := 'select id_mesa, creador, convert(varchar,abierta,8) as [abierta], convert(varchar,cerrada,8) as [cerrada], numero, '
      + 'invitados, consumo, descuento, propina, tipo_docto, ndoc, estado, id_cliente, id_tipoventa, tdocto, id_centroingreso, '
      + 'ctaimpresa, usuariomesa, fecha_sistema, nombre_caja, mesaunida, ESTADO2, id_direccion, id_mesadesbloq, numero_mesa_original, '
      + 'subida_cloud, ecommerce, cingreso_pos, cierre_fiscal, numero_ninos, numero_folio, id_funcionario, rut_patrocinado '
      + 'from mesa where cierre_fiscal=1';
    PQueryADO(ModuloBD.qSS, s, 'o', '');
    while not(ModuloBD.qSS.Eof) do
    begin
      if (ModuloBD.qSS.FieldByName('id_cliente').asstring <> '') then
        IdCliente := ModuloBD.qSS.FieldByName('id_cliente').asstring
      else
        IdCliente := '0';

      tdocto := ModuloBD.qSS.FieldByName('tDocto').asstring;
      if tdocto = '' then
        tdocto := '0';

      IdCentroIngreso := ModuloBD.qSS.FieldByName('id_centroIngreso').asstring;
      if IdCentroIngreso = '' then
        IdCentroIngreso := '1';

      if ModuloBD.qSS.FieldByName('ecommerce').asstring = '' then
        ECommerce := 0
      else
        ECommerce := ModuloBD.qSS.FieldByName('ecommerce').asInteger;

      {
        Busco el turno, por el campo tipo_docto
        23/12/2019
        by A.N.
      }
      for i := 0 to 20 do
        if UpperCase(ArregloTurno[i].nombre_caja)
          = UpperCase(ModuloBD.qSS.FieldByName('nombre_caja').asstring) then
        begin
          IdTurno := ArregloTurno[i].id_turno;
          Break;
        end;

      FechaSistema := ModuloBD.qSS.FieldByName('fecha_sistema').AsDateTime;

      s := 'insert into MesaHist (id_mesa,Creador,Abierta,Cerrada,Numero,Invitados,Consumo,'
        + 'Descuento,Propina,Tipo_Docto,tDocto,Ndoc,Fecha,fecha_sistema,id_centroIngreso,'
        + 'id_turno,id_cliente,nombre_caja,ecommerce,subida_cloud,id_tipoventa,'
        + 'numero_ninos,numero_folio,id_funcionario,rut_patrocinado) ' +
        ' values (' + ModuloBD.qSS.FieldByName('id_mesa').asstring + ',' +
        ModuloBD.qSS.FieldByName('creador').asstring + ',' + '''' +
        ModuloBD.qSS.FieldByName('Abierta').asstring + ''',' + '''' +
        ModuloBD.qSS.FieldByName('Cerrada').asstring + ''',' +
        ModuloBD.qSS.FieldByName('Numero').asstring + ',' +
        ModuloBD.qSS.FieldByName('Invitados').asstring + ',' +
        ModuloBD.qSS.FieldByName('Consumo').asstring + ',' +
        ModuloBD.qSS.FieldByName('Descuento').asstring + ',' +
        ModuloBD.qSS.FieldByName('propina').asstring + ',' + '''' +
        ModuloBD.qSS.FieldByName('Tipo_Docto').asstring + ''',' + tdocto + ',' +
        '''' + ModuloBD.qSS.FieldByName('NDoc').asstring + ''',' + '''' +
        DiaFiscalSTR + ''',' + '''' + FormatDateTime('yyyy-mm-dd', FechaSistema)
        + ''',' + IdCentroIngreso + ',' + IntToStr(IdTurno) + ',' + IdCliente +
        ',' + '''' + ModuloBD.qSS.FieldByName('nombre_caja').asstring + ''',' +
        IntToStr(ECommerce) + ',' +
        IntToStr(ModuloBD.qSS.FieldByName('subida_cloud').asInteger) + ',' +
        IntToStr(ModuloBD.qSS.FieldByName('id_tipoventa').asInteger) + ',' +
        IntToStr(ModuloBD.qSS.FieldByName('id_tipoventa').asInteger) + ',' +
        IntToStr(ModuloBD.qSS.FieldByName('numero_ninos').asInteger) + ',' +
        IntToStr(ModuloBD.qSS.FieldByName('numero_folio').asInteger) + ',' +
        '''' + ModuloBD.qSS.FieldByName('id_funcionario').asstring + ''',' +
        '''' + ModuloBD.qSS.FieldByName('rut_patrocinado').asstring + ''')';
      PQueryADO(ModuloBD.qSS2, s, 'e', '');

      ModuloBD.qSS.Next;
    end;
    s := 'delete from mesa';
    PQueryADO(ModuloBD.qSS2, s, 'e', '');

    {
      Tabla:Pedido
    }
    TraspasaPedidoAVentaHist(DiaFiscalSTR, DiaFiscalDT);

    {
      Tabla:FPago_Mesa
    }
    TraspasaFpagoAFpagoMesaHist(DiaFiscalSTR);

  end
  else
  begin
    s := 'delete from mesa where cierre_fiscal=1';
    PQueryADO(ModuloBD.qSS, s, 'e', '');

    s := 'delete from pedido where cierre_fiscal=1';
    PQueryADO(ModuloBD.qSS, s, 'e', '');

    s := 'delete from fpago_mesa where cierre_fiscal=1';
    PQueryADO(ModuloBD.qSS, s, 'e', '');
  end;

  {
    Se finaliza el proceso de cierre dia fiscal, con update a la tabla
    log_cierre
    19/12/2019
    by A.N.
  }

  s := 'update log_cierre set hora_fin=''' + TimeToStr(time) +
    ''', subida_cloud=0 ' + 'where id_cierre=' + Txt_IdCierreDiaFiscal.Text;
  PQueryADO(ModuloBD.qSS, s, 'e', '');
  MainForm.SendToBack;

  ShowMessage('Cierre realizado');
  StatusBar1.SimpleText := 'CIERRE DIA FISCAL TERMINADO.';
  // Button94.Enabled := True;
end;

procedure TMainForm.dxNavBar1Item37Click(Sender: TObject);
var

   squery, s, FechaUltimoCierre, FechaActual: string;

   dia1, dia2: TDateTime;

   Diferencia: extended;

begin

   FormatSettings.THOUSANDSEPARATOR := ',';
   FormatSettings.DecimalSeparator  := '.';

   PQueryADO(ModuloBD.qSS, 'DELETE FROM stock_bodega WHERE id_bodega=0', 'e', '');

   PQueryADO(ModuloBD.qSS, 'DELETE FROM rptcierretmp WHERE cod_bod=0', 'e', '');

   Application.CreateForm(TUFrmAlertaPrimeraEtapa, UFrmAlertaPrimeraEtapa);

   if USA_NO_REALIZAR_CP_MAS_1VEZ then begin

      FormatSettings.DateSeparator   := '-';
      FormatSettings.shortdateformat := 'yyyy-mm-dd';

      s := 'select top 1 fecha from movart where tipo=0 order by id_mov desc';

      PQueryADO(ModuloBD.qSS1, s, 'o', '');

      FechaUltimoCierre := ModuloBD.qSS1.FieldByName('fecha').asstring;
      FechaActual       := datetostr(date);

      dia1 := EncodeDate(strtoint(copy(FechaUltimoCierre, 1, 4)),
                         strtoint(copy(FechaUltimoCierre, 6, 2)),
                         strtoint(copy(FechaUltimoCierre, 9, 2)));

      dia2 := EncodeDate(strtoint(copy(FechaActual, 1, 4)),
                         strtoint(copy(FechaActual, 6, 2)),
                         strtoint(copy(FechaActual, 9, 2)));

      Diferencia := dia2 - dia1;

      if NUMERO_DIAS_CIERRE < Diferencia then begin

         Application.CreateForm(TCierrePeriodo, CierrePeriodo);
         CierrePeriodo.Parcial := False;

         CierrePeriodo.Caption := 'Cierre de Período';
         CierrePeriodo.ShowModal;

      end
      else ShowMessage('ERROR: No es posible realizar el Cierre de Periodo. Debe esperar '
                     + IntToStr(NUMERO_DIAS_CIERRE)
                     + ' días,'
                     + chr(13)
                     + 'despues del último cierre.');

   end
   else
   begin

      try

         if   not IsForm('TCierrePeriodo')
         then Application.CreateForm(TCierrePeriodo, CierrePeriodo);

         CierrePeriodo.Parcial := False;

         CierrePeriodo.Caption := 'Cierre de Período';

         CierrePeriodo.ShowModal;

      finally

         CierrePeriodo.Free;

      end;

   end;

end;

procedure TMainForm.dxNavBar1Item39Click(Sender: TObject);
begin

   FormatSettings.THOUSANDSEPARATOR := ',';

   FormatSettings.DecimalSeparator := '.';

   TIPO_CIERRE_GLOBAL := 2;

   CierreDiarioTurno('diario');

end;

procedure TMainForm.dxNavBar1Item3Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRptResumenMesa')
    then Application.CreateForm(TFrmRptResumenMesa, FrmRptResumenMesa);

    if   not IsForm('TFrmFiltroResumenMesa')
    then Application.CreateForm(TFrmFiltroResumenMesa, FrmFiltroResumenMesa);

    FrmFiltroResumenMesa.ShowModal;

  finally

    FrmRptResumenMesa.Free;
    FrmFiltroResumenMesa.Free;

  end;
end;

procedure TMainForm.dxNavBar1Item41Click(Sender: TObject);
begin
  FormatSettings.THOUSANDSEPARATOR := ',';
  FormatSettings.DecimalSeparator := '.';
  TIPO_CIERRE_GLOBAL := 1;
  CierreDiarioTurno('turno');
end;

procedure TMainForm.dxNavBar1Item42Click(Sender: TObject);
var
  squery, s: string;
begin

   FormatSettings.THOUSANDSEPARATOR := ',';
   FormatSettings.DecimalSeparator  := '.';

   squery := 'select Error from conf_sistema';

   PQueryADO(ModuloBD.qSS, squery, 'o', '');

   if ModuloBD.qSS.FieldByName('Error').asBoolean then begin

      MessageDlg('El programa efectuó una operación no válida. Por Favor, notifique a su distribuidor'
               + chr(VK_RETURN)
               + 'NO SE PODRÁ REALIZAR CIERRE', mtWarning, [mbOk], 0);

      exit;

   end;


   PQueryADO(ModuloBD.qSS, 'DELETE FROM stock_bodega WHERE id_bodega=0', 'e', '');

   PQueryADO(ModuloBD.qSS, 'DELETE FROM rptcierretmp WHERE cod_bod=0', 'e', '');

   s := 'delete from rptcierretmp';

   PQueryADO(ModuloBD.qSS, s, 'e', '');

   // Creamos Form

   try

     if   not IsForm('TFrmRptPreCierre')
     then Application.CreateForm(TFrmRptPreCierre, FrmRptPreCierre);

     if   not IsForm('TPreCierrePeriodo')
     then Application.CreateForm(TPreCierrePeriodo, PreCierrePeriodo);

     PreCierrePeriodo.ShowModal;

   finally

     FrmRptPreCierre.Free;
     PreCierrePeriodo.Free;

   end;

end;

procedure TMainForm.dxNavBar1Item43Click(Sender: TObject);
var

  s: string;
  NumGradosInosoft, NumGradoMeth: integer;

begin

   try

      if   not IsForm('TFrmFiltroComensales')
      then Application.CreateForm(TFrmFiltroComensales, FrmFiltroComensales);

      if   not IsForm('TFrmRptComensales')
      then Application.CreateForm(TFrmRptComensales, FrmRptComensales);

      // chequeo tabla de INOSOFT por si existen grados nuevos
      s := 'select count(id_rango) as cuantos from centralizado.rango';

      ModuloBD.qSS_Inosoft.Close;
      ModuloBD.qSS_Inosoft.sql.clear;
      ModuloBD.qSS_Inosoft.sql.add(s);
      ModuloBD.qSS_Inosoft.open;

      NumGradosInosoft := ModuloBD.qSS_Inosoft.FieldByName('cuantos').asInteger;

      s := 'select count(id) as cuantos from categoria_grado';

      PQueryADO(ModuloBD.qSS1, s, 'o', '');

      NumGradoMeth := ModuloBD.qSS1.FieldByName('cuantos').asInteger;

      if NumGradosInosoft > NumGradoMeth then begin

         s := 'select nombre_rango from centralizado.rango';

         ModuloBD.qSS_Inosoft.Close;
         ModuloBD.qSS_Inosoft.sql.clear;
         ModuloBD.qSS_Inosoft.sql.add(s);
         ModuloBD.qSS_Inosoft.open;

         while not(ModuloBD.qSS_Inosoft.Eof) do begin

            s := 'select id from categoria_grado where upper(nombre)=''' + UpperCase(ModuloBD.qSS_Inosoft.FieldByName('nombre_rango').asstring) + '''';

            PQueryADO(ModuloBD.qSS1, s, 'o', '');

            if ModuloBD.qSS1.FieldByName('id').asstring = '' then begin

               s := 'insert into categoria_grado (nombre) values (''' +  UpperCase(ModuloBD.qSS_Inosoft.FieldByName('nombre_rango').asstring) + ''')';

               PQueryADO(ModuloBD.qSS1, s, 'e', '');

            end;

            ModuloBD.qSS_Inosoft.Next;

         end;

         FrmFiltroComensales.qGrado.Active := False;

         FrmFiltroComensales.qGrado.Active := True;

      end;

      FrmFiltroComensales.ShowModal;

   finally

      FrmFiltroComensales.Free;
      FrmRptComensales.Free;

   end;

end;

procedure TMainForm.dxNavBar1Item44Click(Sender: TObject);
begin
  // Creamos Form

  try

    if not IsForm('TFrmFiltroRepConsol') then
      Application.CreateForm(TFrmFiltroRepConsol, FrmFiltroRepConsol);

    if not IsForm('TFrmRptResumen') then
      Application.CreateForm(TFrmRptResumen, FrmRptResumen);

    if not IsForm('TFrmDetalleEgresos') then
      Application.CreateForm(TFrmDetalleEgresos, FrmDetalleEgresos);

    if not IsForm('TFrmDetalleDescuentos') then
      Application.CreateForm(TFrmDetalleDescuentos, FrmDetalleDescuentos);

    FrmFiltroRepConsol.ShowModal;

  finally

    FrmFiltroRepConsol.Free;
    FrmRptResumen.Free;
    FrmDetalleEgresos.Free;
    FrmDetalleDescuentos.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item45Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TfrmPeriodosAnteriores')
    then Application.CreateForm(TfrmPeriodosAnteriores, FrmPeriodosAnteriores);

    FrmPeriodosAnteriores.ShowModal;

  finally

    FrmPeriodosAnteriores.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item46Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRptSotckCPXBodega')
    then Application.CreateForm(TFrmRptSotckCPXBodega, FrmRptSotckCPXBodega);

    if   not IsForm('TFrmStockCPeriodoXBodega')
    then Application.CreateForm(TFrmStockCPeriodoXBodega, FrmStockCPeriodoXBodega);

    FrmStockCPeriodoXBodega.ShowModal;

  finally

    FrmRptSotckCPXBodega.Free;
    FrmStockCPeriodoXBodega.Free;

  end;
end;

procedure TMainForm.dxNavBar1Item47Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRptRebajesVenta')
    then Application.CreateForm(TFrmRptRebajesVenta, FrmRptRebajesVenta);

    if   not IsForm('TFrmRebajesVenta')
    then Application.CreateForm(TFrmRebajesVenta, FrmRebajesVenta);

    FrmRebajesVenta.ShowModal;

  finally

    FrmRptRebajesVenta.Free;
    FrmRebajesVenta.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item48Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRptComprasProveedor')
    then Application.CreateForm(TFrmRptComprasProveedor, FrmRptComprasProveedor);

    if   not IsForm('TFrmFiltroComprasProveedor')
    then Application.CreateForm(TFrmFiltroComprasProveedor, FrmFiltroComprasProveedor);

    FrmFiltroComprasProveedor.ShowModal;

  finally

    FrmRptComprasProveedor.Free;
    FrmFiltroComprasProveedor.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item49Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmRptArtXProveedor')
    then Application.CreateForm(TFrmRptArtXProveedor, FrmRptArtXProveedor);

    if   not IsForm('TFrmFiltroArtXProveedor')
    then Application.CreateForm(TFrmFiltroArtXProveedor, FrmFiltroArtXProveedor);

    FrmFiltroArtXProveedor.ShowModal;

  finally

    FrmRptArtXProveedor.Free;
    FrmFiltroArtXProveedor.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item4Click(Sender: TObject);
begin
   // Creamos Form

   try

      if   not IsForm('TFrmRptCostoTeorico')
      then Application.CreateForm(TFrmRptCostoTeorico, FrmRptCostoTeorico);

      if   not IsForm('TFrmFiltroCostoTeorico')
      then Application.CreateForm(TFrmFiltroCostoTeorico, FrmFiltroCostoTeorico);

      FrmFiltroCostoTeorico.ShowModal;

   finally

      FrmRptCostoTeorico.Free;
      FrmFiltroCostoTeorico.Free;

   end;
end;

procedure TMainForm.dxNavBar1Item50Click(Sender: TObject);
begin

  try

    if   not IsForm('TFrmFiltroBoletasD')
    then Application.CreateForm(TFrmFiltroBoletasD,FrmFiltroBoletasD);

    if not IsForm('TFrmRptBoletas')
    then Application.CreateForm(TFrmRptBoletas,FrmRptBoletas);


    FrmFiltroBoletasD.ShowModal;

  finally
    FrmRptBoletas.Free;
    FrmFiltroBoletasD.Free;
    end;
end;



procedure TMainForm.dxNavBar1Item51Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRptStockDiarioArt')
    then Application.CreateForm(TFrmRptStockDiarioArt, FrmRptStockDiarioArt);

    if   not IsForm('TFrmFiltroStockDiarioArt')
    then Application.CreateForm(TFrmFiltroStockDiarioArt, FrmFiltroStockDiarioArt);

    FrmFiltroStockDiarioArt.ShowModal;

  finally

    FrmRptStockDiarioArt.Free;
    FrmFiltroStockDiarioArt.Free;

  end;
end;

procedure TMainForm.dxNavBar1Item52Click(Sender: TObject);
begin

  try

    if   not IsForm('TFrmRptBoletaCompra')
    then Application.CreateForm(TFrmRptBoletaCompra, FrmRptBoletaCompra);

    if   not IsForm('TFrmFiltroBoletaCompra')
    then Application.CreateForm(TFrmFiltroBoletaCompra, FrmFiltroBoletaCompra);

    FrmFiltroBoletaCompra.ShowModal;

  finally

    FrmRptBoletaCompra.Free;
    FrmFiltroBoletaCompra.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item53Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRptRancho')
    then Application.CreateForm(TFrmRptRancho, FrmRptRancho);

    if   not IsForm('TFrmFiltroRancho')
    then Application.CreateForm(TFrmFiltroRancho, FrmFiltroRancho);

    FrmFiltroRancho.ShowModal;

  finally

    FrmRptRancho.Free;
    FrmFiltroRancho.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item54Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmFiltroSmax')
    then Application.CreateForm(TFrmFiltroSmax, FrmFiltroSmax);

    if   not IsForm('TFrmRptStockMax')
    then Application.CreateForm(TFrmRptStockMax, FrmRptStockMax);

    FrmFiltroSmax.ShowModal;

  finally

    FrmFiltroSmax.Free;
    FrmRptStockMax.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item55Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRptRebajeStock')
    then Application.CreateForm(TFrmRptRebajeStock, FrmRptRebajeStock);

    if   not IsForm('TFrmFiltroRebajesStock')
    then Application.CreateForm(TFrmFiltroRebajesStock, FrmFiltroRebajesStock);

    FrmFiltroRebajesStock.ShowModal;

  finally

    FrmRptRebajeStock.Free;
    FrmFiltroRebajesStock.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item56Click(Sender: TObject);
begin
  // Creamos Form

   try

     if   not IsForm('TFrmFiltroRanchoAvanzado')
     then Application.CreateForm(TFrmFiltroRanchoAvanzado, FrmFiltroRanchoAvanzado);

     if   not IsForm('TFrmRptRanchoAvanzado')
     then Application.CreateForm(TFrmRptRanchoAvanzado, FrmRptRanchoAvanzado);

     FrmFiltroRanchoAvanzado.ShowModal;

   finally

     FrmFiltroRanchoAvanzado.Free;
     FrmRptRanchoAvanzado.Free;

   end;

end;

procedure TMainForm.dxNavBar1Item57Click(Sender: TObject);
begin

   // Creamos Form
   try

      if   not IsForm('TFrmFiltroRankingCompras')
      then Application.CreateForm(TFrmFiltroRankingCompras, FrmFiltroRankingCompras);

      FrmFiltroRankingCompras.ShowModal;

   finally

      FrmFiltroRankingCompras.Free;

   end;

end;

procedure TMainForm.dxNavBar1Item6Click(Sender: TObject);
begin

  // Creamos Form

  try

     if   not IsForm('TFrmfiltrocontrib')
     then Application.CreateForm(TFrmfiltrocontrib, Frmfiltrocontrib);

     Frmfiltrocontrib.ShowModal;

  finally

     Frmfiltrocontrib.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item72Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmFiltroConsumoMesa')
    then Application.CreateForm(TFrmFiltroConsumoMesa, FrmFiltroConsumoMesa);

    if   not IsForm('TFrmRptConsumoMesa')
    then Application.CreateForm(TFrmRptConsumoMesa, FrmRptConsumoMesa);

    FrmFiltroConsumoMesa.ShowModal;

  finally

    FrmFiltroConsumoMesa.Free;
    FrmRptConsumoMesa.Free;

  end;
end;

procedure TMainForm.dxNavBar1Item74Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmRptStockProd')
    then Application.CreateForm(TFrmRptStockProd, FrmRptStockProd);

    if   not IsForm('TFrmFiltroRptStockProd')
    then Application.CreateForm(TFrmFiltroRptStockProd, FrmFiltroRptStockProd);

    FrmFiltroRptStockProd.ShowModal;

  finally

    FrmRptStockProd.Free;
    FrmFiltroRptStockProd.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item75Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmFiltroFacturaD')
    then Application.CreateForm(TFrmFiltroFacturaD, FrmFiltroFacturaD);

    if   not IsForm('tFrmRptFacturaD')
    then Application.CreateForm(TFrmRptFacturaD, FrmRptFacturaD);

    FrmFiltroFacturaD.ShowModal;

  finally

    FrmFiltroFacturaD.Free;
    FrmRptFacturaD.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item78Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmFiltroTomainv')
    then Application.CreateForm(TFrmFiltroTomainv, FrmFiltroTomainv);

    if   not IsForm('TFrmRptTomInv')
    then Application.CreateForm(TFrmRptTomInv, FrmRptTomInv);

    FrmFiltroTomainv.ShowModal;

  finally

    FrmFiltroTomainv.Free;
    FrmRptTomInv.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item7Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmFiltroProduccion')
    then Application.CreateForm(TFrmFiltroProduccion, FrmFiltroProduccion);

    if   not IsForm('TFrmProduccion')
    then Application.CreateForm(TFrmProduccion, FrmProduccion);

    FrmFiltroProduccion.ShowModal;

  finally

    FrmFiltroProduccion.Free;
    FrmProduccion.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item82Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmRptDevolucionProd')
    then Application.CreateForm(TFrmRptDevolucionProd, FrmRptDevolucionProd);

    if   not IsForm('TFrmFiltroDevolucionProd')
    then Application.CreateForm(TFrmFiltroDevolucionProd, FrmFiltroDevolucionProd);

    FrmFiltroDevolucionProd.ShowModal;

  finally

    FrmRptDevolucionProd.Free;
    FrmFiltroDevolucionProd.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item83Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmFiltroTrans')
    then Application.CreateForm(TFrmFiltroTrans, FrmFiltroTrans);

    if   not IsForm('TFrmRptTransfer')
    then Application.CreateForm(TFrmRptTransfer, FrmRptTransfer);

    FrmFiltroTrans.ShowModal;

  finally

    FrmFiltroTrans.Free;
    FrmRptTransfer.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item84Click(Sender: TObject);
begin

   // Creamos Form

   try

      if   not IsForm('TFrmRptResumenCI')
      then Application.CreateForm(TFrmRptResumenCI, FrmRptResumenCI);

      if   not IsForm('TFrmFiltroResumenCI')
      then Application.CreateForm(TFrmFiltroResumenCI, FrmFiltroResumenCI);

      FrmFiltroResumenCI.ShowModal;

   finally

      FrmRptResumenCI.Free;
      FrmFiltroResumenCI.Free;

   end;

end;

procedure TMainForm.dxNavBar1Item87Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRptArticulosStockCritico')
    then Application.CreateForm(TFrmRptArticulosStockCritico, FrmRptArticulosStockCritico);

    if   not IsForm('TFrmFiltroStockCritico')
    then Application.CreateForm(TFrmFiltroStockCritico, FrmFiltroStockCritico);

    FrmFiltroStockCritico.ShowModal;

  finally

    FrmRptArticulosStockCritico.Free;
    FrmFiltroStockCritico.Free;

  end;
end;

procedure TMainForm.dxNavBar1Item88Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmFiltroMermas')
    then Application.CreateForm(TFrmFiltroMermas, FrmFiltroMermas);

    if   not IsForm('TFrmRptMermas')
    then Application.CreateForm(TFrmRptMermas, FrmRptMermas);

    FrmFiltroMermas.ShowModal;

  finally

    FrmFiltroMermas.Free;
    FrmRptMermas.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item8Click(Sender: TObject);
begin

    try

      if   not IsForm('TFNotaPedido')
      then Application.CreateForm(TFNotaPedido, FNotaPedido);

      if   not IsForm('TFiltronotapedido')
      then Application.CreateForm(TFiltronotapedido, Filtronotapedido);

    Filtronotapedido.ShowModal;

    finally

    Filtronotapedido.free;
    FnotaPedido.free;


    end;

end;



procedure TMainForm.dxNavBar1Item90Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmRptRazonesEliminacion')
    then Application.CreateForm(TFrmRptRazonesEliminacion, FrmRptRazonesEliminacion);

    if   not IsForm('TFrmFiltroRazEliminacion')
    then Application.CreateForm(TFrmFiltroRazEliminacion, FrmFiltroRazEliminacion);

    FrmFiltroRazEliminacion.ShowModal;

  finally

    FrmRptRazonesEliminacion.Free;
    FrmFiltroRazEliminacion.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item91Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmRptAnulaEliminaProd')
    then Application.CreateForm(TFrmRptAnulaEliminaProd, FrmRptAnulaEliminaProd);

    if   not IsForm('TFrmFiltroAnulaEliminaProd')
    then Application.CreateForm(TFrmFiltroAnulaEliminaProd, FrmFiltroAnulaEliminaProd);

    FrmFiltroAnulaEliminaProd.ShowModal;

  finally

    FrmRptAnulaEliminaProd.Free;
    FrmFiltroAnulaEliminaProd.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item94Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmfiltroTransOper')
    then Application.CreateForm(TFrmfiltroTransOper, FrmfiltroTransOper);

    if   not IsForm('TFrmRptTranOper')
    then Application.CreateForm(TFrmRptTranOper, FrmRptTranOper);

    FrmfiltroTransOper.ShowModal;

  finally

    FrmfiltroTransOper.Free;
    FrmRptTranOper.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item95Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmFiltronotaCredito')
    then Application.CreateForm(TFrmFiltronotaCredito, FrmFiltronotaCredito);

    if   not IsForm('TFrmRptnotaCredito')
    then Application.CreateForm(TFrmRptnotaCredito, FrmRptnotaCredito);

    FrmFiltronotaCredito.ShowModal;

  finally

    FrmFiltronotaCredito.Free;
    FrmRptnotaCredito.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item96Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmFiltroSmin')
    then Application.CreateForm(TFrmFiltroSmin, FrmFiltroSmin);

    if   not IsForm('TFrmRptStockMin')
    then Application.CreateForm(TFrmRptStockMin, FrmRptStockMin);

    FrmFiltroSmin.ShowModal;

  finally

    FrmFiltroSmin.Free;
    FrmRptStockMin.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item97Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmFiltroFacturaR')
    then Application.CreateForm(TFrmFiltroFacturaR, FrmFiltroFacturaR);

    if   not IsForm('TFrmRptFacturaR')
    then Application.CreateForm(TFrmRptFacturaR, FrmRptFacturaR);

    FrmFiltroFacturaR.ShowModal;

  finally

    FrmFiltroFacturaR.Free;
    FrmRptFacturaR.Free;

  end;

end;

procedure TMainForm.dxNavBar1Item98Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRptStockOnLine')
    then Application.CreateForm(TFrmRptStockOnLine, FrmRptStockOnLine);

    if   not IsForm('TFrmFiltroRptStockOnLine')
    then Application.CreateForm(TFrmFiltroRptStockOnLine, FrmFiltroRptStockOnLine);

    FrmFiltroRptStockOnLine.ShowModal;

  finally

    FrmRptStockOnLine.Free;
    FrmFiltroRptStockOnLine.Free;

  end;

end;

procedure TMainForm.dxNavBarItem140Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmFiltroVta')
    then Application.CreateForm(TFrmFiltroVta, FrmFiltroVta);

    FrmFiltroVta.ShowModal;

  finally

    FrmFiltroVta.Free;

  end;
end;

procedure TMainForm.dxNavBarItem141Click(Sender: TObject);
begin
  // Creamos Form

  try

    if   not IsForm('TFrmRptMixVtaTeorica')
    then Application.CreateForm(TFrmRptMixVtaTeorica, FrmRptMixVtaTeorica);

    if   not IsForm('TFrmFiltroMixVtaTeorica')
    then Application.CreateForm(TFrmFiltroMixVtaTeorica, FrmFiltroMixVtaTeorica);

    FrmFiltroMixVtaTeorica.ShowModal;

  finally

    FrmRptMixVtaTeorica.Free;
    FrmFiltroMixVtaTeorica.Free;

  end;
end;

procedure TMainForm.dxNavBarManualesClick(Sender: TObject);
var
  FileStream: TFileStream;
  Info: TShellExecuteInfo;
  i: integer;
  xfilename: string;
  s, FileName, xxelarchivo: string;
begin
  s := 'select url_manuales from conf_sistema';
  PQueryADO(ModuloBD.qSS1, s, 'o', '');
  FileName := ModuloBD.qSS1.FieldByName('url_manuales').asstring;
  FillChar(Info, SizeOf(Info), #0);
  Info.cbSize := SizeOf(Info);
  Info.fMask := SEE_MASK_DEFAULT;
  Info.lpFile := PWideChar(trim(FileName));
  Info.nShow := SW_NORMAL;
  Win32Check(ShellExecuteEx(@Info));

end;

procedure TMainForm.edbuscamenuClick(Sender: TObject);
begin

  if   not edbuscamenu.Modified
  then edbuscamenu.SelectAll
  else begin

    edbuscamenuEnter(nil);
    edbuscamenu.SelectAll;

  end;

end;

procedure TMainForm.edbuscamenuEnter(Sender: TObject);
var
  i, ii: integer;
begin

  edbuscamenu.Text := '';

  // Colapsamos todos los grupos de menues

  for i := 0 to dxNavBar1.Groups.count - 1 do begin

    dxNavBar1.Groups[i].Expanded := False;

    for ii := 0 to dxNavBar1.Groups[i].LinkCount - 1
    do  dxNavBar1.Groups[i].Links[ii].Item.CustomStyles.Item := dxNavBar1StyleItem2;

  end;

end;

procedure TMainForm.edbuscamenuExit(Sender: TObject);
var
  elitemidx, j, i, z, z1: integer;
  AGroup: TdxNavBarGroup;
  AButton: TdxNavBarItem;
  elstilo: TdxNavBarStyleItem;
  sitem, sgroup: string;
begin

  if trim(edbuscamenu.Text) <> '' then
  begin

    for j := 0 to dxNavBar1.Items.count - 1 do
    begin

      sgroup := dxNavBar1.Items[j].Caption;

      if ComparaStr1(trim(edbuscamenu.Text), trim(sgroup)) then
      begin

        AButton := dxNavBar1.Items[j];

        for z := 0 to dxNavBar1.Groups.count - 1 do
        begin

          for z1 := 0 to dxNavBar1.Groups[z].LinkCount - 1 do
          begin

            sitem := dxNavBar1.Groups[z].Links[z1].Item.Caption;

            if (ComparaStr1(trim(edbuscamenu.Text), trim(sitem))) or
              (trim(sitem) = trim(sgroup)) then
            begin

              AGroup := dxNavBar1.Groups[z];

              dxNavBar1.ActiveGroupIndex := AGroup.Index;

              AGroup.Expanded := True;

              // ShowMessage(Trim(sitem)+' Grupo : '+inttostr(AGroup.Index)+' Item Seleccionado : '+inttostr(dxNavBar1.ActiveGroupIndex));

              elitemidx := GetButtonIndexInGroup(AGroup, AButton);

              if elitemidx <> -1 then
              begin

                AGroup.SelectedLinkIndex := elitemidx;

                AGroup.SelectedLink.Item.CustomStyles.Item :=
                  dxNavBar1StyleItem1;

                AGroup.Links[elitemidx].Selected := False;

              end;

            end;

          end;

        end;

      end;

    end;

  end;

end;

procedure TMainForm.edbuscamenuKeyPress(Sender: TObject; var Key: Char);
begin
  if Ord(Key) = VK_RETURN then
  begin

    Key := #0;

    edbuscamenuExit(nil);

  end;

  if Ord(Key) = VK_ESCAPE then
  begin

    Key := #0;

    edbuscamenuEnter(nil);

  end;
end;

procedure TMainForm.Button22Click(Sender: TObject);
begin
  FormatSettings.THOUSANDSEPARATOR := ',';
  FormatSettings.DecimalSeparator := '.';
  TIPO_CIERRE_GLOBAL := 2;
  CierreDiarioTurno('diario');
end;

procedure TMainForm.CierreDiarioTurno(tipo: string);
var

   straux, aux, periodo, Sid_familia, FechaSII, DFechaSII, squery, server_cierre, archbck, sId_centroingreso, tdocto, s,
   RebajaStock, id_cliente, IpServer, interpreteCMD, sql, NomOperador, mesa_tmp, creador_tmp, mensaje, Id_Operador,
   msn_sql, Minimo, Maximo, s1, s2, s3, s4, Id_Articulo_InvP, IdBodegaInvParcial, IdBodegaCompra, IdLocal, NombreLocal,
   RutLocal, estado_tmp, numero_tmp, IdMesaOpTr, IdProductoOpTr, NRegistroOpTr, IdArt, html, JSonHead, JSonDetallePago,
   NombreLog, DiaFiscal, JSonOpTransaccion, JSonDetalle, JSonBoletas, JsonArqueo, IdCliente, JsonEgresos, HoraInicioCierre,
   HoraFinCierre, NombreCajaCierre, VueltoEfectivo, MontoMonedaExtranjera, PagoPrepago, IdPedidoHist, IdFpagoMesaHist,
   SqlAnidado, IdTipoDocto, TipoDocumento, Id_comision, JSON, ArmaURL, Detalle, IdBodegaMerma, NombreCajaRancho,
   IdFamilia, TipoRancho, resultado, Status, correlativo, JSON_RETORNADO : string;

   Id_Articulo, BOrigen, id_centroingreso, BDestino, i, j, k, l, Id_Mov, id_bodega, id_bodegaRebaje, id_mesa_tmp, KeyLocal,
   caja_multiple, NumDiaSemana, IdxCosto, ECommerce, Turno, MinIdFpagoMesa, MaxIdFpagoMesa, MinIdPedido, MaxIdVentaHist,
   NumeroDocumentos, IdTurno, IdBoleta, NumeroFolioCierre, IdMesaRancho, IdProductoRancho, PrecioRancho, IdClaseProducto,
   IdBodegaRancho, IdCentroEntrega, CIngresoPOS, IdTipoPagoRancho, IdProdHipo, IdProdNormal, IdClaseHipo, IdClaseNormal,
   IdPeriodoVenta, IDX, IdClienteRancho, IdCentroCostoRancho, DefaultIndex : integer;

   DBFechaSII, DTDiaFiscal, FechaSistema, ConsultaDia, Fecha_FiscalCierre : TDateTime;

   CierreTurno, ventas_web, Respaldar_Data, Exporta, YaTireElMensaje, ULTIMA_CAJA, Elimino, USA_CLOUD, Actualice, Entre,
   GrabaTurno, ContinuarCierre, FolioManual, Sigo : boolean;

   ConsumoArt, Costoart, SaldoArt, CostoArtAnt, StockArtant, IvaCostoArt, SumaEntradas, Stock_Real, PrecioUnitNeto,
   CostoProducto, CostoReceta, costounit, Impuesto2, CantXReceta, CostoArtConIVA, cant, RecXInv, NumeroDoctos,
   SumaOtrosMontos, CantProgramados, CantConsumidos, TotalRanchosDia, CantRanchosFaltantes, TotalRanchosHipo,
   TotalRanchosNormal, CantConsumoHipo, CantConsumoNormal, CantARebajarHipo, CantARebajarNormal, CantProgHipo,
   CantProgNormal, CantProdRancho, InvInicialAnterior, CantNC, SInvFinal, SNewInvFinal, ValorRancho : real;

   ano, mes, dia: Word;

   ArchLog: textfile;

   tmpJson, fJSONObj: TJsonObject;

begin


   if MessageDlg('¿Desea realizar Cierre?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then begin

      squery := 'update parametro set valor = 0 where codigo = 124';

      PQueryADO(ModuloBD.qSS, squery, 'e', '');

      exit;

   end;


   try

      ModuloBD.bd_sqlserver.BeginTrans;

      try

         s := 'select id_operador from operador where login = ''' + MainForm.login + '''';
         PQueryADO(ModuloBD.Q3, s, 'o', '');

         Id_Operador        := ModuloBD.Q3.FieldByName('id_operador').asstring;
         ID_OPERADOR_CIERRE := ModuloBD.Q3.FieldByName('id_operador').asInteger;

         s := 'select diafiscal from conf_sistema';
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         FormatSettings.shortdateformat := VSDFRPT;
         FormatSettings.DateSeparator   := '/';
         FormatSettings.shortdateformat := VSDFRPT;

         FechaSII := ModuloBD.qSS.FieldByName('diaFiscal').asstring;

         FormatSettings.shortdateformat := VSDFBD;

         DBFechaSII := ModuloBD.qSS.FieldByName('diaFiscal').AsDateTime;

         // Fecha Dia Discal Reporte
         Application.CreateForm(tFrmRptFPago, FrmRptFPago);

         FrmRptFPago.Fecha.Caption := 'Fecha Cierre: ' + FechaSII;
         FrmRptFPago.lbloperador.Caption := NombreOperador;

         s := 'select diafiscal from conf_sistema';
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         DFechaSII := ModuloBD.qSS.FieldByName('diaFiscal').asstring;

         mesg                 := '';
         CierreTurno          := False;
         ProgressBar.visible  := True;
         ProgressBar.Position := 0;

         FormatSettings.shortdateformat := VSDFBD;

         Respaldar_Data := True;

         if tipo = 'turno' then begin

            CierreTurno := True;

            squery := 'SELECT count(*) AS cuantos FROM mesa WHERE cerrada IS not NULL';
            PQueryADO(ModuloBD.qSS, squery, 'o', 'Cierre Turno');

            if ModuloBD.qSS.FieldByName('cuantos').asInteger = 0 then begin

               ShowMessage('No existen transacciones para el ' + FechaSII);

               squery := 'update parametro set valor = 0 where codigo = 124';
               PQueryADO(ModuloBD.qSS, squery, 'e', '');

               if   ModuloBD.bd_sqlserver.InTransaction
               then ModuloBD.bd_sqlserver.CommitTrans;

               exit;

            end;

            if MULTIPLES_CAJAS then begin

               s := 'select documento from tipo_docto where upper(documento) = ''' + COMPUTERNAME + '''';
               PQueryADO(ModuloBD.qSS, s, 'o', '');

               if ModuloBD.qSS.FieldByName('documento').asstring = '' then begin

                  ShowMessage('El CIERRE debe realizarlo desde una caja');

                  squery := 'update parametro set valor = 0 where codigo = 124';
                  PQueryADO(ModuloBD.qSS, squery, 'e', '');

                  exit;

               end;

               s := 'SELECT max(id_turno) AS elturno FROM turno WHERE fecha=''' + DiaFiscalBD + '''' + ' and upper(caja) = ''' + COMPUTERNAME + '''';

            end
            else s := 'SELECT max(id_turno) AS elturno FROM turno WHERE fecha=''' + DiaFiscalBD + '''';

            PQueryADO(ModuloBD.qSS, s, 'o', 'Cierre Turno');

            id_turno            := ModuloBD.qSS.FieldByName('elturno').asInteger;
            ID_TURNO_CUADRATURA := id_turno;
            GrabaTurno          := True;

            if MULTIPLES_CAJAS then begin

               s := 'select id_cierre,id_turno from log_cierre where tipo_cierre=''TURNO'' and hora_fin is NULL '
                  + 'and fecha=''' + DiaFiscalBD + ''' and upper(caja)=''' + COMPUTERNAME + '''';

            end
            else begin

               s := 'select id_cierre,id_turno from log_cierre where tipo_cierre=''TURNO'' and hora_fin is NULL '
                  + 'and fecha=''' + DiaFiscalBD + '''';

            end;

            PQueryADO(ModuloBD.Q1, s, 'o', '');

            if ModuloBD.Q1.FieldByName('id_cierre').asstring <> '' then begin

               s := 'update log_cierre set hora_fin=''' + TimeToStr(time) + ''' where id_cierre=' + ModuloBD.Q1.FieldByName('id_cierre').asstring;
               PQueryADO(ModuloBD.qSS, s, 'e', '');

               id_turno            := ModuloBD.Q1.FieldByName('id_turno').asInteger;
               ID_TURNO_CUADRATURA := id_turno;
               GrabaTurno          := False;

            end;

            if MULTIPLES_CAJAS then

              s := 'UPDATE turno set termino=''' + TimeToStr(time) + ''', subida_cloud=0'
                 + ' where id_turno=' + IntToStr(id_turno) + ' and fecha=''' + DiaFiscalBD + ''''
                 + ' and upper(caja)=''' + COMPUTERNAME + ''''

            else

              s := 'UPDATE turno set termino=''' + TimeToStr(time) + ''', subida_cloud=0'
                 + ' where id_turno=' + IntToStr(id_turno) + ' and fecha=''' + DiaFiscalBD + '''';

            PQueryADO(ModuloBD.Q1, s, 'e', 'Cierre Turno');

            if   MULTIPLES_CAJAS
            then squery := 'SELECT count(*) as cuantos FROM mesa WHERE cerrada IS NULL and upper(tipo_docto) = ''' + COMPUTERNAME + ''''
            else squery := 'SELECT count(*) as cuantos FROM mesa WHERE cerrada IS NULL';

            PQueryADO(ModuloBD.qSS, squery, 'o', 'Cierre Turno');

            if GrabaTurno then begin

               if MULTIPLES_CAJAS then

               if ModuloBD.qSS.FieldByName('cuantos').asInteger > 0 then begin

                  s := 'insert into turno(fecha,id_turno,inicio,caja) values ('
                     + '''' + DiaFiscalBD + ''','
                     + IntToStr(id_turno + 1) + ','
                     + '''' + TimeToStr(time) + ''','
                     + '''' + COMPUTERNAME + ''')';

                  PQueryADO(ModuloBD.Q1, s, 'e', 'Cierre Turno');

               end
               else begin

                  s := 'insert into turno(fecha,id_turno,inicio,caja) values ('
                     + '''' + DiaFiscalBD + ''','
                     + IntToStr(id_turno + 1) + ','
                     + '''' + TimeToStr(time) + ''','
                     + '''' + COMPUTERNAME + ''')';

                  PQueryADO(ModuloBD.Q1, s, 'e', 'Cierre Turno');

               end;

            end;

            s := 'select valor from parametro where codigo = 56';
            PQueryADO(ModuloBD.qSS, s, 'o', '');

            if   ModuloBD.qSS.FieldByName('valor').asInteger = 1
            then Respaldar_Data := True
            else Respaldar_Data := False;

            if   MULTIPLES_CAJAS
            then s := 'update tipo_docto set cierre_turno = 1 where upper(documento) =''' + COMPUTERNAME + ''''
            else s := 'update tipo_docto set cierre_turno = 1 ';

            PQueryADO(ModuloBD.qSS, s, 'e', '');

            s := 'insert into log_cierre (id_operador, fecha, hora_inicio, tipo_cierre, caja, id_turno) values ('
               + Id_Operador + ','
               + '''' + DiaFiscalBD + ''','
               + '''' + TimeToStr(time) + ''','
               + '''TURNO'','
               + '''' + COMPUTERNAME + ''','
               + IntToStr(ID_TURNO_CUADRATURA) + ')';

            PQueryADO(ModuloBD.qSS, s, 'e', '');

            s := 'SELECT @@IDENTITY AS ultimo';
            PQueryADO(ModuloBD.Q3, s, 'o', 'Obteniendo ID_CIERRE');

            txt_idcierre.Text := IntToStr(ModuloBD.Q3.FieldByName('ultimo').asInteger);

         end
         else
         if tipo = 'diario' then begin

            s := 'select id_mesa from mesa where numero = 999 and cerrada is null';
            PQueryADO(ModuloBD.QTimOp, s, 'o', 'Buscando mesa 999 nulas');

            while not ModuloBD.QTimOp.Eof do begin

               id_mesa_tmp := ModuloBD.QTimOp.FieldByName('id_mesa').asInteger;

               s := 'Update Mesa set Cerrada=''' + TimeToStr(time) + ''','
                  + 'Invitados=''0'','
                  + 'Consumo=''0'','
                  + 'Propina=''0'','
                  + 'Tipo_Docto=''S/D'','
                  + 'estado=''A'','
                  + 'Descuento=''0'','
                  + 'nombre_caja=''' + CAJA + ''''
                  + ' where id_mesa=' + IntToStr(id_mesa_tmp) + ' and Cerrada IS NULL';

               PQueryADO(ModuloBD.qSS_CierraMesas, s, 'e', '');

               ModuloBD.QTimOp.Next;

            end;

            s := 'select id_mesa,usuariomesa from mesa where numero = 9999 and cerrada is null';
            PQueryADO(ModuloBD.QTimOp, s, 'o', 'Buscando mesa 9999 nulas');

            while not ModuloBD.QTimOp.Eof do begin

               id_mesa_tmp := ModuloBD.QTimOp.FieldByName('id_mesa').asInteger;
               usuario     := ModuloBD.QTimOp.FieldByName('usuariomesa').asInteger;

               s := 'select nombre from operador where id_operador = ' + IntToStr(usuario);
               PQueryADO(ModuloBD.qSS_CierraMesas, s, 'o', '');

               NomOperador := ModuloBD.qSS_CierraMesas.FieldByName('nombre').asstring;

               s := 'select ndocto from docto_cliente where id_mesa = ' + IntToStr(id_mesa_tmp);
               PQueryADO(ModuloBD.qSS_CierraMesas, s, 'o', '');

               if ModuloBD.qSS_CierraMesas.Eof then begin

                  s := 'Update Mesa set Cerrada=''' + TimeToStr(time) + ''','
                     + 'Invitados=''0'','
                     + 'Consumo=''0'','
                     + 'Propina=''0'','
                     + 'Tipo_Docto=''S/D'','
                     + 'estado=''A'','
                     + 'Descuento=''0'','
                     + 'nombre_caja=''' + CAJA + ''''
                     + ' where id_mesa=' + IntToStr(id_mesa_tmp) + ' and Cerrada IS NULL';

                  PQueryADO(ModuloBD.qSS_CierraMesas, s, 'e', '');

               end;

               ModuloBD.QTimOp.Next;

            end;

            CierreTurno := False;

            if MULTIPLES_CAJAS then begin

               s := 'select documento from tipo_docto where upper(documento) = ''' + COMPUTERNAME + '''';
               PQueryADO(ModuloBD.qSS, s, 'o', '');

               if ModuloBD.qSS.FieldByName('documento').asstring = '' then begin

                  ShowMessage('El CIERRE debe realizarlo desde una caja');

                  squery := 'update parametro set valor = 0 where codigo = 124';
                  PQueryADO(ModuloBD.qSS, squery, 'e', '');

                  exit;

               end;

               squery := 'SELECT count(*) AS cuantos FROM mesa WHERE upper(nombre_caja) =''' + CAJA + ''''

            end
            else squery := 'SELECT count(*) AS cuantos FROM mesa';

            PQueryADO(ModuloBD.qSS, squery, 'o', 'Cierre Diario');

            if ModuloBD.qSS.FieldByName('cuantos').asInteger = 0 then begin

               ShowMessage('No existen transacciones para el ' + FechaSII);

               squery := 'update parametro set valor = 0 where codigo = 124';
               PQueryADO(ModuloBD.qSS, squery, 'e', '');

               if   ModuloBD.bd_sqlserver.InTransaction
               then ModuloBD.bd_sqlserver.CommitTrans;

               exit;

            end;

            mensaje := 'Aún existen mesas abiertas. ';

            if   YaTireElMensaje
            then exit;

            if   MULTIPLES_CAJAS
            then squery := 'SELECT count(*) AS cuantos FROM mesa m, centro_ingreso ci '
                         + 'WHERE m.cerrada IS NULL and  m.id_centroingreso = ci.id_centroingreso and ci.caja_asociada = ''' + CAJA + ''''
            else squery := 'SELECT count(*) AS cuantos FROM mesa WHERE cerrada IS NULL';

            PQueryADO(ModuloBD.qSS, squery, 'o', 'Cierre Diario');

            if ModuloBD.qSS.FieldByName('cuantos').asInteger > 0 then begin

               ShowMessage(mensaje + ' En la caja: ' + CAJA + chr(13) + 'No se puede hacer un cierre diario.');

               squery := 'update parametro set valor = 0 where codigo = 124';
               PQueryADO(ModuloBD.qSS, squery, 'e', '');

               exit;

            end;

            if   MULTIPLES_CAJAS
            then s := 'update tipo_docto set cierre_diario = 1 where upper(documento) =''' + COMPUTERNAME + ''''
            else s := 'update tipo_docto set cierre_diario = 1 ';

            PQueryADO(ModuloBD.Q3, s, 'e', '');

            if MULTIPLES_CAJAS then begin

               squery := 'SELECT max(id_turno) AS elturno FROM turno WHERE fecha=''' + DiaFiscalBD + ''''
                       + ' and upper(caja) = ''' + COMPUTERNAME + '''';

               PQueryADO(ModuloBD.qSS, squery, 'o', 'Cierre Diario');

               id_turno := ModuloBD.qSS.FieldByName('elturno').asInteger;

               ID_TURNO_CUADRATURA := id_turno;

               s := 'UPDATE turno set termino=''' + TimeToStr(time) + ''', subida_cloud=0'
                  + ' where id_turno=' + IntToStr(id_turno)
                  + ' and fecha=''' + DiaFiscalBD + '''' + ' and caja = ''' + COMPUTERNAME + '''';

               PQueryADO(ModuloBD.Q1, s, 'e', 'Cierre Diario:Arqueo');

            end
            else begin

               squery := 'SELECT max(id_turno) AS elturno FROM turno WHERE fecha=''' + DiaFiscalBD + '''';

               PQueryADO(ModuloBD.qSS, squery, 'o', 'Cierre Diario');

               id_turno            := ModuloBD.qSS.FieldByName('elturno').asInteger;
               ID_TURNO_CUADRATURA := id_turno;

               if MULTIPLES_CAJAS then begin

                  s := 'select id_cierre,id_turno from log_cierre where tipo_cierre=''DIARIO'' and hora_fin is NULL '
                     + 'and fecha=''' + DiaFiscalBD + ''' and upper(caja)=''' + COMPUTERNAME + '''';

               end
               else
               begin

                  s := 'select id_cierre,id_turno from log_cierre where tipo_cierre=''DIARIO'' and hora_fin is NULL '
                     + 'and fecha=''' + DiaFiscalBD + '''';

               end;

               PQueryADO(ModuloBD.Q1, s, 'o', '');

               if ModuloBD.Q1.FieldByName('id_cierre').asstring <> '' then begin

                  s := 'update log_cierre set hora_fin=''' + TimeToStr(time) + ''' where id_cierre=' + ModuloBD.Q1.FieldByName('id_cierre').asstring;
                  PQueryADO(ModuloBD.qSS, s, 'e', '');

                  id_turno            := ModuloBD.Q1.FieldByName('id_turno').asInteger;
                  ID_TURNO_CUADRATURA := id_turno;

               end;

               s := 'UPDATE turno set termino=''' + TimeToStr(time) + ''', subida_cloud=0' + ' where id_turno=' + IntToStr(id_turno)
                  + ' and fecha=''' + DiaFiscalBD + '''';
               PQueryADO(ModuloBD.Q1, s, 'e', 'Cierre Diario:Arqueo');

            end;

            if   GetIP(Host, IP, Err)
            then IP := IP
            else IP := '';

            s := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, fecha, observacion, hora, turno, numero_ip) values ('
               + Id_Operador + ','
               + '''' + MainForm.login + ''','
               + '54,'
               + '''' + DiaFiscalBD + ''','
               + '''El operador ' + MainForm.login + ' ha intentado hacer un cierre desde el PC: ' + COMPUTERNAME + ''','
               + '''' + TimeToStr(time) + ''','
               + IntToStr(id_turno) + ','
               + '''' + IP + ''')';

            PQueryADO(ModuloBD.qSS, s, 'e', '');

            // Grabamos en Log_Cierre
            s := 'insert into log_cierre (id_operador, fecha, hora_inicio, tipo_cierre, caja, id_turno) values ('
               + Id_Operador + ','
               + '''' + DiaFiscalBD + ''','
               + '''' + TimeToStr(time) + ''','
               + '''DIARIO'','
               + '''' + COMPUTERNAME + ''','
               + IntToStr(ID_TURNO_CUADRATURA) + ')';

            PQueryADO(ModuloBD.Q3, s, 'e', '');

            s := 'SELECT @@IDENTITY AS ultimo';
            PQueryADO(ModuloBD.Q3, s, 'o', 'Obteniendo ID_CIERRE');

            txt_idcierre.Text := IntToStr(ModuloBD.Q3.FieldByName('ultimo').asInteger);

         end;

         if   not isBDIntegra
         then exit;

         if Respaldar_Data then begin

            ProgressBar.StepIt;

            StatusBar1.SimpleText := UpperCase('Respaldando la Base de datos por favor Espere...');
            FormatSettings.DateSeparator := '-';

            aux := Diafiscalcory;

            if directoryexists('c:\respaldo') then begin

               s := 'select ubicacion_archivo_bat from conf_sistema';
               PQueryADO(ModuloBD.qSS, s, 'o', '');

               ShellExecute(FrmLogin.Handle,
                            nil,
                            PChar(ModuloBD.qSS.FieldByName('ubicacion_archivo_bat').asstring),
                            nil,
                            nil,
                            SW_HIDE);

               s := '0';

            end
            else s := '1';

            ContinuarCierre := False;

            if s <> '0' then

            if MessageDlg('EL RESPALDO NO SE REALIZÓ, COMUNIQUESE CON SOPORTE. '
                        + chr(13) + chr(13)
                        + '¿Desea continuar con el Cierre? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo
            then begin

               s := 'update parametro set valor = 0 where codigo = 124';
               PQueryADO(ModuloBD.qSS, s, 'e', '');

               exit;

            end
            else ContinuarCierre := True;

            if   not(ContinuarCierre)
            then ShowMessage('RESPALDO GENERADO');

         end;

         if not(CierreTurno) then

         if MULTIPLES_CAJAS then begin

            s := 'select  distinct(nombre_caja) as caja from mesa';
            PQueryADO(ModuloBD.qSS, s, 'o', '');

            while not(ModuloBD.qSS.Eof) do begin

               s := 'select id_cajamultiple from cajas_multiples where upper(nombre_caja)=''' + UpperCase(ModuloBD.qSS.FieldByName('caja').asstring) + '''';
               PQueryADO(ModuloBD.qSS2, s, 'o', '');

               if ModuloBD.qSS2.FieldByName('id_cajamultiple').asstring = '' then begin

                  s := 'INSERT INTO cajas_multiples (nombre_caja,fecha,estado) VALUES ('
                     + '''' + ModuloBD.qSS.FieldByName('caja').asstring + ''','
                     + '''' + DiaFiscalBD + ''','
                     + '0)';

                  PQueryADO(ModuloBD.qSS2, s, 'e', '');

               end;

               ModuloBD.qSS.Next;

            end;

         end;

         ProgressBar.StepIt;
         ProgressBar.StepIt;
         ProgressBar.StepIt;

         FormatSettings.shortdateformat := 'yyyy-mm-dd';
         FormatSettings.DateSeparator   := '-';

         Application.CreateForm(TFrmRptDocAnul, FrmRptDocAnul);

         if   MULTIPLES_CAJAS
         then squery := 'Select * from Doctos_anul DA, mesa M where DA.fecha=''' + DiaFiscalBD + ''' ' + ' and M.nombre_caja = ''' + CAJA + ''' and DA.id_mesa = M.id_mesa'
         else squery := 'Select * from Doctos_anul where fecha=''' + DiaFiscalBD + '''';

         ProgressBar.StepIt;

         ModuloBD.qSS.sql.clear;
         ModuloBD.qSS.sql.add('update receta_ingrediente set id_subreceta=null, subida_cloud=0 where id_subreceta=0');
         ModuloBD.qSS.ExecSQL;

         with ModuloBD.qSS do begin

            sql.clear;
            sql.add('delete from Mesa where ((numero=999) or (numero=999)) and Cerrada is null');
            ExecSQL;

            s := 'select arqueo from conf_sistema';
            PQueryADO(ModuloBD.Q1, s, 'o', 'Cierre Diario:Arqueo');

            if (ModuloBD.Q1.FieldByName('arqueo').asInteger = 1) then begin

              Application.CreateForm(TFrmArqueo, FrmArqueo);
              FrmArqueo.ShowModal;

            end;

            ModuloBD.Q1.Close;

            PreparaConsultaCierre;

            FormatSettings.shortdateformat := 'yyyy-mm-dd';
            FormatSettings.DateSeparator   := '-';

            StatusBar1.SimpleText := UpperCase('PROCESANDO DETALLE DE VENTA (PEDIDO)...');

            sql.clear;

            if   MULTIPLES_CAJAS
            then sql.add('select p.id_pedido from pedido p, mesa m where m.id_mesa=p.id_mesa and upper(m.nombre_caja)=''' + CAJA + ''' and m.cerrada is not null')
            else sql.add('select p.id_pedido from pedido p, mesa m where m.id_mesa=p.id_mesa and m.cerrada is not null');

            open;

            ProgressBar.max := RecordCount;

            while not Eof do begin

               ProgressBar.StepIt;

               s := 'update pedido set cierre_fiscal=1, id_turno=' + IntToStr(id_turno)
                  + ' where id_pedido=' + FieldByName('id_pedido').asstring + ' and id_turno=0';

               PQueryADO(ModuloBD.qSS_Venta, s, 'e', '');

               Next;

            end;

            Close;

            FormatSettings.shortdateformat := 'yyyy-mm-dd';
            FormatSettings.DateSeparator   := '-';

            FrmRptFPago.lblturno.Caption   := 'TURNO: ' + IntToStr(id_turno);

            FrmRptFPago.LblHoracierre.Caption := TimeToStr(time);
            FrmRptFPago.lbloperador.Caption   := NombreOperador;

            StatusBar1.SimpleText := UpperCase('PROCESANDO DETALLE DE MESAS...');

            sql.clear;

            if (CierreTurno) then begin

               if   MULTIPLES_CAJAS
               then sql.add('select id_mesa from mesa where cerrada is not null and upper(nombre_caja)=''' + CAJA + '''')
               else sql.add('select id_mesa from Mesa where Cerrada is not null');

            end
            else begin

               if   MULTIPLES_CAJAS
               then sql.add('select id_mesa from mesa where upper(nombre_caja)=''' + CAJA + '''')
               else sql.add('select id_mesa from mesa');

            end;

            open;

            ProgressBar.max := RecordCount;

            while not Eof do begin

               ProgressBar.StepIt;

               s := 'update mesa set cierre_fiscal=1, id_turno=' + IntToStr(id_turno) + ' where id_mesa=' + FieldByName('id_mesa').asstring
                  + ' and id_turno=0';
               PQueryADO(ModuloBD.qSS_Venta, s, 'e', '');

               Next;

            end;

            StatusBar1.SimpleText := UpperCase('PROCESANDO DETALLE DE FORMAS DE PAGO...');

            sql.clear;

            if (CierreTurno) then begin

               if   MULTIPLES_CAJAS
               then sql.add('select id_mesa from FPago_mesa where id_mesa<0 and upper(nombre_caja)=''' + CAJA + '''')
               else sql.add('select id_mesa from FPago_mesa where id_mesa<0');

               open;

               ProgressBar.max := RecordCount;

               while not Eof do begin

                  ProgressBar.StepIt;

                  if   MULTIPLES_CAJAS
                  then s := 'update fpago_mesa set cierre_fiscal=1, id_turno=' + IntToStr(id_turno) + ' where id_mesa=' + FieldByName('id_mesa').asstring
                          + ' and id_truno=0 and upper(nombre_caja)=''' + CAJA + ''''
                  else s := 'update fpago_mesa set cierre_fiscal=1, id_turno=' + IntToStr(id_turno) + ' where id_mesa=' + FieldByName('id_mesa').asstring + ' and id_turno=0';

                  PQueryADO(ModuloBD.qSS_Venta, s, 'e', '');

                  Next;

               end;

               sql.clear;

               if   MULTIPLES_CAJAS
               then sql.add('select f.id_mesa from FPago_mesa f, Mesa m where Cerrada is not null and m.id_mesa=f.Id_mesa and upper(m.nombre_caja)=''' + CAJA + '''')
               else sql.add('select f.id_mesa from FPago_mesa f, Mesa m where Cerrada is not null and m.id_mesa=f.Id_mesa')

            end
            else begin

               sql.clear;

               if   MULTIPLES_CAJAS
               then sql.add('select id_mesa from FPago_mesa where upper(nombre_caja) = ''' + CAJA + '''')
               else sql.add('select id_mesa from FPago_mesa');

            end;

            open;

            ProgressBar.max := RecordCount;

            while not Eof do begin

               ProgressBar.StepIt;

               if   MULTIPLES_CAJAS
               then s := 'update fpago_mesa set cierre_fiscal=1, id_turno=' + IntToStr(id_turno) + ' where id_mesa=' + FieldByName('id_mesa').asstring
                       + ' and id_turno=0 and upper(nombre_caja)=''' + CAJA + ''''
               else s := 'update fpago_mesa set cierre_fiscal=1, id_turno=' + IntToStr(id_turno) + ' where id_mesa=' + FieldByName('id_mesa').asstring + ' and id_turno=0';

               PQueryADO(ModuloBD.qSS_Venta, s, 'e', '');

               Next;

            end;

            Close;

            if (CierreTurno) then begin

               if MULTIPLES_CAJAS then begin

                  s := 'select id_mesa from mesa where Cerrada is not null and nombre_caja=''' + CAJA + '''';
                  PQueryADO(ModuloBD.qSS_CierraMenu1, s, 'o', '');

                  while not ModuloBD.qSS_CierraMenu1.Eof do begin

                     s := 'select id_menu from menu where id_mesa=' + ModuloBD.qSS_CierraMenu1.FieldByName('id_mesa').asstring;
                     PQueryADO(ModuloBD.qSS_CierraMenu2, s, 'o', '');

                     while not(ModuloBD.qSS_CierraMenu2.Eof) do begin

                        s := 'delete from detalle_menu where id_menu=' + ModuloBD.qSS_CierraMenu2.FieldByName('id_menu').asstring;
                        PQueryADO(ModuloBD.qSS_CierraMenu3, s, 'e', '');

                        s := 'delete from max_detalle_menu where id_menu=' + ModuloBD.qSS_CierraMenu2.FieldByName('id_menu').asstring;
                        PQueryADO(ModuloBD.qSS_CierraMenu3, s, 'e', '');

                        ModuloBD.qSS_CierraMenu2.Next;

                     end;

                     s := 'delete from menu where id_mesa=' + ModuloBD.qSS_CierraMenu1.FieldByName('id_mesa').asstring;
                     PQueryADO(ModuloBD.qSS_CierraMenu2, s, 'e', '');

                     ModuloBD.qSS_CierraMenu1.Next;

                  end;

               end
               else begin

                  s := 'select id_mesa from mesa where Cerrada is not null';
                  PQueryADO(ModuloBD.qSS_CierraMenu1, s, 'o', '');

                  while not ModuloBD.qSS_CierraMenu1.Eof do begin

                     s := 'select id_menu from menu where id_mesa=' + ModuloBD.qSS_CierraMenu1.FieldByName('id_mesa').asstring;
                     PQueryADO(ModuloBD.qSS_CierraMenu2, s, 'o', '');

                     while not(ModuloBD.qSS_CierraMenu2.Eof) do begin

                        s := 'delete from detalle_menu where id_menu=' + ModuloBD.qSS_CierraMenu2.FieldByName('id_menu').asstring;
                        PQueryADO(ModuloBD.qSS_CierraMenu3, s, 'e', '');

                        s := 'delete from max_detalle_menu where id_menu=' + ModuloBD.qSS_CierraMenu2.FieldByName('id_menu').asstring;
                        PQueryADO(ModuloBD.qSS_CierraMenu3, s, 'e', '');

                        ModuloBD.qSS_CierraMenu2.Next;

                     end;

                     s := 'delete from menu where id_mesa=' + ModuloBD.qSS_CierraMenu1.FieldByName('id_mesa').asstring;
                     PQueryADO(ModuloBD.qSS_CierraMenu2, s, 'e', '');

                     ModuloBD.qSS_CierraMenu1.Next;

                  end;

               end

            end
            else
            if MULTIPLES_CAJAS then begin

               s := 'select id_mesa from mesa where nombre_caja=''' + CAJA + '''';
               PQueryADO(ModuloBD.qSS_CierraMenu1, s, 'o', '');

               while not ModuloBD.qSS_CierraMenu1.Eof do begin

                  s := 'select id_menu from menu where id_mesa=' + ModuloBD.qSS_CierraMenu1.FieldByName('id_mesa').asstring;
                  PQueryADO(ModuloBD.qSS_CierraMenu2, s, 'o', '');

                  while not(ModuloBD.qSS_CierraMenu2.Eof) do begin

                     s := 'delete from detalle_menu where id_menu=' + ModuloBD.qSS_CierraMenu2.FieldByName('id_menu').asstring;
                     PQueryADO(ModuloBD.qSS_CierraMenu3, s, 'e', '');

                     s := 'delete from max_detalle_menu where id_menu=' + ModuloBD.qSS_CierraMenu2.FieldByName('id_menu').asstring;
                     PQueryADO(ModuloBD.qSS_CierraMenu3, s, 'e', '');

                     ModuloBD.qSS_CierraMenu2.Next;

                  end;

                  s := 'delete from menu where id_mesa=' + ModuloBD.qSS_CierraMenu1.FieldByName('id_mesa').asstring;
                  PQueryADO(ModuloBD.qSS_CierraMenu2, s, 'e', '');

                  ModuloBD.qSS_CierraMenu1.Next;

               end;

            end
            else begin

               s := 'delete from menu';
               PQueryADO(ModuloBD.qSS_CierraMenu1, s, 'e', '');

               s := 'delete from detalle_menu';
               PQueryADO(ModuloBD.qSS_CierraMenu1, s, 'e', '');

               s := 'delete from max_detalle_menu';
               PQueryADO(ModuloBD.qSS_CierraMenu1, s, 'e', '');

            end;

            if (CierreTurno) then begin

               if MULTIPLES_CAJAS then begin

                  s := 'select c.id_mesa, c.id_operador, c.monto_propina, c.caja, c.id_turno '
                     + 'from control_propinas c, mesa m where c.id_mesa=m.id_mesa and m.cerrada is not NULL and c.caja=''' + CAJA + '''';

                  PQueryADO(ModuloBD.qSS_Propinas1, s, 'o', '');

                  while not(ModuloBD.qSS_Propinas1.Eof) do begin

                     s := 'INSERT INTO control_propinas_hist (id_mesa,id_operador,monto_propina,fecha,caja,id_turno) VALUES ('
                         + ModuloBD.qSS_Propinas1.FieldByName('id_mesa').asstring + ','
                         + ModuloBD.qSS_Propinas1.FieldByName('id_operador').asstring + ','
                         + ModuloBD.qSS_Propinas1.FieldByName('monto_propina').asstring + ','
                         + '''' + DFechaSII + ''','
                         + '''' + ModuloBD.qSS_Propinas1.FieldByName('caja').asstring + ''','
                         + ModuloBD.qSS_Propinas1.FieldByName('id_turno').asstring + ')';

                     PQueryADO(ModuloBD.qSS_Propinas2, s, 'e', '');

                     ModuloBD.qSS_Propinas1.Next;

                  end;

                  s := 'select id_mesa from mesa where Cerrada is not null and nombre_caja=''' + CAJA + '''';

                  PQueryADO(ModuloBD.qSS_Propinas1, s, 'o', '');

                  while not(ModuloBD.qSS_Propinas1.Eof) do begin

                     s := 'delete from control_propinas where id_mesa=' + ModuloBD.qSS_Propinas1.FieldByName('id_mesa').asstring;

                     PQueryADO(ModuloBD.qSS_Propinas2, s, 'e', '');

                     ModuloBD.qSS_Propinas1.Next;

                  end;

               end
               else begin

                  s := 'select c.id_mesa,c.id_operador,c.monto_propina,c.caja,c.id_turno from control_propinas c, mesa m '
                     + 'where c.id_mesa=m.id_mesa and m.cerrada is not NULL';

                  PQueryADO(ModuloBD.qSS_Propinas1, s, 'o', '');

                  while not(ModuloBD.qSS_Propinas1.Eof) do begin

                     s := 'INSERT INTO control_propinas_hist (id_mesa,id_operador,monto_propina,fecha,caja,id_turno) VALUES ('
                        + ModuloBD.qSS_Propinas1.FieldByName('id_mesa').asstring + ','
                        + ModuloBD.qSS_Propinas1.FieldByName('id_operador').asstring + ','
                        + ModuloBD.qSS_Propinas1.FieldByName('monto_propina').asstring + ','
                        + '''' + DFechaSII + ''','
                        + '''' + ModuloBD.qSS_Propinas1.FieldByName('caja').asstring + ''','
                        + ModuloBD.qSS_Propinas1.FieldByName('id_turno').asstring + ')';

                     PQueryADO(ModuloBD.qSS_Propinas2, s, 'e', '');

                     ModuloBD.qSS_Propinas1.Next;

                  end;

                  s := 'select id_mesa from mesa where Cerrada is not NULL';

                  PQueryADO(ModuloBD.qSS_Propinas1, s, 'o', '');

                  while not(ModuloBD.qSS_Propinas1.Eof) do begin

                     s := 'delete from control_propinas where id_mesa=' + ModuloBD.qSS_Propinas1.FieldByName('id_mesa').asstring;

                     PQueryADO(ModuloBD.qSS_Propinas2, s, 'e', '');

                     ModuloBD.qSS_Propinas1.Next;

                  end;

               end;

            end
            else begin

               if MULTIPLES_CAJAS then begin

                  s := 'select c.id_mesa,c.id_operador,c.monto_propina,c.caja,c.id_turno from control_propinas c, mesa m where c.id_mesa=m.id_mesa and c.caja=''' + CAJA + '''';

                  PQueryADO(ModuloBD.qSS_Propinas1, s, 'o', '');

                  while not(ModuloBD.qSS_Propinas1.Eof) do begin

                     s := 'INSERT INTO control_propinas_hist (id_mesa,id_operador,monto_propina,fecha,caja,id_turno) VALUES ('
                        + ModuloBD.qSS_Propinas1.FieldByName('id_mesa').asstring + ','
                        + ModuloBD.qSS_Propinas1.FieldByName('id_operador').asstring + ','
                        + ModuloBD.qSS_Propinas1.FieldByName('monto_propina').asstring + ','
                        + '''' + DFechaSII + ''','
                        + '''' + ModuloBD.qSS_Propinas1.FieldByName('caja').asstring + ''','
                        + ModuloBD.qSS_Propinas1.FieldByName('id_turno').asstring + ')';

                     PQueryADO(ModuloBD.qSS_Propinas2, s, 'e', '');

                     ModuloBD.qSS_Propinas1.Next;

                  end;

                  s := 'select id_mesa from mesa where nombre_caja=''' + CAJA + '''';

                  PQueryADO(ModuloBD.qSS_Propinas1, s, 'o', '');

                  while not(ModuloBD.qSS_Propinas1.Eof) do begin

                     s := 'delete from control_propinas where id_mesa=' + ModuloBD.qSS_Propinas1.FieldByName('id_mesa').asstring;

                     PQueryADO(ModuloBD.qSS_Propinas2, s, 'e', '');

                     ModuloBD.qSS_Propinas1.Next;

                  end;

               end
               else begin

                  s := 'select c.id_mesa,c.id_operador,c.monto_propina,c.caja,c.id_turno from control_propinas c, mesa m '
                     + 'where c.id_mesa=m.id_mesa and m.cerrada is not NULL';

                  PQueryADO(ModuloBD.qSS_Propinas1, s, 'o', '');

                  while not(ModuloBD.qSS_Propinas1.Eof) do begin

                     s := 'INSERT INTO control_propinas_hist (id_mesa,id_operador,monto_propina,fecha,caja,id_turno) VALUES ('
                        + ModuloBD.qSS_Propinas1.FieldByName('id_mesa').asstring + ','
                        + ModuloBD.qSS_Propinas1.FieldByName('id_operador').asstring + ','
                        + ModuloBD.qSS_Propinas1.FieldByName('monto_propina').asstring + ','
                        + '''' + DFechaSII + ''','
                        + '''' + ModuloBD.qSS_Propinas1.FieldByName('caja').asstring + ''','
                        + ModuloBD.qSS_Propinas1.FieldByName('id_turno').asstring + ')';

                     PQueryADO(ModuloBD.qSS_Propinas2, s, 'e', '');

                     ModuloBD.qSS_Propinas1.Next;

                  end;

                  s := 'select id_mesa from mesa where Cerrada is not NULL';
                  PQueryADO(ModuloBD.qSS_Propinas1, s, 'o', '');

                  while not(ModuloBD.qSS_Propinas1.Eof) do begin

                     s := 'delete from control_propinas where id_mesa=' + ModuloBD.qSS_Propinas1.FieldByName('id_mesa').asstring;

                     PQueryADO(ModuloBD.qSS_Propinas2, s, 'e', '');

                     ModuloBD.qSS_Propinas1.Next;

                  end;

               end;

            end;

            if (CierreTurno) then begin

               if MULTIPLES_CAJAS then begin

                  s := 'select s.id, s.id_mesa, s.id_funcionario, s.nsilla, s.pagada, s.id_ventadirecta '
                     + 'from silla_mesa s, mesa m '
                     + 'where s.ID_MESA=m.ID_MESA and m.cerrada is not NULL and m.NOMBRE_CAJA=''' + CAJA + '''';
                  PQueryADO(ModuloBD.Q1, s, 'o', '');

                  while not(ModuloBD.Q1.Eof) do begin

                     s := 'insert into silla_mesa_hist (id_silla_mesa,id_mesa,id_funcionario,nsilla,pagada,id_ventadirecta) VALUES ('
                        + ModuloBD.Q1.FieldByName('id').asstring + ','
                        + ModuloBD.Q1.FieldByName('id_mesa').asstring + ','
                        + '''' + ModuloBD.Q1.FieldByName('id_funcionario').asstring + ''','
                        + ModuloBD.Q1.FieldByName('nsilla').asstring + ','
                        + ModuloBD.Q1.FieldByName('pagada').asstring + ','
                        + ModuloBD.Q1.FieldByName('id_ventadirecta').asstring + ')';

                     PQueryADO(ModuloBD.Q3, s, 'e', '');

                     s := 'select id, nombre_caja, id_silla_mesa from ventadirecta_funcionario where id_silla_mesa=' + ModuloBD.Q1.FieldByName('id').asstring;

                     PQueryADO(ModuloBD.qSS5, s, 'o', '');

                     if ModuloBD.qSS5.FieldByName('id').asstring <> '' then begin

                        s := 'insert into ventadirecta_funcionario_hist (id_vdf,nombre_caja,id_silla_mesa) values ('
                           + ModuloBD.qSS5.FieldByName('id').asstring + ','
                           + '''' + ModuloBD.qSS5.FieldByName('nombre_caja').asstring + ''','
                           + ModuloBD.qSS5.FieldByName('id_silla_mesa').asstring + ')';

                        PQueryADO(ModuloBD.Q3, s, 'e', '');

                     end;

                     ModuloBD.Q1.Next;

                  end;

                  s := 'select id_mesa from mesa where cerrada is not null and nombre_caja=''' + CAJA + '''';
                  PQueryADO(ModuloBD.Q1, s, 'o', '');

                  while not(ModuloBD.Q1.Eof) do begin

                     s := 'select id from silla_mesa where id_mesa=' + ModuloBD.Q1.FieldByName('id_mesa').asstring;

                     PQueryADO(ModuloBD.qSS5, s, 'o', '');

                     if ModuloBD.qSS5.FieldByName('id').asstring <> '' then begin

                        s := 'delete from ventadirecta_funcionario where id_silla_mesa=' + ModuloBD.qSS5.FieldByName('id').asstring;

                        PQueryADO(ModuloBD.Q3, s, 'e', '');

                     end;

                     if ModuloBD.Q1.FieldByName('id_mesa').asstring <> '' then begin

                        s := 'delete from silla_mesa where id_mesa=' + ModuloBD.Q1.FieldByName('id_mesa').asstring;

                        PQueryADO(ModuloBD.Q3, s, 'e', '');

                     end;

                     ModuloBD.Q1.Next;

                  end;

               end
               else begin

                  s := 'select s.id, s.id_mesa, s.id_funcionario, s.nsilla, s.pagada, s.id_ventadirecta '
                     + 'from silla_mesa s, mesa m '
                     + 'where s.ID_MESA=m.ID_MESA and m.cerrada is not NULL';

                  PQueryADO(ModuloBD.Q1, s, 'o', '');

                  while not(ModuloBD.Q1.Eof) do begin

                     s := 'insert into silla_mesa_hist (id_silla_mesa,id_mesa,id_funcionario,nsilla,pagada,id_ventadirecta) VALUES ('
                        + ModuloBD.Q1.FieldByName('id').asstring + ','
                        + ModuloBD.Q1.FieldByName('id_mesa').asstring + ','
                        + '''' + ModuloBD.Q1.FieldByName('id_funcionario').asstring + ''','
                        + ModuloBD.Q1.FieldByName('nsilla').asstring + ','
                        + ModuloBD.Q1.FieldByName('pagada').asstring + ','
                        + ModuloBD.Q1.FieldByName('id_ventadirecta').asstring + ')';

                     PQueryADO(ModuloBD.Q3, s, 'e', '');

                     s := 'select id, nombre_caja, id_silla_mesa from ventadirecta_funcionario where id_silla_mesa=' + ModuloBD.Q1.FieldByName('id').asstring;

                     PQueryADO(ModuloBD.qSS5, s, 'o', '');

                     if ModuloBD.qSS5.FieldByName('id').asstring <> '' then begin

                        s := 'insert into ventadirecta_funcionario_hist (id_vdf,nombre_caja,id_silla_mesa) values ('
                           + ModuloBD.qSS5.FieldByName('id').asstring + ','
                           + '''' + ModuloBD.qSS5.FieldByName('nombre_caja').asstring + ''','
                           + ModuloBD.qSS5.FieldByName('id_silla_mesa').asstring + ')';

                        PQueryADO(ModuloBD.Q3, s, 'e', '');

                     end;

                     ModuloBD.Q1.Next;

                  end;

                  s := 'select id_mesa from mesa where cerrada is not null';
                  PQueryADO(ModuloBD.Q1, s, 'o', '');

                  while not(ModuloBD.Q1.Eof) do begin

                     s := 'select id from silla_mesa where id_mesa=' + ModuloBD.Q1.FieldByName('id_mesa').asstring;

                     PQueryADO(ModuloBD.qSS5, s, 'o', '');

                     if ModuloBD.qSS5.FieldByName('id').asstring <> '' then begin

                        s := 'delete from ventadirecta_funcionario where id_silla_mesa=' + ModuloBD.qSS5.FieldByName('id').asstring;

                        PQueryADO(ModuloBD.Q3, s, 'e', '');

                     end;

                     if ModuloBD.Q1.FieldByName('id_mesa').asstring <> '' then begin

                        s := 'delete from silla_mesa where id_mesa=' + ModuloBD.Q1.FieldByName('id_mesa').asstring;

                        PQueryADO(ModuloBD.Q3, s, 'e', '');

                     end;

                     ModuloBD.Q1.Next;

                  end;

               end;

            end
            else begin

               if MULTIPLES_CAJAS then begin

                  s := 'select s.id, s.id_mesa, s.id_funcionario, s.nsilla, s.pagada, s.id_ventadirecta '
                     + 'from silla_mesa s, mesa m where s.ID_MESA=m.ID_MESA and m.NOMBRE_CAJA=''' + CAJA + '''';

                  PQueryADO(ModuloBD.Q1, s, 'o', '');

                  while not(ModuloBD.Q1.Eof) do begin

                     s := 'insert into silla_mesa_hist (id_silla_mesa,id_mesa,id_funcionario,nsilla,pagada,id_ventadirecta) VALUES ('
                        + ModuloBD.Q1.FieldByName('id').asstring + ','
                        + ModuloBD.Q1.FieldByName('id_mesa').asstring + ','
                        + '''' + ModuloBD.Q1.FieldByName('id_funcionario').asstring + ''','
                        + ModuloBD.Q1.FieldByName('nsilla').asstring + ','
                        + ModuloBD.Q1.FieldByName('pagada').asstring + ','
                        + ModuloBD.Q1.FieldByName('id_ventadirecta').asstring + ')';

                     PQueryADO(ModuloBD.Q3, s, 'e', '');

                     s := 'select id, nombre_caja, id_silla_mesa from ventadirecta_funcionario where id_silla_mesa=' + ModuloBD.Q1.FieldByName('id').asstring;

                     PQueryADO(ModuloBD.qSS5, s, 'o', '');

                     if ModuloBD.qSS5.FieldByName('id').asstring <> '' then begin

                        s := 'insert into ventadirecta_funcionario_hist (id_vdf,nombre_caja,id_silla_mesa) values ('
                           + ModuloBD.qSS5.FieldByName('id').asstring + ','
                           + '''' + ModuloBD.qSS5.FieldByName('nombre_caja').asstring + ''','
                           + ModuloBD.qSS5.FieldByName('id_silla_mesa').asstring + ')';

                        PQueryADO(ModuloBD.Q3, s, 'e', '');

                     end;

                     ModuloBD.Q1.Next;

                  end;

                  s := 'select id_mesa from mesa where nombre_caja=''' + CAJA + '''';

                  PQueryADO(ModuloBD.Q1, s, 'o', '');

                  while not(ModuloBD.Q1.Eof) do begin

                     s := 'select id from silla_mesa where id_mesa=' + ModuloBD.Q1.FieldByName('id_mesa').asstring;
                     PQueryADO(ModuloBD.qSS5, s, 'o', '');

                     if ModuloBD.qSS5.FieldByName('id').asstring <> '' then begin

                        s := 'delete from ventadirecta_funcionario where id_silla_mesa=' + ModuloBD.qSS5.FieldByName('id').asstring;

                        PQueryADO(ModuloBD.Q3, s, 'e', '');

                     end;

                     if ModuloBD.Q1.FieldByName('id_mesa').asstring <> '' then begin

                        s := 'delete from silla_mesa where id_mesa=' + ModuloBD.Q1.FieldByName('id_mesa').asstring;

                        PQueryADO(ModuloBD.Q3, s, 'e', '');

                     end;

                     ModuloBD.Q1.Next;

                  end;

               end
               else begin

                  s := 'select s.id, s.id_mesa, s.id_funcionario, s.nsilla, s.pagada, s.id_ventadirecta from silla_mesa s, mesa m where s.ID_MESA=m.ID_MESA';

                  PQueryADO(ModuloBD.Q1, s, 'o', '');

                  while not(ModuloBD.Q1.Eof) do begin

                     s := 'insert into silla_mesa_hist (id_silla_mesa,id_mesa,id_funcionario,nsilla,pagada,id_ventadirecta) VALUES ('
                        + ModuloBD.Q1.FieldByName('id').asstring + ','
                        + ModuloBD.Q1.FieldByName('id_mesa').asstring + ','
                        + '''' + ModuloBD.Q1.FieldByName('id_funcionario').asstring + ''','
                        + ModuloBD.Q1.FieldByName('nsilla').asstring + ','
                        + ModuloBD.Q1.FieldByName('pagada').asstring + ','
                        + ModuloBD.Q1.FieldByName('id_ventadirecta').asstring + ')';

                     PQueryADO(ModuloBD.Q3, s, 'e', '');

                     s := 'select id, nombre_caja, id_silla_mesa from ventadirecta_funcionario where id_silla_mesa=' + ModuloBD.Q1.FieldByName('id').asstring;

                     PQueryADO(ModuloBD.qSS5, s, 'o', '');

                     if ModuloBD.qSS5.FieldByName('id').asstring <> '' then begin

                        s := 'insert into ventadirecta_funcionario_hist (id_vdf,nombre_caja,id_silla_mesa) values ('
                           + ModuloBD.qSS5.FieldByName('id').asstring + ','
                           + '''' + ModuloBD.qSS5.FieldByName('nombre_caja').asstring + ''','
                           + ModuloBD.qSS5.FieldByName('id_silla_mesa').asstring + ')';

                        PQueryADO(ModuloBD.Q3, s, 'e', '');

                     end;

                     ModuloBD.Q1.Next;

                  end;

                  s := 'select id_mesa from mesa';

                  PQueryADO(ModuloBD.Q1, s, 'o', '');

                  while not(ModuloBD.Q1.Eof) do begin

                     s := 'select id from silla_mesa where id_mesa=' + ModuloBD.Q1.FieldByName('id_mesa').asstring;

                     PQueryADO(ModuloBD.qSS5, s, 'o', '');

                     if ModuloBD.qSS5.FieldByName('id').asstring <> '' then begin

                        s := 'delete from ventadirecta_funcionario where id_silla_mesa=' + ModuloBD.qSS5.FieldByName('id').asstring;

                        PQueryADO(ModuloBD.Q3, s, 'e', '');

                     end;

                     if ModuloBD.Q1.FieldByName('id_mesa').asstring <> '' then begin

                        s := 'delete from silla_mesa where id_mesa=' + ModuloBD.Q1.FieldByName('id_mesa').asstring;

                        PQueryADO(ModuloBD.Q3, s, 'e', '');

                     end;

                     ModuloBD.Q1.Next;

                  end;

               end;

            end;

            sql.clear;

            if (CierreTurno) then begin

               if   MULTIPLES_CAJAS
               then sql.add('update mesa set cierre_fiscal=1 where Cerrada is not null and nombre_caja=''' + CAJA + '''')
               else sql.add('update mesa set cierre_fiscal=1 where Cerrada is not null')

            end
            else begin

               if   MULTIPLES_CAJAS
               then sql.add('update mesa set cierre_fiscal=1 where nombre_caja=''' + CAJA + '''')
               else sql.add('update mesa set cierre_fiscal=1');

            end;

            ExecSQL;

            sql.clear;
            sql.add('delete from producto where nombre is null');
            ExecSQL;

         end;


         if tipo = 'diario' then begin

            if MULTIPLES_CAJAS then begin

               s := 'update cajas_multiples set estado=1 where upper(nombre_caja)=''' + UpperCase(CAJA) + ''' and fecha=''' + DiaFiscalBD + '''';

               PQueryADO(ModuloBD.qSS, s, 'e', '');

            end;

            ULTIMA_CAJA := False;

            s := 'select count(id_cajamultiple) as cuantos from cajas_multiples where estado=0 and fecha=''' + DiaFiscalBD + '''';

            PQueryADO(ModuloBD.qSS, s, 'o', '');

            if ModuloBD.qSS.FieldByName('cuantos').asInteger = 0 then begin

               ULTIMA_CAJA := True;
               FormatSettings.shortdateformat := 'yyyy-mm-dd';
               FormatSettings.DateSeparator   := '-';

               if not(NO_HACER_REBAJES_VENTA) then begin

                  StatusBar1.SimpleText := UpperCase('TRASPASANDO REBAJE POR VENTAS ...');
                  Application.ProcessMessages;

                  // aqui llamar al procedimiento almacenado. 31/07/2024

                  //PQueryADO(ModuloBD.qSS, 'SET LOCK_TIMEOUT 6000', 'e', '');

                  ModuloBD.sp_generico.ProcedureName  := 'SP_RebajeXVenta';
                  ModuloBD.sp_generico.ExecProc;

                  //PQueryADO(ModuloBD.qSS, 'SET LOCK_TIMEOUT 6000', 'e', '');

                  ModuloBD.sp_generico.ProcedureName  := 'SP_TablaRebaje';
                  ModuloBD.sp_generico.ExecProc;

                  //PQueryADO(ModuloBD.qSS, 'SET LOCK_TIMEOUT 6000', 'e', '');

                  //ModuloBD.sp_generico.ProcedureName  := 'SP_UpdateStockBodega';
                  //ModuloBD.sp_generico.CommandTimeout := 120;
                  //ModuloBD.sp_generico.ExecProc;

                  // proceso manual, select detmovart_tmp - 18/03/2025
                  s := 'select id_articulo, id_bodega, sum(cantidad) as cant, id_centroingreso '
                     + ' from detmovart_tmp group by id_articulo, id_bodega, id_centroingreso';

                  PQueryADO(ModuloBD.qSS_Rebaje, s, 'o', '');

                  while not ModuloBD.qSS_Rebaje.Eof do begin

                     Id_Articulo := ModuloBD.qSS_Rebaje.FieldByName('id_articulo').AsInteger;
                     cant        := ModuloBD.qSS_Rebaje.FieldByName('cant').AsFloat;
                     id_bodega   := ModuloBD.qSS_Rebaje.FieldByName('id_bodega').AsInteger;

                     RebajaStockBodega(Id_Articulo, id_bodega, cant * -1);

                     ModuloBD.qSS_Rebaje.Next;

                  end;

                  //PQueryADO(ModuloBD.qSS, 'SET LOCK_TIMEOUT 6000', 'e', '');

                  ModuloBD.sp_generico.ProcedureName  := 'SP_DetmovartTMP';
                  ModuloBD.sp_generico.ExecProc;

                  StatusBar1.SimpleText := UpperCase('CONSOLIDANDO MERMAS DESDE EL PUNTO DE VENTA ...');

                  Consolidacion_Mermas();

                  StatusBar1.SimpleText := UpperCase('TRASPASANDO REBAJE POR CONSUMOS DIRECTOS ...');

                  s := 'select CD.fecha,CD.id_bodega,D.id_articulo, sum(D.cantidad) as totalconsumo, CU.id_unid_inventario '
                     + 'from consumo_directo CD, detalle_consumo_directo D, conversion_unid CU '
                     + 'where D.id_articulo=CU.id_articulo and CD.fecha = ''' + DiaFiscalBD
                     + ''' and CD.id_consumodirecto=D.id_consumodirecto '
                     + ' group by D.id_articulo,CD.id_bodega, CD.fecha, CU.id_unid_inventario';

                  PQueryADO(ModuloBD.Q3, s, 'o', '');

                  while not ModuloBD.Q3.Eof do begin

                     s := 'insert into rebaje (id_articulo, cantidad, fecha, tipo_rebaje, id_unid_inventario, id_borigen, descripcion) values ('
                        + ModuloBD.Q3.FieldByName('id_articulo').asstring + ','
                        + Format('%12.2f', [ModuloBD.Q3.FieldByName('totalconsumo').AsFloat]) + ','
                        + '''' + ModuloBD.Q3.FieldByName('fecha').asstring + ''','
                        + '3,'
                        + ModuloBD.Q3.FieldByName('id_unid_inventario').asstring + ','
                        + ModuloBD.Q3.FieldByName('id_bodega').asstring + ','
                        + '''Rebaje X Consumos Directos'')';

                     PQueryADO(ModuloBD.qSS, s, 'e', '');

                     ModuloBD.Q3.Next;

                  end;

                  StatusBar1.SimpleText := UpperCase('TRASPASANDO REBAJE POR MERMAS ...');

                  s := 'select T.fecha, T.id_borigen, DT.id_articulo, sum(DT.cantidad) as totalmerma, DT.unid, CU.id_unid_inventario '
                     + 'from transferencia T, detalle_transferencia DT, conversion_unid CU '
                     + 'where T.id_transferencia=DT.id_transferencia and T.fecha=''' + DiaFiscalBD + ''' and T.id_merma <> 0 '
                     + 'and DT.id_articulo=CU.id_articulo '
                     + 'group by DT.id_articulo, T.id_borigen, T.fecha, DT.unid, CU.id_unid_inventario ';

                  PQueryADO(ModuloBD.Q3, s, 'o', 'Buscando Rebajes X Mermas');

                  while not ModuloBD.Q3.Eof do begin

                     s := 'insert into rebaje (id_articulo, cantidad, fecha, tipo_rebaje, id_unid_inventario, id_borigen,descripcion) values ('
                        + ModuloBD.Q3.FieldByName('id_articulo').asstring + ','
                        + Format('%12.2f', [ModuloBD.Q3.FieldByName('totalmerma').AsFloat]) + ','
                        + '''' + ModuloBD.Q3.FieldByName('fecha').asstring + ''','
                        + '-1,' + ModuloBD.Q3.FieldByName('id_unid_inventario').asstring + ','
                        + ModuloBD.Q3.FieldByName('id_borigen').asstring + ','
                        + '''Rebaje X Mermas'')';

                     PQueryADO(ModuloBD.qSS, s, 'e', 'Insertando Rebajes X Mermas');

                     ModuloBD.Q3.Next;

                  end;

               end;

               s := 'select * from codigo_barra';

               PQueryADO(ModuloBD.Q3, s, 'o', '');

               while not ModuloBD.Q3.Eof do begin

                  s := 'insert into codigo_barra_hist (id_codigobarra,id_mesa,codigo_barra,fecha) values ('
                     + ModuloBD.Q3.FieldByName('id_codigobarra').asstring + ','
                     + ModuloBD.Q3.FieldByName('id_mesa').asstring + ','
                     + '''' + ModuloBD.Q3.FieldByName('codigo_barra').asstring + ''','
                     + '''' + DFechaSII + ''')';

                  PQueryADO(ModuloBD.qSS, s, 'e', '');

                  ModuloBD.Q3.Next;

               end;

               s := 'delete from codigo_barra';

               PQueryADO(ModuloBD.Q3, s, 'e', '');

               s := 'select * from pedidos_codigo_barra';

               PQueryADO(ModuloBD.Q3, s, 'o', '');

               while not ModuloBD.Q3.Eof do begin

                  s := 'insert into pedidos_codbarra_hist (id_codigobarra,id_pedido,cantidad,id_bodega_rebaje, cantidad_entregada,hora_entrega) values ('
                     + ModuloBD.Q3.FieldByName('id_codigobarra').asstring + ','
                     + ModuloBD.Q3.FieldByName('id_pedido').asstring + ','
                     + ModuloBD.Q3.FieldByName('cantidad').asstring + ','
                     + ModuloBD.Q3.FieldByName('id_bodega_rebaje').asstring + ','
                     + ModuloBD.Q3.FieldByName('cantidad_entregada').asstring + ','
                     + '''' + ModuloBD.Q3.FieldByName('hora_entrega').asstring + ''')';

                  PQueryADO(ModuloBD.qSS, s, 'e', '');

                  ModuloBD.Q3.Next;

               end;

               s := 'delete from pedidos_codigo_barra';

               PQueryADO(ModuloBD.Q3, s, 'e', '');

               // Ranchos no consumidos 16/11/2021
               if USA_RANCHOS_AVANZADO then begin

                  FormatSettings.ShortTimeFormat := 'hh:mm:ss';
                  FormatSettings.TimeSeparator   := ':';

                  s := 'select cant_programado_hipo, cant_programado_normal, cant_consumo_hipo, cant_consumo_normal '
                     + 'from control_ranchos_diarios where fecha=''' + DiaFiscalBD + '''';

                  PQueryADO(ModuloBD.qSS, s, 'o', '');

                  CantProgHipo      := ModuloBD.qSS.FieldByName('cant_programado_hipo').AsFloat;
                  CantProgNormal    := ModuloBD.qSS.FieldByName('cant_programado_normal').AsFloat;
                  CantProgramados   := CantProgHipo + CantProgNormal;
                  CantConsumoHipo   := ModuloBD.qSS.FieldByName('cant_consumo_hipo').AsFloat;
                  CantConsumoNormal := ModuloBD.qSS.FieldByName('cant_consumo_normal').AsFloat;
                  CantConsumidos    := CantConsumoHipo + CantConsumoNormal;

                  CantRanchosFaltantes := CantProgramados - CantConsumidos;

                  s := 'select sum(cantidad) as total_rancho, p.id_producto, pr.CLASEPRODUCTO, pr.ID_PRODUCTO as CodProdHipo '
                     + 'from pedido p RIGHT JOIN producto pr ON p.id_producto=pr.id_producto '
                     + 'where pr.RANCHO_HIPOCALORICO=1 '
                     + 'group by p.id_producto, pr.claseproducto, pr.id_producto';

                  PQueryADO(ModuloBD.qSS, s, 'o', '');

                  TotalRanchosHipo := ModuloBD.qSS.FieldByName('total_rancho').AsFloat;
                  IdProdHipo       := ModuloBD.qSS.FieldByName('CodProdHipo').asInteger;
                  IdClaseHipo      := ModuloBD.qSS.FieldByName('claseproducto').asInteger;

                  s := 'select sum(cantidad) as total_rancho, p.id_producto, pr.CLASEPRODUCTO , pr.ID_PRODUCTO as CodProdNormal '
                     + 'from pedido p RIGHT JOIN producto pr ON p.id_producto=pr.id_producto '
                     + 'where pr.RANCHO_NORMAL=1 '
                     + 'group by p.id_producto, pr.claseproducto, pr.id_producto';

                  PQueryADO(ModuloBD.qSS, s, 'o', '');

                  TotalRanchosNormal := ModuloBD.qSS.FieldByName('total_rancho').AsFloat;
                  IdProdNormal       := ModuloBD.qSS.FieldByName('CodProdNormal').asInteger;
                  IdClaseNormal      := ModuloBD.qSS.FieldByName('claseproducto').asInteger;
                  CantARebajarHipo   := CantProgHipo - TotalRanchosHipo;
                  CantARebajarNormal := CantProgNormal - TotalRanchosNormal;

                  { dr busca el nombre de una caja }
                  s := 'select top 1 nombre_caja from mesa';

                  PQueryADO(ModuloBD.qSS, s, 'o', '');

                  NombreCajaRancho := ModuloBD.qSS.FieldByName('nombre_caja').asstring;

                  s := 'select id_comision, url_api_funcionarios_pdv from conf_sistema';

                  PQueryADO(ModuloBD.qSS4, s, 'o', '');

                  Id_comision := ModuloBD.qSS4.FieldByName('id_comision').asstring;

                  if   URL_API_FUNCIONARIOS = ''
                  then URL_API_FUNCIONARIOS := ModuloBD.qSS4.FieldByName('url_api_funcionarios_pdv').asstring;

                  s := 'select id_producto,precio1,claseproducto from producto where upper(descripcion)=''RANCHO NO CONSUMIDO''';

                  PQueryADO(ModuloBD.qSS1, s, 'o', '');

                  if ModuloBD.qSS1.FieldByName('id_producto').asstring = '' then begin

                     IdProductoRancho := 1;
                     PrecioRancho     := 2000;
                     IdClaseProducto  := 1;

                  end
                  else
                  begin

                     IdProductoRancho := ModuloBD.qSS1.FieldByName('id_producto').asInteger;
                     PrecioRancho     := ModuloBD.qSS1.FieldByName('precio1').asInteger;
                     IdClaseProducto  := ModuloBD.qSS1.FieldByName('claseproducto').asInteger;

                  end;

                  // se busca la bodega, centro entrega en la clase_prod_cfg
                  s := 'select id_bodega,id_centroentrega from clase_prod_cfg where id_claseproducto=' + IntToStr(IdClaseProducto)
                     + ' and id_periodoatencion=1 and id_centroingreso=1';

                  PQueryADO(ModuloBD.qSS1, s, 'o', '');

                  IdBodegaRancho  := ModuloBD.qSS1.FieldByName('id_bodega').asInteger;
                  IdCentroEntrega := ModuloBD.qSS1.FieldByName('id_centroentrega').asInteger;

                  // se busca el cingreso_pos
                  s := 'select id_centroingreso from centro_ingreso where upper(caja_asociada)=''' + UpperCase(NombreCajaRancho) + '''';

                  PQueryADO(ModuloBD.qSS1, s, 'o', '');

                  CIngresoPOS := ModuloBD.qSS1.FieldByName('id_centroingreso').asInteger;

                  // se busca id del rancho
                  s := 'select id_tipopago from tipo_pago where upper(nombre)=''RANCHO''';

                  PQueryADO(ModuloBD.qSS1, s, 'o', '');

                  IdTipoPagoRancho := ModuloBD.qSS1.FieldByName('id_tipopago').asInteger;

                  ConsultaDia := EncodeDateTime(strtoint(copy(DiaFiscalBD, 1, 4)),
                                                strtoint(copy(DiaFiscalBD, 6, 2)),
                                                strtoint(copy(DiaFiscalBD, 9, 2)),
                                                strtoint(copy('00:00:00', 1, 2)),
                                                strtoint(copy('00:00:00', 4, 2)),
                                                strtoint(copy('00:00:00', 7, 2)), 0);

                  s := 'select c.id_padre, count(c.id_centrocosto) as cuantos, c.id_centrocosto  from rancho_dias r, clientes c '
                     + 'WHERE r.ID_CLIENTE not IN (select id_cliente from credito_cliente where fecha=''' + DiaFiscalBD + ''') '
                     + 'and r.' + DevuelveDia(DayOfWeek(ConsultaDia)) + '=1 and r.id_cliente=c.id_cliente '
                     + 'group by c.id_padre, c.id_centrocosto';

                  PQueryADO(ModuloBD.qCierreRanchos, s, 'o', '');

                  while not(ModuloBD.qCierreRanchos.Eof) do begin

                     CantProdRancho := ModuloBD.qCierreRanchos.FieldByName('cuantos').AsFloat;

                     s := 'insert into mesa (creador, abierta, cerrada, numero, invitados, consumo, descuento, propina, tipo_docto,'
                        + 'ndoc, estado, id_cliente, id_tipoventa, tdocto, id_centroingreso, fecha_sistema, nombre_caja, cierre_fiscal,'
                        + 'id_comision, centralizado, id_turno) '
                        + ' values ('
                        + IntToStr(ID_OPERADOR_CIERRE) + ','''
                        + TimeToStr(time) + ''','''
                        + TimeToStr(time) + ''','
                        + '1,1,0,0,0,'
                        + '''S/D'',0,''A'',1,1,0,1,'
                        + '''' + datetostr(date) + ''','
                        + '''' + NombreCajaRancho + ''',1,'
                        + '''' + id_comision + ''', 1,'
                        + IntToStr(id_turno) +')';

                     PQueryADO(ModuloBD.qSS, s, 'e', '');

                     s := 'SELECT @@IDENTITY AS ultimo';

                     PQueryADO(ModuloBD.qSS2, s, 'o', '');

                     IdMesaRancho := ModuloBD.qSS2.FieldByName('ultimo').asInteger;

                     s := 'insert into Pedido (Id_mesa, NSilla, Id_operador, Id_producto, cantidad, id_periodoatencion,'
                        + 'preciounit, hora, id_centroIngreso, Estado, id_bodega, id_centroentrega, hora_fin_preparacion,'
                        + 'cierre_fiscal, id_productopadre, id_pedidopadre, id_menuespecial, id_pedido_me, id_cambio,'
                        + 'id_cocinero, est_visualizador, id_comision, centralizado, id_turno) values('
                        + IntToStr(IdMesaRancho) + ','
                        + '1,'
                        + IntToStr(ID_OPERADOR_CIERRE) + ','
                        + IntToStr(IdProductoRancho) + ','
                        + FloatToStr(CantProdRancho) + ',1,'
                        + IntToStr(PrecioRancho) + ','
                        + '''' + TimeToStr(time) + ''','
                        + '1,''E'','
                        + IntToStr(IdBodegaRancho) + ','
                        + IntToStr(IdCentroEntrega) + ','
                        + '''' + TimeToStr(time) + ''','
                        + '1,0,0,0,0,0,0,1,'
                        + '''' + id_comision + ''', 1,'
                        + IntToStr(id_turno) +')';

                     PQueryADO(ModuloBD.qSS, s, 'e', '');

                     s := 'update mesa set consumo=' + FloatToStr(CantProdRancho * PrecioRancho) + ' where id_mesa=' + IntToStr(IdMesaRancho);

                     PQueryADO(ModuloBD.qSS, s, 'e', '');

                     s := 'insert into fpago_mesa (id_mesa, tipo_pago, monto, id_tipopago, id_centroingreso, nombre_caja,'
                        + 'cingreso_pos, id_operador, id_centrocosto, cierre_fiscal, id_comision, centralizado, id_turno) values ('
                        + IntToStr(IdMesaRancho) + ','
                        + '''RANCHO'','
                        + FloatToStr(CantProdRancho * PrecioRancho) + ','
                        + IntToStr(IdTipoPagoRancho) + ','
                        + '1,'
                        + '''' + NombreCajaRancho + ''','
                        + IntToStr(CIngresoPOS) + ','
                        + IntToStr(ID_OPERADOR_CIERRE) + ','
                        + '1,1,'
                        + '''' + id_comision + ''', 1,'
                        + IntToStr(id_turno) +')';

                     PQueryADO(ModuloBD.qSS2, s, 'e', '');

                     s := 'insert into credito_cliente (id_cliente,fecha,facturado,id_mesa,id_docto,'
                        + 'pagado,monto,id_centrocosto,id_convenio,rancho) values ('
                        + '1,'''
                        + DiaFiscalBD + ''','
                        + '0,'
                        + IntToStr(IdMesaRancho) + ','
                        + '-1,0,'
                        + FloatToStr(CantProdRancho * PrecioRancho) + ','
                        + ModuloBD.qCierreRanchos.FieldByName('id_centrocosto').asstring + ','
                        + '1,1)';

                     PQueryADO(ModuloBD.qSS, s, 'e', '');

                     JSON := '{}';

                     NombreLog := ExtractFilePath(ParamStr(0)) + 'LogAPI_FOLIOS_RANCHOS.txt';

                     AssignFile(ArchLog, NombreLog);
                        {$I-}
                     Append(ArchLog);
                        {$I+}

                     if   IOResult <> 0
                     then Rewrite(ArchLog);

                     WriteLn(ArchLog, datetostr(date) + ' - ' + TimeToStr(time));
                     WriteLn(ArchLog, 'Proceso: ObtieneFolioRanchoNoConsumido');

                     ArmaURL := URL_API_FUNCIONARIOS + '/Comision/correlativoBoleta/?id_comision=' + Id_comision;

                     RESTRequest.ResetToDefaults;
                     RESTResponse.ResetToDefaults;
                     RESTClient.ResetToDefaults;

                     RESTClient.BaseURL := ArmaURL;

                     RESTRequest.Method := TRESTRequestMethod.rmPOST;

                     RESTRequest.Params.clear;

                     RESTRequest.Params.AddItem('Connection', 'Keep-Alive', TRESTRequestParameterKind.pkHTTPHEADER, [poDoNotEncode]);
                     RESTRequest.Params.AddItem('Content-Type', 'application/json', pkHTTPHEADER, [poDoNotEncode]);
                     RESTRequest.Params.AddItem('Accept', 'application/json', pkHTTPHEADER, [poDoNotEncode]);
                     RESTRequest.Params.AddItem('body', JSON, pkREQUESTBODY, [poDoNotEncode]);

                     RESTResponse.ContentType  := 'application/json';

                     RESTClient.Params.AddItem('Connection', 'Keep-Alive', TRESTRequestParameterKind.pkHTTPHEADER, [poDoNotEncode]);
                     RESTClient.ReadTimeout    := 60000;
                     RESTClient.ConnectTimeout := 60000;

                     RESTRequest.Response := RESTResponse;

                     try

                        RESTRequest.Execute;

                        MainForm.Caption := 'Conectando con la API de funcionarios...';

                        Memo2.Lines.Text := RESTResponse.Content;

                        tmpJson := TJsonObject.ParseJSONValue(Memo2.Lines.Text) as TJsonObject;

                        Memo2.Lines.Text := tmpJson.Format(2);

                        FreeAndNil(tmpJson);

                        fJSONObj := TJsonObject.ParseJSONValue(RESTResponse.Content) as TJsonObject;

                        resultado := Memo2.Lines.Text;

                        Status := fJSONObj.GetValue<String>('success');

                        correlativo := fJSONObj.GetValue<String>('correlativo');

                     except

                        on E: Exception do
                        begin

                           ShowMessage('ERROR: No se pudo conectar con la API.'+CHR(13)
                                     + 'Respuesta: '+E.Message+CHR(13)
                                     + 'Por favor, intente nuevamente.');

                           Writeln(ArchLog,DateToStr(Date)+' - '+TimeToStr(Time));

                           Writeln(ArchLog, E.Message);

                           resultado := '';

                        end;

                     end;

                     WriteLn(ArchLog, 'ID_MESA: ' + IntToStr(IdMesaRancho) + ' ' + resultado);
                     WriteLn(ArchLog, '--------------------------------------------------------------------------------------');
                     CloseFile(ArchLog);

                     FolioManual := False;
                     MainForm.Caption := '';

                     if resultado = '' then begin

                        ShowMessage('Se ha producido un error en la comunicación con la API de folios.' + chr(13) + 'Se imprimira un folio manual.');

                        FolioManual := True;

                     end
                     else begin

                        JSON_RETORNADO := resultado;

                        if strtoint(Status) = 1 then begin

                           NUMERO_FOLIO_RANCHO := strtoint(correlativo);

                           FolioManual := False;

                        end
                        else begin

                           ShowMessage('Se ha producido un error en la información enviada a la API de folios.' + chr(13) + 'Se imprimira un folio manual.');

                           FolioManual := True;

                        end;

                     end;

                     if FolioManual then begin

                        s := 'select correlativo from Tipo_docto where id_tipoDocto=1';
                        PQueryADO(ModuloBD.qSS2, s, 'o', '');

                        NUMERO_FOLIO_RANCHO := ModuloBD.qSS2.FieldByName('correlativo').asInteger;

                     end;

                     PrintCuenta(IdMesaRancho);

                     PrintCuenta(IdMesaRancho);

                     ModuloBD.qCierreRanchos.Next;

                  end;

                  s := 'insert into mesa (creador, abierta, cerrada, numero, invitados, consumo, descuento, propina, tipo_docto,'
                     + 'ndoc, estado, id_cliente, id_tipoventa, tdocto, id_centroingreso, fecha_sistema, nombre_caja, cierre_fiscal,'
                     + 'id_comision, centralizado, id_turno) '
                     + ' values ('
                     + IntToStr(ID_OPERADOR_CIERRE) + ','''
                     + TimeToStr(time) + ''','''
                     + TimeToStr(time) + ''','
                     + '1,1,0,0,0,'
                     + '''S/D'',0,''A'',1,1,0,1,'
                     + '''' + datetostr(date) + ''','
                     + '''' + NombreCajaRancho + ''',1,'
                     + '''' + id_comision + ''', 1,'
                     + IntToStr(id_turno) +')';

                  PQueryADO(ModuloBD.qSS, s, 'e', '');

                  s := 'SELECT @@IDENTITY AS ultimo';

                  PQueryADO(ModuloBD.qSS2, s, 'o', '');

                  IdMesaRancho := ModuloBD.qSS2.FieldByName('ultimo').asInteger;

                  s := 'insert into fpago_mesa (id_mesa, tipo_pago, monto, id_tipopago, id_centroingreso, nombre_caja,'
                     + 'cingreso_pos, id_operador, id_centrocosto, cierre_fiscal, id_comision, centralizado, id_turno) values ('
                     + IntToStr(IdMesaRancho) + ','
                     + '''RANCHO'','
                     + '0,'
                     + IntToStr(IdTipoPagoRancho) + ','
                     + '1,'
                     + '''' + NombreCajaRancho + ''','
                     + IntToStr(CIngresoPOS) + ','
                     + IntToStr(ID_OPERADOR_CIERRE) + ','
                     + '1,1,'
                     + '''' + id_comision + ''', 1,'
                     + IntToStr(id_turno) +')';

                  PQueryADO(ModuloBD.qSS2, s, 'e', '');

                  for i := 0 to 10 do begin

                     ProdRancho[i].id_producto := 0;
                     ProdRancho[i].id_receta   := 0;

                  end;

                  ProdRancho[0].id_producto := IdProdHipo;
                  ProdRancho[0].id_receta   := 0;

                  s := 'select id_pv from producto where id_producto=' + IntToStr(IdProdHipo);

                  PQueryADO(ModuloBD.qSS1, s, 'o', '');

                  s := 'select id_pv from periodo_venta where ' + DevuelveDia(DayOfWeek(ConsultaDia)) + '=1 ' + 'and id_pv<>' + ModuloBD.qSS1.FieldByName('id_pv').asstring;

                  PQueryADO(ModuloBD.qSS1, s, 'o', '');

                  IdPeriodoVenta := ModuloBD.qSS1.FieldByName('id_pv').asInteger;

                  s := 'select id_familia, prodfamreq from producto where id_producto=' + IntToStr(IdProdHipo);
                  PQueryADO(ModuloBD.qSS1, s, 'o', '');

                  if ModuloBD.qSS1.FieldByName('prodfamreq').asstring <> '' then begin

                     IdFamilia := ModuloBD.qSS1.FieldByName('prodfamreq').asstring;
                     Sigo      := True;
                     IDX       := 1;

                     while Sigo do begin

                        s := 'select id_familia, id_producto, id_receta, prodfamreq from producto '
                           + 'where id_familia=' + IdFamilia + ' and id_pv=' + IntToStr(IdPeriodoVenta) + ' and activo=1';

                        PQueryADO(ModuloBD.qSS2, s, 'o', '');

                        ProdRancho[IDX].id_producto := ModuloBD.qSS2.FieldByName('id_producto').asInteger;
                        ProdRancho[IDX].id_receta   := ModuloBD.qSS2.FieldByName('id_receta').asInteger;

                        IDX := IDX + 1;

                        s := 'select id_familia, famreq from familia where id_familia=' + IdFamilia;

                        PQueryADO(ModuloBD.qSS2, s, 'o', '');

                        if   ModuloBD.qSS2.FieldByName('famreq').asstring = ''
                        then Sigo := False
                        else IdFamilia := ModuloBD.qSS2.FieldByName('famreq').asstring;

                     end;

                  end;

                  s := 'select id_bodega from clase_prod_cfg where id_claseproducto=' + IntToStr(IdClaseHipo)
                     + ' and id_periodoatencion=1 and id_centroingreso=1';

                  PQueryADO(ModuloBD.qSS1, s, 'o', '');

                  IdBodegaRancho := ModuloBD.qSS1.FieldByName('id_bodega').asInteger;

                  for i := 0 to 10 do

                  if ProdRancho[i].id_producto <> 0 then begin

                     s := 'insert into Pedido (Id_mesa, NSilla, Id_operador, Id_producto, cantidad, id_periodoatencion,'
                        + 'preciounit, hora, id_centroIngreso, Estado, id_bodega, id_centroentrega, hora_fin_preparacion,'
                        + 'cierre_fiscal, id_productopadre, id_pedidopadre, id_menuespecial, id_pedido_me, id_cambio,'
                        + 'id_cocinero, est_visualizador, id_comision, centralizado, id_turno) values('
                        + IntToStr(IdMesaRancho) + ','
                        + '1,'
                        + IntToStr(ID_OPERADOR_CIERRE) + ','
                        + IntToStr(ProdRancho[i].id_producto) + ','
                        + FloatToStr(CantARebajarHipo) + ',1,'
                        + '0,'
                        + '''' + TimeToStr(time) + ''','
                        + '1,''E'','
                        + IntToStr(IdBodegaRancho) + ','
                        + IntToStr(IdCentroEntrega) + ','
                        + '''' + TimeToStr(time) + ''','
                        + '1,0,0,0,0,0,0,1,'
                        + '''' + id_comision + ''', 1,'
                        + IntToStr(id_turno) +')';

                     PQueryADO(ModuloBD.qSS, s, 'e', '');

                  end;

                  InsertaRebajeRancho(IdMesaRancho, IdProdHipo, IdBodegaRancho, CantARebajarHipo, NombreCajaRancho);

                  for i := 0 to 10 do begin

                     ProdRancho[i].id_producto := 0;
                     ProdRancho[i].id_receta   := 0;

                  end;

                  ProdRancho[0].id_producto := IdProdNormal;
                  ProdRancho[0].id_receta   := 0;

                  s := 'select id_pv from producto where id_producto=' + IntToStr(IdProdNormal);

                  PQueryADO(ModuloBD.qSS1, s, 'o', '');

                  s := 'select id_pv from periodo_venta where ' + DevuelveDia(DayOfWeek(ConsultaDia)) + '=1 ' + 'and id_pv<>' + ModuloBD.qSS1.FieldByName('id_pv').asstring;

                  PQueryADO(ModuloBD.qSS1, s, 'o', '');

                  IdPeriodoVenta := ModuloBD.qSS1.FieldByName('id_pv').asInteger;

                  s := 'select id_familia, prodfamreq from producto where id_producto=' + IntToStr(IdProdNormal);

                  PQueryADO(ModuloBD.qSS1, s, 'o', '');

                  if ModuloBD.qSS1.FieldByName('prodfamreq').asstring <> '' then begin

                     IdFamilia := ModuloBD.qSS1.FieldByName('prodfamreq').asstring;
                     Sigo      := True;
                     IDX       := 1;

                     while Sigo do begin

                        s := 'select id_familia, id_producto, id_receta, prodfamreq from producto '
                           + 'where id_familia=' + IdFamilia + ' and id_pv=' + IntToStr(IdPeriodoVenta) + ' and activo=1';

                        PQueryADO(ModuloBD.qSS2, s, 'o', '');

                        ProdRancho[IDX].id_producto := ModuloBD.qSS2.FieldByName('id_producto').asInteger;
                        ProdRancho[IDX].id_receta   := ModuloBD.qSS2.FieldByName('id_receta').asInteger;

                        IDX := IDX + 1;

                        s := 'select id_familia, famreq from familia where id_familia=' + IdFamilia;

                        PQueryADO(ModuloBD.qSS2, s, 'o', '');

                        if   ModuloBD.qSS2.FieldByName('famreq').asstring = ''
                        then Sigo := False
                        else IdFamilia := ModuloBD.qSS2.FieldByName('famreq').asstring;

                     end;

                  end;

                  s := 'select id_bodega from clase_prod_cfg where id_claseproducto=' + IntToStr(IdClaseNormal) + ' and id_periodoatencion=1 and id_centroingreso=1';

                  PQueryADO(ModuloBD.qSS1, s, 'o', '');

                  IdBodegaRancho := ModuloBD.qSS1.FieldByName('id_bodega').asInteger;

                  for i := 0 to 10 do

                  if ProdRancho[i].id_producto <> 0 then begin

                     s := 'insert into Pedido (Id_mesa, NSilla, Id_operador, Id_producto, cantidad, id_periodoatencion,'
                        + 'preciounit, hora, id_centroIngreso, Estado, id_bodega, id_centroentrega, hora_fin_preparacion,'
                        + 'cierre_fiscal, id_productopadre, id_pedidopadre, id_menuespecial, id_pedido_me, id_cambio,'
                        + 'id_cocinero, est_visualizador, id_comision, centralizado, id_turno) values('
                        + IntToStr(IdMesaRancho) + ','
                        + '1,'
                        + IntToStr(ID_OPERADOR_CIERRE) + ','
                        + IntToStr(ProdRancho[i].id_producto) + ','
                        + FloatToStr(CantARebajarNormal) + ',1,'
                        + '0,'
                        + '''' + TimeToStr(time) + ''','
                        + '1,''E'','
                        + IntToStr(IdBodegaRancho) + ','
                        + IntToStr(IdCentroEntrega) + ','
                        + '''' + TimeToStr(time) + ''','
                        + '1,0,0,0,0,0,0,1,'
                        + '''' + id_comision + ''', 1,'
                        + IntToStr(id_turno) +')';

                     PQueryADO(ModuloBD.qSS, s, 'e', '');

                  end;

                  InsertaRebajeRancho(IdMesaRancho, IdProdNormal, IdBodegaRancho, CantARebajarNormal, NombreCajaRancho);

                  s := 'select id_mesa,id_producto,cantidad,id_bodega from ranchos_req_faltantes where fecha=''' + DiaFiscalBD + '''';

                  PQueryADO(ModuloBD.qSS1, s, 'o', '');

                  while not(ModuloBD.qSS1.Eof) do begin

                     InsertaRebajeNoAplica(ModuloBD.qSS1.FieldByName('id_mesa').asInteger,
                                           ModuloBD.qSS1.FieldByName('id_producto').asInteger,
                                           ModuloBD.qSS1.FieldByName('id_bodega').asInteger,
                                           ModuloBD.qSS1.FieldByName('cantidad').AsFloat,
                                           NombreCajaRancho);

                     ModuloBD.qSS1.Next;

                  end;

                  TraspasaRebajesNoAplica;

                  s := 'select id_cliente, hipocalorico, normal from rancho_dias where ' + DevuelveDia(DayOfWeek(ConsultaDia)) + '=1 and id_cliente '
                     + 'not in (select id_cliente from credito_cliente where fecha=''' + DiaFiscalBD + ''' and RANCHO=1)';

                  PQueryADO(ModuloBD.qSS1, s, 'o', '');

                  while not(ModuloBD.qSS1.Eof) do begin

                     IdClienteRancho := ModuloBD.qSS1.FieldByName('id_cliente').asInteger;

                     if   ModuloBD.qSS1.FieldByName('hipocalorico').asInteger = 1
                     then TipoRancho := 'Rancho Hipocalorico'
                     else
                     if   ModuloBD.qSS1.FieldByName('normal').asInteger = 1
                     then TipoRancho := 'Rancho Normal'
                     else TipoRancho := '';

                     s := 'select id_centrocosto from clientes where id_cliente=' + IntToStr(IdClienteRancho);

                     PQueryADO(ModuloBD.qSS2, s, 'o', '');

                     if   ModuloBD.qSS2.FieldByName('id_centrocosto').asstring = ''
                     then IdCentroCostoRancho := 0
                     else IdCentroCostoRancho := ModuloBD.qSS2.FieldByName('id_centrocosto').asInteger;

                     // saco el valor $ del rancho. 05/09/2024

                     s := 'SELECT precio1 FROM producto WHERE UPPER(descripcion) = ''' + UpperCase(TipoRancho) + '''';

                     PQueryADO(ModuloBD.qSS2, s, 'o', '');

                     ValorRancho := ModuloBD.qSS2.FieldByName('precio1').AsFloat;

                     s := 'insert into ranchos_no_consumidos (id_cliente, tipo_rancho, fecha, monto, cantidad, id_centrocosto)'
                        + ' values (' + IntToStr(IdClienteRancho) + ','
                        + '''' + TipoRancho + ''','
                        + '''' + DiaFiscalBD + ''','
                        + FloatToStr(ValorRancho) + ',1,'
                        + IntToStr(IdCentroCostoRancho) + ')';

                     PQueryADO(ModuloBD.qSS2, s, 'e', '');

                     ModuloBD.qSS1.Next;

                  end;

               end;

            end;

         end;

         CANCELA_CIERRE_DIARIO_TURNO := False;

         if ARQUEO_CAJA then begin

            Application.CreateForm(TfrmCierreCiego, frmCierreCiego);

            frmCierreCiego.Txt_TipoCierre.Text := tipo;

            frmCierreCiego.ShowModal;

         end;

         // 11/03/2025

         if CANCELA_CIERRE_DIARIO_TURNO then begin


            if   ModuloBD.bd_sqlserver.InTransaction
            then ModuloBD.bd_sqlserver.RollbackTrans;

            Exit;

         end;

         s := 'select id_turno from turno where fecha=''' + DiaFiscalBD + '''';

         PQueryADO(ModuloBD.qSS4, s, 'o', '');

         while not(ModuloBD.qSS4.Eof) do begin

            Turno := ModuloBD.qSS4.FieldByName('id_turno').asInteger;

            Genera_Tabla_Boletas(Turno);

            ModuloBD.qSS4.Next;

         end;

         s := 'select dfecha, ncaja, id_turno, tipo_documento, id from boletas where dfecha=''' + DiaFiscalBD + '''';
         PQueryADO(ModuloBD.qSS4, s, 'o', '');

         while not(ModuloBD.qSS4.Eof) do begin

            IdBoleta    := ModuloBD.qSS4.FieldByName('id').asInteger;
            IdTipoDocto := ModuloBD.qSS4.FieldByName('ncaja').asstring;
            IdTurno     := ModuloBD.qSS4.FieldByName('id_turno').asInteger;

            if   ModuloBD.qSS4.FieldByName('tipo_documento').asstring = 'BOLETAS MANUALES'
            then TipoDocumento := ' and ndocto like ''M%'' '
            else
            if   ModuloBD.qSS4.FieldByName('tipo_documento').asstring = 'BOLETAS FISCALES'
            then TipoDocumento := ' and ndocto like ''F%'' '
            else
            if   ModuloBD.qSS4.FieldByName('tipo_documento').asstring = 'BOLETAS ELECTRONICAS'
            then TipoDocumento := ' and ndocto like ''E%'' '
            else
            if   ModuloBD.qSS4.FieldByName('tipo_documento').asstring = 'FACTURAS ELECTRONICAS'
            then TipoDocumento := ' and ndocto like ''E%'' '
            else
            if   ModuloBD.qSS4.FieldByName('tipo_documento').asstring = 'GUIAS ELECTRONICAS'
            then TipoDocumento := ' and ndocto like ''E%'' '
            else TipoDocumento := '';

            s := 'select count(id) as cuantos from docto_cliente where fecha=''' + DiaFiscalBD + ''' '
               + 'and id_tipodocto=' + IdTipoDocto
               + TipoDocumento + ' and estado=''V'' '
               + ' and id_turno=' + IntToStr(IdTurno);

            PQueryADO(ModuloBD.qSS, s, 'o', '');

            NumeroDocumentos := ModuloBD.qSS.FieldByName('cuantos').asInteger;

            s := 'update boletas set numero_doctos=' + IntToStr(NumeroDocumentos) + ' where id=' + IntToStr(IdBoleta);

            PQueryADO(ModuloBD.qSS2, s, 'e', '');

            s := 'select id_mesa, consumo, numero_folio, descuento, tipo_docto '
               + 'from mesa where id_mesa not in '
               + '(select id_mesa from docto_cliente where fecha=''' + DiaFiscalBD + ''' and estado=''V'' '
               + 'and id_tipodocto=' + IdTipoDocto + TipoDocumento
               + ' ) and consumo>0 and cierre_fiscal=1';

            PQueryADO(ModuloBD.qSS5, s, 'o', '');

            NumeroDoctos    := 0;
            SumaOtrosMontos := 0;

            while not(ModuloBD.qSS5.Eof) do begin

              SumaOtrosMontos := SumaOtrosMontos
                                 + (ModuloBD.qSS5.FieldByName('consumo').AsFloat + ModuloBD.qSS5.FieldByName('descuento').AsFloat);

              NumeroDoctos := NumeroDoctos + 1;

              ModuloBD.qSS5.Next;

            end;

            s := 'update boletas set numero_doctos=numero_doctos+' + FloatToStr(NumeroDoctos) + ', nmonto=nmonto+' + FloatToStr(SumaOtrosMontos)
               + ' where id=' + IntToStr(IdBoleta);

            PQueryADO(ModuloBD.qSS2, s, 'e', '');

            ModuloBD.qSS4.Next;

         end;

         if tipo = 'diario' then begin

            if   USAR_INVPARCIAL
            then Procesa_Inventario_Parcial;

         end;

         if tipo = 'turno' then begin

            if   MULTIPLES_CAJAS
            then squery := 'Update tipo_docto set tipo_cierrefiscal=''X'' where (tipo=1 or tipo=2 or tipo=3 or tipo=4) and upper(documento) =''' + COMPUTERNAME + ''''
            else squery := 'Update tipo_docto set tipo_cierrefiscal=''X'' where tipo=1 or tipo=2 or tipo=3 or tipo=4';

            PQueryADO(ModuloBD.qSS, squery, 'e', '');

            ULTIMA_CAJA := True;

         end;

         if tipo = 'diario' then begin

            if   MULTIPLES_CAJAS
            then squery := 'UPDATE tipo_docto SET tipo_cierrefiscal=''Z'' WHERE (tipo=1 or tipo=2 or tipo=3 or tipo=4) and upper(documento) =''' + COMPUTERNAME + ''''
            else squery := 'UPDATE tipo_docto SET tipo_cierrefiscal=''Z'' WHERE tipo=1 or tipo=2 or tipo=3 or tipo=4';

            PQueryADO(ModuloBD.qSS, squery, 'e', '');

            s := 'select valor from parametro where codigo = 53';

            PQueryADO(ModuloBD.qSS, s, 'o', 'buscando interfase SAP');

            if ModuloBD.qSS.FieldByName('valor').asInteger = 1 then begin

              s := 'update parametro set activo = 1 where codigo = 53';

              PQueryADO(ModuloBD.qSS, s, 'e', '');

            end;

            s := 'select valor from parametro where codigo=87';

            PQueryADO(ModuloBD.qSS, s, 'o', '');

            if ModuloBD.qSS.FieldByName('valor').asInteger = 1 then begin

              s := 'DROP TABLE generador_ticket';

              PQueryADO(ModuloBD.qSS, s, 'e', '');

              s := 'CREATE TABLE if not EXISTS generador_ticket ('
                 + 'NUMERO_TICKET int(11) not NULL auto_increment,'
                 + 'ID_MESA int(11) default NULL,'
                 + 'PRIMARY KEY (NUMERO_TICKET)) ENGINE=InnoDB';

              PQueryADO(ModuloBD.qSS, s, 'e', '');

            end;

            s := 'select valor from parametro where codigo=180';

            PQueryADO(ModuloBD.qSS, s, 'o', '');

            if ModuloBD.qSS.FieldByName('valor').asInteger = 1 then begin

              s := 'DROP TABLE generador_ticket';

              PQueryADO(ModuloBD.qSS, s, 'e', '');

              s := 'CREATE TABLE if not EXISTS generador_ticket ('
                 + 'NUMERO_TICKET int(11) not NULL auto_increment,'
                 + 'ID_MESA int(11) default NULL,'
                 + 'PRIMARY KEY (NUMERO_TICKET)) ENGINE=InnoDB';

              PQueryADO(ModuloBD.qSS, s, 'e', '');

            end;

         end;

         FormatSettings.DateSeparator := '-';

         DTDiaFiscal := StrToDateTime(DiaFiscalBD);

         Exporta := False;

         s := 'select id_comision, url_api_funcionarios_pdv from conf_sistema';

         PQueryADO(ModuloBD.qSS4, s, 'o', '');

         Id_comision := ModuloBD.qSS4.FieldByName('id_comision').asstring;

         if   URL_API_FUNCIONARIOS = ''
         then URL_API_FUNCIONARIOS := ModuloBD.qSS4.FieldByName('url_api_funcionarios_pdv').asstring;

         JSON := '{}';

         NombreLog := ExtractFilePath(ParamStr(0)) + 'LogAPI_FOLIOSCAJAS.txt';

         AssignFile(ArchLog, NombreLog);
            {$I-}
         Append(ArchLog);
            {$I+}

         if   IOResult <> 0
         then Rewrite(ArchLog);

         WriteLn(ArchLog, datetostr(date) + ' - ' + TimeToStr(time));
         WriteLn(ArchLog, 'Proceso: ObtieneFolio');

         ArmaURL := URL_API_FUNCIONARIOS + '/Comision/correlativoCiereCaja/?id_comision=' + Id_comision;

         WriteLn(ArchLog, 'URL: '+ArmaURL);

         RESTRequest.ResetToDefaults;
         RESTResponse.ResetToDefaults;
         RESTClient.ResetToDefaults;

         RESTClient.BaseURL := ArmaURL;

         RESTRequest.Method := TRESTRequestMethod.rmPOST;

         RESTRequest.Params.clear;

         RESTRequest.Params.AddItem('Connection', 'Keep-Alive', TRESTRequestParameterKind.pkHTTPHEADER, [poDoNotEncode]);
         RESTRequest.Params.AddItem('Content-Type', 'application/json', pkHTTPHEADER, [poDoNotEncode]);
         RESTRequest.Params.AddItem('Accept', 'application/json', pkHTTPHEADER, [poDoNotEncode]);
         RESTRequest.Params.AddItem('body', JSON, pkREQUESTBODY, [poDoNotEncode]);

         RESTResponse.ContentType  := 'application/json';

         RESTClient.Params.AddItem('Connection', 'Keep-Alive', TRESTRequestParameterKind.pkHTTPHEADER, [poDoNotEncode]);
         RESTClient.ReadTimeout    := 60000;
         RESTClient.ConnectTimeout := 60000;

         RESTRequest.Response := RESTResponse;

         try

            RESTRequest.Execute;

            MainForm.Caption := 'Conectando con la API de funcionarios...';

            Memo2.Lines.Text := RESTResponse.Content;

            tmpJson := TJsonObject.ParseJSONValue(Memo2.Lines.Text) as TJsonObject;

            Memo2.Lines.Text := tmpJson.Format(2);

            FreeAndNil(tmpJson);

            fJSONObj := TJsonObject.ParseJSONValue(RESTResponse.Content) as TJsonObject;

            resultado := Memo2.Lines.Text;

            Status := fJSONObj.GetValue<String>('success');

            correlativo := fJSONObj.GetValue<String>('correlativo');

         except

            on E: Exception do
            begin

               ShowMessage('ERROR: No se pudo conectar con la API.'+CHR(13)
                         + 'Respuesta: '+E.Message+CHR(13)
                         + 'Por favor, intente nuevamente.');

               Writeln(ArchLog,DateToStr(Date)+' - '+TimeToStr(Time));

               Writeln(ArchLog, E.Message);

               resultado := '';

            end;

         end;

         WriteLn(ArchLog, resultado);
         WriteLn(ArchLog, '--------------------------------------------------------------------------------------');

         CloseFile(ArchLog);

         FolioManual := False;

         MainForm.Caption := '';

         if resultado = '' then begin

            ShowMessage('Se ha producido un error en la comunicación con la API de folios.'
                      + chr(13)
                      + 'Se imprimira un folio manual.');

            FolioManual := True;

         end
         else begin

            JSON_RETORNADO := resultado;

            if strtoint(Status) = 1 then begin

               NumeroFolioCierre := strtoint(correlativo);

               FolioManual := False;

            end
            else begin

               ShowMessage('Se ha producido un error en la información enviada a la API de folios.'
                         + chr(13)
                         + 'Se imprimira un folio manual.');

               FolioManual := True;

            end;

         end;

         if FolioManual then begin

            s := 'select max(numero_folio) as maximo from folio_cierre where upper(tipo_cierre)<>''PERIODO''';
            PQueryADO(ModuloBD.qSS, s, 'o', '');

            NumeroFolioCierre := ModuloBD.qSS.FieldByName('maximo').asInteger + 1;

            s := 'insert into folio_cierre (tipo_cierre,numero_folio,fecha,subida_cloud) values ('
               + '''' + UpperCase(tipo) + ''','
               + IntToStr(NumeroFolioCierre) + ','
               + '''' + DiaFiscalBD + ''',0)';

            PQueryADO(ModuloBD.qSS, s, 'e', '');

            NUMERO_FOLIO_DIARIO_TURNO := NumeroFolioCierre;

         end
         else begin

            s := 'insert into folio_cierre (tipo_cierre,numero_folio,fecha,subida_cloud) values ('
               + '''' + UpperCase(tipo) + ''','
               + IntToStr(NumeroFolioCierre) + ','
               + '''' + DiaFiscalBD + ''',0)';

            PQueryADO(ModuloBD.qSS, s, 'e', '');

            NUMERO_FOLIO_DIARIO_TURNO := NumeroFolioCierre;

         end;

         DATOS_HISTORICOS        := False;
         SUBE_RECAUDACION_ARQUEO := True;

         // prueba del invalid pointer por quickreport. 04/03/2025

         DefaultIndex := Printer.printerindex;

         if   MULTIPLES_CAJAS
         then PreparaConsultaCierrehist(DTDiaFiscal, id_turno, CAJA, Exporta, NUMERO_FOLIO_DIARIO_TURNO) // LLAMADA A LA FUNCION....
         else PreparaConsultaCierrehist(DTDiaFiscal, id_turno, '', Exporta, NUMERO_FOLIO_DIARIO_TURNO);


         Printer.printerindex := DefaultIndex;

         Printer.Refresh;

         // Trapaso a historicos con procedimientos almacenados de MySQL a SQLSERVER- 22/08/2024

         FormatSettings.DateSeparator := '-';
         FormatSettings.shortdateformat := 'yyyy-mm-dd';

         s := 'select diafiscal from conf_sistema';
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         Fecha_FiscalCierre := StrToDate(ModuloBD.qSS.FieldByName('diafiscal').AsString);

         ModuloBD.sp_generico.Parameters.clear;
         ModuloBD.sp_generico.ProcedureName := 'sp_HistoricoMesa';

         with ModuloBD.sp_generico.Parameters.AddParameter do begin

            Name := '@diafiscal';
            Direction := pdInput;
            DataType := Db.ftDateTime;

         end;

         ModuloBD.sp_generico.Parameters.ParamByName('@diafiscal').Value := Fecha_FiscalCierre;

         PQueryADO(ModuloBD.qSS, 'SET LOCK_TIMEOUT 6000', 'e', '');
         //ModuloBD.sp_generico.CommandTimeout := 120;
         ModuloBD.sp_generico.ExecProc;

         s := 'select max(id_periodo) as nperiodo from periodo';
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         periodo := ModuloBD.qSS.FieldByName('nperiodo').asstring;

         if   periodo = ''
         then periodo := '1';

         NumDiaSemana := DayOfWeek(Fecha_FiscalCierre);

         ModuloBD.sp_generico.Parameters.clear;
         ModuloBD.sp_generico.ProcedureName := 'sp_PedidoVentaHist';

         with ModuloBD.sp_generico.Parameters.AddParameter do begin

            Name := '@diafiscal';
            Direction := pdInput;
            DataType := Db.ftDateTime;

         end;

         with ModuloBD.sp_generico.Parameters.AddParameter do begin

            Name := '@idperiodo';
            Direction := pdInput;
            DataType := Db.ftInteger;

         end;

         with ModuloBD.sp_generico.Parameters.AddParameter do begin

            Name := '@numdia';
            Direction := pdInput;
            DataType := Db.ftInteger;

         end;

         ModuloBD.sp_generico.Parameters.ParamByName('@diafiscal').Value := Fecha_FiscalCierre;
         ModuloBD.sp_generico.Parameters.ParamByName('@idperiodo').Value := strtoint(periodo);
         ModuloBD.sp_generico.Parameters.ParamByName('@numdia').Value    := NumDiaSemana;

         PQueryADO(ModuloBD.qSS, 'SET LOCK_TIMEOUT 6000', 'e', '');
         //ModuloBD.sp_generico.CommandTimeout := 120;
         ModuloBD.sp_generico.ExecProc;

         ModuloBD.sp_generico.Parameters.clear;
         ModuloBD.sp_generico.ProcedureName := 'sp_HistoricoFpagoMesa';

         with ModuloBD.sp_generico.Parameters.AddParameter do begin

            Name := '@diafiscal';
            Direction := pdInput;
            DataType := Db.ftDateTime;

         end;

         ModuloBD.sp_generico.Parameters.ParamByName('@diafiscal').Value := Fecha_FiscalCierre;

         PQueryADO(ModuloBD.qSS, 'SET LOCK_TIMEOUT 6000', 'e', '');
         //ModuloBD.sp_generico.CommandTimeout := 120;
         ModuloBD.sp_generico.ExecProc;

         s := 'select id, id_mesa, id_funcionario, nsilla, pagada, id_ventadirecta from silla_mesa where id_mesa=-100';
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         while not(ModuloBD.qSS.Eof) do begin

            s := 'select id,nombre_caja,id_silla_mesa from ventadirecta_funcionario where id_silla_mesa=' + ModuloBD.qSS.FieldByName('id').asstring;
            PQueryADO(ModuloBD.qSS1, s, 'o', '');

            if ModuloBD.qSS1.FieldByName('id').asstring <> '' then begin

               s := 'insert into ventadirecta_funcionario_hist (id_vdf, nombre_caja, id_silla_mesa) values ('
                  + ModuloBD.qSS1.FieldByName('id').asstring + ','
                  + '''' + ModuloBD.qSS1.FieldByName('nombre_caja').asstring + ''','
                  + ModuloBD.qSS1.FieldByName('id_silla_mesa').asstring + ')';

               PQueryADO(ModuloBD.qSS2, s, 'e', '');

               s := 'delete from ventadirecta_funcionario where id=' + ModuloBD.qSS1.FieldByName('id').asstring;

               PQueryADO(ModuloBD.qSS2, s, 'e', '');

            end;

            s := 'insert into silla_mesa_hist (id_silla_mesa, id_mesa, id_funcionario, nsilla, pagada, id_ventadirecta) values ('
               + ModuloBD.qSS.FieldByName('id').asstring + ','
               + ModuloBD.qSS.FieldByName('id_mesa').asstring + ','
               + '''' + ModuloBD.qSS.FieldByName('id_funcionario').asstring + ''','
               + ModuloBD.qSS.FieldByName('nsilla').asstring + ','
               + ModuloBD.qSS.FieldByName('pagada').asstring + ','
               + ModuloBD.qSS.FieldByName('id_ventadirecta').asstring + ')';

            PQueryADO(ModuloBD.qSS2, s, 'e', '');

            ModuloBD.qSS.Next;

         end;

         s := 'delete from silla_mesa where id_mesa=-100';

         PQueryADO(ModuloBD.SS_Query, s, 'e', '');

         if   ModuloBD.bd_sqlserver.InTransaction
         then ModuloBD.bd_sqlserver.CommitTrans;

         if MULTIPLES_CAJAS then begin

            s := 'select cierre_turno from tipo_docto where upper(documento)=''' + COMPUTERNAME + '''';
            PQueryADO(ModuloBD.Q3, s, 'o', '');

            if ModuloBD.Q3.FieldByName('cierre_turno').asInteger = 1 then begin

               s := 'update tipo_docto set cierre_turno=0 where upper(documento)=''' + COMPUTERNAME + '''';

               PQueryADO(ModuloBD.Q3, s, 'e', '');

               s := 'update log_cierre set hora_fin=''' + TimeToStr(time) + ''', subida_cloud=0, '
                  + 'numero_folio=' + IntToStr(NumeroFolioCierre) + ' where id_cierre = ' + txt_idcierre.Text;

               PQueryADO(ModuloBD.Q3, s, 'e', '');

            end;

            s := 'select cierre_diario from tipo_docto where upper(documento)=''' + COMPUTERNAME + '''';

            PQueryADO(ModuloBD.Q3, s, 'o', '');

            if ModuloBD.Q3.FieldByName('cierre_diario').asInteger = 1 then begin

               s := 'update tipo_docto set cierre_diario = 0 where upper(documento)=''' + COMPUTERNAME + '''';

               PQueryADO(ModuloBD.Q3, s, 'e', '');

               s := 'update log_cierre set hora_fin=''' + TimeToStr(time) + ''', subida_cloud=0, '
                  + 'numero_folio=' + IntToStr(NumeroFolioCierre) + ' where id_cierre = ' + txt_idcierre.Text;

               PQueryADO(ModuloBD.Q3, s, 'e', '');

            end;

         end
         else begin

            s := 'select cierre_turno from tipo_docto';

            PQueryADO(ModuloBD.Q3, s, 'o', '');

            if ModuloBD.Q3.FieldByName('cierre_turno').asInteger = 1 then begin

               s := 'update tipo_docto set cierre_turno = 0';
               PQueryADO(ModuloBD.Q3, s, 'e', '');

               s := 'update log_cierre set hora_fin=''' + TimeToStr(time) + ''', subida_cloud=0, '
                  + 'numero_folio=' + IntToStr(NumeroFolioCierre) + ' where id_cierre = ' + txt_idcierre.Text;

               PQueryADO(ModuloBD.Q3, s, 'e', '');

            end;

            s := 'select cierre_diario from tipo_docto';
            PQueryADO(ModuloBD.Q3, s, 'o', '');

            if ModuloBD.Q3.FieldByName('cierre_diario').asInteger = 1 then begin

               s := 'update tipo_docto set cierre_diario = 0';
               PQueryADO(ModuloBD.Q3, s, 'e', '');

               s := 'update log_cierre set hora_fin=''' + TimeToStr(time) + ''', subida_cloud=0, '
                  + 'numero_folio=' + IntToStr(NumeroFolioCierre) + ' where id_cierre = ' + txt_idcierre.Text;

               PQueryADO(ModuloBD.Q3, s, 'e', '');

            end;

         end;

         s := 'delete from mesa_auxiliar';

         PQueryADO(ModuloBD.qSS, s, 'e', '');

         StatusBar1.SimpleText := UpperCase('PROCESO DE CIERRE FINALIZADO');

         MainForm.SendToBack;

         if   USA_REPORTE_CUADRATURA
         then PrintCuadratura;

         ShowMessage('PROCESO DE CIERRE FINALIZADO');

         ProgressBar.visible := False;

         ProgressBar.Position := 0;

      except

         {
            on E: EADOError do
               ShowMessage('Error de SQL: ' + E.Message);


            on E: Exception do
               ShowMessage('Error inesperado: ' + E.Message);
         }

         if ModuloBD.bd_sqlserver.InTransaction then begin


            ModuloBD.bd_sqlserver.RollbackTrans;

            showmessage('Error al grabar datos!');

         end;

      end;

   finally

      FreeAndNil(FrmRptFPago.qrInicioCaja);
      FreeAndNil(FrmRptFPago.recaudacion);
      FreeAndNil(FrmRptFPago.qrEgresos);
      FreeAndNil(FrmRptFPago.qrDescuentos);
      FreeAndNil(FrmRptFPago.qrCuadroResumen);
      FreeAndNil(FrmRptFPago.qrResumenDoctos);
      FreeAndNil(FrmRptFPago.qrDoctosAnulados);
      FreeAndNil(FrmRptFPago.qrProductosAnulados);
      FreeAndNil(FrmRptFPago);

      FreeAndNil(FrmRptDocAnul);
      FreeAndNil(FrmRptMesa);

      FreeAndNil(FrmRptVtaOperadorResumen);
      FreeAndNil(FrmDetmovarthist);
      FreeAndNil(FrmRptCierre);

      FreeAndNil(FrmRptCDiariaHist);

   end;

end;

procedure TMainForm.button1MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[4]);
end;

procedure TMainForm.Button2MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[16]);
end;

procedure TMainForm.Button3MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(MSG_3);
end;

procedure TMainForm.Button4MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[17]);
end;

procedure TMainForm.Button5MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[15]);
end;

procedure TMainForm.button6MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[5]);
end;

procedure TMainForm.button7MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[6]);
end;

procedure TMainForm.Button85Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmRptComprasXGrpArt')
    then Application.CreateForm(TFrmRptComprasXGrpArt, FrmRptComprasXGrpArt);

    if   not IsForm('TFrmFiltroComprasXGrpArt')
    then Application.CreateForm(TFrmFiltroComprasXGrpArt, FrmFiltroComprasXGrpArt);

    FrmFiltroComprasXGrpArt.ShowModal;

  finally

    FrmRptComprasXGrpArt.Free;
    FrmFiltroComprasXGrpArt.Free;

  end;

end;

procedure TMainForm.button8MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[7]);
end;

procedure TMainForm.Button9MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[27]);
end;

procedure TMainForm.Button10MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[41]);
end;

procedure TMainForm.Button11MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[35]);
end;

procedure TMainForm.Button12MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[38]);
end;

procedure TMainForm.Button13MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[24]);
end;

procedure TMainForm.Button14MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[25]);
end;

procedure TMainForm.Button15MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[26]);
end;

procedure TMainForm.Button16MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(MSG_16);
end;

procedure TMainForm.Button17MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[45]);
end;

procedure TMainForm.Button18Click(Sender: TObject);
begin

  // Creamos Form

  try

    if not IsForm('TFrmRptControlStockHistoria') then
      Application.CreateForm(TFrmRptControlStockHistoria,
        FrmRptControlStockHistoria);

    if not IsForm('TFrmControlStockHistoria') then
      Application.CreateForm(TFrmControlStockHistoria, FrmControlStockHistoria);

    FrmControlStockHistoria.ShowModal;

  finally

    FrmRptControlStockHistoria.Free;
    FrmControlStockHistoria.Free;

  end;

end;

procedure TMainForm.Button18MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[46]);
end;

procedure TMainForm.Button19MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[47]);
end;

procedure TMainForm.Button20MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[49]);
end;

procedure TMainForm.Button21MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[48]);
end;

procedure TMainForm.Button22MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[1]);
end;

procedure TMainForm.Button23MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[3]);
end;

procedure TMainForm.QRCompositeReport1AddReports(Sender: TObject);
begin

   if USA_NUEVO_REPORTE_CUADRATURA then begin

      if NUMERO_FOLIO_DIARIO_TURNO <> 0 then begin

         FrmRptFPago.QRLabel1.font.Color      := clBlack;
         FrmRptFPago.Qlbl_NumFolio.font.Color := clBlack;
         FrmRptFPago.Qlbl_NumFolio.Caption    := IntToStr(NUMERO_FOLIO_DIARIO_TURNO);

      end;

      QRCompositeReport1.Reports.add(FrmRptFPago.qrInicioCaja);
      QRCompositeReport1.Reports.add(FrmRptFPago.recaudacion);
      QRCompositeReport1.Reports.add(FrmRptFPago.qrEgresos);
      QRCompositeReport1.Reports.add(FrmRptFPago.qrDescuentos);
      QRCompositeReport1.Reports.add(FrmRptFPago.qrCuadroResumen);
      QRCompositeReport1.Reports.add(FrmRptFPago.qrResumenDoctos);
      QRCompositeReport1.Reports.add(FrmRptFPago.qrDoctosAnulados);
      QRCompositeReport1.Reports.add(FrmRptFPago.qrProductosAnulados);

   end;

   QRCompositeReport1.Reports.add(FrmRptTranOper.QuickRep1);
   //QRCompositeReport1.Reports.add(FrmFirma.qrp_Firma);

end;

// -----------------------------------------------------------
// Se agrega esta función para capturar el nombre del equipo!
function GetPcName: string;
var
  Size: DWORD;
begin
  Size := 128;
  setlength(Result, Size);
  if GetComputername(PChar(Result), Size) then
    setlength(Result, Size)
  else
    Result := 'desconocido';
end;

procedure TMainForm.FormShow(Sender: TObject);
var

  s, Id_Cierre: string;

  Sigo: Boolean;

begin

  FrmLogin.ShowModal;
  Sigo := False;
  FrmLogin.SS_Query1.open;

  if Salir = 1 then
    Close
  else
  begin

    // CAJA:=Trim(UpperCase(NetInfo.ComputerName));
    CAJA := trim(UpperCase(GetPcName));
    Sigo := True;
    NO_HACER_REBAJES_VENTA := False;
    COMPUTERNAME := 'BOLETA-' + CAJA;

    ModuloBD.Q3.sql.clear;
    ModuloBD.Q3.sql.add
      ('select cierre_turno from tipo_docto where upper(documento)=''' +
      COMPUTERNAME + '''');
    ModuloBD.Q3.open;

    if ModuloBD.Q3.FieldByName('cierre_turno').asInteger = 1 then
    begin

      if MessageDlg('Existe un Cierre Turno, pendiente' + chr(13) +
        'para la caja: ' + CAJA + chr(13) + '¿Desea realizarlo ahora?',
        mtConfirmation, [mbYes, mbNo], 0) = mrNo then
        Sigo := True
      else
        // Button38.Click;

    end;

    ModuloBD.Q3.Close;
    ModuloBD.Q3.sql.clear;
    ModuloBD.Q3.sql.add
      ('select cierre_diario from tipo_docto where upper(documento)=''' +
      COMPUTERNAME + '''');
    ModuloBD.Q3.open;

    if ModuloBD.Q3.FieldByName('cierre_diario').asInteger = 1 then
    begin

      if MessageDlg('Existe un Cierre Diario, pendiente' + chr(13) +
        'para la caja: ' + CAJA + chr(13) + '¿Desea realizarlo ahora?',
        mtConfirmation, [mbYes, mbNo], 0) = mrNo then
        Sigo := True
      else
        // Button22.Click;

    end;

    if Sigo then
    begin

      ModuloBD.Q3.Close;
      ModuloBD.Q3.sql.clear;
      ModuloBD.Q3.sql.add('select cierre_iniciado from conf_sistema');
      ModuloBD.Q3.open;

      if ModuloBD.Q3.FieldByName('cierre_iniciado').asInteger = 1 then
      begin

        s := 'select id_cierre from log_cierre where hora_fin is null and ' +
          'tipo_cierre=''INV.PARCIAL'' and fecha=''' + DiaFiscalBD + '''';
        ModuloBD.Q3.Close;
        ModuloBD.Q3.sql.clear;
        ModuloBD.Q3.sql.add(s);
        ModuloBD.Q3.open;

        if not ModuloBD.Q3.Eof then
        begin

          Id_Cierre := ModuloBD.Q3.FieldByName('id_cierre').asstring;

          ModuloBD.Q3.Close;
          ModuloBD.Q3.sql.clear;
          ModuloBD.Q3.sql.add('delete from log_cierre where id_cierre=' +
            Id_Cierre);
          ModuloBD.Q3.ExecSQL;

          ShowMessage
            ('Tiene un Inventario Parcial pendiente, debera finalizarlo ahora!!!');
          Procesa_Inventario_Parcial;

        end;

        TimerPausaInventario.Enabled := True;

      end;

    {  FrmLogin.SS_Query1.First;

      while not FrmLogin.SS_Query1.Eof do
      begin

         case FrmLogin.SS_Query1.FieldByName('id_privilegio').asInteger of

          29:
          Button22.Enabled := True;
          31:
          Button23.Enabled := True;
          32:
          button1.Enabled := True;
          33:
          Button4.Enabled := True;
          34:
          Button2.Enabled := True;
          35:
          Button5.Enabled := True;
          37:
          button8.Enabled := True;
          38:
          Button9.Enabled := True;
          39:
          Button10.Enabled := True;
          40:
          Button11.Enabled := True;
          41:
          Button12.Enabled := True;
          42:
          Button13.Enabled := True;
          43:
          Button14.Enabled := True;
          46:
          Button15.Enabled := True;
          100:
          Button33.Enabled := True;
          129:
          Button40.Enabled := True;
          133:
          Button41.Enabled := True;
          134:
          Button42.Enabled := True;
          136:
          btnRebajeProduccion.Enabled := True;
          142:
          btnCierre.Enabled := True;
          154:
          Button51.Enabled := True;

          end;

        FrmLogin.SS_Query1.Next;

      end;}

       // Permisos

      HabilitarOpcionesMenu(Self, '');


      s := 'select valor from parametro where codigo=105';
      PQueryADO(ModuloBD.qSS_FacturaCliente, s, 'o', '');

      if ModuloBD.qSS_FacturaCliente.FieldByName('valor').asInteger = 1 then
        MANDA_MENSAJE := True
      else
        MANDA_MENSAJE := False;

      if USA_CIERRE_DIA_FISCAL then
      begin

        { Button94.visible := True;
          Button94.Top := 172;
          Button52.Top := 236;
          Button23.Top := 300; }

      end
      else
      begin

        { Button94.visible := False;
          Button52.Top := 172;
          Button23.Top := 236;
          Button94.Top := 300; }

      end;

    end;

  end;

end;

procedure TMainForm.FormMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add('');
end;

procedure TMainForm.GroupBox2MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add('');
end;

procedure TMainForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin

  //Application.Terminate;

end;

procedure TMainForm.FormCreate(Sender: TObject);
var

   s, archivo, camino_archivo, variable, Nombre, sdecimal, Sthousand, sMonTh,
   sMonDe: string;

   Arch: textfile;

   lee: Boolean;

   i: integer;

begin

   Progreso := False;

   SetFormats;

   SetParametros;

   COSTO_RECETAS_UPDATE := False;

   if   FileExists(ExtractFilePath(ParamStr(0)) + 'fondo.png')
   then Image1.Picture.LoadFromFile(ExtractFilePath(ParamStr(0)) + 'fondo.png');


   // Localizer - 17/01/2024
   cxLocalizer1.LoadFromFile(ExtractFilePath(ParamStr(0)) + 'MethodoLocalizer.ini');

   cxLocalizer1.Locale := 22538;

   cxLocalizer1.Active := True;

   if   not FileExists('VentaPromedio.xls')
   then FileCreate(ExtractFilePath(ParamStr(0)) + 'VentaPromedio.xls');

   MainForm.Caption := MainForm.Caption;


   // ABREVIACION A USAR PARA LA MONEDA EXTRANJERA
   s := 'select valor_str  from parametro where codigo=76';
   PQueryADO(ModuloBD.Q1, s, 'o', '');

   ABREV_MONEDA_EXTRANJERA := ModuloBD.Q1.FieldByName('valor_str').asstring;

   s := 'select valor_tipo_cambio from conf_sistema';
   PQueryADO(ModuloBD.Q1, s, 'o', '');

   VALOR_TIPO_CAMBIO := ModuloBD.Q1.FieldByName('valor_tipo_cambio').AsFloat;

   s := 'select valor from parametro where codigo=88';
   PQueryADO(ModuloBD.Q1, s, 'o', '');

   if   ModuloBD.Q1.FieldByName('valor').asInteger = 1
   then USA_REPORTES_X_MAIL := True
   else USA_REPORTES_X_MAIL := False;

   // USA EASYCLOUD
   s := 'select valor from parametro where codigo=100';
   PQueryADO(ModuloBD.Q1, s, 'o', '');

   if   ModuloBD.Q1.FieldByName('valor').asInteger = 1
   then USA_EASYCLOUD := True
   else USA_EASYCLOUD := False;

   MainForm.ClientHeight := 700;
   MainForm.ClientWidth  := 1024;

   s := 'select valor from parametro where codigo=120';
   PQueryADO(ModuloBD.Q1, s, 'o', '');

   if   ModuloBD.Q1.FieldByName('valor').asInteger = 1
   then USA_FACTURA_ELECTRONICA := True
   else USA_FACTURA_ELECTRONICA := False;

   s := 'select valor from parametro where codigo=121';
   PQueryADO(ModuloBD.Q1, s, 'o', '');

   if   ModuloBD.Q1.FieldByName('valor').asInteger = 1
   then USA_GUIA_ELECTRONICA := True
   else USA_GUIA_ELECTRONICA := False;

   s := 'select valor from parametro where codigo=122';
   PQueryADO(ModuloBD.Q1, s, 'o', '');

   if   ModuloBD.Q1.FieldByName('valor').asInteger = 1
   then USA_BOLETA_ELECTRONICA := True
   else USA_BOLETA_ELECTRONICA := False;

   s := 'select valor from parametro where codigo=133';
   PQueryADO(ModuloBD.Q1, s, 'o', '');

   if   ModuloBD.Q1.FieldByName('valor').asInteger = 1
   then USA_TRANSACCIONES_VENTA_OT := True
   else USA_TRANSACCIONES_VENTA_OT := False;

   s := 'select valor from parametro where codigo=139';
   PQueryADO(ModuloBD.Q1, s, 'o', '');

   if   ModuloBD.Q1.FieldByName('valor').asInteger = 1
   then MOSTRAR_NO_MOSTRAR_CUADRATURA := True
   else MOSTRAR_NO_MOSTRAR_CUADRATURA := False;

   s := 'select valor from parametro where codigo=149';
   PQueryADO(ModuloBD.Q1, s, 'o', '');

   if   ModuloBD.Q1.FieldByName('valor').asInteger = 1
   then USA_PROPINA_EFECTIVO := True
   else USA_PROPINA_EFECTIVO := False;

   s := 'select dp.etiqueta, p.nombre, p.id_pantalla from detalle_pantalla dp, pantalla p where dp.funcion=83 and dp.id_pantalla=p.id_pantalla';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   if   ModuloBD.qSS.FieldByName('id_pantalla').asstring <> ''
   then USA_PROPINA_EFECTIVO := True;

   SALTA_ESTADO_MESA := False;

   // USA REPORTE CUADRATURA POR IMPRESORA TERMICA
   s := 'select valor,valor_str from parametro where codigo=168';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 168:USA_REPORTE_CUADRATURA');

   if   ModuloBD.qSS.FieldByName('valor').asInteger = 1
   then USA_REPORTE_CUADRATURA := True
   else USA_REPORTE_CUADRATURA := False;

   // ENVIA REPORTE TOTAL CONSUMO POR CLIENTES DELIVERY - CRUDO Y SIN CENSURA
   s := 'select valor,valor_str from parametro where codigo=171';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 171:ENVIA_RPT_CRUDO');

   if   ModuloBD.qSS.FieldByName('valor').asInteger = 1
   then ENVIA_RPT_CRUDO := True
   else ENVIA_RPT_CRUDO := False;

   // USA CIERRE DE PERIODO SIN CIERRE DIARIO
   s := 'select valor,valor_str from parametro where codigo=178';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 171:USA_CIERRE_PERIODO_SIN_CD');

   if   ModuloBD.qSS.FieldByName('valor').asInteger = 1
   then USA_CIERRE_PERIODO_SIN_CD := True
   else USA_CIERRE_PERIODO_SIN_CD := False;

   s := 'select valor from parametro where codigo=182';
   PQueryADO(ModuloBD.Q1, s, 'o', '');

   if   ModuloBD.Q1.FieldByName('valor').asInteger = 1
   then USA_CIERRE_CI := True
   else USA_CIERRE_CI := False;

   // USA HORA ENVIO RPT CONSUMO HIST
   s := 'select valor from parametro where codigo=195';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 195:USA_HR_ENVIO');

   if   ModuloBD.qSS.FieldByName('valor').asInteger = 1
   then USA_HR_ENVIO := True
   else USA_HR_ENVIO := False;

   // NO USAR RESTA EFECTIVO EN EL ARQUEO
   s := 'select valor from parametro where codigo=200';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 200:NO_USA_RESTA_EFECTIVO');

   if   ModuloBD.qSS.FieldByName('valor').asInteger = 1
   then NO_USA_RESTA_EFECTIVO := True
   else NO_USA_RESTA_EFECTIVO := False;

   // USA CIERRE DE PERIODO EL ESTABLO
   s := 'select valor from parametro where codigo=204';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 204:USA_CIERRE_PERIODO_ESTABLO');

   if   ModuloBD.qSS.FieldByName('valor').asInteger = 1
   then USA_CIERRE_PERIODO_ESTABLO := True
   else USA_CIERRE_PERIODO_ESTABLO := False;

   // USA PAUSA INVENTARIO CLUB NAVAL
   s := 'select valor from parametro where codigo=217';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 217:USA_PAUSA_INVENTARIO');

   if   ModuloBD.qSS.FieldByName('valor').asInteger = 1
   then USA_PAUSA_INVENTARIO := True
   else USA_PAUSA_INVENTARIO := False;

   // USA BOTON CIERRE DIA FISCAL
   s := 'select valor from parametro where codigo=229';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 229:USA_CIERRE_DIA_FISCAL');

   if   ModuloBD.qSS.FieldByName('valor').asInteger = 1
   then USA_CIERRE_DIA_FISCAL := True
   else USA_CIERRE_DIA_FISCAL := False;

   // USA SUMAR PROPINA EFECTIVO A LA RECAUDACION Y ARQUEO
   s := 'select valor from parametro where codigo=230';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 230:USA_SUMA_PROPINA_EFECTIVO');

   if   ModuloBD.qSS.FieldByName('valor').asInteger = 1
   then USA_SUMA_PROPINA_EFECTIVO := True
   else USA_SUMA_PROPINA_EFECTIVO := False;

   // USA MUESTRA CUADRO RESUMEN EN LA CUADRATURA
   s := 'select valor from parametro where codigo=231';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   if   ModuloBD.qSS.FieldByName('valor').asInteger = 1
   then USA_CUADRO_RESUMEN_CUADRATURA := True
   else USA_CUADRO_RESUMEN_CUADRATURA := False;

   // NO TRASPASA A HISTORICOS LAS TABLAS MESA, PEDIDO, FPAGO_MESA
   s := 'select valor from parametro where codigo=237';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 237:TRASPASO_HISTORICOS');

   if   ModuloBD.qSS.FieldByName('valor').asInteger = 1
   then TRASPASO_HISTORICOS := True
   else TRASPASO_HISTORICOS := False;

   // USA REPORTE NUEVO DE CUADRATURA
   s := 'select valor from parametro where codigo=240';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 240:USA_NUEVO_REPORTE_CUADRATURA');

   if   ModuloBD.qSS.FieldByName('valor').asInteger = 1
   then USA_NUEVO_REPORTE_CUADRATURA := True
   else USA_NUEVO_REPORTE_CUADRATURA := False;

   // USA COSTO TEORICO EN LOS REPORTES DE PRODUCTOS
   s := 'select valor from parametro where codigo=224';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 224:USA_COSTO_TEORICO');

   if   ModuloBD.qSS.FieldByName('valor').asInteger = 1
   then USA_COSTO_TEORICO := True
   else USA_COSTO_TEORICO := False;

   // USA LA FORMA DE LOS RANCHOS AVANZADOS
   s := 'select valor from parametro where codigo=246';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 246:USA_RANCHOS_AVANZADO');

   if   ModuloBD.qSS.FieldByName('valor').asInteger = 1
   then USA_RANCHOS_AVANZADO := True
   else USA_RANCHOS_AVANZADO := False;

   // USA FECHA DEL COMPUTADOR EN EL CIERRE DE PERIODO
   s := 'select valor from parametro where codigo=247';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 247:USA_FECHA_SISTEMA');

   if   ModuloBD.qSS.FieldByName('valor').asInteger = 1
   then USA_FECHA_SISTEMA := True
   else USA_FECHA_SISTEMA := False;

   // ELIMINAR_DECIMALES_COMANDA_PRECTA
   s := 'select valor from parametro where codigo=131';
   PQueryADO(ModuloBD.qSS1, s, 'o', '');

   if   ModuloBD.qSS1.FieldByName('valor').asInteger = 1
   then ELIMINAR_DECIMALES_COMANDA_PRECTA := True
   else ELIMINAR_DECIMALES_COMANDA_PRECTA := False;

   // USA TITULO A LA PRECUENTA AL CIERRE, PARA DifERENCIAR DE LA PRECUENTA NORMAL
   s := 'select valor from parametro where codigo=202';
   PQueryADO(ModuloBD.qSS1, s, 'o', '');

   if   ModuloBD.qSS1.FieldByName('valor').asInteger = 1
   then USA_TITULO_PRECUENTA_ALCIERRE := True
   else USA_TITULO_PRECUENTA_ALCIERRE := False;

   // USA_PRECUENTAS_SIN_VALOR ---> PRECUENTAS
   s := 'select valor from parametro where codigo=84';
   PQueryADO(ModuloBD.qSS1, s, 'o', 'Parametro 84:USA_PRECUENTAS_SIN_VALOR');

   if   ModuloBD.qSS1.FieldByName('valor').asInteger = 1
   then USA_PRECUENTAS_SIN_VALOR := True
   else USA_PRECUENTAS_SIN_VALOR := False;

   // USA_RESALTA_TOTAL_PRCTA
   s := 'select valor from parametro where codigo=127';
   PQueryADO(ModuloBD.qSS1, s, 'o', 'Parametro 127:USA_RESALTA_TOTAL_PRCTA');

   if   ModuloBD.qSS1.FieldByName('valor').asInteger = 1
   then USA_RESALTA_TOTAL_PRCTA := True
   else USA_RESALTA_TOTAL_PRCTA := False;

   // IMPRESIÓN DE PRODUCTO CON PRECIO CERO EN PRECUENTAS
   s := 'select valor from parametro where codigo=10';
   PQueryADO(ModuloBD.qSS1, s, 'o', 'Seleccionando periodo');

   if   ModuloBD.qSS1.FieldByName('valor').AsFloat = 1
   then PCTAPRECIOCERO := True
   else PCTAPRECIOCERO := False;

   // PIE DE PAGINA METHOdo EN PRECUENTAS
   s := 'select valor, valor_str from parametro where codigo=31';
   PQueryADO(ModuloBD.qSS1, s, 'o', 'Seleccionando periodo');

   if   ModuloBD.qSS1.FieldByName('valor').asInteger = 1
   then PIE_METHODO := ModuloBD.qSS1.FieldByName('valor_str').asstring
   else PIE_METHODO := '';

   // USA_PROPINA_TOTALDESCUENTO ---> PRECUENTAS
   s := 'select valor from parametro where codigo=193';
   PQueryADO(ModuloBD.qSS1, s, 'o', 'Parametro 193:USA_PROPINA_TOTALDESCUENTO');

   if   ModuloBD.qSS1.FieldByName('valor').asInteger = 1
   then USA_PROPINA_TOTALDESCUENTO := True
   else USA_PROPINA_TOTALDESCUENTO := False;

   s := 'select url_api_funcionarios_pdv from conf_sistema';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   if ModuloBD.qSS.FieldByName('url_api_funcionarios_pdv').asstring = '' then begin

      ShowMessage('Imposible continuar. Debe especificar la URL DEL SERVICIO DE FUNCIONARIOS'
                + chr(13)
                + 'Ejecución terminada.');

      Halt;

   end
   else URL_API_FUNCIONARIOS := ModuloBD.qSS.FieldByName('url_api_funcionarios_pdv').asstring;

   // MODALIDAD DE IMPRESIÓN DE CUENTA
   s := 'select valor, activo from parametro where codigo=7';
   PQueryADO(ModuloBD.qSS1, s, 'o', 'Seleccionando periodo');

   PRINTCTAGRUPO := ModuloBD.qSS1.FieldByName('valor').AsFloat + ModuloBD.qSS1.FieldByName('activo').AsFloat;

   // CANTIDAD AGRUPADA EN PRECUENTAS
   s := 'select valor from parametro where codigo=32';
   PQueryADO(ModuloBD.qSS1, s, 'o', 'Seleccionando periodo');

   if   ModuloBD.qSS1.FieldByName('valor').asInteger = 1
   then CUENTA_AGRUPADA := True
   else CUENTA_AGRUPADA := False;

   // SEPARA PEDIDOS CUANDO CAMBIEN DE PERIODO ATENCION (HAPPY HOUR)
   s := 'select valor from parametro where codigo=201';
   PQueryADO(ModuloBD.qSS1, s, 'o', 'Parametro 201:SEPARA_PEDIDO_HAPPY_HOUR');

   if   ModuloBD.qSS1.FieldByName('valor').asInteger = 1
   then SEPARA_PEDIDO_HAPPY_HOUR := True
   else SEPARA_PEDIDO_HAPPY_HOUR := False;

   //PIE DE FIRMA FACH Y CARABINEROS
   s := 'select valor from parametro where codigo=262';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 262:PIE_FIRMA_CARABINEROS');

   if   ModuloBD.qSS.FieldByName('valor').AsInteger = 1
   then PIE_FIRMA_CARABINEROS := True
   else PIE_FIRMA_CARABINEROS := False;

   s := 'select valor from parametro where codigo=263';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Parametro 263:PIE_FIRMA_FACH');

   if   ModuloBD.qSS.FieldByName('valor').AsInteger = 1
   then PIE_FIRMA_FACH := True
   else PIE_FIRMA_FACH := False;

   s := 'select nombre_pc from versiones_modulos where upper(nombre_pc)=''' + UpperCase(NombrePC) + '''';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   if ModuloBD.qSS.FieldByName('nombre_pc').asstring = '' then begin

      s := 'insert into versiones_modulos (nombre_pc, backreportes, subida_cloud) values (' + '''' + UpperCase(NombrePC) + ''',' + '''2.11.16'',0)';

      PQueryADO(ModuloBD.qSS, s, 'e', '');

   end
   else begin

      s := 'update versiones_modulos set backreportes=''2.11.16'', subida_cloud=0 where upper(nombre_pc)=''' + UpperCase(NombrePC) + '''';

      PQueryADO(ModuloBD.qSS, s, 'e', '');

   end;

   // USA NO REALIZAR CIERRE DE PERIODO MAS DE UNA VEZ  -  30/05/2022
   s := 'select valor,valor_str from parametro where codigo=252';
   PQueryADO(ModuloBD.qSS1, s, 'o', 'Parametro 252:USA_NO_REALIZAR_CP_MAS_1VEZ');

   if ModuloBD.qSS1.FieldByName('valor').asInteger = 1 then begin

      USA_NO_REALIZAR_CP_MAS_1VEZ := True;

      if ModuloBD.qSS1.FieldByName('valor_str').asstring = '' then begin

        ShowMessage('ADVERTENCIA: Usted activo el parametro 252. Por defecto el tiempo para el próximo'
                  + chr(13)
                  + 'cierre de periodo es de 20 días, despues de realizado el último cierre');

        NUMERO_DIAS_CIERRE := 20

      end
      else NUMERO_DIAS_CIERRE := ModuloBD.qSS1.FieldByName('valor_str').asInteger;

   end
   else USA_NO_REALIZAR_CP_MAS_1VEZ := False;

   with TRegistry.Create do
   try

       RootKey := HKEY_CURRENT_USER;
       if not OpenKey('\Control Panel\International', False) then
         raise Exception.Create('Error leyendo el registro');

       Writestring('sDecimal', '.'); // Numero simbolo decimal
       Writestring('sThousand', ','); // Numero simbolo miles
       Writestring('sCurrency', '$');
       Writestring('iCurrDigits', '2');
       Writestring('iDigits', '2');
       Writestring('sMonThousandSep', '.');
       Writestring('sMonDecimalSep', ',');
       Writestring('sList', ';');

       sdecimal := Readstring('sDecimal');
       Sthousand := Readstring('sThousand');
       sMonTh := Readstring('sMonThousandSep');
       sMonDe := Readstring('sMonDecimalSep');

   finally

       CloseKey;

       Free;

   end;


 //aqui va el cod sebas

   ActualizanotaCreditoOperador;

   ActualizaConsumoDirectos;

   ActualizaTransferencias;

end;

procedure TMainForm.Button26MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[28]);
end;

procedure TMainForm.Button31MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[34]);
end;

procedure GrabaBoletas(var Query: TADOQuery; Tipo_Boleta: string; Codigo_Local: string);
var

  squery, Docto, CodLocal, cuentas_nulas, numero_boleta, Turno: string;

  bini, bfin, bidx, itDIni, itd, ndoc, dif: integer;

  tdocto: real;

begin

   bini := 0;
   bfin := 0;
   bidx := 0;

   while (not Query.Eof) and (Query.FieldByName('id_Tipodocto').asInteger <> 0) do begin

      if (bini = 0) then begin

         bini   := Query.FieldByName('numero').asInteger;
         bidx   := bini;
         bfin   := bini;
         tdocto := Query.FieldByName('nmonto').AsFloat;
         itDIni := Query.FieldByName('id_tipoDocto').asInteger;
         Docto  := Query.FieldByName('tipo_Docto').asstring;
         Turno  := Query.FieldByName('id_turno').asstring;

      end
      else begin

         itd    := Query.FieldByName('id_tipoDocto').asInteger;
         ndoc   := Query.FieldByName('numero').asInteger;
         tdocto := tdocto + Query.FieldByName('nmonto').AsFloat;
         Docto  := Query.FieldByName('tipo_Docto').asstring;
         Turno  := Query.FieldByName('id_turno').asstring;
         bidx   := bidx + 1;
         bfin   := bidx;
         dif    := abs(bidx - ndoc);

         if (itd <> itDIni) then begin

            bfin   := bidx - 1;
            tdocto := tdocto - Query.FieldByName('nmonto').AsFloat;

            squery := 'Insert into BOLETAS (dfecha,id_turno,ncaja,nmonto,nboleini,nbolefin,clocal,tipo_documento) '
                    + ' VALUES ('
                    + '''' + DiaFiscalBD + ''','
                    + Turno + ','
                    + IntToStr(itDIni) + ','
                    + FloatToStr(tdocto) + ','
                    + IntToStr(bini) + ','
                    + IntToStr(bfin) + ','
                    + '''' + Codigo_Local + ''','
                    + '''' + Tipo_Boleta + ''')';

            PQueryADO(ModuloBD.qSS1, squery, 'e', 'Generacion Tabla Boletas');

            bini   := ndoc;
            bidx   := bini;
            bfin   := ndoc;
            itDIni := itd;
            tdocto := Query.FieldByName('nmonto').AsFloat;

         end
         else
         if (dif > 20) then begin // correlativo cambio más de 20 folios;

            bfin := bidx - 1;

            squery := 'Insert into BOLETAS (dfecha,id_turno,ncaja,nmonto,nboleini,nbolefin,clocal,tipo_documento)'
                    + ' VALUES ('
                    + '''' + DiaFiscalBD + ''','
                    + Turno + ','
                    + IntToStr(itDIni) + ','
                    + FloatToStr(tdocto) + ','
                    + IntToStr(bini) + ','
                    + IntToStr(bfin) + ','
                    + '''' + Codigo_Local + ''','
                    + '''' + Tipo_Boleta + ''')';

            PQueryADO(ModuloBD.qSS1, squery, 'e', 'Generacion Tabla Boletas');

            bini   := ndoc;
            bidx   := ndoc;
            bfin   := ndoc;
            tdocto := 0;

         end
         else
         if   (dif >= 1)
         then bidx := ndoc;

      end;

      Query.Next;

   end;

   squery := 'Insert into BOLETAS (dfecha, id_turno, ncaja, nmonto, nboleini, nbolefin, clocal, tipo_documento) '
           + ' VALUES ('
           + '''' + DiaFiscalBD + ''','
           + Turno + ','
           + IntToStr(itDIni) + ','
           + FloatToStr(tdocto) + ','
           + IntToStr(bini) + ','
           + IntToStr(bfin) + ','
           + '''' + Codigo_Local + ''','
           + '''' + Tipo_Boleta + ''')';

   PQueryADO(ModuloBD.qSS1, squery, 'e', 'Generacion Tabla Boletas');

end;

procedure GrabaOtrosDocumentos(var Query: TADOQuery; Codigo_Local: string);
var

   squery, DoctoIni, Docto, CodLocal, cuentas_nulas, numero_boleta, Turno : string;

   bini, bfin, bidx, itDIni, itd, ndoc, dif: integer;

   tdocto: real;

begin

   bini := 0;
   bfin := 0;
   bidx := 0;

   while (not ModuloBD.SS_Query.Eof) and (ModuloBD.SS_Query.FieldByName('id_Tipodocto').asInteger <> 0) do begin

      if (bini = 0) then begin

         bini     := ModuloBD.qSS.FieldByName('ndoc').asInteger;
         bidx     := bini;
         bfin     := bini;
         tdocto   := ModuloBD.SS_Query.FieldByName('nmonto').AsFloat;
         itDIni   := ModuloBD.SS_Query.FieldByName('id_tipoDocto').asInteger;
         DoctoIni := ModuloBD.SS_Query.FieldByName('tipo_Docto').asstring;
         Turno    := ModuloBD.SS_Query.FieldByName('id_turno').asstring;

      end
      else begin

         itd    := ModuloBD.SS_Query.FieldByName('id_tipoDocto').asInteger;
         ndoc   := ModuloBD.qSS.FieldByName('ndoc').asInteger;
         tdocto := tdocto + ModuloBD.SS_Query.FieldByName('nmonto').AsFloat;
         Docto  := ModuloBD.SS_Query.FieldByName('tipo_Docto').asstring;
         Turno  := ModuloBD.SS_Query.FieldByName('id_turno').asstring;
         bidx   := bidx + 1;
         bfin   := bidx;
         dif    := abs(bidx - ndoc);

         if (itd <> itDIni) then begin

            bfin   := bidx - 1;
            tdocto := tdocto - ModuloBD.SS_Query.FieldByName('nmonto').AsFloat;

            squery := 'Insert into BOLETAS (dfecha, id_turno, ncaja, nmonto, nboleini, nbolefin, clocal, tipo_documento) '
                    + ' VALUES ('
                    + '''' + DiaFiscalBD + ''','
                    + Turno + ','
                    + IntToStr(itDIni) + ','
                    + FloatToStr(tdocto) + ','
                    + IntToStr(bini) + ','
                    + IntToStr(bfin) + ','
                    + '''' + Codigo_Local + ''','
                    + '''' + DoctoIni + ''')';

            PQueryADO(ModuloBD.qSS1, squery, 'e', 'Generacion Tabla Boletas');

            bini     := ndoc;
            bidx     := bini;
            bfin     := ndoc;
            itDIni   := itd;
            tdocto   := ModuloBD.SS_Query.FieldByName('nmonto').AsFloat;
            DoctoIni := Docto;

         end
         else
         if (dif > 20) then begin

            bfin := bidx - 1;

            squery := 'Insert into BOLETAS (dfecha, id_turno, ncaja, nmonto, nboleini, nbolefin, clocal, tipo_documento) '
                    + ' VALUES ('
                    + '''' + DiaFiscalBD + ''','
                    + Turno + ','
                    + IntToStr(itDIni) + ','
                    + FloatToStr(tdocto) + ','
                    + IntToStr(bini) + ','
                    + IntToStr(bfin) + ','
                    + '''' + Codigo_Local + ''','
                    + '''' + Docto + ''')';

            PQueryADO(ModuloBD.qSS1, squery, 'e', 'Generacion Tabla Boletas');

            bini   := ndoc;
            bidx   := ndoc;
            bfin   := ndoc;
            tdocto := 0;

         end
         else
         if (dif >= 1) then begin

            bidx := ndoc;
            bfin := bidx; // Probando comportamiento. By Alex 24/10/2008

         end;

      end;

      ModuloBD.SS_Query.Next;

   end;

   squery := 'Insert into BOLETAS (dfecha, id_turno, ncaja, nmonto, nboleini, nbolefin, clocal, tipo_documento) '
           + ' VALUES ('
           + '''' + DiaFiscalBD + ''','
           + Turno + ','
           + IntToStr(itDIni) + ','
           + FloatToStr(tdocto) + ','
           + IntToStr(bini) + ','
           + IntToStr(bfin) + ','
           + '''' + Codigo_Local + ''','
           + '''' + Docto + ''')';

   PQueryADO(ModuloBD.qSS1, squery, 'e', 'Generacion Tabla Boletas');

end;

procedure Genera_Tabla_Boletas(Turno: integer);
var

  squery, Docto, CodLocal, cuentas_nulas, Tipo_Boleta, numero_boleta, parte_numerica, ncaja, s, NombreArchivo : string;

  bini, bfin, bidx, itDIni, itd, ndoc, dif: integer;

  tdocto: real;

  ArchLog: textfile;

begin

   NombreArchivo := 'LogGeneraBoletas.txt';

   AssignFile(ArchLog, NombreArchivo);

      {$I-}

   System.Append(ArchLog);

      {$I+}

   if   IOResult <> 0
   then Rewrite(ArchLog);

   squery := 'select codigo FROM conf_sistema';
   PQueryADO(ModuloBD.qSS, squery, 'o', 'Generacion Tabla Boletas ');

   CodLocal := ModuloBD.qSS.FieldByName('codigo').asstring;

   if   CodLocal = ''
   then CodLocal := '-';

   FormatSettings.shortdateformat := 'yyyy-mm-dd';

   if MULTIPLES_CAJAS then begin

      s := 'select id_tipodocto from tipo_docto where upper(documento) like ''%' + CAJA + '''';
      PQueryADO(ModuloBD.qSS, s, 'o', 'buscando id_tipodocto de la CAJA ');

      while not(ModuloBD.qSS.Eof) do begin

         ncaja := ModuloBD.qSS.FieldByName('id_tipodocto').asstring;

         squery := 'delete from boletas where dfecha=''' + DiaFiscalBD + ''' and id_turno=' + IntToStr(Turno) + ' and ncaja=' + ncaja;

         PQueryADO(ModuloBD.qSS3, squery, 'e', 'Eliminando tabla BOLETAS');

         ModuloBD.qSS.Next;

      end;

      squery := 'select t.id_tipodocto,t.documento as tipo_docto,m.monto as nmonto, cast(replace(m.ndocto,''F-'','''') as real) as numero, m.id_turno '
              + 'from docto_cliente m, tipo_docto t '
              + 'where m.id_tipodocto=t.id_tipodocto' + ' and m.fecha=''' + DiaFiscalBD + ''''
              + ' and m.id_turno=' + IntToStr(Turno)
              + ' and m.ndocto like ''F%'' and m.estado <> ''A'' '
              + ' and upper(t.documento) = ''' + COMPUTERNAME + ''' '
              + ' order by t.id_tipoDocto,numero,t.documento';

      PQueryADO(ModuloBD.qSS, squery, 'o', 'Generacion Tabla Boletas ');

      WriteLn(ArchLog, squery);

      if   not(ModuloBD.qSS.Eof)
      then GrabaBoletas(ModuloBD.qSS, 'BOLETAS FISCALES', CodLocal);

      squery := 'select t.id_tipodocto,t.documento as tipo_docto,m.monto as nmonto, cast(replace(m.ndocto,''M-'','''') as real) as numero, '
              + 'm.id_turno, m.estado '
              + 'from docto_cliente m, tipo_docto t where m.id_tipodocto=t.id_tipodocto '
              + 'and m.fecha=''' + DiaFiscalBD + ''''
              + ' and m.id_turno=' + IntToStr(Turno)
              + ' and m.ndocto like ''M%'' and m.estado <> ''A'' '
              + ' and upper(t.documento) = ''' + COMPUTERNAME + ''' '
              + ' order by t.id_tipoDocto,numero,t.documento';
      PQueryADO(ModuloBD.qSS, squery, 'o', 'Generacion Tabla Boletas ');

      WriteLn(ArchLog, squery);

      if   not(ModuloBD.qSS.Eof)
      then GrabaBoletas(ModuloBD.qSS, 'BOLETAS MANUALES', CodLocal);

      squery := 'select t.id_tipodocto,t.documento as tipo_docto,m.monto as nmonto,m.ndocto as ndoc,m.id_turno '
              + 'from docto_cliente m, tipo_docto t '
              + 'where m.id_tipodocto=t.id_tipodocto' + ' and m.fecha=''' + DiaFiscalBD + ''''
              + ' and m.id_turno=' + IntToStr(Turno)
              + ' and t.documento not like ''BOLETA%'' and m.estado <> ''A'''
              + ' and t.documento like ''%' + CAJA + ''' and m.ndocto not like ''E%'' '
              + ' order by t.id_tipoDocto,m.ndocto,t.documento';
      PQueryADO(ModuloBD.qSS, squery, 'o', 'Generacion Tabla Boletas ');

      WriteLn(ArchLog, squery);

      if   not ModuloBD.qSS.Eof
      then GrabaOtrosDocumentos(ModuloBD.qSS, CodLocal);

      if   USA_BOLETA_ELECTRONICA
      then WriteLn(ArchLog, 'Valor USA_BOLETA_ELECTRONICA=True')
      else WriteLn(ArchLog, 'Valor USA_BOLETA_ELECTRONICA=False');

      if USA_BOLETA_ELECTRONICA then begin

         s := 'select t.id_tipodocto,t.documento as tipo_docto,m.monto as nmonto, cast(replace(m.ndocto,''E-'','''') as real) as numero, '
            + 'm.id_turno, m.estado '
            + 'from docto_cliente m, tipo_docto t '
            + 'where m.id_tipodocto=t.id_tipodocto and m.fecha=''' + DiaFiscalBD + ''''
            + ' and m.id_turno=' + IntToStr(Turno) + ' and m.ndocto like ''E%'' and m.estado <> ''A'' and t.factor=1 '
            + ' and upper(t.documento) = ''' + COMPUTERNAME + ''' '
            + ' order by t.id_tipoDocto,numero,t.documento';
         PQueryADO(ModuloBD.qSS, s, 'o', 'Generacion Tabla Boletas ');

         WriteLn(ArchLog, s);

         if   not ModuloBD.qSS.Eof
         then GrabaBoletas(ModuloBD.qSS, 'BOLETAS ELECTRONICAS', CodLocal);

      end;

      if USA_FACTURA_ELECTRONICA then begin

         s := 'select t.id_tipodocto,t.documento as tipo_docto,m.monto as nmonto, cast(replace(m.ndocto,''E-'','''') as real) as numero, '
            + 'm.id_turno, m.estado '
            + 'from docto_cliente m, tipo_docto t '
            + 'where m.id_tipodocto=t.id_tipodocto and m.fecha=''' + DiaFiscalBD + ''''
            + ' and m.id_turno=' + IntToStr(Turno) + ' and m.ndocto like ''E%'' and m.estado <> ''A'' and t.factor=2 '
            + ' and t.documento like ''%' + CAJA + ''' '
            + ' order by t.id_tipoDocto,numero,t.documento';
         PQueryADO(ModuloBD.qSS, s, 'o', 'Generacion Tabla Boletas ');

         WriteLn(ArchLog, s);

         if   not ModuloBD.qSS.Eof
         then GrabaBoletas(ModuloBD.qSS, 'FACTURAS ELECTRONICAS', CodLocal);

      end;

      if USA_GUIA_ELECTRONICA then begin

         s := 'select t.id_tipodocto,t.documento as tipo_docto,m.monto as nmonto, cast(replace(m.ndocto,''E-'','''') as real) as numero, '
            + 'm.id_turno, m.estado '
            + 'from docto_cliente m, tipo_docto t '
            + 'where m.id_tipodocto=t.id_tipodocto and m.fecha=''' + DiaFiscalBD + ''''
            + 'and m.id_turno=' + IntToStr(Turno)
            + ' and m.ndocto like ''E%'' and m.estado <> ''A'' and t.factor=3 '
            + ' and t.documento like ''%' + CAJA + ''' '
            + ' order by t.id_tipoDocto,numero,t.documento';
         PQueryADO(ModuloBD.qSS, s, 'o', 'Generacion Tabla Boletas ');

         WriteLn(ArchLog, s);

         if   not ModuloBD.qSS.Eof
         then GrabaBoletas(ModuloBD.qSS, 'GUIAS ELECTRONICAS', CodLocal);

      end;

   end
   else begin

      squery := 'delete from boletas where dfecha=''' + DiaFiscalBD + ''' and id_turno=' + IntToStr(Turno);
      PQueryADO(ModuloBD.qSS, squery, 'e', 'Generacion Tabla Boletas ');

      squery := 'select t.id_tipodocto,t.documento as tipo_docto,m.monto as nmonto, cast(replace(m.ndocto,''F-'','''') as real) as numero, m.id_turno '
              + 'from docto_cliente m, tipo_docto t '
              + 'where m.id_tipodocto=t.id_tipodocto' + ' and m.fecha=''' + DiaFiscalBD + ''''
              + ' and m.id_turno=' + IntToStr(Turno)
              + ' and m.ndocto like ''F%'' and m.estado <> ''A'' '
              + ' order by t.id_tipoDocto,numero,t.documento';
      PQueryADO(ModuloBD.qSS, squery, 'o', 'Generacion Tabla Boletas ');

      WriteLn(ArchLog, squery);

      if   not(ModuloBD.qSS.Eof)
      then GrabaBoletas(ModuloBD.qSS, 'BOLETAS FISCALES', CodLocal);

      squery := 'select t.id_tipodocto,t.documento as tipo_docto,m.monto as nmonto, cast(replace(m.ndocto,''M-'','''') as real) as numero, '
              + 'm.id_turno, m.estado from docto_cliente m, '
              + 'tipo_docto t where m.id_tipodocto=t.id_tipodocto '
              + 'and m.fecha=''' + DiaFiscalBD + ''''
              + ' and m.id_turno=' + IntToStr(Turno)
              + ' and m.ndocto like ''M%'' and m.estado <> ''A'' '
              + ' order by t.id_tipoDocto,numero,t.documento';
      PQueryADO(ModuloBD.qSS, squery, 'o', 'Generacion Tabla Boletas ');

      WriteLn(ArchLog, squery);

      if   not(ModuloBD.qSS.Eof)
      then GrabaBoletas(ModuloBD.qSS, 'BOLETAS MANUALES', CodLocal);

      squery := 'select t.id_tipodocto,t.documento as tipo_docto,m.monto as nmonto,m.ndocto as ndoc,m.id_turno '
              + 'from docto_cliente m, tipo_docto t '
              + 'where m.id_tipodocto=t.id_tipodocto'
              + ' and m.fecha=''' + DiaFiscalBD + ''''
              + ' and m.id_turno=' + IntToStr(Turno)
              + ' and t.documento not like ''BOLETA%'' and m.estado <> ''A'' and m.ndocto not like ''E%'' '
              + ' order by t.id_tipoDocto,m.ndocto,t.documento';
      PQueryADO(ModuloBD.qSS, squery, 'o', 'Generacion Tabla Boletas ');

      WriteLn(ArchLog, squery);

      if   not(ModuloBD.qSS.Eof)
      then GrabaOtrosDocumentos(ModuloBD.qSS, CodLocal);

      if USA_BOLETA_ELECTRONICA then begin

         s := 'select t.id_tipodocto,t.documento as tipo_docto,m.monto as nmonto, cast(replace(m.ndocto,''E-'','''') as real) as numero, m.id_turno '
            + 'from docto_cliente m, tipo_docto t '
            + 'where m.id_tipodocto=t.id_tipodocto' + ' and m.fecha=''' + DiaFiscalBD + ''''
            + ' and m.id_turno=' + IntToStr(Turno)
            + ' and m.ndocto like ''E%'' and m.estado <> ''A'' and t.factor=1 '
            + ' order by t.id_tipoDocto,numero,t.documento ';
         PQueryADO(ModuloBD.qSS, s, 'o', 'Generacion Tabla Boletas ');

         WriteLn(ArchLog, s);

         if   not ModuloBD.qSS.Eof
         then GrabaBoletas(ModuloBD.qSS, 'BOLETAS ELECTRONICAS', CodLocal);

      end;

      if USA_FACTURA_ELECTRONICA then begin

         s := 'select t.id_tipodocto,t.documento as tipo_docto,m.monto as nmonto, cast(replace(m.ndocto,''E-'','''') as real) as numero, '
            + 'm.id_turno, m.estado '
            + 'from docto_cliente m, tipo_docto t '
            + 'where m.id_tipodocto=t.id_tipodocto and m.fecha=''' + DiaFiscalBD + ''''
            + ' and m.id_turno=' + IntToStr(Turno)
            + ' and m.ndocto like ''E%'' and m.estado <> ''A'' and t.factor=2 '
            + ' order by t.id_tipoDocto,numero,t.documento';
         PQueryADO(ModuloBD.qSS, s, 'o', 'Generacion Tabla Boletas ');

         WriteLn(ArchLog, s);

         if   not ModuloBD.qSS.Eof
         then GrabaBoletas(ModuloBD.qSS, 'FACTURAS ELECTRONICAS', CodLocal);

      end;

      if USA_GUIA_ELECTRONICA then begin

         s := 'select t.id_tipodocto,t.documento as tipo_docto,m.monto as nmonto, cast(replace(m.ndocto,''E-'','''') as real) as numero, '
            + 'm.id_turno, m.estado '
            + 'from docto_cliente m, tipo_docto t '
            + 'where m.id_tipodocto=t.id_tipodocto and m.fecha=''' + DiaFiscalBD + ''''
            + ' and m.id_turno=' + IntToStr(Turno)
            + ' and m.ndocto like ''E%'' and m.estado <> ''A'' and t.factor=3 '
            + ' order by t.id_tipoDocto,numero,t.documento';
         PQueryADO(ModuloBD.qSS, s, 'o', 'Generacion Tabla Boletas ');

         WriteLn(ArchLog, s);

         if   not ModuloBD.qSS.Eof
         then GrabaBoletas(ModuloBD.qSS, 'GUIAS ELECTRONICAS', CodLocal);

      end;

   end;

   WriteLn(ArchLog, '--------------------------------------------------------------------------------------');

   CloseFile(ArchLog);

end;

procedure Genera_Archivos_Cory;
begin
end;

procedure TMainForm.Timer1Timer(Sender: TObject);
begin
  if Progreso then
    ProgressBar.StepIt;
end;

procedure TMainForm.TimerPausaInventarioTimer(Sender: TObject);
var
  s: string;
begin

   if USA_PAUSA_INVENTARIO then begin

      TimerPausaInventario.Enabled := False;

      s := 'select id_periodo from periodo where upper(estado)=''P''';
      PQueryADO(ModuloBD.Q3, s, 'o', '');

      if ModuloBD.Q3.FieldByName('id_periodo').asInteger >= 1 then begin

         UFrmAlertaInvPausado.Label2.visible := False;
         UFrmAlertaInvPausado.Label4.visible := False;
         UFrmAlertaInvPausado.ShowModal;

      end;

   end;

end;

procedure TMainForm.Button42Click(Sender: TObject);
begin

end;

// ****************************************************************************//
procedure TMainForm.btnRebajeProduccionClick(Sender: TObject);
begin

end;

// ****************************************************************************//
procedure TMainForm.ApplicationEvents1Exception(Sender: TObject; E: Exception);
var
  LogFile: textfile;
  FileName: string;
begin

  FileName := ExtractFilePath(ParamStr(0)) + 'Error.log';

  AssignFile(LogFile, FileName);

  if   FileExists(FileName)
  then Append(LogFile)
  else Rewrite(LogFile);

  WriteLn(LogFile, DateTimeToStr(Now) + ' ' + ' ==> ' + Screen.Activeform.name + ': ' + E.message);

  CloseFile(LogFile);

end;

procedure TMainForm.BotonBuscarClick(Sender: TObject);
begin

  edbuscamenuExit(nil);

end;

procedure TMainForm.Button50MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[39]);
end;

procedure TMainForm.Button52MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[2]);
end;

procedure TMainForm.Button60Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmRptvariacionCostoReceta')
    then Application.CreateForm(TFrmRptvariacionCostoReceta, FrmRptvariacionCostoReceta);

    if   not IsForm('TFrmFiltrovarCostoReceta')
    then Application.CreateForm(TFrmFiltrovarCostoReceta, FrmFiltrovarCostoReceta);

    FrmFiltrovarCostoReceta.ShowModal;

  finally

    FrmFiltrovarCostoReceta.Free;
    FrmRptvariacionCostoReceta.Free;

  end;

end;

procedure TMainForm.Button25MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[8]);
end;

procedure TMainForm.Button32MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[9]);
end;

procedure TMainForm.BtnVtaCIngresoMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[11]);
end;

procedure TMainForm.Button38MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[0]);
end;

procedure TMainForm.Button60MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[10]);
end;

procedure TMainForm.Button41MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[12]);
end;

procedure TMainForm.Button43MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[13]);
end;

procedure TMainForm.Button54MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[14]);
end;

procedure TMainForm.BtnFpagoMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[18]);
end;

procedure TMainForm.btnRebajeProduccionMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[20]);
end;

procedure TMainForm.Button55MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[21]);
end;

procedure TMainForm.Button42MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[22]);
end;

procedure TMainForm.Button36MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[23]);
end;

procedure TMainForm.Button40MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[29]);
end;

procedure TMainForm.Button37MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[30]);
end;

procedure TMainForm.Button51MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[31]);
end;

procedure TMainForm.Button30MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[32]);
end;

procedure TMainForm.Button53MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[33]);
end;

procedure TMainForm.Button61MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[36]);
end;

procedure TMainForm.btnCierreMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[37]);
end;

procedure TMainForm.Button39MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[40]);
end;

procedure TMainForm.Button29MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[42]);
end;

procedure TMainForm.Button62MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[43]);
end;

procedure TMainForm.Button27MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[44]);
end;

procedure TMainForm.Button57MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[50]);
end;

procedure TMainForm.Button58MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[52]);
end;

procedure TMainForm.Button59MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[53]);
end;

procedure TMainForm.Button56MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: integer);
begin
  Memo1.Lines.clear;
  Memo1.Lines.add(PARAMETROS[54]);
end;

procedure TMainForm.Button72Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmRptVentaMenu')
    then Application.CreateForm(TFrmRptVentaMenu, FrmRptVentaMenu);

    if   not IsForm('TFrmFiltroVtaMenu')
    then Application.CreateForm(TFrmFiltroVtaMenu, FrmFiltroVtaMenu);

    FrmFiltroVtaMenu.ShowModal;

  finally

    FrmRptVentaMenu.Free;
    FrmFiltroVtaMenu.Free;

  end;

end;

procedure TMainForm.Timer3Timer(Sender: TObject);
var
  s: string;
begin

  if MANDA_MENSAJE then begin

    MANDA_MENSAJE := False;

    s := 'select id_diafacturacion from dias_facturacion where numero_dia=' +

      IntToStr(DayOfTheMonth(date));

    PQueryADO(ModuloBD.qSS_FacturaCliente, s, 'o', '');

    if ModuloBD.qSS_FacturaCliente.FieldByName('id_diafacturacion').asstring <> '' then begin

      // Creamos Form

      try

        if   not IsForm('TFrmAlertaFactura')
        then Application.CreateForm(TFrmAlertaFactura, FrmAlertaFactura);

        FrmAlertaFactura.ShowModal;

      finally

        FrmAlertaFactura.Free;

      end;

    end;

  end;

end;

procedure TMainForm.Button79Click(Sender: TObject);
begin

  // Creamos Form

  try

    if   not IsForm('TFrmRptVtaMenuConsolidado')
    then Application.CreateForm(TFrmRptVtaMenuConsolidado, FrmRptVtaMenuConsolidado);

    if   not IsForm('TFrmFiltroVtaMenuConsolidado')
    then Application.CreateForm(TFrmFiltroVtaMenuConsolidado, FrmFiltroVtaMenuConsolidado);

    FrmFiltroVtaMenuConsolidado.ShowModal;

  finally

    FrmRptVtaMenuConsolidado.Free;
    FrmFiltroVtaMenuConsolidado.Free;

  end;

end;

end.
