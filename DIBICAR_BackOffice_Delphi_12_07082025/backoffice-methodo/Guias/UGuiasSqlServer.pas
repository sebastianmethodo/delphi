unit UGuias;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, Db, DBTables, StdCtrls, ExtCtrls, DBGrids, Buttons, ufrmutilitarios,
  ComCtrls, Sndkey32, Data.Win.ADODB,
  AdvObj, BaseGrid, AdvGrid, AdvSprd, AdvCGrid, AdvCustomFilterPanel,
  AdvDBFilterPanel;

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

  TfrmGuias = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    btn_Grabar: TButton;
    txt_Guia: TEdit;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    btn_Agrega: TBitBtn;
    txt_NumeroGuia: TEdit;
    Label9: TLabel;
    btn_Salir: TButton;
    GroupBox1: TGroupBox;
    txt_nombre: TEdit;
    Label_nombre: TLabel;
    label_rut: TLabel;
    txt_rut: TEdit;
    txt_dv: TEdit;
    Label10: TLabel;
    btn_elimina: TButton;
    cbx_fecha: TDateTimePicker;
    Label11: TLabel;
    eid_mov: TEdit;
    Label12: TLabel;
    grpCodigoBarra: TGroupBox;
    lblCodigo: TLabel;
    txtCodigo: TEdit;
    btnEnter: TBitBtn;
    chkIngresarCantidad: TCheckBox;
    chkActivarCodigoBarra: TCheckBox;
    GroupBox2: TGroupBox;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    optDescuentoTotal: TRadioButton;
    optNinguno: TRadioButton;
    txtDescuentoTotal: TEdit;
    optPesosTotal: TRadioButton;
    txtPesosTotal: TEdit;
    GroupBox3: TGroupBox;
    optPesos: TRadioButton;
    optPorcentaje: TRadioButton;
    txtRecargo: TEdit;
    optNada: TRadioButton;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;

    lblT: TLabel;
    Label22: TLabel;
    Label24: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    lblTotal: TLabel;
    lblImp2: TLabel;
    lblImp1: TLabel;
    lbl_total: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label21: TLabel;
    flag: TLabel;
    Flag2: TLabel;
    FlagEditaCantidad: TLabel;
    FlagEditaPrecio: TLabel;
    SG1: TStringGrid;
    SG2: TStringGrid;
    Imprimir: TButton;
    Panel1: TPanel;
    Label29: TLabel;
    Label3: TLabel;
    Label23: TLabel;
    Label25: TLabel;
    Label28: TLabel;
    Label30: TLabel;
    Tflete: TLabel;
    Label5: TLabel;
    qSS_Qguia: TADOQuery;
    qSS_Qguiadv: TWideStringField;
    qSS_Qguiaid_guia: TAutoIncField;
    qSS_Qguianguia: TIntegerField;
    qSS_Qguiaid_proveedor: TIntegerField;
    qSS_Qguiafecha: TDateField;
    qSS_Qguiarut: TIntegerField;
    qSS_Qguianombre: TWideStringField;

    procedure Inicializa;
    procedure BorraCeldas;
    procedure CargaArticulos;
    procedure CalcTotales;
    Procedure RevisaArregloEliminacion;
    procedure SG1KeyPress(Sender: TObject; var Key: Char);
    // procedure SG1AfterEdit(Sender: TObject; col, row: Integer);
    procedure btn_SalirClick(Sender: TObject);
    procedure btn_GrabarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btn_AgregaClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ImprimirClick(Sender: TObject);
    procedure SG1SetEditText(Sender: TObject; ACol, ARow: integer;
      const Value: String);
    procedure chkActivarCodigoBarraClick(Sender: TObject);
    procedure txtCodigoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnEnterClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure chkIngresarCantidadClick(Sender: TObject);
    procedure optDescuentoTotalClick(Sender: TObject);
    procedure txtDescuentoTotalKeyPress(Sender: TObject; var Key: Char);
    procedure optPesosTotalClick(Sender: TObject);
    procedure txtPesosTotalKeyPress(Sender: TObject; var Key: Char);
    procedure optNingunoClick(Sender: TObject);
    procedure txtRecargoKeyPress(Sender: TObject; var Key: Char);
    procedure optPesosClick(Sender: TObject);
    procedure optPorcentajeClick(Sender: TObject);
    procedure optNadaClick(Sender: TObject);
    procedure txtDescuentoTotalExit(Sender: TObject);
    procedure txtPesosTotalExit(Sender: TObject);
    procedure txtRecargoExit(Sender: TObject);
    Procedure RecalculaArtGenerico(Const Id_Art_Hijo: string;
      Id_Art_Padre: string);
    Function ExisteCambio(id: string): Boolean;
    Function EsNuevo(id: string): Boolean;
    Function FnCantidadAnterior(id: integer; invxcompra: string): real;
    procedure SG1DrawCell(Sender: TObject; ACol, ARow: integer; Rect: TRect;
      State: TGridDrawState);
    procedure FormCreate(Sender: TObject);
    procedure btn_eliminaClick(Sender: TObject);
    procedure SG1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SG1GetEditMask(Sender: TObject; ACol, ARow: integer;
      var Value: string);
    procedure SG1Click(Sender: TObject);
  private
    { Private declarations }
    function ValidarEdicionGuia: Boolean;
    function PPP(id_articulo: integer; enstock: real; preciounit: real;
      cant: real): real;
  public
    { Public declarations }
    NuevoConBoton: Boolean;
    articulos_salir: Boolean;
    primeraVez: Boolean;
    DETMOVART: array [0 .. 500] of ParaInsertarDetMovArt;
    STOCKBODEGA: array [0 .. 500] of ParaUpdatearStockBodega;
    A_ELIMINAR: array [0 .. 500] of NuevoEstiloEliminaLinea;

  end;

var
  frmGuias: TfrmGuias;
  pasando: Boolean;
  CostoPP, En_stock, NuevoCPP, StockRecalculado, NuevaCantidad, SaldoArt,
    STockArtAnt: real;
  impuesto_temporal: real;
  FilPinta, ColPinta: integer;
  MANDA_A_ELIMINAR: Boolean;

implementation

uses UFrmMArticulos, UFormMGuia, Main, shared, DmBD, UFrmRptGuiasD,
  FrmAlertaInvPausado;

{$R *.DFM}

var
  validomonto: Boolean;
  valido_tab:Boolean;

procedure TfrmGuias.Inicializa;
begin
  SG1.ColWidths[0] := 40;
  SG1.ColWidths[1] := 240;
  SG1.ColWidths[2] := 60;
  SG1.ColWidths[3] := 60;
  SG1.ColWidths[4] := 60;
  SG1.ColWidths[5] := 60;
  SG1.ColWidths[6] := 60;
  SG1.ColWidths[7] := 60;
  SG1.ColWidths[8] := 60;
  if USA_FLETE = True then
  begin
    SG1.ColWidths[9] := 60;
    SG1.ColWidths[10] := 60;
  end
  else
  begin
    Label23.Visible := False;
    Label25.Visible := False;
    // Label8.Left:=735;
    SG1.ColWidths[9] := -1;
    SG1.ColWidths[10] := -1;
    Label8.Left := 668;
    Label5.Left := 730;

  end;
  SG1.ColWidths[11] := 80;

  BorraCeldas;
end;

Function TfrmGuias.ExisteCambio(id: string): Boolean;
var
  i: integer;
  Precio1, Cant1, Precio2, Cant2: string;
begin
  // Recorro grilla de respaldo
  i := 0;
  While i <= SG2.RowCount - 1 do
  begin
    if Trim(id) = Trim(SG2.rows[i].strings[0]) then
    begin
      Precio1 := SG2.rows[i].strings[5];
      Cant1 := SG2.rows[i].strings[4];
      i := SG2.RowCount + 1;
    end;
    i := i + 1;
  end;

  // Recorro grilla original
  i := 0;
  While i <= SG1.RowCount - 1 do
  begin
    if Trim(id) = Trim(SG1.rows[i].strings[0]) then
    begin
      Precio2 := SG1.rows[i].strings[5];
      Cant2 := SG1.rows[i].strings[4];
      i := SG1.RowCount + 1;
    end;
    i := i + 1;
  end;

  if (Precio1 = Precio2) and (Cant1 = Cant2) then
    Result := False
  else
    Result := True;

end;

Function TfrmGuias.EsNuevo(id: string): Boolean;
Var
  i, encontre: integer;
begin
  encontre := 0;
  For i := 0 to SG2.RowCount - 1 do
    if Trim(id) = Trim(SG2.rows[i].strings[0]) then
      encontre := 1;

  if encontre = 1 then
    Result := False
  else
    Result := True;

end;

Function TfrmGuias.FnCantidadAnterior(id: integer; invxcompra: string): real;
var
  i: integer;
  CantAnt: real;
begin
  CantAnt := 0;
  For i := 0 to SG2.RowCount - 1 do
    if IntToStr(id) = Trim(SG2.rows[i].strings[0]) then
    begin
      CantAnt := StrToFloat(SG2.rows[i].strings[4]) * StrToFloat(invxcompra);
    end;

  Result := CantAnt;

end;

Procedure TfrmGuias.RecalculaArtGenerico(Const Id_Art_Hijo: string;
  Id_Art_Padre: string);
var
  s, Cant_a_Transferir, id_bodega_Tmp, squery, Costo_ArtAnt: string;
  Costo_Art, Saldo_Art, Saldo_en_bodegas, Stock_ArtAnt: string;
  PUnitCompra, En_stock, Nombre_Bodega, Id_Bodega_Compra, BodegaMerma: string;
  Id_Mov_ArtPadre: integer;
