unit UProduccionArticulos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, ExtCtrls, StdCtrls, Grids, Shared, Db, ufrmutilitarios,
  AdvObj, BaseGrid, AdvGrid, Data.Win.ADODB, AdvUtil, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmMProduccionArticulos = class(TForm)
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    GroupBox1: TGroupBox;
    Q1: TADOQuery;
    txtBuscar: TEdit;
    QStockRecetas: TADOQuery;
    G: TAdvStringGrid;
    Query1: TADOQuery;
    btnimprime: TcxButton;
    Qimprimir: TADOQuery;
    Qlee1: TADOQuery;
    procedure NuevoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure txtBuscarChange(Sender: TObject);
    procedure txtBuscarExit(Sender: TObject);
    procedure txtBuscarKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BtnSalirClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BorrarClick(Sender: TObject);
    procedure GClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btnimprimeClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
    procedure LlenaGrid(grilla: TAdvStringGrid; Query: TADOQuery;
      medidas: array of Integer; cols_derecha: array of Integer);
    procedure ValoresGrilla;
    procedure ConsultaSQL;
  end;

var
  frmMProduccionArticulos: TfrmMProduccionArticulos;
  CierraVentana: Boolean;
  borrarpro: string;

implementation

uses Unit1, UFrmRptRecetaProd, UEditarProduccion, Main, uClaveEditarDocumento,
  DmBD, DecGral;

{$R *.DFM}

procedure TfrmMProduccionArticulos.NuevoClick(Sender: TObject);
var
  sql: string;
begin

   Application.CreateForm(TFrmProduccionArticulos, FrmProduccionArticulos);

   FrmProduccionArticulos.Txt_EstadoProd.Text   := 'NUEVA';
   FrmProduccionArticulos.btnnotapedido.Visible := False;
   FrmProduccionArticulos.Width                 := 835;

   FrmProduccionArticulos.ShowModal;

   FrmProduccionArticulos.Destroy;

   sql := 'select P.id_mov, DP.id_articulo, A.nombre, DP.rendimiento, DP.cantidad, CU.id_unid_inventario, '
         +'U.nombre, DP.id_receta, R.nombre as Nombre_Receta, P.fecha, CASE WHEN P.estado = 0 THEN ''Pendiente'' else ''Cerrada'' END as estado_prod, P.id_produccion '
         +'from produccion P, detalle_produccion DP, articulo A, conversion_unid CU, unidad U, receta R '
         +'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
         +'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
         +'order by P.estado,P.id_produccion asc';

   PQueryADO(Q1, sql, 'o', 'Consultando articulos');

   ValoresGrilla;

end;


procedure TfrmMProduccionArticulos.FormActivate(Sender: TObject);
var
  sql: string;
  id_mov: string;
begin

  CierraVentana := False;

  sql := 'select P.id_mov, DP.id_articulo, A.nombre, DP.rendimiento, DP.cantidad, CU.id_unid_inventario,'
    + ' U.nombre, DP.id_receta, R.nombre as Nombre_Receta, P.fecha, case when p.estado = 0 then ''Pendiente'' else ''Cerrada'' '
    + ' end as estado_prod, P.id_produccion ' + ' from produccion P,' +
    ' detalle_produccion DP,' + ' articulo A,' + ' conversion_unid CU,' +
    ' unidad U,' + ' receta R' +
    ' where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo'
    + ' and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta'
    + ' order by P.estado,P.id_produccion asc';
  pqueryADO(Q1, sql, 'o', 'Consultando articulos');
  ValoresGrilla;

end;


procedure TfrmMProduccionArticulos.LlenaGrid(grilla: TAdvStringGrid;
  Query: TADOQuery; medidas: array of Integer; cols_derecha: array of Integer);
var
  i, j: Integer;
  agregar: Boolean;
begin
  for i := 0 to grilla.RowCount do
  begin
    grilla.Rows[i].Clear;
  end;
  grilla.RowCount := 2;
  grilla.ColCount := Query.FieldCount + 1;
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

  agregar := False;
  j := 1;
  While not Query.eof do
  begin
    for i := 0 to Query.FieldCount - 1 do
    begin
      if i = 11 then
      begin
        grilla.Cells[i, j] := Query.Fields[i].asstring;//obtenernrofolio(21,strtoint(Query.Fields[i].asstring));
        grilla.Cells[i + 1, j] := Query.Fields[i].asstring;
      end
      else
        grilla.Cells[i, j] := Query.Fields[i].asstring;

      // grilla.CellFont[i,j].Style:=[];
      if i = 11 then
        // grilla.AlignCol[i]:=alCenter;
    end;
    Query.Next;
    if agregar then
      grilla.RowCount := grilla.RowCount + 1;
    j := j + 1;
    agregar := true;
  end;

