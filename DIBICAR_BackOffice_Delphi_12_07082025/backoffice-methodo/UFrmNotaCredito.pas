unit UFrmNotaCredito;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, Grids, ExtCtrls, Db, System.Variants,
  Mask, Sndkey32, DBCtrls, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdHTTP, IdIOHandler, IdIOHandlerSocket,
  IdIOHandlerStack, IdSSL, IdSSLOpenSSL, Vcl.OleServer, ExcelXP, Data.Win.ADODB,
  Excel2000, cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters,
  Vcl.Menus, cxButtons;

type
  LlenaArrePrecio = record
    id_prod: string;
    Precio: string;
  end;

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

  TFrmNotaCredito = class(TForm)
    Eliminar: TcxButton;
    GroupBox1: TGroupBox;
    label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label13: TLabel;
    ndocto: TEdit;
    Prov: TEdit;
    CodProv: TEdit;
    Fecha: TDateTimePicker;
    Rut: TEdit;
    Dv: TEdit;
    eId_mov: TEdit;
    Label1: TLabel;
    total: TLabel;
    cbBodega: TComboBox;
    SgIngredientes: TStringGrid;
    sgc: TStringGrid;
    sImp1: TLabel;
    SImp2: TLabel;
    SubT: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    enc: TEdit;
    Label17: TLabel;
    gbNota: TGroupBox;
    rbCCantidad: TRadioButton;
    rbCPrecio: TRadioButton;
    GroupBox2: TGroupBox;
    Comentario: TLabel;
    Button1: TcxButton;
    txt_editabodega: TEdit;
    Flag: TLabel;
    GrillaBorra: TStringGrid;
    DescripcionNota: TLabel;
    Lbl_IdFactura: TLabel;
    DS_FACTURA: TDataSource;
    cbx_factura: TDBLookupComboBox;
    chkActivarCodigoBarra: TCheckBox;
    grpCodigoBarra: TGroupBox;
    lblCodigo: TLabel;
    txtCodigo: TEdit;
    btnEnter: TcxButton;
    chkIngresarCantidad: TCheckBox;
    Txt_FacturaProveedor: TEdit;
    txt_idfactura: TEdit;
    bt_agrega: TcxButton;
    IdSSLIOHandlerSocketOpenSSL1: TIdSSLIOHandlerSocketOpenSSL;
    GroupBox3: TGroupBox;
    bt_imprime: TcxButton;
    BtnProcesar: TcxButton;
    Volver: TcxButton;
    exp_excel: TCheckBox;
    Guardar: TSaveDialog;
    Excel: TExcelApplication;
    qSS_Qprov: TADOQuery;
    qSS_Q4: TADOQuery;
    qSS_Qlee: TADOQuery;
    tSSArticulo: TADOTable;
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
    qSS_QleeID_CONVERSION: TIntegerField;
    qSS_QleeID_ARTICULO: TIntegerField;
    qSS_QleeID_UNID_COMPRA: TIntegerField;
    qSS_QleeID_UNID_INVENTARIO: TIntegerField;
    qSS_QleeID_UNID_RECETA: TIntegerField;
    qSS_QleeINVXCOMPRA: TFloatField;
    qSS_QleeRECETAXINV: TFloatField;
    qSS_Qleeprecio: TBCDField;
    qSS_QleeSUBIDA_CLOUD: TIntegerField;
    qSS_QleeINVXUTILIZABLE: TFloatField;
    qSS_QleeID_UNIDAD: TIntegerField;
    qSS_QleeNOMBRE: TWideStringField;
    qSS_QleeABREV: TWideStringField;
    qSS_QleeSUBIDA_CLOUD_1: TIntegerField;
    qSS_QleeELIMINADO: TIntegerField;
    qSS_QleeID_ARTICULO_1: TAutoIncField;
    qSS_QleeNOMBRE_1: TWideStringField;
    qSS_Qleeprecio_1: TBCDField;
    qSS_QleeSINICIAL: TFloatField;
    qSS_QleeSMIN: TFloatField;
    qSS_QleeSMAX: TFloatField;
    qSS_QleeID_BODEGA: TIntegerField;
    qSS_QleeID_GRUPO: TIntegerField;
    qSS_QleeDESCRIPCION: TWideStringField;
    qSS_QleeSFINAL: TFloatField;
    qSS_QleePERIODO: TIntegerField;
    qSS_QleeMARCA: TIntegerField;
    qSS_QleeIMPUESTO1: TFloatField;
    qSS_QleeIMPUESTO2: TFloatField;
    qSS_Qleeactivo: TIntegerField;
    qSS_QleeULTPRECIO: TFloatField;
    qSS_QleeID_RECETA: TIntegerField;
    qSS_Qleecostoini: TBCDField;
    qSS_Qleecostoini_anterior: TBCDField;
    qSS_Qleeid_artpadre: TIntegerField;
    qSS_QleeCODIGO_BARRA_UCOMPRA: TWideStringField;
    qSS_QleeCODIGO_BARRA_UINVENTARIO: TWideStringField;
    qSS_QleeDIAS_REFRIGERADO: TIntegerField;
    qSS_QleeDIAS_DESCONGELACION: TIntegerField;
    qSS_QleeDIAS_CONGELACION: TIntegerField;
    qSS_QleeDIAS_SECO: TIntegerField;
    qSS_Qleecodigo_softland: TWideStringField;
    qSS_Qleeflete: TBCDField;
    qSS_QleeTRANSFORMADO: TIntegerField;
    qSS_Qleereduce_imp: TIntegerField;
    qSS_QleeSUBIDA_CLOUD_2: TIntegerField;
    qSS_QleeELIMINADO_1: TIntegerField;
    qSS_QleeDIAS_VENCIMIENTO: TIntegerField;
    qSS_Qprovid_proveedor: TAutoIncField;
    qSS_QprovRUT: TIntegerField;
    qSS_QprovDV: TWideStringField;
    qSS_QprovNOMBRE: TWideStringField;
    qSS_QprovGIRO: TWideStringField;
    qSS_QprovDIRECCION: TWideStringField;
    qSS_QprovCOMUNA: TWideStringField;
    qSS_QprovCIUDAD: TWideStringField;
    qSS_QprovTELEFONO_OP1: TWideStringField;
    qSS_QprovTELEFONO_OP2: TWideStringField;
    qSS_QprovFECHA_INGRESO: TWideStringField;
    qSS_QprovFECHA_MOD: TDateField;
    qSS_Qprovid_local: TIntegerField;
    qSS_QprovSUBIDA_CLOUD: TIntegerField;
    qSS_Q4id_factura: TAutoIncField;
    qSS_Q4glosa: TWideStringField;
    edglosa: TEdit;
    txtglosa: TLabel;
    Query3: TADOQuery;
    rbambas: TRadioButton;
    procedure SgIngredientesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure VolverClick(Sender: TObject);
    procedure CodProvExit(Sender: TObject);
    procedure UnidadChange(Sender: TObject);
    procedure SgIngredientesSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure FormActivate(Sender: TObject);
    procedure EliminarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BtnProcesarClick(Sender: TObject);
    procedure ProvExit(Sender: TObject);
    Function ValidaNota: Boolean;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure rbCPrecioClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure bt_imprimeClick(Sender: TObject);
    procedure rbCCantidadClick(Sender: TObject);
    procedure SgIngredientesKeyPress(Sender: TObject; var Key: Char);
    procedure SgIngredientesDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    Procedure LimpiaGrillas;
    Procedure InsertaEdicionNC(bo, bd, TipoMov: string;
      mov, id_movE, id_movO, id_articulo, TipoNota: Integer;
      PunitC, Costo, cant, Ultpreciox: real);
    Function FnCantidadAnterior(id: Integer): real;
    procedure chkActivarCodigoBarraClick(Sender: TObject);
    procedure txtCodigoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure chkIngresarCantidadClick(Sender: TObject);
    procedure btnEnterClick(Sender: TObject);
    procedure bt_agregaClick(Sender: TObject);
    Function ExisteEnFactura(id, factura: string): Boolean;
    Procedure RevisaGrillaEliminacion;
    Function ExisteEnFacturaRespaldo(id: string): Boolean;
    procedure cbx_facturaClick(Sender: TObject);
    Procedure LimpiaGrilla;
    procedure ndoctoKeyPress(Sender: TObject; var Key: Char);
    procedure SgIngredientesSetEditText(Sender: TObject; ACol, ARow: Integer;
      const Value: string);
    procedure rbambasClick(Sender: TObject);
  private
    { Private declarations }
  public

    Edicion: Boolean;
    id_movEdicion: Integer;
    tipo: string;
    Sw: Boolean;
    PRECIO_ORIGINAL: array [0 .. 500] of LlenaArrePrecio;
    ValImp1, ValImp2, Imp1, Imp2, Precio, SubImp1, SubImp2: real;
    { Public declarations }
    esNotaAjuste: Boolean;
    NACIMPRE, TipoNotaAjuste: Integer;
    recalcula: Boolean;
    pase: Boolean;

    Function ExportaExcel(npedido: String; idtra: string): Boolean;
    function LogNotAjuste(squery, detalle: string): Boolean;
    function LastId: Integer;
    function verificostock(idart, idbodega: string): real;

  end;

var
  FrmNotaCredito: TFrmNotaCredito;
  Sw, swok: Boolean;
  vTotal: real;
  IFOLIO_AJUSTE_BODEGA, FilPinta, ColPinta: Integer;
  MANDA_A_ELIMINAR: Boolean;

procedure ActTotales;
Procedure Operador_Transaccion(NAC: Integer;
  Head, ndocto, CodProv, total: string);

implementation

uses UFrmMArticulos, DmBD, UFrmMProv, UReceta, UFrmMSubRecetas, Shared, decgral, ufrmutilitarios,
  UFrmMNotaAjuste, Main, UFrmRptNotaCredito, FrmAlertaInvPausado;

{$R *.DFM}

Function TFrmNotaCredito.ExportaExcel(npedido: String; idtra: string): Boolean;
var
  s, s1: String;
  fila: Integer;
  Hoja: _WorkSheet;
  color: OleVariant;
  FileExterno: string;
  total: real;
begin

  FrmNotaCredito.Guardar.InitialDir := ExtractFilePath(ParamStr(0));

  s1 := 'select *, n.nc_ndocto,n.nc_fecha,p.nombre as n_proveedor from ' +
    'detmovart d, articulo a , conversion_unid c, unidad u, nota_credito n, proveedor p '
    + 'where a.id_articulo=d.id_articulo ' + 'and  c.id_articulo=a.id_articulo '
    + 'and u.id_unidad=c.id_unid_inventario ' + 'and n.id_notacredito = ' +
    npedido + ' and n.id_proveedor = p.id_proveedor ' +
    'and  d.id_mov= ' + idtra;

  ModuloBD.qSS_QExcel.Close;
  ModuloBD.qSS_QExcel.SQL.Clear;
  ModuloBD.qSS_QExcel.SQL.Add(s1);
  ModuloBD.qSS_QExcel.Open;

  if NACIMPRE = 5 then
  begin
    FrmNotaCredito.Guardar.FileName := 'Nota Credito N° ' + npedido + ' Mov ' +
      ModuloBD.qSS_QExcel.FieldByName('nc_ndocto').AsString + '.xlsx';
  end
  else
  begin
    FrmNotaCredito.Guardar.FileName := 'Ajuste Bodega N° ' + npedido + ' Mov ' +
      idtra + '.xlsx';

  end;

  if FrmNotaCredito.Guardar.Execute then
    FileExterno := FrmNotaCredito.Guardar.FileName;

  if FileExterno <> '' then
  begin

    FormatSettings.DateSeparator := '-';
    FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

    FrmNotaCredito.Excel.Connect;
    FrmNotaCredito.Excel.Workbooks.Add(NULL, 0);

    Hoja := FrmNotaCredito.Excel.Worksheets.Item[1] as _WorkSheet;
    Hoja.Name := 'Ajuste_Bodega ' + npedido;

    // Generar el encabezado del archivo excel y determino propiedades gráficas

    if NACIMPRE = 5 then
      Hoja.Cells.Item[1, 4] := 'Nota Credito N° ' +
        ModuloBD.qSS_QExcel.FieldByName('nc_ndocto').AsString
    else
      Hoja.Cells.Item[1, 4] := 'Nota Ajuste N° ' + npedido;

    Hoja.Range['C1', 'E1'].MergeCells := True;
    Hoja.Range['C1', 'E1'].Font.Size := 15;
    Hoja.Range['C1', 'E1'].Font.Bold := True;
    Hoja.Range['C1', 'E1'].Font.color := clBlack;

    Hoja.Cells.Item[2, 1] := 'Fecha Ingreso : ' +
      ModuloBD.qSS_QExcel.FieldByName('nc_fecha').AsString;
    Hoja.Range['A2', 'B2'].MergeCells := True;
    Hoja.Range['A2', 'B2'].Font.Bold := True;
    Hoja.Range['A2', 'B2'].Font.color := clBlack;

    Hoja.Cells.Item[3, 1] := 'Bodega : ' + ModuloBD.qSS_QExcel.FieldByName
      ('bdestino').AsString;
    Hoja.Range['A3', 'B3'].MergeCells := True;
    Hoja.Range['A3', 'B3'].Font.Bold := True;
    Hoja.Range['A3', 'B3'].Font.color := clBlack;

    Hoja.Cells.Item[4, 1] := 'N° Documento : ' + ModuloBD.qSS_QExcel.FieldByName
      ('nc_ndocto').AsString;
    Hoja.Range['A4', 'B4'].MergeCells := True;
    Hoja.Range['A4', 'B4'].Font.Bold := True;
    Hoja.Range['A4', 'B4'].Font.color := clBlack;

    Hoja.Cells.Item[5, 1] := 'Id Movimiento: ' + idtra;
    Hoja.Range['A5', 'B5'].MergeCells := True;
    Hoja.Range['A5', 'B5'].Font.Bold := True;
    Hoja.Range['A5', 'B5'].Font.color := clBlack;

    Hoja.Cells.Item[6, 1] := 'Proveedor : ' + ModuloBD.qSS_QExcel.FieldByName
      ('n_proveedor').AsString;
    Hoja.Range['A6', 'F6'].MergeCells := True;
    Hoja.Range['A6', 'F6'].Font.Bold := True;
    Hoja.Range['A6', 'F6'].Font.color := clBlack;

    Hoja.Cells.Item[7, 1] := 'Observación: Devolución Proveedor ';
    Hoja.Range['A7', 'F7'].MergeCells := True;
    Hoja.Range['A7', 'F7'].Font.Bold := True;
    Hoja.Range['A7', 'F7'].Font.color := clBlack;

    Hoja.Cells.Item[8, 1] := 'Nro.Folio: ' + inttostr(LastId) + '   Detalle: ' +
      Trim(edglosa.Text);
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

    s1 := 'select *, n.nc_ndocto,n.nc_fecha,p.nombre as n_proveedor from ' +
      'detmovart d, articulo a , conversion_unid c, unidad u, nota_credito n, proveedor p '
      + 'where a.id_articulo=d.id_articulo ' +
      'and  c.id_articulo=a.id_articulo ' +
      'and u.id_unidad=c.id_unid_inventario ' + 'and n.id_notacredito = ' +
      npedido + ' and n.id_proveedor = p.id_proveedor ' +
      'and  d.id_mov= ' + idtra;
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
        := xlLeft;
      Hoja.Cells.Item[fila, 3] := FormatFloat('0.00',
        abs(ModuloBD.qSS_QExcel.FieldByName('cant').Asfloat));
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
        ('costounit').AsString;
      Hoja.Range['E' + inttostr(fila), 'E' + inttostr(fila)
        ].Interior.color := color;
      Hoja.Range['E' + inttostr(fila), 'E' + inttostr(fila)].HorizontalAlignment
        := xlRight;
      Hoja.Cells.Item[fila, 6] :=
        FloatToStr(abs(ModuloBD.qSS_QExcel.FieldByName('total').Asfloat));
      total := total + abs(ModuloBD.qSS_QExcel.FieldByName('total').Asfloat);
      fila := fila + 1;
      ModuloBD.qSS_QExcel.Next;
    end;
    fila := fila + 1;
    Hoja.Cells.Item[fila, 5] := 'Total Neto ';
    Hoja.Cells.Item[fila, 5].Font.Bold := True;
    Hoja.Cells.Item[fila, 5].Font.Size := 13;
    Hoja.Range['E' + inttostr(fila), 'E' + inttostr(fila)].HorizontalAlignment
      := xlRight;
    Hoja.Cells.Item[fila, 6] := FloatToStr(total);
    Hoja.Cells.Item[fila, 6].Font.Bold := True;
    Hoja.Cells.Item[fila, 6].Font.Size := 13;
    Hoja.Range['F' + inttostr(fila), 'F' + inttostr(fila)].HorizontalAlignment
      := xlRight;

    FrmNotaCredito.Excel.ActiveWorkbook.SaveAs(FileExterno, EmptyParam,
      EmptyParam, EmptyParam, EmptyParam, EmptyParam, xlNoChange, EmptyParam,
      EmptyParam, EmptyParam, EmptyParam, 0);
    FrmNotaCredito.Excel.Quit;
    FrmNotaCredito.Excel.Disconnect;
  end;
end;

