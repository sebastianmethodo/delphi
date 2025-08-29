unit UFrmNotaAjuste;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, Grids, ExtCtrls, Db, Shared, decgral,
  System.Variants,
  ufrmutilitarios, Mask, Sndkey32, DBCtrls, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdHTTP, IdIOHandler, IdIOHandlerSocket,
  IdIOHandlerStack, IdSSL, IdSSLOpenSSL, Vcl.OleServer, ExcelXP, Data.Win.ADODB,
  Excel2000;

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

  TFrmNotaAjuste = class(TForm)
    Eliminar: TButton;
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
    Button1: TButton;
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
    btnEnter: TBitBtn;
    chkIngresarCantidad: TCheckBox;
    Txt_FacturaProveedor: TEdit;
    txt_idfactura: TEdit;
    bt_agrega: TButton;
    IdSSLIOHandlerSocketOpenSSL1: TIdSSLIOHandlerSocketOpenSSL;
    GroupBox3: TGroupBox;
    bt_imprime: TBitBtn;
    BtnProcesar: TBitBtn;
    Volver: TBitBtn;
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
    btnsolicita: TBitBtn;
    BtnAutorizar: TBitBtn;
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
    procedure grpCodigoBarraClick(Sender: TObject);
    procedure cbBodegaExit(Sender: TObject);
    procedure btnsolicitaClick(Sender: TObject);
    procedure BtnAutorizarClick(Sender: TObject);
  private
    { Private declarations }
  public

    Edicion: Boolean;
    tipo: string;
    Sw: Boolean;
    PRECIO_ORIGINAL: array [0 .. 500] of LlenaArrePrecio;
    ValImp1, ValImp2, Imp1, Imp2, Precio, SubImp1, SubImp2: real;
    { Public declarations }
    esNotaAjuste: Boolean;
    TipoNotaAjuste: Integer;
    recalcula: Boolean;
    pase: Boolean;

    Function ExportaExcel(npedido: String; idtra: string): Boolean;
    function LogNotAjuste(squery, detalle: string): Boolean;
    function LastId: Integer;
    function verificostock(idart, idbodega: string): real;

  end;

var
  FrmNotaAjuste: TFrmNotaAjuste;
  Sw, swok: Boolean;
  vTotal: real;
  IFOLIO_AJUSTE_BODEGA, FilPinta, ColPinta: Integer;
  MANDA_A_ELIMINAR: Boolean;

procedure ActTotales;
Procedure Operador_Transaccion(NAC: Integer;
  Head, ndocto, CodProv, total: string);

implementation

uses UFrmMArticulos, DmBD, UFrmMProv, UReceta, UFrmMSubRecetas,
  UFrmMNotaAjuste, Main, UFrmRptNotaAjuste, FrmAlertaInvPausado;

{$R *.DFM}

Function TFrmNotaAjuste.ExportaExcel(npedido: String; idtra: string): Boolean;
var
  s, s1: String;
  fila: Integer;
  Hoja: _WorkSheet;
  color: OleVariant;
  FileExterno: string;
  total: real;
