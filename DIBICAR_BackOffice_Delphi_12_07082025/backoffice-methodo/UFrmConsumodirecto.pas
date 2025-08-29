unit UFrmConsumodirecto;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, Db, shared, decgral, System.Variants,
  Sndkey32, ComCtrls, ufrmutilitarios, Vcl.DBCtrls, Vcl.OleServer, ExcelXP,
  Data.Win.ADODB, Excel2000, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  ParaInsertarDetMovArt = record
    id_mov: string;
    id_tipo: string;
    nmov: string;
    id_articulo: string;
    preciounit: string;
    cant: string;
    enstock: string;
    id_bodorigen: string;
    id_boddestino: string;
    mov: string;
    saldo: string;
    debe: string;
    haber: string;
    total: string;
    costounitant: string;
    costounit: string;
    stockant: string;
    id_bodega: string;
    id_centroingreso: string;
    borigen: string;
    bdestino: string;
  end;

  ParaUpdatearStockBodega = record
    id_articulo: string;
    id_bodega: string;
    cantidad: string;
  end;

  NuevoEstiloEliminaLinea = record
    id_articulo: integer;
    id_mov: integer;
  end;

  TFrmConsumoDirecto = class(TForm)
    SgIngredientes: TStringGrid;
    Unidad: TComboBox;
    GroupBox1: TGroupBox;
    bo: TLabel;
    bd: TLabel;
    BOri: TComboBox;
    BDest: TComboBox;
    BtnProcesar: TcxButton;
    BtnAgregar: TcxButton;
    Eliminar: TcxButton;
    Volver: TcxButton;
    Fecha: TDateTimePicker;
    Label1: TLabel;
    sgc: TStringGrid;
    eid_mov: TEdit;
    Label2: TLabel;
    Flag: TLabel;
    Txt_IdMov: TEdit;
    Flag2: TLabel;
    FlagEditaCant: TLabel;
    Txt_IDMovCant: TEdit;
    Id_ConsumoDirecto: TEdit;
    chkActivarCodigoBarra: TCheckBox;
    grpCodigoBarra: TGroupBox;
    lblCodigo: TLabel;
    txtCodigo: TEdit;
    btnEnter: TcxButton;
    chkIngresarCantidad: TCheckBox;
    QBarra: TADOQuery;
    Label3: TLabel;
    Label4: TLabel;
    comentario: TEdit;
    CB_cliente: TDBLookupComboBox;
    DataClientes: TDataSource;
    exp_excel: TCheckBox;
    Excel: TExcelApplication;
    Guardar: TSaveDialog;
    qSS_QClientes: TADOQuery;
    tSSTUnidad: TADOTable;
    tSSSubReceta: TADOTable;
    tSSArticulo: TADOTable;
    tSSSubRecetaID_RECETA: TIntegerField;
    tSSSubRecetaNOMBRE: TWideStringField;
    tSSSubRecetaDESCRIPCION: TWideStringField;
    tSSSubRecetaFCREACION: TDateField;
    tSSSubRecetaFMODIFICACION: TDateField;
    tSSSubRecetaporciones: TBCDField;
    tSSSubRecetacostoporcion: TBCDField;
    tSSSubRecetaDESC1: TWideStringField;
    tSSSubRecetaprecio: TBCDField;
    tSSSubRecetaVARIACION_COSTO: TBCDField;
    tSSSubRecetaCOSTO_INICIAL: TBCDField;
    tSSSubRecetastock: TIntegerField;
    tSSSubRecetaPRODUCCION: TIntegerField;
    tSSSubRecetasubida_cloud: TIntegerField;
    tSSSubRecetaELIMINADO: TIntegerField;
    tSSTUnidadID_UNIDAD: TIntegerField;
    tSSTUnidadNOMBRE: TWideStringField;
    tSSTUnidadABREV: TWideStringField;
    tSSTUnidadSUBIDA_CLOUD: TIntegerField;
    tSSTUnidadELIMINADO: TIntegerField;
    tSSArticuloID_ARTICULO: TAutoIncField;
    tSSArticuloNOMBRE: TWideStringField;
    tSSArticuloprecio: TBCDField;
    tSSArticuloSINICIAL: TFloatField;
    tSSArticuloSMIN: TFloatField;
    tSSArticuloSMAX: TFloatField;
    tSSArticuloID_BODEGA: TIntegerField;
    tSSArticuloID_GRUPO: TIntegerField;
    tSSArticuloDESCRIPCION: TWideStringField;
    tSSArticuloSFINAL: TFloatField;
    tSSArticuloPERIODO: TIntegerField;
    tSSArticuloMARCA: TIntegerField;
    tSSArticuloIMPUESTO1: TFloatField;
    tSSArticuloIMPUESTO2: TFloatField;
    tSSArticuloactivo: TIntegerField;
    tSSArticuloULTPRECIO: TFloatField;
    tSSArticuloID_RECETA: TIntegerField;
    tSSArticulocostoini: TBCDField;
    tSSArticulocostoini_anterior: TBCDField;
    tSSArticuloid_artpadre: TIntegerField;
    tSSArticuloCODIGO_BARRA_UCOMPRA: TWideStringField;
    tSSArticuloCODIGO_BARRA_UINVENTARIO: TWideStringField;
    tSSArticuloDIAS_REFRIGERADO: TIntegerField;
    tSSArticuloDIAS_DESCONGELACION: TIntegerField;
    tSSArticuloDIAS_CONGELACION: TIntegerField;
    tSSArticuloDIAS_SECO: TIntegerField;
    tSSArticulocodigo_softland: TWideStringField;
    tSSArticuloflete: TBCDField;
    tSSArticuloTRANSFORMADO: TIntegerField;
    tSSArticuloreduce_imp: TIntegerField;
    tSSArticuloSUBIDA_CLOUD: TIntegerField;
    tSSArticuloELIMINADO: TIntegerField;
    tSSArticuloDIAS_VENCIMIENTO: TIntegerField;
    qSS_QClientesid_cliente: TAutoIncField;
    qSS_QClientesnombre: TWideStringField;
    QBarraid_articulo: TAutoIncField;
    QBarranombre: TWideStringField;
    qSS_QCGasto: TADOQuery;
    qSS_QCGastoID: TAutoIncField;
    qSS_QCGastonombre: TStringField;
    qSS_QCGastoid_centroingreso: TIntegerField;
    qryexecute: TADOQuery;
    btnimprimir: TcxButton;

    procedure SgIngredientesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure UnidadChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BtnProcesarClick(Sender: TObject);
    procedure SgIngredientesMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: integer);
    procedure SgIngredientesSelectCell(Sender: TObject; ACol, ARow: integer;
      var CanSelect: Boolean);
    procedure BtnAgregarClick(Sender: TObject);
    procedure VolverClick(Sender: TObject);
    procedure EliminarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SgIngredientesKeyPress(Sender: TObject; var Key: Char);
    Function EditaGrillas: Boolean;
    Function EsNuevo(id: string): Boolean;
    Function ExisteCambio(id: string): Boolean;
    Function FnCantidadAnterior(id: integer): real;
    procedure chkActivarCodigoBarraClick(Sender: TObject);
    procedure btnEnterClick(Sender: TObject);
    procedure chkIngresarCantidadClick(Sender: TObject);
    procedure txtCodigoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    Procedure RevisaArregloEliminacion;
    procedure SgIngredientesDrawCell(Sender: TObject; ACol, ARow: integer;
      Rect: TRect; State: TGridDrawState);
    procedure btnimprimirClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    EdicionVale: Boolean;
    DETMOVART: array [0 .. 500] of ParaInsertarDetMovArt;
    A_ELIMINAR: array [0 .. 500] of NuevoEstiloEliminaLinea;
    STOCKBODEGA: array [0 .. 500] of ParaUpdatearStockBodega;

    Procedure DescomponeXReceta(const Id_Receta: String; cant: real);
    Procedure DescomponeXRecetaSinMov(const Id_Receta: String; cant: real);
    Procedure DescomponeXRecetaEdicion(Const Id_Receta: String; cant: real;
      Tipo: String);
    function LogConsumoDirecto(squery, detalle: string): Boolean;
    function lastidmovart: integer;
    function verificostock(idart, idbodega, canti: string): Boolean;

  end;

var
  FrmConsumoDirecto: TFrmConsumoDirecto;
  swok, sinstock: Boolean;
  CantReceta: Double;
  GRow, GCol: integer;
  ingrediente: TStrings;
  TotalReceta: real;
  CostoPP, En_stock, NuevoCPP, StockRecalculado, total, precio_unit,
    cpp_anterior: real;
  preciounit, cantidad_eliminada, CostoArtant, CostoArt, stock_ant,
    Saldo_en_bodega: real;
  FilPinta, ColPinta: integer;
  MANDA_A_ELIMINAR: Boolean;
  Imprimir_Reporte: integer;
  Imprimo_CD: Boolean;
  cingresodest: integer;

implementation

uses DmBD, UReceta, UFrmMArticulos, UFrmMSubRecetas, UFrmMConsumoD, UFrmMCD,
  Main, UfrmRepConsumo, UFrmMrecetas;

{$R *.DFM}

Function ExportaExcel(npedido: String; idtra: string): Boolean;
var
  s, s1: String;
  fila: integer;
  Hoja: _WorkSheet;
  color: OleVariant;
  FileExterno: string;
  total: real;