Function TFrmNotaCredito.FnCantidadAnterior(id: Integer): real;
var
  i: Integer;
  CantAnt, InvXCompra: real;
  s: string;
begin
  CantAnt := 0;
  For i := 1 to sgc.RowCount - 1 do
    if inttostr(id) = Trim(sgc.rows[i].strings[0]) then
    begin
      CantAnt := StrToFloatdef(sgc.rows[i].strings[2], 0);
    end;

  // Conversion a Unidades de Inventario
  s := 'select invxcompra from conversion_unid where id_articulo=' +
    inttostr(id);
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando InvXCompra');
  InvXCompra := ModuloBD.qSS.FieldByName('invxcompra').Asfloat;
  CantAnt := CantAnt * InvXCompra;
  // -----

  Result := CantAnt; // Retornando en Unidades de Inventario

end;

procedure TFrmNotaCredito.InsertaEdicionNC(bo, bd, TipoMov: string; mov, id_movE, id_movO, id_articulo, TipoNota: Integer; PunitC, Costo, cant, Ultpreciox: real);
var

   s, debe, haber : string;

   b_origen, b_destino, id_centro_ingreso, id_bodega: Integer;

   En_Stock, Saldo_en_bodega, xprecioart, xpreciounit, total, CostoAnt, CostoArt, impx, SaldoBodAnt, NuevoCPP, impuesto2,
   stockant, cantunid, costoactual: real;

begin

  // buscamos la linea a eliminar en DetMovArt
   s := 'select id_centroingreso, id_bodorigen, id_boddestino, id_bodega '
      + 'from detmovart where id_articulo = ' + inttostr(id_articulo)
      + ' and id_mov = ' + inttostr(id_movO);

   PQueryADO(ModuloBD.qSS, s, 'o', 'buscando datos en detmovart Elim.NC');

   b_origen          := ModuloBD.qSS.FieldByName('id_bodorigen').asinteger;
   b_destino         := ModuloBD.qSS.FieldByName('id_boddestino').asinteger;
   id_centro_ingreso := ModuloBD.qSS.FieldByName('id_centroingreso').asinteger;
   id_bodega         := ModuloBD.qSS.FieldByName('id_bodega').asinteger;

   // Obtengo Impuesto2 del articulo
   s := 'select impuesto2 from articulo where id_articulo=' + inttostr(id_articulo);

   PQueryADO(ModuloBD.qSS, s, 'o', 'buscando Impuesto2 en articulo');

   impuesto2 := (ModuloBD.qSS.FieldByName('impuesto2').Asfloat / 100) + 1;

   if TipoMov = 'ELIMINACION' then begin

      // nueva forma para obtener el valor de en stock. 02/05/2024

      s := 'SELECT SUM(cantidad) AS total_actual '
         + 'FROM stock_bodega WHERE id_bodega NOT IN (SELECT id_bodega FROM bodega WHERE merma = 1) '
         + 'and id_articulo = ' + IntToStr(id_articulo);

      PQueryADO(ModuloBD.qSS, s, 'o', '');

      En_Stock := ModuloBD.qSS.FieldByName('total_actual').AsFloat + Cant;

      Saldo_en_bodega := FnSaldoArtBod(id_articulo, id_bodega) + cant;

      SaldoBodAnt := FnSaldoArtBod(id_articulo, id_bodega);

   end
   else begin

      // nueva forma para obtener el valor de en stock. 02/05/2024

      s := 'SELECT SUM(cantidad) AS total_actual '
         + 'FROM stock_bodega WHERE id_bodega NOT IN (SELECT id_bodega FROM bodega WHERE merma=1) '
         + 'and id_articulo='+IntToStr(id_articulo);

      PQueryADO(ModuloBD.qSS, s, 'o', '');

      En_Stock := ModuloBD.qSS.FieldByName('total_actual').AsFloat;

      if TipoNota = 46 then begin // Edicion Notas de Credito x Precio

         Saldo_en_bodega := FnSaldoArtBod(id_articulo, id_bodega);
         SaldoBodAnt     := FnSaldoArtBod(id_articulo, id_bodega) - Cant;

         s := 'select costounitant from detmovart where id_mov='+IntToStr(id_movO)+' and id_articulo='+IntToStr(id_articulo);
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         Costo := ModuloBD.qSS.FieldByName('costounitant').AsFloat;

         if   PunitC < 0
         then PUnitC := PUnitC * -1;

         if   En_Stock <> 0
         then NuevoCPP := ((SaldoBodAnt * Costo) + ((PunitC * impuesto2) * cant)) / En_Stock
         else NuevoCPP := Costo;

         Costo := NuevoCPP;

      end
      else
      if TipoNota = 23 then begin // Edicion de Notas de Credito x Cantidad


         // para obtener el stock actualizado. 02/05/2024

         En_Stock := En_Stock + FnCantidadAnterior(id_articulo);

         stockant := En_Stock; // El StockRecalculado, es el stock anterior

         En_Stock := En_Stock + cant;

         // Cant, viene en NEGATIVO cuando ingresa al Procedure

         Saldo_en_bodega := FnSaldoArtBod(id_articulo, id_bodega) + cant + FnCantidadAnterior(id_articulo);

         SaldoBodAnt := FnSaldoArtBod(id_articulo, id_bodega) + FnCantidadAnterior(id_articulo);

         if   En_Stock <> 0
         then NuevoCPP := ((stockant * Costo) + ((PunitC * impuesto2) * cant)) / En_Stock
         else NuevoCPP := Costo;

         Costo := NuevoCPP;

      end
      else
      if TipoNota = 47 then begin

         Saldo_en_bodega := FnSaldoArtBod(id_articulo, id_bodega);

         SaldoBodAnt := FnSaldoArtBod(id_articulo, id_bodega);

         if   En_Stock <> 0
         then NuevoCPP := ((En_Stock * Costo) + ((PunitC * impuesto2) * cant)) / En_Stock
         else NuevoCPP := Costo;

         Costo := NuevoCPP;

      end
      else
      if TipoNota = 32 then begin

         En_Stock := En_Stock + cant;

         Saldo_en_bodega := FnSaldoArtBod(id_articulo, id_bodega) - FnCantidadAnterior(id_articulo) + cant;

         SaldoBodAnt := FnSaldoArtBod(id_articulo, id_bodega) - FnCantidadAnterior(id_articulo)

      end;

   end;

   total    := cant * Costo;
   CostoAnt := Costo;
   CostoArt := Costo;

   if mov > 0 then begin

      debe  := n2bd(cant);
      haber := '0';

   end
   else begin

      debe  := '0';
      haber := n2bd(cant * -1);

   end;

   if ((TipoNota = 46) or (TipoNota = 47)) and (TipoMov = 'EDICION') then begin

      debe  := '0';
      haber := '0';

   end;

   if   total < 0
   then total := total * -1;


   // BY HSB
   xpreciounit := PunitC;

   ModuloBD.qSS3.Close;
   ModuloBD.qSS3.SQL.Text := 'select impuesto2 from articulo where id_articulo=' + inttostr(id_articulo);
   ModuloBD.qSS3.Open;

   if (ModuloBD.qSS3.FieldByName('impuesto2').Asfloat <> 0) and (ModuloBD.qSS3.FieldByName('impuesto2').Asfloat <> NULL) then begin

      impx := 1 + (ModuloBD.qSS3.FieldByName('impuesto2').Asfloat / 100);
      xpreciounit := PunitC / impx;

   end;

   // BY HSB se actualiza costocpp en receta_ingrediente  y receta
   s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo='+inttostr(id_articulo);
   ModuloBD.qSS4.SQL.Clear;
   ModuloBD.qSS4.SQL.Add(s);
   ModuloBD.qSS4.Open;

   ModuloBD.qSS4.First;

   While not ModuloBD.qSS4.Eof do begin

      s := 'select RECETAXINV from conversion_unid where id_articulo=' + inttostr(id_articulo);
      ModuloBD.qSS2.SQL.Clear;
      ModuloBD.qSS2.SQL.Add(s);
      ModuloBD.qSS2.Open;

      cantunid    := ModuloBD.qSS4.FieldByName('cantidad').Asfloat / ModuloBD.qSS2.FieldByName('RECETAXINV').Asfloat;
      costoactual := PunitC * cantunid;

      ModuloBD.qryexecute.Close;
      ModuloBD.qryexecute.SQL.Text := 'update receta_ingrediente set costo='
                                     +n2bd(costoactual)
                                     +' where id_articulo=' + inttostr(id_articulo)
                                     +' and id_receta=' + inttostr(ModuloBD.qSS4.FieldByName('id_receta').asinteger);
      ModuloBD.qryexecute.ExecSQL;

      s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='
          +inttostr(ModuloBD.qSS4.FieldByName('id_receta').asinteger);
      ModuloBD.qSS2.SQL.Clear;
      ModuloBD.qSS2.SQL.Add(s);
      ModuloBD.qSS2.Open;

      ModuloBD.qryexecute.Close;
      ModuloBD.qryexecute.SQL.Text := 'update receta set costoporcion='
                                     +n2bd(ModuloBD.qSS2.FieldByName('elcostoporcion').Asfloat)
                                     +' where id_receta=' + inttostr(ModuloBD.qSS4.FieldByName('id_receta').asinteger);
      ModuloBD.qryexecute.ExecSQL;

      ModuloBD.qSS4.Next;

   end;

   // insercion en la demovart

   id_movEdicion := id_movE;

   s := 'insert into detMovArt (id_mov,id_tipo, nmov, id_articulo, PrecioUnit, cant, enstock, id_bodOrigen, id_bodDestino, '
      + 'mov, saldo, debe, haber, total, CostoUnitAnt, CostoUnit, StockAnt, id_bodega, id_centroingreso, borigen, bdestino,'
      + 'id_comision, centralizado) values ('
      + IntToStr(id_movE) + ', '
      + IntToStr(TipoNota) + ', '
      + IntToStr(id_movE) + ', ' // NMOV
      + IntToStr(id_articulo) + ', '
      + n2bd(PunitC) + ', '
      + n2bd(cant) + ', '
      + n2bd(En_Stock) + ', ' // enstock
      + IntToStr(b_origen) + ', '
      + IntToStr(b_destino) + ', '
      + IntToStr(mov) + ', '
      + FloatToStr(Saldo_en_bodega) + ', '
      + debe + ', '
      + haber + ', '
      + Format('%12.2f', [total]) + ', ' // total
      + Format('%12.2f', [CostoAnt]) + ', '
      + Format('%12.2f', [Costo]) + ', '
      + Format('%12.2f', [SaldoBodAnt]) + ', ' // Saldo Anterior en Bodega de Compra
      + IntToStr(id_bodega) + ', '
      + IntToStr(id_centro_ingreso) + ', '
      + '''[NC]-' + bo + ''', '
      + '''' + bd + ''','
      + '''' + ID_COMISION_CENTRALIZADO + ''','
      + '1)';


   LogNotAjuste(s, 'Proceso: Inserta en DetMovArt');

   PQueryADO(ModuloBD.qSS, s, 'e', 'Insertando en DetMovArt Elim.NCxCant');

   if TipoMov <> 'ELIMINACION' then begin

      s := 'update articulo set precio=' + Format('%12.2f', [Costo]) +
           ', ultprecio=' + Format('%12.2f', [PunitC]) +
           ', subida_cloud=0 where id_articulo=' + inttostr(id_articulo);
      PQueryADO(ModuloBD.qSS, s, 'e', 'Actualiza Precio del articulo');

   end;

   s := 'update stock_bodega set subida_cloud=0, cantidad = '
       +FloatToStr(Saldo_en_bodega)
       +' where id_articulo = ' + inttostr(id_articulo)
       +' and id_bodega = ' + inttostr(id_bodega);
   PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando en StockBodega Elim.NCxCant');

   s := 'update detmovart set cpp_recalculado = '
       +Format('%12.2f', [Costo]) + ','
       +' stock_total_oculto = ' + Format('%12.2f', [En_Stock])
       +' where id_mov = ' + inttostr(id_movE) + ' and id_articulo = ' + inttostr(id_articulo);

   LogNotAjuste(s, 'Proceso: Edicion en DetMovArt');

   PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando en CPP Elim.NCxCant');

end;


function TFrmNotaCredito.ExisteEnFacturaRespaldo(id: string): Boolean;
var

   i, Encontre: Integer;

begin

   Encontre := 0;

   for i := 1 to sgc.RowCount - 1 do
      if   Trim(id) = Trim(sgc.rows[i].strings[0])
      then Encontre := 1;

   if   Encontre = 0
   then Result := False
   else Result := True;

end;

function TFrmNotaCredito.ExisteEnFactura(id, factura: string): Boolean;
var

  s: string;

begin

   if   (id <> '') and (factura <> '')
   then begin

      s := 'select id_articulo from detalle_factura where id_articulo=' + id
          +' and id_factura=' + factura;
      PQueryADO(ModuloBD.qSS_QLlenaGr, s, 'o', 'Busca ARTICULO si existia en la FACTURA');

      if   ModuloBD.qSS_QLlenaGr.FieldByName('id_articulo').AsString = ''
      then Result := False
      else Result := True;

   end
   else Result := False;

end;

procedure TFrmNotaCredito.SgIngredientesKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var

   code, Cont, j, FilaActual : integer;

   vTotal, aux, A, InvXCompra, PrecioNeto, i, tmp2, Valor, FTotal, vSubtotal, vIMp1,
   vImp2, ImpuestoCorre, precioCompra, SubTotalDescto, vSubTotDescto, vSubTotalSD : real;

   sborigen, coma, s, tmp: string;

   Sw3: Boolean;

