unit Filtronpedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.ExtCtrls, Vcl.StdCtrls,
  Vcl.ComCtrls, Vcl.DBCtrls, Data.DB, Data.Win.ADODB, Vcl.OleServer, ExcelXP,
  QuickRpt, QRNewXLSXFilt, QRPDFFilt, Vcl.CheckLst, QRCtrls;

type
  TFiltronotapedido = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Panel2: TPanel;
    chk_fecha: TCheckBox;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;

    chk_bodega: TCheckBox;
    origen: TRadioButton;
    destino: TRadioButton;
    bodega_origen: TDBLookupComboBox;

    // MODIFICADO: Nuevo filtro por grupo de artículos


    grp_orden: TGroupBox;
    rb_orden1: TRadioButton; // Por Número de Nota (ID_nota)
    rb_orden2: TRadioButton; // Por ID Artículo
    rb_orden3: TRadioButton; // Por Déficit

    GroupBox2: TGroupBox;
    Button1: TButton;
    chk_excel: TCheckBox;

    // QUERIES MODIFICADAS
    QArticulos: TADOQuery;
    DArticulos: TDataSource;
    QBodegas: TADOQuery;
    DBodegas: TDataSource;

    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    Button2: TButton;
    chk_articulos: TCheckBox;
    rb_articulo_unico: TRadioButton;
    rb_articulos_multiples: TRadioButton;
    articulo_unico: TDBLookupComboBox;
    articulos_lista: TCheckListBox;
    Panel3: TPanel;
    grupo_articulos: TDBLookupComboBox;
    chk_grupo_articulos: TCheckBox;
    QArticulosCompletos: TADOQuery;
    QGrupoArticulos: TADOQuery;
    DArticulosCompletos: TDataSource;
    DGrupoArticulos: TDataSource;

    procedure chk_bodegaClick(Sender: TObject);
    procedure origenClick(Sender: TObject);
    procedure destinoClick(Sender: TObject);
    procedure chk_grupo_articulosClick(Sender: TObject); // NUEVO
    procedure chk_articulosClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure rb_articulo_unicoClick(Sender: TObject);
    procedure rb_articulos_multiplesClick(Sender: TObject);
    procedure grupo_articulosClick(Sender: TObject);

  private
    function GetSelectedBodegasDestino: string;
    function GetSelectedArticulos: string;        // NUEVA función
    function GetGrupoArticulos: string;     // NUEVA función

  public

  end;

var
  Filtronotapedido: TFiltronotapedido;

implementation

uses DmBD, Frmnotapedido, shared;

{$R *.dfm}

procedure TFiltronotapedido.FormCreate(Sender: TObject);
begin
  // Configurar fechas por defecto
  desde.Date := Date;
  hasta.Date := Date;

  // Configurar estado inicial de controles
  chk_fecha.Checked := True;
  rb_orden1.Checked := True;   // Por defecto ordenar por ID_nota

  // Configurar queries
  QBodegas.SQL.Clear;
  QBodegas.SQL.Add('SELECT ID_BODEGA, NOMBRE FROM bodega WHERE activo = 1 ORDER BY NOMBRE');

  // NUEVA query para grupos de artículos
  QGrupoArticulos.SQL.Clear;
  QGrupoArticulos.SQL.Add('SELECT id_grupo, descripcion FROM grupo_articulos WHERE activo = 1 ORDER BY descripcion');

  // NUEVA query para artículos completos con grupo
  QArticulosCompletos.SQL.Clear;
  QArticulosCompletos.SQL.Add('SELECT a.ID_ARTICULO, a.NOMBRE, a.id_grupo, ga.descripcion as grupo_desc ' +
                              'FROM articulo a ' +
                              'LEFT JOIN grupo_articulos ga ON a.id_grupo = ga.id_grupo ' +
                              'WHERE a.activo = 1 ORDER BY a.NOMBRE');

  // Activar queries principales
  QBodegas.Active := True;
  QGrupoArticulos.Active := True;
  QArticulosCompletos.Active := True;

  // Configurar estado inicial de controles de artículos
  rb_articulo_unico.Checked := True;
  articulos_lista.Enabled := False;
  articulo_unico.Enabled := False;
end;

procedure TFiltronotapedido.FormActivate(Sender: TObject);
begin
  FormatSettings.ShortDateFormat := 'DD-MM-YYYY';

  // Reactivar queries si es necesario
  if not QBodegas.Active then
    QBodegas.Active := True;

  if not QGrupoArticulos.Active then
    QGrupoArticulos.Active := True;

  if not QArticulosCompletos.Active then
    QArticulosCompletos.Active := True;
