unit UFrmRankingCompras;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, strutils, math, cxGridExportLink,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinOffice2019DarkGray,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Data.Win.ADODB, Vcl.Menus, Vcl.StdCtrls, cxButtons,
  cxContainer, Vcl.ComCtrls, dxCore, cxDateUtils, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxGroupBox, cxCurrencyEdit, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  System.ImageList, Vcl.ImgList, cxImageList, dxSkinBasic, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, dxSkinsForm, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxTrackBar, dxRangeTrackBar, cxMemo, dxGDIPlusClasses,
  cxImage, cxExport, dxSpreadSheet, dxSpreadSheetCore, dxSpreadSheetCoreHistory,
  dxSpreadSheetCoreStyles, dxSpreadSheetCoreStrs, dxSpreadSheetConditionalFormatting,
  dxSpreadSheetConditionalFormattingRules, dxSpreadSheetClasses,
  dxSpreadSheetContainers, dxSpreadSheetFormulas, dxSpreadSheetHyperlinks,
  dxSpreadSheetFunctions, dxSpreadSheetStyles, dxSpreadSheetGraphics,
  dxSpreadSheetPrinting, dxSpreadSheetTypes, dxSpreadSheetUtils, dxUIAClasses,
  Vcl.DBCtrls, cxGeometry, dxFramedControl, dxPanel;

