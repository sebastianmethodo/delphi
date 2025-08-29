unit UProductosAsociados;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids,  Db,  AdvObj, BaseGrid,
  AdvGrid, Data.Win.ADODB, AdvUtil, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmConfigProductosAsociados = class(TForm)
    btnEliminar: TcxButton;
    btnCancelar: TcxButton;
    lbl_Item: TLabel;
    grpSeleccion: TGroupBox;
    optAsociados: TRadioButton;
    optTodos: TRadioButton;
    Label1: TLabel;
    txt_busca: TEdit;
    G: TAdvStringGrid;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure optAsociadosClick(Sender: TObject);
    procedure optTodosClick(Sender: TObject);
    procedure GDblClick(Sender: TObject);
    procedure btnEliminarClick(Sender: TObject);
    procedure txt_buscaChange(Sender: TObject);
  private
    { Private declarations }
  public
    procedure ActualizarGrilla;
    procedure LlenaGrid(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);


    { Public declarations }
  end;

var
  frmConfigProductosAsociados: TfrmConfigProductosAsociados;

implementation

uses UDetalle, DmBD, shared;

{$R *.DFM}

//***************************************************************************//
procedure TfrmConfigProductosAsociados.btnCancelarClick(Sender: TObject);
begin
    Close;
end;
//***************************************************************************//

