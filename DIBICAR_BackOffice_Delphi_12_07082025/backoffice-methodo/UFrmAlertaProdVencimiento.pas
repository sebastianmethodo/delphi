unit UFrmAlertaProdVencimiento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxTextEdit, cxCurrencyEdit,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxClasses, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Data.Win.ADODB;

type
  TFrmAlertaProdVencimiento = class(TForm)
    Panel1: TPanel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    DataSource1: TDataSource;
    qSS_Query1: TFDQuery;
    qSS_Query1folio: TIntegerField;
    qSS_Query1ID_ARTICULO: TIntegerField;
    qSS_Query1NOMBRE: TWideStringField;
    qSS_Query1ESTADO: TWideStringField;
    qSS_Query1cantidad: TSingleField;
    qSS_Query1unidad: TWideStringField;
    qSS_Query1vencimiento: TDateField;
    cxGrid1DBTableView1folio: TcxGridDBColumn;
    cxGrid1DBTableView1ID_ARTICULO: TcxGridDBColumn;
    cxGrid1DBTableView1NOMBRE: TcxGridDBColumn;
    cxGrid1DBTableView1ESTADO: TcxGridDBColumn;
    cxGrid1DBTableView1cantidad: TcxGridDBColumn;
    cxGrid1DBTableView1unidad: TcxGridDBColumn;
    cxGrid1DBTableView1vencimiento: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    fechav, s, fechad: string;
    fecha, f: Tdatetime;
    j: integer;
    { Public declarations }

  end;

var
  FrmAlertaProdVencimiento: TFrmAlertaProdVencimiento;

implementation

{$R *.dfm}

uses DmBD, DecGral;

procedure TFrmAlertaProdVencimiento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
   RELEASE;
end;

procedure TFrmAlertaProdVencimiento.FormShow(Sender: TObject);
var
  s: STRING;
begin

  fecha := now;
  FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
  fechav := datetostr(fecha - 1);
  fechad := datetostr(fecha);

  s := ' select al.folio_produccion as folio, al.id_articulo as ID_ARTICULO,ar.nombre as NOMBRE, el.descripcion_elab as ESTADO,al.cantidad as cantidad,'
    + 'un.nombre as unidad, al.fecha_vencimiento as vencimiento ' +
    'from almacenamiento al, articulo ar, estado_elaboracion el, conversion_unid cu, unidad un where '
    + 'ar.id_articulo=al.id_articulo and el.id_elaboracion=al.tipo_elaboracion and cu.id_articulo=al.id_articulo and al.fecha_vencimiento>='''
    + fechav + '''' + ' and fecha_vencimiento<=''' + fechad +
    ''' and un.id_unidad=cu.id_unid_inventario ' +
    'order by al.folio_produccion asc ';
  qSS_Query1.Close;
  qSS_Query1.SQL.Text := s;
  qSS_Query1.Open;

  if qSS_Query1.Eof then
  begin
    fechav := datetostr(fecha - 2);
    s := 'select al.folio_produccion as folio, al.id_articulo as ID_ARTICULO,ar.nombre as NOMBRE, el.descripcion_elab as ESTADO,al.cantidad as cantidad,'
      + 'un.nombre as unidad, al.fecha_vencimiento as vencimiento ' +
      'from almacenamiento al, articulo ar, estado_elaboracion el, conversion_unid cu, unidad un where '
      + 'ar.id_articulo=al.id_articulo and el.id_elaboracion=al.tipo_elaboracion and cu.id_articulo=al.id_articulo and al.fecha_vencimiento>='''
      + fechav + '''' + ' and fecha_vencimiento<=''' + fechad +
      ''' and un.id_unidad=cu.id_unid_inventario ' +
      'order by al.folio_produccion asc ';
    qSS_Query1.Close;
    qSS_Query1.SQL.Text := s;
    qSS_Query1.Open;

  end;

end;

end.