end;

procedure TfrmMProduccionArticulos.EditarClick(Sender: TObject);
var
  sql: string;
begin

   if (PuedeEditarDocumento(mainform.login) = False) then begin

      PUEDE_EDITAR := False;
      Application.CreateForm(TfrmClaveEditarDocumento, frmClaveEditarDocumento);
      frmClaveEditarDocumento.ShowModal;
      frmClaveEditarDocumento.Destroy;

   end;

   if PUEDE_EDITAR then begin

      if G.Cells[1, G.Row] = '' then begin

        Showmessage('No hay Producción de Artículos para CONFIRMAR');
        exit;

      end;

      if G.Cells[10, G.Row] = 'Cerrada' then begin

        Showmessage('Sólo se pueden CONFIRMAR las producciones PENDIENTES.');
        exit;

      end;

      Application.CreateForm(TFrmProduccionArticulos, FrmProduccionArticulos);

      FrmProduccionArticulos.Txt_EstadoProd.Text   := 'CONFIRMAR';
      FrmProduccionArticulos.btnnotapedido.Visible := true;
      FrmProduccionArticulos.Txt_IdProduccion.Text := G.Cells[11, G.Row];
      FrmProduccionArticulos.idproduccion          := strtoint(FrmProduccionArticulos.Txt_IdProduccion.Text);
      FrmProduccionArticulos.Label7.Caption        := G.Cells[11, G.Row];
      FrmProduccionArticulos.Label16.Caption       := G.Cells[9, G.Row];

      if ALARMA_INVENTARIO_PAUSADO = true then begin

         if   FrmProduccionArticulos.chk_estadoprod.Checked = False
         then FrmProduccionArticulos.chk_estadoprod.Checked := true;

         FrmProduccionArticulos.chk_estadoprod.Enabled := False;

      end
      else FrmProduccionArticulos.chk_estadoprod.Enabled := true;

      if G.Cells[10, G.Row] = 'Pendiente' then begin

        FrmProduccionArticulos.Width := 1010;
        DIFERENCIA_MERMA := true;

      end
      else FrmProduccionArticulos.Width := 759;

      FrmProduccionArticulos.ShowModal;

      FrmProduccionArticulos.Destroy;

   end;

   sql := 'select P.id_mov, DP.id_articulo, A.nombre, DP.rendimiento, DP.cantidad, CU.id_unid_inventario, '
         +'U.nombre, DP.id_receta, R.nombre as Nombre_Receta, P.fecha, CASE WHEN P.estado = 0 THEN ''Pendiente'' else ''Cerrada'' END as estado_prod, P.id_produccion '
         +'from produccion P, detalle_produccion DP, articulo A, conversion_unid CU, unidad U, receta R '
         +'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
         +'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
         +'order by P.estado,P.id_produccion asc';

   pqueryADO(Q1, sql, 'o', 'Consultando articulos');

   ValoresGrilla;

end;

procedure TfrmMProduccionArticulos.ConsultaSQL;
var
  sql: string;
begin

  sql := 'SELECT '
        +'"I           " as Tipo, '
        +'a.id_articulo as ID, '
        +'a.nombre, '
        +'ri.cantidad, '
        +'ri.unidad, '
        +'"   " as porciones '
        +'FROM articulo a left join receta_ingrediente ri on a.id_articulo=ri.id_articulo '
        +'WHERE ri.id_receta="' + Trim(G.Cells[7, G.Row]) + '" '
        +'and ri.id_articulo is not null '
        +'UNION '
        +'SELECT '
        +'subreceta.NOMBRE, '
        +'a.id_articulo as ID, '
        +'a.nombre, '
        +'sri.cantidad * ri.cantidad, '
        +'sri.unidad, '
        +'ROUND(subreceta.porciones,2) '
        +'FROM articulo a '
        +'LEFT OUTER JOIN subreceta_ingrediente sri ON (a.id_articulo = sri.id_articulo) '
        +'INNER JOIN subreceta ON (sri.ID_SUBRECETA = subreceta.ID_SUBRECETA), '
        +'receta_ingrediente ri '
        +'WHERE (ri.id_receta='+Trim(G.Cells[6, G.Row])+') AND (ri.id_subreceta = sri.id_subreceta)';

  PQueryADO(QStockRecetas, sql, 'o', 'Consulta recetas y subrecetas');