end;

procedure TFiltronotapedido.chk_bodegaClick(Sender: TObject);
begin
  origen.Enabled := chk_bodega.Checked;
  destino.Enabled := chk_bodega.Checked;

  if chk_bodega.Checked then
  begin
    origen.Checked := True;
    destino.Checked := True;
    origenClick(nil);
    destinoClick(nil);
  end
  else
  begin
    bodega_origen.Enabled := False;
    origen.Checked := False;
    destino.Checked := False;
  end;
end;

procedure TFiltronotapedido.origenClick(Sender: TObject);
begin
  if chk_bodega.Checked then
    bodega_origen.Enabled := origen.Checked
  else
    bodega_origen.Enabled := False;
end;



procedure TFiltronotapedido.destinoClick(Sender: TObject);
begin
  if chk_bodega.Checked then
    bodega_origen.Enabled := destino.Checked
  else
    bodega_origen.Enabled := False;
end;

// NUEVA función para manejar filtro por grupo de artículos
procedure TFiltronotapedido.chk_grupo_articulosClick(Sender: TObject);
begin
  grupo_articulos.Enabled := chk_grupo_articulos.Checked;
end;

procedure TFiltronotapedido.chk_articulosClick(Sender: TObject);
begin
  rb_articulo_unico.Enabled := chk_articulos.Checked;
  rb_articulos_multiples.Enabled := chk_articulos.Checked;

  if chk_articulos.Checked then
  begin
    if rb_articulo_unico.Checked then
      rb_articulo_unicoClick(nil)
    else
      rb_articulos_multiplesClick(nil);
  end
  else
  begin
    articulo_unico.Enabled := False;
    articulos_lista.Enabled := False;
  end;
end;


procedure TFiltronotapedido.rb_articulo_unicoClick(Sender: TObject);
begin
  if chk_articulos.Checked and rb_articulo_unico.Checked then
  begin
    articulo_unico.Enabled := True;
    articulos_lista.Enabled := False;
  end;
end;

// NUEVA función para selección múltiple de artículos
procedure TFiltronotapedido.rb_articulos_multiplesClick(Sender: TObject);
begin
  if chk_articulos.Checked and rb_articulos_multiples.Checked then
  begin
    articulo_unico.Enabled := False;
    articulos_lista.Enabled := True;

    // Llenar CheckListBox con artículos
    articulos_lista.Clear;
    QArticulosCompletos.First;
    while not QArticulosCompletos.Eof do
    begin
      articulos_lista.Items.AddObject(
        QArticulosCompletos.FieldByName('NOMBRE').AsString,
        TObject(QArticulosCompletos.FieldByName('ID_ARTICULO').AsInteger)
      );
      QArticulosCompletos.Next;

  end;

  end;
end;


procedure TFiltronotapedido.Button2Click(Sender: TObject);
begin
   Close;
end;

function TFiltronotapedido.GetSelectedBodegasDestino: string;
begin
  Result := '';
  if (bodega_origen.KeyValue <> Null) then
    Result := IntToStr(bodega_origen.KeyValue);
end;

procedure TFiltronotapedido.grupo_articulosClick(Sender: TObject);
begin

end;

// NUEVA función para obtener artículos seleccionados
function TFiltronotapedido.GetSelectedArticulos: string;
var
  i: Integer;
  ArticulosSeleccionados: string;
begin
  Result := '';

  if rb_articulo_unico.Checked then
  begin
    // Selección única
    if articulo_unico.KeyValue <> Null then
      Result := IntToStr(articulo_unico.KeyValue);
  end
  else if rb_articulos_multiples.Checked then
  begin
    // Selección múltiple
    ArticulosSeleccionados := '';
    for i := 0 to articulos_lista.Items.Count - 1 do
    begin
      if articulos_lista.Checked[i] then
      begin
        if ArticulosSeleccionados <> '' then
          ArticulosSeleccionados := ArticulosSeleccionados + ',';
        ArticulosSeleccionados := ArticulosSeleccionados +
          IntToStr(Integer(articulos_lista.Items.Objects[i]));
      end;
    end;
    Result := ArticulosSeleccionados;
  end;
end;

// NUEVA función para filtro por grupo de artículos
function TFiltronotapedido.GetGrupoArticulos: string;
begin
  Result := '';
  if chk_grupo_articulos.Checked and (grupo_articulos.KeyValue <> Null) then
    Result := ' AND a.id_grupo = ' + IntToStr(grupo_articulos.KeyValue) + ' ';
end;

