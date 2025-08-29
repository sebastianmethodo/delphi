unit UFormAlertaBajoMargen;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, Menus, Sndkey32,
  UformMuestraSubfamilia, shared,
  Vcl.Imaging.pngimage, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, cxButtons, cxControls, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxTextEdit, cxCurrencyEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon;

type
  TFormAlertaBajoMargenes = class(TForm)
    Panel1: TPanel;
    BtnSalir: TcxButton;
    dsrbajomargen: TDataSource;
    marca: TEdit;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    qrybajomargen: TFDQuery;
    qrybajomargenid_producto: TIntegerField;
    qrybajomargendescripcion: TWideStringField;
    qrybajomargenprecio1: TBCDField;
    qrybajomargenprecio2: TBCDField;
    qrybajomargenprecio3: TBCDField;
    qrybajomargenid_receta: TIntegerField;
    qrybajomargencostoporcion: TBCDField;
    cxGrid1DBTableView1id_producto: TcxGridDBColumn;
    cxGrid1DBTableView1descripcion: TcxGridDBColumn;
    cxGrid1DBTableView1precio1: TcxGridDBColumn;
    cxGrid1DBTableView1precio2: TcxGridDBColumn;
    cxGrid1DBTableView1precio3: TcxGridDBColumn;
    cxGrid1DBTableView1id_receta: TcxGridDBColumn;
    cxGrid1DBTableView1costoporcion: TcxGridDBColumn;
    btnimprimir: TcxButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    qrybajomargenDESCRIPCION_1: TWideStringField;
    cxGrid1DBTableView1DESCRIPCION_1: TcxGridDBColumn;

    procedure FormActivate(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure EBusExit(Sender: TObject);
    procedure btnimprimirClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormAlertaBajoMargenes: TFormAlertaBajoMargenes;

implementation

uses UFormIngresarFamilia, UFrmEspera, DmBD, UFrmBuscaProductos,
  UFrmAuditaMargenFamilia, Main;

{$R *.DFM}



procedure TFormAlertaBajoMargenes.FormActivate(Sender: TObject);
var
  s, sqlupdate: String;
  param244: integer;
begin

  /// VALIDO CONEXION A LA WEB
  { sqlupdate := 'select valor from parametro where codigo=244';
    ModuloBD.qSS_Query1.Close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(sqlupdate);
    ModuloBD.qSS_Query1.Open;
    param244 := ModuloBD.qSS_Query1.FieldByName('valor').AsInteger; }



// QUERY ORIGINAL NO LE GUSTO A ESTEBAN ASI
{SELECT
    p.id_producto,
    p.descripcion,
    p.precio1,
    0 as precio2,
    0 as precio3,
    r.id_receta,
    r.costoporcion,
    r.DESCRIPCION

FROM
    producto p
LEFT JOIN
    receta r
    ON p.id_receta = r.id_receta
WHERE
    r.costoporcion IS NOT NULL AND
    ABS(p.precio1 - r.costoporcion) / NULLIF(r.costoporcion, 0) <= (select margen_precio1/100 from auditar_margen_familia)

    union

SELECT
    p.id_producto,
    p.descripcion,
    0 as precio1,
    p.precio2,
    0 as precio3,
    r.id_receta,
    r.costoporcion,
    r.DESCRIPCION
FROM
    producto p
LEFT JOIN
    receta r
    ON p.id_receta = r.id_receta
WHERE
    r.costoporcion IS NOT NULL AND
    ABS(p.precio2 - r.costoporcion) / NULLIF(r.costoporcion, 0) <= (select margen_precio2/100 from auditar_margen_familia)

union

SELECT
    p.id_producto,
    p.descripcion,
    0 as precio1,
    0 as precio2,
    p.precio3,
    r.id_receta,
    r.costoporcion,
    r.DESCRIPCION


FROM
    producto p
LEFT JOIN
    receta r
    ON p.id_receta = r.id_receta
WHERE
    r.costoporcion IS NOT NULL AND
    ABS(p.precio3 - r.costoporcion) / NULLIF(r.costoporcion, 0) <= (select margen_precio3/100 from auditar_margen_familia);


}


  qrybajomargen.Close;
  qrybajomargen.Open;

end;

procedure TFormAlertaBajoMargenes.btnimprimirClick(Sender: TObject);
begin

  FormatSettings.ShortDateFormat := 'DD/MM/YYYY';

  FormatSettings.LongDateFormat := 'DD/MM/YYYY';

  dxComponentPrinter1Link1.ReportTitle.text := 'PRECIOS BAJO MARGEN - ' +
    DateToStr(Date) + ' - ' + TimeToStr(Time);

  dxComponentPrinter1.Preview(True, nil);

end;

procedure TFormAlertaBajoMargenes.BtnSalirClick(Sender: TObject);
begin

  Close;

end;

procedure TFormAlertaBajoMargenes.EBusExit(Sender: TObject);
var
  Coma, Orden: String;
begin


end;

end.
