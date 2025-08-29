unit UFrmSolicituPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Bde.DBTables, Vcl.DBCtrls,
  Menus, shared, Vcl.StdCtrls, Vcl.Buttons, Vcl.Grids, Vcl.DBGrids, AdvObj,
  BaseGrid, AdvGrid,
  IdBaseComponent, IdMailBox, IdMessage, Vcl.ComCtrls, Vcl.ExtCtrls, QRWebFilt,
  QRPDFFilt, gtCstPDFEng, gtExPDFEng, gtPDFEng,
  IdComponent, IdTCPConnection, IdTCPClient, IdMessageClient, IdSMTP,
  IdExplicitTLSClientServerBase,
  IdSMTPBase, IdIOHandler, IdIOHandlerSocket, IdIOHandlerStack, IdSSLOpenSSL,
  IdText, IdAttachmentFile, frxClass, frxExportPDF, QRCtrls, IdSSL,
  Vcl.OleServer, ExcelXP, IdHTTP, Data.Win.ADODB, Excel2000;

type
  TFrmSolicituPedido = class(TForm)
    origen: TDataSource;
    destino: TDataSource;
    DataSource1: TDataSource;
    Mensaje: TIdMessage;
    DataSource2: TDataSource;
    GroupBox2: TGroupBox;
    Edit1: TEdit;
    Comentario: TLabel;
    Label2: TLabel;
    bodegad: TDBLookupComboBox;
    Label1: TLabel;
    bodegao: TDBLookupComboBox;
    Label4: TLabel;
    DateTimePicker1: TDateTimePicker;
    BtnSalir: TBitBtn;
    GroupBox3: TGroupBox;
    detallenota: TStringGrid;
    sprocesar: TButton;
    Chk_Autoriza: TCheckBox;
    DataSource3: TDataSource;
    PArticulos: TPanel;
    GroupBox1: TGroupBox;
    Estado: TLabel;
    Label3: TLabel;
    npedido: TEdit;
    Smtp: TIdSMTP;
    Pl_Autoriza: TPanel;
    usuario_autoriza: TEdit;
    pass_autoriza: TEdit;
    Btn_autoriza: TButton;
    Btn_Cancel: TButton;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Mostrar: TButton;
    Btnautorizar: TButton;
    epatron: TEdit;
    Label8: TLabel;
    NArticulos: TAdvStringGrid;
    Button1: TButton;
    IdSSLIOHandlerSocketOpenSSL: TIdSSLIOHandlerSocketOpenSSL;
    IdTCPClient1: TIdTCPClient;
    Panel1: TPanel;
    Label22: TLabel;
    Button2: TButton;
    Expor_Excel: TCheckBox;
    Excel: TExcelApplication;
    Guardar: TSaveDialog;
    Edit2: TEdit;
    Label9: TLabel;
    DataLocal: TDataSource;
    CAbastecimiento: TIdHTTP;
    qSS_bdestino: TADOQuery;
    qSS_QLocales: TADOQuery;
    qSS_borigen: TADOQuery;
    qSS_QArticulos: TADOQuery;
    procedure BtnSalirClick(Sender: TObject);
    procedure GarticuloKeyPress(Sender: TObject; var Key: Char);
    procedure sprocesarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure detallenotaSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);

    procedure detallenotaKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EPatronChange(Sender: TObject);
    procedure NarticulosDblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Chk_AutorizaClick(Sender: TObject);
    procedure Btn_autorizaClick(Sender: TObject);
    procedure Btn_CancelClick(Sender: TObject);
    procedure Enviarmensaje;
    procedure MostrarClick(Sender: TObject);
    procedure BtnautorizarClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure detallenotaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure detallenotaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmSolicituPedido: TFrmSolicituPedido;

implementation

uses DmBD, UFrmMTransferencias, UFrmRptTrans, UFrmSetCliente, Main, UFrmAyuda,
  UFrmAcepta, UFrmNotaPedidoBodega, UFrmRptNotaPedido, ufrmutilitarios,
  UFrmTransferencias, FrmAlertaInvPausado;

{$R *.dfm}

var
  id_pedido, id_operador, id_operadorau, id_perfil: String;
  autoriza_Nota: Boolean;
  Nombre, Estado_nota, id_tmp: string;
  json: TextFile;
  NombreLog, estado_envio, ruta_archivo, nombre_operador, idoperadorlogin, AUT,
    id_original, nombre_original: String;
  Cancelar: Boolean;

Function Imprimir(npedido: String): Boolean;
var
  s, s1, adjunto, ruta, paginas: string;