begin

  FrmConsumoDirecto.Guardar.InitialDir := ExtractFilePath(ParamStr(0));
  FrmConsumoDirecto.Guardar.FileName := 'Consumo Directo N° ' + idtra + ' Mov '
    + npedido + '.xlsx';

  if FrmConsumoDirecto.Guardar.Execute then
    FileExterno := FrmConsumoDirecto.Guardar.FileName;

  if FileExterno <> '' then
  begin

    s1 := 'SELECT cd.id_consumodirecto,  cd.id_mov,   bo.nombre AS bodega,  ci.NOMBRE, '
      + ' cd.fecha,  cl.nombre AS cliente,  cd.Comentario FROM   consumo_directo cd '
      + ' LEFT OUTER JOIN centro_ingreso ci ON (cd.ID_CENTROINGRESO = ci.ID_CENTROINGRESO) '
      + ' LEFT OUTER JOIN bodega bo ON (cd.ID_BODEGA = bo.ID_BODEGA)                       '
      + ' LEFT OUTER JOIN clientes cl ON (cd.id_cliente = cl.id_cliente)                 '
      + ' WHERE  cd.id_consumodirecto = ' + idtra;

    { s1 := 'select cd.id_consumodirecto,cd.id_mov,bo.nombre as bodega,ci.NOMBRE,cd.fecha,cl.nombre as cliente,cd.Comentario '
      + 'from clientes cl,consumo_directo cd, bodega bo,' +
      'centro_ingreso ci where bo.ID_BODEGA=cd.ID_BODEGA and ci.ID_CENTROINGRESO=cd.ID_CENTROINGRESO '
      + 'and cl.id_cliente=cd.id_cliente and cd.id_consumodirecto=' + idtra;
    }
    ModuloBD.qSS_QExcel.Close;
    ModuloBD.qSS_QExcel.SQL.Clear;
    ModuloBD.qSS_QExcel.SQL.Add(s1);
    ModuloBD.qSS_QExcel.Open;

    FormatSettings.DateSeparator := '-';
    FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

    FrmConsumoDirecto.Excel.Connect;
    FrmConsumoDirecto.Excel.Workbooks.Add(NULL, 0);

    Hoja := FrmConsumoDirecto.Excel.Worksheets.Item[1] as _WorkSheet;
    Hoja.Name := 'ConsumoDirecto' + idtra;

    // Generar el encabezado del archivo excel y determino propiedades gráficas
    Hoja.Cells.Item[1, 4] := 'Consumo Directo N° ' + idtra;
    Hoja.Range['C1', 'E1'].MergeCells := True;
    Hoja.Range['C1', 'E1'].Font.Size := 15;
    Hoja.Range['C1', 'E1'].Font.Bold := True;
    Hoja.Range['C1', 'E1'].Font.color := clBlack;

    Hoja.Cells.Item[2, 1] := 'Fecha Ingreso : ' +
      ModuloBD.qSS_QExcel.FieldByName('fecha').AsString;
    Hoja.Range['A2', 'B2'].MergeCells := True;
    Hoja.Range['A2', 'B2'].Font.Bold := True;
    Hoja.Range['A2', 'B2'].Font.color := clBlack;

    Hoja.Cells.Item[3, 1] := 'Bodega : ' + ModuloBD.qSS_QExcel.FieldByName
      ('bodega').AsString;
    Hoja.Range['A3', 'B3'].MergeCells := True;
    Hoja.Range['A3', 'B3'].Font.Bold := True;
    Hoja.Range['A3', 'B3'].Font.color := clBlack;

    Hoja.Cells.Item[4, 1] := 'Centro Ingreso : ' +
      ModuloBD.qSS_QExcel.FieldByName('nombre').AsString;
    Hoja.Range['A4', 'B4'].MergeCells := True;
    Hoja.Range['A4', 'B4'].Font.Bold := True;
    Hoja.Range['A4', 'B4'].Font.color := clBlack;

    Hoja.Cells.Item[5, 1] := 'Id Movimiento: ' + npedido;
    Hoja.Range['A5', 'B5'].MergeCells := True;
    Hoja.Range['A5', 'B5'].Font.Bold := True;
    Hoja.Range['A5', 'B5'].Font.color := clBlack;

    Hoja.Cells.Item[6, 1] := 'Cliente : ' + ModuloBD.qSS_QExcel.FieldByName
      ('cliente').AsString;
    Hoja.Range['A6', 'F6'].MergeCells := True;
    Hoja.Range['A6', 'F6'].Font.Bold := True;
    Hoja.Range['A6', 'F6'].Font.color := clBlack;

    Hoja.Cells.Item[7, 1] := 'Observación: ' + ModuloBD.qSS_QExcel.FieldByName
      ('comentario').AsString;
    Hoja.Range['A7', 'F7'].MergeCells := True;
    Hoja.Range['A7', 'F7'].Font.Bold := True;
    Hoja.Range['A7', 'F7'].Font.color := clBlack;

    Hoja.Cells.Item[8, 1] := 'Nro Folio: ' + idtra;
    // obtenernrofolio(42,strtoint(idtra));;
    Hoja.Range['A8', 'F8'].MergeCells := True;
    Hoja.Range['A8', 'F8'].Font.Bold := True;
    Hoja.Range['A8', 'F8'].Font.color := clBlack;

    Hoja.Cells.Item[9, 1] := 'Código';
    Hoja.Range['A9', 'A9'].Font.Bold := True;
    Hoja.Range['A9', 'A9'].Font.color := clBlack;
    Hoja.Range['A9', 'A9'].Borders.color := clBlack;
    Hoja.Range['A9', 'A9'].Interior.color := clMoneyGreen;
    Hoja.Range['A9', 'A9'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[9, 2] := 'Artículo';
    Hoja.Range['B9', 'B9'].Font.Bold := True;
    Hoja.Range['B9', 'B9'].Font.color := clBlack;
    Hoja.Range['B9', 'B9'].Borders.color := clBlack;
    Hoja.Range['B9', 'B9'].Interior.color := clMoneyGreen;
    Hoja.Range['B9', 'B9'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[9, 3] := 'Cantidad';
    Hoja.Range['C9', 'C9'].Font.Bold := True;
    Hoja.Range['C9', 'C9'].Font.color := clBlack;
    Hoja.Range['C9', 'C9'].Borders.color := clBlack;
    Hoja.Range['C9', 'C9'].Interior.color := clMoneyGreen;
    Hoja.Range['C9', 'C9'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[9, 4] := 'Unidad';
    Hoja.Range['D9', 'D9'].Font.Bold := True;
    Hoja.Range['D9', 'D9'].Font.color := clBlack;
    Hoja.Range['D9', 'D9'].Borders.color := clBlack;
    Hoja.Range['D9', 'D9'].Interior.color := clMoneyGreen;
    Hoja.Range['D9', 'D9'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[9, 5] := 'Costo';
    Hoja.Range['E9', 'E9'].Font.Bold := True;
    Hoja.Range['E9', 'E9'].Font.color := clBlack;
    Hoja.Range['E9', 'E9'].Borders.color := clBlack;
    Hoja.Range['E9', 'E9'].Interior.color := clMoneyGreen;
    Hoja.Range['E9', 'E9'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[9, 6] := 'Total';
    Hoja.Range['F9', 'F9'].Font.Bold := True;
    Hoja.Range['F9', 'F9'].Font.color := clBlack;
    Hoja.Range['F9', 'F9'].Borders.color := clBlack;
    Hoja.Range['F9', 'F9'].Interior.color := clMoneyGreen;
    Hoja.Range['F9', 'F9'].HorizontalAlignment := xlCenter;

    s1 := 'SELECT m.id_articulo, a.nombre, a.precio,m.cant, (a.precio*m.cant) as SubTotal,  m.borigen, m.bdestino, u.abrev, p.nombre as NOM_OPERADOR'
      + ',  convert(varchar,o.hora,8) as [hora]  FROM operador_transaccion o, conversion_unid c, unidad u, operador p,  detmovart m left join articulo a  '
      + 'ON m.id_articulo=a.id_articulo  WHERE m.id_mov =' + npedido +
      ' and c.id_unid_inventario = u.id_unidad and m.mov=-1  ' +
      'and m.id_articulo = c.id_articulo  and o.id_tipo_registro = 42 and o.n_registro = m.id_mov  and o.id_operador = p.id_operador';

    ModuloBD.qSS_QExcel.Close;
    ModuloBD.qSS_QExcel.SQL.Clear;
    ModuloBD.qSS_QExcel.SQL.Add(s1);
    ModuloBD.qSS_QExcel.Open;

    fila := 10;
    color := clWhite;

    Hoja.Range['A1', 'A1'].ColumnWidth := 12.00;
    Hoja.Range['B1', 'B1'].ColumnWidth := 35.00;
    Hoja.Range['C1', 'C1'].ColumnWidth := 11.00;
    Hoja.Range['D1', 'D1'].ColumnWidth := 14.00;
    Hoja.Range['E1', 'E1'].ColumnWidth := 14.00;
    Hoja.Range['F1', 'F1'].ColumnWidth := 14.00;

    while not ModuloBD.qSS_QExcel.Eof do
    begin
      Hoja.Cells.Item[fila, 1] := ModuloBD.qSS_QExcel.FieldByName
        ('id_articulo').AsString;
      Hoja.Range['A' + inttostr(fila), 'A' + inttostr(fila)
        ].Interior.color := color;
      Hoja.Range['A' + inttostr(fila), 'A' + inttostr(fila)].HorizontalAlignment
        := xlRight;
      Hoja.Cells.Item[fila, 2] := ModuloBD.qSS_QExcel.FieldByName
        ('nombre').AsString;
      Hoja.Range['B' + inttostr(fila), 'B' + inttostr(fila)
        ].Interior.color := color;
      Hoja.Range['B' + inttostr(fila), 'B' + inttostr(fila)].HorizontalAlignment
        := xlRight;
      Hoja.Cells.Item[fila, 3] := ModuloBD.qSS_QExcel.FieldByName
        ('cant').AsString;
      Hoja.Range['C' + inttostr(fila), 'C' + inttostr(fila)
        ].Interior.color := color;
      Hoja.Range['C' + inttostr(fila), 'C' + inttostr(fila)].HorizontalAlignment
        := xlRight;
      Hoja.Cells.Item[fila, 4] := ModuloBD.qSS_QExcel.FieldByName
        ('abrev').AsString;
      Hoja.Range['D' + inttostr(fila), 'D' + inttostr(fila)
        ].Interior.color := color;
      Hoja.Range['D' + inttostr(fila), 'D' + inttostr(fila)].HorizontalAlignment
        := xlRight;
      Hoja.Cells.Item[fila, 5] := ModuloBD.qSS_QExcel.FieldByName
        ('precio').AsString;
      Hoja.Range['E' + inttostr(fila), 'E' + inttostr(fila)
        ].Interior.color := color;
      Hoja.Range['E' + inttostr(fila), 'E' + inttostr(fila)].HorizontalAlignment
        := xlRight;
      Hoja.Cells.Item[fila, 6].numberformat := '###,###.#0';
      Hoja.Cells.Item[fila, 6] :=
        FloatToStr(ModuloBD.qSS_QExcel.FieldByName('subtotal').AsFloat);
      total := total + ModuloBD.qSS_QExcel.FieldByName('subtotal').AsFloat;
      fila := fila + 1;
      ModuloBD.qSS_QExcel.Next;
    end;
    fila := fila + 1;
    Hoja.Cells.Item[fila, 5] := 'Total';
    Hoja.Cells.Item[fila, 5].Font.Bold := True;
    Hoja.Cells.Item[fila, 5].Font.Size := 13;
    Hoja.Range['E' + inttostr(fila), 'E' + inttostr(fila)].HorizontalAlignment
      := xlRight;
    Hoja.Cells.Item[fila, 6].numberformat := '######.#0';
    Hoja.Cells.Item[fila, 6] := FloatToStr(total);
    Hoja.Cells.Item[fila, 6].Font.Bold := True;
    Hoja.Cells.Item[fila, 6].Font.Size := 13;
    Hoja.Range['F' + inttostr(fila), 'F' + inttostr(fila)].HorizontalAlignment
      := xlRight;
    FrmConsumoDirecto.Excel.ActiveWorkbook.SaveAs(FileExterno, EmptyParam,
      EmptyParam, EmptyParam, EmptyParam, EmptyParam, xlNoChange, EmptyParam,
      EmptyParam, EmptyParam, EmptyParam, 0);
    FrmConsumoDirecto.Excel.Quit;
    FrmConsumoDirecto.Excel.Disconnect;
  end;
end;

/// //////////////////////

Function TFrmConsumoDirecto.EditaGrillas: Boolean;
Var
  i: integer;
  editada: Boolean;
begin
  editada := false;
  If (SgIngredientes.RowCount) <> (sgc.RowCount) then
    editada := True
  else
  begin
    for i := 1 to SgIngredientes.RowCount - 1 do
    begin
      If Trim(SgIngredientes.Cells[0, i]) <> Trim(sgc.Cells[0, i]) then
        editada := True;
      If Trim(SgIngredientes.Cells[1, i]) <> Trim(sgc.Cells[1, i]) then
        editada := True;
      If Trim(SgIngredientes.Cells[2, i]) <> Trim(sgc.Cells[2, i]) then
        editada := True;
      If Trim(SgIngredientes.Cells[3, i]) <> Trim(sgc.Cells[3, i]) then
        editada := True;
      If Trim(SgIngredientes.Cells[4, i]) <> Trim(sgc.Cells[4, i]) then
        editada := True;
      If Trim(SgIngredientes.Cells[5, i]) <> Trim(sgc.Cells[5, i]) then
        editada := True;
    end;
  end;
  if editada then
    Result := True
  else
    Result := false;

end;

Function TFrmConsumoDirecto.ExisteCambio(id: string): Boolean;
var
  i: integer;
  Cant1, Cant2: string;
begin
  // Recorro grilla de respaldo
  i := 1;
  While i <= sgc.RowCount - 1 do
  begin
    if Trim(id) = Trim(sgc.rows[i].strings[1]) then
    begin
      Cant1 := sgc.rows[i].strings[3];
      i := sgc.RowCount + 1;
    end;
    i := i + 1;
  end;

  // Recorro grilla original
  i := 1;
  While i <= SgIngredientes.RowCount - 1 do
  begin
    if Trim(id) = Trim(SgIngredientes.rows[i].strings[1]) then
    begin
      Cant2 := SgIngredientes.rows[i].strings[3];
      i := SgIngredientes.RowCount + 1;
    end;
    i := i + 1;
  end;

  if (Cant1 = Cant2) then
    Result := false
  else
    Result := True;

end;

Function TFrmConsumoDirecto.EsNuevo(id: string): Boolean;
Var
  i, encontre: integer;
begin
  encontre := 0;
  For i := 1 to sgc.RowCount - 1 do
    if Trim(id) = Trim(sgc.rows[i].strings[1]) then
      encontre := 1;

  if encontre = 1 then
    Result := false
  else
    Result := True;

end;

Function TFrmConsumoDirecto.FnCantidadAnterior(id: integer): real;
var
  i: integer;
  CantAnt: real;
begin
  CantAnt := 0;
  For i := 1 to sgc.RowCount - 1 do
    if inttostr(id) = Trim(sgc.rows[i].strings[1]) then
    begin
      CantAnt := StrToFloat(sgc.rows[i].strings[3]);
    end;

  Result := CantAnt;

end;

Procedure TFrmConsumoDirecto.RevisaArregloEliminacion;
var
  i, j: integer;
begin
  if Flag.Caption <> '-1' then
    For i := 1 to SgIngredientes.RowCount - 1 do
      For j := 0 to strtoint(Flag.Caption) - 1 do
        if Trim(SgIngredientes.rows[i].strings[0])
          = inttostr(A_ELIMINAR[j].id_articulo) then
        begin
          A_ELIMINAR[j].id_articulo := 0;
          A_ELIMINAR[j].id_mov := 0;
        end;

  For i := 0 to strtoint(Flag.Caption) - 1 do
    For j := i + 1 to strtoint(Flag.Caption) - 1 do
      if A_ELIMINAR[i].id_articulo = A_ELIMINAR[j].id_articulo then
      begin
        A_ELIMINAR[j].id_articulo := 0;
        A_ELIMINAR[j].id_mov := 0;
      end;

end;

procedure TFrmConsumoDirecto.SgIngredientesKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var

   Sw, swok, SwSub, Sw2, SwEntero : Boolean;

   Code, i, id_art, Entero, Largo, Numero, Cont, FilaActual, j : integer;

   cantidad, s, IdBodegaOrigen : String;

   CantidadEnBodega, CantidadSolicitada : real;

begin
  Sw := false;
  SwSub := false;
  Sw2 := false;
  swok := false;
  if (Key in [VK_TAB]) then
  begin
    if (Uppercase(SgIngredientes.rows[SgIngredientes.row].strings[0]) = 'I') and
      (Length(SgIngredientes.rows[SgIngredientes.row].strings[0]) = 1) and
      (SgIngredientes.col = 1) and
      (SgIngredientes.rows[SgIngredientes.row].strings[1] <> '') then
    begin
      Val(SgIngredientes.rows[SgIngredientes.row].strings[1], i, Code);
      if Code <> 0 then
      begin
        ShowMessage('Código debe ser Numérico');
        SgIngredientes.col := 0;
        GCol := 0;
        SgIngredientes.rows[SgIngredientes.row].strings[1] := '';
      end
      else
      begin

        // BY HSB
        if articuloprecioencero(SgIngredientes.rows[SgIngredientes.row]
          .strings[1]) then
        begin
          ShowMessage('El articulo posee costo 0 !.');
          SgIngredientes.rows[SgIngredientes.row].strings[1] := '';
          GCol := 0;
          exit;
        end;

        if articuloinactivo(SgIngredientes.rows[SgIngredientes.row].strings[1])
        then
        begin
          ShowMessage('El articulo esta inactivo!.');
          GCol := 0;
          exit;
        end;

        s := 'select id_articulo,nombre from articulo a ' + ' where ' +
          ' a.id_articulo=' + SgIngredientes.rows[SgIngredientes.row].strings[1]
          + ' and ' + ' id_artpadre is null and a.activo=1';
        PQueryADO(ModuloBD.qSS, s, 'o', 'Proceso Recetas:');
        if ModuloBD.qSS.recordcount >= 1 then
        begin
          SgIngredientes.rows[SgIngredientes.row].strings[2] :=
            ModuloBD.qSS.FieldByName('Nombre').AsString;
          Sw := True;
          swok := True;
        end;

        if Sw = True then // encontre articulo
        begin
          s := 'select c.id_unid_inventario from conversion_unid c, articulo a '
            + ' where a.Id_articulo=c.Id_articulo and a.activo=1 ' +
            ' and a.nombre=''' + SgIngredientes.rows[SgIngredientes.row].strings
            [2] + '''';
          PQueryADO(ModuloBD.qSS, s, 'o', 'Proceso Recetas:');
          id_art := ModuloBD.qSS.FieldByName('id_unid_inventario').asinteger;
          ModuloBD.qSS_QueryArt.Close;
          ModuloBD.qSS_QueryArt.SQL.Clear;
          ModuloBD.qSS_QueryArt.SQL.Add
            ('select u.Abrev from Unidad u where u.Id_unidad= ' +
            inttostr(id_art));
          ModuloBD.qSS_QueryArt.Open;
          Unidad.Clear;
          while not ModuloBD.qSS_QueryArt.Eof do
          begin
            Unidad.items.Add(ModuloBD.qSS_QueryArt.FieldByName('Abrev')
              .AsString);
            Unidad.text := ModuloBD.qSS_QueryArt.FieldByName('Abrev').AsString;
            SgIngredientes.rows[SgIngredientes.row].strings[4] :=
              ModuloBD.qSS_QueryArt.FieldByName('Abrev').AsString;
            ModuloBD.qSS_QueryArt.Next;
          end;
        end;
        Cont := 0;
        FilaActual := SgIngredientes.row;
        For j := 1 to SgIngredientes.RowCount - 1 do
          if (Trim(SgIngredientes.rows[FilaActual].strings[0])
            = Trim(SgIngredientes.rows[j].strings[0])) and
            (Trim(SgIngredientes.rows[FilaActual].strings[1])
            = Trim(SgIngredientes.rows[j].strings[1])) then
            Cont := Cont + 1;

        if Cont > 1 then
        begin
          ShowMessage('Este Artículo, ya fue ingresado en el' + chr(13) +
            'detalle del Consumo Directo. Favor Corriga el problema' + chr(13) +
            'eliminando la FILA resaltada.!!');
          Eliminar.SetFocus;
          Eliminar.click;
          SgIngredientes.col := 0;
          GCol := 0;
          MANDA_A_ELIMINAR := True;
          exit;
        end;
        // Fin....

        SgIngredientes.col := 2;
        SgIngredientes.SetFocus;
      end;
    end;
    if (Uppercase(SgIngredientes.rows[SgIngredientes.row].strings[0]) = 'R') and
      (Length(SgIngredientes.rows[SgIngredientes.row].strings[0]) = 1) and
      (SgIngredientes.col = 1) and
      (SgIngredientes.rows[SgIngredientes.row].strings[1] <> '') then
    begin

      { s := 'select si.id_articulo,cantidad,recetaxinv,porciones from receta_ingrediente si,'
        + ' receta s, conversion_unid c where s.id_receta=si.id_receta and' +
        ' c.id_articulo=si.id_articulo and ' + ' s.id_receta=' +
        SgIngredientes.rows[SgIngredientes.row].strings[1];
        qryexecute.Close;
        qryexecute.SQL.text := s;
        qryexecute.Open;
        if qryexecute.recordcount = 0 then
        begin
        ShowMessage
        ('Código de articulo no es una Receta. Por Favor Verifiquelo');
        SgIngredientes.col := 0;
        GCol := 0;
        exit;
        end; }

      Val(SgIngredientes.rows[SgIngredientes.row].strings[1], i, Code);
      if Code <> 0 then
      begin
        ShowMessage('Código debe ser Numérico');
        SgIngredientes.col := 0;
        GCol := 0;
        SgIngredientes.rows[SgIngredientes.row].strings[1] := '';
      end
      else
      begin
        tSSSubReceta.Open;
        tSSSubReceta.First;
        While (not tSSSubReceta.Eof) and (SwSub = false) do
        begin
          if (strtoint(SgIngredientes.rows[SgIngredientes.row].strings[1]))
            = (tSSSubRecetaID_RECETA.Value) then
          begin
            SgIngredientes.rows[SgIngredientes.row].strings[2] :=
              tSSSubReceta.FieldValues['Nombre'];
            SwSub := True;
            swok := True;
          end
          else
            tSSSubReceta.Next;
        end;
        if SwSub = True then
        begin
          tSSTUnidad.Open;
          tSSTUnidad.Edit;
          tSSTUnidad.First;
          While (not tSSTUnidad.Eof) and (Sw2 = false) do
            if tSSTUnidadID_UNIDAD.Value = tSSSubRecetaporciones.Value then
            begin
              SgIngredientes.rows[SgIngredientes.row].strings[4] := 'Unid';
              Sw2 := True;
            end
            else
              tSSTUnidad.Next;
        end;
        Cont := 0;
        FilaActual := SgIngredientes.row;
        For j := 1 to SgIngredientes.RowCount - 1 do
          if (Trim(SgIngredientes.rows[FilaActual].strings[0])
            = Trim(SgIngredientes.rows[j].strings[0])) and
            (Trim(SgIngredientes.rows[FilaActual].strings[1])
            = Trim(SgIngredientes.rows[j].strings[1])) then
            Cont := Cont + 1;

        if Cont > 1 then
        begin
          ShowMessage('Esta Receta, ya fue ingresado en el' + chr(13) +
            'detalle del Consumo Directo. Favor Corriga el problema' + chr(13) +
            'eliminando la FILA resaltada.!!');
          Eliminar.SetFocus;
          Eliminar.click;
          SgIngredientes.col := 0;
          MANDA_A_ELIMINAR := True;
          exit;
        end;
        // Fin....

        SgIngredientes.col := 2;
        SgIngredientes.SetFocus;
      end;
    end;
    if (Uppercase(SgIngredientes.rows[SgIngredientes.row].strings[0]) <> 'I')
      and (Uppercase(SgIngredientes.rows[SgIngredientes.row].strings[0]) <> 'R')
      or (SgIngredientes.rows[SgIngredientes.row].strings[0] = '') and
      (Length(SgIngredientes.rows[SgIngredientes.row].strings[0]) > 1) and
      (SgIngredientes.col = 0) then
    begin
      ShowMessage('Ingrese I(ingrediente) ó R(Receta) en Columna I/R');
      SgIngredientes.rows[SgIngredientes.row].strings[0] := '';
      SgIngredientes.col := 0;
      GCol := 0;
      SgIngredientes.SetFocus;
    end;
    if (SgIngredientes.col = 2) and
      (SgIngredientes.rows[SgIngredientes.row].strings[2] <> '') then
    begin
      if (Sw = false) and (SgIngredientes.rows[SgIngredientes.row].strings[0]
        = 'I') then
      begin

        Application.CreateForm(TFrmMArticulos, FrmMArticulos);

        FrmRecetas.SgIngredientes.Cells[5, SgIngredientes.row] := '';
        FrmMArticulos.Epatron.text := SgIngredientes.rows[SgIngredientes.row]
          .strings[2];
        FrmMArticulos.RadioButton2.Checked := True;
        { Inhabilitando botones del MENU }

        // 14/09/2023
        VALIDA_SINICIAL := True;

        if CREACION_ARTICULOS_DOC = false then
        begin

          FrmMArticulos.Nuevo.Enabled := false;
          FrmMArticulos.Editar.Enabled := false;
          FrmMArticulos.Borrar.Enabled := false;
          FrmMArticulos.Nuevo1.Enabled := false;
          FrmMArticulos.Editar1.Enabled := false;
          FrmMArticulos.Borrar1.Enabled := false;

        end
        else if CREACION_ARTICULOS_DOC = True then
        begin

          VALIDA_SINICIAL := False;
          FrmMArticulos.Nuevo.Enabled := True;
          FrmMArticulos.Editar.Enabled := false;
          FrmMArticulos.Borrar.Enabled := false;
          FrmMArticulos.Nuevo1.Enabled := True;
          FrmMArticulos.Editar1.Enabled := false;
          FrmMArticulos.Borrar1.Enabled := false;

        end;

        { ------------------------------------ }

        FrmMArticulos.ShowModal;
        FrmMArticulos.Epatron.text := '';

        // AKI VALIDAR EL NO INGRESO DOBLE POR NOMBRE
        // Validación en FILA, en caso que ingrese un artículo ya ingresado
        // validación más fina que al hecer click en el boton "Grabar"... by Alex

        // BY HSB
        if articuloprecioencero(SgIngredientes.rows[SgIngredientes.row]
          .strings[1]) then
        begin
          ShowMessage('El articulo posee costo 0 !.');
          SgIngredientes.rows[SgIngredientes.row].strings[1] := '';
          SgIngredientes.rows[SgIngredientes.row].strings[2] := '';
          SgIngredientes.rows[SgIngredientes.row].strings[4] := '';
          GCol := 0;
          exit;
        end;

        Cont := 0;
        FilaActual := SgIngredientes.row;
        For j := 1 to SgIngredientes.RowCount - 1 do
          if (Trim(SgIngredientes.rows[FilaActual].strings[0])
            = Trim(SgIngredientes.rows[j].strings[0])) and
            (Trim(SgIngredientes.rows[FilaActual].strings[1])
            = Trim(SgIngredientes.rows[j].strings[1])) then
            Cont := Cont + 1;

        if Cont > 1 then
        begin
          ShowMessage('Este Artículo, ya fue ingresado en el' + chr(13) +
            'detalle del Consumo Directo. Favor Corriga el problema' + chr(13) +
            'eliminando la FILA resaltada.!!');
          Eliminar.SetFocus;
          Eliminar.click;
          { FilPinta:=SgIngredientes.Row; //Fila a pinta en ROJO x Error
            ColPinta:=0;
            SgIngredientes.Repaint; }
          SgIngredientes.col := 0;
          GCol := 0;
          MANDA_A_ELIMINAR := True;
          exit;
        end;
        // Fin....
      end
      else if (SwSub = false) and
        (SgIngredientes.rows[SgIngredientes.row].strings[0] = 'R') then
      begin
        FrmRecetas.SgIngredientes.Cells[5, SgIngredientes.row] := '';
        Application.CreateForm(TFrmMRecetas, FrmMRecetas);
        FrmMRecetas.Epatron.text := SgIngredientes.rows[SgIngredientes.row]
          .strings[2];
        FrmMRecetas.RadioButton2.Checked := True;
        FrmMRecetas.ShowModal;
        FrmMRecetas.Epatron.text := '';
        FrmMRecetas.free;
        SgIngredientes.RowCount := SgIngredientes.RowCount - 1;
      end;
      // SgIngredientes.col:=3;
      SgIngredientes.SetFocus;
    end
    else if (SgIngredientes.col = 2) and
      (SgIngredientes.rows[SgIngredientes.row].strings[2] = '') then
    begin
      if (SgIngredientes.col = 2) and
        (SgIngredientes.rows[SgIngredientes.row].strings[0] = 'R') then
      begin
        FrmRecetas.SgIngredientes.Cells[5, SgIngredientes.row] := '';
        Application.CreateForm(TFrmMRecetas, FrmMRecetas);
        FrmMRecetas.ShowModal;
        FrmMRecetas.free;
        if SgIngredientes.rows[SgIngredientes.row].strings[2] <> '' then
          SgIngredientes.RowCount := SgIngredientes.RowCount - 1;
      end
      else if (SgIngredientes.col = 2) and
        (SgIngredientes.rows[SgIngredientes.row].strings[0] = 'I') then
      begin
        FrmRecetas.SgIngredientes.Cells[5, SgIngredientes.row] := '';
        if not chkActivarCodigoBarra.Checked then
          FrmMArticulos.ShowModal;
      end;
      if SgIngredientes.rows[SgIngredientes.row].strings[2] <> '' then
      begin
        SgIngredientes.col := 2;
        swok := True;
      end
      else
        SgIngredientes.col := 1;
      SgIngredientes.SetFocus;
    end;

    if (SgIngredientes.col = 3) then
    begin
      if (SgIngredientes.rows[SgIngredientes.row].strings[0] = '') then
      begin
        ShowMessage('Ingrese I(Ingrediente) ó R(Receta)');
        SgIngredientes.col := 0;
        SgIngredientes.SetFocus;
      end;
      if (SgIngredientes.rows[SgIngredientes.row].strings[1] = '') then
      begin
        ShowMessage('Ingrese Código');
        SgIngredientes.col := 0;
        SgIngredientes.SetFocus;
      end;
      if (SgIngredientes.rows[SgIngredientes.row].strings[2] = '') then
      begin
        ShowMessage('Ingrese Nombre');
        SgIngredientes.col := 1;
        SgIngredientes.SetFocus;
      end;

      // validar la cantidad - 30/01/2023
      if (SgIngredientes.rows[SgIngredientes.row].strings[3] = '0') then
      begin
        ShowMessage('La cantidad Debe ser mayor a Cero');
        SgIngredientes.rows[SgIngredientes.row].strings[3] := '1';
        SgIngredientes.SetFocus;
      end
      else begin

         s := 'select id_bodega from Bodega where nombre=''' + BOri.text + '''';
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         IdBodegaOrigen := ModuloBD.qSS.FieldByName('id_bodega').AsString;

         s := 'select cantidad from stock_bodega where id_bodega='+IdBodegaOrigen
             +' and id_articulo='+SgIngredientes.rows[SgIngredientes.row].strings[1];
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         CantidadEnBodega := ModuloBD.qSS.FieldByName('cantidad').AsFloat;
         CantidadSolicitada := StrToFloat(SgIngredientes.rows[SgIngredientes.row].strings[3]);

         if   CantidadSolicitada > CantidadEnBodega
         then begin

            ShowMessage('ERROR: La cantidad solicitada, es mayor de la cantidad que existe en bodega.'+chr(13)
                       +'Cantidad actual en bodega: '+FloatToStr(CantidadEnBodega)
                       +' '
                       +SgIngredientes.rows[SgIngredientes.row].strings[4]);

            SgIngredientes.rows[SgIngredientes.row].strings[3] := '';
            SgIngredientes.SetFocus;

            Exit;

         end;

      end;


      if (SgIngredientes.rows[SgIngredientes.row].strings[3] = '') then
      begin
        ShowMessage('Ingrese Cantidad');
        SgIngredientes.col := 2;
        SgIngredientes.SetFocus;
      end
      else
      begin
        UnidadChange(Sender);
        SgIngredientes.RowCount := SgIngredientes.RowCount + 1;
        SgIngredientes.row := SgIngredientes.row;
        SgIngredientes.col := 5;
        SgIngredientes.SetFocus;

        if chkActivarCodigoBarra.Checked then
          txtCodigo.SetFocus;
      end;

    end;

  end;
  if (SgIngredientes.col = 5) and (SgIngredientes.row.ToString <> '') then
  begin
    // BtnAgregar.Click;
    // SgIngredientes.SetFocus;
    // SgIngredientes.Col:=0;
    GCol := 0;

  end;

end;

procedure TFrmConsumoDirecto.UnidadChange(Sender: TObject);
Var
  costo: real;
  CantReceta, imp1, imp2: real;
  Entero: integer;
  SwEntero: Boolean;
  Largo: integer;
  cantidad: String;
  Numero, Code: integer;
begin
  if SgIngredientes.rows[SgIngredientes.row].strings[3] = '' then
    exit; // Si no se ha ingresado cantidad
  Entero := 1;
  SwEntero := True;
  Largo := (Length(SgIngredientes.rows[SgIngredientes.row].strings[3]));
  while (Entero <= Largo) and SwEntero do
  begin
    cantidad := SgIngredientes.rows[SgIngredientes.row].strings[3][Entero];
    if (cantidad <> '.') { and (Cantidad <> ',') } then
    begin
      Val(cantidad, Numero, Code);
      if (Code <> 0) then
        SwEntero := false
      else
        Inc(Entero);
    end
    else
      Inc(Entero);
  end;
  if SwEntero = false then
  begin
    ShowMessage('Ingrese sólo números');
    SgIngredientes.col := SgIngredientes.col - 1;
    SgIngredientes.rows[SgIngredientes.row].strings[3] := '';
    SgIngredientes.SetFocus;
  end
  else if (SgIngredientes.rows[SgIngredientes.row].strings[0] <> '') and
    (SgIngredientes.rows[SgIngredientes.row].strings[1] <> '') and
    (SgIngredientes.rows[SgIngredientes.row].strings[2] <> '') then
  begin
    CantReceta := StrToFloat(SgIngredientes.rows[SgIngredientes.row]
      .strings[3]);
    if (SgIngredientes.rows[SgIngredientes.row].strings[0] = 'I') then
      with ModuloBD.qSS_QueryArt do
      begin
        SQL.Clear;
        SQL.Add(' select a.impuesto1,a.impuesto2,a.id_articulo, c.InvXCompra,c.RecetaXInv, a.Precio from conversion_unid c, articulo a'
          + ' where a.Id_articulo=c.Id_articulo and a.activo=1 ' +
          ' and a.id_articulo=' + SgIngredientes.rows[SgIngredientes.row]
          .strings[1]);
        Open;
        // Agrego artículo a la receta
        imp1 := FieldByName('impuesto1').asinteger / 100;
        imp2 := FieldByName('impuesto2').asinteger / 100;
        costo := CantReceta * FieldByName('Precio').AsFloat;
        SgIngredientes.rows[SgIngredientes.row].strings[5] :=
          Format('%12.2f', [costo]);
        Close;
      end;
    if (SgIngredientes.rows[SgIngredientes.row].strings[0] = 'R') then
      with ModuloBD.qSS_QueryArt do
      begin
        SQL.Clear;
        SQL.Add(' select * from Receta where id_receta=' + SgIngredientes.rows
          [SgIngredientes.row].strings[1]);
        Open;
        // Agrego artículo a la receta
        costo := CantReceta * FnCostoSubReceta
          (strtoint(SgIngredientes.rows[SgIngredientes.row].strings[1]));
        SgIngredientes.rows[SgIngredientes.row].strings[5] :=
          Format('%12.2f', [costo]);
        Close;
      end;
    SgIngredientes.col := 3;
    BtnAgregar.SetFocus;
  end;
end;

procedure TFrmConsumoDirecto.FormCreate(Sender: TObject);
var
  StringList: TStrings;
  s: string;
begin
  Imprimo_CD := false;
  inherited;

  { TODO : Consumo directo de Subrecetas. }
  StringList := TStringList.Create;
  with StringList do
  begin
    Add('I/R');
    Add('Código');
    Add('Nombre');
    Add('Cantidad');
    Add('Unidad');
    Add('Costo');

  end;
  SgIngredientes.rows[0] := StringList;
  StringList.free;
  GCol := 0;
  GRow := 1;
  swok := false;
  LlenarCombo(BOri, 'Bodega where id_bodega>0 and merma <>1', 'Nombre');
  LlenarCombo(BDest, 'centro_gasto', 'Nombre');

  // BY HSB
  s := 'select codigo,valor,activo from parametro where codigo=248';
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.SQL.Clear;
  ModuloBD.qSS_Query1.SQL.Add(s);
  ModuloBD.qSS_Query1.Open;

  if ModuloBD.qSS_Query1.FieldByName('valor').asinteger = 1 then
  begin
    s := 'select diafiscal from conf_sistema ';
    ModuloBD.qSS_Query1.Close;
    ModuloBD.qSS_Query1.SQL.Clear;
    ModuloBD.qSS_Query1.SQL.Add(s);
    ModuloBD.qSS_Query1.Open;

    Fecha.date := ModuloBD.qSS_Query1.FieldByName('diafiscal').AsDateTime;

  end
  else
  begin
    Fecha.date := date;
  end;

  Imprimir_Reporte := 0;
end;

procedure TFrmConsumoDirecto.FormActivate(Sender: TObject);
var
  s: string;
  sg: TStringList;
begin
  FilPinta := -1;
  ColPinta := -1;
end;

Function FnUltimoCostoArt(id_articulo: integer): real;
var
  squery: string;
begin
  squery := 'select precio from articulo where activo=1 and id_articulo=' +
    inttostr(id_articulo);
  PQueryADO(ModuloBD.qSS3, squery, 'o',
    'Edición Artículo:seleccionando max secuencia');
  If not ModuloBD.qSS3.Eof then
    FnUltimoCostoArt := ModuloBD.qSS3.FieldByName('precio').AsFloat
  else
    FnUltimoCostoArt := 0;
end;

procedure TFrmConsumoDirecto.DescomponeXReceta(const Id_Receta: string; cant: real);
var

   s, IdComision : string;
   id_articulo, borigen, bdestino: integer;
   cantidad, Cant_Rec, RecetaXInv, total, CostoArt: real;

begin

   s := 'select id_bodega from Bodega where nombre='''+BOri.text+'''';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Proceso Recetas:');

   borigen := ModuloBD.qSS.FieldByName('id_bodega').asinteger;

   s := 'select id_centroIngreso from centro_Ingreso where nombre='''+BDest.text+'''';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Proceso Recetas:');

   bdestino := ModuloBD.qSS.FieldByName('id_centroIngreso').asinteger;

   s := 'select si.id_articulo, cantidad, recetaxinv, porciones '
       +'from receta_ingrediente si, receta s, conversion_unid c '
       +'where s.id_receta=si.id_receta and c.id_articulo=si.id_articulo and s.id_receta='+Id_Receta;
   PQueryADO(ModuloBD.qSS1, s, 'o', 'Proceso Recetas:');

   while not ModuloBD.qSS1.Eof do begin

      id_articulo := ModuloBD.qSS1.FieldByName('id_articulo').asinteger;
      Cant_Rec    := ModuloBD.qSS1.FieldByName('cantidad').AsFloat;
      RecetaXInv  := ModuloBD.qSS1.FieldByName('recetaxinv').AsFloat;
      cantidad    := cant * Cant_Rec / (ModuloBD.qSS1.FieldByName('porciones').asinteger * RecetaXInv);
      CostoArt    := FnUltimoCostoArt(id_articulo);
      total       := cantidad * CostoArt;

      s := 'insert into detalle_consumo_directo (id_consumodirecto, id_articulo, cantidad, total,'
          +'costo, nombre_unidad, id_comision, centralizado) '
          +' values ( '
          +Id_ConsumoDirecto.text + ','
          +inttostr(id_articulo) + ','
          +Format('%12.2f', [cantidad]) + ','
          +Format('%12.2f', [total]) + ','
          +Format('%12.2f', [CostoArt]) + ','
          +'''' + FnBuscaUnidad(id_articulo) + ''','
          +'''' + ID_COMISION_CENTRALIZADO + ''','
          +'1)';
      PQueryADO(ModuloBD.qSS, s, 'e', 'Insertando en Consumo_Directo');

      LogConsumoDirecto(s, 'Proceso: Inserta en Detalle_Consumo Directo');

      PConsumoArt(borigen,
                  bdestino,
                  cingresodest,
                  -1,
                  strtoint(Txt_IdMov.text),
                  id_articulo,
                  cantidad,
                  '',
                  BDest.text
                  );

      s := 'SELECT * FROM stock_bodega WHERE id_articulo=' + inttostr(id_articulo)
          +' AND id_bodega=' + inttostr(borigen);
      PQueryADO(ModuloBD.qSS2, s, 'o', 'Consumo Directo, StockBodega');

      if   ModuloBD.qSS2.Eof
      then PMovArtBodega(borigen, bdestino, id_articulo, cantidad * -1)
      else PMovArtBodega(borigen, bdestino, id_articulo, cantidad);

      ModuloBD.qSS1.Next;

   end;

end;

Procedure TFrmConsumoDirecto.DescomponeXRecetaEdicion(Const Id_Receta: String;
  cant: real; Tipo: String);
Var
  s: string;
  id_articulo, borigen, bdestino: integer;
  cantidad, Cant_Rec, RecetaXInv, total, CostoArt: real;

begin
  s := 'select id_bodega from Bodega where nombre=''' + BOri.text + '''';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Proceso Recetas:');
  borigen := ModuloBD.qSS.FieldByName('id_bodega').asinteger;

  s := 'select id_centroIngreso from centro_Ingreso where nombre=''' +
    BDest.text + '''';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Proceso Recetas:');
  bdestino := ModuloBD.qSS.FieldByName('id_centroIngreso').asinteger;

  s := 'select si.id_articulo,cantidad,recetaxinv,porciones from receta_ingrediente si,'
    + ' receta s, conversion_unid c where s.id_receta=si.id_receta and' +
    ' c.id_articulo=si.id_articulo and ' + ' s.id_receta=' + Id_Receta;
  PQueryADO(ModuloBD.qSS1, s, 'o', 'Proceso Recetas:');
  while not ModuloBD.qSS1.Eof do
  begin
    id_articulo := ModuloBD.qSS1.FieldByName('id_articulo').asinteger;
    Cant_Rec := ModuloBD.qSS1.FieldByName('cantidad').AsFloat;
    RecetaXInv := ModuloBD.qSS1.FieldByName('recetaxinv').AsFloat;
    cantidad := cant * Cant_Rec / (ModuloBD.qSS1.FieldByName('porciones')
      .asinteger * RecetaXInv);
    CostoArt := FnUltimoCostoArt(id_articulo);
    total := cantidad * CostoArt;

    PConsumoArt(borigen, bdestino, cingresodest, -1, strtoint(Txt_IdMov.text),
      id_articulo, cantidad, Tipo, BDest.text);

    s := 'SELECT * FROM stock_bodega WHERE id_articulo=' + inttostr(id_articulo)
      + ' AND id_bodega=' + inttostr(borigen);
    PQueryADO(ModuloBD.qSS2, s, 'o', 'Consumo Directo, StockBodega');

    If ModuloBD.qSS2.Eof then
      PMovArtBodega(borigen, bdestino, id_articulo, cantidad * -1)
    else
      PMovArtBodega(borigen, bdestino, id_articulo, cantidad);

    // Actualizo la DetMovArt
    s := 'update detmovart set cpp_recalculado = costounit,' +
      ' stock_total_oculto = enStock, nmov = ' + eid_mov.text +
      ' where id_mov = ' + Txt_IdMov.text + ' and id_articulo = ' +
      inttostr(id_articulo);

    // BY HSB
    LogConsumoDirecto(s, 'Proceso: Inserta en Detmovart');

    PQueryADO(ModuloBD.qSS_Q2, s, 'e',
      'Actualizando campos ocultos de la detmovart');
    // ----------------------

    ModuloBD.qSS1.Next;
  end;
end;


procedure TFrmConsumoDirecto.DescomponeXRecetaSinMov(const Id_Receta: string; cant: real);
var

  s, IdComision : string;
  id_articulo, borigen, bdestino: integer;
  cantidad, Cant_Rec, RecetaXInv, total, CostoArt: real;

begin

   s := 'select si.id_articulo, cantidad, recetaxinv, porciones '
       +'from receta_ingrediente si, receta s, conversion_unid c '
       +'where s.id_receta=si.id_receta and c.id_articulo=si.id_articulo and s.id_receta='+Id_Receta;
   PQueryADO(ModuloBD.qSS1, s, 'o', 'Proceso Recetas:');

   while not ModuloBD.qSS1.Eof do begin

      id_articulo := ModuloBD.qSS1.FieldByName('id_articulo').asinteger;
      Cant_Rec    := ModuloBD.qSS1.FieldByName('cantidad').AsFloat;
      RecetaXInv  := ModuloBD.qSS1.FieldByName('recetaxinv').AsFloat;
      cantidad    := cant * Cant_Rec / (ModuloBD.qSS1.FieldByName('porciones').asinteger * RecetaXInv);
      CostoArt    := FnUltimoCostoArt(id_articulo);
      total       := cantidad * CostoArt;

      s := 'insert into detalle_consumo_directo (id_consumodirecto, id_articulo, cantidad, total, costo,'
          +'nombre_unidad, id_comision, centralizado) '
          +' values ( '
          +Id_ConsumoDirecto.text + ','
          +inttostr(id_articulo) + ','
          +Format('%12.2f', [cantidad]) + ','
          +Format('%12.2f', [total]) + ','
          +Format('%12.2f', [CostoArt]) + ','
          +''''+FnBuscaUnidad(id_articulo)+''','
          +''''+ID_COMISION_CENTRALIZADO+''','
          +'1)';

      PQueryADO(ModuloBD.qSS, s, 'e', 'Insertando en Consumo_Directo');

      LogConsumoDirecto(s, 'Proceso: Inserta en Detalle_Consumo Directo');

      ModuloBD.qSS1.Next;

   end;

end;

function TFrmConsumoDirecto.verificostock(idart, idbodega,
  canti: string): Boolean;
begin
  Result := false;
  ModuloBD.qSS4.Close;
  ModuloBD.qSS4.SQL.text := 'select cantidad from stock_bodega where id_bodega='
    + idbodega + ' and id_articulo=' + quotedstr(idart) + ' and cantidad >=' +
    canti + ' and cantidad<>0';
  ModuloBD.qSS4.Open;
  if ModuloBD.qSS4.recordcount > 0 then
    Result := True;
end;

procedure TFrmConsumoDirecto.BtnProcesarClick(Sender: TObject);
var

  i, borigen, bdestino, id_articulo, id_subreceta, id_mov, mov, Id_MovNuevaFila, Id_MovEliminado,
  fila, Id_MovEdicion, IdMovCD, id_turno, bodega_origen, bodega_destino, movimiento, id_centro_ingreso,
  IdArtModificado : integer;

  cant, enstock, Cant_Rec, RecetaXInv, Diferencia, cantunid, costoactual : real;

  s, Id_Operador, squery, Tipo1, Tipo2, Cant1, Cant2, bod_origen, bod_destino, id_bodega, TipoMov,
  id_cliente, IdComision : string;

  Fila_Nueva, InserteEliminacion, sqlOK, detallevacio: boolean;

begin

   inherited;
   BtnProcesar.Enabled := false;

   detallevacio := True;

   for i := 1 to SgIngredientes.RowCount do begin

      if   SgIngredientes.rows[i].strings[1] <> ''
      then detallevacio := false;

   end;

   if detallevacio then begin

      ShowMessage('No se puede Grabar un Consumo Directo con detalle vacio!.');
      BtnProcesar.Enabled := True;
      exit;

   end;

   for i := 1 to SgIngredientes.RowCount do

   if SgIngredientes.rows[i].strings[0] <> '' then

   if SgIngredientes.rows[i].strings[3] = '' then begin

      ShowMessage('ERROR: Existe una fila de la grilla, con cantidad en blanco.');
      BtnProcesar.Enabled := True;
      Exit;

   end;

   s := 'select id_bodega from Bodega where nombre=''' + BOri.text + '''';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Proceso Recetas:');

   borigen := ModuloBD.qSS.FieldByName('id_bodega').asinteger;

   sinstock := false;

   for i := 1 to SgIngredientes.RowCount do begin

      if SgIngredientes.Cells[1, i] <> '' then begin

         if not verificostock(SgIngredientes.Cells[1, i], inttostr(borigen), SgIngredientes.Cells[3, i]) then begin

            ShowMessage('El Artículo "' + SgIngredientes.Cells[2, i] + '" no tiene stock suficiente en la bodega origen. Verifiquelo!.');
            sinstock := True;
            BtnProcesar.Enabled := True;
            exit;

         end;

      end;

   end;

   ModuloBD.bd_sqlserver.BeginTrans;

   try

      BtnProcesar.Enabled := false;

      if   (CB_cliente.text <> '')
      then id_cliente := inttostr(CB_cliente.KeyValue)
      else id_cliente := '0';

      if (BOri.text = '') or (BDest.text = '') then begin

         ShowMessage('Debe especificar Bodega y Centro Ingreso para el consumo');
         BOri.SetFocus;
         BtnProcesar.Enabled := True;
         exit;

      end;

      s := 'select id_bodega from Bodega where nombre=''' + BOri.text + '''';

      if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
      then Exit;

      borigen := ModuloBD.qSS.FieldByName('id_bodega').asinteger;

      s := 'select id,id_centroingreso from centro_gasto where nombre='+quotedstr(BDest.text);

      if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Proceso Recetas:'))
      then Exit;

      bdestino := ModuloBD.qSS.FieldByName('id').asinteger;

      cingresodest := ModuloBD.qSS.FieldByName('id_centroingreso').asinteger;

      RevisaArregloEliminacion;

      if not(EdicionVale) then begin

        FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

        s := 'insert into movart (tipo,fecha,descripcion,borigen,bdestino,id_comision,centralizado) values ('
            +'42,' // Consumos Directos
            +'''' + DateToStr(Fecha.date) + ''','
            +'''Consumos Directos BOrigen: ' + BOri.text
            +' BDestino: ' + BDest.text + ''','
            +'''' + BOri.text + ''','
            +'''' + BDest.text + ''','
            +'''' + ID_COMISION_CENTRALIZADO + ''','
            +'1)';

        if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt'))
        then Exit;

        s := 'SELECT SCOPE_IDENTITY() AS ultimo';

        if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt'))
        then Exit;

        id_mov := ModuloBD.qSS.FieldByName('ultimo').asinteger;

        Txt_IdMov.text := inttostr(id_mov);

        s := 'select id_operador from operador where login = '''  + MainForm.login + '''';

        if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Ingresando transferencia'))
        then Exit;

        Id_Operador := ModuloBD.qSS.FieldByName('id_operador').AsString;

        if FnExistenCD > 0 then begin

          NuevoId := false;

          s := 'insert into consumo_directo (id_mov, id_bodega, id_centrogasto, id_centroingreso,'
              +'id_cliente, comentario, fecha, ID_OPERADOR, HORA, id_comision, centralizado) '
              +' values ( '
              + Txt_IdMov.text + ','
              + inttostr(borigen) + ','
              + inttostr(bdestino) + ','
              + inttostr(cingresodest) + ','
              + id_cliente + ','
              + '''' + comentario.text + ''','
              + quotedstr(Fechabd(Fecha.date)) + ','
              + Id_Operador + ','
              + quotedstr(FormatDateTime('HH:nn:ss', time)) + ','
              + '''' + ID_COMISION_CENTRALIZADO + ''','
              + '1)';

        end
        else begin

          NuevoId := True;

          s := 'insert into consumo_directo (id_mov, id_bodega, id_centrogasto, id_centroingreso,'
              +'id_cliente, comentario, fecha, ID_OPERADOR, HORA, id_comision, centralizado) '
              +' values ( '
              + Txt_IdMov.text + ','
              + inttostr(borigen) + ','
              + inttostr(bdestino) + ','
              + inttostr(cingresodest) + ','
              + id_cliente + ','
              + '''' + comentario.text + ''','
              + quotedstr(Fechabd(Fecha.date)) + ','
              + Id_Operador + ','
              + quotedstr(FormatDateTime('HH:nn:ss', time)) + ','
              + '''' + ID_COMISION_CENTRALIZADO + ''','
              + '1)';

        end;

        LogConsumoDirecto(s, 'Proceso: Inserta en Consumo Directo');

        if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Insertando en Consumo_Directo'))
        then Exit;

        if   NuevoId
        then Id_ConsumoDirecto.text := inttostr(FnIdCD)
        else begin

           s := 'SELECT SCOPE_IDENTITY() AS ultimo';

           if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt'))
           then Exit;

           Id_ConsumoDirecto.text := inttostr(ModuloBD.qSS.FieldByName('ultimo').asinteger);

        end;

        for i := 1 to SgIngredientes.RowCount - 1 do

        if SgIngredientes.rows[i].strings[0] <> '' then

        if (SgIngredientes.rows[i].strings[0] = 'I') then begin

           if SgIngredientes.rows[i].strings[1] = '' then begin

              ShowMessage(' Debe Completar la informacion del articulo');
              exit;

           end;

           if SgIngredientes.rows[i].strings[3] = '' then begin

              ShowMessage(' Debe Completar la informacion del articulo');
              exit;

           end;

           id_articulo := strtoint(SgIngredientes.rows[i].strings[1]);
           cant := StrToFloat(SgIngredientes.rows[i].strings[3]);
           total := StrToFloat(SgIngredientes.rows[i].strings[5]);

           s := 'insert into detalle_consumo_directo (id_consumodirecto, id_articulo, cantidad, total,'
               +'costo, nombre_unidad, id_comision, centralizado) '
               +' values ( '
               +Id_ConsumoDirecto.text + ','
               +inttostr(id_articulo) + ','
               +Format('%12.2f', [cant]) + ','
               +Format('%12.2f', [total]) + ','
               +Format('%12.2f', [total / cant]) + ','
               +'''' + FnBuscaUnidad(id_articulo) + ''','
               +'''' + ID_COMISION_CENTRALIZADO + ''','
               +'1)';

           LogConsumoDirecto(s, 'Proceso: Inserta en Detalle_Consumo Directo');

           if   not(PQueryADO(ModuloBD.qSS, s, 'e', ''))
           then Exit;

           PConsumoArt(borigen, bdestino, cingresodest, -1, id_mov, id_articulo, cant, '', BDest.text);

           s := 'SELECT * FROM stock_bodega WHERE id_articulo='+inttostr(id_articulo)
               +' AND id_bodega=' + inttostr(borigen);

           if   not(PQueryADO(ModuloBD.qSS2, s, 'o', 'Consumo Directo, StockBodega'))
           then Exit;

           if   ModuloBD.qSS2.Eof
           then PMovArtBodega(borigen, bdestino, id_articulo, cant * -1)
           else PMovArtBodega(borigen, bdestino, id_articulo, cant);

        end
        else
        if   (SgIngredientes.rows[i].strings[0] = 'R')
        then DescomponeXReceta(SgIngredientes.rows[i].strings[1], StrToFloat(SgIngredientes.rows[i].strings[3]));

        insertofolioinventario := false;

        repeat

          ModuloBD.qSS_Query1.Close;

          s := 'insert into folio_inventario (ID_DOCUMENTO, ID_MOV, ID_TIPO_REGISTRO, DESCRIPCION, FECHA) values ('
              +Id_ConsumoDirecto.text + ','
              +Txt_IdMov.text + ','
              + '42,'
              +quotedstr('Consumo Directo') + ','
              +quotedstr(Fechabd(Fecha.date))
              +')';

          ModuloBD.qSS_Query1.SQL.text := s;

          ModuloBD.qSS_Query1.ExecSQL;

          ModuloBD.qryexecute.Close;

          ModuloBD.qryexecute.SQL.text := 'select ID_DOCUMENTO from folio_inventario where ID_DOCUMENTO='+Id_ConsumoDirecto.text;

          ModuloBD.qryexecute.Open;

          if   ModuloBD.qryexecute.recordcount > 0
          then insertofolioinventario := True;

        until insertofolioinventario;

        ModuloBD.qSS_Q2.Close;
        ModuloBD.qSS_Q2.SQL.Clear;
        ModuloBD.qSS_Q2.SQL.Add('select id_operador from operador where login = ''' + MainForm.login + '''');
        ModuloBD.qSS_Q2.Open;

        Id_Operador := ModuloBD.qSS_Q2.FieldByName('id_operador').AsString;

        FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

        id_turno := FnSelectTurno;

        if   GetIP(Host, IP, Err)
        then IP := IP
        else IP := '';

        ModuloBD.qSS_Q2.SQL.Clear;

        s := 'id_operador: ' + Id_Operador + #13#10
            +'login: ' + MainForm.login + #13#10
            +'id_tipo_registro: ' + inttostr(42) + #13#10
            +'N_registro: ' + Txt_IdMov.text + #13#10
            +'fecha: ' + FormatDateTime('yyyy-mm-dd', date) + #13#10
            +'observacion: Ingresa Consumo Directo N° ' + Id_ConsumoDirecto.text + #13#10
            +'hora: ' + TimeToStr(time) + #13#10
            +'turno: ' + inttostr(id_turno) + #13#10
            +'NUMERO_IP:' + IP;

        LogConsumoDirecto(s, 'Proceso: Antes de Insertar en operador_transaccion');

        ModuloBD.qSS_Q2.SQL.Add('insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro,'
                               +'fecha, observacion, hora, turno, NUMERO_IP) '
                               +' values ('
                               +Id_Operador + ','
                               +''''+ MainForm.login + ''','
                               +inttostr(42) + ','
                               +Txt_IdMov.text + ','
                               +'''' + FormatDateTime('yyyy-mm-dd', date) + ''','
                               +'''Ingresa Consumo Directo N° ' + Id_ConsumoDirecto.text + ''','
                               +'''' + TimeToStr(time) + ''','
                               +inttostr(id_turno) + ','
                               +'''' + IP + ''')'
                               );

        s := ModuloBD.qSS_Q2.SQL.text;

        ModuloBD.qSS_Q2.ExecSQL;

        LogConsumoDirecto(s, 'Proceso: Insertar en operador_transaccion');
        Imprimir_Reporte := 42;

      end
      else begin

        if EditaGrillas then begin

          FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

          s := 'insert into movart (tipo,fecha,descripcion,borigen,bdestino,id_comision,centralizado) values ('
              +'43,'
              +'''' + DateToStr(Fecha.date) + ''','
              +'''Edita Consumo Directo Nº ' + eid_mov.text + ''','
              +'''' + BOri.text + ''','
              +'''' + BDest.text + ''','
              +'''' + ID_COMISION_CENTRALIZADO + ''','
              +'1)';
          PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

          s := 'SELECT SCOPE_IDENTITY() AS ultimo';
          PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');

          Id_MovEdicion := ModuloBD.qSS.FieldByName('ultimo').asinteger;
          Txt_IdMov.text := inttostr(Id_MovEdicion);
          InserteEliminacion := false;

          IdMovCD := strtoint(Trim(eid_mov.text));

          for i := 1 to SgIngredientes.RowCount - 1 do begin

            if SgIngredientes.rows[i].strings[0] <> '' then begin

              if SgIngredientes.rows[i].strings[1] = '' then begin

                ShowMessage(' Validar el ingreso de los articulos ');
                BtnProcesar.Enabled := True;
                exit;

              end;

              if SgIngredientes.rows[i].strings[3] = '' then begin

                ShowMessage(' Reingresar Cantidad ');
                BtnProcesar.Enabled := True;
                exit;

              end;

              id_articulo := strtoint(SgIngredientes.rows[i].strings[1]);
              cant := StrToFloat(SgIngredientes.rows[i].strings[3]);

              if (Flag.Caption <> '-1') and not(InserteEliminacion) then begin

                for fila := 0 to strtoint(Flag.Caption) - 1 do

                if A_ELIMINAR[fila].id_articulo <> 0 then begin

                   if VerificaNotaAjuste(A_ELIMINAR[fila].id_articulo, IdMovCD) then begin

                      s := 'update DetMovArt set borigen=concat(''[E]-'',borigen)'
                          +' where id_mov='+inttostr(IdMovCD)
                          +' and id_articulo='+inttostr(A_ELIMINAR[fila].id_articulo);

                      LogConsumoDirecto(s, 'Proceso: Edicion en Detmovart');

                      if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                      then exit;

                   end
                   else begin

                     CostoPP := RecalculaCPP(A_ELIMINAR[fila].id_articulo, IdMovCD);

                     s := 'select preciounit, costounitant, cant, id_bodorigen, id_boddestino, id_centroingreso, borigen,bdestino, id_bodega from detmovart '
                         +' where id_articulo='+inttostr(A_ELIMINAR[fila].id_articulo)
                         +' and id_mov='+inttostr(IdMovCD);

                     if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'o', ''))
                     then Exit;

                     precio_unit := ModuloBD.qSS_Q2.FieldByName('preciounit').AsFloat;
                     cpp_anterior := ModuloBD.qSS_Q2.FieldByName('costounitant').AsFloat;
                     cantidad_eliminada := ModuloBD.qSS_Q2.FieldByName('cant').AsFloat;
                     bodega_origen := ModuloBD.qSS_Q2.FieldByName('id_bodorigen').asinteger;
                     bodega_destino := ModuloBD.qSS_Q2.FieldByName('id_boddestino').asinteger;
                     id_centro_ingreso := ModuloBD.qSS_Q2.FieldByName('id_centroingreso').asinteger;
                     bod_origen := ModuloBD.qSS_Q2.FieldByName('borigen').AsString;
                     bod_destino := ModuloBD.qSS_Q2.FieldByName('bdestino').AsString;
                     id_bodega := ModuloBD.qSS_Q2.FieldByName('id_bodega').AsString;
                     En_stock := StockOculto(A_ELIMINAR[fila].id_articulo);
                     movimiento := 1;
                     Saldo_en_bodega := FnSaldoArtBod(A_ELIMINAR[fila].id_articulo, strtoint(id_bodega)) + cantidad_eliminada;
                     total := Saldo_en_bodega * CostoPP;
                     CostoArt := CostoPP;
                     CostoArtant := CostoArt;
                     stock_ant := Saldo_en_bodega;

                     s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo='+inttostr(A_ELIMINAR[fila].id_articulo);
                     ModuloBD.qSS4.SQL.Clear;
                     ModuloBD.qSS4.SQL.Add(s);
                     ModuloBD.qSS4.Open;

                     ModuloBD.qSS4.First;

                     while not ModuloBD.qSS4.Eof do begin

                       s := 'select RECETAXINV from conversion_unid where id_articulo='
                         + inttostr(A_ELIMINAR[fila].id_articulo);
                       ModuloBD.qSS2.SQL.Clear;
                       ModuloBD.qSS2.SQL.Add(s);
                       ModuloBD.qSS2.Open;

                       cantunid := ModuloBD.qSS4.FieldByName('cantidad').AsFloat / ModuloBD.qSS2.FieldByName('RECETAXINV').AsFloat;
                       costoactual := CostoArt * cantunid;

                       ModuloBD.qryexecute.Close;

                       ModuloBD.qryexecute.SQL.text := 'update receta_ingrediente set costo='+n2bd(costoactual)
                                                      +' where id_articulo='+inttostr(A_ELIMINAR[fila].id_articulo)
                                                      +' and id_receta='+inttostr(ModuloBD.qSS4.FieldByName('id_receta').asinteger);
                       ModuloBD.qryexecute.ExecSQL;

                       s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='+inttostr(ModuloBD.qSS4.FieldByName('id_receta').asinteger);
                       ModuloBD.qSS2.SQL.Clear;
                       ModuloBD.qSS2.SQL.Add(s);
                       ModuloBD.qSS2.Open;

                       ModuloBD.qryexecute.Close;
                       ModuloBD.qryexecute.SQL.text := 'update receta set costoporcion='+n2bd(ModuloBD.qSS2.FieldByName('elcostoporcion').AsFloat)
                                                      +' where id_receta='+inttostr(ModuloBD.qSS4.FieldByName('id_receta').asinteger);
                       ModuloBD.qryexecute.ExecSQL;

                       ModuloBD.qSS4.Next;

                     end;

                     squery := 'insert into detMovArt (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant, enstock, id_bodOrigen,'
                              +'id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt, CostoUnit,StockAnt,id_bodega, id_centroingreso,'
                              +'borigen, bdestino, id_comision, centralizado) values ('
                              + inttostr(Id_MovEdicion) + ','
                              + '43,'
                              + inttostr(IdMovCD) + ','
                              + inttostr(A_ELIMINAR[fila].id_articulo) + ','
                              + n2bd(precio_unit) + ','
                              + n2bd(cantidad_eliminada) + ','
                              + n2bd(En_stock) + ','
                              + inttostr(bodega_origen) + ','
                              + inttostr(bodega_destino) + ','
                              + inttostr(movimiento) + ','
                              + FloatToStr(Saldo_en_bodega) + ','
                              + n2bd(cantidad_eliminada) + ','
                              + '0,'
                              + Format('%12.2f', [total]) + ','
                              + Format('%12.2f', [cpp_anterior]) + ','
                              + Format('%12.2f', [CostoArt]) + ','
                              + Format('%12.2f', [stock_ant]) + ','
                              + id_bodega + ','
                              + inttostr(id_centro_ingreso) + ','
                              + '''[R]-ElimFila C.Directo: ' + inttostr(IdMovCD) + ''','''
                              + bod_destino + ''','
                              + '''' + ID_COMISION_CENTRALIZADO + ''','
                              + '1)';

                     LogConsumoDirecto(squery, 'Proceso: Inserta en Detmovart');

                     if   not(PQueryADO(ModuloBD.qSS_Q2, squery, 'e', ''))
                     then Exit;

                     s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad + ' + n2bd(cantidad_eliminada)
                         +' where id_articulo='+inttostr(A_ELIMINAR[fila].id_articulo)
                         +' and id_bodega=' + id_bodega;

                     if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                     then Exit;

                     s := 'update detmovart set cpp_recalculado = ' + Format('%12.2f', [CostoArt]) + ','
                         +'stock_total_oculto = ' + Format('%12.2f', [En_stock])
                         +' where id_mov = ' + inttostr(Id_MovEdicion) + ' and id_articulo = ' + inttostr(A_ELIMINAR[fila].id_articulo);

                     LogConsumoDirecto(s, 'Proceso: Inserta en Detmovart');

                     if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                     then Exit;

                   end;

                end;

                InserteEliminacion := True;

              end;

              if EsNuevo(inttostr(id_articulo)) then begin

                if (SgIngredientes.rows[i].strings[0] = 'I') then begin

                  id_articulo := strtoint(SgIngredientes.rows[i].strings[1]);
                  cant := StrToFloat(SgIngredientes.rows[i].strings[3]);
                  total := StrToFloat(SgIngredientes.rows[i].strings[5]);

                  TipoMov := '[R]-AgregaArt #CD: ' + inttostr(IdMovCD);

                  PConsumoArt(borigen,
                              bdestino,
                              cingresodest,
                              -1,
                              Id_MovEdicion,
                              id_articulo,
                              cant,
                              TipoMov,
                              BDest.text
                              );

                  s := 'SELECT * FROM stock_bodega WHERE id_articulo='+inttostr(id_articulo)
                      +' AND id_bodega=' + inttostr(borigen);

                  if   not(PQueryADO(ModuloBD.qSS2, s, 'o', ''))
                  then Exit;

                  if   ModuloBD.qSS2.Eof
                  then PMovArtBodega(borigen, bdestino, id_articulo, cant * -1)
                  else PMovArtBodega(borigen, bdestino, id_articulo, cant);

                  s := 'update detmovart set cpp_recalculado = costounit,'
                      +' stock_total_oculto = enStock, nmov = ' + inttostr(IdMovCD)
                      +' where id_mov='+inttostr(Id_MovEdicion)
                      +' and id_articulo='+inttostr(A_ELIMINAR[fila].id_articulo);

                  LogConsumoDirecto(s, 'Proceso: Inserta en Detmovart');

                  if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                  then Exit;

                end
                else
                if (SgIngredientes.rows[i].strings[0] = 'R') then begin

                   TipoMov := '[R]-AgregaArt #CD: ';
                   DescomponeXRecetaEdicion(SgIngredientes.rows[i].strings[1], StrToFloat(SgIngredientes.rows[i].strings[3]), TipoMov);

                end;

              end
              else begin

                IdArtModificado := strtoint(SgIngredientes.rows[i].strings[1]);
                cant := StrToFloat(SgIngredientes.rows[i].strings[3]);

                if VerificaNotaAjuste(IdArtModificado, IdMovCD) then begin

                  s := 'update DetMovArt set borigen=concat(''[E]-'',borigen)'
                      +' where id_mov='+inttostr(IdMovCD)+' and id_articulo='+inttostr(IdArtModificado);

                  LogConsumoDirecto(s, 'Proceso: Inserta en Detmovart');

                  if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Linea en detmovart [E]'))
                  then Exit;

                end
                else begin

                  CostoPP := RecalculaCPP(IdArtModificado, IdMovCD);
                  En_stock := StockOculto(IdArtModificado);

                  s := 'select preciounit, costounitant, id_bodorigen, id_boddestino, id_centroingreso, '
                      +'borigen, bdestino, id_bodega from detmovart where id_articulo='+inttostr(IdArtModificado)
                      +' and id_mov = ' + inttostr(IdMovCD);

                  if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'o', ''))
                  then Exit;

                  precio_unit := ModuloBD.qSS_Q2.FieldByName('preciounit').AsFloat;
                  cpp_anterior := ModuloBD.qSS_Q2.FieldByName('costounitant').AsFloat;
                  bodega_origen := ModuloBD.qSS_Q2.FieldByName('id_bodorigen').asinteger;
                  bodega_destino := ModuloBD.qSS_Q2.FieldByName('id_boddestino').asinteger;
                  id_centro_ingreso := ModuloBD.qSS_Q2.FieldByName('id_centroingreso').asinteger;
                  bod_origen := ModuloBD.qSS_Q2.FieldByName('borigen').AsString;
                  bod_destino := ModuloBD.qSS_Q2.FieldByName('bdestino').AsString;
                  id_bodega := ModuloBD.qSS_Q2.FieldByName('id_bodega').AsString;
                  movimiento := -1;
                  Saldo_en_bodega := FnSaldoArtBod(IdArtModificado, strtoint(id_bodega)) - cant;
                  Saldo_en_bodega := Saldo_en_bodega + FnCantidadAnterior(IdArtModificado);
                  total := Saldo_en_bodega * CostoPP;
                  CostoArt := CostoPP;
                  CostoArtant := cpp_anterior;
                  stock_ant := FnSaldoArtBod(IdArtModificado, strtoint(id_bodega));
                  En_stock := En_stock - cant;

                  s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo='+inttostr(IdArtModificado);

                  ModuloBD.qSS4.SQL.Clear;
                  ModuloBD.qSS4.SQL.Add(s);
                  ModuloBD.qSS4.Open;

                  ModuloBD.qSS4.First;

                  while not ModuloBD.qSS4.Eof do begin

                    s := 'select RECETAXINV from conversion_unid where id_articulo='+inttostr(IdArtModificado);

                    ModuloBD.qSS2.SQL.Clear;
                    ModuloBD.qSS2.SQL.Add(s);
                    ModuloBD.qSS2.Open;

                    cantunid := ModuloBD.qSS4.FieldByName('cantidad').AsFloat / ModuloBD.qSS2.FieldByName('RECETAXINV').AsFloat;
                    costoactual := CostoArt * cantunid;

                    ModuloBD.qryexecute.Close;

                    ModuloBD.qryexecute.SQL.text := 'update receta_ingrediente set costo=' + n2bd(costoactual)
                                                   +' where id_articulo=' + inttostr(IdArtModificado)
                                                   +' and id_receta=' + inttostr(ModuloBD.qSS4.FieldByName('id_receta').asinteger);

                    ModuloBD.qryexecute.ExecSQL;

                    s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='+inttostr(ModuloBD.qSS4.FieldByName('id_receta').asinteger);

                    ModuloBD.qSS2.SQL.Clear;
                    ModuloBD.qSS2.SQL.Add(s);
                    ModuloBD.qSS2.Open;

                    ModuloBD.qryexecute.Close;

                    ModuloBD.qryexecute.SQL.text := 'update receta set costoporcion='+n2bd(ModuloBD.qSS2.FieldByName('elcostoporcion').AsFloat)
                                                   +' where id_receta=' +inttostr(ModuloBD.qSS4.FieldByName('id_receta').asinteger);
                    ModuloBD.qryexecute.ExecSQL;

                    ModuloBD.qSS4.Next;

                  end;

                  squery := 'insert into detMovArt (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant, '
                           +'enstock, id_bodOrigen, id_bodDestino, mov, saldo, debe, haber, total,'
                           +'CostoUnitAnt, CostoUnit, StockAnt, id_bodega, id_centroingreso, borigen, '
                           +'bdestino, id_comision, centralizado) '
                           +' values ('
                           +inttostr(Id_MovEdicion) + ','
                           +'43,'
                           +inttostr(IdMovCD) + ','
                           +inttostr(IdArtModificado) + ','
                           +n2bd(precio_unit) + ','
                           +n2bd(cant) + ','
                           +n2bd(En_stock) + ','
                           +inttostr(bodega_origen) + ','
                           +inttostr(bodega_destino) + ','
                           +inttostr(movimiento) + ','
                           +FloatToStr(Saldo_en_bodega) + ','
                           +'0,'
                           +n2bd(cant) + ','
                           +Format('%12.2f', [total]) + ','
                           +Format('%12.2f', [cpp_anterior]) + ','
                           +Format('%12.2f', [CostoArt]) + ','
                           +Format('%12.2f', [stock_ant]) + ','
                           +id_bodega + ','
                           +inttostr(id_centro_ingreso) + ','
                           +'''[R]-EditaFila CDrcto: ' + inttostr(IdMovCD) + ''','''
                           +bod_destino + ''','
                           +''''+ID_COMISION_CENTRALIZADO+''','
                           +'1)';

                  LogConsumoDirecto(squery, 'Proceso: Inserta en Detmovart');

                  if   not(PQueryADO(ModuloBD.qSS_Q2, squery, 'e', ''))
                  then Exit;

                  s := 'update stock_bodega set subida_cloud=0, cantidad=' + n2bd(Saldo_en_bodega)
                      +' where id_articulo='+inttostr(IdArtModificado)
                      +' and id_bodega = ' + id_bodega;

                  if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                  then Exit;

                  s := 'update detmovart set cpp_recalculado = ' + Format('%12.2f', [CostoArt]) + ','
                      +' stock_total_oculto = ' + Format('%12.2f', [En_stock])
                      +' where id_mov='+inttostr(Id_MovEdicion) + ' and id_articulo='+inttostr(IdArtModificado);

                  LogConsumoDirecto(s, 'Proceso: Inserta en Detmovart');

                  if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                  then Exit;

                end;

              end;

            end;

          end;

          ModuloBD.qSS_Query1.Close;

          s := 'update folio_inventario set ID_MOV='+Txt_IdMov.text+' where ID_DOCUMENTO='+Id_ConsumoDirecto.text;

          ModuloBD.qSS_Query1.SQL.text := s;

          ModuloBD.qSS_Query1.ExecSQL;

        end
        else EdicionVale := false;

      end;

      s := 'select id_operador from operador where login='''+MainForm.login+'''';

      if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Ingresando transferencia'))
      then Exit;

      Id_Operador := ModuloBD.qSS.FieldByName('id_operador').AsString;

      if (EdicionVale) then begin

        s := 'update consumo_directo set comentario=' + quotedstr(comentario.text)
            +', ID_OPERADOR=' + Id_Operador
            +', HORA=' + quotedstr(FormatDateTime('HH:nn:ss', time))
            +', id_cliente=' + id_cliente
            +', id_mov= ' + inttostr(Id_MovEdicion)
            +', id_comision=''' + ID_COMISION_CENTRALIZADO + ''''
            +', centralizado=1 '
            +' where id_consumodirecto='+Id_ConsumoDirecto.text;

        LogConsumoDirecto(s, 'Proceso: Inserta en Consumo_Directo');

        if   not(PQueryADO(ModuloBD.qSS2, s, 'e', ''))
        then Exit;

        s := 'delete from detalle_consumo_directo where id_consumodirecto='+Id_ConsumoDirecto.text;

        if   not(PQueryADO(ModuloBD.qSS2, s, 'e', 'Elimino Detalle_Consumo_Directo'))
        then Exit;

        for i := 1 to SgIngredientes.RowCount - 1 do

        if SgIngredientes.rows[i].strings[0] <> '' then

        if SgIngredientes.rows[i].strings[0] = 'I' then begin

           s := 'insert into detalle_consumo_directo (id_consumodirecto, id_articulo, cantidad, total, '
               +'costo, nombre_unidad, id_comision, centralizado) '
               +' values ( '
               +Id_ConsumoDirecto.text + ','
               +SgIngredientes.rows[i].strings[1] + ','
               +SgIngredientes.rows[i].strings[3] + ','
               +SgIngredientes.rows[i].strings[5] + ','
               +Format('%12.2f', [StrToFloat(SgIngredientes.rows[i].strings[5]) / StrToFloat(SgIngredientes.rows[i].strings[3])]) + ','
               +'''' + FnBuscaUnidad(strtoint(SgIngredientes.rows[i].strings[1])) + ''','
               +'''' + ID_COMISION_CENTRALIZADO + ''','
               +'1)';

           LogConsumoDirecto(s, 'Proceso: Inserta en Detalle_Consumo Directo');

           if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Insertando en Consumo_Directo'))
           then Exit;

        end
        else DescomponeXRecetaSinMov(SgIngredientes.rows[i].strings[1], StrToFloat(SgIngredientes.rows[i].strings[3]));

        // OPERADOR TRANSACCION
        ModuloBD.qSS_Q2.Close;
        ModuloBD.qSS_Q2.SQL.Clear;
        ModuloBD.qSS_Q2.SQL.Add('select id_operador from operador where login='''+MainForm.login+'''');
        ModuloBD.qSS_Q2.Open;

        Id_Operador := ModuloBD.qSS_Q2.FieldByName('id_operador').AsString;

        FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

        id_turno := FnSelectTurno;

        if   GetIP(Host, IP, Err)
        then IP := IP
        else IP := '';

        s := 'id_operador: ' + Id_Operador + #13#10
            +'login: ' + MainForm.login + #13#10
            +'id_tipo_registro: ' + inttostr(43) + #13#10
            +'N_registro: ' + inttostr(Id_MovEdicion) + #13#10
            +'fecha: ' + FormatDateTime('yyyy-mm-dd', date) + #13#10
            +'observacion: EDITA Consumo Directo N° ' + Id_ConsumoDirecto.text + #13#10
            +'hora: ' + TimeToStr(time) + #13#10
            +'turno: ' + inttostr(id_turno) + #13#10
            +'NUMERO_IP:' + IP;

        LogConsumoDirecto(s, 'Proceso: Antes de Insertar en operador_transaccion');

        if (IP <> '') and (id_turno <> 0) then begin

          ModuloBD.qSS_Q2.SQL.Clear;

          ModuloBD.qSS_Q2.SQL.Add('insert into operador_transaccion (id_operador, login, id_tipo_registro, '
                                 +'N_registro, fecha, observacion, hora, turno, NUMERO_IP) values('
                                 + Id_Operador + ','
                                 + '''' + MainForm.login + ''','
                                 + inttostr(43) + ','
                                 + inttostr(Id_MovEdicion) + ','
                                 + '''' + FormatDateTime('yyyy-mm-dd', date) + ''','
                                 + '''EDITA Consumo Directo N° ' + Id_ConsumoDirecto.text + ''','
                                 + '''' + TimeToStr(time) + ''','
                                 + inttostr(id_turno) + ','
                                 + '''' + IP + ''')'
                                 );

          ModuloBD.qSS_Q2.ExecSQL;

          LogConsumoDirecto(ModuloBD.qSS_Q2.SQL.text, 'Proceso: Insertar en operador_transaccion');

        end;

        Imprimir_Reporte := 43;

      end;

      ModuloBD.bd_sqlserver.CommitTrans;

   except

      if ModuloBD.bd_sqlserver.InTransaction then begin

         ShowMessage('ADVERTENCIA: No se logro insertar la informaciòn en la base de datos.'
                     +chr(13)
                     +'Por favor, intente nuevamente.');

         ModuloBD.bd_sqlserver.RollbackTrans;

      end;

      BtnProcesar.Enabled := True;

      Exit;


   end;


   FrmConsumoDirecto.Close;
   FrmMCD.qSS_Qm.Close;
   FrmMCD.qSS_Qm.Open;

   if Trim(Txt_IdMov.text) = '' then
     Txt_IdMov.text := eid_mov.text;

   if Imprimir_Reporte > 0 then begin

     Application.CreateForm(TFrmRepConsumo, FrmRepConsumo);

     s := 'SELECT m.id_articulo, a.nombre, a.precio,m.cant, (a.precio*m.cant) as SubTotal, '
       + ' m.borigen, m.bdestino, u.abrev, p.nombre as NOM_OPERADOR, convert(varchar,o.hora,8) as [hora] ' +
       ' FROM operador_transaccion o, conversion_unid c, unidad u, operador p, '
       + ' detmovart m left join articulo a  ON m.id_articulo=a.id_articulo ' +
       ' WHERE m.id_mov = ' + Txt_IdMov.text +
       ' and c.id_unid_inventario = u.id_unidad and m.mov=-1 ' +
       ' and m.id_articulo = c.id_articulo ' + ' and o.id_tipo_registro = ' +
       inttostr(Imprimir_Reporte) + ' and o.n_registro = m.id_mov ' +
       ' and o.id_operador = p.id_operador';

     FrmRepConsumo.qrlabelidcd.Caption := Id_ConsumoDirecto.text;

     FrmRepConsumo.qSS_Query1.SQL.Clear;
     FrmRepConsumo.qSS_Query1.SQL.Add(s);
     FrmRepConsumo.qSS_Query1.Open;

     s := 'select nombre from consumo_directo cd,clientes cl ' +
       'where cd.id_cliente=cl.id_cliente and cd.ID_CONSUMODIRECTO=' +
       Id_ConsumoDirecto.text;
     FrmRepConsumo.Close;
     FrmRepConsumo.qSS_Query2.SQL.Clear;
     FrmRepConsumo.qSS_Query2.SQL.Add(s);
     FrmRepConsumo.qSS_Query2.Open;

     if not FrmRepConsumo.Table1.Active then
       FrmRepConsumo.Table1.Active := True;

     FrmRepConsumo.QRbdestino.Caption := BDest.text;
     FrmRepConsumo.QRLabelFecha.Caption := FormatDateTime('dd-mm-yyyy',
       Fecha.date);
     FrmRepConsumo.QRLabelhora.Caption := FormatDateTime('hh:nn:ss', time);
     FrmRepConsumo.NComentario.Caption := comentario.text;
     FrmRepConsumo.QRLabel13.Caption := 'BODEGA: ' + BOri.text;

     FrmRepConsumo.ReporteConsumo.preview;
     FrmRepConsumo.destroy;

   end;

   if exp_excel.Checked then
     ExportaExcel(Txt_IdMov.text, Id_ConsumoDirecto.text);



   BtnProcesar.Enabled := True;