begin

   if   (Key in [VK_TAB]) and ((SgIngredientes.col = 1))
   and  (SgIngredientes.rows[SgIngredientes.Row].strings[1] <> '')
   then Sw3 := False;


   if (Key in [VK_TAB]) and (SgIngredientes.col >= 2) then begin

      if (TipoNotaAjuste = NOTA_CREDITO) or (TipoNotaAjuste = NOTA_DEBITO) then begin

         tmp2 := StrToFloatdef(SgIngredientes.Cells[2, SgIngredientes.Row], 0);

         if tmp2 = 0 then begin

            showmessage('Sólo se permiten números mayor a Cero');
            SgIngredientes.Cells[2, SgIngredientes.Row] := '0';
            SgIngredientes.col := 1;
            exit;

         end;

      end;

      if   SgIngredientes.rows[SgIngredientes.Row].strings[2] <> ''
      then SgIngredientes.Cells[2, SgIngredientes.Row] := Format('%12.2f', [StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row].strings[2], 0)]);

      val(SgIngredientes.rows[SgIngredientes.Row].strings[2], A, code);

      if code <> 0 then begin

         showmessage('Sólo se permiten números mayor a Cero');
         SgIngredientes.Cells[2, SgIngredientes.Row] := '0';
         SgIngredientes.col := 2;
         exit;

      end;

      if   (SgIngredientes.rows[SgIngredientes.Row].strings[2] = '0')
      and  (FrmNotaCredito.caption <> 'Ajustes Bodega') then begin

         showmessage('Sólo se permiten números mayor a Cero');
         SgIngredientes.rows[SgIngredientes.Row].strings[2] := '0';
         SgIngredientes.col := 2;

         exit;

      end

   end;

   Sw3 := True;

   coma := Char(39);

   if (CodProv.Text <= '') and (FrmNotaCredito.TipoNotaAjuste <> 8) then begin

      showmessage('Elija un proveedor');
      SgIngredientes.rows[SgIngredientes.Row].Clear;
      SgIngredientes.col := 0;
      CodProv.SetFocus;
      exit;

   end;

   if (Key in [VK_TAB]) and ((SgIngredientes.col = 0)) then

   if (CodProv.Text <= '') and (FrmNotaCredito.TipoNotaAjuste <> 8) then begin

         showmessage('Elija un proveedor');
         SgIngredientes.rows[SgIngredientes.Row].Clear;
         SgIngredientes.col := 0;
         CodProv.SetFocus;
         exit;

   end;

   if (Key in [VK_TAB]) and ((SgIngredientes.col = 0)) then begin

      val(SgIngredientes.rows[SgIngredientes.Row].strings[0], i, code);

      if (code = 0) then begin // BUSCA POR CODIGO

         // BY HSB
         if articuloinactivo(SgIngredientes.rows[SgIngredientes.Row].strings[0]) then begin

            SgIngredientes.rows[SgIngredientes.Row].strings[1] := '';
            showmessage('El articulo esta inactivo!.');
            exit;

         end;

         if FrmNotaCredito.TipoNotaAjuste <> 8 then

         if not(ExisteEnFactura(SgIngredientes.rows[SgIngredientes.Row].strings[0], txt_idfactura.Text)) then begin

               showmessage('No puede agregar este articulo, porque no se encuentra en la factura');
               SgIngredientes.rows[SgIngredientes.Row].Clear;
               SgIngredientes.col := 0;
               SgIngredientes.SetFocus;
               exit;

         end;

         tSSArticulo.Open;

         tSSArticulo.First;

         while not(tSSArticulo.Eof) and Sw3 do begin

            if tSSArticuloID_ARTICULO.AsString = SgIngredientes.rows[SgIngredientes.Row].strings[0] then begin

               // si es credito cantidad, precio, debito use unid compra
               if not(esNotaAjuste) then begin

                  qSS_Qlee.Close;
                  qSS_Qlee.SQL.Clear;
                  qSS_Qlee.SQL.Add('select * from conversion_unid c,unidad u, articulo ar '
                                  +' where c.id_articulo=' + tSSArticuloID_ARTICULO.AsString
                                  +' and id_unid_compra=id_unidad ');
                  qSS_Qlee.Open;

                  SgIngredientes.rows[SgIngredientes.Row].strings[3] := Format('%12.2f', [StrToFloatdef(n2bd(tSSArticuloULTPRECIO.Asfloat), 0)]);

               end
               else begin // sino, use la unid de inventario

                  qSS_Qlee.Close;
                  qSS_Qlee.SQL.Clear;
                  qSS_Qlee.SQL.Add('select * from conversion_unid c,unidad u, articulo ar '
                                  +' where c.id_articulo=' + tSSArticuloID_ARTICULO.AsString
                                  +' and ar.activo=1 and c.id_unid_inventario=u.id_unidad');
                  qSS_Qlee.Open;

                  Precio := tSSArticuloprecio.Asfloat;

                  // se decidio mostrar en la grilla el ultimo PPP 25/04/2008. Alex
                  ImpuestoCorre := 1 + (tSSArticuloIMPUESTO2.Asfloat / 100);
                  precioCompra := tSSArticuloULTPRECIO.Asfloat / ImpuestoCorre;

                  // By HSB
                  SgIngredientes.rows[SgIngredientes.Row].strings[3] := Format('%12.2f', [StrToFloatdef(n2bd(tSSArticuloULTPRECIO.Asfloat), 0)]);

                  PRECIO_ORIGINAL[SgIngredientes.Row].id_prod := tSSArticuloID_ARTICULO.AsString;
                  PRECIO_ORIGINAL[SgIngredientes.Row].Precio := Format('%12.2f', [StrToFloatdef(n2bd(Precio), 0)]);

               end;

               SgIngredientes.rows[SgIngredientes.Row].strings[0] := tSSArticuloID_ARTICULO.AsString;
               SgIngredientes.rows[SgIngredientes.Row].strings[1] := tSSArticuloNOMBRE.AsString;

               Precio := tSSArticuloULTPRECIO.Asfloat / FninvxcompArt(tSSArticuloID_ARTICULO.asinteger);

               Imp1 := (tSSArticuloIMPUESTO1.Asfloat);
               Imp2 := (tSSArticuloIMPUESTO2.Asfloat);

               SgIngredientes.rows[SgIngredientes.Row].strings[4] := qSS_QleeABREV.AsString;

               SgIngredientes.col := 2;

               Sw3 := False;
               Sw := True;

            end
            else tSSArticulo.Next;

         end;

         tSSArticulo.Close;

         if   Sw3
         then FrmMArticulos.ShowModal;

         if Sw = False then begin

            SgIngredientes.col := 0;
            Imp1 := 0;
            Imp2 := 0;
            Precio := 0;

         end
         else begin

            Imp1 := Imp1 / 100;
            Imp2 := Imp2 / 100;

         end;

         if   (Key in [VK_TAB])
         then SgIngredientes.col := 1
         else SgIngredientes.col := 2;

      end
      else
      if (code <> 0) and (SgIngredientes.rows[SgIngredientes.Row].strings[0] <> '') then begin // BUSCANDO POR NOMBRE

              showmessage('Ingrese Sólo Números, y Mayores que Cero');
              SgIngredientes.rows[SgIngredientes.Row].strings[0] := '';
              SgIngredientes.col := 0;

      end;

      Cont := 0;
      FilaActual := SgIngredientes.Row;
      for j := 1 to SgIngredientes.RowCount - 1 do

      if   Trim(SgIngredientes.rows[FilaActual].strings[0]) = Trim(SgIngredientes.rows[j].strings[0])
      then Cont := Cont + 1;

      if Cont > 1 then begin

         showmessage('Este Artículo, ya fue ingresado en el'
                    +chr(13)
                    +'detalle de la ' + DescripcionNota.caption
                    +'. Favor Corriga el problema'
                    +chr(13)
                    +'eliminando la FILA resaltada.!!');

         Eliminar.SetFocus;

         FilPinta := SgIngredientes.Row; // Fila a pinta en ROJO x Error
         ColPinta := 0;
         SgIngredientes.Repaint;
         SgIngredientes.col := 0;

         MANDA_A_ELIMINAR := True;

         exit;

      end;

   end;

   if (Key in [VK_TAB]) and ((SgIngredientes.col = 1)) and (Sw = False) then begin

      if (SgIngredientes.rows[SgIngredientes.Row].strings[1] <> '') then begin

         tSSArticulo.Open;
         tSSArticulo.First;

         while (not tSSArticulo.Eof) and Sw3 do begin

            if UpperCase(tSSArticuloNOMBRE.AsString) = UpperCase(SgIngredientes.rows[SgIngredientes.Row].strings[1]) then begin

               SgIngredientes.rows[SgIngredientes.Row].strings[0] := tSSArticuloID_ARTICULO.AsString;
               SgIngredientes.rows[SgIngredientes.Row].strings[1] := tSSArticuloNOMBRE.AsString;

               if (TipoNotaAjuste = NOTA_CREDITO) or (TipoNotaAjuste = NOTA_DEBITO) then begin

                  FrmNotaCredito.qSS_Qlee.Close;
                  FrmNotaCredito.qSS_Qlee.SQL.Clear;
                  qSS_Qlee.SQL.Add('select * from conversion_unid c,unidad u, articulo ar '
                                  +'where c.id_articulo=' + SgIngredientes.rows[SgIngredientes.Row].strings[0]
                                  +' and c.ID_ARTICULO=ar.ID_ARTICULO '
                                  +'and id_unid_compra=id_unidad');
                  FrmNotaCredito.qSS_Qlee.Open;

               end
               else begin // sino, use la unid de inventario

                  FrmNotaCredito.qSS_Qlee.Close;
                  FrmNotaCredito.qSS_Qlee.SQL.Clear;
                  qSS_Qlee.SQL.Add('select * from conversion_unid c,unidad u, articulo ar '
                                  +' where c.id_articulo=' + SgIngredientes.rows[SgIngredientes.Row].strings[0]
                                  +' and id_unid_inventario=id_unidad');
                  FrmNotaCredito.qSS_Qlee.Open;

               end;

               // si es credito cantidad, precio, debito use unid compra
               if (TipoNotaAjuste = NOTA_CREDITO) or (TipoNotaAjuste = NOTA_DEBITO) then begin

                  SgIngredientes.rows[SgIngredientes.Row].strings[3] := Format('%12.2f', [tSSArticuloprecio.Asfloat]);

               end
               else begin // sino, use la unid de inventario

                  s := 'select invxcompra from articulo,conversion_unid where articulo.id_articulo='+tSSArticuloID_ARTICULO.AsString
                      +' and articulo.id_articulo=conversion_unid.id_articulo';
                  PQueryADO(ModuloBD.qSS, s, 'o', 'NotaAjusteArt');

                  if   not ModuloBD.qSS.Eof
                  then InvXCompra := ModuloBD.qSS.FieldByName('invxcompra').Asfloat
                  else InvXCompra := StrToFloatdef('1.0', 0);

                  ImpuestoCorre := 1 + (tSSArticuloIMPUESTO2.Asfloat / 100);

                  SgIngredientes.rows[SgIngredientes.Row].strings[3] := Format('%12.2f', [StrToFloatdef(n2bd(tSSArticuloprecio.Asfloat / ImpuestoCorre), 0)]);
                  PRECIO_ORIGINAL[SgIngredientes.Row].id_prod := tSSArticuloID_ARTICULO.AsString;
                  PRECIO_ORIGINAL[SgIngredientes.Row].Precio := Format('%12.2f', [StrToFloatdef(n2bd(tSSArticuloULTPRECIO.Asfloat / InvXCompra), 0)]);

               end;

               SgIngredientes.col := 1;
               Imp1 := (tSSArticuloIMPUESTO1.Asfloat);
               Imp2 := (tSSArticuloIMPUESTO2.Asfloat);
               Precio := tSSArticuloULTPRECIO.Asfloat;

               Sw := True;
               Sw3 := False;

            end
            else tSSArticulo.Next;

         end;

         tSSArticulo.Close;

         if Sw3 then begin

            Application.CreateForm(TFrmMArticulos, FrmMArticulos);

            FrmMArticulos.EPatron.Text := SgIngredientes.rows[SgIngredientes.Row].strings[1];

            // 14/09/2023
            VALIDA_SINICIAL := True;

            if CREACION_ARTICULOS_DOC = False then begin

               FrmMArticulos.Nuevo.Enabled := False;
               FrmMArticulos.Editar.Enabled := False;
               FrmMArticulos.Borrar.Enabled := False;
               FrmMArticulos.Nuevo1.Enabled := False;
               FrmMArticulos.Editar1.Enabled := False;
               FrmMArticulos.Borrar1.Enabled := False;

            end
            else
            if CREACION_ARTICULOS_DOC = True then begin

                    VALIDA_SINICIAL := False;
                    FrmMArticulos.Nuevo.Enabled := True;
                    FrmMArticulos.Editar.Enabled := False;
                    FrmMArticulos.Borrar.Enabled := False;
                    FrmMArticulos.Nuevo1.Enabled := True;
                    FrmMArticulos.Editar1.Enabled := False;
                    FrmMArticulos.Borrar1.Enabled := False;

            end;

            FrmMArticulos.ShowModal;
            FrmMArticulos.EPatron.Text := '';

         end;

         if Sw = False then begin

            SgIngredientes.col := SgIngredientes.col - 1;
            Imp1 := 0;
            Imp2 := 0;
            Precio := 0;

         end
         else begin

            Imp1 := Imp1 / 100;
            Imp2 := Imp2 / 100;

         end;

      end;

      if   (SgIngredientes.rows[SgIngredientes.Row].strings[0] = '') and
           (SgIngredientes.rows[SgIngredientes.Row].strings[1] = '')
      then exit;

      if FrmNotaCredito.TipoNotaAjuste <> 8 then

      if not(ExisteEnFactura(SgIngredientes.rows[SgIngredientes.Row].strings[0], txt_idfactura.Text)) then begin

         showmessage('No puede agregar este articulo, porque no se encuentra en la factura');
         SgIngredientes.rows[SgIngredientes.Row].Clear;
         SgIngredientes.col := 0;
         SgIngredientes.SetFocus;

         exit;

      end;

      Cont := 0;
      FilaActual := SgIngredientes.Row;

      for j := 1 to SgIngredientes.RowCount - 1 do

      if   Trim(SgIngredientes.rows[FilaActual].strings[0]) = Trim(SgIngredientes.rows[j].strings[0])
      then Cont := Cont + 1;

      if Cont > 1 then begin

         showmessage('Este Artículo, ya fue ingresado en el'
                    +chr(13)
                    +'detalle de la ' + DescripcionNota.caption
                    +'. Favor Corriga el problema'
                    +chr(13)
                    +'eliminando la FILA resaltada.!!');

         Eliminar.SetFocus;

         FilPinta := SgIngredientes.Row; // Fila a pinta en ROJO x Error
         ColPinta := 0;
         SgIngredientes.Repaint;
         SgIngredientes.col := 0;
         MANDA_A_ELIMINAR := True;

         exit;

      end;

   end;

   if   (Key in [VK_TAB]) and (SgIngredientes.col = 2)
   and  (SgIngredientes.rows[SgIngredientes.Row].strings[2] <> '') then begin

      SgIngredientes.rows[SgIngredientes.Row].strings[2] := s2sn(SgIngredientes.rows[SgIngredientes.Row].strings[2]);

      val(SgIngredientes.rows[SgIngredientes.Row].strings[2], A, code);

      if ((code <> 0) and (SgIngredientes.rows[SgIngredientes.Row].strings[2] <> '')) then begin

         showmessage('Debe Ingresar valor numérico');
         SgIngredientes.rows[SgIngredientes.Row].strings[2] := '';
         SgIngredientes.col := 1;

         exit;

      end
      else SgIngredientes.col := 2;

      // BY HSB cargo la diferencia
      s := 'select id_bodega from Bodega where nombre=''' + cbBodega.Text + '''';
      PQueryADO(ModuloBD.qSS, s, 'o', 'Nota de ajuste:');

      sborigen := inttostr(ModuloBD.qSS.FieldByName('id_bodega').asinteger);

      SgIngredientes.rows[SgIngredientes.Row].strings[8] := FormatFloat('0.00', verificostock(SgIngredientes.rows[SgIngredientes.Row].strings[0], sborigen)
                                                                                              - strtofloat(SgIngredientes.rows[SgIngredientes.Row].strings[2]));

      if SgIngredientes.rows[SgIngredientes.Row].strings[5] <> '0' then begin

         SubTotalDescto := strtofloat(SgIngredientes.rows[SgIngredientes.Row].strings[2]) * strtofloat(SgIngredientes.rows[SgIngredientes.Row].strings[3]);

         SgIngredientes.rows[SgIngredientes.Row].strings[6] := FormatFloat('0.00',(SubTotalDescto*strtofloat(SgIngredientes.rows[SgIngredientes.Row].strings[5])/100));

      end;



   end;

   if (Key in [VK_TAB]) and (SgIngredientes.col = 3) then begin

      val(SgIngredientes.rows[SgIngredientes.Row].strings[3], A, code);

      if (code <> 0) and (Trim(SgIngredientes.rows[SgIngredientes.Row].strings[3]) = '') then begin

         showmessage('Debe Ingresar un Precio numérico');
         SgIngredientes.rows[SgIngredientes.Row].strings[3] := '';
         SgIngredientes.col := 2;

         exit;

      end
      else
      if   (Key in [VK_TAB])
      then SgIngredientes.col := 10 // originalmente 3, cambio 03/04/2008
      else SgIngredientes.col := 8;

   end;

   if   ((Key in [VK_TAB]) and (SgIngredientes.col = 1)) and (Sw = False)
   then SgIngredientes.col := SgIngredientes.col - 1;

   if   (Key in [VK_TAB]) and (SgIngredientes.rows[SgIngredientes.Row].strings[3] <> '')
   and  (Sw = True) and (SgIngredientes.rows[SgIngredientes.Row].strings[2] <> '') then begin

      Sw := False;

      // si es credito cantidad, precio, debito use unid compra
      if (TipoNotaAjuste = NOTA_CREDITO) or (TipoNotaAjuste = NOTA_DEBITO) then begin

         FrmNotaCredito.qSS_Qlee.Close;
         FrmNotaCredito.qSS_Qlee.SQL.Clear;

         qSS_Qlee.SQL.Add('select * from conversion_unid c,unidad u,articulo ar '
                         +' where c.id_articulo=' + SgIngredientes.rows[SgIngredientes.Row].strings[0]
                         +' and id_unid_compra=id_unidad');

         FrmNotaCredito.qSS_Qlee.Open;

      end
      else begin // sino, use la unid de inventario

         FrmNotaCredito.qSS_Qlee.Close;
         FrmNotaCredito.qSS_Qlee.SQL.Clear;

         qSS_Qlee.SQL.Add('select * from conversion_unid c,unidad u, articulo ar '
                         +' where c.id_articulo=' + SgIngredientes.rows[SgIngredientes.Row].strings[0]
                         +' and id_unid_inventario=id_unidad');

         FrmNotaCredito.qSS_Qlee.Open;

      end;

      SgIngredientes.rows[SgIngredientes.Row].strings[4] := qSS_QleeNOMBRE.AsString;

      if   SgIngredientes.rows[SgIngredientes.RowCount].strings[0] <> ''
      then SgIngredientes.RowCount := SgIngredientes.RowCount + 1;

      SgIngredientes.col := 2; // originalmente 7, cambio 03/04/2008

   end
   else
   if   (Key in [VK_TAB]) and (SgIngredientes.col = 5) and (Sw = False)
   and  (SgIngredientes.rows[SgIngredientes.Row].strings[4] = '')
   then SgIngredientes.col := SgIngredientes.col - 1;

   if   (Key in [VK_TAB])
   and  ((SgIngredientes.rows[SgIngredientes.Row].strings[2] <> '')
   and  (SgIngredientes.rows[SgIngredientes.Row].strings[1] <> ''))
   and  ((SgIngredientes.rows[SgIngredientes.Row].strings[3] <> '')
   and  (SgIngredientes.rows[SgIngredientes.Row].strings[4] <> ''))
   then begin

      s := 'select impuesto1, impuesto2 from articulo where id_articulo='+SgIngredientes.rows[SgIngredientes.Row].strings[0];
      PQueryADO(ModuloBD.qSS, s, 'o', 'Proceso Recetas:');

      if not ModuloBD.qSS.Eof then begin

         Imp1 := ModuloBD.qSS.FieldByName('impuesto1').Asfloat / 100;
         Imp2 := ModuloBD.qSS.FieldByName('impuesto2').Asfloat / 100;

      end;

      SgIngredientes.rows[SgIngredientes.Row].strings[2] := s2sn(SgIngredientes.rows[SgIngredientes.Row].strings[2]);

      val(SgIngredientes.rows[SgIngredientes.Row].strings[2], aux, code);

      if ((code <> 0) and (SgIngredientes.rows[SgIngredientes.Row].strings[2] <> '')) then begin

         showmessage('Debe Ingresar un valor Numérico, y Mayor que Cero');
         SgIngredientes.rows[SgIngredientes.Row].strings[2] := '';
         SgIngredientes.col := 1;
         exit;

      end;

      code := 0;

      if (SgIngredientes.rows[SgIngredientes.Row].strings[3] <> '-') then begin

         val(FloatToStr(StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row].strings[3], 0)), vTotal, code);

         if ((code <> 0) and (SgIngredientes.rows[SgIngredientes.Row].strings[3] <> '')) then begin

            showmessage('Debe Ingresar un Precio numérico');
            SgIngredientes.rows[SgIngredientes.Row].strings[3] := '';
            SgIngredientes.col := 2;
            exit;

         end;

         aux := StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row].strings[2], 0);
         vTotal := StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row].strings[3], 0);

         if SgIngredientes.rows[SgIngredientes.Row].strings[5] <> '0' then begin

            if (rbCPrecio.Checked) or (rbAmbas.Checked) then begin

                vSubTotalSD := StrToFloat(SgIngredientes.rows[SgIngredientes.Row].strings[2])*StrToFloat(SgIngredientes.rows[SgIngredientes.Row].strings[3]);

                vSubTotDescto := (vSubTotalSD * StrToFloat(SgIngredientes.rows[SgIngredientes.Row].strings[5])) / 100;

                SgIngredientes.rows[SgIngredientes.Row].strings[6] := Format('%12.2f', [vSubTotDescto]);

            end
            else vSubTotDescto := StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row].strings[6], 0)

         end
         else vSubTotDescto := 0;

         SgIngredientes.rows[SgIngredientes.Row].strings[8] := Format('%12.2f', [(vTotal * aux) - vSubTotDescto]);
         SgIngredientes.rows[SgIngredientes.Row].strings[9] := Format('%12.2f', [((vTotal * aux) - vSubTotDescto) * Imp1]);
         SgIngredientes.rows[SgIngredientes.Row].strings[10] := Format('%12.2f', [((vTotal * aux) - vSubTotDescto) * Imp2]);

         ActTotales;

      end;

   end;

   if   (SgIngredientes.col = 10) and (chkActivarCodigoBarra.Checked)
   then txtCodigo.SetFocus; // Para dejar el FOCO en el text de codigo de barra


   if   (SgIngredientes.col = 10) and not(chkActivarCodigoBarra.Checked)
   then bt_agrega.SetFocus; // Para dejar el FOCO en el boton de agregrar nueva fila


end;

procedure ActTotales;
var

   i: Integer;
   vIMp1, vImp2, vDescto, vRecargo : real;

begin

   vTotal  := 0;
   vDescto := 0;
   vRecargo:= 0;
   vIMp1   := 0;
   vImp2   := 0;

   with FrmNotaCredito.SgIngredientes do
   begin

      for i := 1 to RowCount - 1 do begin

         if   (Cells[6, i] <> '')
         then vDescto := vDescto + StrToFloatdef(Cells[6, i], 0);

         if   (Cells[7, i] <> '')
         then vRecargo := vRecargo + StrToFloatdef(Cells[7, i], 0);

         if   (Cells[8, i] <> '')
         then vTotal := vTotal + StrToFloatdef(Cells[8, i], 0);

         if   (Cells[9, i] <> '')
         then vIMp1 := vIMp1 + StrToFloatdef(Cells[9, i], 0);

         if   (Cells[10, i] <> '')
         then vImp2 := vImp2 + StrToFloatdef(Cells[10, i], 0);

      end;

   end;

   FrmNotaCredito.SubT.caption   := FormatFloat('0', vTotal);
   FrmNotaCredito.sImp1.caption  := FormatFloat('0', vIMp1);
   FrmNotaCredito.SImp2.caption  := FormatFloat('0', vImp2);

   FrmNotaCredito.total.caption := FormatFloat('0', vTotal + vIMp1 + vImp2);

end;

procedure SetProveedor;
var

  RutAux: String;
  vRut, dvRut: array [0 .. 9] of Char;

begin

  with FrmNotaCredito do
  begin

     CodProv.Text := qSS_Qprov.FieldByName('id_proveedor').AsString;
     Prov.Text := qSS_Qprov.FieldByName('nombre').AsString;
     Rut.Text := qSS_Qprov.FieldByName('Rut').AsString;
     Rut.Enabled := True;
     Dv.Text := qSS_Qprov.FieldByName('dv').AsString;

    ndocto.SetFocus;

  end;

end;

procedure TFrmNotaCredito.VolverClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmNotaCredito.CodProvExit(Sender: TObject);
var
  code, i: Integer;
  s: string;
begin

   if CodProv.Text <> '' then begin

      val(CodProv.Text, i, code);

      if (code <> 0) and (CodProv.Text <> '') then begin

         showmessage('Ingrese solo numeros');
         CodProv.SetFocus;
         exit;

      end
      else begin

         qSS_Qprov.Close;
         qSS_Qprov.SQL.Text := 'select * from proveedor where id_Proveedor = ' + CodProv.Text;
         qSS_Qprov.Open;

         if (qSS_Qprov.RecordCount > 0) and (CodProv.Text <> '') then begin

            // SetProveedor;
            CodProv.Text := qSS_Qprov.FieldByName('id_proveedor').AsString;
            Prov.Text    := qSS_Qprov.FieldByName('nombre').AsString;
            Rut.Text     := qSS_Qprov.FieldByName('Rut').AsString;
            Rut.Enabled  := True;
            Dv.Text      := qSS_Qprov.FieldByName('dv').AsString;

            ndocto.SetFocus;

         end
         else begin

            CodProv.Clear;

            FormMProv.qSS_Qprov.Close;
            FormMProv.qSS_Qprov.SQL.Text := 'select * from proveedor order by Id_Proveedor';
            FormMProv.qSS_Qprov.Open;

            FormMProv.ShowModal;

            SetProveedor;

            if   CodProv.Text <> ''
            then ndocto.SetFocus

         end;

      end;

      if CodProv.Text <> '' then begin

         s := 'select f.id_factura, CONCAT(''N.FACT: '', f.nfactura, '' - FECHA: '', CAST(f.fecha AS CHAR)) as glosa '
            + 'from factura f , proveedor p where f.id_proveedor=p.id_proveedor and Not f.id_factura In (Select id_factura From nota_credito) '
            + 'and f.id_proveedor = ' + CodProv.Text
            + ' order by f.nfactura,p.nombre';

         qSS_Q4.Active := True;
         qSS_Q4.Close;
         qSS_Q4.SQL.Clear;
         qSS_Q4.SQL.Add(s);
         qSS_Q4.Open;

         DS_FACTURA.DataSet := qSS_Q4;

         cbx_factura.Enabled := True;

         ndocto.SetFocus;

      end;

   end;

end;

procedure TFrmNotaCredito.UnidadChange(Sender: TObject);
Var
  Costo, Imp1, Imp2: real;
  CantReceta, PrecioArtIni, InvXCompra, RecetaXInv: real;
  Entero: Integer;
  SwEntero, Sw2: Boolean;
  Largo: Integer;
  cantidad: String;
  Numero, code: Integer;
begin

   if   SgIngredientes.rows[SgIngredientes.Row].strings[2] = ''
   then exit; // Si no se ha ingresado cantidad

   Entero := 1;

   if   (SgIngredientes.rows[SgIngredientes.Row].strings[0] <> '')
   and  (SgIngredientes.rows[SgIngredientes.Row].strings[1] <> '')
   then begin

      CantReceta := StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row].strings[2], 0);

      with ModuloBD.qSS_QueryArt do
      begin

         SQL.Clear;
         SQL.Add('select a.impuesto1,a.impuesto2,a.id_articulo, c.InvXCompra,c.RecetaXInv, a.Precio from conversion_unid c, articulo a '
               + 'where a.Id_articulo=c.Id_articulo and a.id_articulo = ' + SgIngredientes.rows[SgIngredientes.Row].strings[0]);
         Open;

         Imp1         := FieldByName('impuesto1').Asfloat / 100;
         Imp2         := FieldByName('impuesto2').Asfloat / 100;
         InvXCompra   := FieldByName('InvXCompra').Asfloat;
         RecetaXInv   := FieldByName('RecetaXInv').Asfloat;
         PrecioArtIni := FieldByName('Precio').Asfloat;

         Close;

         Costo := (1 + Imp2) * CantReceta * (PrecioArtIni) / (InvXCompra);
         SgIngredientes.rows[SgIngredientes.Row].strings[4] := Format('%12.2f', [Costo]);

      end;

      SgIngredientes.col := 2;

   end;

end;

procedure TFrmNotaCredito.SgIngredientesSelectCell(Sender: TObject;
  ACol, ARow: Integer; var CanSelect: Boolean);
begin

   if rbCCantidad.Checked then begin

      case ACol of

         0: SgIngredientes.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         1: SgIngredientes.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         2: SgIngredientes.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         3: SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         4: SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         5: SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         6: SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         7: SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

         else SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

      end;

   end;

   if rbCPrecio.Checked then begin

      case ACol of

         0: SgIngredientes.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         1: SgIngredientes.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         2: SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         3: SgIngredientes.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         4: SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         5: SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         6: SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         7: SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

         else SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

      end;

   end;

   if rbambas.Checked then begin

      case ACol of

         0: SgIngredientes.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         1: SgIngredientes.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         2: SgIngredientes.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         3: SgIngredientes.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         4: SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         5: SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         6: SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         7: SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

         else SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

      end;

   end;

end;

procedure TFrmNotaCredito.SgIngredientesSetEditText(Sender: TObject;
  ACol, ARow: Integer; const Value: string);
var

  Imp1, Imp2, aux, vTotal, cantidad: Double;
  s: String;

begin
   // aqui poner el recalculo.

   if   ((SgIngredientes.rows[SgIngredientes.Row].strings[0] <> '')
   and  (SgIngredientes.rows[SgIngredientes.Row].strings[1] <> ''))
   then begin

      if   (SgIngredientes.rows[SgIngredientes.Row].strings[2] <> '')
      then aux := StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row].strings[2], 0)
      else aux := 0.0;

      s := 'select impuesto1, impuesto2 from articulo where id_articulo='+SgIngredientes.rows[SgIngredientes.Row].strings[0];
      PQueryADO(ModuloBD.qSS, s, 'o', 'Proceso Recetas:');

      if not ModuloBD.qSS.Eof then begin

         Imp1 := ModuloBD.qSS.FieldByName('impuesto1').Asfloat / 100;
         Imp2 := ModuloBD.qSS.FieldByName('impuesto2').Asfloat / 100;

      end;

      vTotal := StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row].strings[3], 0);

      SgIngredientes.rows[SgIngredientes.Row].strings[8]  := Format('%12.2f', [vTotal * aux]);
      SgIngredientes.rows[SgIngredientes.Row].strings[9]  := Format('%12.2f', [vTotal * Imp1 * aux]);
      SgIngredientes.rows[SgIngredientes.Row].strings[10] := Format('%12.2f', [vTotal * Imp2 * aux]);

   end;

end;

procedure TFrmNotaCredito.FormActivate(Sender: TObject);
var

   sg: TStringList;
   i: Integer;
   s: string;

begin

   FilPinta := -1;
   ColPinta := -1;

   if   not qSS_Qprov.Active
   then qSS_Qprov.Active := True;

   if   not tSSArticulo.Active
   then tSSArticulo.Active := True;

   if   not qSS_Q4.Active
   then qSS_Q4.Active := True;

   // Variables CODIGO DE BARRA
   txtglosa.visible              := False;
   edglosa.visible               := False;
   chkActivarCodigoBarra.Checked := False;
   grpCodigoBarra.Enabled        := False;
   lblCodigo.Enabled             := False;
   txtCodigo.Enabled             := False;
   btnEnter.Enabled              := False;
   chkIngresarCantidad.Checked   := False;
   chkIngresarCantidad.Enabled   := False;

   sg := TStringList.Create;

   with sg do
   begin

      Add('Cód');
      Add('Nombre');
      Add('Cant');
      Add('PNeto');
      Add('Unid');
      Add('% Desc');
      Add('Desc $');
      Add('Recargo');
      Add('SubTotal');
      Add('I.V.A');
      Add('Imp V');

   end;

   SgIngredientes.rows[0] := sg;
   sgc.rows[0] := sg;
   sg.free;

   swok := False;

   Flag.caption := '-1';

   SgIngredientes.ColWidths[1]  := 160;
   SgIngredientes.ColWidths[2]  := 70;
   SgIngredientes.ColWidths[3]  := 70;
   SgIngredientes.ColWidths[4]  := 55;
   SgIngredientes.ColWidths[5]  := 60;
   SgIngredientes.ColWidths[6]  := 70;
   SgIngredientes.ColWidths[7]  := 70;
   SgIngredientes.ColWidths[8]  := 70;
   SgIngredientes.ColWidths[9]  := 70;
   SgIngredientes.ColWidths[10] := 70;

   ActTotales;

   case FrmNotaCredito.TipoNotaAjuste of

      0:
      begin

         DescripcionNota.caption := 'NOTA CREDITO';
         self.caption := 'Notas de Crédito';

      end;

      1: DescripcionNota.caption := 'NOTA DEBITO';

      8:
      begin

         DescripcionNota.caption := 'NOTA AJUSTE';

         self.caption := 'Ajustes Bodega';

         cbx_factura.visible   := False;
         Lbl_IdFactura.visible := False;

         // OCULTAR VARIABLES DEL PROVEEDOR
         txtglosa.visible := True;
         edglosa.visible  := True;
         Label4.visible   := False;
         Label5.visible   := False;
         Label6.visible   := False;
         Label7.visible   := False;
         CodProv.visible  := False;
         Prov.visible     := False;
         Rut.visible      := False;
         Dv.visible       := False;
         Label17.visible  := False;
         enc.visible      := False;
         Label13.visible  := False;
         eId_mov.visible  := False;

         // MOVIENDO LOS TEXT DE FECHA Y BODEGA
         label2.Top := 10;
         ndocto.Top := 26;

         Label8.Top := 10;
         Fecha.Top := 26;

         Label9.Top := 10;
         cbBodega.Top := 26;

         Label17.Top := 10;
         enc.Top := 26;

         Label13.Top := 10;
         eId_mov.Top := 26;

         if   not FrmNotaCredito.Edicion
         then ndocto.SetFocus;

      end;

   end;

   if not FrmNotaCredito.Edicion then begin

      edglosa.Text := '';
      cbBodega.ItemIndex := -1;
      bt_imprime.visible := True;
      //BtnProcesar.Enabled := True;
      CodProv.Enabled := True;
      Prov.Enabled := True;

      if   FrmNotaCredito.TipoNotaAjuste <> 8
      then CodProv.SetFocus;

   end;

   if FrmNotaCredito.TipoNotaAjuste <> Nota_ajuste then begin

      Lbl_IdFactura.visible := True;
      cbx_factura.visible := True;
      CodProv.Enabled := True;
      Prov.Enabled := True;
      cbBodega.Enabled := True;

   end;

   exp_excel.Checked := False;

   // BY HSB
   s := 'select codigo,valor,activo from parametro where codigo=248';
   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.Add(s);
   ModuloBD.qSS_Query1.Open;

   if ModuloBD.qSS_Query1.FieldByName('valor').asinteger = 1 then begin

      s := 'select diafiscal from conf_sistema ';

      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.SQL.Clear;
      ModuloBD.qSS_Query1.SQL.Add(s);
      ModuloBD.qSS_Query1.Open;

      Fecha.date := ModuloBD.qSS_Query1.FieldByName('diafiscal').AsDateTime;

   end
   else Fecha.date := date;

end;

procedure TFrmNotaCredito.EliminarClick(Sender: TObject);
var

   i, id_mov, NAC, mov: Integer;

   squery, id_articulo, Precio, bo, bd: string;

   cant: real;

   sg: TStringList;

begin

   FilPinta := -1;
   ColPinta := -1;

   SgIngredientes.Repaint;

   if not Edicion then begin

      for i := SgIngredientes.Row to SgIngredientes.RowCount - 1
      do  SgIngredientes.rows[i] := SgIngredientes.rows[i + 1];

      if   SgIngredientes.RowCount > 2
      then SgIngredientes.RowCount := SgIngredientes.RowCount - 1;

      ActTotales;

      SgIngredientes.col := 0;

      SgIngredientes.SetFocus;

   end
   else begin

      if  ((SgIngredientes.rows[SgIngredientes.Row].strings[0] <> '')
      and (SgIngredientes.rows[SgIngredientes.Row].strings[1] <> ''))
      and ((SgIngredientes.rows[SgIngredientes.Row].strings[2] <> '')
      and (SgIngredientes.rows[SgIngredientes.Row].strings[3] <> ''))
      and ((SgIngredientes.rows[SgIngredientes.Row].strings[4] <> '')
      and (SgIngredientes.rows[SgIngredientes.Row].strings[5] <> ''))
      and ((SgIngredientes.rows[SgIngredientes.Row].strings[6] <> '')
      and (SgIngredientes.rows[SgIngredientes.Row].strings[7] <> ''))
      then begin

         if   not(ExisteEnFacturaRespaldo(SgIngredientes.rows[SgIngredientes.Row].strings[0]))
         then MANDA_A_ELIMINAR := True
         else begin
			
				VALOR_RESPUESTA := MessageDlg('Está seguro que quiere eliminar ' + SgIngredientes.rows[SgIngredientes.Row].strings[1] + ' ?',
														mtConfirmation, [mbYes, mbNo], 0);
				
				if (VALOR_RESPUESTA = 1) or (VALOR_RESPUESTA = 6) then begin

					sg := TStringList.Create;

					with sg do begin

						Add(SgIngredientes.rows[SgIngredientes.Row].strings[0]);
						Add(SgIngredientes.rows[SgIngredientes.Row].strings[1]);
						Add(SgIngredientes.rows[SgIngredientes.Row].strings[2]);
						Add(SgIngredientes.rows[SgIngredientes.Row].strings[3]);
						Add(SgIngredientes.rows[SgIngredientes.Row].strings[4]);
						Add(SgIngredientes.rows[SgIngredientes.Row].strings[5]);
						Add(SgIngredientes.rows[SgIngredientes.Row].strings[6]);
						Add(SgIngredientes.rows[SgIngredientes.Row].strings[7]);
						Add(SgIngredientes.rows[SgIngredientes.Row].strings[8]);
						Add(SgIngredientes.rows[SgIngredientes.Row].strings[9]);
						Add(SgIngredientes.rows[SgIngredientes.Row].strings[10]);

					end;

					GrillaBorra.rows[GrillaBorra.RowCount - 1] := sg;

					GrillaBorra.RowCount := GrillaBorra.RowCount + 1;

					sg.free;

					Flag.caption := '1';

					for i := SgIngredientes.Row to SgIngredientes.RowCount - 1
					do  SgIngredientes.rows[i] := SgIngredientes.rows[i + 1];

					if   SgIngredientes.RowCount > 2
					then SgIngredientes.RowCount := SgIngredientes.RowCount - 1;

					MANDA_A_ELIMINAR := False;

					ActTotales;
					SgIngredientes.col := 0;
					SgIngredientes.SetFocus;

				end // fin  del if que elimina
				else MANDA_A_ELIMINAR := False;
		
			end;

      end; // fin del If que valida filas en blanco

      if MANDA_A_ELIMINAR then begin

         for i := SgIngredientes.Row to SgIngredientes.RowCount - 1
         do  SgIngredientes.rows[i] := SgIngredientes.rows[i + 1];

         if   SgIngredientes.RowCount > 2
         then SgIngredientes.RowCount := SgIngredientes.RowCount - 1;

         ActTotales;

         SgIngredientes.col := 0;
         SgIngredientes.SetFocus;

      end;

   end; // Fin del else

   Sw := False;
	
end;

procedure TFrmNotaCredito.FormCreate(Sender: TObject);
begin

   tSSArticulo.Close;
   tSSArticulo.Open;

   FormatSettings.THOUSANDSEPARATOR := ',';
   FormatSettings.DecimalSeparator := '.';

   llenarcombo(cbBodega, 'bodega where id_bodega>0 and merma <>1', 'nombre');

   Application.CreateForm(TFrmMArticulos, FrmMArticulos);
   Application.CreateForm(TFormMProv, FormMProv);

end;

function TFrmNotaCredito.ValidaNota: Boolean;
begin

   Result := True;

   if (Trim(CodProv.Text) = '') and (TipoNotaAjuste <> Nota_ajuste) then begin

      Result := False;

      showmessage('Faltan Datos de encabezado.');
      CodProv.SetFocus;

      exit;

   end;

   if (Trim(Prov.Text) = '') and (TipoNotaAjuste <> Nota_ajuste) then begin

      Result := False;

      showmessage('Faltan Datos de encabezado.');
      Prov.SetFocus;

      exit;

   end;

   if (Trim(ndocto.Text) = '') and (TipoNotaAjuste <> Nota_ajuste) then begin

      Result := False;

      showmessage('Faltan Datos de encabezado.');
      ndocto.SetFocus;

      exit;

   end;

   if Trim(cbBodega.Text) = '' then begin

      Result := False;

      showmessage('Faltan especificar la bodega.');
      cbBodega.SetFocus;

      exit;

   end;

   if (txt_idfactura.Text = '') and (TipoNotaAjuste <> Nota_ajuste) then begin

      Result := False;

      showmessage('Falta la factura a la que esta asociada la NOTA CREDITO/DEBITO');

      exit;

   end;

   if Trim(SgIngredientes.Cells[0, 1]) = '' then begin

      Result := False;

      showmessage('No se han ingresado detalles.');

      exit;

   end;

end;

procedure Operador_Transaccion(NAC: Integer; Head, ndocto, CodProv, total: string);
var

   s, id_operador: string;
   id_turno: Integer;

begin

   s := 'SELECT id_operador FROM operador WHERE login='''+mainform.login+'''';
   PQueryADO(ModuloBD.qSS, s, 'o', 'ingresando nota_ajuste');

   id_operador := ModuloBD.qSS.FieldByName('id_operador').AsString;
   id_turno := FnSelectTurno;

   if   GetIP(Host, IP, Err)
   then IP := IP
   else IP := '';

   if NAC = 5 then begin

      s := 'INSERT INTO operador_transaccion (ID_OPERADOR, LOGIN, ID_TIPO_REGISTRO, N_REGISTRO, FECHA, OBSERVACION, '
         + 'HORA, turno, NUMERO_IP) VALUES ('
         + id_operador + ','
         + '''' + mainform.login + ''','
         + '14,' + ''''
         + ndocto + ''','
         + '''' + FechaBD(date) + ''','
         + '''' + Head + 'NOTA CREDITO X CANTIDAD Nº ' + ndocto
         + ', Prov:' + CodProv + ', Total:' + total + ''','
         + '''' + TimeToStr(time) + ''','
         + inttostr(id_turno) + ','
         + '''' + IP + ''')'

   end
   else
   if NAC = 6 then begin

      s := 'INSERT INTO operador_transaccion (ID_OPERADOR, LOGIN, ID_TIPO_REGISTRO, N_REGISTRO, FECHA, OBSERVACION, '
         + 'HORA, turno, NUMERO_IP) VALUES ('
         + id_operador + ','
         + '''' + mainform.login + ''','
         + '14,'
         + '''' + ndocto + ''','
         + '''' + FechaBD(date) + ''','
         + '''' + Head + 'NOTA CREDITO X PRECIO Nº ' + ndocto + ', Prov:' + CodProv
         + ', Total:' + total + ''','
         + '''' + TimeToStr(time) + ''','
         + inttostr(id_turno) + ','
         + '''' + IP + ''')'

   end
   else
   if NAC = 7 then begin

      s := 'INSERT INTO operador_transaccion (ID_OPERADOR, LOGIN, ID_TIPO_REGISTRO, N_REGISTRO, FECHA, OBSERVACION, '
         + 'HORA, turno, NUMERO_IP) VALUES ('
         + id_operador + ','
         + '''' + mainform.login + ''','
         + '14,'
         + '''' + ndocto + ''','
         + '''' + FechaBD(date) + ''','
         + '''' + Head + 'NOTA DEBITO Nº ' + ndocto + ', Prov:' + CodProv
         + ', Total:' + total + ''','
         + '''' + TimeToStr(time) + ''','
         + inttostr(id_turno) + ','
         + '''' + IP + ''')'

   end
   else
   if NAC = 8 then begin

      s := 'INSERT INTO operador_transaccion (ID_OPERADOR, LOGIN, ID_TIPO_REGISTRO, N_REGISTRO, FECHA, OBSERVACION, '
         + 'HORA, turno, NUMERO_IP) VALUES ('
         + id_operador + ','
         + '''' + mainform.login + ''','
         + '14,'
         + '''' + ndocto + ''','
         + '''' + FechaBD(date) + ''','
         + '''' + Head + 'NOTA AJUSTE Nº' + ndocto + ', Prov:' + CodProv
         + ', Total:' + total + ''','
         + '''' + TimeToStr(time) + ''','
         + inttostr(id_turno) + ','
         + '''' + IP + ''')';

   end
   else
   if NAC = 11 then begin

      s := 'INSERT INTO operador_transaccion (ID_OPERADOR, LOGIN, ID_TIPO_REGISTRO, N_REGISTRO, FECHA, OBSERVACION, '
         + 'HORA, turno, NUMERO_IP) VALUES ('
         + id_operador + ','
         + '''' + mainform.login + ''','
         + '14,'
         + '''' + ndocto + ''','
         + '''' + FechaBD(date) + ''','
         + '''' + Head + 'NOTA DEBITO x CANTIDAD Nº' + ndocto + ', Prov:'
         + CodProv + ', Total:' + total + ''','
         + '''' + TimeToStr(time) + ''','
         + inttostr(id_turno) + ','
         + '''' + IP + ''')';

   end;

   PQueryADO(ModuloBD.qSS, s, 'e', 'ingresando nota_ajuste');