begin
  // ----
  // Creando el ID_MOV en MovArt
  FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
  s := 'insert into movart (tipo,fecha,descripcion) values (' + '29,'
  // Transformación de Articulo Generico
    + '''' + DateToStr(date) + ''',' + '''Traspaso de A.Hijo Guía#' +
    txt_NumeroGuia.Text + 'A.Padre ' + Id_Art_Padre + ''')';
  PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

  s := 'SELECT @@IDENTITY AS ultimo';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');
  Id_Mov_ArtPadre := ModuloBD.qSS.fieldbyname('ultimo').asinteger;
  // ------------------------------------------------

  // Bodega de Merma
  s := 'select id_bodega from bodega where merma=1';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando Bodega de Mermas');
  If ModuloBD.qSS.Eof then
    BodegaMerma := '0'
  else
    BodegaMerma := ModuloBD.qSS.fieldbyname('id_bodega').AsString;
  // -----------------------------------------------------

  s := 'select id_bodega, cantidad from stock_bodega where id_articulo = ' +
    Id_Art_Hijo + ' and cantidad > 0';
  PQueryADO(ModuloBD.qSS, s, 'o', 'buscando bodegas donde este el art. hijo');
  while not ModuloBD.qSS.Eof do
  begin
    Cant_a_Transferir := ModuloBD.qSS.fieldbyname('cantidad').AsString;
    id_bodega_Tmp := ModuloBD.qSS.fieldbyname('id_bodega').AsString;

    // Nombre Bodega Tmp
    s := 'select nombre from bodega where id_bodega = ' + id_bodega_Tmp;
    PQueryADO(ModuloBD.qSS3, s, 'o', 'Nombre Bodega');
    Nombre_Bodega := ModuloBD.qSS3.fieldbyname('nombre').AsString;

    // Calculos Art.Hijo
    // Costo_Articulo
    squery := 'select max(id_mov) as maximo from detmovart where id_articulo='''
      + Id_Art_Hijo + '''';
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    If Trim(ModuloBD.qSS3.fieldbyname('maximo').AsString) <> '' then
    begin
      squery := 'select CostoUnit from detmovart where id_mov=''' +
        Trim(ModuloBD.qSS3.fieldbyname('maximo').AsString) +
        ''' and id_articulo = ''' + Id_Art_Hijo + '''';
      PQueryADO(ModuloBD.qSS3, squery, 'o',
        'Edición Artículo:seleccionando max secuencia');
      if (ModuloBD.qSS3.fieldbyname('CostoUnit').asFloat <> 0) then
        Costo_Art := ModuloBD.qSS3.fieldbyname('CostoUnit').AsString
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
      Saldo_Art := ModuloBD.qSS3.fieldbyname('saldo').AsString
    else
      Saldo_Art := '0';

    // Saldo total en bodegas
    squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Hijo + ' and  id_bodega <> ' + BodegaMerma;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_en_bodegas := ModuloBD.qSS3.fieldbyname('saldo').AsString
    else
      Saldo_en_bodegas := '0';

    // variables para DetMovArt
    Stock_ArtAnt := Saldo_Art;
    Saldo_Art := FloatToStr
      ((StrToFloat(Saldo_Art) - StrToFloat(Cant_a_Transferir)));
    Costo_ArtAnt := Costo_Art;
    PUnitCompra := Costo_Art;
    En_stock := FloatToStr(StrToFloat(Saldo_en_bodegas) -
      StrToFloat(Stock_ArtAnt));

    // Inserto en DetMovArt - Art.Hijo (-)
    squery := 'insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,'
      + 'enstock,id_bodega,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,'
      + 'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino)' +
      ' values (' + IntToStr(Id_Mov_ArtPadre) + ',' + '29,'
    // Transformación de Articulo Generico
      + IntToStr(Id_Mov_ArtPadre) + ',' + Id_Art_Hijo + ',' + PUnitCompra + ','
      + Cant_a_Transferir + ',' + En_stock + ',' // enstock
      + id_bodega_Tmp + ',' + id_bodega_Tmp + ',' + id_bodega_Tmp + ',' + '-1,'
      + Saldo_Art + ',' + '0,' // DEBE
      + Cant_a_Transferir + ',' // HABER
      + Format('%12.2f', [StrToFloat(Saldo_Art) * StrToFloat(Costo_Art)]) + ','
      + Format('%12.2f', [StrToFloat(Costo_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Stock_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Costo_Art)]) +
      ',1,''TRANSF.ART.GENERICO'',''' + Nombre_Bodega + ''')';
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
    Id_Bodega_Compra := ModuloBD.qSS3.fieldbyname('id_bodega').AsString;
    // Bodega compra Art.Padre

    // Nombre Bodega Compra
    s := 'select nombre from bodega where id_bodega = ' + Id_Bodega_Compra;
    PQueryADO(ModuloBD.qSS3, s, 'o', 'Nombre Bodega');
    Nombre_Bodega := ModuloBD.qSS3.fieldbyname('nombre').AsString;

    // Costo_Articulo
    squery := 'select max(id_mov) as maximo from detmovart where id_articulo='''
      + Id_Art_Padre + '''';
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    If Trim(ModuloBD.qSS3.fieldbyname('maximo').AsString) <> '' then
    begin
      squery := 'select CostoUnit from detmovart where id_mov=''' +
        Trim(ModuloBD.qSS3.fieldbyname('maximo').AsString) +
        ''' and id_articulo = ''' + Id_Art_Padre + '''';
      PQueryADO(ModuloBD.qSS3, squery, 'o',
        'Edición Artículo:seleccionando max secuencia');
      if (ModuloBD.qSS3.fieldbyname('CostoUnit').asFloat <> 0) then
        Costo_Art := ModuloBD.qSS3.fieldbyname('CostoUnit').AsString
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
      Saldo_Art := ModuloBD.qSS3.fieldbyname('saldo').AsString
    else
      Saldo_Art := '0';

    // Saldo total en bodegas
    squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Padre + ' and  id_bodega <> ' + BodegaMerma;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_en_bodegas := ModuloBD.qSS3.fieldbyname('saldo').AsString
    else
      Saldo_en_bodegas := '0';

    // variables para DetMovArt
    Stock_ArtAnt := Saldo_Art;
    Saldo_Art := FloatToStr
      ((StrToFloat(Saldo_Art) + StrToFloat(Cant_a_Transferir)));
    Costo_ArtAnt := Costo_Art;
    PUnitCompra := Costo_Art;
    En_stock := FloatToStr(StrToFloat(Saldo_en_bodegas) +
      StrToFloat(Cant_a_Transferir));

    // Inserto en DetMovArt - Art.Padre (+)
    squery := 'insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,'
      + 'enstock,id_bodega,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,'
      + 'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino)' +
      ' values (' + IntToStr(Id_Mov_ArtPadre) + ',' + '29,'
    // Transformación de Articulo Generico
      + IntToStr(Id_Mov_ArtPadre) + ',' + Id_Art_Padre + ',' + PUnitCompra + ','
      + Cant_a_Transferir + ',' + En_stock + ',' // enstock
      + Id_Bodega_Compra + ',' + Id_Bodega_Compra + ',' + Id_Bodega_Compra + ','
      + '1,' + Saldo_Art + ',' + Cant_a_Transferir + ',' // DEBE
      + '0,' // HABER
      + Format('%12.2f', [StrToFloat(Saldo_Art) * StrToFloat(Costo_Art)]) + ','
      + Format('%12.2f', [StrToFloat(Costo_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Stock_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Costo_Art)]) +
      ',1,''TRANSF.ART.GENERICO'',''' + Nombre_Bodega + ''')';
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

procedure TfrmGuias.BorraCeldas;
var
  i: integer;
begin
  For i := 0 to SG1.RowCount - 1 do
    SG1.rows[i].clear;

  SG1.RowCount := 0;

  // ----------------- SG2 grilla temporal ----

  For i := 0 to SG2.RowCount - 1 do
    SG2.rows[i].clear;

  SG2.RowCount := 0;

end;

// ********************************************************************************************//
Procedure TfrmGuias.RevisaArregloEliminacion;
var
  i, j: integer;
begin
  if flag.Caption <> '-1' then
    For i := 0 to SG1.RowCount - 1 do
      For j := 0 to StrToInt(flag.Caption) - 1 do
        if Trim(SG1.rows[i].strings[0]) = IntToStr(A_ELIMINAR[j].id_articulo)
        then
        begin
          A_ELIMINAR[j].id_articulo := 0;
          A_ELIMINAR[j].id_mov := 0;
        end;

  For i := 0 to StrToInt(flag.Caption) - 1 do
    For j := i + 1 to StrToInt(flag.Caption) - 1 do
      if A_ELIMINAR[i].id_articulo = A_ELIMINAR[j].id_articulo then
      begin
        A_ELIMINAR[j].id_articulo := 0;
        A_ELIMINAR[j].id_mov := 0;
      end;
end;

// ********************************************************************************************//
procedure TfrmGuias.CalcTotales;
var
  j, i: integer;
  total: real;
  suma, resu: real;
  porcentaje: string;
  ila, Iva, cantidad, precio, FleteU, sumaimp1, sumaimp2, impuesto, SubTotal,
    recargo, impuesto2, cant, punit, desc, fleteT: real;
  Desc_total, recargo_total, total_neto, total_iva, total_ila, Ttotal, totflete,
    fleteg, descg, pdescg: real;
  sql, s: string;

begin
  { Iva := 0.0;
    ila := 0.0;
    SubTotal := 0.0;
    j := 0;

    for j := 0 to SG1.RowCount - 1 do
    begin
    if (SG1.Cells[0, j] <> '') and (SG1.Cells[4, j] <> '') and
    (SG1.Cells[5, j] <> '') then
    begin

    // BY HSB
    if SG1.Cells[6, J] = '' then
    SG1.Cells[6, J] := '0.00';
    if SG1.Cells[7, J] = '' then
    SG1.Cells[7, J] := '0.00';
    if SG1.Cells[8, J] = '' then
    SG1.Cells[8, J] := '0.00';

    s := 'Select impuesto1,impuesto2,flete from articulo where id_articulo=' +
    SG1.Cells[0, j];
    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.sql.clear;
    ModuloBD.qSS_Q1.sql.Add(s);
    ModuloBD.qSS_Q1.Open;

    if SG1.Cells[6, j] = '' then
    SG1.Cells[7, j] := '0'
    Else
    SG1.Cells[7, j] := Format('%12.2f',
    [((StrToFloat(SG1.Cells[4, j]) * StrToFloat(SG1.Cells[5, j])) / 100) *
    StrToFloat(SG1.Cells[6, j])]);

    if SG1.Cells[7, j] = '' then
    desc := 0.00
    Else
    desc := StrToFloat(SG1.Cells[7, j]);

    suma := 0.00;

    // BY HSB calculo desc en $
    if (Trim(txtPesosTotal.Text) <> '') and (optPesosTotal.Checked) then
    begin
    for i := 0 to SG1.RowCount - 1 do
    begin
    if (SG1.Cells[4, i] <> '') and (SG1.Cells[0, i] <> '') then
    begin
    cantidad := StrToFloat(SG1.Cells[4, i]);

    if Trim(SG1.Cells[5, i]) = '' then
    precio := 0.00
    Else
    precio := StrToFloat(SG1.Cells[5, i]);

    suma := suma + (cantidad * precio);
    end;
    end; // Fin FOR

    Desc_total := StrToFloat(txtPesosTotal.Text) / suma;
    for i := 0 to SG1.RowCount - 1 do
    if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') then
    SG1.Cells[7, i] :=
    Format('%12.2f',
    [(StrToFloat(SG1.Cells[4, i]) * StrToFloat(SG1.Cells[5, i])) *
    (Desc_total)]);

    if SG1.Cells[7, j] <> '' then
    desc := StrToFloat(SG1.Cells[7, j])
    Else
    desc := 0.00;
    end; // FIN if
    /// /////////////////////////////////////////////////////////////////////////////////

    // BY HSB calculo desc por %
    if (Trim(txtDescuentoTotal.Text) <> '') and (optDescuentoTotal.Checked)
    then
    begin
    for i := 0 to SG1.RowCount - 1 do
    begin
    SG1.Cells[6, i] := Format('%12.2f',
    [StrToFloat(txtDescuentoTotal.Text)]);

    Desc_total := StrToFloat(txtDescuentoTotal.Text) / 100;
    // for i := 0 to SG1.RowCount - 1 do
    if (SG1.Cells[2, i] <> '') and (SG1.Cells[3, i] <> '') then
    SG1.Cells[7, i] :=
    Format('%12.2f',
    [(StrToFloat(SG1.Cells[4, i]) * StrToFloat(SG1.Cells[5, i])) *
    (Desc_total)]);


    END;

    if SG1.Cells[7, j] <> '' then
    desc := StrToFloat(SG1.Cells[7, j])
    Else
    desc := 0.00;
    end; // Fin IF

    /// ///////////////////////////////////////////////////////////////////////////////////

    if (Trim(txtRecargo.Text) <> '') and (optPesos.Checked) then
    begin
    for i := 0 to SG1.RowCount - 1 do
    begin
    if (SG1.Cells[4, i] <> '') and (SG1.Cells[0, i] <> '') then
    begin
    cantidad := StrToFloat(SG1.Cells[4, i]);

    if Trim(SG1.Cells[5, i]) = '' then
    precio := 0.00
    Else
    precio := StrToFloat(SG1.Cells[5, i]);

    suma := suma + (cantidad * precio);
    end;
    end; // Fin FOR

    recargo_total := StrToFloat(txtRecargo.Text) / suma;
    for i := 0 to SG1.RowCount - 1 do
    if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') then
    SG1.Cells[8, i] :=
    Format('%12.2f',
    [(StrToFloat(SG1.Cells[4, i]) * StrToFloat(SG1.Cells[5, i])) *
    (recargo_total)]);
    end; // FIN if

    if (Trim(txtRecargo.Text) <> '') and (optPorcentaje.Checked) then
    begin
    recargo_total := StrToFloat(txtRecargo.Text) / 100;
    for i := 0 to SG1.RowCount - 1 do
    if (SG1.Cells[2, i] <> '') and (SG1.Cells[3, i] <> '') then
    SG1.Cells[8, i] :=
    Format('%12.2f',
    [(StrToFloat(SG1.Cells[4, i]) * StrToFloat(SG1.Cells[5, i])) *
    (recargo_total)]);
    end; // Fin IF

    if SG1.Cells[8, j] <> '' then
    recargo := StrToFloat(SG1.Cells[8, j])
    Else
    recargo := 0.00;

    impuesto := ModuloBD.qSS_Q1.fieldbyname('impuesto1').asFloat / 100;
    impuesto2 := ModuloBD.qSS_Q1.fieldbyname('impuesto2').asFloat / 100;

    if Trim(SG1.Cells[5, j]) = '' then
    SG1.Cells[5, j] := '0.0';

    if Trim(SG1.Cells[10, j]) = '' then
    SG1.Cells[10, j] := '0.0';

    /// CANTIDAD * PRECIO MENOS DESCUENTO
    SubTotal := (StrToFloat(SG1.Cells[4, j]) * StrToFloat(SG1.Cells[5,
    j])) - desc;
    Iva := (SubTotal + recargo + StrToFloat(SG1.Cells[10, j])) * impuesto;
    ila := (SubTotal) * impuesto2;
    /// TOTAl (PRECIO+DESCUENTO) + RECARGO

    // BY HSB
    SG1.Cells[11, j] := Format('%12.2f', [(SubTotal + recargo)]);

    // SG1.Cells[11, j] := Format('%12.2f',
    // [(SubTotal + StrToFloat(SG1.Cells[10, j]))]);

    total_neto := total_neto + SubTotal + recargo;
    total_iva := total_iva + Iva;
    total_ila := total_ila + ila;
    totflete := totflete + StrToFloat(SG1.Cells[10, j]);
    Ttotal := total_neto + total_iva + total_ila + totflete;

    end;
    end;
    lblT.Caption := Format('%12.2f', [total_neto]);
    lbl_total.Caption := Format('%12.2m', [total_neto]);
    Tflete.Caption := Format('%12.2m', [totflete]);
    lblImp1.Caption := Format('%12.2m', [total_iva]);
    lblImp2.Caption := Format('%12.2m', [total_ila]);
    lblTotal.Caption := Format('%12.2m',
    [total_neto + total_iva + total_ila + totflete]);
  }

  Iva := 0.0;
  ila := 0.0;
  SubTotal := 0.0;
  j := 0;

  for j := 0 to SG1.RowCount - 1 do
  begin
    if (SG1.Cells[0, j] <> '') and (SG1.Cells[4, j] <> '') and
      (SG1.Cells[5, j] <> '') then
    begin

      s := 'Select impuesto1,impuesto2,flete from articulo where id_articulo=' +
        SG1.Cells[0, j];
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.sql.clear;
      ModuloBD.qSS_Q1.sql.Add(s);
      ModuloBD.qSS_Q1.Open;

      if SG1.Cells[6, j] = '' then
        SG1.Cells[7, j] := '0'
      Else
        SG1.Cells[7, j] := Format('%12.2f',
          [((StrToFloat(SG1.Cells[4, j]) * StrToFloat(SG1.Cells[5, j])) / 100) *
          StrToFloat(SG1.Cells[6, j])]);

      if SG1.Cells[7, j] = '' then
        desc := 0.00
      Else
        desc := StrToFloat(SG1.Cells[7, j]);

      suma := 0.00;
      if (Trim(txtRecargo.Text) <> '') and (optPesos.Checked) then
      begin
        for i := 0 to SG1.RowCount - 1 do
        begin
          if (SG1.Cells[4, i] <> '') and (SG1.Cells[0, i] <> '') then
          begin
            cantidad := StrToFloat(SG1.Cells[4, i]);

            if Trim(SG1.Cells[5, i]) = '' then
              precio := 0.00
            Else
              precio := StrToFloat(SG1.Cells[5, i]);

            suma := suma + (cantidad * precio);
          end;
        end; // Fin FOR

        recargo_total := StrToFloat(txtRecargo.Text) / suma;
        for i := 0 to SG1.RowCount - 1 do
          if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') then
            SG1.Cells[8, i] :=
              Format('%12.2f',
              [(StrToFloat(SG1.Cells[4, i]) * StrToFloat(SG1.Cells[5, i])) *
              (recargo_total)]);
      end; // FIN if

      if (Trim(txtRecargo.Text) <> '') and (optPorcentaje.Checked) then
      begin
        recargo_total := StrToFloat(txtRecargo.Text) / 100;
        for i := 0 to SG1.RowCount - 1 do
          if (SG1.Cells[2, i] <> '') and (SG1.Cells[3, i] <> '') then
            SG1.Cells[8, i] :=
              Format('%12.2f',
              [(StrToFloat(SG1.Cells[4, i]) * StrToFloat(SG1.Cells[5, i])) *
              (recargo_total)]);
      end; // Fin IF

      if SG1.Cells[8, j] <> '' then
        recargo := StrToFloat(SG1.Cells[8, j])
      Else
        recargo := 0.00;

      impuesto := ModuloBD.qSS_Q1.fieldbyname('impuesto1').asFloat / 100;
      impuesto2 := ModuloBD.qSS_Q1.fieldbyname('impuesto2').asFloat / 100;

      if Trim(SG1.Cells[5, j]) = '' then
        SG1.Cells[5, j] := '0.0';

      if Trim(SG1.Cells[10, j]) = '' then
        SG1.Cells[10, j] := '0.0';

      /// CANTIDAD * PRECIO MENOS DESCUENTO
      SubTotal := (StrToFloat(SG1.Cells[4, j]) * StrToFloat(SG1.Cells[5,
        j])) - desc;
      Iva := (SubTotal + recargo + StrToFloat(SG1.Cells[10, j])) * impuesto;
      ila := (SubTotal) * impuesto2;
      /// TOTAl (PRECIO+DESCUENTO) + RECARGO
      {
        Comentado, porque no mostraba bien el calculo
        09/11/2020
        by A.N.
      }
      // SG1.Cells[11,J]:=Format('%12.2f',[(SubTotal+StrToFloat(SG1.Cells[10,J]))]);

      total_neto := total_neto + SubTotal + recargo;
      total_iva := total_iva + Iva;
      total_ila := total_ila + ila;
      totflete := totflete + StrToFloat(SG1.Cells[10, j]);
      Ttotal := total_neto + total_iva + total_ila + totflete;

    end;
  end;
  lblT.Caption := Format('%12.2f', [total_neto]);
  lbl_total.Caption := Format('%12.2m', [total_neto]);
  Tflete.Caption := Format('%12.2m', [totflete]);
  lblImp1.Caption := Format('%12.2m', [total_iva]);
  lblImp2.Caption := Format('%12.2m', [total_ila]);
  lblTotal.Caption := Format('%12.2m',
    [total_neto + total_iva + total_ila + totflete]);

end;

// ******************************************************************************//
procedure TfrmGuias.SG1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
Var
  s: String;
  CuentaArticulos,i:integer;
  IdArtIngresado:string;
begin
//  If (SG1.Col = 0) and (Key in [VK_TAB]) and (SG1.Cells[1, SG1.row] = '') then
//  begin
//    ModuloBD.qSS_Q1.sql.clear;
//    FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
//    s := ' SELECT' +
//      ' articulo.flete,articulo.id_articulo,articulo.nombre,articulo.precio,articulo.ultprecio,articulo.dias_vencimiento,  unidad . ABREV '
//      + ' FROM  articulo ' +
//      ' Inner Join  conversion_unid  ON  articulo . ID_ARTICULO  =  conversion_unid . ID_ARTICULO '
//      + ' Inner Join  unidad  ON  conversion_unid . ID_UNID_COMPRA  =  unidad . ID_UNIDAD '
//      + ' WHERE' + '  articulo . ID_ARTICULO  =  ''' + SG1.Cells[0, SG1.row] +
//      ''' and  articulo . activo =1 ';
//
//    ModuloBD.qSS_Q1.sql.Add(s);
//    ModuloBD.qSS_Q1.Open;
//
//    If not ModuloBD.qSS_Q1.Eof then
//    begin
//      SG1.Cells[0, SG1.row] := ModuloBD.qSS_Q1.fieldbyname
//        ('id_articulo').AsString;
//      SG1.Cells[1, SG1.row] := ModuloBD.qSS_Q1.fieldbyname('nombre').AsString +
//        ' [' + ModuloBD.qSS_Q1.fieldbyname('abrev').AsString + ']';
//      SG1.Cells[2, SG1.row] := '0.00';
//      SG1.Cells[3, SG1.row] := '0.00';
//      SG1.Cells[4, SG1.row] := '1';
//
//      if USA_FLETE = False then
//        SG1.Cells[9, SG1.row] := '0.00'
//      else
//        SG1.Cells[9, SG1.row] := ModuloBD.qSS_Q1.fieldbyname('flete').AsString;
//
//      if SG1.Cells[12, SG1.row] = '' then
//        SG1.Cells[12, SG1.row] :=
//          DateToStr(date() + ModuloBD.qSS_Q1.fieldbyname('Dias_vencimiento')
//          .asinteger);
//
//      SG1.Cells[10, SG1.row] := FloatToStr(ModuloBD.qSS_Q1.fieldbyname('flete')
//        .asinteger * StrToFloat(SG1.Cells[4, SG1.row]));
//      SG1.Cells[5, SG1.row] := ModuloBD.qSS_Q1.fieldbyname('ultprecio')
//        .AsString;
//    end;
//  end;
//
//  If (SG1.Col = 1) and (Key in [VK_TAB]) and (SG1.Cells[0, SG1.row] = '') then
//  begin
//    ModuloBD.qSS_Q1.sql.clear;
//    ModuloBD.qSS_Q1.sql.Add
//      ('SELECT id_articulo,nombre,precio,ultprecio,flete,dias_vencimiento FROM articulo WHERE nombre='''
//      + SG1.Cells[1, SG1.row] + '''');
//    ModuloBD.qSS_Q1.Open;
//
//    If ModuloBD.qSS_Q1.RecordCount = 1 then
//    begin
//      FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
//      SG1.Cells[0, SG1.row] := ModuloBD.qSS_Q1.fieldbyname
//        ('id_articulo').AsString;
//      SG1.Cells[1, SG1.row] := ModuloBD.qSS_Q1.fieldbyname('nombre').AsString;
//      SG1.Cells[12, SG1.row] :=
//        DateToStr(date() + ModuloBD.qSS_Q1.fieldbyname('dias_vencimiento')
//        .asinteger);
//      SG1.Cells[2, SG1.row] := '0.00';
//      SG1.Cells[3, SG1.row] := '0.00';
//      SG1.Cells[4, SG1.row] := '1';
//
//      if USA_FLETE = False then
//        SG1.Cells[9, SG1.row] := '0.00'
//      else
//        SG1.Cells[9, SG1.row] := ModuloBD.qSS_Q1.fieldbyname('flete').AsString;
//
//      SG1.Cells[10, SG1.row] := FloatToStr(ModuloBD.qSS_Q1.fieldbyname('flete')
//        .asinteger * StrToFloat(SG1.Cells[4, SG1.row]));
//      SG1.Cells[5, SG1.row] := ModuloBD.qSS_Q1.fieldbyname('ultprecio')
//        .AsString;
//      SG1.Col := 4;
//    end
//    else
//    begin
//      Application.CreateForm(TFrmMArticulos, FrmMArticulos);
//      { Inhabilitando botones del MENU }
//
//      if CREACION_ARTICULOS_DOC = False then
//      begin
//        FrmMArticulos.Nuevo.Enabled := False;
//        FrmMArticulos.Editar.Enabled := False;
//        FrmMArticulos.Borrar.Enabled := False;
//        FrmMArticulos.Nuevo1.Enabled := False;
//        FrmMArticulos.Editar1.Enabled := False;
//        FrmMArticulos.Borrar1.Enabled := False;
//      end
//      else if CREACION_ARTICULOS_DOC = True then
//      begin
//        FrmMArticulos.Nuevo.Enabled := True;
//        FrmMArticulos.Editar.Enabled := False;
//        FrmMArticulos.Borrar.Enabled := False;
//        FrmMArticulos.Nuevo1.Enabled := True;
//        FrmMArticulos.Editar1.Enabled := False;
//        FrmMArticulos.Borrar1.Enabled := False;
//      end;
//      { ------------------------------------ }
//      FrmMArticulos.EPatron.Text := SG1.Cells[1, SG1.row];
//      FrmMArticulos.ShowModal;
//    end;
//  end;
//  // VALIDO FECHA DE VENCIMEINTO
//  if (Key in [VK_TAB]) and ((SG1.Col = 13)) then
//  Begin
//
//    if (SG1.rows[SG1.row].strings[0] <> '') and
//      (SG1.rows[SG1.row].strings[0] <> '') then
//    begin
//      try
//        strtodate(SG1.rows[SG1.row].strings[13]);
//      Except
//        Begin
//          s := 'select DIAS_VENCIMIENTO from articulo where id_articulo=' +
//            SG1.rows[SG1.row].strings[0];
//          ModuloBD.qSS_Q1.Close;
//          ModuloBD.qSS_Q1.sql.clear;
//          ModuloBD.qSS_Q1.sql.Add(s);
//          ModuloBD.qSS_Q1.Open;
//          SG1.rows[SG1.row].strings[13] :=
//            DateToStr(date() + ModuloBD.qSS_Q1.fieldbyname('DIAS_VENCIMIENTO')
//            .asinteger);
//        End;
//      end;
//    end;
//  end;

