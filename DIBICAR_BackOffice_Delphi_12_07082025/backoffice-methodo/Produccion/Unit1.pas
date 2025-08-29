unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, SndKey32, Db, shared, ExtCtrls, Menus,
  DBCtrls, ufrmutilitarios, ComCtrls, variants, AdvObj, BaseGrid, AdvGrid,
  printers,
  WinSpool,
  Vcl.Imaging.pngimage, Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client, AdvUtil,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons, FireDAC.Stan.Async, FireDAC.DApt;

type
  TfrmProduccionArticulos = class(TForm)
    Label1: TLabel;
    btnProcesar: TcxButton;
    btnCerrar: TcxButton;
    cbxBodegas: TDBLookupComboBox;
    QBodegas: TADOQuery;
    DBodegas: TDataSource;
    btnAgregar: TcxButton;
    btnEliminar: TcxButton;
    grpArticulos: TGroupBox;
    GroupBox1: TGroupBox;
    optCodigo: TRadioButton;
    optNombre: TRadioButton;
    GroupBox2: TGroupBox;
    EPatron: TEdit;
    BtnSalir: TcxButton;
    QConversion: TADOQuery;
    Q: TADOQuery;
    Label2: TLabel;
    lblMensaje: TLabel;
    StatusBar1: TStatusBar;
    Q1: TADOQuery;
    memo1: TMemo;
    chkActivarCodigoBarra: TCheckBox;
    grpCodigoBarra: TGroupBox;
    lblCodigo: TLabel;
    txtCodigo: TEdit;
    btnEnter: TcxButton;
    chkIngresarCantidad: TCheckBox;
    QBarra: TADOQuery;
    Txt_IDMOV: TEdit;
    chk_estadoprod: TCheckBox;
    Txt_EstadoProd: TEdit;
    Txt_IdProduccion: TEdit;
    Garticulos: TAdvStringGrid;
    G: TStringGrid;
    produccion: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    fecha_elab: TDateTimePicker;
    cantidad: TEdit;
    dias_elab: TEdit;
    procesar: TcxButton;
    CBXalmacena: TDBLookupComboBox;
    tipoalmacenamiento: TADOQuery;
    almacenamiento: TDataSource;
    Label10: TLabel;
    Label11: TLabel;
    Label16: TLabel;
    Memo2: TMemo;
    Label12: TLabel;
    Edit1: TEdit;
    CheckBox1: TCheckBox;
    Edit2: TEdit;
    Label13: TLabel;
    Image1: TImage;
    Image2: TImage;
    Q2: TADOQuery;
    QRecProduccion: TADOQuery;
    QAproduccion: TADOQuery;
    QProductoReceta: TADOQuery;
    QProductoStock: TADOQuery;
    QStock: TADOQuery;
    Panel1: TPanel;
    Edit3: TEdit;
    nom_producto: TLabel;
    Label15: TLabel;
    Cantidad_pro: TLabel;
    Button1: TcxButton;
    Label18: TLabel;
    Button2: TcxButton;
    Label14: TLabel;
    Label17: TLabel;
    QBodegasid_bodega: TIntegerField;
    QBodegasnombre: TWideStringField;
    tipoalmacenamientoID_ELABORACION: TAutoIncField;
    tipoalmacenamientoDESCRIPCION_ELAB: TWideStringField;
    btnnotapedido: TcxButton;
    FDMemNP: TFDMemTable;
    FDMemNPid: TStringField;
    FDMemNPnombre: TStringField;
    FDMemNPcant: TFloatField;
    SP_ActualizaCostos: TFDStoredProc;
    procedure btnCerrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    // procedure GSelectCell(Sender: TObject; ACol, ARow: Integer;
    // var CanSelect: Boolean);
    procedure cbxBodegasClick(Sender: TObject);
    procedure btnAgregarClick(Sender: TObject);
    procedure optCodigoClick(Sender: TObject);
    procedure optNombreClick(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EPatronExit(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure GArticulosDblClick(Sender: TObject);
    procedure GArticulosKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure GArticulosKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnEliminarClick(Sender: TObject);
    procedure GKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure GKeyPress(Sender: TObject; var Key: Char);
    procedure btnProcesarClick(Sender: TObject);
    procedure GAfterEdit(Sender: TObject; col, row: Integer);
    procedure chkActivarCodigoBarraClick(Sender: TObject);
    procedure chkIngresarCantidadClick(Sender: TObject);
    procedure btnEnterClick(Sender: TObject);
    procedure txtCodigoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    Procedure RecalculaArtGenerico(Id_Art_Hijo: string; Id_Art_Padre: string);
    procedure GSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure GClick(Sender: TObject);
    procedure btnnotaped2Click(Sender: TObject);
    procedure procesarClick(Sender: TObject);
    procedure producirKeyPress(Sender: TObject; var Key: Char);
    procedure dias_elabKeyPress(Sender: TObject; var Key: Char);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure CBXalmacenaClick(Sender: TObject);
    procedure GDblClick(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure Edit2KeyPress(Sender: TObject; var Key: Char);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Edit3KeyPress(Sender: TObject; var Key: Char);
    procedure Edit3Change(Sender: TObject);
    procedure btnnotapedidoClick(Sender: TObject);
    procedure GSetEditText(Sender: TObject; ACol, ARow: LongInt; const Value: string);

  private
    { Private declarations }
  public
    idproduccion: Integer;

    { Public declarations }
    procedure LlenaGrid(grilla: TAdvStringGrid; Query: TADOQuery;
      medidas: array of Integer; cols_derecha: array of Integer);
    procedure VerSiHayStock;
    procedure ConsultaSQL;
    procedure ConsultaSQLConCantidad(cantidad: string);
    procedure ConsultaSQLConCantidad2(cantidad: string; fila: Integer);
    Function EsNumeroReal(cadena: string): Boolean;
    Procedure AgregaAStockBodegaXbodega(articulo: string; cantidad: real;
      bod: string); // usar cantidad en unidades de inventario
    procedure imprimeetiqueta;
    procedure ActualizaStock;
    function LogProduccion(squery, detalle: string): Boolean;
    function LastId: Integer;
    function faltaningredientes(artpadre: string): Boolean;
    procedure generarnotapedido;
  end;

var

  frmProduccionArticulos: TfrmProduccionArticulos;
  parche: Boolean; // parche tecla tab para la grilla
  ucosto, invxcompra, conv_compra, cantUsuario: real;
  cpp_produccion, CantRealProduccion: real;

implementation

uses UFrmESubRecetas, UFrmSolicituPedido, Unit2, Main, DmBD,
  UProduccionArticulos,
  FrmAlertaInvPausado, UFrmProdVerIngreFaltas; // , Ufrmlogin;

var
  folio, tipo_elab, bodega, s, fecha, f_elab, fecha_ven, art, cant, abre,
    cantidadET, fechav, fechae: string;
  PrintIdx, PrintHeight, dias, PtrCuenta, i, receta_produccion,
    id_trans: Integer;
  f_elabo: Tdatetime;

{$R *.DFM}

procedure TfrmProduccionArticulos.btnCerrarClick(Sender: TObject);
begin
  frmProduccionArticulos.Width := 759;
  Close;
end;


procedure TfrmProduccionArticulos.FormActivate(Sender: TObject);
var
  sql: string;
  s: string;
  j: Integer;
begin
  if Txt_EstadoProd.Text = 'NUEVA' then
  begin
    chk_estadoprod.Checked := True;
    btnAgregar.Enabled := True;
    btnEliminar.Enabled := True;
  end
  else
  begin
    // chk_estadoprod.Checked:=False;
    btnAgregar.Enabled := False;
    btnEliminar.Enabled := False;
    btnProcesar.Enabled := True;
  end;

  // BY HSB
  QBodegas.Close;
  QBodegas.Open;

  if Txt_EstadoProd.Text = 'CONFIRMAR' then
  begin
    tipoalmacenamiento.Close;
    tipoalmacenamiento.Open;

  end;

  parche := False; // parche tecla tab para la grilla

  // GRILLA PRINCIPAL
  G.ColWidths[0] := -1; // COLUMNA FIJA
  G.ColWidths[1] := 60; // ID_ARTICULO
  G.ColWidths[2] := 180; // NOMBRE ARTICULO
  G.ColWidths[3] := -1; // NOMBRE BODEGA INGRESO
  G.ColWidths[4] := -1; // ID_BODEGA INGRESO
  G.ColWidths[5] := -1; // NOMBRE BODEGA REBAJE
  G.ColWidths[6] := -1; // ID_BODEGA REBAJE
  G.ColWidths[7] := 60; // CANTIDAD
  G.ColWidths[8] := 60; // UNIDAD
  G.ColWidths[9] := -1; // ID_UNIDAD
  G.ColWidths[10] := 120; // NOMBRE RECETA
  G.ColWidths[11] := -1; // ID_RECETA
  G.ColWidths[12] := 70; // Produccion Total
  G.ColWidths[13] := 110; // % Rendimiento
  G.ColWidths[14] := 25; // VER

  G.Cells[1, 0] := 'ID Art.';
  G.Cells[2, 0] := 'Nombre';
  G.Cells[7, 0] := 'Cantidad';
  G.Cells[8, 0] := 'Unidad';
  G.Cells[10, 0] := 'Receta';
  G.Cells[12, 0] := 'Cant. Real';
  G.Cells[13, 0] := '% Rendimiento';

  // LLENAR GRILLA DE ARTICULOS
  LlenaGrid(Garticulos, ModuloBD.qSS_QArticulos,
    [50, 200, -1, -1, 200, -1], []);
  Garticulos.Cells[0, 0] := 'ID';
  Garticulos.Cells[1, 0] := 'Nombre Artículo';

  if Txt_EstadoProd.Text <> 'NUEVA' then
  begin
    s := 'select p.id_bodega, b.nombre as nom_bodega, dp.id_articulo, dp.cantidad, '
      + 'dp.id_receta, dp.rendimiento, dp.porcentaje_rendimiento, a.nombre as nom_articulo,'
      + 'cu.id_unid_inventario, u.nombre as nom_unidad, r.nombre as nom_receta '
      + 'from produccion p, detalle_produccion dp, articulo a, conversion_unid cu, unidad u, receta r, bodega b '
      + 'where dp.id_produccion = ' + Txt_IdProduccion.Text +
      ' and dp.movimiento=1 and dp.id_articulo = a.id_articulo ' +
      'and dp.id_articulo = cu.id_articulo and cu.id_unid_inventario = u.id_unidad and dp.id_receta = r.id_receta '
      + 'and p.id_produccion = dp.id_produccion and p.id_bodega = b.id_bodega';
    PQueryADO(ModuloBD.qSS_Q1, s, 'o', '');

    j := 1;
    while not ModuloBD.qSS_Q1.Eof do
    begin
      G.Cells[1, j] := ModuloBD.qSS_Q1.FieldByName('id_articulo').AsString;
      G.Cells[2, j] := ModuloBD.qSS_Q1.FieldByName('nom_articulo').AsString;
      G.Cells[3, j] := ModuloBD.qSS_Q1.FieldByName('nom_bodega').AsString;
      G.Cells[4, j] := ModuloBD.qSS_Q1.FieldByName('id_bodega').AsString;
      G.Cells[5, j] := ModuloBD.qSS_Q1.FieldByName('nom_bodega').AsString;
      G.Cells[6, j] := ModuloBD.qSS_Q1.FieldByName('id_bodega').AsString;
      G.Cells[7, j] := ModuloBD.qSS_Q1.FieldByName('cantidad').AsString;
      G.Cells[8, j] := ModuloBD.qSS_Q1.FieldByName('nom_unidad').AsString;
      G.Cells[9, j] := ModuloBD.qSS_Q1.FieldByName
        ('id_unid_inventario').AsString;
      G.Cells[10, j] := ModuloBD.qSS_Q1.FieldByName('nom_receta').AsString;
      G.Cells[11, j] := ModuloBD.qSS_Q1.FieldByName('id_receta').AsString;
      G.Cells[12, j] := ModuloBD.qSS_Q1.FieldByName('rendimiento').AsString;
      G.Cells[13, j] := ModuloBD.qSS_Q1.FieldByName
        ('porcentaje_rendimiento').AsString;
      G.Cells[14, j] := 'Ver';

      G.RowCount := G.RowCount + 1;
      j := j + 1;

      cbxBodegas.KeyValue := ModuloBD.qSS_Q1.FieldByName('id_bodega').AsInteger;
      ModuloBD.qSS_Q1.Next;
    end;

    G.RowCount := G.RowCount - 1;
    G.col := 12;
    G.SetFocus;
  end;

end;


function TfrmProduccionArticulos.LastId: Integer;
begin

   result := 0;

   ModuloBD.qSS1.Close;
   ModuloBD.qSS1.sql.Text := 'select IDENT_CURRENT(' + QuotedStr('produccion') + ') as lastid';
   ModuloBD.qSS1.Open;

   result := ModuloBD.qSS1.FieldByName('lastid').AsInteger;

end;

procedure TfrmProduccionArticulos.LlenaGrid(grilla: TAdvStringGrid;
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
  grilla.ColCount := Query.FieldCount;
  grilla.FixedRows := 1;
  grilla.Fixedcols := 0;

  // ----
  for i := 0 to grilla.ColCount - 1 do
  begin
    grilla.ColWidths[i] := 50;
    // grilla.CellFont[i,0].Style:=[fsBold];
  end;


  // for i:=0 to high(medidas) do begin
  for i := 0 to grilla.ColCount - 1 do
  begin

  try
    grilla.ColWidths[i] := medidas[i];
  except
  end;

  end;
  // ----


  for i := 0 to Query.FieldCount - 1 do
  begin
    grilla.Cells[i, 0] := uppercase(copy(Query.Fields[i].FieldName, 1, 1)) +
      lowercase(copy(Query.Fields[i].FieldName, 2,
      length(Query.Fields[i].FieldName)));
    // grilla.AlignCol[i]:=alLeft;
  end;

{
  for i := 0 to high(cols_derecha) do
  begin
    // grilla.AlignCol[cols_derecha[i]]:=alRight;
    // grilla.AlignCell[cols_derecha[i],0]:=alRight;
  end;
}

  agregar := False;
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

function TfrmProduccionArticulos.LogProduccion(squery, detalle: string)
  : Boolean;
Var
  ArchLog: TextFile;
  NombreLog: String;
begin

  NombreLog := ExtractFilePath(ParamStr(0)) + 'LogPRODUCCION.txt';
  AssignFile(ArchLog, NombreLog);
{$I-}
  append(ArchLog);
{$I+}
  if IOResult <> 0 then
    Rewrite(ArchLog);

  Writeln(ArchLog, DateToStr(date) + ' - ' + TimeToStr(time));
  Writeln(ArchLog, detalle);

  Writeln(ArchLog, squery);

  Writeln(ArchLog,
    '--------------------------------------------------------------------------------------');
  CloseFile(ArchLog);

end;

procedure TfrmProduccionArticulos.FormCreate(Sender: TObject);
Var
  sql: String;
begin
  CBXalmacena.KeyValue := 0;

  // BY HSB
  s := 'select codigo,valor,activo from parametro where codigo=248';
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.Open;

  if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then
  begin
    s := 'select diafiscal from conf_sistema ';
    ModuloBD.qSS_Query1.Close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    ModuloBD.qSS_Query1.Open;

    fecha_elab.date := ModuloBD.qSS_Query1.FieldByName('diafiscal').AsDateTime;

  end
  else
  begin
    fecha_elab.date := now;
  end;

  Memo2.Clear;

  if ALARMA_INVENTARIO_PAUSADO = True then
  begin
    chk_estadoprod.Checked := True;
    chk_estadoprod.Enabled := False;
  end
  else
  begin
    chk_estadoprod.Enabled := True;
  end;

  IF USA_COMPRA_PRODUCCION = True then
  Begin
    // Label19.Caption:='Unidad Producción Compra';
    sql := 'SELECT articulo.ID_ARTICULO ''id_articulo'',articulo.NOMBRE ''nombrearticulo'','
      + ' unidad.ID_UNIDAD,unidad.NOMBRE,receta.NOMBRE ''Receta'',receta.ID_RECETA '
      + 'FROM articulo INNER JOIN conversion_unid ON (articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO)'
      + ' INNER JOIN unidad ON (conversion_unid.ID_UNID_COMPRA = unidad.ID_UNIDAD)'
      + ' INNER JOIN receta ON (receta.ID_RECETA = articulo.ID_RECETA) ' +
      'WHERE articulo.ACTIVO=1 AND articulo.ID_RECETA<>0 ORDER BY articulo.NOMBRE';
  End
  Else
  Begin
    // Label19.Caption:='Unidad Producción Inventario';

    sql := 'SELECT articulo.ID_ARTICULO ''id_articulo'',articulo.NOMBRE ''nombrearticulo'','
      + ' unidad.ID_UNIDAD,unidad.NOMBRE,receta.NOMBRE ''Receta'',receta.ID_RECETA '
      + 'FROM articulo INNER JOIN conversion_unid ON (articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO)'
      + ' INNER JOIN unidad ON (conversion_unid.ID_UNID_INVENTARIO = unidad.ID_UNIDAD)'
      + ' INNER JOIN receta ON (receta.ID_RECETA = articulo.ID_RECETA) ' +
      'WHERE articulo.ACTIVO=1 AND articulo.ID_RECETA<>0 ORDER BY articulo.NOMBRE';
  End;
  ModuloBD.qSS_QArticulos.Close;
  ModuloBD.qSS_QArticulos.sql.Clear;
  ModuloBD.qSS_QArticulos.sql.Add(sql);
  ModuloBD.qSS_QArticulos.Open;
end;

procedure TfrmProduccionArticulos.cbxBodegasClick(Sender: TObject);
var
  i: Integer;
begin
  for i := 1 to G.RowCount do
  begin
    // COLOCAR BODEGA EN GRILLA
    G.Cells[5, i] := cbxBodegas.Text;
    G.Cells[6, i] := cbxBodegas.KeyValue;

    // PARCHE BODEGA INGRESO
    G.Cells[3, i] := cbxBodegas.Text; // NOMBRE BODEGA
    G.Cells[4, i] := cbxBodegas.KeyValue; // ID_BODEGA
  end;
end;

procedure TfrmProduccionArticulos.CheckBox1Click(Sender: TObject);
begin
  if CheckBox1.Checked = True then
  begin
    Label13.Visible := True;
    Edit2.Visible := True;
    Edit2.Text := '0';
    Label13.Caption := Label10.Caption;
  end
  else if CheckBox1.Checked = False then
  begin
    Label13.Visible := False;
    Edit2.Visible := False;
    Label13.Caption := '';
    Edit2.Text := '';
  end;
end;

procedure TfrmProduccionArticulos.btnnotaped2Click(Sender: TObject);
var
  s: String;
begin
  frmProduccionArticulos.Close;

  s := 'select estado from produccion where id_produccion=' +
    Txt_IdProduccion.Text;
  Q.Close;
  Q.sql.Clear;
  Q.sql.Add(s);
  Q.Open;

  if Q.FieldByName('estado').AsString = '0' then
  begin
    // creo formulario para crear eqtiquetas de proudccion
    frmProduccionArticulos.Enabled := False;
  end
  else
  begin
    frmProduccionArticulos.Close;
  end;
end;

procedure TfrmProduccionArticulos.btnnotapedidoClick(Sender: TObject);
var
  s: string;

begin
  s := 'select id_produccion from nota_pedido where id_produccion=' +
    inttostr(idproduccion) + ' and eliminado = 0';
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.sql.Clear;
  ModuloBD.qSS_Q1.sql.Add(s);
  ModuloBD.qSS_Q1.Open;

  if ModuloBD.qSS_Q1.RecordCount > 0 then
  begin
    showmessage('La produccion ya tiene una Nota de Pedido generada');
    Exit;
  end;

  if MessageDlg('CONFIRMA GENERACION DE LA NOTA DE PEDIDO' + #13#13 +
    ' ¿ESTA SEGURO?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    generarnotapedido;
  end;
end;

procedure TfrmProduccionArticulos.btnAgregarClick(Sender: TObject);
var
  i: Integer;
begin
  // COMPROBAR QUE LA ULTIMA FILA ESTE COMPLETA PARA PODER AGREGAR
  for i := 1 to 11 do
    if G.Cells[i, G.RowCount - 1] = '' then
      Exit;
  if G.Cells[7, G.row] = '' then
    Exit;

  G.RowCount := G.RowCount + 1;
  // AGREGAR TITULO A COLUMNA VER
  G.Cells[14, G.row + 1] := 'Ver';

  // COLOCAR BODEGA EN GRILLA
  G.Cells[5, G.row + 1] := cbxBodegas.Text;
  G.Cells[6, G.row + 1] := cbxBodegas.KeyValue;

  // PARCHE BODEGA INGRESO
  G.Cells[3, G.row + 1] := cbxBodegas.Text; // NOMBRE BODEGA
  G.Cells[4, G.row + 1] := cbxBodegas.KeyValue; // ID_BODEGA

  G.col := 0;
  G.row := G.RowCount - 1;
  G.SetFocus;
end;

procedure TfrmProduccionArticulos.optCodigoClick(Sender: TObject);
var
  sql: string;
begin
  // ORDENADO POR CODIGO
  sql := 'SELECT ' + 'articulo.ID_ARTICULO, ' +
    'articulo.NOMBRE "nombrearticulo", ' + 'unidad.ID_UNIDAD, ' +
    'unidad.NOMBRE, ' + 'receta.NOMBRE "Receta", ' + 'receta.ID_RECETA ' +
    'FROM ' + 'articulo ' +
    'INNER JOIN conversion_unid ON (articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO) '
    + 'INNER JOIN unidad ON (conversion_unid.ID_UNID_INVENTARIO = unidad.ID_UNIDAD) '
    + 'INNER JOIN receta ON (receta.ID_RECETA = articulo.ID_RECETA) ' + 'WHERE '
    + 'articulo.ACTIVO=1 AND ' + 'articulo.ID_RECETA<>0 ' +
    'ORDER BY articulo.ID_ARTICULO';

  PQueryADO(ModuloBD.qSS_QArticulos, sql, 'o', 'Consultando articulos');
  // LLENAR GRILLA DE ARTICULOS
  LlenaGrid(Garticulos, ModuloBD.qSS_QArticulos,
    [50, 200, -1, -1, 200, -1], []);
  Garticulos.Cells[0, 0] := 'ID';
  Garticulos.Cells[1, 0] := 'Nombre Artículo';
end;

procedure TfrmProduccionArticulos.optNombreClick(Sender: TObject);
var
  sql: string;
begin
  // ORDENADO POR NOMBRE
  sql := 'SELECT ' + 'articulo.ID_ARTICULO, ' +
    'articulo.NOMBRE "nombrearticulo", ' + 'unidad.ID_UNIDAD, ' +
    'unidad.NOMBRE ,' + 'receta.NOMBRE "Receta", ' + 'receta.ID_RECETA ' +
    'FROM ' + 'articulo ' +
    'INNER JOIN conversion_unid ON (articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO) '
    + 'INNER JOIN unidad ON (conversion_unid.ID_UNID_INVENTARIO = unidad.ID_UNIDAD) '
    + 'INNER JOIN receta ON (receta.ID_RECETA = articulo.ID_RECETA) ' + 'WHERE '
    + 'articulo.ACTIVO=1 AND ' + 'articulo.ID_RECETA<>0 ' +
    'ORDER BY articulo.NOMBRE';

  PQueryADO(ModuloBD.qSS_QArticulos, sql, 'o', 'Consultando articulos');
  // LLENAR GRILLA DE ARTICULOS
  LlenaGrid(Garticulos, ModuloBD.qSS_QArticulos,
    [50, 200, -1, -1, 200, -1], []);
  Garticulos.Cells[0, 0] := 'ID';
  Garticulos.Cells[1, 0] := 'Nombre Artículo';
end;

procedure TfrmProduccionArticulos.procesarClick(Sender: TObject);
begin
  fechav := '';
  fechae := '';
  FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
  fechae := DateTimeToStr(fecha_elab.date);
  dias := strtoint(dias_elab.Text);
  fechav := DateTimeToStr(fecha_elab.date + dias);
  FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
  fecha := DateTimeToStr(fecha_elab.date);
  fecha_ven := DateTimeToStr(fecha_elab.date + dias);
  folio := Label7.Caption;
  art := Label11.Caption;
  tipo_elab := inttostr(CBXalmacena.KeyValue);
  bodega := cbxBodegas.KeyValue;
  abre := uppercase(copy(CBXalmacena.Text, 1, 1));
  i := strtoint(Edit1.Text);

  if tipo_elab = '0' then
  begin
    showmessage('Debe seleccionar almacenaje');
    Exit;
  end;

  if (Edit2.Text = '') and (CheckBox1.Checked = True) then
  begin
    showmessage('Cantidad para etiqueta no es valida');
    Exit;
  end
  else if (Edit2.Text = '0') and (CheckBox1.Checked = True) then
  begin
    showmessage('Cantidad para etiqueta debe ser mayor a 0');
    Exit;
  end;

  cantidadET := Edit2.Text + ' ' + Label13.Caption;

  s := 'select fecha from produccion where ' + 'id_produccion=' + folio;
  Q.Close;
  Q.sql.Clear;
  Q.sql.Add(s);
  Q.Open;
  f_elab := Q.FieldByName('fecha').AsString;

  if i < 0 then
  begin
    showmessage('La cantidad de etiquetas no puedes ser cero');
    Exit;
  end;

  if abre = 'C' then
  begin
    abre := 'CONGELADO -10°a-18°';
  end
  else if abre = 'R' then
  begin
    abre := 'REFRIGERADO 0°a5°';
  end
  else if abre = 'R' then
  begin
    abre := 'SECO 8 a 15°';
  end;

  if procesar.Caption = '&REIMPRIMIR' then
  begin
    imprimeetiqueta;
    procesar.Caption := '&IMPRIMIR';
    Exit;
  end;

  s := 'select id_articulo,folio_produccion,tipo_elaboracion from almacenamiento where '
    + 'folio_produccion=' + folio + ' and tipo_elaboracion=' + tipo_elab +
    ' and id_articulo=' + art + ' ';
  Q.Close;
  Q.sql.Clear;
  Q.sql.Add(s);
  Q.Open;

  if Q.Eof = False then
  begin
    Memo2.Clear;
    Memo2.Lines.Add('La etiqueta para el articulo ' + Label8.Caption);
    Memo2.Lines.Add('Folio ' + folio);
    Memo2.Lines.Add('ya ha sido impresa.....');
    Image2.Visible := False;
    Image1.Visible := True;
    procesar.Caption := '&REIMPRIMIR';
    Exit;
  end
  else
  begin
    s := 'insert into almacenamiento (id_articulo,id_bodega,folio_produccion,tipo_elaboracion,fecha_congelacion, '
      + 'fecha_vencimiento,cantidad,fecha_elaboracion) ' + 'values (' + art +
      ',' + bodega + ',' + folio + ',' + tipo_elab + ',''' + fecha + ''',''' +
      fecha_ven + ''',' + cantidad.Text + ',''' + f_elab + ''')';
    Q.Close;
    Q.sql.Clear;
    Q.sql.Add(s);
    Q.ExecSQL;
    FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
    Memo2.Clear;
    Memo2.Lines.Add('     ' + Label8.Caption);
    Memo2.Lines.Add('    Fecha Elaboracion : ' + fechae);
    Memo2.Lines.Add('    Fecha vencimiento : ' + fechav);
    Memo2.Lines.Add('    Proceso :  ' + CBXalmacena.Text);
    Memo2.Lines.Add('    Cantidad : ' + cantidad.Text + ' ' + Label10.Caption);
    Memo2.Lines.Add('    Cantidad de etiquetas: ' + inttostr(i));
    Memo2.Lines.Add('');
    Memo2.Lines.Add('Imprimiendo etiqueta..... ');
    Edit1.Text := '1';
    imprimeetiqueta;
  end;
end;

procedure TfrmProduccionArticulos.imprimeetiqueta;
var
  PrintIdx, PrintHeight, dias, PtrCuenta, cont: Integer;
  s, receta: String;
begin
  while i > 0 do
  begin
    cont := 0;
    s := 'select id_receta from articulo where id_articulo=' + art;
    QRecProduccion.Close;
    QRecProduccion.sql.Clear;
    QRecProduccion.sql.Add(s);
    QRecProduccion.Open;
    receta := QRecProduccion.FieldByName('id_receta').AsString;
    if receta <> '' then
    begin
      s := 'select art.nombre as nombre,ri.CANTIDAD as cantidad,ri.UNIDAD as unidad,art.id_receta as receta from receta_ingrediente ri, '
        + 'articulo art where ri.ID_ARTICULO=art.ID_ARTICULO and ri.id_receta='
        + receta;
      QRecProduccion.Close;
      QRecProduccion.sql.Clear;
      QRecProduccion.sql.Add(s);
      QRecProduccion.Open;
      cont := 1;
    end;

    PtrCuenta := LocalPrintIdx('ETIQUETA');
    PrintHeight := 14;
    Printer.Canvas.Font.Style := [fsBold];
    Printer.printerindex := PtrCuenta;
    Printer.BeginDoc;
    PrintIdx := 2;
    Printer.Canvas.Font.Size := 7;
    Printer.Canvas.TextOut(0, PrintIdx * PrintHeight, '    ' + Label8.Caption);
    PrintIdx := PrintIdx + 2;
    Printer.Canvas.Font.Style := [];
    Printer.Canvas.TextOut(0, PrintIdx * PrintHeight, '' + LOCALETIQUETA);
    PrintIdx := PrintIdx + 2;
    Printer.Canvas.TextOut(0, PrintIdx * PrintHeight,
      'Almacenaje :  ' + CBXalmacena.Text + '  ' + cantidadET);
    PrintIdx := PrintIdx + 2;
    Printer.Canvas.TextOut(0, PrintIdx * PrintHeight, 'Folio : ' + folio);
    // PrintIdx:=PrintIdx+2;
    Printer.Canvas.TextOut(160, PrintIdx * PrintHeight,
      'Usuario : ' + NOMBRE_USUARIO);
    PrintIdx := PrintIdx + 2;
    Printer.Canvas.Font.Style := [fsBold];
    Printer.Canvas.TextOut(0, PrintIdx * PrintHeight,
      'Elab:' + fechae + '   Venc:' + fechav);
    PrintIdx := PrintIdx + 2;
    Printer.Canvas.Font.Size := 11;
    Printer.Canvas.TextOut(0, PrintIdx * PrintHeight, '' + abre);

    if cont = 1 then
    begin
      PrintIdx := PrintIdx + 2;
      Printer.Canvas.Font.Size := 5;
      Printer.Canvas.Font.Style := [fsBold];
      Printer.Canvas.TextOut(0, PrintIdx * PrintHeight, 'Ingredientes');
      PrintIdx := PrintIdx + 1;
      Printer.Canvas.Font.Style := [fsBold];
      Printer.Canvas.TextOut(0, PrintIdx * PrintHeight, 'Articulo');
      Printer.Canvas.TextOut(220, PrintIdx * PrintHeight, 'Cantidad');
      Printer.Canvas.TextOut(300, PrintIdx * PrintHeight, 'Unidad');
      PrintIdx := PrintIdx + 1;
      if not QRecProduccion.Eof then
      begin
        while not QRecProduccion.Eof do
        Begin
          PrintIdx := PrintIdx + 1;
          Printer.Canvas.Font.Size := 5;
          Printer.Canvas.Font.Style := [fsBold];
          Printer.Canvas.TextOut(0, PrintIdx * PrintHeight,
            QRecProduccion.FieldByName('nombre').AsString);
          Printer.Canvas.TextOut(220, PrintIdx * PrintHeight,
            QRecProduccion.FieldByName('cantidad').AsString);
          Printer.Canvas.TextOut(300, PrintIdx * PrintHeight,
            QRecProduccion.FieldByName('unidad').AsString);

          QRecProduccion.Next;
        End;

      end;
    end;

    Printer.EndDoc;
    i := i - 1;
    Image1.Visible := False;
    Image2.Visible := True;

  end;
end;

procedure TfrmProduccionArticulos.producirKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not(Key in ['0' .. '9', '.', #8, #13]) then
  begin
    Key := #0;
    beep;
  end;
end;

procedure TfrmProduccionArticulos.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    Garticulos.SetFocus;
end;

procedure TfrmProduccionArticulos.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if not(Key in ['0' .. '9', #8, #13]) then
  begin
    Key := #0;
    beep;
  end;
end;

procedure TfrmProduccionArticulos.Edit2KeyPress(Sender: TObject; var Key: Char);
begin
  if not(Key in ['0' .. '9', '.', #8, #13]) then
  begin
    Key := #0;
    beep;
  end;
end;

procedure TfrmProduccionArticulos.Edit3Change(Sender: TObject);
begin

  if Edit3.Text = '' then
    Edit3.Text := Cantidad_pro.Caption;

  if (StrToFloat(Edit3.Text) > StrToFloat(Cantidad_pro.Caption)) and
    (Edit3.Text <> '') then
  begin
    showmessage('La cantidad no puede ser superior a la producida');
    Edit3.Text := Cantidad_pro.Caption;
  end;

end;

procedure TfrmProduccionArticulos.Edit3KeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', '.', #8, #13]) then
    Key := chr(0);
end;

procedure TfrmProduccionArticulos.EPatronExit(Sender: TObject);
var
  sql: string;
begin
  if EPatron.Text = '' then
  begin
    IF USA_COMPRA_PRODUCCION = True then
    Begin
      sql := 'SELECT articulo.ID_ARTICULO as id_articulo,articulo.NOMBRE as nombrearticulo,'
        + ' unidad.ID_UNIDAD,unidad.NOMBRE,receta.NOMBRE as Receta,receta.ID_RECETA '
        + 'FROM articulo INNER JOIN conversion_unid ON (articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO)'
        + ' INNER JOIN unidad ON (conversion_unid.ID_UNID_COMPRA = unidad.ID_UNIDAD)'
        + ' INNER JOIN receta ON (receta.ID_RECETA = articulo.ID_RECETA) ' +
        'WHERE articulo.ACTIVO=1 AND articulo.ID_RECETA<>0 ORDER BY articulo.NOMBRE';
    End
    Else
    Begin
      // Label19.Caption:='Unidad Producción Inventario';

      sql := 'SELECT articulo.ID_ARTICULO as id_articulo,articulo.NOMBRE as nombrearticulo,'
        + ' unidad.ID_UNIDAD,unidad.NOMBRE,receta.NOMBRE as Receta,receta.ID_RECETA '
        + 'FROM articulo INNER JOIN conversion_unid ON (articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO)'
        + ' INNER JOIN unidad ON (conversion_unid.ID_UNID_INVENTARIO = unidad.ID_UNIDAD)'
        + ' INNER JOIN receta ON (receta.ID_RECETA = articulo.ID_RECETA) ' +
        'WHERE articulo.ACTIVO=1 AND articulo.ID_RECETA<>0 ORDER BY articulo.NOMBRE';
    End;
  end
  else
  begin
    IF USA_COMPRA_PRODUCCION = True then
    Begin
      // Label19.Caption:='Unidad Producción Compra';
      sql := 'SELECT articulo.ID_ARTICULO as id_articulo,articulo.NOMBRE as nombrearticulo,'
        + ' unidad.ID_UNIDAD,unidad.NOMBRE,receta.NOMBRE as Receta,receta.ID_RECETA '
        + 'FROM articulo INNER JOIN conversion_unid ON (articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO)'
        + ' INNER JOIN unidad ON (conversion_unid.ID_UNID_COMPRA = unidad.ID_UNIDAD)'
        + ' INNER JOIN receta ON (receta.ID_RECETA = articulo.ID_RECETA) ' +
        'WHERE articulo.ACTIVO=1 AND articulo.ID_RECETA<>0 and articulo.NOMBRE LIKE '
        + QuotedStr(Trim(uppercase(EPatron.Text)) + '%') +
        ' ORDER BY articulo.NOMBRE';
    End
    Else
    Begin
      // Label19.Caption:='Unidad Producción Inventario';

      sql := 'SELECT articulo.ID_ARTICULO as id_articulo,articulo.NOMBRE as nombrearticulo,'
        + ' unidad.ID_UNIDAD,unidad.NOMBRE,receta.NOMBRE as Receta,receta.ID_RECETA '
        + 'FROM articulo INNER JOIN conversion_unid ON (articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO)'
        + ' INNER JOIN unidad ON (conversion_unid.ID_UNID_INVENTARIO = unidad.ID_UNIDAD)'
        + ' INNER JOIN receta ON (receta.ID_RECETA = articulo.ID_RECETA) ' +
        'WHERE articulo.ACTIVO=1 AND articulo.ID_RECETA<>0 and articulo.NOMBRE LIKE '
        + QuotedStr(Trim(uppercase(EPatron.Text)) + '%') +
        ' ORDER BY articulo.NOMBRE';
    End;

  end;
  ModuloBD.qSS_QArticulos.Close;
  ModuloBD.qSS_QArticulos.sql.Clear;
  ModuloBD.qSS_QArticulos.sql.Add(sql);
  ModuloBD.qSS_QArticulos.Open;

  LlenaGrid(Garticulos, ModuloBD.qSS_QArticulos,
    [50, 200, -1, -1, 200, -1, -1], []);
  Garticulos.Cells[0, 0] := 'ID';
  Garticulos.Cells[1, 0] := 'Nombre Artículo';
  // QClaseProducto.Filtered:=True;
end;

procedure TfrmProduccionArticulos.BtnSalirClick(Sender: TObject);
begin
  // ACTIVAR CONTROLES DE ATRAS
  G.Enabled := True;
  btnAgregar.Enabled := True;
  btnEliminar.Enabled := True;
  btnProcesar.Enabled := True;
  btnCerrar.Enabled := True;
  G.col := 3; // BODEGA INGRESO
  G.col := 7;
  G.SetFocus;
  grpArticulos.Visible := False;
end;

procedure TfrmProduccionArticulos.Button1Click(Sender: TObject);
begin

  if Edit3.Text <> '' then
    ActualizaStock();

end;

procedure TfrmProduccionArticulos.Button2Click(Sender: TObject);
begin
  frmProduccionArticulos.Close;
end;

procedure TfrmProduccionArticulos.CBXalmacenaClick(Sender: TObject);
var
  s, almacenaje: string;
begin
  almacenaje := uppercase(CBXalmacena.Text);
  s := 'select *from articulo where id_articulo=' + Label11.Caption;
  Q.Close;
  Q.sql.Clear;
  Q.sql.Add(s);
  Q.Open;

  if almacenaje = 'REFRIGERADO' then
  begin
    almacenaje := Q.FieldByName('dias_refrigerado').AsString;
  end
  else if almacenaje = 'CONGELADO' then
  begin
    almacenaje := Q.FieldByName('dias_congelacion').AsString;
  end
  else if almacenaje = 'SECO' then
  begin
    almacenaje := Q.FieldByName('dias_seco').AsString;
  end;

  dias_elab.Text := almacenaje;
  almacenaje := '0';
end;

procedure TfrmProduccionArticulos.GArticulosDblClick(Sender: TObject);
var
  cont: Integer;
  i, tipomerma: Integer;
  filaActual: Integer;
begin
  G.Cells[1, G.row] := Garticulos.Cells[0, Garticulos.row]; // ID_ARTICULO
  G.Cells[2, G.row] := Garticulos.Cells[1, Garticulos.row]; // NOMBRE ARTICULO
  G.Cells[8, G.row] := Garticulos.Cells[3, Garticulos.row]; // NOMBRE UNIDAD
  G.Cells[9, G.row] := Garticulos.Cells[2, Garticulos.row]; // ID_UNIDAD
  G.Cells[10, G.row] := Garticulos.Cells[4, Garticulos.row]; // NOMBRE RECETA
  G.Cells[11, G.row] := Garticulos.Cells[5, Garticulos.row]; // ID RECETA
  G.Cells[12, G.row] := '';

  G.Cells[14, G.row] := 'Ver';
  grpArticulos.Visible := False;

  cont := 0;
  filaActual := G.row;
  for i := 1 to G.RowCount - 1 do
    if Trim(G.Cells[1, filaActual]) = Trim(G.Cells[1, i]) then
      cont := cont + 1;
  if cont > 1 then
  begin
    Application.MessageBox('¡Este producto ya ha sido agregado!', 'Error',
      MB_OK + MB_ICONWARNING);
    for i := 1 to 11 do
      G.Cells[i, filaActual] := '';
    G.col := 1;
    G.row := filaActual;
    G.Enabled := True;
    btnAgregar.Enabled := True;
    btnEliminar.Enabled := True;
    btnProcesar.Enabled := True;
    btnCerrar.Enabled := True;
    G.SetFocus;
    Exit;
  end;
  BtnSalirClick(Sender);
end;

// ****************************************************************************//
procedure TfrmProduccionArticulos.GArticulosKeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  G.Cells[1, G.row] := Garticulos.Cells[0, Garticulos.row]; // ID_ARTICULO
  G.Cells[2, G.row] := Garticulos.Cells[1, Garticulos.row]; // NOMBRE ARTICULO
  G.Cells[8, G.row] := Garticulos.Cells[3, Garticulos.row]; // NOMBRE UNIDAD
  G.Cells[9, G.row] := Garticulos.Cells[2, Garticulos.row]; // ID_UNIDAD
  G.Cells[10, G.row] := Garticulos.Cells[4, Garticulos.row]; // NOMBRE RECETA
  G.Cells[11, G.row] := Garticulos.Cells[5, Garticulos.row]; // ID RECETA
end;

procedure TfrmProduccionArticulos.GSelectCell(Sender: TObject;
  ACol, ARow: Integer; var CanSelect: Boolean);
begin


   if Txt_EstadoProd.Text = 'NUEVA' then begin

      case ACol of

         1: G.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

         2: G.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

         7: G.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

         12: G.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

         else G.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

      end;

   end
   else begin

      case ACol of

         1: G.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

         2: G.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

         7: G.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

         12: G.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

         else G.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

      end;

   end;



end;

procedure TfrmProduccionArticulos.GSetEditText(Sender: TObject; ACol, ARow: LongInt; const Value: string);
begin

   // 06/06/2025

   if Value = '' then begin

      if ACol = 2 then begin

        G.Cells[1, ARow] := '';

      end;

   end;


end;

procedure TfrmProduccionArticulos.GArticulosKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = 13 then
    GArticulosDblClick(Sender);
end;

procedure TfrmProduccionArticulos.btnEliminarClick(Sender: TObject);
var
  i: Integer;
begin
  for i := G.row to G.RowCount - 1 do
    G.Rows[i] := G.Rows[i + 1];

  if G.RowCount > 2 then
    G.RowCount := G.RowCount - 1
  else
    // AGREGAR TITULO A COLUMNA VER EN LA PRIMERA FILA
    G.Cells[14, G.row] := 'Ver';

  G.col := 0;
  G.SetFocus;
end;

procedure TfrmProduccionArticulos.GKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  i: Integer;
begin

   if cbxBodegas.Text = '' then begin

      showmessage('Debe seleccionar bodega de produccion');
      cbxBodegas.SetFocus;
      Exit;

   end;

   if   cbxBodegas.Text <> ''
   then cbxBodegasClick(Sender);

   if (G.RowCount = 2) and (parche = False) then begin

      parche := True;
      Exit;

   end;

   if (Key in [VK_TAB]) then begin

      G.col := G.col - 1;

      if (G.col = 1) or (G.col = 2) then begin

         // BY HSB
         if G.Cells[1, G.row] <> '' then begin

            if articuloinactivo(G.Cells[1, G.row]) then begin

               G.Cells[1, G.row] := '';

               showmessage('El articulo esta inactivo!.');

               Exit;

            end;

         end;

         if (G.Cells[2, G.row] <> '') and (G.Cells[1, G.row] = '') then begin

            EPatron.Text := G.Cells[2, G.row];
            grpArticulos.Visible := True;
            grpArticulos.BringToFront;
            Garticulos.SetFocus;

         end
         else
         if (G.Cells[1, G.row] <> '') and (G.Cells[2, G.row] = '') then begin

            ModuloBD.qSS_QArticulos.Filter   := '';
            ModuloBD.qSS_QArticulos.Filtered := False;
            ModuloBD.qSS_QArticulos.Active   := False;
            ModuloBD.qSS_QArticulos.Active   := True;
            ModuloBD.qSS_QArticulos.Filter   := 'id_articulo=' + G.Cells[1, G.row];
            ModuloBD.qSS_QArticulos.Filtered := True;
            ModuloBD.qSS_QArticulos.Active   := False;
            ModuloBD.qSS_QArticulos.Active   := True;

            optCodigo.Checked := True;
            optNombre.Checked := True;

            G.Cells[1, G.row]  := Garticulos.Cells[0, 1]; // ID_ARTICULO
            G.Cells[2, G.row]  := Garticulos.Cells[1, 1]; // NOMBRE ARTICULO
            G.Cells[8, G.row]  := Garticulos.Cells[3, 1]; // NOMBRE UNIDAD
            G.Cells[9, G.row]  := Garticulos.Cells[2, 1]; // ID_UNIDAD
            G.Cells[10, G.row] := Garticulos.Cells[4, 1]; // NOMBRE RECETA
            G.Cells[11, G.row] := Garticulos.Cells[5, 1]; // ID RECETA
            G.Cells[12, G.row] := '';
            // GArticulos.Cells[6,GArticulos.Row]; //% RENDIMIENTO
            G.Cells[14, G.row] := 'Ver';

            G.Cells[7, G.row] := '';
            G.col := 3;
            G.SetFocus;

         end;

      end;

      if chkActivarCodigoBarra.Checked then

      if G.col > 7 then begin

         G.col := 7;
         txtCodigo.SetFocus;

      end;

      if (G.col = 7) then begin

         if (G.Cells[7, G.row] <> '') and (StrToFloat(G.Cells[7, G.row]) <> 0) then begin

            VerSiHayStock;

            if   not(chkActivarCodigoBarra.Checked)
            then Exit;

         end
         else begin

            Application.MessageBox('¡Ingrese CANTIDAD válida!', 'Error', MB_ICONERROR);

            G.Cells[7, G.row] := '';

            Exit;

         end;

      end;

      if (G.col = 12) then begin

         if (G.Cells[12, G.row] <> '') and (StrToFloat(G.Cells[12, G.row]) <> 0) then begin

            if   G.Cells[7, G.row] <> ''
            then G.Cells[13, G.row] := Format('%12.2f', [(StrToFloat(G.Cells[12, G.row]) * 100) / StrToFloat(G.Cells[7, G.row])])
            else showmessage('Cantidad viene en blanco');

         end
         else begin

            Application.MessageBox('¡Ingrese CANTIDAD válida!', 'Error', MB_ICONERROR);

            G.Cells[12, G.row] := '';

            Exit;

         end;

      end;

      // Agregar Fila Nueva:
      for i := 1 to 14 do

      if   G.Cells[i, G.RowCount - 1] = ''
      then Exit;

      if   G.Cells[7, G.row] = ''
      then Exit;

      if   Txt_EstadoProd.Text <> 'NUEVA'
      then Exit;

      G.RowCount := G.RowCount + 1;
      G.Cells[14, G.row + 1] := 'Ver';

      // COLOCAR BODEGA EN GRILLA
      G.Cells[5, G.row + 1] := cbxBodegas.Text;
      G.Cells[6, G.row + 1] := cbxBodegas.KeyValue;

      // PARCHE BODEGA INGRESO
      G.Cells[3, G.row + 1] := cbxBodegas.Text; // NOMBRE BODEGA
      G.Cells[4, G.row + 1] := cbxBodegas.KeyValue; // ID_BODEGA

      G.col := 1;
      G.row := G.RowCount - 1;
      G.SetFocus;

      if   chkActivarCodigoBarra.Checked
      then txtCodigo.SetFocus;

   end;

end;

procedure TfrmProduccionArticulos.GKeyPress(Sender: TObject; var Key: Char);
begin

   if (G.col = 1) or (G.col = 7) or (G.col = 12) then

   if   not(ord(Key) in [48 .. 57, 8, 46])
   then Key := chr(0);

end;

Function TfrmProduccionArticulos.EsNumeroReal(cadena: string): Boolean;
var
  cont: Integer;
  i: Integer;
begin
  EsNumeroReal := True;
  if cadena = '' then
  begin
    EsNumeroReal := True;
    Exit;
  end;
  if Trim(cadena) = '.' then
    EsNumeroReal := False;
  if copy(Trim(cadena), 1, 1) = '.' then
    EsNumeroReal := False;
  if copy(Trim(cadena), length(cadena), 1) = '.' then
    EsNumeroReal := False;
  cont := 0;
  for i := 1 to length(cadena) do
    if copy(cadena, i, 1) = '.' then
      cont := cont + 1;
  if cont > 1 then
    EsNumeroReal := False;
end;

function TfrmProduccionArticulos.faltaningredientes(artpadre: string): Boolean;
begin
  result := False;
  ModuloBD.qSS1.Close;
  ModuloBD.qSS1.sql.Text := 'select IDENT_CURRENT(' + QuotedStr('produccion') +
    ') as lastid';
  ModuloBD.qSS1.Open;

  if ModuloBD.qSS1.RecordCount > 0 then
    result := True;

end;

procedure TfrmProduccionArticulos.GClick(Sender: TObject);
var
  i, Id_Produccion: Integer;
  sql: string;
begin

   Label8.Caption   := G.Cells[2, G.row];
   cantidad.Text    := G.Cells[12, G.row];
   Label10.Caption  := G.Cells[8, G.row];
   Label11.Caption  := G.Cells[1, G.row];
   Image1.Visible   := False;
   Image2.Visible   := False;
   procesar.Caption := '&IMPRIMIR';

   if   G.col <> 14
   then Exit;

   Application.CreateForm(TfrmVerReceta, frmVerReceta);

   for i := 1 to 11 do

   if G.Cells[i, G.row] = '' then begin

      if   G.Cells[i, 0] <> ''
      then G.col := i;

      G.SetFocus;

      Exit;

   end;

   frmVerReceta.txtIDReceta.Text     := Trim(G.Cells[11, G.row]);
   frmVerReceta.txtNombreReceta.Text := Trim(G.Cells[10, G.row]);
   frmVerReceta.Lbl_receta.Caption   := 'Para producir ' + Trim(G.Cells[7, G.row]) + ' ' + Trim(G.Cells[8, G.row]) +
                                        ' de ' + Trim(G.Cells[2, G.row]) + ' se necesita la siguiente receta:';

   frmVerReceta.NomBodega.Caption    := cbxBodegas.Text;
   frmVerReceta.TxtCantidad.Text     := Trim(G.Cells[7, G.row]);
   frmVerReceta.NomElaborado.Caption := Trim(G.Cells[2, G.row]);
   frmVerReceta.CantidadElab.Caption := Trim(G.Cells[7, G.row]) + ' ' + Trim(G.Cells[8, G.row]);

   frmVerReceta.idproduccion.Caption := Label7.Caption;

   // PROCEDIMIENTO QUE CONSULTA RECETAS Y SUBRECETAS
   ConsultaSQLConCantidad(G.Cells[7, G.row]);

   // SI NO EXISTEN RECETAS, SALIMOS
   if ModuloBD.qSS_QStockRecetas.RecordCount = 0 then begin

      Application.MessageBox('¡No existen recetas!', 'Error', MB_ICONERROR);
      Exit;

   end;

   LlenaGrid(frmVerReceta.G, ModuloBD.qSS_QStockRecetas, [80, 60, 150, 60, 60, -1], []);

   frmVerReceta.ShowModal;

   frmVerReceta.Destroy;

end;

procedure TfrmProduccionArticulos.GDblClick(Sender: TObject);
begin
  showmessage('Folio : ' + G.Cells[0, G.row]);
end;

procedure TfrmProduccionArticulos.generarnotapedido;
var
  z, i, ibodegacent, idunidinventario: Integer;
begin
  //
  s := 'select * from bodega where nombre=' + QuotedStr('CENTRAL');
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.sql.Clear;
  ModuloBD.qSS_Q1.sql.Add(s);
  ModuloBD.qSS_Q1.Open;
  ibodegacent := ModuloBD.qSS_Q1.FieldByName('id_bodega').AsInteger;

  if ibodegacent = cbxBodegas.KeyValue then
  begin
    showmessage
      ('No se pueden generar Notas de Pedidos con la bodega CENTRAL selecionada');
    Exit;
  end;

  Application.CreateForm(TFrmSolicituPedido, FrmSolicituPedido);
  FrmSolicituPedido.Estado.Caption := 'Nueva';

  FrmSolicituPedido.bodegao.KeyValue := ibodegacent;
  FrmSolicituPedido.idproduccion := idproduccion;
  FrmSolicituPedido.bodegad.KeyValue := cbxBodegas.KeyValue;
  FDMemNP.Close;
  FDMemNP.Open;
  FDMemNP.EmptyDataSet;

  i := 1;
  for z := 1 to G.RowCount do
  begin
    if G.Cells[7, z] <> '' then
    begin
      ConsultaSQLConCantidad2(G.Cells[7, z], z);
      ModuloBD.qSS_QStockRecetas.First;
      while not ModuloBD.qSS_QStockRecetas.Eof do
      begin
        if FDMemNP.Locate('id', ModuloBD.qSS_QStockRecetas.FieldByName('id')
          .AsString, []) then
        begin
          FDMemNP.Edit;
          FDMemNPcant.AsFloat := FDMemNPcant.AsFloat +
            ModuloBD.qSS_QStockRecetas.FieldByName('cantidad').AsFloat;
        end
        else
        begin
          FDMemNP.append;
          FDMemNPid.AsString := ModuloBD.qSS_QStockRecetas.FieldByName
            ('id').AsString;
          FDMemNPnombre.AsString := ModuloBD.qSS_QStockRecetas.FieldByName
            ('nombre').AsString;
          FDMemNPcant.AsFloat := ModuloBD.qSS_QStockRecetas.FieldByName
            ('cantidad').AsFloat;

        end;
        FDMemNP.Post;

        ModuloBD.qSS_QStockRecetas.Next;
      end;

    end;
  end;

  FDMemNP.First;
  while not FDMemNP.Eof do
  begin

    FrmSolicituPedido.detallenota.Cells[0, i] :=
      FDMemNP.FieldByName('id').AsString;
    FrmSolicituPedido.detallenota.Cells[1, i] :=
      FDMemNP.FieldByName('nombre').AsString;

    s := 'select RECETAXINV,ID_UNID_INVENTARIO from conversion_unid where ID_ARTICULO='
      + QuotedStr(FDMemNP.FieldByName('id').AsString);
    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.sql.Clear;
    ModuloBD.qSS_Q1.sql.Add(s);
    ModuloBD.qSS_Q1.Open;

    FrmSolicituPedido.detallenota.Cells[2, i] :=
      formatfloat('0.000', (FDMemNP.FieldByName('cant').AsFloat /
      ModuloBD.qSS_Q1.FieldByName('RECETAXINV').AsFloat));

    idunidinventario := ModuloBD.qSS_Q1.FieldByName('ID_UNID_INVENTARIO')
      .AsInteger;

    s := 'select nombre from unidad where id_unidad=' +
      inttostr(idunidinventario);
    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.sql.Clear;
    ModuloBD.qSS_Q1.sql.Add(s);
    ModuloBD.qSS_Q1.Open;

    FrmSolicituPedido.detallenota.Cells[3, i] :=
      ModuloBD.qSS_Q1.FieldByName('nombre').AsString;

    FrmSolicituPedido.QArticulos.Active := False;
    FrmSolicituPedido.QArticulos.sql.Text :=
      'select ar.id_articulo as id,ar.nombre as nombre,sb.cantidad as cantidad,un.nombre as unidad,ar.precio as costo '
      + ' from articulo ar, unidad un, conversion_unid cu,stock_bodega sb ' +
      'where ar.activo=1 and ar.id_articulo=cu.ID_ARTICULO and cu.ID_UNID_INVENTARIO=un.ID_UNIDAD '
      + '' + 'and sb.id_bodega=' + inttostr(FrmSolicituPedido.bodegao.KeyValue)
      + ' and sb.ID_ARTICULO=ar.ID_ARTICULO and ar.id_articulo=' +
      QuotedStr(FrmSolicituPedido.detallenota.Cells[0, i]);
    FrmSolicituPedido.QArticulos.Active := True;

    FrmSolicituPedido.detallenota.Cells[4, i] :=
      formatfloat('0.000', FrmSolicituPedido.QArticulos.FieldByName
      ('costo').AsFloat);

    inc(i);
    FDMemNP.Next;
  end;

  FrmSolicituPedido.ShowModal;

  // showmessage('Genero nota Pedido');
end;

procedure TfrmProduccionArticulos.GAfterEdit(Sender: TObject;
  col, row: Integer);
begin
  if EsNumeroReal(G.Cells[7, G.row]) = False then
    G.Cells[7, G.row] := '';
end;

procedure TfrmProduccionArticulos.VerSiHayStock;
var
  i: Integer;
  sql, s: string;
  SePuedeProducir: Boolean;
  CantidadQueFalta, Porcionamiento: real;
begin
  SePuedeProducir := False;
  // VALIDAR DATOS
  for i := 1 to 11 do
    if G.Cells[i, G.row] = '' then
    begin
      // ShowMessage('¡Falta '+G.Cells[i,0]+'!');
      Exit;
    end;

  // PROCEDIMIENTO QUE CONSULTA RECETAS Y SUBRECETAS
  ConsultaSQL;

  // SI NO EXISTEN RECETAS, SALIMOS
  if ModuloBD.qSS_QStockRecetas.RecordCount = 0 then
  begin
    Application.MessageBox('¡No existen recetas!', 'Error', MB_ICONERROR);
    Exit;
  end;

  // CARGAMOS EL FORMULARIO DEL DETALLE DE LA RECETA (VER RECETA)
  Application.CreateForm(TfrmVerReceta, frmVerReceta);
  LlenaGrid(frmVerReceta.G, ModuloBD.qSS_QStockRecetas,
    [80, 60, 150, 60, 60, -1], []);


  memo1.Lines.Clear;

  for i := 1 to frmVerReceta.G.RowCount - 1 do
  begin
    // REALIZA CALCULO DE CONVERSION
    if Trim(frmVerReceta.G.Cells[5, i]) <> '' then
      Porcionamiento := StrToFloat(frmVerReceta.G.Cells[5, i])
    else
      Porcionamiento := 1;

    sql := 'SELECT ' +
      '(stock_bodega.CANTIDAD)*(conversion_unid.RECETAXINV) as CALC ' + 'FROM '
      + 'stock_bodega ' +
      'INNER JOIN conversion_unid ON (stock_bodega.ID_ARTICULO = conversion_unid.ID_ARTICULO) '
      + 'WHERE ' + '(stock_bodega.ID_BODEGA=' +
      QuotedStr(Trim(G.Cells[6, G.row])) + ') AND ' +
      '(stock_bodega.ID_ARTICULO=' +
      QuotedStr(Trim(frmVerReceta.G.Cells[1, i])) + ')';
    PQueryADO(QConversion, sql, 'o', 'Consulta Conversion');
    if (QConversion.FieldByName('CALC').AsFloat) <
      (StrToFloat(frmVerReceta.G.Cells[3, i]) / Porcionamiento) *
      StrToFloat(G.Cells[7, G.row]) then
    begin
      // CALCULO DE CANTIDAD QUE FALTA PARA PRODUCIR
      CantidadQueFalta := (StrToFloat(frmVerReceta.G.Cells[3, i]) /
        Porcionamiento) * StrToFloat(G.Cells[7, G.row]) -
        (QConversion.FieldByName('CALC').AsFloat);
      // MENSAJE ERROR (NO HAY STOCK DE ARTICULOS)

      memo1.Lines.Add('No alcanza el ingrediente ' +
        Trim(frmVerReceta.G.Cells[2, i]) + ' para producir ' +
        G.Cells[2, G.row]);
      memo1.Lines.Add('Faltan : ' + Format('%12.2f', [CantidadQueFalta]) + ' ' +
        frmVerReceta.G.Cells[4, i]);
      memo1.Lines.Add('');
      memo1.Visible := True;

      if ALARMA_STOCK_PRODUCCION = True then
      begin
        Application.Title := 'Advertencia';
        if MessageDlg(' El stock para producir ' + chr(VK_RETURN) + G.Cells[2,
          G.row] + ' .No es suficiente' + chr(VK_RETURN) +
          '¿Desea generar la produccion ?', mtConfirmation, [mbYes, mbNo], 0) = mrNo
        then
        begin
          btnEliminar.Click;
          Exit;
        end;

      end;
    end
    else
      lblMensaje.Visible := False;
    btnProcesar.Enabled := True;
  end;


  G.col := 12;

  frmVerReceta.Destroy;

end;

// ****************************************************************************//
procedure TfrmProduccionArticulos.ConsultaSQL;
var
  sql: string;
  id_recetapro: string;
begin

  id_recetapro := Trim(G.Cells[11, G.row]);

  if   id_recetapro = ''
  then id_recetapro := G.Cells[11, G.row + 1];

  sql := 'SELECT ' + QuotedStr('I           ') + ' as Tipo, a.id_articulo as ID, a.nombre, ri.cantidad, '
       + 'ri.unidad, ' + QuotedStr('   ') + ' as porciones '
       + 'FROM articulo a left join receta_ingrediente ri on a.id_articulo=ri.id_articulo '
       + 'WHERE ri.id_receta=' + id_recetapro + ' and ri.estado=1 and ri.id_articulo is not null';

  PQueryADO(ModuloBD.qSS_QStockRecetas, sql, 'o', '');

end;
// ****************************************************************************//

procedure TfrmProduccionArticulos.ConsultaSQLConCantidad(cantidad: string);
var
  sql: string;
begin

  sql := 'SELECT ' + '''I           '' as Tipo, ' + 'a.id_articulo as ID, ' +
    'a.nombre, ' + '(ri.cantidad * ' + cantidad + ') as cantidad, ' +
    'ri.unidad, ' + '''   '' as porciones ' + 'FROM ' +
    'articulo a left join receta_ingrediente ri on a.id_articulo=ri.id_articulo '
    + 'WHERE ' + 'ri.id_receta=''' + Trim(G.Cells[11, G.row]) +
    ''' and ri.estado=1 ' + 'and ri.id_articulo is not null ' + 'UNION ' +
    'SELECT ' + 'subreceta.NOMBRE, ' + 'a.id_articulo as ID, ' + 'a.nombre, ' +
    '((sri.cantidad * ri.cantidad) * ' + cantidad + ') as cantidad, ' +
    'sri.unidad, ' +
    'CAST(ROUND(subreceta.porciones,2) AS VARCHAR) as porciones ' + 'FROM ' +
    'articulo a ' +
    'LEFT OUTER JOIN subreceta_ingrediente sri ON (a.id_articulo = sri.id_articulo) '
    + 'INNER JOIN subreceta ON (sri.ID_SUBRECETA = subreceta.ID_SUBRECETA), ' +
    'receta_ingrediente ri ' + 'WHERE ' + '(ri.id_receta = ''' +
    Trim(G.Cells[11, G.row]) + ''') AND ' +
    '(ri.id_subreceta = sri.id_subreceta) ';

  PQueryADO(ModuloBD.qSS_QStockRecetas, sql, 'o',
    'Consulta recetas y subrecetas');
end;

procedure TfrmProduccionArticulos.ConsultaSQLConCantidad2(cantidad: string;
  fila: Integer);
var
  sql: string;
begin

  sql := 'SELECT ' + '''I           '' as Tipo, ' + 'a.id_articulo as ID, ' +
    'a.nombre, ' + '(ri.cantidad * ' + cantidad + ') as cantidad, ' +
    'ri.unidad, ' + '''   '' as porciones ' + 'FROM ' +
    'articulo a left join receta_ingrediente ri on a.id_articulo=ri.id_articulo '
    + 'WHERE ' + 'ri.id_receta=''' + Trim(G.Cells[11, fila]) +
    ''' and ri.estado=1 ' + 'and ri.id_articulo is not null ' + 'UNION ' +
    'SELECT ' + 'subreceta.NOMBRE, ' + 'a.id_articulo as ID, ' + 'a.nombre, ' +
    '((sri.cantidad * ri.cantidad) * ' + cantidad + ') as cantidad, ' +
    'sri.unidad, ' +
    'CAST(ROUND(subreceta.porciones,2) AS VARCHAR) as porciones ' + 'FROM ' +
    'articulo a ' +
    'LEFT OUTER JOIN subreceta_ingrediente sri ON (a.id_articulo = sri.id_articulo) '
    + 'INNER JOIN subreceta ON (sri.ID_SUBRECETA = subreceta.ID_SUBRECETA), ' +
    'receta_ingrediente ri ' + 'WHERE ' + '(ri.id_receta = ''' +
    Trim(G.Cells[11, fila]) + ''') AND ' +
    '(ri.id_subreceta = sri.id_subreceta) ';

  PQueryADO(ModuloBD.qSS_QStockRecetas, sql, 'o',
    'Consulta recetas y subrecetas');

end;

procedure TfrmProduccionArticulos.dias_elabKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not(Key in ['0' .. '9', #8, #13]) then
  begin
    Key := #0;
    beep;
  end;
end;

Procedure TfrmProduccionArticulos.RecalculaArtGenerico(Id_Art_Hijo: string;
  Id_Art_Padre: string);
var
  s, Cant_a_Transferir, id_bodega_Tmp, squery, Costo_ArtAnt: string;
  Costo_Art, Saldo_Art, Saldo_en_bodegas, Stock_ArtAnt: string;
  PUnitCompra, en_stock, Nombre_Bodega, Id_Bodega_Compra: string;
  Id_MovArtGenerico: Integer;
  cantunid, costoactual: real;
begin

  FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
  s := 'insert into movart (tipo,fecha,descripcion) values (' + '29,'
    + QuotedStr(DateToStr(fecha_elab.date)) + ',' +
    QuotedStr('Traspaso de A.Hijo Mov.Produc#' + Txt_IDMOV.Text + 'A.Padre ' +
    Id_Art_Padre) + ')';
  PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

  s := 'SELECT SCOPE_IDENTITY() AS ultimo';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');
  Id_MovArtGenerico := ModuloBD.qSS.FieldByName('ultimo').AsInteger;

  s := 'select id_bodega, cantidad from stock_bodega where id_articulo = ' +
    Id_Art_Hijo + ' and cantidad > 0';
  PQueryADO(ModuloBD.qSS, s, 'o', 'buscando bodegas donde este el art. hijo');
  while not ModuloBD.qSS.Eof do
  begin
    Cant_a_Transferir := ModuloBD.qSS.FieldByName('cantidad').AsString;
    id_bodega_Tmp := ModuloBD.qSS.FieldByName('id_bodega').AsString;

    // Nombre Bodega Tmp
    s := 'select nombre from bodega where id_bodega = ' + id_bodega_Tmp;
    PQueryADO(ModuloBD.qSS3, s, 'o', 'Nombre Bodega');
    Nombre_Bodega := ModuloBD.qSS3.FieldByName('nombre').AsString;

    // Calculos Art.Hijo
    // Costo_Articulo
    squery := 'select max(id_mov) as maximo from detmovart where id_articulo=' +
      Id_Art_Hijo;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    If Trim(ModuloBD.qSS3.FieldByName('maximo').AsString) <> '' then
    begin
      squery := 'select CostoUnit from detmovart where id_mov=' +
        Trim(ModuloBD.qSS3.FieldByName('maximo').AsString) +
        ' and id_articulo = ' + Id_Art_Hijo;
      PQueryADO(ModuloBD.qSS3, squery, 'o',
        'Edición Artículo:seleccionando max secuencia');
      if (ModuloBD.qSS3.FieldByName('CostoUnit').AsFloat <> 0) then
        Costo_Art := ModuloBD.qSS3.FieldByName('CostoUnit').AsString
      else
        Costo_Art := '0';
    end
    else
    begin
      Costo_Art := '0';
    end;
    // Saldo_actual en bodega
    Saldo_Art := '0';
    squery := 'select cantidad as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Hijo + ' and id_bodega=' + id_bodega_Tmp;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_Art := ModuloBD.qSS3.FieldByName('saldo').AsString
    else
      Saldo_Art := '0';

    // Saldo total en bodegas
    squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Hijo;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_en_bodegas := ModuloBD.qSS3.FieldByName('saldo').AsString
    else
      Saldo_en_bodegas := '0';

    // variables para DetMovArt
    Stock_ArtAnt := Saldo_Art;
    Saldo_Art := FloatToStr
      ((StrToFloat(Saldo_Art) - StrToFloat(Cant_a_Transferir)));
    Costo_ArtAnt := Costo_Art;
    PUnitCompra := Costo_Art;
    en_stock := FloatToStr(StrToFloat(Saldo_en_bodegas) -
      StrToFloat(Stock_ArtAnt));

    // BY HSB se actualiza costocpp en receta_ingrediente  y receta
    s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo='
      + inttostr(Id_MovArtGenerico);
    ModuloBD.qSS4.sql.Clear;
    ModuloBD.qSS4.sql.Add(s);
    ModuloBD.qSS4.Open;

    ModuloBD.qSS4.First;
    While not ModuloBD.qSS4.Eof do
    begin

      s := 'select RECETAXINV from conversion_unid where id_articulo=' +
        inttostr(Id_MovArtGenerico);
      ModuloBD.qSS2.sql.Clear;
      ModuloBD.qSS2.sql.Add(s);
      ModuloBD.qSS2.Open;

      cantunid := ModuloBD.qSS4.FieldByName('cantidad').AsFloat /
        ModuloBD.qSS2.FieldByName('RECETAXINV').AsFloat;
      costoactual := StrToFloat(Costo_Art) * cantunid;

      ModuloBD.qryexecute.Close;
      ModuloBD.qryexecute.sql.Text := 'update receta_ingrediente set costo=' +
        n2bd(costoactual) + ' where id_articulo=' + inttostr(Id_MovArtGenerico)
        + ' and id_receta=' + inttostr(ModuloBD.qSS4.FieldByName('id_receta')
        .AsInteger);
      ModuloBD.qryexecute.ExecSQL;

      s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='
        + inttostr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
      ModuloBD.qSS2.sql.Clear;
      ModuloBD.qSS2.sql.Add(s);
      ModuloBD.qSS2.Open;

      ModuloBD.qryexecute.Close;
      ModuloBD.qryexecute.sql.Text := 'update receta set costoporcion=' +
        n2bd(ModuloBD.qSS2.FieldByName('elcostoporcion').AsFloat) +
        ' where id_receta=' + inttostr(ModuloBD.qSS4.FieldByName('id_receta')
        .AsInteger);
      ModuloBD.qryexecute.ExecSQL;

      ModuloBD.qSS4.Next;
    end;

    /// ////////////////////////////////////////////
    // Inserto en DetMovArt - Art.Hijo (-)
    squery := 'insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,'
      + 'enstock,id_bodega,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,'
      + 'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino)' +
      ' values (' + inttostr(Id_MovArtGenerico) + ',' + '29,'
    // Transformación de Articulo Generico
      + inttostr(Id_MovArtGenerico) + ',' + Id_Art_Hijo + ',' + PUnitCompra +
      ',' + Cant_a_Transferir + ',' + en_stock + ',' // enstock
      + id_bodega_Tmp + ',' + id_bodega_Tmp + ',' + id_bodega_Tmp + ',' + '-1,'
      + Saldo_Art + ',' + '0,' // DEBE
      + Cant_a_Transferir + ',' // HABER
      + Format('%12.2f', [StrToFloat(Saldo_Art) * StrToFloat(Costo_Art)]) + ','
      + Format('%12.2f', [StrToFloat(Costo_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Stock_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Costo_Art)]) + ',1,"TRANSF.ART.GENERICO","' +
      Nombre_Bodega + '")';
    PQueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');
    // Fin DetMovArt

    // Actualizamos Stock en Stock_bodega del Art.Hijo
    s := 'update stock_bodega set subida_cloud=0, cantidad = ' + Saldo_Art +
      ' where id_articulo = ' + Id_Art_Hijo + ' and id_bodega = ' +
      id_bodega_Tmp;
    PQueryADO(ModuloBD.qSS3, s, 'e',
      'updateando los stock bodega del articulo hijo');

    // -------------------------------------------------------------------------------

    // Calculos Art.Padre
    // updateo los stock bodega del Art.Padre
    s := 'select id_bodega from articulo where id_articulo = ' + Id_Art_Padre;
    PQueryADO(ModuloBD.qSS3, s, 'o', 'buscando bodega compra articulo padre');
    Id_Bodega_Compra := ModuloBD.qSS3.FieldByName('id_bodega').AsString;
    // Bodega compra Art.Padre

    // Nombre Bodega Compra
    s := 'select nombre from bodega where id_bodega = ' + Id_Bodega_Compra;
    PQueryADO(ModuloBD.qSS3, s, 'o', 'Nombre Bodega');
    Nombre_Bodega := ModuloBD.qSS3.FieldByName('nombre').AsString;

    // Costo_Articulo
    squery := 'select max(id_mov) as maximo from detmovart where id_articulo=' +
      Id_Art_Padre;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    If Trim(ModuloBD.qSS3.FieldByName('maximo').AsString) <> '' then
    begin
      squery := 'select CostoUnit from detmovart where id_mov=' +
        Trim(ModuloBD.qSS3.FieldByName('maximo').AsString) +
        ' and id_articulo = ' + Id_Art_Padre;
      PQueryADO(ModuloBD.qSS3, squery, 'o',
        'Edición Artículo:seleccionando max secuencia');
      if (ModuloBD.qSS3.FieldByName('CostoUnit').AsFloat <> 0) then
        Costo_Art := ModuloBD.qSS3.FieldByName('CostoUnit').AsString
      else
        Costo_Art := '0';
    end
    else
    begin
      Costo_Art := '0';
    end;
    // Saldo_actual en bodega
    Saldo_Art := '0';
    squery := 'select cantidad as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Padre + ' and id_bodega=' + Id_Bodega_Compra;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_Art := ModuloBD.qSS3.FieldByName('saldo').AsString
    else
      Saldo_Art := '0';

    // Saldo total en bodegas
    squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Padre;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_en_bodegas := ModuloBD.qSS3.FieldByName('saldo').AsString
    else
      Saldo_en_bodegas := '0';

    // variables para DetMovArt
    Stock_ArtAnt := Saldo_Art;
    Saldo_Art := FloatToStr
      ((StrToFloat(Saldo_Art) + StrToFloat(Cant_a_Transferir)));
    Costo_ArtAnt := Costo_Art;
    PUnitCompra := Costo_Art;
    en_stock := FloatToStr(StrToFloat(Saldo_en_bodegas) +
      StrToFloat(Cant_a_Transferir));

    // Inserto en DetMovArt - Art.Padre (+)
    squery := 'insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,'
      + 'enstock,id_bodega,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,'
      + 'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino)' +
      ' values (' + inttostr(Id_MovArtGenerico) + ',' + '29,'
    // Transformación de Articulo Generico
      + inttostr(Id_MovArtGenerico) + ',' + Id_Art_Padre + ',' + PUnitCompra +
      ',' + Cant_a_Transferir + ',' + en_stock + ',' // enstock
      + Id_Bodega_Compra + ',' + Id_Bodega_Compra + ',' + Id_Bodega_Compra + ','
      + '1,' + Saldo_Art + ',' + Cant_a_Transferir + ',' // DEBE
      + '0,' // HABER
      + Format('%12.2f', [StrToFloat(Saldo_Art) * StrToFloat(Costo_Art)]) + ','
      + Format('%12.2f', [StrToFloat(Costo_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Stock_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Costo_Art)]) + ',1,"TRANSF.ART.GENERICO","' +
      Nombre_Bodega + '")';
    PQueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');
    // Fin DetMovArt

    // Actualizamos los Stock en Art.Padre
    s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad + ' +
      Cant_a_Transferir + ' where id_articulo = ' + Id_Art_Padre +
      ' and id_bodega = ' + Id_Bodega_Compra;
    PQueryADO(ModuloBD.qSS3, s, 'e', 'actualizando bodega compra Art.Padre');

    ModuloBD.qSS.Next;
  end;
  // ----
end;

procedure TfrmProduccionArticulos.btnProcesarClick(Sender: TObject);
var

  i, j, maximo, id_articulo, id_mov, Id_Produccion, id_articuloProduccion, fila,
  id_turno : integer;

  sql, s, Id_Receta, descr, id_bodega, aux5, aux6, articulos_producidos, id_operador,
  BodegaMerma, tipomerma, IdArtPadre, procesolinea, nombrest, unidst, nombre,
  sporcentaje_rendimiento, cantidad_prod, srecetas, cantidad_producida : string;

  CantidadQueFalta, aux2, aux3, conversion, cantidad, xpreciounit, impx, precio,
  costo_receta, costo_anterior, sqlOK, rendimiento, Porcionamiento, dif, stock_merma,
  cantunid, costoactual : real;

begin

   s := 'select cierre_iniciado from conf_sistema';

   ModuloBD.qSS6.Close;
   ModuloBD.qSS6.sql.Clear;
   ModuloBD.qSS6.sql.Add(s);
   ModuloBD.qSS6.Open;

   if ModuloBD.qSS6.FieldByName('cierre_iniciado').AsInteger = 1 then begin

      Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
      UFrmAlertaInvPausado.ShowModal;
      UFrmAlertaInvPausado.Destroy;
      Exit;

   end;

   G.row := G.RowCount - 1;

   if   G.Cells[1, G.row] = ''
   then G.RowCount := G.RowCount - 1;

   for j := 1 to G.RowCount - 1 do

   for i := 1 to 12 do begin

      if (i = 7) then

      if (StrToFloat(G.Cells[7, j]) = 0) then begin

         showmessage('La cantidad debe ser mayor que cero');

         Exit;

      end;

      if G.Cells[i, j] = '' then

      if Trim(G.Cells[1, j]) <> '' then begin

         showmessage('¡Falta ' + G.Cells[i, 0] + ' en la fila ' + inttostr(j) + '!');

         G.row := j;
         G.col := i;
         G.SetFocus;

         Exit;

      end;

   end;

   ConsultaSQL;

   if ModuloBD.qSS_QStockRecetas.RecordCount = 0 then begin

      Application.MessageBox('¡No existen recetas!', 'Error', MB_ICONERROR);

      Exit;

   end;

   Application.CreateForm(TfrmVerReceta, frmVerReceta);

   for i := 0 to G.RowCount - 1 do begin

      if Trim(G.Cells[0, i]) <> '' then

      for fila := i + 1 to G.RowCount - 1 do begin

         if Trim(G.Cells[0, fila]) <> '' then

         if (strtoint(G.Cells[0, i]) = strtoint(G.Cells[0, fila])) then begin

            showmessage('Se ha encontrado un error. Existe un articulo que tiene'
                       +chr(13)
                       +'DOBLE entrada en el detalle de la Guia (' + G.Cells[1, i] + ')'
                       +chr(13)
                       +'Favor corriga el problema.');

            Exit;

         end;

      end;

   end;


   ModuloBD.bd_sqlserver.BeginTrans;

   try

      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
      FormatSettings.DateSeparator   := '-';

      if   chk_estadoprod.Checked = False
      then DIFERENCIA_MERMA := True
      else DIFERENCIA_MERMA := False;

      StatusBar1.SimpleText := 'PROCESANDO LA PRODUCCION... ESPERE UNOS MINUTOS';
      btnProcesar.Enabled   := False;
      articulos_producidos  := '';

      id_bodega := inttostr(cbxBodegas.KeyValue);

      s := 'select id_bodega from bodega where merma = 1';

      if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando bodega de mermas'))
      then Exit;

      if   ModuloBD.qSS.RecordCount > 0
      then BodegaMerma := ModuloBD.qSS.FieldByName('id_bodega').AsString
      else BodegaMerma := '0';

      s := 'select id_operador from operador where login = ''' + MainForm.login + '''';

      if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Ingresando transferencia'))
      then Exit;

      id_operador := ModuloBD.qSS.FieldByName('id_operador').AsString;

      if chk_estadoprod.Checked then begin

         if Txt_EstadoProd.Text = 'NUEVA' then begin

            s := 'insert into produccion (id_bodega, fecha, estado, ID_OPERADOR, HORA) values ('
               + id_bodega + ','
               + QuotedStr(Fechabd(fecha_elab.date)) + ', 0,'
               + id_operador + ','
               + QuotedStr(FormatDateTime('HH:nn', time)) + ')';

            //LogProduccion(s, 'Proceso: Inserta en Produccion');

            if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Grabando en Produccion'))
            then Exit;

            s := 'SELECT SCOPE_IDENTITY() AS ultimo';

            if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
            then Exit;

            Id_Produccion := ModuloBD.qSS.FieldByName('ultimo').AsInteger;

            for j := 1 to G.RowCount - 1 do begin

               G.row := j;

               ConsultaSQL;

               LlenaGrid(frmVerReceta.G, ModuloBD.qSS_QStockRecetas, [80, 60, 150, 60, 60, -1], []);

               cantUsuario           := StrToFloat(G.Cells[7, j]);
               id_articuloProduccion := strtoint(G.Cells[1, j]);

               sql := 'SELECT id_receta FROM articulo WHERE id_articulo='+inttostr(id_articuloProduccion);

               if   not(PQueryADO(Q, sql, 'o', 'Consulta ultimo precio'))
               then Exit;

               Id_Receta    := Q.FieldByName('id_receta').AsString;
               costo_receta := 0;

               for i := 1 to frmVerReceta.G.RowCount - 1 do begin

                  if   Trim(frmVerReceta.G.Cells[5, i]) <> ''
                  then Porcionamiento := StrToFloat(frmVerReceta.G.Cells[5, i])
                  else Porcionamiento := 1;

                  sql := ' SELECT recetaxinv, invxcompra FROM conversion_unid WHERE id_articulo='+frmVerReceta.G.Cells[1, i];

                  if   not(PQueryADO(QConversion, sql, 'o', ''))
                  then Exit;

                  conversion  := QConversion.FieldByName('recetaxinv').AsFloat;
                  conv_compra := QConversion.FieldByName('invxcompra').AsFloat;
                  id_articulo := strtoint(frmVerReceta.G.Cells[1, i]);
                  cantidad    := StrToFloat(frmVerReceta.G.Cells[3, i]) / Porcionamiento;
                  aux6        := cbxBodegas.Text;

                  if   conversion = 0
                  then conversion := 1;

                  s := 'insert into detalle_produccion (id_produccion, id_articulo, cantidad, id_receta, movimiento,'
                      +'id_articuloproducido) values ('
                      +inttostr(Id_Produccion) + ','
                      +inttostr(id_articulo) + ','
                      +Format('%12.3f', [(cantUsuario * cantidad) / conversion]) + ','
                      +Id_Receta + ','
                      +'-1,'
                      +inttostr(id_articuloProduccion)+')';

                  //LogProduccion(s, 'Proceso: Inserta en Detalle_Produccion');

                  if   not(PQueryADO(Q, s, 'e', 'Ingresando Detalle_Produccion'))
                  then Exit;

               end;

               articulos_producidos := articulos_producidos + Trim(G.Cells[1, j]) + ', ';
               id_articulo          := strtoint(G.Cells[1, j]);
               cantUsuario          := StrToFloat(G.Cells[7, j]);
               CantRealProduccion   := StrToFloat(G.Cells[12, j]);

               sql := 'SELECT conversion_unid.RECETAXINV as CALC FROM conversion_unid WHERE (conversion_unid.ID_ARTICULO='+QuotedStr(inttostr(id_articulo))+')';

               if   not(PQueryADO(QConversion, sql, 'o', 'Consulta Conversion'))
               then Exit;

               conversion := QConversion.FieldByName('CALC').AsFloat;
               cantidad   := StrToFloat(G.Cells[7, j]);

               sporcentaje_rendimiento := FloatToStr(strtofloatdef(G.Cells[13, j], 0));

               s := 'insert into detalle_produccion (id_produccion, id_articulo, cantidad, id_receta, movimiento,'
                   +'rendimiento, porcentaje_rendimiento) values ('
                   +inttostr(Id_Produccion) + ','
                   +inttostr(id_articulo) + ','
                   +Format('%12.3f', [cantUsuario]) + ','
                   +Id_Receta + ','
                   +'1,'
                   +Format('%12.3f', [CantRealProduccion]) + ','
                   +sporcentaje_rendimiento+')';

               //LogProduccion(s, 'Proceso: Inserta en Detalle_Produccion');

               if   not(PQueryADO(Q, s, 'e', 'Ingresando Detalle_Produccion'))
               then Exit;

            end;

         end;

      end
      else begin

         // aca se debe grabar los campos id_comision y centralizado. 06/09/2024

         if Txt_EstadoProd.Text = 'NUEVA' then begin

            FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

            s := 'insert into movart (tipo, fecha, descripcion, borigen, bdestino, id_comision, centralizado) values ('
                +inttostr(TMA_PRODUCCION) + ','
                +QuotedStr(DateToStr(fecha_elab.date)) + ','
                +QuotedStr('PRODUCCION ARTICULOS ELABORADOS') + ','
                +QuotedStr(cbxBodegas.Text) + ','
                +QuotedStr(cbxBodegas.Text) + ','
                +''''+ID_COMISION_CENTRALIZADO+''','
                +'1)';

            if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt'))
            then Exit;

            s := 'SELECT SCOPE_IDENTITY() AS ultimo';

            if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt'))
            then Exit;

            id_mov         := ModuloBD.qSS.FieldByName('ultimo').AsInteger;
            Txt_IDMOV.Text := inttostr(id_mov);

            s := 'insert into produccion (id_mov, id_bodega, fecha, estado, ID_OPERADOR, HORA, id_comision, centralizado) values ('
                +Txt_IDMOV.Text + ','
                +id_bodega + ','
                +QuotedStr(DateToStr(fecha_elab.date))
                +',1,'
                +id_operador + ','
                +QuotedStr(FormatDateTime('HH:nn', time))+','
                +''''+ID_COMISION_CENTRALIZADO+''', 1)';

            if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Grabando en Produccion'))
            then Exit;

            s := 'SELECT SCOPE_IDENTITY() AS ultimo';

            if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
            then Exit;

            Id_Produccion := ModuloBD.qSS.FieldByName('ultimo').AsInteger;

            for j := 1 to G.RowCount - 1 do begin

               G.row := j;

               ConsultaSQL;

               LlenaGrid(frmVerReceta.G,
                         ModuloBD.qSS_QStockRecetas,
                         [80, 60, 150, 60, 60, -1], []
                        );

               cantUsuario           := StrToFloat(G.Cells[7, j]);
               CantRealProduccion    := StrToFloat(G.Cells[12, j]);
               id_articuloProduccion := strtoint(G.Cells[1, j]);

               srecetas := 'select re.id_receta, re.stock, ri.id_articulo '
                          +'from receta re,receta_ingrediente ri '
                          +'where re.stock=1 and ri.id_articulo='+inttostr(id_articuloProduccion)
                          +' and ri.ID_RECETA=re.ID_RECETA';
               Q.Close;
               Q.sql.Clear;
               Q.sql.Add(srecetas);
               Q.Open;

               if not Q.Eof then begin

                 procesolinea       := 'genero_stock';
                 cantidad_producida := G.Cells[12, j];

               end
               else procesolinea := '';

               if   CantRealProduccion > cantUsuario
               then CantRealProduccion := cantUsuario;

               sql := 'SELECT id_receta FROM articulo WHERE id_articulo='+inttostr(id_articuloProduccion);

               if   not(PQueryADO(Q, sql, 'o', 'Consulta ultimo precio'))
               then Exit;

               Id_Receta    := Q.FieldByName('id_receta').AsString;
               costo_receta := 0;

               for i := 1 to frmVerReceta.G.RowCount - 1 do begin

                  if   Trim(frmVerReceta.G.Cells[5, i]) <> ''
                  then Porcionamiento := StrToFloat(frmVerReceta.G.Cells[5, i])
                  else Porcionamiento := 1;

                  sql := 'SELECT recetaxinv, invxcompra FROM conversion_unid WHERE id_articulo='+QuotedStr(Trim(frmVerReceta.G.Cells[1, i]));

                  if   not(PQueryADO(QConversion, sql, 'o', 'Consulta Conversion'))
                  then Exit;

                  conversion  := QConversion.FieldByName('recetaxinv').AsFloat;
                  conv_compra := QConversion.FieldByName('invxcompra').AsFloat;
                  id_articulo := strtoint(frmVerReceta.G.Cells[1, i]);
                  cantidad    := StrToFloat(frmVerReceta.G.Cells[3, i]) / Porcionamiento;

                  sql := 'SELECT ultprecio,precio FROM articulo WHERE id_articulo='+QuotedStr(inttostr(id_articulo));

                  if   not(PQueryADO(Q, sql, 'o', 'Consulta ultimo precio'))
                  then Exit;

                  precio := Q.FieldByName('ultprecio').AsFloat;
                  ucosto := Q.FieldByName('precio').AsFloat;

                  s := 'select sum(cantidad) as lasuma from stock_bodega WHERE id_articulo='+QuotedStr(inttostr(id_articulo))
                      +' and id_bodega=' + QuotedStr(id_bodega);

                  if   not(PQueryADO(Q, s, 'o', 'Ingresando'))
                  then Exit;

                  aux2 := Q.FieldByName('lasuma').AsFloat;

                  s := 'select sum(cantidad) as lasuma from stock_bodega WHERE id_articulo='+QuotedStr(inttostr(id_articulo))
                      +' and id_bodega <> ' + BodegaMerma;

                  if   not(PQueryADO(Q, s, 'o', 'Ingresando'))
                  then Exit;

                  aux3 := Q.FieldByName('lasuma').AsFloat;

                  s := 'select id_centroingreso from cingreso_bodega WHERE id_articulo='+QuotedStr(inttostr(id_articulo))
                      +' and id_bodega=' + QuotedStr(id_bodega);

                  if   not(PQueryADO(Q, s, 'o', 'Ingresando guia sin orden'))
                  then Exit;

                  if   (Q.FieldByName('id_centroingreso').AsString <> '')
                  then aux5 := Q.FieldByName('id_centroingreso').AsString
                  else aux5 := '1';

                  aux6 := cbxBodegas.Text;

                  if   conversion = 0
                  then conversion := 1;

                  xpreciounit := ucosto;

                  ModuloBD.qSS3.Close;
                  ModuloBD.qSS3.sql.Text := 'select impuesto2 from articulo where id_articulo='+inttostr(id_articulo);
                  ModuloBD.qSS3.Open;

                  if (ModuloBD.qSS3.FieldByName('impuesto2').AsFloat <> 0) and
                     (ModuloBD.qSS3.FieldByName('impuesto2').AsFloat <> NULL) then begin

                     impx        := 1 + (ModuloBD.qSS3.FieldByName('impuesto2').AsFloat / 100);
                     xpreciounit := ucosto / impx;

                  end;

                  s := 'insert into detalle_produccion (id_produccion, id_articulo, cantidad, id_receta, movimiento,'
                      +'id_articuloproducido, costo, saldo, stock, id_comision, centralizado) values ('
                      +inttostr(Id_Produccion) + ','
                      +inttostr(id_articulo) + ','
                      +Format('%12.3f', [(CantRealProduccion * cantidad) / conversion]) + ','
                      +Id_Receta + ','
                      +'-1,'
                      +inttostr(id_articuloProduccion) + ','
                      +Format('%12.5f', [ucosto]) + ','
                      +Format('%12.5f', [aux2 - ((CantRealProduccion * cantidad) / conversion)]) + ','
                      +Format('%12.5f', [aux3 - ((CantRealProduccion * cantidad) / conversion)]) + ','
                      +''''+ID_COMISION_CENTRALIZADO+''', 1)';

                  //LogProduccion(s, 'Proceso: Inserta en Detalle_Produccion');

                  if   not(PQueryADO(Q, s, 'e', 'Ingresando Detalle_Produccion'))
                  then Exit;

                  s := 'insert into detmovart (ID_mov, id_tipo, nmov, ID_articulo, PrecioUnit, Cant, enStock, ID_bodOrigen,'
                      +'ID_bodDestino, Mov, saldo, debe, haber, Total, CostoUnitAnt, StockAnt, id_bodega, costounit,'
                      +'id_centroingreso, borigen, bdestino, id_art_producido, id_comision, centralizado) values ('
                      + QuotedStr(inttostr(id_mov)) + ','
                      + inttostr(TMA_PRODUCCION) + ','
                      + QuotedStr(inttostr(id_mov)) + ','
                      + QuotedStr(inttostr(id_articulo)) + ','
                      + QuotedStr(Format('%12.5f', [xpreciounit])) + ','
                      + QuotedStr(Format('%12.5f', [(CantRealProduccion * cantidad) / conversion])) + ','
                      + QuotedStr(Format('%12.5f', [aux3 - ((CantRealProduccion * cantidad) / conversion)])) + ','
                      + id_bodega + ','
                      + id_bodega + ','
                      + '-1,'
                      + QuotedStr(Format('%12.5f', [aux2 - ((CantRealProduccion * cantidad) / conversion)])) + ','
                      + '0,'
                      + QuotedStr(Format('%12.5f', [(CantRealProduccion * cantidad) / conversion])) + ','
                      + QuotedStr(Format('%12.5f', [((CantRealProduccion * cantidad) / conversion) * ucosto])) + ','
                      + QuotedStr(Format('%12.5f', [precio / conv_compra])) + ','
                      + QuotedStr(Format('%12.5f', [aux3])) + ','
                      + QuotedStr(id_bodega) + ','
                      + QuotedStr(Format('%12.5f', [ucosto])) + ','
                      + QuotedStr(aux5) + ','
                      + QuotedStr('REBJ.PRODUCCION') + ','
                      + QuotedStr(cbxBodegas.Text) + ','
                      + QuotedStr(inttostr(id_articuloProduccion)) + ','
                      + '''' + ID_COMISION_CENTRALIZADO + ''','
                      + '1)';

                  if   not(PQueryADO(Q, s, 'e', 'Ingresando Detalle_Produccion'))
                  then Exit;

                  AgregaAStockBodegaXbodega(inttostr(id_articulo),
                                            ((CantRealProduccion * cantidad) / conversion) * -1,
                                            id_bodega
                                           );

               end;

               srecetas := 'select re.id_receta,re.stock,ri.id_articulo from receta re,receta_ingrediente ri where re.stock=1 and ri.id_articulo='
                           +inttostr(id_articuloProduccion) + ' and ri.ID_RECETA=re.ID_RECETA ';
               Q.Close;
               Q.sql.Clear;
               Q.sql.Add(srecetas);
               Q.Open;

               if not Q.Eof then begin

                  procesolinea       := 'genero_stock';
                  cantidad_producida := G.Cells[12, j];

               end
               else procesolinea := '';


               articulos_producidos := articulos_producidos + Trim(G.Cells[1, j]) + ', ';
               id_articulo          := strtoint(G.Cells[1, j]);
               cantUsuario          := StrToFloat(G.Cells[7, j]);
               CantRealProduccion   := StrToFloat(G.Cells[12, j]);

               sql := 'SELECT conversion_unid.RECETAXINV as CALC FROM conversion_unid WHERE conversion_unid.ID_ARTICULO='+QuotedStr(inttostr(id_articulo));

               if   not(PQueryADO(QConversion, sql, 'o', 'Consulta Conversion'))
               then Exit;

               conversion := QConversion.FieldByName('CALC').AsFloat;
               cantidad   := StrToFloat(G.Cells[12, j]);

               sql := 'SELECT precio, id_receta FROM articulo WHERE id_articulo='+QuotedStr(inttostr(id_articulo));

               if   not(PQueryADO(Q, sql, 'o', 'Consulta ultimo precio'))
               then Exit;

               ActualizarCostoReceta(Q.FieldByName('id_receta').AsString);

               costo_anterior := Q.FieldByName('precio').AsFloat;

               sql := 'select sum(r.costo) as costo from receta_ingrediente r, articulo a '
                     +'where r.id_receta=a.id_receta and a.id_articulo='+inttostr(id_articulo)
                     +' and r.id_receta='+QuotedStr(Q.FieldByName('id_receta').AsString);

               if   not(PQueryADO(QConversion, sql, 'o', 'Consulta Conversion'))
               then Exit;

               if   (not QConversion.Eof) and (Trim(QConversion.FieldByName('costo').AsString) <> '')
               then costo_receta := QConversion.FieldByName('costo').AsFloat;

               sql := 'select ultprecio from articulo where id_articulo='+QuotedStr(inttostr(id_articulo));

               if   not(PQueryADO(ModuloBD.qSS, sql, 'o', 'Consulta ultprecio'))
               then Exit;

               precio := ModuloBD.qSS.FieldByName('ultprecio').AsFloat;

               sql := 'UPDATE articulo set subida_cloud=0, ultprecio='+QuotedStr(Format('%12.2f', [costo_receta]))
                     +' WHERE id_articulo='+inttostr(id_articulo);

               if   not(PQueryADO(Q, sql, 'e', 'Consulta ultimo precio'))
               then Exit;

               s := 'select sum(cantidad) as lasuma from stock_bodega WHERE id_articulo='+QuotedStr(inttostr(id_articulo))
                   +' and id_bodega=' + QuotedStr(id_bodega);

               if   not(PQueryADO(Q, s, 'o', 'Ingresando'))
               then Exit;

               aux2 := Q.FieldByName('lasuma').AsFloat;

               s := 'select sum(cantidad) as lasuma from stock_bodega WHERE id_articulo='+QuotedStr(inttostr(id_articulo))
                   +' and id_bodega <> ' + BodegaMerma;

               if   not(PQueryADO(Q, s, 'o', 'Ingresando'))
               then Exit;

               aux3 := Q.FieldByName('lasuma').AsFloat;

               s := 'select id_centroingreso from cingreso_bodega WHERE id_articulo='+QuotedStr(inttostr(id_articulo))
                   +' and id_bodega=' + QuotedStr(id_bodega);

               if   not(PQueryADO(Q, s, 'o', 'Ingresando guia sin orden'))
               then Exit;

               if   (Q.FieldByName('id_centroingreso').AsString <> '')
               then aux5 := Q.FieldByName('id_centroingreso').AsString
               else aux5 := '1';

               aux6 := cbxBodegas.Text;

               if   conversion = 0
               then conversion := 1;

               sql := 'select invxcompra from conversion_unid where id_articulo=' + QuotedStr(inttostr(id_articulo));

               if   not(PQueryADO(ModuloBD.qSS2, sql, 'o', 'Consulta conversion'))
               then Exit;

               invxcompra   := ModuloBD.qSS2.FieldByName('invxcompra').AsFloat;
               precio       := precio / invxcompra;
               costo_receta := costo_receta / invxcompra;

               if MANTIENE_PRECIO_CPP then begin

                  if   aux3 <= 0
                  then cpp_produccion := costo_receta
                  else cpp_produccion := ((costo_anterior * aux3) + (costo_receta * CantRealProduccion)) / (aux3 + CantRealProduccion)

               end
               else begin

                  if   (aux3 + cantUsuario) = 0
                  then cpp_produccion := costo_receta
                  else cpp_produccion := ((costo_anterior * aux3) + (costo_receta * CantRealProduccion)) / (aux3 + CantRealProduccion);

               end;

               sql := 'UPDATE articulo set subida_cloud=0, precio='+QuotedStr(Format('%12.2f', [cpp_produccion]))
                     +' WHERE id_articulo=' + QuotedStr(inttostr(id_articulo));

               if   not(PQueryADO(Q, sql, 'e', 'Consulta ultimo precio'))
               then Exit;

               if   G.Cells[13, j] = ''
               then G.Cells[13, j] := '100';

               s := 'insert into detalle_produccion (id_produccion, id_articulo, cantidad, id_receta, movimiento,'
                   +'rendimiento, porcentaje_rendimiento, costo, saldo, stock, id_comision, centralizado) values ('
                   + inttostr(Id_Produccion) + ','
                   + inttostr(id_articulo) + ','
                   + Format('%12.3f', [cantUsuario]) + ','
                   + Id_Receta + ','
                   + '1,'
                   + Format('%12.3f', [CantRealProduccion]) + ','
                   + G.Cells[13, j] + ','
                   + Format('%12.5f', [cpp_produccion]) + ','
                   + Format('%12.5f', [aux2 + CantRealProduccion]) + ','
                   + Format('%12.5f', [aux3 + CantRealProduccion]) + ','
                   + ''''+ID_COMISION_CENTRALIZADO+''', 1)';

               LogProduccion(s, 'Proceso: Inserta en Detalle_Produccion');

               if   not(PQueryADO(Q, s, 'e', 'Ingresando Detalle_Produccion'))
               then Exit;

               s := 'insert into detmovart (ID_mov, id_tipo, nmov, ID_articulo, PrecioUnit, Cant, enStock, ID_bodOrigen,'
                   +'ID_bodDestino, Mov, saldo, debe, haber, Total, CostoUnitAnt, StockAnt, id_bodega, costounit,'
                   +'id_centroingreso, borigen, bdestino, id_comision, centralizado) values ('
                   + inttostr(id_mov) + ','
                   + inttostr(TMA_PRODUCCION) + ','
                   + inttostr(id_mov) + ','
                   + inttostr(id_articulo) + ','
                   + Format('%12.5f', [costo_receta]) + ','
                   + Format('%12.5f', [CantRealProduccion]) + ','
                   + Format('%12.5f', [aux3 + CantRealProduccion]) + ','
                   + id_bodega + ','
                   + id_bodega + ','
                   + '1,'
                   + Format('%12.5f', [aux2 + CantRealProduccion]) + ','
                   + Format('%12.5f', [CantRealProduccion]) + ','
                   + '0,'
                   + Format('%12.5f', [CantRealProduccion * costo_receta]) + ','
                   + Format('%12.5f', [costo_anterior]) + ','
                   + Format('%12.5f', [aux3]) + ','
                   + id_bodega + ','
                   + Format('%12.5f', [cpp_produccion]) + ','
                   + aux5 + ','
                   + QuotedStr('PRODUCCION') + ','
                   + QuotedStr(cbxBodegas.Text) + ','
                   + '''' + ID_COMISION_CENTRALIZADO + ''','
                   + '1)';

               if   not(PQueryADO(Q, s, 'e', 'Ingresando '))
               then Exit;

               AgregaAStockBodegaXbodega(inttostr(id_articulo),
                                         CantRealProduccion,
                                         id_bodega
                                        );

               s := 'select id_artpadre from articulo where id_articulo='+inttostr(id_articulo);

               if   not(PQueryADO(Q, s, 'o', 'Buscando Art.Padre del Elaborado'))
               then Exit;

               IdArtPadre := Q.FieldByName('id_artpadre').AsString;

               if   IdArtPadre <> ''
               then RecalculaArtGenerico(inttostr(id_articulo), IdArtPadre);

            end;

         end
         else begin

            FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

            s := 'insert into movart (tipo, fecha, descripcion, borigen, bdestino, id_comision, centralizado) values ('
                + inttostr(TMA_PRODUCCION) + ','
                + QuotedStr(DateToStr(fecha_elab.date)) + ','
                + QuotedStr('PRODUCCION ARTICULOS ELABORADOS') + ','
                + QuotedStr(cbxBodegas.Text) + ','
                + QuotedStr(cbxBodegas.Text) + ','
                + ''''+ID_COMISION_CENTRALIZADO+''','
                + '1)';

            if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt'))
            then Exit;

            s := 'SELECT SCOPE_IDENTITY() AS ultimo';

            if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt'))
            then Exit;

            id_mov         := ModuloBD.qSS.FieldByName('ultimo').AsInteger;
            Txt_IDMOV.Text := inttostr(id_mov);

            ModuloBD.qSS_Query1.Close;

            s := 'update folio_inventario set ID_MOV='+inttostr(id_mov)
                +' where ID_DOCUMENTO='+inttostr(idproduccion)+' and id_tipo_registro=21';

            ModuloBD.qSS_Query1.sql.Text := s;
            ModuloBD.qSS_Query1.ExecSQL;

            id_bodega := inttostr(cbxBodegas.KeyValue);

            // agregar id_comision y centralizado. 06/09/2024
            s := 'update produccion set id_mov='+Txt_IDMOV.Text+',ID_OPERADOR='+id_operador
                +',HORA='+QuotedStr(FormatDateTime('HH:nn', time))
                +',estado=1,'
                +'id_comision='''+ID_COMISION_CENTRALIZADO+''','
                +'centralizado=1 '
                +'where id_produccion='+Txt_IdProduccion.Text;

            if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Grabando en Produccion'))
            then Exit;

            s := 'delete from detalle_produccion where id_produccion='+Txt_IdProduccion.Text;

            if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Grabando en Produccion'))
            then Exit;

            for j := 1 to G.RowCount - 1 do begin

               G.row := j;

               ConsultaSQL;

               LlenaGrid(frmVerReceta.G,
                         ModuloBD.qSS_QStockRecetas,
                         [80, 60, 150, 60, 60, -1], []
                        );

               cantUsuario           := StrToFloat(G.Cells[7, j]);
               CantRealProduccion    := StrToFloat(G.Cells[12, j]);
               id_articuloProduccion := strtoint(G.Cells[1, j]);
               nombre                 := G.Cells[2, j];

               if   CantRealProduccion > cantUsuario
               then CantRealProduccion := cantUsuario;

               sql := 'SELECT id_receta FROM articulo WHERE id_articulo='+inttostr(id_articuloProduccion);

               if   not(PQueryADO(Q, sql, 'o', 'Consulta ultimo precio'))
               then Exit;

               Id_Receta    := Q.FieldByName('id_receta').AsString;
               costo_receta := 0;

               for i := 1 to frmVerReceta.G.RowCount - 1 do begin

                  if   Trim(frmVerReceta.G.Cells[5, i]) <> ''
                  then Porcionamiento := StrToFloat(frmVerReceta.G.Cells[5, i])
                  else Porcionamiento := 1;

                  sql := 'SELECT recetaxinv, invxcompra FROM conversion_unid WHERE id_articulo='+QuotedStr(Trim(frmVerReceta.G.Cells[1, i]));

                  if   not(PQueryADO(QConversion, sql, 'o', 'Consulta Conversion'))
                  then Exit;

                  conversion  := QConversion.FieldByName('recetaxinv').AsFloat;
                  conv_compra := QConversion.FieldByName('invxcompra').AsFloat;
                  id_articulo := strtoint(frmVerReceta.G.Cells[1, i]);
                  cantidad    := StrToFloat(frmVerReceta.G.Cells[3, i]) / Porcionamiento;

                  sql := 'SELECT ultprecio,precio FROM articulo WHERE id_articulo='+inttostr(id_articulo);

                  if   not(PQueryADO(Q, sql, 'o', 'Consulta ultimo precio'))
                  then Exit;

                  precio := Q.FieldByName('ultprecio').AsFloat;
                  ucosto := Q.FieldByName('precio').AsFloat;

                  s := 'select sum(cantidad) as lasuma from stock_bodega WHERE id_articulo='+inttostr(id_articulo)
                      +' and id_bodega='+QuotedStr(id_bodega);

                  if   not(PQueryADO(Q, s, 'o', 'Ingresando'))
                  then Exit;

                  aux2 := Q.FieldByName('lasuma').AsFloat;

                  s := 'select sum(cantidad) as lasuma from stock_bodega WHERE id_articulo='+inttostr(id_articulo)
                      +' and id_bodega <> '+BodegaMerma;

                  if   not(PQueryADO(Q, s, 'o', 'Ingresando'))
                  then Exit;

                  aux3 := Q.FieldByName('lasuma').AsFloat;

                  s := 'select id_centroingreso from cingreso_bodega WHERE id_articulo='+inttostr(id_articulo)
                      +' and id_bodega='+QuotedStr(id_bodega);

                  if   not(PQueryADO(Q, s, 'o', 'Ingresando guia sin orden'))
                  then Exit;

                  if   (Q.FieldByName('id_centroingreso').AsString <> '')
                  then aux5 := Q.FieldByName('id_centroingreso').AsString
                  else aux5 := '1';

                  aux6 := cbxBodegas.Text;

                  if   conversion = 0
                  then conversion := 1;

                  s := 'insert into detalle_produccion (id_produccion, id_articulo, cantidad, id_receta, movimiento,'
                      +'id_articuloproducido, costo, saldo, stock, id_comision, centralizado) values ('
                      + Txt_IdProduccion.Text + ','
                      + inttostr(id_articulo) + ','
                      + Format('%12.3f', [(CantRealProduccion * cantidad) / conversion]) + ','
                      + Id_Receta + ','
                      + '-1,'
                      + inttostr(id_articuloProduccion) + ','
                      + Format('%12.5f', [ucosto]) + ','
                      + Format('%12.5f', [aux2 - ((CantRealProduccion * cantidad) / conversion)]) + ','
                      + Format('%12.5f', [aux3 - ((CantRealProduccion * cantidad) / conversion)]) + ','
                      + ''''+ID_COMISION_CENTRALIZADO+''', 1)';

                  LogProduccion(s, 'Proceso: Inserta en Detalle_Produccion');

                  if   not(PQueryADO(Q, s, 'e', 'Ingresando Detalle_Produccion'))
                  then Exit;

                  s := 'insert into detmovart (ID_mov, id_tipo, nmov, ID_articulo, PrecioUnit, Cant, enStock, ID_bodOrigen,'
                      +'ID_bodDestino, Mov, saldo, debe, haber, Total, CostoUnitAnt, StockAnt, id_bodega, costounit,'
                      +'id_centroingreso, borigen, bdestino, id_art_producido, id_comision, centralizado) values ('
                      + inttostr(id_mov) + ','
                      + inttostr(TMA_PRODUCCION) + ','
                      + inttostr(id_mov) + ','
                      + inttostr(id_articulo) + ','
                      + QuotedStr(Format('%12.5f', [precio / conv_compra])) + ','
                      + QuotedStr(Format('%12.5f', [(CantRealProduccion * cantidad) / conversion])) + ','
                      + QuotedStr(Format('%12.5f', [aux3 - ((CantRealProduccion * cantidad) / conversion)])) + ','
                      + id_bodega + ','
                      + id_bodega + ','
                      + '-1,'
                      + QuotedStr(Format('%12.5f', [aux2 - ((CantRealProduccion * cantidad) / conversion)])) + ','
                      + '0,'
                      + QuotedStr(Format('%12.5f', [(CantRealProduccion * cantidad) / conversion])) + ','
                      + QuotedStr(Format('%12.5f', [((CantRealProduccion * cantidad) / conversion) * ucosto])) + ','
                      + QuotedStr(Format('%12.5f', [precio / conv_compra])) + ','
                      + QuotedStr(Format('%12.5f', [aux3])) + ','
                      + QuotedStr(id_bodega) + ','
                      + QuotedStr(Format('%12.5f', [ucosto])) + ','
                      + QuotedStr(aux5) + ','
                      + QuotedStr('REBJ.PRODUCCION') + ','
                      + QuotedStr(cbxBodegas.Text) + ','
                      + inttostr(id_articuloProduccion) + ','
                      + '''' + ID_COMISION_CENTRALIZADO + ''','
                      + '1)';

                  if   not(PQueryADO(Q, s, 'e', 'Ingresando Detalle_Produccion'))
                  then Exit;

                  AgregaAStockBodegaXbodega(inttostr(id_articulo),
                                            ((CantRealProduccion * cantidad) / conversion) * -1,
                                            id_bodega
                                           );

               end;

               articulos_producidos := articulos_producidos + Trim(G.Cells[1, j]) + ', ';
               id_articulo          := strtoint(G.Cells[1, j]);
               cantUsuario          := StrToFloat(G.Cells[7, j]);
               CantRealProduccion   := StrToFloat(G.Cells[12, j]);

               sql := 'SELECT conversion_unid.RECETAXINV as CALC FROM conversion_unid WHERE conversion_unid.ID_ARTICULO='+inttostr(id_articulo);

               if   not(PQueryADO(QConversion, sql, 'o', 'Consulta Conversion'))
               then Exit;

               conversion := QConversion.FieldByName('CALC').AsFloat;
               cantidad   := StrToFloat(G.Cells[7, j]);

               sql := 'SELECT precio, id_receta FROM articulo WHERE id_articulo='+inttostr(id_articulo);

               if   not(PQueryADO(Q, sql, 'o', 'Consulta ultimo precio'))
               then Exit;

               ActualizarCostoReceta(Q.FieldByName('id_receta').AsString);

               costo_anterior := Q.FieldByName('precio').AsFloat;

               sql := 'select sum(r.costo) as costo from receta_ingrediente r, articulo a where r.id_receta=a.id_receta'
                     +' and a.id_articulo='+inttostr(id_articulo)
                     +' and r.id_receta='+QuotedStr(Q.FieldByName('id_receta').AsString);

               if   not(PQueryADO(QConversion, sql, 'o', 'Consulta Conversion'))
               then Exit;

               if   not(QConversion.Eof) and (Trim(QConversion.FieldByName('costo').AsString) <> '')
               then costo_receta := QConversion.FieldByName('costo').AsFloat;

               sql := 'select ultprecio from articulo where id_articulo='+inttostr(id_articulo);

               if   not(PQueryADO(ModuloBD.qSS, sql, 'o', 'Consulta ultprecio'))
               then Exit;

               precio := ModuloBD.qSS.FieldByName('ultprecio').AsFloat;

               sql := 'UPDATE articulo set subida_cloud=0, ultprecio='+QuotedStr(Format('%12.2f', [costo_receta]))
                     +' WHERE id_articulo='+inttostr(id_articulo);

               if   not(PQueryADO(Q, sql, 'e', 'Consulta ultimo precio'))
               then Exit;

               s := 'select sum(cantidad) as lasuma from stock_bodega WHERE id_articulo='+inttostr(id_articulo)
                   +' and id_bodega='+QuotedStr(id_bodega);

               if   not(PQueryADO(Q, s, 'o', 'Ingresando'))
               then Exit;

               aux2 := Q.FieldByName('lasuma').AsFloat;

               s := 'select sum(cantidad) as lasuma from stock_bodega WHERE id_articulo='+inttostr(id_articulo)
                   +' and id_bodega <> ' + BodegaMerma;

               if   not(PQueryADO(Q, s, 'o', 'Ingresando'))
               then Exit;

               aux3 := Q.FieldByName('lasuma').AsFloat;

               s := 'select id_centroingreso from cingreso_bodega WHERE id_articulo='+inttostr(id_articulo)
                   +' and id_bodega=' +  QuotedStr(id_bodega);

               if   not(PQueryADO(Q, s, 'o', 'Ingresando guia sin orden'))
               then Exit;

               if   (Q.FieldByName('id_centroingreso').AsString <> '')
               then aux5 := Q.FieldByName('id_centroingreso').AsString
               else aux5 := '1';

               aux6 := cbxBodegas.Text;

               if   conversion = 0
               then conversion := 1;

               sql := 'select invxcompra from conversion_unid where id_articulo='+inttostr(id_articulo);

               if   not(PQueryADO(ModuloBD.qSS2, sql, 'o', 'Consulta conversion'))
               then Exit;

               invxcompra   := ModuloBD.qSS2.FieldByName('invxcompra').AsFloat;
               precio       := precio / invxcompra;
               costo_receta := costo_receta / invxcompra;

               if MANTIENE_PRECIO_CPP then begin

                  if   aux3 <= 0
                  then cpp_produccion := costo_receta
                  else cpp_produccion := ((costo_anterior * aux3) + (costo_receta * CantRealProduccion)) / (aux3 + CantRealProduccion)

               end
               else begin

                  if   (aux3 + cantUsuario) = 0
                  then cpp_produccion := costo_receta
                  else cpp_produccion := ((costo_anterior * aux3) + (costo_receta * CantRealProduccion)) /  (aux3 + CantRealProduccion);

               end;

               sql := 'UPDATE articulo set subida_cloud=0, precio='+QuotedStr(Format('%12.2f', [cpp_produccion]))
                     +' WHERE id_articulo=' + inttostr(id_articulo);

               if   not(PQueryADO(Q, sql, 'e', 'Consulta ultimo precio'))
               then Exit;

               s := 'insert into detalle_produccion (id_produccion, id_articulo, cantidad, id_receta, movimiento,'
                   +'rendimiento, porcentaje_rendimiento, costo, saldo, stock, id_comision, centralizado) values ('
                   + Txt_IdProduccion.Text + ','
                   + inttostr(id_articulo) + ','
                   + Format('%12.3f', [cantUsuario]) + ','
                   + Id_Receta + ','
                   + '1,'
                   + Format('%12.3f', [CantRealProduccion]) + ','
                   + G.Cells[13, j] + ','
                   + Format('%12.5f', [cpp_produccion]) + ','
                   + Format('%12.5f', [aux2 + CantRealProduccion]) + ','
                   + Format('%12.5f', [aux3 + CantRealProduccion]) + ','
                   + ''''+ID_COMISION_CENTRALIZADO+''', 1)';

               LogProduccion(s, 'Proceso: Inserta en Detalle_Produccion');

               if   not(PQueryADO(Q, s, 'e', 'Ingresando Detalle_Produccion'))
               then Exit;

               srecetas := 'select re.id_receta,re.stock,ri.id_articulo from receta re,receta_ingrediente ri '
                          +'where re.stock=1 and ri.id_articulo=' + inttostr(id_articulo)
                          +' and ri.ID_RECETA=re.ID_RECETA ';
               Q.Close;
               Q.sql.Clear;
               Q.sql.Add(srecetas);
               Q.Open;

               if not Q.Eof then begin

                  procesolinea       := 'genero_stock';
                  cantidad_producida := G.Cells[12, j];

               end
               else procesolinea := '';

               s := 'insert into detmovart (ID_mov, id_tipo, nmov, ID_articulo, PrecioUnit, Cant, enStock, ID_bodOrigen,'
                   +'ID_bodDestino, Mov, saldo, debe, haber, Total, CostoUnitAnt, StockAnt, id_bodega, costounit,'
                   +'id_centroingreso, borigen, bdestino, id_comision, centralizado) values ('
                   + inttostr(id_mov) + ','
                   + inttostr(TMA_PRODUCCION) + ','
                   + inttostr(id_mov) + ','
                   + inttostr(id_articulo) + ','
                   + QuotedStr(Format('%12.5f', [costo_receta])) + ','
                   + QuotedStr(Format('%12.5f', [CantRealProduccion])) + ','
                   + QuotedStr(Format('%12.5f', [aux3 + CantRealProduccion])) + ','
                   + id_bodega + ','
                   + id_bodega + ','
                   + '1,'
                   + QuotedStr(Format('%12.5f', [aux2 + CantRealProduccion])) + ','
                   + QuotedStr(Format('%12.5f', [CantRealProduccion])) + ','
                   + '0,'
                   + QuotedStr(Format('%12.5f', [CantRealProduccion * costo_receta])) + ','
                   + QuotedStr(Format('%12.5f', [costo_anterior])) + ','
                   + QuotedStr(Format('%12.5f', [aux3])) + ','
                   + QuotedStr(id_bodega) + ','
                   + QuotedStr(Format('%12.5f', [cpp_produccion])) + ','
                   + QuotedStr(aux5) + ',' + QuotedStr('PRODUCCION') + ','
                   + QuotedStr(cbxBodegas.Text) + ','
                   + '''' + ID_COMISION_CENTRALIZADO + ''','
                   + '1)';

               if   not(PQueryADO(Q, s, 'e', 'Ingresando '))
               then Exit;

               AgregaAStockBodegaXbodega(inttostr(id_articulo),
                                         CantRealProduccion,
                                         id_bodega
                                        );

               s := 'select id_artpadre from articulo where id_articulo='+inttostr(id_articulo);

               if   not(PQueryADO(Q, s, 'o', 'Buscando Art.Padre del Elaborado'))
               then Exit;

               IdArtPadre := Q.FieldByName('id_artpadre').AsString;

               if   IdArtPadre <> ''
               then RecalculaArtGenerico(inttostr(id_articulo), IdArtPadre);

            end;

         end;

      end;

      frmVerReceta.Destroy;

      s := 'select id_operador from operador where login='+QuotedStr(MainForm.login);

      if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Ingresando transferencia'))
      then Exit;

      id_operador := ModuloBD.qSS.FieldByName('id_operador').AsString;
      id_turno    := FnSelectTurno;

      if inttostr(id_mov) <> '0' then begin

         s := 'INSERT INTO operador_transaccion (ID_OPERADOR, NUMERO_IP, LOGIN, ID_TIPO_REGISTRO, N_REGISTRO,'
             +'FECHA, OBSERVACION, HORA, turno) VALUES ('
             + id_operador + ','
             + QuotedStr(GetLocalIP) + ','
             + QuotedStr(MainForm.login) + ','
             + inttostr(TMA_PRODUCCION) + ','
             + inttostr(id_mov) + ','
             + QuotedStr(Fechabd(date)) + ','
             + QuotedStr('Realizó Producción de articulos '
             + copy(articulos_producidos, 1, 150) + '  //  bodega:' + cbxBodegas.Text) + ','
             + QuotedStr(TimeToStr(time)) + ','
             + inttostr(id_turno)
             + ')';

         if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Ingresando transferencia'))
         then Exit;

      end;

      if DIFERENCIA_MERMA = True then  begin

         s := 'select id_bodega,nombre from bodega where merma=1';

         if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Ingresando transferencia'))
         then Exit;

         id_bodega := ModuloBD.qSS.FieldByName('id_bodega').AsString;

         id_mov := id_mov + 1;

         articulos_producidos := '';

         s := 'select id_bodega,nombre from bodega where merma=1';

         if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Ingresando transferencia'))
         then Exit;

         id_bodega := ModuloBD.qSS.FieldByName('id_bodega').AsString;

         for j := 1 to G.RowCount - 1 do begin

            dif         := StrToFloat(G.Cells[7, j]) - StrToFloat(G.Cells[12, j]);
            id_articulo := strtoint(G.Cells[1, j]);

            if dif > 0 then begin

               dif := StrToFloat(G.Cells[7, j]) - StrToFloat(G.Cells[12, j]);

               FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

               s := 'select id_receta from articulo where id_articulo='+inttostr(id_articulo);
               Q.sql.Clear;
               Q.Close;
               Q.sql.Add(s);
               Q.Open;

               receta_produccion := strtoint(Q.FieldByName('id_receta').AsString);

               s := 'select id_merma from merma where TIPO='+QuotedStr('MERMA X PRODUCCION');
               Q.sql.Clear;
               Q.Close;
               Q.sql.Add(s);
               Q.Open;

               tipomerma := Q.FieldByName('id_merma').AsString;

               s := 'insert into transferencia (fecha, id_borigen, id_bdestino, id_mov, descripcion,'
                   +'id_merma, id_comision, centralizado) values ('
                   + QuotedStr(DateToStr(date)) + ','
                   + inttostr(cbxBodegas.KeyValue) + ','
                   + QuotedStr(id_bodega) + ','
                   + inttostr(id_mov) + ',' + QuotedStr('Merma por produccion')
                   + ', 6,'
                   + ''''+ID_COMISION_CENTRALIZADO+''', 1)';

               if   not(PQueryADO(Q, s, 'e', 'Ingresando Detalle_Produccion'))
               then Exit;

               s := 'SELECT max(id_transferencia) as trans from transferencia';

               Q.sql.Clear;
               Q.Close;
               Q.sql.Add(s);
               Q.Open;

               id_trans := strtoint(Q.FieldByName('trans').AsString);

               s := 'select id_articulo,cantidad,costo from receta_ingrediente where id_receta='+inttostr(receta_produccion);

               Q2.sql.Clear;
               Q2.Close;
               Q2.sql.Add(s);
               Q2.Open;

               while not(Q2.Eof) do begin

                  id_articulo          := strtoint(Q2.FieldByName('id_articulo').AsString);
                  cantidad             := StrToFloat(Q2.FieldByName('cantidad').AsString);
                  cantidad             := cantidad * dif;
                  articulos_producidos := articulos_producidos + '/ ' + inttostr(id_articulo);
                  costo_receta         := StrToFloat(Q2.FieldByName('costo').AsString);

                  s := 'select ri.cantidad as cantidad,ar.nombre as nombre ,ri.unidad as unidad,cu.invxcompra as inv, '
                      +'cu.recetaxinv as receta '
                      +'from receta_ingrediente ri, articulo ar, conversion_unid cu where ar.id_articulo='+inttostr(id_articulo)
                      +' and ri.id_receta='+inttostr(receta_produccion)
                      +' and ri.id_articulo=ar.id_articulo and cu.id_Articulo=ar.id_articulo';

                  Q.sql.Clear;
                  Q.Close;
                  Q.sql.Add(s);
                  Q.Open;

                  nombrest    := Q.FieldByName('nombre').AsString;
                  unidst      := Q.FieldByName('unidad').AsString;
                  conversion  := Q.FieldByName('inv').AsFloat;
                  conv_compra := Q.FieldByName('receta').AsFloat;
                  cantidad    := cantidad / conv_compra;

                  s := 'select cantidad from stock_bodega where id_articulo='+inttostr(id_articulo)
                      +' and id_bodega='+QuotedStr(id_bodega);

                  Q.sql.Clear;
                  Q.Close;
                  Q.sql.Add(s);
                  Q.Open;

                  if Q.Eof = True then begin

                    s := 'insert into stock_bodega (id_articulo, cantidad, id_bodega, stockini, costoini, secuencia, unid, nombre) values ('
                        +inttostr(id_articulo) + ','
                        +QuotedStr(FloatToStr(cantidad)) + ','
                        +QuotedStr(id_bodega) + ','
                        +QuotedStr(FloatToStr(cantidad)) + ','
                        +QuotedStr(FloatToStr(costo_receta)) + ',1,'
                        +QuotedStr(unidst) + ','
                        +QuotedStr(nombrest)
                        + ')';

                    if   not(PQueryADO(Q, s, 'e', 'Ingresando Detalle_Produccion'))
                    then Exit;

                    aux2 := 0;

                  end
                  else aux2 := StrToFloat(Q.FieldByName('cantidad').AsString);

                  s := 'select precio from ARTICULO where id_articulo='+inttostr(id_articulo);

                  Q.sql.Clear;
                  Q.Close;
                  Q.sql.Add(s);
                  Q.Open;

                  costo_anterior := StrToFloat(Q.FieldByName('precio').AsString);

                  s := 'insert into detalle_transferencia (id_articulo, cantidad, unid, id_transferencia,'
                      +'id_comision, centralizado) values ('
                      + inttostr(id_articulo) + ','
                      + QuotedStr(FloatToStr(cantidad)) + ','
                      + QuotedStr(unidst) + ','
                      + QuotedStr(inttostr(id_trans)) + ','
                      + ''''+ID_COMISION_CENTRALIZADO+''', 1)';

                  if   not(PQueryADO(Q, s, 'e', 'Ingresando Detalle_Produccion'))
                  then Exit;

                  s := 'insert into detmovart (ID_mov, id_tipo, nmov, ID_articulo, PrecioUnit, Cant, enStock, ID_bodOrigen,'
                      +'ID_bodDestino,Mov,saldo,debe,haber,Total,CostoUnitAnt,StockAnt,id_bodega,'
                      +'costounit, id_centroingreso, borigen, bdestino, id_comision, centralizado) values ('
                      + inttostr(id_mov) + ','
                      + inttostr(TMA_PRODUCCION) + ','
                      + inttostr(id_mov) + ','
                      + inttostr(id_articulo) + ','
                      + QuotedStr(Format('%12.5f', [costo_anterior])) + ','
                      + QuotedStr(Format('%12.5f', [cantidad])) + ','
                      + QuotedStr(Format('%12.5f', [aux2 + cantidad])) + ','
                      + inttostr(cbxBodegas.KeyValue) + ','
                      + id_bodega + ','
                      + '-1,'
                      + QuotedStr(Format('%12.5f', [cantidad])) + ','
                      + QuotedStr(Format('%12.5f', [0.00])) + ','
                      + QuotedStr(Format('%12.5f', [cantidad])) + ','
                      + QuotedStr(Format('%12.5f', [dif * costo_receta])) + ','
                      + QuotedStr(Format('%12.5f', [costo_anterior])) + ','
                      + QuotedStr(Format('%12.5f', [aux3])) + ','
                      + QuotedStr(id_bodega) + ','
                      + QuotedStr(Format('%12.5f', [costo_anterior])) + ','
                      + QuotedStr(aux5) + ','
                      + QuotedStr(cbxBodegas.Text) + ','
                      + QuotedStr('MERMA PRODUCCION') + ','
                      + '''' + ID_COMISION_CENTRALIZADO + ''','
                      + '1)';

                  if   not(PQueryADO(Q, s, 'e', 'Ingresando '))
                  then Exit;

                  aux2 := aux2 + cantidad;

                  s := 'update stock_bodega set subida_cloud=0, cantidad='+QuotedStr(FloatToStr(aux2))
                      +' where id_articulo='+inttostr(id_articulo)
                      +' and id_bodega='+QuotedStr(id_bodega);

                  if   not(PQueryADO(Q, s, 'e', ''))
                  then Exit;

                  s := 'select cantidad from stock_bodega where id_bodega='+inttostr(cbxBodegas.KeyValue)
                      +' and id_articulo='+inttostr(id_articulo);

                  Q.sql.Clear;
                  Q.Close;
                  Q.sql.Add(s);
                  Q.Open;

                  stock_merma := StrToFloat(Q.FieldByName('cantidad').AsString);
                  stock_merma := stock_merma - cantidad;

                  s := 'insert into detmovart (ID_mov, id_tipo, nmov, ID_articulo, PrecioUnit, Cant, enStock, ID_bodOrigen,'
                      +'ID_bodDestino, Mov, saldo, debe, haber, Total, CostoUnitAnt, StockAnt, id_bodega, costounit,'
                      +'id_centroingreso, borigen, bdestino, id_comision, centralizado) values ('
                      + inttostr(id_mov + 1) + ','
                      + inttostr(TMA_PRODUCCION) + ','
                      + inttostr(id_mov) + ','
                      + inttostr(id_articulo) + ','
                      + QuotedStr(Format('%12.5f', [costo_anterior])) + ','
                      + QuotedStr(Format('%12.5f', [cantidad])) + ','
                      + QuotedStr(Format('%12.5f', [stock_merma])) + ','
                      + inttostr(cbxBodegas.KeyValue) + ','
                      + QuotedStr(id_bodega) + ','
                      + '1,'
                      + QuotedStr(Format('%12.5f', [0.00])) + ','
                      + QuotedStr(Format('%12.5f', [cantidad])) + ','
                      + QuotedStr(Format('%12.5f', [0.00])) + ','
                      + QuotedStr(Format('%12.5f', [dif * costo_receta])) + ','
                      + QuotedStr(Format('%12.5f', [costo_anterior])) + ','
                      + QuotedStr(Format('%12.5f', [aux3])) + ','
                      + QuotedStr(inttostr(cbxBodegas.KeyValue)) + ','
                      + QuotedStr(Format('%12.5f', [costo_anterior])) + ','
                      + QuotedStr(aux5) + ','
                      + QuotedStr(cbxBodegas.Text) + ','
                      + QuotedStr('MERMA') + ','
                      + '''' + ID_COMISION_CENTRALIZADO + ''','
                      + '1)';

                  if   not(PQueryADO(Q, s, 'e', 'Ingresando '))
                  then Exit;

                  s := 'update stock_bodega set subida_cloud=0, cantidad='+QuotedStr(FloatToStr(stock_merma))
                      +' where id_articulo='+inttostr(id_articulo)
                      +' and id_bodega='+inttostr(cbxBodegas.KeyValue);

                  if   not(PQueryADO(Q, s, 'e', 'Ingresando Detalle_Produccion'))
                  then Exit;

                  s := 'insert into movart (tipo, fecha, descripcion, borigen, bdestino, id_comision, centralizado) values ('
                      + inttostr(TMA_PRODUCCION) + ','
                      + QuotedStr(DateToStr(fecha_elab.date)) + ','
                      + QuotedStr('PRODUCCION ARTICULOS ELABORADOS') + ','
                      + QuotedStr(cbxBodegas.Text) + ','
                      + QuotedStr('MERMA') + ','
                      + ''''+ID_COMISION_CENTRALIZADO+''','
                      + '1)';

                  if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt'))
                  then Exit;

                  Q2.Next;

               end;

               FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

               s := 'insert into movart (tipo, fecha, descripcion, borigen, bdestino, id_comision, centralizado) values ('
                   +'17,'
                   + QuotedStr(DateToStr(fecha_elab.date)) + ','
                   + QuotedStr('MERMA PRODUCCION ARTICULOS ELABORADOS') + ','
                   + QuotedStr(cbxBodegas.Text) + ','
                   + QuotedStr('MERMA') + ','
                   + '''' + ID_COMISION_CENTRALIZADO + ''','
                   + '1)';

               if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Ingresando transferencia'))
               then Exit;

               DIFERENCIA_MERMA := False;

               s := 'INSERT INTO operador_transaccion (ID_OPERADOR, NUMERO_IP, LOGIN, ID_TIPO_REGISTRO, N_REGISTRO,'
                   +'FECHA, OBSERVACION, HORA, turno) VALUES ('
                   + id_operador + ','
                   + QuotedStr(GetLocalIP) + ','
                   + QuotedStr(MainForm.login) + ','
                   + QuotedStr('17') + ','
                   + inttostr(id_trans) + ','
                   + QuotedStr(Fechabd(date)) + ','
                   + QuotedStr('Realizó merma de articulos por diferencia //  bodega:' + cbxBodegas.Text) + ','
                   + QuotedStr(TimeToStr(time)) + ','
                   + inttostr(id_turno)
                   + ')';

               if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Ingresando transferencia'))
               then Exit;

            end;

         end;

      end;

      if procesolinea = 'genero_stock' then begin

         cantidad_prod        := cantidad_producida;
         Cantidad_pro.Caption := cantidad_prod;
         nom_producto.Caption := nombre;
         Edit3.Text           := cantidad_prod;
         Panel1.Visible       := True;

      end
      else frmProduccionArticulos.Close;

      for i := 1 to G.RowCount do  begin

         if G.Cells[0, i] <> '' then begin

            s := 'select sum(re.costo) as costo from receta_ingrediente re,articulo ar '
                +'where re.id_receta=ar.id_receta and estado=1 and id_articulo='+G.Cells[0, i];
            Q.sql.Clear;
            Q.Close;
            Q.sql.Add(s);
            Q.Open;

            if Q.FieldByName('costo').AsInteger > 0 then begin

               s := 'update articulo set subida_cloud=0, precio='+Q.FieldByName('costo').AsString
                   +' where id_articulo='+G.Cells[0, i];
               Q.sql.Clear;
               Q.Close;
               Q.sql.Add(s);
               Q.ExecSQL;

            end;

         end;

      end;

      if Id_Produccion > 0 then begin

         insertofolioinventario := False;

         Txt_IdProduccion.Text := IntToStr(Id_Produccion);

         repeat

            ModuloBD.qSS_Query1.Close;

            s := 'insert into folio_inventario (ID_DOCUMENTO, ID_MOV, ID_TIPO_REGISTRO, DESCRIPCION, FECHA) values ('
                + inttostr(Id_Produccion) + ','
                + iif(Txt_IDMOV.Text = '', inttostr(id_mov), Txt_IDMOV.Text) + ','
                + '21,'
                + QuotedStr('Produccion') + ','
                + QuotedStr(Fechabd(fecha_elab.date))
                + ')';
            ModuloBD.qSS_Query1.sql.Text := s;

            ModuloBD.qSS_Query1.ExecSQL;

            ModuloBD.qryexecute.Close;
            ModuloBD.qryexecute.sql.Text := 'select ID_DOCUMENTO from folio_inventario where ID_DOCUMENTO='+inttostr(Id_Produccion);
            ModuloBD.qryexecute.Open;

            if   ModuloBD.qryexecute.RecordCount > 0
            then insertofolioinventario := True;

         until insertofolioinventario;

      end;

      ModuloBD.bd_sqlserver.CommitTrans;

      DIFERENCIA_MERMA := False;

      StatusBar1.SimpleText := 'PRODUCCION PROCESADA';

      frmMProduccionArticulos.Q1.Active := False;
      frmMProduccionArticulos.Q1.Active := True;
      frmMProduccionArticulos.LlenaGrid(frmMProduccionArticulos.G, frmMProduccionArticulos.Q1, [-1, 50, 200, 100, -1, -1, 60, -1, 170, 80, 80, -1], []);

      frmMProduccionArticulos.G.Cells[0, 0]  := 'ID_MOV';
      frmMProduccionArticulos.G.Cells[1, 0]  := 'ID_ART.';
      frmMProduccionArticulos.G.Cells[2, 0]  := 'NOMBRE ARTICULO';
      frmMProduccionArticulos.G.Cells[3, 0]  := 'CANT.PRODUC';
      frmMProduccionArticulos.G.Cells[4, 0]  := 'CANT.REND.';
      frmMProduccionArticulos.G.Cells[5, 0]  := 'ID_UNIDAD';
      frmMProduccionArticulos.G.Cells[6, 0]  := 'UNIDAD';
      frmMProduccionArticulos.G.Cells[7, 0]  := 'ID_REC.';
      frmMProduccionArticulos.G.Cells[8, 0]  := 'NOMBRE RECETA';
      frmMProduccionArticulos.G.Cells[9, 0]  := 'FECHA';
      frmMProduccionArticulos.G.Cells[10, 0] := 'ESTADO';
      frmMProduccionArticulos.G.Cells[11, 0] := 'ID_PRODUCCION';


      // llamada al procedimiento almacenado, para actualizar costos. 17/06/2025
      // Txt_EstadoProd.Text <> 'NUEVA'
      if not(chk_estadoprod.Checked) then begin

         SP_ActualizaCostos.Close;

         SP_ActualizaCostos.StoredProcName := 'dbo.sp_RecalcularCostosPorProduccion';

         SP_ActualizaCostos.Params.Clear;

         with SP_ActualizaCostos.Params.Add do begin

            Name      := '@id_produccion';
            ParamType := ptInput;
            DataType  := ftInteger;

         end;

         SP_ActualizaCostos.Prepare;

         SP_ActualizaCostos.ParamByName('@id_produccion').AsInteger := StrToInt(Txt_IdProduccion.Text);

         SP_ActualizaCostos.ExecProc;

      end;

   except

      if ModuloBD.bd_sqlserver.InTransaction then begin

         ShowMessage('ADVERTENCIA: No se logro insertar la informaciòn en la base de datos.'
                     +chr(13)
                     +'Por favor, intente nuevamente.');

         ModuloBD.bd_sqlserver.RollbackTrans;

      end;


   end;

