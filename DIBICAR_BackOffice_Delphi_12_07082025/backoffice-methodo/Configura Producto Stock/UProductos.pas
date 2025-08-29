unit UProductos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls,  Db, StdCtrls, Buttons, Grids, DBGrids, DBCtrls, AdvObj, BaseGrid,
  AdvGrid, Data.Win.ADODB, AdvUtil,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmProductos = class(TForm)
    grpProducto: TGroupBox;
    lblIDProducto: TLabel;
    lblNombre: TLabel;
    txtID: TEdit;
    txtNombre: TEdit;
    grpEdicion: TGroupBox;
    btnAumentar: TcxButton;
    btnIniciar: TcxButton;
    btnEliminar: TcxButton;
    btnDisminuir: TcxButton;
    btnMinimo: TcxButton;
    btnAgregar: TcxButton;
    btnCerrar: TcxButton;
    DProductos: TDataSource;
    pnl_link: TPanel;
    D1: TDataSource;
    btn_liar: TcxButton;
    G: TAdvStringGrid;
    qSS_Q: TADOQuery;
    qSS_Prod: TADOQuery;
    qSS_ProductoExiste: TADOQuery;
    qSS_ProductoStock: TADOQuery;
    qSS_ProductoStockID_FAMILIA: TIntegerField;
    qSS_ProductoStockID_PRODUCTO: TIntegerField;
    qSS_ProductoStockDescripción: TWideStringField;
    qSS_ProductoStockStockInicial: TIntegerField;
    qSS_ProductoStockStockActual: TIntegerField;
    qSS_ProductoStockStockMínimo: TIntegerField;
    qSS_Qdescripcion: TWideStringField;
    qSS_Qid_producto: TIntegerField;
    qSS_Prodid_familia: TIntegerField;
    qSS_Prodid_producto: TIntegerField;
    qSS_Proddescripcion: TWideStringField;
    pnl_agrega_prod: TPanel;
    grpProductos: TGroupBox;
    cboProductos: TDBLookupComboBox;
    btnAceptar: TcxButton;
    btnCancelar: TcxButton;
    panel_liar: TPanel;
    Label1: TLabel;
    cbx_prod_liar: TDBLookupComboBox;
    Button1: TcxButton;
    sg_liar: TAdvStringGrid;
    Button2: TcxButton;
    Label2: TLabel;
    Button3: TcxButton;
    procedure btnCerrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure GClick(Sender: TObject);
    procedure btnAumentarClick(Sender: TObject);
    procedure btnIniciarClick(Sender: TObject);
    procedure btnDisminuirClick(Sender: TObject);
    procedure btnMinimoClick(Sender: TObject);
    procedure btnEliminarClick(Sender: TObject);
    procedure btnAgregarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnAceptarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure btn_liarClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }

    procedure LlenaGrid(grilla: TAdvStringGrid; Query: TADOQuery;
      medidas: array of integer; cols_derecha: array of integer);
    procedure ActualizaGrilla;
    procedure ActivarEdicion;
    procedure BloquearEdicion;
    procedure CargaComboLiar;
    { Public declarations }
  end;

var
  frmProductos: TfrmProductos;
  ID_Producto: integer;

implementation

uses DmBD, shared;

{$R *.DFM}


procedure TfrmProductos.btnCerrarClick(Sender: TObject);
begin
  Close;
end;


procedure TfrmProductos.FormActivate(Sender: TObject);
begin

   // BY HSB
   if not qSS_ProductoStock.Active then begin

     qSS_ProductoStock.Close;
     qSS_ProductoStock.Open;

   end;

   if not qSS_Q.Active then begin

     qSS_Q.Close;
     qSS_Q.Open;

   end;

   if not qSS_Prod.Active then begin

     qSS_Prod.Close;
     qSS_Prod.Open;

   end;

   LlenaGrid(G, qSS_ProductoStock, [0, 0, 200, 90, 90, 90], [3, 4, 5]);

end;