end;

Procedure TFrmNotaCredito.RevisaGrillaEliminacion;
var

   i, j: Integer;

begin

   if Flag.caption <> '-1' then

   for i := 1 to SgIngredientes.RowCount - 1 do

   for j := 0 to GrillaBorra.RowCount - 1 do

   if   Trim(SgIngredientes.rows[i].strings[0]) = Trim(GrillaBorra.rows[j].strings[0])
   then GrillaBorra.rows[j].strings[0] := '';

   for i := 0 to GrillaBorra.RowCount - 1 do

   for j := i + 1 to GrillaBorra.RowCount - 1 do

   if   Trim(GrillaBorra.rows[i].strings[0]) = Trim(GrillaBorra.rows[j].strings[0])
   then GrillaBorra.rows[j].strings[0] := '';

end;

procedure TFrmNotaCredito.BtnProcesarClick(Sender: TObject);
var

   id_nc, f, i, NAC, borigen, bdestino, id_articulo, id_subreceta, id_mov, mov, j, radiob, Tipo_editado, Id_Mov_Editado,
   id_movEdicion, Tipo_Nota, fila, neto, total_factura, recargo, impuesto_detalle, impuesto_detalle2 : Integer;

   cant, enstock, PunitC, InvXCompra, Nueva_Cant, Nuevo_Precio, total_NC, total_impuesto, cantunid, costoactual,
   cantidad_detalle, precio_detalle, total_detalle, PUnitD : real;

   s, bo, bd, id_operador, TipoMov, SQL, id_next_nota, Head, id1, id2, valor1, valor2, nota, tmp, Id_Factura, softland,
   moneda, Titulos, MaxPeriodo, NomLocal, linea, json1, llave_cierre, llave_apertura, factura_compra, opcion_documento,
   opcion_detalle, Direccion, IdCliente, Nombre, NombreLog, estado_envio, corchete_cierre, corchete_apertura,
   html, StrJson, nomoperador, impuesto2, id_nota_credito, IdComision, id_bodega, IdNotaCreditoParaCentralizado : string;

   Editada, Fila_Nueva, sqlOK : boolean;

   json: TextFile;

   jsonToSendWS: TStringStream;