begin

  FrmNotaAjuste.Guardar.InitialDir := ExtractFilePath(ParamStr(0));

  s1 := 'select *, n.nc_ndocto,n.nc_fecha,p.nombre as n_proveedor from ' +
    'detmovart d, articulo a , conversion_unid c, unidad u, nota_credito n, proveedor p '
    + 'where a.id_articulo=d.id_articulo ' + 'and  c.id_articulo=a.id_articulo '
    + 'and u.id_unidad=c.id_unid_inventario ' + 'and n.id_notacredito = ' +
    npedido + ' and n.id_proveedor = p.id_proveedor ' +
    'and  d.id_mov= ' + idtra;

  { s1 := 'SELECT DISTINCT    dbo.nota_credito.NC_FECHA,  dbo.nota_credito.NC_NDOCTO, dbo.detalle_nc.DNC_PRECIOUNIT,'
    + '  dbo.articulo.NOMBRE,  dbo.proveedor.NOMBRE AS proveedor,  dbo.detalle_nc.id_articulo, '
    + '  dbo.detalle_nc.DNC_CANTIDAD, dbo.unidad.ABREV, dbo.detmovart.PrecioUnit, dbo.detmovart.costounit,'
    + '  dbo.proveedor.RUT,  dbo.proveedor.DV, dbo.proveedor.id_proveedor FROM   dbo.nota_credito   '
    + '  LEFT OUTER JOIN dbo.detalle_nc ON (dbo.nota_credito.ID_NOTACREDITO = dbo.detalle_nc.ID_NOTACREDITO) '
    + '  LEFT OUTER JOIN dbo.proveedor ON (dbo.nota_credito.ID_PROVEEDOR = dbo.proveedor.id_proveedor)  '
    + '  LEFT OUTER JOIN dbo.articulo ON (dbo.detalle_nc.id_articulo = dbo.articulo.ID_ARTICULO)    '
    + '  LEFT OUTER JOIN dbo.conversion_unid ON (dbo.detalle_nc.id_articulo = dbo.conversion_unid.ID_ARTICULO) '
    + '  LEFT OUTER JOIN dbo.unidad ON (dbo.unidad.ID_UNIDAD = dbo.conversion_unid.ID_UNID_INVENTARIO) '
    + '  LEFT OUTER JOIN dbo.detmovart ON (dbo.detalle_nc.id_articulo = dbo.detmovart.ID_articulo) '
    + ' WHERE  dbo.nota_credito.id_notacredito =' + npedido+' order by dbo.detalle_nc.id_articulo'; }

  ModuloBD.qSS_QExcel.Close;
  ModuloBD.qSS_QExcel.SQL.Clear;
  ModuloBD.qSS_QExcel.SQL.Add(s1);
  ModuloBD.qSS_QExcel.Open;

  FrmNotaAjuste.Guardar.FileName := 'Ajuste Bodega N° ' + npedido + ' Mov ' +
    idtra + '.xlsx';

  if FrmNotaAjuste.Guardar.Execute then
    FileExterno := FrmNotaAjuste.Guardar.FileName;

  if FileExterno <> '' then
  begin

    FormatSettings.DateSeparator := '-';
    FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

    FrmNotaAjuste.Excel.Connect;
    FrmNotaAjuste.Excel.Workbooks.Add(NULL, 0);

    Hoja := FrmNotaAjuste.Excel.Worksheets.Item[1] as _WorkSheet;
    Hoja.Name := 'Ajuste_Bodega ' + npedido;

    // Generar el encabezado del archivo excel y determino propiedades gráficas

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

    Hoja.Cells.Item[9, 3] := 'Unidad';
    Hoja.Range['C9', 'C9'].Font.Bold := True;
    Hoja.Range['C9', 'C9'].Font.color := clBlack;
    Hoja.Range['C9', 'C9'].Borders.color := clBlack;
    Hoja.Range['C9', 'C9'].Interior.color := clMoneyGreen;
    Hoja.Range['C9', 'C9'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[9, 4] := 'Cant. Original';
    Hoja.Range['D9', 'D9'].Font.Bold := True;
    Hoja.Range['D9', 'D9'].Font.color := clBlack;
    Hoja.Range['D9', 'D9'].Borders.color := clBlack;
    Hoja.Range['D9', 'D9'].Interior.color := clMoneyGreen;
    Hoja.Range['D9', 'D9'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[9, 5] := 'Nueva Cantidad';
    Hoja.Range['E9', 'E9'].Font.Bold := True;
    Hoja.Range['E9', 'E9'].Font.color := clBlack;
    Hoja.Range['E9', 'E9'].Borders.color := clBlack;
    Hoja.Range['E9', 'E9'].Interior.color := clMoneyGreen;
    Hoja.Range['E9', 'E9'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[9, 6] := 'Diferencia';
    Hoja.Range['F9', 'F9'].Font.Bold := True;
    Hoja.Range['F9', 'F9'].Font.color := clBlack;
    Hoja.Range['F9', 'F9'].Borders.color := clBlack;
    Hoja.Range['F9', 'F9'].Interior.color := clMoneyGreen;
    Hoja.Range['F9', 'F9'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[9, 7] := 'Precio Unit.';
    Hoja.Range['G9', 'G9'].Font.Bold := True;
    Hoja.Range['G9', 'G9'].Font.color := clBlack;
    Hoja.Range['G9', 'G9'].Borders.color := clBlack;
    Hoja.Range['G9', 'G9'].Interior.color := clMoneyGreen;
    Hoja.Range['G9', 'G9'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[9, 8] := 'PU Modif.';
    Hoja.Range['H9', 'H9'].Font.Bold := True;
    Hoja.Range['H9', 'H9'].Font.color := clBlack;
    Hoja.Range['H9', 'H9'].Borders.color := clBlack;
    Hoja.Range['H9', 'H9'].Interior.color := clMoneyGreen;
    Hoja.Range['H9', 'H9'].HorizontalAlignment := xlCenter;

    Hoja.Cells.Item[9, 9] := 'Total';
    Hoja.Range['I9', 'I9'].Font.Bold := True;
    Hoja.Range['I9', 'I9'].Font.color := clBlack;
    Hoja.Range['I9', 'I9'].Borders.color := clBlack;
    Hoja.Range['I9', 'I9'].Interior.color := clMoneyGreen;
    Hoja.Range['I9', 'I9'].HorizontalAlignment := xlCenter;

    { s1 := 'select *, n.nc_ndocto,n.nc_fecha,p.nombre as n_proveedor from ' +
      'detmovart d, articulo a , conversion_unid c, unidad u, nota_credito n, proveedor p '
      + 'where a.id_articulo=d.id_articulo ' +
      'and  c.id_articulo=a.id_articulo ' +
      'and u.id_unidad=c.id_unid_inventario ' + 'and n.id_notacredito = ' +
      npedido + ' and n.id_proveedor = p.id_proveedor ' +
      'and  d.id_mov= ' + idtra;
    }
    s1 := 'SELECT  dbo.detalle_nc.ID_NOTACREDITO,  dbo.detalle_nc.id_articulo,  dbo.detalle_nc.DNC_PRECIOUNIT,'
      + ' dbo.detalle_nc.DNC_CANTIDAD,  dbo.detalle_nc.ID_PROVEEDOR,  dbo.detalle_nc.SUBIDA_CLOUD, '
      + ' dbo.detalle_nc.id_detallenc, dbo.detalle_nc.DNC_DIFERENCIA, dbo.detalle_nc.DNC_PRECIOUNIT_MODIFICADO,'
      + ' dbo.detalle_nc.DNC_CANTIDAD_NUEVA,  dbo.articulo.NOMBRE,  dbo.unidad.ABREV '
      + ' FROM  dbo.detalle_nc ' +
      '  LEFT OUTER JOIN dbo.articulo ON (dbo.detalle_nc.id_articulo = dbo.articulo.ID_ARTICULO) '
      + '  LEFT OUTER JOIN dbo.conversion_unid ON (dbo.articulo.ID_ARTICULO = dbo.conversion_unid.ID_ARTICULO) '
      + '  LEFT OUTER JOIN dbo.unidad ON (dbo.conversion_unid.ID_UNID_INVENTARIO = dbo.unidad.ID_UNIDAD) '
      + ' WHERE  dbo.detalle_nc.id_notacredito = ' + npedido;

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
    Hoja.Range['G1', 'G1'].ColumnWidth := 14.00;
    Hoja.Range['H1', 'H1'].ColumnWidth := 14.00;
    Hoja.Range['I1', 'I1'].ColumnWidth := 14.00;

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

      Hoja.Cells.Item[fila, 3] := ModuloBD.qSS_QExcel.FieldByName
        ('abrev').AsString;
      Hoja.Range['C' + inttostr(fila), 'C' + inttostr(fila)
        ].Interior.color := color;
      Hoja.Range['C' + inttostr(fila), 'C' + inttostr(fila)].HorizontalAlignment
        := xlRight;

      Hoja.Cells.Item[fila, 4] := FormatFloat('0.00',
        abs(ModuloBD.qSS_QExcel.FieldByName('DNC_CANTIDAD').Asfloat));
      Hoja.Range['D' + inttostr(fila), 'D' + inttostr(fila)
        ].Interior.color := color;
      Hoja.Range['D' + inttostr(fila), 'D' + inttostr(fila)].HorizontalAlignment
        := xlRight;

      Hoja.Cells.Item[fila, 5] := FormatFloat('0.00',
        abs(ModuloBD.qSS_QExcel.FieldByName('DNC_CANTIDAD_NUEVA').Asfloat));
      Hoja.Range['E' + inttostr(fila), 'E' + inttostr(fila)
        ].Interior.color := color;
      Hoja.Range['E' + inttostr(fila), 'E' + inttostr(fila)].HorizontalAlignment
        := xlRight;

      Hoja.Cells.Item[fila, 6] := FormatFloat('0.00',
        abs(ModuloBD.qSS_QExcel.FieldByName('DNC_DIFERENCIA').Asfloat));
      Hoja.Range['F' + inttostr(fila), 'F' + inttostr(fila)
        ].Interior.color := color;
      Hoja.Range['F' + inttostr(fila), 'F' + inttostr(fila)].HorizontalAlignment
        := xlRight;

      Hoja.Cells.Item[fila, 7] := FormatFloat('0.00',
        abs(ModuloBD.qSS_QExcel.FieldByName('DNC_PRECIOUNIT').Asfloat));
      Hoja.Range['G' + inttostr(fila), 'G' + inttostr(fila)
        ].Interior.color := color;
      Hoja.Range['G' + inttostr(fila), 'G' + inttostr(fila)].HorizontalAlignment
        := xlRight;

      Hoja.Cells.Item[fila, 8] := ModuloBD.qSS_QExcel.FieldByName
        ('DNC_PRECIOUNIT_MODIFICADO').AsString;
      Hoja.Range['H' + inttostr(fila), 'H' + inttostr(fila)
        ].Interior.color := color;
      Hoja.Range['H' + inttostr(fila), 'H' + inttostr(fila)].HorizontalAlignment
        := xlRight;

      Hoja.Cells.Item[fila, 9] :=
        FloatToStr(abs(ModuloBD.qSS_QExcel.FieldByName('DNC_PRECIOUNIT').Asfloat
        * ModuloBD.qSS_QExcel.FieldByName('DNC_CANTIDAD_NUEVA').Asfloat));

      total := total + abs(ModuloBD.qSS_QExcel.FieldByName('DNC_PRECIOUNIT')
        .Asfloat * ModuloBD.qSS_QExcel.FieldByName
        ('DNC_CANTIDAD_NUEVA').Asfloat);
      fila := fila + 1;
      ModuloBD.qSS_QExcel.Next;
    end;
    fila := fila + 1;
    Hoja.Cells.Item[fila, 8] := 'Total Neto ';
    Hoja.Cells.Item[fila, 8].Font.Bold := True;
    Hoja.Cells.Item[fila, 8].Font.Size := 13;
    Hoja.Range['H' + inttostr(fila), 'H' + inttostr(fila)].HorizontalAlignment
      := xlRight;
    Hoja.Cells.Item[fila, 9] := FloatToStr(total);
    Hoja.Cells.Item[fila, 9].Font.Bold := True;
    Hoja.Cells.Item[fila, 9].Font.Size := 13;
    Hoja.Range['I' + inttostr(fila), 'I' + inttostr(fila)].HorizontalAlignment
      := xlRight;
    { FrmNotaAjuste.Excel.ActiveWorkbook.SaveAs( FileExterno,
      EmptyParam, EmptyParam, EmptyParam,
      EmptyParam, EmptyParam, xlNoChange,
      EmptyParam, EmptyParam, EmptyParam,
      EmptyParam, EmptyParam, 0); }

    FrmNotaAjuste.Excel.ActiveWorkbook.SaveAs(FileExterno, EmptyParam,
      EmptyParam, EmptyParam, EmptyParam, EmptyParam, xlNoChange, EmptyParam,
      EmptyParam, EmptyParam, EmptyParam, 0);
    FrmNotaAjuste.Excel.Quit;
    FrmNotaAjuste.Excel.Disconnect;
  end;
end;

Function TFrmNotaAjuste.FnCantidadAnterior(id: Integer): real;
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

// -------------------
Procedure TFrmNotaAjuste.InsertaEdicionNC(bo, bd, TipoMov: string;
  mov, id_movE, id_movO, id_articulo, TipoNota: Integer;
  PunitC, Costo, cant, Ultpreciox: real);
var
  s: string;
  b_origen, b_destino, id_centro_ingreso, id_bodega: Integer;
  En_Stock, Saldo_en_bodega, xprecioart, xpreciounit, total, CostoAnt, CostoArt,
    impx, SaldoBodAnt: real;
  debe, haber: string;
  NuevoCPP, impuesto2, stockant: real;
begin

  // buscamos la linea a eliminar en DetMovArt
  s := 'select id_centroingreso,id_bodorigen,id_boddestino,id_bodega ' +
    'from detmovart where id_articulo = ' + inttostr(id_articulo) +
    ' and id_mov = ' + inttostr(id_movO);
  PQueryADO(ModuloBD.qSS, s, 'o', 'buscando datos en detmovart Elim.NC');
  b_origen := ModuloBD.qSS.FieldByName('id_bodorigen').asinteger;
  b_destino := ModuloBD.qSS.FieldByName('id_boddestino').asinteger;
  id_centro_ingreso := ModuloBD.qSS.FieldByName('id_centroingreso').asinteger;
  id_bodega := ModuloBD.qSS.FieldByName('id_bodega').asinteger;

  // Obtengo Impuesto2 del articulo
  s := 'select impuesto2 from articulo where id_articulo=' +
    inttostr(id_articulo);
  PQueryADO(ModuloBD.qSS, s, 'o', 'buscando Impuesto2 en articulo');
  impuesto2 := (ModuloBD.qSS.FieldByName('impuesto2').Asfloat / 100) + 1;
  // -----------------------------

  if TipoMov = 'ELIMINACION' then
  begin
    En_Stock := StockOculto(id_articulo);
    Saldo_en_bodega := FnSaldoArtBod(id_articulo, id_bodega) + cant;
    // Re-integrando el STOCK A LA BODEGA
    SaldoBodAnt := FnSaldoArtBod(id_articulo, id_bodega);
  end
  else
  begin
    En_Stock := StockOculto(id_articulo); // Stock Recalculado
    if TipoNota = 46 then
    begin // Edicion Notas de Credito x Precio
      Saldo_en_bodega := FnSaldoArtBod(id_articulo, id_bodega);
      SaldoBodAnt := FnSaldoArtBod(id_articulo, id_bodega);
      if En_Stock <> 0 then
        NuevoCPP := ((En_Stock * Costo) + ((PunitC * impuesto2) * cant))
          / En_Stock
      else
        NuevoCPP := Costo;

      Costo := NuevoCPP;
    end
    else if TipoNota = 23 then
    begin // Edicion de Notas de Credito x Cantidad
      stockant := En_Stock; // El StockRecalculado, es el stock anterior
      En_Stock := En_Stock + cant;
      // Cant, viene en NEGATIVO cuando ingresa al Procedure
      Saldo_en_bodega := FnSaldoArtBod(id_articulo, id_bodega) + cant +
        FnCantidadAnterior(id_articulo);
      SaldoBodAnt := FnSaldoArtBod(id_articulo, id_bodega) +
        FnCantidadAnterior(id_articulo);
      if En_Stock <> 0 then
        NuevoCPP := ((stockant * Costo) + ((PunitC * impuesto2) * cant))
          / En_Stock
      else
        NuevoCPP := Costo;

      Costo := NuevoCPP;
    end
    else if TipoNota = 47 then
    begin
      Saldo_en_bodega := FnSaldoArtBod(id_articulo, id_bodega);
      SaldoBodAnt := FnSaldoArtBod(id_articulo, id_bodega);
      if En_Stock <> 0 then
        NuevoCPP := ((En_Stock * Costo) + ((PunitC * impuesto2) * cant))
          / En_Stock
      else
        NuevoCPP := Costo;

      Costo := NuevoCPP;
    end
    else if TipoNota = 32 then
    begin
      En_Stock := En_Stock + cant;
      Saldo_en_bodega := FnSaldoArtBod(id_articulo, id_bodega) -
        FnCantidadAnterior(id_articulo) + cant;
      SaldoBodAnt := FnSaldoArtBod(id_articulo, id_bodega) -
        FnCantidadAnterior(id_articulo)
    end;
  end;

  total := cant * Costo;
  CostoAnt := Costo;
  CostoArt := Costo;
  // El nuevo CPP va a corresponder al que nos entregue la función de Re-Calculo

  if mov > 0 then
  begin
    debe := n2bd(cant);
    haber := '0';
  end
  else
  begin
    debe := '0';
    haber := n2bd(cant * -1);
  end;

  if ((TipoNota = 46) or (TipoNota = 47)) and (TipoMov = 'EDICION') then
  begin
    debe := '0';
    haber := '0';
  end;

  if total < 0 then
    total := total * -1;

  // BY HSB
  xpreciounit := PunitC;
  // xprecioart:= Ultpreciox;
  ModuloBD.qSS3.Close;
  ModuloBD.qSS3.SQL.Text := 'select impuesto2 from articulo where id_articulo='
    + inttostr(id_articulo);
  ModuloBD.qSS3.Open;
  if (ModuloBD.qSS3.FieldByName('impuesto2').Asfloat <> 0) and
    (ModuloBD.qSS3.FieldByName('impuesto2').Asfloat <> NULL) then
  begin
    impx := 1 + (ModuloBD.qSS3.FieldByName('impuesto2').Asfloat / 100);
    xpreciounit := PunitC / impx;
    // xprecioart:= Ultpreciox* (1 + Impx);
  end;
  /// ///////////////

  // insercion en la demovart
  s := 'insert into detMovArt (id_mov,id_tipo,nmov,' +
    'id_articulo,PrecioUnit,cant,' + 'enstock,id_bodOrigen,' +
    'id_bodDestino,mov,saldo,debe,haber,total,' +
    'CostoUnitAnt,CostoUnit,StockAnt,id_bodega,id_centroingreso,borigen,bdestino)'
    + ' values (' + inttostr(id_movE) + ',' + inttostr(TipoNota) + ',' //
    + inttostr(id_movE) + ',' // NMOV
    + inttostr(id_articulo) + ',' + n2bd(xpreciounit) + ',' + n2bd(cant) + ',' +
    n2bd(En_Stock) + ',' // enstock
    + inttostr(b_origen) + ',' + inttostr(b_destino) + ',' + inttostr(mov) + ','
    + FloatToStr(Saldo_en_bodega) + ',' + debe + ',' + haber + ',' +
    Format('%12.2f', [total]) + ',' // total
    + Format('%12.2f', [CostoAnt]) + ',' + Format('%12.2f', [PunitC]) + ',' +
    Format('%12.2f', [SaldoBodAnt]) + ',' // Saldo Anterior en Bodega de Compra
    + inttostr(id_bodega) + ',' + inttostr(id_centro_ingreso) + ',' + '''' + bo
    + ' [AJB]' + ''',' + '''' + bd + '''' + ')';

  LogNotAjuste(s, 'Proceso: Inserta en DetMovArt');

  PQueryADO(ModuloBD.qSS, s, 'e', 'Insertando en DetMovArt Elim.NCxCant');

  // Actualizando Articulo ---> PRECIO
  // BY HSB preciounit = valor columna precio de la grilla
  s := 'update articulo set precio=' + Format('%12.2f', [Ultpreciox]) +
    ', ultprecio=' + Format('%12.2f', [Ultpreciox]) +
    ', subida_cloud=0 where id_articulo=' + inttostr(id_articulo);
  PQueryADO(ModuloBD.qSS, s, 'e', 'Actualiza Precio del articulo');

  // Actualizando Stock_Bodega
  s := 'update stock_bodega set subida_cloud=0, cantidad = ' +
    FloatToStr(Saldo_en_bodega) + ' where id_articulo = ' +
    inttostr(id_articulo) + ' and id_bodega = ' + inttostr(id_bodega);
  PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando en StockBodega Elim.NCxCant');

  // Actualizo CPP_RECALCULADO y STOCK_TOTAL_OCULTO
  s := 'update detmovart set cpp_recalculado = ' + Format('%12.2f', [CostoArt])
    + ',' + ' stock_total_oculto = ' + Format('%12.2f', [En_Stock]) +
    ' where id_mov = ' + inttostr(id_movE) + ' and id_articulo = ' +
    inttostr(id_articulo);

  LogNotAjuste(s, 'Proceso: Edicion en DetMovArt');

  PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando en CPP Elim.NCxCant');

end;
// --

Function TFrmNotaAjuste.ExisteEnFacturaRespaldo(id: string): Boolean;
var
  i, Encontre: Integer;
begin
  Encontre := 0;
  For i := 1 to sgc.RowCount - 1 do
    if Trim(id) = Trim(sgc.rows[i].strings[0]) then
      Encontre := 1;

  if Encontre = 0 then
    Result := False
  else
    Result := True;
end;

Function TFrmNotaAjuste.ExisteEnFactura(id, factura: string): Boolean;
var
  s: string;
begin
  if (id <> '') AND (factura <> '') then
  begin
    s := 'select id_articulo from detalle_factura where id_articulo=' + id +
      ' and id_factura=' + factura;
    PQueryADO(ModuloBD.qSS_QLlenaGr, s, 'o',
      'Busca ARTICULO si existia en la FACTURA');

    if ModuloBD.qSS_QLlenaGr.FieldByName('id_articulo').AsString = '' then
      Result := False
    else
      Result := True;
  end
  else
    Result := False;
end;

// ************************************************************************//
procedure TFrmNotaAjuste.SgIngredientesKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  code: Integer;
  vTotal, aux, A, InvXCompra: real;
  sborigen, coma, s: string;
  PrecioNeto, i: real;
  Sw3: Boolean;
  Valor, FTotal, vSubtotal, vIMp1, vImp2, ImpuestoCorre, precioCompra: real;
  tmp: string; // alejandra
  Cont, j, FilaActual: Integer;
  cantnueva, CantAnt, precionuevo, precioanterior: real;
  precsinimp2, precneto, fiva: real;
begin

  if cbBodega.Text = '' then
  begin
    showmessage('Debe Seleccionar una bodega para poder continuar!.');
    cbBodega.SetFocus;
    exit;
  end;

  if (Key in [VK_TAB]) and ((SgIngredientes.col = 1)) and
    (SgIngredientes.rows[SgIngredientes.Row].strings[1] <> '') then
    Sw3 := False;


  // NO SE PUEDE MODIFICAR EL PRECIO DE LA NOTA DE AJUSTE
  // SI HAY PROBLEMAS EN EL CPP SE DEBE MODIFICAR LA FACTURA

  // validacion para el campo de cantidad cero  inicio Alejandra
  If (TipoNotaAjuste = NOTA_CREDITO) or (TipoNotaAjuste = NOTA_DEBITO) then
  begin
    tmp := SgIngredientes.Cells[3, SgIngredientes.Row];
    if ((Trim(tmp) = '0.00') or (Trim(tmp) = '0.0')) then
    begin
      showmessage('Sólo se permiten números mayor a Cero');
      SgIngredientes.Cells[3, SgIngredientes.Row] := '0';
      exit;
    end;
  end;
  // ------------fin alejandra
  if (Key in [VK_TAB]) and (SgIngredientes.col >= 3) then
  begin
    if SgIngredientes.rows[SgIngredientes.Row].strings[3] <> '' then
      SgIngredientes.Cells[3, SgIngredientes.Row] :=
        Format('%12.2f',
        [StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row].strings[3], 0)]);
    val(SgIngredientes.rows[SgIngredientes.Row].strings[3], A, code);
    if code <> 0 then
    begin
      showmessage('Sólo se permiten números mayor a Cero');
      SgIngredientes.Cells[3, SgIngredientes.Row] := '0';
      SgIngredientes.col := 3;
      exit;
    end;
    if (SgIngredientes.rows[SgIngredientes.Row].strings[2] = '0') and
      (FrmNotaAjuste.caption <> 'Ajustes Bodega') then
    begin
      showmessage('Sólo se permiten números mayor a Cero');
      SgIngredientes.rows[SgIngredientes.Row].strings[3] := '0';
      SgIngredientes.col := 3;
      exit;
    end
  end;

  Sw3 := True;
  coma := Char(39);
  if (CodProv.Text <= '') and (FrmNotaAjuste.TipoNotaAjuste <> 8) then
  begin
    showmessage('Elija un proveedor');
    SgIngredientes.rows[SgIngredientes.Row].Clear;
    SgIngredientes.col := 0;
    CodProv.SetFocus;
    exit;
  end;

  if (Key in [VK_TAB]) and ((SgIngredientes.col = 0)) then
    // or (Sgingredientes.col=1))) then
    if (CodProv.Text <= '') and (FrmNotaAjuste.TipoNotaAjuste <> 8) then
    begin
      showmessage('Elija un proveedor');
      SgIngredientes.rows[SgIngredientes.Row].Clear;
      SgIngredientes.col := 0;
      CodProv.SetFocus;
      exit;
    end;

  if (Key in [VK_TAB]) and ((SgIngredientes.col = 0)) then
  // or (Sgingredientes.col=1))) then
  begin
    val(SgIngredientes.rows[SgIngredientes.Row].strings[0], i, code);
    if (code = 0) then // BUSCA POR CODIGO
    begin

      // BY HSB
      if articuloinactivo(SgIngredientes.rows[SgIngredientes.Row].strings[0])
      then
      begin
        SgIngredientes.rows[SgIngredientes.Row].strings[1] := '';
        showmessage('El articulo esta inactivo!.');
        exit;
      end;

      if FrmNotaAjuste.TipoNotaAjuste <> 8 then
        if NOT(ExisteEnFactura(SgIngredientes.rows[SgIngredientes.Row].strings
          [0], txt_idfactura.Text)) then
        begin
          showmessage
            ('No puede agregar este articulo, porque no se encuentra en la factura');
          SgIngredientes.rows[SgIngredientes.Row].Clear;
          SgIngredientes.col := 0;
          SgIngredientes.SetFocus;
          exit;
        end;

      tSSArticulo.Open;
      tSSArticulo.First;
      While (Not tSSArticulo.Eof) and Sw3 Do
      begin
        if tSSArticuloID_ARTICULO.AsString = SgIngredientes.rows
          [SgIngredientes.Row].strings[0] then
        begin
          // si es credito cantidad, precio, debito use unid compra
          If Not esNotaAjuste then
          begin
            qSS_Qlee.Close;
            qSS_Qlee.SQL.Clear;
            qSS_Qlee.SQL.Add
              ('select * from conversion_unid c,unidad u, articulo ar ' +
              ' where c.id_articulo=' + tSSArticuloID_ARTICULO.AsString +
              ' and id_unid_compra=id_unidad ');
            qSS_Qlee.Open;

            // BY HSB
            { SgIngredientes.rows[SgIngredientes.Row].strings[3] :=
              Format('%12.2f',
              [StrToFloat(n2bd(tSSArticuloprecio.Asfloat))]); }

            SgIngredientes.rows[SgIngredientes.Row].strings[5] :=
              Format('%12.2f',
              [StrToFloatdef(n2bd(tSSArticuloprecio.Asfloat), 0)]);

            SgIngredientes.rows[SgIngredientes.Row].strings[6] :=
              Format('%12.2f',
              [StrToFloatdef(n2bd(tSSArticuloprecio.Asfloat), 0)]);

          end
          else
          begin // sino, use la unid de inventario
            qSS_Qlee.Close;
            qSS_Qlee.SQL.Clear;
            qSS_Qlee.SQL.Add
              ('select * from conversion_unid c,unidad u, articulo ar ' +
              ' where c.id_articulo=' + tSSArticuloID_ARTICULO.AsString +
              ' and ar.activo=1 and c.id_unid_inventario=u.id_unidad  ');
            qSS_Qlee.Open;
            Precio := tSSArticuloprecio.Asfloat;
            // se decidio mostrar en la grilla el ultimo PPP 25/04/2008. Alex
            ImpuestoCorre := 1 + (tSSArticuloIMPUESTO2.Asfloat / 100);
            precioCompra := tSSArticuloprecio.Asfloat / ImpuestoCorre;

            // By HSB
            SgIngredientes.rows[SgIngredientes.Row].strings[5] :=
              Format('%12.2f',
              [StrToFloatdef(n2bd(tSSArticuloprecio.Asfloat), 0)]);

            SgIngredientes.rows[SgIngredientes.Row].strings[6] :=
              Format('%12.2f',
              [StrToFloatdef(n2bd(tSSArticuloprecio.Asfloat), 0)]);

            { SgIngredientes.rows[SgIngredientes.Row].strings[3] :=
              Format('%12.2f', [StrToFloat(n2bd(Precio / ImpuestoCorre))]);
            }
            PRECIO_ORIGINAL[SgIngredientes.Row].id_prod :=
              tSSArticuloID_ARTICULO.AsString;
            PRECIO_ORIGINAL[SgIngredientes.Row].Precio :=
              Format('%12.2f', [StrToFloatdef(n2bd(Precio), 0)]);

          end;

          SgIngredientes.rows[SgIngredientes.Row].strings[0] :=
            tSSArticuloID_ARTICULO.AsString;
          SgIngredientes.rows[SgIngredientes.Row].strings[1] :=
            tSSArticuloNOMBRE.AsString;
          Precio := tSSArticuloULTPRECIO.Asfloat /
            FninvxcompArt(tSSArticuloID_ARTICULO.asinteger);

          // Obtengo el precio por unidad de inventario   2019-07-19

          // SgIngredientes.rows[SgIngredientes.Row].strings[3]:=Format('%12.2f',[StrToFloat(n2bd(Precio))]);
          Imp1 := (tSSArticuloIMPUESTO1.Asfloat);
          Imp2 := (tSSArticuloIMPUESTO2.Asfloat);
          SgIngredientes.rows[SgIngredientes.Row].strings[7] :=
            qSS_QleeABREV.AsString;
          SgIngredientes.col := 2;
          Sw3 := False;
          Sw := True;
        end
        else
          tSSArticulo.Next;
      end;
      tSSArticulo.Close;
      if Sw3 then
        FrmMArticulos.ShowModal;
      if Sw = False then
      begin
        SgIngredientes.col := 0;
        Imp1 := 0;
        Imp2 := 0;
        Precio := 0;
      end
      else
      begin
        Imp1 := Imp1 / 100;
        Imp2 := Imp2 / 100;
      end;
      if (Key in [VK_TAB]) then
        SgIngredientes.col := 1
      else
        SgIngredientes.col := 2;

    end
    else if (code <> 0) and (SgIngredientes.rows[SgIngredientes.Row].strings[0]
      <> '') then
    begin // BUSCANDO POR NOMBRE
      showmessage('Ingrese Sólo Números, y Mayores que Cero');
      SgIngredientes.rows[SgIngredientes.Row].strings[0] := '';
      SgIngredientes.col := 0;
    end;

    // Validación en FILA, en caso que ingrese un artículo ya ingresado
    // validación más fina que al hecer click en el boton "Grabar"... by Alex
    Cont := 0;
    FilaActual := SgIngredientes.Row;
    For j := 1 to SgIngredientes.RowCount - 1 do
      if Trim(SgIngredientes.rows[FilaActual].strings[0])
        = Trim(SgIngredientes.rows[j].strings[0]) then
        Cont := Cont + 1;

    if Cont > 1 then
    begin
      showmessage('Este Artículo, ya fue ingresado en el' + chr(13) +
        'detalle de la ' + DescripcionNota.caption +
        '. Favor Corriga el problema' + chr(13) +
        'eliminando la FILA resaltada.!!');
      Eliminar.SetFocus;

      FilPinta := SgIngredientes.Row; // Fila a pinta en ROJO x Error
      ColPinta := 0;
      SgIngredientes.Repaint;
      SgIngredientes.col := 0;
      MANDA_A_ELIMINAR := True;
      exit;
    end;
    // Fin....

  end;

  if (Key in [VK_TAB]) and ((SgIngredientes.col = 1)) and (Sw = False) then
  begin
    if (SgIngredientes.rows[SgIngredientes.Row].strings[1] <> '') then
    begin
      tSSArticulo.Open;
      tSSArticulo.First;
      While (Not tSSArticulo.Eof) and Sw3 Do
      begin
        if UpperCase(tSSArticuloNOMBRE.AsString)
          = UpperCase(SgIngredientes.rows[SgIngredientes.Row].strings[1]) then
        begin
          SgIngredientes.rows[SgIngredientes.Row].strings[0] :=
            tSSArticuloID_ARTICULO.AsString;
          SgIngredientes.rows[SgIngredientes.Row].strings[1] :=
            tSSArticuloNOMBRE.AsString;
          // SgIngredientes.rows[SgIngredientes.Row].strings[3]:=ArticuloPrecio.AsString;

          // si es credito cantidad, precio, debito use unid compra
          If (TipoNotaAjuste = NOTA_CREDITO) or (TipoNotaAjuste = NOTA_DEBITO)
          then
          begin
            FrmNotaAjuste.qSS_Qlee.Close;
            FrmNotaAjuste.qSS_Qlee.SQL.Clear;
            qSS_Qlee.SQL.Add('select * from conversion_unid c,unidad u ' +
              ' where c.id_articulo=' + SgIngredientes.rows[SgIngredientes.Row]
              .strings[0] + ' and id_unid_compra=id_unidad');
            FrmNotaAjuste.qSS_Qlee.Open;
          end
          else
          begin // sino, use la unid de inventario
            FrmNotaAjuste.qSS_Qlee.Close;
            FrmNotaAjuste.qSS_Qlee.SQL.Clear;
            qSS_Qlee.SQL.Add
              ('select * from conversion_unid c,unidad u, articulo ar ' +
              ' where c.id_articulo=' + SgIngredientes.rows[SgIngredientes.Row]
              .strings[0] + ' and id_unid_inventario=id_unidad');
            FrmNotaAjuste.qSS_Qlee.Open;
          end;

          // si es credito cantidad, precio, debito use unid compra
          If (TipoNotaAjuste = NOTA_CREDITO) or (TipoNotaAjuste = NOTA_DEBITO)
          then
          begin
            SgIngredientes.rows[SgIngredientes.Row].strings[5] :=
              Format('%12.2f', [tSSArticuloprecio.Asfloat]);

          end
          else
          begin // sino, use la unid de inventario
            s := 'select invxcompra from articulo,conversion_unid where articulo.id_articulo='
              + tSSArticuloID_ARTICULO.AsString +
              ' and articulo.id_articulo=conversion_unid.id_articulo';
            PQueryADO(ModuloBD.qSS, s, 'o', 'NotaAjusteArt');

            If not ModuloBD.qSS.Eof then
              InvXCompra := ModuloBD.qSS.FieldByName('invxcompra').Asfloat
            else
              InvXCompra := StrToFloatdef('1.0', 0);

            ImpuestoCorre := 1 + (tSSArticuloIMPUESTO2.Asfloat / 100);

            SgIngredientes.rows[SgIngredientes.Row].strings[5] :=
              Format('%12.2f',
              [StrToFloatdef(n2bd(tSSArticuloprecio.Asfloat /
              ImpuestoCorre), 0)]);
            PRECIO_ORIGINAL[SgIngredientes.Row].id_prod :=
              tSSArticuloID_ARTICULO.AsString;
            PRECIO_ORIGINAL[SgIngredientes.Row].Precio :=
              Format('%12.2f',
              [StrToFloatdef(n2bd(tSSArticuloprecio.Asfloat / InvXCompra), 0)]);

            SgIngredientes.rows[SgIngredientes.Row].strings[6] :=
              Format('%12.2f',
              [StrToFloatdef(n2bd(tSSArticuloprecio.Asfloat /
              ImpuestoCorre), 0)]);
            PRECIO_ORIGINAL[SgIngredientes.Row].id_prod :=
              tSSArticuloID_ARTICULO.AsString;
            PRECIO_ORIGINAL[SgIngredientes.Row].Precio :=
              Format('%12.2f',
              [StrToFloatdef(n2bd(tSSArticuloprecio.Asfloat / InvXCompra), 0)]);
          end;

          SgIngredientes.col := 1;
          Imp1 := (tSSArticuloIMPUESTO1.Asfloat);
          Imp2 := (tSSArticuloIMPUESTO2.Asfloat);
          Precio := tSSArticuloULTPRECIO.Asfloat;

          Sw := True;
          Sw3 := False;
        end
        else
          tSSArticulo.Next;
      end;
      tSSArticulo.Close;
      if Sw3 then
      begin
        FrmMArticulos.EPatron.Text := SgIngredientes.rows[SgIngredientes.Row]
          .strings[1];
        { Inhabilitando botones del MENU }
        if CREACION_ARTICULOS_DOC = False then
        begin
          FrmMArticulos.Nuevo.Enabled := False;
          FrmMArticulos.Editar.Enabled := False;
          FrmMArticulos.Borrar.Enabled := False;
          FrmMArticulos.Nuevo1.Enabled := False;
          FrmMArticulos.Editar1.Enabled := False;
          FrmMArticulos.Borrar1.Enabled := False;
        end
        else if CREACION_ARTICULOS_DOC = True then
        begin
          FrmMArticulos.Nuevo.Enabled := True;
          FrmMArticulos.Editar.Enabled := False;
          FrmMArticulos.Borrar.Enabled := False;
          FrmMArticulos.Nuevo1.Enabled := True;
          FrmMArticulos.Editar1.Enabled := False;
          FrmMArticulos.Borrar1.Enabled := False;
        end;
        { ------------------------------------ }
        FrmMArticulos.ShowModal;
        FrmMArticulos.EPatron.Text := '';
      end;
      if Sw = False then
      begin
        SgIngredientes.col := SgIngredientes.col - 1;
        Imp1 := 0;
        Imp2 := 0;
        Precio := 0;
      end
      else
      begin
        Imp1 := Imp1 / 100;
        Imp2 := Imp2 / 100;
      end;
    end;

    if (SgIngredientes.rows[SgIngredientes.Row].strings[0] = '') and
      (SgIngredientes.rows[SgIngredientes.Row].strings[1] = '') then
      exit;
    if FrmNotaAjuste.TipoNotaAjuste <> 8 then
      if NOT(ExisteEnFactura(SgIngredientes.rows[SgIngredientes.Row].strings[0],
        txt_idfactura.Text)) then
      begin
        showmessage
          ('No puede agregar este articulo, porque no se encuentra en la factura');
        SgIngredientes.rows[SgIngredientes.Row].Clear;
        SgIngredientes.col := 0;
        SgIngredientes.SetFocus;
        exit;
      end;

    // Validación en FILA, en caso que ingrese un artículo ya ingresado
    // validación más fina que al hecer click en el boton "Grabar"... by Alex
    Cont := 0;
    FilaActual := SgIngredientes.Row;
    For j := 1 to SgIngredientes.RowCount - 1 do
      if Trim(SgIngredientes.rows[FilaActual].strings[0])
        = Trim(SgIngredientes.rows[j].strings[0]) then
        Cont := Cont + 1;

    if Cont > 1 then
    begin
      showmessage('Este Artículo, ya fue ingresado en el' + chr(13) +
        'detalle de la ' + DescripcionNota.caption +
        '. Favor Corriga el problema' + chr(13) +
        'eliminando la FILA resaltada.!!');
      Eliminar.SetFocus;

      FilPinta := SgIngredientes.Row; // Fila a pinta en ROJO x Error
      ColPinta := 0;
      SgIngredientes.Repaint;
      SgIngredientes.col := 0;
      MANDA_A_ELIMINAR := True;
      exit;
    end;
    // Fin....

  end;

  if (Key in [VK_TAB]) and (SgIngredientes.col = 1) and
    (SgIngredientes.rows[SgIngredientes.Row].strings[1] <> '') then
  begin

    // BY HSB cargo la diferencia
    s := 'select id_bodega from Bodega where nombre=''' + cbBodega.Text + '''';
    PQueryADO(ModuloBD.qSS, s, 'o', 'Nota de ajuste:');
    sborigen := inttostr(ModuloBD.qSS.FieldByName('id_bodega').asinteger);

    SgIngredientes.rows[SgIngredientes.Row].strings[2] :=
      FormatFloat('0.00', verificostock(SgIngredientes.rows[SgIngredientes.Row]
      .strings[0], sborigen));

    SgIngredientes.rows[SgIngredientes.Row].strings[3] :=
      FormatFloat('0.00', verificostock(SgIngredientes.rows[SgIngredientes.Row]
      .strings[0], sborigen));

    SgIngredientes.col := 2;

  end;

  if (Key in [VK_TAB]) and (SgIngredientes.col = 3) and
    (SgIngredientes.rows[SgIngredientes.Row].strings[3] <> '') then
  begin
    SgIngredientes.rows[SgIngredientes.Row].strings[3] :=
      s2sn(SgIngredientes.rows[SgIngredientes.Row].strings[3]);
    val(SgIngredientes.rows[SgIngredientes.Row].strings[3], A, code);
    if ((code <> 0) and (SgIngredientes.rows[SgIngredientes.Row].strings[3]
      <> '')) then
    begin
      showmessage('Debe Ingresar valor numérico');
      SgIngredientes.rows[SgIngredientes.Row].strings[3] := '';
      SgIngredientes.col := 1;
      exit;
    end
    else
      SgIngredientes.col := 5;

    if (strtofloat(SgIngredientes.rows[SgIngredientes.Row].strings[3]) = 0) then
    begin
      SgIngredientes.rows[SgIngredientes.Row].strings[4] :=
        FormatFloat('0.00', strtofloat(SgIngredientes.rows[SgIngredientes.Row]
        .strings[2]) * -1);

    end
    else if (strtofloat(SgIngredientes.rows[SgIngredientes.Row].strings[2]) >=
      0) and (strtofloat(SgIngredientes.rows[SgIngredientes.Row].strings[3]) > 0)
    then
    begin
      // by HSB modificado 27/04/2022 pedido por ricardo
      { SgIngredientes.rows[SgIngredientes.Row].strings[4] :=
        FormatFloat('0.00',
        abs(strtofloat(SgIngredientes.rows[SgIngredientes.Row].strings[2]) -
        strtofloat(SgIngredientes.rows[SgIngredientes.Row].strings[3]))) };

      SgIngredientes.rows[SgIngredientes.Row].strings[4] :=
        FormatFloat('0.00',
        (strtofloat(SgIngredientes.rows[SgIngredientes.Row].strings[2]) -
        strtofloat(SgIngredientes.rows[SgIngredientes.Row].strings[3])) * -1);

    end
    else
    begin

      SgIngredientes.rows[SgIngredientes.Row].strings[4] :=
        FormatFloat('0.00', strtofloat(SgIngredientes.rows[SgIngredientes.Row]
        .strings[2]) - strtofloat(SgIngredientes.rows[SgIngredientes.Row]
        .strings[3]));
    end;
  end;

  if (Key in [VK_TAB]) and (SgIngredientes.col = 5) then
  begin
    val(SgIngredientes.rows[SgIngredientes.Row].strings[5], A, code);
    if (code <> 0) and (Trim(SgIngredientes.rows[SgIngredientes.Row].strings[5])
      = '') then
    begin
      showmessage('Debe Ingresar un Precio numérico');
      SgIngredientes.rows[SgIngredientes.Row].strings[5] := '';
      SgIngredientes.col := 2;
      exit;
    end
    else if (Key in [VK_TAB]) then
      SgIngredientes.col := 5 // originalmente 3, cambio 03/04/2008
    else
      SgIngredientes.col := 5;
  end;

  if ((Key in [VK_TAB]) and (SgIngredientes.col = 1)) and (Sw = False) then
    SgIngredientes.col := SgIngredientes.col - 1;
  if (Key in [VK_TAB]) and (SgIngredientes.rows[SgIngredientes.Row].strings[5]
    <> '') and (Sw = True) and
    (SgIngredientes.rows[SgIngredientes.Row].strings[3] <> '') then
  begin
    Sw := False;

    // si es credito cantidad, precio, debito use unid compra
    If (TipoNotaAjuste = NOTA_CREDITO) or (TipoNotaAjuste = NOTA_DEBITO) then
    begin
      FrmNotaAjuste.qSS_Qlee.Close;
      FrmNotaAjuste.qSS_Qlee.SQL.Clear;
      qSS_Qlee.SQL.Add('select * from conversion_unid c,unidad u,articulo ar ' +
        ' where c.id_articulo=' + SgIngredientes.rows[SgIngredientes.Row]
        .strings[0] + ' and id_unid_compra=id_unidad');
      FrmNotaAjuste.qSS_Qlee.Open;
    end
    else
    begin // sino, use la unid de inventario
      FrmNotaAjuste.qSS_Qlee.Close;
      FrmNotaAjuste.qSS_Qlee.SQL.Clear;
      qSS_Qlee.SQL.Add('select * from conversion_unid c,unidad u, articulo ar '
        + ' where c.id_articulo=' + SgIngredientes.rows[SgIngredientes.Row]
        .strings[0] + ' and id_unid_inventario=id_unidad');
      FrmNotaAjuste.qSS_Qlee.Open;
    end;

    SgIngredientes.rows[SgIngredientes.Row].strings[7] :=
      qSS_QleeNOMBRE.AsString;
    if SgIngredientes.rows[SgIngredientes.RowCount].strings[0] <> '' then
      SgIngredientes.RowCount := SgIngredientes.RowCount + 1;

    SgIngredientes.col := 2; // originalmente 7, cambio 03/04/2008
  end
  else if (Key in [VK_TAB]) and (SgIngredientes.col = 8) and (Sw = False) and
    (SgIngredientes.rows[SgIngredientes.Row].strings[7] = '') then
    SgIngredientes.col := SgIngredientes.col - 1;
  // ActTotales;
  if (Key in [VK_TAB]) and
    ((SgIngredientes.rows[SgIngredientes.Row].strings[3] <> '') and
    (SgIngredientes.rows[SgIngredientes.Row].strings[1] <> '')) and
    ((SgIngredientes.rows[SgIngredientes.Row].strings[5] <> '') and
    (SgIngredientes.rows[SgIngredientes.Row].strings[7] <> '')) then
  begin
    s := 'select impuesto1, impuesto2 from articulo where ' + 'id_articulo=' +
      SgIngredientes.rows[SgIngredientes.Row].strings[0];
    PQueryADO(ModuloBD.qSS, s, 'o', 'Proceso Recetas:');
    if not ModuloBD.qSS.Eof then
    begin
      Imp1 := ModuloBD.qSS.FieldByName('impuesto1').Asfloat / 100;
      Imp2 := ModuloBD.qSS.FieldByName('impuesto2').Asfloat / 100;
    end;
    SgIngredientes.rows[SgIngredientes.Row].strings[5] :=
      s2sn(SgIngredientes.rows[SgIngredientes.Row].strings[5]);
    val(SgIngredientes.rows[SgIngredientes.Row].strings[5], aux, code);
    if ((code <> 0) and (SgIngredientes.rows[SgIngredientes.Row].strings[5]
      <> '')) then
    begin
      showmessage('Debe Ingresar un valor Numérico, y Mayor que Cero');
      SgIngredientes.rows[SgIngredientes.Row].strings[5] := '';
      SgIngredientes.col := 1;
      exit;
    end;
    code := 0;
    if (SgIngredientes.rows[SgIngredientes.Row].strings[5] <> '-') then
    begin
      val(FloatToStr(StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row]
        .strings[5], 0)), vTotal, code);
      if ((code <> 0) and (SgIngredientes.rows[SgIngredientes.Row].strings[5]
        <> '')) then
      begin
        showmessage('Debe Ingresar un Precio numérico');
        SgIngredientes.rows[SgIngredientes.Row].strings[5] := '';
        SgIngredientes.col := 2;
        exit;
      end;
      aux := StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row]
        .strings[3], 0);

      // vTotal := StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row]
      // .strings[5], 0);

      // BY HSB nueva formula total
      cantnueva := StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row]
        .strings[3], 0);
      CantAnt := StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row]
        .strings[2], 0);
      precioanterior := StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row]
        .strings[5], 0);
      precionuevo := StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row]
        .strings[6], 0);

      vTotal := (cantnueva - CantAnt) * precioanterior +
        (precionuevo - precioanterior) * cantnueva;

      SgIngredientes.rows[SgIngredientes.Row].strings[8] :=
        Format('%12.2f', [vTotal]);

      // by HSB calculo iva 11/2021
      precsinimp2 := abs(vTotal) / (1 + Imp2);
      precneto := abs(precsinimp2);

      if vTotal > 0 then
        fiva := abs(precneto) * 0.19
      else
        fiva := (abs(precneto) * 0.19) * -1;

      SgIngredientes.rows[SgIngredientes.Row].strings[9] :=
        Format('%12.2f', [fiva]);
      // SgIngredientes.rows[SgIngredientes.Row].strings[10] :=
      // Format('%12.2f', [vTotal * Imp2]);
      ActTotales;
    end;
  end;

  if (SgIngredientes.col = 9) and (chkActivarCodigoBarra.Checked) then
    // Para dejar el FOCO en el text de codigo de barra
    txtCodigo.SetFocus;

  if (SgIngredientes.col = 9) and not(chkActivarCodigoBarra.Checked) then
    // Para dejar el FOCO en el boton de agregrar nueva fila
    bt_agrega.SetFocus;

end;

// ************************************************************************//
Procedure ActTotales;
var
  i: Integer;
  ttotal, vIMp1, vImp2, preciosimp2: real;
begin

  vTotal := 0;
  ttotal := 0;
  with FrmNotaAjuste.SgIngredientes do
  begin

    for i := 1 to RowCount - 1 do
    begin

      if (Cells[8, i] <> '') then
        vTotal := vTotal + StrToFloatdef(Cells[8, i], 0);
      if (Cells[9, i] <> '') then
        vIMp1 := vIMp1 + StrToFloatdef(Cells[9, i], 0);
      // if (Cells[10, i] <> '') then
      // vImp2 := vImp2 + StrToFloatdef(Cells[10, i], 0);
    end;

  end;
  vTotal := vTotal;

  vIMp1 := vIMp1;
  vImp2 := vImp2;

  FrmNotaAjuste.SubT.caption := FormatFloat('0', vTotal);
  FrmNotaAjuste.sImp1.caption := FormatFloat('0', vIMp1);
  FrmNotaAjuste.SImp2.caption := FormatFloat('0', vImp2);
  FrmNotaAjuste.total.caption := FormatFloat('0', vTotal + vIMp1 + vImp2);
  // FrmNotaAjuste.total.caption := FormatFloat('0', ttotal);

end;

procedure SetProveedor;
var
  RutAux: String;
  vRut, dvRut: array [0 .. 9] of Char;
begin
  with FrmNotaAjuste do
  begin
    CodProv.Text := qSS_Qprov.FieldByName('id_proveedor').AsString;
    Prov.Text := qSS_Qprov.FieldByName('nombre').AsString;
    Rut.Text := qSS_Qprov.FieldByName('Rut').AsString;
    Rut.Enabled := True;
    Dv.Text := qSS_Qprov.FieldByName('dv').AsString;
    ndocto.SetFocus;
  end;
end;

procedure TFrmNotaAjuste.VolverClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmNotaAjuste.CodProvExit(Sender: TObject);
var
  code, i: Integer;
  s: string;
begin
  { if CodProv.Text = '' then
    begin
    showmessage('debe Ingresar un Proveedor');
    exit;
    end; }
  if CodProv.Text <> '' then
  begin
    val(CodProv.Text, i, code);
    if (code <> 0) and (CodProv.Text <> '') then
    begin
      showmessage('Ingrese solo numeros');
      CodProv.SetFocus;
      exit;
    end
    else
    begin
      qSS_Qprov.Close;
      qSS_Qprov.SQL.Text := 'select * from proveedor where id_Proveedor=' +
        CodProv.Text;
      qSS_Qprov.Open;

      if (qSS_Qprov.RecordCount > 0) and (CodProv.Text <> '') then
      begin
        // SetProveedor;
        CodProv.Text := qSS_Qprov.FieldByName('id_proveedor').AsString;
        Prov.Text := qSS_Qprov.FieldByName('nombre').AsString;
        Rut.Text := qSS_Qprov.FieldByName('Rut').AsString;
        Rut.Enabled := True;
        Dv.Text := qSS_Qprov.FieldByName('dv').AsString;
        ndocto.SetFocus;
      end
      else
      begin
        CodProv.Clear;
        FormMProv.qSS_Qprov.Close;
        FormMProv.qSS_Qprov.SQL.Text :=
          'select * from proveedor order by Id_Proveedor';
        FormMProv.qSS_Qprov.Open;

        FormMProv.ShowModal;
        SetProveedor;
        if CodProv.Text <> '' then
          ndocto.SetFocus
      end;
    end;

    if CodProv.Text <> '' then
    begin
      s := 'select f.id_factura, CONCAT(''N.FACT: '',f.nfactura,'' - FECHA: '',CAST(f.fecha AS CHAR)) as glosa '
        + ' from factura f , proveedor p where f.id_proveedor=p.id_proveedor and Not f.id_factura In (Select id_factura From nota_credito) '
        + ' and f.id_proveedor = ' + CodProv.Text +
        ' order by f.nfactura,p.nombre';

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

procedure TFrmNotaAjuste.UnidadChange(Sender: TObject);
Var
  Costo, Imp1, Imp2: real;
  CantReceta, PrecioArtIni, InvXCompra, RecetaXInv: real;
  Entero: Integer;
  SwEntero, Sw2: Boolean;
  Largo: Integer;
  cantidad: String;
  Numero, code: Integer;
begin
  if SgIngredientes.rows[SgIngredientes.Row].strings[2] = '' then
    exit; // Si no se ha ingresado cantidad
  Entero := 1;
  if (SgIngredientes.rows[SgIngredientes.Row].strings[0] <> '') and
    (SgIngredientes.rows[SgIngredientes.Row].strings[1] <> '') then
  begin
    CantReceta := StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row]
      .strings[2], 0);
    with ModuloBD.qSS_QueryArt do
    begin
      SQL.Clear;
      SQL.Add(' select a.impuesto1,a.impuesto2,a.id_articulo, c.InvXCompra,c.RecetaXInv, a.Precio from conversion_unid c, articulo a '
        + ' where a.Id_articulo=c.Id_articulo ' + ' and a.id_articulo=' +
        SgIngredientes.rows[SgIngredientes.Row].strings[0]);
      Open;
      Imp1 := FieldByName('impuesto1').Asfloat / 100;
      Imp2 := FieldByName('impuesto2').Asfloat / 100;
      InvXCompra := FieldByName('InvXCompra').Asfloat;
      RecetaXInv := FieldByName('RecetaXInv').Asfloat;
      PrecioArtIni := FieldByName('Precio').Asfloat;
      Close;
      Costo := (1 + Imp2) * CantReceta * (PrecioArtIni) / (InvXCompra);
      SgIngredientes.rows[SgIngredientes.Row].strings[4] :=
        Format('%12.2f', [Costo]);
    end;
    // ActTotales;
    SgIngredientes.col := 2;
  end;
end;

procedure TFrmNotaAjuste.SgIngredientesSelectCell(Sender: TObject;
  ACol, ARow: Integer; var CanSelect: Boolean);
begin
  // if esNotaAjuste then
  case ACol of
    0:
      SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];
    1:
      SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];
    // 2:
    // SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
    // goFixedHorzLine, goFixedVertLine, goTabs];
    3, 6:
      SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];
    5:
      SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine,
        goFixedVertLine, goTabs];
  else
    SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine,
      goFixedVertLine, goTabs];
  end;

end;

procedure TFrmNotaAjuste.SgIngredientesSetEditText(Sender: TObject;
  ACol, ARow: Integer; const Value: string);
Var
  Imp1, Imp2, aux, vTotal, cantidad: Double;
  s: String;
begin
  // aqui poner el recalculo.

  if ((SgIngredientes.rows[SgIngredientes.Row].strings[0] <> '') and
    (SgIngredientes.rows[SgIngredientes.Row].strings[1] <> '')) then
  begin
    if (SgIngredientes.rows[SgIngredientes.Row].strings[3] <> '') then
      aux := StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row]
        .strings[3], 0)
    Else
      aux := 0.0;

    s := 'select impuesto1, impuesto2 from articulo where ' + 'id_articulo=' +
      SgIngredientes.rows[SgIngredientes.Row].strings[0];
    PQueryADO(ModuloBD.qSS, s, 'o', 'Proceso Recetas:');
    if not ModuloBD.qSS.Eof then
    begin
      Imp1 := ModuloBD.qSS.FieldByName('impuesto1').Asfloat / 100;
      Imp2 := ModuloBD.qSS.FieldByName('impuesto2').Asfloat / 100;
    end;

    vTotal := StrToFloatdef(SgIngredientes.rows[SgIngredientes.Row]
      .strings[3], 0);
    SgIngredientes.rows[SgIngredientes.Row].strings[8] :=
      Format('%12.2f', [vTotal * aux]);
    SgIngredientes.rows[SgIngredientes.Row].strings[9] :=
      Format('%12.2f', [vTotal * Imp1 * aux]);
    // SgIngredientes.rows[SgIngredientes.Row].strings[10] :=
    // Format('%12.2f', [vTotal * Imp2 * aux]);

  end;

end;

procedure TFrmNotaAjuste.FormActivate(Sender: TObject);
var
  sg: TStringList;
  i: Integer;
  s: string;
begin

  FilPinta := -1;
  ColPinta := -1;
  if not qSS_Qprov.Active then
    qSS_Qprov.Active := True;

  if not tSSArticulo.Active then
    tSSArticulo.Active := True;

  if not qSS_Q4.Active then
    qSS_Q4.Active := True;

  // Variables CODIGO DE BARRA
  txtglosa.visible := False;
  edglosa.visible := False;
  chkActivarCodigoBarra.Checked := False;
  grpCodigoBarra.Enabled := False;
  lblCodigo.Enabled := False;
  txtCodigo.Enabled := False;
  btnEnter.Enabled := False;
  chkIngresarCantidad.Checked := False;
  chkIngresarCantidad.Enabled := False;
  // -------------------------

  sg := TStringList.Create;
  with sg do
  begin
    Add('Cód');
    Add('Nombre');
    Add('Cant Orig.');
    Add('Nueva Cant.');
    Add('Diferencia.');
    Add('Costo PP');
    Add('Costo PP Modif.');
    Add('Unid');
    Add('Total');
    Add('I.V.A');
    // Add('Imp V');
  end;
  SgIngredientes.rows[0] := sg;
  sgc.rows[0] := sg;
  sg.free;
  swok := False;
  Flag.caption := '-1';

  // btnprocesar.enabled:=not Edicion;

  SgIngredientes.ColWidths[1] := 160;
  SgIngredientes.ColWidths[2] := 70;
  SgIngredientes.ColWidths[3] := 70;
  SgIngredientes.ColWidths[4] := 70;
  SgIngredientes.ColWidths[5] := 70;
  SgIngredientes.ColWidths[6] := 95;
  SgIngredientes.ColWidths[7] := 70;
  SgIngredientes.ColWidths[8] := 70;
  SgIngredientes.ColWidths[9] := 60;
  // SgIngredientes.ColWidths[10] := 60;

  ActTotales;

  case FrmNotaAjuste.TipoNotaAjuste of
    0:
      begin
        DescripcionNota.caption := 'NOTA CREDITO';
        self.caption := 'Notas de Crédito';
      end;
    1:
      DescripcionNota.caption := 'NOTA DEBITO';
    8:
      begin
        DescripcionNota.caption := 'NOTA AJUSTE';
        self.caption := 'Ajustes Bodega';
        cbx_factura.visible := False;
        Lbl_IdFactura.visible := False;

        // OCULTAR VARIABLES DEL PROVEEDOR
        txtglosa.visible := True;
        edglosa.visible := True;
        Label4.visible := False;
        Label5.visible := False;
        Label6.visible := False;
        Label7.visible := False;
        CodProv.visible := False;
        Prov.visible := False;
        Rut.visible := False;
        Dv.visible := False;
        Label17.visible := False;
        enc.visible := False;
        Label13.visible := False;
        eId_mov.visible := False;
        // -------------------------------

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

        if not FrmNotaAjuste.Edicion then
          ndocto.SetFocus;
        // -------------------------------
      end;
  end;

  if not FrmNotaAjuste.Edicion then
  begin
    edglosa.Text := '';
    cbBodega.ItemIndex := -1;
    bt_imprime.visible := True;
    BtnProcesar.Enabled := True;
    CodProv.Enabled := True;
    Prov.Enabled := True;
    if FrmNotaAjuste.TipoNotaAjuste <> 8 then
      CodProv.SetFocus;
  end;

  if FrmNotaAjuste.TipoNotaAjuste <> Nota_ajuste then
  begin
    // BtnProcesar.Enabled:=True;  --- Alejandra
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

end;

procedure TFrmNotaAjuste.EliminarClick(Sender: TObject);
var
  i, id_mov: Integer;
  squery, id_articulo, Precio: string;
  NAC, mov: Integer;
  cant: real;
  bo, bd: string;
  sg: TStringList;
begin
  FilPinta := -1;
  ColPinta := -1;
  SgIngredientes.Repaint;

  if not Edicion then
  begin
    for i := SgIngredientes.Row to SgIngredientes.RowCount - 1 do
      SgIngredientes.rows[i] := SgIngredientes.rows[i + 1];

    if SgIngredientes.RowCount > 2 then
      SgIngredientes.RowCount := SgIngredientes.RowCount - 1;

    ActTotales;
    SgIngredientes.col := 0;
    SgIngredientes.SetFocus;

  end
  else
  begin
    if ((SgIngredientes.rows[SgIngredientes.Row].strings[0] <> '') and
      (SgIngredientes.rows[SgIngredientes.Row].strings[1] <> '')) and
      ((SgIngredientes.rows[SgIngredientes.Row].strings[2] <> '') and
      (SgIngredientes.rows[SgIngredientes.Row].strings[3] <> '')) and
      ((SgIngredientes.rows[SgIngredientes.Row].strings[4] <> '') and
      (SgIngredientes.rows[SgIngredientes.Row].strings[5] <> '')) and
      ((SgIngredientes.rows[SgIngredientes.Row].strings[6] <> '') and
      (SgIngredientes.rows[SgIngredientes.Row].strings[7] <> '')) then
    begin
      if NOT(ExisteEnFacturaRespaldo(SgIngredientes.rows[SgIngredientes.Row]
        .strings[0])) then
        MANDA_A_ELIMINAR := True
      else if MessageDlg('Está seguro que quiere eliminar ' +
        SgIngredientes.rows[SgIngredientes.Row].strings[1] + ' ?',
        mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      begin

        sg := TStringList.Create;
        with sg do
        begin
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
          // Add(SgIngredientes.rows[SgIngredientes.Row].strings[10]);
        end;
        GrillaBorra.rows[GrillaBorra.RowCount - 1] := sg;
        GrillaBorra.RowCount := GrillaBorra.RowCount + 1;
        sg.free;
        Flag.caption := '1';

        for i := SgIngredientes.Row to SgIngredientes.RowCount - 1 do
          SgIngredientes.rows[i] := SgIngredientes.rows[i + 1];

        if SgIngredientes.RowCount > 2 then
          SgIngredientes.RowCount := SgIngredientes.RowCount - 1;

        MANDA_A_ELIMINAR := False;
        ActTotales;
        SgIngredientes.col := 0;
        SgIngredientes.SetFocus;
      end // fin  del if que elimina
      else
        MANDA_A_ELIMINAR := False;
    end; // fin del If que valida filas en blanco

    if MANDA_A_ELIMINAR then
    begin
      for i := SgIngredientes.Row to SgIngredientes.RowCount - 1 do
        SgIngredientes.rows[i] := SgIngredientes.rows[i + 1];

      if SgIngredientes.RowCount > 2 then
        SgIngredientes.RowCount := SgIngredientes.RowCount - 1;

      ActTotales;
      SgIngredientes.col := 0;
      SgIngredientes.SetFocus;
    end;
  end; // Fin del else
  Sw := False;
end;

procedure TFrmNotaAjuste.FormCreate(Sender: TObject);
begin
  tSSArticulo.Close;
  tSSArticulo.Open;
  FormatSettings.THOUSANDSEPARATOR := ',';
  FormatSettings.DecimalSeparator := '.';
  // CurrencyDecimals:=2;
  llenarcombo(cbBodega, 'bodega where id_bodega>0 and merma <>1', 'nombre');
  Application.CreateForm(TFrmMArticulos, FrmMArticulos);
  Application.CreateForm(TFormMProv, FormMProv);

end;

// ****************************************************************************//
Function TFrmNotaAjuste.ValidaNota: Boolean;
Begin
  Result := True;

  If (Trim(CodProv.Text) = '') and (TipoNotaAjuste <> Nota_ajuste) then
  begin
    Result := False;
    showmessage('Faltan Datos de encabezado.');
    CodProv.SetFocus;
    exit;
  end;

  If (Trim(Prov.Text) = '') and (TipoNotaAjuste <> Nota_ajuste) then
  begin
    Result := False;
    showmessage('Faltan Datos de encabezado.');
    Prov.SetFocus;
    exit;
  end;

  If (Trim(ndocto.Text) = '') and (TipoNotaAjuste <> Nota_ajuste) then
  begin
    Result := False;
    showmessage('Faltan Datos de encabezado.');
    ndocto.SetFocus;
    exit;
  end;

  If Trim(cbBodega.Text) = '' then
  begin
    Result := False;
    showmessage('Faltan especificar la bodega.');
    cbBodega.SetFocus;
    exit;
  end;

  if (txt_idfactura.Text = '') and (TipoNotaAjuste <> Nota_ajuste) then
  begin
    Result := False;
    showmessage
      ('Falta la factura a la que esta asociada la NOTA CREDITO/DEBITO');
    exit;
  end;

  If Trim(SgIngredientes.Cells[0, 1]) = '' then
  begin
    Result := False;
    showmessage('No se han ingresado detalles.');
    exit;
  end;

end;
// ****************************************************************************//

Procedure Operador_Transaccion(NAC: Integer;
  Head, ndocto, CodProv, total: string);
VAR
  s, id_operador: string;
  id_turno: Integer;
begin

  s := 'SELECT id_operador FROM operador WHERE login=''' +
    mainform.login + '''';
  PQueryADO(ModuloBD.qSS, s, 'o', 'ingresando nota_ajuste');
  id_operador := ModuloBD.qSS.FieldByName('id_operador').AsString;
  id_turno := FnSelectTurno;
  if GetIP(Host, IP, Err) then
    IP := IP
  ELSE
    IP := '';
  If NAC = 5 then
  begin
    s := ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
      + 'N_REGISTRO,FECHA,OBSERVACION,HORA,turno,NUMERO_IP) VALUES (' +
      id_operador + ',' + '''' + mainform.login + ''',' + '14,' + '''' + ndocto
      + ''',' + '''' + FechaBD(date) + ''',' + '''' + Head +
      'NOTA CREDITO X CANTIDAD Nº ' + ndocto + ', Prov:' + CodProv + ', Total:'
      + total + ''',' + '''' + TimeToStr(time) + ''',' + inttostr(id_turno) +
      ',' + '''' + IP + ''')'
  end
  else if NAC = 6 then
  begin
    s := ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
      + 'N_REGISTRO,FECHA,OBSERVACION,HORA,turno,NUMERO_IP) VALUES (' +
      id_operador + ',' + '''' + mainform.login + ''',' + '14,' + '''' + ndocto
      + ''',' + '''' + FechaBD(date) + ''',' + '''' + Head +
      'NOTA CREDITO X PRECIO Nº ' + ndocto + ', Prov:' + CodProv + ', Total:' +
      total + ''',' + '''' + TimeToStr(time) + ''',' + inttostr(id_turno) + ','
      + '''' + IP + ''')'
  end
  else if NAC = 7 then
  begin
    s := ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
      + 'N_REGISTRO,FECHA,OBSERVACION,HORA,turno,NUMERO_IP) VALUES (' +
      id_operador + ',' + '''' + mainform.login + ''',' + '14,' + '''' + ndocto
      + ''',' + '''' + FechaBD(date) + ''',' + '''' + Head + 'NOTA DEBITO Nº ' +
      ndocto + ', Prov:' + CodProv + ', Total:' + total + ''',' + '''' +
      TimeToStr(time) + ''',' + inttostr(id_turno) + ',' + '''' + IP + ''')'
  end
  else if NAC = 8 then
  begin
    s := ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
      + 'N_REGISTRO,FECHA,OBSERVACION,HORA,turno,NUMERO_IP) VALUES (' +
      id_operador + ',' + '''' + mainform.login + ''',' + '14,' + '''' + ndocto
      + ''',' + '''' + FechaBD(date) + ''',' + '''' + Head + 'NOTA AJUSTE Nº' +
      ndocto + ', Prov:' + CodProv + ', Total:' + total + ''',' + '''' +
      TimeToStr(time) + ''',' + inttostr(id_turno) + ',' + '''' + IP + ''')';
  end
  else if NAC = 11 then
  begin
    s := ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
      + 'N_REGISTRO,FECHA,OBSERVACION,HORA,turno,NUMERO_IP) VALUES (' +
      id_operador + ',' + '''' + mainform.login + ''',' + '14,' + '''' + ndocto
      + ''',' + '''' + FechaBD(date) + ''',' + '''' + Head +
      'NOTA DEBITO x CANTIDAD Nº' + ndocto + ', Prov:' + CodProv + ', Total:' +
      total + ''',' + '''' + TimeToStr(time) + ''',' + inttostr(id_turno) + ','
      + '''' + IP + ''')';
  end;
  PQueryADO(ModuloBD.qSS, s, 'e', 'ingresando nota_ajuste');