end;

procedure TFrmConsumoDirecto.SgIngredientesMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: integer);
begin
  SgIngredientes.col := 0;
  GCol := 0;
  SgIngredientes.SetFocus;
end;

procedure TFrmConsumoDirecto.SgIngredientesSelectCell(Sender: TObject;
  ACol, ARow: integer; var CanSelect: Boolean);
begin
  // if sgingredientes.rows[sgingredientes.row].strings[5]='' then
  case ACol of
    0:
      begin
        SgIngredientes.rows[SgIngredientes.row].strings[0] :=
          Uppercase(SgIngredientes.rows[SgIngredientes.row].strings[0]);
        SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      end;
    1:
      begin
        SgIngredientes.rows[SgIngredientes.row].strings[0] :=
          Uppercase(SgIngredientes.rows[SgIngredientes.row].strings[0]);
        SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      end;
    2:
      begin
        SgIngredientes.rows[SgIngredientes.row].strings[0] :=
          Uppercase(SgIngredientes.rows[SgIngredientes.row].strings[0]);
        SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      end;
    3:
      begin
        SgIngredientes.rows[SgIngredientes.row].strings[0] :=
          Uppercase(SgIngredientes.rows[SgIngredientes.row].strings[0]);
        SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      end;
    4:
      begin
        SgIngredientes.rows[SgIngredientes.row].strings[0] :=
          Uppercase(SgIngredientes.rows[SgIngredientes.row].strings[0]);
        SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine,
          goFixedVertLine, goTabs];
        if swok then
          UnidadChange(Sender);
      end;
  else
    begin
      SgIngredientes.rows[SgIngredientes.row].strings[0] :=
        Uppercase(SgIngredientes.rows[SgIngredientes.row].strings[0]);
      SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine,
        goFixedVertLine, goTabs];
    end;
  end; // case