end;

// ****************************************************************************//
procedure TfrmMProduccionArticulos.txtBuscarChange(Sender: TObject);
Var
  sql: string;
begin

  if Trim(txtBuscar.Text) = '' then begin

    sql := 'select P.id_mov, DP.id_articulo, A.nombre, DP.rendimiento, DP.cantidad, CU.id_unid_inventario, '
         + 'U.nombre, DP.id_receta, R.nombre as Nombre_Receta, P.fecha, case when p.estado = 0 then ''Pendiente'' else ''Cerrada'' '
         + ' end as estado_prod, P.id_produccion '
         + 'from produccion P, detalle_produccion DP, articulo A, conversion_unid CU, unidad U, receta R '
         + 'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
         + 'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
         + ' order by P.id_produccion desc'

  end
  else begin

    sql := 'select P.id_mov, DP.id_articulo, A.nombre, DP.rendimiento, DP.cantidad, CU.id_unid_inventario, '
         + 'U.nombre, DP.id_receta, R.nombre as Nombre_Receta, P.fecha, case when p.estado = 0 then ''Pendiente'' else ''Cerrada'' '
         + ' end as estado_prod, P.id_produccion '
         + 'from produccion P, detalle_produccion DP, articulo A, conversion_unid CU, unidad U, receta R '
         + 'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
         + 'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
         + 'and A.nombre like ' + quotedstr(txtBuscar.Text + '%') + ' order by P.id_produccion desc';

  end;

  pqueryADO(Q1, sql, 'o', 'Consultando articulos');

  ValoresGrilla;

end;

procedure TfrmMProduccionArticulos.txtBuscarExit(Sender: TObject);
Var
  sql: string;
begin

  if Trim(txtBuscar.Text) = '' then begin

    sql := 'select P.id_mov, DP.id_articulo, A.nombre, DP.rendimiento, DP.cantidad, CU.id_unid_inventario, '
         + 'U.nombre, DP.id_receta, R.nombre as Nombre_Receta, P.fecha, case when p.estado = 0 then ''Pendiente'' else ''Cerrada'' '
         + ' end as estado_prod, P.id_produccion '
         + 'from produccion P, detalle_produccion DP, articulo A, conversion_unid CU, unidad U, receta R '
         + 'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
         + 'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
         + ' order by P.id_produccion desc'

  end
  else begin

    sql := 'select P.id_mov, DP.id_articulo, A.nombre, DP.rendimiento, DP.cantidad, CU.id_unid_inventario, '
         + 'U.nombre, DP.id_receta, R.nombre as Nombre_Receta, P.fecha, case when p.estado = 0 then ''Pendiente'' else ''Cerrada'' '
         + ' end as estado_prod, P.id_produccion '
         + 'from produccion P, detalle_produccion DP, articulo A, conversion_unid CU, unidad U, receta R '
         + 'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
         + 'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
         + 'and A.nombre like ' + quotedstr(txtBuscar.Text + '%') + ' order by P.id_produccion desc';

  end;

  pqueryADO(Q1, sql, 'o', 'Consultando articulos');

  if   Q1.RecordCount <> 0
  then ValoresGrilla;

end;

procedure TfrmMProduccionArticulos.txtBuscarKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  sql: string;
begin

   if (Key = VK_RETURN) then begin

      G.SetFocus;

      sql := 'select P.id_mov, DP.id_articulo, A.nombre, DP.rendimiento, DP.cantidad, CU.id_unid_inventario, '
           + 'U.nombre, DP.id_receta, R.nombre as Nombre_Receta, P.fecha, case when p.estado = 0 then ''Pendiente'' else ''Cerrada'' '
           + ' end as estado_prod, P.id_produccion '
           + 'from produccion P, detalle_produccion DP, articulo A, conversion_unid CU, unidad U, receta R '
           + 'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
           + 'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
           + ' order by P.id_produccion desc';

      pqueryADO(Q1, sql, 'o', 'Consultando articulos');

      ValoresGrilla;

   end;

end;