begin

  s := 'SELECT ar.id_articulo as id,ar.NOMBRE as nombre,np.cantidad as cantidad,un.NOMBRE as unidad,'
    + 'np.costo as costo,(np.cantidad * np.costo) as total ' +
    'FROM articulo ar,unidad un,conversion_unid cu, nota_pedido_detalle np ' +
    'WHERE ar.id_articulo=cu.ID_ARTICULO and id_unid_inventario=un.ID_UNIDAD and np.id_Articulo=ar.id_Articulo '
    + 'and np.id_pedido=' + npedido + ' ORDER BY ar.NOMBRE asc;';

  Application.CreateForm(TFrmRptNotaPedido, FrmRptNotaPedido);

  // BY HSB si esta pendiente no se debe imprimir fecha y hora autorizacion
  if FrmSolicituPedido.Estado.Caption <> 'Autorizada' then
  begin
    FrmRptNotaPedido.Autorizada := 'N'
  end
  else
  begin
    FrmRptNotaPedido.Autorizada := 'S';
  end;

  FrmRptNotaPedido.fecha.Caption := fechach(date);
  FrmRptNotaPedido.qSS_Q1.close;
  FrmRptNotaPedido.qSS_Q1.sql.Clear;
  FrmRptNotaPedido.qSS_Q1.sql.Add(s);
  FrmRptNotaPedido.qSS_Q1.open;

  if (FrmSolicituPedido.Estado.Caption = 'Nueva') or
    (FrmSolicituPedido.Estado.Caption = 'Pendiente') then
  begin

    s1 := 'select npd.id_pedido,b.NOMBRE as origen,bb.NOMBRE as destino,npd.descripcion as descr,npd.observacion as obs,'
      + 'op.NOMBRE as operado,(Case When npd.op_autoriza=0 Then ''Pendiente'' ELSE opp.NOMBRE END) as autorizacion ,'
      + 'npd.fecha_ingreso as Ingreso,npd.fecha_aceptacion as acepta,' +
      '(Case When npd.fecha_aceptacion is Null THEN ''0000-00-00'' ELSE npd.fecha_aceptacion end) as estado, '
      + 'convert(varchar,npd.Hora_ingreso,8) as [hingreso], ' +
      'convert(varchar,npd.Hora_autorizacion,8) as [hautorizacion] ' +
      'from nota_pedido npd, bodega b, bodega bb,operador op,operador opp ' +
      'where npd.bodega_origen=b.id_bodega and npd.bodega_destino=bb.id_bodega  '
      + 'and op.ID_OPERADOR=npd.op_ingresa and opp.ID_OPERADOR=npd.op_ingresa and npd.id_pedido='
      + npedido;
  end
  else
  begin

    s1 := 'select npd.id_pedido,b.NOMBRE as origen,bb.NOMBRE as destino,npd.descripcion as descr,npd.observacion as obs,'
      + 'op.NOMBRE as operado,(Case When npd.op_autoriza=0 Then ''Pendiente'' ELSE opp.NOMBRE END) as autorizacion ,'
      + 'npd.fecha_ingreso as Ingreso,npd.fecha_aceptacion as acepta,' +
      '(Case When npd.fecha_aceptacion is Null THEN '''' ELSE npd.fecha_aceptacion end) as estado, '
      + 'convert(varchar,npd.Hora_ingreso,8) as [hingreso], ' +
      'convert(varchar,npd.Hora_autorizacion,8) as [hautorizacion] ' +
      'from nota_pedido npd, bodega b, bodega bb,operador op,operador opp ' +
      'where npd.bodega_origen=b.id_bodega and npd.bodega_destino=bb.id_bodega  '
      + 'and op.ID_OPERADOR=npd.op_ingresa and opp.ID_OPERADOR=npd.op_autoriza  and npd.id_pedido='
      + npedido;

  end;
  FrmRptNotaPedido.qSS_Q2.close;
  FrmRptNotaPedido.qSS_Q2.sql.Clear;
  FrmRptNotaPedido.qSS_Q2.sql.Add(s1);
  FrmRptNotaPedido.qSS_Q2.open;
  FrmRptNotaPedido.ADOTable1.open;
  FrmRptNotaPedido.QuickRep1.Prepare;
  paginas := IntToStr(FrmRptNotaPedido.QuickRep1.QRPrinter.PageCount);
  FrmRptNotaPedido.QRLabel18.Caption := ' de ' + paginas;
  FrmRptNotaPedido.QuickRep1.preview;

  FrmRptNotaPedido.free;
end;

Function GeneroAdjunto(npedido: String): Boolean;
var
  s, s1, adjunto, ruta: string;
begin
  s := 'SELECT ar.id_articulo as id,ar.NOMBRE as nombre,np.cantidad as cantidad,un.NOMBRE as unidad, '
    + 'np.costo as costo,(np.costo*np.cantidad) as total ' +
    'FROM articulo ar,unidad un,conversion_unid cu, nota_pedido_detalle np ' +
    'WHERE ar.id_articulo=cu.ID_ARTICULO and id_unid_inventario=un.ID_UNIDAD and np.id_Articulo=ar.id_Articulo '
    + 'and np.id_pedido=' + npedido + ' ORDER BY ar.NOMBRE asc;';

  Application.CreateForm(TFrmRptNotaPedido, FrmRptNotaPedido);

  // BY HSB si esta pendiente no se debe imprimir fecha y hora autorizacion
  if FrmSolicituPedido.Estado.Caption <> 'Autorizada' then
  begin
    FrmRptNotaPedido.Autorizada := 'N'
  end
  else
  begin
    FrmRptNotaPedido.Autorizada := 'S';
  end;

  FrmRptNotaPedido.fecha.Caption := fechach(date);
  FrmRptNotaPedido.qSS_Q1.close;
  FrmRptNotaPedido.qSS_Q1.sql.Clear;
  FrmRptNotaPedido.qSS_Q1.sql.Add(s);
  FrmRptNotaPedido.qSS_Q1.open;

  if (FrmSolicituPedido.Estado.Caption = 'Nueva') or
    (FrmSolicituPedido.Estado.Caption = 'Pendiente') then
  begin
    s1 := 'select npd.id_pedido,b.NOMBRE as origen,bb.NOMBRE as destino,npd.descripcion as descr,npd.observacion as obs,'
      + 'op.NOMBRE as operado,(Case When npd.op_autoriza=0 Then ''Pendiente'' ELSE opp.NOMBRE END) as autorizacion ,'
      + 'npd.fecha_ingreso as Ingreso,npd.fecha_aceptacion as acepta,' +
      '(Case When npd.fecha_aceptacion is Null THEN '''' ELSE npd.fecha_aceptacion end) as estado, '
      + 'convert(varchar,npd.Hora_ingreso,8) as [hingreso], ' +
      'convert(varchar,npd.Hora_autorizacion,8) as [hautorizacion] ' +
      'from nota_pedido npd, bodega b, bodega bb,operador op,operador opp ' +
      'where npd.bodega_origen=b.id_bodega and npd.bodega_destino=bb.id_bodega  '
      + 'and op.ID_OPERADOR=npd.op_ingresa and opp.ID_OPERADOR=npd.op_ingresa and npd.id_pedido='
      + npedido;
  end
  else
  begin
    s1 := 'select npd.id_pedido,b.NOMBRE as origen,bb.NOMBRE as destino,npd.descripcion as descr,npd.observacion as obs,'
      + 'op.NOMBRE as operado,(Case When npd.op_autoriza=0 Then ''Pendiente'' ELSE opp.NOMBRE END) as autorizacion ,'
      + 'npd.fecha_ingreso as Ingreso,npd.fecha_aceptacion as acepta,' +
      '(Case When npd.fecha_aceptacion is Null THEN '''' ELSE npd.fecha_aceptacion end) as estado, '
      + 'convert(varchar,npd.Hora_ingreso,8) as [hingreso], ' +
      'convert(varchar,npd.Hora_autorizacion,8) as [hautorizacion] ' +
      'from nota_pedido npd, bodega b, bodega bb,operador op,operador opp ' +
      'where npd.bodega_origen=b.id_bodega and npd.bodega_destino=bb.id_bodega  '
      + 'and op.ID_OPERADOR=npd.op_ingresa and opp.ID_OPERADOR=npd.op_autoriza  and npd.id_pedido='
      + npedido;

  end;
  FrmRptNotaPedido.qSS_Q2.close;
  FrmRptNotaPedido.qSS_Q2.sql.Clear;
  FrmRptNotaPedido.qSS_Q2.sql.Add(s1);
  FrmRptNotaPedido.qSS_Q2.open;
  FrmRptNotaPedido.ADOTable1.open;
  ruta := ExtractFilePath(ParamStr(0));

  try

    If not DirectoryExists('Nota Pedido') then
      FrmRptNotaPedido.QuickRep1.ExportToFilter
        (TQRPDFDocumentFilter.Create('Nota_Pedido' + npedido + '.PDF'))
    else
      FrmRptNotaPedido.QuickRep1.ExportToFilter
        (TQRPDFDocumentFilter.Create('Nota Pedido\Nota_Pedido' + npedido
        + '.PDF'));

  Except
    on E: Exception do
    begin
      showmessage(E.ClassName + ' error raised, with message : ' + E.Message);
    end;
  end;

  If not DirectoryExists('Nota Pedido') then
  begin
    adjunto := ruta + 'Nota_Pedido' + npedido + '.PDF';
    ruta_archivo := ruta + npedido + '.PDF';
  end
  else
  begin
    adjunto := ruta + 'Nota Pedido\Nota_Pedido' + npedido + '.PDF';
    ruta_archivo := ruta + 'Nota Pedido\Nota_Pedido' + npedido + '.PDF';
  end;

end;

Function ExportaExcel(npedido: String): Boolean;
var
  s, s1: String;
  fila: Integer;
  Hoja: _WorkSheet;
  color: OleVariant;
  FileExterno: string;
  total, costorenglon, totalrenglon: Real;
begin
  costorenglon :=0;
  totalrenglon:=0;

  FrmSolicituPedido.Guardar.InitialDir := ExtractFilePath(ParamStr(0));
  FrmSolicituPedido.Guardar.FileName := 'Nota Pedido ' + npedido + '.xlsx';

  if FrmSolicituPedido.Guardar.Execute then
    FileExterno := FrmSolicituPedido.Guardar.FileName;

  if FileExterno <> '' then
  begin
    if (FrmSolicituPedido.Estado.Caption = 'Nueva') or
      (FrmSolicituPedido.Estado.Caption = 'Pendiente') then
    begin
      s1 := 'select npd.id_pedido,b.NOMBRE as origen,bb.NOMBRE as destino,npd.descripcion as descr,npd.observacion as obs,'
        + 'op.NOMBRE as operado,(Case When npd.op_autoriza=0 Then ''Pendiente'' ELSE opp.NOMBRE END) as autorizacion ,'
        + 'npd.fecha_ingreso as Ingreso,npd.fecha_aceptacion as acepta,' +
        '(Case When npd.fecha_aceptacion is Null THEN '''' ELSE npd.fecha_aceptacion end) as estado, '
        + 'convert(varchar,npd.Hora_ingreso,8) as [hingreso], ' +
        'convert(varchar,npd.Hora_autorizacion,8) as [hautorizacion] ' +
        'from nota_pedido npd, bodega b, bodega bb,operador op,operador opp ' +
        'where npd.bodega_origen=b.id_bodega and npd.bodega_destino=bb.id_bodega  '
        + 'and op.ID_OPERADOR=npd.op_ingresa and opp.ID_OPERADOR=npd.op_ingresa and npd.id_pedido='
        + npedido;
    end
    else
    begin
      s1 := 'select npd.id_pedido,b.NOMBRE as origen,bb.NOMBRE as destino,npd.descripcion as descr,npd.observacion as obs,'
        + 'op.NOMBRE as operado,(Case When npd.op_autoriza=0 Then ''Pendiente'' ELSE opp.NOMBRE END) as autorizacion ,'
        + 'npd.fecha_ingreso as Ingreso,npd.fecha_aceptacion as acepta,' +
        '(Case When npd.fecha_aceptacion is Null THEN '''' ELSE npd.fecha_aceptacion end) as estado, '
        + 'convert(varchar,npd.Hora_ingreso,8) as [hingreso], ' +
        'convert(varchar,npd.Hora_autorizacion,8) as [hautorizacion] ' +
        'from nota_pedido npd, bodega b, bodega bb,operador op,operador opp ' +
        'where npd.bodega_origen=b.id_bodega and npd.bodega_destino=bb.id_bodega  '
        + 'and op.ID_OPERADOR=npd.op_ingresa and opp.ID_OPERADOR=npd.op_autoriza  and npd.id_pedido='
        + npedido;
    end;
    ModuloBD.qSS_QExcel.close;
    ModuloBD.qSS_QExcel.sql.Clear;
    ModuloBD.qSS_QExcel.sql.Add(s1);
    ModuloBD.qSS_QExcel.open;

    FrmSolicituPedido.Excel.Connect;
    FrmSolicituPedido.Excel.Workbooks.Add(NULL, 0);

    Hoja := FrmSolicituPedido.Excel.Worksheets.Item[1] as _WorkSheet;
    Hoja.Name := 'Nota_Pedido ' + npedido;

    // Generar el encabezado del archivo excel y determino propiedades gráficas
    Hoja.Cells.Item[1, 4] := 'NOTA DE PEDIDO N° ' + npedido;
    Hoja.Range['C1', 'E1'].MergeCells := True;
    Hoja.Range['C1', 'E1'].Font.Size := 15;
    Hoja.Range['C1', 'E1'].Font.Bold := True;
    Hoja.Range['C1', 'E1'].Font.color := clBlack;

    Hoja.Cells.Item[3, 1] := 'Bodega Origen : ' +
      ModuloBD.qSS_QExcel.FieldByName('origen').AsString;
    Hoja.Range['A3', 'B3'].MergeCells := True;
    Hoja.Range['A3', 'B3'].Font.Bold := True;
    Hoja.Range['A3', 'B3'].Font.color := clBlack;

    Hoja.Cells.Item[4, 1] := 'Bodega Destino : ' +
      ModuloBD.qSS_QExcel.FieldByName('destino').AsString;
    Hoja.Range['A4', 'B4'].MergeCells := True;
    Hoja.Range['A4', 'B4'].Font.Bold := True;
    Hoja.Range['A4', 'B4'].Font.color := clBlack;

    FormatSettings.DateSeparator := '-';
    FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

    Hoja.Cells.Item[5, 1] := 'Solicita : ' + ModuloBD.qSS_QExcel.FieldByName
      ('operado').AsString;
    Hoja.Range['A5', 'B5'].MergeCells := True;
    Hoja.Range['A5', 'B5'].Font.Bold := True;
    Hoja.Range['A5', 'B5'].Font.color := clBlack;

    Hoja.Cells.Item[6, 1] := 'Autoriza : ' + ModuloBD.qSS_QExcel.FieldByName
      ('autorizacion').AsString;
    Hoja.Range['A6', 'B6'].MergeCells := True;
    Hoja.Range['A6', 'B6'].Font.Bold := True;
    Hoja.Range['A6', 'B6'].Font.color := clBlack;

    Hoja.Cells.Item[9, 1] := 'Descripción: ' + ModuloBD.qSS_QExcel.FieldByName
      ('descr').AsString;
    Hoja.Range['A9', 'F9'].MergeCells := True;
    Hoja.Range['A9', 'F9'].Font.Bold := True;
    Hoja.Range['A9', 'F9'].Font.color := clBlack;

    Hoja.Cells.Item[10, 1] := 'Observación: ' + ModuloBD.qSS_QExcel.FieldByName
      ('obs').AsString;
    Hoja.Range['A10', 'F10'].MergeCells := True;
    Hoja.Range['A10', 'F10'].Font.Bold := True;
    Hoja.Range['A10', 'F10'].Font.color := clBlack;

    Hoja.Cells.Item[3, 3] := 'Fecha Ingreso : ' +
      ModuloBD.qSS_QExcel.FieldByName('ingreso').AsString;
    Hoja.Range['C3', 'D3'].MergeCells := True;
    Hoja.Range['C3', 'D3'].Font.Bold := True;
    Hoja.Range['C3', 'D3'].Font.color := clBlack;

    Hoja.Cells.Item[4, 3] := 'Hora Ingreso: ' + ModuloBD.qSS_QExcel.FieldByName
      ('hingreso').AsString;
    Hoja.Range['C4', 'D4'].MergeCells := True;
    Hoja.Range['C4', 'D4'].Font.Bold := True;
    Hoja.Range['C4', 'D4'].Font.color := clBlack;

    // BY HSB
    if ModuloBD.qSS_QExcel.FieldByName('autorizacion').AsString <> 'Pendiente'
    then
    begin
      Hoja.Cells.Item[5, 3] := 'Fecha Autorización: ' +
        ModuloBD.qSS_QExcel.FieldByName('acepta').AsString;
      Hoja.Range['C5', 'D5'].MergeCells := True;
      Hoja.Range['C5', 'D5'].Font.Bold := True;
      Hoja.Range['C5', 'D5'].Font.color := clBlack;

      Hoja.Cells.Item[6, 3] := 'Hora Autorización: ' +
        ModuloBD.qSS_QExcel.FieldByName('hautorizacion').AsString;
      Hoja.Range['C6', 'D6'].MergeCells := True;
      Hoja.Range['C6', 'D6'].Font.Bold := True;
      Hoja.Range['C6', 'D6'].Font.color := clBlack;

    end;
    Hoja.Cells.Item[12, 1] := 'Código';
    Hoja.Range['A12', 'A12'].Font.Bold := True;
    Hoja.Range['A12', 'A12'].Font.color := clBlack;
    Hoja.Range['A12', 'A12'].Borders.color := clBlack;
    Hoja.Range['A12', 'A12'].Interior.color := clMoneyGreen;
    Hoja.Range['A12', 'A12'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[12, 2] := 'Artículo';
    Hoja.Range['B12', 'B12'].Font.Bold := True;
    Hoja.Range['B12', 'B12'].Font.color := clBlack;
    Hoja.Range['B12', 'B12'].Borders.color := clBlack;
    Hoja.Range['B12', 'B12'].Interior.color := clMoneyGreen;
    Hoja.Range['B12', 'B12'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[12, 3] := 'Cantidad';
    Hoja.Range['C12', 'C12'].Font.Bold := True;
    Hoja.Range['C12', 'C12'].Font.color := clBlack;
    Hoja.Range['C12', 'C12'].Borders.color := clBlack;
    Hoja.Range['C12', 'C12'].Interior.color := clMoneyGreen;
    Hoja.Range['C12', 'C12'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[12, 4] := 'Unidad';
    Hoja.Range['D12', 'D12'].Font.Bold := True;
    Hoja.Range['D12', 'D12'].Font.color := clBlack;
    Hoja.Range['D12', 'D12'].Borders.color := clBlack;
    Hoja.Range['D12', 'D12'].Interior.color := clMoneyGreen;
    Hoja.Range['D12', 'D12'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[12, 5] := 'Costo';
    Hoja.Range['E12', 'E12'].Font.Bold := True;
    Hoja.Range['E12', 'E12'].Font.color := clBlack;
    Hoja.Range['E12', 'E12'].Borders.color := clBlack;
    Hoja.Range['E12', 'E12'].Interior.color := clMoneyGreen;
    Hoja.Range['E12', 'E12'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[12, 6] := 'Total';
    Hoja.Range['F12', 'F12'].Font.Bold := True;
    Hoja.Range['F12', 'F12'].Font.color := clBlack;
    Hoja.Range['F12', 'F12'].Borders.color := clBlack;
    Hoja.Range['F12', 'F12'].Interior.color := clMoneyGreen;
    Hoja.Range['F12', 'F12'].HorizontalAlignment := xlCenter;

    s := 'SELECT ar.id_articulo as id,ar.NOMBRE as nombre,np.cantidad as cantidad,un.NOMBRE as unidad,'
      + 'np.costo as costo,(np.costo*np.cantidad) as total ' +
      'FROM articulo ar,unidad un,conversion_unid cu, nota_pedido_detalle np ' +
      'WHERE ar.id_articulo=cu.ID_ARTICULO and id_unid_inventario=un.ID_UNIDAD and np.id_Articulo=ar.id_Articulo '
      + 'and np.id_pedido=' + npedido + ' ORDER BY ar.NOMBRE asc;';
    ModuloBD.qSS_QExcel.close;
    ModuloBD.qSS_QExcel.sql.Clear;
    ModuloBD.qSS_QExcel.sql.Add(s);
    ModuloBD.qSS_QExcel.open;
    fila := 13;
    color := clWhite;

    Hoja.Range['A1', 'A1'].ColumnWidth := 12.00;
    Hoja.Range['B1', 'B1'].ColumnWidth := 35.00;
    Hoja.Range['C1', 'C1'].ColumnWidth := 11.00;
    Hoja.Range['D1', 'D1'].ColumnWidth := 14.00;
    Hoja.Range['E1', 'E1'].ColumnWidth := 14.00;
    Hoja.Range['F1', 'F1'].ColumnWidth := 14.00;

    // BY HSB para mostrar 3 decimales en excel
    Hoja.Cells.NumberFormat:='#.##0';

    while not ModuloBD.qSS_QExcel.Eof do
    begin

      Hoja.Cells.Item[fila, 1] := ModuloBD.qSS_QExcel.FieldByName('id')
        .AsString;
      Hoja.Range['A' + IntToStr(fila), 'A' + IntToStr(fila)
        ].Interior.color := color;
      Hoja.Range['A' + IntToStr(fila), 'A' + IntToStr(fila)].HorizontalAlignment
        := xlRight;
      Hoja.Cells.Item[fila, 2] := ModuloBD.qSS_QExcel.FieldByName
        ('nombre').AsString;
      Hoja.Range['B' + IntToStr(fila), 'B' + IntToStr(fila)
        ].Interior.color := color;
      Hoja.Range['B' + IntToStr(fila), 'B' + IntToStr(fila)].HorizontalAlignment
        := xlRight;
      Hoja.Cells.Item[fila, 3] := ModuloBD.qSS_QExcel.FieldByName
        ('cantidad').AsString;
      Hoja.Range['C' + IntToStr(fila), 'C' + IntToStr(fila)
        ].Interior.color := color;
      Hoja.Range['C' + IntToStr(fila), 'C' + IntToStr(fila)].HorizontalAlignment
        := xlRight;
      Hoja.Cells.Item[fila, 4] := ModuloBD.qSS_QExcel.FieldByName
        ('unidad').AsString;
      Hoja.Range['D' + IntToStr(fila), 'D' + IntToStr(fila)
        ].Interior.color := color;
      Hoja.Range['D' + IntToStr(fila), 'D' + IntToStr(fila)].HorizontalAlignment
        := xlRight;

      costorenglon := ModuloBD.qSS_QExcel.FieldByName('Costo').AsCurrency;

      Hoja.Cells.Item[fila, 5] := FormatFloat('0.000', costorenglon);
      Hoja.Range['E' + IntToStr(fila), 'E' + IntToStr(fila)
        ].Interior.color := color;
      Hoja.Range['E' + IntToStr(fila), 'E' + IntToStr(fila)].HorizontalAlignment
        := xlRight;

      totalrenglon := ModuloBD.qSS_QExcel.FieldByName('total').AsCurrency;

      Hoja.Cells.Item[fila, 6] := FormatFloat('0.000', totalrenglon);
      Hoja.Range['F' + IntToStr(fila), 'F' + IntToStr(fila)
        ].Interior.color := color;
      Hoja.Range['F' + IntToStr(fila), 'F' + IntToStr(fila)].HorizontalAlignment
        := xlRight;
      total := total + ModuloBD.qSS_QExcel.FieldByName('total').AsFloat;
      fila := fila + 1;
      ModuloBD.qSS_QExcel.Next;
    end;
    Hoja.Cells.Item[fila, 6] := 'TOTAL : ' + FormatFloat('0.000', total);
    Hoja.Range['F' + IntToStr(fila), 'F' + IntToStr(fila)
      ].Interior.color := color;
    Hoja.Range['F' + IntToStr(fila), 'F' + IntToStr(fila)].HorizontalAlignment
      := xlRight;

    FrmSolicituPedido.Excel.ActiveWorkbook.SaveAs(FileExterno, EmptyParam,
      EmptyParam, EmptyParam, EmptyParam, EmptyParam, xlNoChange, EmptyParam,
      EmptyParam, EmptyParam, EmptyParam, 0);
    FrmSolicituPedido.Excel.Quit;
    FrmSolicituPedido.Excel.Disconnect;
  end;
end;
/// //////////////////////

procedure TFrmSolicituPedido.BtnautorizarClick(Sender: TObject);
var
  registros: Integer;
begin
  if USA_PAUSA_INVENTARIO then
  begin
    s := 'select cierre_iniciado from conf_sistema';
    ModuloBD.qSS_Qtransformacion.close;
    ModuloBD.qSS_Qtransformacion.sql.Clear;
    ModuloBD.qSS_Qtransformacion.sql.Add(s);
    ModuloBD.qSS_Qtransformacion.open;

    if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').AsInteger = 1
    then
    begin
      Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
      UFrmAlertaInvPausado.ShowModal;
      UFrmAlertaInvPausado.Destroy;
      exit;
    end;
  end;

  if (bodegao.Text = bodegad.Text) then
  begin
    showmessage('No es posible generar nota de pedido' + #13#13 +
      '  entre la misma bodega');
    sprocesar.Enabled := True;
    exit;
  end;

  sprocesar.Enabled := True;
  Pl_Autoriza.BringToFront;
  registros := detallenota.RowCount;

  NombreLog := ExtractFilePath(ParamStr(0)) + 'Backoffice' +
    DateTimeToStr(date) + '.txt';
  AssignFile(json, NombreLog);
{$I-}
  append(json);
{$I+}
  if IOResult <> 0 then
    Rewrite(json);

  Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));
  Writeln(json, '''' + mainform.login +
    ''' Solicita Autorizacion para nota de pedido, N°' + npedido.Text);
  CloseFile(json);
  Pl_Autoriza.Visible := True;

end;

procedure TFrmSolicituPedido.BtnSalirClick(Sender: TObject);
var
  s: string;
begin
  s := 'select t.id_pedido as PEDIDO, b.nombre as ORIGEN,bb.nombre as DESTINO,t.descripcion,t.observacion,'
    + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'''
    + ' else ''Autorizada'' END) as AUTORIZA,(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END )'
    + ' as ESTADO from nota_pedido t, bodega b,bodega bb,operador op ' +
    ' where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa';
  FrmNotaPedidoBodega.qSS_NP.close;
  FrmNotaPedidoBodega.qSS_NP.sql.Clear;
  FrmNotaPedidoBodega.qSS_NP.sql.Add(s);
  FrmNotaPedidoBodega.qSS_NP.open;
  close;