end;

procedure TFrmConsumoDirecto.BtnAgregarClick(Sender: TObject);
begin
  if (SgIngredientes.rows[SgIngredientes.row].strings[0] = 'R') or
    (SgIngredientes.rows[SgIngredientes.row].strings[0] = 'I') then
  begin
    SgIngredientes.RowCount := SgIngredientes.RowCount + 1;
    SgIngredientes.row := SgIngredientes.row + 1;
    SgIngredientes.col := 0;
    GCol := 0;
    SgIngredientes.SetFocus;
  end;

end;

procedure TFrmConsumoDirecto.VolverClick(Sender: TObject);
begin
  tSSArticulo.Close;
  ModuloBD.qSS_TUnidad.Close;
  ModuloBD.qSS_SubReceta.Close;
  ModuloBD.qSS_QueryArt.Close;
  Close;
  FrmConsumoDirecto.ModalResult := 1;

end;

procedure TFrmConsumoDirecto.EliminarClick(Sender: TObject);
var
  id_articulo, i, id_mov: integer;
  s, ndocto: string;
  fila: integer;
  id_articulo_eliminado, id_mov_modificado: integer;
  Id_Operador, bod_origen, bod_destino, id_bodega: string;
  cantidad, precio, cpp_anterior, preciounit, cantidad_eliminada, CostoArtant,
    CostoArt, stock_ant: real;
  bodega_origen, bodega_destino, id_centro_ingreso, movimiento, nfactura,
    id_movfactura: integer;
  En_stock, Saldo_en_bodega, total: real;
