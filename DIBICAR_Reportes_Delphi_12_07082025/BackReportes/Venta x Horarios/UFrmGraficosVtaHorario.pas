unit UFrmGraficosVtaHorario;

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
  dxSpreadSheetTypes, dxSpreadSheetUtils, dxSpreadSheet, cxTextEdit, cxCurrencyEdit, cxExport;


type
  TFrmGraficoVtaHorario = class(TForm, IcxExportBeforeSave)
    Panel1: TPanel;
    Panel2: TPanel;
    cxButton1: TcxButton;
    Grid: TcxGrid;
    ChartView: TcxGridDBChartView;
    ChartViewDataGroupProduct: TcxGridDBChartDataGroup;
    ChartViewSeriesPaymentAmount: TcxGridDBChartSeries;
    TableView: TcxGridDBTableView;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    DataSource1: TDataSource;
    btnsalir: TcxButton;
    btnexportxls: TcxButton;
    GridLevel1: TcxGridLevel;
    TableViewperiodo: TcxGridDBColumn;
    TableViewPeriodoGlosa: TcxGridDBColumn;
    TableViewTotalito: TcxGridDBColumn;
    TableViewTotalPeriodo: TcxGridDBColumn;
    GridLevel2: TcxGridLevel;
    Panel3: TPanel;
    lbltotal: TLabel;
    Lblfecha: TLabel;
    lblhora: TLabel;
    lblfam: TLabel;
    lblprod: TLabel;
    TableViewporcenta1: TcxGridDBColumn;
    TableViewporcenta2: TcxGridDBColumn;
    cxImage1: TcxImage;
    SaveDialog1: TSaveDialog;
    Q1: TADOQuery;
    Q1periodo: TIntegerField;
    Q1PeriodoGlosa: TStringField;
    Q1Totalito: TFloatField;
    Q1TotalPeriodo: TFloatField;
    Q1porcenta1: TFloatField;
    Q1porcenta2: TFloatField;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    procedure cxButton1Click(Sender: TObject);
    procedure btnsalirClick(Sender: TObject);
    procedure btnexportxlsClick(Sender: TObject);
    procedure Q1CalcFields(DataSet: TDataSet);
    procedure dxComponentPrinter1CustomDrawReportTitle(Sender: TObject;
      AReportLink: TBasedxReportLink; ACanvas: TCanvas; ARect: TRect;
      ANom, ADenom: Integer; var TextAlignX: TcxTextAlignX;
      var TextAlignY: TcxTextAlignY; var AColor: TColor; AFont: TFont;
      var ADone: Boolean);
    procedure OnBeforeSave(Sender: TdxSpreadSheet);
  private
    { Private declarations }

  public
    { Public declarations }

    TOTAL_PERIODO: real;

  end;

var
  FrmGraficoVtaHorario: TFrmGraficoVtaHorario;

implementation

{$R *.dfm}

uses UfrmMenu, Shared, DmBD;

procedure TFrmGraficoVtaHorario.btnexportxlsClick(Sender: TObject);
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

   archivo := ExtractFilePath(ParamStr(0)) + 'Venta_Por_Horario_' + ansireplacestr(fecha, '/', '') + ansireplacestr(hora, ':', '') + '.xls';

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

procedure TFrmGraficoVtaHorario.btnsalirClick(Sender: TObject);
begin

   Close;

end;

procedure TFrmGraficoVtaHorario.cxButton1Click(Sender: TObject);
begin

   ModuloBD.TablaConfiguracionSistema.Close;

   ModuloBD.TablaConfiguracionSistema.Open;

   GridLevel1.Caption := '';

   dxComponentPrinter1Link1.ReportTitle.Text := 'VENTA X HORARIO' + #10#13 +

   ModuloBD.TablaConfiguracionSistemaNOMBRE.AsString + #10#13 +

   ModuloBD.TablaConfiguracionSistemaDIRECCION.AsString + #10#13 +

   ModuloBD.TablaConfiguracionSistemaTELEFONO.AsString + '  ' +

   ModuloBD.TablaConfiguracionSistemaFAX.AsString + #10#13 + Lblfecha.Caption;

   dxComponentPrinter1.Preview(True);

   GridLevel1.Caption := 'Reporte Venta x Horario';