//***************************************************************************//
procedure TfrmConfigProductosAsociados.LlenaGrid(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
var i, j: integer;
    agregar:boolean;
begin
  for i:= 0 to grilla.RowCount do begin
    grilla.Rows[i].Clear;
  end;
  grilla.RowCount:=2;
  grilla.ColCount:=Query.FieldCount;
  grilla.FixedRows:=1;
  grilla.Fixedcols:=0;

  //----
  for i:=0 to grilla.ColCount-1 do begin
    grilla.ColWidths[i]:=50;
    //grilla.CellFont[i,0].Style:=[fsBold];
  end;
  for i:=0 to high(medidas) do begin
    grilla.ColWidths[i]:=medidas[i];
  end;
  //----

  for i := 0 to Query.FieldCount - 1 do begin
    grilla.Cells[i,0]:=uppercase(copy(Query.Fields[i].FieldName,1,1))+lowercase(copy(Query.Fields[i].FieldName,2,length(Query.Fields[i].FieldName)));
    //grilla.AlignCol[i]:=alLeft;
  end;

  for i:=0 to high(cols_derecha) do begin
    //grilla.AlignCol[cols_derecha[i]]:=alRight;
    //grilla.AlignCell[cols_derecha[i],0]:=alRight;
  end;

  agregar:=false;
  j:=1;
  While not ModuloBD.qSS_Query.eof do begin
    for i:=0 to ModuloBD.qSS_Query.FieldCount-1 do begin
      grilla.Cells[i,j]:=ModuloBD.qSS_Query.Fields[i].asstring;
     // grilla.CellFont[i,j].Style:=[];
    end;
    query.Next;
    if agregar then
      grilla.RowCount:=grilla.RowCount+1;
    j:=j+1;
    agregar:=true;
  end;
end;
//***************************************************************************//
procedure TfrmConfigProductosAsociados.FormActivate(Sender: TObject);
begin
    ActualizarGrilla;
end;
//***************************************************************************//
procedure TfrmConfigProductosAsociados.ActualizarGrilla;
var sql : string;
begin
    if optAsociados.Checked=True then   //MOSTRAR SOLO PRODUCTOS ASOCIADOS
    begin
    sql:='SELECT '
                  +'producto_asociado.id_producto, '
                  +'producto.descripcion as ''Producto Asociado'', '
                  +'COUNT(producto_asociado.id_producto) AS ''Códigos de barra'', '
                  +'producto_asociado.id_articulo, '
                  +'articulo.nombre AS ''Artículo Asociado'' '
        +'FROM '
                  +'producto_asociado '
        +'INNER JOIN '
                  +'producto '
        +'ON '
                  +'producto_asociado.id_producto=producto.id_producto '
        +'LEFT OUTER JOIN '
                  +'articulo '
        +'ON '
                  +'producto_asociado.id_articulo=articulo.id_articulo '
        +'GROUP BY '
                  +'producto.descripcion, '
                  +'producto.id_producto, '
                  +'producto_asociado.id_articulo, '
                  +'articulo.NOMBRE, '
                  +'articulo.ID_ARTICULO ';
    end;
    if optTodos.Checked=True then       //MOSTRAR TODOS LOS PRODUCTOS
    begin
      sql:='SELECT '
                  +'producto.id_producto, '
                  +'producto.descripcion as ''Producto Asociado'', '
                  +'COUNT(producto_asociado.id_producto) AS ''Códigos de barra'', '
                  +'producto_asociado.id_articulo, '
                  +'articulo.NOMBRE AS ''Artículo Asociado'' '
           +'FROM '
                  +'producto '
                  +'LEFT OUTER JOIN producto_asociado ON (producto.ID_PRODUCTO = producto_asociado.ID_PRODUCTO) '
                  +'LEFT OUTER JOIN articulo ON (producto_asociado.ID_ARTICULO = articulo.ID_ARTICULO) '
           +'GROUP BY '
                  +'producto.descripcion, '
                  +'producto.id_producto, '
                  +'producto_asociado.id_articulo, '
                  +'articulo.NOMBRE, '
                  +'articulo.ID_ARTICULO ';
    end;

   PQueryADO(ModuloBD.qSS_QProducto,sql,'o','Consulta productos');
   LlenaGrid(G, ModuloBD.qSS_QProducto, [80,200,130,-1,200], []);
end;
//***************************************************************************//
procedure TfrmConfigProductosAsociados.optAsociadosClick(Sender: TObject);
begin
   ActualizarGrilla;
end;
//***************************************************************************//
procedure TfrmConfigProductosAsociados.optTodosClick(Sender: TObject);
begin
   ActualizarGrilla;
end;
//***************************************************************************//
procedure TfrmConfigProductosAsociados.GDblClick(Sender: TObject);
begin
  if ModuloBD.qSS_QProducto.Recordcount=0 then
    Exit;
  Application.CreateForm(TfrmDetalle, frmDetalle);
  //PARAMETROS QUE PASAMOS AL OTRO FORMULARIO
  //ID articulo y nombre articulo
  if G.Cells[3,G.Row]<>'' then
  begin
    frmDetalle.cbxArticulo.KeyValue:=G.Cells[3,G.Row]; //id keyvalue
    frmDetalle.txtIDArticulo.Text:=G.Cells[3,G.Row];   //id celda
    frmDetalle.lblNombreArticulo.Caption:=G.Cells[4,G.Row];
    //frmDetalle.chkAsociar.Checked:=True;
  end;

  frmDetalle.txtID.Text:=G.Cells[0,G.Row];
  frmDetalle.txtNombre.Text:=G.Cells[1,G.Row];
  frmDetalle.tSSTProductoAsociado.Filter:='id_producto='+Trim(frmDetalle.txtID.Text);
  frmDetalle.tSSTProductoAsociado.Filtered:=True;
  frmDetalle.tSSTProductoAsociado.Active:=True;

  frmDetalle.ShowModal;
  frmDetalle.Destroy;
end;
//***************************************************************************//
procedure TfrmConfigProductosAsociados.btnEliminarClick(Sender: TObject);
var
   sql:string;
begin
   //SI NO HAY REGISTROS PARA ELIMINAR SALIMOS
   if ModuloBD.qSS_QProducto.RecordCount=0 then
     Exit;

   if Application.MessageBox('¿Está seguro de eliminar los productos asociados?','Pregunta', MB_YESNO+MB_ICONQUESTION)=IdNo then
      exit;
   sql:='delete from producto_asociado where id_producto='''+G.Cells[0,G.Row]+'''';
   PqueryADO(ModuloBD.qSS_QProducto,sql,'e','Tratando de borrar');
   ActualizarGrilla;
end;
//***************************************************************************//
procedure TfrmConfigProductosAsociados.txt_buscaChange(Sender: TObject);
var
   s:string;
begin

  if optAsociados.Checked=True then begin
   s:='SELECT producto_asociado.id_producto, producto.descripcion as ''Producto Asociado'', COUNT(producto_asociado.id_producto) AS ''Códigos de barra'','
      +'producto_asociado.id_articulo,articulo.nombre AS ''Artículo Asociado'''
      +' FROM producto_asociado INNER JOIN producto ON producto_asociado.id_producto=producto.id_producto'
      +' LEFT OUTER JOIN articulo ON producto_asociado.id_articulo=articulo.id_articulo'
      +' WHERE  producto.descripcion LIKE ''' + trim(txt_busca.text) + '%'''
      +' GROUP BY producto.descripcion, producto.id_producto, producto_asociado.id_articulo, articulo.NOMBRE, articulo.ID_ARTICULO';
  end;

  if optTodos.Checked=True then begin
    s:='SELECT producto.id_producto, producto.descripcion as ''Producto Asociado'', COUNT(producto_asociado.id_producto) AS ''Códigos de barra'','
      +' producto_asociado.id_articulo, articulo.NOMBRE AS ''Artículo Asociado'''
      +' FROM producto'
      +' LEFT OUTER JOIN producto_asociado ON (producto.ID_PRODUCTO = producto_asociado.ID_PRODUCTO)'
      +' LEFT OUTER JOIN articulo ON (producto_asociado.ID_ARTICULO = articulo.ID_ARTICULO)'
      +' WHERE  producto.descripcion LIKE ''' + trim(txt_busca.text) + '%'''
      +' GROUP BY producto.descripcion, producto.id_producto, producto_asociado.id_articulo, articulo.NOMBRE, articulo.ID_ARTICULO';
  end;

   PQueryADO(ModuloBD.qSS_QProducto,s,'o','Consulta productos');
   LlenaGrid(G, ModuloBD.qSS_QProducto, [80,200,130,-1,200], []);

end;

end.