begin
  FilPinta := -1;
  ColPinta := -1;

  SgIngredientes.Repaint;

  if (SgIngredientes.rows[SgIngredientes.row].strings[0] = '') or
    (Id_ConsumoDirecto.text = '') then
  begin

    for i := SgIngredientes.row to SgIngredientes.RowCount - 1 do
      SgIngredientes.rows[i] := SgIngredientes.rows[i + 1];

    if SgIngredientes.RowCount > 2 then
      SgIngredientes.RowCount := SgIngredientes.RowCount - 1;

    SgIngredientes.col := 0;
    SgIngredientes.SetFocus;
  end
  else if MANDA_A_ELIMINAR then
  begin
    for i := SgIngredientes.row to SgIngredientes.RowCount - 1 do
      SgIngredientes.rows[i] := SgIngredientes.rows[i + 1];

    if SgIngredientes.RowCount > 2 then
      SgIngredientes.RowCount := SgIngredientes.RowCount - 1;

    SgIngredientes.col := 0;
    SgIngredientes.SetFocus;
    MANDA_A_ELIMINAR := false;
  end
  else if MessageDlg('Está seguro que quiere eliminar ' + SgIngredientes.rows
    [SgIngredientes.row].strings[2] + ' ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes
  then
  begin

    if NOT(EsNuevo(SgIngredientes.rows[SgIngredientes.row].strings[1])) then
    begin
      if Flag.Caption = '-1' then
        fila := 0
      else
        fila := strtoint(Flag.Caption);

      A_ELIMINAR[fila].id_articulo :=
        strtoint(SgIngredientes.rows[SgIngredientes.row].strings[1]);
      // BY HSB trim elimina espacios innecesarios
      A_ELIMINAR[fila].id_mov := strtoint(Trim(eid_mov.text));

      fila := fila + 1;
      Flag.Caption := inttostr(fila);
    end;

    for i := SgIngredientes.row to SgIngredientes.RowCount - 1 do
      SgIngredientes.rows[i] := SgIngredientes.rows[i + 1];

    if SgIngredientes.RowCount > 2 then
      SgIngredientes.RowCount := SgIngredientes.RowCount - 1;

    SgIngredientes.col := 0;
    SgIngredientes.SetFocus;
  end;
  SgIngredientes.col := 0;
  SgIngredientes.SetFocus;
  Imprimir_Reporte := 42;
  Imprimo_CD := True;
end;

procedure TFrmConsumoDirecto.FormShow(Sender: TObject);
begin
  _FrmConsumoDirecto := True;

  if not qSS_QClientes.Active then
    qSS_QClientes.Active := True;

  if not qSS_QCGasto.Active then
    qSS_QCGasto.Active := True;
end;

function TFrmConsumoDirecto.lastidmovart: integer;
begin
  Result := 0;
  ModuloBD.qSS1.Close;
  ModuloBD.qSS1.SQL.text := 'select max(id_mov) from movart as lastid';
  ModuloBD.qSS1.Open;
  Result := ModuloBD.qSS1.FieldByName('lastid').asinteger;

end;

function TFrmConsumoDirecto.LogConsumoDirecto(squery, detalle: string): Boolean;
Var
  ArchLog: TextFile;
  NombreLog: String;
begin

  NombreLog := ExtractFilePath(ParamStr(0)) + 'LogCONSUMODIRECTO.txt';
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

procedure TFrmConsumoDirecto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  _FrmConsumoDirecto := false;
end;

procedure TFrmConsumoDirecto.SgIngredientesKeyPress(Sender: TObject;
  var Key: Char);
begin

  if (SgIngredientes.col = 0) or (SgIngredientes.col = 1) or
    (SgIngredientes.col = 3) then
    If not(Key in ['0' .. '9', chr(8), chr(46), chr(13), chr(73), chr(82),
      chr(105), chr(114)]) then
      Key := chr(0);
end;

procedure TFrmConsumoDirecto.chkActivarCodigoBarraClick(Sender: TObject);
begin
  if chkActivarCodigoBarra.Checked = True then
  begin
    grpCodigoBarra.Enabled := True;
    lblCodigo.Enabled := True;
    txtCodigo.Enabled := True;
    btnEnter.Enabled := True;
    chkIngresarCantidad.Enabled := True;
    txtCodigo.SetFocus;
  end
  else
  begin
    grpCodigoBarra.Enabled := false;
    lblCodigo.Enabled := false;
    txtCodigo.Enabled := false;
    btnEnter.Enabled := false;
    chkIngresarCantidad.Enabled := false;
  end;
end;

procedure TFrmConsumoDirecto.btnEnterClick(Sender: TObject);
var
  SQL: string;
  cantidad: string;
  i, Code: integer;
  F: extended;
  NombreArticulo: string;
begin
  // BUSCAR EL CODIGO DE BARRA
  SQL := 'SELECT id_articulo, nombre FROM articulo ' +
    'WHERE codigo_barra_uinventario=''' + Trim(txtCodigo.text) + '''';
  PQueryADO(ModuloBD.qSS_QBarra, SQL, 'o', 'Consulta código de barra');
  if ModuloBD.qSS_QBarra.Eof then
  begin
    Application.MessageBox('¡Código de barra no existe!', 'Error',
      MB_ICONERROR);
    cantidad := '';
    txtCodigo.text := '';
    txtCodigo.SetFocus;
    exit;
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
        txtCodigo.text := '';
        txtCodigo.SetFocus;
        exit;
      end;
      // VALIDAR CANTIDAD
      if Code <> 0 then
        MessageDlg('¡Ingrese una cantidad válida!', mtError, [mbOk], 0);
    end;
  end;

  SgIngredientes.row := SgIngredientes.RowCount - 1;
  SgIngredientes.col := 0;
  SgIngredientes.Cells[SgIngredientes.col, SgIngredientes.row] := 'I';
  SgIngredientes.Cells[1, SgIngredientes.row] :=
    QBarra.FieldByName('id_articulo').AsString;
  SendKeys('{TAB}', false);
  SendKeys('{TAB}', false);
  SendKeys('{TAB}', false);

  if cantidad <> '' then
    SgIngredientes.Cells[3, SgIngredientes.row] := Trim(cantidad)
  else
    SgIngredientes.Cells[3, SgIngredientes.row] := '1';

  SgIngredientes.SetFocus;
  txtCodigo.text := '';
end;

procedure TFrmConsumoDirecto.btnimprimirClick(Sender: TObject);
var
  s: string;
begin
  Application.CreateForm(TFrmRepConsumo, FrmRepConsumo);

  s := 'SELECT m.id_articulo, a.nombre, a.precio,m.cant, (a.precio*m.cant) as SubTotal, '
    + ' m.borigen, m.bdestino, u.abrev, p.nombre as NOM_OPERADOR,  convert(varchar,o.hora,8) as [hora] ' +
    ' FROM operador_transaccion o, conversion_unid c, unidad u, operador p, ' +
    ' detmovart m left join articulo a  ON m.id_articulo=a.id_articulo ' +
    ' WHERE m.id_mov = ' + eid_mov.text +
    ' and c.id_unid_inventario = u.id_unidad and m.mov=-1 ' +
    ' and m.id_articulo = c.id_articulo ' +
    ' and (o.id_tipo_registro = 42 or o.id_tipo_registro = 43' +
    ') and o.n_registro = m.id_mov ' + ' and o.id_operador = p.id_operador';

  FrmRepConsumo.qrlabelidcd.Caption := Id_ConsumoDirecto.text;
  // obtenernrofolio(42, strtoint(Id_ConsumoDirecto.text));

  FrmRepConsumo.qSS_Query1.SQL.Clear;
  FrmRepConsumo.qSS_Query1.SQL.Add(s);
  FrmRepConsumo.qSS_Query1.Open;

  s := 'select nombre from consumo_directo cd,clientes cl ' +
    'where cd.id_cliente=cl.id_cliente and cd.ID_CONSUMODIRECTO=' +
    Id_ConsumoDirecto.text;
  FrmRepConsumo.Close;
  FrmRepConsumo.qSS_Query2.SQL.Clear;
  FrmRepConsumo.qSS_Query2.SQL.Add(s);
  FrmRepConsumo.qSS_Query2.Open;

  if not FrmRepConsumo.Table1.Active then
    FrmRepConsumo.Table1.Active := True;

  FrmRepConsumo.QRbdestino.Caption := BDest.text;
  FrmRepConsumo.QRLabelFecha.Caption := FormatDateTime('dd-mm-yyyy', Fecha.date);
  FrmRepConsumo.QRLabelhora.Caption := FormatDateTime('hh:nn:ss', time);
  FrmRepConsumo.NComentario.Caption := comentario.text;
  FrmRepConsumo.QRLabel13.Caption := 'BODEGA: ' + BOri.text;
  // FrmRepConsumo.QRLabel12.Caption := FrmRepConsumo.qSS_Query1.FieldByName
  // ('hora').AsString;
  FrmRepConsumo.ReporteConsumo.preview;

  FrmRepConsumo.destroy;
end;

procedure TFrmConsumoDirecto.chkIngresarCantidadClick(Sender: TObject);
begin
  txtCodigo.SetFocus;
end;

procedure TFrmConsumoDirecto.txtCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Ord(Key) = 13 then
    btnEnterClick(Sender);

end;

procedure TFrmConsumoDirecto.SgIngredientesDrawCell(Sender: TObject;
  ACol, ARow: integer; Rect: TRect; State: TGridDrawState);
begin
  if (ARow = FilPinta) then
  begin
    SgIngredientes.Canvas.Brush.color := ClRed;
    SgIngredientes.Canvas.FillRect(SgIngredientes.CellRect(ACol, FilPinta));
  end;
end;

end.