procedure TfrmProductos.LlenaGrid(grilla: TAdvStringGrid; Query: TADOQuery;
  medidas: array of integer; cols_derecha: array of integer);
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
    // grilla.AlignCol[i]:=alLeft;
  end;

  for i := 0 to high(cols_derecha) do
  begin
  end;

  agregar := false;
  j := 1;
  While not Query.eof do
  begin
    for i := 0 to Query.FieldCount - 1 do
    begin
      grilla.Cells[i, j] := Query.Fields[i].asstring;
    end;
    Query.Next;
    if agregar then
      grilla.RowCount := grilla.RowCount + 1;
    j := j + 1;
    agregar := true;
  end;
end;

procedure TfrmProductos.GClick(Sender: TObject);
begin
  if qSS_ProductoStock.RecordCount = 0 then
    Exit;

  // GUARDAMOS EN VARIABLE GLOBAL EL ID_PRODUCTO PARA CUANDO SE USE EL UPDATE EN SQL
  ID_Producto := StrToInt(G.Cells[1, G.Row]);
  ActivarEdicion;
end;

Procedure TfrmProductos.ActualizaGrilla;
var
  sql: String;
  fila: integer;
begin

   // GUARDAMOS LA FILA ANTES DE ACTUALIZAR
   fila := G.Row;

   // (NO INDICAMOS LA FAMILIA, YA QUE ESTA EN LA PROPIEDAD FILTER DEL QUERY)
   sql := 'SELECT producto.ID_FAMILIA, producto_stock.ID_PRODUCTO, producto.DESCRIPCION as ''Descripción'', '
        + 'producto_stock.STOCKINI as ''Stock Inicial'', producto_stock.STOCKACTUAL as ''Stock Actual'', '
        + 'producto_stock.STOCKMIN as ''Stock Mínimo'' '
        + 'FROM producto '
        + 'INNER JOIN producto_stock ON (producto.ID_PRODUCTO = producto_stock.ID_PRODUCTO) '
        + 'INNER JOIN familia ON (producto.ID_FAMILIA = familia.ID_FAMILIA) '
        + 'where producto.ID_FAMILIA = ' + txtID.Text
        + ' ORDER BY producto.DESCRIPCION';

   PQueryADO(ModuloBD.qSS_QProductoStock, sql, 'o', 'Consulta productos');

   LlenaGrid(G, ModuloBD.qSS_QProductoStock, [0, 0, 200, 90, 90, 90], [3, 4, 5]);

   if   ModuloBD.qSS_QProductoStock.RecordCount = 0
   then BloquearEdicion;

   // DESPUES DE ACTUALIZAR VOLVEMOS A LA MISMA FILA
   if   fila = G.RowCount
   then fila := fila - 1;

   G.Row := fila;

end;

procedure TfrmProductos.BloquearEdicion;
begin
  btnIniciar.Enabled := false;
  btnAumentar.Enabled := false;
  btnDisminuir.Enabled := false;
  btnMinimo.Enabled := false;
  btnEliminar.Enabled := false;
  btn_liar.Enabled := false;
end;

procedure TfrmProductos.btnAumentarClick(Sender: TObject);
var
  sql, s: string;
  resp, Aumenta: string;
  num: integer;