end;

Procedure TfrmProduccionArticulos.AgregaAStockBodegaXbodega(articulo: string;
  cantidad: real; bod: string); // usar cantidad en unidades de inventario
var
  bodega, nombre, unidad, s : string;
begin

   s := 'SELECT id_bodega, nombre FROM articulo WHERE activo=1 and id_articulo = ' + articulo;

   if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
   then Exit;

   if ModuloBD.qSS.FieldByName('nombre').AsString <> '' then begin

      bodega := bod;
      nombre := ModuloBD.qSS.FieldByName('nombre').AsString;

      s := 'SELECT nombre FROM unidad u, conversion_unid c WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo = ' + articulo;

      if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
      then Exit;

      if   ModuloBD.qSS.Eof
      then unidad := 'Sin Unidad'
      else unidad := ModuloBD.qSS.FieldByName('nombre').AsString;

      s := 'SELECT * FROM stock_bodega WHERE id_articulo = ' + articulo + ' AND id_bodega = ' + bodega;

      if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
      then Exit;

      if ModuloBD.qSS.RecordCount = 0 then begin

         s := 'INSERT INTO stock_bodega (ID_BODEGA, ID_ARTICULO, CANTIDAD, UNID, NOMBRE) VALUES ('
            + bodega + ','
            + articulo + ','
            + Format('%12.2f', [cantidad]) + ','
            + QuotedStr(unidad) + ','
            + QuotedStr(nombre) + ')';

        PQueryADO(ModuloBD.qSS, s,'e', '');

      end
      else begin

         s := 'UPDATE stock_bodega SET subida_cloud=0, cantidad = cantidad + ' + Format('%12.2f', [cantidad])
            + ' WHERE id_articulo=' + articulo + ' AND id_bodega=' + bodega;

         if   not(PQueryADO(ModuloBD.qSS, s, 'e', ''))
         then Exit;

      end;

   end;

