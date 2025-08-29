unit UFrmTransferencias;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  System.Variants, StdCtrls, DBCtrls, decgral, Grids, Buttons, ComCtrls, Db,
  DBGrids, Printers, IdHTTP, IdSSLOpenSSL, StrUtils, Vcl.OleServer, ExcelXP, Data.Win.ADODB,
  Excel2000, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin,
  dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, Vcl.Menus, cxButtons;

type
  TFrmTransferencias = class(TForm)
    BodegaOrigen: TComboBox;
    BodegaDestino: TComboBox;
    sgrid: TStringGrid;
    sgriddest: TStringGrid;
    Label1: TLabel;
    Label2: TLabel;
    Aceptar: TcxButton;
    Cancelar: TcxButton;
    Elimina: TcxButton;
    IDTransferencia: TEdit;
    Label3: TLabel;
    Descripcion: TEdit;
    fecha: TDateTimePicker;
    Label4: TLabel;
    Label5: TLabel;
    BitBtn1: TcxButton;
    DDetalle: TDataSource;
    Imprimir: TcxButton;
    Button2: TcxButton;
    DBDetalle: TDBGrid;
    Busca: TEdit;
    Label6: TLabel;
    CHAceptada: TCheckBox;
    cbguia: TCheckBox;
    txt_id_mov: TEdit;
    Label7: TLabel;
    GridTmp: TStringGrid;
    GB_mermas: TGroupBox;
    Cb_merma: TDBLookupComboBox;
    Label8: TLabel;
    Txt_comentario: TEdit;
    DS_merma: TDataSource;
    grpCodigoBarra: TGroupBox;
    lblCodigo: TLabel;
    txtCodigo: TEdit;
    btnEnter: TcxButton;
    chkActivarCodigoBarra: TCheckBox;
    Txt_FolioGuia: TEdit;
    Txt_IdDoctoElectronico: TEdit;
    Excel: TExcelApplication;
    Guardar: TSaveDialog;
    exp_excel: TCheckBox;
    PorNombre: TRadioButton;
    PorCodigo: TRadioButton;
    qSS_QRazonMerma: TADOQuery;
    qSS_QDetalle: TADOQuery;
    qSS_QBusca: TADOQuery;
    qSS_QBuscaID_BODEGA: TIntegerField;
    qSS_QBuscaID_ARTICULO: TIntegerField;
    qSS_QBuscacantidad: TBCDField;
    qSS_QBuscaUNID: TWideStringField;
    qSS_QBuscaNOMBRE: TWideStringField;
    qSS_QBuscaSECUENCIA: TIntegerField;
    qSS_QBuscaID_SUBRECETA: TIntegerField;
    qSS_QBuscastockini: TBCDField;
    qSS_QBuscacostoini: TBCDField;
    qSS_QBuscaSUBIDA_CLOUD: TIntegerField;
    qSS_QBuscaSMIN: TFloatField;
    qSS_QBuscaSMAX: TFloatField;
    qSS_QBuscaSQUIEBRE: TFloatField;
    qSS_QBuscaID_ARTICULO_1: TAutoIncField;
    qSS_QBuscaNOMBRE_1: TWideStringField;
    qSS_QBuscaprecio: TBCDField;
    qSS_QBuscaSINICIAL: TFloatField;
    qSS_QBuscaSMIN_1: TFloatField;
    qSS_QBuscaSMAX_1: TFloatField;
    qSS_QBuscaID_BODEGA_1: TIntegerField;
    qSS_QBuscaID_GRUPO: TIntegerField;
    qSS_QBuscaDESCRIPCION: TWideStringField;
    qSS_QBuscaSFINAL: TFloatField;
    qSS_QBuscaPERIODO: TIntegerField;
    qSS_QBuscaMARCA: TIntegerField;
    qSS_QBuscaIMPUESTO1: TFloatField;
    qSS_QBuscaIMPUESTO2: TFloatField;
    qSS_QBuscaactivo: TIntegerField;
    qSS_QBuscaULTPRECIO: TFloatField;
    qSS_QBuscaID_RECETA: TIntegerField;
    qSS_QBuscacostoini_1: TBCDField;
    qSS_QBuscacostoini_anterior: TBCDField;
    qSS_QBuscaid_artpadre: TIntegerField;
    qSS_QBuscaCODIGO_BARRA_UCOMPRA: TWideStringField;
    qSS_QBuscaCODIGO_BARRA_UINVENTARIO: TWideStringField;
    qSS_QBuscaDIAS_REFRIGERADO: TIntegerField;
    qSS_QBuscaDIAS_DESCONGELACION: TIntegerField;
    qSS_QBuscaDIAS_CONGELACION: TIntegerField;
    qSS_QBuscaDIAS_SECO: TIntegerField;
    qSS_QBuscacodigo_softland: TWideStringField;
    qSS_QBuscaflete: TBCDField;
    qSS_QBuscaTRANSFORMADO: TIntegerField;
    qSS_QBuscareduce_imp: TIntegerField;
    qSS_QBuscaSUBIDA_CLOUD_1: TIntegerField;
    qSS_QBuscaELIMINADO: TIntegerField;
    qSS_QBuscaDIAS_VENCIMIENTO: TIntegerField;
    qSS_QBuscaID_UNIDAD: TIntegerField;
    qSS_QBuscaNOMBRE_2: TWideStringField;
    qSS_QBuscaABREV: TWideStringField;
    qSS_QBuscaSUBIDA_CLOUD_2: TIntegerField;
    qSS_QBuscaELIMINADO_1: TIntegerField;
    qSS_QBuscaID_CONVERSION: TIntegerField;
    qSS_QBuscaID_ARTICULO_2: TIntegerField;
    qSS_QBuscaID_UNID_COMPRA: TIntegerField;
    qSS_QBuscaID_UNID_INVENTARIO: TIntegerField;
    qSS_QBuscaID_UNID_RECETA: TIntegerField;
    qSS_QBuscaINVXCOMPRA: TFloatField;
    qSS_QBuscaRECETAXINV: TFloatField;
    qSS_QBuscaprecio_1: TBCDField;
    qSS_QBuscaSUBIDA_CLOUD_3: TIntegerField;
    qSS_QBuscaINVXUTILIZABLE: TFloatField;
    qSS_QRazonMermaID_MERMA: TAutoIncField;
    qSS_QRazonMermaTIPO: TWideStringField;
    qSS_QRazonMermaDESCRIPCION: TWideStringField;
    qSS_QRazonMermaACTIVO: TIntegerField;
    qSS_QRazonMermaCOMENTARIO: TIntegerField;
    qSS_QDetalleid_articulo: TIntegerField;
    qSS_QDetallecantidad: TFloatField;
    qSS_QDetalleUNID: TWideStringField;
    qSS_QDetallenombre: TWideStringField;
    qSS_QDetalleaceptada: TIntegerField;
    CXGrillaDBTableView1: TcxGridDBTableView;
    CXGrillaLevel1: TcxGridLevel;
    CXGrilla: TcxGrid;
    CXGrillaDBTableView1id_articulo: TcxGridDBColumn;
    CXGrillaDBTableView1cantidad: TcxGridDBColumn;
    CXGrillaDBTableView1UNID: TcxGridDBColumn;
    CXGrillaDBTableView1nombre: TcxGridDBColumn;
    CXGrillaDBTableView1aceptada: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BodegaOrigenChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure sgridDblClick(Sender: TObject);
    procedure sgridSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure CancelarClick(Sender: TObject);
    procedure sgriddestSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure EliminaClick(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
    procedure BodegaDestinoChange(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure ImprimirClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure IDTransferenciaExit(Sender: TObject);
    procedure BuscaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure BuscaChange(Sender: TObject);
    function ActuaArt(Cod: Integer; Nombre: String): real;
    function Transferencia_Temporal(cod_articulo: string): real;
    procedure BodegaDestinoClick(Sender: TObject);
    procedure BodegaOrigenClick(Sender: TObject);
    procedure RecalculoGrilla;
    Function RevisoSiAlcanzaStock(Grid: TStringGrid): Boolean;
    procedure Cb_mermaClick(Sender: TObject);
    Procedure LimpiaGrilla;
    procedure chkActivarCodigoBarraClick(Sender: TObject);
    procedure btnEnterClick(Sender: TObject);
    procedure ImprimeDoctoElectronico(id_mesa, TipoDoctoElectronico: string;
      Folio, Vuelta: Integer);
    procedure PorCodigoClick(Sender: TObject);
    procedure PorNombreClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    gid_mov, Indice: Integer;
    modo: string;
    function LogTransfer(squery, detalle: string): Boolean;

    { Public declarations }
  end;

var
  NameLocal1, NameLocal2: string;

type
  Producto = record
    Id: Integer;
    Nombre: string;
    Cantidad: real;
  end;

  Arreglo = Array [1 .. 1000] of Producto;

Const
  // TIPO DE IMPRESORA
  TMT88II = 1;
  TMU200D = 2;
  IBM4610 = 3;
  PTRSTD = 4;
  SAMSUMG = 5;
  SAMSUNG = 6;
  SRP270 = 7;
  SRP270C = 8;
  SRP270C2 = 9;
  SAMSUNG_ESP = 10;
  EPSON_SRP = 12;

var
  FrmTransferencias: TFrmTransferencias;
  Cantidad: real;
  borigen, bdestino, Grow, GrowDest, rowdescount: Integer;
  fila: TstringList;
  A: Arreglo;
  s: string;
  PrintType, Printidx, PrintHeight: Integer;

function ExisteCodTransfer: Boolean;

implementation

uses DmBD, UFrmMTransferencias, UFrmRptTrans, UFrmSetCliente, Main, UFrmAyuda, UFrmAcepta, UFrmBolElectronica, shared;

{$R *.DFM}

Function ExportaExcel(npedido: String; idtra: string): Boolean;
var
  s, s1: String;
  fila: Integer;
  Hoja: _WorkSheet;
  color: OleVariant;
  FileExterno: string;
  total: real;
begin
  FormatSettings.DateSeparator := '-';
  FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

  FrmTransferencias.Guardar.InitialDir := ExtractFilePath(ParamStr(0));
  FrmTransferencias.Guardar.FileName := 'Transferencia N° ' + idtra + ' N° Mov '
    + npedido + '.xlsx';

  if FrmTransferencias.Guardar.Execute then
    FileExterno := FrmTransferencias.Guardar.FileName;

  if FileExterno <> '' then
  begin

    s1 := 'select tra.id_transferencia as id,tra.fecha as fecha,bo.nombre as origen,bo2.nombre as destino, tra.id_mov as id_mov'
      + ',tra.descripcion as descr,tra.COMENTARIO as comentario from transferencia tra,bodega bo, bodega bo2 '
      + 'where bo.id_bodega=tra.ID_BORIGEN and bo2.ID_BODEGA=tra.ID_BDESTINO and tra.id_mov='
      + npedido;

    ModuloBD.qSS_QExcel.Close;
    ModuloBD.qSS_QExcel.SQL.Clear;
    ModuloBD.qSS_QExcel.SQL.Add(s1);
    ModuloBD.qSS_QExcel.Open;

    FrmTransferencias.Excel.Connect;
    FrmTransferencias.Excel.Workbooks.Add(NULL, 0);

    Hoja := FrmTransferencias.Excel.Worksheets.Item[1] as _WorkSheet;
    Hoja.Name := 'Tranferencias_' + idtra;

    // Generar el encabezado del archivo excel y determino propiedades gráficas
    Hoja.Cells.Item[1, 4] := 'Transferencia N° ' + idtra;
    Hoja.Range['C1', 'E1'].MergeCells := True;
    Hoja.Range['C1', 'E1'].Font.Size := 15;
    Hoja.Range['C1', 'E1'].Font.Bold := True;
    Hoja.Range['C1', 'E1'].Font.color := clBlack;

    Hoja.Cells.Item[2, 1] := 'Fecha Ingreso : ' + FormatDateTime('dd-mm-yyyy',
      ModuloBD.qSS_QExcel.FieldByName('fecha').AsDateTime);
    Hoja.Range['A2', 'B2'].MergeCells := True;
    Hoja.Range['A2', 'B2'].Font.Bold := True;
    Hoja.Range['A2', 'B2'].Font.color := clBlack;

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

    Hoja.Cells.Item[5, 1] := 'Id Movimiento: ' + npedido;
    Hoja.Range['A5', 'B5'].MergeCells := True;
    Hoja.Range['A5', 'B5'].Font.Bold := True;
    Hoja.Range['A5', 'B5'].Font.color := clBlack;

    Hoja.Cells.Item[6, 1] := 'Descripción : ' + ModuloBD.qSS_QExcel.FieldByName
      ('descr').AsString;
    Hoja.Range['A6', 'F6'].MergeCells := True;
    Hoja.Range['A6', 'F6'].Font.Bold := True;
    Hoja.Range['A6', 'F6'].Font.color := clBlack;

    Hoja.Cells.Item[7, 1] := 'Observación: ' + ModuloBD.qSS_QExcel.FieldByName
      ('comentario').AsString;
    Hoja.Range['A7', 'F7'].MergeCells := True;
    Hoja.Range['A7', 'F7'].Font.Bold := True;
    Hoja.Range['A7', 'F7'].Font.color := clBlack;

    Hoja.Cells.Item[8, 1] := 'Folio Nro: ' + idtra; //obtenernrofolio(20,strtoint(idtra));;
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

    s1 := 'select  distinct  a.id_articulo, m.id_mov,m.fecha,u.nombre unid, dm.cant , a.nombre, '
      + 'dm.borigen,dm.bdestino,dm.costounit from detmovart dm, movart m , articulo a, conversion_unid c,unidad u '
      + 'where c.id_articulo=a.id_articulo and c.id_unid_inventario=u.id_unidad and dm.id_articulo=a.id_articulo '
      + 'and dm.id_mov=m.id_mov and m.id_mov=' + npedido;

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
        ('unid').AsString;
      Hoja.Range['D' + inttostr(fila), 'D' + inttostr(fila)
        ].Interior.color := color;
      Hoja.Range['D' + inttostr(fila), 'D' + inttostr(fila)].HorizontalAlignment
        := xlRight;
      Hoja.Cells.Item[fila, 5] := ModuloBD.qSS_QExcel.FieldByName
        ('Costounit').AsString;
      Hoja.Range['E' + inttostr(fila), 'E' + inttostr(fila)
        ].Interior.color := color;
      Hoja.Range['E' + inttostr(fila), 'E' + inttostr(fila)].HorizontalAlignment
        := xlRight;
      Hoja.Cells.Item[fila, 6] :=
        FloatToStr(ModuloBD.qSS_QExcel.FieldByName('Costounit').AsFloat *
        ModuloBD.qSS_QExcel.FieldByName('cant').AsFloat);
      total := total + ModuloBD.qSS_QExcel.FieldByName('Costounit').AsFloat *
        ModuloBD.qSS_QExcel.FieldByName('cant').AsFloat;
      fila := fila + 1;
      ModuloBD.qSS_QExcel.Next;
    end;
    fila := fila + 1;
    Hoja.Cells.Item[fila, 5] := 'Total';
    Hoja.Cells.Item[fila, 5].Font.Bold := True;
    Hoja.Cells.Item[fila, 5].Font.Size := 13;
    Hoja.Range['E' + inttostr(fila), 'E' + inttostr(fila)].HorizontalAlignment
      := xlRight;
    Hoja.Cells.Item[fila, 6] := FloatToStr(total);
    Hoja.Cells.Item[fila, 6].Font.Bold := True;
    Hoja.Cells.Item[fila, 6].Font.Size := 13;

    // BY HSB imprime comentario
    fila := fila + 2;

    { if FrmTransferencias.Txt_comentario.text <> '' then
      Hoja.Cells.Item[fila, 1] := 'Comentario: ' +
      FrmTransferencias.Txt_comentario.text;
    }
    Hoja.Range['F' + inttostr(fila), 'F' + inttostr(fila)].HorizontalAlignment
      := xlRight;
    FrmTransferencias.Excel.ActiveWorkbook.SaveAs(FileExterno, EmptyParam,
      EmptyParam, EmptyParam, EmptyParam, EmptyParam, xlNoChange, EmptyParam,
      EmptyParam, EmptyParam, EmptyParam, 0);
    FrmTransferencias.Excel.Quit;
    FrmTransferencias.Excel.Disconnect;
  end;
end;

function CenterString(aStr: String; Len: Integer): String;
var
  posStr: Integer;
begin
  if Length(aStr) > Len then
    Result := Copy(aStr, 1, Len)
  else
  begin
    posStr := (Len - Length(aStr)) div 2;
    Result := Format('%*s', [Len, aStr + Format('%-*s', [posStr, ''])]);
  end;
end;

function DevuelveEntero(Numero: string): string;
var
  i: Integer;
  Entero: string;
begin
  Entero := '';
  for i := 1 to Length(Numero) do
    if Numero[i] = '.' then
      Break
    else
      Entero := Entero + Numero[i];

  DevuelveEntero := Entero;
end;

function DevuelveDosDecimales(Numero: string): string;
var
  i: Integer;
  Entero, Decimal: string;
begin
  Entero := '';
  for i := 1 to Length(Numero) do
    if Numero[i] = '.' then
      Break
    else
      Entero := Entero + Numero[i];

  Decimal := Copy(Numero, i + 1, Length(Numero) - i);
  Decimal := Decimal + '000';
  Decimal := Copy(Decimal, 1, 2);

  DevuelveDosDecimales := Decimal;
end;

procedure ImprimeHeadGuia(Folio: Integer; id_mesa: string);
var
  s: string;
  RutLocal, NombreLocal, DireccionLocal, ComunaLocal, CiudadLocal,
    IdLocalSII: string;
  tmp_sizeFE: Integer;
  tmp_fontFE: string;
  RUTCliente, NombreCliente, DireccionCliente, ComunaCliente, CiudadCliente,
    ActividadCliente: string;
  NombreSucursal, GiroLocal, OficinaSII, DiaFiscal: string;
  CasaMatriz, CalleCasaMatriz, CiudadCasaMatriz: string;
  ComunaCasaMatriz: string;
  Giro1, Giro2, Giro3: string;
  Cliente1, Cliente2: string;
  Direccion1, Direccion2: string;
begin
  s := 'select rut,nombre,direccion,comuna,ciudad,iva,id_local_sii,actividad_economica,'
    + 'rut_docto_electronico,dv_docto_electronico,nombre_docto_electronico,' +
    'giro_docto_electronico,oficina_sii_docto_electronico,diafiscal,' +
    'casa_matriz_dte,calle_casa_matriz_dte,comuna_casa_matriz_dte,ciudad_casa_matriz_dte '
    + 'from conf_sistema';
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  RutLocal := ModuloBD.qSS3.FieldByName('rut').AsString;
  NombreLocal := ModuloBD.qSS3.FieldByName('nombre_docto_electronico').AsString;
  DireccionLocal := ModuloBD.qSS3.FieldByName('direccion').AsString;
  ComunaLocal := ModuloBD.qSS3.FieldByName('comuna').AsString;
  CiudadLocal := ModuloBD.qSS3.FieldByName('ciudad').AsString;
  IdLocalSII := ModuloBD.qSS3.FieldByName('id_local_sii').AsString;
  NombreSucursal := ModuloBD.qSS3.FieldByName('nombre').AsString;
  GiroLocal := ModuloBD.qSS3.FieldByName('giro_docto_electronico').AsString;
  OficinaSII := ModuloBD.qSS3.FieldByName
    ('oficina_sii_docto_electronico').AsString;
  DiaFiscal := ModuloBD.qSS3.FieldByName('diafiscal').AsString;
  CasaMatriz := ModuloBD.qSS3.FieldByName('casa_matriz_dte').AsString;
  CalleCasaMatriz := ModuloBD.qSS3.FieldByName('calle_casa_matriz_dte')
    .AsString;
  CiudadCasaMatriz := ModuloBD.qSS3.FieldByName
    ('ciudad_casa_matriz_dte').AsString;
  ComunaCasaMatriz := ModuloBD.qSS3.FieldByName
    ('comuna_casa_matriz_dte').AsString;

  Printer.Canvas.Font.Size := 10;
  Printer.Canvas.Font.style := [fsBold];
  Printer.Canvas.Font.Name := 'FontH1x1';

  Printer.Canvas.Pen.style := psSolid;
  Printer.Canvas.Pen.Width := 3;
  Printer.Canvas.Rectangle(0, 0, 500, 150);

  Printer.Canvas.TextOut(1, 20,
    CenterString('GUIA DE DESPACHO ELECTRONICA', 34));
  Printer.Canvas.TextOut(1, 50, CenterString('R.U.T.: ' + RutLocal, 50));
  Printer.Canvas.TextOut(1, 80, CenterString('Nº ' + inttostr(Folio), 60));

  Printidx := Printidx + 12;

  Printer.Canvas.Font.Size := 10;
  Printer.Canvas.Font.style := [];
  Printer.Canvas.Font.Name := 'FontB1x1';

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    CenterString(OficinaSII, 60));
  Printidx := Printidx + 6;

  // Permite aumentar tamaño de nombre local
  Printer.Canvas.Font.Size := 12;
  Printer.Canvas.Font.style := [fsBold];
  Printer.Canvas.Font.Name := 'Calibri';
  // -----------------------------------

  // Printer.canvas.font.name:=Printer.fonts[1]; {Agrando el Nombre del Local}
  if Length(NombreLocal) > 40 then
  begin
    NameLocal1 := Copy(NombreLocal, 1, 40);
    NameLocal2 := Copy(NombreLocal, 41, 40);
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, NameLocal1);
    Printidx := Printidx + 4;
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, NameLocal2);
    Printidx := Printidx + 4;
  end
  else
  begin
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, NombreLocal);
    Printidx := Printidx + 4;
  end;

  Printer.Canvas.Font.Size := 10;
  Printer.Canvas.Font.style := [];
  Printer.Canvas.Font.Name := 'FontB1x1';

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    'Casa Matriz:' + CasaMatriz);
  Printidx := Printidx + 6;

  Direccion1 := CalleCasaMatriz + ', ' + ComunaCasaMatriz;
  if Length(Direccion1) > 40 then
  begin
    Direccion1 := Copy(CalleCasaMatriz + ', ' + ComunaCasaMatriz, 1, 40);
    Direccion2 := Copy(CalleCasaMatriz + ', ' + ComunaCasaMatriz, 41, 40);
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, Direccion1);
    Printidx := Printidx + 6;
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, Direccion2);
    Printidx := Printidx + 6;
  end
  else
  begin
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, CalleCasaMatriz + ', ' +
      ComunaCasaMatriz);
    Printidx := Printidx + 6;
  end;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight, CiudadCasaMatriz);
  Printidx := Printidx + 6;

  if Length(GiroLocal) > 35 then
  begin
    Giro1 := Copy(GiroLocal, 1, 35);
    Giro2 := Copy(GiroLocal, 36, 35);
    Giro3 := Copy(GiroLocal, 71, 35);
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, 'Giro: ' + Giro1);
    Printidx := Printidx + 6;
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, Giro2);
    Printidx := Printidx + 6;
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, Giro3);
    Printidx := Printidx + 6;
  end
  else
  begin
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, 'Giro: ' + GiroLocal);
    Printidx := Printidx + 6;
  end;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    'Sucursal:' + NombreSucursal);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight, DireccionLocal);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight, ComunaLocal);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight, CiudadLocal);
  Printidx := Printidx + 8;

  s := 'select m.id_cliente, c.rut,c.dv,c.nombre,c.direccion,c.comuna,c.ciudad,c.actividad '
    + 'from mesa m, clientes c where m.id_mesa=' + id_mesa +
    ' and c.id_cliente=m.id_cliente';
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  RUTCliente := ModuloBD.qSS3.FieldByName('rut').AsString + '-' +
    ModuloBD.qSS3.FieldByName('dv').AsString;
  NombreCliente := ModuloBD.qSS3.FieldByName('nombre').AsString;
  DireccionCliente := ModuloBD.qSS3.FieldByName('direccion').AsString;
  ComunaCliente := ModuloBD.qSS3.FieldByName('comuna').AsString;
  CiudadCliente := ModuloBD.qSS3.FieldByName('ciudad').AsString;
  ActividadCliente := ModuloBD.qSS3.FieldByName('actividad').AsString;

  if Length(NombreCliente) > 30 then
  begin
    Cliente1 := Copy(NombreCliente, 1, 30);
    Cliente2 := Copy(NombreCliente, 31, Length(NombreCliente) - 30);
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, 'Sr(es)   :' + Cliente1);
    Printidx := Printidx + 6;
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, Cliente2);
    Printidx := Printidx + 6;
  end
  else
  begin
    Printer.Canvas.TextOut(1, Printidx * PrintHeight,
      'Sr(es)   :' + NombreCliente);
    Printidx := Printidx + 6;
  end;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight, 'R.U.T.   :' + RUTCliente);
  Printidx := Printidx + 6;

  if Length(ActividadCliente) > 35 then
  begin
    Giro1 := Copy(ActividadCliente, 1, 35);
    Giro2 := Copy(ActividadCliente, 36, 35);
    Giro3 := Copy(ActividadCliente, 71, 35);
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, 'Giro     : ' + Giro1);
    Printidx := Printidx + 6;
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, Giro2);
    Printidx := Printidx + 6;
    Printer.Canvas.TextOut(1, Printidx * PrintHeight, Giro3);
    Printidx := Printidx + 6;
  end
  else
  begin
    Printer.Canvas.TextOut(1, Printidx * PrintHeight,
      'Giro     : ' + ActividadCliente);
    Printidx := Printidx + 6;
  end;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    'Dirección:' + DireccionCliente);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    'Comuna   :' + ComunaCliente);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    'Ciudad   :' + CiudadCliente);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight, 'Fecha    :' + DiaFiscal);
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    'Hora     :' + TimeToStr(time));
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    'Indicador de Traslado: Traslados Internos');
  Printidx := Printidx + 6;

  // Printer.Canvas.TextOut(1,PrintIdx*PrintHeight,'________________________________________');
  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    '___________________________________________________');
  Printidx := Printidx + 6;
