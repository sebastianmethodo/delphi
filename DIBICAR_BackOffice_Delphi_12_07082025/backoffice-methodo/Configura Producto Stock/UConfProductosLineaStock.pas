unit UConfProductosLineaStock;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, Db, AdvObj, BaseGrid, AdvGrid,
  Data.Win.ADODB, AdvUtil, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmConfProductosLineaStock = class(TForm)
    lbl_Item: TLabel;
    btnCancelar: TcxButton;
    QFamilias: TADOQuery;
    Q1: TADOQuery;
    Q2: TADOQuery;
    G: TAdvStringGrid;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure GDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

    procedure LlenaGrid(grilla: TAdvStringGrid; Query: TADOQuery;
      medidas: array of integer; cols_derecha: array of integer);
    Function PQuery(var Query: TADOQuery; sql: string; tipo: char;
      enCasodeError: string): boolean;
  end;

var
  frmConfProductosLineaStock: TfrmConfProductosLineaStock;

implementation

uses UProductos, DmBD, Shared;

{$R *.DFM}


procedure TfrmConfProductosLineaStock.btnCancelarClick(Sender: TObject);
begin
  Close;
end;


procedure TfrmConfProductosLineaStock.FormActivate(Sender: TObject);
var
  sql: string;
begin

   if   not QFamilias.Active
   then QFamilias.Active := True;

   sql := 'SELECT * FROM producto_stock order by id_producto';
   PQueryADO(Q1, sql, 'o', 'Consultando producto_stock');

   if Q1.RecordCount > 0 then begin

      Q1.First;

      while not(Q1.Eof) do begin

        sql := 'SELECT * FROM producto WHERE id_producto=' +  QuotedStr(Q1.FieldByName('id_producto').AsString);
        PQueryADO(Q2, sql, 'o', 'Consultando producto');

        if Q2.RecordCount = 0 then begin

           sql := 'DELETE FROM producto_stock WHERE id_producto=' + QuotedStr(Q1.FieldByName('id_producto').AsString);
           PQueryADO(Q2, sql, 'e', '');

        end;

        Q1.Next;

      end;

   end;

   LlenaGrid(G, QFamilias, [210, -1], [1]);

end;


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
    // grilla.AlignCol[i]:=alLeft;
  end;

  for i := 0 to high(cols_derecha) do
  begin
    // grilla.AlignCol[cols_derecha[i]]:=alRight;
    // grilla.AlignCell[cols_derecha[i],0]:=alRight;
  end;

  agregar := false;
  j := 1;
  While not Query.Eof do
  begin
    for i := 0 to Query.FieldCount - 1 do
    begin
      grilla.Cells[i, j] := Query.Fields[i].AsString;
      // grilla.CellFont[i,j].Style:=[];
    end;
    Query.Next;
    if agregar then
      grilla.RowCount := grilla.RowCount + 1;
    j := j + 1;
    agregar := True;
  end;
end;


Function TfrmConfProductosLineaStock.PQuery(var Query: TADOQuery; sql: string;
  tipo: char; enCasodeError: string): boolean;
var
  arch: textfile;
  // q:TQuery;
begin

   Query.sql.Clear;
   Query.sql.Add(sql);
   PQuery := True;
   try
     if tipo = 'o' then
       Query.Open;
     if tipo = 'e' then

       Query.ExecSQL;
   except
   end;

end;


procedure TfrmConfProductosLineaStock.GDblClick(Sender: TObject);
begin

   if   QFamilias.RecordCount = 0
   then Exit;

   Application.CreateForm(TfrmProductos, frmProductos);

   frmProductos.txtNombre.Text := G.Cells[0, G.Row];
   frmProductos.txtID.Text := G.Cells[1, G.Row];

   frmProductos.qSS_ProductoStock.Filter   := 'id_familia=' + Trim(frmProductos.txtID.Text);
   frmProductos.qSS_ProductoStock.Filtered := True;

   frmProductos.qSS_ProductoStock.open;

   frmProductos.ShowModal;
   frmProductos.Destroy;

end;


end.