end;

procedure TFrmGraficoVtaHorario.dxComponentPrinter1CustomDrawReportTitle
  (Sender: TObject; AReportLink: TBasedxReportLink; ACanvas: TCanvas;
  ARect: TRect; ANom, ADenom: Integer; var TextAlignX: TcxTextAlignX;
  var TextAlignY: TcxTextAlignY; var AColor: TColor; AFont: TFont;
  var ADone: Boolean);
var
   ATempRect: TRect;
begin

   cxImage1.Picture.LoadFromFile(ExtractFilePath(ParamStr(0)) + 'logo.png');

   ATempRect := Rect(ARect.Left, ARect.Top, ARect.Left + ARect.Bottom - ARect.Top, ARect.Bottom);

   ACanvas.StretchDraw(ATempRect, cxImage1.Picture.Graphic);

end;

procedure TFrmGraficoVtaHorario.Q1CalcFields(DataSet: TDataSet);
begin

   if Q1TotalPeriodo.AsFloat = 0 then begin

      Q1porcenta1.AsFloat := (Q1Totalito.AsFloat * 100) / 1;

      if   TOTAL_PERIODO = 0
      then Q1porcenta2.AsFloat := (Q1Totalito.AsFloat * 100) / 1
      else Q1porcenta2.AsFloat := (Q1Totalito.AsFloat * 100) / TOTAL_PERIODO;

   end
   else begin

      Q1porcenta1.AsFloat := (Q1Totalito.AsFloat * 100) / Q1TotalPeriodo.AsFloat;

      if   TOTAL_PERIODO = 0
      then Q1porcenta2.AsFloat := (Q1Totalito.AsFloat * 100) / 1
      else Q1porcenta2.AsFloat := (Q1Totalito.AsFloat * 100) / TOTAL_PERIODO;

   end;

end;


procedure TFrmGraficoVtaHorario.OnBeforeSave(Sender: TdxSpreadSheet);
var
   ACell: TdxSpreadSheetCell;
   MaxFilas : integer;
   s : string;
