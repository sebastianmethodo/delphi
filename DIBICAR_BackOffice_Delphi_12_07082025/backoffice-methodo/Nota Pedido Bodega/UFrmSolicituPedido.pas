unit UFrmSolicituPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.DBCtrls,
  Menus, shared, Vcl.StdCtrls, Vcl.Buttons, Vcl.Grids, Vcl.DBGrids, AdvObj,
  BaseGrid, AdvGrid, json,
  IdBaseComponent, IdMailBox, IdMessage, Vcl.ComCtrls, Vcl.ExtCtrls, QRWebFilt,
  QRPDFFilt, gtCstPDFEng, gtExPDFEng, gtPDFEng,
  IdComponent, IdTCPConnection, IdTCPClient, IdMessageClient, IdSMTP,
  IdExplicitTLSClientServerBase, REST.Types,
  IdSMTPBase, IdIOHandler, IdIOHandlerSocket, IdIOHandlerStack, IdSSLOpenSSL,
  IdText, IdAttachmentFile, QRCtrls, IdSSL,
  Vcl.OleServer, ExcelXP, IdHTTP, Excel2000, Data.Win.ADODB, IPPeerClient,
  REST.Client, Data.Bind.Components, Data.Bind.ObjectScope, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TFrmSolicituPedido = class(TForm)
    borigen: TADOQuery;
    origen: TDataSource;
    bdestino: TADOQuery;
    destino: TDataSource;
    DataSource1: TDataSource;
    Query1: TADOQuery;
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
    BtnSalir: TcxButton;
    GroupBox3: TGroupBox;
    detallenota: TStringGrid;
    sprocesar: TcxButton;
    Chk_Autoriza: TCheckBox;
    QArticulos: TADOQuery;
    DataSource3: TDataSource;
    Query2: TADOQuery;
    PArticulos: TPanel;
    GroupBox1: TGroupBox;
    Estado: TLabel;
    Label3: TLabel;
    npedido: TEdit;
    Smtp: TIdSMTP;
    Pl_Autoriza: TPanel;
    usuario_autoriza: TEdit;
    pass_autoriza: TEdit;
    Btn_autoriza: TcxButton;
    Btn_Cancel: TcxButton;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Query3: TADOQuery;
    Mostrar: TcxButton;
    Btnautorizar: TcxButton;
    epatron: TEdit;
    Label8: TLabel;
    Query4: TADOQuery;
    sql: TADOQuery;
    Qrebaje: TADOQuery;
    Button1: TcxButton;
    Query5: TADOQuery;
    IdSSLIOHandlerSocketOpenSSL: TIdSSLIOHandlerSocketOpenSSL;
    IdTCPClient1: TIdTCPClient;
    QShowFactura: TADOQuery;
    Panel1: TPanel;
    Label22: TLabel;
    QlockFactura: TADOQuery;
    Button2: TcxButton;
    Expor_Excel: TCheckBox;
    Guardar: TSaveDialog;
    QExcel: TADOQuery;
    QCosto: TADOQuery;
    Edit2: TEdit;
    Label9: TLabel;
    DataLocal: TDataSource;
    CAbastecimiento: TIdHTTP;
    DataSource4: TDataSource;
    DBGrid1: TDBGrid;
    QArticulosid: TAutoIncField;
    QArticulosnombre: TWideStringField;
    QArticuloscantidad: TBCDField;
    QArticulosunidad: TWideStringField;
    QArticuloscosto: TBCDField;
    Grilla: TStringGrid;
    RESTClient: TRESTClient;
    RESTRequest: TRESTRequest;
    RESTResponse: TRESTResponse;
    Excel: TExcelApplication;
    memBorra: TFDMemTable;
    memBorraid_articulo: TIntegerField;
    memBorracantidad: TFloatField;
    procedure BtnSalirClick(Sender: TObject);
    procedure GarticuloKeyPress(Sender: TObject; var Key: Char);
    procedure sprocesarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure detallenotaSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);

    procedure detallenotaKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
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
    procedure epatronChange(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure detallenotaKeyPress(Sender: TObject; var Key: Char);

  private
    { Private declarations }
  public
    id_evento: Integer;
    idproduccion: Integer;
    lafechafiscal: TdateTime;
    { Public declarations }
    function verificostock(idart, idbodega, canti: string): Boolean;
    function LogNotaPed(squery, detalle: string): Boolean;
  end;

var
  FrmSolicituPedido: TFrmSolicituPedido;
  sinstock: Boolean;
  snfolio: string;

implementation

uses DmBD, UFrmMTransferencias, UFrmRptTrans, UFrmSetCliente, Main, UFrmAyuda,
  UFrmAcepta, UFrmNotaPedidoBodega, UFrmRptNotaPedido, ufrmutilitarios,
  UFrmTransferencias, FrmAlertaInvPausado, UFrmProdVerIngreFaltas;

{$R *.dfm}

var
  id_pedido, id_operador, id_operadorau, id_perfil: String;
  autoriza_Nota: Boolean;
  Nombre, Estado_nota, id_tmp: string;
  json: TextFile;
  NombreLog, estado_envio, ruta_archivo, nombre_operador, idoperadorlogin, AUT,
    id_original, nombre_original: String;
  Cancelar: Boolean;

function Imprimir(npedido: String): Boolean;
var
  s, s1, adjunto, ruta, paginas: string;
begin

   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   s := 'SELECT ar.id_articulo as id, ar.NOMBRE as nombre, np.cantidad as cantidad, np.cantidad_entregada, '
      + 'un.NOMBRE as unidad, np.costo as costo, (np.cantidad_entregada * np.costo) as total '
      //(np.cantidad * np.costo) as total '
      + 'FROM articulo ar,unidad un,conversion_unid cu, nota_pedido_detalle np '
      + 'WHERE ar.id_articulo=cu.ID_ARTICULO and id_unid_inventario=un.ID_UNIDAD and np.id_Articulo=ar.id_Articulo '
      + 'and np.id_pedido=' + npedido + ' ORDER BY ar.NOMBRE asc;';

   Application.CreateForm(TFrmRptNotaPedido, FrmRptNotaPedido);

   FrmRptNotaPedido.fecha.caption := fechach(FrmSolicituPedido.lafechafiscal);
   FrmRptNotaPedido.qrlabelidcd.caption := npedido;

   FrmRptNotaPedido.Q1.close;
   FrmRptNotaPedido.Q1.sql.Clear;
   FrmRptNotaPedido.Q1.sql.Add(s);
   FrmRptNotaPedido.Q1.open;

   if (FrmSolicituPedido.Estado.caption = 'Nueva')
   or (FrmSolicituPedido.Estado.caption = 'Produccion')
   or (FrmSolicituPedido.Estado.caption = 'Pendiente') then begin

      FrmRptNotaPedido.QRLabel12.caption     := '';
      FrmRptNotaPedido.QRDBText15.caption    := '';
      FrmRptNotaPedido.QRDBText15.Font.Color := clWhite;
      FrmRptNotaPedido.QRLabel16.caption     := '';
      FrmRptNotaPedido.QRDBText16.caption    := '';
      FrmRptNotaPedido.QRDBText16.Font.Color := clWhite;

      s1 := 'select npd.id_pedido,b.NOMBRE as origen,bb.NOMBRE as destino,npd.descripcion as descr,npd.observacion as obs, '
          + 'op.NOMBRE as operado,(Case When npd.op_autoriza=0 Then ''Pendiente'' ELSE opp.NOMBRE END) as autorizacion, '
          + 'npd.fecha_ingreso as Ingreso,npd.fecha_aceptacion as acepta, '
          + '(Case When npd.fecha_aceptacion is Null THEN ''0000-00-00'' ELSE npd.fecha_aceptacion end) as estado, '
          + 'convert(varchar,npd.Hora_ingreso,8) as [hingreso], '
          + 'convert(varchar,npd.Hora_autorizacion,8) as [hautorizacion] '
          + 'from nota_pedido npd, bodega b, bodega bb,operador op,operador opp '
          + 'where npd.bodega_origen=b.id_bodega and npd.bodega_destino=bb.id_bodega '
          + 'and op.ID_OPERADOR=npd.op_ingresa and opp.ID_OPERADOR=npd.op_ingresa and npd.id_pedido=' + npedido;

   end
   else
   begin

      s1 := 'select npd.id_pedido,b.NOMBRE as origen,bb.NOMBRE as destino,npd.descripcion as descr,npd.observacion as obs, '
          + 'op.NOMBRE as operado,(Case When npd.op_autoriza=0 Then ''Pendiente'' ELSE opp.NOMBRE END) as autorizacion, '
          + 'npd.fecha_ingreso as Ingreso,npd.fecha_aceptacion as acepta, '
          + '(Case When npd.fecha_aceptacion is Null THEN '''' ELSE npd.fecha_aceptacion end) as estado, '
          + 'convert(varchar,npd.Hora_ingreso,8) as [hingreso], '
          + 'convert(varchar,npd.Hora_autorizacion,8) as [hautorizacion] '
          + 'from nota_pedido npd, bodega b, bodega bb,operador op,operador opp '
          + 'where npd.bodega_origen=b.id_bodega and npd.bodega_destino=bb.id_bodega '
          + 'and op.ID_OPERADOR=npd.op_ingresa and opp.ID_OPERADOR=npd.op_autoriza  and npd.id_pedido=' + npedido;

   end;

   FrmRptNotaPedido.Q2.close;
   FrmRptNotaPedido.Q2.sql.Clear;
   FrmRptNotaPedido.Q2.sql.Add(s1);
   FrmRptNotaPedido.Q2.open;

   FrmRptNotaPedido.table1.open;

   FrmRptNotaPedido.QuickRep1.Prepare;

   paginas := IntToStr(FrmRptNotaPedido.QuickRep1.QRPrinter.PageCount);

   FrmRptNotaPedido.QRLabel18.caption := ' de ' + paginas;

   FrmRptNotaPedido.QuickRep1.preview;

   FrmRptNotaPedido.free;

end;

Function GeneroAdjunto(npedido: String): Boolean;
var
  s, s1, adjunto, ruta: string;
begin

   s := 'SELECT ar.id_articulo as id, ar.NOMBRE as nombre, np.cantidad as cantidad, np.cantidad_entregada, '
      + 'un.NOMBRE as unidad, np.costo as costo, (np.cantidad_entregada * np.costo) as total '
      + 'FROM articulo ar,unidad un,conversion_unid cu, nota_pedido_detalle np '
      + 'WHERE ar.id_articulo=cu.ID_ARTICULO and id_unid_inventario=un.ID_UNIDAD and np.id_Articulo=ar.id_Articulo '
      + 'and np.id_pedido=' + npedido + ' ORDER BY ar.NOMBRE asc';

   Application.CreateForm(TFrmRptNotaPedido, FrmRptNotaPedido);

   FrmRptNotaPedido.fecha.caption := fechach(FrmSolicituPedido.lafechafiscal);

   FrmRptNotaPedido.Q1.close;
   FrmRptNotaPedido.Q1.sql.Clear;
   FrmRptNotaPedido.Q1.sql.Add(s);
   FrmRptNotaPedido.Q1.open;

   if (FrmSolicituPedido.Estado.caption = 'Nueva')
   or (FrmSolicituPedido.Estado.caption = 'Produccion')
   or (FrmSolicituPedido.Estado.caption = 'Pendiente') then begin

      s1 := 'select npd.id_pedido,b.NOMBRE as origen,bb.NOMBRE as destino,npd.descripcion as descr,npd.observacion as obs, '
          + 'op.NOMBRE as operado,(Case When npd.op_autoriza=0 Then ''Pendiente'' ELSE opp.NOMBRE END) as autorizacion, '
          + 'npd.fecha_ingreso as Ingreso,npd.fecha_aceptacion as acepta, '
          + '(Case When npd.fecha_aceptacion is Null THEN '''' ELSE npd.fecha_aceptacion end) as estado, '
          + 'convert(varchar,npd.Hora_ingreso,8) as [hingreso], '
          + 'convert(varchar,npd.Hora_autorizacion,8) as [hautorizacion] '
          + 'from nota_pedido npd, bodega b, bodega bb,operador op,operador opp '
          + 'where npd.bodega_origen=b.id_bodega and npd.bodega_destino=bb.id_bodega '
          + 'and op.ID_OPERADOR=npd.op_ingresa and opp.ID_OPERADOR=npd.op_ingresa and npd.id_pedido=' + npedido;

   end
   else begin

      s1 := 'select npd.id_pedido,b.NOMBRE as origen,bb.NOMBRE as destino,npd.descripcion as descr,npd.observacion as obs, '
          + 'op.NOMBRE as operado,(Case When npd.op_autoriza=0 Then ''Pendiente'' ELSE opp.NOMBRE END) as autorizacion, '
          + 'npd.fecha_ingreso as Ingreso,npd.fecha_aceptacion as acepta, '
          + '(Case When npd.fecha_aceptacion is Null THEN '''' ELSE npd.fecha_aceptacion end) as estado, '
          + 'convert(varchar,npd.Hora_ingreso,8) as [hingreso], '
          + 'convert(varchar,npd.Hora_autorizacion,8) as [hautorizacion] '
          + 'from nota_pedido npd, bodega b, bodega bb,operador op,operador opp '
          + 'where npd.bodega_origen=b.id_bodega and npd.bodega_destino=bb.id_bodega '
          + 'and op.ID_OPERADOR=npd.op_ingresa and opp.ID_OPERADOR=npd.op_autoriza  and npd.id_pedido=' + npedido;

   end;

   FrmRptNotaPedido.Q2.close;
   FrmRptNotaPedido.Q2.sql.Clear;
   FrmRptNotaPedido.Q2.sql.Add(s1);
   FrmRptNotaPedido.Q2.open;

   FrmRptNotaPedido.table1.open;

   ruta := ExtractFilePath(ParamStr(0));

   try

      if   not DirectoryExists('Nota Pedido')
      then FrmRptNotaPedido.QuickRep1.ExportToFilter(TQRPDFDocumentFilter.Create('Nota_Pedido' + npedido + '.PDF'))
      else FrmRptNotaPedido.QuickRep1.ExportToFilter(TQRPDFDocumentFilter.Create('Nota Pedido\Nota_Pedido' + npedido + '.PDF'));

   except

      on E: Exception do begin

         showmessage(E.ClassName + ' error raised, with message : ' + E.Message);

      end;

   end;

   if not DirectoryExists('Nota Pedido') then begin

      adjunto := ruta + 'Nota_Pedido' + npedido + '.PDF';
      ruta_archivo := ruta + npedido + '.PDF';

   end
   else begin

      adjunto := ruta + 'Nota Pedido\Nota_Pedido' + npedido + '.PDF';
      ruta_archivo := ruta + 'Nota Pedido\Nota_Pedido' + npedido + '.PDF';

   end;

end;

Function ExportaExcel(npedido: String): Boolean;
var
  s, s1: String;
  fila: Integer;
  Hoja: _WorkSheet;
  Color: OleVariant;
  FileExterno: string;
  total: Real;
begin

  FrmSolicituPedido.Guardar.InitialDir := ExtractFilePath(ParamStr(0));
  FrmSolicituPedido.Guardar.FileName := 'Nota Pedido ' + npedido + '.xlsx';

  if   FrmSolicituPedido.Guardar.Execute
  then FileExterno := FrmSolicituPedido.Guardar.FileName;

  if FileExterno <> '' then begin

    if (FrmSolicituPedido.Estado.caption = 'Nueva') or
      (FrmSolicituPedido.Estado.caption = 'Produccion') or
      (FrmSolicituPedido.Estado.caption = 'Pendiente') then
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
    FrmSolicituPedido.QExcel.close;
    FrmSolicituPedido.QExcel.sql.Clear;
    FrmSolicituPedido.QExcel.sql.Add(s1);
    FrmSolicituPedido.QExcel.open;

    FrmSolicituPedido.Excel.Connect;
    FrmSolicituPedido.Excel.Workbooks.Add(NULL, 0);

    Hoja := FrmSolicituPedido.Excel.Worksheets.Item[1] as _WorkSheet;
    Hoja.Name := 'Nota_Pedido ' + npedido;

    // Generar el encabezado del archivo excel y determino propiedades gráficas
    Hoja.Cells.Item[1, 4] := 'NOTA DE PEDIDO N° ' + npedido;
    Hoja.Range['C1', 'E1'].MergeCells := True;
    Hoja.Range['C1', 'E1'].Font.Size := 15;
    Hoja.Range['C1', 'E1'].Font.Bold := True;
    Hoja.Range['C1', 'E1'].Font.Color := clBlack;

    Hoja.Cells.Item[3, 1] := 'Bodega Origen : ' +
      FrmSolicituPedido.QExcel.FieldByName('origen').AsString;
    Hoja.Range['A3', 'B3'].MergeCells := True;
    Hoja.Range['A3', 'B3'].Font.Bold := True;
    Hoja.Range['A3', 'B3'].Font.Color := clBlack;

    Hoja.Cells.Item[4, 1] := 'Bodega Destino : ' +
      FrmSolicituPedido.QExcel.FieldByName('destino').AsString;
    Hoja.Range['A4', 'B4'].MergeCells := True;
    Hoja.Range['A4', 'B4'].Font.Bold := True;
    Hoja.Range['A4', 'B4'].Font.Color := clBlack;

    FormatSettings.DateSeparator := '-';
    FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

    Hoja.Cells.Item[5, 1] := 'Solicita : ' +
      FrmSolicituPedido.QExcel.FieldByName('operado').AsString;
    Hoja.Range['A5', 'B5'].MergeCells := True;
    Hoja.Range['A5', 'B5'].Font.Bold := True;
    Hoja.Range['A5', 'B5'].Font.Color := clBlack;

    Hoja.Cells.Item[6, 1] := 'Autoriza : ' +
      FrmSolicituPedido.QExcel.FieldByName('autorizacion').AsString;
    Hoja.Range['A6', 'B6'].MergeCells := True;
    Hoja.Range['A6', 'B6'].Font.Bold := True;
    Hoja.Range['A6', 'B6'].Font.Color := clBlack;

    Hoja.Cells.Item[9, 1] := 'Descripción: ' +
      FrmSolicituPedido.QExcel.FieldByName('descr').AsString;
    Hoja.Range['A9', 'F9'].MergeCells := True;
    Hoja.Range['A9', 'F9'].Font.Bold := True;
    Hoja.Range['A9', 'F9'].Font.Color := clBlack;

    Hoja.Cells.Item[10, 1] := 'Observación: ' +
      FrmSolicituPedido.QExcel.FieldByName('obs').AsString;
    Hoja.Range['A10', 'F10'].MergeCells := True;
    Hoja.Range['A10', 'F10'].Font.Bold := True;
    Hoja.Range['A10', 'F10'].Font.Color := clBlack;

    Hoja.Cells.Item[3, 3] := 'Fecha Ingreso : ' +
      FrmSolicituPedido.QExcel.FieldByName('ingreso').AsString;
    Hoja.Range['C3', 'D3'].MergeCells := True;
    Hoja.Range['C3', 'D3'].Font.Bold := True;
    Hoja.Range['C3', 'D3'].Font.Color := clBlack;

    Hoja.Cells.Item[4, 3] := 'Hora Ingreso: ' +
      FrmSolicituPedido.QExcel.FieldByName('hingreso').AsString;
    Hoja.Range['C4', 'D4'].MergeCells := True;
    Hoja.Range['C4', 'D4'].Font.Bold := True;
    Hoja.Range['C4', 'D4'].Font.Color := clBlack;

    if (FrmSolicituPedido.Estado.caption <> 'Pendiente') and
      (FrmSolicituPedido.Estado.caption <> 'Nueva') then
    begin
      Hoja.Cells.Item[5, 3] := 'Fecha Autorización: ' +
        FrmSolicituPedido.QExcel.FieldByName('acepta').AsString;
      Hoja.Range['C5', 'D5'].MergeCells := True;
      Hoja.Range['C5', 'D5'].Font.Bold := True;
      Hoja.Range['C5', 'D5'].Font.Color := clBlack;

      Hoja.Cells.Item[6, 3] := 'Hora Autorización: ' +
        FrmSolicituPedido.QExcel.FieldByName('hautorizacion').AsString;
      Hoja.Range['C6', 'D6'].MergeCells := True;
      Hoja.Range['C6', 'D6'].Font.Bold := True;
      Hoja.Range['C6', 'D6'].Font.Color := clBlack;
    end;

    Hoja.Cells.Item[12, 1] := 'Código';
    Hoja.Range['A12', 'A12'].Font.Bold := True;
    Hoja.Range['A12', 'A12'].Font.Color := clBlack;
    Hoja.Range['A12', 'A12'].Borders.Color := clBlack;
    Hoja.Range['A12', 'A12'].Interior.Color := clMoneyGreen;
    Hoja.Range['A12', 'A12'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[12, 2] := 'Artículo';
    Hoja.Range['B12', 'B12'].Font.Bold := True;
    Hoja.Range['B12', 'B12'].Font.Color := clBlack;
    Hoja.Range['B12', 'B12'].Borders.Color := clBlack;
    Hoja.Range['B12', 'B12'].Interior.Color := clMoneyGreen;
    Hoja.Range['B12', 'B12'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[12, 3] := 'Cantidad';
    Hoja.Range['C12', 'C12'].Font.Bold := True;
    Hoja.Range['C12', 'C12'].Font.Color := clBlack;
    Hoja.Range['C12', 'C12'].Borders.Color := clBlack;
    Hoja.Range['C12', 'C12'].Interior.Color := clMoneyGreen;
    Hoja.Range['C12', 'C12'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[12, 4] := 'Unidad';
    Hoja.Range['D12', 'D12'].Font.Bold := True;
    Hoja.Range['D12', 'D12'].Font.Color := clBlack;
    Hoja.Range['D12', 'D12'].Borders.Color := clBlack;
    Hoja.Range['D12', 'D12'].Interior.Color := clMoneyGreen;
    Hoja.Range['D12', 'D12'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[12, 5] := 'Costo';
    Hoja.Range['E12', 'E12'].Font.Bold := True;
    Hoja.Range['E12', 'E12'].Font.Color := clBlack;
    Hoja.Range['E12', 'E12'].Borders.Color := clBlack;
    Hoja.Range['E12', 'E12'].Interior.Color := clMoneyGreen;
    Hoja.Range['E12', 'E12'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[12, 6] := 'Total';
    Hoja.Range['F12', 'F12'].Font.Bold := True;
    Hoja.Range['F12', 'F12'].Font.Color := clBlack;
    Hoja.Range['F12', 'F12'].Borders.Color := clBlack;
    Hoja.Range['F12', 'F12'].Interior.Color := clMoneyGreen;
    Hoja.Range['F12', 'F12'].HorizontalAlignment := xlCenter;

    s := 'SELECT ar.id_articulo as id,ar.NOMBRE as nombre,np.cantidad as cantidad,un.NOMBRE as unidad,'
      + 'np.costo as costo,(np.costo*np.cantidad) as total ' +
      'FROM articulo ar,unidad un,conversion_unid cu, nota_pedido_detalle np ' +
      'WHERE ar.id_articulo=cu.ID_ARTICULO and id_unid_inventario=un.ID_UNIDAD and np.id_Articulo=ar.id_Articulo '
      + 'and np.id_pedido=' + npedido + ' ORDER BY ar.NOMBRE asc;';
    FrmSolicituPedido.QExcel.close;
    FrmSolicituPedido.QExcel.sql.Clear;
    FrmSolicituPedido.QExcel.sql.Add(s);
    FrmSolicituPedido.QExcel.open;
    fila := 13;
    Color := clWhite;

    Hoja.Range['A1', 'A1'].ColumnWidth := 12.00;
    Hoja.Range['B1', 'B1'].ColumnWidth := 35.00;
    Hoja.Range['C1', 'C1'].ColumnWidth := 11.00;
    Hoja.Range['D1', 'D1'].ColumnWidth := 14.00;
    Hoja.Range['E1', 'E1'].ColumnWidth := 14.00;
    Hoja.Range['F1', 'F1'].ColumnWidth := 14.00;

    while not FrmSolicituPedido.QExcel.Eof do
    begin

      Hoja.Cells.Item[fila, 1] := FrmSolicituPedido.QExcel.FieldByName
        ('id').AsString;
      Hoja.Range['A' + IntToStr(fila), 'A' + IntToStr(fila)
        ].Interior.Color := Color;
      Hoja.Range['A' + IntToStr(fila), 'A' + IntToStr(fila)].HorizontalAlignment
        := xlRight;
      Hoja.Cells.Item[fila, 2] := FrmSolicituPedido.QExcel.FieldByName
        ('nombre').AsString;
      Hoja.Range['B' + IntToStr(fila), 'B' + IntToStr(fila)
        ].Interior.Color := Color;
      Hoja.Range['B' + IntToStr(fila), 'B' + IntToStr(fila)].HorizontalAlignment
        := xlRight;
      Hoja.Cells.Item[fila, 3] := FrmSolicituPedido.QExcel.FieldByName
        ('cantidad').AsString;
      Hoja.Range['C' + IntToStr(fila), 'C' + IntToStr(fila)
        ].Interior.Color := Color;
      Hoja.Range['C' + IntToStr(fila), 'C' + IntToStr(fila)].HorizontalAlignment
        := xlRight;
      Hoja.Cells.Item[fila, 4] := FrmSolicituPedido.QExcel.FieldByName
        ('unidad').AsString;
      Hoja.Range['D' + IntToStr(fila), 'D' + IntToStr(fila)
        ].Interior.Color := Color;
      Hoja.Range['D' + IntToStr(fila), 'D' + IntToStr(fila)].HorizontalAlignment
        := xlRight;
      Hoja.Cells.Item[fila, 5] := FormatFloat('0.000',
        FrmSolicituPedido.QExcel.FieldByName('Costo').AsFloat);
      Hoja.Range['E' + IntToStr(fila), 'E' + IntToStr(fila)
        ].Interior.Color := Color;
      Hoja.Range['E' + IntToStr(fila), 'E' + IntToStr(fila)].HorizontalAlignment
        := xlRight;
      Hoja.Cells.Item[fila, 6] := FrmSolicituPedido.QExcel.FieldByName
        ('total').AsString;
      Hoja.Range['F' + IntToStr(fila), 'F' + IntToStr(fila)
        ].Interior.Color := Color;
      Hoja.Range['F' + IntToStr(fila), 'F' + IntToStr(fila)].HorizontalAlignment
        := xlRight;
      total := total + FrmSolicituPedido.QExcel.FieldByName('total').AsFloat;
      fila := fila + 1;
      FrmSolicituPedido.QExcel.Next;
    end;
    Hoja.Cells.Item[fila, 6] := 'TOTAL : ' + FloatToStr(total);
    Hoja.Range['F' + IntToStr(fila), 'F' + IntToStr(fila)
      ].Interior.Color := Color;
    Hoja.Range['F' + IntToStr(fila), 'F' + IntToStr(fila)].HorizontalAlignment
      := xlRight;

    FrmSolicituPedido.Excel.ActiveWorkbook.SaveAs(FileExterno, EmptyParam,
      EmptyParam, EmptyParam, EmptyParam, EmptyParam, xlNoChange, EmptyParam,
      EmptyParam, EmptyParam, EmptyParam, 0);
    FrmSolicituPedido.Excel.Quit;
    FrmSolicituPedido.Excel.Disconnect;

  end;

end;

procedure TFrmSolicituPedido.BtnautorizarClick(Sender: TObject);
var
  i, j, registros: Integer;
  scosto: string;
  editada: Boolean;
  respuesta, Response: String;
  jsResponse: TJSONValue;
  jsRequest: TJSONObject;

begin

   Btnautorizar.Enabled := False;

   ModuloBD.bd_sqlserver.BeginTrans;

   try

      // BY HSB se verifica si se modifico algun dato no se puede autorizar
      editada := False;

      for i := 0 to detallenota.RowCount - 1 do begin

         if Trim(detallenota.Cells[0, i]) <> '' then begin

            if   Trim(detallenota.Cells[0, i]) <> Trim(Grilla.Cells[0, i])
            then editada := True;

            if   Trim(detallenota.Cells[1, i]) <> Trim(Grilla.Cells[1, i])
            then editada := True;

            if   FormatFloat('0.000', StrToFloatdef(Trim(detallenota.Cells[2, i]), 0)) <>
                 FormatFloat('0.000', StrToFloatdef(Trim(Grilla.Cells[2, i]), 0))
            then editada := True;

         end;

      end;

      if editada then begin

         showmessage('Se modifico la nota de pedido. Debera presionar el boton "Procesar" para luego poder Autorizar.!');
         editada := False;
         ModuloBD.bd_sqlserver.RollbackTrans;

         exit;

      end;


      // validar si esta correcta la autorizacion. 22/07/2025
      for i := 1 to detallenota.RowCount do begin

         if detallenota.Cells[0, i] <> '' then begin

            if (Estado.caption <> 'Nueva') and (Estado.caption <> 'Produccion')  then

            if not verificostock(detallenota.Cells[0, i], IntToStr(bodegao.KeyValue), detallenota.Cells[2, i]) then begin

               showmessage('El Articulo "' + detallenota.Cells[1, i]
                          +'" no tiene stock suficiente en la bodega origen.'+chr(13)
                          +'No se puede autorizar la nota de pedido.');

               sinstock := True;

               Btnautorizar.Enabled := True;

               ModuloBD.bd_sqlserver.RollbackTrans;

               Exit;

            end;

         end;

      end;

      if USA_PAUSA_INVENTARIO then begin

         s := 'select cierre_iniciado from conf_sistema';
         ModuloBD.qSS_Qtransformacion.close;
         ModuloBD.qSS_Qtransformacion.sql.Clear;
         ModuloBD.qSS_Qtransformacion.sql.Add(s);
         ModuloBD.qSS_Qtransformacion.open;

         if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').AsInteger = 1 then begin

           Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
           UFrmAlertaInvPausado.ShowModal;
           UFrmAlertaInvPausado.Destroy;
           ModuloBD.bd_sqlserver.RollbackTrans;
           exit;

         end;

      end;

      if (bodegao.Text = bodegad.Text) then begin

         showmessage('No es posible generar nota de pedido' + #13#13 + '  entre la misma bodega');
         sprocesar.Enabled := True;
         ModuloBD.bd_sqlserver.RollbackTrans;

         exit;

      end;

      // BY HSB recalculo el costo por si cambio
      for j := 1 to detallenota.RowCount do begin

         if detallenota.Cells[0, j] <> '' then begin

            scosto := 'select ar.id_articulo,cu.INVXCOMPRA,ar.precio,(ar.precio) as costo '
              + 'from conversion_unid cu,articulo ar where cu.id_articulo=ar.id_articulo '
              + 'and ar.id_articulo=' + detallenota.Cells[0, j];
            QCosto.close;
            QCosto.sql.Clear;
            QCosto.sql.Add(scosto);

            QCosto.open;
            detallenota.Cells[4, j] := QCosto.FieldByName('costo').AsString;

            s := 'update nota_pedido_detalle set costo=' + detallenota.Cells[4, j]
               + ' where id_pedido=' + Trim(npedido.Text) + ' and id_articulo=' + detallenota.Cells[0, j];
            Query2.close;
            Query2.sql.Clear;
            Query2.sql.Add(s);
            Query2.ExecSQL;

         end;

      end;

      sprocesar.Enabled := True;

      registros := detallenota.RowCount;

      s := 'update nota_pedido set bodega_origen=' + QuotedStr(bodegao.KeyValue) + ', bodega_destino=' + QuotedStr(bodegad.KeyValue)
         + ',descripcion=' +  QuotedStr(Trim(Edit1.Text)) + ',observacion=' + QuotedStr(Trim(Edit2.Text))
         + ' where id_pedido=' + npedido.Text;

      // BY HSB
      LogNotaPed(s, 'Proceso Autorizar: Edicion Nota_Pedido');

      ModuloBD.qSS_Query1.close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s);
      ModuloBD.qSS_Query1.ExecSQL;

      NombreLog := ExtractFilePath(ParamStr(0)) + 'Backoffice' + DateTimeToStr(date) + '.txt';

      AssignFile(json, NombreLog);
         {$I-}
      append(json);
         {$I+}

      if   IOResult <> 0
      then Rewrite(json);

      Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));
      Writeln(json, '''' + mainform.login + ''' Solicita Autorizacion para nota de pedido, N°' + npedido.Text);
      CloseFile(json);

      s := 'select id_operador,id_perfil from operador where login=' + QuotedStr(mainform.login);
      Query3.close;
      Query3.sql.Clear;
      Query3.sql.Add(s);
      Query3.open;

      id_operadorau := Query3.FieldByName('id_operador').AsString;
      id_perfil := Query3.FieldByName('id_perfil').AsString;

      if (id_operadorau = '') or (id_perfil = '') then begin

        showmessage('Error con el operador');
        pass_autoriza.Text := '';
        CloseFile(json);
        ModuloBD.bd_sqlserver.RollbackTrans;
        exit;

      end;

      s := ' select pp.id_privilegio as privilegio,pf.ID_PERFIL as perfil from perfil_privilegio pp, perfil pf'
         + ' where pf.DESCRIPCION=' + QuotedStr('Autoriza Nota Pedido Interna')
         + ' and pp.id_perfil=pf.id_perfil and pf.id_perfil=' + id_perfil
         + ' or pp.ID_PRIVILEGIO=241 and pp.id_perfil=pf.id_perfil and pf.id_perfil='
        + id_perfil;
      Query3.close;
      Query3.sql.Clear;
      Query3.sql.Add(s);
      Query3.open;

      if Query3.RecordCount = 0 then  begin

        Pl_Autoriza.BringToFront;
        Pl_Autoriza.Visible := True;

      end
      else begin


         autoriza_Nota := True;
         FrmSolicituPedido.Estado.caption := 'Autorizada';
         FrmSolicituPedido.Estado.Invalidate;

         // BY HSB llamo al webservices API GASTRONOMICO
         if (id_evento <> NULL) and (id_evento <> 0) then begin

            RESTRequest.ResetToDefaults;
            RESTResponse.ResetToDefaults;
            RESTClient.ResetToDefaults;

            s := 'select URL_API_GASTRONOMICO from conf_sistema';
            ModuloBD.qSS_Query1.close;
            ModuloBD.qSS_Query1.sql.Clear;
            ModuloBD.qSS_Query1.sql.Add(s);
            ModuloBD.qSS_Query1.open;

            // pc prueba
            RESTClient.BaseURL := ModuloBD.qSS_Query1.FieldByName('URL_API_GASTRONOMICO').AsString;
            // RESTClient.BaseURL := 'http://10.156.157.40:8081/api_gastronomico/api/v1/ingredientes/';

            // pc jsvier
            // RESTClient.BaseURL :=
            // 'http://172.16.1.173:8080/gastronomico/api/v1/ingredientes/';

            RESTRequest.Resource := '/api/v1/ingredientes/costoproductoeventos';

            // RESTRequest.Resource := ModuloBD.qSS_Query1.FieldByName('RESOURCE_API_GASTRONOMICO').AsString;

            RESTRequest.Method := TRESTRequestMethod.rmPOST;
            RESTRequest.Response := RESTResponse;

            RESTRequest.ClearBody;

            jsRequest := TJSONObject.Create();

            jsRequest.AddPair('id_evento', IntToStr(id_evento));
            jsRequest.AddPair('id_pedido', npedido.Text);

            RESTRequest.AddBody(jsRequest);

            jsRequest.free();

            s := 'select API_KEY_FUNCIONARIOS from conf_sistema';
            ModuloBD.qSS_Query1.close;
            ModuloBD.qSS_Query1.sql.Clear;
            ModuloBD.qSS_Query1.sql.Add(s);
            ModuloBD.qSS_Query1.open;

            RESTRequest.AddParameter('Content-Type', 'application/json', TRESTRequestParameterKind.pkHTTPHEADER, [poDoNotEncode]);
            RESTRequest.AddParameter('Accept', 'application/json', TRESTRequestParameterKind.pkHTTPHEADER, [poDoNotEncode]);

            RESTRequest.Params.AddItem('api_key', ModuloBD.qSS_Query1.FieldByName('API_KEY_FUNCIONARIOS').AsString,
                                       TRESTRequestParameterKind.pkHTTPHEADER, [poAutoCreated]);

            try

               RESTRequest.Execute;

               respuesta := RESTResponse.Content;

               s := 'Datos Enviados: ' + #13#10 + #13#10'URL= '
                   +RESTClient.BaseURL + #13#10 + 'API KEY= ' + ModuloBD.qSS_Query1.FieldByName('API_KEY_FUNCIONARIOS').AsString
                   +#13#10 + 'id_evento=' + IntToStr(id_evento) + #13#10
                   +'id_pedido=' + npedido.Text + #13#10 + #13#10 + 'Respuesta: '
                   +#13#10 + respuesta;

               LogNotaPed(s, 'Proceso EDICION: API GASTRONOMICO -  Costo de Productos');

            except

               showmessage('Error al actualizar costos con API GASTRONOMICO!. Por Favor. Verifique la configuracion ');

               s := 'Datos Enviados: ' + #13#10 + #13#10'URL= ' +
                 RESTClient.BaseURL + #13#10 + 'API KEY= ' +
                 ModuloBD.qSS_Query1.FieldByName('API_KEY_FUNCIONARIOS').AsString +
                 #13#10 + 'id_evento=' + IntToStr(id_evento) + #13#10 +
                 'id_pedido=' + npedido.Text + #13#10 + #13#10 + 'Respuesta: ' +
                 #13#10 + respuesta;

               LogNotaPed(s, 'Proceso EDICION - ERROR: API GASTRONOMICO -  Costo de Productos');

            end;

         end;

         ModuloBD.bd_sqlserver.CommitTrans;

         // BY HSB
         sprocesar.click;

         // BY HSB
         LogNotaPed('', 'Proceso: Ejecuta Boton procesar');

         if sinstock then begin

           showmessage('No se pudo Autorizar la nota de pedido por tener articulos sin stock');
           sinstock := False;
           ModuloBD.bd_sqlserver.RollbackTrans;
           exit;

         end;

         NombreLog := ExtractFilePath(ParamStr(0)) + 'Backoffice' + DateTimeToStr(date) + '.txt';

         AssignFile(json, NombreLog);
            {$I-}
         append(json);
            {$I+}

         if   IOResult <> 0
         then Rewrite(json);

         showmessage('Se Autorizo nota de pedido, correctamente');
         Writeln(json, 'El operador "' + mainform.login + '". Cuenta con Autorizacion para nota de pedido');

         CloseFile(json);

         AUT := '';

         if Cancelar = True then
           exit;

         s := 'select servidor,puerto,usuario,password,seguridad from conf_correo';
         Query5.close;
         Query5.sql.Clear;
         Query5.sql.Add(s);
         Query5.open;

         Pl_Autoriza.Visible := False;
         Pl_Autoriza.SendToBack;
         usuario_autoriza.Text := '';
         pass_autoriza.Text := '';
         ModalResult := mrOk;

      end;

   except

      if ModuloBD.bd_sqlserver.InTransaction then begin

         ShowMessage('ADVERTENCIA: No se logro insertar la informaciòn en la base de datos.'
                     +chr(13)
                     +'Por favor, intente nuevamente.');

         ModuloBD.bd_sqlserver.RollbackTrans;

      end;

   end;

   Btnautorizar.Enabled := True;

end;

procedure TFrmSolicituPedido.BtnSalirClick(Sender: TObject);
var
  s: string;
begin

   s := 'select t.id_pedido as PEDIDO, b.nombre as ORIGEN, bb.nombre as DESTINO, t.descripcion, t.observacion, '
      + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'' '
      + 'else ''Autorizada'' END) as AUTORIZA,(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END) '
      + 'as ESTADO from nota_pedido t, bodega b,bodega bb,operador op '
      + 'where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa and t.eliminado=0 ';

   FrmNotaPedidoBodega.qSS_NP.close;
   FrmNotaPedidoBodega.qSS_NP.sql.Clear;
   FrmNotaPedidoBodega.qSS_NP.sql.Add(s);
   FrmNotaPedidoBodega.qSS_NP.open;

   if npedido.Text <> 'npedido' then begin

      s := 'update nota_pedido set nota_abierta=0 where id_pedido=' + Trim(npedido.Text);

      ModuloBD.qss1.close;
      ModuloBD.qss1.sql.Text := s;
      ModuloBD.qss1.ExecSQL;

   end;

   ID_NOTAPEDIDO_EXCEPTION := '';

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

  s := 'select id_operador,id_perfil from operador where login=' +
    QuotedStr(usuario_autoriza.Text) + ' and clave=' +
    QuotedStr(pass_autoriza.Text);
  Query3.close;
  Query3.sql.Clear;
  Query3.sql.Add(s);
  Query3.open;

  id_operadorau := Query3.FieldByName('id_operador').AsString;
  id_perfil := Query3.FieldByName('id_perfil').AsString;

  if (id_operadorau = '') or (id_perfil = '') then
  begin
    showmessage('Error con el operador');
    pass_autoriza.Text := '';
    CloseFile(json);
    exit;
  end;

  s := ' select pp.id_privilegio as privilegio,pf.ID_PERFIL as perfil from perfil_privilegio pp, perfil pf'
    + ' where pf.DESCRIPCION=' + QuotedStr('Autoriza Nota Pedido Interna') +
    ' and pp.id_perfil=pf.id_perfil and ' + 'pf.id_perfil=' + id_perfil +
    ' or pp.ID_PRIVILEGIO=241 and pp.id_perfil=pf.id_perfil and pf.id_perfil=' +
    id_perfil;
  Query3.close;
  Query3.sql.Clear;
  Query3.sql.Add(s);
  Query3.open;

  if not Query3.Eof then
  begin
    autoriza_Nota := True;
    showmessage('Se Autorizo nota de pedido, correctamente');
    Writeln(json, 'El operador "' + mainform.login +
      '". Cuenta con Autorizacion para nota de pedido');
    CloseFile(json);
    AUT := '';
    FrmSolicituPedido.Estado.caption := 'Autorizada';
    FrmSolicituPedido.Estado.Invalidate;
    sprocesar.click;
    if Cancelar = True then
      exit;
    AUT := 'SI';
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
    Estado.caption := 'Pendiente';
    CloseFile(json);
    exit;
  end;
  Imprimir(npedido.Text);
  GeneroAdjunto(npedido.Text);
  s := 'select servidor,puerto,usuario,password,seguridad from conf_correo';
  Query5.close;
  Query5.sql.Clear;
  Query5.sql.Add(s);
  Query5.open;
  if Query5.FieldByName('servidor').AsString <> '' then
  Begin
    // Enviarmensaje();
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

  if not memBorra.Locate('id_articulo', detallenota.Rows[detallenota.Row].strings[0], []) then begin

     memBorra.append;

     memBorraid_articulo.AsString := detallenota.Rows[detallenota.Row].strings[0];
     memBorracantidad.AsFloat     := StrToFloatdef(detallenota.Rows[detallenota.Row].strings[2], 0);

     memBorra.Post;

  end;

  for i := detallenota.Row to detallenota.RowCount - 1
  do  detallenota.Rows[i] := detallenota.Rows[i + 1];

  if   detallenota.RowCount > 2
  then detallenota.RowCount := detallenota.RowCount - 1
  else detallenota.Col := 0;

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

procedure TFrmSolicituPedido.DBGrid1DblClick(Sender: TObject);
var
  i: Integer;
  bodegaorigen, bodegadestino, bodega: String;
begin
  i := detallenota.RowCount;

  for i := 0 to (detallenota.RowCount - 1) do
  begin
    if detallenota.Cells[0, i] = QArticulosid.AsString then
    begin
      showmessage('El Articulo ' + QArticulosnombre.AsString +
        ' Ya ha sido agregado');
      exit;
    end;
  end;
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

  detallenota.Cells[0, detallenota.Row] := QArticulosid.AsString;
  // ID_ARTICULO
  detallenota.Cells[1, detallenota.Row] := QArticulosnombre.AsString;
  // NOMBRE ARTICULO
  detallenota.Cells[2, detallenota.Row] := '1';
  detallenota.Cells[3, detallenota.Row] := QArticulosunidad.AsString;
  // NOMBRE UNIDAD
  detallenota.Cells[4, detallenota.Row] :=
    FormatFloat('0.000', QArticuloscosto.AsFloat);
  detallenota.Col := 2;
  detallenota.SetFocus;
  PArticulos.Visible := False;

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
      PQueryADO(Query1, s, 'o', 'ID_LOCAL OC: WebService');

      ila := Query1.FieldByName('impuesto2').AsString;
      iva := Query1.FieldByName('impuesto1').AsString;
      ult_precio := Query1.FieldByName('precio').AsString;
      Id := Query1.FieldByName('id_articulo').AsString;

      s := 'select cu.INVXUTILIZABLE as usa,u.ABREV as unid,' +
        'u2.NOMBRE as compra,u3.nombre as receta ' +
        'from conversion_unid cu,unidad u,unidad u2, unidad u3 ' +
        'where cu.ID_UNID_INVENTARIO=u.ID_UNIDAD and cu.ID_UNID_COMPRA=u2.ID_UNIDAD '
        + 'and cu.ID_UNID_RECETA=u3.ID_UNIDAD ' + 'and cu.id_articulo=' +
        detallenota.Rows[detallenota.Row].strings[0];
      PQueryADO(Query1, s, 'o', 'ID_LOCAL OC: WebService');
      if Trim(detallenota.Rows[detallenota.Row].strings[2]) = '' then
        cantidad := 0
      Else
        cantidad := StrToFloat(detallenota.Rows[detallenota.Row].strings[2]);

      utilizable := Query1.FieldByName('usa').AsFloat * cantidad;
      ucompra := Query1.FieldByName('compra').AsString;
      ureceta := Query1.FieldByName('receta').AsString;
      detallenota.ShowHint := True;
      detallenota.Hint := 'Articulo : ' + Id + Chr(13) + 'Costo : ' + ult_precio
        + Chr(13) + 'Iva : ' + iva + Chr(13) + 'Ila : ' + ila + Chr(13) +
        'Unidad Inv : ' + Query1.FieldByName('unid').AsString + Chr(13) +
        'Utilizable : ' + FloatToStr(utilizable) + Chr(13) + 'Unid. Compra : ' +
        ucompra + Chr(13) + 'Unid. Receta : ' + ureceta;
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

  if (detallenota.Col = 2) and (Key in [VK_TAB]) then
  begin

    // BY HSB
    if not verificostock(detallenota.Cells[0, detallenota.Row],
      IntToStr(bodegao.KeyValue), detallenota.Cells[2, detallenota.Row]) then
    begin
      showmessage
        ('El Articulo no tiene stock suficiente en la bodega origen. Verifiquelo!.');
      detallenota.Col := 2;
      exit;
    end;
  end;

  if (detallenota.Col = 0) and (Key in [VK_TAB]) then
  begin

    id_tmp := detallenota.Cells[0, detallenota.Row];
    jj := 0;
    if (detallenota.Cells[0, detallenota.Row] <> '') then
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
            QArticulos.Active := False;
            QArticulos.sql.Text :=
              'select ar.id_articulo as id,ar.nombre as nombre,sb.cantidad as cantidad,un.nombre as unidad, ar.precio as costo '
              + ' from articulo ar, unidad un, conversion_unid cu,stock_bodega sb '
              + 'where ar.activo=1 and ar.id_articulo=cu.ID_ARTICULO and cu.ID_UNID_INVENTARIO=un.ID_UNIDAD '
              + '' + bodega +
              ' and sb.ID_ARTICULO=ar.ID_ARTICULO and ar.nombre like ''' +
              Trim(UpperCase(detallenota.Cells[1, detallenota.Row])) + '%'' ';
            QArticulos.Active := True;
            i := 1;

            if QArticulos.RecordCount = 1 then
            begin
              detallenota.Cells[0, detallenota.Row] := QArticulos.FieldByName('id').AsString;
              detallenota.Cells[1, detallenota.Row] := QArticulos.FieldByName('nombre').AsString;
              detallenota.Cells[3, detallenota.Row] := QArticulos.FieldByName('unidad').AsString;
              //Linea agregada 11/10/2022
              detallenota.Cells[4, detallenota.Row] := QArticulos.FieldByName('costo').AsString;

              exit;
            end
            else
              exit;
          end;
        end;
      end;

      QArticulos.sql.Text := '';

      QArticulos.Active := False;
      QArticulos.sql.Text :=
        'select ar.id_articulo as id,ar.nombre as nombre,sb.cantidad as cantidad,un.nombre as unidad, ar.precio as costo '
        + ' from articulo ar, unidad un, conversion_unid cu,stock_bodega sb ' +
        'where ar.activo=1 and ar.id_articulo=cu.ID_ARTICULO and cu.ID_UNID_INVENTARIO=un.ID_UNIDAD '
        + '' + bodega + ' and sb.ID_ARTICULO=ar.ID_ARTICULO and ar.id_articulo='
        + QuotedStr(detallenota.Cells[0, detallenota.Row]);
      QArticulos.Active := True;

      QArticulos.Open;

      // ShowMessage(' Prueba'+detallenota.Cells[0, detallenota.Row].);
      if not QArticulos.Eof then
      begin
        Application.Title := 'Advertencia Nota Pedido ';
        showmessage('Articulo      : ' + QArticulos.FieldByName('nombre').AsString + '' + Chr(13) + 'Bodega Origen : ' + bodegaorigen + '' +
          Chr(13) + 'Stock Bodega   : ' + QArticulos.FieldByName('cantidad').AsString + ' ' + QArticulos.FieldByName('unidad').AsString);
        detallenota.Cells[0, detallenota.Row] := QArticulos.FieldByName('id').AsString;
        detallenota.Cells[1, detallenota.Row] := QArticulos.FieldByName('nombre').AsString;
        detallenota.Cells[3, detallenota.Row] := QArticulos.FieldByName('unidad').AsString;
        //Linea agregada 11/10/2022
        detallenota.Cells[4, detallenota.Row] := QArticulos.FieldByName('costo').AsString;

      end;
    end;
  end;
end;

procedure TFrmSolicituPedido.detallenotaKeyPress(Sender: TObject; var Key: Char);
begin

   if detallenota.Col = 0 then begin

      if   not(Key in ['0' .. '9', chr(8)])
      then Key := chr(0);

   end;

   if detallenota.Col = 3 then begin

      if   not(Key in ['0' .. '9', chr(8), '.'])
      then Key := chr(0);

   end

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
            detallenota.Cells[1, detallenota.Row] := '';
            detallenota.Cells[2, detallenota.Row] := '';
            detallenota.Cells[3, detallenota.Row] := '';
            detallenota.Cells[4, detallenota.Row] := '';
            detallenota.Col := 0;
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
            detallenota.Col := 0;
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
        if UpperCase(detallenota.Cells[0, j]) = UpperCase(id_tmp) then
        begin
          jj := jj + 1;
          if jj > 1 then
          begin
            showmessage('El Articulo ' + QArticulosnombre.AsString +
              ' Ya ha sido agregado');
            detallenota.Cells[0, detallenota.Row] := '';
            exit;
          end;
        end;
      end;

      // BY HSB
      if articuloinactivo(detallenota.Cells[0, detallenota.Row]) then
      begin
        showmessage('El articulo esta inactivo!.');
        exit;
      end;

      QArticulos.Active := False;
      QArticulos.sql.Text :=
        'select ar.id_articulo as id,ar.nombre as nombre,sb.cantidad as cantidad,un.nombre as unidad,ar.precio as costo '
        + ' from articulo ar, unidad un, conversion_unid cu,stock_bodega sb ' +
        'where ar.activo=1 and ar.id_articulo=cu.ID_ARTICULO and cu.ID_UNID_INVENTARIO=un.ID_UNIDAD '
        + '' + bodega + ' and sb.ID_ARTICULO=ar.ID_ARTICULO and ar.id_articulo='
        + QuotedStr(detallenota.Cells[0, detallenota.Row]);
      QArticulos.Active := True;
      SwOk := True;

      if not QArticulos.Eof then
      begin
        Application.Title := 'Advertencia Nota Pedido ';
        showmessage('Articulo      : ' + QArticulos.FieldByName('nombre')
          .AsString + '' + Chr(13) + 'Bodega Origen : ' + bodegaorigen + '' +
          Chr(13) + 'Stock Bodega   : ' + QArticulos.FieldByName('cantidad')
          .AsString + ' ' + QArticulos.FieldByName('unidad').AsString);
        detallenota.Cells[0, detallenota.Row] :=
          QArticulos.FieldByName('id').AsString;
        detallenota.Cells[1, detallenota.Row] :=
          QArticulos.FieldByName('nombre').AsString;
        detallenota.Col := 2;
        detallenota.Cells[3, detallenota.Row] :=
          QArticulos.FieldByName('unidad').AsString;

        detallenota.Cells[4, detallenota.Row] :=
          FormatFloat('0.000', QArticulos.FieldByName('costo').AsFloat);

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
        QArticulos.Active := False;
        QArticulos.sql.Text :=
          'select ar.id_articulo as id,ar.nombre as nombre,un.nombre as unidad'
          + ' from articulo ar, unidad un, conversion_unid cu ' +
          'where ar.activo=1 and ar.id_articulo=cu.ID_ARTICULO and cu.ID_UNID_INVENTARIO=un.ID_UNIDAD ';
        QArticulos.Active := True;
      end
      else
      begin

        // BY HSB no deja agregar repetidos si se busca por nombre
        id_tmp := detallenota.Cells[1, detallenota.Row];
        jj := 0;
        if (detallenota.Cells[0, detallenota.Row] = '') and
          (detallenota.Cells[1, detallenota.Row] <> '') then
        begin
          for j := 0 to (detallenota.RowCount - 1) do
          begin
            if UpperCase(detallenota.Cells[1, j]) = UpperCase(id_tmp) then
            begin
              jj := jj + 1;
              if jj > 1 then
              begin
                showmessage('El Articulo ' + QArticulosnombre.AsString +
                  ' Ya ha sido agregado');
                detallenota.Cells[1, detallenota.Row] := '';
                detallenota.Col := 1;
                exit;

              end;
            end
            else if UpperCase(detallenota.Cells[1, j]) = '' then
              Break;
          end;
        end;

        // BY HSB muestra stock
        QArticulos.sql.Text := '';

        QArticulos.Active := False;
        QArticulos.sql.Text :=
          'select ar.id_articulo as id,ar.nombre as nombre,sb.cantidad as cantidad,un.nombre as unidad,ar.precio as costo '
          + ' from articulo ar, unidad un, conversion_unid cu,stock_bodega sb '
          + 'where ar.id_articulo=cu.ID_ARTICULO and cu.ID_UNID_INVENTARIO=un.ID_UNIDAD '
          + '' + bodega +
          ' and ar.activo=1 and sb.ID_ARTICULO=ar.ID_ARTICULO and ar.nombre = '
          + QuotedStr(Trim(UpperCase(detallenota.Cells[1, detallenota.Row])));
        QArticulos.Active := True;
        // ShowMessage(' Prueba'+detallenota.Cells[0, detallenota.Row].);
        if not QArticulos.Eof then
        begin

          // BY HSB no deja agregar repetidos si se busca por nombre
          id_tmp := QArticulos.FieldByName('nombre').AsString;
          jj := 0;
          if (detallenota.Cells[0, detallenota.Row] = '') and
            (detallenota.Cells[1, detallenota.Row] <> '') then
          begin
            for j := 0 to (detallenota.RowCount - 1) do
            begin
              if UpperCase(detallenota.Cells[1, j]) = UpperCase(id_tmp) then
              begin
                jj := jj + 1;
                if jj > 1 then
                begin

                  showmessage('El Articulo ' + QArticulosnombre.AsString +
                    ' Ya ha sido agregado');
                  detallenota.Cells[1, detallenota.Row] := '';
                  detallenota.Col := 1;
                  exit;

                end;
              end;
            end;
          end;

          Application.Title := 'Advertencia Nota Pedido ';
          showmessage('Articulo      : ' + QArticulos.FieldByName('nombre')
            .AsString + '' + Chr(13) + 'Bodega Origen : ' + bodegaorigen + '' +
            Chr(13) + 'Stock Bodega   : ' + QArticulos.FieldByName('cantidad')
            .AsString + ' ' + QArticulos.FieldByName('unidad').AsString);
          detallenota.Cells[0, detallenota.Row] := QArticulos.FieldByName('id').AsString;
          detallenota.Cells[1, detallenota.Row] := QArticulos.FieldByName('nombre').AsString;
          detallenota.Cells[3, detallenota.Row] := QArticulos.FieldByName('unidad').AsString;

          detallenota.Cells[4, detallenota.Row] := QArticulos.FieldByName('costo').AsString;

        end;
        /// --------------------------------

        QArticulos.Active := False;
        QArticulos.sql.Text :=
          'select ar.id_articulo as id,ar.nombre as nombre,sb.cantidad as cantidad,un.nombre as unidad,ar.precio as costo '
          + ' from articulo ar, unidad un, conversion_unid cu,stock_bodega sb '
          + 'where ar.id_articulo=cu.ID_ARTICULO and cu.ID_UNID_INVENTARIO=un.ID_UNIDAD '
          + '' + bodega +
          ' and ar.activo=1 and sb.ID_ARTICULO=ar.ID_ARTICULO and ar.nombre like '''
          + Trim(UpperCase(detallenota.Cells[1, detallenota.Row])) + '%'' ';
        QArticulos.Active := True;
        i := 1;

        if QArticulos.RecordCount = 1 then
        begin

          // BY HSB no deja agregar repetidos si se busca por nombre
          id_tmp := QArticulos.FieldByName('nombre').AsString;
          jj := 0;
          if (detallenota.Cells[0, detallenota.Row] = '') and
            (detallenota.Cells[1, detallenota.Row] <> '') then
          begin
            for j := 0 to (detallenota.RowCount - 1) do
            begin
              if UpperCase(detallenota.Cells[1, j]) = UpperCase(id_tmp) then
              begin
                jj := jj + 1;
                if jj > 1 then
                begin

                  showmessage('El Articulo ' + QArticulosnombre.AsString +
                    ' Ya ha sido agregado');
                  detallenota.Cells[1, detallenota.Row] := '';
                  detallenota.Col := 1;
                  exit;

                end;
              end;
            end;
          end;

          detallenota.Cells[0, detallenota.Row] :=
            QArticulos.FieldByName('id').AsString;
          detallenota.Cells[1, detallenota.Row] :=
            QArticulos.FieldByName('nombre').AsString;
          detallenota.Cells[3, detallenota.Row] :=
            QArticulos.FieldByName('unidad').AsString;
          detallenota.Cells[2, detallenota.Row] := '1';
          detallenota.Cells[4, detallenota.Row] :=
            FormatFloat('0.000', QArticulos.FieldByName('costo').AsFloat);

        end
        else
        begin
          PArticulos.Visible := True;
          epatron.Text := detallenota.Cells[1, detallenota.Row];
          QArticulos.DisableControls;
          DBGrid1.SetFocus;
          QArticulos.EnableControls;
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

   if (Estado.caption = 'Nueva') or (Estado.caption = 'Produccion') then begin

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

   if Estado.caption = 'Pendiente' then begin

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

procedure TFrmSolicituPedido.FormActivate(Sender: TObject);
var
  s, scosto: string;
  i, j: Integer;
begin

   id_pedido := '0';
   AUT       := 'SI';

   // BY HSB
   s := 'select codigo,valor,activo from parametro where codigo=248';

   ModuloBD.qSS_Query1.close;
   ModuloBD.qSS_Query1.sql.Clear;
   ModuloBD.qSS_Query1.sql.Add(s);
   ModuloBD.qSS_Query1.open;

   if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then begin

      s := 'select diafiscal from conf_sistema ';

      ModuloBD.qSS_Query1.close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s);
      ModuloBD.qSS_Query1.open;

      DateTimePicker1.date := ModuloBD.qSS_Query1.FieldByName('diafiscal').Asdatetime;
      lafechafiscal        := ModuloBD.qSS_Query1.FieldByName('diafiscal').Asdatetime

   end
   else begin

      DateTimePicker1.date := date;
      lafechafiscal        := date;

   end;

   if Estado.caption = 'Autorizada' then begin

      Mostrar.Visible      := True;
      sprocesar.Visible    := False;
      Button1.Visible      := False;
      Btnautorizar.Visible := False;
      detallenota.Enabled  := False;
      bodegao.Enabled      := False;
      bodegad.Enabled      := False;
      Edit1.Enabled        := False;

   end;

   // BY HSB si es llamado desde el formulario Produccion
   if (Estado.caption = 'Produccion') then begin

      i := 1;

      bodegao.KeyValue := FrmProdVerIngreFalta.bodegaorigen;
      bodegad.KeyValue := FrmProdVerIngreFalta.bodegaorigen;

      FrmProdVerIngreFalta.MemIngreFalta.First;

      while not FrmProdVerIngreFalta.MemIngreFalta.Eof do begin

         detallenota.Cells[0, i] := FrmProdVerIngreFalta.MemIngreFalta.FieldByName('codart').AsString;
         detallenota.Cells[1, i] := FrmProdVerIngreFalta.MemIngreFalta.FieldByName('nombreart').AsString;
         detallenota.Cells[2, i] := FrmProdVerIngreFalta.MemIngreFalta.FieldByName('cantidadfalta').AsString;
         detallenota.Cells[3, i] := FrmProdVerIngreFalta.MemIngreFalta.FieldByName('unidad').AsString;
         detallenota.Cells[4, i] := FormatFloat('0.000', 0);

         i := i + 1;

         FrmProdVerIngreFalta.MemIngreFalta.Next;

      end;

      // BY HSB busco costos de los articulos
      for j := 1 to detallenota.RowCount do begin

         if detallenota.Cells[0, j] <> '' then begin

            scosto := 'select ar.id_articulo,cu.INVXCOMPRA,ar.precio,(ar.precio) as costo '
                    + 'from conversion_unid cu,articulo ar where cu.id_articulo=ar.id_articulo '
                    + 'and ar.id_articulo=' + detallenota.Cells[0, j];

            QCosto.close;
            QCosto.sql.Clear;
            QCosto.sql.Add(scosto);

            QCosto.open;

            detallenota.Cells[4, j] := QCosto.FieldByName('costo').AsString;

         end;

      end;

      Grilla.RowCount := detallenota.RowCount;

      for i := 0 to (detallenota.RowCount - 1) do begin

         Grilla.Cells[0, i] := detallenota.Cells[0, i];
         Grilla.Cells[1, i] := detallenota.Cells[1, i];
         Grilla.Cells[2, i] := detallenota.Cells[2, i];
         Grilla.Cells[3, i] := detallenota.Cells[3, i];
         Grilla.Cells[4, i] := detallenota.Cells[4, i];

      end;

   end;

   if (Estado.caption = 'Nueva') or (Estado.caption = 'Produccion') then begin

      Mostrar.Visible := False;
      Btnautorizar.Visible := False;

      // BY HSB
      s := 'select codigo,valor,activo from parametro where codigo=248';

      ModuloBD.qSS_Query1.close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s);
      ModuloBD.qSS_Query1.open;

      if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then begin

         s := 'select diafiscal from conf_sistema ';

         ModuloBD.qSS_Query1.close;
         ModuloBD.qSS_Query1.sql.Clear;
         ModuloBD.qSS_Query1.sql.Add(s);
         ModuloBD.qSS_Query1.open;

         DateTimePicker1.date := ModuloBD.qSS_Query1.FieldByName('diafiscal').Asdatetime;
         lafechafiscal        := ModuloBD.qSS_Query1.FieldByName('diafiscal').Asdatetime

      end
      else begin

         DateTimePicker1.date := date;
         lafechafiscal        := date;

      end;

   end;

   detallenota.ColWidths[0] := 40;
   detallenota.Cells[0, 0]  := 'Id Art';
   detallenota.ColWidths[1] := 170;
   detallenota.Cells[1, 0]  := 'NOMBRE ARTICULO';
   detallenota.ColWidths[2] := 70;
   detallenota.Cells[2, 0]  := 'CANTIDAD';
   detallenota.ColWidths[3] := 55;
   detallenota.Cells[3, 0]  := 'UNIDAD';
   detallenota.ColWidths[4] := 55;
   detallenota.Cells[4, 0]  := 'COSTO';

   if (Estado.caption = 'Pendiente') or (Estado.caption = 'Autorizada') then begin

      // ENVIO CORREO CON LA NUEVA NOTA DE PEDIDO

      s := 'SELECT ar.id_articulo as id,ar.NOMBRE as nombre, np.cantidad as cantidad, np.cantidad_entregada as cantidad_entregada, '
         + 'un.NOMBRE as unidad,np.costo as costo '
         + 'FROM articulo ar,unidad un,conversion_unid cu, nota_pedido_detalle np '
         + 'WHERE ar.id_articulo=cu.ID_ARTICULO and id_unid_inventario=un.ID_UNIDAD and np.id_Articulo=ar.id_Articulo '
         + 'and np.id_pedido=' + npedido.Text + ' ORDER BY ar.NOMBRE asc';

      Query1.close;
      Query1.sql.Clear;
      Query1.sql.Add(s);
      Query1.open;

      i := 1;

      while not Query1.Eof do begin

         detallenota.Cells[0, i] := Query1.FieldByName('id').AsString;
         detallenota.Cells[1, i] := Query1.FieldByName('nombre').AsString;
         //detallenota.Cells[2, i] := FormatFloat('0.000', Query1.FieldByName('cantidad').AsFloat);
         detallenota.Cells[2, i] := FormatFloat('0.000', Query1.FieldByName('cantidad_entregada').AsFloat);
         detallenota.Cells[3, i] := Query1.FieldByName('unidad').AsString;
         detallenota.Cells[4, i] := FormatFloat('0.000', Query1.FieldByName('costo').AsFloat);

         i := i + 1;

         Query1.Next;

      end;

   end;

   Grilla.RowCount := detallenota.RowCount;

   for i := 0 to (detallenota.RowCount - 1) do begin

      Grilla.Cells[0, i] := detallenota.Cells[0, i];
      Grilla.Cells[1, i] := detallenota.Cells[1, i];
      Grilla.Cells[2, i] := detallenota.Cells[2, i];
      Grilla.Cells[3, i] := detallenota.Cells[3, i];
      Grilla.Cells[4, i] := detallenota.Cells[4, i];

   end;

   if   ALARMA_INVENTARIO_PAUSADO = True
   then Btnautorizar.Visible := False;

   //variable global NOTA DE PEDIDO - 24/10/20222
   if   Trim(npedido.Text) <> 'npedido'
   then ID_NOTAPEDIDO_EXCEPTION := Trim(npedido.Text);

