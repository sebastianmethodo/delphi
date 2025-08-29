unit UFrmBodegaPerimetral;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, StrUtils,Math, Vcl.ExtCtrls,cxGridExportLink,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinOffice2019DarkGray, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxButtonEdit, cxTextEdit,
  cxCurrencyEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.Menus,
  Vcl.StdCtrls, cxButtons, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, dxShellDialogs;

type
  TFrmBodegaPerimetral = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    QryBodegaPeri: TFDQuery;
    DataSource1: TDataSource;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    btnobtenerdatos: TcxButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnimprimir: TcxButton;
    btnexportxls: TcxButton;
    ArchivoSeleccion: TdxSaveFileDialog;
    QryBodegaPeriID_BODEGA: TIntegerField;
    QryBodegaPeriID_ARTICULO: TIntegerField;
    QryBodegaPericantidad: TBCDField;
    QryBodegaPeriUNID: TWideStringField;
    QryBodegaPeriNOMBRE: TWideStringField;
    QryBodegaPeriSECUENCIA: TIntegerField;
    QryBodegaPeriID_SUBRECETA: TIntegerField;
    QryBodegaPeristockini: TBCDField;
    QryBodegaPericostoini: TBCDField;
    QryBodegaPeriSUBIDA_CLOUD: TIntegerField;
    QryBodegaPeriSMIN: TBCDField;
    QryBodegaPeriSMAX: TBCDField;
    QryBodegaPeriSQUIEBRE: TBCDField;
    QryBodegaPeriCENTRALIZADO: TIntegerField;
    QryBodegaPeriID_COMISION: TStringField;
    cxGrid1DBTableView1ID_BODEGA: TcxGridDBColumn;
    cxGrid1DBTableView1ID_ARTICULO: TcxGridDBColumn;
    cxGrid1DBTableView1cantidad: TcxGridDBColumn;
    cxGrid1DBTableView1UNID: TcxGridDBColumn;
    cxGrid1DBTableView1NOMBRE: TcxGridDBColumn;
    cxGrid1DBTableView1SECUENCIA: TcxGridDBColumn;
    cxGrid1DBTableView1ID_SUBRECETA: TcxGridDBColumn;
    cxGrid1DBTableView1stockini: TcxGridDBColumn;
    cxGrid1DBTableView1costoini: TcxGridDBColumn;
    cxGrid1DBTableView1SUBIDA_CLOUD: TcxGridDBColumn;
    cxGrid1DBTableView1SMIN: TcxGridDBColumn;
    cxGrid1DBTableView1SMAX: TcxGridDBColumn;
    cxGrid1DBTableView1SQUIEBRE: TcxGridDBColumn;
    cxGrid1DBTableView1CENTRALIZADO: TcxGridDBColumn;
    cxGrid1DBTableView1ID_COMISION: TcxGridDBColumn;
    qrybodega: TFDQuery;
    qrybodegaID_BODEGA: TIntegerField;
    qrybodegaNOMBRE: TWideStringField;
    qrybodegaDESCRIPCION: TWideStringField;
    qrybodegaEXTERNA: TIntegerField;
    qrybodegaID_CLIENTE: TIntegerField;
    qrybodegaID_LOCAL: TIntegerField;
    qrybodegaMERMA: TIntegerField;
    qrybodegaBODEGA_SOFTLAND: TWideStringField;
    qrybodegaFBH_ID: TIntegerField;
    qrybodegaSUBIDA_CLOUD: TIntegerField;
    qrybodegaELIMINADO: TIntegerField;
    qrybodegaCENTRALIZADO: TIntegerField;
    qrybodegaID_COMISION: TStringField;
    QryBodegaPerinombrebodega: TStringField;
    QryArticulos: TFDQuery;
    QryArticulosID_ARTICULO: TFDAutoIncField;
    QryArticulosNOMBRE: TWideStringField;
    QryArticulosprecio: TBCDField;
    QryArticulosSINICIAL: TSingleField;
    QryArticulosSMIN: TSingleField;
    QryArticulosSMAX: TSingleField;
    QryArticulosID_BODEGA: TIntegerField;
    QryArticulosID_GRUPO: TIntegerField;
    QryArticulosDESCRIPCION: TWideStringField;
    QryArticulosSFINAL: TSingleField;
    QryArticulosPERIODO: TIntegerField;
    QryArticulosMARCA: TIntegerField;
    QryArticulosIMPUESTO1: TSingleField;
    QryArticulosIMPUESTO2: TSingleField;
    QryArticulosactivo: TIntegerField;
    QryArticulosULTPRECIO: TSingleField;
    QryArticulosID_RECETA: TIntegerField;
    QryArticuloscostoini: TBCDField;
    QryArticuloscostoini_anterior: TBCDField;
    QryArticulosid_artpadre: TIntegerField;
    QryArticulosCODIGO_BARRA_UCOMPRA: TWideStringField;
    QryArticulosCODIGO_BARRA_UINVENTARIO: TWideStringField;
    QryArticulosDIAS_REFRIGERADO: TIntegerField;
    QryArticulosDIAS_DESCONGELACION: TIntegerField;
    QryArticulosDIAS_CONGELACION: TIntegerField;
    QryArticulosDIAS_SECO: TIntegerField;
    QryArticuloscodigo_softland: TWideStringField;
    QryArticulosflete: TBCDField;
    QryArticulosTRANSFORMADO: TIntegerField;
    QryArticulosreduce_imp: TIntegerField;
    QryArticulosSUBIDA_CLOUD: TIntegerField;
    QryArticulosELIMINADO: TIntegerField;
    QryArticulosDIAS_VENCIMIENTO: TIntegerField;
    QryArticulosFECHA_CREACION: TDateField;
    QryArticulosCENTRALIZADO: TIntegerField;
    QryArticulosID_COMISION: TStringField;
    QryBodegaPerinombrearticulo: TStringField;
    cxGrid1DBTableView1nombrebodega: TcxGridDBColumn;
    cxGrid1DBTableView1nombrearticulo: TcxGridDBColumn;
    procedure btnimprimirClick(Sender: TObject);
    procedure btnexportxlsClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmBodegaPerimetral: TFrmBodegaPerimetral;

