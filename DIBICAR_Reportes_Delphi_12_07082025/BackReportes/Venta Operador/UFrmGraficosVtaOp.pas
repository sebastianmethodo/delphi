unit UFrmGraficosVtaOp;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore, dxSkinOffice2019DarkGray,
  cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, Vcl.StdCtrls,
  cxButtons, Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  cxGridExportLink, strutils,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxControls, cxStyles, cxCustomData,
  cxDBData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridChartView, cxGridDBChartView, cxClasses,
  cxGridCustomView, cxGrid, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPSdxSpreadSheetLnk,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, cxLocalization, cxContainer,
  cxImage, dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, dxUIAClasses, Data.Win.ADODB,
  ComObj, dxSpreadSheetCore, dxGDIPlusClasses, dxSpreadSheetCoreHistory,
  dxSpreadSheetConditionalFormatting, dxSpreadSheetConditionalFormattingRules,
  dxSpreadSheetClasses, dxSpreadSheetContainers, dxSpreadSheetFormulas, dxSpreadSheetHyperlinks,
  dxSpreadSheetFunctions, dxSpreadSheetGraphics, dxSpreadSheetPrinting,
  dxSpreadSheetTypes, dxSpreadSheetUtils, dxSpreadSheet;


type
  TFrmGraficoVtaOp = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    cxButton1: TcxButton;
    Grid: TcxGrid;
    ChartView: TcxGridDBChartView;
    ChartViewDataGroupProduct: TcxGridDBChartDataGroup;
    ChartViewSeriesPaymentAmount: TcxGridDBChartSeries;
    TableView: TcxGridDBTableView;
    TableViewProduct: TcxGridDBColumn;
    TableViewCustomer: TcxGridDBColumn;
    TableViewPaymentType: TcxGridDBColumn;
    TableViewPurchaseDate: TcxGridDBColumn;
    TableViewQuantity: TcxGridDBColumn;
    TableViewPaymentAmount: TcxGridDBColumn;
    TableViewOrderCount: TcxGridDBColumn;
    GridLevelChart: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    DataSource1: TDataSource;
    btnsalir: TcxButton;
    btnexportxls: TcxButton;
    cxImage1: TcxImage;
    SaveDialog1: TSaveDialog;
    Q1: TADOQuery;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    procedure cxButton1Click(Sender: TObject);
    procedure btnsalirClick(Sender: TObject);
    procedure btnexportxlsClick(Sender: TObject);
    procedure dxComponentPrinter1CustomDrawReportTitle(Sender: TObject;
      AReportLink: TBasedxReportLink; ACanvas: TCanvas; ARect: TRect;
      ANom, ADenom: Integer; var TextAlignX: TcxTextAlignX;
      var TextAlignY: TcxTextAlignY; var AColor: TColor; AFont: TFont;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmGraficoVtaOp: TFrmGraficoVtaOp;

implementation

{$R *.dfm}

uses UfrmMenu, DmBD;

procedure TFrmGraficoVtaOp.btnexportxlsClick(Sender: TObject);
var

   archivo: widestring;
   hora, fecha: string;
   ASheet1, ASheet2: TdxSpreadSheet;
   AStream: TMemoryStream;
   ATable1, ATable2: TdxSpreadSheetTableView;
   AImage: TBitmap;
   AContainer: TdxSpreadSheetPictureContainer;
   AConvertedImage: TdxSmartImage;

begin

   hora := copy(TimeToStr(time), 1, 8);

   DateTimeToString(fecha, 'yyyymmdd', date);

   archivo := ExtractFilePath(ParamStr(0)) + 'graficovtaop' + ansireplacestr(fecha, '/', '') + ansireplacestr(hora, ':', '') + '.xls';

   SaveDialog1.FileName := archivo;

   if SaveDialog1.Execute then begin

      // ExportGridToExcel(SaveDialog1.FileName, Grid, true, true, true, 'xls');

      ExportGridToXLSX(ExtractFilePath(ParamStr(0))+'Temp1', Grid);

      ASheet1 := TdxSpreadSheet.Create(Self);

      ASheet1.LoadFromFile(ExtractFilePath(ParamStr(0))+'Temp1.xlsx');

      ASheet2 := TdxSpreadSheet.Create(Self);

      AStream := TMemoryStream.Create;

      ASheet1.ActiveSheetAsTable.CopyCellDataToStream(ASheet1.ActiveSheetAsTable.Dimensions, AStream);

      AStream.Position := 0;

      ASheet2.ActiveSheetAsTable.PasteCellDataFromStream(Point(0, 0), AStream);

      AStream.Position := 0;

      ASheet1.ActiveSheetAsTable.CopyCellDataToStream(ASheet1.ActiveSheetAsTable.Dimensions, AStream);

      ATable1 := ASheet2.AddSheet('Sheet2', TdxSpreadSheetTableView) as TdxSpreadSheetTableView;

      AStream.Position := 0;

      ATable1.PasteCellDataFromStream(Point(0, 0), AStream);

      AImage := ChartView.CreateImage(TBitmap) as TBitmap;

      AImage.SaveToFile(ExtractFilePath(ParamStr(0))+'Temp3.bmp');

      ATable2 := ASheet2.AddSheet('Sheet1', TdxSpreadSheetTableView) as TdxSpreadSheetTableView;

      AContainer := TdxSpreadSheetPictureContainer(ATable2.Containers.Add(TdxSpreadSheetPictureContainer));

      AContainer.AnchorType := catAbsolute;

      AContainer.AnchorPoint1.Cell := ATable2.CreateCell(0,0);

      AContainer.AnchorPoint2.Offset := Point(AImage.Width, AImage.Height);

      AConvertedImage := TdxSmartImage.Create;

      AConvertedImage.LoadFromFile(ExtractFilePath(ParamStr(0))+'Temp3.bmp');

      AContainer.Picture.Image := AConvertedImage;

      AConvertedImage.Free;

      ASheet2.SaveToFile(SaveDialog1.FileName);

      AStream.Free;

      AImage.Free;

      ASheet1.Free;

      ASheet2.Free;

      showmessage('Exportacion Existosa!!!. El archivo lo puede encontrar en la siguiente ubicacion: "' + SaveDialog1.FileName + '"');

   end;

end;

procedure TFrmGraficoVtaOp.btnsalirClick(Sender: TObject);
begin
  close;
end;

procedure TFrmGraficoVtaOp.cxButton1Click(Sender: TObject);
begin
  dxComponentPrinter1Link1.ReportTitle.text := 'GRAFICO VENTA OPERADOR';
  dxComponentPrinter1.Preview(true);
end;

procedure TFrmGraficoVtaOp.dxComponentPrinter1CustomDrawReportTitle
  (Sender: TObject; AReportLink: TBasedxReportLink; ACanvas: TCanvas;
  ARect: TRect; ANom, ADenom: Integer; var TextAlignX: TcxTextAlignX;
  var TextAlignY: TcxTextAlignY; var AColor: TColor; AFont: TFont;
  var ADone: Boolean);
var
  ATempRect: TRect;
begin
  cxImage1.Picture.LoadFromFile(ExtractFilePath(ParamStr(0)) + 'logo.png');
  ATempRect := Rect(ARect.Left, ARect.Top, ARect.Left + ARect.Bottom -
    ARect.Top, ARect.Bottom);
  ACanvas.StretchDraw(ATempRect, cxImage1.Picture.Graphic);

end;

end.