if (Key in [VK_TAB]) then
   valido_tab:=True
  else
    valido_tab:=False;

  If (SG1.Col=0) and (Key in [VK_TAB]) and (SG1.Cells[1,SG1.row]='') then begin
    ModuloBD.qSS_Q1.sql.clear;
   FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
    s := ' SELECT' +
     ' articulo.flete,articulo.id_articulo,articulo.nombre,articulo.precio,articulo.ultprecio,articulo.dias_vencimiento,  unidad . ABREV '
     + ' FROM  articulo ' +
      ' Inner Join  conversion_unid  ON  articulo . ID_ARTICULO  =  conversion_unid . ID_ARTICULO '
      + ' Inner Join  unidad  ON  conversion_unid . ID_UNID_COMPRA  =  unidad . ID_UNIDAD '
      + ' WHERE' + '  articulo . ID_ARTICULO  =  ''' + SG1.Cells[0, SG1.row] +
      ''' and  articulo . activo =1 ';

    ModuloBD.qSS_Q1.SQL.add(s);
    ModuloBD.qSS_Q1.open;

    If not ModuloBD.qSS_Q1.Eof then begin
      IdArtIngresado:=ModuloBD.qSS_Q1.FieldByName('id_articulo').asstring;
      SG1.Cells[0,SG1.row]:=ModuloBD.qSS_Q1.FieldByName('id_articulo').asstring;
      SG1.Cells[1,SG1.row]:=ModuloBD.qSS_Q1.FieldByName('nombre').asstring + ' ['+ModuloBD.qSS_Q1.FieldByName('abrev').asstring+']';
      SG1.Cells[2,SG1.row]:='0.00';
      SG1.Cells[3,SG1.row]:='0.00';
      {
        Aqui le asigna un 1... eso esta malo
        05/11/2020
        by A.N.
      }
      if SG1.Cells[4,SG1.row] = '' then
        SG1.Cells[4,SG1.row]:='1';


     if USA_FLETE=False then
      SG1.Cells[9,SG1.row]:='0.00'
     else
      SG1.Cells[9,SG1.row]:=ModuloBD.qSS_Q1.FieldByName('flete').asstring;

     if SG1.Cells[12,SG1.row]='' then
      SG1.Cells[12,SG1.row]:=DateToStr(Date()+ModuloBD.qSS_Q1.FieldByName('Dias_vencimiento').AsInteger);

      SG1.Cells[10,SG1.row]:=FloatToStr(ModuloBD.qSS_Q1.FieldByName('flete').AsInteger*StrTofloat(SG1.Cells[4,SG1.Row]));
      SG1.Cells[5,SG1.row]:=Format('%12.2f',[ModuloBD.qSS_Q1.FieldByName('ultprecio').AsFloat]);

      {
        Para colocar el foco, en la columna de cantidades
        11/11/2020
        by A.N.
      }
      SG1.Col:=3;
    end;
    {
         Aqui validar, que el articulo no haya sido ingresado
         12/11/2020
         by A.N.
    }
    CuentaArticulos:=0;
    for i:=0 to SG1.RowCount-1 do
       if SG1.Cells[0,i]=IdArtIngresado then
         CuentaArticulos:=CuentaArticulos+1;

    if CuentaArticulos>1 then begin
          ShowMessage('El artículo recien ingresado, ya existe en la lista!');
          SG1.Cells[0,SG1.RowCount-1]:='';
          SG1.Cells[1,SG1.RowCount-1]:='';
          SG1.Cells[2,SG1.RowCount-1]:='';
          SG1.Cells[3,SG1.RowCount-1]:='';
          SG1.Cells[4,SG1.RowCount-1]:='';
          SG1.Cells[5,SG1.RowCount-1]:='';
          SG1.Cells[6,SG1.RowCount-1]:='';
          SG1.Cells[7,SG1.RowCount-1]:='';
          SG1.Cells[8,SG1.RowCount-1]:='';
          SG1.Cells[9,SG1.RowCount-1]:='';
          SG1.Cells[10,SG1.RowCount-1]:='';
          SG1.Cells[11,SG1.RowCount-1]:='';
          SG1.Cells[12,SG1.RowCount-1]:='';
          Exit;
    end;
    CalcTotales; {SOLO PARA PROBAR}
   end;

If (SG1.Col=1) and (Key in [VK_TAB]) and (SG1.Cells[0,SG1.row]='')  then begin
    ModuloBD.qSS_Q1.sql.clear;
   ModuloBD.qSS_Q1.sql.Add
      ('SELECT id_articulo,nombre,precio,ultprecio,flete,dias_vencimiento FROM articulo WHERE nombre='''
      + SG1.Cells[1, SG1.row] + '''');

    ModuloBD.qSS_Q1.open;

    If ModuloBD.qSS_Q1.RecordCount=1 then begin
      FormatSettings.ShortDateFormat:='DD-MM-YYYY';
      IdArtIngresado:=ModuloBD.qSS_Q1.FieldByName('id_articulo').asstring;
      SG1.Cells[0,SG1.row]:=ModuloBD.qSS_Q1.FieldByName('id_articulo').asstring;
      SG1.Cells[1,SG1.row]:=ModuloBD.qSS_Q1.FieldByName('nombre').asstring;
      SG1.Cells[12,SG1.row]:=DateToStr(Date()+ModuloBD.qSS_Q1.FieldByName('dias_vencimiento').AsInteger);
      SG1.Cells[2,SG1.row]:='0.00';
      SG1.Cells[3,SG1.row]:='0.00';
      {
        Aqui le asigna un 1... eso esta malo
        05/11/2020
        by A.N.
      }
      if SG1.Cells[4,SG1.row] = '' then
        SG1.Cells[4,SG1.row]:='1';

     if USA_FLETE=False then
      SG1.Cells[9,SG1.row]:='0.00'
     else
      SG1.Cells[9,SG1.row]:=ModuloBD.qSS_Q1.FieldByName('flete').asstring;

      SG1.Cells[10,SG1.row]:=FloatToStr(ModuloBD.qSS_Q1.FieldByName('flete').AsInteger*StrTofloat(SG1.Cells[4,SG1.Row]));
      SG1.Cells[5,SG1.row]:=Format('%12.2f',[ModuloBD.qSS_Q1.FieldByName('ultprecio').AsFloat]);


      SG1.Col:=3;

      CuentaArticulos:=0;
      for i:=0 to SG1.RowCount-1 do
         if SG1.Cells[0,i]=IdArtIngresado then
           CuentaArticulos:=CuentaArticulos+1;

      if CuentaArticulos>1 then begin
          ShowMessage('El artículo recien ingresado, ya existe en la lista!');
          SG1.Cells[0,SG1.RowCount-1]:='';
          SG1.Cells[1,SG1.RowCount-1]:='';
          SG1.Cells[2,SG1.RowCount-1]:='';
          SG1.Cells[3,SG1.RowCount-1]:='';
          SG1.Cells[4,SG1.RowCount-1]:='';
          SG1.Cells[5,SG1.RowCount-1]:='';
          SG1.Cells[6,SG1.RowCount-1]:='';
          SG1.Cells[7,SG1.RowCount-1]:='';
          SG1.Cells[8,SG1.RowCount-1]:='';
          SG1.Cells[9,SG1.RowCount-1]:='';
          SG1.Cells[10,SG1.RowCount-1]:='';
          SG1.Cells[11,SG1.RowCount-1]:='';
          SG1.Cells[12,SG1.RowCount-1]:='';
          Exit;
      end;
      CalcTotales; {SOLO PARA PROBAR}

    end
    else begin
           if SG1.cells[1,SG1.Row] <> '' then begin
              Application.CreateForm(TFrmMArticulos, FrmMArticulos);
              {Inhabilitando botones del MENU  }
              if CREACION_ARTICULOS_DOC=False then begin
                  FrmMArticulos.Nuevo.Enabled:=False;
                  FrmMArticulos.Editar.Enabled:=False;
                  FrmMArticulos.Borrar.Enabled:=False;
                  FrmMArticulos.Nuevo1.Enabled:=False;
                  FrmMArticulos.Editar1.Enabled:=False;
                  FrmMArticulos.Borrar1.Enabled:=False;
              end
              else
                 if CREACION_ARTICULOS_DOC=true then begin
                      FrmMArticulos.Nuevo.Enabled:=True;
                      FrmMArticulos.Editar.Enabled:=False;
                      FrmMArticulos.Borrar.Enabled:=False;
                      FrmMArticulos.Nuevo1.Enabled:=True;
                      FrmMArticulos.Editar1.Enabled:=False;
                      FrmMArticulos.Borrar1.Enabled:=False;
                 end;
                 {------------------------------------}
                 FrmMArticulos.EPatron.Text:=sg1.Cells[1,SG1.row];
                 FrmMArticulos.ShowModal;
           end;
    end;
end;
//VALIDO FECHA DE VENCIMEINTO
 if (Key in [VK_TAB]) and ((SG1.col=13)) then
Begin

if (SG1.rows[SG1.Row].strings[0]<>'') and (SG1.rows[SG1.Row].strings[0]<>'') then
begin
  try
    strtodate(SG1.rows[SG1.Row].strings[13]);
   Except
    Begin
     s:='select DIAS_VENCIMIENTO from articulo where id_articulo='+SG1.rows[SG1.Row].strings[0];
        ModuloBD.qSS_Q1.Close;
        ModuloBD.qSS_Q1.sql.clear;
        ModuloBD.qSS_Q1.SQL.Add(s);
        ModuloBD.qSS_Q1.Open;
        SG1.rows[SG1.Row].strings[13]:= DateToStr(Date()+ModuloBD.qSS_Q1.FieldByName('DIAS_VENCIMIENTO').AsInteger);
    End;
  end;
end;
end;

end;

procedure TfrmGuias.SG1KeyPress(Sender: TObject; var Key: Char);
var
  i, Code: integer;
  porcentaje: string;
  recargo: real;
  suma: real;
  conver: real;
  divi: real;
  sql: string;
  Imp1, Imp2: real;
  sumaimp1, sumaimp2, cant, punit, desc, fleteT: real;
  Cont, j, FilaActual: integer;
begin
//  If Key = chr(13) then
//    Key := chr(0);
//
//  If SG1.Col = 0 then
//  begin
//    If not(Key in ['0' .. '9', chr(8)]) then
//      Key := chr(0);
//  end
//  else if SG1.Col = 4 then
//  begin
//    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
//      Key := chr(0);
//  end
//  else if SG1.Col = 5 then
//  begin
//    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
//      Key := chr(0);
//  end
//  else if SG1.Col = 6 then
//  begin
//    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
//      Key := chr(0);
//  end
//  else if SG1.Col = 7 then
//  begin
//    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
//      Key := chr(0);
//  end
//  else if SG1.Col = 8 then
//  begin
//    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
//      Key := chr(0);
//  end
//  else if SG1.Col = 12 then
//  begin
//    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
//      Key := chr(0);
//  end;
//
//  // **********************NO DEBE INGRESAR CANTIDADES 0 (CERO)
//  if SG1.Cells[0, SG1.row] <> '' then
//  begin // LINEA AGREGADA BY ALEX (28-02-2007). VALIDACION PARA EVITAR MENSAJE "SOLO NUMEROS MAYORES QUE CERO"
//    // Validación en FILA, en caso que ingrese un artículo ya ingresado
//    // validación más fina que al hecer click en el boton "Grabar"... by Alex
//    Cont := 0;
//    FilaActual := SG1.row;
//    For j := 0 to SG1.RowCount - 1 do
//      if Trim(SG1.rows[FilaActual].strings[0]) = Trim(SG1.rows[j].strings[0])
//      then
//        Cont := Cont + 1;
//
//    if Cont > 1 then
//    begin
//      ShowMessage('Este Artículo, ya fue ingresado en el' + chr(13) +
//        'detalle de la Guía. Favor Corriga el problema' + chr(13) +
//        'eliminando la FILA resaltada.!!');
//      btn_elimina.SetFocus;
//
//      FilPinta := SG1.row; // Fila a pinta en ROJO x Error
//      ColPinta := 0;
//      SG1.Repaint;
//      SG1.Col := 0;
//      MANDA_A_ELIMINAR := True;
//      Exit;
//    end;
//    // Fin....
//
//    if (SG1.Col = 5) and ((SG1.Cells[4, SG1.row] = '0') or
//      (SG1.Cells[4, SG1.row] = '0.00') or (SG1.Cells[4, SG1.row] = '')) then
//    begin
//      ShowMessage('Ingrese sólo números mayores a Cero');
//      SG1.Cells[4, SG1.row] := '';
//      SG1.Col := 4;
//      Exit;
//    end;
//
//    if (SG1.Col = 6) and ((SG1.Cells[5, SG1.row] = '0') or
//      (SG1.Cells[5, SG1.row] = '0.00') or (SG1.Cells[5, SG1.row] = '')) then
//    begin
//      ShowMessage('Ingrese sólo números mayores a Cero');
//      SG1.Cells[5, SG1.row] := '';
//      SG1.Col := 5;
//      Exit;
//    end;
//
//    // ********************** DESCUENTOS
//    if (SG1.Col = 7) then
//    begin
//      // HAY DESCUENTO % TOTAL
//      if txtDescuentoTotal.Text <> '' then
//      begin
//        SG1.Cells[6, SG1.row] := Trim(txtDescuentoTotal.Text);
//        suma := 0;
//        for i := 0 to SG1.RowCount - 1 do
//          if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') then
//          begin
//            suma := suma + (StrToFloat(SG1.Cells[4, i]) *
//              StrToFloat(SG1.Cells[5, i])); // suma cantidad por precio
//            SG1.Cells[7, i] :=
//              Format('%12.2f',
//              [StrToFloat(SG1.Cells[4, i]) * StrToFloat(SG1.Cells[5, i]) *
//              (StrToFloat(txtDescuentoTotal.Text) / 100)]);
//          end;
//      end;
//      // HAY DESCUENTO $ TOTAL
//      if txtPesosTotal.Text <> '' then
//      begin
//        suma := 0;
//        for i := 0 to SG1.RowCount - 1 do // suma total
//          if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') then
//            suma := suma + (StrToFloat(SG1.Cells[4, i]) *
//              StrToFloat(SG1.Cells[5, i])); // suma total cantidad por precio
//
//        if (suma <> 0) then
//          divi := (StrToFloat(txtPesosTotal.Text) * 100) / suma; // porcentaje
//
//        for i := 0 to SG1.RowCount - 1 do // colocar % y $ por item
//          if SG1.Cells[0, i] <> '' then
//          begin
//            SG1.Cells[6, i] := Format('%12.2f', [divi]); // %
//            if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') and
//              (SG1.Cells[6, i] <> '') then
//              SG1.Cells[7, i] :=
//                Format('%12.2f',
//                [(StrToFloat(SG1.Cells[4, i]) * StrToFloat(SG1.Cells[5, i])) *
//                (divi / 100)]); // $
//          end;
//      end;
//
//      // NO HAY DESCUENTO O HAY DESCUENTO INDIVIDUAL
//      if (txtDescuentoTotal.Text = '') and (txtPesosTotal.Text = '') and
//        (Key = '') then
//      begin
//        if primeraVez = False then
//        begin // YA SE LEYO LA GUIA UNA VEZ
//          if SG1.Cells[6, SG1.row] = '' then
//            SG1.Cells[6, SG1.row] := '0.00'
//          else if (SG1.Cells[4, SG1.row] <> '') and (SG1.Cells[5, SG1.row] <> '')
//          then
//            SG1.Cells[7, SG1.row] :=
//              Format('%12.2f',
//              [(StrToFloat(SG1.Cells[4, SG1.row]) * StrToFloat(SG1.Cells[5,
//              SG1.row])) * StrToFloat(SG1.Cells[6, SG1.row]) / 100]); // $
//
//          if SG1.Cells[7, SG1.row] = '' then
//            SG1.Cells[7, SG1.row] := '0.00'
//          else if (SG1.Cells[4, SG1.row] <> '') and
//            (SG1.Cells[5, SG1.row] <> '') and
//            (Trim(SG1.Cells[4, SG1.row]) <> '0.00') and
//            (Trim(SG1.Cells[5, SG1.row]) <> '0.00') then
//            SG1.Cells[6, SG1.row] :=
//              Format('%12.2f', [(StrToFloat(SG1.Cells[7, SG1.row]) * 100) /
//              (StrToFloat(SG1.Cells[4, SG1.row]) * StrToFloat(SG1.Cells[5,
//              SG1.row]))]); // %
//        end;
//
//        if primeraVez = True then
//        begin // PRIMERA VEZ QUE SE LEE LA GUIA
//          sql := 'SELECT desc_monto, recargo_monto FROM detalle_guia WHERE id_guia='''
//            + Trim(txt_Guia.Text) + ''' and id_articulo=''' +
//            Trim(SG1.Cells[0, SG1.row]) + '''';
//          PQueryADO(ModuloBD.qSS, sql, 'o', 'Consulta descuento y recargo');
//          if ModuloBD.qSS.fieldbyname('desc_monto').AsString = '' then
//          begin
//            SG1.Cells[6, SG1.row] := '0.00';
//            SG1.Cells[7, SG1.row] := '0.00'
//          end
//          else
//            SG1.Cells[7, SG1.row] := ModuloBD.qSS.fieldbyname
//              ('desc_monto').AsString;
//
//          if ModuloBD.qSS.fieldbyname('recargo_monto').AsString = '' then
//            SG1.Cells[8, SG1.row] := '0.00'
//          else
//            SG1.Cells[8, SG1.row] := ModuloBD.qSS.fieldbyname
//              ('recargo_monto').AsString;
//        end;
//      end;
//    end;
//
//    // DESCUENTO INDIVIDUAL (COLOCAR % CUANDO ESTA EN LA COLUMNA 8)
//    if (SG1.Cells[5, SG1.row] = '0') or (SG1.Cells[5, SG1.row] = '0.00') or
//      (SG1.Cells[5, SG1.row] = '0.') or (SG1.Cells[5, SG1.row] = '0.000') then
//      SG1.Cells[5, SG1.row] := '1';
//
//    if SG1.Col = 8 then
//      if SG1.Cells[7, SG1.row] = '' then
//        SG1.Cells[7, SG1.row] := '0.00'
//      else if (SG1.Cells[4, SG1.row] <> '') and (SG1.Cells[5, SG1.row] <> '')
//        and (SG1.Cells[7, SG1.row] <> '') and
//        (Trim(SG1.Cells[4, SG1.row]) <> '0.00') and
//        (Trim(SG1.Cells[5, SG1.row]) <> '0.00') then
//        SG1.Cells[6, SG1.row] :=
//          Format('%12.2f', [(StrToFloat(SG1.Cells[7, SG1.row]) * 100) /
//          (StrToFloat(SG1.Cells[4, SG1.row]) * StrToFloat(SG1.Cells[5,
//          SG1.row]))]); // %
//
//  end;
//
//  // ********************** RECARGOS   Y SUBTOTAL
//
//  if (SG1.Col = 11) then
//  begin
//    if (Trim(SG1.Cells[0, SG1.row]) = '') or (Trim(SG1.Cells[1, SG1.row]) = '')
//    then
//      SG1.Col := 0;
//
//    if txtRecargo.Text <> '' then
//      for i := 0 to SG1.RowCount - 1 do
//        if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') then
//          suma := suma + (StrToFloat(SG1.Cells[4, i]) * StrToFloat(SG1.Cells[5,
//            i])); // suma cantidad por precio
//
//    // CONVERSION PORCENTAJE A Nº
//    if optPorcentaje.Checked = True then
//      conver := (StrToFloat(txtRecargo.Text) / 100) * suma
//    else if optPesos.Checked = True then // no hay conversion, sólo asignación
//      conver := StrToFloat(txtRecargo.Text)
//    else if SG1.Cells[8, SG1.row] <> '' then
//      conver := StrToFloat(SG1.Cells[8, SG1.row]);
//
//    // DIVIDIR RECARGO / TOTAL
//    if (txtRecargo.Text <> '') and (suma <> 0) then
//      divi := conver / suma;
//
//    if (SG1.Cells[8, SG1.row] = '') and (txtRecargo.Text = '') then
//      // dejar en cero si no escribió nada
//      SG1.Cells[8, SG1.row] := '0.00';
//
//    // CARGAR RECARGO EN LA GRILLA
//    if txtRecargo.Text <> '' then
//      for i := 0 to SG1.RowCount - 1 do
//        if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') then
//          SG1.Cells[8, i] := Format('%12.2f',
//            [(StrToFloat(SG1.Cells[4, i]) * StrToFloat(SG1.Cells[5, i]))
//            * (divi)]);
//
//    if SG1.Cells[9, i] <> '' then
//    begin
//      for i := 0 to SG1.RowCount - 1 do
//        if (SG1.Cells[9, i] <> '') and (SG1.Cells[4, i] <> '') then
//          SG1.Cells[10, i] :=
//            Format('%12.2f',
//            [(StrToFloat(SG1.Cells[4, i]) * StrToFloat(SG1.Cells[9, i]))]);
//    end
//    else
//    begin
//      SG1.Cells[9, i] := '0.00';
//      SG1.Cells[10, i] := '0.00';
//    end;
//
//    // SUBTOTAL
//    for i := 0 to SG1.RowCount - 1 do
//      if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') and
//        (SG1.Cells[7, i] <> '') and (SG1.Cells[8, i] <> '') then
//        SG1.Cells[11, i] := Format('%12.2f',
//          [(StrToFloat(SG1.Cells[4, i]) * StrToFloat(SG1.Cells[5, i])) -
//          StrToFloat(SG1.Cells[7, i]) + StrToFloat(SG1.Cells[8, i])]);
//  end;
//
//  if (pasando = True) and (SG1.Col = 11) then
//  begin
//    // ********************* COLOCAR IMPUESTOS Y TOTAL
//    sumaimp1 := 0;
//    sumaimp2 := 0;
//    for i := 0 to SG1.RowCount - 1 do
//      if (SG1.Cells[0, i] <> '') and (SG1.Cells[11, i] <> '') then
//      begin
//        sql := 'select impuesto1,impuesto2 ,flete from articulo where id_articulo='''
//          + Trim(SG1.Cells[0, i]) + '''';
//        PQueryADO(ModuloBD.qSS, sql, 'o',
//          'Consulta imp1 e imp2 de tabla articulo');
//        if ModuloBD.qSS.RecordCount <> 0 then
//        begin
//          try
//            cant := StrToFloat(SG1.Cells[4, i]);
//          except
//            cant := 0;
//          end;
//
//          try
//            punit := StrToFloat(SG1.Cells[5, i]);
//          except
//            punit := 0;
//          end;
//
//          try
//            desc := StrToFloat(SG1.Cells[7, i]);
//          except
//            desc := 0;
//          end;
//
//          try
//            fleteT := fleteT + StrToFloat(SG1.Cells[10, i]);
//          except
//            fleteT := fleteT + 0;
//          end;
//
//          Imp1 := ModuloBD.qSS.fieldbyname('impuesto1').asFloat / 100;
//          Imp2 := ModuloBD.qSS.fieldbyname('impuesto2').asFloat / 100;
//
//          sumaimp1 := sumaimp1 +
//            (((cant * punit) - desc + StrToFloat(SG1.Cells[10, i]) +
//            StrToFloat(SG1.Cells[8, i])) * Imp1);
//          sumaimp2 := sumaimp2 + (((cant * punit) - desc) * Imp2);
//        end;
//      end;
//
//    Application.ProcessMessages;
//
//    // ********************** COLOCAR SUBTOTAL
//    suma := 0;
//    for i := 0 to SG1.RowCount - 1 do
//      if (SG1.Cells[11, i] <> '') then
//        suma := suma + StrToFloat(SG1.Cells[11, i]);
//    lblT.Caption := Format('%12.2f', [suma]);
//    lbl_total.Caption := Format('%12.2m', [suma]);
//
//    lblImp1.Caption := Format('%12.2m', [sumaimp1]);
//    lblImp2.Caption := Format('%12.2m', [sumaimp2]);
//    Tflete.Caption := Format('%12.2m', [fleteT]);
//    lblTotal.Caption := Format('%12.2m', [suma + sumaimp1 + sumaimp2 + fleteT]);
//    // ** FIN COLOCAR IMPUESTOS Y TOTALES
//  end;
//
//  // ********************** COLOCAR SUBTOTAL
//  CalcTotales;

  If key=chr(13) then key:=chr(0);

  If SG1.col=0 then begin
    If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
  end else if SG1.col=4 then begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
  end else if SG1.col=5 then begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
  end else if SG1.col=6 then begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
  end else if SG1.col=7 then begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
  end else if SG1.col=8 then begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
  end else if SG1.col=12 then begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
  end;

  //**********************NO DEBE INGRESAR CANTIDADES 0 (CERO)
  if SG1.cells[0,SG1.row] <> '' then begin //LINEA AGREGADA BY ALEX (28-02-2007). VALIDACION PARA EVITAR MENSAJE "SOLO NUMEROS MAYORES QUE CERO"

        if (SG1.Col=5) and ((SG1.Cells[4,SG1.Row]='0') or (SG1.Cells[4,SG1.Row]='0.00') or (SG1.Cells[4,SG1.Row]='')) then begin
               showmessage('Ingrese sólo números mayores a Cero');
               SG1.Cells[4,SG1.Row]:='';
               SG1.Col:=4;
               Exit;
        end;

        if (SG1.Col=6) and ((SG1.Cells[5,SG1.Row]='0') or (SG1.Cells[5,SG1.Row]='0.00') or (SG1.Cells[5,SG1.Row]='')) then begin
             showmessage('Ingrese sólo números mayores a Cero');
             SG1.Cells[5,SG1.Row]:='';
             SG1.Col:=5;
             Exit;
        end;

        //********************** DESCUENTOS
        if (SG1.Col=7) then begin
            //HAY DESCUENTO % TOTAL
            if txtDescuentoTotal.Text<>'' then begin
                //SG1.rowenabled[6]:=False;
                //SG1.rowenabled[7]:=False;
                for i:=0 to SG1.RowCount-1 do
                  if SG1.Cells[0,i]<>'' then
                    SG1.Cells[6,i]:=Trim(txtDescuentoTotal.Text);

                suma:=0;
                for i:=0 to SG1.RowCount-1 do
                    if (SG1.Cells[4,i]<>'') and (SG1.Cells[5,i]<>'') then begin
                            suma:=suma+(StrToFloat(SG1.Cells[4,i])*StrToFloat(SG1.Cells[5,i])); //suma cantidad por precio
                            SG1.Cells[7,i]:=Format('%12.2f',[StrToFloat(SG1.Cells[4,i])*StrToFloat(SG1.Cells[5,i])*(StrToFloat(txtDescuentoTotal.Text)/100)]);
                    end;
            end;
            //HAY DESCUENTO $ TOTAL
            if txtPesosTotal.Text<>'' then begin
                  //SG1.rowenabled[6]:=False;
                  //SG1.rowenabled[7]:=False;
                  suma:=0;
                  for i:=0 to SG1.RowCount-1 do //suma total
                        if (SG1.Cells[4,i]<>'') and (SG1.Cells[5,i]<>'') then
                              suma:=suma+(StrToFloat(SG1.Cells[4,i])*StrToFloat(SG1.Cells[5,i])); //suma total cantidad por precio

                  if (suma<>0) then
                    divi:=StrToFloat(FormatFloat('0.00',StrToFloat(txtPesostotal.Text)*100/suma));   //porcentaje

                  for i:=0 to SG1.RowCount-1 do //colocar % y $ por item
                        if SG1.Cells[0,i]<>'' then begin
                                SG1.Cells[6,i]:=Format('%12.2f',[divi]);   // %
                                if (SG1.Cells[4,i]<>'') and (SG1.Cells[5,i]<>'') and (SG1.Cells[6,i]<>'') then
                                    SG1.Cells[7,i]:=Format('%12.2f',[(StrToFloat(SG1.Cells[4,i])*StrToFloat(SG1.Cells[5,i])) * (divi/100)]); // $
                        end;
            end;

            //NO HAY DESCUENTO O HAY DESCUENTO INDIVIDUAL
            if (txtDescuentoTotal.Text='') and (txtPesosTotal.Text='') and (Key='') then begin
                  if primeraVez=False then begin    //YA SE LEYO LA GUIA UNA VEZ
                          //SG1.rowenabled[6]:=True;
                          //SG1.rowenabled[7]:=True;
                          if SG1.Cells[6,SG1.Row]='' then
                                SG1.Cells[6,SG1.Row]:='0.00'
                          else
                              if (SG1.Cells[4,SG1.Row]<>'') and (SG1.Cells[5,SG1.Row]<>'') then
                                   SG1.Cells[7,SG1.Row]:=Format('%12.2f',[(StrToFloat(SG1.Cells[4,SG1.Row])*StrToFloat(SG1.Cells[5,SG1.Row])) * StrToFloat(SG1.Cells[6,SG1.Row])/100]); // $

                          if SG1.Cells[7,SG1.Row]='' then
                                SG1.Cells[7,SG1.Row]:='0.00'
                          else
                              if (SG1.Cells[4,SG1.Row]<>'') and (SG1.Cells[5,SG1.Row]<>'') and (Trim(SG1.Cells[4,SG1.Row])<>'0.00') and (Trim(SG1.Cells[5,SG1.Row])<>'0.00') then
                                    SG1.Cells[6,SG1.Row]:=Format('%12.2f',[(StrToFloat(SG1.Cells[7,SG1.Row]) * 100) / (StrToFloat(SG1.Cells[4,SG1.Row])*StrToFloat(SG1.Cells[5,SG1.Row])) ]);   // %
                  end;

                  if primeraVez=True then begin     //PRIMERA VEZ QUE SE LEE LA GUIA
          sql := 'SELECT desc_monto, recargo_monto FROM detalle_guia WHERE id_guia='''
            + Trim(txt_Guia.Text) + ''' and id_articulo=''' +
            Trim(SG1.Cells[0, SG1.row]) + '''';
          PQueryADO(ModuloBD.qSS, sql, 'o', 'Consulta descuento y recargo');

                        //SG1.rowenabled[6]:=True;
                        //SG1.rowenabled[7]:=True;
                        if ModuloBD.qSS.FieldByName('desc_monto').AsString='' then begin
                              SG1.Cells[6,SG1.Row]:='0.00';
                              SG1.Cells[7,SG1.Row]:='0.00'
                        end
                        else
                            SG1.Cells[7,SG1.Row]:=ModuloBD.qSS.FieldByName('desc_monto').AsString;

                        if ModuloBD.qSS.FieldByName('recargo_monto').AsString='' then
                              SG1.Cells[8,SG1.Row]:='0.00'
                        else
                              SG1.Cells[8,SG1.Row]:=ModuloBD.qSS.FieldByName('recargo_monto').AsString;
                  end;
              end;
        end;

        //DESCUENTO INDIVIDUAL (COLOCAR % CUANDO ESTA EN LA COLUMNA 8)
        if (SG1.Cells[5,SG1.Row]='0') or (SG1.Cells[5,SG1.Row]='0.00') or (SG1.Cells[5,SG1.Row]='0.') or (SG1.Cells[5,SG1.Row]='0.000') then
            SG1.Cells[5,SG1.Row]:='1';

        if SG1.Col=8 then
            if SG1.Cells[7,SG1.Row]='' then
                SG1.Cells[7,SG1.Row]:='0.00'
            else
              if (SG1.Cells[4,SG1.Row]<>'') and (SG1.Cells[5,SG1.Row]<>'') and (SG1.Cells[7,SG1.Row]<>'') and (Trim(SG1.Cells[4,SG1.Row])<>'0.00') and (Trim(SG1.Cells[5,SG1.Row])<>'0.00') then
                    SG1.Cells[6,SG1.Row]:=Format('%12.2f',[(StrToFloat(SG1.Cells[7,SG1.Row]) * 100) / (StrToFloat(SG1.Cells[4,SG1.Row])*StrToFloat(SG1.Cells[5,SG1.Row])) ]);   // %

  end;

  //********************** RECARGOS   Y SUBTOTAL
  {
  if txtRecargo.Text<>'' then //activa o desactiva columna recargos
    SG1.rowenabled[8]:=False
  else
    SG1.rowenabled[8]:=True;
  }

  if (SG1.Col=11) then begin
      if (trim(SG1.Cells[0,SG1.Row])= '') or (trim(SG1.Cells[1,SG1.Row])='') then
           SG1.Col:=0;

      if txtRecargo.Text<>'' then
          for i:=0 to SG1.RowCount-1 do
             if (SG1.Cells[4,i]<>'') and (SG1.Cells[5,i]<>'') then
                 suma:=suma+(StrToFloat(SG1.Cells[4,i])*StrToFloat(SG1.Cells[5,i])); //suma cantidad por precio

      //CONVERSION PORCENTAJE A Nº
      if optPorcentaje.Checked=True then
          conver:=(StrToFloat(txtRecargo.Text)/100) * suma
      else if optPesos.Checked=True then //no hay conversion, sólo asignación
             conver:=StrToFloat(txtRecargo.Text)
           else if SG1.Cells[8,SG1.Row]<>'' then
                   conver:=StrToFloat(SG1.Cells[8,SG1.Row]);

      //DIVIDIR RECARGO / TOTAL
      if (txtRecargo.Text<>'') and (suma<>0) then
           divi:=conver/suma;

      if (SG1.Cells[8,SG1.Row]='') and (txtRecargo.Text='') then //dejar en cero si no escribió nada
           SG1.cells[8,SG1.Row]:='0.00';

      //CARGAR RECARGO EN LA GRILLA
      if txtRecargo.Text<>'' then
         for i:=0 to SG1.RowCount-1 do
            if (SG1.Cells[4,i]<>'') and (SG1.Cells[5,i]<>'') then
                 SG1.Cells[8,i]:=Format('%12.2f',[(StrToFloat(SG1.Cells[4,i]) * StrToFloat(SG1.Cells[5,i])) * (divi)]);

       if SG1.Cells[9,i]<>'' then
        begin
         for i:=0 to SG1.RowCount-1 do
         if (SG1.Cells[9,i]<>'') and (SG1.Cells[4,i]<>'') then
                                  SG1.Cells[10,i]:=Format('%12.2f',[(StrToFloat(SG1.Cells[4,i]) * StrToFloat(SG1.Cells[9,i]))]);
         end
       else
        begin
            SG1.Cells[9,i]:='0.00';
            SG1.Cells[10,i]:='0.00';
        end;


        //SUBTOTAL
        for i:=0 to SG1.RowCount-1 do
           if (SG1.Cells[4,i]<>'') and (SG1.Cells[5,i]<>'') and (SG1.Cells[7,i]<>'') and (SG1.Cells[8,i]<>'') then
               SG1.Cells[11,i]:=Format('%12.2f',[(StrToFloat(SG1.Cells[4,i]) * StrToFloat(SG1.Cells[5,i]))-StrToFloat(SG1.Cells[7,i])
               +StrToFloat(SG1.Cells[8,i])]);
  end;

  if (pasando=true) and (SG1.Col=11) then begin
      //********************* COLOCAR IMPUESTOS Y TOTAL
      sumaImp1:=0;
      sumaImp2:=0;
      for i:=0 to SG1.RowCount-1 do
          if (SG1.Cells[0,i]<>'') and (SG1.Cells[11,i]<>'') then begin
        sql := 'select impuesto1,impuesto2 ,flete from articulo where id_articulo='''
          + Trim(SG1.Cells[0, i]) + '''';
        PQueryADO(ModuloBD.qSS, sql, 'o',
          'Consulta imp1 e imp2 de tabla articulo');

              if ModuloBD.qSS.RecordCount<>0 then begin
                  try
                      cant:= StrToFloat(SG1.Cells[4,i]);
                  except
                      cant:=0;
                  end;

                  try
                      punit:= StrToFloat(SG1.Cells[5,i]);
                  except
                      punit:=0;
                  end;

                  try
                      desc:= StrToFloat(SG1.Cells[7,i]);
                  except
                      desc:=0;
                  end;

                  try
                       fletet:= fletet+StrToFloat(SG1.Cells[10,i]);
                  except
                       fletet:=fletet+0;
                  end;

                  Imp1:=ModuloBD.qSS.FieldByName('impuesto1').AsFloat/100;
                  Imp2:=ModuloBD.qSS.FieldByName('impuesto2').AsFloat/100;

                  sumaImp1:=sumaImp1+(((cant*punit)-desc +StrToFloat(SG1.Cells[10,i])+ StrToFloat(SG1.Cells[8,i]))*Imp1);
                  sumaImp2:=sumaImp2+(((cant*punit)-desc)*Imp2);
              end;
          end;

      Application.ProcessMessages;

      //********************** COLOCAR SUBTOTAL

{
  PARCHE
  09/11/2020
  BY A.N.
}
for i:=0 to SG1.RowCount-1 do
   if (SG1.Cells[4,i]<>'') and (SG1.Cells[5,i]<>'') and (SG1.Cells[7,i]<>'') and (SG1.Cells[8,i]<>'') then
        SG1.Cells[11,i]:=Format('%12.2f',[(StrToFloat(SG1.Cells[4,i]) * StrToFloat(SG1.Cells[5,i]))-StrToFloat(SG1.Cells[7,i])
                                           +StrToFloat(SG1.Cells[8,i])]);

      suma:=0;
      for i:=0 to SG1.RowCount-1 do
          if (SG1.Cells[11,i]<>'') then
                suma:=suma+StrToFloat(SG1.Cells[11,i]);
        lblT.Caption:=Format('%12.2f',[suma]);
      lbl_total.caption:=Format('%12.2m',[suma]);

      lblImp1.Caption :=Format('%12.2m',[sumaImp1]);
      lblImp2.Caption :=Format('%12.2m',[sumaImp2]);
      Tflete.Caption:=Format('%12.2m',[fletet]);
      lblTotal.Caption:=Format('%12.2m',[suma+sumaImp1+sumaImp2+fletet]);
      //** FIN COLOCAR IMPUESTOS Y TOTALES
  end;


 {
    SOLO AGREGAR UNA FILA NUEVA, si es que la ultima tiene informacion
    12/11/2020
    by A.N.
 }
 i:=SG1.RowCount;
 if (SG1.Col=9) and (valido_tab=True) then
   if SG1.Cells[0,i-1] <> ''  then
     SG1.RowCount:=SG1.RowCount+1;


 CalcTotales;

end;

// ******************************************************************************//
procedure TfrmGuias.btn_SalirClick(Sender: TObject);
begin

  Close;
end;

// ******************************************************************************//
function TfrmGuias.ValidarEdicionGuia: Boolean;
var
  i: integer;
begin
  Result := False;

  If (Trim(SG1.Cells[0, 0]) = '') then
  begin
    ShowMessage('No se han indicado articulos.');
    SG1.row := 0;
    SG1.Col := 0;
    SG1.SetFocus;
    Exit;
  end;

  for i := 0 to SG1.RowCount - 1 do
  begin
    If (Trim(SG1.Cells[4, i]) = '') and (SG1.Cells[0, i] <> '') then
    begin
      ShowMessage('Cantidad debe ser número mayor a Cero');
      SG1.row := 0;
      SG1.Col := 0;
      SG1.SetFocus;
      Exit;
    end;
  end;

  Result := True;
end;

// ***********************************************************************************//
procedure TfrmGuias.btn_GrabarClick(Sender: TObject);
var
  i: integer;
  id_operador: string;
  editada: Boolean;
  aux: string;
  aux4, aux2: real;
  matriz: array of array of real; // dinámica
  // variables de factura
  id_mov, Code, k, id_guia, id_articulo: integer;
  TSaldoartAnt, TSaldoart, enstock, CostoARt, CostoArtAnt, PUnitCompra,
    cant_articulo, Total1, j, l: real;
  vBDestino, id_centroingreso, squery, coma, id_bodega, invxcompra, unidad,
    s: string;
  Impuesto1, impuesto2: real;
  cpp_anterior, precio_unit, cantidad_eliminada, Saldo_en_bodega, total_dma,
    stock_ant: real;
  vimp1, vimp2, Impu1, Impu2, vaimp1, vaimp2: real;
  aux_id, aux_art, aux_precio, aux_imp1, aux_imp2, aux_cant: string;
  aux3: real;
  suma, resu: real;
  DescuentoPorcentaje, DescuentoPesos, RecargoPorcentaje, RecargoPesos: string;
  desc, reca: string;
  precioPonderado: real;
  filas: integer;
  FilaActual, columnaActual: integer;
  codArticulo: real;
  x, y, sw: integer;
  sumCantidad: real;
  tot_articulo: real;
  numeroguia, id_proveedor, nguia, numArticulo, aux5, aux6: string;
  cantidad, precio, aux7, Imp1, Imp2: real;
  t: integer;
  fila, movimiento, bodega_origen, bodega_destino, id_centro_ingreso: integer;
  id1, id2, valor1, valor2, Id_Bodega_Compra, Id_Articulo_Padre: string;
  Fila_Nueva: Boolean;
  id_articulo_eliminado, IdArtModificado: integer;
  debe, haber: real;
  bod_destino, bod_origen: string;
  precio_ajuste, cantidad_articulo: real;
  YA_PASE, InserteEliminacion, sqlOK: Boolean;
  id_turno, Id_MovEdicion, IdMovGuia: integer;
  valorflete: real;
  anno, mes, dia, Fecha_venc: string;
  Cambio_fecha: TDate;
begin
  FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
  s := 'select cierre_iniciado from conf_sistema';
  ModuloBD.qSS_Qtransformacion.Close;
  ModuloBD.qSS_Qtransformacion.sql.clear;
  ModuloBD.qSS_Qtransformacion.sql.Add(s);
  ModuloBD.qSS_Qtransformacion.Open;

  if ModuloBD.qSS_Qtransformacion.fieldbyname('cierre_iniciado').asinteger = 1
  then
  begin
    Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
    UFrmAlertaInvPausado.ShowModal;
    UFrmAlertaInvPausado.Destroy;
    Exit;
  end;
  btn_Grabar.Enabled := False;

  if validomonto = True then
  begin
    ShowMessage('Error en el descuento');
    btn_Grabar.Enabled := True;
    validomonto := False;
    Exit;
  end;

  // SI HAY DATOS INCORRECTOS, SALIMOS SIN HACER NADA
  If not ValidarEdicionGuia then
  begin
    btn_Grabar.Enabled := True;
    Exit;
  end;
  // ************************************************

  // SI ESTA CHECKEADO Y NO INGRESÓ VALORES, SALIMOS
  // ***********************************************
  if (optPesosTotal.Checked = True) and (txtPesosTotal.Text = '') then
  begin
    ShowMessage('¡Complete pesos total!');
    txtPesosTotal.SetFocus;
    btn_Grabar.Enabled := True;
    Exit;
  end;
  // ***********************************************

  // RE-CALCULAR GRILLA
  pasando := False;
  CalcTotales;
  // ******************

  // VALIDA FILAS
  // ************
  for i := 0 to SG1.RowCount - 1 do
  begin
    if ((SG1.Cells[6, i] = '') or (SG1.Cells[7, i] = '') or
      (SG1.Cells[8, i] = '') or (SG1.Cells[9, i] = '')) and
      (SG1.Cells[0, i] <> '') then
    begin
      ShowMessage('¡Complete los datos de los artículos!');
      btn_Grabar.Enabled := True;
      Exit;
    end;
  end;

  {
    ///// VALIDANDO ACCESO /////////
    ModuloBD.qSS_QShowFactura.Close;
    ModuloBD.qSS_QShowFactura.SQL.Clear;
    ModuloBD.qSS_QShowFactura.SQL.Add('SHOW OPEN TABLES WHERE In_use > 0 like ''guia'';');
    ModuloBD.qSS_QShowFactura.open;

    if ModuloBD.qSS_QShowFactura.FieldByName('in_use').AsString='1' then
    begin
    panel1.Visible:=True;
    sleep (5000);
    panel1.Visible:=False;
    ModuloBD.qSS_QLockFactura.Close;
    ModuloBD.qSS_QLockFactura.SQL.Clear;
    ModuloBD.qSS_QLockFactura.SQL.Add('unlock tables;');
    ModuloBD.qSS_QLockFactura.ExecSQL;
    btn_grabar.Click;
    end
    else
    begin
    ModuloBD.qSS_QLockFactura.Close;
    ModuloBD.qSS_QLockFactura.SQL.Clear;
    ModuloBD.qSS_QLockFactura.SQL.Add('lock tables guia write;');
    ModuloBD.qSS_QLockFactura.ExecSQL;
    end;

    sleep (5022);
    ModuloBD.qSS_QlockFactura.Close;
    ModuloBD.qSS_QlockFactura.SQL.Clear;
    ModuloBD.qSS_QlockFactura.SQL.Add('unlock tables;');
    ModuloBD.qSS_QlockFactura.ExecSQL;
    ////////////////////////////////////////////////////////////////////////////////
  }

  // RECALCULA VALORES EN LA GRILLA (RECARGOS, DESCUENTOS, ETC)
  // **********************************************************
  // CalcTotales;
  Application.ProcessMessages;
  // **********************************************************

  // DESCUENTOS Y RECARGOS
  // *********************
  DescuentoPorcentaje := txtDescuentoTotal.Text;
  DescuentoPesos := txtPesosTotal.Text;
  if optPorcentaje.Checked = True then
    RecargoPorcentaje := txtRecargo.Text
  else
    RecargoPorcentaje := '';

  if optPesos.Checked = True then
    RecargoPesos := txtRecargo.Text
  else
    RecargoPesos := '';
  // *********************

  // COMPARAR AMBAS GRILLAS PARA SABER SI SE EDITÓ
  // *********************************************
  editada := False;
  If (SG1.RowCount) <> (SG2.RowCount) then
  begin
    editada := True
  end
  else
  begin
    for i := 0 to SG1.RowCount - 1 do
      if Trim(SG1.Cells[0, i]) <> '' then
      begin
        If Trim(SG1.Cells[0, i]) <> Trim(SG2.Cells[0, i]) then
          editada := True;
        If Trim(SG1.Cells[1, i]) <> Trim(SG2.Cells[1, i]) then
          editada := True;
        If Trim(SG1.Cells[4, i]) <> Trim(SG2.Cells[4, i]) then
          editada := True;
        If Trim(SG1.Cells[5, i]) <> Trim(SG2.Cells[5, i]) then
          editada := True;
        if SG2.Cells[6, i] = '' then
          SG2.Cells[6, i] := '0';

        If StrToFloat(SG1.Cells[6, i]) <> StrToFloat(SG2.Cells[6, i]) then
          editada := True;
        if SG2.Cells[7, i] = '' then
          SG2.Cells[7, i] := '0';

        If StrToFloat(SG1.Cells[7, i]) <> StrToFloat(SG2.Cells[7, i]) then
          editada := True;

        if SG2.Cells[8, i] = '' then
          SG2.Cells[8, i] := '0';

        If StrToFloat(SG1.Cells[8, i]) <> StrToFloat(SG2.Cells[8, i]) then
          editada := True;

        if SG2.Cells[9, i] = '' then
          SG2.Cells[9, i] := '0';

        If StrToFloat(SG1.Cells[9, i]) <> StrToFloat(SG2.Cells[9, i]) then
          editada := True;

        if SG2.Cells[10, i] = '' then
          SG2.Cells[10, i] := '0';

        If StrToFloat(SG1.Cells[10, i]) <> StrToFloat(SG2.Cells[10, i]) then
          editada := True;
        // If StrToFloat(SG1.cells[11,i])<>StrToFloat(SG2.cells[11,i]) then
        // editada:=true;
      end;
  end;
  if editada = False then
  begin
    btn_Grabar.Enabled := True;
    Close;
    Exit;
  end;

  Tflete.Caption := StringReplace(Tflete.Caption, ',', '', [rfReplaceAll]);
  Tflete.Caption := StringReplace(Tflete.Caption, '$', '', [rfReplaceAll]);
  Tflete.Caption := Trim(Tflete.Caption);
  // *********************************************

  {
    sqlOK:= true;
    PQueryADO(ModuloBD.qSS_Q2,'begin','e','transac guia');
  }
  // insertamos movimiento en la MovArt
  FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
  s := 'insert into movart (tipo,fecha,descripcion) values (' + '41,'
  // Edita Guía de Compra
    + '''' + DateToStr(date) + ''',' + '''Edita GUIA Nº ' +
    txt_NumeroGuia.Text + ''')';
  PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

  s := 'SELECT @@IDENTITY AS ultimo';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');
  Id_MovEdicion := ModuloBD.qSS.fieldbyname('ultimo').asinteger;
  InserteEliminacion := False;
  // ---------------------------------------------------------------------------

  // PARCHE PARA CHEKEAR QUE NO SE HAYA ELIMINADO UNA FILA Y NUEVAMENTE SER INGRESADA.
  RevisaArregloEliminacion;

  // Se saca el codigo antiguo y se reemplaza por el nuevo.
  // El codigo antiguo se grabará en un archivo TXT
  // Modificado by Alex 12/06/09
  // Nueva modificacion al codigo, fecha: 15/09/2009
  for i := 0 to SG1.RowCount - 1 do
  begin
    if Trim(SG1.rows[i].strings[0]) <> '' then
    begin
      IdMovGuia := StrToInt(eid_mov.Text);
      if (flag.Caption <> '-1') and Not(InserteEliminacion) then
      begin
        for fila := 0 to StrToInt(flag.Caption) - 1 do
          if A_ELIMINAR[fila].id_articulo <> 0 then
          begin
            if VerificaNotaAjuste(A_ELIMINAR[fila].id_articulo, IdMovGuia) then
            begin
              s := 'update DetMovArt set borigen=concat(''[E]-'',borigen)' +
                ' where id_mov = ' + IntToStr(IdMovGuia) + ' and id_articulo = '
                + IntToStr(A_ELIMINAR[fila].id_articulo);
              PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Linea en detmovart [E]');
            end
            else
            begin
              CostoPP := RecalculaCPP(A_ELIMINAR[fila].id_articulo, IdMovGuia);

              // buscamos la linea a eliminar en DetMovArt
              s := 'select preciounit,costounitant,cant,id_bodorigen,id_boddestino,'
                + ' id_centroingreso,borigen,bdestino,id_bodega from detmovart '
                + ' where id_articulo = ' +
                IntToStr(A_ELIMINAR[fila].id_articulo) + ' and id_mov = ' +
                IntToStr(IdMovGuia);
              PQueryADO(ModuloBD.qSS_Q2, s, 'o',
                'buscando ultimo cpp del articulo en detmovart');
              precio_unit := ModuloBD.qSS_Q2.fieldbyname('preciounit').asFloat;
              cpp_anterior := ModuloBD.qSS_Q2.fieldbyname
                ('costounitant').asFloat;
              cantidad_eliminada := ModuloBD.qSS_Q2.fieldbyname('cant').asFloat;
              bodega_origen := ModuloBD.qSS_Q2.fieldbyname('id_bodorigen')
                .asinteger;
              bodega_destino := ModuloBD.qSS_Q2.fieldbyname('id_boddestino')
                .asinteger;
              id_centro_ingreso := ModuloBD.qSS_Q2.fieldbyname
                ('id_centroingreso').asinteger;
              bod_origen := ModuloBD.qSS_Q2.fieldbyname('borigen').AsString;
              bod_destino := ModuloBD.qSS_Q2.fieldbyname('bdestino').AsString;
              id_bodega := ModuloBD.qSS_Q2.fieldbyname('id_bodega').AsString;

              // Busco si tiene padre el articulo!!!
              s := 'select id_artpadre from articulo where id_articulo=' +
                IntToStr(A_ELIMINAR[fila].id_articulo);
              PQueryADO(ModuloBD.qSS_Q2, s, 'o',
                'Buscando ArtPadre en EliminaFactura');
              if Trim(ModuloBD.qSS_Q2.fieldbyname('id_artpadre').AsString) <> ''
              then
              begin
                id_articulo_eliminado := ModuloBD.qSS_Q2.fieldbyname
                  ('id_artpadre').asinteger;
                s := 'select top 1 costounitant from detmovart where id_mov < '
                  + IntToStr(IdMovGuia) + ' and id_articulo=' +
                  IntToStr(id_articulo_eliminado) + '';
                PQueryADO(ModuloBD.qSS_Q2, s, 'o',
                  'Busco Cpp anterior a la eliminacion del ARt.Padre');
                cpp_anterior := ModuloBD.qSS_Q2.fieldbyname
                  ('costounitant').asFloat;
              end;
              En_stock := StockOculto(A_ELIMINAR[fila].id_articulo);
              movimiento := -1;
              Saldo_en_bodega := FnSaldoArtBod(A_ELIMINAR[fila].id_articulo,
                StrToInt(id_bodega)) - cantidad_eliminada;
              total_dma := cantidad_eliminada * CostoPP;
              CostoARt := CostoPP;
              // El nuevo CPP va a corresponder al que nos entregue la función de Re-Calculo
              CostoArtAnt := CostoARt;
              stock_ant := Saldo_en_bodega;

              // insercion en la demovart
              squery := 'insert into detMovArt (id_mov,id_tipo,nmov,' +
                'id_articulo,PrecioUnit,cant,' + 'enstock,id_bodOrigen,' +
                'id_bodDestino,mov,saldo,debe,haber,total,' +
                'CostoUnitAnt,CostoUnit,StockAnt,id_bodega,id_centroingreso,borigen,bdestino)'
                + ' values (' + IntToStr(Id_MovEdicion) + ',' + IntToStr(41) +
                ',' // Edicion de Guia (Eliminando una FILA)
                + txt_NumeroGuia.Text + ',' // Numero de Guia ke se edita
                + IntToStr(A_ELIMINAR[fila].id_articulo) + ',' +
                n2bd(precio_unit) + ',' + n2bd(cantidad_eliminada) + ',' +
                n2bd(En_stock) + ',' // enstock
                + IntToStr(bodega_origen) + ',' + IntToStr(bodega_destino) + ','
                + IntToStr(movimiento) + ',' + FloatToStr(Saldo_en_bodega) + ','
                + '0,' + n2bd(cantidad_eliminada) + ',' +
                Format('%12.2f', [total_dma]) + ',' // total
                + Format('%12.2f', [cpp_anterior]) + ',' +
                Format('%12.2f', [CostoARt]) + ',' +
                Format('%12.2f', [stock_ant]) + ',' // StockAnt
                + id_bodega + ',' + IntToStr(id_centro_ingreso) +
                ',''[R]-Elim.Art #Guia: ' + txt_NumeroGuia.Text + ''',''' +
                bod_destino + '''' + ')';
              if (sqlOK) then
                sqlOK := PQueryADO(ModuloBD.qSS_Q2, squery, 'e',
                  'DetMovArt: Edicion de una Guia - Eliminando FILAS')
              else
              begin
                PQueryADO(ModuloBD.qSS_Q1, 'rollback', 'e',
                  'DetMovArt: Edicion de una Guia - Eliminando FILAS');
                frmGuias.Close;
                ShowMessage
                  ('No fue posible realizar la operacion. Favor intentar nuevamente.');
                btn_Grabar.Enabled := True;
                Exit;
              end;

              // Actualizo el precio
              s := 'update articulo set precio=' + Format('%12.2f', [CostoARt])
                + ', subida_cloud=0 ' + ' where id_articulo=' +
                IntToStr(A_ELIMINAR[fila].id_articulo);
              PQueryADO(ModuloBD.qSS_Q2, s, 'e',
                'Actualiza valor del articulo');

              // Actualizar la bodega de compra
              s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad - '
                + n2bd(cantidad_eliminada) + ' where id_articulo = ' +
                IntToStr(A_ELIMINAR[fila].id_articulo) + ' and id_bodega = ' +
                id_bodega;
              if (sqlOK) then
                sqlOK := PQueryADO(ModuloBD.qSS_Q2, s, 'e',
                  'Actualizando los saldos en bodega compra')
              else
              begin
                PQueryADO(ModuloBD.qSS_Q2, 'rollback', 'e',
                  'Actualizando los saldos en bodega compra');
                frmGuias.Close;
                ShowMessage
                  ('No fue posible realizar la operacion. Favor intentar nuevamente.');
                btn_Grabar.Enabled := True;
                Exit;
              end;

              // Actualizo CPP_RECALCULADO y STOCK_TOTAL_OCULTO
              s := 'update detmovart set cpp_recalculado = ' +
                Format('%12.2f', [CostoARt]) + ',' + ' stock_total_oculto = ' +
                Format('%12.2f', [En_stock]) + ' where id_mov = ' +
                IntToStr(Id_MovEdicion) + ' and id_articulo = ' +
                IntToStr(A_ELIMINAR[fila].id_articulo);
              if (sqlOK) then
                sqlOK := PQueryADO(ModuloBD.qSS_Q2, s, 'e',
                  'Actualizando campos ocultos de la detmovart')
              else
              begin
                PQueryADO(ModuloBD.qSS_Q2, 'rollback', 'e',
                  'Actualizando campos ocultos de la detmovart');
                frmGuias.Close;
                ShowMessage
                  ('No fue posible realizar la operacion. Favor intentar nuevamente.');
                btn_Grabar.Enabled := True;
                Exit;
              end;
            end;
          end;
        InserteEliminacion := True;
      end; // End del IF en kaso de eliminacion de filas de la grilla

      if VerificaNotaAjuste(StrToInt(SG1.rows[i].strings[0]), IdMovGuia) then
      begin
        s := 'update DetMovArt set borigen=concat(''[E]-'',borigen)' +
          ' where id_mov = ' + IntToStr(IdMovGuia) + ' and id_articulo = ' +
          SG1.rows[i].strings[0];
        PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Linea en detmovart [E]');
      end
      else If EsNuevo(SG1.rows[i].strings[0]) then
      begin
        // Inserto como Nuevo
        id_articulo := StrToInt(SG1.rows[i].strings[0]);
        s := 'select invxcompra from conversion_unid';
        cant_articulo := StrToFloat(SG1.rows[i].strings[4]) *
          StrToFloat(invxcompra);
        SaldoArt := FnSaldoArtBod(id_articulo, StrToInt(id_bodega)) +
          cant_articulo;
        STockArtAnt := FnSaldoArtBod(id_articulo, StrToInt(id_bodega));
        // trae stock de la bodega indicada
        CostoArtAnt := FnCostoActualArt(id_articulo);
        TSaldoartAnt := FnSaldoArt(id_articulo);
        // trae stock de todas las bodegas
        enstock := TSaldoartAnt + cant_articulo;
        if (TSaldoartAnt < 0) then
          TSaldoartAnt := 0;

        TSaldoart := TSaldoartAnt + cant_articulo;
        Imp1 := 0;
        Imp2 := 0;
        s := 'select impuesto1,impuesto2,id_bodega,id_ArtPadre from articulo where id_articulo='''
          + IntToStr(id_articulo) + '''';
        PQueryADO(ModuloBD.qSS, s, 'o',
          'Consulta imp1 e imp2 de tabla articulo');
        if ModuloBD.qSS.RecordCount <> 0 then
        begin
          Imp1 := ModuloBD.qSS.fieldbyname('impuesto1').asFloat / 100;
          Imp2 := ModuloBD.qSS.fieldbyname('impuesto2').asFloat / 100;
          Id_Bodega_Compra := ModuloBD.qSS.fieldbyname('id_bodega').AsString;
          Id_Articulo_Padre := ModuloBD.qSS.fieldbyname('id_ArtPadre').AsString;
        end;

        PUnitCompra := StrToFloat(SG1.rows[i].strings[4]) *
          StrToFloat(SG1.rows[i].strings[5]);
        PUnitCompra := PUnitCompra - StrToFloat(SG1.rows[i].strings[7]) +
          (StrToFloat(SG1.rows[i].strings[8]) / (1 + Imp2));

        impuesto_temporal := (StrToFloat(SG1.rows[i].strings[4]) *
          StrToFloat(SG1.rows[i].strings[5])) -
          StrToFloat(SG1.rows[i].strings[7]);
        impuesto_temporal := impuesto_temporal * Imp2;
        // PUnitCompra:=PunitCompra + impuesto_temporal;
        try
          valorflete := valorflete / (1 + Imp2);
          PUnitCompra := (PUnitCompra + valorflete) /
            StrToFloat(SG1.rows[i].strings[4]);
        except
          PUnitCompra := PUnitCompra / 1;
        end;

        PUnitCompra := PUnitCompra / (1 + Imp2);
        try
          PUnitCompra := PUnitCompra / StrToFloat(invxcompra);
        except
          PUnitCompra := PUnitCompra / 1;
        end;

        CostoARt := CalculaCPP(id_articulo, cant_articulo, PUnitCompra);

        // DETMOVART NUEVA GUIA
        squery := 'insert into detMovArt (id_mov, id_tipo,nmov,' +
          'id_articulo,PrecioUnit,cant,' + 'enstock,id_bodOrigen,' +
          'id_bodDestino,mov,saldo,debe,haber,total,' +
          'CostoUnitAnt,CostoUnit,StockAnt,id_bodega,' +
          'id_centroingreso,borigen,bdestino)' + ' values (' +
          IntToStr(Id_MovEdicion) + ',' + IntToStr(41) + ','
        // Edicion de una GUIA: AGREGANDO NUEVAS FILAS
          + txt_NumeroGuia.Text + ',' // Número de la GUIA
          + IntToStr(id_articulo) + ',' + n2bd(PUnitCompra) + ',' +
          n2bd(cant_articulo) + ',' + n2bd(enstock) + ',' // enstock
          + '0,' + id_bodega + ',' + '1,' + Format('%12.2f', [SaldoArt]) + ',' +
          n2bd(cant_articulo) + ',' + '0,' +
          Format('%12.2f', [SaldoArt * CostoARt]) + ',' +
          Format('%12.2f', [CostoArtAnt]) + ',' + Format('%12.2f', [CostoARt]) +
          ',' + Format('%12.2f', [STockArtAnt]) + ',' + id_bodega + ',' +
          StrOKOrNUll(id_centroingreso) + ',''[R]-AgregaArt #Guia: ' +
          txt_NumeroGuia.Text + ''',''' + vBDestino + '''' + ')';
        if (sqlOK) then
          sqlOK := PQueryADO(ModuloBD.qSS3, squery, 'e',
            'DetMovArt: Edicion de una Guia - Agregando Nuevas Filas')
        else
        begin
          PQueryADO(ModuloBD.qSS_Q1, 'rollback', 'e', 'RollBack Edicion Guia');
          frmGuias.Close;
          ShowMessage
            ('No fue posible realizar la operacion. Favor intentar nuevamente.');
          btn_Grabar.Enabled := True;
          Exit;
        end;

        // Actualizamos el STOCK en BODEGA
        s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad + ' +
          FloatToStr(cant_articulo) + ' where id_articulo = ' +
          IntToStr(id_articulo) + ' and id_bodega = ' + Id_Bodega_Compra;
        if (sqlOK) then
          sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e',
            'Actualizando los saldos en bodega compra')
        else
        begin
          PQueryADO(ModuloBD.qSS_Q1, 'rollback', 'e',
            'Actualizando los saldos en bodega compra');
          frmGuias.Close;
          ShowMessage
            ('No fue posible realizar la operacion. Favor intentar nuevamente.');
          btn_Grabar.Enabled := True;
          Exit;
        end;

        if (Id_Articulo_Padre <> '') and (Id_Articulo_Padre <> '0') then
          RecalculaArtGenerico(IntToStr(id_articulo), Id_Articulo_Padre);

        {
          Se corrige el problema, ya que cuando se agregaba un articulo, grababa la columna 3,
          cuando tenia ke ser la columna 5.
          By Alex
          Fecha: 13/05/2010
        }
        // Actualizo Precio y UltPrecio
        s := 'UPDATE ARTICULO' + ' SET ultprecio=' +
          FloatToStr(StrToFloat(SG1.Cells[5, i])) + ',' + ' precio=' +
          Format('%12.2f', [CostoARt]) + ', subida_cloud=0 ' +
          ' WHERE id_articulo=''' + SG1.Cells[0, i] + '''';
        if (sqlOK) then
          sqlOK := PQueryADO(ModuloBD.qSS3, s, 'e', 'Actualiza articulo')
        else
        begin
          PQueryADO(ModuloBD.qSS3, 'rollback', 'e', 'Actualiza articulo');
          frmGuias.Close;
          ShowMessage
            ('No fue posible realizar la operacion. Favor intentar nuevamente.');
          btn_Grabar.Enabled := True;
          Exit;
        end;
      end
      else
      begin // Else Funcion EsNuevo()
        // Recalculo e Inserto nuevamente

        IdArtModificado := StrToInt(SG1.rows[i].strings[0]);
        if SG1.rows[i].strings[0] = '' then
          Exit;

        CostoPP := RecalculaCPP(IdArtModificado, IdMovGuia); // CPP ACTUALIZADO
        En_stock := StockOculto(IdArtModificado); // STOCK OCULTO

        s := 'select CU.invxcompra, A.impuesto2, A.id_bodega, A.id_artpadre, B.nombre, CI.id_centroingreso '
          + ' from conversion_unid CU, articulo A, cingreso_bodega CI, bodega B '
          + ' where CU.id_articulo = ' + IntToStr(IdArtModificado) +
          ' and CU.id_articulo= A.id_articulo ' +
          ' and CI.id_articulo = A.id_articulo and A.id_bodega=B.id_bodega ' +
          ' and A.id_bodega=CI.id_bodega';
        PQueryADO(ModuloBD.qSS_Q2, s, 'o',
          'Buscando Propiedades Articulo en Edic.Factura');

        Try

          invxcompra := ModuloBD.qSS_Q2.fieldbyname('invxcompra').AsString;
          vBDestino := ModuloBD.qSS_Q2.fieldbyname('nombre').AsString;
          id_centroingreso := ModuloBD.qSS_Q2.fieldbyname
            ('id_centroingreso').AsString;
          impuesto2 := (ModuloBD.qSS_Q2.fieldbyname('impuesto2').asFloat
            / 100) + 1;
          Imp2 := ModuloBD.qSS_Q2.fieldbyname('impuesto2').asFloat / 100;
          id_bodega := ModuloBD.qSS_Q2.fieldbyname('id_bodega').AsString;
          Id_Articulo_Padre := ModuloBD.qSS_Q2.fieldbyname
            ('id_ArtPadre').AsString;
          if (SG1.rows[i].strings[4] = '') then
          begin
            ShowMessage('Falta una propiedad para el artículo: ' + chr(13) +
              SG1.rows[i].strings[1] + chr(13) +
              'Corriga el problema e intentelo nuevamente');
            btn_Grabar.Enabled := True;
            Exit;

          end;

          NuevaCantidad := StrToFloat(SG1.rows[i].strings[4]) *
            StrToFloat(invxcompra);

        except
          // Application.Title:='BACKOFFICE 1.15';
          ShowMessage('Falta una propiedad para el artículo: ' + chr(13) +
            SG1.rows[i].strings[1] + chr(13) +
            'Corriga el problema e intentelo nuevamente');
          btn_Grabar.Enabled := True;
          Exit;
        end;
        PUnitCompra := StrToFloat(SG1.rows[i].strings[4]) *
          StrToFloat(SG1.rows[i].strings[5]);
        PUnitCompra := PUnitCompra - StrToFloat(SG1.rows[i].strings[7]) +
          (StrToFloat(SG1.rows[i].strings[8]) / (1 + Imp2));
        impuesto_temporal := (StrToFloat(SG1.rows[i].strings[4]) *
          StrToFloat(SG1.rows[i].strings[5])) -
          StrToFloat(SG1.rows[i].strings[7]);
        impuesto_temporal := impuesto_temporal * Imp2;
        // PUnitCompra:=PunitCompra + impuesto_temporal;
        valorflete := StrToFloat(SG1.rows[i].strings[9]) / (1 + Imp2);
        try
          PUnitCompra := PUnitCompra / StrToFloat(SG1.rows[i].strings[4]);
        except
          PUnitCompra := PUnitCompra / 1;
        end;

        // PUnitCompra:=PunitCompra / (1 + imp2);
        try
          PUnitCompra := PUnitCompra / StrToFloat(invxcompra);
        except
          PUnitCompra := PUnitCompra / 1;
        end;

        NuevoCPP := (En_stock * CostoPP) +
          (((PUnitCompra + valorflete) * impuesto2) * NuevaCantidad);
        StockRecalculado := En_stock + NuevaCantidad;

        if StockRecalculado = 0 then
          NuevoCPP := NuevoCPP
        else
          NuevoCPP := NuevoCPP / StockRecalculado;

        CostoArtAnt := CostoPP;
        STockArtAnt := FnSaldoArtBod(IdArtModificado, StrToInt(id_bodega));
        SaldoArt := STockArtAnt - FnCantidadAnterior(IdArtModificado,
          invxcompra);
        SaldoArt := SaldoArt + NuevaCantidad; // Nuevo Saldo de la bodega

        // DETMOVART
        s := 'insert into detMovArt (id_mov, id_tipo,nmov,' +
          'id_articulo,PrecioUnit,cant,' + 'enstock,id_bodOrigen,' +
          ' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,CostoUnit,StockAnt,id_bodega,id_centroingreso,borigen,bdestino)'
          + ' values (' + IntToStr(Id_MovEdicion) + ',' + IntToStr(41) + ','
        // EDICION DE LA GUIA
          + txt_NumeroGuia.Text + ',' // NUMERO DE LA GUIA EDITADA
          + IntToStr(IdArtModificado) + ',' + n2bd(PUnitCompra) + ',' +
          n2bd(NuevaCantidad) + ',' + n2bd(StockRecalculado) + ',' // enstock
          + '0,' + id_bodega + ',' + '1,' + Format('%12.2f', [SaldoArt]) + ',' +
          n2bd(NuevaCantidad) + ',' + '0,' +
          Format('%12.2f', [SaldoArt * NuevoCPP]) + ',' +
          Format('%12.2f', [CostoArtAnt]) + ',' + Format('%12.2f', [NuevoCPP]) +
          ',' + Format('%12.2f', [STockArtAnt]) + ',' + id_bodega + ',' +
          StrOKOrNUll(id_centroingreso) + ',''[R]-EditaArt #Guia: ' +
          txt_NumeroGuia.Text + ''',''' + vBDestino + '''' + ')';
        if (sqlOK) then
          sqlOK := PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Edicion de Factura')
        else
        begin
          PQueryADO(ModuloBD.qSS_Q1, 'rollback', 'e', 'Edicion de Factura');
          frmGuias.Close;
          ShowMessage
            ('No fue posible realizar la operacion. Favor intentar nuevamente.');
          btn_Grabar.Enabled := True;
          Exit;
        end;

        // Actualizar PRECIO y ULTPRECIO en articulo
        s := 'update articulo set precio=' + Format('%12.2f', [NuevoCPP]) +
          ', ultprecio=' + SG1.Cells[5, i] + ', subida_cloud=0 ' +
          ' where id_articulo=' + IntToStr(IdArtModificado);
        PQueryADO(ModuloBD.qSS_Q2, s, 'e',
          'Actualiza precio y ultprecio del articulo');

        // Actualiza Stock en la bodega de compra
        s := 'update stock_bodega set subida_cloud=0, cantidad=' +
          n2bd(SaldoArt) + ' where id_articulo = ' + IntToStr(IdArtModificado) +
          ' and id_bodega = ' + id_bodega;
        if (sqlOK) then
          sqlOK := PQueryADO(ModuloBD.qSS_Q2, s, 'e',
            'Actualizando los saldos en bodega compra')
        else
        begin
          PQueryADO(ModuloBD.qSS_Q2, 'rollback', 'e',
            'Actualizando los saldos en bodega compra');
          frmGuias.Close;
          ShowMessage
            ('No fue posible realizar la operacion. Favor intentar nuevamente.');
          btn_Grabar.Enabled := True;
          Exit;
        end;

        // Actualizo CPP_RECALCULADO y STOCK_TOTAL_OCULTO
        s := 'update detmovart set cpp_recalculado = ' +
          Format('%12.2f', [NuevoCPP]) + ',' + ' stock_total_oculto = ' +
          Format('%12.2f', [StockRecalculado]) + ' where id_mov = ' +
          IntToStr(Id_MovEdicion) + ' and id_articulo = ' +
          IntToStr(IdArtModificado);
        if (sqlOK) then
          sqlOK := PQueryADO(ModuloBD.qSS_Q2, s, 'e',
            'Actualizando campos ocultos de la detmovart')
        else
        begin
          PQueryADO(ModuloBD.qSS_Q2, 'rollback', 'e',
            'Actualizando campos ocultos de la detmovart');
          frmGuias.Close;
          ShowMessage
            ('No fue posible realizar la operacion. Favor intentar nuevamente.');
          btn_Grabar.Enabled := True;
          Exit;
        end;

        if (Id_Articulo_Padre <> '') and (Id_Articulo_Padre <> '0') then
          RecalculaArtGenerico(IntToStr(IdArtModificado), Id_Articulo_Padre);
      end; // End del Else EsNuevo()
    end;
  end; // End del FOR

  // Actualizamos en GUIA y Detalle_Guia
  // Se mantiene el codigo original, ya que esto no altera el proceso de Inventario
  // ACTUALIZAR TABLA GUIA
  // *********************
  ModuloBD.qSS_Q2.Close;
  ModuloBD.qSS_Q2.sql.clear;
  ModuloBD.qSS_Q2.sql.Add('UPDATE guia SET ' + ' estado2=1,' + ' desc_porcent='
    + StrOKOrNUll(DescuentoPorcentaje) + ',' + ' desc_monto=' +
    StrOKOrNUll(DescuentoPesos) + ',' + ' recargo_porcent=' +
    StrOKOrNUll(RecargoPorcentaje) + ',' + ' recargo_monto=' +
    StrOKOrNUll(RecargoPesos) + ',' + ' fletetotal=' +
    StrOKOrNUll(Tflete.Caption) + ',' + ' id_mov=' + IntToStr(Id_MovEdicion) +
    ' WHERE id_guia=' + txt_Guia.Text);
  ModuloBD.qSS_Q2.ExecSQL;
  // *********************

  // BORRAR DETALLE DE LA GUIA
  // *************************
  ModuloBD.qSS_Q2.Close;
  ModuloBD.qSS_Q2.sql.clear;
  ModuloBD.qSS_Q2.sql.Add('DELETE FROM detalle_guia WHERE id_guia=' +
    Trim(txt_Guia.Text));
  ModuloBD.qSS_Q2.ExecSQL;
  // *************************

  // GRABAR DETALLE DE LA GUIA CON LOS NUEVOS VALORES DE SG1
  // *******************************************************
  For i := 0 to SG1.RowCount - 1 do
  begin
    If Trim(SG1.Cells[0, i]) <> '' then
    begin
      if (Trim(SG1.Cells[7, i]) <> '0.00') then
        desc := SG1.Cells[7, i]
      else
        desc := '0';
      if (Trim(SG1.Cells[8, i]) <> '0.00') then
        reca := SG1.Cells[8, i]
      else
        reca := '0';
      FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
      if SG1.rows[i].strings[12] = '' then
      Begin
        s := 'select DIAS_VENCIMIENTO from articulo where id_articulo=' +
          SG1.Cells[0, i];
        ModuloBD.qSS_Qlee1.Close;
        ModuloBD.qSS_Qlee1.sql.clear;
        ModuloBD.qSS_Qlee1.sql.Add(s);
        ModuloBD.qSS_Qlee1.Open;
        SG1.rows[i].strings[12] :=
          DateToStr(date() + ModuloBD.qSS_Qlee1.fieldbyname('DIAS_VENCIMIENTO')
          .asinteger);
      End;

      ModuloBD.qSS_Q2.Close;
      ModuloBD.qSS_Q2.sql.clear;
      FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
      Fecha_venc := SG1.rows[i].strings[12];
      dia := copy(Fecha_venc, 1, 2);
      mes := copy(Fecha_venc, 4, 2);
      anno := copy(Fecha_venc, 7, 4);
      Fecha_venc := anno + '-' + mes + '-' + dia;
      s := 'INSERT INTO detalle_guia (ID_GUIA,ID_ARTICULO,' +
        ' CANTIDAD,PRECIO,CANTIDAD2,PRECIO2,DESC_MONTO,fleteunit,desc_porc,RECARGO_MONTO,fecha_vencimiento) '
        + ' VALUES (' + '''' + txt_Guia.Text + ''',' + '''' + SG1.Cells[0, i] +
        ''',' + '''' + SG1.Cells[2, i] + '''' + '''' + SG1.Cells[3, i] + ''',' +
        '''' + SG1.Cells[4, i] + ''',' + '''' + SG1.Cells[5, i] + ''',' +
        StrOKOrNUll(desc) + ',' + '''' + SG1.Cells[9, i] + ''',' + '''' +
        SG1.Cells[6, i] + ''','
      // + StrOKOrNull(reca)+',"'+SG1.Cells[8,i]+'","'+SG1.Rows[i].strings[12]+'")');
        + StrOKOrNUll(reca) + ',''' + Fecha_venc + '''';
      ModuloBD.qSS_Q2.sql.Add('INSERT INTO detalle_guia (ID_GUIA,ID_ARTICULO,' +
        ' CANTIDAD,PRECIO,CANTIDAD2,PRECIO2,DESC_MONTO,fleteunit,desc_porc,RECARGO_MONTO,fecha_vencimiento) '
        + ' VALUES (' + '''' + txt_Guia.Text + ''',' + '''' + SG1.Cells[0, i] +
        ''',' + '''' + SG1.Cells[2, i] + ''',' + '''' + SG1.Cells[3, i] + ''','
        + '''' + SG1.Cells[4, i] + ''',' + '''' + SG1.Cells[5, i] + ''',' +
        StrOKOrNUll(desc) + ',' + '''' + SG1.Cells[9, i] + ''',' + '''' +
        SG1.Cells[6, i] + ''','
        // + StrOKOrNull(reca)+',"'+SG1.Cells[8,i]+'","'+SG1.Rows[i].strings[12]+'")');
        + StrOKOrNUll(reca) + ',''' + Fecha_venc + ''')');
      ModuloBD.qSS_Q2.ExecSQL;
    end;
  end;
  // *******************************************************

  // OPERADOR TRANSACCION
  ModuloBD.qSS_Q2.Close;
  ModuloBD.qSS_Q2.sql.clear;
  ModuloBD.qSS_Q2.sql.Add('select * from operador where login =' + #39 +
    mainform.login + #39);
  ModuloBD.qSS_Q2.Open;
  id_operador := ModuloBD.qSS_Q2.fieldbyname('id_operador').AsString;
  FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
  id_turno := FnSelectTurno;
  ModuloBD.qSS_Q2.sql.clear;
  ModuloBD.qSS_Q2.sql.Add('insert into operador_transaccion' +
    '(id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno)'
    + ' values(' + id_operador + ',' + #39 + mainform.login + #39 + ',' +
    IntToStr(41) + ',' // EDICION DE UNA GUIA
    + txt_NumeroGuia.Text + ',' + #39 + FechaBD(date) + #39 + ',' + #39 +
    ' Edita la GUIA N° ' + txt_NumeroGuia.Text + ' del proveedor ' +
    txt_nombre.Text + #39 + ',' + #39 + TimeToStr(time) + #39 + ',' +
    IntToStr(id_turno) + ')');
  ModuloBD.qSS_Q2.ExecSQL;
  // -----
  {
    if (sqlOK) then
    PQueryADO(ModuloBD.qSS_Q2,'commit','e','Formulario Guia')
    else begin
    PQueryADO(ModuloBD.qSS_Q2,'rollback','e','Formulario Guia');
    FrmGuias.Close;
    showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
    btn_grabar.Enabled:=True;
    exit;
    end;
  }
  Imprimir.click;
  btn_Grabar.Enabled := True;
  // CERRAR FORMULARIO
  // *****************
  for i := 1 to SG1.RowCount - 1 do
  begin
    if SG1.Cells[0, i] <> '' then
      Actualizareceta(Trim(SG1.Cells[0, i]));
  end;

  Close;
  // *****************
end;

// *************************************************************************//
function TfrmGuias.PPP(id_articulo: integer; enstock: real; preciounit: real;
  cant: real): real;
var
  Q1, Q2, P1, P2, PT: real;
  sql: string;
begin
  // *****************************************************************//
  // FUNCION QUE CALCULA EL PRECIO PROMEDIO PONDERADO DE UN ARTICULO  //
  // *****************************************************************//
  // PT  = (Q1 * P1) + (Q2 * P2)                    //
  // PPP = PT / (Q1+Q2)                             //
  // ** Q1 = DETMOVART --> campo enStock    --> buscar el penúltimo  //
  // ** P1 = DETMOVART --> campo costoUnit --> buscar el penúltimo  //
  // ** Q2 = DETMOVART --> campo cantidad   --> buscar el último     //
  // ** P2 = DETMOVART --> campo precioUnit --> buscar el último     //
  // *****************************************************************//

  // ****************** Q1,P1,Q2,P2
  sql := 'SELECT top 1 enstock,costounit FROM detmovart WHERE id_articulo=''' +
    IntToStr(id_articulo) + '''' + ' ORDER BY id_detmovart DESC';

  PQueryADO(ModuloBD.qSS, sql, 'o', 'Consulta detmovart');

  if (ModuloBD.qSS.RecordCount = 1) then
  begin
    Q2 := cant;
    P2 := preciounit;
    Q1 := ModuloBD.qSS.fieldbyname('enstock').asFloat;
    P1 := ModuloBD.qSS.fieldbyname('costounit').asFloat;
  end
  else if (ModuloBD.qSS.RecordCount = 0) then
  begin
    Result := 0;
    Exit;
  end;

  PT := ((Q1 * P1) + (Q2 * P2));

  if (Q1 + Q2) = 0 then
    // result:=((P1 + P2)/2) --- solucion propuesta por jimmy,  Noviembre 2007, antes del viaje a RUSIA de POPOV
    Result := P1
  else
    Result := ((PT) / (Q1 + Q2));

end;

// ********************************************************************************************//
procedure TfrmGuias.FormShow(Sender: TObject);
begin
  _FrmGuias := True;
  pasando := True;
  Inicializa;
  primeraVez := True;
  CargaArticulos;
  Application.ProcessMessages;
  primeraVez := False;
end;

// *************************************************************************//
procedure TfrmGuias.btn_AgregaClick(Sender: TObject);
begin
  NuevoConBoton := True;
  Application.CreateForm(TFrmMArticulos, FrmMArticulos);
  FrmMArticulos.ShowModal;
end;

procedure TfrmGuias.btn_eliminaClick(Sender: TObject);
var
  i, id_articulo_eliminado, id_mov_modificado: integer;
  squery, s: string;
  id_articulo, NuevoId_Mov: integer;
  invxcompra: real;
  bod_origen, bod_destino, valor1, valor2, id_bodega, id_operador: string;
  cpp_anterior, precio_unit, cantidad_eliminada, En_stock, Saldo_en_bodega,
    total_dma, stock_ant: real;
  bodega_origen, bodega_destino, movimiento, id_centro_ingreso, fila: integer;
  impuesto2, CostoArtAnt, CostoARt: real;

begin
  FilPinta := -1;
  ColPinta := -1;
  SG1.Repaint;

  if SG1.rows[SG1.row].strings[0] = '' then
    Exit;

  if MANDA_A_ELIMINAR then
  begin
    If Trim(SG1.Cells[0, SG1.row]) <> '' then
    begin
      for i := SG1.row to SG1.RowCount - 1 do
        SG1.rows[i] := SG1.rows[i + 1];

      if SG1.RowCount > 1 then
        SG1.RowCount := SG1.RowCount - 1;
    end;

    // SI ES LA ULTIMA FILA Y NO TIENE NADA DEJAMOS EN CERO EL TOTAL
    if (SG1.RowCount = 1) and (SG1.Cells[0, 1] = '') then
    begin
      lblT.Caption := '0';
      // primero los dejamos en cero por si se está eliminando filas
      lbl_total.Caption := '0.00';
    end;
    CalcTotales;
    MANDA_A_ELIMINAR := False;
  end
  else if MessageDlg('Está seguro que quiere eliminar ' + SG1.rows[SG1.row]
    .strings[1] + ' ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    // VALIDACIONES: CASO NO EXISTE EL ARTICULO EN LA GUIA ORIGINAL
    If NOT EsNuevo(SG1.rows[SG1.row].strings[0]) then
    begin
      if flag.Caption = '-1' then
        fila := 0
      else
        fila := StrToInt(flag.Caption);

      A_ELIMINAR[fila].id_articulo := StrToInt(SG1.rows[SG1.row].strings[0]);
      A_ELIMINAR[fila].id_mov := StrToInt(eid_mov.Text);

      fila := fila + 1;
      flag.Caption := IntToStr(fila);
    end;

    If Trim(SG1.Cells[0, SG1.row]) <> '' then
    begin
      for i := SG1.row to SG1.RowCount - 1 do
        SG1.rows[i] := SG1.rows[i + 1];

      if SG1.RowCount > 1 then
        SG1.RowCount := SG1.RowCount - 1;
    end;

    // SI ES LA ULTIMA FILA Y NO TIENE NADA DEJAMOS EN CERO EL TOTAL
    if (SG1.RowCount = 1) and (SG1.Cells[0, 1] = '') then
    begin
      lblT.Caption := '0';
      // primero los dejamos en cero por si se está eliminando filas
      lbl_total.Caption := '0.00';
    end;
    CalcTotales;
  end;

end;

// *************************************************************************//
procedure TfrmGuias.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  _FrmGuias := False;
end;

procedure TfrmGuias.FormCreate(Sender: TObject);
begin
  If USA_FECHA_VENCIMIENTO = False Then
  Begin
    SG1.ColWidths[12] := -1;
    Label5.Visible := False;
  End;

end;

// ************************************************************************************//
procedure TfrmGuias.ImprimirClick(Sender: TObject);
var
  s: string;
begin

  s := 'SELECT gu.id_guia, gu.nguia, pr.nombre, gu.id_proveedor, pr.rut,pr.dv, gu.fecha, dg.id_articulo, ar.nombre'
    + ',dg.desc_monto,dg.recargo_monto, dg.cantidad2, dg.precio2,(dg.cantidad2*dg.precio2)'
    + ' as total,dg.fleteunit as flete,gu.fletetotal as totalf,' +
    '((dg.cantidad2*dg.precio2)-dg.desc_monto)*(ar.IMPUESTO2/100) as Ila,' +
    '((dg.cantidad2*(dg.precio2+dg.fleteunit))+dg.recargo_monto-dg.desc_monto)*(ar.IMPUESTO1/100) as Iva '
    + ' FROM articulo ar,detalle_guia dg,guia gu, proveedor pr ' +
    ' where pr.id_proveedor=gu.id_proveedor and ' + ' pr.nombre=''' +
    txt_nombre.Text + '''' + ' and gu.nguia=''' + txt_NumeroGuia.Text +
    ''' and dg.id_guia=gu.id_guia and ar.id_articulo=dg.id_articulo';

  Application.CreateForm(TFrmRptGuiasD, FrmRptGuiasD);

  if USA_FLETE = False then
  begin
    FrmRptGuiasD.QRLabel14.Enabled := False;
    FrmRptGuiasD.QRLabel13.Enabled := False;
    FrmRptGuiasD.QRDBText16.Enabled := False;
    FrmRptGuiasD.QRExpr4.Enabled := False;
    FrmRptGuiasD.QRLabel15.Enabled := False;
    FrmRptGuiasD.QRExpr2.Enabled := False;
  end;

  FrmRptGuiasD.ADOQuery1.Close;
  FrmRptGuiasD.ADOQuery1.sql.clear;
  FrmRptGuiasD.ADOQuery1.sql.Add(s);
  FrmRptGuiasD.ADOQuery1.Open;
  FrmRptGuiasD.ADOTable1.Open;
  FrmRptGuiasD.quickrep1.preview;
end;

// ************************************************************************************//
procedure TfrmGuias.SG1SetEditText(Sender: TObject; ACol, ARow: integer;
  const Value: String);
var
  Cont, j, FilaActual: integer;

  i: integer;
  s: String;

begin
  If articulos_salir then
  begin
    articulos_salir := False;
    Exit;
  end;

  NuevoConBoton := False;
  If Trim(Value) = '' then
    Exit;

  CalcTotales;

end;

// ****************************************************************************//
procedure TfrmGuias.chkActivarCodigoBarraClick(Sender: TObject);
var
  j: integer;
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

// ****************************************************************************//
procedure TfrmGuias.txtCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Ord(Key) = 13 then
  begin
    btnEnterClick(Sender);
    txtCodigo.Text := '';
    txtCodigo.SetFocus;
  end;
end;

// ****************************************************************************//
procedure TfrmGuias.btnEnterClick(Sender: TObject);
var
  sql: string;
  cantidad: string;
  i, Code: integer;
  F: extended;
  NombreArticulo: string;
begin
  if txtCodigo.Text = '' then
  begin
    txtCodigo.SetFocus;
    Exit;
  end;

  // BUSCAR EL CODIGO DE BARRA
  sql := 'SELECT id_articulo, nombre FROM articulo ' +
    'WHERE codigo_barra_ucompra=''' + Trim(txtCodigo.Text) + '''';
  PQueryADO(ModuloBD.qSS_QBarra, sql, 'o', 'Consulta código de barra');
  if ModuloBD.qSS_QBarra.Eof then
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
    NombreArticulo := ModuloBD.qSS_QBarra.fieldbyname('nombre').AsString;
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
  end;

  SG1.row := SG1.RowCount - 1;
  SG1.Col := 0;
  SG1.Cells[SG1.Col, SG1.row] := ModuloBD.qSS_QBarra.fieldbyname
    ('id_articulo').AsString;

  SG1.SetFocus;
  SG1SetEditText(Sender, SG1.Col, SG1.row, '.');

  if cantidad <> '' then
    SG1.Cells[4, SG1.row] := Trim(cantidad);

  // RELLENAR CASILLAS NUEVAS
  SG1.Cells[6, SG1.row] := '0.00';
  SG1.Cells[7, SG1.row] := '0.00';
  SG1.Cells[8, SG1.row] := '0.00';

  // TabulaGrilla;

  CalcTotales;
  Application.ProcessMessages;
  txtCodigo.Text := '';
  txtCodigo.SetFocus;

end;

// ****************************************************************************//
procedure TfrmGuias.FormActivate(Sender: TObject);
begin
  FilPinta := -1;
  ColPinta := -1;
  SG1.ColWidths[2] := -1;
  SG1.RowCount := SG1.RowCount + 1;
  SG1.row := SG1.RowCount - 1;
  SG1.Col := 0;
  SG1.SetFocus;
end;

procedure TfrmGuias.chkIngresarCantidadClick(Sender: TObject);
begin
  txtCodigo.SetFocus;
end;

// *************************************************************************//
procedure TfrmGuias.optDescuentoTotalClick(Sender: TObject);
begin
  txtDescuentoTotal.Enabled := True;
  txtDescuentoTotal.Color := clWhite;
  txtDescuentoTotal.Text := '';
  txtPesosTotal.Text := '';

  txtPesosTotal.Color := clBtnFace;
  txtPesosTotal.Enabled := False;

  // CalcTotales;
  txtDescuentoTotal.SetFocus;
end;

// *************************************************************************//
procedure TfrmGuias.txtDescuentoTotalKeyPress(Sender: TObject; var Key: Char);
var
  i, Code: integer;
begin

  if (Ord(Key) in [13]) then
  begin
    CalcTotales;
    Exit;
  end;

  if not(Ord(Key) in [48 .. 57, 8]) then
  begin
    Key := chr(0);
    Exit;
  end;
end;

// *******************************************************************//
procedure TfrmGuias.optPesosTotalClick(Sender: TObject);
begin
  txtPesosTotal.Enabled := True;
  txtPesosTotal.Color := clWhite;
  txtPesosTotal.Text := '';
  txtDescuentoTotal.Text := '';

  txtDescuentoTotal.Color := clBtnFace;
  txtDescuentoTotal.Enabled := False;

  // CalcTotales;

  txtPesosTotal.SetFocus;
end;

// *******************************************************************//
procedure TfrmGuias.txtPesosTotalKeyPress(Sender: TObject; var Key: Char);
var
  i, Code: integer;
begin
  if (Ord(Key) in [13]) then
  begin
    CalcTotales;
    Exit;
  end;

  if not(Ord(Key) in [48 .. 57, 8]) then
  begin
    Key := chr(0);
    Exit;
  end;
end;

// *******************************************************************//
procedure TfrmGuias.optNingunoClick(Sender: TObject);
var
  i: integer;
begin
  txtDescuentoTotal.Enabled := False;
  txtDescuentoTotal.Color := clBtnFace;
  txtPesosTotal.Enabled := False;
  txtPesosTotal.Color := clBtnFace;
  txtDescuentoTotal.Text := '';
  txtPesosTotal.Text := '';

  for i := 0 to SG1.RowCount - 1 do
  begin
    if SG1.Cells[0, i] <> '' then
    begin
      SG1.Cells[6, i] := '0.00';
      SG1.Cells[7, i] := '0.00';
    end;
  end;

  CalcTotales;
end;

// *******************************************************************//
procedure TfrmGuias.txtRecargoKeyPress(Sender: TObject; var Key: Char);
var
  i, Code: integer;
begin
  if (Ord(Key) in [13]) then
  begin
    CalcTotales;
    Exit;
  end;

  if not(Ord(Key) in [48 .. 57, 8]) then
  begin
    Key := chr(0);
    Exit;
  end;
end;

// *******************************************************************//
procedure TfrmGuias.optPesosClick(Sender: TObject);
begin
  txtRecargo.Enabled := True;
  txtRecargo.Color := clWhite;
  txtRecargo.SetFocus;

  if txtRecargo.Text = '' then
    txtRecargo.Text := '0';

  // btnCalcularClick(Sender);
end;

// *******************************************************************//
procedure TfrmGuias.optPorcentajeClick(Sender: TObject);
begin
  // btnCalcularClick(Sender);
  if txtRecargo.Text = '' then
    txtRecargo.Text := '0';

  txtRecargo.Enabled := True;
  txtRecargo.Color := clWhite;
  txtRecargo.SetFocus;
end;

// *******************************************************************//
procedure TfrmGuias.optNadaClick(Sender: TObject);

var
  i: integer;

begin

  txtRecargo.Text := '';

  txtRecargo.Color := clBtnFace;
  txtRecargo.Enabled := False;
  txtRecargo.Text := '';
  for i := 0 to SG1.RowCount - 1 do
    if SG1.Cells[0, i] <> '' then
      SG1.Cells[8, i] := '0.00';

  CalcTotales;
end;

// *******************************************************************//
procedure TfrmGuias.CargaArticulos;
var
  i, j: integer;
  sql, s, abrev: string;
  ValorDeQ1: string;
label denuevo;
begin
  BorraCeldas;
  ModuloBD.qSS_Q1.sql.clear;
  ModuloBD.qSS_Q1.sql.Add
    ('SELECT d.ID_GUIA,d.ID_ARTICULO,d.CANTIDAD,d.PRECIO,d.CANTIDAD2,d.PRECIO2,'
    + 'a.Nombre,d.DESC_MONTO, d.RECARGO,d.fleteunit,d.fecha_vencimiento,a.dias_vencimiento,'
    + 'd.RECARGO_MONTO,d.desc_porc as porce_des ' +
    'FROM detalle_guia d,articulo a' + ' WHERE d.id_guia = ' + txt_Guia.Text +
    ' AND ' + ' a.id_articulo=d.id_articulo');

  // valorDeQ1:=Q1.Text;    Revisar con Alex
  ModuloBD.qSS_Q1.Open;

  SG1.RowCount := 0;

  // ** RECUPERAR DESCUENTOS Y RECARGOS DE LA GUIA
  sql := 'SELECT desc_porcent, desc_monto, recargo_porcent, recargo_monto FROM guia WHERE id_guia = '''
    + txt_Guia.Text + '''';
  PQueryADO(ModuloBD.qSS, sql, 'o', 'Consulta descuento y recargo');
  if (ModuloBD.qSS.fieldbyname('desc_porcent').AsString <> '') then
  begin
    optDescuentoTotal.Checked := True;
    txtDescuentoTotal.Text := ModuloBD.qSS.fieldbyname('desc_porcent').AsString;
  end;
  if (ModuloBD.qSS.fieldbyname('desc_monto').AsString <> '') then
  begin
    optPesosTotal.Checked := True;
    txtPesosTotal.Text := ModuloBD.qSS.fieldbyname('desc_monto').AsString;
  end;
  if (ModuloBD.qSS.fieldbyname('recargo_porcent').AsString <> '') then
  begin
    optPorcentaje.Checked := True;
    txtRecargo.Text := ModuloBD.qSS.fieldbyname('recargo_porcent').AsString;
  end;
  if (ModuloBD.qSS.fieldbyname('recargo_monto').AsString <> '') then
  begin
    optPesos.Checked := True;
    txtRecargo.Text := ModuloBD.qSS.fieldbyname('recargo_monto').AsString;
  end;
  // ** fin recuperar descuentos

  j := 0;
  While not ModuloBD.qSS_Q1.Eof do
  begin
    FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
    s := ' SELECT' + '  unidad . ABREV ' + ' FROM  articulo ' +
      ' Inner Join  conversion_unid  ON  articulo . ID_ARTICULO  =  conversion_unid . ID_ARTICULO '
      + ' Inner Join  unidad  ON  conversion_unid . ID_UNID_COMPRA  =  unidad . ID_UNIDAD '
      + ' WHERE' + '  articulo . ID_ARTICULO  =  ''' +
      Trim(ModuloBD.qSS_Q1.fieldbyname('id_articulo').AsString) + '''';
    PQueryADO(ModuloBD.qSS, s, 'o',
      'Edición Artículo:seleccionando max secuencia');
    abrev := '';
    if not ModuloBD.qSS.Eof then
      abrev := ModuloBD.qSS.fieldbyname('abrev').AsString;

    SG1.Cells[0, j] := Trim(ModuloBD.qSS_Q1.fieldbyname('id_articulo')
      .AsString);
    SG1.Cells[1, j] := Trim(ModuloBD.qSS_Q1.fieldbyname('Nombre').AsString) +
      ' [' + abrev + ']';
    SG1.Cells[2, j] := Format('%12.2f',
      [ModuloBD.qSS_Q1.fieldbyname('Cantidad').asFloat]);
    SG1.Cells[3, j] := Format('%12.2f',
      [ModuloBD.qSS_Q1.fieldbyname('Precio').asFloat]);
    SG1.Cells[4, j] := Format('%12.2f',
      [ModuloBD.qSS_Q1.fieldbyname('Cantidad2').asFloat]);
    SG1.Cells[5, j] := Format('%12.2f',
      [ModuloBD.qSS_Q1.fieldbyname('Precio2').asFloat]);
    SG1.Cells[6, j] := Format('%12.2f',
      [ModuloBD.qSS_Q1.fieldbyname('porce_des').asFloat]);
    SG1.Cells[7, j] := Format('%12.2f',
      [ModuloBD.qSS_Q1.fieldbyname('desc_monto').asFloat]);
    SG1.Cells[8, j] := Format('%12.2f',
      [ModuloBD.qSS_Q1.fieldbyname('recargo_monto').asFloat]);
    SG1.Cells[9, j] := Format('%12.2f',
      [ModuloBD.qSS_Q1.fieldbyname('fleteunit').asFloat]);
    SG1.Cells[10, j] := Format('%12.2f',
      [ModuloBD.qSS_Q1.fieldbyname('fleteunit').asFloat *
      ModuloBD.qSS_Q1.fieldbyname('Cantidad2').asFloat]);
    SG1.Cells[12, j] := ModuloBD.qSS_Q1.fieldbyname
      ('fecha_vencimiento').AsString;

    if Trim(SG1.Cells[12, j]) = '' then
      SG1.Cells[12, j] :=
        DateToStr(date() + ModuloBD.qSS_Q1.fieldbyname('Dias_vencimiento')
        .asinteger);

    ModuloBD.qSS_Q1.Next;
    inc(j);
    If not ModuloBD.qSS_Q1.Eof then
      SG1.RowCount := SG1.RowCount + 1;

  end;

  ModuloBD.qSS_Q1.sql.clear;
  ModuloBD.qSS_Q1.sql.Add
    (' SELECT p.id_proveedor, p.nombre, p.rut, p.dv, g.fecha, g.id_mov ' +
    ' FROM  guia g left join proveedor p on (g.id_proveedor=p.id_proveedor)' +
    ' WHERE g.id_guia = ' + txt_Guia.Text + '  ' + ' ');
  ModuloBD.qSS_Q1.Open;

  If not ModuloBD.qSS_Q1.Eof then
  begin
    txt_nombre.Text := ModuloBD.qSS_Q1.fieldbyname('nombre').AsString;
    txt_rut.Text := ModuloBD.qSS_Q1.fieldbyname('rut').AsString;
    txt_dv.Text := ModuloBD.qSS_Q1.fieldbyname('dv').AsString;
    cbx_fecha.date := ModuloBD.qSS_Q1.fieldbyname('fecha').asdatetime;
    eid_mov.Text := ModuloBD.qSS_Q1.fieldbyname('id_mov').AsString;
  end;

denuevo:
  For i := 0 to (SG1.RowCount - 1) do
  begin
    if Trim(SG1.Cells[0, i]) = '' then
    begin
      SG1.RowCount := SG1.RowCount - 1;
      goto denuevo;
    end;
  end;

  // ------- copiar en sg2 el contenido de sg1
  Application.ProcessMessages;

  SG2.RowCount := SG1.RowCount + 1;
  For i := 0 to (SG1.RowCount - 1) do
  begin
    SG2.Cells[0, i] := SG1.Cells[0, i];
    SG2.Cells[1, i] := SG1.Cells[1, i];
    SG2.Cells[4, i] := SG1.Cells[4, i];
    SG2.Cells[5, i] := SG1.Cells[5, i];
    SG2.Cells[6, i] := SG1.Cells[6, i];
    SG2.Cells[7, i] := SG1.Cells[7, i];
    SG2.Cells[8, i] := SG1.Cells[8, i];
    SG2.Cells[9, i] := SG1.Cells[9, i];
    SG2.Cells[10, i] := SG1.Cells[10, i];
    SG2.Cells[11, i] := SG1.Cells[11, i];

  end;

  // se debe dejar la ultima fila en blanco en SG2
  SG2.Cells[0, i] := '';
  SG2.Cells[1, i] := '';
  SG2.Cells[4, i] := '';
  SG2.Cells[5, i] := '';
  SG2.Cells[6, i] := '';
  SG2.Cells[7, i] := '';
  SG2.Cells[8, i] := '';
  SG2.Cells[9, i] := '';
  SG2.Cells[10, i] := '';
  SG2.Cells[11, i] := '';

  CalcTotales;

end;
// ****************************************************************************//

procedure TfrmGuias.txtDescuentoTotalExit(Sender: TObject);
var
  i, Code: integer;
begin
  if optDescuentoTotal.Checked = True then
  begin
    if Trim(txtDescuentoTotal.Text) = '' then
      txtDescuentoTotal.Text := '0';

    if StrToInt(txtDescuentoTotal.Text) > 100 then
    begin
      Application.Title := 'Advertencia';
      ShowMessage(' El descuento no puede ser superior a 100 %');
      txtDescuentoTotal.Text := '0';
      Exit;
    end;

  end;
  for i := 0 to SG1.RowCount - 1 do
    if SG1.rows[i].strings[0] <> '' then
    begin
      SG1.row := i;
      SG1.Col := 0;
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
    end;

  // if Trim(txtDescuentoTotal.Text) <> '' then
  // begin
  CalcTotales;
  // Exit;
  // end;
end;

procedure TfrmGuias.txtPesosTotalExit(Sender: TObject);
begin
  if Trim(txtPesosTotal.Text) <> '' then
  begin
    CalcTotales;
    Exit;
  end;
end;

procedure TfrmGuias.txtRecargoExit(Sender: TObject);
var
  i: integer;
begin

  if optPorcentaje.Checked = True then
  begin
    if StrToInt(txtRecargo.Text) > 100 then
    begin
      Application.Title := 'Advertencia';
      ShowMessage(' El recargo no puede ser superior a 100 %');
      txtRecargo.Text := '0';
      Exit;
    end;

  end;

  for i := 0 to SG1.RowCount - 1 do
    if SG1.rows[i].strings[0] <> '' then
    begin
      SG1.row := i;
      SG1.Col := 0;
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
      SendKeys('{TAB}', False);
    end;

  // if Trim(txtRecargo.Text) <> '' then
  // begin
  CalcTotales;
  // Exit;
  // end;
end;

procedure TfrmGuias.SG1Click(Sender: TObject);
Var
  id, ila, Iva, ult_precio, s, ucompra, ureceta: String;
  utilizable, cantidad: real;
begin
  if USA_DESPERDICIO = True then
  Begin
    if (SG1.row >= 0) and (SG1.rows[SG1.row].strings[0] <> '') then
    Begin
      s := 'select id_Articulo,impuesto1,impuesto2,precio from articulo where id_articulo='
        + SG1.rows[SG1.row].strings[0];
      PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'ID_LOCAL OC: WebService');

      ila := ModuloBD.qSS_Q1.fieldbyname('impuesto2').AsString;
      Iva := ModuloBD.qSS_Q1.fieldbyname('impuesto1').AsString;
      ult_precio := ModuloBD.qSS_Q1.fieldbyname('precio').AsString;
      id := ModuloBD.qSS_Q1.fieldbyname('id_articulo').AsString;

      s := 'select cu.INVXUTILIZABLE as usa,u.ABREV as unid,' +
        'u2.NOMBRE as compra,u3.nombre as receta ' +
        'from conversion_unid cu,unidad u,unidad u2, unidad u3 ' +
        'where cu.ID_UNID_INVENTARIO=u.ID_UNIDAD and cu.ID_UNID_COMPRA=u2.ID_UNIDAD '
        + 'and cu.ID_UNID_RECETA=u3.ID_UNIDAD ' + 'and cu.id_articulo=' +
        SG1.rows[SG1.row].strings[0];
      PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'ID_LOCAL OC: WebService');
      if Trim(SG1.rows[SG1.row].strings[4]) = '' then
        cantidad := 0
      Else
        cantidad := StrToFloat(SG1.rows[SG1.row].strings[4]);

      utilizable := ModuloBD.qSS_Q1.fieldbyname('usa').asFloat * cantidad;
      ucompra := ModuloBD.qSS_Q1.fieldbyname('compra').AsString;
      ureceta := ModuloBD.qSS_Q1.fieldbyname('receta').AsString;
      SG1.ShowHint := True;
      SG1.Hint := 'Articulo : ' + id + chr(13) + 'Costo : ' + ult_precio +
        chr(13) + 'Iva : ' + Iva + chr(13) + 'Ila : ' + ila + chr(13) +
        'Unidad Inv : ' + ModuloBD.qSS_Q1.fieldbyname('unid').AsString + chr(13)
        + 'Utilizable : ' + FloatToStr(utilizable) + chr(13) + 'Unid. Compra : '
        + ucompra + chr(13) + 'Unid. Receta : ' + ureceta;
    End;
  End;
end;

procedure TfrmGuias.SG1DrawCell(Sender: TObject; ACol, ARow: integer;
  Rect: TRect; State: TGridDrawState);
begin
  if (ARow = FilPinta) then
  begin
    SG1.Canvas.Brush.Color := ClRed;
    SG1.Canvas.FillRect(SG1.CellRect(ACol, FilPinta));
  end;
end;

procedure TfrmGuias.SG1GetEditMask(Sender: TObject; ACol, ARow: integer;
  var Value: string);
begin
  if ACol = 12 then
    Value := '####-##-##';

end;

end.
