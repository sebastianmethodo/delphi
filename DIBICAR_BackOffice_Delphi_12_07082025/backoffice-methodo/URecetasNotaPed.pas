unit URecetasNotaPed;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, ExtCtrls, StdCtrls, Grids, Shared, Db, ufrmutilitarios,
  AdvObj, BaseGrid, AdvGrid, Data.Win.ADODB, AdvUtil, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmMRecetasNotaPed = class(TForm)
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

  private
    { Private declarations }
  public
    { Public declarations }
    procedure LlenaGrid(grilla: TAdvStringGrid; Query: TADOQuery;
      medidas: array of Integer; cols_derecha: array of Integer);
    procedure ValoresGrilla;

  end;

var
  frmMRecetasNotaPed: TfrmMRecetasNotaPed;
  CierraVentana: Boolean;
  borrarpro, borronp: string;

implementation

uses Unit1, Main, uClaveEditarDocumento, DmBD, DecGral,
  URecetaNotasPedido;

{$R *.DFM}

// *****************************************************************************//
procedure TfrmMRecetasNotaPed.NuevoClick(Sender: TObject);
var
  sql: string;
begin
  Application.CreateForm(TFrmRecetasNotasPedido, FrmRecetasNotasPedido);
  FrmRecetasNotasPedido.tipo := 'NUEVA';
  FrmRecetasNotasPedido.cantrecetas.Text := '1';
  FrmRecetasNotasPedido.Width := 759;
  FrmRecetasNotasPedido.ShowModal;
  FrmRecetasNotasPedido.Destroy;

  sql := 'SELECT rnp.id_recetasnotapedido,  rnp.fecha, convert(varchar,rnp.hora,8) as [hingreso],  rnp.id_receta,  rnp.cantidad, '
        +'rnp.id_notapedido,  rnp.id_operador,  rnp.descripcion, r.NOMBRE, o.NOMBRE as nombreoperador '
        +'FROM recetas_notapedido rnp '
        +'LEFT JOIN receta r ON rnp.id_receta = r.ID_RECETA '
        +'LEFT JOIN operador o ON rnp.id_operador = o.ID_OPERADOR';
  pqueryADO(Q1, sql, 'o', 'Consultando recetas np');

  ValoresGrilla;
end;

// *****************************************************************************//
procedure TfrmMRecetasNotaPed.FormActivate(Sender: TObject);
var

  sql: string;
  id_mov: string;

begin

  CierraVentana := False;

  sql := 'SELECT  dbo.recetas_notapedido.id_recetasnotapedido,  dbo.recetas_notapedido.fecha, '
    + 'convert(varchar,dbo.recetas_notapedido.hora,8) as [hingreso],  dbo.recetas_notapedido.id_receta,  dbo.recetas_notapedido.cantidad,'
    + ' dbo.recetas_notapedido.id_notapedido,  dbo.recetas_notapedido.id_operador,  dbo.recetas_notapedido.descripcion,'
    + ' dbo.receta.NOMBRE,dbo.operador.NOMBRE as nombreoperador FROM   dbo.recetas_notapedido  '
    + '  LEFT OUTER JOIN dbo.receta ON (dbo.recetas_notapedido.id_receta = dbo.receta.ID_RECETA)'
    + '  LEFT OUTER JOIN dbo.operador ON (dbo.recetas_notapedido.id_operador = dbo.operador.ID_OPERADOR)';
  pqueryADO(Q1, sql, 'o', 'Consultando recetas np');

  ValoresGrilla;

end;