end;

procedure ImprimeCuerpoGuia(id_mesa: string; TipoImpresora, NumVuelta: Integer);
var
  s: string;
  FactorIva, PrecioNeto, PrecioBruto, TotalIva, TotalNeto: real;
  SumaCantidades: real;
  vfmtstr, vfmtdsc, vfmtstotal, vfmCstr: string;
  Prod_Entra, Prod_Sale: string;
  DiferenciaMenuChino, TotalBoleta, SumaDif, SubTotalBoleta: real;
  tmp_size: Integer;
  tmp_font: string;
  Cantidad, Precio, Consumo, Descto, ValorPagado, Vuelto: real;
  Descripcion, CaptionDescto, vfmtsbt, vfmttotal, vfmtstr3: String;
  vfmtstr1, vfmtstr2, vfmCstr1, vfmCstr2, desc: string;
  HayExentos: Boolean;
  Palabras, UnidadMedida: string;
  TotalGuia: real;
begin
  Case TipoImpresora of
    TMT88II:
      begin
      end;
    TMU200D:
      begin
      end;
    PTRSTD:
      begin
      end;
    SAMSUMG:
      begin
      end;
    SAMSUNG:
      begin
      end;
    SRP270:
      begin
        PrintHeight := 12;
        Printer.Canvas.Font.Name := 'FontA1x1';
        vfmtstr := '%3.2f %-23.23s%10m';
        vfmCstr := '%-5s %-24s %-10s';
        vfmtsbt := '%-40s%10m';
        vfmttotal := '%-15s%10m';
        vfmtstr1 := '           %3.2f   x%15m';
        vfmtstr2 := '%-28s %15m';
        vfmtstr3 := '%-20s %3.2f x%9.2f %15m';
        vfmCstr1 := '           %-10s %-10s';
        vfmCstr2 := '%-30s %-10s';
      end;
    SRP270C2:
      begin
      end;
    SAMSUNG_ESP:
      begin
      end;
    EPSON_SRP:
      begin
      end;
  else
    begin
      PrintHeight := TipoImpresora;
      Printer.Canvas.Font.Name := Printer.fonts[0];
      vfmtstr := '%3.2f %-23.23s%10m';
      vfmCstr := '%-5s %-24s %-10s';
      vfmtsbt := '%-23.23s%10m';
      vfmttotal := '%-23.23s%10m';
    end;
  end;

  FactorIva := (gIVA / 100) + 1;

  s := 'select id_producto,preciounit,cantidad,descripcion from venta_docto_electronico where id_mesa='
    + id_mesa + ' and vuelta=' + inttostr(NumVuelta);
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  HayExentos := False;
  TotalBoleta := 0;
  TotalIva := 0;
  TotalNeto := 0;
  SumaCantidades := 0;

  Printer.Canvas.Font.Size := 10;
  Printer.Canvas.Font.style := [];
  Printer.Canvas.Font.Name := 'FontB1x1';

  while NOT(ModuloBD.qSS3.Eof) do
  begin
    s := 'select c.id_unid_inventario, u.abrev from conversion_unid c, unidad u where c.id_articulo = '
      + ModuloBD.qSS3.FieldByName('id_producto').AsString +
      ' and c.id_unid_inventario=u.id_unidad';
    PQueryADO(ModuloBD.qSS2, s, 'o', '');
    UnidadMedida := ModuloBD.qSS2.FieldByName('abrev').AsString;

    Cantidad := ModuloBD.qSS3.FieldByName('cantidad').AsFloat;
    PrecioNeto := ModuloBD.qSS3.FieldByName('preciounit').AsFloat / FactorIva;
    Descripcion := ModuloBD.qSS3.FieldByName('descripcion').AsString;

    SumaCantidades := Cantidad + SumaCantidades;
    desc := Copy(Descripcion, 1, 17);
    if PrecioNeto > 0 then
    begin
      Printer.Canvas.TextOut(1, Printidx * PrintHeight,
        Format(vfmtstr3, [desc, Cantidad, PrecioNeto,
        (PrecioNeto * Cantidad)]));
    end;

    Printidx := Printidx + 1;
    ModuloBD.qSS3.Next;
  end;

  Printer.Canvas.Font.Size := 10;
  Printer.Canvas.Font.style := [];
  Printer.Canvas.Font.Name := 'FontB1x1';

  // Printer.Canvas.TextOut(1,PrintIdx*PrintHeight,'________________________________________');
  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    '___________________________________________________');
  Printidx := Printidx + 8;

  s := 'select sum(preciounit * cantidad) as total  from venta_docto_electronico where id_mesa='
    + id_mesa + ' and vuelta=' + inttostr(NumVuelta);
  PQueryADO(ModuloBD.qSS3, s, 'o', '');
  TotalNeto := RoundN(ModuloBD.qSS3.FieldByName('total').AsFloat);
  TotalGuia := RoundN(TotalNeto * FactorIva);
  TotalIva := TotalGuia - TotalNeto;

  Printer.Canvas.Font.Size := 11;
  Printer.Canvas.Font.Name := 'FontB1x1';

  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    Format(vfmtsbt, ['NETO', TotalNeto]));
  Printidx := Printidx + 6;

  { Imprime IVA }
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    Format(vfmtsbt, ['IVA ' + FloatToStr(gIVA) + '%', TotalIva]));
  Printidx := Printidx + 6;

  Printer.Canvas.Font.Size := 11;
  Printer.Canvas.Font.Name := 'FontB2x1';
  TotalBoleta := TotalBoleta;

  { Imprime Total }
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    Format(vfmttotal, ['TOTAL', TotalGuia]));

  Printer.Canvas.Font.Size := 9;
  Printer.Canvas.Font.Name := 'FontB1x1';
  Printer.Canvas.Font.style := [];

  Printidx := Printidx + 8;

  Palabras := MontoPalabras(TotalGuia);
  if Length(Palabras) > 35 then
  begin
    Printer.Canvas.TextOut(0, Printidx * PrintHeight,
      'Son: ' + Copy(Palabras, 1, 35));
    Printidx := Printidx + 6;
    Printer.Canvas.TextOut(0, Printidx * PrintHeight,
      Copy(Palabras, 36, Length(Palabras)));
  end
  else
  begin
    Printer.Canvas.TextOut(0, Printidx * PrintHeight, 'Son: ' + Palabras);
  end;
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    'CANT. PRODUCTOS:' + FloatToStr(SumaCantidades));
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    'OPERADOR       :' + MainForm.login);
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    'NUMERO CUENTA  :' + id_mesa);
  Printidx := Printidx + 6;