procedure TfrmMProduccionArticulos.ValoresGrilla;
begin

   LlenaGrid(G, Q1, [-1, 52, 200, 60, -1, -1, 60, -1, 170, 70, 58, 70, -1], []);

   G.Cells[0, 0]  := 'ID_MOV';
   G.Cells[1, 0]  := 'CODIGO ART.';
   G.Cells[2, 0]  := 'NOMBRE ARTICULO';
   G.Cells[3, 0]  := 'CANT. PRODUC';
   G.Cells[4, 0]  := 'CANT.REND.';
   G.Cells[5, 0]  := 'ID_UNIDAD';
   G.Cells[6, 0]  := 'UNIDAD';
   G.Cells[7, 0]  := 'ID_REC.';
   G.Cells[8, 0]  := 'NOMBRE RECETA';
   G.Cells[9, 0]  := 'FECHA';
   G.Cells[10, 0] := 'ESTADO';
   G.Cells[11, 0] := 'FOLIO NRO.';
   G.Cells[12, 0] := 'ID PROD.';

end;

procedure TfrmMProduccionArticulos.BorrarClick(Sender: TObject);
var
  s, sql, oper: String;
  turno: Integer;
begin

   s := 'select * from operador where login = ' + quotedstr(mainform.login);

   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.sql.Clear;
   ModuloBD.qSS_Query1.sql.Add(s);
   ModuloBD.qSS_Query1.Open;

   turno := FnSelectTurno;
   oper := ModuloBD.qSS_Query1.fieldbyname('id_operador').asstring;

   if G.Cells[10, G.Row] = 'Pendiente' then begin

      Application.Title := 'PRECAUCION';

      if   MessageDlg('VA A ELIMINAR PRODUCCION ' + #13#13 + ' ¿ESTA SEGURO DE ELIMINAR LA PRODUCCION?', mtConfirmation, [mbYes, mbNo], 0) = mrNo
      then exit;

      s := 'delete from produccion where id_produccion=' + quotedstr(borrarpro);

      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s);
      ModuloBD.qSS_Query1.ExecSQL;

      s := 'delete from detalle_produccion where id_produccion=' + quotedstr(borrarpro);

      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s);
      ModuloBD.qSS_Query1.ExecSQL;

      FormatSettings.DateSeparator   := '-';
      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

      s := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, fecha, observacion, hora, turno) values ( '
         + oper + ','
         + '''' + mainform.login + ''','
         + '55,'
         + '''' + DateToStr(date) + ''','
         + '''ELIMINACION DE PRODUCCION PENDIENTE FOLIO ' + borrarpro + ''','
         + '''' + TimeToStr(time) + ''','
         + IntToStr(turno) + ')';

      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s);
      ModuloBD.qSS_Query1.ExecSQL;

      Showmessage(' LA PRODUCCION ' + borrarpro + ', FUE ELIMINADA CON EXITO');

   end
   else begin

      Application.Title := 'Aviso';
      Showmessage(' SOLO LAS PRODUCCIONES PENDIENTES PUEDEN SER ELIMINADAS ');

   end;

   sql := 'select P.id_mov, DP.id_articulo, A.nombre, DP.rendimiento, DP.cantidad, CU.id_unid_inventario, U.nombre, DP.id_receta, '
        + 'R.nombre as Nombre_Receta, P.fecha, CASE WHEN P.estado = 0 THEN ''Pendiente'' else ''Cerrada'' END as estado_prod, P.id_produccion '
        + 'from produccion P, detalle_produccion DP, articulo A, conversion_unid CU, unidad U, receta R '
        + 'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
        + 'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
        + 'order by P.estado,P.id_produccion asc';

   pqueryADO(Q1, sql, 'o', 'Consultando articulos');

   ValoresGrilla;

end;

procedure TfrmMProduccionArticulos.btnimprimeClick(Sender: TObject);
Var
  s: string;