end;

procedure TfrmProduccionArticulos.chkActivarCodigoBarraClick(Sender: TObject);
begin

   if chkActivarCodigoBarra.Checked = True then begin

     grpCodigoBarra.Enabled := True;
     lblCodigo.Enabled := True;
     txtCodigo.Enabled := True;
     btnEnter.Enabled := True;
     chkIngresarCantidad.Enabled := True;
     txtCodigo.SetFocus;

   end
   else
   begin

     grpCodigoBarra.Enabled := False;
     lblCodigo.Enabled := False;
     txtCodigo.Enabled := False;
     btnEnter.Enabled := False;
     chkIngresarCantidad.Enabled := False;

   end;

end;

procedure TfrmProduccionArticulos.chkIngresarCantidadClick(Sender: TObject);
begin
  txtCodigo.SetFocus;
end;

procedure TfrmProduccionArticulos.btnEnterClick(Sender: TObject);
var
  sql: string;
  cantidad, rendimiento: string;
  i, Code: Integer;
  F: extended;
  NombreArticulo: string;
begin

  sql := 'SELECT id_articulo, nombre FROM articulo ' +
    'WHERE activo=1 and codigo_barra_uinventario=' +
    QuotedStr(Trim(txtCodigo.Text));
  PQueryADO(QBarra, sql, 'o', 'Consulta código de barra');
  if QBarra.Eof then
  begin
    Application.MessageBox('¡Código de barra no existe!', 'Error',
      MB_ICONERROR);
    cantidad := '';
    txtCodigo.Text := '';
    txtCodigo.SetFocus;
    Exit;
  end;
  // SI ES QUE HAY QUE INGRESAR CANTIDAD AL TIRO
  if chkIngresarCantidad.Checked = True then
  begin
    Code := 1;
    NombreArticulo := QBarra.FieldByName('nombre').AsString;
    while Code <> 0 do
    begin
      cantidad := InputBox('BackOffice',
        NombreArticulo + ' - Ingrese cantidad : ', '');
      Val(Trim(cantidad), F, Code);

      // BOTON ESCAPE
      if cantidad = '' then
      begin
        Code := 0;
        txtCodigo.Text := '';
        txtCodigo.SetFocus;
        Exit;
      end;

      // VALIDAR CANTIDAD
      if Code <> 0 then
        MessageDlg('¡Ingrese una cantidad válida!', mtError, [mbOk], 0);
    end;

    Code := 1;
    while Code <> 0 do
    begin
      // BY HSB
      rendimiento := InputBox('BackOffice',
        NombreArticulo + ' - Ingrese Cant. Real : ', '');
      Val(Trim(cantidad), F, Code);

      // BOTON ESCAPE
      if rendimiento = '' then
      begin
        Code := 0;
        txtCodigo.Text := '';
        txtCodigo.SetFocus;
        Exit;
      end;

      // VALIDAR CANTIDAD
      if Code <> 0 then
        MessageDlg('¡Ingrese una Cant. Real valida!', mtError, [mbOk], 0);

    end;

  end;

  EPatron.Text := QBarra.FieldByName('nombre').AsString;
  Garticulos.OnDblClick(Sender);
  if cantidad <> '' then
  begin
    G.Cells[7, G.row] := Trim(cantidad);
    G.Cells[12, G.row] := Trim(rendimiento);
  end
  else
  begin
    G.Cells[7, G.row] := '1';
    G.Cells[12, G.row] := '100';
  end;

  if G.row = 1 then
  begin
    SendKeys('{TAB}', False);
    SendKeys('{TAB}', False);
    // SendKeys('{TAB}', false);
  end
  else
    SendKeys('{TAB}', False);
  G.SetFocus;
  txtCodigo.Text := '';