begin

   // Abrimos 5 filas

   Sender.ActiveSheetAsTable.InsertRows(0, 5);

   // Creamos celdas con propiedades

   // Datos de la Empresa

   // Local

   ACell := Sender.ActiveSheetAsTable.CreateCell(0, 0);

   ACell.Style.Brush.BackgroundColor := clMoneyGreen;

   ACell.Style.Font.Name := 'Calibri';

   ACell.Style.Font.Size := 11;

   ACell.Style.Font.Style := [fsBold];

   ACell.Style.Font.Color := clBlack;

   ACell.Style.WordWrap := False;

   ACell.AsString := 'Local : ' + ModuloBD.TablaConfiguracionSistema.FieldByName('nombre').AsString;

   // Direccion

   ACell := Sender.ActiveSheetAsTable.CreateCell(0, 1);

   ACell.Style.Brush.BackgroundColor := clMoneyGreen;

   ACell := Sender.ActiveSheetAsTable.CreateCell(1, 0);

   ACell.Style.Brush.BackgroundColor := clMoneyGreen;

   ACell.Style.Font.Name := 'Calibri';

   ACell.Style.Font.Size := 11;

   ACell.Style.Font.Style := [fsBold];

   ACell.Style.Font.Color := clBlack;

   ACell.Style.WordWrap := False;

   ACell.AsString := 'Dirección : ' + ModuloBD.TablaConfiguracionSistema.FieldByName('direccion').AsString;

   ACell := Sender.ActiveSheetAsTable.CreateCell(1, 1);

   ACell.Style.Brush.BackgroundColor := clMoneyGreen;

   ACell := Sender.ActiveSheetAsTable.CreateCell(2, 0);

   ACell.Style.Brush.BackgroundColor := clMoneyGreen;

   ACell.Style.Font.Name := 'Calibri';

   ACell.Style.Font.Size := 11;

   ACell.Style.Font.Style := [fsBold];

   ACell.Style.Font.Color := clBlack;

   ACell.Style.WordWrap := False;

   // Telefono

   ACell.AsString := 'Teléfono : ' + ModuloBD.TablaConfiguracionSistema.FieldByName('telefono').AsString;

   ACell := Sender.ActiveSheetAsTable.CreateCell(2, 1);

   ACell.Style.Brush.BackgroundColor := clMoneyGreen;

   ACell := Sender.ActiveSheetAsTable.CreateCell(3, 0);

   ACell.Style.Brush.BackgroundColor := clMoneyGreen;

   ACell.Style.Font.Name := 'Calibri';

   ACell.Style.Font.Size := 11;

   ACell.Style.Font.Style := [fsBold];

   ACell.Style.Font.Color := clBlack;

   ACell.Style.WordWrap := False;

   // Fechas Desde - Hasta

   ACell.AsString := 'Fecha Desde : ' + 'Fecha Hasta : ';

   ACell := Sender.ActiveSheetAsTable.CreateCell(3, 1);

   ACell.Style.Brush.BackgroundColor := clMoneyGreen;

   // Titulo

   Sender.ActiveSheetAsTable.InsertRows(5, 1);

   ACell := Sender.ActiveSheetAsTable.CreateCell(5, 0);

   ACell.Style.Brush.BackgroundColor := clMoneyGreen;

   ACell := Sender.ActiveSheetAsTable.CreateCell(5, 1);

   ACell.Style.Brush.BackgroundColor := clMoneyGreen;

   ACell := Sender.ActiveSheetAsTable.CreateCell(5, 2);

   ACell.Style.Brush.BackgroundColor := clMoneyGreen;

   ACell.AsString := 'LISTADO VENTA POR HORARIO';

   ACell.Style.Font.Name := 'Calibri';

   ACell.Style.Font.Size := 13;

   ACell.Style.Font.Style := [fsBold];

   ACell.Style.Font.Color := clBlack;

   ACell.Style.WordWrap := False;

   ACell := Sender.ActiveSheetAsTable.CreateCell(5, 3);

   ACell.Style.Brush.BackgroundColor := clMoneyGreen;

   ACell := Sender.ActiveSheetAsTable.CreateCell(5, 4);

   ACell.Style.Brush.BackgroundColor := clMoneyGreen;

   ACell := Sender.ActiveSheetAsTable.CreateCell(5, 5);

   ACell.Style.Brush.BackgroundColor := clMoneyGreen;

   ACell := Sender.ActiveSheetAsTable.CreateCell(5, 6);

   ACell.Style.Brush.BackgroundColor := clMoneyGreen;

   ACell := Sender.ActiveSheetAsTable.CreateCell(5, 7);

   ACell.Style.Brush.BackgroundColor := clMoneyGreen;

   // Totales

   MaxFilas := Q1.RecordCount + 9;

   Sender.ActiveSheetAsTable.InsertRows(MaxFilas, 1);

   ACell := Sender.ActiveSheetAsTable.CreateCell(MaxFilas, 0);

   ACell.AsString := 'TOTALES: ';

   ACell.Style.Font.Name := 'Calibri';

   ACell.Style.Font.Size := 13;

   ACell.Style.Font.Style := [fsBold];

   ACell.Style.Font.Color := clBlack;

   ACell.Style.WordWrap := False;

   // Total

   ACell := Sender.ActiveSheetAsTable.CreateCell(MaxFilas, 1);

   ACell.Style.AlignHorz := ssahRight;

   ACell.AsString := FormatFloat('$ #,##0.00', SumarColumnaEntera(Q1, 'totalito'));

   ACell.Style.Font.Name := 'Calibri';

   ACell.Style.Font.Size := 13;

   ACell.Style.Font.Style := [fsBold];

   ACell.Style.Font.Color := clBlack;

   ACell.Style.WordWrap := False;

   // Total

   ACell := Sender.ActiveSheetAsTable.CreateCell(MaxFilas, 2);

   ACell.Style.AlignHorz := ssahRight;

   ACell.AsString := FormatFloat('$ #,##0.00', SumarColumnaEntera(Q1, 'totalperiodo'));

   ACell.Style.Font.Name := 'Calibri';

   ACell.Style.Font.Size := 13;

   ACell.Style.Font.Style := [fsBold];

   ACell.Style.Font.Color := clBlack;

   ACell.Style.WordWrap := False;

end;



end.