end;

Procedure TFrmTransferencias.ImprimeDoctoElectronico(id_mesa,
  TipoDoctoElectronico: string; Folio, Vuelta: Integer);
var
  s: string;
  PtrCuenta: Integer;
  vfmtstr, vfmtdsc, vfmtstotal, gnombre, vfmtstrSinPrecio, vfmCstr: string;
  Prod_Entra, Prod_Sale, LineaPrintCambio, vfmtstrCambio: string;
  DiferenciaMenuChino, TotalBoleta, SumaDif, SubTotalBoleta, TotalExentos: real;
  tmp_size: Integer;
  tmp_font, vfmtpago, vfmCstr1, vfmCstr2, vfmCstr3, vfmtstr1, vfmtstr2: string;
  Cantidad, Precio, Consumo, Descto, ValorPagado, Vuelto: real;
  Descripcion, CaptionDescto, vfmtsbt, vfmttotal: String;
  IdFamilia: string;
  HayExentos: Boolean;

  { .....CONTROLA IMPRESORA PREDETERMINADA............. }
  ADevice, ADriver, APort: array [0 .. 255] of char;
  DevMode: THandle;
  PtrDevMode: PDevMode;
  PaperWidth, PaperLength, PaperSize: Integer;
  { .................................................... }
begin
  FormatSettings.CurrencyString := '$';
  FormatSettings.THOUSANDSEPARATOR := '.';
  FormatSettings.CurrencyFormat := 2;
  FormatSettings.CurrencyDecimals := 0;
  FormatSettings.NegCurrFormat := 12;

  Printidx := 0;
  PrintHeight := 10;

  PtrCuenta := LocalPrintIdx('FACTURACION');

  if (PtrCuenta <> -100) then
    Printer.printerindex := PtrCuenta;

  { Impresora Predeterminada }
  PaperWidth := 90000;
  PaperLength := 90000;
  PaperSize := 90000;

  Printer.GetPrinter(ADevice, ADriver, APort, DevMode);
  if DevMode <> 0 then
  begin
    PtrDevMode := GlobalLock(DevMode);
    with PtrDevMode^ do
    begin
      strcopy(dmDevicename, ADevice);
      dmFields := dmFields or DM_PAPERWIDTH or DM_PAPERLENGTH or DM_PAPERSIZE;
      dmPaperWidth := PaperWidth;
      dmPaperLength := PaperLength;
      dmPaperSize := PaperSize;
    end;
    GlobalUnlock(DevMode);
    Printer.printerindex := PtrCuenta;
  end;
  { Fin Impresora Predeterminada }

  s := 'select tipo from Impresora where UPPER(nombre)=''FACTURACION''';
  PQueryADO(ModuloBD.qSS, s, 'o', '');
  PrintType := ModuloBD.qSS.FieldByName('Tipo').asInteger;

  Case PrintType of
    TMT88II:
      begin
        vfmtstr := '%3.2f %-23.23s%12m';
        vfmtdsc := '     %-23.23s%12m';
        vfmtstotal := '     %-23.23s%12m';
        vfmtstrCambio := '%3.2f %-23.23s';
        vfmtstrSinPrecio := '%3.2f %-23.23s';
      end;
    TMU200D:
      begin
        PrintHeight := 10;
        vfmtstr := '%3.2f %-13.13s%12m';
        vfmtdsc := '     %-13.13s%12m';
        vfmtstotal := '     %-13.13s%12m';
        vfmtstrCambio := '%3.2f %-13.13s';
        vfmtstrSinPrecio := '%3.2f %-13.13s';
      end;
    PTRSTD:
      begin
        PrintHeight := 20;
        vfmtstr := '%3.2f %-13.13s%12m';
        vfmtdsc := '     %-13.13s%12m';
        vfmtstotal := '     %-13.13s%12m';
        vfmtstrCambio := '%3.2f %-13.13s';
        vfmtstrSinPrecio := '%3.2f %-13.13s';
      end;
    SAMSUMG:
      begin
        PrintHeight := 20;
        Printer.Canvas.Font.Name := '13.3 cpi';
        vfmtstr := '%3.2f %-13.13s%12m';
        vfmtdsc := '     %-13.13s%12m';
        vfmtstotal := '     %-13.13s%12m';
        vfmtstrCambio := '%3.2f %-13.13s';
        vfmtstrSinPrecio := '%3.2f %-13.13s';
      end;
    SAMSUNG:
      begin
        Printer.Canvas.Font.Name := 'FontA1x1';
        vfmtstr := '%3.2f %-28s%7m';
        vfmtdsc := '     %-28s%7m';
        vfmtstotal := '     %-7.7s%7m';
        vfmtstrCambio := '%3.2f %-28s';
        vfmtstrSinPrecio := '%3.2f %-28s';
      end;
    SRP270:
      begin
        PrintHeight := 12;
        Printer.Canvas.Font.Name := 'FontA1x1';
        vfmtstr := '%3.2f %-23.23s%10m';
        vfmtstr1 := '           %3.2f   x%10m';
        vfmtstr2 := '%-28s %10m';
        vfmCstr := '%-5s %-24s %-10s';
        vfmCstr1 := '           %-10s %-10s';
        vfmCstr2 := '%-30s %-10s';
        vfmCstr3 := '%-18s %-9s %-9s %-10s';
        vfmtpago := '%-29s%-10m';
        vfmtstrCambio := '%3.2f %-23.23s';
        vfmtstrSinPrecio := '%3.2f %-23.23s';
        vfmtsbt := '%-15s%10m';
        vfmttotal := '%-15s%10m';
      end;
    SRP270C2:
      begin
        Printer.Canvas.Font.Name := 'FontA1x1';
        vfmtstr := '%3.2f %-16.13s%10m';
        vfmtdsc := '     %-16.13s%10m';
        vfmCstr3 := '%-30s %-10s %-10s %-10s';
        vfmtstotal := '     %-16.13s%10m';
        vfmtstrCambio := '%3.2f %-16.13s';
        vfmtstrSinPrecio := '%3.2f %-16.13s';
      end;
    SAMSUNG_ESP:
      begin
        Printer.Canvas.Font.Name := 'FontA1x1';
        vfmtstr := '%3.2f %-21s%7m'; // estaba en 21
        vfmtdsc := '     %-21s%7m'; // estaba en 21
        vfmtstotal := '     %-7.7s%7m';
        vfmtstrCambio := '%3.2f %-21s';
        vfmtstrSinPrecio := '%3.2f %-21s';
      end;
    EPSON_SRP:
      begin
        PrintHeight := 10;
        vfmtstr := '%3.2f %-13.13s%12m';
        vfmtdsc := '     %-13.13s%12m';
        vfmtstotal := '     %-13.13s%12m';
        vfmtstrCambio := '%3.2f %-13.13s';
        vfmtstrSinPrecio := '%3.2f %13.13s';
      end;
  else
    begin
      PrintHeight := PrintType;
      vfmtstr := '%3.2f %-23.23s%10m';
      vfmtdsc := '     %-23.23s%10m';
      vfmtstotal := '     %-23.23s%10m';
      vfmtstrCambio := '%3.2f %-23.23s';
      vfmtstrSinPrecio := '%3.2f %-23.23s';
    end;
  end;
  Printer.BeginDoc;
  Printidx := Printidx + 1;

  ImprimeHeadGuia(Folio, id_mesa);

  Printer.Canvas.Font.Size := 10;
  Printer.Canvas.Font.style := [];
  Printer.Canvas.Font.Name := 'FontB1x1';

  // Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Format(vfmCstr1,[]));
  // PrintIdx:=PrintIdx+6;
  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    Format(vfmCstr3, ['Descripción', 'Cant.', 'Precio Unit.', 'Sub Total']));
  Printidx := Printidx + 6;
  // Printer.Canvas.TextOut(1,PrintIdx*PrintHeight,'________________________________________');
  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    '___________________________________________________');
  Printidx := Printidx + 8;

  ImprimeCuerpoGuia(id_mesa, PrintType, Vuelta);
  // ImprimeFormaPagoDoctoElectronico(id_mesa,PrintType);

  Printer.Canvas.Font.Name := 'FontA1x1';

  Printidx := Printidx + 10;
  MARGEN_TOP := Printidx * PrintHeight;

  if FACTURADOR_ELECTRONICO = 1 then
    FrmBolElectronica.Button1.Click;

  if FACTURADOR_ELECTRONICO = 2 then
    FrmAcepta.btn_imprime.Click;

  Printer.Canvas.Font.Name := 'FontA1x1';

  Printer.Canvas.Font.style := [];
  Printer.Canvas.Font.Size := 10;
  Printer.Canvas.Font.Name := 'FontB1x1';

  Printidx := Printidx + 20;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    '                TIMBRE ELECTRONICO SII         ');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight, '                 ' +
    RESOLUCION_SII);
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    '             Verifique documento www.sii.cl     ');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    '                GRACIAS POR SU COMPRA!!!!       ');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    '                     www.methodo.cl       ');
  Printer.EndDoc;

  { Imprimo la segunda hoja, para que la firme el comprador }

  Printidx := 0;
  Printer.BeginDoc;
  Printidx := Printidx + 1;
  ImprimeHeadGuia(Folio, id_mesa);

  Printer.Canvas.Font.style := [];
  Printer.Canvas.Font.Size := 10;
  Printer.Canvas.Font.Name := 'FontB1x1';

  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    Format(vfmCstr3, ['Descripción', 'Cant.', 'Precio Unit.', 'Sub Total']));
  Printidx := Printidx + 6;

  // Printer.Canvas.TextOut(1,PrintIdx*PrintHeight,'________________________________________');
  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    '___________________________________________________');
  Printidx := Printidx + 8;

  ImprimeCuerpoGuia(id_mesa, PrintType, Vuelta);
  // ImprimeFormaPagoDoctoElectronico(id_mesa,PrintType);

  Printer.Canvas.Font.style := [];
  Printer.Canvas.Font.Size := 10;
  Printer.Canvas.Font.Name := 'FontB1x1';

  Printidx := Printidx + 1;
  // Printer.Canvas.TextOut(1, PrintIdx*PrintHeight,'________________________________________');
  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    '___________________________________________________');
  Printidx := Printidx + 6;

  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    'Nombre:____________________________________________');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    'R.U.T.:_________________ Firma:____________________');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    'Fecha :_________________ Recinto:__________________');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    '___________________________________________________');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    'El acuse de recibo que se declara en acto,  ');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    'de acuerdo a lo dispuesto en la letra  ');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    ' b) del Art.4 y la letra c) del Art.5 de la ley 19.983,');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    ' acredita que la entrega de mercaderias o servicio(s) ');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    'prestado(s) ha(n) sido recibido(s).     ');
  Printidx := Printidx + 6;
  // Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'prestado(s) ha(n) sido recibido(s).     ');
  // PrintIdx:=PrintIdx+6;
  Printer.Canvas.TextOut(1, Printidx * PrintHeight,
    '______________________________________________________');
  Printidx := Printidx + 8;

  Printer.Canvas.Font.Name := 'FontA1x1';

  MARGEN_TOP := Printidx * PrintHeight;

  if FACTURADOR_ELECTRONICO = 1 then
    FrmBolElectronica.Button1.Click;

  if FACTURADOR_ELECTRONICO = 2 then
    FrmAcepta.btn_imprime.Click;

  Printer.Canvas.Font.Name := 'FontA1x1';

  Printer.Canvas.Font.style := [];
  Printer.Canvas.Font.Size := 10;
  Printer.Canvas.Font.Name := 'FontB1x1';

  Printidx := Printidx + 20;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    '                 TIMBRE ELECTRONICO SII         ');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight, '                  ' +
    RESOLUCION_SII);
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    '             Verifique documento www.sii.cl     ');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    '                        CEDIBLE');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    '                GRACIAS POR SU COMPRA!!!!       ');
  Printidx := Printidx + 6;
  Printer.Canvas.TextOut(0, Printidx * PrintHeight,
    '                     www.methodo.cl       ');

  Printer.EndDoc;

end;

procedure TFrmTransferencias.FormCreate(Sender: TObject);
begin

  PorNombre.Checked := True;
  PorCodigo.Checked := False;

  LlenarCombo(BodegaOrigen, 'Bodega where externa=0 and id_bodega>0 and merma <>1', 'nombre');
  LlenarCombo(BodegaDestino, 'Bodega where id_bodega>0', 'nombre');

  qSS_QDetalle.Close;
  qSS_QDetalle.Open;


end;

procedure TFrmTransferencias.FormShow(Sender: TObject);
begin

  if   not qSS_QRazonMerma.Active
  then qSS_QRazonMerma.Active := True;

end;

procedure TFrmTransferencias.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFrmTransferencias.BodegaOrigenChange(Sender: TObject);
var
  fila: TstringList;
  i: Integer;
