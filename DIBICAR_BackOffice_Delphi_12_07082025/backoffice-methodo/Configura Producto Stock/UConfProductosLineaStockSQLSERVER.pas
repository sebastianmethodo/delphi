unit UConfProductosLineaStock;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, Db, DBTables, AdvObj, BaseGrid, AdvGrid,
  Data.Win.ADODB;

type
  TfrmConfProductosLineaStock = class(TForm)
    lbl_Item: TLabel;

    btnCancelar: TBitBtn;
    G: TAdvStringGrid;
    qSS_QFamilia: TADOQuery;
    qSS_QFamiliaDESCRIPCION: TWideStringField;
    qSS_QFamiliaID_FAMILIA: TIntegerField;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure GDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure LlenaGrid(grilla: TAdvStringGrid; Query: TADOQuery;
      medidas: array of integer; cols_derecha: array of integer);

  end;

var
  frmConfProductosLineaStock: TfrmConfProductosLineaStock;

implementation

uses UProductos, DmBD, shared;

{$R *.DFM}

// ***************************************************************************//
procedure TfrmConfProductosLineaStock.btnCancelarClick(Sender: TObject);
begin
  Close;
end;

// ***************************************************************************//
procedure TfrmConfProductosLineaStock.FormActivate(Sender: TObject);
var
  sql: string;
begin
  // ELIMINAR REGISTROS QUE YA NO EXISTAN EN LA TABLA PRODUCTO
  sql := 'SELECT * FROM producto_stock order by id_producto';
  PQueryADO(ModuloBD.qSS_Q1, sql, 'o', 'Consultando producto_stock');
  if ModuloBD.qSS_Q1.RecordCount > 0 then
  begin
    ModuloBD.qSS_Q1.First;
    while Not ModuloBD.qSS_Q1.Eof do
    begin
      sql := 'SELECT * FROM producto WHERE id_producto=''' +
        ModuloBD.qSS_Q1.FieldByName('id_producto').AsString + '''';
      PQueryADO(ModuloBD.qSS_Q2, sql, 'o', 'Consultando producto');
      if ModuloBD.qSS_Q2.RecordCount = 0 then
      begin
        sql := 'DELETE FROM producto_stock WHERE id_producto=''' +
          ModuloBD.qSS_Q1.FieldByName('id_producto').AsString + '''';
        PQueryADO(ModuloBD.qSS_Q2, sql, 'e',
          'Tratando de borrar productos eliminados (producto/producto_stock)');
      end;
      ModuloBD.qSS_Q1.Next;
    end;
  end;

  // BY HSB esta deberia ser la query correcta a enviar
  LlenaGrid(G, ModuloBD.qSS_Q1, [210, -1], [1]);
  if not qSS_QFamilia.Active then
    qSS_QFamilia.Active := True;
  // LlenaGrid(G, qSS_QFamilia, [210,-1], [1]);
end;

// ***************************************************************************//
procedure TfrmConfProductosLineaStock.LlenaGrid(grilla: TAdvStringGrid;
  Query: TADOQuery; medidas: array of integer; cols_derecha: array of integer);
var
  i, j: integer;
  agregar: boolean;
begin
  for i := 0 to grilla.RowCount do
  begin
    grilla.Rows[i].Clear;
  end;
  grilla.RowCount := 2;
  grilla.ColCount := Query.FieldCount;
  grilla.FixedRows := 1;
  grilla.Fixedcols := 0;

  // ----
  for i := 0 to grilla.ColCount - 1 do
  begin
    grilla.ColWidths[i] := 50;
    // grilla.CellFont[i,0].Style:=[fsBold];
  end;
  for i := 0 to high(medidas) do
  begin
    grilla.ColWidths[i] := medidas[i];
  end;
  // ----

  for i := 0 to Query.FieldCount - 1 do
  begin
    grilla.Cells[i, 0] := uppercase(copy(Query.Fields[i].FieldName, 1, 1)) +
      lowercase(copy(Query.Fields[i].FieldName, 2,
      length(Query.Fields[i].FieldName)));

  end;

  for i := 0 to high(cols_derecha) do
  begin
  end;

  agregar := false;
  j := 1;
  Query.First;
  While not Query.Eof do
  begin
    for i := 0 to Query.FieldCount - 1 do
    begin
      grilla.Cells[i, j] := Query.Fields[i].AsString;

    end;
    Query.Next;
    if agregar then
      grilla.RowCount := grilla.RowCount + 1;
    j := j + 1;
    agregar := True;
  end;
end;
// ***************************************************************************//

// ***************************************************************************//
procedure TfrmConfProductosLineaStock.GDblClick(Sender: TObject);
var
  s: string;
begin
  if qSS_QFamilia.RecordCount = 0 then
    Exit;
  Application.CreateForm(TfrmProductos, frmProductos);
  // PARAMETROS QUE PASAMOS AL OTRO FORMULARIO
  frmProductos.txtNombre.Text := G.Cells[0, G.Row];
  frmProductos.txtID.Text := G.Cells[3, G.Row];
  // FILTRAR POR FAMILIA
  s := 'SELECT producto.ID_FAMILIA, producto_stock.ID_PRODUCTO, producto.DESCRIPCION as "Descripción", '
    + 'producto_stock.STOCKINI as "Stock Inicial", producto_stock.STOCKACTUAL as "Stock Actual", '
    + 'producto_stock.STOCKMIN as "Stock Mínimo" FROM producto INNER JOIN producto_stock ON (producto.ID_PRODUCTO = producto_stock.ID_PRODUCTO) '
    + 'INNER JOIN familia ON (producto.ID_FAMILIA = familia.ID_FAMILIA) ' +
    'where producto.ID_FAMILIA=' + Trim(frmProductos.txtID.Text) +
    ' ORDER BY producto.DESCRIPCION';
  frmProductos.qSS_ProductoStock.Close;
  frmProductos.qSS_ProductoStock.sql.Clear;
  frmProductos.qSS_ProductoStock.sql.Add(s);
  frmProductos.qSS_ProductoStock.Open;
  // LLAMADA A FORM
  frmProductos.ShowModal;
  frmProductos.Destroy;
end;

// ***************************************************************************//
end.
