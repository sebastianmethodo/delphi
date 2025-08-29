unit UFrmGraficosVtaGrupo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore, dxSkinOffice2019DarkGray,
  cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, Vcl.StdCtrls,
  cxButtons, Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, cxGridExportLink,strutils,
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
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, dxSkinBasic, dxSkinBlack,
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
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinWXI, dxUIAClasses, Data.Win.ADODB;

type
  TFrmGraficoVtaMay = class(TForm)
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
    SaveDialog1: TSaveDialog;
    ADOQuery1: TADOQuery;
    procedure cxButton1Click(Sender: TObject);
    procedure btnsalirClick(Sender: TObject);
    procedure btnexportxlsClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmGraficoVtaMay: TFrmGraficoVtaMay;

implementation

{$R *.dfm}

uses DmBD, UfrmMenu;

procedure TFrmGraficoVtaMay.btnexportxlsClick(Sender: TObject);
var
  archivo: widestring;
  hora, fecha: string;
begin

  hora := copy(TimeToStr(time), 1, 8);
  DateTimeToString(fecha, 'yyyymmdd', date);
  archivo := ExtractFilePath(ParamStr(0)) + 'graficovtaGrupo' +
    ansireplacestr(fecha, '/', '') + ansireplacestr(hora, ':', '') + '.xls';

  SaveDialog1.FileName := archivo;

  if SaveDialog1.Execute then
  begin

  ExportGridToExcel(SaveDialog1.FileName, Grid, true, true, true, 'xls');
 showmessage
    ('Exportacion Existosa!!!. El archivo lo puede encontrar en la siguiente ubicacion: "'
    + SaveDialog1.FileName + '"');
  end;

end;

procedure TFrmGraficoVtaMay.btnsalirClick(Sender: TObject);
begin
 close;
end;

procedure TFrmGraficoVtaMay.cxButton1Click(Sender: TObject);
begin
  dxComponentPrinter1Link1.ReportTitle.text := 'GRAFICO VENTA GRUPO MAYOR';
  dxComponentPrinter1.Preview(true);
end;

end.