type
  TFrmRankingCompra = class(TForm, IcxExportBeforeSave)
    Panel1: TPanel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    DataSource1: TDataSource;
    QryRankingcompra: TADOQuery;
    QryRankingcompraN_Compras: TIntegerField;
    QryRankingcompraCod_Art: TIntegerField;
    QryRankingcompraNombre: TWideStringField;
    QryRankingcompraCantidad: TFloatField;
    QryRankingcompraUnid: TWideStringField;
    QryRankingcompraNeto: TFloatField;
    QryRankingcompraIVA: TFloatField;
    QryRankingcompraILA: TFMTBCDField;
    QryRankingcompraDescuento: TFMTBCDField;
    QryRankingcompraTotal: TFloatField;
    cxGrid1DBTableView1N_Compras: TcxGridDBColumn;
    cxGrid1DBTableView1Cod_Art: TcxGridDBColumn;
    cxGrid1DBTableView1Nombre: TcxGridDBColumn;
    cxGrid1DBTableView1Cantidad: TcxGridDBColumn;
    cxGrid1DBTableView1Unid: TcxGridDBColumn;
    cxGrid1DBTableView1Neto: TcxGridDBColumn;
    cxGrid1DBTableView1IVA: TcxGridDBColumn;
    cxGrid1DBTableView1ILA: TcxGridDBColumn;
    cxGrid1DBTableView1Descuento: TcxGridDBColumn;
    cxGrid1DBTableView1Total: TcxGridDBColumn;
    QryRankingcompraporcenta: TFloatField;
    qryexecute: TADOQuery;
    cxGrid1DBTableView1porcenta: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ilMedium: TcxImageList;
    Panel2: TPanel;
    bntconsulta: TcxButton;
    btnimprime: TcxButton;
    btnexportaexcel: TcxButton;
    QryConfSistemas: TADOQuery;
    QryConfSistemasID_CONF: TAutoIncField;
    QryConfSistemasRUT: TWideStringField;
    QryConfSistemasNOMBRE: TWideStringField;
    QryConfSistemasDIRECCION: TWideStringField;
    QryConfSistemassincronizador: TIntegerField;
    QryConfSistemasTELEFONO: TWideStringField;
    QryConfSistemasFAX: TWideStringField;
    QryConfSistemasemail: TWideStringField;
    QryConfSistemasLOGO: TBlobField;
    QryConfSistemasRUTCONTACTO: TWideStringField;
    QryConfSistemasCONTACTO: TWideStringField;
    QryConfSistemasTEL_CONTACTO: TWideStringField;
    QryConfSistemasOBSERVACION: TWideStringField;
    QryConfSistemasDIAFISCAL: TDateField;
    QryConfSistemasCOMISION: TFloatField;
    QryConfSistemasERROR: TWideStringField;
    QryConfSistemasIMP: TFloatField;
    QryConfSistemasPIE1: TWideStringField;
    QryConfSistemasPIE2: TWideStringField;
    QryConfSistemasPIE3: TWideStringField;
    QryConfSistemasPIE4: TWideStringField;
    QryConfSistemasPIE5: TWideStringField;
    QryConfSistemasPIE6: TWideStringField;
    QryConfSistemasPIE7: TWideStringField;
    QryConfSistemasPIE8: TWideStringField;
    QryConfSistemasPIE9: TWideStringField;
    QryConfSistemasPIE10: TWideStringField;
    QryConfSistemasCUENTACIERRE: TIntegerField;
    QryConfSistemasBD: TIntegerField;
    QryConfSistemasversion: TIntegerField;
    QryConfSistemascodigo: TWideStringField;
    QryConfSistemasw: TIntegerField;
    QryConfSistemascosteo: TIntegerField;
    QryConfSistemasarqueo: TIntegerField;
    QryConfSistemasIVA: TFloatField;
    QryConfSistemasnservidor: TWideStringField;
    QryConfSistemasid_local: TIntegerField;
    QryConfSistemasglosa_convenio: TWideStringField;
    QryConfSistemaspie_adicional: TWideMemoField;
    QryConfSistemasFOLIO: TIntegerField;
    QryConfSistemasCIERRE_INICIADO: TIntegerField;
    QryConfSistemascierre_turno: TIntegerField;
    QryConfSistemascierre_diario: TIntegerField;
    QryConfSistemasPRECIERRE: TIntegerField;
    QryConfSistemasNOMBRE_CLIENTE: TWideStringField;
    QryConfSistemasRUT_CLIENTE: TIntegerField;
    QryConfSistemasDV_CLIENTE: TWideStringField;
    QryConfSistemasVALOR_TIPO_CAMBIO: TFloatField;
    QryConfSistemasFOLIO_MONITOR: TIntegerField;
    QryConfSistemasCOMUNA: TWideStringField;
    QryConfSistemasCIUDAD: TWideStringField;
    QryConfSistemasACTIVIDAD_ECONOMICA: TWideStringField;
    QryConfSistemasID_LOCAL_SII: TIntegerField;
    QryConfSistemasRUT_DOCTO_ELECTRONICO: TIntegerField;
    QryConfSistemasDV_DOCTO_ELECTRONICO: TWideStringField;
    QryConfSistemasNOMBRE_DOCTO_ELECTRONICO: TWideStringField;
    QryConfSistemasGIRO_DOCTO_ELECTRONICO: TWideStringField;
    QryConfSistemasCARPETA_DOCTO_ELECTRONICO: TWideStringField;
    QryConfSistemasOFICINA_SII_DOCTO_ELECTRONICO: TWideStringField;
    QryConfSistemasRESOLUCION_SII: TWideStringField;
    QryConfSistemasURL_CONSULTA_BOLETA: TWideStringField;
    QryConfSistemasURL_SERVICIO_SCOTIAPESOS: TWideStringField;
    QryConfSistemasCASA_MATRIZ_DTE: TWideStringField;
    QryConfSistemasCALLE_CASA_MATRIZ_DTE: TWideStringField;
    QryConfSistemasCOMUNA_CASA_MATRIZ_DTE: TWideStringField;
    QryConfSistemasCIUDAD_CASA_MATRIZ_DTE: TWideStringField;
    QryConfSistemasURL_FACTURACION_ACEPTA: TWideStringField;
    QryConfSistemasURL_ECOMMERCE: TWideStringField;
    QryConfSistemasURL_SERVIDOR_IMPRESION: TWideStringField;
    QryConfSistemasPUERTO_SERVIDOR_IMPRESION: TWideStringField;
    QryConfSistemasURL_SERVIDOR_SUBE_CLOUD: TWideStringField;
    QryConfSistemastiempo_alert_1: TIntegerField;
    QryConfSistemastiempo_alert_2: TIntegerField;
    QryConfSistemastiempo_alert_3: TIntegerField;
    QryConfSistemasSUBE_COSTOS_STOCK: TIntegerField;
    QryConfSistemasCOMUNA_LOCAL: TWideStringField;
    QryConfSistemasCIUDAD_LOCAL: TWideStringField;
    QryConfSistemasCODIGO_VERSION: TWideStringField;
    QryConfSistemasruta_transformacion: TWideStringField;
    QryConfSistemasVERSION_MINIMA_TABLET: TWideStringField;
    QryConfSistemasVERSION_ACTUAL_TABLET: TWideStringField;
    QryConfSistemasESTADO_CLIENTE_PAGO: TIntegerField;
    QryConfSistemasFBH_ID: TIntegerField;
    QryConfSistemasid_cloud: TWideStringField;
    QryConfSistemasv_servicios_bajada: TWideStringField;
    QryConfSistemasv_servicios_subida: TWideStringField;
    QryConfSistemasurl_onepay: TWideStringField;
    QryConfSistemasURL_SERVIDOR_BAJA_CLOUD: TWideStringField;
    QryConfSistemasestado_sincronizacion: TIntegerField;
    QryConfSistemasultima_sincronizacion: TDateTimeField;
    QryConfSistemasCONEX_CLOUD: TIntegerField;
    QryConfSistemasURL_SERVIDOR_WS: TWideStringField;
    QryConfSistemasCIERREDIAFISCAL: TDateField;
    QryConfSistemasKEY_AUTORIZACION_TBK: TWideStringField;
    QryConfSistemasURL_POS_TBK: TWideStringField;
    QryConfSistemasCAMPO_DOCUMENTO_MAQUIPAN: TWideStringField;
    QryConfSistemasCAMPO_DOCUMENTO_TRANSBANK: TWideStringField;
    QryConfSistemasSUBIDA_CLOUD: TIntegerField;
    QryConfSistemasZONA_HORARIA: TWideStringField;
    QryConfSistemasURL_TIMEZONE_API: TWideStringField;
    QryConfSistemasDIFERENCIA_MIN_WAR: TIntegerField;
    QryConfSistemasDIFERENCIA_MIN_APK: TIntegerField;
    QryConfSistemasURL_CENTRAL: TWideStringField;
    QryConfSistemasURL_SERVICIO_IMPRESION: TWideStringField;
    QryConfSistemasURL_API_FUNCIONARIOS_PDV: TStringField;
    QryConfSistemasID_COMISION: TStringField;
    QryConfSistemasAPI_KEY_FUNCIONARIOS: TStringField;
    QryConfSistemasURL_API_HOTELES_PDV: TStringField;
    QryConfSistemasAPI_KEY_HOTELES: TStringField;
    QryConfSistemasTOKEN_HOTELES: TStringField;
    QryConfSistemasCHK_TABLAS_INVENTARIO: TIntegerField;
    QryConfSistemasURL_UPLOAD_FILE: TStringField;
    QryConfSistemasURL_API_GASTRONOMICO: TStringField;
    QryConfSistemasURL_MANUALES: TStringField;
    QryConfSistemasUBICACION_APP_RESERVA: TStringField;
    QryConfSistemasCARPETA_ARCHIVO_RESPALDO_LISTADO_CIERREPERIODO: TStringField;
    QryConfSistemasUBICACION_ARCHIVO_BAT: TStringField;
    Label5: TLabel;
    cxTrackBar1: TcxTrackBar;
    QryFueraRanking: TADOQuery;
    Panel3: TPanel;
    cxMemotot: TcxMemo;
    btnsalir: TcxButton;
    cxb_limpiafiltros: TcxButton;
    cxImage1: TcxImage;
    SaveDialog1: TSaveDialog;
    Lbl_NumTop: TLabel;
    Lbl_Fechas: TLabel;
    Lbl_Orden: TLabel;
    procedure QryRankingcompraCalcFields(DataSet: TDataSet);
    procedure bntconsultaClick(Sender: TObject);
    procedure btnexportaexcelClick(Sender: TObject);
    procedure btnimprimeClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure cxTrackBar1PropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnsalirClick(Sender: TObject);
    procedure cxb_limpiafiltrosClick(Sender: TObject);
    procedure OnBeforeSave(Sender: TdxSpreadSheet);
    procedure dxComponentPrinter1Link1CustomDrawPageHeader(Sender: TObject;
      ACanvas: TCanvas; APageIndex: Integer; var ARect: TRect; ANom,
      ADenom: Integer; var ADefaultDrawText,
      ADefaultDrawBackground: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
var
    sumafuerarank,  lasumatotal: real;

    fgrupo, fproveedor1, fproveedor2, fproveedor3, FiltroProveedorNC, topvalor,
    sqlstring, fdesde, fhasta, FiltroPeriodo, OrdenTop, FiltroFechasFact,
    FiltroFechasGuia, FiltroFechasBole, FiltroFechasNC, FiltroPeriodoFact,
    FiltroPeriodoGuia, FiltroPeriodoBole, FiltroPeriodoNC : string;


    f_desde, f_hasta : TDateTime;

    { Public declarations }
    procedure KeyPress1(padre: TForm; var Key: Char);
    function sumatotal: real;
    function totfueraranking: real;
    procedure consulta;

  end;

var
  FrmRankingCompra: TFrmRankingCompra;

implementation

{$R *.dfm}

uses DmBD, DecGral, shared;

procedure TFrmRankingCompra.KeyPress1(padre: TForm; var Key: Char);
var

  ds: TDataSet;

begin

   if Key = #13 then begin

      if not(padre.ActiveControl is TcxGrid) then begin

         Key := #0;
         padre.Perform(WM_NEXTDLGCTL, 0, 0); //

      end;

   end;

   if   (Key = #16)
   then ds.refresh;

end;

procedure TFrmRankingCompra.bntconsultaClick(Sender: TObject);
var

   ResultadoDivision : real;

begin

   consulta;

   cxMemotot.Properties.ReadOnly := False;
   cxMemotot.Lines.clear;
   cxMemotot.Lines.Add('');

   ResultadoDivision := sumafuerarank / cxGrid1DBTableView1.DataController.Summary.FooterSummaryValues[0];

   if   ResultadoDivision = 1
   then ResultadoDivision := 0;

   cxMemotot.Lines.add('Otros fuera del Ranking: ' + FormatFloat('###,##0.0#',
                                                                 sumafuerarank -
                                                                 cxGrid1DBTableView1.DataController.Summary.FooterSummaryValues[0])
                                                                 + '  '
                                                                 + FormatFloat('0.00%', roundto(ResultadoDivision,-2)));

   cxMemotot.Lines.add('Total Compras: ' + FormatFloat('###,##0.0#',
                                                       cxGrid1DBTableView1.DataController.Summary.FooterSummaryValues[0])
                                                       + '  '
                                                       + FormatFloat('0.00%', 100));

   cxMemotot.Properties.ReadOnly:=True;


   FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
   Lbl_Fechas.Caption := 'Rango de fechas: ' + DateToStr(f_desde) + ' al ' + DateToStr(f_hasta);

end;

procedure TFrmRankingCompra.btnexportaexcelClick(Sender: TObject);
var

  archivo: widestring;

  nombrearch, hora, fecha: string;

  GeneroArchivo : boolean;

begin

   nombrearch := 'Rankincompra';

   hora := copy(TimeToStr(time), 1, 8);

   DateTimeToString(fecha, 'yyyymmdd', date);

   archivo := ExtractFilePath(ParamStr(0)) + nombrearch + ansireplacestr(fecha, '/', '') + ansireplacestr(hora, ':', '') + '.xls';

   SaveDialog1.FileName := archivo;

   if SaveDialog1.Execute then begin

      archivo       := SaveDialog1.FileName;
      GeneroArchivo := True;

   end
   else GeneroArchivo := False;

   if GeneroArchivo then begin

      ExportGridToExcel(archivo, cxGrid1, true, true, true, 'xls', Self);

      ShowMessage('Exportacion Existosa!!!. El archivo lo puede encontrar en la siguiente ubicacion: "' + archivo + '"');

   end;

end;

procedure TFrmRankingCompra.btnimprimeClick(Sender: TObject);
var

   ResultadoDivision : real;

begin

   formatsettings.ShortDateFormat := 'DD/MM/YYYY';
   formatsettings.LongDateFormat := 'DD/MM/YYYY';
   dxComponentPrinter1Link1.ReportTitle.Text := 'LISTADO RANKING COMPRAS '
                                               +'  Desde: ' + DateToStr(f_desde)
                                               +'  al ' + DateToStr(f_hasta)
                                               +#10#13
                                               +'Comision: ' + QryConfSistemasNOMBRE.AsString
                                               +#10#13
                                               +'Direccion: ' + QryConfSistemasDIRECCION.AsString;

   ResultadoDivision := sumafuerarank / cxGrid1DBTableView1.DataController.Summary.FooterSummaryValues[0];

   if   ResultadoDivision = 1
   then ResultadoDivision := 0;

   dxComponentPrinter1Link1.ReportFootnotes.Text := 'Otros fuera del Ranking: '
                                                   +FormatFloat('###,##0.0#', sumafuerarank -
                                                                              cxGrid1DBTableView1.DataController.Summary.FooterSummaryValues[0])
                                                   + '  '
                                                   +FormatFloat('0.00%', ResultadoDivision)
                                                   +#10#13
                                                   +'Total Compras: ' + FormatFloat('###,##0.0#', cxGrid1DBTableView1.DataController.Summary.FooterSummaryValues[0])
                                                   + '  '
                                                   +FormatFloat('0.00%', 100);


  //Para que salgan los datos en el footer de cada pagina
{  dxComponentPrinter1Link1.PrinterPage.PageFooter.CenterTitle.Add('Otros fuera del Ranking: ' +
    FormatFloat('0.00', sumafuerarank - cxGrid1DBTableView1.DataController.
    Summary.FooterSummaryValues[0]) + '  ' + FormatFloat('0.00%',
    sumafuerarank / cxGrid1DBTableView1.DataController.Summary.
    FooterSummaryValues[0]) + '   Total Compras: ' +
    FormatFloat('0.00', cxGrid1DBTableView1.DataController.Summary.
    FooterSummaryValues[0]) + '  ' + FormatFloat('0.00%', 100));   }



  //dxComponentPrinter1.Preview(true, nil);

  dxComponentPrinter1Link1.Preview();

end;

procedure TFrmRankingCompra.dxComponentPrinter1Link1CustomDrawPageHeader(
  Sender: TObject; ACanvas: TCanvas; APageIndex: Integer; var ARect: TRect;
  ANom, ADenom: Integer; var ADefaultDrawText,
  ADefaultDrawBackground: Boolean);
var
   ATempRect: TRect;
begin

   ATempRect := Rect(ARect.Left, ARect.Top, ARect.Left + ARect.Bottom - ARect.Top, ARect.Bottom);

   ACanvas.StretchDraw(ATempRect, cxImage1.Picture.Graphic);

end;


procedure TFrmRankingCompra.btnsalirClick(Sender: TObject);
begin

   Close;

end;

procedure TFrmRankingCompra.consulta;
begin

  sumafuerarank := 0;
  sumafuerarank := totfueraranking;

  sqlstring := 'SELECT  ' + topvalor
              +' N_Compras, Cod_Art, Nombre, SUM(Cantidad) AS Cantidad, Unid, SUM(Neto) AS Neto, SUM(IVA) AS IVA, '
              +'SUM(ILA) AS ILA, SUM(Descuento) AS Descuento, SUM(Total) AS Total '
              +'FROM ( '
              +'SELECT COUNT(DISTINCT df.id_factura) AS N_Compras, df.id_articulo AS Cod_Art, a.Nombre, '
              +'SUM(df.Cantidad - dbo.FN_NotaCreditoCantidad(df.id_articulo, f.id_factura)) AS Cantidad, '
              +'u.abrev AS Unid, '
              +'SUM(df.precio - dbo.FN_NotaCreditoPrecio(df.id_articulo, f.id_factura)) AS Neto, '
              +'SUM(df.imp1 - (dbo.FN_NotaCreditoPrecio(df.id_articulo, f.id_factura)*(a.impuesto1/100))) AS IVA, '
              +'SUM(df.imp2 - (dbo.FN_NotaCreditoPrecio(df.id_articulo, f.id_factura)*(a.impuesto2/100))) AS ILA, '
              +'SUM(df.desc_monto - dbo.FN_NotaCreditoDescto(df.id_articulo, f.id_factura)) AS Descuento, '
              +'SUM(((df.cantidad*df.precio)+(df.imp1+df.imp2)-df.desc_monto)- '
              +'((dbo.FN_NotaCreditoCantidad(df.id_articulo, f.id_factura)*dbo.FN_NotaCreditoPrecio(df.id_articulo, f.id_factura))+ '
              +'(((dbo.FN_NotaCreditoPrecio(df.id_articulo, f.id_factura)*((dbo.FN_NotaCreditoPrecio(df.id_articulo, f.id_factura)*(a.impuesto1/100)))+ '
              +'dbo.FN_NotaCreditoPrecio(df.id_articulo, f.id_factura)*((dbo.FN_NotaCreditoPrecio(df.id_articulo, f.id_factura)*(a.impuesto2/100))))*dbo.FN_NotaCreditoCantidad(df.id_articulo, f.id_factura)) '
              +'-dbo.FN_NotaCreditoDescto(df.id_articulo, f.id_factura)))) AS Total '
              +'FROM [bdpos].[dbo].[detalle_facturahist] df '
              +'inner join [bdpos].[dbo].[facturahist] f on df.id_factura=f.id_factura '
              +'INNER JOIN [bdpos].[dbo].[articulo] a ON a.id_articulo=df.id_articulo '
              +'INNER JOIN [bdpos].[dbo].[conversion_unid] cu ON cu.id_articulo=a.id_articulo '
              +'INNER JOIN [bdpos].[dbo].[unidad] u ON u.id_unidad=cu.id_unid_compra '
              +'INNER JOIN [bdpos].[dbo].[grupo_articulos] ga ON a.id_grupo = ga.id_grupo '
              +'where f.id_factura>0 '
              +FiltroFechasFact
              +fgrupo
              +fproveedor1
              +FiltroPeriodoFact
              +' GROUP BY df.id_articulo, a.Nombre, u.abrev '
              +' UNION ALL '
              +'SELECT COUNT(DISTINCT dg.id_guia) AS N_Compras, dg.id_articulo AS Cod_Art, a.Nombre, SUM(dg.Cantidad2) AS Cantidad, '
              +'u.abrev AS Unid, SUM(dg.precio2) AS Neto, SUM(((dg.precio2/1.81)-dg.precio2)*-1) AS IVA, (0*1) AS ILA, SUM(dg.desc_monto) AS Descuento, '
              +'SUM((dg.cantidad2*dg.precio2)*1.19) AS Total '
              +'FROM [bdpos].[dbo].[detalle_guia] dg '
              +'inner join [bdpos].[dbo].[guia] g on dg.id_guia=g.id_guia '
              +'INNER JOIN [bdpos].[dbo].[articulo] a ON a.id_articulo=dg.id_articulo '
              +'INNER JOIN [bdpos].[dbo].[conversion_unid] cu ON cu.id_articulo=a.id_articulo '
              +'INNER JOIN [bdpos].[dbo].[unidad] u ON u.id_unidad=cu.id_unid_compra '
              +'INNER JOIN [bdpos].[dbo].[grupo_articulos] ga ON a.id_grupo = ga.id_grupo '
              +'WHERE dg.id_guia IN (SELECT id_guia FROM [bdpos].[dbo].[guia] WHERE estado=' + QuotedStr('S') + ') '
              +FiltroFechasGuia
              +fgrupo
              +fproveedor2
              +FiltroPeriodoGuia
              +' GROUP BY dg.id_articulo, a.Nombre, u.abrev '
              +' UNION ALL '
              +'SELECT COUNT(DISTINCT db.id_boletacompra) AS N_Compras, db.id_articulo AS Cod_Art, a.Nombre, SUM(db.Cantidad) AS Cantidad, '
              +'u.abrev AS Unid, SUM(db.precio) AS Neto, SUM(db.imp1) AS IVA, SUM(db.imp2) AS ILA, SUM(db.descuento) AS Descuento, '
              +'SUM((db.cantidad*db.precio)+(db.imp1+db.imp2)-db.descuento) AS Total '
              +'FROM [bdpos].[dbo].[detalle_boleta_compra_hist] db '
              +'inner join [bdpos].[dbo].[boleta_compra_hist] bc on db.id_boletacompra=bc.id_boletacompra '
              +'INNER JOIN [bdpos].[dbo].[articulo] a ON a.id_articulo=db.id_articulo '
              +'INNER JOIN [bdpos].[dbo].[conversion_unid] cu ON cu.id_articulo=a.id_articulo '
              +'INNER JOIN [bdpos].[dbo].[unidad] u ON u.id_unidad=cu.id_unid_compra '
              +'INNER JOIN [bdpos].[dbo].[grupo_articulos] ga ON a.id_grupo = ga.id_grupo '
              +'where bc.id_boletacompra>0 '
              +FiltroFechasBole
              +fgrupo
              +fproveedor3
              +FiltroPeriodoBole
              +' GROUP BY db.id_articulo, a.Nombre, u.abrev '
{
              +' UNION ALL '
              +'SELECT COUNT(DISTINCT dnc.id_notacredito) AS N_Compras, dnc.id_articulo AS Cod_Art, a.Nombre, '
              +'SUM(dnc.dnc_cantidad)*-1 AS Cantidad, u.abrev AS Unid, SUM(dnc.dnc_preciounit)*-1 AS Neto, '
              +'SUM(dnc.dnc_preciounit*(a.impuesto1/100))*-1 AS IVA, SUM(dnc.dnc_preciounit*(a.impuesto2/100))*-1 AS ILA, '
              +'SUM(isnull(dnc.desc_monto,0)) AS Descuento, '
              +'SUM((dnc.dnc_cantidad*dnc.dnc_preciounit)+((dnc.dnc_preciounit*(a.impuesto1/100)*dnc.dnc_cantidad)+'
              +'(dnc.dnc_preciounit*(a.impuesto2/100)*dnc.dnc_cantidad))-isnull(dnc.desc_monto,0))*-1 AS Total '
              +'FROM [bdpos].[dbo].[detalle_nc_hist] dnc inner join [bdpos].[dbo].[nota_credito_hist] nc on dnc.id_notacredito=nc.id_notacredito '
              +'INNER JOIN [bdpos].[dbo].[articulo] a ON a.id_articulo=dnc.id_articulo '
              +'INNER JOIN [bdpos].[dbo].[conversion_unid] cu ON cu.id_articulo=a.id_articulo '
              +'INNER JOIN [bdpos].[dbo].[unidad] u ON u.id_unidad=cu.id_unid_compra '
              +'INNER JOIN [bdpos].[dbo].[grupo_articulos] ga ON a.id_grupo = ga.id_grupo '
              +'where nc.id_notacredito>0 AND nc.nc_clase=5 '
              +FiltroFechasNC
              +fgrupo
              +FiltroProveedorNC
              +FiltroPeriodoNC
              +' GROUP BY dnc.id_articulo, a.Nombre, u.abrev '
}
              + ') AS subquery '
              +'GROUP BY N_Compras, Cod_Art, Nombre, Unid '
              +OrdenTop;

  lasumatotal := 0;
  lasumatotal := sumatotal;

  QryRankingcompra.close;
  QryRankingcompra.SQL.Text := sqlstring;
  QryRankingcompra.open;
  QryRankingcompra.First;

end;

procedure TFrmRankingCompra.cxb_limpiafiltrosClick(Sender: TObject);
begin

   cxTrackBar1.EditValue := 0;

   Lbl_NumTop.Caption := 'Valor seleccionado del TOP: ' + FloatToStr(cxTrackBar1.EditValue);

end;

procedure TFrmRankingCompra.cxTrackBar1PropertiesChange(Sender: TObject);
var

   ResultadoDivision : real;

begin

   if   (cxTrackBar1.EditValue = 0) or (cxTrackBar1.EditValue = 100)
   then topvalor := ' '
   else topvalor := ' TOP ' + FloatToStr(cxTrackBar1.EditValue);

   Lbl_NumTop.Caption := 'Valor seleccionado del TOP: ' + FloatToStr(cxTrackBar1.EditValue);

   consulta;

   if QryRankingcompra.RecordCount = 0 then begin

      ShowMessage('No existen datos para mostrar.');

      Exit;

   end;

   cxMemotot.Properties.ReadOnly:=False;

   cxMemotot.Lines.clear;
   cxMemotot.Lines.Add('');

   ResultadoDivision := sumafuerarank / cxGrid1DBTableView1.DataController.Summary.FooterSummaryValues[0];

   if   ResultadoDivision = 1
   then ResultadoDivision := 0;


   cxMemotot.Lines.add('Otros fuera del Ranking: ' + FormatFloat('###,##0.0#', sumafuerarank -
                                                                         cxGrid1DBTableView1.DataController.Summary.FooterSummaryValues[0])
                                                   + '  ' + FormatFloat('0.00%', ResultadoDivision));

   cxMemotot.Lines.add('Total Compras: ' + FormatFloat('###,##0.0#', cxGrid1DBTableView1.DataController.Summary.FooterSummaryValues[0])
                                         + '  ' + FormatFloat('0.00%', 100));

   cxMemotot.Properties.ReadOnly:=True;

end;

procedure TFrmRankingCompra.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Release;
end;


procedure TFrmRankingCompra.FormCreate(Sender: TObject);
begin

   OrdenTop := ' ORDER BY Total DESC';

end;

procedure TFrmRankingCompra.FormKeyPress(Sender: TObject; var Key: Char);
begin

  KeyPress1(self, Key);

end;

procedure TFrmRankingCompra.QryRankingcompraCalcFields(DataSet: TDataSet);
begin

  QryRankingcompraporcenta.AsFloat := (QryRankingcompraTotal.AsFloat / lasumatotal) * 100;

end;

function TFrmRankingCompra.sumatotal: real;
var
  sumatot: real;
  s : string;
begin

   result  := 0;
   sumatot := 0;

   qryexecute.close;

   qryexecute.SQL.Text := sqlstring;

   qryexecute.open;
   qryexecute.First;

   qryexecute.First;

   while not qryexecute.Eof do begin

     sumatot := sumatot + qryexecute.FieldByName('Total').AsFloat;
     qryexecute.next;

   end;

   result := sumatot;

end;

function TFrmRankingCompra.totfueraranking: real;
var
  sumatot: real;
  sqlstring2, s: string;
begin

  result := 0;
  sumatot := 0;
  sqlstring2 := 'SELECT '
               +'N_Compras, Cod_Art, Nombre, SUM(Cantidad) AS Cantidad, Unid, SUM(Neto) AS Neto, SUM(IVA) AS IVA, SUM(ILA) AS ILA, SUM(Descuento) AS Descuento, SUM(Total) AS Total '
               +'FROM ( '
               +'SELECT COUNT(DISTINCT df.id_factura) AS N_Compras, df.id_articulo AS Cod_Art, a.Nombre, '
               +'SUM(df.Cantidad - dbo.FN_NotaCreditoCantidad(df.id_articulo, f.id_factura)) AS Cantidad, '
               +'u.abrev AS Unid, '
               +'SUM(df.precio - dbo.FN_NotaCreditoPrecio(df.id_articulo, f.id_factura)) AS Neto, '
               +'SUM(df.imp1 - (dbo.FN_NotaCreditoPrecio(df.id_articulo, f.id_factura)*(a.impuesto1/100))) AS IVA, '
               +'SUM(df.imp2 - (dbo.FN_NotaCreditoPrecio(df.id_articulo, f.id_factura)*(a.impuesto2/100))) AS ILA, '
               +'SUM(df.desc_monto - dbo.FN_NotaCreditoDescto(df.id_articulo, f.id_factura)) AS Descuento, '
               +'SUM(((df.cantidad*df.precio)+(df.imp1+df.imp2)-df.desc_monto)- '
               +'((dbo.FN_NotaCreditoCantidad(df.id_articulo, f.id_factura)*dbo.FN_NotaCreditoPrecio(df.id_articulo, f.id_factura))+ '
               +'(((dbo.FN_NotaCreditoPrecio(df.id_articulo, f.id_factura)*((dbo.FN_NotaCreditoPrecio(df.id_articulo, f.id_factura)*(a.impuesto1/100)))+ '
               +'dbo.FN_NotaCreditoPrecio(df.id_articulo, f.id_factura)*((dbo.FN_NotaCreditoPrecio(df.id_articulo, f.id_factura)*(a.impuesto2/100))))*dbo.FN_NotaCreditoCantidad(df.id_articulo, f.id_factura)) '
               +'-dbo.FN_NotaCreditoDescto(df.id_articulo, f.id_factura)))) AS Total '
               +'FROM [bdpos].[dbo].[detalle_facturahist] df '
               +'inner join [bdpos].[dbo].[facturahist] f on df.id_factura=f.id_factura '
               +'INNER JOIN [bdpos].[dbo].[articulo] a ON a.id_articulo=df.id_articulo '
               +'INNER JOIN [bdpos].[dbo].[conversion_unid] cu ON cu.id_articulo=a.id_articulo '
               +'INNER JOIN [bdpos].[dbo].[unidad] u ON u.id_unidad=cu.id_unid_compra '
               +'INNER JOIN [bdpos].[dbo].[grupo_articulos] ga ON a.id_grupo = ga.id_grupo '
               +'where f.id_factura>0 '
               +FiltroFechasFact
               +fgrupo
               +fproveedor1
               +FiltroPeriodoFact
               +' GROUP BY df.id_articulo, a.Nombre, u.abrev '
               +' UNION ALL '
               +'SELECT '
               +'COUNT(DISTINCT dg.id_guia) AS N_Compras, dg.id_articulo AS Cod_Art, a.Nombre, SUM(dg.Cantidad2) AS Cantidad, u.abrev AS Unid, '
               +'SUM(dg.precio2) AS Neto, SUM(((dg.precio2/1.81)-dg.precio2)*-1) AS IVA, (0*1) AS ILA, SUM(dg.desc_monto) AS Descuento, '
               +'SUM((dg.cantidad2*dg.precio2)*1.19) AS Total '
               +'FROM [bdpos].[dbo].[detalle_guia] dg '
               +'inner join [bdpos].[dbo].[guia] g on dg.id_guia=g.id_guia '
               +'INNER JOIN [bdpos].[dbo].[articulo] a ON a.id_articulo=dg.id_articulo '
               +'INNER JOIN [bdpos].[dbo].[conversion_unid] cu ON cu.id_articulo=a.id_articulo '
               +'INNER JOIN [bdpos].[dbo].[unidad] u ON u.id_unidad=cu.id_unid_compra '
               +'INNER JOIN [bdpos].[dbo].[grupo_articulos] ga ON a.id_grupo = ga.id_grupo '
               +'WHERE dg.id_guia IN (SELECT id_guia FROM [bdpos].[dbo].[guia] WHERE estado='+ QuotedStr('S') + ') '
               +FiltroFechasGuia
               +fgrupo
               +fproveedor2
               +FiltroPeriodoGuia
               +' GROUP BY dg.id_articulo, a.Nombre, u.abrev '
               +' UNION ALL '
               +'SELECT '
               +'COUNT(DISTINCT db.id_boletacompra) AS N_Compras, db.id_articulo AS Cod_Art, a.Nombre, SUM(db.Cantidad) AS Cantidad, u.abrev AS Unid, SUM(db.precio) AS Neto, SUM(db.imp1) AS IVA, '
               +'SUM(db.imp2) AS ILA, SUM(db.descuento) AS Descuento, SUM((db.cantidad*db.precio)+(db.imp1+db.imp2)-db.descuento) AS Total '
               +'FROM [bdpos].[dbo].[detalle_boleta_compra_hist] db '
               +'inner join [bdpos].[dbo].[boleta_compra_hist] bc on db.id_boletacompra=bc.id_boletacompra '
               +'INNER JOIN [bdpos].[dbo].[articulo] a ON a.id_articulo=db.id_articulo '
               +'INNER JOIN [bdpos].[dbo].[conversion_unid] cu ON cu.id_articulo=a.id_articulo '
               +'INNER JOIN [bdpos].[dbo].[unidad] u ON u.id_unidad=cu.id_unid_compra '
               +'INNER JOIN [bdpos].[dbo].[grupo_articulos] ga ON a.id_grupo = ga.id_grupo '
               +'where bc.id_boletacompra>0 '
               +FiltroFechasBole
               +fgrupo
               +fproveedor3
               +FiltroPeriodoBole
               +' GROUP BY db.id_articulo, a.Nombre, u.abrev '
{
               +' UNION ALL '
               +'SELECT COUNT(DISTINCT dnc.id_notacredito) AS N_Compras, dnc.id_articulo AS Cod_Art, a.Nombre, '
               +'SUM(dnc.dnc_cantidad)*-1 AS Cantidad, u.abrev AS Unid, SUM(dnc.dnc_preciounit)*-1 AS Neto, '
               +'SUM(dnc.dnc_preciounit*(a.impuesto1/100))*-1 AS IVA, SUM(dnc.dnc_preciounit*(a.impuesto2/100))*-1 AS ILA, '
               +'SUM(isnull(dnc.desc_monto,0)) AS Descuento, '
               +'SUM((dnc.dnc_cantidad*dnc.dnc_preciounit)+((dnc.dnc_preciounit*(a.impuesto1/100)*dnc.dnc_cantidad)+'
               +'(dnc.dnc_preciounit*(a.impuesto2/100)*dnc.dnc_cantidad))-isnull(dnc.desc_monto,0))*-1 AS Total '
               +'FROM [bdpos].[dbo].[detalle_nc_hist] dnc inner join [bdpos].[dbo].[nota_credito_hist] nc on dnc.id_notacredito=nc.id_notacredito '
               +'INNER JOIN [bdpos].[dbo].[articulo] a ON a.id_articulo=dnc.id_articulo '
               +'INNER JOIN [bdpos].[dbo].[conversion_unid] cu ON cu.id_articulo=a.id_articulo '
               +'INNER JOIN [bdpos].[dbo].[unidad] u ON u.id_unidad=cu.id_unid_compra '
               +'INNER JOIN [bdpos].[dbo].[grupo_articulos] ga ON a.id_grupo = ga.id_grupo '
               +'where nc.id_notacredito>0 AND nc.nc_clase=5 '
               +FiltroFechasNC
               +fgrupo
               +FiltroProveedorNC
               +FiltroPeriodoNC
               +' GROUP BY dnc.id_articulo, a.Nombre, u.abrev '
}
               +') AS subquery '
               +'GROUP BY N_Compras, Cod_Art, Nombre, Unid '
               +OrdenTop;

  QryFueraRanking.close;
  QryFueraRanking.SQL.Text := sqlstring2;
  QryFueraRanking.open;
  QryFueraRanking.First;

  QryFueraRanking.First;

  while not QryFueraRanking.Eof do begin

    sumatot := sumatot + QryFueraRanking.FieldByName('Total').AsFloat;
    QryFueraRanking.next;

  end;

  result := sumatot;

end;


procedure TFrmRankingCompra.OnBeforeSave(Sender: TdxSpreadSheet);
var

   ACell: TdxSpreadSheetCell;

   MaxFilas : integer;

begin

   Sender.ActiveSheetAsTable.InsertRows(0, 1);

   ACell := Sender.ActiveSheetAsTable.CreateCell(0, 0);
   ACell.AsString := 'LISTADO RANKING COMPRAS';
   ACell.Style.Font.Size := 12;
   ACell.Style.Font.Style := [fsBold];
   ACell.Style.Font.Color := clBlack;
   ACell.Style.WordWrap := False;


   Sender.ActiveSheetAsTable.InsertRows(1, 1);
   ACell := Sender.ActiveSheetAsTable.CreateCell(1, 0);
   ACell.AsString := 'Comisión: ' + QryConfSistemasNOMBRE.AsString;

   Sender.ActiveSheetAsTable.InsertRows(2, 1);
   ACell := Sender.ActiveSheetAsTable.CreateCell(2, 0);
   ACell.AsString := 'Dirección: ' + QryConfSistemasDIRECCION.AsString;
   {
   Sender.ActiveSheetAsTable.InsertRows(3, 1);
   ACell := Sender.ActiveSheetAsTable.CreateCell(3, 2);
   ACell.AsString := 'Fecha: ';
   }
   //Sender.ActiveSheetAsTable.Rows[0].ApplyBestFit;

   MaxFilas := QryRankingCompra.RecordCount + 6;

   Sender.ActiveSheetAsTable.InsertRows(MaxFilas,1);
   ACell := Sender.ActiveSheetAsTable.CreateCell(MaxFilas, 0);
   ACell.AsString := 'Otros fuera del Ranking: '+FormatFloat('###,##0.0#', sumafuerarank -
                                                                     cxGrid1DBTableView1.DataController.Summary.FooterSummaryValues[0])
                                                +'  '
                                                +FormatFloat('0.00%', sumafuerarank / cxGrid1DBTableView1.DataController.Summary.FooterSummaryValues[0]);
   ACell.Style.WordWrap := False;

   Sender.ActiveSheetAsTable.InsertRows(MaxFilas + 1, 1);
   Acell := Sender.ActiveSheetAsTable.CreateCell(MaxFilas + 1, 0);
   ACell.AsString := 'Total Compras: ' + FormatFloat('###,##0.0#', cxGrid1DBTableView1.DataController.Summary.FooterSummaryValues[0])
                                       +'  '
                                       +FormatFloat('0.00%', 100);
   ACell.Style.WordWrap := False;

end;


end.