end;

Procedure TFrmNotaAjuste.RevisaGrillaEliminacion;
var
  i, j: Integer;
begin
  if Flag.caption <> '-1' then
    For i := 1 to SgIngredientes.RowCount - 1 do
      For j := 0 to GrillaBorra.RowCount - 1 do
        if Trim(SgIngredientes.rows[i].strings[0])
          = Trim(GrillaBorra.rows[j].strings[0]) then
          GrillaBorra.rows[j].strings[0] := '';

  For i := 0 to GrillaBorra.RowCount - 1 do
    For j := i + 1 to GrillaBorra.RowCount - 1 do
      if Trim(GrillaBorra.rows[i].strings[0])
        = Trim(GrillaBorra.rows[j].strings[0]) then
        GrillaBorra.rows[j].strings[0] := '';
end;

procedure TFrmNotaAjuste.BtnProcesarClick(Sender: TObject);
var
  id_nc, f, i, NAC, borigen, bdestino, id_articulo, id_subreceta, id_mov, mov,
    j: Integer;
  cant, enstock, PunitC, InvXCompra, Nueva_Cant, Nuevo_Precio: real;
  s, bo, bd, id_operador, TipoMov: string;
  radiob, Tipo_editado, Id_Mov_Editado, Id_MovEdicion, Tipo_Nota: Integer;
  SQL, id_next_nota, Head: string;
  Editada, Fila_Nueva: Boolean;
  id1, id2, valor1, valor2, nota: string;
  fila: Integer;
  tmp: string; // ---------inicio fin Alejandra
  sqlOK: Boolean;
  Id_Factura: string;

  // Integracion softland
  softland: string;
  moneda, Titulos, MaxPeriodo, NomLocal, linea: string;
  neto, total_factura: Integer;
  recargo: Integer;
  impuesto_detalle, impuesto_detalle2: Integer;
  nuevoprecu, nuevacant, cantdif, cantidad_detalle, precio_detalle: real;
  total_detalle: real;
  json1, llave_cierre, llave_apertura: string;
  factura_compra, opcion_documento, opcion_detalle: string;
  Direccion, IdCliente: string;
  Nombre: string;
  json: TextFile;
  NombreLog, estado_envio: String;
  corchete_cierre, corchete_apertura: string;
  html: string;
  // LHandler:TIdSSLIOHandlerSocketOpenSSL;
  StrJson: string;
  jsonToSendWS: TStringStream;
  nomoperador, s2, impuesto2, id_nota_credito: string;
  total_NC, total_impuesto: real;
  haydiferenciaprecio: Boolean;