begin
  for i := 1 to Indice do
    A[i].Nombre := '';
  Busca.text := '';
  for i := 1 to sgriddest.rowcount - 1 do
    sgriddest.rows[i] := sgriddest.rows[sgriddest.rowcount];
  sgriddest.rowcount := 2;

  for i := 1 to sgrid.rowcount do
    sgrid.rows[i] := sgrid.rows[sgrid.rowcount];

  i := 1;
  sgrid.rowcount := 2;
  fila := TstringList.Create;
  with fila do
  begin
    Add('Código');
    Add('Nombre');
    Add('Cant');
    Add('Unidad');
  end;
  sgrid.rows[0] := fila;
  fila.free;
  with ModuloBD.qSS_QueryRec do
  begin
    SQL.Clear;
    SQL.Add('select id_bodega from Bodega where nombre=''' +
      BodegaOrigen.text + '''');
    Open;
    borigen := FieldByName('id_bodega').asInteger;
    SQL.Clear;
    SQL.Add('select * from Stock_Bodega b,articulo a,unidad u, conversion_unid c where b.Id_Bodega='
      + inttostr(borigen) +
      ' and b.id_articulo=a.id_articulo and a.activo=1 and c.id_articulo=a.id_articulo '
      + 'and c.id_unid_inventario=u.id_unidad and a.activo=1 order by a.nombre');
    Open;
    first;
    while not Eof do
    begin
      if (i > 1) then
        sgrid.rowcount := sgrid.rowcount + 1;
      fila := TstringList.Create;
      with fila do
      begin
        Add(FieldByName('id_articulo').AsString);
        Add(FieldByName('Nombre_1').AsString);
        Add(Format('%12.2f', [FieldByName('cantidad').AsFloat]));
        Add(FieldByName('Abrev').AsString);
      end;
      sgrid.rows[i] := fila;
      fila.free;
      i := i + 1;
      Next;
    end;
    Close;
  end;
end;

procedure TFrmTransferencias.FormActivate(Sender: TObject);
var

  fila: TstringList;
  i: Integer;

begin

   PorNombre.Checked := True;
   PorCodigo.Checked := False;

   if FrmMTransferencias.modo = 'Nuevo' then begin

      Indice := 1;

      for i := 1 to 1000
      do  A[i].Nombre := '';

      s := 'select codigo,valor,activo from parametro where codigo=248';

      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.SQL.Clear;
      ModuloBD.qSS_Query1.SQL.Add(s);
      ModuloBD.qSS_Query1.Open;

      if ModuloBD.qSS_Query1.FieldByName('valor').asInteger = 1 then begin

         s := 'select diafiscal from conf_sistema ';

         ModuloBD.qSS_Query1.Close;
         ModuloBD.qSS_Query1.SQL.Clear;
         ModuloBD.qSS_Query1.SQL.Add(s);
         ModuloBD.qSS_Query1.Open;

         fecha.date := ModuloBD.qSS_Query1.FieldByName('diafiscal').AsDateTime;

      end
      else fecha.date := date;

      fila := TstringList.Create;

      with fila do begin

        Add('Código');
        Add('Nombre');
        Add('Cant');
        Add('Unidad');

      end;

      sgrid.rows[0] := fila;
      fila := TstringList.Create;

      with fila do begin

        Add('Código');
        Add('Nombre');
        Add('Cant');
        Add('Utilizable');
        Add('Unidad');

      end;

      sgriddest.rows[0] := fila;

      fila.free;

      rowdescount := 1;
      GrowDest    := 1;
      Grow        := 1;

   end;

   if FrmMTransferencias.modo = 'Nuevo' then begin

      sgrid.Visible := True;
      sgriddest.Visible := True;

      DBDetalle.Visible := False;
      CXGrilla.Visible  := False;

      fecha.Enabled   := True;
      BitBtn1.Visible := True;
      Elimina.Visible := True;
      Aceptar.Enabled := True;

      Cancelar.Caption := '&Cancelar';

      BodegaOrigen.Enabled    := True;
      BodegaDestino.Enabled   := True;
      IDTransferencia.Enabled := True;
      Descripcion.Enabled     := True;
      GB_mermas.Visible       := True;
      CHAceptada.Visible      := False;

   end;

   if FrmMTransferencias.modo = 'Editar' then begin

      if FrmMTransferencias.Contador = 0 then begin

        FrmMTransferencias.Contador := FrmMTransferencias.Contador + 1;

        BodegaOrigen.ItemIndex  := BodegaOrigen.Items.IndexOf(FrmMTransferencias.qSS_Qtransnombre.AsString);
        BodegaDestino.ItemIndex := BodegaDestino.Items.IndexOf(FrmMTransferencias.qSS_Qtransnombre_1.AsString);
        IDTransferencia.text    := FrmMTransferencias.qSS_Qtransid_transferencia.AsString;

        Imprimir.Visible := True;

        txt_id_mov.text               := FrmMTransferencias.qSS_Qtransid_mov.AsString;
        chkActivarCodigoBarra.Visible := False;
        grpCodigoBarra.Visible        := False;

        FrmTransferencias.qSS_QDetalle.Close;

        FrmTransferencias.qSS_QDetalle.SQL.Clear;

        FrmTransferencias.qSS_QDetalle.SQL.Add('select d.id_articulo, d.cantidad, d.UNID, a.nombre, t.aceptada '
                                              +'from detalle_transferencia d, transferencia t , articulo a '
                                              +'where t.id_transferencia='+FrmMTransferencias.qSS_Qtransid_transferencia.AsString
                                              +' and t.id_transferencia=d.id_transferencia '
                                              +'and d.id_articulo=a.id_articulo');

        FrmTransferencias.qSS_QDetalle.Open;
        {
        if   (qSS_QDetalle.FieldByName('Aceptada').asInteger = 1)
        then CHAceptada.Checked := True
        else CHAceptada.Checked := False;

        CHAceptada.Visible := True;
        }
        Descripcion.text   := FrmMTransferencias.qSS_Qtransdescripcion.AsString;
        sgrid.Visible      := False;
        sgriddest.Visible  := False;
        GB_mermas.Visible  := False;

        CXGrilla.Visible   := True;

        fecha.date := StrToDate(FrmMTransferencias.qSS_Qtransfecha.AsString);

        fecha.Enabled   := False;
        BitBtn1.Visible := False;
        Elimina.Visible := False;

        Cancelar.Caption        := '&Salir';
        BodegaOrigen.Enabled    := False;
        BodegaDestino.Enabled   := False;
        IDTransferencia.Enabled := False;
        Descripcion.Enabled     := False;

        Imprimir.Top            := 377;
        CHAceptada.Top          := 380;
        cbguia.Top              := 380;
        exp_excel.Top           := 400;

      end;

   end;

   if FrmMTransferencias.modo = 'Nuevo' then begin

      BodegaOrigen.ItemIndex := 0;
      Imprimir.Visible := False;

      if   BodegaDestino.Items.Count > 1
      then BodegaDestino.ItemIndex := 1;

      for i := 1 to sgriddest.rowcount - 1
      do  sgriddest.rows[i] := sgriddest.rows[sgriddest.rowcount];

      sgriddest.rowcount := 2;

      for i := 1 to sgrid.rowcount
      do  sgrid.rows[i] := sgrid.rows[sgrid.rowcount];

      i := 1;

      sgrid.rowcount := 2;

      fila := TstringList.Create;

      with fila do begin

        Add('Código');
        Add('Nombre');
        Add('Cant');
        Add('Unidad');

      end;

      sgrid.rows[0] := fila;

      fila.free;

      with ModuloBD.qSS_QueryRec do begin

         SQL.Clear;
         SQL.Add('select id_bodega from Bodega where nombre=''' + BodegaOrigen.text + '''');
         Open;

         borigen := FieldByName('id_bodega').asInteger;

         SQL.Clear;
         SQL.Add('select * from Stock_Bodega b,articulo a,unidad u, conversion_unid c where b.Id_Bodega='+inttostr(borigen)
                +' and b.id_articulo=a.id_articulo and c.id_articulo=a.id_articulo and a.activo=1 and c.id_unid_inventario=u.id_unidad order by a.nombre');
         Open;

         first;

         while not Eof do begin

            if   i > 1
            then sgrid.rowcount := sgrid.rowcount + 1;

            fila := TstringList.Create;

            with fila do begin

               Add(FieldByName('id_articulo').AsString);
               Add(FieldByName('Nombre_1').AsString);
               Add(Format('%12.3f', [FieldByName('cantidad').AsFloat]));
               Add(FieldByName('Abrev').AsString);

            end;

            sgrid.rows[i] := fila;
            fila.free;
            i := i + 1;

            Next;

         end;

         Close;

      end;

   end;

   s := 'select id_bodega, merma from Bodega where nombre=''' + BodegaDestino.text + '''';
   PQueryADO(ModuloBD.qSS, s, 'o', 'transferencia selec bodega');

   bdestino := ModuloBD.qSS.FieldByName('id_bodega').asInteger;

   if ModuloBD.qSS.FieldByName('merma').asInteger = 1 then begin

      qSS_QRazonMerma.Active := True;
      Cb_merma.Enabled := True;

   end;

end;

procedure TFrmTransferencias.sgridDblClick(Sender: TObject);
var
  Code: Integer;
  Cantidad, Canti: real;
  UtilizaInv, squery, resp, unidad, uni_receta: string;
  Cantidad_bodega, Utilizable, CUtilizable: real;
begin
  Application.Title := 'Aviso';
  if StrToFloat(sgrid.rows[Grow].strings[2]) <= 0 then
  begin
    ShowMessage('No cuenta con stock suficiente para poder Tranferir');
    Exit;
  end;

  /// Muestro cantidad Utilizable por bodega al momento de transferir
  UtilizaInv := '';
  if USA_DESPERDICIO then
  begin
    squery := 'select cu.INVXUTILIZABLE as usa,u.ABREV as unid,u2.abrev as unidad '
      + 'from conversion_unid cu,unidad u, unidad u2 ' +
      'where cu.ID_UNID_INVENTARIO=u.ID_UNIDAD ' +
      'and cu.ID_UNID_RECETA=u2.ID_UNIDAD ' + 'and cu.id_articulo=' +
      sgrid.rows[Grow].strings[0];
    PQueryADO(ModuloBD.qSS3, squery, 'o', 'Transferencia: buscando prox guia');
    Utilizable := StrToFloat(ModuloBD.qSS3.FieldByName('usa').AsString);
    unidad := ModuloBD.qSS3.FieldByName('unid').AsString;
    uni_receta := ModuloBD.qSS3.FieldByName('unidad').AsString;
    Cantidad_bodega := StrToFloat(sgrid.rows[Grow].strings[2]);
    CUtilizable := Cantidad_bodega * Utilizable;
    UtilizaInv := 'Cantidad Utilizable : ' + FloatToStr(Utilizable) + ' Por ' +
      unidad + Chr(13) + Chr(13) + 'Utilizable en Bodega : ' +
      FloatToStr(CUtilizable) + ' ' + uni_receta + Chr(13) + Chr(13);
  end;
  /// Fin Utilizable

  resp := InputBox(uppercase(sgrid.rows[Grow].strings[1]),
    UtilizaInv + 'Cuantos(as) ' + uppercase(sgrid.rows[Grow].strings[3]) +
    ' desea transferir de ' + trim(sgrid.rows[Grow].strings[2]) + ' ?', '');
  if resp = '' then
    Exit;
  Val(resp, Cantidad, Code);

  if Cantidad = 0 then
  begin
    ShowMessage('La cantidad a transferir debe ser mayor CERO');
    Exit;
  end;

  if (Code <> 0) and (resp <> '') or (Cantidad < 0) then
  begin
    ShowMessage('Error de formato');
  end
  else
  begin
    Val(sgrid.rows[Grow].strings[2], Canti, Code);
    // if (strToFloat(sgrid.Rows[grow].strings[2])-cantidad) < 0 then
    if (Canti - Cantidad) < 0 then
      ShowMessage('Sólo puede transferir :' + sgrid.rows[Grow].strings[2])
    else
    begin
      if sgrid.rows[Grow].strings[2] = '0,00' then
        Exit;
      fila := TstringList.Create;
      with fila do
      begin
        Add(sgrid.rows[Grow].strings[0]);
        Add(sgrid.rows[Grow].strings[1]);
        Add(Format('%12.3f', [Cantidad]));
        Add(Format('%12.3f', [Utilizable * Cantidad]));
        Add(sgrid.rows[Grow].strings[3]);
      end;
      sgriddest.rows[sgriddest.rowcount - 1] := fila;
      // sgriddest.RowCount:=sgriddest.RowCount+1;
      fila.free;
      // Busca.Text:='';
      sgrid.rows[Grow].strings[2] :=
        Format('%12.3f',
        [(StrToFloat(sgrid.rows[Grow].strings[2]) - Cantidad)]);
      // ShowMessage(sgriddest.Rows[sgriddest.rowcount-1].strings[0]);
      with A[Indice] do
      begin
        Id := strtoint(sgriddest.rows[sgriddest.rowcount - 1].strings[0]);
        Nombre := sgriddest.rows[sgriddest.rowcount - 1].strings[1];
        Cantidad := StrToFloat(sgriddest.rows[sgriddest.rowcount - 1]
          .strings[2]);
        Inc(Indice);
      end;
      sgriddest.rowcount := sgriddest.rowcount + 1;
    end;

  end;

  if chkActivarCodigoBarra.Checked then
  begin
    Busca.text := '';
    txtCodigo.SetFocus;
  end;
end;

procedure TFrmTransferencias.sgridSelectCell(Sender: TObject; Col, Row: Integer;
  var CanSelect: Boolean);
begin
  if (BodegaDestino.text = '') then
  begin
    ShowMessage('Debe seleccionar Bodega Destino');
    Exit;
  end;
  Grow := Row;
end;

procedure TFrmTransferencias.CancelarClick(Sender: TObject);
begin
  hide;
  Close;
end;

procedure TFrmTransferencias.sgriddestSelectCell(Sender: TObject;
  Col, Row: Integer; var CanSelect: Boolean);
begin
  GrowDest := Row;
end;

procedure TFrmTransferencias.EliminaClick(Sender: TObject);
var
  i, idxProd: Integer;
begin

   if sgriddest.Cells[0, sgriddest.Row] = '' then
   begin
     ShowMessage('No hay articulos para transferir');
   end
   else
   begin
     // busco indice de Origen para el articulo que quiero devolver de transferencia
     idxProd := sgrid.cols[1].IndexOf(sgriddest.rows[GrowDest].strings[1]);
     if idxProd >= 1 then
     begin

       for i := 1 to Indice do
         if (A[i].Nombre = sgriddest.rows[sgriddest.Row].strings[1]) and
           (A[i].Id = strtoint(sgriddest.rows[sgriddest.Row].strings[0])) then
           A[i].Nombre := '';

       sgrid.rows[idxProd].strings[2] :=
         Format('%12.2f', [StrToFloat(sgrid.rows[idxProd].strings[2]) +
         StrToFloat(sgriddest.rows[GrowDest].strings[2])]);
       for i := GrowDest to sgriddest.rowcount - 1 do
         sgriddest.rows[i] := sgriddest.rows[i + 1];
       sgriddest.rowcount := sgriddest.rowcount - 1;
     end;
   end;

end;

procedure TFrmTransferencias.RecalculoGrilla;
var

  i, j : Integer;
  id_articulo: string;
  cant_articulo: real;
  fila_grilla: TstringList;

begin

   for i := 1 to sgriddest.rowcount - 2 do begin

      id_articulo   := sgriddest.rows[i].strings[0];
      cant_articulo := StrToFloat(sgriddest.rows[i].strings[2]);

      if id_articulo <> '-' then begin

         for j := i + 1 to sgriddest.rowcount - 2 do begin

            if id_articulo = sgriddest.rows[j].strings[0] then begin

               cant_articulo := cant_articulo + StrToFloat(sgriddest.rows[j].strings[2]);
               sgriddest.rows[j].strings[0] := '-';

            end;

         end;

         fila_grilla := TstringList.Create;

         with fila_grilla do begin

            Add(sgriddest.rows[i].strings[0]);
            Add(sgriddest.rows[i].strings[1]);
            Add(Format('%12.2f', [cant_articulo]));
            Add(sgriddest.rows[i].strings[4]);

         end;

         GridTmp.rows[GridTmp.rowcount - 1] := fila_grilla;

         fila_grilla.free;

         GridTmp.rowcount := GridTmp.rowcount + 1;

      end;

   end;

end;

Function TFrmTransferencias.RevisoSiAlcanzaStock(Grid: TStringGrid): Boolean;
Var
  i, CuentaMayores: Integer;
  IdArticulo: Integer;
  CantidadGrilla: real;
begin
  CuentaMayores := 0;
  for i := 1 to Grid.rowcount - 2 do
  begin
    CantidadGrilla := StrToFloat(Grid.rows[i].strings[2]);
    IdArticulo := strtoint(Grid.rows[i].strings[0]);
    if FnSaldoArtBod(IdArticulo, borigen) < CantidadGrilla then
      CuentaMayores := CuentaMayores + 1;

  end;

  if CuentaMayores > 0 then
    Result := True
  else
    Result := False;

end;

Procedure TFrmTransferencias.LimpiaGrilla;
Var
  i: Integer;
begin
  For i := 1 to GridTmp.rowcount do
  begin
    GridTmp.rows[i].Clear;
  end;
  GridTmp.rowcount := 2;

end;

function TFrmTransferencias.LogTransfer(squery, detalle: string): Boolean;

Var
  ArchLog: TextFile;
  NombreLog: String;
begin

  NombreLog := ExtractFilePath(ParamStr(0)) + 'LogTRANSFERENCIA.txt';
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

procedure TFrmTransferencias.PorCodigoClick(Sender: TObject);
var
  i: Integer;
begin
  if PorCodigo.Checked then
  begin
    PorNombre.Checked := False;
    Busca.text := '';
    qSS_QBusca.Close;
    qSS_QBusca.SQL.Clear;
    s := 'select * from Stock_Bodega b,articulo a,unidad u, conversion_unid c '
      + 'where b.Id_Bodega=' + inttostr(borigen) +
      ' and b.id_articulo=a.id_articulo and c.id_articulo=a.id_articulo ' +
      ' and a.activo=1 and c.id_unid_inventario=u.id_unidad ' +
      ' and a.activo=1 order by a.id_articulo';
    qSS_QBusca.SQL.Add(s);
    qSS_QBusca.Open;

    qSS_QBusca.first;
    i := 1;
    while not qSS_QBusca.Eof do
    begin
      if (i > 1) then
        sgrid.rowcount := sgrid.rowcount + 1;

      fila := TstringList.Create;
      with fila do
      begin
        Add(qSS_QBusca.FieldByName('id_articulo').AsString);
        Add(qSS_QBusca.FieldByName('Nombre_1').AsString);
        Cantidad := Transferencia_Temporal(qSS_QBusca.FieldByName('id_articulo')
          .AsString);
        Add(Format('%12.2f', [qSS_QBusca.FieldByName('cantidad').AsFloat -
          Cantidad]));
        Add(qSS_QBusca.FieldByName('Abrev').AsString);
      end;
      sgrid.rows[i] := fila;
      fila.free;
      i := i + 1;
      qSS_QBusca.Next;
    end;
  end;

end;

procedure TFrmTransferencias.PorNombreClick(Sender: TObject);
var
  i: Integer;
begin
  if PorNombre.Checked then
  begin
    PorCodigo.Checked := False;
    Busca.text := '';
    qSS_QBusca.Close;
    qSS_QBusca.SQL.Clear;
    s := 'select * from Stock_Bodega b,articulo a,unidad u, conversion_unid c '
      + 'where b.Id_Bodega=' + inttostr(borigen) +
      ' and b.id_articulo=a.id_articulo and c.id_articulo=a.id_articulo ' +
      ' and a.activo=1 and c.id_unid_inventario=u.id_unidad ' +
      ' and a.activo=1 order by a.nombre';
    qSS_QBusca.SQL.Add(s);
    qSS_QBusca.Open;

    qSS_QBusca.first;
    i := 1;
    while not qSS_QBusca.Eof do
    begin
      if (i > 1) then
        sgrid.rowcount := sgrid.rowcount + 1;

      fila := TstringList.Create;
      with fila do
      begin
        Add(qSS_QBusca.FieldByName('id_articulo').AsString);
        Add(qSS_QBusca.FieldByName('Nombre_1').AsString);
        Cantidad := Transferencia_Temporal(qSS_QBusca.FieldByName('id_articulo')
          .AsString);
        Add(Format('%12.2f', [qSS_QBusca.FieldByName('cantidad').AsFloat -
          Cantidad]));
        Add(qSS_QBusca.FieldByName('Abrev').AsString);
      end;
      sgrid.rows[i] := fila;
      fila.free;
      i := i + 1;
      qSS_QBusca.Next;
    end;
  end;
end;

procedure TFrmTransferencias.AceptarClick(Sender: TObject);
var

   id_mov, idoc, id_articulo, id_transferencia, ndocumentos, i, j, id_mesa,
   id_tipoDocto, id_cliente, Mayor1, Mayor2, id_merma, id_turno, PtrCuenta,
   Folio, Contador, ParteEntera, ParteDecimal, CantVueltas, Vueltas, pFolio,
   FolioAcepta, IntentosEnvio : integer;

   stockant, enstock, SaldoArt, CostoARt, CostoArtAnt, STockArtAnt, Punitcompra,
   cant_articulo, StockOrigen, IvaGuia, TotalNetoGuiaElectronica, TotalIVAGuiaElectronica,
   TotalGuiaElectronica, PrecioUnitNeto, impx, Neto, Consumo, Division : real;
   cantunid, costoactual: real;

   s, s1, squery, id_operador, id_local_destino, externa_estado, id_td,
   ComentExt, msn, IdLocal, IdCliente, TipoDocto, PeriodoAtencion, RutLocal,
   NombreLocal, TDocto, NombreSucursal, DireccionLocal, ComunaLocal, CiudadLocal,
   Iva, InfoReceptor, IdLocalSII, GiroLocal, LineaCeroGuia, HeadGuia, DiaFiscalGuia,
   NumeroGuiaElectronica, FechaVcmtoGuia, LoginOpGuia, InfoEmisorGuia,
   LineaGuiaElectronica, DiaFiscal, TipoPago, IvaSTR, RutPrinter, DVPrinter,
   RutCLPrinter, DvCLPrinter, NombreCLPrinter, ActividadEconomica, LineaDespuesTotal,
   RutReceptor, NombreReceptor, GiroReceptor, TelefonoReceptor, DireccionReceptor,
   ComunaReceptor, CiudadReceptor, LineaDetalle, NombreArchivo, InfoEmisorFactura,
   LlevaExenta, DoctoElectronico, EMailReceptor, LineaCero, LineaEmisor, LineaReceptor,
   LineaTransporte, LineaTotales, LineaDescuento, SeparadorItem, LineaReferencia,
   LineaObservacion, FinDocto, LineaAEnviar, PrecioUnitSTR, Ceros, TotalBoletaAcepta,
   LineaAdjuntosBoleta, MontoEscrito, NombreLog, detmovart_pausa, movart_pausa,
   stock_bodega_pausa, html, IdComision : string;

   Extern, sqlOK, EstaOK : boolean;

   arch, ArchLog : TextFile;

   pStrTed, pTmstp, pCodigo, pMensaje: widestring;

   SiteInfo: TstringList;

   httpfacturaPost: TIdHTTP;

begin

   aceptar.Enabled := False;

   HABILITADO_FOLIADOR := False;

   if ALARMA_INVENTARIO_PAUSADO = True then begin

      detmovart_pausa    := ' detmovart_pausa ';
      movart_pausa       := ' movart_pausa ';
      stock_bodega_pausa := 'stock_bodega_pausa';

   end
   else begin

      detmovart_pausa    := ' detmovart ';
      movart_pausa       := ' movart ';
      stock_bodega_pausa := 'stock_bodega';

   end;

   if (FrmMTransferencias.modo = 'Nuevo') and (sgriddest.rows[1].strings[0] <> '') then begin

      if (Cb_merma.Enabled = True) and (Cb_merma.text = '') then begin

         ShowMessage('Debe seleccionar la Razón de Merma');
         Cb_merma.SetFocus;
         aceptar.Enabled := True;
         Exit;

      end;

      if   Cb_merma.text = ''
      then id_merma := 0
      else id_merma := Cb_merma.keyvalue;

   end;

   if (cbguia.Checked) then begin

      squery := 'select correlativo, id_tipodocto from tipo_docto where documento =''GUIA-' + shared.NombrePC + '''';

      PQueryADO(ModuloBD.qSS3, squery, 'o', '');

      if not ModuloBD.qSS3.Eof then begin

         if trim(ModuloBD.qSS3.FieldByName('correlativo').AsString) = '' then begin

            ShowMessage('TRANSFERENCIA CON GUIA: ' + Chr(13) + Chr(13)
                       +'NO ESTA CONFIGURADO CORRELATIVO DE DOCUMENTO: ''GUIA-'
                       +shared.NombrePC + '''');

            aceptar.Enabled := True;

            Exit;

         end
         else id_td := ModuloBD.qSS3.FieldByName('id_tipodocto').AsString;

      end
      else begin

         ShowMessage('TRANSFERENCIA CON GUIA: ' + Chr(13) + Chr(13)
                    +'NO ESTA CONFIGURADO EL TIPO DE DOCUMENTO: ''GUIA-'
                    +shared.NombrePC + '''');

         Cb_merma.Enabled := False;
         qSS_QRazonMerma.Active := False;

         aceptar.Enabled := True;

         Exit;

      end;

      with ModuloBD.qSS_QueryRec do begin

         SQL.Clear;
         SQL.Add('select externa, id_cliente, id_local from Bodega where id_bodega='+inttostr(bdestino));
         Open;

         if (trim(FieldByName('externa').AsString) = '1') then begin

            Extern := True;

            if trim(FieldByName('id_local').AsString) = '' then begin

               ShowMessage('LA BODEGA EXTERNA NO TIENE ASOCIADO ' + Chr(13)
                          +'UN "ID" DE LOCAL DE DESTINO');

               aceptar.Enabled := True;

               Exit;

            end
            else id_local_destino := FieldByName('id_local').AsString;

         end
         else Extern := False;

         Application.CreateForm(TFrmSetcliente, FrmSetcliente);

         if   (trim(FieldByName('id_cliente').AsString) <> '')
         then id_cliente := FieldByName('id_cliente').asInteger
         else id_cliente := 0;

         if (id_cliente <> 0) then begin

            squery := 'select nombre from clientes where id_cliente='+inttostr(id_cliente);
            PQueryADO(ModuloBD.qSS3, squery, 'o', 'Transferencia: bodega destino');

            FrmSetcliente.cbcliente.ItemIndex := FrmSetcliente.cbcliente.Items.IndexOf(ModuloBD.qSS3.fields[0].AsString);

         end
         else FrmSetcliente.cbcliente.ItemIndex := 0;

         id_cliente := FrmSetcliente.showmodal;

         if   id_cliente = -1
         then cbguia.Checked := False;

         if id_cliente = -2 then begin

            aceptar.Enabled := True;

            Exit;

         end;

      end;

   end;

   if ((BodegaOrigen.text = '') or (BodegaDestino.text = '')) then begin

      ShowMessage('Debe seleccionar Bodega Destino y Bodega Origen');

      aceptar.Enabled := True;

      Exit;

   end
   else
   if sgriddest.rows[1].strings[0] = '' then begin

      ShowMessage('No existen Articulos para Transferir. No se grabará');

      aceptar.Enabled := True;

      Exit;

   end;


   ModuloBD.bd_sqlserver.BeginTrans;

   try

      id_local_destino := '';
      id_cliente       := 0;

      with ModuloBD.qSS_QueryRec do begin

         SQL.Clear;
         SQL.Add('select externa from Bodega where id_bodega=' + inttostr(bdestino));
         Open;

         if   (trim(FieldByName('Externa').AsString) = '1')
         then cbguia.Checked := True;

      end;


      if CHAceptada.Visible then begin

         if   CHAceptada.Checked
         then s := '1'
         else s := '0';

         s1 := 'select * from operador where login='''+MainForm.login+'''';
         PQueryADO(ModuloBD.qSS, s1, 'o', 'Ingresando transferencia');

         id_operador := ModuloBD.qSS.FieldByName('id_operador').AsString;

         ModuloBD.qSS_Query1.Close;
         ModuloBD.qSS_Query1.SQL.Clear;
         ModuloBD.qSS_Query1.SQL.Add('Update Transferencia Set Aceptada='+s
                                    +',ID_OPERADOR=' + id_operador
                                    +',HORA=' + QuotedStr(FormatDateTime('HH:nn', time))
                                    +',SUBIDA_CLOUD=0 Where Id_Transferencia='+IDTransferencia.text);

         LogTransfer(ModuloBD.qSS_Query1.SQL.text, 'Proceso: Edicion en Transferencia');

         ModuloBD.qSS_Query1.ExecSQL;

      end
      else begin

         Busca.Clear;

         with ModuloBD.qSS_QueryRec do begin

            RecalculoGrilla;

            if   Extern
            then ComentExt := ' (Ext)'
            else ComentExt := '';

            if ALARMA_INVENTARIO_PAUSADO = True then begin

               s := 'select max(id_mov) as ultimo from movart_pausa';

               ModuloBD.qSS_QPausa.Close;
               ModuloBD.qSS_QPausa.SQL.Clear;
               ModuloBD.qSS_QPausa.SQL.Add(s);
               ModuloBD.qSS_QPausa.Open;

               if   ModuloBD.qSS_QPausa.FieldByName('ultimo').asInteger > 0
               then id_mov := ModuloBD.qSS_QPausa.FieldByName('ultimo').asInteger + 1
               else begin

                  s := 'select max(id_mov) as ultimo from movart';

                  ModuloBD.qSS_QPausa.Close;
                  ModuloBD.qSS_QPausa.SQL.Clear;
                  ModuloBD.qSS_QPausa.SQL.Add(s);
                  ModuloBD.qSS_QPausa.Open;

                  id_mov := ModuloBD.qSS_QPausa.FieldByName('ultimo').asInteger + 1;

               end;

               FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

               s := 'insert into ' + movart_pausa + ' (tipo,id_mov,fecha,descripcion) values ('
                   +'2,'
                   +'''' + inttostr(id_mov) + ''','
                   +'''' + DateToStr(fecha.date) + ''','
                   +'''Transferencia Nº ' + IDTransferencia.text + ' B Origen: ' + inttostr(borigen)
                   +' BDestino: ' + inttostr(bdestino) + ComentExt
                   +''')';

               PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

            end
            else begin

               FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

               s := 'insert into ' + movart_pausa + ' (tipo,fecha,descripcion) values ('
                   +'2,' // Transferencia
                   +'''' + DateToStr(fecha.date) + ''','
                   +'''Transferencia Nº ' + IDTransferencia.text + ' B Origen: ' + inttostr(borigen)
                   +' BDestino: ' + inttostr(bdestino) + ComentExt
                   +''')';

               PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

               s := 'SELECT SCOPE_IDENTITY() AS ultimo';
               PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');

               id_mov := ModuloBD.qSS.FieldByName('ultimo').asInteger;

            end;

            if   ((trim(id_local_destino) <> '') and (id_cliente <> 0))
            then externa_estado := '1'
            else externa_estado := '0';

            s := 'select * from operador where login='''+MainForm.login+'''';
            PQueryADO(ModuloBD.qSS, s, 'o', 'Ingresando transferencia');

            id_operador := ModuloBD.qSS.FieldByName('id_operador').AsString;

            if FnExistenTransferencias > 0 then begin

               NuevoId := False;

               s := 'insert into transferencia (fecha, descripcion, id_borigen, id_bdestino,'
                   +'id_mov, externa_estado, id_merma, comentario, ID_OPERADOR, HORA) values ('
                   +'''' + DateToStr(fecha.date) + ''','
                   +'''' + Descripcion.text + ''','
                   + inttostr(borigen) + ','
                   + inttostr(bdestino) + ','
                   + inttostr(id_mov) + ','
                   + externa_estado + ','
                   + inttostr(id_merma) + ','
                   +'''' + Txt_comentario.text + ''','
                   + id_operador + ','
                   + QuotedStr(FormatDateTime('HH:nn', time))
                   +')';

            end
            else begin

               // BY HSB si id_transferencia es identity en sql server no debe ir en el insert

               NuevoId := True;

               s := 'insert into transferencia (fecha, descripcion, id_borigen, id_bdestino,'
                   +'id_mov, externa_estado, id_merma, comentario, ID_OPERADOR, HORA) values ('
                   +'''' + DateToStr(fecha.date) + ''','
                   +'''' + Descripcion.text + ''','
                   + inttostr(borigen) + ','
                   + inttostr(bdestino) + ','
                   + inttostr(id_mov) + ','
                   + externa_estado + ','
                   + inttostr(id_merma) + ','
                   +'''' + Txt_comentario.text + ''','
                   + id_operador + ','
                   + QuotedStr(FormatDateTime('HH:nn', time))
                   +')';

            end;

            LogTransfer(s, 'Proceso: Inserta en Transferencia');

            PQueryADO(ModuloBD.qSS_Q1, s, 'e', '');

            if   NuevoId
            then IDTransferencia.text := inttostr(FnIdTransferencia)
            else begin

               s := 'SELECT SCOPE_IDENTITY() AS ultimo';
               PQueryADO(ModuloBD.qSS, s, 'o', 'Obteniendo ultimo ID_TRANSFERENCIA');

               IDTransferencia.text := ModuloBD.qSS.FieldByName('ultimo').AsString;

            end;

            insertofolioinventario := False;

            repeat

               ModuloBD.qSS_Query1.Close;

               s := 'insert into folio_inventario (ID_DOCUMENTO, ID_MOV, ID_TIPO_REGISTRO, DESCRIPCION, FECHA) values ('
                   +IDTransferencia.text + ','
                   +inttostr(id_mov) + ','
                   +'20,'
                   +QuotedStr('Transferencia') + ','
                   +QuotedStr(fechabd(fecha.date))
                   +')';

               ModuloBD.qSS_Query1.SQL.text := s;

               ModuloBD.qSS_Query1.ExecSQL;

               ModuloBD.qryexecute.Close;

               ModuloBD.qryexecute.SQL.text := 'select ID_DOCUMENTO from folio_inventario where ID_DOCUMENTO='+IDTransferencia.text;

               ModuloBD.qryexecute.Open;

               if   ModuloBD.qryexecute.recordcount > 0
               then insertofolioinventario := True;

            until insertofolioinventario;

            s := 'select * from operador where login='''+MainForm.login+'''';
            PQueryADO(ModuloBD.qSS, s, 'o', 'Ingresando transferencia');

            id_operador := ModuloBD.qSS.FieldByName('id_operador').AsString;
            id_turno    := FnSelectTurno;

            if   GetIP(Host, IP, Err)
            then IP := IP
            else IP := '';

            s := 'INSERT INTO operador_transaccion (ID_OPERADOR, LOGIN, ID_TIPO_REGISTRO,'
                +'N_REGISTRO, FECHA, OBSERVACION, HORA, turno, numero_ip) VALUES ('
                +id_operador + ','
                +'''' + MainForm.login + ''','
                +'17,'
                +'''' + IDTransferencia.text + ''','
                +'''' + fechabd(date) + ''','
                +'''Realizó Transferencia ID nº ' + IDTransferencia.text + '  ' + BodegaOrigen.text + '-->' + BodegaDestino.text + ComentExt + ''','
                +'''' + TimeToStr(time) + ''','
                +inttostr(id_turno) + ','
                +'''' + IP + ''')';

            PQueryADO(ModuloBD.qSS, s, 'e', 'Ingresando transferencia');

            if id_merma = 0 then begin

               if externa_estado = '1' then begin

                  for i := 1 to GridTmp.rowcount - 2 do begin

                     id_articulo   := strtoint(GridTmp.rows[i].strings[0]);
                     cant_articulo := StrToFloat(GridTmp.rows[i].strings[2]);
                     CostoARt      := FnCostoActualArt(id_articulo);
                     SaldoArt      := 0;
                     Punitcompra   := CostoARt;

                     ModuloBD.qSS_Q1.Close;
                     ModuloBD.qSS_Q1.SQL.text := 'select impuesto2 from articulo where id_articulo='+inttostr(id_articulo);
                     ModuloBD.qSS_Q1.Open;

                     if (ModuloBD.qSS_Q1.FieldByName('impuesto2').AsFloat <> 0) and (ModuloBD.qSS_Q1.FieldByName('impuesto2').AsFloat <> NULL) then begin

                        impx := 1 + (ModuloBD.qSS_Q1.FieldByName('impuesto2').AsFloat / 100);

                        Punitcompra := CostoARt / impx;

                     end;

                     STockArtAnt := FnSaldoArtBod(id_articulo, borigen);
                     CostoArtAnt := CostoARt;
                     enstock     := FnSaldoArt(id_articulo) - cant_articulo;

                     s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo='+inttostr(id_articulo);

                     ModuloBD.qSS4.SQL.Clear;
                     ModuloBD.qSS4.SQL.Add(s);
                     ModuloBD.qSS4.Open;

                     ModuloBD.qSS4.first;

                     while not ModuloBD.qSS4.Eof do begin

                        s := 'select RECETAXINV from conversion_unid where id_articulo='+inttostr(id_articulo);

                        ModuloBD.qSS2.SQL.Clear;
                        ModuloBD.qSS2.SQL.Add(s);
                        ModuloBD.qSS2.Open;

                        cantunid    := ModuloBD.qSS4.FieldByName('cantidad').AsFloat / ModuloBD.qSS2.FieldByName('RECETAXINV').AsFloat;
                        costoactual := CostoARt * cantunid;

                        ModuloBD.qryexecute.Close;
                        ModuloBD.qryexecute.SQL.text := 'update receta_ingrediente set costo=' + n2bd(costoactual)
                                                       +' where id_articulo=' + inttostr(id_articulo) + ' and id_receta='
                                                       +inttostr(ModuloBD.qSS4.FieldByName('id_receta').asInteger);
                        ModuloBD.qryexecute.ExecSQL;

                        s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='+inttostr(ModuloBD.qSS4.FieldByName('id_receta').asInteger);

                        ModuloBD.qSS2.SQL.Clear;
                        ModuloBD.qSS2.SQL.Add(s);
                        ModuloBD.qSS2.Open;

                        ModuloBD.qryexecute.Close;
                        ModuloBD.qryexecute.SQL.text := 'update receta set costoporcion=' + n2bd(ModuloBD.qSS2.FieldByName('elcostoporcion').AsFloat)
                                                       +' where id_receta=' + inttostr(ModuloBD.qSS4.FieldByName('id_receta').asInteger);
                        ModuloBD.qryexecute.ExecSQL;

                        ModuloBD.qSS4.Next;

                     end;

                     SetFormats;

                     squery := 'insert into ' + detmovart_pausa + ' (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant,'
                              +'enstock, id_bodega, id_bodOrigen, id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt,'
                              +'StockAnt, costoUnit, id_centroINgreso, borigen, bdestino) '
                              +' values ('
                              + inttostr(id_mov) + ','
                              + inttostr(TRANSFERENCIA) + ','
                              + inttostr(id_mov) + ','
                              + inttostr(id_articulo) + ','
                              + FloatToStr(Punitcompra) + ','
                              + FloatToStr(cant_articulo) + ','
                              + n2bd(enstock) + ','
                              + inttostr(borigen) + ','
                              + inttostr(borigen) + ','
                              + inttostr(bdestino) + ','
                              + '-1,'
                              + Format('%12.2f', [SaldoArt]) + ','
                              + '0,'
                              + FloatToStr(cant_articulo) + ','
                              + Format('%12.2f', [SaldoArt * CostoARt]) + ','
                              + Format('%12.2f', [CostoArtAnt]) + ','
                              + Format('%12.2f', [STockArtAnt]) + ','
                              + Format('%12.2f', [CostoARt]) + ',1,'
                              +'''[TR]-'+ BodegaOrigen.text + ''','
                              +''''+BodegaDestino.text + ComentExt + ''')';

                     LogTransfer(squery, 'Proceso: Inserta DetMovArt');

                     PQueryADO(ModuloBD.qSS3, squery, 'e', '');

                     j := sgrid.cols[0].IndexOf(GridTmp.rows[i].strings[0]);

                     StockOrigen := FnSaldoArtBod(id_articulo, borigen) - cant_articulo;

                     s := 'update Stock_bodega set cantidad=' + FloatToStr(StockOrigen) + ', subida_cloud=0 '
                         +' where id_articulo=' + GridTmp.rows[i].strings[0]
                         +' and id_bodega=' + inttostr(borigen);

                     PQueryADO(ModuloBD.qSS3, s, 'e', '');

                     s := 'insert into Detalle_transferencia (id_transferencia, id_articulo, cantidad, unid)'
                         +' values ('
                         + IDTransferencia.text + ','
                         + GridTmp.rows[i].strings[0] + ','
                         + FloatToStr(StrToFloat(GridTmp.rows[i].strings[2])) + ','
                         +'''' + trim(GridTmp.rows[i].strings[4]) + ''')';

                     LogTransfer(s, 'Proceso: Inserta en Detalle_Transferencia');

                     if   (StrToFloat(GridTmp.rows[i].strings[2]) > 0)
                     then PQueryADO(ModuloBD.qSS3, s, 'e', '');

                  end;

               end
               else begin

                  for i := 1 to GridTmp.rowcount - 2 do begin

                     id_articulo   := strtoint(GridTmp.rows[i].strings[0]);
                     cant_articulo := StrToFloat(GridTmp.rows[i].strings[2]);

                     SQL.Clear;
                     SQL.Add('select * from Stock_bodega S,Bodega B '
                            +'where S.id_articulo=' + GridTmp.rows[i].strings[0]
                            +' and S.id_bodega=' + inttostr(bdestino)
                            +' And S.Id_Bodega=B.Id_Bodega');
                     Open;

                     if not Eof then begin

                        stockant := FieldByName('cantidad').AsFloat;

                        if Extern = False then begin

                           s := 'update Stock_bodega set cantidad=' + FloatToStr(StrToFloat(GridTmp.rows[i].strings[2]) + stockant)
                               +', subida_cloud=0 where id_articulo='+GridTmp.rows[i].strings[0]
                               +' and id_bodega='+inttostr(bdestino);

                           if   (StrToFloat(GridTmp.rows[i].strings[2]) > 0)
                           then PQueryADO(ModuloBD.qSS_Q1, s, 'e', '');

                        end;

                        SQL.Clear;

                        j := sgrid.cols[0].IndexOf(GridTmp.rows[i].strings[0]);

                        StockOrigen := FnSaldoArtBod(id_articulo, borigen) - cant_articulo;

                        s := 'update Stock_bodega set cantidad='+ FloatToStr(StockOrigen)
                            +', subida_cloud=0 where id_articulo='+GridTmp.rows[i].strings[0]
                            +' and id_bodega=' + inttostr(borigen);

                        PQueryADO(ModuloBD.qSS_Q1, s, 'e', '');

                     end
                     else begin

                        if Extern = False then begin

                          s := 'insert into Stock_bodega (id_bodega, stockini, costoini, id_articulo, nombre, cantidad, unid)'
                              +' values ('
                              +inttostr(bdestino) + ','
                              +'0,'
                              +FloatToStr(FnCostoActualArt(strtoint(GridTmp.rows[i].strings[0]))) + ','
                              +GridTmp.rows[i].strings[0] + ','
                              +'''' + GridTmp.rows[i].strings[1] + ''','
                              +FloatToStr(StrToFloat(GridTmp.rows[i].strings[2])) + ','
                              +'''' + GridTmp.rows[i].strings[3] + ''')';

                          if   (StrToFloat(GridTmp.rows[i].strings[2]) > 0)
                          then PQueryADO(ModuloBD.qSS_Q1, s, 'e', '');

                        end;

                        SQL.Clear;

                        j := sgrid.cols[0].IndexOf(GridTmp.rows[i].strings[0]);

                        StockOrigen := FnSaldoArtBod(id_articulo, borigen) - cant_articulo;

                        s := 'update Stock_bodega set cantidad='+FloatToStr(StockOrigen) + ', subida_cloud=0 '
                            +' where id_articulo=' + GridTmp.rows[i].strings[0]
                            +' and id_bodega=' + inttostr(borigen);

                        PQueryADO(ModuloBD.qSS_Q1, s, 'e', '');

                     end;

                     CostoARt    := FnCostoActualArt(id_articulo);
                     SaldoArt    := StockOrigen;
                     STockArtAnt := FnSaldoArtBod(id_articulo, borigen) + cant_articulo;
                     CostoArtAnt := CostoARt;
                     Punitcompra := CostoARt;

                     ModuloBD.qSS_Q1.Close;
                     ModuloBD.qSS_Q1.SQL.text := 'select impuesto2 from articulo where id_articulo='+inttostr(id_articulo);
                     ModuloBD.qSS_Q1.Open;

                     if (ModuloBD.qSS_Q1.FieldByName('impuesto2').AsFloat <> 0) and
                        (ModuloBD.qSS_Q1.FieldByName('impuesto2').AsFloat <> NULL) then begin

                        impx        := 1 + (ModuloBD.qSS_Q1.FieldByName('impuesto2').AsFloat / 100);
                        Punitcompra := CostoARt / impx;

                     end;

                     enstock := FnSaldoArt(id_articulo);

                     SetFormats;

                     s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo='+inttostr(id_articulo);

                     ModuloBD.qSS4.SQL.Clear;
                     ModuloBD.qSS4.SQL.Add(s);
                     ModuloBD.qSS4.Open;

                     ModuloBD.qSS4.first;

                     while not ModuloBD.qSS4.Eof do begin

                        s := 'select RECETAXINV from conversion_unid where id_articulo='+inttostr(id_articulo);

                        ModuloBD.qSS2.SQL.Clear;
                        ModuloBD.qSS2.SQL.Add(s);
                        ModuloBD.qSS2.Open;

                        cantunid    := ModuloBD.qSS4.FieldByName('cantidad').AsFloat / ModuloBD.qSS2.FieldByName('RECETAXINV').AsFloat;
                        costoactual := CostoARt * cantunid;

                        ModuloBD.qryexecute.Close;
                        ModuloBD.qryexecute.SQL.text := 'update receta_ingrediente set costo=' + n2bd(costoactual)
                                                       +' where id_articulo='+inttostr(id_articulo)
                                                       +' and id_receta='+inttostr(ModuloBD.qSS4.FieldByName('id_receta').asInteger);
                        ModuloBD.qryexecute.ExecSQL;

                        s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='+inttostr(ModuloBD.qSS4.FieldByName('id_receta').asInteger);

                        ModuloBD.qSS2.SQL.Clear;
                        ModuloBD.qSS2.SQL.Add(s);
                        ModuloBD.qSS2.Open;

                        ModuloBD.qryexecute.Close;
                        ModuloBD.qryexecute.SQL.text := 'update receta set costoporcion='+n2bd(ModuloBD.qSS2.FieldByName('elcostoporcion').AsFloat)
                                                       +' where id_receta='+inttostr(ModuloBD.qSS4.FieldByName('id_receta').asInteger);
                        ModuloBD.qryexecute.ExecSQL;

                        ModuloBD.qSS4.Next;

                     end;

                     squery := 'insert into ' + detmovart_pausa + ' (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant,'
                              +'enstock, id_bodega, id_bodOrigen, id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt,'
                              +'StockAnt, costoUnit, id_centroINgreso, borigen, bdestino) '
                              +' values ('
                              + inttostr(id_mov) + ','
                              + inttostr(TRANSFERENCIA) + ','
                              + inttostr(id_mov) + ','
                              + inttostr(id_articulo) + ','
                              + FloatToStr(Punitcompra) + ','
                              + FloatToStr(cant_articulo) + ','
                              + n2bd(enstock) + ','
                              + inttostr(borigen) + ','
                              + inttostr(borigen) + ','
                              + inttostr(bdestino) + ','
                              + '-1,'
                              + Format('%12.2f', [SaldoArt]) + ','
                              + '0,'
                              + FloatToStr(cant_articulo) + ','
                              + Format('%12.2f', [SaldoArt * CostoARt]) + ','
                              + Format('%12.2f', [CostoArtAnt]) + ','
                              + Format('%12.2f', [STockArtAnt]) + ','
                              + Format('%12.2f', [CostoARt]) + ',1,'
                              + '''[TR]-' + BodegaOrigen.text + ''','
                              + '''' + BodegaDestino.text + ''''
                              + ')';

                     LogTransfer(squery, 'Proceso: Inserta DetMovArt');

                     PQueryADO(ModuloBD.qSS3, squery, 'e', '');

                     SaldoArt    := FnSaldoArtBod(id_articulo, bdestino);
                     STockArtAnt := FnSaldoArtBod(id_articulo, bdestino);
                     enstock     := FnSaldoArt(id_articulo);

                     s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo='+inttostr(id_articulo);

                     ModuloBD.qSS4.SQL.Clear;
                     ModuloBD.qSS4.SQL.Add(s);
                     ModuloBD.qSS4.Open;

                     ModuloBD.qSS4.first;

                     while not ModuloBD.qSS4.Eof do begin

                        s := 'select RECETAXINV from conversion_unid where id_articulo='+inttostr(id_articulo);

                        ModuloBD.qSS2.SQL.Clear;
                        ModuloBD.qSS2.SQL.Add(s);
                        ModuloBD.qSS2.Open;

                        cantunid := ModuloBD.qSS4.FieldByName('cantidad').AsFloat / ModuloBD.qSS2.FieldByName('RECETAXINV').AsFloat;
                        costoactual := CostoARt * cantunid;

                        ModuloBD.qryexecute.Close;
                        ModuloBD.qryexecute.SQL.text := 'update receta_ingrediente set costo='+n2bd(costoactual)
                                                       +' where id_articulo='+inttostr(id_articulo)
                                                       +' and id_receta='+inttostr(ModuloBD.qSS4.FieldByName('id_receta').asInteger);
                        ModuloBD.qryexecute.ExecSQL;

                        s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='+inttostr(ModuloBD.qSS4.FieldByName('id_receta').asInteger);

                        ModuloBD.qSS2.SQL.Clear;
                        ModuloBD.qSS2.SQL.Add(s);
                        ModuloBD.qSS2.Open;

                        ModuloBD.qryexecute.Close;
                        ModuloBD.qryexecute.SQL.text := 'update receta set costoporcion='+n2bd(ModuloBD.qSS2.FieldByName('elcostoporcion').AsFloat)
                                                       +' where id_receta='+inttostr(ModuloBD.qSS4.FieldByName('id_receta').asInteger);
                        ModuloBD.qryexecute.ExecSQL;

                        ModuloBD.qSS4.Next;

                     end;

                     squery := 'insert into ' + detmovart_pausa + ' (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant,'
                              +'enstock, id_bodega, id_bodOrigen, id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt,'
                              +'StockAnt, CostoUnit, id_centroingreso, borigen, bdestino) '
                              +' values ('
                              + inttostr(id_mov) + ','
                              + inttostr(TRANSFERENCIA) + ','
                              + inttostr(id_mov) + ','
                              + inttostr(id_articulo) + ','
                              + FloatToStr(Punitcompra) + ','
                              + FloatToStr(cant_articulo) + ','
                              + n2bd(enstock) + ','
                              + inttostr(bdestino) + ','
                              + inttostr(borigen) + ','
                              + inttostr(bdestino) + ','
                              + '1,'
                              + Format('%12.2f', [SaldoArt]) + ','
                              + FloatToStr(cant_articulo) + ','
                              + '0,'
                              + Format('%12.2f', [SaldoArt * CostoARt]) + ','
                              + Format('%12.2f', [CostoArtAnt]) + ','
                              + Format('%12.2f', [STockArtAnt]) + ','
                              + Format('%12.2f', [CostoARt]) + ',1,'
                              +'''[TR]-' + BodegaOrigen.text + ''','
                              +''''+ BodegaDestino.text + ''''
                              + ')';

                     LogTransfer(squery, 'Proceso: Inserta DetMovArt');

                     PQueryADO(ModuloBD.qSS3, squery, 'e', '');

                     s := 'insert into Detalle_transferencia (id_transferencia, id_articulo, cantidad, unid) '
                         +' values ('
                         + IDTransferencia.text + ','
                         + GridTmp.rows[i].strings[0] + ','
                         + FloatToStr(StrToFloat(GridTmp.rows[i].strings[2])) + ','''
                         + trim(GridTmp.rows[i].strings[3])
                         + ''')';

                     LogTransfer(s, 'Proceso: Inserta en Detalle_Transferencia');

                     if   (StrToFloat(GridTmp.rows[i].strings[2]) > 0)
                     then PQueryADO(ModuloBD.qSS_Q1, s, 'e', '');

                  end;

               end;

            end
            else begin

               for i := 1 to GridTmp.rowcount - 2 do begin

                  id_articulo   := strtoint(GridTmp.rows[i].strings[0]);
                  cant_articulo := StrToFloat(GridTmp.rows[i].strings[2]);
                  CostoARt      := FnCostoActualArt(id_articulo);
                  SaldoArt      := FnSaldoArtBod(id_articulo, borigen) - cant_articulo;
                  STockArtAnt   := FnSaldoArtBod(id_articulo, borigen);
                  CostoArtAnt   := CostoARt;
                  Punitcompra   := CostoARt;

                  ModuloBD.qSS_Q1.Close;
                  ModuloBD.qSS_Q1.SQL.text := 'select impuesto2 from articulo where id_articulo='+inttostr(id_articulo);
                  ModuloBD.qSS_Q1.Open;

                  if (ModuloBD.qSS_Q1.FieldByName('impuesto2').AsFloat <> 0) and
                     (ModuloBD.qSS_Q1.FieldByName('impuesto2').AsFloat <> NULL) then begin

                     impx := 1 + (ModuloBD.qSS_Q1.FieldByName('impuesto2').AsFloat / 100);
                     Punitcompra := CostoARt / impx;

                  end;

                  enstock := FnSaldoArt(id_articulo) - cant_articulo;

                  SetFormats;

                  s := 'select id_receta, cantidad, costo from receta_ingrediente where id_articulo='+inttostr(id_articulo);

                  ModuloBD.qSS4.SQL.Clear;
                  ModuloBD.qSS4.SQL.Add(s);
                  ModuloBD.qSS4.Open;

                  ModuloBD.qSS4.first;

                  while not ModuloBD.qSS4.Eof do begin

                     s := 'select RECETAXINV from conversion_unid where id_articulo='+inttostr(id_articulo);

                     ModuloBD.qSS2.SQL.Clear;
                     ModuloBD.qSS2.SQL.Add(s);
                     ModuloBD.qSS2.Open;

                     cantunid    := ModuloBD.qSS4.FieldByName('cantidad').AsFloat / ModuloBD.qSS2.FieldByName('RECETAXINV').AsFloat;
                     costoactual := CostoARt * cantunid;

                     ModuloBD.qryexecute.Close;
                     ModuloBD.qryexecute.SQL.text := 'update receta_ingrediente set costo=' + n2bd(costoactual)
                                                    +' where id_articulo='+inttostr(id_articulo)
                                                    +' and id_receta='+inttostr(ModuloBD.qSS4.FieldByName('id_receta').asInteger);
                     ModuloBD.qryexecute.ExecSQL;

                     s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='+inttostr(ModuloBD.qSS4.FieldByName('id_receta').asInteger);

                     ModuloBD.qSS2.SQL.Clear;
                     ModuloBD.qSS2.SQL.Add(s);
                     ModuloBD.qSS2.Open;

                     ModuloBD.qryexecute.Close;
                     ModuloBD.qryexecute.SQL.text := 'update receta set costoporcion='+n2bd(ModuloBD.qSS2.FieldByName('elcostoporcion').AsFloat)
                                                    +' where id_receta='+inttostr(ModuloBD.qSS4.FieldByName('id_receta').asInteger);
                     ModuloBD.qryexecute.ExecSQL;

                     ModuloBD.qSS4.Next;

                  end;

                  squery := 'insert into ' + detmovart_pausa + ' (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant,'
                           +'enstock, id_bodega, id_bodOrigen, id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt,'
                           +'StockAnt, costoUnit, id_centroINgreso, borigen, bdestino) '
                           +' values ('
                           + inttostr(id_mov) + ','
                           + inttostr(TRANSFERENCIA) + ','
                           + inttostr(id_mov) + ','
                           + inttostr(id_articulo) + ','
                           + FloatToStr(Punitcompra) + ','
                           + FloatToStr(cant_articulo) + ','
                           + n2bd(enstock) + ','
                           + inttostr(borigen) + ','
                           + inttostr(borigen) + ','
                           + inttostr(bdestino) + ','
                           + '-1,'
                           + Format('%12.2f', [SaldoArt]) + ','
                           + '0,'
                           + FloatToStr(cant_articulo) + ','
                           + Format('%12.2f', [SaldoArt * CostoARt]) + ','
                           + Format('%12.2f', [CostoArtAnt]) + ','
                           + Format('%12.2f', [STockArtAnt]) + ','
                           + Format('%12.2f', [CostoARt]) + ',1,'
                           +'''[TR]-' + BodegaOrigen.text + ''','
                           +'''' + BodegaDestino.text + ''''
                           + ')';

                  LogTransfer(squery, 'Proceso: Inserta DetMovArt');

                  PQueryADO(ModuloBD.qSS3, squery, 'e', '');

                  SQL.Clear;

                  SQL.Add('select * from Stock_bodega S,Bodega B '
                         +' where S.id_articulo=' + GridTmp.rows[i].strings[0]
                         +' and S.id_bodega=' + inttostr(bdestino)
                         +' And S.Id_Bodega=B.Id_Bodega');
                  Open;

                  if not Eof then begin

                     stockant := FieldByName('cantidad').AsFloat;

                     if Extern = False then begin

                       s := 'update Stock_bodega set subida_cloud=0, cantidad='+FloatToStr(StrToFloat(GridTmp.rows[i].strings[2]) + stockant)
                           +' where id_articulo=' + GridTmp.rows[i].strings[0]
                           +' and id_bodega=' + inttostr(bdestino);

                       if   (StrToFloat(GridTmp.rows[i].strings[2]) > 0)
                       then PQueryADO(ModuloBD.qSS3, s, 'e', '');

                     end;

                     SQL.Clear;

                     j := sgrid.cols[0].IndexOf(GridTmp.rows[i].strings[0]);

                     StockOrigen := FnSaldoArtBod(id_articulo, borigen) - cant_articulo;

                     s := 'update Stock_bodega set cantidad='+FloatToStr(StockOrigen)
                         +', subida_cloud=0 where id_articulo='+GridTmp.rows[i].strings[0]
                         +' and id_bodega=' + inttostr(borigen);

                     PQueryADO(ModuloBD.qSS3, s, 'e', '');

                  end
                  else begin

                     if Extern = False then begin

                        s := 'insert into Stock_bodega (id_bodega, stockini, costoini, id_articulo, nombre, cantidad, unid) '
                            +' values ('
                            + inttostr(bdestino) + ','
                            + '0' + ','
                            + FloatToStr(FnCostoActualArt(strtoint(GridTmp.rows[i].strings[0]))) + ','
                            + GridTmp.rows[i].strings[0] + ','''
                            + GridTmp.rows[i].strings[1] + ''','
                            + FloatToStr(StrToFloat(GridTmp.rows[i].strings[2])) + ','''
                            + GridTmp.rows[i].strings[3]
                            + ''')';

                        if   (StrToFloat(GridTmp.rows[i].strings[2]) > 0)
                        then PQueryADO(ModuloBD.qSS3, s, 'e', '');

                     end;

                     SQL.Clear;

                     j := sgrid.cols[0].IndexOf(GridTmp.rows[i].strings[0]);

                     StockOrigen := FnSaldoArtBod(id_articulo, borigen) - cant_articulo;

                     s := 'update Stock_bodega set cantidad='+FloatToStr(StockOrigen)
                         +', subida_cloud=0 where id_articulo='+GridTmp.rows[i].strings[0]
                         +' and id_bodega=' + inttostr(borigen);

                     PQueryADO(ModuloBD.qSS3, s, 'e', '');

                  end;

                  s := 'insert into Detalle_transferencia (id_transferencia, id_articulo, cantidad, unid) '
                      +' values ('
                      + IDTransferencia.text + ','
                      + GridTmp.rows[i].strings[0] + ','
                      + FloatToStr(StrToFloat(GridTmp.rows[i].strings[2])) + ','''
                      + trim(GridTmp.rows[i].strings[3])
                      + ''')';

                  LogTransfer(s, 'Proceso: Inserta en Detalle_Transferencia');

                  PQueryADO(ModuloBD.qSS3, s, 'e', '');

               end;

            end;

         end;

      end;

      Close;

      if (cbguia.Checked) then begin

         id_tipoDocto := strtoint(id_td);

         id_mesa := FnNextIdMesa;

         s := 'SET IDENTITY_INSERT mesa ON;'
            + 'insert into mesa (id_mesa, abierta, cerrada, id_cliente, tipo_docto, ndoc, numero, consumo, propina, '
            + 'descuento, id_tipoventa, tdocto, invitados, creador) values ('
            + IntToStr(id_mesa) + ','
            + '''' + TimeToStr(time) + ''','
            + '''' + TimeToStr(time) + ''','
            + IntToStr(id_cliente) + ','
            + '''GUIA-' + shared.NombrePC + ''','
            + IntToStr(GetCorrelativoDocto(id_tipoDocto)) + ','
            + '0,'
            + '0,'
            + '0,'
            + '0,'
            + '0,'
            + '0,'
            + '1,'
            + IntToStr(Operador) + ');'
            + 'SET IDENTITY_INSERT mesa OFF';

         PQueryADO(ModuloBD.qSS_QueryRec, s, 'e', '');

         ndocumentos := PreparaGuiaDev(id_mesa, strtoint(IDTransferencia.text), id_tipoDocto);

         i := 0;

         idoc := GetCorrelativoDocto(id_tipoDocto) - ndocumentos;

         with ModuloBD.qSS_QueryRec do begin

            SQL.Clear;
            SQL.Add('update transferencia set ndocto=' + inttostr(idoc) +
              ',ID_OPERADOR=' + id_operador + ',HORA=' +
              QuotedStr(FormatDateTime('HH:nn', time)) +
              ',SUBIDA_CLOUD=0 where id_transferencia=' + IDTransferencia.text);

            try

              ExecSQL;

            except

            end;

         end;

         while (i < ndocumentos) do begin

            ImprimedoctoGuiaTransferencia(id_cliente, id_tipoDocto, idoc + i, 1, 0, id_mesa, 0, 1, '');

            Inc(i);

         end;

         if FrmMTransferencias.modo = 'Editar' then  begin

            s := 'delete from mesa where id_mesa='+inttostr(id_mesa);
            PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Eliminando Mesa:Guia');

            s := 'delete from docto_cliente where id_mesa='+inttostr(id_mesa);
            PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Eliminando Mesa:Guia');

            s := 'delete from detalle_docto_cliente where id_mesa='+inttostr(id_mesa);
            PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Eliminando Mesa:Guia');

         end;

      end;

      if FrmMTransferencias.modo = 'Nuevo' then begin

         gid_mov := id_mov;

         if   exp_excel.Checked
         then ExportaExcel(inttostr(id_mov), IDTransferencia.text);

      end
      else begin

         gid_mov := FrmMTransferencias.qSS_Qtransid_mov.asInteger;

         if   exp_excel.Checked
         then ExportaExcel(FrmMTransferencias.qSS_Qtransid_mov.AsString, FrmMTransferencias.qSS_Qtransid_transferencia.AsString);

      end;

      // aqui update a los campos para el centralizado. 04/09/2024

      s := 'update transferencia set id_comision='''+ID_COMISION_CENTRALIZADO+''', centralizado=1 '
          +'where id_transferencia='+IDTransferencia.text;

      PQueryADO(ModuloBD.qSS1, s, 'e', '');

      s := 'update detalle_transferencia set id_comision='''+ID_COMISION_CENTRALIZADO+''', centralizado=1 '
          +'where id_transferencia='+IDTransferencia.text;

      PQueryADO(ModuloBD.qSS1, s, 'e', '');


      ModuloBD.bd_sqlserver.CommitTrans;

      CHAceptada.Visible := True;

      Imprimir.Click;

      CHAceptada.Visible := False;


   except

      if ModuloBD.bd_sqlserver.InTransaction then begin

         ShowMessage('ADVERTENCIA: No se logro insertar la informaciòn en la base de datos.'
                     +chr(13)
                     +'Por favor, intente nuevamente.');

         ModuloBD.bd_sqlserver.RollbackTrans;

      end;

   end;

   Aceptar.Enabled:=True;

   self.Close;

end;

procedure TFrmTransferencias.BodegaDestinoChange(Sender: TObject);
var
  i: Integer;
begin

   for i := 1 to Indice
   do  A[i].Nombre := '';

   Busca.text := '';

   with ModuloBD.qSS_QueryRec do begin

      SQL.Clear;
      SQL.Add('select id_bodega from Bodega where nombre='''+BodegaDestino.text+'''');
      Open;

      bdestino := FieldByName('id_bodega').asInteger;

   end;

   for i := 1 to sgriddest.rowcount + 1 do begin

      sgriddest.rows[i].strings[0] := '';
      sgriddest.rows[i].strings[1] := '';
      sgriddest.rows[i].strings[2] := '';
      sgriddest.rows[i].strings[3] := '';

   end;

   sgriddest.rowcount := 2;
   i := 1;
   sgrid.rowcount := 2;

   with ModuloBD.qSS_QueryRec do begin

      SQL.Clear;
      SQL.Add('select id_bodega from Bodega where nombre='''+BodegaOrigen.text+'''');
      Open;

      borigen := FieldByName('id_bodega').asInteger;

      SQL.Clear;
      SQL.Add('select * from Stock_Bodega b,articulo a,unidad u, conversion_unid c where b.Id_Bodega='+inttostr(borigen)
             +' and b.id_articulo=a.id_articulo and c.id_articulo=a.id_articulo '
             +'and c.id_unid_inventario=u.id_unidad and a.activo=1 order by a.nombre');
      Open;

      first;

      while not Eof do begin

         if   (i > 1)
         then sgrid.rowcount := sgrid.rowcount + 1;

         fila := TstringList.Create;

         with fila do begin

            Add(FieldByName('id_articulo').AsString);
            Add(FieldByName('Nombre_1').AsString);
            Add(Format('%12.2f', [FieldByName('cantidad').AsFloat]));
            Add(FieldByName('Abrev').AsString);

         end;

         sgrid.rows[i] := fila;

         fila.free;

         i := i + 1;

         Next;

      end;

      Close;

   end;

end;

procedure TFrmTransferencias.BitBtn1Click(Sender: TObject);
var
  bodega: Integer;
  i: Integer;
begin

   for i := 1 to sgriddest.rowcount - 1 do begin

     if sgriddest.Cells[0, i] = sgrid.Cells[0, sgrid.Row] then
     begin
       ShowMessage('Ya existe el articulo: ' + sgrid.Cells[0, sgrid.Row]);
       Exit;
     end;

   end;

   if   sgrid.Cells[0, sgrid.Row] = ''
   then ShowMessage('No hay articulos para transferir')
   else
   if   (BodegaDestino.text = '') or (BodegaOrigen.text = '')
   then ShowMessage('Selecciona Bodega de Destino')
   else
   if   (BodegaDestino.text <> '') and (BodegaOrigen.text <> '') and (BodegaDestino.text <> BodegaOrigen.text)
   then sgrid.OnDblClick(Sender)
   else ShowMessage('No se puede Transferir a la Misma bodega');

   s := 'select id_bodega, merma from Bodega where nombre='''+BodegaDestino.text+'''';
   PQueryADO(ModuloBD.qSS, s, 'o', 'transferencia selec bodega');

   bdestino := ModuloBD.qSS.FieldByName('id_bodega').asInteger;

   s := 'delete from cingreso_bodega where id_articulo='+sgrid.Cells[0, sgrid.Row]
       +' and id_bodega=' + inttostr(bdestino);
   PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Eliminando Mesa:Guia');

   s := 'select id_centroingreso from centro_ingreso';
   ModuloBD.qSS_QPausa.Close;
   ModuloBD.qSS_QPausa.SQL.Clear;
   ModuloBD.qSS_QPausa.SQL.Add(s);
   ModuloBD.qSS_QPausa.Open;

   while not ModuloBD.qSS_QPausa.Eof do begin

      s := 'insert into cingreso_bodega (id_articulo,id_bodega,id_centroingreso) values ('
          +sgrid.Cells[0, sgrid.Row] + ','
          +inttostr(bdestino) + ','
          +ModuloBD.qSS_QPausa.FieldByName('id_centroingreso').AsString
          +')';
      PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Eliminando Mesa:Guia');

      ModuloBD.qSS_QPausa.Next;

   end;

end;

procedure TFrmTransferencias.ImprimirClick(Sender: TObject);
var

   s : string;

begin

	Application.CreateForm(TFrmRptTransfer, FrmRptTransfer);
	FrmRptTransfer.qSS_Query1.Close;

	FormatSettings.DateSeparator := '-';
	FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

	//if CHAceptada.Visible then begin

	if   FrmMTransferencias.modo <> 'Nuevo'
	then gid_mov := FrmMTransferencias.qSS_Qtransid_mov.asInteger;

	FrmRptTransfer.qrlabelidcd.Caption := IDTransferencia.text;

	if BodegaDestino.Text = 'MERMA' then begin

		s := 'select  distinct  a.id_articulo, m.id_mov,m.fecha,u.nombre unid,dm.cant, '
			 +'a.nombre,dm.borigen,dm.bdestino,dm.costounit,t.ID_MERMA,mr.TIPO '
			 +'from detmovart dm, movart m , articulo a, conversion_unid c, unidad u, transferencia t, merma mr '
			 +'where c.id_articulo=a.id_articulo and c.id_unid_inventario=u.id_unidad  '
			 +'and dm.id_articulo=a.id_articulo and dm.id_mov=m.id_mov '
			 +'and t.id_mov=m.id_mov and t.ID_MERMA=mr.ID_MERMA and m.id_mov='+IntToStr(gid_mov);

		FrmRptTransfer.qSS_Query1.SQL.Clear;
		FrmRptTransfer.qSS_Query1.SQL.Add(s);

	end
	else begin

		s := 'select  distinct  a.id_articulo, m.id_mov,m.fecha,u.nombre unid, dm.cant , '
			 +'a.nombre, dm.borigen,dm.bdestino, dm.costounit, 0 as ID_MERMA, ''No aplica'' as TIPO '
			 +'from detmovart dm, movart m , articulo a, conversion_unid c, unidad u '
			 +'where c.id_articulo=a.id_articulo and c.id_unid_inventario=u.id_unidad  '
			 +'and dm.id_articulo=a.id_articulo and dm.id_mov=m.id_mov '
			 +'and m.id_mov='+IntToStr(gid_mov);

		FrmRptTransfer.qSS_Query1.SQL.Clear;
		FrmRptTransfer.qSS_Query1.SQL.Add(s);

	end;

	FrmRptTransfer.qSS_Query1.Open;
	FrmRptTransfer.tSSTable1.Open;

	// BY HSB
	if FrmMTransferencias.modo = 'Nuevo' then begin

		if   Txt_comentario.text <> ''
		then FrmRptTransfer.QRLabelGlosa.Caption := 'COMENTARIO: ' + Txt_comentario.text;

	end
	else begin

		ModuloBD.qSS1.Close;
		ModuloBD.qSS1.SQL.text := 'select comentario from transferencia where id_transferencia=' + FrmMTransferencias.qSS_Qtransid_transferencia.AsString;
		ModuloBD.qSS1.Open;

		if   ModuloBD.qSS1.FieldByName('comentario').AsString <> ''
		then FrmRptTransfer.QRLabelGlosa.Caption := 'COMENTARIO: ' + ModuloBD.qSS1.FieldByName('comentario').AsString;

	end;

	FrmTransferencias.hide;

	if   FrmRptTransfer.QuickRep1.Available
	then FrmRptTransfer.QuickRep1.Preview
	else ShowMessage('Se produjo un error,por favor reintente otra vez ');

	FrmRptTransfer.tSSTable1.Close;
	FrmRptTransfer.qSS_Query1.Close;
	FrmRptTransfer.qSS_Query1.Filter := '';
	FrmRptTransfer.qSS_Query1.Filtered := False;

	FrmTransferencias.Visible := True;

	//end
	//else ShowMessage('Grabe los cambios antes de Imprimir');

	CHAceptada.Visible := False;
	FrmRptTransfer.QuickRep1.free;
	FrmRptTransfer.free;

end;

procedure TFrmTransferencias.Button2Click(Sender: TObject);
begin

  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.showmodal;
  FrmAyuda.Destroy;
  
end;

procedure TFrmTransferencias.IDTransferenciaExit(Sender: TObject);
var
  Code, i: Integer;
begin

   if IDTransferencia.text <> '' then begin

      Val(IDTransferencia.text, i, Code);

      if (Code <> 0) then begin

         IDTransferencia.SetFocus;
         ShowMessage('Debe ingresar un código de transferencia válido');

      end;

   end;

end;

function ExisteCodTransfer: Boolean;
begin
  ExisteCodTransfer := False;
  with ModuloBD.qSS_QueryRec do
  begin
    SQL.Clear;
    SQL.Add('select * from transferencia where id_transferencia=' +
      FrmTransferencias.IDTransferencia.text);
    Open;
    if not Eof then
      ExisteCodTransfer := True;
    SQL.Clear;
    SQL.Add('select * from transferenciaHist where id_transferencia=' +
      FrmTransferencias.IDTransferencia.text);
    Open;
    if not Eof then
      ExisteCodTransfer := True;
    Close;
  end;
end;

procedure TFrmTransferencias.BuscaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    sgrid.SetFocus;
end;

procedure TFrmTransferencias.BuscaChange(Sender: TObject);
var
  fila: TstringList;
  i: Integer;
  coma: String;
  Cantidad: real;
  s: string;
begin
  qSS_QBusca.Close;
  coma := char(39);
  sgrid.rowcount := 2;
  for i := 1 to sgrid.rowcount do
    sgrid.rows[i] := sgrid.rows[sgrid.rowcount];

  i := 1;
  sgrid.rowcount := 2;
  fila := TstringList.Create;
  with fila do
  begin
    Add('Código');
    Add('Nombre');
    Add('Cant');
    Add('Unidad');
  end;
  sgrid.rows[0] := fila;
  fila.free;

  with ModuloBD.qSS_QueryRec do
  begin
    SQL.Clear;
    SQL.Add('select id_bodega from Bodega where nombre=''' +
      BodegaOrigen.text + '''');
    Open;
    borigen := FieldByName('id_bodega').asInteger;
    Close;

    qSS_QBusca.Close;
    qSS_QBusca.SQL.Clear;
    if PorNombre.Checked then
    begin
      s := 'select * from Stock_Bodega b,articulo a,unidad u, conversion_unid c '
        + 'where b.Id_Bodega=' + inttostr(borigen) +
        ' and b.id_articulo=a.id_articulo and c.id_articulo=a.id_articulo ' +
        ' and a.activo=1 and c.id_unid_inventario=u.id_unidad ' +
        ' and upper(a.nombre) like ''%' + Busca.text +
        '%'' and a.activo=1 order by a.nombre';
    end;

    if PorCodigo.Checked then
    begin
      s := 'select * from Stock_Bodega b,articulo a,unidad u, conversion_unid c '
        + 'where b.Id_Bodega=' + inttostr(borigen) +
        ' and b.id_articulo=a.id_articulo and c.id_articulo=a.id_articulo ' +
        ' and a.activo=1 and c.id_unid_inventario=u.id_unidad ' +
        ' and a.id_articulo like ''' + Busca.text +
        '%'' and a.activo=1 order by a.nombre';
    end;
    qSS_QBusca.SQL.Add(s);
    qSS_QBusca.Open;

    if qSS_QBusca.recordcount = 0 then
    begin
      Busca.text := '';
      qSS_QBusca.Close;
      qSS_QBusca.SQL.Clear;
      s := 'select * from Stock_Bodega b,articulo a,unidad u, conversion_unid c '
        + 'where b.Id_Bodega=' + inttostr(borigen) +
        ' and b.id_articulo=a.id_articulo and c.id_articulo=a.id_articulo ' +
        ' and a.activo=1 and c.id_unid_inventario=u.id_unidad ' +
        ' and a.activo=1 order by a.nombre';
      qSS_QBusca.SQL.Add(s);
      qSS_QBusca.Open;
    end;

    qSS_QBusca.first;
    while not qSS_QBusca.Eof do
    begin
      if (i > 1) then
        sgrid.rowcount := sgrid.rowcount + 1;

      fila := TstringList.Create;
      with fila do
      begin
        Add(qSS_QBusca.FieldByName('id_articulo').AsString);
        Add(qSS_QBusca.FieldByName('Nombre_1').AsString);
        Cantidad := Transferencia_Temporal(qSS_QBusca.FieldByName('id_articulo')
          .AsString);
        Add(Format('%12.2f', [qSS_QBusca.FieldByName('cantidad').AsFloat -
          Cantidad]));
        Add(qSS_QBusca.FieldByName('Abrev').AsString);
      end;
      sgrid.rows[i] := fila;
      fila.free;
      i := i + 1;
      qSS_QBusca.Next;
    end;
  end;