end;

procedure TFrmSolicituPedido.Btn_autorizaClick(Sender: TObject);
var
  s: String;
begin

  NombreLog := ExtractFilePath(ParamStr(0)) + 'Backoffice' +
    DateTimeToStr(date) + '.txt';
  AssignFile(json, NombreLog);
{$I-}
  append(json);
{$I+}
  if IOResult <> 0 then
    Rewrite(json);

  Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));

  if usuario_autoriza.Text = '' then
  begin
    showmessage('El operador no es valido');
    CloseFile(json);
    exit;
  end;

  if pass_autoriza.Text = '' then
  begin
    showmessage('Clave incorrecta');
    CloseFile(json);
    exit;
  end;

  s := 'select id_operador,id_perfil from operador where login=''' +
    usuario_autoriza.Text + ''' and clave=''' + pass_autoriza.Text + '''';
  ModuloBD.qSS_Query3.close;
  ModuloBD.qSS_Query3.sql.Clear;
  ModuloBD.qSS_Query3.sql.Add(s);
  ModuloBD.qSS_Query3.open;

  id_operadorau := ModuloBD.qSS_Query3.FieldByName('id_operador').AsString;
  id_perfil := ModuloBD.qSS_Query3.FieldByName('id_perfil').AsString;

  if (id_operadorau = '') or (id_perfil = '') then
  begin
    showmessage('Error con el operador');
    pass_autoriza.Text := '';
    CloseFile(json);
    exit;
  end;

  s := ' select pp.id_privilegio as privilegio,pf.ID_PERFIL as perfil from perfil_privilegio pp, perfil pf'
    + ' where pf.DESCRIPCION=''Autoriza Nota Pedido Interna'' and pp.id_perfil=pf.id_perfil and '
    + 'pf.id_perfil=' + id_perfil +
    ' or pp.ID_PRIVILEGIO=241 and pp.id_perfil=pf.id_perfil and pf.id_perfil=' +
    id_perfil;
  ModuloBD.qSS_Query3.close;
  ModuloBD.qSS_Query3.sql.Clear;
  ModuloBD.qSS_Query3.sql.Add(s);
  ModuloBD.qSS_Query3.open;

  if not ModuloBD.qSS_Query3.Eof then
  begin
    autoriza_Nota := True;
    showmessage('Se Autorizo nota de pedido, correctamente');
    Writeln(json, 'El operador "' + mainform.login +
      '". Cuenta con Autorizacion para nota de pedido');
    CloseFile(json);
    AUT := '';
    sprocesar.click;
    if Cancelar = True then
      exit;
    AUT := 'SI';
    Estado.Caption := 'Autorizada';
  end
  else
  begin
    showmessage
      ('El operador no tienen privilegio para la autorizacion de Nota de pedido');
    usuario_autoriza.Text := '';
    pass_autoriza.Text := '';
    sprocesar.Enabled := False;
    Writeln(json, 'El operador "' + mainform.login +
      '", no cuenta con Autorizacion para nota de pedido');
    id_operadorau := '';
    Estado.Caption := 'Pendiente';
    CloseFile(json);
    exit;
  end;
  Imprimir(npedido.Text);
  GeneroAdjunto(npedido.Text);
  s := 'select servidor,puerto,usuario,password,seguridad from conf_correo';
  ModuloBD.qSS_Query5.close;
  ModuloBD.qSS_Query5.sql.Clear;
  ModuloBD.qSS_Query5.sql.Add(s);
  ModuloBD.qSS_Query5.open;
  if ModuloBD.qSS_Query5.FieldByName('servidor').AsString <> '' then
  Begin
    Enviarmensaje();
  End;
  Pl_Autoriza.Visible := False;
  Pl_Autoriza.SendToBack;
  usuario_autoriza.Text := '';
  pass_autoriza.Text := '';

end;

procedure TFrmSolicituPedido.Btn_CancelClick(Sender: TObject);
begin
  Pl_Autoriza.Visible := False;
  Pl_Autoriza.SendToBack;
end;

procedure TFrmSolicituPedido.Button1Click(Sender: TObject);
var
  i: Integer;
begin
  for i := detallenota.Row to detallenota.RowCount - 1 do
    detallenota.Rows[i] := detallenota.Rows[i + 1];

  if detallenota.RowCount > 2 then
    detallenota.RowCount := detallenota.RowCount - 1
  else
    // AGREGAR TITULO A COLUMNA VER EN LA PRIMERA FILA
    detallenota.Col := 0;
  detallenota.SetFocus;
end;

procedure TFrmSolicituPedido.Button2Click(Sender: TObject);
begin
  PArticulos.Visible := False;
  exit;
end;

procedure TFrmSolicituPedido.Chk_AutorizaClick(Sender: TObject);
var
  registros: Integer;
begin

  registros := detallenota.RowCount;

  NombreLog := ExtractFilePath(ParamStr(0)) + 'Backoffice' +
    DateTimeToStr(date) + '.txt';
  AssignFile(json, NombreLog);
{$I-}
  append(json);
{$I+}
  if IOResult <> 0 then
    Rewrite(json);

  Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));
  Writeln(json, '"' + mainform.login +
    '" Solicita Autorizacion para nota de pedido, N°' + npedido.Text);
  CloseFile(json);

  if Chk_Autoriza.Checked = True then
  begin
    if autoriza_Nota = False then
    begin
      Pl_Autoriza.Visible := True;
    end;
  end;

end;

procedure TFrmSolicituPedido.detallenotaClick(Sender: TObject);
var
  Id, ila, iva, ult_precio, s, ucompra, ureceta: String;
  utilizable, cantidad: Real;
begin
  if USA_DESPERDICIO = True then
  Begin
    if (detallenota.Row > 0) and (detallenota.Rows[detallenota.Row].strings[0]
      <> '') then
    Begin
      s := 'select id_Articulo,impuesto1,impuesto2,precio from articulo ' +
        'where id_articulo=' + detallenota.Rows[detallenota.Row].strings[0];
      PQueryADO(ModuloBD.qSS_Query1, s, 'o', 'ID_LOCAL OC: WebService');

      ila := ModuloBD.qSS_Query1.FieldByName('impuesto2').AsString;
      iva := ModuloBD.qSS_Query1.FieldByName('impuesto1').AsString;
      ult_precio := ModuloBD.qSS_Query1.FieldByName('precio').AsString;
      Id := ModuloBD.qSS_Query1.FieldByName('id_articulo').AsString;

      s := 'select cu.INVXUTILIZABLE as usa,u.ABREV as unid,' +
        'u2.NOMBRE as compra,u3.nombre as receta ' +
        'from conversion_unid cu,unidad u,unidad u2, unidad u3 ' +
        'where cu.ID_UNID_INVENTARIO=u.ID_UNIDAD and cu.ID_UNID_COMPRA=u2.ID_UNIDAD '
        + 'and cu.ID_UNID_RECETA=u3.ID_UNIDAD ' + 'and cu.id_articulo=' +
        detallenota.Rows[detallenota.Row].strings[0];
      PQueryADO(ModuloBD.qSS_Query1, s, 'o', 'ID_LOCAL OC: WebService');
      if Trim(detallenota.Rows[detallenota.Row].strings[2]) = '' then
        cantidad := 0
      Else
        cantidad := StrToFloat(detallenota.Rows[detallenota.Row].strings[2]);

      utilizable := ModuloBD.qSS_Query1.FieldByName('usa').AsFloat * cantidad;
      ucompra := ModuloBD.qSS_Query1.FieldByName('compra').AsString;
      ureceta := ModuloBD.qSS_Query1.FieldByName('receta').AsString;
      detallenota.ShowHint := True;
      detallenota.Hint := 'Articulo : ' + Id + Chr(13) + 'Costo : ' + ult_precio
        + Chr(13) + 'Iva : ' + iva + Chr(13) + 'Ila : ' + ila + Chr(13) +
        'Unidad Inv : ' + ModuloBD.qSS_Query1.FieldByName('unid').AsString +
        Chr(13) + 'Utilizable : ' + FloatToStr(utilizable) + Chr(13) +
        'Unid. Compra : ' + ucompra + Chr(13) + 'Unid. Receta : ' + ureceta;
    End;
  End;
end;

procedure TFrmSolicituPedido.detallenotaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  bodegaorigen, bodegadestino, bodega: String;
  i, jj, j: Integer;
  ArtOK: Boolean;
begin
  ArtOK := False;
  bodegaorigen := bodegao.Text;
  bodegadestino := bodegad.Text;

  if bodegaorigen = '' then
  begin
    showmessage('Debe Seleccionar bodega Origen');
    bodegao.SetFocus;
    exit;
  end;

  if bodegaorigen = '' then
  begin
    showmessage('Debe Seleccionar bodega Destino');
    bodegad.SetFocus;
    exit;
  end
  Else
  begin
    bodega := 'and sb.id_bodega=' + IntToStr(bodegao.KeyValue);
  end;

  if (detallenota.Col = 0) and (Key in [VK_TAB]) then
  begin

    id_tmp := detallenota.Cells[0, detallenota.Row];
    jj := 0;
    if (detallenota.Cells[0, detallenota.Row] <> '') and
      (detallenota.Cells[1, detallenota.Row] <> '') then
    { if (detallenota.Cells[0, detallenota.Row] <> '') then }
    begin
      for j := 0 to (detallenota.RowCount - 1) do
      begin
        if detallenota.Cells[0, j] = id_tmp then
        begin
          jj := jj + 1;
          if jj > 1 then
          begin
            showmessage('El Articulo ' + nombre_original +
              ', ha sido agregado');
            detallenota.Cells[0, detallenota.Row] := '';
            NArticulos.ClearAll;
            qSS_QArticulos.Active := False;
            qSS_QArticulos.sql.Text :=
              'select ar.id_articulo as id,ar.nombre as nombre,sb.cantidad as cantidad,un.nombre as unidad'
              + ' from articulo ar, unidad un, conversion_unid cu,stock_bodega sb '
              + 'where ar.activo=1 and ar.id_articulo=cu.ID_ARTICULO and cu.ID_UNID_INVENTARIO=un.ID_UNIDAD '
              + '' + bodega +
              ' and sb.ID_ARTICULO=ar.ID_ARTICULO and ar.nombre like ''%' +
              Trim(UpperCase(detallenota.Cells[1, detallenota.Row])) + '%'' ';
            qSS_QArticulos.Active := True;
            i := 1;

            if qSS_QArticulos.RecordCount = 1 then
            begin
              detallenota.Cells[0, detallenota.Row] :=
                qSS_QArticulos.FieldByName('id').AsString;
              detallenota.Cells[1, detallenota.Row] :=
                qSS_QArticulos.FieldByName('nombre').AsString;
              detallenota.Cells[3, detallenota.Row] :=
                qSS_QArticulos.FieldByName('unidad').AsString;
              exit;
            end
            else
              exit;
          end;
        end;
      end;

      qSS_QArticulos.sql.Text := '';
      NArticulos.ClearAll;

      qSS_QArticulos.Active := False;
      qSS_QArticulos.sql.Text :=
        'select ar.id_articulo as id,ar.nombre as nombre,sb.cantidad as cantidad,un.nombre as unidad'
        + ' from articulo ar, unidad un, conversion_unid cu,stock_bodega sb ' +
        'where ar.activo=1 and ar.id_articulo=cu.ID_ARTICULO and cu.ID_UNID_INVENTARIO=un.ID_UNIDAD '
        + '' + bodega +
        ' and sb.ID_ARTICULO=ar.ID_ARTICULO and ar.id_articulo=''' +
        detallenota.Cells[0, detallenota.Row] + ''' ';
      qSS_QArticulos.Active := True;
      // ShowMessage(' Prueba'+detallenota.Cells[0, detallenota.Row].);
      if not qSS_QArticulos.Eof then
      begin
        Application.Title := 'Advertencia Nota Pedido ';
        showmessage('Articulo      : ' + qSS_QArticulos.FieldByName('nombre')
          .AsString + '' + Chr(13) + 'Bodega Origen : ' + bodegaorigen + '' +
          Chr(13) + 'Stock Bodega   : ' + qSS_QArticulos.FieldByName('cantidad')
          .AsString + ' ' + qSS_QArticulos.FieldByName('unidad').AsString);
        detallenota.Cells[0, detallenota.Row] :=
          qSS_QArticulos.FieldByName('id').AsString;
        detallenota.Cells[1, detallenota.Row] :=
          qSS_QArticulos.FieldByName('nombre').AsString;
        detallenota.Cells[3, detallenota.Row] :=
          qSS_QArticulos.FieldByName('unidad').AsString;

      end;
    end;
  end;
end;

procedure TFrmSolicituPedido.detallenotaKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  prueba, id_tmp, bodegaorigen, bodegadestino: string;
  i, j, jj, r: Integer;
  bodega, sscosto: String;
  SwOk: Boolean;
begin
  SwOk := False;
  bodegaorigen := bodegao.Text;
  bodegadestino := bodegad.Text;

  if bodegaorigen = '' then
  begin
    showmessage('Debe Seleccionar bodega Origen');
    bodegao.SetFocus;
    exit;
  end;

  if bodegaorigen = '' then
  begin
    showmessage('Debe Seleccionar bodega Destino');
    bodegad.SetFocus;
    exit;
  end
  Else
  begin
    bodega := 'and sb.id_bodega=' + IntToStr(bodegao.KeyValue);
  end;

  if (Key in [VK_TAB]) then
  begin

    id_tmp := detallenota.Cells[0, detallenota.Row];
    jj := 0;
    if (detallenota.Cells[0, detallenota.Row] <> '') and
      (detallenota.Cells[1, detallenota.Row] <> '') then
    begin
      for j := 0 to (detallenota.RowCount - 1) do
      begin
        if detallenota.Cells[0, j] = id_tmp then
        begin
          jj := jj + 1;
          if jj > 1 then
          begin
            showmessage('El Articulo ' + nombre_original +
              ', ha sido agregado');
            exit;
          end;
        end;
      end;

      if (detallenota.Cells[2, detallenota.Row].ToLower <> '') and
        (detallenota.Cells[1, detallenota.Row] <> '') then
      begin
        if (detallenota.Cells[0, detallenota.Row] = '') or
          (detallenota.Cells[1, detallenota.Row] = '') then
        begin
          showmessage('error al agregar el articulo');
        end
        else
        begin
          if detallenota.Cells[2, detallenota.Row] <> '' then
          begin
            detallenota.RowCount := detallenota.RowCount + 1;
            detallenota.Row := detallenota.Row + 1;
            detallenota.Col := 1;
            detallenota.SetFocus;
          end;
        end;
      end;
    end;

    id_tmp := detallenota.Cells[0, detallenota.Row];
    jj := 0;
    if (detallenota.Cells[0, detallenota.Row] <> '') and
      (detallenota.Cells[1, detallenota.Row] = '') then
    begin
      for j := 0 to (detallenota.RowCount - 1) do
      begin
        if detallenota.Cells[0, j] = id_tmp then
        begin
          jj := jj + 1;
          if jj > 1 then
          begin
            showmessage('El Articulo ' + NArticulos.Cells[1, NArticulos.Row] +
              ' Ya ha sido agregado');
            detallenota.Cells[0, detallenota.Row] := '';
            exit;
          end;
        end;
      end;

      NArticulos.ClearAll;
      qSS_QArticulos.Active := False;
      qSS_QArticulos.sql.Text :=
        'select ar.id_articulo as id,ar.nombre as nombre,sb.cantidad as cantidad,un.nombre as unidad,sb.costoini as costo '
        + ' from articulo ar, unidad un, conversion_unid cu,stock_bodega sb ' +
        'where ar.activo=1 and ar.id_articulo=cu.ID_ARTICULO and cu.ID_UNID_INVENTARIO=un.ID_UNIDAD '
        + '' + bodega +
        ' and sb.ID_ARTICULO=ar.ID_ARTICULO and ar.id_articulo=''' +
        detallenota.Cells[0, detallenota.Row] + ''' ';
      qSS_QArticulos.Active := True;
      SwOk := True;

      if not qSS_QArticulos.Eof then
      begin
        Application.Title := 'Advertencia Nota Pedido ';
        showmessage('Articulo      : ' + qSS_QArticulos.FieldByName('nombre')
          .AsString + '' + Chr(13) + 'Bodega Origen : ' + bodegaorigen + '' +
          Chr(13) + 'Stock Bodega   : ' + qSS_QArticulos.FieldByName('cantidad')
          .AsString + ' ' + qSS_QArticulos.FieldByName('unidad').AsString);
        detallenota.Cells[0, detallenota.Row] :=
          qSS_QArticulos.FieldByName('id').AsString;
        detallenota.Cells[1, detallenota.Row] :=
          qSS_QArticulos.FieldByName('nombre').AsString;
        detallenota.Col := 2;
        detallenota.Cells[3, detallenota.Row] :=
          qSS_QArticulos.FieldByName('unidad').AsString;

        sscosto :=
          'select ar.id_articulo,cu.INVXCOMPRA,ar.precio,(ar.precio) as costo '
          + 'from conversion_unid cu,articulo ar where cu.id_articulo=ar.id_articulo '
          + 'and ar.id_articulo=' + qSS_QArticulos.FieldByName('id').AsString;
        ModuloBD.qSS_QCosto.close;
        ModuloBD.qSS_QCosto.sql.Clear;
        ModuloBD.qSS_QCosto.sql.Add(sscosto);
        try
          ModuloBD.qSS_QCosto.open;
          detallenota.Cells[4, detallenota.Row] :=
            FormatFloat('0.000', ModuloBD.qSS_QCosto.FieldByName
            ('costo').AsFloat);
        Except
          detallenota.Cells[4, detallenota.Row] := '0.000';
        end;
        detallenota.SetFocus;
      end
      else
      begin
        detallenota.Cells[0, detallenota.Row] := '';
        detallenota.Cells[1, detallenota.Row] := '';
        detallenota.Cells[3, detallenota.Row] := '';
        detallenota.Cells[4, detallenota.Row] := '';
      end;
    end;

    if (detallenota.Cells[1, detallenota.Row] <> '') and
      (detallenota.Cells[0, detallenota.Row] = '') then
    begin

      if (detallenota.Cells[1, detallenota.Row] = '') then
      begin
        qSS_QArticulos.Active := False;
        qSS_QArticulos.sql.Text :=
          'select ar.id_articulo as id,ar.nombre as nombre,un.nombre as unidad'
          + ' from articulo ar, unidad un, conversion_unid cu ' +
          'where ar.activo=1 and ar.id_articulo=cu.ID_ARTICULO and cu.ID_UNID_INVENTARIO=un.ID_UNIDAD ';
        qSS_QArticulos.Active := True;
      end
      else
      begin
        NArticulos.ClearAll;
        qSS_QArticulos.Active := False;
        qSS_QArticulos.sql.Text :=
          'select ar.id_articulo as id,ar.nombre as nombre,sb.cantidad as cantidad,un.nombre as unidad,sb.costoini as costo '
          + ' from articulo ar, unidad un, conversion_unid cu,stock_bodega sb '
          + 'where ar.id_articulo=cu.ID_ARTICULO and cu.ID_UNID_INVENTARIO=un.ID_UNIDAD '
          + '' + bodega +
          ' and ar.activo=1 and sb.ID_ARTICULO=ar.ID_ARTICULO and ar.nombre like ''%'
          + Trim(UpperCase(detallenota.Cells[1, detallenota.Row])) + '%'' ';
        qSS_QArticulos.Active := True;
        i := 1;

        if qSS_QArticulos.RecordCount = 1 then
        begin
          detallenota.Cells[0, detallenota.Row] :=
            qSS_QArticulos.FieldByName('id').AsString;
          detallenota.Cells[1, detallenota.Row] :=
            qSS_QArticulos.FieldByName('nombre').AsString;
          detallenota.Cells[3, detallenota.Row] :=
            qSS_QArticulos.FieldByName('unidad').AsString;

          sscosto :=
            'select ar.id_articulo,cu.INVXCOMPRA,ar.precio,(ar.precio) as costo '
            + 'from conversion_unid cu,articulo ar where cu.id_articulo=ar.id_articulo and ar.id_articulo='
            + qSS_QArticulos.FieldByName('id').AsString;
          ModuloBD.qSS_QCosto.close;
          ModuloBD.qSS_QCosto.sql.Clear;
          ModuloBD.qSS_QCosto.sql.Add(sscosto);
          try
            ModuloBD.qSS_QCosto.open;
            detallenota.Cells[4, detallenota.Row] :=
              FormatFloat('0.000',
              ModuloBD.qSS_QCosto.FieldByName('costo').AsFloat);
          Except
            detallenota.Cells[4, detallenota.Row] := '0';
          end;

        end
        else
        begin
          PArticulos.Visible := True;
          PArticulos.BringToFront;
          epatron.Text := detallenota.Cells[1, detallenota.Row];

          While not qSS_QArticulos.Eof do
          begin
            NArticulos.Cells[0, i] := qSS_QArticulos.FieldByName('id').AsString;
            NArticulos.Cells[1, i] := qSS_QArticulos.FieldByName
              ('nombre').AsString;
            NArticulos.Cells[2, i] := qSS_QArticulos.FieldByName
              ('cantidad').AsString;
            NArticulos.Cells[3, i] := qSS_QArticulos.FieldByName
              ('unidad').AsString;
            sscosto :=
              'select ar.id_articulo,cu.INVXCOMPRA,ar.precio,(ar.precio) as costo '
              + 'from conversion_unid cu,articulo ar where cu.id_articulo=ar.id_articulo and ar.id_articulo='
              + qSS_QArticulos.FieldByName('id').AsString;
            ModuloBD.qSS_QCosto.close;
            ModuloBD.qSS_QCosto.sql.Clear;
            ModuloBD.qSS_QCosto.sql.Add(sscosto);
            try
              ModuloBD.qSS_QCosto.open;
              NArticulos.Cells[4, i] :=
                FormatFloat('0.000',
                ModuloBD.qSS_QCosto.FieldByName('costo').AsFloat);
            Except
              NArticulos.Cells[4, i] := '0';
            end;

            NArticulos.AddRow;
            i := i + 1;
            qSS_QArticulos.Next
          end;
          NArticulos.ColWidths[0] := 40;
          NArticulos.Cells[0, 0] := 'Id Art';
          NArticulos.ColWidths[1] := 170;
          NArticulos.Cells[1, 0] := 'NOMBRE ARTICULO';
          NArticulos.ColWidths[2] := 70;
          NArticulos.Cells[2, 0] := 'S. Origen';
          NArticulos.ColWidths[3] := 70;
          NArticulos.Cells[3, 0] := 'UNIDAD';
          NArticulos.ColWidths[4] := 70;
          NArticulos.Cells[4, 0] := 'COSTO';

          NArticulos.Visible := True;
          NArticulos.BringToFront;
          NArticulos.SetFocus;
        end;
      end;
    end;
  end;
  if (detallenota.Cells[0, detallenota.Row].ToLower <> '') and
    (detallenota.Cells[1, detallenota.Row] <> '') then
  begin
    if (detallenota.Cells[2, detallenota.Row].ToLower = '') or
      (detallenota.Cells[2, detallenota.Row] = '0') then
      detallenota.Cells[2, detallenota.Row] := '1';
  end;
end;

procedure TFrmSolicituPedido.detallenotaSelectCell(Sender: TObject;
  ACol, ARow: Integer; var CanSelect: Boolean);
begin
  id_tmp := detallenota.Cells[0, detallenota.Row];
  if Estado.Caption = 'Nueva' then
  begin
    case ACol of
      0:
        detallenota.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      1:
        detallenota.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      2:
        detallenota.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      3:
        detallenota.options := [goVertLine, goHorzLine, goFixedHorzLine,
          goFixedVertLine, goTabs];
      4:
        detallenota.options := [goVertLine, goHorzLine, goFixedHorzLine,
          goFixedVertLine, goTabs];
    else
      detallenota.options := [goVertLine, goHorzLine, goFixedHorzLine,
        goFixedVertLine, goTabs];
    end;
  end;
  if Estado.Caption = 'Pendiente' then
  begin
    case ACol of
      0:
        detallenota.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      1:
        detallenota.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      2:
        detallenota.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      3:
        detallenota.options := [goVertLine, goHorzLine, goFixedHorzLine,
          goFixedVertLine, goTabs];
      4:
        detallenota.options := [goVertLine, goHorzLine, goFixedHorzLine,
          goFixedVertLine, goTabs];
    else
      detallenota.options := [goVertLine, goHorzLine, goFixedHorzLine,
        goFixedVertLine, goTabs];
    end;
  end;
end;

procedure TFrmSolicituPedido.EPatronChange(Sender: TObject);
var
  i: Integer;
  bodega, sscosto: String;
begin

  if IntToStr(bodegao.KeyValue) = '' then
  begin
    showmessage('Debe Seleccionar bodega origen');
    exit;
  end
  Else
  begin
    bodega := 'and sb.id_bodega=' + IntToStr(bodegao.KeyValue);
  end;
  NArticulos.ClearAll;
  qSS_QArticulos.Active := False;
  qSS_QArticulos.sql.Text :=
    'select ar.id_articulo as id,ar.nombre as nombre,sb.cantidad as cantidad,' +
    'un.nombre as unidad,sb.costoini as costo,(ar.precio) as pcosto from articulo ar, unidad un, conversion_unid cu, stock_bodega sb '
    + 'where ar.activo=1 and ar.id_articulo=cu.ID_ARTICULO and cu.ID_UNID_INVENTARIO=un.ID_UNIDAD '
    + '' + bodega + '  and sb.ID_ARTICULO=ar.ID_ARTICULO and ar.nombre like '
    + QuotedStr( epatron.Text + '%');
  qSS_QArticulos.Active := True;
  i := 1;
  While not qSS_QArticulos.Eof do
  begin
    NArticulos.Cells[0, i] := qSS_QArticulos.FieldByName('id').AsString;
    NArticulos.Cells[1, i] := qSS_QArticulos.FieldByName('nombre').AsString;
    NArticulos.Cells[2, i] := qSS_QArticulos.FieldByName('Cantidad').AsString;
    NArticulos.Cells[3, i] := qSS_QArticulos.FieldByName('unidad').AsString;
    NArticulos.Cells[4, i] := qSS_QArticulos.FieldByName('pcosto').AsString;

    // BY HSB porque?
   { sscosto :=
      'select ar.id_articulo,cu.INVXCOMPRA,ar.precio,(ar.precio) as costo ' +
      'from conversion_unid cu,articulo ar where cu.id_articulo=ar.id_articulo '
      + 'and ar.id_articulo=' + qSS_QArticulos.FieldByName('id').AsString;
    ModuloBD.qSS_QCosto.close;
    ModuloBD.qSS_QCosto.sql.Clear;
    ModuloBD.qSS_QCosto.sql.Add(sscosto);
    try
      ModuloBD.qSS_QCosto.open;
      NArticulos.Cells[4, i] := ModuloBD.qSS_QCosto.FieldByName
        ('costo').AsString;
    Except
      NArticulos.Cells[4, i] := '0';
    end; }
    NArticulos.AddRow;
    i := i + 1;
    qSS_QArticulos.Next
  end;
  NArticulos.ColWidths[0] := 40;
  NArticulos.Cells[0, 0] := 'Id Art';
  NArticulos.ColWidths[1] := 170;
  NArticulos.Cells[1, 0] := 'NOMBRE ARTICULO';
  NArticulos.ColWidths[2] := 70;
  NArticulos.Cells[2, 0] := 'S. Origen';
  NArticulos.ColWidths[3] := 70;
  NArticulos.Cells[3, 0] := 'UNIDAD';
  NArticulos.ColWidths[4] := 70;
  NArticulos.Cells[4, 0] := 'COSTO';



end;

procedure TFrmSolicituPedido.FormActivate(Sender: TObject);
var
  s: string;
  i: Integer;
begin
  id_pedido := '0';
  AUT := 'SI';

  if Estado.Caption = 'Autorizada' then
  begin
    Mostrar.Visible := True;
    sprocesar.Visible := False;
    Button1.Visible := False;
    Btnautorizar.Visible := False;
    detallenota.Enabled := False;
    bodegao.Enabled := False;
    bodegad.Enabled := False;
    Edit1.Enabled := False;
  end;

  if Estado.Caption = 'Nueva' then
    Mostrar.Visible := False;

  detallenota.ColWidths[0] := 40;
  detallenota.Cells[0, 0] := 'Id Art';
  detallenota.ColWidths[1] := 170;
  detallenota.Cells[1, 0] := 'NOMBRE ARTICULO';
  detallenota.ColWidths[2] := 70;
  detallenota.Cells[2, 0] := 'CANTIDAD';
  detallenota.ColWidths[3] := 55;
  detallenota.Cells[3, 0] := 'UNIDAD';
  detallenota.ColWidths[4] := 55;
  detallenota.Cells[4, 0] := 'COSTO';

  if (Estado.Caption = 'Pendiente') or (Estado.Caption = 'Autorizada') then
  begin
    // ENVIO CORREO CON LA NUEVA NOTA DE PEDIDO

    s := 'SELECT ar.id_articulo as id,ar.NOMBRE as nombre,np.cantidad as cantidad,un.NOMBRE as unidad,np.costo as costo '
      + 'FROM articulo ar,unidad un,conversion_unid cu, nota_pedido_detalle np WHERE '
      + 'ar.id_articulo=cu.ID_ARTICULO and id_unid_inventario=un.ID_UNIDAD and '
      + 'np.id_Articulo=ar.id_Articulo and np.id_pedido=' + npedido.Text +
      ' ORDER BY ar.NOMBRE asc';
    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    ModuloBD.qSS_Query1.open;
    i := 1;
    while not ModuloBD.qSS_Query1.Eof do
    begin
      detallenota.Cells[0, i] := ModuloBD.qSS_Query1.FieldByName('id').AsString;
      detallenota.Cells[1, i] := ModuloBD.qSS_Query1.FieldByName
        ('nombre').AsString;
      detallenota.Cells[2, i] := ModuloBD.qSS_Query1.FieldByName
        ('cantidad').AsString;
      detallenota.Cells[3, i] := ModuloBD.qSS_Query1.FieldByName
        ('unidad').AsString;
      detallenota.Cells[4, i] := FormatFloat('0.000',
        ModuloBD.qSS_Query1.FieldByName('costo').AsFloat);
      i := i + 1;
      ModuloBD.qSS_Query1.Next;
    end;
  end;

  if ALARMA_INVENTARIO_PAUSADO = True then
  begin
    Btnautorizar.Visible := False;
  end;
end;

procedure TFrmSolicituPedido.FormCreate(Sender: TObject);
var
  s: string;
begin

  Cancelar := False;
  Pl_Autoriza.SendToBack;
  id_operadorau := '';
  NArticulos.SendToBack;
  autoriza_Nota := False;
  NArticulos.ColWidths[0] := 40;
  NArticulos.Cells[0, 0] := 'Id Art';
  NArticulos.ColWidths[1] := 170;
  NArticulos.Cells[1, 0] := 'NOMBRE ARTICULO';
  NArticulos.ColWidths[2] := 70;
  NArticulos.Cells[2, 0] := 'CANTIDAD';
  NArticulos.ColWidths[3] := 70;
  NArticulos.Cells[3, 0] := 'UNIDAD';
  NArticulos.ColWidths[4] := 70;
  NArticulos.Cells[4, 0] := 'COSTO';

end;

procedure TFrmSolicituPedido.FormShow(Sender: TObject);
begin
  // BY HSB
  if not qSS_borigen.Active then
    qSS_borigen.Active := True;

  if not qSS_bdestino.Active then
    qSS_bdestino.Active := True;
end;

procedure TFrmSolicituPedido.GarticuloKeyPress(Sender: TObject; var Key: Char);
begin
  if (detallenota.Col = 1) or (detallenota.Col = 4) or (detallenota.Col = 3)
  then // id_articulo  y cantidad
    if not(ord(Key) in [48 .. 57, 8, 46]) then
      Key := Chr(0);
end;

procedure TFrmSolicituPedido.MostrarClick(Sender: TObject);
begin
  Imprimir(npedido.Text);

  if Estado.Caption = 'Autorizada' then
  begin
    if Expor_Excel.Checked = True then
    begin
      ExportaExcel(npedido.Text);
    end;
  end;
end;

procedure TFrmSolicituPedido.NarticulosDblClick(Sender: TObject);
var
  i: Integer;
begin
  i := detallenota.RowCount;
  if NArticulos.Row = 0 then
    exit;

  for i := 0 to (detallenota.RowCount - 1) do
  begin
    if detallenota.Cells[0, i] = NArticulos.Cells[0, NArticulos.Row] then
    begin
      showmessage('El Articulo ' + NArticulos.Cells[1, NArticulos.Row] +
        ' Ya ha sido agregado');
      exit;
    end;
  end;

  detallenota.Cells[0, detallenota.Row] := NArticulos.Cells[0, NArticulos.Row];
  // ID_ARTICULO
  detallenota.Cells[1, detallenota.Row] := NArticulos.Cells[1, NArticulos.Row];
  // NOMBRE ARTICULO
  detallenota.Cells[3, detallenota.Row] := NArticulos.Cells[3, NArticulos.Row];
  // NOMBRE UNIDAD
  detallenota.Cells[4, detallenota.Row] := NArticulos.Cells[4, NArticulos.Row];
  detallenota.Col := 2;
  detallenota.SetFocus;
  PArticulos.Visible := False;
  PArticulos.SendToBack;
end;

procedure TFrmSolicituPedido.sprocesarClick(Sender: TObject);
var
  id_mov, idoc, id_articulo, id_transferencia, ndocumentos, i, j, id_mesa,
    id_tipoDocto, id_cliente: Integer;
  stockant, enstock: Real;
  s, squery, id_local_destino, externa_estado, id_td: String;
  Extern: Boolean;
  SaldoArt, CostoARt, CostoArtAnt, STockArtAnt, Punitcompra, cant_articulo,
    StockOrigen: Real;
  Mayor1, Mayor2, id_merma: Integer;
  sqlOK: Boolean; // -- alejandra commit
  id_turno: Integer;
  ComentExt, msn: string;
  PtrCuenta: Integer;

  IdLocal, IdCliente, TipoDocto, PeriodoAtencion: string;
  RutLocal, NombreLocal, TDocto, NombreSucursal: string;

  DireccionLocal, ComunaLocal, CiudadLocal, iva, InfoReceptor, IdLocalSII,
    GiroLocal: string;

  LineaCeroGuia, HeadGuia, DiaFiscalGuia, NumeroGuiaElectronica,
    FechaVcmtoGuia: string;
  LoginOpGuia, InfoEmisorGuia, LineaGuiaElectronica, DiaFiscal, TipoPago,
    IvaSTR: string;
  IvaGuia, TotalNetoGuiaElectronica, TotalIVAGuiaElectronica,
    TotalGuiaElectronica: Real;
  RutPrinter, DVPrinter, RutCLPrinter, DvCLPrinter, NombreCLPrinter,
    ActividadEconomica, LineaDespuesTotal: string;
  RutReceptor, NombreReceptor, GiroReceptor, TelefonoReceptor,
    DireccionReceptor, ComunaReceptor, CiudadReceptor: string;
  PrecioUnitNeto: Real;

  arch: TextFile;
  Neto, Consumo, Division: Real;

  Folio, Contador: Integer;
  LineaDetalle, NombreArchivo, InfoEmisorFactura, LlevaExenta: string;
  ParteEntera, ParteDecimal, CantVueltas, Vueltas: Integer;
  DoctoElectronico: string;
  { Variables Boleta Electronica }
  // obj:IDteControlDll1;
  pStrTed, pTmstp, pCodigo, pMensaje: widestring;
  pFolio: Integer;
  { - }

  { Facturacion ACEPTA }
  FolioAcepta: Integer;
  EMailReceptor: string;
  LineaCero, LineaEmisor, LineaReceptor: string;
  LineaTransporte, LineaTotales, LineaDescuento: string;
  SeparadorItem: string;
  LineaReferencia, LineaObservacion: string;
  FinDocto, LineaAEnviar: string;
  SiteInfo: TStringList;
  PrecioUnitSTR: string;
  IntentosEnvio: Integer;
  EstaOK: Boolean;
  Ceros, TotalBoletaAcepta: string;
  LineaAdjuntosBoleta: string;
  MontoEscrito: string;
  ArchLog: TextFile;
  NombreLog: String;
  html, fecha, hora: string;
  articulo, cantidad, costo: String;
  id_pedido: Integer;
  /// /  VARIABLES Transferencias
  sbodega, op_au: string;
  stockant_origen, stockant_destino: Real;
  json1, linea, linea1, llave_cierre, llave_apertura: string;
  factura_compra, opcion_documento, opcion_detalle: string;
  Direccion: string;
  Nombre, encabezado: string;
  json: TextFile;
  estado_envio: String;
  corchete_cierre, corchete_apertura: string;
  LHandler: TIdSSLIOHandlerSocketOpenSSL;
  StrJson, ResponseCode: string;
  jsonToSendWS: TStringStream;
  Impuesto_corregido: Double;
  Columnas, jj: Integer;
  jsonOrigen, jsonDestino, JsonNdoc: String;
  URL_WS_SOFTLAND: String;
  { - }
begin

  FormatSettings.DateSeparator := '-';
  FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
  FormatSettings.TimeSeparator := ':';
  FormatSettings.ShortTimeFormat := 'hh:mm:ss';

  sprocesar.Enabled := False;

  if Trim(detallenota.Cells[0, 1]) = '' then
  begin
    showmessage('No se han indicado articulos.');
    sprocesar.Enabled := True;
    exit;
  end;

  fecha := DateToStr(now);
  hora := TimeToStr(now);
  Estado_nota := '';
  s := 'select nombre,id_operador from operador where login=''' +
    mainform.login + '''';
  ModuloBD.qSS_Query1.close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.open;
  nombre_operador := ModuloBD.qSS_Query1.FieldByName('nombre').AsString;
  idoperadorlogin := ModuloBD.qSS_Query1.FieldByName('id_operador').AsString;

  if (bodegao.Text = '') then
  begin
    showmessage('Bodega Origen no es valida');
    sprocesar.Enabled := True;
    exit;
  end
  else if (bodegad.Text = '') then
  begin
    showmessage('Bodega Destino no es valida');
    sprocesar.Enabled := True;
    exit;
  end;

  if (bodegao.Text = bodegad.Text) then
  begin
    showmessage('No es posible generar nota de pedido' + #13#13 +
      '  entre la misma bodega');
    sprocesar.Enabled := True;
    exit;
  end;

  if Estado.Caption = 'Nueva' then
  begin
    // ENVIO CORREO CON LA NUEVA NOTA DE PEDIDO
    NombreLog := ExtractFilePath(ParamStr(0)) + 'Backoffice' +
      DateTimeToStr(date) + '.txt';
    AssignFile(json, NombreLog);
{$I-}
    append(json);
{$I+}
    if IOResult <> 0 then
      Rewrite(json);

    Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));
    Writeln(json, 'Operador "' + mainform.login +
      '" ingresa una nota de pedido ');

    Application.Title := 'METHODO S.A.';
    if MessageDlg('CONFIRMAR NOTA PEDIDO' + #13#13 + ' ¿ESTA SEGURO?',
      mtConfirmation, [mbYes, mbNo], 0) = mrNo then
    Begin
      CloseFile(json);
      sprocesar.Enabled := True;
      Cancelar := True;
      exit;
    End;
    close;

    {
      ///// VALIDANDO ACCESO /////////
      ModuloBD.qSS_QShowFactura.Close;
      ModuloBD.qSS_QShowFactura.SQL.Clear;
      ModuloBD.qSS_QShowFactura.SQL.Add('SHOW OPEN TABLES WHERE In_use > 0 like "nota_pedido";');
      ModuloBD.qSS_QShowFactura.open;

      if ModuloBD.qSS_QShowFactura.FieldByName('in_use').AsString='1' then
      begin
      panel1.Visible:=True;
      sleep (5129);
      panel1.Visible:=False;
      ModuloBD.qSS_QlockFactura.Close;
      ModuloBD.qSS_QlockFactura.SQL.Clear;
      ModuloBD.qSS_QlockFactura.SQL.Add('unlock tables;');
      ModuloBD.qSS_QlockFactura.ExecSQL;
      end
      else
      begin
      ModuloBD.qSS_QlockFactura.Close;
      ModuloBD.qSS_QlockFactura.SQL.Clear;
      ModuloBD.qSS_QlockFactura.SQL.Add('lock tables nota_pedido write;');
      ModuloBD.qSS_QlockFactura.ExecSQL;
      sleep (3022);
      end;

      sleep (5022);
      ModuloBD.qSS_QlockFactura.Close;
      ModuloBD.qSS_QlockFactura.SQL.Clear;
      ModuloBD.qSS_QlockFactura.SQL.Add('unlock tables;');
      ModuloBD.qSS_QlockFactura.ExecSQL;

      ////////////////////////////////////////////////////////////////////
    }

    if Estado.Caption = 'Nueva' then
    begin

    end;

    s := 'insert into nota_pedido (bodega_origen,bodega_destino,estado,fecha_ingreso,op_ingresa,'
      + 'op_autoriza,descripcion,Observacion,hora_ingreso)' + ' values (' + ''''
      + IntToStr(bodegao.KeyValue) + ''',' + '''' + IntToStr(bodegad.KeyValue) +
      ''',0,' + '''' + fecha + ''',' + idoperadorlogin + ',0,''' + Edit1.Text +
      ''',''' + Edit2.Text + ''',''' + TimeToStr(time) + ''')';
    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    try
      ModuloBD.qSS_Query1.ExecSQL;

    Except
      on E: Exception do
      begin
        showmessage(E.ClassName + ' error raised, with message : ' + E.Message);
        ModuloBD.qSS_Query2.close;
        CloseFile(json);
        exit;
      end;
    end;

    s := 'SELECT @@IDENTITY AS ultimo';
    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    ModuloBD.qSS_Query1.open;
    id_pedido := ModuloBD.qSS_Query1.FieldByName('ultimo').AsInteger;
    npedido.Text := IntToStr(id_pedido);

    for i := 1 to detallenota.RowCount do
    begin
      articulo := detallenota.Cells[0, i].ToLower;
      cantidad := detallenota.Cells[2, i].ToLower;
      costo := detallenota.Cells[4, i].ToLower;
      if (articulo <> '') and (cantidad <> '') then
      Begin
        s := 'insert into nota_pedido_detalle (id_pedido,id_articulo,cantidad,costo)'
          + ' values (' + IntToStr(id_pedido) + ',' + articulo + ',' + cantidad
          + ',' + costo + ')';
        ModuloBD.qSS_Query2.close;
        ModuloBD.qSS_Query2.sql.Clear;
        ModuloBD.qSS_Query2.sql.Add(s);
        try
          ModuloBD.qSS_Query2.ExecSQL;
        Except
          on E: Exception do
          begin
            showmessage(E.ClassName + ' error raised, with message : ' +
              E.Message);
            ModuloBD.qSS_Query2.close;
          end;
        end;
      end;
    end;

    s := 'Insert into operador_transaccion (id_operador,login,id_tipo_registro,fecha,observacion,hora,turno) '
      + 'values (' + idoperadorlogin + ',''' + mainform.login + ''',2,''' +
      fecha + ''',' + '''Se ingresa nota de pedido N°' + npedido.Text + ''','''
      + hora + ''',1)';
    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    ModuloBD.qSS_Query1.ExecSQL;
    CloseFile(json);
    FrmNotaPedidoBodega.qSS_NP.close;
    FrmNotaPedidoBodega.qSS_NP.sql.Text;
    FrmNotaPedidoBodega.qSS_NP.open;
    close;
  end;

  if Estado.Caption = 'Pendiente' then
  begin
    // ENVIO CORREO CON LA NUEVA NOTA DE PEDIDO
    NombreLog := ExtractFilePath(ParamStr(0)) + 'Backoffice' +
      DateTimeToStr(date) + '.txt';
    AssignFile(json, NombreLog);
{$I-}
    append(json);
{$I+}
    if IOResult <> 0 then
      Rewrite(json);

    Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));
    Writeln(json, 'Operador "' + mainform.login + '" Modifica nota de pedido N°'
      + npedido.Text);

    Application.Title := 'METHODO S.A.';
    if MessageDlg('CONFIRMAR NOTA PEDIDO' + #13#13 + ' ¿ESTA SEGURO?',
      mtConfirmation, [mbYes, mbNo], 0) = mrNo then
    Begin
      CloseFile(json);
      sprocesar.Enabled := True;
      Cancelar := True;
      exit;
    End;
    close;

    s := 'delete from nota_pedido_detalle where id_pedido=' + npedido.Text;
    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    ModuloBD.qSS_Query1.ExecSQL;

    for i := 1 to detallenota.RowCount do
    begin

      articulo := detallenota.Cells[0, i].ToLower;
      cantidad := detallenota.Cells[2, i].ToLower;
      costo := detallenota.Cells[4, i].ToLower;
      if (articulo <> '') and (cantidad <> '') then
      Begin
        s := 'insert into nota_pedido_detalle (id_pedido,id_articulo,cantidad,costo)'
          + ' values (' + npedido.Text + ',' + articulo + ',' + cantidad + ',' +
          costo + ')';
        ModuloBD.qSS_Query2.close;
        ModuloBD.qSS_Query2.sql.Clear;
        ModuloBD.qSS_Query2.sql.Add(s);
        try
          ModuloBD.qSS_Query2.ExecSQL;
        Except
          on E: Exception do
          begin
            showmessage(E.ClassName + ' error raised, with message : ' +
              E.Message);
            ModuloBD.qSS_Query2.close;
          end;
        end;
      end;
    end;

    s := 'Insert into operador_transaccion (id_operador,login,id_tipo_registro,fecha,observacion,hora,turno) '
      + 'values (' + idoperadorlogin + ',''' + mainform.login + ''',2,''' +
      fecha + ''',' + '''Se Modifica nota de pedido N°' + npedido.Text + ''','''
      + hora + ''',1)';
    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    ModuloBD.qSS_Query1.ExecSQL;

    // BY HSB no grababa datos de la cabecera al modificarlos.
    s := 'update nota_pedido set bodega_origen=' + QuotedStr(bodegao.KeyValue) +
      ', bodega_destino=' + QuotedStr(bodegad.KeyValue) + ',descripcion=' +
      QuotedStr(Trim(Edit1.Text)) + ',observacion=' + QuotedStr(Trim(Edit2.Text)
      ) + ' where id_pedido=' + npedido.Text;
    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    ModuloBD.qSS_Query1.ExecSQL;

    FrmNotaPedidoBodega.qSS_NP.close;
    FrmNotaPedidoBodega.qSS_NP.sql.Text;
    FrmNotaPedidoBodega.qSS_NP.open;
    close;
    Estado_nota := 'Modifica';
    CloseFile(json);
  end;

  if (autoriza_Nota = True) then
  begin
    {
      ModuloBD.qSS_QShowFactura.Close;
      ModuloBD.qSS_QShowFactura.SQL.Clear;
      ModuloBD.qSS_QShowFactura.SQL.Add('SHOW OPEN TABLES WHERE In_use > 0 like ''movart'';');
      ModuloBD.qSS_QShowFactura.open;

      if ModuloBD.qSS_QShowFactura.FieldByName('in_use').AsString='1' then
      begin
      panel1.Visible:=True;
      sleep (3129);
      panel1.Visible:=False;
      ModuloBD.qSS_QlockFactura.Close;
      ModuloBD.qSS_QlockFactura.SQL.Clear;
      ModuloBD.qSS_QlockFactura.SQL.Add('unlock tables;');
      ModuloBD.qSS_QlockFactura.ExecSQL;
      end
      else
      begin
      ModuloBD.qSS_QlockFactura.Close;
      ModuloBD.qSS_QlockFactura.SQL.Clear;
      ModuloBD.qSS_QlockFactura.SQL.Add('lock tables movart write;');
      ModuloBD.qSS_QlockFactura.ExecSQL;
      sleep (2022);
      end;

      sleep (3022);
      ModuloBD.qSS_QlockFactura.Close;
      ModuloBD.qSS_QlockFactura.SQL.Clear;
      ModuloBD.qSS_QlockFactura.SQL.Add('unlock tables;');
      ModuloBD.qSS_QlockFactura.ExecSQL;
    }
    /// ////////////////////////////
    squery := 'Insert into movart (descripcion,fecha,borigen,bdestino,tipo) values '
      + '(''Transferencia N Pedido Nº' + npedido.Text + ' (Ext)'',''' + fecha +
      ''',''' + bodegao.Text + ''',''' + bodegad.Text + ''',2)';
    ModuloBD.qSS_Qrebaje.close;
    ModuloBD.qSS_Qrebaje.sql.Clear;
    ModuloBD.qSS_Qrebaje.sql.Add(squery);
    try
      ModuloBD.qSS_Qrebaje.ExecSQL
    Except
      on E: Exception do
      begin
        showmessage(E.ClassName + ' error raised, with message : ' + E.Message);
        ModuloBD.qSS_sql.close;
      end;
    end;

    s := 'SELECT @@IDENTITY AS ultimo';
    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    ModuloBD.qSS_Query1.open;
    id_mov := ModuloBD.qSS_Query1.FieldByName('ultimo').AsInteger;

    Extern := False;
    sbodega :=
      'select id_bodega,nombre from bodega where externa=1 and id_bodega=' +
      IntToStr(bodegad.KeyValue);
    ModuloBD.qSS_sql.close;
    ModuloBD.qSS_sql.sql.Clear;
    ModuloBD.qSS_sql.sql.Add(sbodega);
    ModuloBD.qSS_sql.open;
    if not ModuloBD.qSS_sql.Eof then
    begin
      Extern := True;
    end
    else
    begin
      Extern := False;
    end;
    for i := 1 to detallenota.RowCount - 2 do
    begin
      if detallenota.Rows[i].strings[0] = '' then
      begin

      end
      else
      begin

        // LLENO BODEGA DESTINO
        id_articulo := StrToInt(detallenota.Rows[i].strings[0]);
        cant_articulo := StrToFloat(detallenota.Rows[i].strings[2]);
        stockant_destino := 0;
        stockant_origen := 0;

        // Actualización de Bodega - Antes estaba despues de DetMovArt, cambiado 18/05/2009
        sbodega := 'select * from Stock_bodega S,Bodega B' +
          ' where S.id_articulo=' + IntToStr(id_articulo) + ' and S.id_bodega='
          + IntToStr(bodegao.KeyValue) + '' + ' And S.Id_Bodega=B.Id_Bodega';
        ModuloBD.qSS_sql.close;
        ModuloBD.qSS_sql.sql.Clear;
        ModuloBD.qSS_sql.sql.Add(sbodega);
        ModuloBD.qSS_sql.open;
        /// ////VALIDO REGISTRO BODEGA
        if not ModuloBD.qSS_sql.Eof then
        begin
          stockant_origen := ModuloBD.qSS_sql.FieldByName('cantidad').AsFloat;
        end
        else
        begin

          sbodega :=
            'Insert into stock_bodega (id_bodega,id_articulo,cantidad,unid,nombre,stockini) values '
            + '(' + IntToStr(bodegao.KeyValue) + ',' + IntToStr(id_articulo) +
            ',''' + FloatToStr(cant_articulo) + ''',' + '''' + detallenota.Rows
            [i].strings[3] + ''',' + '''' + detallenota.Rows[i].strings[1]
            + ''',0)';
          ModuloBD.qSS_sql.close;
          ModuloBD.qSS_sql.sql.Clear;
          ModuloBD.qSS_sql.sql.Add(sbodega);
          try
            ModuloBD.qSS_sql.ExecSQL;
          Except
            on E: Exception do
            begin
              showmessage(E.ClassName + ' error raised, with message : ' +
                E.Message);
              ModuloBD.qSS_sql.close;
            end;
          end;
        end;

        /// //////////////////////////////////////////// FINA VALIDO REGISTRO EN STOCK_BODEGA
        s := 'update Stock_bodega set subida_cloud=0, cantidad=' +
          FloatToStr(stockant_origen - StrToFloat(detallenota.Rows[i].strings[2]
          )) + ' where id_articulo=' + IntToStr(id_articulo) + ' and id_bodega='
          + IntToStr(bodegao.KeyValue);
        ModuloBD.qSS_Qrebaje.close;
        ModuloBD.qSS_Qrebaje.sql.Clear;
        ModuloBD.qSS_Qrebaje.sql.Add(s);

        try
          ModuloBD.qSS_Qrebaje.ExecSQL;
        Except
          on E: Exception do
          begin
            showmessage(E.ClassName + ' error raised, with message : ' +
              E.Message);
            ModuloBD.qSS_sql.close;
          end;

        end;

        s := 'select sum(st.cantidad) as cantidad, ar.precio as precio from stock_bodega st,'
          + 'articulo ar where st.id_Articulo=' + IntToStr(id_articulo) +
          ' and ar.ID_ARTICULO=st.ID_ARTICULO GROUP BY ar.precio';
        ModuloBD.qSS_Qrebaje.close;
        ModuloBD.qSS_Qrebaje.sql.Clear;
        ModuloBD.qSS_Qrebaje.sql.Add(s);
        ModuloBD.qSS_Qrebaje.open;
        Punitcompra := ModuloBD.qSS_Qrebaje.FieldByName('precio').AsFloat;
        enstock := ModuloBD.qSS_Qrebaje.FieldByName('cantidad').AsFloat;
        SetFormats;
        squery := 'insert into detMovArt (id_mov, id_tipo,nmov,' +
          'id_articulo,PrecioUnit,cant,' + 'enstock,id_bodega,id_bodOrigen,' +
          ' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit'
          + ',id_centroINgreso,borigen,bdestino)' + ' values (' +
          IntToStr(id_mov) + ',' + IntToStr(TRANSFERENCIA) + ',' +
          IntToStr(id_mov) + ',' + IntToStr(id_articulo) + ',' +
          FloatToStr(Punitcompra) + ',' + FloatToStr(cant_articulo) + ',' +
          FloatToStr(enstock) + ',' // enstock
          + IntToStr(bodegao.KeyValue) + ',' + IntToStr(bodegao.KeyValue) + ','
          + IntToStr(bodegad.KeyValue) + ',' + '-1,' +
          Format('%12.2f',
          [stockant_origen - StrToFloat(detallenota.Rows[i].strings[2])]) + ','
          + '0,' // DEBE
          + FloatToStr(cant_articulo) + ',' // HABER
          + Format('%12.2f', [SaldoArt * CostoARt]) + ',' +
          Format('%12.2f', [CostoArtAnt]) + ',' + Format('%12.2f', [STockArtAnt]
          ) + ',' + Format('%12.2f', [CostoARt]) + ',1,''' + bodegao.Text +
          ''',''' + bodegad.Text + '''' + ')';
        ModuloBD.qSS_Qrebaje.close;
        ModuloBD.qSS_Qrebaje.sql.Clear;
        ModuloBD.qSS_Qrebaje.sql.Add(squery);
        try
          ModuloBD.qSS_Qrebaje.ExecSQL
        Except
          on E: Exception do
          begin
            ModuloBD.qSS_sql.close;
          end;
        end;

        if Extern = False then
        begin

          sbodega := 'select * from Stock_bodega S,Bodega B' +
            ' where S.id_articulo=' + IntToStr(id_articulo) +
            ' and S.id_bodega=' + IntToStr(bodegad.KeyValue) + '' +
            ' And S.Id_Bodega=B.Id_Bodega';
          ModuloBD.qSS_sql.close;
          ModuloBD.qSS_sql.sql.Clear;
          ModuloBD.qSS_sql.sql.Add(sbodega);
          ModuloBD.qSS_sql.open;
          /// ////VALIDO REGISTRO BODEGA
          if not ModuloBD.qSS_sql.Eof then
          begin
            stockant_destino := ModuloBD.qSS_sql.FieldByName
              ('cantidad').AsFloat;
          end
          else
          begin

            sbodega :=
              'Insert into stock_bodega (id_bodega,id_articulo,cantidad,unid,nombre,stockini) values '
              + '(' + IntToStr(bodegad.KeyValue) + ',' + IntToStr(id_articulo) +
              ',''' + FloatToStr(cant_articulo) + ''',' + '''' +
              detallenota.Rows[i].strings[3] + ''',' + '''' + detallenota.Rows
              [i].strings[1] + ''',0)';
            ModuloBD.qSS_sql.close;
            ModuloBD.qSS_sql.sql.Clear;
            ModuloBD.qSS_sql.sql.Add(sbodega);
            try
              ModuloBD.qSS_sql.ExecSQL;
            Except
              on E: Exception do
              begin
                showmessage(E.ClassName + ' error raised, with message : ' +
                  E.Message);
                ModuloBD.qSS_sql.close;
              end;
            end;
          end;

          s := 'update Stock_bodega set subida_cloud=0, cantidad=' +
            FloatToStr(stockant_destino + StrToFloat(detallenota.Rows[i].strings
            [2])) + ' where id_articulo=' + IntToStr(id_articulo) +
            ' and id_bodega=' + IntToStr(bodegad.KeyValue);
          ModuloBD.qSS_Qrebaje.close;
          ModuloBD.qSS_Qrebaje.sql.Clear;
          ModuloBD.qSS_Qrebaje.sql.Add(s);

          try
            ModuloBD.qSS_Qrebaje.ExecSQL;
          Except
            on E: Exception do
            begin
              showmessage(E.ClassName + ' error raised, with message : ' +
                E.Message);
              ModuloBD.qSS_sql.close;
            end;

          end;

          s := 'select sum(st.cantidad) as cantidad, ar.precio as precio from stock_bodega st,'
            + 'articulo ar where st.id_Articulo=' + IntToStr(id_articulo) +
            ' and ar.ID_ARTICULO=st.ID_ARTICULO group by ar.precio';
          ModuloBD.qSS_Qrebaje.close;
          ModuloBD.qSS_Qrebaje.sql.Clear;
          ModuloBD.qSS_Qrebaje.sql.Add(s);
          ModuloBD.qSS_Qrebaje.open;
          Punitcompra := ModuloBD.qSS_Qrebaje.FieldByName('precio').AsFloat;
          enstock := ModuloBD.qSS_Qrebaje.FieldByName('cantidad').AsFloat;
          squery := 'insert into detMovArt (id_mov, id_tipo,nmov,' +
            'id_articulo,PrecioUnit,cant,' + 'enstock,id_bodega,id_bodOrigen,' +
            ' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit'
            + ',id_centroINgreso,borigen,bdestino)' + ' values (' +
            IntToStr(id_mov) + ',' + IntToStr(TRANSFERENCIA) + ',' +
            IntToStr(id_mov) + ',' + IntToStr(id_articulo) + ',' +
            FloatToStr(Punitcompra) + ',' + FloatToStr(cant_articulo) + ',' +
            FloatToStr(enstock) + ',' // enstock
            + IntToStr(bodegad.KeyValue) + ',' + IntToStr(bodegad.KeyValue) +
            ',' + IntToStr(bodegao.KeyValue) + ',' + '1,' +
            Format('%12.2f',
            [stockant_destino + StrToFloat(detallenota.Rows[i].strings[2])]) +
            ',' + FloatToStr(cant_articulo) + ',' // DEBE
            + '0,' // HABER
            + Format('%12.2f', [SaldoArt * CostoARt]) + ',' +
            Format('%12.2f', [CostoArtAnt]) + ',' +
            Format('%12.2f', [STockArtAnt]) + ',' + Format('%12.2f', [CostoARt])
            + ',1,''' + bodegao.Text + ''',''' + bodegad.Text + '''' + ')';
          ModuloBD.qSS_Qrebaje.close;
          ModuloBD.qSS_Qrebaje.sql.Clear;
          ModuloBD.qSS_Qrebaje.sql.Add(squery);
          try
            ModuloBD.qSS_Qrebaje.ExecSQL
          Except
            on E: Exception do
            begin
              ModuloBD.qSS_Qrebaje.ExecSQL
            end;
          end;

        end;
      end;

    end;

    s := 'Insert into operador_transaccion (id_operador,login,id_tipo_registro,fecha,observacion,hora,turno) '
      + 'values (' + idoperadorlogin + ',''' + mainform.login + ''',2,''' +
      fecha + ''',' + '''Se Autoriza nota de pedido N°' + npedido.Text + ''','''
      + hora + ''',1)';
    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    ModuloBD.qSS_Query1.ExecSQL;

    if IntToStr(id_mov) = '' then
      id_mov := 0;

    if id_operadorau = '' then
    begin
      id_operadorau := '0';
      op_au := '0';
    end
    else
    begin
      op_au := '1';
    end;

    s := 'update nota_pedido set estado=' + op_au + ',hora_autorizacion=''' +
      TimeToStr(time) + ''',fecha_aceptacion=''' + fecha + ''',' +
      'op_autoriza=' + id_operadorau + ',id_mov=' + IntToStr(id_mov) +
      ' where id_pedido=' + npedido.Text;
    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    ModuloBD.qSS_Query1.ExecSQL;
  end;
  FrmNotaPedidoBodega.qSS_NP.close;
  FrmNotaPedidoBodega.qSS_NP.sql.Text;
  FrmNotaPedidoBodega.qSS_NP.open;
  close;

  if id_operadorau = '' then
  begin
    id_operadorau := '0';
    op_au := '0';
  end
  else
  begin
    op_au := '1';
  end;

  s := 'update nota_pedido set estado=' + op_au + ',hora_autorizacion=''' +
    TimeToStr(time) + ''',fecha_aceptacion=''' + fecha + ''',' + 'op_autoriza='
    + id_operadorau + ',id_mov=' + IntToStr(id_mov) + ' where id_pedido=' +
    npedido.Text;
  ModuloBD.qSS_Query1.close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  try
    ModuloBD.qSS_Query1.ExecSQL;
  except

  end;

  if AUT <> '' then
  begin
    Imprimir(npedido.Text);
    GeneroAdjunto(npedido.Text);
    Enviarmensaje();
    autoriza_Nota := False;
    sprocesar.Enabled := True;
    close;
  end;

  if Expor_Excel.Checked = True then
  begin
    ExportaExcel(npedido.Text);
  end;
  FrmNotaPedidoBodega.qSS_NP.close;
  FrmNotaPedidoBodega.qSS_NP.open;

end;

Procedure TFrmSolicituPedido.Enviarmensaje();
var
  par, asunto, s, listadocorreo, sincorreo, qautoriza, fecha_mail, notifica,
    scorreo: string;
  html: String;
  npedido_nro: Integer;

begin

  fecha_mail := formatdatetime('dd-mm-yyyy', now);
  npedido_nro := StrToInt(npedido.Text) - 1;
  AssignFile(json, 'LogEnvioCorreo' + DateToStr(now) + '.txt');
{$I-}
  append(json);
{$I+}
  if IOResult <> 0 then
    Rewrite(json);
  sincorreo := '';
  listadocorreo := '';
  Mensaje.Clear;

  if id_operadorau = '' then
    id_operadorau := '0';

  s := 'Select email from operador where nombre=''' + nombre_operador + '''';
  ModuloBD.qSS_Query3.close;
  ModuloBD.qSS_Query3.sql.Clear;
  ModuloBD.qSS_Query3.sql.Add(s);
  ModuloBD.qSS_Query3.open;

  notifica := ModuloBD.qSS_Query3.FieldByName('email').AsString;

  s := 'Select nombre from operador where id_operador=' + id_operadorau;
  ModuloBD.qSS_Query3.close;
  ModuloBD.qSS_Query3.sql.Clear;
  ModuloBD.qSS_Query3.sql.Add(s);
  ModuloBD.qSS_Query3.open;
  qautoriza := ModuloBD.qSS_Query3.FieldByName('nombre').AsString;

  s := ' select pp.id_privilegio as privilegio,pf.ID_PERFIL as perfil from perfil_privilegio pp, perfil pf'
    + ' where pf.DESCRIPCION=''Autoriza Nota Pedido Interna'' and pp.id_perfil=pf.id_perfil '
    + ' or pp.ID_PRIVILEGIO=241 and pp.id_perfil=pf.id_perfil ';
  ModuloBD.qSS_Query3.close;
  ModuloBD.qSS_Query3.sql.Clear;
  ModuloBD.qSS_Query3.sql.Add(s);
  ModuloBD.qSS_Query3.open;
  while not ModuloBD.qSS_Query3.Eof do
  begin
    s := 'select email,nombre from operador where id_perfil=' +
      ModuloBD.qSS_Query3.FieldByName('perfil').AsString;
    ModuloBD.qSS_Query4.close;
    ModuloBD.qSS_Query4.sql.Clear;
    ModuloBD.qSS_Query4.sql.Add(s);
    ModuloBD.qSS_Query4.open;

    while not ModuloBD.qSS_Query4.Eof do
    begin
      if ModuloBD.qSS_Query4.FieldByName('email').AsString = '' then
      begin
        sincorreo := sincorreo + ' ' + ModuloBD.qSS_Query4.FieldByName
          ('nombre').AsString;
      end
      else
      begin
        listadocorreo := listadocorreo + ';' + ModuloBD.qSS_Query4.FieldByName
          ('email').AsString;
      end;
      ModuloBD.qSS_Query4.Next;
    end;
    ModuloBD.qSS_Query3.Next;
  end;
  listadocorreo := copy(listadocorreo, 2, Length(listadocorreo));
  par := 'methododesarrollo@gmail.com';

  if Trim(par) = '' then
  begin
    showmessage('Debe seleccionar un correo');
    CloseFile(json);
    exit;
  end;

  Writeln(json, '************************************************');
  Writeln(json, 'Fecha: ' + DateTimeToStr(now));
  Writeln(json, 'Enviando correo a: ' + listadocorreo);

  if VALIDADO = False then
  begin
    Smtp.AuthType := satDefault;
  end
  else
  begin
    scorreo :=
      'select servidor,puerto,usuario,password,seguridad from conf_correo';
    ModuloBD.qSS_Query5.close;
    ModuloBD.qSS_Query5.sql.Clear;
    ModuloBD.qSS_Query5.sql.Add(scorreo);
    ModuloBD.qSS_Query5.open;

    Smtp.Username := ModuloBD.qSS_Query5.FieldByName('usuario').AsString;
    Smtp.Password := ModuloBD.qSS_Query5.FieldByName('password').AsString;

    if ModuloBD.qSS_Query5.FieldByName('servidor').AsString <> '' then
    begin
      if sincorreo <> '' then
      begin
        Application.Title := ' Advertencia';
        showmessage('Favor revisar los siguientes Operadores :' + Chr(13) + '' +
          sincorreo + ' ' + Chr(13) + 'No cuentan con E-Mail Valido');

        Writeln(json, '******** operadores sin mail configurado ********');
        Writeln(json, 'Fecha: ' + DateTimeToStr(now));
        Writeln(json, 'Sin enviar correo a: ' + sincorreo);
      end;
    end;
    if (Smtp.Username = '') and (Smtp.Password = '') then
    begin
      Smtp.Username := 'servicios@methodo.cl';
      Smtp.Password := 'Pass0203';
      Smtp.Host := '';
      Smtp.Port := 25;
      showmessage(' No existe casilla Despacho configurada  ' + Chr(13) +
        ' Serán enviadas desde la casilla servicios@methodo.cl ');
    end
    else
    begin
      Smtp.Host := ModuloBD.qSS_Query5.FieldByName('servidor').AsString;
      Smtp.Port := StrToInt(ModuloBD.qSS_Query5.FieldByName('puerto').AsString);
    end;

    Mensaje.FromList.EMailAddresses := ModuloBD.qSS_Query5.FieldByName
      ('usuario').AsString;
    Mensaje.CCList.EMailAddresses := listadocorreo;

    if FrmSolicituPedido.Estado.Caption = 'Pendiente' then
    begin
      Mensaje.Body.Text := 'Estimado(a).' + Chr(13) + '' + Chr(13) +
        'Junto con saludar, se adjunta solicitud de pedido' + ' Modificada por '
        + nombre_operador + ', ' + 'para la bodega ' + bodegad.Text + ' ' +
        'desde ' + bodegao.Text + ', el dia ' + fecha_mail +
        ' con el Numero Pedido ' + IntToStr(npedido_nro + 1) + '. ' + '' +
        Chr(13) + '' + Chr(13) + 'En caso de problemas, ' + Chr(13) + '' +
        Chr(13) + 'por favor comuniquese con ' + 'SOPORTE.' + Chr(13) + ' ' +
        Chr(13) + 'Atentamente,METHODO S.A.';
      Mensaje.Subject := 'Se modifica Nota Pedido N°' +
        IntToStr(npedido_nro + 1);
      Mensaje.ReplyTo.EMailAddresses := 'servicios@methodo.cl';
      Mensaje.Recipients.EMailAddresses := notifica;
    end;

    if FrmSolicituPedido.Estado.Caption = 'Nueva' then
    begin
      Mensaje.Body.Text := 'Estimado(a).' + Chr(13) + '' + Chr(13) +
        'Junto con saludar, se adjunta nueva solicitud de pedido' +
        ' ingresada por ' + nombre_operador + ', ' + 'para la bodega ' +
        bodegad.Text + ' ' + 'desde ' + bodegao.Text + ', el dia ' + fecha_mail
        + ' con el Numero Pedido ' + IntToStr(npedido_nro + 1) + '. ' + '' +
        Chr(13) + '' + Chr(13) + 'En caso de problemas, ' + Chr(13) + '' +
        Chr(13) + 'por favor comuniquese con ' + 'SOPORTE.' + Chr(13) + ' ' +
        Chr(13) + 'Atentamente,METHODO S.A.';
      Mensaje.Subject := 'Solicitud de Pedido a Bodega N°' +
        IntToStr(npedido_nro + 1);
      Mensaje.ReplyTo.EMailAddresses := 'servicios@methodo.cl';
      Mensaje.Recipients.EMailAddresses := notifica;
    end;

    if FrmSolicituPedido.Estado.Caption = 'Autorizada' then
    begin
      Mensaje.Body.Text := 'Estimado(a).' + Chr(13) + '' + Chr(13) +
        'Junto con saludar, ' + qautoriza + ' autoriza la Nota de pedido' +
        ' ingresada, para la bodega ' + bodegad.Text + ' ' + 'el dia ' +
        fecha_mail + ' con el Numero ' + npedido.Text + '. ' + '' + Chr(13) + ''
        + Chr(13) + 'En caso de problemas, ' + Chr(13) + '' + Chr(13) +
        'por favor comuniquese con ' + 'SOPORTE.' + Chr(13) + ' ' + Chr(13) +
        'Atentamente,METHODO S.A.';
      Mensaje.ReplyTo.EMailAddresses := 'servicios@methodo.cl';
      Mensaje.Subject := 'Autorizacion de Nota Pedido N°' + npedido.Text;
      Mensaje.Recipients.EMailAddresses := notifica;
    end;

    if ModuloBD.qSS_Query5.FieldByName('seguridad').AsInteger = 1 then
    begin

      IdSSLIOHandlerSocketOpenSSL.Host := ModuloBD.qSS_Query5.FieldByName
        ('servidor').AsString;
      IdSSLIOHandlerSocketOpenSSL.Port := ModuloBD.qSS_Query5.FieldByName
        ('puerto').AsInteger;
      IdSSLIOHandlerSocketOpenSSL.SSLOptions.Method := sslvTLSv1_2;
      IdSSLIOHandlerSocketOpenSSL.SSLOptions.SSLVersions := [sslvTLSv1_2];
      Mensaje.ContentType := 'multipart/alternative';
    end;
    if ModuloBD.qSS_Query5.FieldByName('seguridad').AsInteger = 2 then
    BEGIN
      IdSSLIOHandlerSocketOpenSSL.Host := ModuloBD.qSS_Query5.FieldByName
        ('servidor').AsString;
      IdSSLIOHandlerSocketOpenSSL.Port := ModuloBD.qSS_Query5.FieldByName
        ('puerto').AsInteger;
      IdSSLIOHandlerSocketOpenSSL.SSLOptions.Method := sslvTLSv1_2;
      IdSSLIOHandlerSocketOpenSSL.SSLOptions.SSLVersions := [sslvTLSv1_2];
      Mensaje.ContentType := 'multipart/alternative';
      Mensaje.CharSet := 'UTF-8';
      Smtp.UseTLS := utUseExplicitTLS;

    END;

    if ModuloBD.qSS_Query5.FieldByName('seguridad').AsInteger = 3 then
    begin
      IdSSLIOHandlerSocketOpenSSL.Host := ModuloBD.qSS_Query5.FieldByName
        ('servidor').AsString;
      IdSSLIOHandlerSocketOpenSSL.Port := ModuloBD.qSS_Query5.FieldByName
        ('puerto').AsInteger;
      IdSSLIOHandlerSocketOpenSSL.SSLOptions.Method := sslvTLSv1_2;
      IdSSLIOHandlerSocketOpenSSL.SSLOptions.SSLVersions := [sslvTLSv1_2];
      Smtp.UseTLS := utUseExplicitTLS;
      Mensaje.ContentType := 'multipart/alternative';
      Mensaje.CharSet := 'UTF-8';
    end;

  end;
  TIdAttachmentFile.Create(Mensaje.MessageParts, ruta_archivo);
  if listadocorreo = '' then
    Writeln(json, 'No existe lista de distribucion, Favor Revisar Operadores');

  if ModuloBD.qSS_Query5.FieldByName('servidor').AsString <> '' then
  begin
    try
      Smtp.Connect;
      Smtp.Send(Mensaje);
    Except
      on E: Exception do
      begin
        showmessage('Cannot send E-Mail: ' + E.Message);
      end;
    end;

    Smtp.Disconnect;
    Smtp.free;
    Mensaje.free;

    if notifica = '' then
      showmessage('Atención ' + Chr(13) + 'No existen casillas de envio');

    if listadocorreo = '' then
    begin
      showmessage('favor revisar la configuración de los operadores' + Chr(13) +
        'No existen casillas de envio');
    end
    else
    begin
      showmessage('Correo enviado Exitosamente');
    end;
  end
  else
  begin
    Writeln(json, 'No se envio mail a destinatarios');
  end;
  CloseFile(json);
end;

end.