begin

   inherited;

   BtnProcesar.Enabled := False;

   IdNotaCreditoParaCentralizado := '';

   s := 'select cierre_iniciado from conf_sistema';

   ModuloBD.qSS_Qtransformacion.Close;
   ModuloBD.qSS_Qtransformacion.SQL.Clear;
   ModuloBD.qSS_Qtransformacion.SQL.Add(s);
   ModuloBD.qSS_Qtransformacion.Open;

   if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').asinteger = 1 then begin

      Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
      UFrmAlertaInvPausado.ShowModal;
      UFrmAlertaInvPausado.Destroy;

		  BtnProcesar.Enabled := True;
		
      exit;

   end;

   if ndocto.Text = '' then begin

      showmessage('N° Documento no es valido');
		
		  BtnProcesar.Enabled := True;
		
      exit;

   end;

   if   (USA_WS_SOFTLAND = True)
   then recalcula := True;

   for i := 1 to SgIngredientes.RowCount - 1 do begin

      if Trim(SgIngredientes.Cells[0, i]) <> '' then begin

         tmp := Trim(SgIngredientes.Cells[2, i]);

         if ((tmp = '') or (tmp = '0') or (tmp = '0.0')) and (FrmNotaCredito.caption <> 'Ajustes Bodega') then begin

            showmessage('¡ ' + PChar(SgIngredientes.Cells[1, i]) + ' no puede tener cantidad 0 !');

            SgIngredientes.Row := i;

            SgIngredientes.col := 2;
            SgIngredientes.SetFocus;

				    BtnProcesar.Enabled := True;

            exit;

         end;

      end;

   end;

   if not ValidaNota then begin
	
		BtnProcesar.Enabled := True;
		
		exit;
	
	end;

   RevisaGrillaEliminacion;

   SubT.caption  := StringReplace(SubT.caption, ',', '', [rfReplaceAll]);
   SubT.caption  := StringReplace(SubT.caption, '$', '', [rfReplaceAll]);
   SubT.caption  := Trim(SubT.caption);

   sImp1.caption := StringReplace(sImp1.caption, ',', '', [rfReplaceAll]);
   sImp1.caption := StringReplace(sImp1.caption, '$', '', [rfReplaceAll]);
   sImp1.caption := Trim(sImp1.caption);

   SImp2.caption := StringReplace(SImp2.caption, ',', '', [rfReplaceAll]);
   SImp2.caption := StringReplace(SImp2.caption, '$', '', [rfReplaceAll]);
   SImp2.caption := Trim(SImp2.caption);

   total.caption := StringReplace(total.caption, ',', '', [rfReplaceAll]);
   total.caption := StringReplace(total.caption, '$', '', [rfReplaceAll]);
   total.caption := Trim(total.caption);

   borigen  := 1;
   bdestino := 1; // CENTRO INGRESO=1

   if (TipoNotaAjuste = Nota_ajuste) and (cbBodega.Text = '') then begin

      showmessage('Debe ingresar la Bodega para realizar el ajuste');
		
		  BtnProcesar.Enabled := True;
		
      exit;

   end;

   Case TipoNotaAjuste of

      NOTA_CREDITO:
      begin

         nota := 'NOTA CREDITO';

         if rbambas.Checked then begin

            NAC := NOTA_CREDITO_AMBAS;
            bo := 'N.CRED.AMBAS ';
            bd := 'PROV: ' + CodProv.Text;
            mov := -1

         end
         else
         if rbCCantidad.Checked then begin

            NAC := NOTA_CREDITO_CANT;
            bo := 'N.CRED.CANT ';
            bd := 'PROV: ' + CodProv.Text;
            mov := -1

         end
         else
         if rbCPrecio.Checked then begin

            NAC := NOTA_CREDITO_PREC;
            bo := 'N.CRED.PRECIO ';
            bd := 'PROV: ' + CodProv.Text;
            mov := -1;

         end;

      end;

      NOTA_DEBITO:
      begin

         nota := 'NOTA DEBITO';

         if rbambas.Checked then begin

            NAC := NOTA_DEBITO_CANT;
            bo := 'N.DEB.AMBAS ';
            bd := 'PROV: ' + CodProv.Text;
            mov := 1;

         end
         else
         if rbCCantidad.Checked then begin

            NAC := NOTA_DEBITO_CANT;
            bo := 'N.DEB.CANT ';
            bd := 'PROV: ' + CodProv.Text;
            mov := 1;

         end
         else
         if rbCPrecio.Checked then begin

            NAC := NOTA_DEBITO_PREC;
            bo := 'N.DEB.PRECIO ';
            bd := 'PROV: ' + CodProv.Text;
            mov := 1;

         end;

      end;

      Nota_ajuste:
      begin

         nota := 'NOTA AJUSTE';

         if rbCCantidad.Checked then begin

            NAC := NOTA_AJUSTE_CANT;
            bo := 'N.AJUSTE ';
            bd := cbBodega.Text;
            mov := -1;

         end
         else begin

            NAC := NOTA_AJUSTE_PREC;
            bo := 'N.AJUSTE ';
            bd := cbBodega.Text;
            mov := -1;

         end;

      end;

   end;

   // Validación para impedir doble entrada de un articulo en la grilla
   for i := 1 to SgIngredientes.RowCount - 1 do begin

      if Trim(SgIngredientes.rows[i].strings[0]) <> '' then

      for fila := i + 1 to SgIngredientes.RowCount - 1 do begin

         if Trim(SgIngredientes.rows[fila].strings[0]) <> '' then

         if (StrToInt(SgIngredientes.rows[i].strings[0]) = StrToInt(SgIngredientes.rows[fila].strings[0])) then begin

            showmessage('Se ha encontrado un error. Existe un articulo que tiene'
                       +chr(13)
                       +'DOBLE entrada en el detalle de la ' + nota + ' ('
                       +SgIngredientes.rows[i].strings[1] + ')'
                       +chr(13)
                       +'Favor corriga el problema.');

            BtnProcesar.Enabled := True;

            exit;

         end;

      end;

   end;

	VALOR_RESPUESTA := MessageDlg('EL TOTAL DEL DOCUMENTO ASOCIADO EQUIVALE A:' + #13#13 + ' $' +total.caption+'. ¿ESTÁ SEGURO?',
											mtConfirmation, [mbYes, mbNo], 0);			

	if (VALOR_RESPUESTA <> 1) and (VALOR_RESPUESTA <> 6) then begin

		BtnProcesar.Enabled := True;

		Exit;

	end;

   ModuloBD.bd_sqlserver.BeginTrans;

   try

      s := 'select id_bodega from Bodega where nombre=''' + cbBodega.Text + '''';

      if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Nota de ajuste:'))
      then Exit;

      borigen := ModuloBD.qSS.FieldByName('id_bodega').asinteger;

      s := 'select id_operador,id_perfil from operador where login='+QuotedStr(mainform.login);
      Query3.Close;
      Query3.SQL.Clear;
      Query3.SQL.Add(s);
      Query3.Open;

      id_operador := Query3.FieldByName('id_operador').AsString;

      if not(Edicion) then begin

         FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

         s := 'insert into movart (tipo,fecha,descripcion,borigen,bdestino,id_comision,centralizado) values ('
            + inttostr(NAC) + ','
            + '''' + DateToStr(Fecha.date) + ''','
            + '''' + bo + ' - ' + bd + ''','
            + '''' + bo + ''','
            + '''' + bd + ''','
            + '''' + ID_COMISION_CENTRALIZADO + ''','
            + '1)';

         if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt'))
         then Exit;

         s := 'SELECT SCOPE_IDENTITY() AS ultimo';

         if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt'))
         then Exit;

         id_mov := ModuloBD.qSS.FieldByName('ultimo').asinteger;

         // Operador_transaccion
         Head := 'INGRESO ';
         Operador_Transaccion(NAC, Head, ndocto.Text, CodProv.Text, total.caption);

         if TipoNotaAjuste = 8 then begin

            Id_Factura := 'NULL';

            s := 'select id_proveedor from proveedor where upper(nombre) = ''AJUSTE DE BODEGA''';

            if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Nota de Ajuste'))
            then Exit;

            if ModuloBD.qSS.FieldByName('id_proveedor').AsString = '' then begin

               showmessage('Error!!!. Falta proveedor AJUSTE DE BODEGA.'
                         + chr(13)
                         + 'Comuniquese con Soporte Methodo');

               BtnProcesar.Enabled := True;

               exit;

            end;

            CodProv.Text := ModuloBD.qSS.FieldByName('id_proveedor').AsString;

         end
         else Id_Factura := inttostr(cbx_factura.KeyValue);

         if   DescripcionNota.caption = 'NOTA AJUSTE'
         then Id_Factura := '0';

         // INGRESO DE LA NOTA
         if FnExistenNC > 0 then begin

            ModuloBD.qryexecute.Close;

            ModuloBD.qryexecute.SQL.Text := 'select max(FOLIO_NOTA_CREDITO) as ultfolionc from nota_credito';
            ModuloBD.qryexecute.Open;

            if ModuloBD.qryexecute.FieldByName('ultfolionc').asinteger = 0 then begin

               ModuloBD.qryexecute.Close;
               ModuloBD.qryexecute.SQL.Text := 'select max(FOLIO_NOTA_CREDITO) as ultfolionc from nota_credito_hist';
               ModuloBD.qryexecute.Open;

               IFOLIO_AJUSTE_BODEGA := ModuloBD.qryexecute.FieldByName('ultfolionc').asinteger + 1;

            end
            else begin

               ModuloBD.qryexecute.Close;
               ModuloBD.qryexecute.SQL.Text := 'select max(FOLIO_NOTA_CREDITO) as ultfolionc from nota_credito';
               ModuloBD.qryexecute.Open;

               IFOLIO_AJUSTE_BODEGA := ModuloBD.qryexecute.FieldByName('ultfolionc').asinteger + 1;

            end;

            NuevoId := False;
            id_next_nota := inttostr(FnIdNC2);

            FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

            s := 'insert into nota_credito (id_proveedor,hora,FOLIO_NOTA_CREDITO,descripcion,id_mov,nc_clase,nc_tipo,nc_estado,'
               + 'nc_ndocto,nc_fecha,id_factura,ID_OPERADOR) values ('
               + CodProv.Text + ','
               + QuotedStr(TimeToStr(time)) + ','
               + inttostr(IFOLIO_AJUSTE_BODEGA) + ','
               + QuotedStr(Trim(edglosa.Text)) + ','
               + inttostr(id_mov) + ','
               + inttostr(NAC) + ','
               + '0,'
               + '0,'
               + ndocto.Text + ','
               + '''' + DatetoStr(Fecha.date) + ''','
               + Id_Factura + ','
               + id_operador + ')';

         end
         else begin

            ModuloBD.qryexecute.Close;
            ModuloBD.qryexecute.SQL.Text := 'select max(FOLIO_NOTA_CREDITO) as ultfolionc from nota_credito_hist';
            ModuloBD.qryexecute.Open;

            if   ModuloBD.qryexecute.FieldByName('ultfolionc').asinteger > 0
            then IFOLIO_AJUSTE_BODEGA := ModuloBD.qryexecute.FieldByName('ultfolionc').asinteger + 1
            else IFOLIO_AJUSTE_BODEGA := 1;

            NuevoId := True;

            id_next_nota := inttostr(FnIdNC2);

            FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

            s := 'insert into nota_credito (id_proveedor,hora,FOLIO_NOTA_CREDITO,descripcion,id_mov,nc_clase,'
               + 'nc_tipo,nc_estado,nc_ndocto,nc_fecha,id_factura,ID_OPERADOR) values ('
               + CodProv.Text + ','
               + QuotedStr(TimeToStr(time)) + ','
               + inttostr(IFOLIO_AJUSTE_BODEGA) + ','
               + QuotedStr('') + ','
               + inttostr(id_mov) + ','
               + inttostr(NAC) + ','
               + '0,'
               + '0,'
               + ndocto.Text + ','
               + '''' + DatetoStr(Fecha.date) + ''','
               + Id_Factura + ','
               + id_operador + ')';

         end;

         if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Nota de Ajuste'))
         then Exit;

         s := 'SELECT SCOPE_IDENTITY() AS ultimo';

         if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
         then Exit;

         IdNotaCreditoParaCentralizado :=  ModuloBD.qSS.FieldByName('ultimo').AsString;

      end;

      for i := 1 to SgIngredientes.RowCount - 1 do

      if SgIngredientes.rows[i].strings[0] <> '' then begin

         id_articulo := StrToInt(SgIngredientes.rows[i].strings[0]);
         cant := StrToFloatdef(SgIngredientes.rows[i].strings[2], 0);

         SQL := 'select precio from articulo where id_articulo = ' + inttostr(id_articulo);

         if   not(PQueryADO(ModuloBD.qSS_QP, SQL, 'o', 'Consulta precio artículo'))
         then Exit;

         if not esNotaAjuste then begin

            s := 'select invxcompra from articulo,conversion_unid where articulo.id_articulo='+inttostr(id_articulo)
               + ' and articulo.id_articulo=conversion_unid.id_articulo';
            PQueryADO(ModuloBD.qSS, s, 'o', 'NotaAjusteArt');

            if   not ModuloBD.qSS.Eof
            then InvXCompra := ModuloBD.qSS.FieldByName('invxcompra').Asfloat
            else InvXCompra := StrToFloatdef('1.0', 0);

            if cant <> 0 then begin

               PunitC := ((StrToFloatdef(SgIngredientes.rows[i].strings[8], 0) + StrToFloatdef(SgIngredientes.rows[i].strings[6], 0))  / cant) / InvXCompra;

               PUnitD := (StrToFloatdef(SgIngredientes.rows[i].strings[8], 0)  / cant) / InvXCompra

            end
            else PunitC := StrToFloatdef(SgIngredientes.rows[i].strings[3], 0) / InvXCompra

         end
         else begin // Las notas de ajuste se ingresan en unidad de inventario

            PunitC := StrToFloatdef(SgIngredientes.rows[i].strings[3], 0)

         end;


         if not(Edicion) then begin

            // Mando el PUnit en formato para ser insertado en la Detmovart - 20/06/2023
            NotaAjusteArt(bo,
                          bd,
                          borigen,
                          bdestino,
                          mov,
                          id_mov,
                          id_articulo,
                          cant,
                          PUnitD,
                          NAC,
                          False,
                          0,
                          StrToInt(id_factura));

            // Aqui se deben grabar los campos nuevos - 19/06/2023

            s := 'insert into detalle_nc (id_notacredito, SUBIDA_CLOUD, dnc_preciounit, dnc_cantidad, DNC_DIFERENCIA, '
               + 'id_articulo, desc_porc, desc_monto, recargo_monto) '
               + 'values ('
               + id_next_nota + ','
               + '0,'
               + n2bd(PUnitC) + ','
               + n2bd(cant) + ','
               + n2bd(0) + ','
               + n2bd(id_articulo) + ','
               + n2bd(StrToFloatDef(SgIngredientes.rows[i].strings[5], 0)) + ','
               + n2bd(StrToFloatDef(SgIngredientes.rows[i].strings[6], 0)) + ','
               + n2bd(StrToFloatDef(SgIngredientes.rows[i].strings[7], 0)) + ')';

            // BY HSB
            LogNotAjuste(s, 'Proceso: Inserta en Detalle_Nota Ajuste');

            if   not(PQueryADO(ModuloBD.qSS3, s, 'e', ''))
            then Exit;

         end;

      end;

      if (Edicion) then begin

         Editada := False;

         for i := 1 to SgIngredientes.RowCount - 1 do begin

            if   Trim(cbBodega.Text) <> Trim(txt_editabodega.Text)
            then Editada := True;

            if   (SgIngredientes.rows[i].strings[0] <> sgc.rows[i].strings[0])
            then Editada := True;

            if   (SgIngredientes.rows[i].strings[2] <> sgc.rows[i].strings[2])
            then Editada := True;

            if   (SgIngredientes.rows[i].strings[3] <> sgc.rows[i].strings[3])
            then Editada := True;

         end;

         if Editada then begin

            // Operador_transaccion
            Head := 'EDITA ';

            Operador_Transaccion(NAC, Head, ndocto.Text, CodProv.Text, total.caption);

            Case NAC of

               5: Tipo_editado := 23; // Edición Nota Credito X Cantidad

               6: Tipo_editado := 46; // Edición Nota Credito X Precio

               7: Tipo_editado := 47; // Edición Nota Debito X Precio

               11: Tipo_editado := 32; // Edición Nota Debito X Cantidad

            end;

            bo := 'EDITA ' + bo;

            Id_Mov_Editado := StrToInt(eId_mov.Text);

            // Nuevo estilo para obtener el ID_MOV. 23/12/2008
            FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

            s := 'insert into movart (tipo,fecha,descripcion,borigen,bdestino,id_comision,centralizado) values ('
               + inttostr(Tipo_editado) + ','
               + '''' + DateToStr(Fecha.date) + ''','
               + '''' + bo + ' - ' + bd + ''','
               + '''' + bo + ''','
               + '''' + bd + ''','
               + '''' + ID_COMISION_CENTRALIZADO + ''','
               + '1)';

            if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt'))
            then Exit;

            s := 'SELECT SCOPE_IDENTITY() AS ultimo';

            if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt'))
            then Exit;

            id_movEdicion := ModuloBD.qSS.FieldByName('ultimo').asinteger;

            TipoMov := 'EDICION';

            for i := 1 to SgIngredientes.RowCount - 1 do begin

               if SgIngredientes.rows[i].strings[0] <> '' then begin

                  id_articulo := StrToInt(SgIngredientes.rows[i].strings[0]);
                  cant := StrToFloatdef(SgIngredientes.rows[i].strings[2], 0);

                  s := 'select invxcompra from conversion_unid where id_articulo=' + inttostr(id_articulo);

                  if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'NotaAjusteArt'))
                  then Exit;

                  if   ModuloBD.qSS.RecordCount > 0
                  then InvXCompra := ModuloBD.qSS.FieldByName('invxcompra').Asfloat
                  else InvXCompra := StrToFloatdef('1.0', 0);

                  // se modifica la columna de la grilla. 05/06/2025

                  if   cant <> 0
                  then PunitC := (StrToFloatdef(SgIngredientes.rows[i].strings[8], 0) / cant) / InvXCompra
                  else PunitC := StrToFloatdef(SgIngredientes.rows[i].strings[3], 0) / InvXCompra;

                  cant := cant * InvXCompra; // Cant ---> Unidades de Inventario

                  if VerificaNotaAjuste(id_articulo, Id_Mov_Editado) then begin

                     s := 'update DetMovArt set borigen=concat(''[E]-'',borigen)'
                         +' where id_mov = ' + inttostr(Id_Mov_Editado)
                         +' and id_articulo = ' + inttostr(id_articulo);

                     LogNotAjuste(s, 'Proceso: Edicion en DetMovArt');

                     if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Linea en detmovart [E]'))
                     then Exit;

                  end
                  else begin

                     //CostoPP := RecalculaCPP(id_articulo, Id_Mov_Editado); // FUNCION DE RECALCULO

                     s := 'select id_bodega from articulo where id_articulo = ' + IntToStr(id_articulo);

                     if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
                     then Exit;

                     id_bodega := ModuloBD.qSS.FieldByName('id_bodega').AsString;

                     s := 'select top 1 costounit from detmovart where id_articulo = ' + IntToStr(id_articulo) + ' and id_bodega = ' + id_bodega
                        + ' order by id_detmovart desc';

                     if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
                     then Exit;

                     CostoPP := ModuloBD.qSS.FieldByName('costounit').AsFloat;

                     if NAC = 5 then begin // NOTA CREDITO CANTIDAD

                        mov  := -1;
                        cant := cant * -1;
                        bo   := '[R]-EditFlNCxCANT ';
                        bd   := 'PROV: ' + CodProv.Text;

                        InsertaEdicionNC(bo,
                                         bd,
                                         TipoMov,
                                         mov,
                                         id_movEdicion,
                                         Id_Mov_Editado,
                                         id_articulo,
                                         Tipo_editado,
                                         PunitC,
                                         CostoPP,
                                         cant,
                                         StrToFloatdef(SgIngredientes.rows[i].strings[3], 0));

                     end
                     else
                     if NAC = 6 then begin // NOTA CREDITO PRECIO

                        mov    := -1;
                        PunitC := PunitC * -1;
                        bo     := '[R]-EditFlNCxPREC ';
                        bd     := 'PROV: ' + CodProv.Text;

                        InsertaEdicionNC(bo,
                                         bd,
                                         TipoMov,
                                         mov,
                                         id_movEdicion,
                                         Id_Mov_Editado,
                                         id_articulo,
                                         Tipo_editado,
                                         PunitC,
                                         CostoPP,
                                         cant,
                                         StrToFloatdef(SgIngredientes.rows[i].strings[3], 0));

                     end
                     else
                     if NAC = 7 then begin // NOTA DEBITO PRECIO

                        mov    := 1;
                        PunitC := PunitC * 1;
                        bo     := '[R]-EditFlNDxPREC ';
                        bd     := 'PROV: ' + CodProv.Text;

                        InsertaEdicionNC(bo,
                                         bd,
                                         TipoMov,
                                         mov,
                                         id_movEdicion,
                                         Id_Mov_Editado,
                                         id_articulo,
                                         Tipo_editado,
                                         PunitC,
                                         CostoPP,
                                         cant,
                                         StrToFloatdef(SgIngredientes.rows[i].strings[3], 0));

                     end
                     else
                     if NAC = 11 then begin // NOTA DEBITO CANTIDAD

                        mov  := 1;
                        cant := cant * 1;
                        bo   := '[R]-EditFlNDxCANT ';
                        bd   := 'PROV: ' + CodProv.Text;

                        InsertaEdicionNC(bo,
                                         bd,
                                         TipoMov,
                                         mov,
                                         id_movEdicion,
                                         Id_Mov_Editado,
                                         id_articulo,
                                         Tipo_editado,
                                         PunitC,
                                         CostoPP,
                                         cant,
                                         StrToFloatdef(SgIngredientes.rows[i].strings[3], 0));

                     end;

                  end;

               end;

            end;

            // Se procesa GrillaBorra, con las filas Eliminadas.
            if Flag.caption = '1' then begin

               TipoMov := 'ELIMINACION';

               for i := 1 to GrillaBorra.RowCount - 1 do begin

                  if GrillaBorra.rows[i].strings[0] <> '' then begin

                     id_articulo := StrToInt(GrillaBorra.rows[i].strings[0]);
                     cant        := StrToFloatdef(GrillaBorra.rows[i].strings[2], 0);

                     s := 'select invxcompra from conversion_unid where id_articulo='+inttostr(id_articulo);

                     if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'NotaAjusteArt'))
                     then Exit;

                     if   ModuloBD.qSS.RecordCount > 0
                     then InvXCompra := ModuloBD.qSS.FieldByName('invxcompra').Asfloat
                     else InvXCompra := StrToFloatdef('1.0', 0);

                     // se modifica la columna de la grilla. 05/06/2025

                     if   cant <> 0
                     then PunitC := (StrToFloatdef(GrillaBorra.rows[i].strings[8], 0) / cant) / InvXCompra
                     else PunitC := StrToFloatdef(GrillaBorra.rows[i].strings[3], 0) / InvXCompra;

                     cant := cant * InvXCompra;

                     if NAC = 5 then begin // NOTA CREDITO CANTIDAD

                        s := 'SELECT top 1 costounitant, costounit from detmovart where id_articulo = ' + IntToStr(id_articulo)
                            +' and id_bodega = ' + id_bodega
                            +' AND id_tipo IN (5, 23) AND id_mov > ' + eId_mov.Text + ' order by id_detmovart asc';

                        if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
                        then Exit;

                        // 05/06/2025
                        if ModuloBD.qSS.RecordCount = 0 then begin

                           s := 'select id_factura from nota_credito where id_notacredito = ' + enc.Text;

                           if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
                           then Exit;

                           s := 'select id_mov from factura where id_factura = ' + ModuloBD.qSS.FieldByName('id_factura').AsString;

                           if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
                           then Exit;

                           s := 'select costounit from detmovart where id_articulo = ' + IntToStr(id_articulo)
                              + ' and id_mov = ' + ModuloBD.qSS.FieldByName('id_mov').AsString;

                           if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
                           then Exit;

                           CostoPP := ModuloBD.qSS.FieldByName('costounit').AsFloat;

                        end
                        else begin

                           CostoPP := ModuloBD.qSS.FieldByName('costounitant').AsFloat;

                        end;

                        mov := 1;
                        bo  := '[R]-EliFilNCxCANT ';
                        bd  := 'PROV: ' + CodProv.Text;

                        InsertaEdicionNC(bo,
                                         bd,
                                         TipoMov,
                                         mov,
                                         id_movEdicion,
                                         Id_Mov_Editado,
                                         id_articulo,
                                         NAC,
                                         PunitC,
                                         CostoPP,
                                         cant,
                                         StrToFloatdef(GrillaBorra.rows[i].strings[3], 0));

                     end
                     else
                     if NAC = 6 then begin // NOTA CREDITO PRECIO

                        mov    := 1;
                        PunitC := PunitC;
                        bo     := '[R]-EliFilNCxPREC ';
                        bd     := 'PROV: ' + CodProv.Text;

                        InsertaEdicionNC(bo,
                                         bd,
                                         TipoMov,
                                         mov,
                                         id_movEdicion,
                                         Id_Mov_Editado,
                                         id_articulo,
                                         NAC,
                                         PunitC,
                                         CostoPP,
                                         0,
                                         StrToFloatdef(GrillaBorra.rows[i].strings[3], 0));

                     end
                     else
                     if NAC = 7 then begin // NOTA DEBITO PRECIO

                        mov    := -1;
                        PunitC := PunitC * -1;
                        bo     := '[R]-EliFilNDxPREC ';
                        bd     := 'PROV: ' + CodProv.Text;

                        InsertaEdicionNC(bo,
                                         bd,
                                         TipoMov,
                                         mov,
                                         id_movEdicion,
                                         Id_Mov_Editado,
                                         id_articulo,
                                         NAC, PunitC,
                                         CostoPP,
                                         0,
                                         StrToFloatdef(GrillaBorra.rows[i].strings[3], 0));

                     end
                     else
                     if NAC = 11 then begin // NOTA DEBITO CANTIDAD

                        mov  := -1;
                        cant := cant * -1;
                        bo   := '[R]-EliFilNDxCANT ';
                        bd   := 'PROV: ' + CodProv.Text;

                        InsertaEdicionNC(bo,
                                         bd,
                                         TipoMov, mov,
                                         id_movEdicion,
                                         Id_Mov_Editado,
                                         id_articulo,
                                         NAC,
                                         PunitC,
                                         CostoPP,
                                         cant,
                                         StrToFloatdef(GrillaBorra.rows[i].strings[3], 0));

                     end;

                  end;

               end;

            end;

            // ACTUALIZAR EL ID_MOV EN LA NOTA_CREDITO
            if edglosa.Text <> '' then begin

               s := 'update nota_credito set id_mov = ' + inttostr(id_movEdicion) +
                    ',hora=' + QuotedStr(TimeToStr(time))
                    + ',descripcion=' + QuotedStr(Trim(edglosa.Text))
                    + ', SUBIDA_CLOUD=0 where id_notacredito=' + enc.Text;

            end
            else begin

               s := 'update nota_credito set id_mov = ' + inttostr(id_movEdicion)
                   +',hora=' + QuotedStr(TimeToStr(time)) + ', SUBIDA_CLOUD=0 '
                   +' where id_notacredito=' + enc.Text;

            end;

            // id_notacredito, para edicion 14/07/2025

            IdNotaCreditoParaCentralizado := enc.Text;

            if   not(PQueryADO(ModuloBD.qSS3, s, 'e', 'Eliminando Detalle NC'))
            then Exit;

            s := 'delete from detalle_nc where Id_notacredito = ' + enc.Text;

            if   not(PQueryADO(ModuloBD.qSS3, s, 'e', 'Eliminando Detalle NC'))
            then Exit;

            for i := 1 to SgIngredientes.RowCount - 1 do // Volviendo a insertar el detalle_nc correcto

            if SgIngredientes.rows[i].strings[0] <> '' then begin

               id_articulo := StrToInt(SgIngredientes.rows[i].strings[0]);
               cant        := StrToFloatdef(SgIngredientes.rows[i].strings[2], 0);

               s := 'select invxcompra from articulo,conversion_unid where articulo.id_articulo=' + inttostr(id_articulo)
                  + ' and articulo.id_articulo=conversion_unid.id_articulo';

               if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'NotaAjusteArt'))
               then Exit;

               if   ModuloBD.qSS.RecordCount > 0
               then InvXCompra := ModuloBD.qSS.FieldByName('invxcompra').Asfloat
               else InvXCompra := StrToFloatdef('1.0', 0);

               // se modifica la columna de la grilla. 05/06/2025
               if   cant <> 0
               then PunitC := (StrToFloatdef(SgIngredientes.rows[i].strings[8], 0) / cant) / InvXCompra
               else PunitC := StrToFloatdef(SgIngredientes.rows[i].strings[3], 0) / InvXCompra;

               s := 'insert into detalle_nc (id_notacredito,SUBIDA_CLOUD,dnc_preciounit,dnc_cantidad,id_articulo) '
                  + 'values ('
                  + enc.Text + ',0,'
                  + n2bd(PunitC) + ','
                  + n2bd(cant) + ','
                  + n2bd(id_articulo)
                  + ')';

               if   not(PQueryADO(ModuloBD.qSS3, s, 'e', ''))
               then Exit;

            end;

         end;

      end;

      // BY HSB FOLIO_INVENTARIO
      ModuloBD.qSS_Query1.Close;

      if (Edicion) then begin

         if Editada then begin

            // BY HSB FOLIO_INVENTARIO
            ModuloBD.qSS_Query1.Close;

            s := 'update folio_inventario set ID_MOV=' + inttostr(id_movEdicion)
                +' where ID_DOCUMENTO=' + enc.Text + ' and id_tipo_registro=5';

            ModuloBD.qSS_Query1.SQL.Text := s;

            ModuloBD.qSS_Query1.ExecSQL;

         end;

      end
      else begin

         if FrmNotaCredito.TipoNotaAjuste = 0 then begin

            insertofolioinventario := False;

            FormatSettings.DateSeparator   := '-';
            FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

            repeat

               s := 'insert into folio_inventario (ID_DOCUMENTO, ID_MOV, ID_TIPO_REGISTRO, DESCRIPCION, FECHA) values ('
                  + id_next_nota + ','
                  + inttostr(id_mov) + ','
                  + '5,'
                  + QuotedStr('Nota de Credito') + ','
                  + QuotedStr(DateToStr(Fecha.date))
                  + ')';

               if   not(PQueryADO(ModuloBD.qSS3, s, 'e', ''))
               then Exit;

               ModuloBD.qryexecute.Close;

               ModuloBD.qryexecute.SQL.Text := 'select ID_DOCUMENTO from folio_inventario where ID_DOCUMENTO='+id_next_nota;

               ModuloBD.qryexecute.Open;

               if   ModuloBD.qryexecute.RecordCount > 0
               then insertofolioinventario := True;

            until insertofolioinventario;

         end
         else
         if FrmNotaCredito.TipoNotaAjuste = 8 then begin

            insertofolioinventario := False;

            FormatSettings.DateSeparator   := '-';
            FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

            repeat

               s := 'insert into folio_inventario (ID_DOCUMENTO,ID_MOV,ID_TIPO_REGISTRO,DESCRIPCION,FECHA) values ('
                  + id_next_nota + ','
                  + inttostr(id_mov) + ','
                  + '14,'
                  + QuotedStr('Nota de Ajuste') + ','
                  + QuotedStr(DateToStr(Fecha.date)) + ')';

               if   not(PQueryADO(ModuloBD.qSS3, s, 'e', ''))
               then Exit;

               ModuloBD.qryexecute.Close;

               ModuloBD.qryexecute.SQL.Text := 'select ID_DOCUMENTO from folio_inventario where ID_DOCUMENTO='+id_next_nota;
               ModuloBD.qryexecute.Open;


               if   ModuloBD.qryexecute.RecordCount > 0
               then insertofolioinventario := True;

            until insertofolioinventario;

         end;

      end;

      // aqui tiene que ir el commit. 04/06/2025

      ModuloBD.bd_sqlserver.CommitTrans;

      if not(Edicion) then begin

         s := 'select d.ID_articulo, d.Cant, p.RUT, p.DV, a.NOMBRE, u.ABREV, d.preciounit, d.id_mov, n.nc_ndocto, '
            + 'n.nc_fecha, p.nombre as n_proveedor, d.cant as cantabs, n.ID_OPERADOR '
            + 'from detmovart d, articulo a , conversion_unid c, unidad u, nota_credito n, proveedor p '
            + 'where a.id_articulo=d.id_articulo '
            + 'and  c.id_articulo=a.id_articulo '
            + 'and u.id_unidad=c.id_unid_inventario '
            + 'and n.id_notacredito = ' + id_next_nota
            + ' and n.id_proveedor = p.id_proveedor '
            + 'and  d.id_mov= ' + inttostr(id_mov);

         if NAC = 5 then begin

            Application.CreateForm(TFrmRptNotaCredito, FrmRptNotaCredito);

            FrmRptNotaCredito.qrlabelidcd.caption := inttostr(IFOLIO_AJUSTE_BODEGA);

            FrmRptNotaCredito.QRLabel2.caption      := 'Nota de Credito';
            FrmRptNotaCredito.QRidmov.caption       := inttostr(id_mov);
            FrmRptNotaCredito.nombre_bodega.caption := cbBodega.Text;
            FrmRptNotaCredito.SubT.caption          := SubT.caption;
            FrmRptNotaCredito.iva.caption           := sImp1.caption;
            FrmRptNotaCredito.Imp2.caption          := SImp2.caption;
            FrmRptNotaCredito.total.caption         := total.caption;

            //FrmRptNotaCredito.tSSTable1.Open;
            FrmRptNotaCredito.qSS_Query1.SQL.Clear;
            FrmRptNotaCredito.qSS_Query1.SQL.Add(s);
            FrmRptNotaCredito.qSS_Query1.Open;

            FrmRptNotaCredito.QRLabel21.caption := 'Operador: ';
            FrmRptNotaCredito.QRDetalle.caption := '';

            if  (FrmRptNotaCredito.qSS_Query1.FieldByName('id_operador').asinteger <> NULL)
            and (FrmRptNotaCredito.qSS_Query1.FieldByName('id_operador').asinteger <> 0) then begin

               s := 'select id_operador,nombre,id_perfil from operador where id_operador='+FrmRptNotaCredito.qSS_Query1.FieldByName('id_operador').AsString;
               Query3.Close;
               Query3.SQL.Clear;
               Query3.SQL.Add(s);
               Query3.Open;

               nomoperador := Query3.FieldByName('nombre').AsString;
               FrmRptNotaCredito.QRLabel21.caption := 'Operador: ' + nomoperador;

            end;

            FrmRptNotaCredito.QuickRep1.Preview;
            FrmRptNotaCredito.Destroy;

         end
         else begin

            Application.CreateForm(TFrmRptNotaCredito, FrmRptNotaCredito);
            FrmRptNotaCredito.QRDetalle.caption := '';

            FrmRptNotaCredito.QRDetalle.caption := 'Descripcion / Detalle:  ' + Trim(edglosa.Text);

            FrmRptNotaCredito.qrlabelidcd.caption := inttostr(IFOLIO_AJUSTE_BODEGA);

            FrmRptNotaCredito.QRLabel2.caption := 'Ajuste Bodega';

            FrmRptNotaCredito.QRidmov.caption       := inttostr(id_mov);
            FrmRptNotaCredito.nombre_bodega.caption := cbBodega.Text;
            FrmRptNotaCredito.SubT.caption          := SubT.caption;
            FrmRptNotaCredito.iva.caption           := sImp1.caption;
            FrmRptNotaCredito.Imp2.caption          := SImp2.caption;
            FrmRptNotaCredito.total.caption         := total.caption;

            FrmRptNotaCredito.tSSTable1.Open;
            FrmRptNotaCredito.qSS_Query1.SQL.Clear;
            FrmRptNotaCredito.qSS_Query1.SQL.Add(s);
            FrmRptNotaCredito.qSS_Query1.Open;

            FrmRptNotaCredito.QuickRep1.Preview;
            FrmRptNotaCredito.Destroy;

         end;

         if   exp_excel.Checked
         then ExportaExcel(id_next_nota, inttostr(id_mov));

      end
      else begin

         if Editada then begin

            eId_mov.Text := inttostr(id_movEdicion);

            bt_imprime.Click;

         end;

      end;

      if IdNotaCreditoParaCentralizado <> '' then begin

         s := 'update nota_credito set id_comision='''+ID_COMISION_CENTRALIZADO+''', centralizado=1 '
             +' where id_notacredito='+IdNotaCreditoParaCentralizado;

         if   not(PQueryADO(ModuloBD.qSS1, s, 'e', ''))
         then Exit;

         s := 'update detalle_nc set id_comision='''+ID_COMISION_CENTRALIZADO+''', centralizado=1 '
             +' where id_notacredito='+IdNotaCreditoParaCentralizado;

         if   not(PQueryADO(ModuloBD.qSS1, s, 'e', ''))
         then Exit;

      end;

      LimpiaGrillas;

      CodProv.Text := '';
      Prov.Text    := '';
      Rut.Text     := '';
      Dv.Text      := '';
      ndocto.Text  := '';
      eId_mov.Text := '';
      enc.Text     := '';

      cbBodega.Enabled := True;
      Fecha.Enabled    := True;

      SgIngredientes.RowCount := 2;

      // BY HSB
      s := 'select codigo,valor,activo from parametro where codigo=248';
      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.SQL.Clear;
      ModuloBD.qSS_Query1.SQL.Add(s);
      ModuloBD.qSS_Query1.Open;

      if ModuloBD.qSS_Query1.FieldByName('valor').asinteger = 1 then begin

         s := 'select diafiscal from conf_sistema ';
         ModuloBD.qSS_Query1.Close;
         ModuloBD.qSS_Query1.SQL.Clear;
         ModuloBD.qSS_Query1.SQL.Add(s);
         ModuloBD.qSS_Query1.Open;

         Fecha.date := ModuloBD.qSS_Query1.FieldByName('diafiscal').AsDateTime;

      end
      else Fecha.date := date;

      cbx_factura.KeyValue := -1;
      cbx_factura.Enabled  := False;

      FrmMNotaAjuste.qSS_qm.Close;
      FrmMNotaAjuste.qSS_qm.Open;

   except

      if ModuloBD.bd_sqlserver.InTransaction then begin

         ShowMessage('ADVERTENCIA: No se logro insertar la informaciòn en la base de datos.'
                     +chr(13)
                     +'Por favor, intente nuevamente.');

         ModuloBD.bd_sqlserver.RollbackTrans;

      end;

   end;


   BtnProcesar.Enabled := True;

   Close;

end;

procedure TFrmNotaCredito.LimpiaGrillas;
var

   i: Integer;

begin

   for i := 0 to GrillaBorra.RowCount
   do  GrillaBorra.rows[i].Clear;

   GrillaBorra.RowCount := 2;

   for i := 0 to SgIngredientes.RowCount
   do  SgIngredientes.rows[i].Clear;

   SgIngredientes.RowCount := 2;

   for i := 0 to sgc.RowCount
   do  sgc.rows[i].Clear;

   sgc.RowCount := 2;

end;

function TFrmNotaCredito.LogNotAjuste(squery, detalle: string): Boolean;
Var

   ArchLog: TextFile;
   NombreLog: String;

begin

   NombreLog := ExtractFilePath(ParamStr(0)) + 'LogNOTAAJUSTE.txt';

   AssignFile(ArchLog, NombreLog);
      {$I-}
   append(ArchLog);
      {$I+}

   if   IOResult <> 0
   then Rewrite(ArchLog);

   Writeln(ArchLog, DateToStr(date) + ' - ' + TimeToStr(time));
   Writeln(ArchLog, detalle);

   Writeln(ArchLog, squery);

   Writeln(ArchLog, '--------------------------------------------------------------------------------------');
   CloseFile(ArchLog);

end;

procedure TFrmNotaCredito.ProvExit(Sender: TObject);
var

   s: string;

begin

   qSS_Qprov.Close;
   qSS_Qprov.SQL.Text := 'select * from proveedor where Nombre Like ' + QuotedStr(Prov.Text + '%');
   qSS_Qprov.Open;

   if (qSS_Qprov.RecordCount = 1) then begin

      CodProv.Text := qSS_Qprov.FieldByName('id_proveedor').AsString;
      Prov.Text := qSS_Qprov.FieldByName('nombre').AsString;
      Rut.Text := qSS_Qprov.FieldByName('Rut').AsString;
      Rut.Enabled := True;
      Dv.Text := qSS_Qprov.FieldByName('dv').AsString;
      ndocto.SetFocus;

   end
   else begin
    // APLICO FILTRO AL ADM DE PROVEEDORES

      FormMProv.qSS_Qprov.Close;
      FormMProv.qSS_Qprov.SQL.Text := 'select * from proveedor where Nombre Like ' + QuotedStr(Prov.Text + '%') + ' order by nombre';
      FormMProv.qSS_Qprov.Open;

      if FormMProv.qSS_Qprov.RecordCount = 0 then begin

        FormMProv.qSS_Qprov.Close;
        FormMProv.qSS_Qprov.SQL.Text := 'select * from proveedor order by nombre';
        FormMProv.qSS_Qprov.Open;

      end;

      FormMProv.ShowModal;

      CodProv.Text := FormMProv.qSS_Qprov.FieldByName('id_proveedor').AsString;
      Prov.Text    := FormMProv.qSS_Qprov.FieldByName('nombre').AsString;
      Rut.Text     := FormMProv.qSS_Qprov.FieldByName('Rut').AsString;
      Rut.Enabled  := True;
      Dv.Text      := FormMProv.qSS_Qprov.FieldByName('dv').AsString;

      ndocto.SetFocus;

      FormMProv.qSS_Qprov.Close;

   end;

   if CodProv.Text <> '' then begin

      s := 'select f.id_factura, CONCAT(''N.FACT: '',f.nfactura,'' - FECHA: '',CAST(f.fecha AS CHAR)) as glosa '
          +' from factura f , proveedor p where f.id_proveedor=p.id_proveedor and Not f.id_factura In (Select id_factura From nota_credito)'
          +' and f.id_proveedor = ' + CodProv.Text
          +' order by f.nfactura,p.nombre';

      qSS_Q4.Active := True;

      qSS_Q4.Close;
      qSS_Q4.SQL.Clear;
      qSS_Q4.SQL.Add(s);
      qSS_Q4.Open;

      DS_FACTURA.DataSet := qSS_Q4;

      cbx_factura.Enabled := True;

      ndocto.SetFocus;

   end;

end;

procedure TFrmNotaCredito.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  _FrmNotaajuste := False;
end;

procedure TFrmNotaCredito.FormShow(Sender: TObject);
begin
  _FrmNotaajuste := True;
end;

procedure TFrmNotaCredito.rbCPrecioClick(Sender: TObject);
var
  i: Integer;
  s: string;
begin

   if   esNotaAjuste
   then Comentario.caption := 'Para ajustar el costo de artículo ingreso en el campo precio el valor final deseado';

end;

procedure TFrmNotaCredito.Button1Click(Sender: TObject);
var
  i: Integer;
begin

  for i := 0 to SgIngredientes.RowCount - 1 do begin

    showmessage('Id_prod: ' + PRECIO_ORIGINAL[i].id_prod);
    showmessage('Precio: ' + PRECIO_ORIGINAL[i].Precio);

  end;

end;

procedure TFrmNotaCredito.bt_imprimeClick(Sender: TObject);
var

   NAC, nomoperador, s: string;

begin

  BtnProcesar.Enabled := False;

  Application.CreateForm(TFrmRptNotaCredito, FrmRptNotaCredito);

  // modificada 05/06/2025.

  s := 'select d.ID_articulo, d.Cant, d.PrecioUnit, a.NOMBRE, u.ABREV, p.id_proveedor, p.RUT, p.DV, p.NOMBRE as n_proveedor, '
      +'n.nc_ndocto, n.nc_fecha, n.id_operador '
      +'from detmovart d, articulo a , conversion_unid c, unidad u, nota_credito n, proveedor p '
      +'where a.id_articulo=d.id_articulo and  c.id_articulo=a.id_articulo and u.id_unidad=c.id_unid_inventario '
      +'and n.id_notacredito='+enc.Text
      +' and n.id_proveedor=p.id_proveedor and d.mov=-1 and d.id_mov='+eId_mov.Text;

  if (NACIMPRE = 5) or (NACIMPRE = 13) then begin

    FrmRptNotaCredito.QRLabel2.caption := 'Nota de Credito';
    FrmRptNotaCredito.nombre_bodega.caption := cbBodega.Text;
    FrmRptNotaCredito.QRidmov.caption := Trim(eId_mov.Text);

    ModuloBD.qryexecute.Close;
    ModuloBD.qryexecute.SQL.Text := 'select FOLIO_NOTA_CREDITO as ultfolionc from nota_credito where id_notacredito='+enc.Text;
    ModuloBD.qryexecute.Open;

    IFOLIO_AJUSTE_BODEGA := ModuloBD.qryexecute.FieldByName('ultfolionc').asinteger;

    FrmRptNotaCredito.qrlabelidcd.caption := inttostr(IFOLIO_AJUSTE_BODEGA);
    FrmRptNotaCredito.SubT.caption  := SubT.caption;
    FrmRptNotaCredito.iva.caption   := sImp1.caption;
    FrmRptNotaCredito.Imp2.caption  := SImp2.caption;
    FrmRptNotaCredito.total.caption := total.caption;

    FrmRptNotaCredito.tSSTable1.Open;

    FrmRptNotaCredito.qSS_Query1.SQL.Clear;
    FrmRptNotaCredito.qSS_Query1.SQL.Add(s);
    FrmRptNotaCredito.qSS_Query1.Open;

    FrmRptNotaCredito.QRLabel21.caption := 'Operador: ';

    if   (FrmRptNotaCredito.qSS_Query1.FieldByName('id_operador').asinteger <> NULL)
    and  (FrmRptNotaCredito.qSS_Query1.FieldByName('id_operador').asinteger <> 0)
    then begin

      s := 'select id_operador,nombre,id_perfil from operador where id_operador='+FrmRptNotaCredito.qSS_Query1.FieldByName('id_operador').AsString;

      Query3.Close;
      Query3.SQL.Clear;
      Query3.SQL.Add(s);
      Query3.Open;

      nomoperador := Query3.FieldByName('nombre').AsString;

      FrmRptNotaCredito.QRLabel21.caption := 'Operador: ' + nomoperador;

    end;

    FrmRptNotaCredito.QuickRep1.Preview;
    FrmRptNotaCredito.Destroy;

  end
  else begin

    ModuloBD.qryexecute.Close;
    ModuloBD.qryexecute.SQL.Text := 'select FOLIO_NOTA_CREDITO as ultfolionc from nota_credito where id_notacredito='+enc.Text;
    ModuloBD.qryexecute.Open;

    IFOLIO_AJUSTE_BODEGA := ModuloBD.qryexecute.FieldByName('ultfolionc').asinteger;

    FrmRptNotaCredito.QRLabel2.caption    := 'Ajuste Bodega';
    FrmRptNotaCredito.qrlabelidcd.caption := inttostr(IFOLIO_AJUSTE_BODEGA);

    FrmRptNotaCredito.QRDetalle.caption := 'Descripcion / Detalle: ' + Trim(edglosa.Text);
    FrmRptNotaCredito.QRidmov.caption   := Trim(eId_mov.Text);
    FrmRptNotaCredito.nombre_bodega.caption := cbBodega.Text;

    FrmRptNotaCredito.SubT.caption  := SubT.caption;
    FrmRptNotaCredito.iva.caption   := sImp1.caption;
    FrmRptNotaCredito.Imp2.caption  := SImp2.caption;
    FrmRptNotaCredito.total.caption := total.caption;

    FrmRptNotaCredito.tSSTable1.Open;

    FrmRptNotaCredito.qSS_Query1.SQL.Clear;
    FrmRptNotaCredito.qSS_Query1.SQL.Add(s);
    FrmRptNotaCredito.qSS_Query1.Open;

    FrmRptNotaCredito.QuickRep1.Preview;
    FrmRptNotaCredito.Destroy;

  end;

  if   exp_excel.Checked
  then ExportaExcel(enc.Text, eId_mov.Text);

  BtnProcesar.Enabled := True;

end;

procedure TFrmNotaCredito.rbambasClick(Sender: TObject);
begin
  //
end;

procedure TFrmNotaCredito.rbCCantidadClick(Sender: TObject);
var
  i: Integer;
  s: string;
begin
  SgIngredientes.ColWidths[3] := 70;
  SgIngredientes.ColWidths[4] := -1;
end;

procedure TFrmNotaCredito.SgIngredientesKeyPress(Sender: TObject;
  var Key: Char);
begin

   if (SgIngredientes.col = 2) or (SgIngredientes.col = 3) then

   if   not(Key in ['0' .. '9', chr(8), chr(46), chr(13)])
   then Key := chr(0);

end;

procedure TFrmNotaCredito.SgIngredientesDrawCell(Sender: TObject;
  ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
begin

   if (ARow = FilPinta) then begin

      SgIngredientes.Canvas.Brush.color := ClRed;
      SgIngredientes.Canvas.FillRect(SgIngredientes.CellRect(ACol, FilPinta));

   end;

end;

procedure TFrmNotaCredito.chkActivarCodigoBarraClick(Sender: TObject);
begin

   if chkActivarCodigoBarra.Checked = True then begin

      grpCodigoBarra.Enabled      := True;
      lblCodigo.Enabled           := True;
      txtCodigo.Enabled           := True;
      btnEnter.Enabled            := True;
      chkIngresarCantidad.Enabled := True;

      txtCodigo.SetFocus;

   end
   else begin

      grpCodigoBarra.Enabled      := False;
      lblCodigo.Enabled           := False;
      txtCodigo.Enabled           := False;
      btnEnter.Enabled            := False;
      chkIngresarCantidad.Enabled := False;

   end;

end;

procedure TFrmNotaCredito.txtCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

   if   Ord(Key) = 13
   then btnEnterClick(Sender);

end;

procedure TFrmNotaCredito.chkIngresarCantidadClick(Sender: TObject);
begin
  txtCodigo.SetFocus;
end;

procedure TFrmNotaCredito.btnEnterClick(Sender: TObject);
var

  SQL, cantidad, NombreArticulo: string;
  i, code: Integer;
  f: extended;

begin

   // BUSCAR EL CODIGO DE BARRA
   if FrmNotaCredito.TipoNotaAjuste = 8
   then SQL := 'SELECT id_articulo, nombre FROM articulo WHERE codigo_barra_uinventario=''' + Trim(txtCodigo.Text) + ''''
   else SQL := 'SELECT id_articulo, nombre FROM articulo WHERE codigo_barra_ucompra=''' + Trim(txtCodigo.Text) + '''';

   PQueryADO(ModuloBD.qSS_QBarra, SQL, 'o', 'Consulta código de barra');

   if ModuloBD.qSS_QBarra.Eof then begin

      Application.MessageBox('¡Código de barra no existe!', 'Error', MB_ICONERROR);
      cantidad := '';
      txtCodigo.Text := '';
      txtCodigo.SetFocus;
      exit;

   end;

   // SI ES QUE HAY QUE INGRESAR CANTIDAD AL TIRO
   if chkIngresarCantidad.Checked = True then begin

      code := 1;
      NombreArticulo := ModuloBD.qSS_QBarra.FieldByName('nombre').AsString;

      while code <> 0 do begin

         cantidad := InputBox('BackOffice', NombreArticulo + ' - Ingrese cantidad : ', '');
         val(Trim(cantidad), f, code);

         if cantidad = '' then begin

            code := 0;
            txtCodigo.Text := '';
            txtCodigo.SetFocus;

            exit;

         end;

         if   code <> 0
         then MessageDlg('¡Ingrese una cantidad válida!', mtError, [mbOk], 0);

      end;

   end;

   SgIngredientes.Row := SgIngredientes.RowCount - 1;
   SgIngredientes.col := 0;

   SgIngredientes.Cells[SgIngredientes.col, SgIngredientes.Row] := ModuloBD.qSS_QBarra.FieldByName('id_articulo').AsString;
   SendKeys('{TAB}', False);
   SendKeys('{TAB}', False);

   if   cantidad <> ''
   then SgIngredientes.Cells[2, SgIngredientes.Row] := Trim(cantidad)
   else SgIngredientes.Cells[2, SgIngredientes.Row] := '1';

   SgIngredientes.SetFocus;

   txtCodigo.Text := '';

end;

procedure TFrmNotaCredito.bt_agregaClick(Sender: TObject);
begin

   if SgIngredientes.rows[SgIngredientes.RowCount - 1].strings[0] <> '' then begin

      SgIngredientes.RowCount := SgIngredientes.RowCount + 1;
      SgIngredientes.Row := SgIngredientes.Row + 1;
      SgIngredientes.col := 0;
      SgIngredientes.SetFocus;

   end;

end;

function TFrmNotaCredito.LastId: Integer;
begin

  Result := 0;
  ModuloBD.qSS1.Close;
  ModuloBD.qSS1.SQL.Text := 'select IDENT_CURRENT(' + QuotedStr('nota_credito') + ') as lastid';
  ModuloBD.qSS1.Open;
  Result := ModuloBD.qSS1.FieldByName('lastid').asinteger;

end;

function TFrmNotaCredito.verificostock(idart, idbodega: string): real;
begin

  Result := 0;
  ModuloBD.qSS4.Close;
  ModuloBD.qSS4.SQL.Text := 'select cantidad from stock_bodega where id_bodega='
    + idbodega + ' and id_articulo=' + QuotedStr(idart);
  ModuloBD.qSS4.Open;
  if ModuloBD.qSS4.RecordCount > 0 then
    Result := ModuloBD.qSS4.FieldByName('cantidad').Asfloat;

end;

Procedure TFrmNotaCredito.LimpiaGrilla;
Var
  i: Integer;
begin
  For i := 1 to SgIngredientes.RowCount do
  begin
    SgIngredientes.rows[i].Clear;
  end;
  SgIngredientes.RowCount := 2;

end;

procedure TFrmNotaCredito.cbx_facturaClick(Sender: TObject);
var

   s: string;

   fila: TStringList;

   i: Integer;

   TotalDescto, SubTotal : real;

begin

   if   cbx_factura.Text = ''
   then exit;

   LimpiaGrilla;

   txt_idfactura.Text := inttostr(cbx_factura.KeyValue);

   if   txt_idfactura.Text = ''
   then exit;

   // se modifica query para agregar descuentos - 16/06/2023

   s := 'select d.id_articulo,d.cantidad,d.precio, d.imp1,d.imp2, a.nombre, d.desc_porc, '
       +'d.desc_monto, d.recargo_monto, (d.precio * d.cantidad) as subtotal, u.nombre as unidad '
       +'from detalle_factura d, articulo a, conversion_unid c, unidad u '
       +'where d.id_factura=' + txt_idfactura.Text
       +'and d.id_articulo=a.id_articulo and d.id_articulo=c.id_articulo '
       +'and c.id_unid_compra=u.id_unidad';
   PQueryADO(ModuloBD.qSS_QLlenaGr, s, 'o', 'Llena Nota Credito segun PROVEEDOR');

   i := 1;
   TotalDescto := 0;

   while not ModuloBD.qSS_QLlenaGr.Eof do begin

      fila := TStringList.Create;

      with fila do
      begin

         Add(ModuloBD.qSS_QLlenaGr.FieldByName('id_articulo').AsString);
         Add(ModuloBD.qSS_QLlenaGr.FieldByName('nombre').AsString);
         Add(Format('%12.2f', [ModuloBD.qSS_QLlenaGr.FieldByName('cantidad').Asfloat]));
         Add(Format('%12.2f', [ModuloBD.qSS_QLlenaGr.FieldByName('precio').Asfloat]));
         Add(ModuloBD.qSS_QLlenaGr.FieldByName('unidad').AsString);
         Add(Format('%12.2f', [ModuloBD.qSS_QLlenaGr.FieldByName('desc_porc').Asfloat]));
         Add(Format('%12.2f', [ModuloBD.qSS_QLlenaGr.FieldByName('desc_monto').Asfloat]));
         Add(Format('%12.2f', [ModuloBD.qSS_QLlenaGr.FieldByName('recargo_monto').Asfloat]));

         TotalDescto := ModuloBD.qSS_QLlenaGr.FieldByName('desc_monto').Asfloat;

         SubTotal := ModuloBD.qSS_QLlenaGr.FieldByName('subtotal').Asfloat - TotalDescto;

         Add(Format('%12.2f', [SubTotal]));
         Add(Format('%12.2f', [ModuloBD.qSS_QLlenaGr.FieldByName('imp1').Asfloat]));
         Add(Format('%12.2f', [ModuloBD.qSS_QLlenaGr.FieldByName('imp2').Asfloat]));

      end;

      SgIngredientes.rows[i] := fila;
      SgIngredientes.RowCount := SgIngredientes.RowCount + 1;
      fila.free;

      i := i + 1;

      ModuloBD.qSS_QLlenaGr.Next;

   end;

   ActTotales;

end;

procedure TFrmNotaCredito.ndoctoKeyPress(Sender: TObject; var Key: Char);
begin
  if not(Key in ['0' .. '9', chr(8)]) then
    Key := chr(0);
end;

end.