end;

procedure TFrmSolicituPedido.FormClose(Sender: TObject;
  var Action: TCloseAction);
var
  s: string;
begin
  s := 'select t.id_pedido as PEDIDO, b.nombre as ORIGEN,bb.nombre as DESTINO,t.descripcion,t.observacion,'
    + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'''
    + ' else ''Autorizada'' END) as AUTORIZA,(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END )'
    + ' as ESTADO from nota_pedido t, bodega b,bodega bb,operador op ' +
    ' where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa and t.eliminado=0';
  FrmNotaPedidoBodega.qSS_NP.close;
  FrmNotaPedidoBodega.qSS_NP.sql.Clear;
  FrmNotaPedidoBodega.qSS_NP.sql.Add(s);
  FrmNotaPedidoBodega.qSS_NP.open;

  if npedido.Text <> 'npedido' then
  begin
    s := 'update nota_pedido set nota_abierta=0 where id_pedido=' + npedido.Text;
    ModuloBD.qss1.close;
    ModuloBD.qss1.sql.Text := s;
    ModuloBD.qss1.ExecSQL;
  end;

  ID_NOTAPEDIDO_EXCEPTION := '';

end;

procedure TFrmSolicituPedido.FormCreate(Sender: TObject);
var
  s: string;
begin

  Cancelar := False;
  Pl_Autoriza.SendToBack;
  id_operadorau := '';
end;

procedure TFrmSolicituPedido.FormShow(Sender: TObject);
begin

   if   (Estado.caption = 'Nueva') or (Estado.caption = 'Produccion')
   then autoriza_Nota := False;

   // BY HSB
   if   not borigen.Active
   then borigen.Active := True;

   if   not bdestino.Active
   then bdestino.Active := True;

   memBorra.Close;
   memBorra.open;
   memBorra.EmptyDataSet;

end;

procedure TFrmSolicituPedido.GarticuloKeyPress(Sender: TObject; var Key: Char);
begin
  if (detallenota.Col = 1) or (detallenota.Col = 4) or (detallenota.Col = 3)
  then // id_articulo  y cantidad
    if not(ord(Key) in [48 .. 57, 8, 46]) then
      Key := Chr(0);
end;

function TFrmSolicituPedido.LogNotaPed(squery, detalle: string): Boolean;
Var
  ArchLog: TextFile;
  NombreLog: String;
begin

  NombreLog := ExtractFilePath(ParamStr(0)) + 'LogNOTAPEDIDO.txt';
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

procedure TFrmSolicituPedido.MostrarClick(Sender: TObject);
begin

   Imprimir(npedido.Text);

   if Estado.caption = 'Autorizada' then begin

      if   Expor_Excel.Checked
      then ExportaExcel(npedido.Text);

   end;

end;

procedure TFrmSolicituPedido.sprocesarClick(Sender: TObject);
var

   id_mov, idoc, id_articulo, id_transferencia, ndocumentos, i, j, id_mesa, id_tipoDocto,
   id_cliente, Mayor1, Mayor2, id_merma, id_turno, PtrCuenta, Folio, Contador, ParteEntera,
   ParteDecimal, CantVueltas, Vueltas, pFolio, FolioAcepta, IntentosEnvio, Columnas, jj,
   id_pedido: Integer;

   stockant, enstock, SaldoArt, CostoARt, CostoArtAnt, STockArtAnt, Punitcompra, cant_articulo,
   StockOrigen, IvaGuia, TotalNetoGuiaElectronica, TotalIVAGuiaElectronica, TotalGuiaElectronica,
   PrecioUnitNeto, Neto, Consumo, Division, impx, stockant_origen, stockant_destino, cantunid,
   costoactual: Real;

   Extern, sqlOK, EstaOK: Boolean;

   IdLocal, IdCliente, TipoDocto, PeriodoAtencion, RutLocal, NombreLocal, TDocto, NombreSucursal, DireccionLocal,
   ComunaLocal, CiudadLocal, iva, InfoReceptor, IdLocalSII, GiroLocal, LineaCeroGuia, HeadGuia, DiaFiscalGuia,
   NumeroGuiaElectronica, FechaVcmtoGuia, LoginOpGuia, InfoEmisorGuia, LineaGuiaElectronica, DiaFiscal, TipoPago,
   IvaSTR, RutPrinter, DVPrinter, RutCLPrinter, DvCLPrinter, NombreCLPrinter, ActividadEconomica, LineaDespuesTotal,
   RutReceptor, NombreReceptor, GiroReceptor, TelefonoReceptor, DireccionReceptor, ComunaReceptor, CiudadReceptor,
   s, squery, id_local_destino, externa_estado, id_td, ComentExt, msn, LineaDetalle, NombreArchivo, InfoEmisorFactura,
   LlevaExenta, DoctoElectronico, EMailReceptor, LineaCero, LineaEmisor, LineaReceptor, LineaTransporte, LineaTotales,
   LineaDescuento, SeparadorItem, LineaReferencia, LineaObservacion, FinDocto, LineaAEnviar, PrecioUnitSTR, Ceros,
   NombreLog, html, fecha, hora, articulo, cantidad, costo, TotalBoletaAcepta, LineaAdjuntosBoleta, MontoEscrito, sbodega,
   op_au, json1, linea, linea1, llave_cierre, llave_apertura, factura_compra, opcion_documento, opcion_detalle,
   Direccion, Nombre, encabezado, estado_envio, corchete_cierre, corchete_apertura, StrJson, ResponseCode, jsonOrigen,
   jsonDestino, JsonNdoc, URL_WS_SOFTLAND, IdComision : string;

   ArchLog, arch: TextFile;

   pStrTed, pTmstp, pCodigo, pMensaje: widestring;

   SiteInfo: TStringList;

   json: TextFile;

   LHandler: TIdSSLIOHandlerSocketOpenSSL;

   jsonToSendWS: TStringStream;

   Impuesto_corregido: Double;

begin

   sprocesar.Enabled := False;

   ModuloBD.bd_sqlserver.BeginTrans;

   try

      FormatSettings.DateSeparator := '-';
      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
      FormatSettings.TimeSeparator := ':';
      FormatSettings.ShortTimeFormat := 'hh:mm:ss';

      sprocesar.Enabled := False;

      if Trim(detallenota.Cells[0, 1]) = '' then begin

         showmessage('No se han indicado articulos.');
         sprocesar.Enabled := True;
         ModuloBD.bd_sqlserver.RollbackTrans;
         exit;

      end;

      fecha := DateToStr(lafechafiscal);
      hora := TimeToStr(now);
      Estado_nota := '';

      s := 'select nombre,id_operador from operador where login=''' + mainform.login + '''';
      ModuloBD.qSS_Query1.close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s);
      ModuloBD.qSS_Query1.open;

      nombre_operador := ModuloBD.qSS_Query1.FieldByName('nombre').AsString;
      idoperadorlogin := ModuloBD.qSS_Query1.FieldByName('id_operador').AsString;

      if (bodegao.Text = '') then begin

         showmessage('Bodega Origen no es valida');
         sprocesar.Enabled := True;
         ModuloBD.bd_sqlserver.RollbackTrans;
         exit;

      end
      else
      if (bodegad.Text = '') then begin

         showmessage('Bodega Destino no es valida');
         sprocesar.Enabled := True;
         ModuloBD.bd_sqlserver.RollbackTrans;
         exit;

      end;

      if (bodegao.Text = bodegad.Text) then begin

         showmessage('No es posible generar nota de pedido' + #13#13
                    +'  entre la misma bodega');
         sprocesar.Enabled := True;
         ModuloBD.bd_sqlserver.RollbackTrans;
         exit;

      end;

      sinstock := False;

      for i := 1 to detallenota.RowCount do begin

         if detallenota.Cells[0, i] <> '' then begin

            if  (Estado.caption <> 'Nueva')
            and (Estado.caption <> 'Produccion')
            and (Estado.caption <> 'Pendiente') then

            if not verificostock(detallenota.Cells[0, i], IntToStr(bodegao.KeyValue), detallenota.Cells[2, i]) then begin

               showmessage('El Articulo "' + detallenota.Cells[1, i]
                          +'" no tiene stock suficiente en la bodega origen. Verifiquelo!.');

               sinstock := True;

               sprocesar.Enabled := True;

               ModuloBD.bd_sqlserver.RollbackTrans;

               Exit;

            end;

         end;

      end;

      if (Estado.caption = 'Nueva') or (Estado.caption = 'Produccion') then begin

        // ENVIO CORREO CON LA NUEVA NOTA DE PEDIDO
        NombreLog := ExtractFilePath(ParamStr(0)) + 'Backoffice' + DateTimeToStr(date) + '.txt';

        AssignFile(json, NombreLog);
           {$I-}
        append(json);
           {$I+}

        if   IOResult <> 0
        then Rewrite(json);

        Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));
        Writeln(json, 'Operador "' + mainform.login + '" ingresa una nota de pedido ');

        Application.Title := 'METHODO S.A.';

        if MessageDlg('CONFIRMAR NOTA PEDIDO' + #13#13 + ' ¿ESTA SEGURO?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then begin

           CloseFile(json);

           sprocesar.Enabled := True;

           Cancelar := True;

           ModuloBD.bd_sqlserver.RollbackTrans;

           Exit;

        end;

        close;

        s := 'insert into nota_pedido (bodega_origen,bodega_destino,estado,fecha_ingreso,op_ingresa,'
           + 'op_autoriza,descripcion,Observacion,hora_ingreso,eliminado,ID_PRODUCCION)'
           + ' values ('
           + '''' + IntToStr(bodegao.KeyValue) + ''','
           + '''' + IntToStr(bodegad.KeyValue) + ''',0,'
           + '''' + fechabd(lafechafiscal)
           + ''',' + idoperadorlogin + ',0,'''
           + Edit1.Text + ''','''
           + Edit2.Text + ''','
           + QuotedStr(TimeToStr(time)) + ',0,'
           + IntToStr(idproduccion) + ')';

        LogNotaPed(s, 'Proceso: Inserta en Nota Pedido');

        ModuloBD.qSS_Query1.close;
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add(s);

        ModuloBD.qSS_Query1.ExecSQL;

        s := 'SELECT SCOPE_IDENTITY() AS ultimo';

        ModuloBD.qSS_Query1.close;
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add(s);

        ModuloBD.qSS_Query1.open;

        id_pedido := ModuloBD.qSS_Query1.FieldByName('ultimo').AsInteger;
        npedido.Text := IntToStr(id_pedido);

        for i := 1 to detallenota.RowCount do begin

           articulo := detallenota.Cells[0, i].ToLower;
           cantidad := detallenota.Cells[2, i].ToLower;
           costo    := detallenota.Cells[4, i].ToLower;

           if (articulo <> '') and (cantidad <> '') then begin

              s := 'insert into nota_pedido_detalle (id_pedido, id_articulo, cantidad, cantidad_entregada, costo ) values ('
                 + npedido.Text + ','
                 + articulo + ','
                 + cantidad + ','
                 + cantidad + ','
                 + costo + ')';

              ModuloBD.qSS_Query2.close;
              ModuloBD.qSS_Query2.sql.Clear;
              ModuloBD.qSS_Query2.sql.Add(s);

              ModuloBD.qSS_Query2.ExecSQL;

           end;

        end;

        insertofolioinventario := False;

        repeat

          ModuloBD.qSS_Query1.close;

          s := 'insert into folio_inventario (ID_DOCUMENTO,ID_MOV,ID_TIPO_REGISTRO,DESCRIPCION,FECHA) values ('
              + IntToStr(id_pedido) + ',' + IntToStr(0) + ',' + '88,'
              + QuotedStr('Nota de Pedido') + ','
              + QuotedStr(fechabd(lafechafiscal))
              + ')';

          ModuloBD.qSS_Query1.sql.Text := s;

          ModuloBD.qSS_Query1.ExecSQL;

          ModuloBD.qryexecute.close;
          ModuloBD.qryexecute.sql.Text := 'select ID_DOCUMENTO from folio_inventario where ID_DOCUMENTO=' + IntToStr(id_pedido);
          ModuloBD.qryexecute.open;

          if   ModuloBD.qryexecute.RecordCount > 0
          then insertofolioinventario := True;

        until insertofolioinventario;

        s := 'Insert into operador_transaccion (id_operador,numero_ip,login,id_tipo_registro,fecha,observacion,hora,turno) '
           + 'values ('
           + idoperadorlogin + ','
           + QuotedStr(GetLocalIP) + ','''
           + mainform.login + ''',2,'''
           + fecha + ''','
           + '''Se ingresa nota de pedido N°' + npedido.Text + ''','''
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

      if Estado.caption = 'Pendiente' then begin

        // ENVIO CORREO CON LA NUEVA NOTA DE PEDIDO
        NombreLog := ExtractFilePath(ParamStr(0)) + 'Backoffice' + DateTimeToStr(date) + '.txt';

        AssignFile(json, NombreLog);
           {$I-}
        append(json);
           {$I+}

        if   IOResult <> 0
        then Rewrite(json);

        Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));
        Writeln(json, 'Operador "' + mainform.login + '" Modifica nota de pedido N°' + npedido.Text);

        Application.Title := 'METHODO S.A.';

        if MessageDlg('CONFIRMAR NOTA PEDIDO' + #13#13 + ' ¿ESTA SEGURO?',
                       mtConfirmation, [mbYes, mbNo], 0) = mrNo
        then begin

          CloseFile(json);

          sprocesar.Enabled := True;

          Cancelar := True;

          ModuloBD.bd_sqlserver.RollbackTrans;

          exit;

        end;

        close;

        for i := 1 to detallenota.RowCount do begin

           articulo := detallenota.Cells[0, i].ToLower;
           cantidad := detallenota.Cells[2, i].ToLower;
           costo    := detallenota.Cells[4, i].ToLower;

           if (articulo <> '') and (cantidad <> '') then begin

              s := 'select id_nota_pedido from nota_pedido_detalle where id_articulo=' + articulo + ' and id_pedido=' + npedido.Text;

              ModuloBD.qSS_Query1.close;
              ModuloBD.qSS_Query1.sql.Clear;
              ModuloBD.qSS_Query1.sql.Add(s);
              ModuloBD.qSS_Query1.Open;

              if ModuloBD.qSS_Query1.RecordCount = 0 then begin

                 s := 'insert into nota_pedido_detalle (id_pedido, id_articulo, cantidad, cantidad_entregada, costo ) values ('
                    + npedido.Text + ','
                    + articulo + ','
                    + cantidad + ','
                    + cantidad + ','
                    + costo + ')';

                 ModuloBD.qSS_Query2.close;
                 ModuloBD.qSS_Query2.sql.Clear;
                 ModuloBD.qSS_Query2.sql.Add(s);

                 ModuloBD.qSS_Query2.ExecSQL;

              end
              else begin

                 s := 'update nota_pedido_detalle set cantidad_entregada = ' + cantidad
                    + ' where id_nota_pedido = ' + ModuloBD.qSS_Query1.FieldByName('id_nota_pedido').AsString;

                 ModuloBD.qSS_Query2.close;
                 ModuloBD.qSS_Query2.sql.Clear;
                 ModuloBD.qSS_Query2.sql.Add(s);

                 ModuloBD.qSS_Query2.ExecSQL;

              end;

           end;

        end;

        // aqui eliminar los articulos que ya no estan en la grilla. 06/08/2025

        if not(memBorra.IsEmpty) then begin

           memBorra.First;

           while not memBorra.Eof do begin

              s := 'delete from nota_pedido_detalle where id_articulo = ' + memBorraid_articulo.AsString
                 + ' and id_pedido = ' + npedido.Text;

              ModuloBD.qSS_Query1.Close;
              ModuloBD.qSS_Query1.SQL.Clear;
              ModuloBD.qSS_Query1.SQL.Add(s);
              ModuloBD.qSS_Query1.ExecSQL;

              memBorra.Next;

           end;

        end;

        // BY HSB FOLIO_INVENTARIO
        ModuloBD.qSS_Query1.close;

        s := 'update folio_inventario set ID_MOV=0 where ID_DOCUMENTO=' + npedido.Text + ' and id_tipo_registro=88';

        ModuloBD.qSS_Query1.sql.Text := s;
        ModuloBD.qSS_Query1.ExecSQL;

        s := 'Insert into operador_transaccion (id_operador,numero_ip,login,id_tipo_registro,fecha,observacion,hora,turno) '
           + 'values (' + idoperadorlogin
           + ',' + QuotedStr(GetLocalIP) + ','''
           + mainform.login + ''',2,'''
           + fecha + ''','
           + '''Se Modifica nota de pedido N°' + npedido.Text + ''','''
           + hora + ''',1)';

        ModuloBD.qSS_Query1.close;
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add(s);
        ModuloBD.qSS_Query1.ExecSQL;

        // BY HSB aca estaba el proceso api gastronomico

        // BY HSB no grababa datos de la cabecera al modificarlos.
        s := 'update nota_pedido set bodega_origen=' + QuotedStr(bodegao.KeyValue)
          + ', bodega_destino=' + QuotedStr(bodegad.KeyValue) + ',descripcion=' +
          QuotedStr(Trim(Edit1.Text)) + ',observacion=' +
          QuotedStr(Trim(Edit2.Text)) + ' where id_pedido=' + npedido.Text;

        // BY HSB
        LogNotaPed(s, 'Proceso: Edicion Nota_Pedido');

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

      if (autoriza_Nota = True) then begin

        squery := 'Insert into movart (descripcion, fecha, borigen, bdestino, tipo, id_comision, centralizado) values '
                 +'(''Transferencia N Pedido Nº' + npedido.Text + ' (Ext)'','''
                 + fechabd(lafechafiscal) + ''','''
                 + bodegao.Text + ''','''
                 + bodegad.Text + ''',2,'
                 + '''' + ID_COMISION_CENTRALIZADO + ''','
                 + '1)';

        LogNotaPed(squery, 'Proceso: Inserta MovArt');

        ModuloBD.qSS_Qrebaje.close;
        ModuloBD.qSS_Qrebaje.sql.Clear;
        ModuloBD.qSS_Qrebaje.sql.Add(squery);

        ModuloBD.qSS_Qrebaje.ExecSQL;

        s := 'SELECT SCOPE_IDENTITY() AS ultimo';
        ModuloBD.qSS_Query1.close;
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add(s);
        ModuloBD.qSS_Query1.open;

        id_mov := ModuloBD.qSS_Query1.FieldByName('ultimo').AsInteger;

        Extern := False;
        sbodega := 'select id_bodega,nombre from bodega where externa=1 and id_bodega=' + IntToStr(bodegad.KeyValue);

        ModuloBD.qSS_sql.close;
        ModuloBD.qSS_sql.sql.Clear;
        ModuloBD.qSS_sql.sql.Add(sbodega);
        ModuloBD.qSS_sql.open;

        if   not ModuloBD.qSS_sql.Eof
        then Extern := True
        else Extern := False;

        for i := 1 to detallenota.RowCount - 2 do begin

          if detallenota.Rows[i].strings[0] <> '' then begin

            // LLENO BODEGA DESTINO
            id_articulo := strtoint(detallenota.Rows[i].strings[0]);
            cant_articulo := StrToFloat(detallenota.Rows[i].strings[2]);
            stockant_destino := 0;
            stockant_origen := 0;

            // Actualización de Bodega - Antes estaba despues de DetMovArt, cambiado 18/05/2009
            sbodega := 'select * from Stock_bodega S, Bodega B'
                      +' where S.id_articulo=' + IntToStr(id_articulo)
                      +' and S.id_bodega=' + IntToStr(bodegao.KeyValue) + ''
                      +' And S.Id_Bodega=B.Id_Bodega';

            ModuloBD.qSS_sql.close;
            ModuloBD.qSS_sql.sql.Clear;
            ModuloBD.qSS_sql.sql.Add(sbodega);
            ModuloBD.qSS_sql.open;

            /// ////VALIDO REGISTRO BODEGA
            if   not ModuloBD.qSS_sql.Eof
            then stockant_origen := ModuloBD.qSS_sql.FieldByName('cantidad').AsFloat
            else
            begin

              sbodega := 'Insert into stock_bodega (id_bodega,id_articulo,cantidad,unid,nombre,stockini) values '
                       + '(' + IntToStr(bodegao.KeyValue) + ',' + IntToStr(id_articulo)
                       + ',''' + FloatToStr(cant_articulo) + ''',' + ''''
                       + detallenota.Rows[i].strings[3] + ''',' + ''''
                       + detallenota.Rows[i].strings[1] + ''',0)';

              ModuloBD.qSS_sql.close;
              ModuloBD.qSS_sql.sql.Clear;
              ModuloBD.qSS_sql.sql.Add(sbodega);

              ModuloBD.qSS_sql.ExecSQL;

            end;

            s := 'update Stock_bodega set subida_cloud=0, cantidad='
                +FloatToStr(stockant_origen - StrToFloat(detallenota.Rows[i].strings[2]))
                +' where id_articulo=' + IntToStr(id_articulo)
                +' and id_bodega=' + IntToStr(bodegao.KeyValue);
            ModuloBD.qSS_Qrebaje.close;
            ModuloBD.qSS_Qrebaje.sql.Clear;
            ModuloBD.qSS_Qrebaje.sql.Add(s);

            ModuloBD.qSS_Qrebaje.ExecSQL;

            s := 'select sum(st.cantidad) as cantidad, ar.precio as precio from stock_bodega st, '
                +'articulo ar where st.id_Articulo=' + IntToStr(id_articulo)
                +' and ar.ID_ARTICULO=st.ID_ARTICULO GROUP BY ar.precio';
            ModuloBD.qSS_Qrebaje.close;
            ModuloBD.qSS_Qrebaje.sql.Clear;
            ModuloBD.qSS_Qrebaje.sql.Add(s);
            ModuloBD.qSS_Qrebaje.open;

            Punitcompra := ModuloBD.qSS_Qrebaje.FieldByName('precio').AsFloat;
            enstock := ModuloBD.qSS_Qrebaje.FieldByName('cantidad').AsFloat + cant_articulo;

            // BY HSB esto no estaba por eso grababa 0 en costounit en version MYSQL tambien esta mal.
            CostoARt := FnCostoActualArt(id_articulo);

            // BY HSB
            ModuloBD.qSS_Q1.close;
            ModuloBD.qSS_Q1.sql.Text := 'select impuesto2 from articulo where id_articulo=' + IntToStr(id_articulo);
            ModuloBD.qSS_Q1.open;

            if (ModuloBD.qSS_Q1.FieldByName('impuesto2').AsFloat <> 0) and
               (ModuloBD.qSS_Q1.FieldByName('impuesto2').AsFloat <> NULL) then
            begin

              impx := 1 + (ModuloBD.qSS_Q1.FieldByName('impuesto2').AsFloat / 100);
              Punitcompra := CostoARt / impx;

            end;

            SetFormats;

            // BY HSB se actualiza costocpp en receta_ingrediente  y receta
            s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo=' + IntToStr(id_articulo);
            ModuloBD.qSS4.sql.Clear;
            ModuloBD.qSS4.sql.Add(s);
            ModuloBD.qSS4.open;

            ModuloBD.qSS4.First;

            while not ModuloBD.qSS4.Eof do begin

              s := 'select RECETAXINV from conversion_unid where id_articulo=' + IntToStr(id_articulo);
              ModuloBD.qSS2.sql.Clear;
              ModuloBD.qSS2.sql.Add(s);
              ModuloBD.qSS2.open;

              cantunid := ModuloBD.qSS4.FieldByName('cantidad').AsFloat /
                          ModuloBD.qSS2.FieldByName('RECETAXINV').AsFloat;

              costoactual := CostoARt * cantunid;

              ModuloBD.qryexecute.close;
              ModuloBD.qryexecute.sql.Text := 'update receta_ingrediente set costo=' + n2bd(costoactual)
                                             +' where id_articulo=' + IntToStr(id_articulo)
                                             +' and id_receta=' + IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
              ModuloBD.qryexecute.ExecSQL;

              s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta=' + IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
              ModuloBD.qSS2.sql.Clear;
              ModuloBD.qSS2.sql.Add(s);
              ModuloBD.qSS2.open;

              ModuloBD.qryexecute.close;
              ModuloBD.qryexecute.sql.Text := 'update receta set costoporcion=' + n2bd(ModuloBD.qSS2.FieldByName('elcostoporcion').AsFloat)
                                             +' where id_receta=' + IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
              ModuloBD.qryexecute.ExecSQL;

              ModuloBD.qSS4.Next;

            end;

            // BY HSB
            snfolio := npedido.Text;

            squery := 'insert into detMovArt (id_mov, id_tipo,nmov, id_articulo,PrecioUnit,cant,'
                    + 'enstock,id_bodega,id_bodOrigen, id_bodDestino,mov,saldo,debe,haber,total,'
                    + 'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino,id_comision,'
                    + 'centralizado) '
                    + ' values ('
                    + IntToStr(id_mov) + ','
                    + IntToStr(TRANSFERENCIA) + ','
                    + IntToStr(id_mov) + ','
                    + IntToStr(id_articulo) + ','
                    + FloatToStr(Punitcompra) + ','
                    + FloatToStr(cant_articulo) + ','
                    + FloatToStr(enstock) + ','
                    + IntToStr(bodegao.KeyValue) + ','
                    + IntToStr(bodegao.KeyValue) + ','
                    + IntToStr(bodegad.KeyValue) + ','
                    + '-1,'
                    + Format('%12.2f', [stockant_origen - StrToFloat(detallenota.Rows[i].strings[2])])
                    + ',' + '0,'
                    + FloatToStr(cant_articulo) + ','
                    + Format('%12.2f', [SaldoArt * CostoARt]) + ','
                    + Format('%12.2f', [CostoArtAnt]) + ','
                    + Format('%12.2f', [STockArtAnt]) + ','
                    + Format('%12.2f', [CostoARt]) + ',1,'''
                    + bodegao.Text
                    + ' [NP] [' + snfolio + ']' + ''','''
                    + bodegad.Text + ''','
                    + ''''+ID_COMISION_CENTRALIZADO+''','
                    + '1)';

            LogNotaPed(squery, 'Proceso: Inserta DetMovArt');

            ModuloBD.qSS_Qrebaje.close;
            ModuloBD.qSS_Qrebaje.sql.Clear;
            ModuloBD.qSS_Qrebaje.sql.Add(squery);

            ModuloBD.qSS_Qrebaje.ExecSQL;

            if Extern = False then begin

              sbodega := 'select * from Stock_bodega S,Bodega B'
                        +' where S.id_articulo=' + IntToStr(id_articulo)
                        +' and S.id_bodega=' + IntToStr(bodegad.KeyValue) + ''
                        +' And S.Id_Bodega=B.Id_Bodega';

              ModuloBD.qSS_sql.close;
              ModuloBD.qSS_sql.sql.Clear;
              ModuloBD.qSS_sql.sql.Add(sbodega);
              ModuloBD.qSS_sql.open;

              if   not ModuloBD.qSS_sql.Eof
              then stockant_destino := ModuloBD.qSS_sql.FieldByName('cantidad').AsFloat
              else begin

                sbodega := 'Insert into stock_bodega (id_bodega,id_articulo,cantidad,unid,nombre,stockini) values '
                         + '(' + IntToStr(bodegad.KeyValue) + ','
                         + IntToStr(id_articulo) + ','''
                         + FloatToStr(cant_articulo) + ''','
                         + '''' + detallenota.Rows[i].strings[3] + ''','
                         + '''' + detallenota.Rows[i].strings[1] + ''',0)';
                ModuloBD.qSS_sql.close;
                ModuloBD.qSS_sql.sql.Clear;
                ModuloBD.qSS_sql.sql.Add(sbodega);

                ModuloBD.qSS_sql.ExecSQL;

              end;

              s := 'update Stock_bodega set subida_cloud=0, cantidad='
                 + FloatToStr(stockant_destino
                 + StrToFloat(detallenota.Rows[i].strings[2]))
                 + ' where id_articulo=' + IntToStr(id_articulo)
                 + ' and id_bodega=' + IntToStr(bodegad.KeyValue);

              ModuloBD.qSS_Qrebaje.close;
              ModuloBD.qSS_Qrebaje.sql.Clear;
              ModuloBD.qSS_Qrebaje.sql.Add(s);

              ModuloBD.qSS_Qrebaje.ExecSQL;

              s := 'select sum(st.cantidad) as cantidad, ar.precio as precio from stock_bodega st,'
                 + 'articulo ar where st.id_Articulo=' + IntToStr(id_articulo)
                 + ' and ar.ID_ARTICULO=st.ID_ARTICULO group by ar.precio';

              ModuloBD.qSS_Qrebaje.close;
              ModuloBD.qSS_Qrebaje.sql.Clear;
              ModuloBD.qSS_Qrebaje.sql.Add(s);
              ModuloBD.qSS_Qrebaje.open;

              Punitcompra := ModuloBD.qSS_Qrebaje.FieldByName('precio').AsFloat;

              // BY HSB esto no estaba por eso grababa 0 en costounit en version MYSQL tambien esta mal.
              CostoARt := FnCostoActualArt(id_articulo);

              // BY HSB
              ModuloBD.qSS_Q1.close;
              ModuloBD.qSS_Q1.sql.Text := 'select impuesto2 from articulo where id_articulo=' + IntToStr(id_articulo);
              ModuloBD.qSS_Q1.open;

              if   (ModuloBD.qSS_Q1.FieldByName('impuesto2').AsFloat <> 0) and
                   (ModuloBD.qSS_Q1.FieldByName('impuesto2').AsFloat <> NULL)
              then begin

                 impx := 1 + (ModuloBD.qSS_Q1.FieldByName('impuesto2').AsFloat / 100);
                 Punitcompra := CostoARt / impx;

              end;

              // BY HSB 25/06/2021
              enstock := FnSaldoArt(id_articulo);

              // BY HSB se actualiza costocpp en receta_ingrediente  y receta
              s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo=' + IntToStr(id_articulo);

              ModuloBD.qSS4.sql.Clear;
              ModuloBD.qSS4.sql.Add(s);
              ModuloBD.qSS4.open;

              ModuloBD.qSS4.First;

              while not ModuloBD.qSS4.Eof do begin

                 s := 'select RECETAXINV from conversion_unid where id_articulo=' + IntToStr(id_articulo);
                 ModuloBD.qSS2.sql.Clear;
                 ModuloBD.qSS2.sql.Add(s);
                 ModuloBD.qSS2.open;

                 cantunid := ModuloBD.qSS4.FieldByName('cantidad').AsFloat / ModuloBD.qSS2.FieldByName('RECETAXINV').AsFloat;
                 costoactual := CostoARt * cantunid;

                 ModuloBD.qryexecute.close;
                 ModuloBD.qryexecute.sql.Text := 'update receta_ingrediente set costo=' + n2bd(costoactual)
                                                +' where id_articulo=' + IntToStr(id_articulo)
                                                +' and id_receta=' + IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
                ModuloBD.qryexecute.ExecSQL;

                s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta=' + IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
                ModuloBD.qSS2.sql.Clear;
                ModuloBD.qSS2.sql.Add(s);
                ModuloBD.qSS2.open;

                ModuloBD.qryexecute.close;
                ModuloBD.qryexecute.sql.Text := 'update receta set costoporcion=' + n2bd(ModuloBD.qSS2.FieldByName('elcostoporcion').AsFloat)
                                               +' where id_receta=' + IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
                ModuloBD.qryexecute.ExecSQL;

                ModuloBD.qSS4.Next;

              end;

              // BY HSB
              snfolio := npedido.Text;

              squery := 'insert into detMovArt (id_mov, id_tipo,nmov, id_articulo,PrecioUnit,cant,'
                      + 'enstock,id_bodega,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,'
                      + 'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino,'
                      + 'id_comision, centralizado) '
                      + ' values ('
                      + IntToStr(id_mov) + ','
                      + IntToStr(TRANSFERENCIA) + ','
                      + IntToStr(id_mov) + ','
                      + IntToStr(id_articulo) + ','
                      + FloatToStr(Punitcompra) + ','
                      + FloatToStr(cant_articulo) + ','
                      + FloatToStr(enstock) + ',' // enstock
                      + IntToStr(bodegad.KeyValue) + ','
                      + IntToStr(bodegad.KeyValue) + ','
                      + IntToStr(bodegao.KeyValue) + ','
                      + '1,'
                      + Format('%12.2f', [stockant_destino + StrToFloat(detallenota.Rows[i].strings[2])]) + ','
                      + FloatToStr(cant_articulo) + ',' // DEBE
                      + '0,' // HABER
                      + Format('%12.2f', [SaldoArt * CostoARt]) + ','
                      + Format('%12.2f', [CostoArtAnt]) + ','
                      + Format('%12.2f', [STockArtAnt]) + ','
                      + Format('%12.2f', [CostoARt]) + ',1,'''
                      + bodegao.Text + ' [NP] [' + snfolio + ']'
                      + ''',''' + bodegad.Text + ''','
                      + '''' + ID_COMISION_CENTRALIZADO + ''','
                      + '1)';

              LogNotaPed(squery, 'Proceso: Inserta DetMovArt');

              ModuloBD.qSS_Qrebaje.close;
              ModuloBD.qSS_Qrebaje.sql.Clear;
              ModuloBD.qSS_Qrebaje.sql.Add(squery);

              ModuloBD.qSS_Qrebaje.ExecSQL

            end;

          end;

        end;

        // BY HSB FOLIO_INVENTARIO
        ModuloBD.qSS_Query1.close;

        s := 'update folio_inventario set ID_MOV=' + IntToStr(id_mov) +
             ' where ID_DOCUMENTO=' + npedido.Text + ' and id_tipo_registro=88';

        ModuloBD.qSS_Query1.sql.Text := s;

        ModuloBD.qSS_Query1.ExecSQL;

        s := 'Insert into operador_transaccion (id_operador,numero_ip,login,id_tipo_registro,fecha,observacion,hora,turno) '
           + 'values ('
           + idoperadorlogin + ','
           + QuotedStr(GetLocalIP) + ','''
           + mainform.login + ''',2,'''
           + fecha + ''','
           + '''Se Autoriza nota de pedido N°' + npedido.Text + ''','''
           + hora
           + ''',1)';

        ModuloBD.qSS_Query1.close;
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add(s);

        ModuloBD.qSS_Query1.ExecSQL;

        if   IntToStr(id_mov) = ''
        then id_mov := 0;

        if id_operadorau = '' then begin

           id_operadorau := '0';
           op_au := '0';

        end
        else op_au := '1';

        s := 'update nota_pedido set estado=' + op_au
           + ',hora_autorizacion=''' + TimeToStr(time) + ''',fecha_aceptacion=''' + DateToStr(lafechafiscal)
           + ''',' + 'op_autoriza=' + id_operadorau + ',id_mov=' + IntToStr(id_mov) + ' where id_pedido=' + npedido.Text;

        // BY HSB
        LogNotaPed(s, 'Proceso: Edicion Nota_Pedido');

        ModuloBD.qSS_Query1.close;
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add(s);

        ModuloBD.qSS_Query1.ExecSQL;


        if op_au = '1' then begin

           s := 'update nota_pedido set id_comision='''+ID_COMISION_CENTRALIZADO+''', centralizado=1 '
               +'where id_pedido='+npedido.Text;

           ModuloBD.qSS_Query1.close;
           ModuloBD.qSS_Query1.sql.Clear;
           ModuloBD.qSS_Query1.sql.Add(s);

           ModuloBD.qSS_Query1.ExecSQL;

           s := 'update nota_pedido_detalle set id_comision='''+ID_COMISION_CENTRALIZADO+''', centralizado=1 '
               +'where id_pedido='+npedido.Text;

           ModuloBD.qSS_Query1.close;
           ModuloBD.qSS_Query1.sql.Clear;
           ModuloBD.qSS_Query1.sql.Add(s);

           ModuloBD.qSS_Query1.ExecSQL;

        end;

      end;


      // aqui ejecuta la query de ebtrada 04/08/2025
      {
      FrmNotaPedidoBodega.qSS_NP.close;
      FrmNotaPedidoBodega.qSS_NP.sql.Text;
      FrmNotaPedidoBodega.qSS_NP.open;
      }

      close;

      if id_operadorau = '' then begin

         id_operadorau := '0';
         op_au := '0';

      end
      else op_au := '1';

      s := 'update nota_pedido set estado=' + op_au
         + ',hora_autorizacion=''' + TimeToStr(time) + ''',fecha_aceptacion='''
         + fechabd(lafechafiscal) + ''','
         + 'op_autoriza=' + id_operadorau
         + ',id_mov=' + IntToStr(id_mov)
         + ' where id_pedido=' + npedido.Text;

      LogNotaPed(s, 'Proceso: Edicion Nota_Pedido');

      ModuloBD.qSS_Query1.close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s);

      ModuloBD.qSS_Query1.ExecSQL;

      if op_au = '1' then begin

         s := 'update nota_pedido set id_comision='''+ID_COMISION_CENTRALIZADO+''', centralizado=1 '
             +'where id_pedido='+npedido.Text;

         ModuloBD.qSS_Query1.close;
         ModuloBD.qSS_Query1.sql.Clear;
         ModuloBD.qSS_Query1.sql.Add(s);

         ModuloBD.qSS_Query1.ExecSQL;

         s := 'update nota_pedido_detalle set id_comision='''+ID_COMISION_CENTRALIZADO+''', centralizado=1 '
             +'where id_pedido='+npedido.Text;

         ModuloBD.qSS_Query1.close;
         ModuloBD.qSS_Query1.sql.Clear;
         ModuloBD.qSS_Query1.sql.Add(s);

         ModuloBD.qSS_Query1.ExecSQL;

      end;

      ModuloBD.bd_sqlserver.CommitTrans;

      if AUT <> '' then begin

        Imprimir(npedido.Text);

        GeneroAdjunto(npedido.Text);

        autoriza_Nota := False;

        sprocesar.Enabled := True;

        close;

      end;

      if   Expor_Excel.Checked = True
      then ExportaExcel(npedido.Text);

      {
      FrmNotaPedidoBodega.qSS_NP.close;
      FrmNotaPedidoBodega.qSS_NP.open;
      }

      ModalResult := mrOk;

   except

      if ModuloBD.bd_sqlserver.InTransaction then begin

         ShowMessage('ADVERTENCIA: No se logro insertar la informaciòn en la base de datos.'
                     +chr(13)
                     +'Por favor, intente nuevamente.');

         ModuloBD.bd_sqlserver.RollbackTrans;

      end;

   end;

   sprocesar.Enabled := True;

end;

function TFrmSolicituPedido.verificostock(idart, idbodega,
  canti: string): Boolean;
begin

  Result := False;

  ModuloBD.qSS4.close;

  ModuloBD.qSS4.sql.Text := 'select cantidad from stock_bodega where id_bodega=' + idbodega
                          + ' and id_articulo=' + QuotedStr(idart)
                          + ' and cantidad >=' + canti + ' and cantidad<>0';
  ModuloBD.qSS4.open;

  if ModuloBD.qSS4.RecordCount > 0 then
    Result := True;
end;

Procedure TFrmSolicituPedido.Enviarmensaje();
var
  par, asunto, s, listadocorreo, sincorreo, qautoriza, fecha_mail, notifica,
    scorreo: string;
  html: String;
  npedido_nro: Integer;

begin

  fecha_mail := formatdatetime('dd-mm-yyyy', now);

  npedido_nro := strtoint(npedido.Text) - 1;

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
  Query3.close;
  Query3.sql.Clear;
  Query3.sql.Add(s);
  Query3.open;

  notifica := Query3.FieldByName('email').AsString;

  s := 'Select nombre from operador where id_operador=' + id_operadorau;
  Query3.close;
  Query3.sql.Clear;
  Query3.sql.Add(s);
  Query3.open;
  qautoriza := Query3.FieldByName('nombre').AsString;

  s := ' select pp.id_privilegio as privilegio,pf.ID_PERFIL as perfil from perfil_privilegio pp, perfil pf'
    + ' where pf.DESCRIPCION=''Autoriza Nota Pedido Interna'' and pp.id_perfil=pf.id_perfil '
    + ' or pp.ID_PRIVILEGIO=241 and pp.id_perfil=pf.id_perfil ';
  Query3.close;
  Query3.sql.Clear;
  Query3.sql.Add(s);
  Query3.open;

  while not Query3.Eof do
  begin

    s := 'select email,nombre from operador where id_perfil=' +
      Query3.FieldByName('perfil').AsString;
    Query4.close;
    Query4.sql.Clear;
    Query4.sql.Add(s);
    Query4.open;

    while not Query4.Eof do
    begin
      if Query4.FieldByName('email').AsString = '' then
      begin
        sincorreo := sincorreo + ' ' + Query4.FieldByName('nombre').AsString;
      end
      else
      begin
        listadocorreo := listadocorreo + ';' + Query4.FieldByName
          ('email').AsString;
      end;
      Query4.Next;
    end;
    Query3.Next;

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
    // Smtp.Username := 'servicios@methodo.cl';
    // Smtp.Password := 'Pass0203';
    // Smtp.Host := 'webmail.methodo.cl';
    // Smtp.Port := 25;
  end
  else
  begin
    scorreo :=
      'select servidor,puerto,usuario,password,seguridad from conf_correo';
    Query5.close;
    Query5.sql.Clear;
    Query5.sql.Add(scorreo);
    Query5.open;

    Smtp.Username := Query5.FieldByName('usuario').AsString;
    Smtp.Password := Query5.FieldByName('password').AsString;

    if Query5.FieldByName('servidor').AsString <> '' then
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
      Smtp.Host := Query5.FieldByName('servidor').AsString;
      Smtp.Port := strtoint(Query5.FieldByName('puerto').AsString);
    end;

    Mensaje.FromList.EMailAddresses := Query5.FieldByName('usuario').AsString;
    Mensaje.CCList.EMailAddresses := listadocorreo;

    if FrmSolicituPedido.Estado.caption = 'Pendiente' then
    begin
      Mensaje.Body.Text := 'Estimado(a).' + Chr(13) + '' + Chr(13) +
        'Junto con saludar, se adjunta solicitud de pedido' + ' Modificada por '
        + nombre_operador + ', ' + 'para la bodega ' + bodegad.Text + ' ' +
        'desde ' + bodegao.Text + ', el dia ' + fecha_mail +
        ' con el Numero Pedido ' + IntToStr(npedido_nro + 1) + '. ' + '' +
        Chr(13) + '' + Chr(13) + 'En caso de problemas, ' + Chr(13) + '' +
        Chr(13) + 'por favor comuniquese con ' + 'SOPORTE.' + Chr(13) + ' ' +
        Chr(13) + 'Atentamente,METHODO S.A.';
      // mensaje.Body.Add(html);
      Mensaje.Subject := 'Se modifica Nota Pedido N°' +
        IntToStr(npedido_nro + 1);
      Mensaje.ReplyTo.EMailAddresses := 'servicios@methodo.cl';
      Mensaje.Recipients.EMailAddresses := notifica;
    end;

    if (FrmSolicituPedido.Estado.caption = 'Nueva') or
      (Estado.caption = 'Produccion') then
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

    if FrmSolicituPedido.Estado.caption = 'Autorizada' then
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

    if Query5.FieldByName('seguridad').AsInteger = 1 then
    begin

      IdSSLIOHandlerSocketOpenSSL.Host :=
        Query5.FieldByName('servidor').AsString;
      IdSSLIOHandlerSocketOpenSSL.Port := Query5.FieldByName('puerto')
        .AsInteger;
      IdSSLIOHandlerSocketOpenSSL.SSLOptions.Method := sslvTLSv1_2;
      IdSSLIOHandlerSocketOpenSSL.SSLOptions.SSLVersions := [sslvTLSv1_2];
      Mensaje.ContentType := 'multipart/alternative';
    end;
    if Query5.FieldByName('seguridad').AsInteger = 2 then
    BEGIN
      IdSSLIOHandlerSocketOpenSSL.Host :=
        Query5.FieldByName('servidor').AsString;
      IdSSLIOHandlerSocketOpenSSL.Port := Query5.FieldByName('puerto')
        .AsInteger;
      IdSSLIOHandlerSocketOpenSSL.SSLOptions.Method := sslvTLSv1_2;
      IdSSLIOHandlerSocketOpenSSL.SSLOptions.SSLVersions := [sslvTLSv1_2];
      Mensaje.ContentType := 'multipart/alternative';
      Mensaje.CharSet := 'UTF-8';
      Smtp.UseTLS := utUseExplicitTLS;

    END;

    if Query5.FieldByName('seguridad').AsInteger = 3 then
    begin
      IdSSLIOHandlerSocketOpenSSL.Host :=
        Query5.FieldByName('servidor').AsString;
      IdSSLIOHandlerSocketOpenSSL.Port := Query5.FieldByName('puerto')
        .AsInteger;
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

  if Query5.FieldByName('servidor').AsString <> '' then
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

procedure TFrmSolicituPedido.epatronChange(Sender: TObject);
var
  i: Integer;
  bodega, sscosto: String;
begin
  if epatron.Text <> '' then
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
    QArticulos.DisableControls;
    QArticulos.Active := False;
    QArticulos.sql.Text :=
      'select ar.id_articulo as id,ar.nombre as nombre,sb.cantidad as cantidad,'
      + 'un.nombre as unidad,ar.precio as costo from articulo ar, unidad un, conversion_unid cu, stock_bodega sb '
      + 'where ar.activo=1 and ar.id_articulo=cu.ID_ARTICULO and cu.ID_UNID_INVENTARIO=un.ID_UNIDAD '
      + '' + bodega +
      '  and sb.ID_ARTICULO=ar.ID_ARTICULO and ar.nombre like ''' +
      epatron.Text + '%'' ';
    QArticulos.open;
    QArticulos.EnableControls;
    i := 1;
  end;
end;

end.