begin

   s := 'select p.id_bodega, b.nombre as nom_bodega, dp.id_articulo, dp.cantidad, dp.id_receta, dp.rendimiento, '
      + 'dp.porcentaje_rendimiento, a.nombre as nom_articulo, cu.id_unid_inventario, u.nombre as nom_unidad, r.nombre as nom_receta '
      + 'from produccion p, detalle_produccion dp, articulo a, conversion_unid cu, unidad u, receta r, bodega b '
      + 'where dp.id_produccion = ' + G.Cells[11, G.Row]
      + ' and dp.movimiento=1 and dp.id_articulo = a.id_articulo and dp.id_articulo = cu.id_articulo '
      + 'and cu.id_unid_inventario = u.id_unidad and dp.id_receta = r.id_receta and p.id_produccion = dp.id_produccion '
      + 'and p.id_bodega = b.id_bodega and dp.ID_ARTICULO = ' +  G.Cells[1, G.Row];

   Qimprimir.Close;
   Qimprimir.sql.Text := s;
   Qimprimir.Open;

   Qlee1.sql.Clear;
   Qlee1.sql.Add('select nombre from operador where login = ''' + mainform.login + '''');
   Qlee1.open;

   Application.CreateForm(TFrmRptRecetaProd, FrmRptRecetaProd);

   FrmRptRecetaProd.Table1.Close;
   FrmRptRecetaProd.Table1.open;

   FrmRptRecetaProd.nombreoperador.Caption := 'Operador: ' + Qlee1.FieldByName('nombre').AsString;;
   FrmRptRecetaProd.nombre_bodega.Caption  := 'BODEGA: ' + Qimprimir.FieldByName('nom_bodega').AsString;
   FrmRptRecetaProd.NomElaborado.Caption   := 'Artículo Elaborado: ' + Qimprimir.FieldByName('nom_articulo').AsString;
   FrmRptRecetaProd.CantElaborar.Caption   := 'Cantidad a Elaborar: ' + Qimprimir.FieldByName('cantidad').AsString;
   FrmRptRecetaProd.num_folio.Caption      := 'FOLIO Nº: ' + G.Cells[11, G.Row];

   s := 'SELECT ' + quotedstr(' I           ') + ' as Tipo, '
      + 'a.id_articulo as ID, a.nombre, (ri.cantidad * ' + Qimprimir.FieldByName('cantidad').AsString + ')/cu.RECETAXINV as cantidad, '
      + 'un.abrev as unidad, ' + quotedstr('   ') + 'as porciones '
      + 'FROM articulo a left join receta_ingrediente ri on a.id_articulo=ri.id_articulo '
      + 'left join conversion_unid cu on a.id_articulo=cu.id_articulo '
      + 'left join unidad un on cu.id_unid_inventario=un.id_unidad '
      + 'WHERE ri.id_receta=' + quotedstr(Qimprimir.FieldByName('id_receta').AsString)
      + 'and ri.id_articulo is not null '
      + 'UNION '
      + 'SELECT subreceta.NOMBRE, a.id_articulo as ID, a.nombre, ((sri.cantidad * ri.cantidad) * ' + Qimprimir.FieldByName('cantidad').AsString
      + ')/cu.RECETAXINV as cantidad, un.abrev as unidad, convert(varchar,ROUND(subreceta.porciones,2),10) as porciones '
      + 'FROM articulo a '
      + 'LEFT OUTER JOIN subreceta_ingrediente sri ON (a.id_articulo = sri.id_articulo) '
      + 'left join conversion_unid cu on a.id_articulo=cu.id_articulo '
      + 'left join unidad un on cu.id_unid_inventario=un.id_unidad '
      + 'INNER JOIN subreceta ON (sri.ID_SUBRECETA = subreceta.ID_SUBRECETA), '
      + 'receta_ingrediente ri '
      + 'WHERE (ri.id_receta = ' + quotedstr(Qimprimir.FieldByName('id_receta').AsString) + ') AND '
      + '(ri.id_subreceta = sri.id_subreceta) ';

   FrmRptRecetaProd.Query1.Close;
   FrmRptRecetaProd.Query1.sql.Clear;
   FrmRptRecetaProd.Query1.sql.Add(s);
   FrmRptRecetaProd.Query1.Open;
   FrmRptRecetaProd.QuickRep1.Preview;
   FrmRptRecetaProd.Destroy;

end;

procedure TfrmMProduccionArticulos.BtnSalirClick(Sender: TObject);
var
  s: string;
begin

  s := habilita_campos;
  pqueryADO(ModuloBD.qSS6, s, 'e', '');

  CierraVentana := true;

end;

procedure TfrmMProduccionArticulos.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if (CanClose) and not(CierraVentana) then
  begin
    Application.Title := 'METHODO S.A';
    Showmessage('Favor, cierre la ventana de Producción de forma correcta.' +
      chr(13) + '                               ¡¡Muchas Gracias!!');
    CanClose := False;
  end;
end;

procedure TfrmMProduccionArticulos.GClickCell(Sender: TObject;
  ARow, ACol: Integer);
begin
  borrarpro := G.Cells[12, G.Row];
end;

end.