implementation

{$R *.dfm}

uses DmBD, DecGral, Shared;

procedure TFrmBodegaPerimetral.btnexportxlsClick(Sender: TObject);
var
  Archivo: widestring;
  Hora, Fecha: string;
begin

  try

    Hora := Copy(TimeToStr(Time), 1, 8);

    DateTimeToString(Fecha, 'yyyymmdd', Date);

    Archivo := 'BodegaPerim_' + AnsiReplaceStr(Fecha, '/', '') +
      AnsiReplaceStr(Hora, ':', '') + '.xls';

    ArchivoSeleccion.FileName := Archivo;

    ArchivoSeleccion.InitialDir := ExtractFilePath(ParamStr(0)) + 'export\';

    ArchivoSeleccion.Filter := 'All files (*.xls)|*.xls';

    if ArchivoSeleccion.Execute then
    begin

      Archivo := ArchivoSeleccion.FileName;

      if Archivo <> '' then
      begin

        ExportGridToExcel(Archivo, cxGrid1, True, True, True, 'xls');

        ShowMessage
          ('Exportacion Existosa!!!. El archivo lo puede encontrar en la siguiente ubicacion: "'
          + Archivo + '"');

      end
      else
        ShowMessage('Debe indicar nombre de archivo');

    end;

  finally

  end;
end;

procedure TFrmBodegaPerimetral.btnimprimirClick(Sender: TObject);
begin

  FormatSettings.ShortDateFormat := 'DD/MM/YYYY';

  FormatSettings.LongDateFormat := 'DD/MM/YYYY';

  dxComponentPrinter1Link1.ReportTitle.text := 'BODEGAS PERIMETRALES - ' +
    DateToStr(Date) + ' - ' + TimeToStr(Time);

  dxComponentPrinter1.Preview(True, nil);

end;

procedure TFrmBodegaPerimetral.FormCreate(Sender: TObject);
begin

qrybodega.Close;
qrybodega.Open;

QryArticulos.Close;
QryArticulos.Open;

QryBodegaPeri.Close;
QryBodegaPeri.Open;

end;

end.