begin

   num := -1;

   while num = -1 do begin

      resp := InputBox('Ingrese nº', 'Cantidad a aumentar', '');

      if   resp = ''
      then break;

      num := StrToIntDef(resp, -1);

      if   num = -1
      then Application.MessageBox('¡Ingrese una cantidad válida!', 'Error',  MB_OK + MB_ICONWARNING);

      if   num < 0
      then num := -1;

   end;

   // SI PRESIONO CANCELAR O DA ENTER CON CASILLA VACIO, SALGO DE LA RUTINA
   if   resp = ''
   then Exit;

   Aumenta := resp;

   // SUMAMOS
   resp := IntToStr((StrToInt(G.Cells[4, G.Row]) + StrToInt(resp)));

   s := 'update producto_stock set aumenta_stock=aumenta_stock+' + Aumenta + ' where id_producto=' + IntToStr(ID_Producto);
   PQueryADO(ModuloBD.qSS_QProductoStock, s, 'e', '');

   sql := 'UPDATE producto_stock SET stockactual=''' + resp + ''' ' + 'WHERE id_producto=' + IntToStr(ID_Producto);
   PQueryADO(ModuloBD.qSS_QProductoStock, sql, 'e', '');

   ActualizaGrilla;

end;

procedure TfrmProductos.ActivarEdicion;
begin
  btnIniciar.Enabled := true;
  btnAumentar.Enabled := true;
  btnDisminuir.Enabled := true;
  btnMinimo.Enabled := true;
  btnEliminar.Enabled := true;
  btn_liar.Enabled := true;
end;

procedure TfrmProductos.btnIniciarClick(Sender: TObject);
var
  sql: string;
  resp: string;
  num: integer;
begin

   num := -1;
   while num = -1 do begin

      resp := InputBox('Ingrese nº', 'Ingrese número de inicialización', '');

      if   resp = ''
      then break;

      num := StrToIntDef(resp, -1);

      if   num = -1
      then Application.MessageBox('¡Ingrese una cantidad válida!', 'Error', MB_OK + MB_ICONWARNING);

      if   num < 0
      then num := -1;

   end;

   // SI PRESIONO CANCELAR O DA ENTER CON CASILLA VACIO, SALGO DE LA RUTINA
   if   resp = ''
   then Exit;

   // ACTUALIZAR
   sql := 'UPDATE producto_stock SET stockini=''' + resp + ''', stockactual=''' + resp + ''' WHERE id_producto=' + IntToStr(ID_Producto);
   PQueryADO(ModuloBD.qSS_QProductoStock, sql, 'e', '');

   ActualizaGrilla;

end;


procedure TfrmProductos.btnDisminuirClick(Sender: TObject);
var
  resp, Disminuir: string;
  sql, s: string;
  num: integer;
begin

   num := -1;

   while num = -1 do begin

     resp := InputBox('Ingrese nº', 'Cantidad a disminuir', '');
     if resp = '' then
       break;
     num := StrToIntDef(resp, -1);
     if num = -1 then
       Application.MessageBox('¡Ingrese una cantidad válida!', 'Error',
         MB_OK + MB_ICONWARNING);
     if num < 1 then
       num := -1;

   end;

   // SI PRESIONO CANCELAR O DA ENTER CON CASILLA VACIO, SALGO DE LA RUTINA
   if   resp = ''
   then Exit;

   Disminuir := resp;

   // RESTAMOS
   if   (StrToInt(G.Cells[4, G.Row]) - StrToInt(resp)) >= 0
   then resp := IntToStr((StrToInt(G.Cells[4, G.Row]) - StrToInt(resp)))
   else begin

     Application.MessageBox('¡No se puede disminuir a menos de cero!', 'Error',
       MB_OK + MB_ICONWARNING);
     Exit;

   end;

   s := 'update producto_stock set disminuye_stock=disminuye_stock+' + Disminuir
      + ' where id_producto=' + IntToStr(ID_Producto);
   PQueryADO(ModuloBD.qSS_QProductoStock, s, 'e', '');

   sql := 'UPDATE producto_stock SET ' + 'stockactual=''' + resp + ''' WHERE id_producto=' + IntToStr(ID_Producto);
   PQueryADO(ModuloBD.qSS_QProductoStock, sql, 'e', '');

   ActualizaGrilla;

end;


procedure TfrmProductos.btnMinimoClick(Sender: TObject);
var
  resp: string;
  sql: string;
  num: integer;
begin

   num := -1;

   while num = -1 do begin

     resp := InputBox('Ingrese nº', 'Stock mínimo', '');

     if resp = '' then
       break;

     num := StrToIntDef(resp, -1);

     if num = -1 then
       Application.MessageBox('¡Ingrese una cantidad válida!', 'Error', MB_OK + MB_ICONWARNING);

     if num < 0 then
       num := -1;

   end;

   // SI PRESIONO CANCELAR O DA ENTER CON CASILLA VACIO, SALGO DE LA RUTINA
   if resp = '' then
     Exit;

   if StrToInt(resp) < 0 then begin

     Application.MessageBox('¡No se puede disminuir a menos de cero!', 'Error', MB_OK + MB_ICONWARNING);
     Exit;

   end;

   sql := 'UPDATE producto_stock SET ' + 'stockmin=''' + resp + ''' WHERE id_producto=' + IntToStr(ID_Producto);
   PQueryADO(ModuloBD.qSS_QProductoStock, sql, 'e', '');

   ActualizaGrilla;

end;


procedure TfrmProductos.btnEliminarClick(Sender: TObject);
var
  sql: string;
begin

   if   Application.MessageBox('¿Está seguro de eliminar?', 'Pregunta', MB_YESNO + MB_ICONQUESTION) = IdNo
   then Exit;

   sql := 'DELETE FROM producto_stock WHERE id_producto=' + G.Cells[1, G.Row];
   PQueryADO(ModuloBD.qSS_QProductoStock, sql, 'e', '');

   sql := 'DELETE FROM producto_stock_embudo WHERE id_producto_out=' + G.Cells[1, G.Row];
   PQueryADO(ModuloBD.qSS_QProductoStock, sql, 'e', '');

   ActualizaGrilla;

   BloquearEdicion;

end;


procedure TfrmProductos.btnAgregarClick(Sender: TObject);
var
  s, filtro: string;
begin

   BloquearEdicion;

   btnAgregar.Enabled := false;
   G.Enabled          := false;
   btnCerrar.Enabled  := false;

   pnl_agrega_prod.Visible := True;
   pnl_agrega_prod.BringToFront;

   s := 'select id_familia,id_producto,descripcion FROM producto where activo=1 and id_familia=' + Trim(txtID.Text)
      + ' and id_producto not in (select id_producto_in from producto_stock_embudo) and id_familia = ' + txtID.Text
      + ' order by descripcion asc';

   qSS_Prod.Close;
   qSS_Prod.sql.Clear;
   qSS_Prod.sql.add(s);
   qSS_Prod.Open;

   grpProductos.Visible := true;
   cboProductos.SetFocus;

end;


procedure TfrmProductos.btnCancelarClick(Sender: TObject);
begin

   ModuloBD.qSS_QProducto.Active := false;
   pnl_agrega_prod.Visible       := False;
   grpProductos.Visible          := false;

   btnAgregar.Enabled := true;
   G.Enabled          := true;
   btnCerrar.Enabled  := true;

end;


procedure TfrmProductos.btnAceptarClick(Sender: TObject);
var
  sql: string;
begin

   if   cboProductos.Text = ''
   then Exit;

   sql := 'SELECT producto_stock.id_producto FROM producto_stock WHERE producto_stock.id_producto=' + IntToStr(cboProductos.KeyValue);

   PQueryADO(ModuloBD.qSS_QProductoExiste, sql, 'o', '');

   if ModuloBD.qSS_QProductoExiste.RecordCount <> 0 then begin

      Application.MessageBox('¡Este producto ya existe!', 'Error', MB_ICONWARNING);
      Exit;

   end;

   sql := 'INSERT INTO producto_stock (id_producto,stockini,stockactual,stockmin) '
        + 'VALUES ('
        + IntToStr(cboProductos.KeyValue) + ',0,0,0)';

   PQueryADO(ModuloBD.qSS_QProductoStock, sql, 'e', '');

   sql := 'INSERT INTO producto_stock_embudo (id_producto_in, id_producto_out) '
        + 'VALUES ('
        + IntToStr(cboProductos.KeyValue) + ','
        + IntToStr(cboProductos.KeyValue) + ')';

   PQueryADO(ModuloBD.qSS_QProductoStock, sql, 'e', '');

   ActualizaGrilla;

   btnCancelarClick(Sender);

end;


procedure TfrmProductos.FormShow(Sender: TObject);
var
  s: string;
begin

   pnl_link.Visible        := False;
   pnl_agrega_prod.Visible := False;
   panel_liar.Visible       := False;

   s := 'delete from producto_stock_embudo where id_producto_in=id_producto_out';

   PQueryADO(ModuloBD.qSS, s, 'e', 'renovando embudo');

   s := 'insert into producto_stock_embudo (id_producto_in, id_producto_out) '
      + 'select id_producto as [id_prod1], id_producto as [id_prod2] from producto_stock order by id_producto';

   PQueryADO(ModuloBD.qSS, s, 'e', 'renovando embudo');

   BloquearEdicion;

end;

procedure TfrmProductos.Button3Click(Sender: TObject);
begin

   pnl_link.Visible        := False;
   qSS_Prod.Active         := False;
   pnl_agrega_prod.Visible := False;
   pnl_agrega_prod.Visible := False;
   panel_liar.Visible       := False;

   grpProductos.Visible    := False;
   btnAgregar.Enabled      := True;

   G.Enabled         := True;
   btnCerrar.Enabled := True;

end;

procedure TfrmProductos.btn_liarClick(Sender: TObject);
var
  s: string;
begin

   pnl_link.Visible := False;

   panel_liar.Visible := True;

   panel_liar.BringToFront;

   BloquearEdicion;

   btnAgregar.Enabled := false;
   G.Enabled          := false;
   btnCerrar.Enabled  := false;

   CargaComboLiar;

   s := 'select upper(p.descripcion) as Producto, p.id_producto as id_producto from producto_stock_embudo e inner join producto p '
      + ' on e.id_producto_in = p.id_producto where e.id_producto_out = ' + IntToStr(ID_Producto) + ' order by p.descripcion';

   PQueryADO(ModuloBD.qSS, s, 'o', 'buscando');

   LlenaGrid(sg_liar, ModuloBD.qSS, [284, -1], []);

end;

Procedure TfrmProductos.CargaComboLiar;
var
  s, filtro: string;
begin

   s := 'select upper(descripcion) as Descripcion, id_producto from producto where id_producto not in ('
      + 'select id_producto_in from producto_stock_embudo) and activo=1 order by Descripcion';

   ModuloBD.qSS_Q1.Close;
   ModuloBD.qSS_Q1.sql.Clear;
   ModuloBD.qSS_Q1.sql.add(s);
   ModuloBD.qSS_Q1.Open;

end;

procedure TfrmProductos.Button2Click(Sender: TObject);
var
  s: string;
begin

   if sg_liar.Cells[1, sg_liar.Row] = IntToStr(ID_Producto) then begin

      showmessage('No se puede eliminar el producto original');

      Exit;

   end;

   s := 'delete from producto_stock_embudo where id_producto_in = ' + sg_liar.Cells[1, sg_liar.Row];

   PQueryADO(ModuloBD.qSS, s, 'e', 'buscando');

   s := 'select upper(p.descripcion) as Producto, p.id_producto as id_producto from producto_stock_embudo e inner join producto p '
      + ' on e.id_producto_in = p.id_producto where e.id_producto_out = ' + IntToStr(ID_Producto) + ' order by p.descripcion';

   PQueryADO(ModuloBD.qSS, s, 'o', 'buscando');

   LlenaGrid(sg_liar, ModuloBD.qSS, [284, -1], []);

   CargaComboLiar;

end;

procedure TfrmProductos.Button1Click(Sender: TObject);
var
  s: string;
begin

   if cbx_prod_liar.Text = '' then begin

     showmessage('Debe Seleccionar un producto');

   end
   else begin

      s := 'insert into producto_stock_embudo (id_producto_in, id_producto_out) values ('
         + IntToStr(cbx_prod_liar.KeyValue) + ','
         + IntToStr(ID_Producto) + ')';

     PQueryADO(ModuloBD.qSS, s, 'e', 'insertando');

     s := 'select upper(p.descripcion) as Producto, p.id_producto as id_producto from producto_stock_embudo e inner join producto p '
        + ' on e.id_producto_in = p.id_producto where e.id_producto_out = ' + IntToStr(ID_Producto) + ' order by p.descripcion';

     PQueryADO(ModuloBD.qSS, s, 'o', 'buscando');

     LlenaGrid(sg_liar, ModuloBD.qSS, [284, -1], []);

   end;

   CargaComboLiar;

end;

end.