begin
  inherited;

  if edglosa.Text = '' then
  begin
    showmessage('Debe completar la Descripción/Detalle.');
    exit;
  end;
  // if not ModuloBD.bd_sqlserver.InTransaction then
  // ModuloBD.bd_sqlserver.BeginTrans;
  // try
  s := 'select cierre_iniciado from conf_sistema';
  ModuloBD.qSS_Qtransformacion.Close;
  ModuloBD.qSS_Qtransformacion.SQL.Clear;
  ModuloBD.qSS_Qtransformacion.SQL.Add(s);
  ModuloBD.qSS_Qtransformacion.Open;

  cantdif := 0;

  if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').asinteger = 1
  then
  begin
    Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
    UFrmAlertaInvPausado.ShowModal;
    UFrmAlertaInvPausado.Destroy;
    exit;
  end;

  if ndocto.Text = '' then
  begin
    showmessage('N° Documento no es valido');
    exit;
  end;

  if (USA_WS_SOFTLAND = True) then
    recalcula := True;

  sqlOK := True;
  // PQueryADO(ModuloBD.qSS_Q1,'begin TRANSACTION guia','e','transac guia');   //---------alejandra     commit

  // *********PARCHE PARA QUE NO QUEDE PPP EN CERO  (excepto notas de ajuste que se parchan más abajo)
  for i := 1 to SgIngredientes.RowCount - 1 do
  begin
    if Trim(SgIngredientes.Cells[0, i]) <> '' then
    begin
      tmp := Trim(SgIngredientes.Cells[2, i]);
      // //inicio Alejandra.... le agregue la validacion cuando el campo es vacio....
      if ((tmp = '') or (tmp = '0') or (tmp = '0.0')) and
        (FrmNotaAjuste.caption <> 'Ajustes Bodega') then
      begin
        showmessage('¡ ' + PChar(SgIngredientes.Cells[1, i]) +
          ' no puede tener cantidad 0 !');
        SgIngredientes.Row := i;
        SgIngredientes.col := 2;
        SgIngredientes.SetFocus;
        exit;
      end;
    end;
  end;
  // *********FIN PARCHE PARA QUE NO QUEDE PPP EN CERO

  If Not ValidaNota then
    exit;

  RevisaGrillaEliminacion;

  // Limpia los caption
  SubT.caption := StringReplace(SubT.caption, ',', '', [rfReplaceAll]);
  SubT.caption := StringReplace(SubT.caption, '$', '', [rfReplaceAll]);
  SubT.caption := Trim(SubT.caption);

  sImp1.caption := StringReplace(sImp1.caption, ',', '', [rfReplaceAll]);
  sImp1.caption := StringReplace(sImp1.caption, '$', '', [rfReplaceAll]);
  sImp1.caption := Trim(sImp1.caption);

  SImp2.caption := StringReplace(SImp2.caption, ',', '', [rfReplaceAll]);
  SImp2.caption := StringReplace(SImp2.caption, '$', '', [rfReplaceAll]);
  SImp2.caption := Trim(SImp2.caption);

  total.caption := StringReplace(total.caption, ',', '', [rfReplaceAll]);
  total.caption := StringReplace(total.caption, '$', '', [rfReplaceAll]);
  total.caption := Trim(total.caption);
  // ------------------

  borigen := 1;
  bdestino := 1; // CENTRO INGRESO=1
  // ENCABEZADO MOVIMIENTO ARTICULOS
  // CHEQUEOS PREVIOS
  if (TipoNotaAjuste = Nota_ajuste) AND (cbBodega.Text = '') then
  begin
    showmessage('Debe ingresar la Bodega para realizar el ajuste');
    exit;
  end;

  Case TipoNotaAjuste of

    NOTA_CREDITO:
      begin
        nota := 'NOTA CREDITO';
        if rbCCantidad.Checked then
        begin
          NAC := NOTA_CREDITO_CANT;
          bo := 'N.CRED.CANT ';
          bd := 'PROV: ' + CodProv.Text;
          mov := -1
        end
        else
        BEGIN
          NAC := NOTA_CREDITO_PREC;
          bo := 'N.CRED.PRECIO ';
          bd := 'PROV: ' + CodProv.Text;
          mov := -1;
        end;
      end;
    NOTA_DEBITO:
      begin
        nota := 'NOTA DEBITO';
        if rbCCantidad.Checked then
        begin
          NAC := NOTA_DEBITO_CANT;
          bo := 'N.DEB.CANT ';
          bd := 'PROV: ' + CodProv.Text;
          mov := 1;
        end
        else
        begin
          NAC := NOTA_DEBITO_PREC;
          bo := 'N.DEB.PRECIO ';
          bd := 'PROV: ' + CodProv.Text;
          mov := 1;
        end;
      end;
    Nota_ajuste:
      begin
        nota := 'NOTA AJUSTE';
        if rbCCantidad.Checked then
        begin
          NAC := NOTA_AJUSTE_CANT;
          bo := 'N.AJUSTE ';
          bd := cbBodega.Text;
          mov := -1;
        end
        else
        begin
          NAC := NOTA_AJUSTE_PREC;
          bo := 'N.AJUSTE ';
          bd := cbBodega.Text;
          mov := -1;
        end;
      end;

  end;

  // Validación para impedir doble entrada de un articulo en la grilla
  for i := 1 to SgIngredientes.RowCount - 1 do
  begin
    if Trim(SgIngredientes.rows[i].strings[0]) <> '' then
      for fila := i + 1 to SgIngredientes.RowCount - 1 do
      begin
        if Trim(SgIngredientes.rows[fila].strings[0]) <> '' then
          if (StrToInt(SgIngredientes.rows[i].strings[0])
            = StrToInt(SgIngredientes.rows[fila].strings[0])) then
          begin
            showmessage
              ('Se ha encontrado un error. Existe un articulo que tiene' +
              chr(13) + 'DOBLE entrada en el detalle de la ' + nota + ' (' +
              SgIngredientes.rows[i].strings[1] + ')' + chr(13) +
              'Favor corriga el problema.');
            exit;
          end;
      end;
  end;

  if MessageDlg('EL TOTAL DEL DOCUMENTO ASOCIADO EQUIVALE A:' + #13#13 + ' $' +
    total.caption + '. ¿ESTÁ SEGURO?', mtConfirmation, [mbYes, mbNo], 0) = mrNo
  then
    exit;

  s := 'select id_bodega from Bodega where nombre=''' + cbBodega.Text + '''';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Nota de ajuste:');
  borigen := ModuloBD.qSS.FieldByName('id_bodega').asinteger;

  if not(Edicion) then
  begin
    // Nuevo estilo para obtener el ID_MOV. 23/12/2008
    // By Alex.
    FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
    s := 'insert into movart (tipo,fecha,descripcion,borigen,bdestino) values ('
      + inttostr(NAC) + ',' + '''' + DateToStr(Fecha.date) + ''',' + '''' + bo +
      ' - ' + bd + ''',' + '''' + bo + ''',' + '''' + bd + ''')';
    if (sqlOK) then // alejandra commit
      sqlOK := PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt')
    else
    begin
      { PQueryADO(ModuloBD.qSS_Q1,'rollback','e','transac nota ajuste');
        FrmNotaAjuste.Close;
        showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
        exit; }
    end;

    s := 'SELECT @@IDENTITY AS ultimo';
    PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');
    id_mov := ModuloBD.qSS.FieldByName('ultimo').asinteger;
    // ------------------------------------------------

    // Operador_transaccion
    Head := 'INGRESO ';
    Operador_Transaccion(NAC, Head, ndocto.Text, CodProv.Text, total.caption);
    // Fin Operador_transaccion

    if TipoNotaAjuste = 8 then
    begin
      Id_Factura := 'NULL';
      s := 'select id_proveedor from proveedor where upper(nombre) = ''AJUSTE DE BODEGA''';
      PQueryADO(ModuloBD.qSS, s, 'o', 'Nota de Ajuste');
      if ModuloBD.qSS.FieldByName('id_proveedor').AsString = '' then
      begin
        showmessage('Error!!!. Falta proveedor AJUSTE DE BODEGA.' + chr(13) +
          'Comuniquese con Soporte Methodo');
        exit;
      end;
      CodProv.Text := ModuloBD.qSS.FieldByName('id_proveedor').AsString;
    end
    else
      Id_Factura := inttostr(cbx_factura.KeyValue);

    if DescripcionNota.caption = 'NOTA AJUSTE' then
    begin
      Id_Factura := '0';
    end;

    s := 'select id_operador,id_perfil from operador where login=' +
      QuotedStr(mainform.login);
    Query3.Close;
    Query3.SQL.Clear;
    Query3.SQL.Add(s);
    Query3.Open;

    id_operador := Query3.FieldByName('id_operador').AsString;

    // INGRESO DE LA NOTA
    if FnExistenNC > 0 then
    begin
      ModuloBD.QryExecute.Close;
      ModuloBD.QryExecute.SQL.Text :=
        'select max(FOLIO_AJUSTE_BODEGA) as ultfolioaju from nota_credito';
      ModuloBD.QryExecute.Open;

      if ModuloBD.QryExecute.FieldByName('ultfolioaju').asinteger = 0 then
      begin
        ModuloBD.QryExecute.Close;
        ModuloBD.QryExecute.SQL.Text :=
          'select max(FOLIO_AJUSTE_BODEGA) as ultfolioaju from nota_credito_hist';
        ModuloBD.QryExecute.Open;
        IFOLIO_AJUSTE_BODEGA := ModuloBD.QryExecute.FieldByName('ultfolioaju')
          .asinteger + 1;

      end
      else
      begin

        ModuloBD.QryExecute.Close;
        ModuloBD.QryExecute.SQL.Text :=
          'select max(FOLIO_AJUSTE_BODEGA) as ultfolioaju from nota_credito';
        ModuloBD.QryExecute.Open;

        IFOLIO_AJUSTE_BODEGA := ModuloBD.QryExecute.FieldByName('ultfolioaju')
          .asinteger + 1;

      end;

      NuevoId := False;
      id_next_nota := inttostr(FnIdNC2);

      // BY HSB id_notacfedito es identity no va en insert
      { s:='insert into nota_credito (id_notacredito,id_proveedor,id_mov,nc_clase,nc_tipo,nc_estado,'
        +'nc_ndocto,nc_fecha,id_factura) values ('
        + id_next_nota+','
        + codprov.text+','
        + intToSTr(id_mov)+','
        + intToSTr(nac)+','
        + '0,'
        + '0,'
        + ndocto.text+','
        + ''''+FechaBD(fecha.date)+''','
        + Id_Factura
        +')'; }

      s := 'insert into nota_credito (id_proveedor,hora,FOLIO_AJUSTE_BODEGA,descripcion,id_mov,nc_clase,nc_tipo,nc_estado,'
        + 'nc_ndocto,nc_fecha,id_factura,ID_OPERADOR) values (' + CodProv.Text +
        ',' + QuotedStr(TimeToStr(time)) + ',' + inttostr(IFOLIO_AJUSTE_BODEGA)
        + ',' + QuotedStr(Trim(edglosa.Text)) + ',' + inttostr(id_mov) + ',' +
        inttostr(NAC) + ',' + '0,' + '0,' + ndocto.Text + ',' + '''' +
        FechaBD(Fecha.date) + ''',' + Id_Factura + ',' + id_operador + ')';
    end
    else
    begin
      ModuloBD.QryExecute.Close;
      ModuloBD.QryExecute.SQL.Text :=
        'select max(FOLIO_AJUSTE_BODEGA) as ultfolioaju from nota_credito_hist';
      ModuloBD.QryExecute.Open;

      if ModuloBD.QryExecute.FieldByName('ultfolioaju').asinteger > 0 then
      begin
        IFOLIO_AJUSTE_BODEGA := ModuloBD.QryExecute.FieldByName('ultfolioaju')
          .asinteger + 1;

      end
      else
      begin
        IFOLIO_AJUSTE_BODEGA := 1;

      end;

      NuevoId := True;
      id_next_nota := inttostr(FnIdNC2);
      // id_next_nota := inttostr(FnIdNC3);
      // BY HSB id_notacfedito es identity no va en insert
      { s:='insert into nota_credito (id_notacredito,id_proveedor,id_mov,nc_clase,'
        +'nc_tipo,nc_estado,nc_ndocto,nc_fecha,id_factura) values ('
        +IntToStr(FnIdNC)+','
        + codprov.text+','
        + intToSTr(id_mov)+','
        + intToSTr(nac)+','
        + '0,'
        + '0,'
        + ndocto.text+','
        + ''''+FechaBD(fecha.date)+''','
        + Id_Factura
        +')'; }

      s := 'insert into nota_credito (id_proveedor,hora,FOLIO_AJUSTE_BODEGA,descripcion,id_mov,nc_clase,nc_tipo,nc_estado,'
        + 'nc_ndocto,nc_fecha,id_factura,ID_OPERADOR) values (' + CodProv.Text +
        ',' + QuotedStr(TimeToStr(time)) + ',' + inttostr(IFOLIO_AJUSTE_BODEGA)
        + ',' + QuotedStr(Trim(edglosa.Text)) + ',' + inttostr(id_mov) + ',' +
        inttostr(NAC) + ',' + '0,' + '0,' + ndocto.Text + ',' + '''' +
        FechaBD(Fecha.date) + ''',' + Id_Factura + ',' + id_operador + ')';

      { s := 'insert into nota_credito (id_proveedor,FOLIO_AJUSTE_BODEGA,descripcion,id_mov,nc_clase,'
        + 'nc_tipo,nc_estado,nc_ndocto,nc_fecha,id_factura,ID_OPERADOR) values ('
        + CodProv.Text + ',' + inttostr(IFOLIO_AJUSTE_BODEGA) + ',' +
        QuotedStr('') + ',' + inttostr(id_mov) + ',' + inttostr(NAC) + ',' +
        '0,' + '0,' + ndocto.Text + ',' + '''' + FechaBD(Fecha.date) + ''',' +
        Id_Factura + ',' + id_operador + ')'; }

    end;
    // BY HSB
    LogNotAjuste(s, 'Proceso: Inserta en Nota Ajuste');

    if (sqlOK) then
      sqlOK := PQueryADO(ModuloBD.qSS, s, 'e', 'Nota de Ajuste')
    else
    begin
      { PQueryADO(ModuloBD.qSS_Q1,'rollback','e','transac nota ajuste');
        FrmNotaAjuste.Close;
        showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
        exit; }
    end;
  end;

  for i := 1 to SgIngredientes.RowCount - 1 do
    if SgIngredientes.rows[i].strings[0] <> '' then
    begin
      id_articulo := StrToInt(SgIngredientes.rows[i].strings[0]);
      cant := StrToFloatdef(SgIngredientes.rows[i].strings[2], 0);

      SQL := 'select precio from articulo where id_articulo=''' +
        inttostr(id_articulo) + '''';
      PQueryADO(ModuloBD.qSS_QP, SQL, 'o', 'Consulta precio artículo');

      If Not esNotaAjuste then
      // si esta en unid de compra hay que dividir
      begin
        s := 'select invxcompra from articulo,conversion_unid where articulo.id_articulo='
          + inttostr(id_articulo) +
          ' and articulo.id_articulo=conversion_unid.id_articulo';
        PQueryADO(ModuloBD.qSS, s, 'o', 'NotaAjusteArt');
        If not ModuloBD.qSS.Eof then
          InvXCompra := ModuloBD.qSS.FieldByName('invxcompra').Asfloat
        else
          InvXCompra := StrToFloatdef('1.0', 0);

        If cant <> 0 then
          // Si cant viene en 0 (quiero dejar mi bodega en cero), division por cero es error
          PunitC := (StrToFloatdef(SgIngredientes.rows[i].strings[8], 0) / cant)
            / InvXCompra
        else
          PunitC := StrToFloatdef(SgIngredientes.rows[i].strings[5], 0) /
            InvXCompra
      end
      else // Las notas de ajuste se ingresan en unidad de inventario
      begin

        PunitC := StrToFloatdef(SgIngredientes.rows[i].strings[5], 0)
      end;

      if (Edicion) then
      begin
        if (SgIngredientes.rows[i].strings[0] <> sgc.rows[i].strings[0]) or
          (SgIngredientes.rows[i].strings[3] <> sgc.rows[i].strings[3]) or
          (SgIngredientes.rows[i].strings[5] <> sgc.rows[i].strings[5]) then
        begin
        end;
      end
      else
      begin
        // BY HSB modificado 27/04/2022 por pedido de ricardo
        // cantdif := StrToFloatdef(SgIngredientes.rows[i].strings[4], 0);

        cantdif := abs(StrToFloatdef(SgIngredientes.rows[i].strings[4], 0));

        nuevacant := StrToFloatdef(SgIngredientes.rows[i].strings[3], 0);
        nuevoprecu := StrToFloatdef(SgIngredientes.rows[i].strings[6], 0);

        haydiferenciaprecio := False;

        if StrToFloatdef(SgIngredientes.rows[i].strings[5], 0) <>
          StrToFloatdef(SgIngredientes.rows[i].strings[6], 0) then
          haydiferenciaprecio := True;

        // NotaAjusteArt(bo, bd, borigen, bdestino, mov, id_mov, id_articulo,
        // nuevacant, nuevoprecu, NAC, haydiferenciaprecio,
        // StrToFloatdef(SgIngredientes.rows[i].strings[5], 0));

        NotaAjusteArt(bo, bd, borigen, bdestino, mov, id_mov, id_articulo,
          nuevacant, nuevoprecu, NAC, haydiferenciaprecio,
          strtofloat(SgIngredientes.rows[i].strings[5]), 0);


        // NotaAjusteArt(bo, bd, borigen, bdestino, mov, id_mov, id_articulo, cantdif,
        // PunitC, NAC);

        s := 'insert into detalle_nc(Id_notacredito,SUBIDA_CLOUD,dnc_preciounit,DNC_PRECIOUNIT_MODIFICADO,dnc_cantidad,DNC_CANTIDAD_NUEVA,DNC_DIFERENCIA,id_articulo)'
          + 'values (' + id_next_nota + ',0,' + n2bd(PunitC) + ',' +
          n2bd(nuevoprecu) + ',' + n2bd(cant) + ',' + n2bd(nuevacant) + ',' +
          n2bd(cantdif) + ',' + n2bd(id_articulo) + ')';

        // BY HSB
        LogNotAjuste(s, 'Proceso: Inserta en Detalle_Nota Ajuste');

        if (sqlOK) then // COMMIT ALEJANDRA
          sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e',
            'FormEOrd: ingresando detalle movimientos articulos')
        else
        begin
          { PQueryADO(ModuloBD.qSS_Q1,'rollback','e','transac nota ajuste');
            FrmNotaAjuste.Close;
            showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
            exit; }
        end;

      end;
    end;

  if (Edicion) then
  begin
    Editada := False;
    for i := 1 to SgIngredientes.RowCount - 1 do
    begin
      if Trim(cbBodega.Text) <> Trim(txt_editabodega.Text) then
        Editada := True;
      if (SgIngredientes.rows[i].strings[0] <> sgc.rows[i].strings[0]) then
        Editada := True;
      if (SgIngredientes.rows[i].strings[3] <> sgc.rows[i].strings[3]) then
        Editada := True;
      if (SgIngredientes.rows[i].strings[5] <> sgc.rows[i].strings[5]) then
        Editada := True;
    end;

    if Editada then
    begin
      // Operador_transaccion
      Head := 'EDITA ';
      Operador_Transaccion(NAC, Head, ndocto.Text, CodProv.Text, total.caption);
      // Fin Operador_transaccion

      Case NAC of
        5:
          Tipo_editado := 23; // Edición Nota Credito X Cantidad
        6:
          Tipo_editado := 46; // Edición Nota Credito X Precio
        7:
          Tipo_editado := 47; // Edición Nota Debito X Precio
        11:
          Tipo_editado := 32; // Edición Nota Debito X Cantidad
      end;

      bo := 'EDITA ' + bo;
      Id_Mov_Editado := StrToInt(eId_mov.Text);

      // Nuevo estilo para obtener el ID_MOV. 23/12/2008
      FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
      s := 'insert into movart (tipo,fecha,descripcion,borigen,bdestino) values ('
        + inttostr(Tipo_editado) + ',' + '''' + DateToStr(Fecha.date) + ''',' +
        '''' + bo + ' - ' + bd + ''',' + '''' + bo + ''',' + '''' + bd + ''')';
      PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

      s := 'SELECT @@IDENTITY AS ultimo';
      PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');
      Id_MovEdicion := ModuloBD.qSS.FieldByName('ultimo').asinteger;
      // ------------------------------------------------

      TipoMov := 'EDICION';
      for i := 1 to SgIngredientes.RowCount - 1 do
      begin
        // Inicializamos las variables ---
        if SgIngredientes.rows[i].strings[0] <> '' then
        begin
          id_articulo := StrToInt(SgIngredientes.rows[i].strings[0]);
          cant := StrToFloatdef(SgIngredientes.rows[i].strings[3], 0);
          s := 'select invxcompra from conversion_unid where id_articulo=' +
            inttostr(id_articulo);
          PQueryADO(ModuloBD.qSS, s, 'o', 'NotaAjusteArt');
          If not ModuloBD.qSS.Eof then
            InvXCompra := ModuloBD.qSS.FieldByName('invxcompra').Asfloat
          else
            InvXCompra := StrToFloatdef('1.0', 0);

          // PUnitC EN UNIDADES DE INVENTARIO
          If cant <> 0 then
            PunitC := (StrToFloatdef(SgIngredientes.rows[i].strings[8], 0) /
              cant) / InvXCompra
          else
            PunitC := StrToFloatdef(SgIngredientes.rows[i].strings[5], 0) /
              InvXCompra;

          cant := cant * InvXCompra; // Cant ---> Unidades de Inventario
          // Fin inicialización variables -----

          if VerificaNotaAjuste(id_articulo, Id_Mov_Editado) then
          begin
            s := 'update DetMovArt set borigen=concat(''[E]-'',borigen)' +
              ' where id_mov = ' + inttostr(Id_Mov_Editado) +
              ' and id_articulo = ' + inttostr(id_articulo);

            LogNotAjuste(s, 'Proceso: Edicion en DetMovArt');

            PQueryADO(ModuloBD.qSS, s, 'e', 'Linea en detmovart [E]');
          end
          else
          begin
            CostoPP := RecalculaCPP(id_articulo, Id_Mov_Editado);
            // FUNCION DE RECALCULO

            if NAC = 5 then
            begin // NOTA CREDITO CANTIDAD
              mov := -1;
              cant := cant * -1;
              bo := '[R]-EditFlNCxCANT ';
              bd := 'PROV: ' + CodProv.Text;
              InsertaEdicionNC(bo, bd, TipoMov, mov, Id_MovEdicion,
                Id_Mov_Editado, id_articulo, Tipo_editado, PunitC, CostoPP,
                cant, StrToFloatdef(SgIngredientes.rows[i].strings[5], 0));
            end
            else if NAC = 6 then
            begin // NOTA CREDITO PRECIO
              mov := -1;
              PunitC := PunitC * -1;
              bo := '[R]-EditFlNCxPREC ';
              bd := 'PROV: ' + CodProv.Text;
              InsertaEdicionNC(bo, bd, TipoMov, mov, Id_MovEdicion,
                Id_Mov_Editado, id_articulo, Tipo_editado, PunitC, CostoPP,
                cant, StrToFloatdef(SgIngredientes.rows[i].strings[5], 0));
            end
            else if NAC = 7 then
            begin // NOTA DEBITO PRECIO
              mov := 1;
              PunitC := PunitC * 1;
              bo := '[R]-EditFlNDxPREC ';
              bd := 'PROV: ' + CodProv.Text;
              InsertaEdicionNC(bo, bd, TipoMov, mov, Id_MovEdicion,
                Id_Mov_Editado, id_articulo, Tipo_editado, PunitC, CostoPP,
                cant, StrToFloatdef(SgIngredientes.rows[i].strings[5], 0));
            end
            else if NAC = 11 then
            begin // NOTA DEBITO CANTIDAD
              mov := 1;
              cant := cant * 1;
              bo := '[R]-EditFlNDxCANT ';
              bd := 'PROV: ' + CodProv.Text;
              InsertaEdicionNC(bo, bd, TipoMov, mov, Id_MovEdicion,
                Id_Mov_Editado, id_articulo, Tipo_editado, PunitC, CostoPP,
                cant, StrToFloatdef(SgIngredientes.rows[i].strings[5], 0));
            end;
          end;
        end; // fin del If validando valores en la primera columna
      end; // fin del For

      // Se procesa GrillaBorra, con las filas Eliminadas.
      if Flag.caption = '1' then
      begin
        TipoMov := 'ELIMINACION';
        for i := 1 to GrillaBorra.RowCount - 1 do
        begin
          if GrillaBorra.rows[i].strings[0] <> '' then
          begin
            // Inicialización variables -----
            id_articulo := StrToInt(GrillaBorra.rows[i].strings[0]);
            cant := StrToFloatdef(GrillaBorra.rows[i].strings[3], 0);
            s := 'select invxcompra from conversion_unid where id_articulo=' +
              inttostr(id_articulo);
            PQueryADO(ModuloBD.qSS, s, 'o', 'NotaAjusteArt');
            If not ModuloBD.qSS.Eof then
              InvXCompra := ModuloBD.qSS.FieldByName('invxcompra').Asfloat
            else
              InvXCompra := StrToFloatdef('1.0', 0);

            // PUnitC EN UNIDADES DE INVENTARIO
            If cant <> 0 then
              PunitC := (StrToFloatdef(GrillaBorra.rows[i].strings[8], 0) /
                cant) / InvXCompra
            else
              PunitC := StrToFloatdef(GrillaBorra.rows[i].strings[5], 0) /
                InvXCompra;

            cant := cant * InvXCompra; // Cant ---> Unidades de Inventario
            // Fin inicialización variables -----

            CostoPP := RecalculaCPP(id_articulo, Id_Mov_Editado);

            if NAC = 5 then
            begin // NOTA CREDITO CANTIDAD
              mov := 1;
              bo := '[R]-EliFilNCxCANT ';
              bd := 'PROV: ' + CodProv.Text;
              InsertaEdicionNC(bo, bd, TipoMov, mov, Id_MovEdicion,
                Id_Mov_Editado, id_articulo, NAC, PunitC, CostoPP, cant,
                StrToFloatdef(GrillaBorra.rows[i].strings[5], 0));
            end
            else if NAC = 6 then
            begin // NOTA CREDITO PRECIO
              mov := 1;
              PunitC := PunitC;
              bo := '[R]-EliFilNCxPREC ';
              bd := 'PROV: ' + CodProv.Text;
              InsertaEdicionNC(bo, bd, TipoMov, mov, Id_MovEdicion,
                Id_Mov_Editado, id_articulo, NAC, PunitC, CostoPP, 0,
                StrToFloatdef(GrillaBorra.rows[i].strings[5], 0));
            end
            else if NAC = 7 then
            begin // NOTA DEBITO PRECIO
              mov := -1;
              PunitC := PunitC * -1;
              bo := '[R]-EliFilNDxPREC ';
              bd := 'PROV: ' + CodProv.Text;
              InsertaEdicionNC(bo, bd, TipoMov, mov, Id_MovEdicion,
                Id_Mov_Editado, id_articulo, NAC, PunitC, CostoPP, 0,
                StrToFloatdef(GrillaBorra.rows[i].strings[5], 0));
            end
            else if NAC = 11 then
            begin // NOTA DEBITO CANTIDAD
              mov := -1;
              cant := cant * -1;
              bo := '[R]-EliFilNDxCANT ';
              bd := 'PROV: ' + CodProv.Text;
              InsertaEdicionNC(bo, bd, TipoMov, mov, Id_MovEdicion,
                Id_Mov_Editado, id_articulo, NAC, PunitC, CostoPP, cant,
                StrToFloatdef(GrillaBorra.rows[i].strings[5], 0));
            end;
          end;
        end;
      end;
      // -----------

      // ACTUALIZAR EL ID_MOV EN LA NOTA_CREDITO

      if edglosa.Text <> '' then
      begin
        s := 'update nota_credito set id_mov = ' + inttostr(Id_MovEdicion) +
          ',hora=' + QuotedStr(TimeToStr(time)) + ',descripcion=' +
          QuotedStr(Trim(edglosa.Text)) + ', SUBIDA_CLOUD=0 ' +
          ' where id_notacredito=' + enc.Text;

      end
      else
      begin
        s := 'update nota_credito set id_mov = ' + inttostr(Id_MovEdicion) +
          ',hora=' + QuotedStr(TimeToStr(time)) + ', SUBIDA_CLOUD=0 ' +
          ' where id_notacredito=' + enc.Text;

      end;
      PQueryADO(ModuloBD.qSS3, s, 'e', 'Eliminando Detalle NC');
      // ---------------------------------------

      // Elimino del detalle_nc, para insertar el detalle correcto
      s := 'delete from detalle_nc where Id_notacredito = ' + enc.Text;
      PQueryADO(ModuloBD.qSS3, s, 'e', 'Eliminando Detalle NC');
      for i := 1 to SgIngredientes.RowCount - 1 do
        // Volviendo a insertar el detalle_nc correcto
        if SgIngredientes.rows[i].strings[0] <> '' then
        begin
          id_articulo := StrToInt(SgIngredientes.rows[i].strings[0]);
          cant := StrToFloatdef(SgIngredientes.rows[i].strings[2], 0);
          s := 'select invxcompra from articulo,conversion_unid where ' +
            'articulo.id_articulo=' + inttostr(id_articulo) +
            ' and articulo.id_articulo=conversion_unid.id_articulo';
          PQueryADO(ModuloBD.qSS, s, 'o', 'NotaAjusteArt');
          If not ModuloBD.qSS.Eof then
            InvXCompra := ModuloBD.qSS.FieldByName('invxcompra').Asfloat
          else
            InvXCompra := StrToFloatdef('1.0', 0);
          If cant <> 0 then
            PunitC := (StrToFloatdef(SgIngredientes.rows[i].strings[8], 0) /
              cant) / InvXCompra
          else
            PunitC := StrToFloatdef(SgIngredientes.rows[i].strings[5], 0) /
              InvXCompra;

          // BY HSB modificado 27/04/2022 pedido por ricardo
          // cantdif := strtofloat(SgIngredientes.rows[i].strings[4]);

          cantdif := abs(strtofloat(SgIngredientes.rows[i].strings[4]));

          nuevacant := strtofloat(SgIngredientes.rows[i].strings[3]);
          nuevoprecu := strtofloat(SgIngredientes.rows[i].strings[6]);

          s := 'insert into detalle_nc(Id_notacredito,SUBIDA_CLOUD,dnc_preciounit,DNC_PRECIOUNIT_MODIFICADO,dnc_cantidad,DNC_CANTIDAD_NUEVA,DNC_DIFERENCIA,id_articulo)'
            + 'values (' + id_next_nota + ',0,' + n2bd(PunitC) + ',' +
            n2bd(nuevoprecu) + ',' + n2bd(cant) + ',' + n2bd(nuevacant) + ',' +
            n2bd(cantdif) + ',' + n2bd(id_articulo) + ')';

          // BY HSB
          LogNotAjuste(s, 'Proceso: Inserta en Detalle_Nota Ajuste');

          if (sqlOK) then
            sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e',
              'FormEOrd: ingresando detalle movimientos articulos')
          else
          begin
            { PQueryADO(ModuloBD.qSS_Q1,'rollback','e','transac nota de ajuste');
              FrmNotaAjuste.Close;
              showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
              exit; }
          end;
        end;

    end;

  end;

  // BY HSB FOLIO_INVENTARIO
  insertofolioinventario := False;
  repeat
    ModuloBD.qSS_Query1.Close;
    if FrmNotaAjuste.TipoNotaAjuste = 0 then
    begin

      s := 'insert into folio_inventario (ID_DOCUMENTO,ID_MOV,ID_TIPO_REGISTRO,DESCRIPCION,FECHA) values ('
        + id_next_nota + ',' + inttostr(id_mov) + ',' + '5,' +
        QuotedStr('Nota de Credito') + ',' +
        QuotedStr(FechaBD(Fecha.date)) + ')';

    end
    else if FrmNotaAjuste.TipoNotaAjuste = 8 then
    begin
      s := 'insert into folio_inventario (ID_DOCUMENTO,ID_MOV,ID_TIPO_REGISTRO,DESCRIPCION,FECHA) values ('
        + id_next_nota + ',' + inttostr(id_mov) + ',' + '14,' +
        QuotedStr('Nota de Ajuste') + ',' +
        QuotedStr(FechaBD(Fecha.date)) + ')';

    end;
    ModuloBD.qSS_Query1.SQL.Text := s;
    ModuloBD.qSS_Query1.ExecSQL;
    ModuloBD.QryExecute.Close;
    ModuloBD.QryExecute.SQL.Text :=
      'select ID_DOCUMENTO from folio_inventario where ID_DOCUMENTO=' +
      id_next_nota;
    ModuloBD.QryExecute.Open;

    if ModuloBD.QryExecute.RecordCount > 0 then
      insertofolioinventario := True;

  until insertofolioinventario;
  { if (sqlOK) then  //------------- alejandra    commit
    PQueryADO(ModuloBD.qSS_Q1,'commit','e','transac nota de ajuste')
    else
    begin
    PQueryADO(ModuloBD.qSS_Q1,'rollback','e','transac nota de ajuste');
    FrmNotaAjuste.Close;
    showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
    exit;
    end; }

  if not(Edicion) then
  begin

    s := 'select *, n.nc_ndocto,n.nc_fecha,p.nombre as n_proveedor,cant as cantabs from '
      + 'detmovart d, articulo a , conversion_unid c, unidad u, nota_credito n, proveedor p '
      + 'where a.id_articulo=d.id_articulo ' +
      'and  c.id_articulo=a.id_articulo ' +
      'and u.id_unidad=c.id_unid_inventario ' + 'and n.id_notacredito = ' +
      id_next_nota + ' and n.id_proveedor = p.id_proveedor ' + 'and  d.id_mov= '
      + inttostr(id_mov);

    s2 := 'SELECT  dbo.detalle_nc.ID_NOTACREDITO,  dbo.detalle_nc.id_articulo,  dbo.detalle_nc.DNC_PRECIOUNIT,'
      + ' dbo.detalle_nc.DNC_CANTIDAD,  dbo.detalle_nc.ID_PROVEEDOR,  dbo.detalle_nc.SUBIDA_CLOUD, '
      + ' dbo.detalle_nc.id_detallenc, dbo.detalle_nc.DNC_DIFERENCIA, dbo.detalle_nc.DNC_PRECIOUNIT_MODIFICADO,'
      + ' dbo.detalle_nc.DNC_CANTIDAD_NUEVA,  dbo.articulo.NOMBRE,  dbo.unidad.ABREV '
      + ' FROM  dbo.detalle_nc ' +
      '  LEFT OUTER JOIN dbo.articulo ON (dbo.detalle_nc.id_articulo = dbo.articulo.ID_ARTICULO) '
      + '  LEFT OUTER JOIN dbo.conversion_unid ON (dbo.articulo.ID_ARTICULO = dbo.conversion_unid.ID_ARTICULO) '
      + '  LEFT OUTER JOIN dbo.unidad ON (dbo.conversion_unid.ID_UNID_INVENTARIO = dbo.unidad.ID_UNIDAD) '
      + ' WHERE  dbo.detalle_nc.id_notacredito = ' + id_next_nota;

    Application.CreateForm(TFrmRptNotaAjuste, FrmRptNotaAjuste);

    FrmRptNotaAjuste.QRDetalle.caption := 'Descripcion / Detalle:  ' +
      Trim(edglosa.Text);
    // FrmRptNotaAjuste.qrlabelidcd.caption := inttostr(LastId);
    FrmRptNotaAjuste.qrlabelidcd.caption := inttostr(IFOLIO_AJUSTE_BODEGA);
    // id_next_nota;
    // obtenernrofolio(14, StrToInt(id_next_nota));
    FrmRptNotaAjuste.QRLabel2.caption := 'Ajuste Bodega';
    FrmRptNotaAjuste.QRidmov.caption := inttostr(id_mov);
    FrmRptNotaAjuste.nombre_bodega.caption := cbBodega.Text;
    FrmRptNotaAjuste.SubT.caption := SubT.caption;
    FrmRptNotaAjuste.iva.caption := sImp1.caption;
    // FrmRptNotaAjuste.Imp2.caption := SImp2.caption;
    FrmRptNotaAjuste.total.caption := total.caption;
    FrmRptNotaAjuste.tSSTable1.Open;
    FrmRptNotaAjuste.qSS_Query1.SQL.Clear;
    FrmRptNotaAjuste.qSS_Query1.SQL.Add(s);
    FrmRptNotaAjuste.qSS_Query1.Open;

    FrmRptNotaAjuste.QRLabel14.caption := 'Operador: ';

    if (FrmRptNotaAjuste.qSS_Query1.FieldByName('id_operador').asinteger <>
      NULL) and (FrmRptNotaAjuste.qSS_Query1.FieldByName('id_operador')
      .asinteger <> 0) then
    begin
      s := 'select id_operador,nombre,id_perfil from operador where id_operador='
        + FrmRptNotaAjuste.qSS_Query1.FieldByName('id_operador').AsString;
      Query3.Close;
      Query3.SQL.Clear;
      Query3.SQL.Add(s);
      Query3.Open;

      nomoperador := Query3.FieldByName('nombre').AsString;

      FrmRptNotaAjuste.QRLabel14.caption := 'Operador: ' + nomoperador;

    end;

    FrmRptNotaAjuste.qss_QueryDet.SQL.Clear;
    FrmRptNotaAjuste.qss_QueryDet.SQL.Add(s2);
    FrmRptNotaAjuste.qss_QueryDet.Open;

    FrmRptNotaAjuste.QuickRep1.Preview;
    FrmRptNotaAjuste.Destroy;

    if exp_excel.Checked then
    begin
      ExportaExcel(id_next_nota, inttostr(id_mov));
    end;
  end
  else
  begin
    bt_imprime.Click;

    // BY HSB esto se hace en bt_imprime. lo hacia 2 veces y daba eeror.
    { if exp_excel.Checked then
      begin
      ExportaExcel(id_next_nota, inttostr(id_mov));
      end; }
  end;

  LimpiaGrillas;
  // Limpio variables locales
  CodProv.Text := '';
  Prov.Text := '';
  Rut.Text := '';
  Dv.Text := '';
  ndocto.Text := '';
  eId_mov.Text := '';
  enc.Text := '';
  cbBodega.Enabled := True;
  Fecha.Enabled := True;
  SgIngredientes.RowCount := 2;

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

  cbx_factura.KeyValue := -1;
  cbx_factura.Enabled := False;

  // if ModuloBD.bd_sqlserver.InTransaction then
  // ModuloBD.bd_sqlserver.CommitTrans;

  FrmMNotaAjuste.qSS_qm.Close;
  FrmMNotaAjuste.qSS_qm.Open;

  Close;
  { except

    if ModuloBD.bd_sqlserver.InTransaction then
    begin
    ModuloBD.bd_sqlserver.RollbackTrans;
    showmessage('Error al grabar registro!');
    end;
    end; }