end;

function TFrmTransferencias.ActuaArt(Cod: Integer; Nombre: String): real;
var
  i: Integer;
  Cant: real;
begin
  i := 1;
  Cant := 0;
  while i <= Indice do
  begin
    if (A[i].Nombre = Nombre) and (A[i].Id = Cod) then
    begin
      Cant := A[i].Cantidad;
      i := Indice + 100; // marca el fin del ciclo (MAL HECHO)
    end;
    Inc(i);
  end;
  ActuaArt := Cant;
end;

function TFrmTransferencias.Transferencia_Temporal(cod_articulo: string): real;
var
  i: Integer;
  Cant: real;
begin
  Cant := 0;
  For i := 1 to sgriddest.rowcount - 1 do
  begin
    If trim(sgriddest.Cells[0, i]) <> '' then
    begin
      If sgriddest.Cells[0, i] = cod_articulo then
        Cant := Cant + StrToFloat(sgriddest.Cells[2, i]);
    end;
  end;

  Result := Cant;
end;

procedure TFrmTransferencias.BodegaDestinoClick(Sender: TObject);
begin
  if (trim(BodegaOrigen.text) <> '') and
    (trim(BodegaOrigen.text) = trim(BodegaDestino.text)) then
  begin
    ShowMessage('Imposible hacer transferencias en la misma Bodega');
    BodegaDestino.ItemIndex := -1;
    BodegaDestino.SetFocus;
    Exit;
  end;

  Txt_comentario.text := '';
  Cb_merma.keyvalue := -1;
  s := 'select merma from bodega where nombre = ''' +
    trim(BodegaDestino.text) + '''';
  PQueryADO(ModuloBD.qSS3, s, 'o', 'buscando bodega de mermas');
  if ModuloBD.qSS3.FieldByName('merma').asInteger = 1 then
  begin
    qSS_QRazonMerma.Active := True;
    Cb_merma.Enabled := True;
  end
  else
  begin
    Cb_merma.Enabled := False;
    qSS_QRazonMerma.Active := False;
  end;
end;

procedure TFrmTransferencias.BodegaOrigenClick(Sender: TObject);
begin
  if (trim(BodegaDestino.text) <> '') and
    (trim(BodegaOrigen.text) = trim(BodegaDestino.text)) then
  begin
    ShowMessage('Imposible hacer transferencias en la misma Bodega');
    BodegaOrigen.ItemIndex := -1;
    BodegaOrigen.SetFocus;
    Exit;
  end;
end;

procedure TFrmTransferencias.Cb_mermaClick(Sender: TObject);
var
  s: string;
begin

  s := 'select comentario from merma where id_merma = ' +
    inttostr(Cb_merma.keyvalue);
  PQueryADO(ModuloBD.qSS3, s, 'o', 'buscando comentario para merma');
  if (not ModuloBD.qSS3.Eof) and
    (ModuloBD.qSS3.FieldByName('comentario').asInteger = 1) then
  begin
    Txt_comentario.Enabled := True;
    Txt_comentario.SetFocus;
  end
  else
  begin
    Txt_comentario.Enabled := True;
    Txt_comentario.text := '';
  end;

end;

procedure TFrmTransferencias.chkActivarCodigoBarraClick(Sender: TObject);
begin
  if chkActivarCodigoBarra.Checked = True then
  begin
    grpCodigoBarra.Enabled := True;
    lblCodigo.Enabled := True;
    txtCodigo.Enabled := True;
    btnEnter.Enabled := True;
    btnEnter.Default := True;
    txtCodigo.SetFocus;
  end
  else
  begin
    grpCodigoBarra.Enabled := False;
    lblCodigo.Enabled := False;
    txtCodigo.Enabled := False;
    btnEnter.Enabled := False;
    btnEnter.Default := False;
  end;
end;

procedure TFrmTransferencias.btnEnterClick(Sender: TObject);
var
  s: string;
begin
  // BUSCAR EL CODIGO DE BARRA
  s := 'SELECT id_articulo, nombre FROM articulo ' +
    'WHERE codigo_barra_uinventario=''' + trim(txtCodigo.text) +
    ''' and activo=1 ';
  PQueryADO(ModuloBD.qSS_Q2, s, 'o', 'Consulta código de barra');
  if ModuloBD.qSS_Q2.Eof then
  begin
    Application.MessageBox('¡Código de barra no existe!', 'Error',
      MB_ICONERROR);
    txtCodigo.text := '';
    txtCodigo.SetFocus;
    Exit;
  end;

  Busca.text := ModuloBD.qSS_Q2.FieldByName('nombre').AsString;
  txtCodigo.text := '';
  txtCodigo.SetFocus;

end;

end.