// ******************************************************************************************************//
procedure TfrmMRecetasNotaPed.LlenaGrid(grilla: TAdvStringGrid;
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
  grilla.ColCount := 8;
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
  agregar := False;
  i := 1;
  While not Query.eof do
  begin
    grilla.Cells[0, i] := Query.FieldByName('id_recetasnotapedido').asstring;
    grilla.Cells[1, i] := FormatDateTime('dd-mm-yyyy',
      Query.FieldByName('fecha').asdatetime);
    grilla.Cells[2, i] := Query.FieldByName('hingreso').asstring;
    grilla.Cells[3, i] := Query.FieldByName('nombre').asstring;
    grilla.Cells[4, i] := Query.FieldByName('cantidad').asstring;
    grilla.Cells[5, i] := Query.FieldByName('id_notapedido').asstring;
    grilla.Cells[6, i] := Query.FieldByName('nombreoperador').asstring;
    grilla.Cells[7, i] := Query.FieldByName('descripcion').asstring;
    Query.Next;
    if agregar then
      grilla.RowCount := grilla.RowCount + 1;
    i := i + 1;
    agregar := true;
  end;

end;

// ***************************************************************************//
procedure TfrmMRecetasNotaPed.EditarClick(Sender: TObject);
begin
end;


// ****************************************************************************//
procedure TfrmMRecetasNotaPed.txtBuscarChange(Sender: TObject);
Var
  sql: string;
begin
  // Q1.Filtered:=true;
  // Q1.Filter:='nombrearticulo='+#39+txtBuscar.text+'*'+#39;

  if Trim(txtBuscar.Text) = '' then
  begin
    sql := 'SELECT  dbo.recetas_notapedido.id_recetasnotapedido,  dbo.recetas_notapedido.fecha, '
      + 'convert(varchar,dbo.recetas_notapedido.hora,8) as [hingreso],  dbo.recetas_notapedido.id_receta,  dbo.recetas_notapedido.cantidad,'
      + ' dbo.recetas_notapedido.id_notapedido,  dbo.recetas_notapedido.id_operador,  dbo.recetas_notapedido.descripcion,'
      + ' dbo.receta.NOMBRE,dbo.operador.NOMBRE as nombreoperador FROM   dbo.recetas_notapedido  '
      + '  LEFT OUTER JOIN dbo.receta ON (dbo.recetas_notapedido.id_receta = dbo.receta.ID_RECETA)'
      + '  LEFT OUTER JOIN dbo.operador ON (dbo.recetas_notapedido.id_operador = dbo.operador.ID_OPERADOR)';

  end
  else
  begin
    sql := 'SELECT  dbo.recetas_notapedido.id_recetasnotapedido,  dbo.recetas_notapedido.fecha, '
      + 'convert(varchar,dbo.recetas_notapedido.hora,8) as [hingreso],  dbo.recetas_notapedido.id_receta,  dbo.recetas_notapedido.cantidad,'
      + ' dbo.recetas_notapedido.id_notapedido,  dbo.recetas_notapedido.id_operador,  dbo.recetas_notapedido.descripcion,'
      + ' dbo.receta.NOMBRE,dbo.operador.NOMBRE as nombreoperador FROM   dbo.recetas_notapedido  '
      + '  LEFT OUTER JOIN dbo.receta ON (dbo.recetas_notapedido.id_receta = dbo.receta.ID_RECETA)'
      + '  LEFT OUTER JOIN dbo.operador ON (dbo.recetas_notapedido.id_operador = dbo.operador.ID_OPERADOR)'
      + ' where dbo.receta.NOMBRE like ' + quotedstr(txtBuscar.Text + '%');

  end;
  pqueryADO(Q1, sql, 'o', 'Consultando recetas np');

  ValoresGrilla;
end;

// ***************************************************************************//
procedure TfrmMRecetasNotaPed.txtBuscarExit(Sender: TObject);
Var
  sql: string;
begin

  if Trim(txtBuscar.Text) = '' then
  begin
    sql := 'SELECT  dbo.recetas_notapedido.id_recetasnotapedido,  dbo.recetas_notapedido.fecha, '
      + 'convert(varchar,dbo.recetas_notapedido.hora,8) as [hingreso],  dbo.recetas_notapedido.id_receta,  dbo.recetas_notapedido.cantidad,'
      + ' dbo.recetas_notapedido.id_notapedido,  dbo.recetas_notapedido.id_operador,  dbo.recetas_notapedido.descripcion,'
      + ' dbo.receta.NOMBRE,dbo.operador.NOMBRE as nombreoperador FROM   dbo.recetas_notapedido  '
      + '  LEFT OUTER JOIN dbo.receta ON (dbo.recetas_notapedido.id_receta = dbo.receta.ID_RECETA)'
      + '  LEFT OUTER JOIN dbo.operador ON (dbo.recetas_notapedido.id_operador = dbo.operador.ID_OPERADOR)';

  end
  else
  begin
    sql := 'SELECT  dbo.recetas_notapedido.id_recetasnotapedido,  dbo.recetas_notapedido.fecha, '
      + 'convert(varchar,dbo.recetas_notapedido.hora,8) as [hingreso],  dbo.recetas_notapedido.id_receta,  dbo.recetas_notapedido.cantidad,'
      + ' dbo.recetas_notapedido.id_notapedido,  dbo.recetas_notapedido.id_operador,  dbo.recetas_notapedido.descripcion,'
      + ' dbo.receta.NOMBRE,dbo.operador.NOMBRE as nombreoperador FROM   dbo.recetas_notapedido  '
      + '  LEFT OUTER JOIN dbo.receta ON (dbo.recetas_notapedido.id_receta = dbo.receta.ID_RECETA)'
      + '  LEFT OUTER JOIN dbo.operador ON (dbo.recetas_notapedido.id_operador = dbo.operador.ID_OPERADOR)'
      + ' where dbo.receta.NOMBRE like ' + quotedstr(txtBuscar.Text + '%');

  end;
  pqueryADO(Q1, sql, 'o', 'Consultando recetas np');

  ValoresGrilla;
end;

// ***************************************************************************//
procedure TfrmMRecetasNotaPed.txtBuscarKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sql: string;
begin
  if (Key = VK_RETURN) then
  begin
    G.SetFocus;
    sql := 'SELECT  dbo.recetas_notapedido.id_recetasnotapedido,  dbo.recetas_notapedido.fecha, '
      + 'convert(varchar,dbo.recetas_notapedido.hora,8) as [hingreso],  dbo.recetas_notapedido.id_receta,  dbo.recetas_notapedido.cantidad,'
      + ' dbo.recetas_notapedido.id_notapedido,  dbo.recetas_notapedido.id_operador,  dbo.recetas_notapedido.descripcion,'
      + ' dbo.receta.NOMBRE,dbo.operador.NOMBRE as nombreoperador FROM   dbo.recetas_notapedido  '
      + '  LEFT OUTER JOIN dbo.receta ON (dbo.recetas_notapedido.id_receta = dbo.receta.ID_RECETA)'
      + '  LEFT OUTER JOIN dbo.operador ON (dbo.recetas_notapedido.id_operador = dbo.operador.ID_OPERADOR)';

    pqueryADO(Q1, sql, 'o', 'Consultando articulos');
    ValoresGrilla;
  end;
end;

// ***************************************************************************//
procedure TfrmMRecetasNotaPed.ValoresGrilla;
begin
  LlenaGrid(G, Q1, [50, 80, 80, 150, 80, 80, 80, 200], []);
  G.Cells[0, 0] := 'ID';
  G.Cells[1, 0] := 'FECHA';
  G.Cells[2, 0] := 'HORA';
  G.Cells[3, 0] := 'RECETA';
  G.Cells[4, 0] := 'CANTIDAD';
  G.Cells[5, 0] := 'NOTA PED';
  G.Cells[6, 0] := 'OPERADOR';
  G.Cells[7, 0] := 'DESCRIPCION';
end;

// ***************************************************************************//
procedure TfrmMRecetasNotaPed.BorrarClick(Sender: TObject);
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
  oper := ModuloBD.qSS_Query1.FieldByName('id_operador').asstring;

  Application.Title := 'PRECAUCION';
  if MessageDlg('VA A ELIMINAR PRODUCCION ' + #13#13 +
    ' ¿ESTA SEGURO DE ELIMINAR LA PRODUCCION?', mtConfirmation, [mbYes, mbNo],
    0) = mrNo then
    exit;

  s := 'delete from recetas_notapedido where id_recetasnotapedido=' +
    quotedstr(borrarpro);
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.ExecSQL;

  s := 'delete from nota_pedido where id_pedido=' + quotedstr(borronp);
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.ExecSQL;

  s := 'delete from nota_pedido_detalle where id_pedido=' + quotedstr(borronp);
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.ExecSQL;

  s := 'insert into operador_transaccion (id_operador,login,id_tipo_registro,fecha,observacion,hora,turno) '
    + 'values ( ' + oper + ',''' + mainform.login + ''',''55'',''' +
    FechaBD(date) + ''',''ELIMINACION DE RECETA NOTA PEDIDO ' + borrarpro +
    ''',''' + TimeToStr(time) + ''',''' + IntToStr(turno) + ''')';
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.ExecSQL;

  Showmessage(' LA RECETA NOTA PEDIDO ' + borrarpro + ', FUE ELIMINADA CON EXITO');

  sql := 'SELECT  dbo.recetas_notapedido.id_recetasnotapedido,  dbo.recetas_notapedido.fecha, '
    + 'convert(varchar,dbo.recetas_notapedido.hora,8) as [hingreso],  dbo.recetas_notapedido.id_receta,  dbo.recetas_notapedido.cantidad,'
    + ' dbo.recetas_notapedido.id_notapedido,  dbo.recetas_notapedido.id_operador,  dbo.recetas_notapedido.descripcion,'
    + ' dbo.receta.NOMBRE,dbo.operador.NOMBRE as nombreoperador FROM   dbo.recetas_notapedido  '
    + '  LEFT OUTER JOIN dbo.receta ON (dbo.recetas_notapedido.id_receta = dbo.receta.ID_RECETA)'
    + '  LEFT OUTER JOIN dbo.operador ON (dbo.recetas_notapedido.id_operador = dbo.operador.ID_OPERADOR)';
  pqueryADO(Q1, sql, 'o', 'Consultando recetas np');

  ValoresGrilla;
end;

procedure TfrmMRecetasNotaPed.BtnSalirClick(Sender: TObject);
var
  s: string;
begin
  CierraVentana := true;
end;

procedure TfrmMRecetasNotaPed.FormCloseQuery(Sender: TObject;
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

procedure TfrmMRecetasNotaPed.GClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  borrarpro := G.Cells[0, G.Row];
  borronp := G.Cells[5, G.Row];
end;

end.