end;
// ****************************************************************************//

Procedure TFrmNotaAjuste.LimpiaGrillas;
var
  i: Integer;
begin
  for i := 0 to GrillaBorra.RowCount do
  begin
    GrillaBorra.rows[i].Clear;
  end;
  GrillaBorra.RowCount := 2;

  for i := 0 to SgIngredientes.RowCount do
  begin
    SgIngredientes.rows[i].Clear;
  end;
  SgIngredientes.RowCount := 2;

  for i := 0 to sgc.RowCount do
  begin
    sgc.rows[i].Clear;
  end;
  sgc.RowCount := 2;
end;

function TFrmNotaAjuste.LogNotAjuste(squery, detalle: string): Boolean;
Var
  ArchLog: TextFile;
  NombreLog: String;
begin

  NombreLog := ExtractFilePath(ParamStr(0)) + 'LogNOTAAJUSTE.txt';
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

procedure TFrmNotaAjuste.ProvExit(Sender: TObject);
var
  s: string;
begin
  qSS_Qprov.Close;
  qSS_Qprov.SQL.Text := 'select * from proveedor where Nombre Like ' +
    QuotedStr(Prov.Text + '%');
  qSS_Qprov.Open;

  // qSS_Qprov.Filter := 'Nombre=' + #39 + Prov.Text + '*' + #39;
  // SI NOMBRE DE PROVEEDOR EXISTE Y ES UNICO
  if (qSS_Qprov.RecordCount = 1) then
  begin
    // SetProveedor;

    CodProv.Text := qSS_Qprov.FieldByName('id_proveedor').AsString;
    Prov.Text := qSS_Qprov.FieldByName('nombre').AsString;
    Rut.Text := qSS_Qprov.FieldByName('Rut').AsString;
    Rut.Enabled := True;
    Dv.Text := qSS_Qprov.FieldByName('dv').AsString;
    ndocto.SetFocus;
  end
  else
  begin
    // APLICO FILTRO AL ADM DE PROVEEDORES

    FormMProv.qSS_Qprov.Close;
    FormMProv.qSS_Qprov.SQL.Text := 'select * from proveedor where Nombre Like '
      + QuotedStr(Prov.Text + '%') + ' order by nombre';
    FormMProv.qSS_Qprov.Open;

    if FormMProv.qSS_Qprov.RecordCount = 0 then
    begin
      FormMProv.qSS_Qprov.Close;
      FormMProv.qSS_Qprov.SQL.Text := 'select * from proveedor order by nombre';
      FormMProv.qSS_Qprov.Open;

    end;

    // FormMProv.qSS_Qprov.Open;
    // FormMProv.qSS_Qprov.Filter := 'Nombre=' + #39 + Prov.Text + '*' + #39;
    // if FormMProv.qSS_Qprov.RecordCount <= 0 then
    // FormMProv.qSS_Qprov.Filter := '';
    FormMProv.ShowModal;
    CodProv.Text := FormMProv.qSS_Qprov.FieldByName('id_proveedor').AsString;
    Prov.Text := FormMProv.qSS_Qprov.FieldByName('nombre').AsString;
    Rut.Text := FormMProv.qSS_Qprov.FieldByName('Rut').AsString;
    Rut.Enabled := True;
    Dv.Text := FormMProv.qSS_Qprov.FieldByName('dv').AsString;
    ndocto.SetFocus;

    FormMProv.qSS_Qprov.Close;
  end;

  if CodProv.Text <> '' then
  begin
    s := 'select f.id_factura, CONCAT(''N.FACT: '',f.nfactura,'' - FECHA: '',CAST(f.fecha AS CHAR)) as glosa '
      + ' from factura f , proveedor p where f.id_proveedor=p.id_proveedor and Not f.id_factura In (Select id_factura From nota_credito)'
      + ' and f.id_proveedor = ' + CodProv.Text +
      ' order by f.nfactura,p.nombre';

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