end;

procedure TfrmProduccionArticulos.txtCodigoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if ord(Key) = 13 then
    btnEnterClick(Sender);
end;

procedure TfrmProduccionArticulos.ActualizaStock;
var
  i, vuelta, articulo_padre: Integer;
  stock: real;
  s, s1, s2, sreceta, sproducto, articulo, id_producto: string;
  existe: Boolean;
begin
  for i := 1 to G.RowCount - -1 do
  begin
    articulo := G.Cells[1, i];
    id_producto := G.Cells[2, i];

    if articulo <> '' then
    begin
      existe := False;

      Application.Title := 'METHODO S.A.';
      if MessageDlg(' Desea generar Stock  ' + id_producto + ' ' + #13#13 +
        ' ¿ Confirmar ?', mtConfirmation, [mbYes, mbNo], 0, mbYes) = mrNo then
        Exit;

      stock := StrToFloat(Edit3.Text);
      nom_producto.Caption := id_producto;
      Cantidad_pro.Caption := FloatToStr(stock);
      Panel1.Visible := True;

      s := 'select id_receta from receta_ingrediente where id_articulo='
        + articulo;
      QAproduccion.Close;
      QAproduccion.sql.Clear;
      QAproduccion.sql.Add(s);
      QAproduccion.Open;
      vuelta := 0;
      if QAproduccion.FieldByName('id_receta').AsString <> '' then
      begin
        while not QAproduccion.Eof do
        begin
          // stock:=StrTofloat(G.Cells[12,i]);
          stock := StrToFloat(Edit3.Text);

          sreceta :=
            'select pro.id_producto as producto,ri.ID_RECETA as receta from producto pro, receta_ingrediente ri,receta re'
            + ' where pro.id_receta=ri.id_receta and re.ID_RECETA=ri.ID_RECETA and re.stock=1 '
            + ' and ri.ID_articulo=' + articulo;
          QProductoReceta.Close;
          QProductoReceta.sql.Clear;
          QProductoReceta.sql.Add(sreceta);
          QProductoReceta.Open;

          if vuelta = 0 then
            articulo_padre := QProductoReceta.FieldByName('producto').AsInteger;

          while not QProductoReceta.Eof do
          begin
            sproducto :=
              'select stockactual,id_producto from producto_stock where id_producto='
              + QProductoReceta.FieldByName('producto').AsString;
            QProductoStock.Close;
            QProductoStock.sql.Clear;
            QProductoStock.sql.Add(sproducto);
            QProductoStock.Open;

            if (not QProductoStock.Eof) and (vuelta = 0) then
            begin
              s1 := 'update producto_stock set stockactual=' +
                FloatToStr(QProductoStock.FieldByName('stockactual').AsFloat +
                stock) + '' + ' where id_producto=' +
                QProductoReceta.FieldByName('producto').AsString;
              QStock.Close;
              QStock.sql.Clear;
              QStock.sql.Add(s1);
              QStock.ExecSQL;
              vuelta := 1;
              existe := True;
            end;

            if (QProductoStock.Eof) and (vuelta = 1) and
              (inttostr(articulo_padre) <> QProductoReceta.FieldByName
              ('producto').AsString) then
            begin
              s2 := 'insert into producto_stock_embudo (id_producto_in,id_producto_out) '
                + 'values (' + QProductoReceta.FieldByName('producto').AsString
                + ',' + inttostr(articulo_padre) + ')';
              QStock.Close;
              QStock.sql.Clear;
              QStock.sql.Add(s2);
              try
                QStock.ExecSQL;
              except

              end;
            end;

            if (existe = False) then
            begin
              s1 := 'Insert into producto_stock (id_producto,stockini,stockactual,stockmin,disminuye_stock,aumenta_stock) values '
                + '(' + QProductoReceta.FieldByName('producto').AsString + ',' +
                FloatToStr(stock) + ',' + FloatToStr(stock) + ',0,0,' +
                FloatToStr(stock) + ')';
              QStock.Close;
              QStock.sql.Clear;
              QStock.sql.Add(s1);
              QStock.ExecSQL;
              existe := True;
              vuelta := 1;
            end;
            QProductoReceta.Next;
          end;
          QAproduccion.Next;
        end;
      end;
    end;
  end;
  Panel1.Visible := False;
  frmProduccionArticulos.Close;
end;

end.