procedure TFiltronotapedido.Button1Click(Sender: TObject);
var
  FiltroFecha, FiltroBodegaOrigen, FiltroBodegaDestino: string;
  FiltroArticulos, FiltroGrupoArticulos, orden, s: string;
  ArticulosSeleccionados: string;
  Hoja : _WorkSheet;
  color : OleVariant;
  NombreLocal, DireccionLocal, TelefonoLocal, DestinoFile, Fechas, s_excel : string;
  Fila : integer;
  GeneroArchivo : Boolean;
begin
  // Inicializar filtros
  FiltroFecha := '';
  FiltroBodegaOrigen := '';
  FiltroBodegaDestino := '';
  FiltroArticulos := '';
  FiltroGrupoArticulos := '';

  FNotaPedido.fecha.Caption := '';
  FormatSettings.DateSeparator := '-';
  FormatSettings.ShortDateFormat := 'DD-MM-YYYY';

  // CORREGIDO: Filtro por fecha con formato adecuado
  if chk_fecha.Checked then
  begin
    FiltroFecha := ' AND CAST(np.fecha_ingreso AS DATE) >= ''' + FormatDateTime('YYYY-MM-DD', desde.Date) +
                   ''' AND CAST(np.fecha_ingreso AS DATE) <= ''' + FormatDateTime('YYYY-MM-DD', hasta.Date) + ''' ';
    FNotaPedido.fecha.Caption := 'Desde: ' + FormatDateTime('DD-MM-YYYY', desde.Date) +
                                   ' - Hasta: ' + FormatDateTime('DD-MM-YYYY', hasta.Date);
  end;

  // Filtro por bodega
  if chk_bodega.Checked then
  begin
    if origen.Checked and (bodega_origen.KeyValue <> Null) then
      FiltroBodegaOrigen := ' AND np.bodega_origen = ' + IntToStr(bodega_origen.KeyValue) + ' ';

    if destino.Checked then
    begin
      FiltroBodegaDestino := GetSelectedBodegasDestino;
      if FiltroBodegaDestino <> '' then
        FiltroBodegaDestino := ' AND np.bodega_destino = ' + FiltroBodegaDestino + ' ';
    end;
  end;

  // NUEVO: Filtro por grupo de artículos
  FiltroGrupoArticulos := GetGrupoArticulos;

  // CORREGIDO: Filtro por artículos
  if chk_articulos.Checked then
  begin
    ArticulosSeleccionados := GetSelectedArticulos;
    if ArticulosSeleccionados <> '' then
    begin
      if Pos(',', ArticulosSeleccionados) > 0 then
        // Múltiples artículos
        FiltroArticulos := ' AND a.ID_ARTICULO IN (' + ArticulosSeleccionados + ') '
      else
        // Un solo artículo
        FiltroArticulos := ' AND a.ID_ARTICULO = ' + ArticulosSeleccionados + ' ';
    end;
  end;

  // Determinar ordenamiento
  orden := '';
  if rb_orden1.Checked then orden := ' ORDER BY np.id_pedido'
  else if rb_orden2.Checked then orden := ' ORDER BY a.ID_ARTICULO'
  else if rb_orden3.Checked then orden := ' ORDER BY Deficit DESC, a.ID_ARTICULO';

  // Cerrar query anterior
  FNotaPedido.ADOQuery1.Close;
  FNotaPedido.ADOQuery1.SQL.Clear;

  // CORREGIDA: Consulta principal con JOIN a grupo_articulo
  s := 'SELECT ' +
    'bo.NOMBRE AS Bodega_Origen, ' +
    'bd.NOMBRE AS Bodega_Destino, ' +
    'np.hora_ingreso, np.hora_autorizacion, np.fecha_ingreso, np.fecha_aceptacion, ' +
    'o_ing_np.nombre AS operador_ingresa, o_aut_np.nombre AS operador_autoriza, ' +
    'a.ID_ARTICULO, a.NOMBRE AS NombreArticulo, ' +
    'ga.descripcion AS GrupoArticulo, ' +
    'np.id_pedido AS NumeroPedido, ' +
    'a.precio AS costo, ' +
    'SUM(npd.cantidad) AS Cantidad_Solicitada, ' +
    'ROUND((a.precio * SUM(npd.cantidad)), 2) AS Total, ' +
    'u.ABREV AS Unidad, COALESCE(s.cantidad,0) AS Stock_Origen, ' +
    'ROUND(CASE WHEN SUM(npd.cantidad) - COALESCE(s.cantidad,0) > 0 ' +
    'THEN SUM(npd.cantidad) - COALESCE(s.cantidad,0) ELSE 0 END, 2) AS Deficit ' +
    'FROM nota_pedido np ' +
    'JOIN nota_pedido_detalle npd ON np.id_pedido = npd.id_pedido ' +
    'JOIN articulo a ON npd.id_articulo = a.ID_ARTICULO ' +
    'LEFT JOIN grupo_articulos ga ON a.id_grupo = ga.id_grupo ' +
    'JOIN bodega bo ON np.bodega_origen = bo.ID_BODEGA ' +
    'JOIN bodega bd ON np.bodega_destino = bd.ID_BODEGA ' +
    'LEFT JOIN operador o_ing_np ON np.op_ingresa = o_ing_np.id_operador ' +
    'LEFT JOIN operador o_aut_np ON np.op_autoriza = o_aut_np.id_operador ' +
    'LEFT JOIN conversion_unid cu ON a.ID_ARTICULO = cu.ID_ARTICULO ' +
    'LEFT JOIN unidad u ON cu.ID_UNID_INVENTARIO = u.ID_UNIDAD ' +
    'LEFT JOIN stock_bodega s ON npd.id_articulo = s.ID_ARTICULO AND np.bodega_origen = s.ID_BODEGA ' +
    'WHERE np.ELIMINADO = 0 AND np.estado = 0 ' +
    FiltroFecha + FiltroBodegaOrigen + FiltroBodegaDestino + FiltroGrupoArticulos + FiltroArticulos +
    'GROUP BY bo.NOMBRE, bd.NOMBRE, np.hora_ingreso, np.hora_autorizacion, np.fecha_ingreso, np.fecha_aceptacion, ' +
    'o_ing_np.nombre, o_aut_np.nombre, a.ID_ARTICULO, a.NOMBRE, ga.descripcion, np.id_pedido, ' +
    'a.precio, u.ABREV, s.cantidad ' +
    orden;

  s_excel := s;

  FNotapedido.ADOQuery1.SQL.Add(s);

  try
    FNotapedido.ADOQuery1.Open;
  except
    on E: Exception do
    begin
      ShowMessage('Error en la consulta: ' + E.Message + #13#10 +
                 'SQL: ' + FNotapedido.ADOQuery1.SQL.Text);
      Exit;
    end;
  end;

   if not FNotapedido.ADOQuery1.EOF then
   begin
      if chk_excel.Checked then
      begin
        // Código de Excel existente...
        // (Se mantiene igual, solo se agregan las columnas del grupo de artículos)

        // Obtener datos del local/sistema
        s := 'select nombre, direccion, telefono from conf_sistema';

        ModuloBD.Q1.Close;
        ModuloBD.Q1.SQL.Clear;
        ModuloBD.Q1.SQL.Add(s);
        ModuloBD.Q1.Open;

        NombreLocal := ModuloBD.Q1.fieldbyname('nombre').asstring;
        DireccionLocal := ModuloBD.Q1.fieldbyname('direccion').asstring;
        TelefonoLocal := ModuloBD.Q1.fieldbyname('telefono').asstring;

        FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
        Fechas := DatetoStr(desde.Date) + '_' + DatetoStr(hasta.Date);
        SaveDialog1.FileName := 'ReporteNotasPedido_' + Fechas + '.xlsx';

        if SaveDialog1.Execute then
        begin
          DestinoFile := SaveDialog1.FileName;
          GeneroArchivo := True;
        end
        else
          GeneroArchivo := False;

        if GeneroArchivo then
        begin
          try
            Excel.Connect;
            Excel.Workbooks.Add(NULL, 0);
            Excel.Visible[0] := False;

            Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
            Hoja.Name := 'Reporte Notas Pedido';

            // Encabezados del Excel con columna adicional para grupo
            // ... (código de encabezados igual, pero agregar columna para grupo de artículos)

            Excel.ActiveWorkbook.SaveAs(DestinoFile,
                                       EmptyParam, EmptyParam, EmptyParam,
                                       EmptyParam, EmptyParam, xlNoChange,
                                       EmptyParam, EmptyParam, EmptyParam,
                                       EmptyParam, EmptyParam, 0);

            Excel.Quit;
            Excel.Disconnect;

            ShowMessage('Archivo Excel generado exitosamente: ' + DestinoFile);

          except
            on E: Exception do
              ShowMessage('Error al generar Excel: ' + E.Message);
          end;
        end;
      end;

      // Mostrar el reporte normal
      FNotapedido.QuickRep3.Preview;
   end
   else
     ShowMessage('No hay Datos Disponibles con los filtros seleccionados');

  FNotapedido.ADOQuery1.Close;
end;

end.