// ****************************************************************************//
procedure TFrmNotaAjuste.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  _FrmNotaajuste := False;
end;

// ****************************************************************************//
procedure TFrmNotaAjuste.FormShow(Sender: TObject);
begin
  _FrmNotaajuste := True;
end;

procedure TFrmNotaAjuste.grpCodigoBarraClick(Sender: TObject);
begin

end;

// ****************************************************************************//

// ****************************************************************************//
procedure TFrmNotaAjuste.rbCPrecioClick(Sender: TObject);
var
  i: Integer;
  s: string;
begin
  if esNotaAjuste then
    Comentario.caption :=
      'Para ajustar el costo de artículo ingreso en el campo precio el valor final deseado';

end;

procedure TFrmNotaAjuste.Button1Click(Sender: TObject);
var
  i: Integer;
begin

  for i := 0 to SgIngredientes.RowCount - 1 do
  begin
    showmessage('Id_prod: ' + PRECIO_ORIGINAL[i].id_prod);
    showmessage('Precio: ' + PRECIO_ORIGINAL[i].Precio);

  end;

end;

procedure TFrmNotaAjuste.bt_imprimeClick(Sender: TObject);
var
  nomoperador, NAC, s, s2: string;
begin

  Application.CreateForm(TFrmRptNotaAjuste, FrmRptNotaAjuste);
  s := 'select *, n.nc_ndocto,n.nc_fecha,p.nombre as n_proveedor,cant as cantabs from '
    + 'detmovart d, articulo a , conversion_unid c, unidad u, nota_credito n, proveedor p '
    + 'where a.id_articulo=d.id_articulo ' + 'and  c.id_articulo=a.id_articulo '
    + 'and u.id_unidad=c.id_unid_inventario ' + 'and n.id_notacredito = ' +
    enc.Text + ' and n.id_proveedor = p.id_proveedor ' + 'and  d.id_mov= ' +
    eId_mov.Text;

  s2 := 'SELECT  dbo.detalle_nc.ID_NOTACREDITO,  dbo.detalle_nc.id_articulo,  dbo.detalle_nc.DNC_PRECIOUNIT,'
    + ' dbo.detalle_nc.DNC_CANTIDAD,  dbo.detalle_nc.ID_PROVEEDOR,  dbo.detalle_nc.SUBIDA_CLOUD, '
    + ' dbo.detalle_nc.id_detallenc, dbo.detalle_nc.DNC_DIFERENCIA, dbo.detalle_nc.DNC_PRECIOUNIT_MODIFICADO,'
    + ' dbo.detalle_nc.DNC_CANTIDAD_NUEVA,  dbo.articulo.NOMBRE,  dbo.unidad.ABREV '
    + ' FROM  dbo.detalle_nc ' +
    '  LEFT OUTER JOIN dbo.articulo ON (dbo.detalle_nc.id_articulo = dbo.articulo.ID_ARTICULO) '
    + '  LEFT OUTER JOIN dbo.conversion_unid ON (dbo.articulo.ID_ARTICULO = dbo.conversion_unid.ID_ARTICULO) '
    + '  LEFT OUTER JOIN dbo.unidad ON (dbo.conversion_unid.ID_UNID_INVENTARIO = dbo.unidad.ID_UNIDAD) '
    + ' WHERE  dbo.detalle_nc.id_notacredito = ' + enc.Text;

  ModuloBD.QryExecute.Close;
  ModuloBD.QryExecute.SQL.Text :=
    'select FOLIO_AJUSTE_BODEGA as ultfolioaju from nota_credito where id_notacredito = '
    + enc.Text;
  ModuloBD.QryExecute.Open;

  IFOLIO_AJUSTE_BODEGA := ModuloBD.QryExecute.FieldByName('ultfolioaju')
    .asinteger;

  FrmRptNotaAjuste.QRLabel2.caption := 'Ajuste Bodega';
  FrmRptNotaAjuste.qrlabelidcd.caption := inttostr(IFOLIO_AJUSTE_BODEGA);
  // enc.Text;
  // obtenernrofolio(14, StrToInt(enc.Text));

  FrmRptNotaAjuste.QRDetalle.caption := 'Descripcion / Detalle: ' +
    Trim(edglosa.Text);
  FrmRptNotaAjuste.QRidmov.caption := Trim(eId_mov.Text);
  FrmRptNotaAjuste.nombre_bodega.caption := cbBodega.Text;

  FrmRptNotaAjuste.SubT.caption := SubT.caption;
  FrmRptNotaAjuste.iva.caption := sImp1.caption;
  // FrmRptNotaAjuste.Imp2.caption := SImp2.caption;
  FrmRptNotaAjuste.total.caption := total.caption;
  FrmRptNotaAjuste.tSSTable1.Open;
  FrmRptNotaAjuste.qSS_Query1.SQL.Clear;
  FrmRptNotaAjuste.qSS_Query1.SQL.Add(s);
  FrmRptNotaAjuste.qSS_Query1.Open;

  FrmRptNotaAjuste.QRLabel14.caption := 'Operador: ';

  if (FrmRptNotaAjuste.qSS_Query1.FieldByName('id_operador').asinteger <> NULL)
    and (FrmRptNotaAjuste.qSS_Query1.FieldByName('id_operador').asinteger <> 0)
  then
  begin
    s := 'select id_operador,nombre,id_perfil from operador where id_operador='
      + FrmRptNotaAjuste.qSS_Query1.FieldByName('id_operador').AsString;
    Query3.Close;
    Query3.SQL.Clear;
    Query3.SQL.Add(s);
    Query3.Open;

    nomoperador := Query3.FieldByName('nombre').AsString;

    FrmRptNotaAjuste.QRLabel14.caption := 'Operador: ' + nomoperador;

  end;
  FrmRptNotaAjuste.qss_QueryDet.SQL.Clear;
  FrmRptNotaAjuste.qss_QueryDet.SQL.Add(s2);
  FrmRptNotaAjuste.qss_QueryDet.Open;

  FrmRptNotaAjuste.QuickRep1.Preview;
  FrmRptNotaAjuste.Destroy;

  if exp_excel.Checked then
    ExportaExcel(enc.Text, eId_mov.Text);

end;

procedure TFrmNotaAjuste.rbCCantidadClick(Sender: TObject);
var
  i: Integer;
  s: string;
begin

end;

procedure TFrmNotaAjuste.SgIngredientesKeyPress(Sender: TObject; var Key: Char);
begin
  if (SgIngredientes.col = 2) or (SgIngredientes.col = 3) then
    If not(Key in ['0' .. '9', chr(8), chr(46), chr(13)]) then
      Key := chr(0);
end;

procedure TFrmNotaAjuste.SgIngredientesDrawCell(Sender: TObject;
  ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
begin
  if (ARow = FilPinta) then
  begin
    SgIngredientes.Canvas.Brush.color := ClRed;
    SgIngredientes.Canvas.FillRect(SgIngredientes.CellRect(ACol, FilPinta));
  end;
end;

procedure TFrmNotaAjuste.chkActivarCodigoBarraClick(Sender: TObject);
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
    grpCodigoBarra.Enabled := False;
    lblCodigo.Enabled := False;
    txtCodigo.Enabled := False;
    btnEnter.Enabled := False;
    chkIngresarCantidad.Enabled := False;
  end;
end;

procedure TFrmNotaAjuste.txtCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Ord(Key) = 13 then
    btnEnterClick(Sender);

end;

procedure TFrmNotaAjuste.chkIngresarCantidadClick(Sender: TObject);
begin
  txtCodigo.SetFocus;
end;

procedure TFrmNotaAjuste.BtnAutorizarClick(Sender: TObject);
begin
  // proceso autorizar

end;

procedure TFrmNotaAjuste.btnEnterClick(Sender: TObject);
var
  SQL: string;
  cantidad: string;
  i, code: Integer;
  f: extended;
  NombreArticulo: string;
begin
  // BUSCAR EL CODIGO DE BARRA
  if FrmNotaAjuste.TipoNotaAjuste = 8 then
    SQL := 'SELECT id_articulo, nombre FROM articulo ' +
      'WHERE codigo_barra_uinventario=''' + Trim(txtCodigo.Text) + ''''
  else
    SQL := 'SELECT id_articulo, nombre FROM articulo ' +
      'WHERE codigo_barra_ucompra=''' + Trim(txtCodigo.Text) + '''';

  PQueryADO(ModuloBD.qSS_QBarra, SQL, 'o', 'Consulta código de barra');
  if ModuloBD.qSS_QBarra.Eof then
  begin
    Application.MessageBox('¡Código de barra no existe!', 'Error',
      MB_ICONERROR);
    cantidad := '';
    txtCodigo.Text := '';
    txtCodigo.SetFocus;
    exit;
  end;

  // SI ES QUE HAY QUE INGRESAR CANTIDAD AL TIRO
  if chkIngresarCantidad.Checked = True then
  begin
    code := 1;
    NombreArticulo := ModuloBD.qSS_QBarra.FieldByName('nombre').AsString;
    while code <> 0 do
    begin
      cantidad := InputBox('BackOffice',
        NombreArticulo + ' - Ingrese cantidad : ', '');
      val(Trim(cantidad), f, code);
      // BOTON ESCAPE
      if cantidad = '' then
      begin
        code := 0;
        txtCodigo.Text := '';
        txtCodigo.SetFocus;
        exit;
      end;
      // VALIDAR CANTIDAD
      if code <> 0 then
        MessageDlg('¡Ingrese una cantidad válida!', mtError, [mbOk], 0);
    end;
  end;

  SgIngredientes.Row := SgIngredientes.RowCount - 1;
  SgIngredientes.col := 0;
  SgIngredientes.Cells[SgIngredientes.col, SgIngredientes.Row] :=
    ModuloBD.qSS_QBarra.FieldByName('id_articulo').AsString;
  SendKeys('{TAB}', False);
  SendKeys('{TAB}', False);

  if cantidad <> '' then
    SgIngredientes.Cells[2, SgIngredientes.Row] := Trim(cantidad)
  else
    SgIngredientes.Cells[2, SgIngredientes.Row] := '1';

  SgIngredientes.SetFocus;
  txtCodigo.Text := '';

end;

procedure TFrmNotaAjuste.btnsolicitaClick(Sender: TObject);
var
  id_nc, f, i, NAC, borigen, bdestino, id_articulo, id_subreceta, id_mov, mov,
    j: Integer;
  cant, enstock, PunitC, InvXCompra, Nueva_Cant, Nuevo_Precio: real;
  s, bo, bd, id_operador, TipoMov: string;
  radiob, Tipo_editado, Id_Mov_Editado, Id_MovEdicion, Tipo_Nota: Integer;
  SQL, id_next_nota, Head: string;
  Editada, Fila_Nueva: Boolean;
  id1, id2, valor1, valor2, nota: string;
  fila: Integer;
  tmp: string; // ---------inicio fin Alejandra
  sqlOK: Boolean;
  Id_Factura: string;

  // Integracion softland
  softland: string;
  moneda, Titulos, MaxPeriodo, NomLocal, linea: string;
  neto, total_factura: Integer;
  recargo: Integer;
  impuesto_detalle, impuesto_detalle2: Integer;
  nuevoprecu, nuevacant, cantdif, cantidad_detalle, precio_detalle: real;
  total_detalle: real;
  json1, llave_cierre, llave_apertura: string;
  factura_compra, opcion_documento, opcion_detalle: string;
  Direccion, IdCliente: string;
  Nombre: string;
  json: TextFile;
  NombreLog, estado_envio: String;
  corchete_cierre, corchete_apertura: string;
  html: string;
  // LHandler:TIdSSLIOHandlerSocketOpenSSL;
  StrJson: string;
  jsonToSendWS: TStringStream;
  nomoperador, s2, impuesto2, id_nota_credito: string;
  total_NC, total_impuesto: real;
  haydiferenciaprecio: Boolean;
begin
  // proceso solicita
  if edglosa.Text = '' then
  begin
    showmessage('Debe completar la Descripción/Detalle.');
    exit;
  end;
  // if not ModuloBD.bd_sqlserver.InTransaction then
  // ModuloBD.bd_sqlserver.BeginTrans;
  // try
  s := 'select cierre_iniciado from conf_sistema';
  ModuloBD.qSS_Qtransformacion.Close;
  ModuloBD.qSS_Qtransformacion.SQL.Clear;
  ModuloBD.qSS_Qtransformacion.SQL.Add(s);
  ModuloBD.qSS_Qtransformacion.Open;

  cantdif := 0;

  if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').asinteger = 1
  then
  begin
    Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
    UFrmAlertaInvPausado.ShowModal;
    UFrmAlertaInvPausado.Destroy;
    exit;
  end;

  if ndocto.Text = '' then
  begin
    showmessage('N° Documento no es valido');
    exit;
  end;

  if (USA_WS_SOFTLAND = True) then
    recalcula := True;

  sqlOK := True;
  // PQueryADO(ModuloBD.qSS_Q1,'begin TRANSACTION guia','e','transac guia');   //---------alejandra     commit

  // *********PARCHE PARA QUE NO QUEDE PPP EN CERO  (excepto notas de ajuste que se parchan más abajo)
  for i := 1 to SgIngredientes.RowCount - 1 do
  begin
    if Trim(SgIngredientes.Cells[0, i]) <> '' then
    begin
      tmp := Trim(SgIngredientes.Cells[2, i]);
      // //inicio Alejandra.... le agregue la validacion cuando el campo es vacio....
      if ((tmp = '') or (tmp = '0') or (tmp = '0.0')) and
        (FrmNotaAjuste.caption <> 'Ajustes Bodega') then
      begin
        showmessage('¡ ' + PChar(SgIngredientes.Cells[1, i]) +
          ' no puede tener cantidad 0 !');
        SgIngredientes.Row := i;
        SgIngredientes.col := 2;
        SgIngredientes.SetFocus;
        exit;
      end;
    end;
  end;
  // *********FIN PARCHE PARA QUE NO QUEDE PPP EN CERO

  If Not ValidaNota then
    exit;

  RevisaGrillaEliminacion;

  // Limpia los caption
  SubT.caption := StringReplace(SubT.caption, ',', '', [rfReplaceAll]);
  SubT.caption := StringReplace(SubT.caption, '$', '', [rfReplaceAll]);
  SubT.caption := Trim(SubT.caption);

  sImp1.caption := StringReplace(sImp1.caption, ',', '', [rfReplaceAll]);
  sImp1.caption := StringReplace(sImp1.caption, '$', '', [rfReplaceAll]);
  sImp1.caption := Trim(sImp1.caption);

  SImp2.caption := StringReplace(SImp2.caption, ',', '', [rfReplaceAll]);
  SImp2.caption := StringReplace(SImp2.caption, '$', '', [rfReplaceAll]);
  SImp2.caption := Trim(SImp2.caption);

  total.caption := StringReplace(total.caption, ',', '', [rfReplaceAll]);
  total.caption := StringReplace(total.caption, '$', '', [rfReplaceAll]);
  total.caption := Trim(total.caption);
  // ------------------

  borigen := 1;
  bdestino := 1; // CENTRO INGRESO=1
  // ENCABEZADO MOVIMIENTO ARTICULOS
  // CHEQUEOS PREVIOS
  if (TipoNotaAjuste = Nota_ajuste) AND (cbBodega.Text = '') then
  begin
    showmessage('Debe ingresar la Bodega para realizar el ajuste');
    exit;
  end;

  Case TipoNotaAjuste of

    NOTA_CREDITO:
      begin
        nota := 'NOTA CREDITO';
        if rbCCantidad.Checked then
        begin
          NAC := NOTA_CREDITO_CANT;
          bo := 'N.CRED.CANT ';
          bd := 'PROV: ' + CodProv.Text;
          mov := -1
        end
        else
        BEGIN
          NAC := NOTA_CREDITO_PREC;
          bo := 'N.CRED.PRECIO ';
          bd := 'PROV: ' + CodProv.Text;
          mov := -1;
        end;
      end;
    NOTA_DEBITO:
      begin
        nota := 'NOTA DEBITO';
        if rbCCantidad.Checked then
        begin
          NAC := NOTA_DEBITO_CANT;
          bo := 'N.DEB.CANT ';
          bd := 'PROV: ' + CodProv.Text;
          mov := 1;
        end
        else
        begin
          NAC := NOTA_DEBITO_PREC;
          bo := 'N.DEB.PRECIO ';
          bd := 'PROV: ' + CodProv.Text;
          mov := 1;
        end;
      end;
    Nota_ajuste:
      begin
        nota := 'NOTA AJUSTE';
        if rbCCantidad.Checked then
        begin
          NAC := NOTA_AJUSTE_CANT;
          bo := 'N.AJUSTE ';
          bd := cbBodega.Text;
          mov := -1;
        end
        else
        begin
          NAC := NOTA_AJUSTE_PREC;
          bo := 'N.AJUSTE ';
          bd := cbBodega.Text;
          mov := -1;
        end;
      end;

  end;

  // Validación para impedir doble entrada de un articulo en la grilla
  for i := 1 to SgIngredientes.RowCount - 1 do
  begin
    if Trim(SgIngredientes.rows[i].strings[0]) <> '' then
      for fila := i + 1 to SgIngredientes.RowCount - 1 do
      begin
        if Trim(SgIngredientes.rows[fila].strings[0]) <> '' then
          if (StrToInt(SgIngredientes.rows[i].strings[0])
            = StrToInt(SgIngredientes.rows[fila].strings[0])) then
          begin
            showmessage
              ('Se ha encontrado un error. Existe un articulo que tiene' +
              chr(13) + 'DOBLE entrada en el detalle de la ' + nota + ' (' +
              SgIngredientes.rows[i].strings[1] + ')' + chr(13) +
              'Favor corriga el problema.');
            exit;
          end;
      end;
  end;

  if MessageDlg('EL TOTAL DEL DOCUMENTO ASOCIADO EQUIVALE A:' + #13#13 + ' $' +
    total.caption + '. ¿ESTÁ SEGURO?', mtConfirmation, [mbYes, mbNo], 0) = mrNo
  then
    exit;

  s := 'select id_bodega from Bodega where nombre=''' + cbBodega.Text + '''';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Nota de ajuste:');
  borigen := ModuloBD.qSS.FieldByName('id_bodega').asinteger;

  if not(Edicion) then
  begin
    // Nuevo estilo para obtener el ID_MOV. 23/12/2008
    // By Alex.
    FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
    s := 'insert into movart (tipo,fecha,descripcion,borigen,bdestino) values ('
      + inttostr(NAC) + ',' + '''' + DateToStr(Fecha.date) + ''',' + '''' + bo +
      ' - ' + bd +' - SOLICITA AJUSTE DE BODEGA '+ ''',' + '''' + bo + ''',' + '''' + bd + ''')';
    if (sqlOK) then // alejandra commit
      sqlOK := PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt')
    else
    begin
      { PQueryADO(ModuloBD.qSS_Q1,'rollback','e','transac nota ajuste');
        FrmNotaAjuste.Close;
        showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
        exit; }
    end;

    s := 'SELECT @@IDENTITY AS ultimo';
    PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');
    id_mov := ModuloBD.qSS.FieldByName('ultimo').asinteger;
    // ------------------------------------------------

    // Operador_transaccion
    Head := 'INGRESO ';
    Operador_Transaccion(NAC, Head, ndocto.Text, CodProv.Text, total.caption);
    // Fin Operador_transaccion

    if TipoNotaAjuste = 8 then
    begin
      Id_Factura := 'NULL';
      s := 'select id_proveedor from proveedor where upper(nombre) = ''AJUSTE DE BODEGA''';
      PQueryADO(ModuloBD.qSS, s, 'o', 'Nota de Ajuste');
      if ModuloBD.qSS.FieldByName('id_proveedor').AsString = '' then
      begin
        showmessage('Error!!!. Falta proveedor AJUSTE DE BODEGA.' + chr(13) +
          'Comuniquese con Soporte Methodo');
        exit;
      end;
      CodProv.Text := ModuloBD.qSS.FieldByName('id_proveedor').AsString;
    end
    else
      Id_Factura := inttostr(cbx_factura.KeyValue);

    if DescripcionNota.caption = 'NOTA AJUSTE' then
    begin
      Id_Factura := '0';
    end;

    s := 'select id_operador,id_perfil from operador where login=' +
      QuotedStr(mainform.login);
    Query3.Close;
    Query3.SQL.Clear;
    Query3.SQL.Add(s);
    Query3.Open;

    id_operador := Query3.FieldByName('id_operador').AsString;

    // INGRESO DE LA NOTA
    if FnExistenNC > 0 then
    begin
      ModuloBD.QryExecute.Close;
      ModuloBD.QryExecute.SQL.Text :=
        'select max(FOLIO_AJUSTE_BODEGA) as ultfolioaju from nota_credito';
      ModuloBD.QryExecute.Open;

      if ModuloBD.QryExecute.FieldByName('ultfolioaju').asinteger = 0 then
      begin
        ModuloBD.QryExecute.Close;
        ModuloBD.QryExecute.SQL.Text :=
          'select max(FOLIO_AJUSTE_BODEGA) as ultfolioaju from nota_credito_hist';
        ModuloBD.QryExecute.Open;
        IFOLIO_AJUSTE_BODEGA := ModuloBD.QryExecute.FieldByName('ultfolioaju')
          .asinteger + 1;

      end
      else
      begin

        ModuloBD.QryExecute.Close;
        ModuloBD.QryExecute.SQL.Text :=
          'select max(FOLIO_AJUSTE_BODEGA) as ultfolioaju from nota_credito';
        ModuloBD.QryExecute.Open;

        IFOLIO_AJUSTE_BODEGA := ModuloBD.QryExecute.FieldByName('ultfolioaju')
          .asinteger + 1;

      end;

      NuevoId := False;
      id_next_nota := inttostr(FnIdNC2);

      // BY HSB id_notacfedito es identity no va en insert
      { s:='insert into nota_credito (id_notacredito,id_proveedor,id_mov,nc_clase,nc_tipo,nc_estado,'
        +'nc_ndocto,nc_fecha,id_factura) values ('
        + id_next_nota+','
        + codprov.text+','
        + intToSTr(id_mov)+','
        + intToSTr(nac)+','
        + '0,'
        + '0,'
        + ndocto.text+','
        + ''''+FechaBD(fecha.date)+''','
        + Id_Factura
        +')'; }

      s := 'insert into nota_credito (id_proveedor,hora,FOLIO_AJUSTE_BODEGA,descripcion,id_mov,nc_clase,nc_tipo,nc_estado,'
        + 'nc_ndocto,nc_fecha,id_factura,ID_OPERADOR,ESTADO_AJUSTE_BODEGA) values (' + CodProv.Text +
        ',' + QuotedStr(TimeToStr(time)) + ',' + inttostr(IFOLIO_AJUSTE_BODEGA)
        + ',' + QuotedStr(Trim(edglosa.Text)) + ',' + inttostr(id_mov) + ',' +
        inttostr(NAC) + ',' + '0,' + '0,' + ndocto.Text + ',' + '''' +
        FechaBD(Fecha.date) + ''',' + Id_Factura + ',' + id_operador + ','+quotedstr('P')+ ')';
    end
    else
    begin
      ModuloBD.QryExecute.Close;
      ModuloBD.QryExecute.SQL.Text :=
        'select max(FOLIO_AJUSTE_BODEGA) as ultfolioaju from nota_credito_hist';
      ModuloBD.QryExecute.Open;

      if ModuloBD.QryExecute.FieldByName('ultfolioaju').asinteger > 0 then
      begin
        IFOLIO_AJUSTE_BODEGA := ModuloBD.QryExecute.FieldByName('ultfolioaju')
          .asinteger + 1;

      end
      else
      begin
        IFOLIO_AJUSTE_BODEGA := 1;

      end;

      NuevoId := True;
      id_next_nota := inttostr(FnIdNC2);
      // id_next_nota := inttostr(FnIdNC3);
      // BY HSB id_notacfedito es identity no va en insert
      { s:='insert into nota_credito (id_notacredito,id_proveedor,id_mov,nc_clase,'
        +'nc_tipo,nc_estado,nc_ndocto,nc_fecha,id_factura) values ('
        +IntToStr(FnIdNC)+','
        + codprov.text+','
        + intToSTr(id_mov)+','
        + intToSTr(nac)+','
        + '0,'
        + '0,'
        + ndocto.text+','
        + ''''+FechaBD(fecha.date)+''','
        + Id_Factura
        +')'; }

      s := 'insert into nota_credito (id_proveedor,hora,FOLIO_AJUSTE_BODEGA,descripcion,id_mov,nc_clase,nc_tipo,nc_estado,'
        + 'nc_ndocto,nc_fecha,id_factura,ID_OPERADOR,ESTADO_AJUSTE_BODEGA) values (' + CodProv.Text +
        ',' + QuotedStr(TimeToStr(time)) + ',' + inttostr(IFOLIO_AJUSTE_BODEGA)
        + ',' + QuotedStr(Trim(edglosa.Text)) + ',' + inttostr(id_mov) + ',' +
        inttostr(NAC) + ',' + '0,' + '0,' + ndocto.Text + ',' + '''' +
        FechaBD(Fecha.date) + ''',' + Id_Factura + ',' + id_operador +','+ quotedstr('P')+')';

      { s := 'insert into nota_credito (id_proveedor,FOLIO_AJUSTE_BODEGA,descripcion,id_mov,nc_clase,'
        + 'nc_tipo,nc_estado,nc_ndocto,nc_fecha,id_factura,ID_OPERADOR) values ('
        + CodProv.Text + ',' + inttostr(IFOLIO_AJUSTE_BODEGA) + ',' +
        QuotedStr('') + ',' + inttostr(id_mov) + ',' + inttostr(NAC) + ',' +
        '0,' + '0,' + ndocto.Text + ',' + '''' + FechaBD(Fecha.date) + ''',' +
        Id_Factura + ',' + id_operador + ')'; }

    end;
    // BY HSB
    LogNotAjuste(s, 'Proceso: Inserta en Nota Ajuste');

    if (sqlOK) then
      sqlOK := PQueryADO(ModuloBD.qSS, s, 'e', 'Nota de Ajuste')
    else
    begin
      { PQueryADO(ModuloBD.qSS_Q1,'rollback','e','transac nota ajuste');
        FrmNotaAjuste.Close;
        showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
        exit; }
    end;
  end;

  for i := 1 to SgIngredientes.RowCount - 1 do
    if SgIngredientes.rows[i].strings[0] <> '' then
    begin
      id_articulo := StrToInt(SgIngredientes.rows[i].strings[0]);
      cant := StrToFloatdef(SgIngredientes.rows[i].strings[2], 0);

      SQL := 'select precio from articulo where id_articulo=''' +
        inttostr(id_articulo) + '''';
      PQueryADO(ModuloBD.qSS_QP, SQL, 'o', 'Consulta precio artículo');

      If Not esNotaAjuste then
      // si esta en unid de compra hay que dividir
      begin
        s := 'select invxcompra from articulo,conversion_unid where articulo.id_articulo='
          + inttostr(id_articulo) +
          ' and articulo.id_articulo=conversion_unid.id_articulo';
        PQueryADO(ModuloBD.qSS, s, 'o', 'NotaAjusteArt');
        If not ModuloBD.qSS.Eof then
          InvXCompra := ModuloBD.qSS.FieldByName('invxcompra').Asfloat
        else
          InvXCompra := StrToFloatdef('1.0', 0);

        If cant <> 0 then
          // Si cant viene en 0 (quiero dejar mi bodega en cero), division por cero es error
          PunitC := (StrToFloatdef(SgIngredientes.rows[i].strings[8], 0) / cant)
            / InvXCompra
        else
          PunitC := StrToFloatdef(SgIngredientes.rows[i].strings[5], 0) /
            InvXCompra
      end
      else // Las notas de ajuste se ingresan en unidad de inventario
      begin

        PunitC := StrToFloatdef(SgIngredientes.rows[i].strings[5], 0)
      end;

      if (Edicion) then
      begin
        if (SgIngredientes.rows[i].strings[0] <> sgc.rows[i].strings[0]) or
          (SgIngredientes.rows[i].strings[3] <> sgc.rows[i].strings[3]) or
          (SgIngredientes.rows[i].strings[5] <> sgc.rows[i].strings[5]) then
        begin
        end;
      end
      else
      begin
        // BY HSB modificado 27/04/2022 por pedido de ricardo
        // cantdif := StrToFloatdef(SgIngredientes.rows[i].strings[4], 0);

        cantdif := abs(StrToFloatdef(SgIngredientes.rows[i].strings[4], 0));

        nuevacant := StrToFloatdef(SgIngredientes.rows[i].strings[3], 0);
        nuevoprecu := StrToFloatdef(SgIngredientes.rows[i].strings[6], 0);

        haydiferenciaprecio := False;

        if StrToFloatdef(SgIngredientes.rows[i].strings[5], 0) <>
          StrToFloatdef(SgIngredientes.rows[i].strings[6], 0) then
          haydiferenciaprecio := True;

        // NotaAjusteArt(bo, bd, borigen, bdestino, mov, id_mov, id_articulo,
        // nuevacant, nuevoprecu, NAC, haydiferenciaprecio,
        // StrToFloatdef(SgIngredientes.rows[i].strings[5], 0));

        NotaAjusteArt(bo, bd, borigen, bdestino, mov, id_mov, id_articulo,
          nuevacant, nuevoprecu, NAC, haydiferenciaprecio,
          strtofloat(SgIngredientes.rows[i].strings[5]), 0);


        // NotaAjusteArt(bo, bd, borigen, bdestino, mov, id_mov, id_articulo, cantdif,
        // PunitC, NAC);

        s := 'insert into detalle_nc(Id_notacredito,SUBIDA_CLOUD,dnc_preciounit,DNC_PRECIOUNIT_MODIFICADO,dnc_cantidad,DNC_CANTIDAD_NUEVA,DNC_DIFERENCIA,id_articulo)'
          + 'values (' + id_next_nota + ',0,' + n2bd(PunitC) + ',' +
          n2bd(nuevoprecu) + ',' + n2bd(cant) + ',' + n2bd(nuevacant) + ',' +
          n2bd(cantdif) + ',' + n2bd(id_articulo) + ')';

        // BY HSB
        LogNotAjuste(s, 'Proceso: Inserta en Detalle_Nota Ajuste');

        if (sqlOK) then // COMMIT ALEJANDRA
          sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e',
            'FormEOrd: ingresando detalle movimientos articulos')
        else
        begin
          { PQueryADO(ModuloBD.qSS_Q1,'rollback','e','transac nota ajuste');
            FrmNotaAjuste.Close;
            showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
            exit; }
        end;

      end;
    end;

      // BY HSB FOLIO_INVENTARIO
  insertofolioinventario := False;
  repeat
    ModuloBD.qSS_Query1.Close;
    if FrmNotaAjuste.TipoNotaAjuste = 0 then
    begin

      s := 'insert into folio_inventario (ID_DOCUMENTO,ID_MOV,ID_TIPO_REGISTRO,DESCRIPCION,FECHA) values ('
        + id_next_nota + ',' + inttostr(id_mov) + ',' + '5,' +
        QuotedStr('Nota de Credito') + ',' +
        QuotedStr(FechaBD(Fecha.date)) + ')';

    end
    else if FrmNotaAjuste.TipoNotaAjuste = 8 then
    begin
      s := 'insert into folio_inventario (ID_DOCUMENTO,ID_MOV,ID_TIPO_REGISTRO,DESCRIPCION,FECHA) values ('
        + id_next_nota + ',' + inttostr(id_mov) + ',' + '14,' +
        QuotedStr('Nota de Ajuste') + ',' +
        QuotedStr(FechaBD(Fecha.date)) + ')';

    end;
    ModuloBD.qSS_Query1.SQL.Text := s;
    ModuloBD.qSS_Query1.ExecSQL;
    ModuloBD.QryExecute.Close;
    ModuloBD.QryExecute.SQL.Text :=
      'select ID_DOCUMENTO from folio_inventario where ID_DOCUMENTO=' +
      id_next_nota;
    ModuloBD.QryExecute.Open;

    if ModuloBD.QryExecute.RecordCount > 0 then
      insertofolioinventario := True;

  until insertofolioinventario;
  { if (sqlOK) then  //------------- alejandra    commit
    PQueryADO(ModuloBD.qSS_Q1,'commit','e','transac nota de ajuste')
    else
    begin
    PQueryADO(ModuloBD.qSS_Q1,'rollback','e','transac nota de ajuste');
    FrmNotaAjuste.Close;
    showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
    exit;
    end; }

  if not(Edicion) then
  begin

    s := 'select *, n.nc_ndocto,n.nc_fecha,p.nombre as n_proveedor,cant as cantabs from '
      + 'detmovart d, articulo a , conversion_unid c, unidad u, nota_credito n, proveedor p '
      + 'where a.id_articulo=d.id_articulo ' +
      'and  c.id_articulo=a.id_articulo ' +
      'and u.id_unidad=c.id_unid_inventario ' + 'and n.id_notacredito = ' +
      id_next_nota + ' and n.id_proveedor = p.id_proveedor ' + 'and  d.id_mov= '
      + inttostr(id_mov);

    s2 := 'SELECT  dbo.detalle_nc.ID_NOTACREDITO,  dbo.detalle_nc.id_articulo,  dbo.detalle_nc.DNC_PRECIOUNIT,'
      + ' dbo.detalle_nc.DNC_CANTIDAD,  dbo.detalle_nc.ID_PROVEEDOR,  dbo.detalle_nc.SUBIDA_CLOUD, '
      + ' dbo.detalle_nc.id_detallenc, dbo.detalle_nc.DNC_DIFERENCIA, dbo.detalle_nc.DNC_PRECIOUNIT_MODIFICADO,'
      + ' dbo.detalle_nc.DNC_CANTIDAD_NUEVA,  dbo.articulo.NOMBRE,  dbo.unidad.ABREV '
      + ' FROM  dbo.detalle_nc ' +
      '  LEFT OUTER JOIN dbo.articulo ON (dbo.detalle_nc.id_articulo = dbo.articulo.ID_ARTICULO) '
      + '  LEFT OUTER JOIN dbo.conversion_unid ON (dbo.articulo.ID_ARTICULO = dbo.conversion_unid.ID_ARTICULO) '
      + '  LEFT OUTER JOIN dbo.unidad ON (dbo.conversion_unid.ID_UNID_INVENTARIO = dbo.unidad.ID_UNIDAD) '
      + ' WHERE  dbo.detalle_nc.id_notacredito = ' + id_next_nota;

    Application.CreateForm(TFrmRptNotaAjuste, FrmRptNotaAjuste);

    FrmRptNotaAjuste.QRDetalle.caption := 'Descripcion / Detalle:  ' +
      Trim(edglosa.Text);
    // FrmRptNotaAjuste.qrlabelidcd.caption := inttostr(LastId);
    FrmRptNotaAjuste.qrlabelidcd.caption := inttostr(IFOLIO_AJUSTE_BODEGA);
    // id_next_nota;
    // obtenernrofolio(14, StrToInt(id_next_nota));

    FrmRptNotaAjuste.QRLabel2.caption := 'Ajuste Bodega (Solicitud)';

    FrmRptNotaAjuste.QRidmov.caption := inttostr(id_mov);
    FrmRptNotaAjuste.nombre_bodega.caption := cbBodega.Text;
    FrmRptNotaAjuste.SubT.caption := SubT.caption;
    FrmRptNotaAjuste.iva.caption := sImp1.caption;
    // FrmRptNotaAjuste.Imp2.caption := SImp2.caption;
    FrmRptNotaAjuste.total.caption := total.caption;
    FrmRptNotaAjuste.tSSTable1.Open;
    FrmRptNotaAjuste.qSS_Query1.SQL.Clear;
    FrmRptNotaAjuste.qSS_Query1.SQL.Add(s);
    FrmRptNotaAjuste.qSS_Query1.Open;

    FrmRptNotaAjuste.QRLabel14.caption := 'Operador: ';

    if (FrmRptNotaAjuste.qSS_Query1.FieldByName('id_operador').asinteger <>
      NULL) and (FrmRptNotaAjuste.qSS_Query1.FieldByName('id_operador')
      .asinteger <> 0) then
    begin
      s := 'select id_operador,nombre,id_perfil from operador where id_operador='
        + FrmRptNotaAjuste.qSS_Query1.FieldByName('id_operador').AsString;
      Query3.Close;
      Query3.SQL.Clear;
      Query3.SQL.Add(s);
      Query3.Open;

      nomoperador := Query3.FieldByName('nombre').AsString;

      FrmRptNotaAjuste.QRLabel14.caption := 'Operador: ' + nomoperador;

    end;

    FrmRptNotaAjuste.qss_QueryDet.SQL.Clear;
    FrmRptNotaAjuste.qss_QueryDet.SQL.Add(s2);
    FrmRptNotaAjuste.qss_QueryDet.Open;

    FrmRptNotaAjuste.QuickRep1.Preview;
    FrmRptNotaAjuste.Destroy;

    if exp_excel.Checked then
    begin
      ExportaExcel(id_next_nota, inttostr(id_mov));
    end;
  end
  else
  begin
    bt_imprime.Click;

    // BY HSB esto se hace en bt_imprime. lo hacia 2 veces y daba eeror.
    { if exp_excel.Checked then
      begin
      ExportaExcel(id_next_nota, inttostr(id_mov));
      end; }
  end;

  LimpiaGrillas;
  // Limpio variables locales
  CodProv.Text := '';
  Prov.Text := '';
  Rut.Text := '';
  Dv.Text := '';
  ndocto.Text := '';
  eId_mov.Text := '';
  enc.Text := '';
  cbBodega.Enabled := True;
  Fecha.Enabled := True;
  SgIngredientes.RowCount := 2;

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

  cbx_factura.KeyValue := -1;
  cbx_factura.Enabled := False;

  // if ModuloBD.bd_sqlserver.InTransaction then
  // ModuloBD.bd_sqlserver.CommitTrans;

  FrmMNotaAjuste.qSS_qm.Close;
  FrmMNotaAjuste.qSS_qm.Open;

  Close;


end;

procedure TFrmNotaAjuste.bt_agregaClick(Sender: TObject);
begin
  if SgIngredientes.rows[SgIngredientes.RowCount - 1].strings[0] <> '' then
  begin
    SgIngredientes.RowCount := SgIngredientes.RowCount + 1;
    SgIngredientes.Row := SgIngredientes.Row + 1;
    SgIngredientes.col := 0;
    SgIngredientes.SetFocus;
  end;
end;

function TFrmNotaAjuste.LastId: Integer;
begin
  Result := 0;
  ModuloBD.qSS1.Close;
  ModuloBD.qSS1.SQL.Text := 'select IDENT_CURRENT(' + QuotedStr('nota_credito')
    + ') as lastid';
  ModuloBD.qSS1.Open;
  Result := ModuloBD.qSS1.FieldByName('lastid').asinteger;

end;

function TFrmNotaAjuste.verificostock(idart, idbodega: string): real;
begin
  Result := 0;
  ModuloBD.qSS4.Close;
  ModuloBD.qSS4.SQL.Text := 'select cantidad from stock_bodega where id_bodega='
    + idbodega + ' and id_articulo=' + QuotedStr(idart);
  ModuloBD.qSS4.Open;
  if ModuloBD.qSS4.RecordCount > 0 then
    Result := ModuloBD.qSS4.FieldByName('cantidad').Asfloat;
end;

Procedure TFrmNotaAjuste.LimpiaGrilla;
Var
  i: Integer;
begin
  For i := 1 to SgIngredientes.RowCount do
  begin
    SgIngredientes.rows[i].Clear;
  end;
  SgIngredientes.RowCount := 2;

end;

procedure TFrmNotaAjuste.cbBodegaExit(Sender: TObject);
begin
  if cbBodega.Text = '' then
  begin
    showmessage('Debe Seleccionar una bodega para poder continuar!.');
    cbBodega.SetFocus;
  end;
end;

procedure TFrmNotaAjuste.cbx_facturaClick(Sender: TObject);
var
  s: string;
  fila: TStringList;
  i: Integer;
begin

  if cbx_factura.Text = '' then
    exit;

  LimpiaGrilla;
  txt_idfactura.Text := inttostr(cbx_factura.KeyValue);
  if txt_idfactura.Text = '' then
  begin
    exit;
  end;

  s := 'select d.id_articulo,d.cantidad,d.precio, d.imp1,d.imp2, a.nombre, ' +
    ' (d.precio * d.cantidad) as subtotal, u.nombre as unidad' +
    ' from detalle_factura d, articulo a, conversion_unid c, unidad u ' +
    ' where d.id_factura=' + txt_idfactura.Text +
    ' and d.id_articulo=a.id_articulo ' + ' and d.id_articulo=c.id_articulo ' +
    ' and c.id_unid_compra=u.id_unidad';
  PQueryADO(ModuloBD.qSS_QLlenaGr, s, 'o',
    'Llena Nota Credito segun PROVEEDOR');
  i := 1;
  while not ModuloBD.qSS_QLlenaGr.Eof do
  begin
    fila := TStringList.Create;
    with fila do
    begin
      Add(ModuloBD.qSS_QLlenaGr.FieldByName('id_articulo').AsString);
      Add(ModuloBD.qSS_QLlenaGr.FieldByName('nombre').AsString);
      Add(Format('%12.2f', [ModuloBD.qSS_QLlenaGr.FieldByName('cantidad')
        .Asfloat]));
      Add(Format('%12.2f', [ModuloBD.qSS_QLlenaGr.FieldByName('precio')
        .Asfloat]));
      Add(ModuloBD.qSS_QLlenaGr.FieldByName('unidad').AsString);
      Add(Format('%12.2f', [ModuloBD.qSS_QLlenaGr.FieldByName('subtotal')
        .Asfloat]));
      Add(Format('%12.2f', [ModuloBD.qSS_QLlenaGr.FieldByName('imp1')
        .Asfloat]));
      Add(Format('%12.2f', [ModuloBD.qSS_QLlenaGr.FieldByName('imp2')
        .Asfloat]));
    end;
    SgIngredientes.rows[i] := fila;
    SgIngredientes.RowCount := SgIngredientes.RowCount + 1;
    fila.free;
    i := i + 1;
    ModuloBD.qSS_QLlenaGr.Next;
  end;

  ActTotales;
end;

procedure TFrmNotaAjuste.ndoctoKeyPress(Sender: TObject; var Key: Char);
begin
  if not(Key in ['0' .. '9', chr(8)]) then
    Key := chr(0);
end;

end.
