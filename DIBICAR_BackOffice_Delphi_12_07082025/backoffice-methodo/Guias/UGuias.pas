unit UGuias;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, Db, StdCtrls, ExtCtrls, DBGrids, Buttons, ufrmutilitarios,
  ComCtrls, Sndkey32, AdvObj, BaseGrid, AdvGrid, AdvSprd, AdvCGrid,
  AdvCustomFilterPanel, AdvDBFilterPanel, Data.Win.ADODB, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, dxUIAClasses, cxLookAndFeels,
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

  TfrmGuias = class(TForm)
    Q1: TADOQuery;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    btn_Grabar: TcxButton;
    txt_Guia: TEdit;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    btn_Agrega: TcxButton;
    txt_NumeroGuia: TEdit;
    Label9: TLabel;
    btn_Salir: TcxButton;
    GroupBox1: TGroupBox;
    txt_nombre: TEdit;
    Label_nombre: TLabel;
    label_rut: TLabel;
    txt_rut: TEdit;
    txt_dv: TEdit;
    Label10: TLabel;
    btn_elimina: TcxButton;
    cbx_fecha: TDateTimePicker;
    Label11: TLabel;
    Qlee1: TADOQuery;
    Qguia: TADOQuery;
    eid_mov: TEdit;
    Qguiaid_guia: TIntegerField;
    Label12: TLabel;
    grpCodigoBarra: TGroupBox;
    lblCodigo: TLabel;
    txtCodigo: TEdit;
    btnEnter: TcxButton;
    chkIngresarCantidad: TCheckBox;
    chkActivarCodigoBarra: TCheckBox;
    QBarra: TADOQuery;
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
    Q2: TADOQuery;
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
    Imprimir: TcxButton;
    QShowFactura: TADOQuery;
    QlockFactura: TADOQuery;
    Panel1: TPanel;
    Label29: TLabel;
    Label3: TLabel;
    Label23: TLabel;
    Label25: TLabel;
    Label28: TLabel;
    Label30: TLabel;
    Tflete: TLabel;
    Label5: TLabel;
    memartborrar: TFDMemTable;
    memartborrarcodart: TStringField;
    memartborrarcant: TFloatField;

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
    procedure SG1SelectCell(Sender: TObject; ACol, ARow: integer;
      var CanSelect: Boolean);
  private
    { Private declarations }
    function ValidarEdicionGuia: Boolean;
    function PPP(id_articulo: integer; enstock: real; preciounit: real;
      cant: real): real;
  public
    { Public declarations }
    sTipo: string;
    NuevoConBoton: Boolean;
    articulos_salir: Boolean;
    primeraVez: Boolean;
    DETMOVART: array [0 .. 500] of ParaInsertarDetMovArt;
    STOCKBODEGA: array [0 .. 500] of ParaUpdatearStockBodega;
    A_ELIMINAR: array [0 .. 500] of NuevoEstiloEliminaLinea;
    function LastId: integer;
    function LogGuia(squery, detalle: string): Boolean;

  end;

var
  frmGuias: TfrmGuias;
  pasando: Boolean;
  CostoPP, En_stock, NuevoCPP, StockRecalculado, NuevaCantidad, SaldoArt,
    STockArtAnt: real;
  impuesto_temporal: real;
  FilPinta, ColPinta: integer;
  MANDA_A_ELIMINAR: Boolean;
  editada, bimprimir: Boolean;

implementation

uses UFrmMArticulos, UFormMGuia, Main, shared, DmBD, UFrmRptGuiasD,
  FrmAlertaInvPausado;

{$R *.DFM}

var
  validomonto: Boolean;
  valido_tab: Boolean;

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

function TfrmGuias.LastId: integer;
begin
  result := 0;
  moduloBd.qSS1.close;
  moduloBd.qSS1.sql.Text := 'select IDENT_CURRENT(' + QuotedStr('guia') +
    ') as lastid';
  moduloBd.qSS1.open;
  result := moduloBd.qSS1.fieldbyname('lastid').AsInteger;

end;

function TfrmGuias.LogGuia(squery, detalle: string): Boolean;
Var
  ArchLog: TextFile;
  NombreLog: String;
begin

  NombreLog := ExtractFilePath(ParamStr(0)) + 'LogGUIA.txt';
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

Function TfrmGuias.ExisteCambio(id: string): Boolean;
var
  i: integer;
  Precio1, Cant1, Precio2, Cant2: string;
begin

   i := 0;

   while i <= SG2.RowCount - 1 do begin

      if Trim(id) = Trim(SG2.rows[i].strings[0]) then begin

         Precio1 := SG2.rows[i].strings[5];
         Cant1   := SG2.rows[i].strings[4];
         i       := SG2.RowCount + 1;

      end;

      i := i + 1;

   end;

   i := 0;

   while i <= SG1.RowCount - 1 do begin

      if Trim(id) = Trim(SG1.rows[i].strings[0]) then begin

         Precio2 := SG1.rows[i].strings[5];
         Cant2   := SG1.rows[i].strings[4];
         i       := SG1.RowCount + 1;

      end;

      i := i + 1;

   end;

   if   (Precio1 = Precio2) and (Cant1 = Cant2)
   then result := False
   else result := True;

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
    result := False
  else
    result := True;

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
      CantAnt := StrToFloatdef(SG2.rows[i].strings[4], 0) *
        StrToFloatdef(invxcompra, 0);
    end;

  result := CantAnt;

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
    + '"' + DateToStr(date) + '",' + '"Traspaso de A.Hijo Guía#' +
    txt_NumeroGuia.Text + 'A.Padre ' + Id_Art_Padre + '")';
  PQueryADO(moduloBd.qSS, s, 'e', 'Generando Movimiento en MovArt');

  s := 'select last_insert_id() as ultimo';
  PQueryADO(moduloBd.qSS, s, 'o', 'Generando Movimiento en MovArt');
  Id_Mov_ArtPadre := moduloBd.qSS.fieldbyname('ultimo').AsInteger;
  // ------------------------------------------------

  // Bodega de Merma
  s := 'select id_bodega from bodega where merma=1';
  PQueryADO(moduloBd.qSS, s, 'o', 'Buscando Bodega de Mermas');
  If moduloBd.qSS.Eof then
    BodegaMerma := '0'
  else
    BodegaMerma := moduloBd.qSS.fieldbyname('id_bodega').AsString;
  // -----------------------------------------------------

  s := 'select id_bodega, cantidad from stock_bodega where id_articulo = ' +
    Id_Art_Hijo + ' and cantidad > 0';
  PQueryADO(moduloBd.qSS, s, 'o', 'buscando bodegas donde este el art. hijo');
  while not moduloBd.qSS.Eof do
  begin
    Cant_a_Transferir := moduloBd.qSS.fieldbyname('cantidad').AsString;
    id_bodega_Tmp := moduloBd.qSS.fieldbyname('id_bodega').AsString;

    // Nombre Bodega Tmp
    s := 'select nombre from bodega where id_bodega = ' + id_bodega_Tmp;
    PQueryADO(moduloBd.qSS3, s, 'o', 'Nombre Bodega');
    Nombre_Bodega := moduloBd.qSS3.fieldbyname('nombre').AsString;

    // Calculos Art.Hijo
    // Costo_Articulo
    squery := 'select max(id_mov) as maximo from detmovart where id_articulo="'
      + Id_Art_Hijo + '"';
    PQueryADO(moduloBd.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    If Trim(moduloBd.qSS3.fieldbyname('maximo').AsString) <> '' then
    begin
      squery := 'select CostoUnit from detmovart where id_mov="' +
        Trim(moduloBd.qSS3.fieldbyname('maximo').AsString) +
        '" and id_articulo = "' + Id_Art_Hijo + '"';
      PQueryADO(moduloBd.qSS3, squery, 'o',
        'Edición Artículo:seleccionando max secuencia');
      if (moduloBd.qSS3.fieldbyname('CostoUnit').asFloat <> 0) then
        Costo_Art := moduloBd.qSS3.fieldbyname('CostoUnit').AsString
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
    PQueryADO(moduloBd.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(moduloBd.qSS3.Eof) then
      Saldo_Art := moduloBd.qSS3.fieldbyname('saldo').AsString
    else
      Saldo_Art := '0';

    // Saldo total en bodegas
    squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Hijo + ' and  id_bodega <> ' + BodegaMerma;
    PQueryADO(moduloBd.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(moduloBd.qSS3.Eof) then
      Saldo_en_bodegas := moduloBd.qSS3.fieldbyname('saldo').AsString
    else
      Saldo_en_bodegas := '0';

    // variables para DetMovArt
    Stock_ArtAnt := Saldo_Art;
    Saldo_Art := FloatToStr
      ((StrToFloatdef(Saldo_Art, 0) - StrToFloatdef(Cant_a_Transferir, 0)));
    Costo_ArtAnt := Costo_Art;
    PUnitCompra := Costo_Art;
    En_stock := FloatToStr(StrToFloatdef(Saldo_en_bodegas, 0) -
      StrToFloatdef(Stock_ArtAnt, 0));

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
      + Format('%12.2f', [StrToFloatdef(Saldo_Art, 0) * StrToFloatdef(Costo_Art,
      0)]) + ',' + Format('%12.2f', [StrToFloatdef(Costo_ArtAnt, 0)]) + ',' +
      Format('%12.2f', [StrToFloatdef(Stock_ArtAnt, 0)]) + ',' +
      Format('%12.2f', [StrToFloatdef(Costo_Art, 0)]) +
      ',1,"TRANSF.ART.GENERICO","' + Nombre_Bodega + '")';
    PQueryADO(moduloBd.qSS3, squery, 'e', 'Transferencia: bodega Origen');
    // Fin DetMovArt

    // Actualizamos Stock en Stock_bodega del Art.Hijo
    s := 'update stock_bodega set subida_cloud=0, cantidad = ' + Saldo_Art +
      ' where id_articulo = ' + Id_Art_Hijo + ' and id_bodega = ' +
      id_bodega_Tmp;
    PQueryADO(moduloBd.qSS3, s, 'e',
      'updateando los stock bodega del articulo hijo');

    // -------------------------------------------------------------------------------

    // Calculos Art.Padre
    // updateo los stock bodega del Art.Padre
    s := 'select id_bodega from articulo where id_articulo = ' + Id_Art_Padre;
    PQueryADO(moduloBd.qSS3, s, 'o', 'buscando bodega compra articulo padre');
    Id_Bodega_Compra := moduloBd.qSS3.fieldbyname('id_bodega').AsString;
    // Bodega compra Art.Padre

    // Nombre Bodega Compra
    s := 'select nombre from bodega where id_bodega = ' + Id_Bodega_Compra;
    PQueryADO(moduloBd.qSS3, s, 'o', 'Nombre Bodega');
    Nombre_Bodega := moduloBd.qSS3.fieldbyname('nombre').AsString;

    // Costo_Articulo
    squery := 'select max(id_mov) as maximo from detmovart where id_articulo="'
      + Id_Art_Padre + '"';
    PQueryADO(moduloBd.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    If Trim(moduloBd.qSS3.fieldbyname('maximo').AsString) <> '' then
    begin
      squery := 'select CostoUnit from detmovart where id_mov="' +
        Trim(moduloBd.qSS3.fieldbyname('maximo').AsString) +
        '" and id_articulo = "' + Id_Art_Padre + '"';
      PQueryADO(moduloBd.qSS3, squery, 'o',
        'Edición Artículo:seleccionando max secuencia');
      if (moduloBd.qSS3.fieldbyname('CostoUnit').asFloat <> 0) then
        Costo_Art := moduloBd.qSS3.fieldbyname('CostoUnit').AsString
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
    PQueryADO(moduloBd.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(moduloBd.qSS3.Eof) then
      Saldo_Art := moduloBd.qSS3.fieldbyname('saldo').AsString
    else
      Saldo_Art := '0';

    // Saldo total en bodegas
    squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Padre + ' and  id_bodega <> ' + BodegaMerma;
    PQueryADO(moduloBd.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(moduloBd.qSS3.Eof) then
      Saldo_en_bodegas := moduloBd.qSS3.fieldbyname('saldo').AsString
    else
      Saldo_en_bodegas := '0';

    // variables para DetMovArt
    Stock_ArtAnt := Saldo_Art;
    Saldo_Art := FloatToStr
      ((StrToFloatdef(Saldo_Art, 0) + StrToFloatdef(Cant_a_Transferir, 0)));
    Costo_ArtAnt := Costo_Art;
    PUnitCompra := Costo_Art;
    En_stock := FloatToStr(StrToFloatdef(Saldo_en_bodegas, 0) +
      StrToFloatdef(Cant_a_Transferir, 0));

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
      + Format('%12.2f', [StrToFloatdef(Saldo_Art, 0) * StrToFloatdef(Costo_Art,
      0)]) + ',' + Format('%12.2f', [StrToFloatdef(Costo_ArtAnt, 0)]) + ',' +
      Format('%12.2f', [StrToFloatdef(Stock_ArtAnt, 0)]) + ',' +
      Format('%12.2f', [StrToFloatdef(Costo_Art, 0)]) +
      ',1,"TRANSF.ART.GENERICO","' + Nombre_Bodega + '")';
    PQueryADO(moduloBd.qSS3, squery, 'e', 'Transferencia: bodega Origen');
    // Fin DetMovArt

    // Actualizamos los Stock en Art.Padre
    s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad + ' +
      Cant_a_Transferir + ' where id_articulo = ' + Id_Art_Padre +
      ' and id_bodega = ' + Id_Bodega_Compra;
    PQueryADO(moduloBd.qSS3, s, 'e', 'actualizando bodega compra Art.Padre');

    moduloBd.qSS.Next;
  end;

end;

procedure TfrmGuias.BorraCeldas;
var
  i: integer;
begin
  For i := 0 to SG1.RowCount - 1 do
    SG1.rows[i].clear;

  SG1.RowCount := 0;

  For i := 0 to SG2.RowCount - 1 do
    SG2.rows[i].clear;

  SG2.RowCount := 0;

end;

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

procedure TfrmGuias.CalcTotales;
var
  j, i: integer;
  total: real;
  suma, resu: real;
  porcentaje: string;
  ila, Iva, cantidad, precio, FleteU, sumaimp1, sumaimp2, impuesto, SubTotal,
    recargo, impuesto2, cant, punit, desc, fleteT: real;
  recargo_total, total_neto, total_iva, total_ila, Ttotal, totflete, fleteg,
    descg, pdescg: real;
  sql, s: string;

begin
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
      Q1.close;
      Q1.sql.clear;
      Q1.sql.Add(s);
      Q1.open;

      if SG1.Cells[6, j] = '' then
        SG1.Cells[7, j] := '0'
      Else
      begin
        // BY HSB sin este if no deja editar el dto por monto
        if not optNinguno.Checked then
        begin
          SG1.Cells[7, j] := Format('%12.2f',
            [((StrToFloatdef(SG1.Cells[4, j], 0) * StrToFloatdef(SG1.Cells[5,
            j], 0)) / 100) * StrToFloatdef(SG1.Cells[6, j], 0)]);

        end;
      end;
      if SG1.Cells[7, j] = '' then
        desc := 0.00
      Else
        desc := StrToFloatdef(SG1.Cells[7, j], 0);

      suma := 0.00;
      if (Trim(txtRecargo.Text) <> '') and (optPesos.Checked) then
      begin
        for i := 0 to SG1.RowCount - 1 do
        begin
          if (SG1.Cells[4, i] <> '') and (SG1.Cells[0, i] <> '') then
          begin
            cantidad := StrToFloatdef(SG1.Cells[4, i], 0);

            if Trim(SG1.Cells[5, i]) = '' then
              precio := 0.00
            Else
              precio := StrToFloatdef(SG1.Cells[5, i], 0);

            suma := suma + (cantidad * precio);
          end;
        end; // Fin FOR

        recargo_total := StrToFloatdef(txtRecargo.Text, 0) / suma;
        for i := 0 to SG1.RowCount - 1 do
          if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') then
            SG1.Cells[8, i] :=
              Format('%12.2f',
              [(StrToFloatdef(SG1.Cells[4, i], 0) * StrToFloatdef(SG1.Cells[5,
              i], 0)) * (recargo_total)]);
      end; // FIN if

      if (Trim(txtRecargo.Text) <> '') and (optPorcentaje.Checked) then
      begin
        recargo_total := StrToFloatdef(txtRecargo.Text, 0) / 100;
        for i := 0 to SG1.RowCount - 1 do
          if (SG1.Cells[2, i] <> '') and (SG1.Cells[3, i] <> '') then
            SG1.Cells[8, i] :=
              Format('%12.2f',
              [(StrToFloatdef(SG1.Cells[4, i], 0) * StrToFloatdef(SG1.Cells[5,
              i], 0)) * (recargo_total)]);
      end; // Fin IF

      if SG1.Cells[8, j] <> '' then
        recargo := StrToFloatdef(SG1.Cells[8, j], 0)
      Else
        recargo := 0.00;

      impuesto := Q1.fieldbyname('impuesto1').asFloat / 100;
      impuesto2 := Q1.fieldbyname('impuesto2').asFloat / 100;

      if Trim(SG1.Cells[5, j]) = '' then
        SG1.Cells[5, j] := '0.0';

      if Trim(SG1.Cells[10, j]) = '' then
        SG1.Cells[10, j] := '0.0';

      /// CANTIDAD * PRECIO MENOS DESCUENTO
      SubTotal := (StrToFloatdef(SG1.Cells[4, j], 0) *
        StrToFloatdef(SG1.Cells[5, j], 0)) - desc;
      Iva := (SubTotal + recargo + StrToFloatdef(SG1.Cells[10, j], 0))
        * impuesto;
      ila := (SubTotal) * impuesto2;

      /// TOTAl (PRECIO+DESCUENTO) + RECARGO
      SG1.Cells[11, j] := Format('%12.2f', [(SubTotal + recargo)]);

      total_neto := total_neto + SubTotal + recargo;
      total_iva := total_iva + Iva;
      total_ila := total_ila + ila;
      totflete := totflete + StrToFloatdef(SG1.Cells[10, j], 0);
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

procedure TfrmGuias.SG1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
Var
  s: String;
  CuentaArticulos, i: integer;
  IdArtIngresado: string;
begin

  if (Key in [VK_TAB]) then
    valido_tab := True
  else
    valido_tab := False;

  If (SG1.Col = 0) and (Key in [VK_TAB]) and (SG1.Cells[1, SG1.row] = '') then
  begin
    Q1.sql.clear;
    FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
    s := ' SELECT' +
      ' articulo.flete,articulo.id_articulo,articulo.nombre,articulo.precio,articulo.ultprecio,articulo.dias_vencimiento,  unidad . ABREV '
      + ' FROM  articulo ' +
      ' Inner Join  conversion_unid  ON  articulo . ID_ARTICULO  =  conversion_unid . ID_ARTICULO '
      + ' Inner Join  unidad  ON  conversion_unid . ID_UNID_COMPRA  =  unidad . ID_UNIDAD '
      + ' WHERE' + '  articulo . ID_ARTICULO  =  ''' + SG1.Cells[0, SG1.row] +
      ''' and  articulo . activo =1 ';

    Q1.sql.Add(s);
    Q1.open;

    If not Q1.Eof then
    begin
      IdArtIngresado := Q1.fieldbyname('id_articulo').AsString;
      SG1.Cells[0, SG1.row] := Q1.fieldbyname('id_articulo').AsString;
      SG1.Cells[1, SG1.row] := Q1.fieldbyname('nombre').AsString + ' [' +
        Q1.fieldbyname('abrev').AsString + ']';
      SG1.Cells[2, SG1.row] := '0.00';
      SG1.Cells[3, SG1.row] := '0.00';

      if memartborrar.Locate('codart', SG1.Cells[0, SG1.row], []) then
        memartborrar.Delete;
      {
        Aqui le asigna un 1... eso esta malo
        05/11/2020
        by A.N.
      }
      if SG1.Cells[4, SG1.row] = '' then
        SG1.Cells[4, SG1.row] := '1';

      if USA_FLETE = False then
        SG1.Cells[9, SG1.row] := '0.00'
      else
        SG1.Cells[9, SG1.row] := Q1.fieldbyname('flete').AsString;

      {
      if SG1.Cells[12, SG1.row] = '' then
        SG1.Cells[12, SG1.row] :=
          DateToStr(date() + Q1.fieldbyname('Dias_vencimiento').AsInteger);
      }

      SG1.Cells[12, SG1.row] := '';

      SG1.Cells[10, SG1.row] := FloatToStr(Q1.fieldbyname('flete').AsInteger *
        StrToFloatdef(SG1.Cells[4, SG1.row], 0));
      SG1.Cells[5, SG1.row] :=
        Format('%12.2f', [Q1.fieldbyname('ultprecio').asFloat]);

      SG1.Col := 3;
    end;

    CuentaArticulos := 0;
    for i := 0 to SG1.RowCount - 1 do
      if SG1.Cells[0, i] = IdArtIngresado then
        CuentaArticulos := CuentaArticulos + 1;

    if CuentaArticulos > 1 then
    begin
      ShowMessage('El artículo recien ingresado, ya existe en la lista!');
      SG1.Cells[0, SG1.RowCount - 1] := '';
      SG1.Cells[1, SG1.RowCount - 1] := '';
      SG1.Cells[2, SG1.RowCount - 1] := '';
      SG1.Cells[3, SG1.RowCount - 1] := '';
      SG1.Cells[4, SG1.RowCount - 1] := '';
      SG1.Cells[5, SG1.RowCount - 1] := '';
      SG1.Cells[6, SG1.RowCount - 1] := '';
      SG1.Cells[7, SG1.RowCount - 1] := '';
      SG1.Cells[8, SG1.RowCount - 1] := '';
      SG1.Cells[9, SG1.RowCount - 1] := '';
      SG1.Cells[10, SG1.RowCount - 1] := '';
      SG1.Cells[11, SG1.RowCount - 1] := '';
      SG1.Cells[12, SG1.RowCount - 1] := '';
      Exit;
    end;
    CalcTotales; { SOLO PARA PROBAR }
  end;

  If (SG1.Col = 1) and (Key in [VK_TAB]) and (SG1.Cells[0, SG1.row] = '') then
  begin
    Q1.sql.clear;
    Q1.sql.Add
      ('SELECT id_articulo,nombre,precio,ultprecio,flete,dias_vencimiento FROM articulo WHERE nombre='''
      + SG1.Cells[1, SG1.row] + '''');
    Q1.open;

    If Q1.RecordCount = 1 then
    begin
      FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
      IdArtIngresado := Q1.fieldbyname('id_articulo').AsString;
      SG1.Cells[0, SG1.row] := Q1.fieldbyname('id_articulo').AsString;
      SG1.Cells[1, SG1.row] := Q1.fieldbyname('nombre').AsString;
      //SG1.Cells[12, SG1.row] := DateToStr(date() + Q1.fieldbyname('dias_vencimiento').AsInteger);
      SG1.Cells[12, SG1.row] := '';
      SG1.Cells[2, SG1.row] := '0.00';
      SG1.Cells[3, SG1.row] := '0.00';

      if memartborrar.Locate('codart', SG1.Cells[0, SG1.row], []) then
        memartborrar.Delete;

      if SG1.Cells[4, SG1.row] = '' then
        SG1.Cells[4, SG1.row] := '1';

      if USA_FLETE = False then
        SG1.Cells[9, SG1.row] := '0.00'
      else
        SG1.Cells[9, SG1.row] := Q1.fieldbyname('flete').AsString;

      SG1.Cells[10, SG1.row] := FloatToStr(Q1.fieldbyname('flete').AsInteger *
        StrToFloatdef(SG1.Cells[4, SG1.row], 0));
      SG1.Cells[5, SG1.row] :=
        Format('%12.2f', [Q1.fieldbyname('ultprecio').asFloat]);

      SG1.Col := 3;

      CuentaArticulos := 0;
      for i := 0 to SG1.RowCount - 1 do
        if SG1.Cells[0, i] = IdArtIngresado then
          CuentaArticulos := CuentaArticulos + 1;

      if CuentaArticulos > 1 then
      begin
        ShowMessage('El artículo recien ingresado, ya existe en la lista!');
        SG1.Cells[0, SG1.RowCount - 1] := '';
        SG1.Cells[1, SG1.RowCount - 1] := '';
        SG1.Cells[2, SG1.RowCount - 1] := '';
        SG1.Cells[3, SG1.RowCount - 1] := '';
        SG1.Cells[4, SG1.RowCount - 1] := '';
        SG1.Cells[5, SG1.RowCount - 1] := '';
        SG1.Cells[6, SG1.RowCount - 1] := '';
        SG1.Cells[7, SG1.RowCount - 1] := '';
        SG1.Cells[8, SG1.RowCount - 1] := '';
        SG1.Cells[9, SG1.RowCount - 1] := '';
        SG1.Cells[10, SG1.RowCount - 1] := '';
        SG1.Cells[11, SG1.RowCount - 1] := '';
        SG1.Cells[12, SG1.RowCount - 1] := '';
        Exit;
      end;
      CalcTotales; { SOLO PARA PROBAR }

    end
    else
    begin
      if SG1.Cells[1, SG1.row] <> '' then
      begin
        Application.CreateForm(TFrmMArticulos, FrmMArticulos);
        { Inhabilitando botones del MENU }

        // 14/09/2023
        VALIDA_SINICIAL := True;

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

          VALIDA_SINICIAL := False;
          FrmMArticulos.Nuevo.Enabled := True;
          FrmMArticulos.Editar.Enabled := False;
          FrmMArticulos.Borrar.Enabled := False;
          FrmMArticulos.Nuevo1.Enabled := True;
          FrmMArticulos.Editar1.Enabled := False;
          FrmMArticulos.Borrar1.Enabled := False;

        end;
        { ------------------------------------ }
        FrmMArticulos.EPatron.Text := SG1.Cells[1, SG1.row];
        FrmMArticulos.ShowModal;
        IdArtIngresado := FrmMArticulos.qSS_QARtid_articulo.AsString;
      end;
    end;
  end;

  // BY HSB para que no deje ingresar si ya existe el articulo por nombre
  CuentaArticulos := 0;
  for i := 0 to SG1.RowCount - 1 do
    if SG1.Cells[0, i] = IdArtIngresado then
      CuentaArticulos := CuentaArticulos + 1;

  if CuentaArticulos > 1 then
  begin
    ShowMessage('El artículo recien ingresado, ya existe en la lista!');
    SG1.Cells[0, SG1.RowCount - 1] := '';
    SG1.Cells[1, SG1.RowCount - 1] := '';
    SG1.Cells[2, SG1.RowCount - 1] := '';
    SG1.Cells[3, SG1.RowCount - 1] := '';
    SG1.Cells[4, SG1.RowCount - 1] := '';
    SG1.Cells[5, SG1.RowCount - 1] := '';
    SG1.Cells[6, SG1.RowCount - 1] := '';
    SG1.Cells[7, SG1.RowCount - 1] := '';
    SG1.Cells[8, SG1.RowCount - 1] := '';
    SG1.Cells[9, SG1.RowCount - 1] := '';
    SG1.Cells[10, SG1.RowCount - 1] := '';
    SG1.Cells[11, SG1.RowCount - 1] := '';
    SG1.Cells[12, SG1.RowCount - 1] := '';
    Exit;
  end;

  if (Key in [VK_TAB]) and ((SG1.Col = 13)) then
  Begin

    if (SG1.rows[SG1.row].strings[0] <> '') and
      (SG1.rows[SG1.row].strings[0] <> '') then
    begin
      try
        strtodate(SG1.rows[SG1.row].strings[13]);
      Except
        Begin
          s := 'select DIAS_VENCIMIENTO from articulo where id_articulo=' +
            SG1.rows[SG1.row].strings[0];
          Q1.close;
          Q1.sql.clear;
          Q1.sql.Add(s);
          Q1.open;

          //SG1.rows[SG1.row].strings[13] := DateToStr(date() + Q1.fieldbyname('DIAS_VENCIMIENTO').AsInteger);
          SG1.rows[SG1.row].strings[13] := '';

        end;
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
  If Key = chr(13) then
    Key := chr(0);

  If SG1.Col = 0 then
  begin
    If not(Key in ['0' .. '9', chr(8)]) then
      Key := chr(0);
  end
  else if SG1.Col = 4 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SG1.Col = 5 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SG1.Col = 6 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SG1.Col = 7 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SG1.Col = 8 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SG1.Col = 12 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end;

  // **********************NO DEBE INGRESAR CANTIDADES 0 (CERO)
  if SG1.Cells[0, SG1.row] <> '' then
  begin 

    if (SG1.Col = 5) and ((SG1.Cells[4, SG1.row] = '0') or
      (SG1.Cells[4, SG1.row] = '0.00') or (SG1.Cells[4, SG1.row] = '')) then
    begin
      ShowMessage('Ingrese sólo números mayores a Cero');
      SG1.Cells[4, SG1.row] := '';
      SG1.Col := 4;
      Exit;
    end;

    if (SG1.Col = 6) and ((SG1.Cells[5, SG1.row] = '0') or
      (SG1.Cells[5, SG1.row] = '0.00') or (SG1.Cells[5, SG1.row] = '')) then
    begin
      ShowMessage('Ingrese sólo números mayores a Cero');
      SG1.Cells[5, SG1.row] := '';
      SG1.Col := 5;
      Exit;
    end;

    // ********************** DESCUENTOS
    if (SG1.Col = 7) then
    begin
      // HAY DESCUENTO % TOTAL
      if (txtDescuentoTotal.Text <> '') and (txtDescuentoTotal.Text <> '0') then
      begin
        // SG1.rowenabled[6]:=False;
        // SG1.rowenabled[7]:=False;
        for i := 0 to SG1.RowCount - 1 do
          if SG1.Cells[0, i] <> '' then
            SG1.Cells[6, i] := Trim(txtDescuentoTotal.Text);

        suma := 0;
        for i := 0 to SG1.RowCount - 1 do
          if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') then
          begin
            suma := suma + (StrToFloatdef(SG1.Cells[4, i], 0) *
              StrToFloatdef(SG1.Cells[5, i], 0)); // suma cantidad por precio

            // BY HSB
            if not optNinguno.Checked then
            begin
              SG1.Cells[7, i] :=
                Format('%12.2f', [StrToFloatdef(SG1.Cells[4, i],
                0) * StrToFloatdef(SG1.Cells[5, i], 0) *
                (StrToFloatdef(txtDescuentoTotal.Text, 0) / 100)]);
            end;

          end;
      end;
      // HAY DESCUENTO $ TOTAL
      if txtPesosTotal.Text <> '' then
      begin

        suma := 0;
        for i := 0 to SG1.RowCount - 1 do // suma total
          if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') then
            suma := suma + (StrToFloatdef(SG1.Cells[4, i], 0) *
              StrToFloatdef(SG1.Cells[5, i], 0));
        // suma total cantidad por precio

        if (suma <> 0) then
          divi := StrToFloat(FormatFloat('0.00',
            StrToFloatdef(txtPesosTotal.Text, 0) * 100 / suma)); // porcentaje

        for i := 0 to SG1.RowCount - 1 do // colocar % y $ por item
          if SG1.Cells[0, i] <> '' then
          begin
            SG1.Cells[6, i] := Format('%12.2f', [divi]); // %
            if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') and
              (SG1.Cells[6, i] <> '') then

              // BY HSB
              if not optNinguno.Checked then
              begin
                SG1.Cells[7, i] :=
                  Format('%12.2f',
                  [(StrToFloatdef(SG1.Cells[4, i],
                  0) * StrToFloatdef(SG1.Cells[5, i], 0)) * (divi / 100)]); // $
              end;
          end;
      end;

      // NO HAY DESCUENTO O HAY DESCUENTO INDIVIDUAL
      if (txtDescuentoTotal.Text = '') and (txtPesosTotal.Text = '') and
        (Key = '') then
      begin
        if primeraVez = False then
        begin // YA SE LEYO LA GUIA UNA VEZ

          if SG1.Cells[6, SG1.row] = '' then
            SG1.Cells[6, SG1.row] := '0.00'
          else if (SG1.Cells[4, SG1.row] <> '') and (SG1.Cells[5, SG1.row] <> '')
          then
            SG1.Cells[7, SG1.row] :=
              Format('%12.2f',
              [(StrToFloatdef(SG1.Cells[4, SG1.row],
              0) * StrToFloatdef(SG1.Cells[5, SG1.row], 0)) *
              StrToFloatdef(SG1.Cells[6, SG1.row], 0) / 100]); // $

          if SG1.Cells[7, SG1.row] = '' then
            SG1.Cells[7, SG1.row] := '0.00'
          else if (SG1.Cells[4, SG1.row] <> '') and
            (SG1.Cells[5, SG1.row] <> '') and
            (Trim(SG1.Cells[4, SG1.row]) <> '0.00') and
            (Trim(SG1.Cells[5, SG1.row]) <> '0.00') then
            SG1.Cells[6, SG1.row] :=
              Format('%12.2f', [(StrToFloatdef(SG1.Cells[7, SG1.row], 0) * 100)
              / (StrToFloat(SG1.Cells[4, SG1.row]) * StrToFloatdef(SG1.Cells[5,
              SG1.row], 0))]); // %
        end;

        if primeraVez = True then
        begin // PRIMERA VEZ QUE SE LEE LA GUIA
          sql := 'SELECT desc_monto, recargo_monto FROM detalle_guia WHERE id_guia='''
            + Trim(txt_Guia.Text) + ''' and id_articulo=''' +
            Trim(SG1.Cells[0, SG1.row]) + '''';
          PQueryADO(moduloBd.qSS, sql, 'o', 'Consulta descuento y recargo');

          if moduloBd.qSS.fieldbyname('desc_monto').AsString = '' then
          begin
            SG1.Cells[6, SG1.row] := '0.00';
            SG1.Cells[7, SG1.row] := '0.00'
          end
          else
            SG1.Cells[7, SG1.row] := moduloBd.qSS.fieldbyname
              ('desc_monto').AsString;

          if moduloBd.qSS.fieldbyname('recargo_monto').AsString = '' then
            SG1.Cells[8, SG1.row] := '0.00'
          else
            SG1.Cells[8, SG1.row] := moduloBd.qSS.fieldbyname
              ('recargo_monto').AsString;
        end;
      end;
    end;

    // DESCUENTO INDIVIDUAL (COLOCAR % CUANDO ESTA EN LA COLUMNA 8)
    if (SG1.Cells[5, SG1.row] = '0') or (SG1.Cells[5, SG1.row] = '0.00') or
      (SG1.Cells[5, SG1.row] = '0.') or (SG1.Cells[5, SG1.row] = '0.000') then
      SG1.Cells[5, SG1.row] := '1';

    if SG1.Col = 8 then
      if SG1.Cells[7, SG1.row] = '' then
        SG1.Cells[7, SG1.row] := '0.00'
      else if (SG1.Cells[4, SG1.row] <> '') and (SG1.Cells[5, SG1.row] <> '')
        and (SG1.Cells[7, SG1.row] <> '') and
        (Trim(SG1.Cells[4, SG1.row]) <> '0.00') and
        (Trim(SG1.Cells[5, SG1.row]) <> '0.00') then
        SG1.Cells[6, SG1.row] :=
          Format('%12.2f', [(StrToFloatdef(SG1.Cells[7, SG1.row], 0) * 100) /
          (StrToFloatdef(SG1.Cells[4, SG1.row], 0) * StrToFloatdef(SG1.Cells[5,
          SG1.row], 0))]); // %

  end;

  // ********************** RECARGOS   Y SUBTOTAL

  if (SG1.Col = 11) then
  begin
    if (Trim(SG1.Cells[0, SG1.row]) = '') or (Trim(SG1.Cells[1, SG1.row]) = '')
    then
      SG1.Col := 0;

    if txtRecargo.Text <> '' then
      for i := 0 to SG1.RowCount - 1 do
        if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') then
          suma := suma + (StrToFloatdef(SG1.Cells[4, i], 0) *
            StrToFloatdef(SG1.Cells[5, i], 0)); // suma cantidad por precio

    // CONVERSION PORCENTAJE A Nº
    if optPorcentaje.Checked = True then
      conver := (StrToFloatdef(txtRecargo.Text, 0) / 100) * suma
    else if optPesos.Checked = True then // no hay conversion, sólo asignación
      conver := StrToFloatdef(txtRecargo.Text, 0)
    else if SG1.Cells[8, SG1.row] <> '' then
      conver := StrToFloatdef(SG1.Cells[8, SG1.row], 0);

    // DIVIDIR RECARGO / TOTAL
    if (txtRecargo.Text <> '') and (suma <> 0) then
      divi := conver / suma;

    if (SG1.Cells[8, SG1.row] = '') and (txtRecargo.Text = '') then
      // dejar en cero si no escribió nada
      SG1.Cells[8, SG1.row] := '0.00';

    // CARGAR RECARGO EN LA GRILLA
    if txtRecargo.Text <> '' then
      for i := 0 to SG1.RowCount - 1 do
        if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') then
          SG1.Cells[8, i] := Format('%12.2f',
            [(StrToFloatdef(SG1.Cells[4, i], 0) * StrToFloatdef(SG1.Cells[5, i],
            0)) * (divi)]);

    if SG1.Cells[9, i] <> '' then
    begin
      for i := 0 to SG1.RowCount - 1 do
        if (SG1.Cells[9, i] <> '') and (SG1.Cells[4, i] <> '') then
          SG1.Cells[10, i] :=
            Format('%12.2f',
            [(StrToFloatdef(SG1.Cells[4, i], 0) * StrToFloatdef(SG1.Cells[9,
            i], 0))]);
    end
    else
    begin
      SG1.Cells[9, i] := '0.00';
      SG1.Cells[10, i] := '0.00';
    end;

    // SUBTOTAL
    for i := 0 to SG1.RowCount - 1 do
      if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') and
        (SG1.Cells[7, i] <> '') and (SG1.Cells[8, i] <> '') then
        SG1.Cells[11, i] := Format('%12.2f',
          [(StrToFloatdef(SG1.Cells[4, i], 0) * StrToFloatdef(SG1.Cells[5, i],
          0)) - StrToFloatdef(SG1.Cells[7, i], 0) +
          StrToFloatdef(SG1.Cells[8, i], 0)]);
  end;

  if (pasando = True) and (SG1.Col = 11) then
  begin
    // ********************* COLOCAR IMPUESTOS Y TOTAL
    sumaimp1 := 0;
    sumaimp2 := 0;
    for i := 0 to SG1.RowCount - 1 do
      if (SG1.Cells[0, i] <> '') and (SG1.Cells[11, i] <> '') then
      begin
        sql := 'select impuesto1,impuesto2 ,flete from articulo where id_articulo='''
          + Trim(SG1.Cells[0, i]) + '''';
        PQueryADO(moduloBd.qSS, sql, 'o',
          'Consulta imp1 e imp2 de tabla articulo');
        if moduloBd.qSS.RecordCount <> 0 then
        begin
          try
            cant := StrToFloatdef(SG1.Cells[4, i], 0);
          except
            cant := 0;
          end;

          try
            punit := StrToFloatdef(SG1.Cells[5, i], 0);
          except
            punit := 0;
          end;

          try
            desc := StrToFloatdef(SG1.Cells[7, i], 0);
          except
            desc := 0;
          end;

          try
            fleteT := fleteT + StrToFloatdef(SG1.Cells[10, i], 0);
          except
            fleteT := fleteT + 0;
          end;

          Imp1 := moduloBd.qSS.fieldbyname('impuesto1').asFloat / 100;
          Imp2 := moduloBd.qSS.fieldbyname('impuesto2').asFloat / 100;

          sumaimp1 := sumaimp1 +
            (((cant * punit) - desc + StrToFloatdef(SG1.Cells[10, i],
            0) + StrToFloatdef(SG1.Cells[8, i], 0)) * Imp1);
          sumaimp2 := sumaimp2 + (((cant * punit) - desc) * Imp2);
        end;
      end;

    // ********************** COLOCAR SUBTOTAL

    for i := 0 to SG1.RowCount - 1 do
      if (SG1.Cells[4, i] <> '') and (SG1.Cells[5, i] <> '') and
        (SG1.Cells[7, i] <> '') and (SG1.Cells[8, i] <> '') then
        SG1.Cells[11, i] := Format('%12.2f',
          [(StrToFloatdef(SG1.Cells[4, i], 0) * StrToFloatdef(SG1.Cells[5, i],
          0)) - StrToFloatdef(SG1.Cells[7, i], 0) +
          StrToFloatdef(SG1.Cells[8, i], 0)]);

    suma := 0;
    for i := 0 to SG1.RowCount - 1 do
      if (SG1.Cells[11, i] <> '') then
        suma := suma + StrToFloatdef(SG1.Cells[11, i], 0);
    lblT.Caption := Format('%12.2f', [suma]);
    lbl_total.Caption := Format('%12.2m', [suma]);

    lblImp1.Caption := Format('%12.2m', [sumaimp1]);
    lblImp2.Caption := Format('%12.2m', [sumaimp2]);
    Tflete.Caption := Format('%12.2m', [fleteT]);
    lblTotal.Caption := Format('%12.2m', [suma + sumaimp1 + sumaimp2 + fleteT]);
    // ** FIN COLOCAR IMPUESTOS Y TOTALES
  end;

  i := SG1.RowCount;
  if (SG1.Col = 9) and (valido_tab = True) then
    if SG1.Cells[0, i - 1] <> '' then
      SG1.RowCount := SG1.RowCount + 1;

  CalcTotales;

end;

procedure TfrmGuias.btn_SalirClick(Sender: TObject);
begin

  close;
end;

function TfrmGuias.ValidarEdicionGuia: Boolean;
var
  i: integer;
begin
  result := False;

  If (Trim(SG1.Cells[0, 0]) = '') then
  begin
    ShowMessage('No se han indicado articulos.');
    SG1.row := 0;
    SG1.Col := 0;
    SG1.setfocus;
    Exit;
  end;

  for i := 0 to SG1.RowCount - 1 do
  begin
    If (Trim(SG1.Cells[4, i]) = '') and (SG1.Cells[0, i] <> '') then
    begin
      ShowMessage('Cantidad debe ser número mayor a Cero');
      SG1.row := 0;
      SG1.Col := 0;
      SG1.setfocus;
      Exit;
    end;
  end;

  result := True;
end;

procedure TfrmGuias.btn_GrabarClick(Sender: TObject);
var

  i, id_mov, Code, k, id_guia, id_articulo, t, fila, movimiento, bodega_origen, bodega_destino, id_centro_ingreso, filas,
  FilaActual, columnaActual, x, y, sw, id_articulo_eliminado, IdArtModificado, xidguia, id_turno, Id_MovEdicion,
  IdMovGuia, idj : integer;

  id_operador, aux, vBDestino, id_centroingreso, squery, coma, id_bodega, invxcompra, unidad, s, DescuentoPorcentaje,
  DescuentoPesos, RecargoPorcentaje, RecargoPesos, desc, reca, numeroguia, id_proveedor, nguia, numArticulo, aux5, aux6,
  id1, id2, valor1, valor2, Id_Bodega_Compra, Id_Articulo_Padre, aux_id, aux_art, aux_precio, aux_imp1, aux_imp2,
  aux_cant, bod_destino, bod_origen, idrecetaingre, anno, mes, dia, Fecha_venc, IdComision : string;

  aux4, aux2, TSaldoartAnt, TSaldoart, enstock, CostoARt, CostoArtAnt, PUnitCompra, cant_articulo, Total1, j, l,
  valorflete, cantunid, costoactual, Impuesto1, impuesto2, cpp_anterior, precio_unit, cantidad_eliminada,
  Saldo_en_bodega, total_dma, stock_ant, vimp1, vimp2, Impu1, Impu2, vaimp1, vaimp2, aux3, suma, resu, precioPonderado,
  sumCantidad, tot_articulo, codArticulo, cantidad, precio, aux7, Imp1, Imp2, debe, haber, costoporcionreceta,
  precio_ajuste, cantidad_articulo, CantidadOriginalGuia : real;

  matriz: array of array of real;

  Fila_Nueva, YA_PASE, InserteEliminacion, sqlOK: boolean;

  Cambio_fecha: TDate;

begin

   FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

   s := 'select cierre_iniciado from conf_sistema';

   moduloBd.qSS_Qtransformacion.close;
   moduloBd.qSS_Qtransformacion.sql.clear;
   moduloBd.qSS_Qtransformacion.sql.Add(s);
   moduloBd.qSS_Qtransformacion.open;

   if moduloBd.qSS_Qtransformacion.fieldbyname('cierre_iniciado').AsInteger = 1 then begin

      Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
      UFrmAlertaInvPausado.ShowModal;
      UFrmAlertaInvPausado.Destroy;
      Exit;

   end;

   btn_Grabar.Enabled := False;

   if validomonto = True then begin

      ShowMessage('Error en el descuento');
      btn_Grabar.Enabled := True;
      validomonto := False;
      Exit;

   end;

   if not ValidarEdicionGuia then begin

      btn_Grabar.Enabled := True;
      Exit;

   end;

   if (optPesosTotal.Checked = True) and (txtPesosTotal.Text = '') then begin

      ShowMessage('¡Complete pesos total!');
      txtPesosTotal.setfocus;
      btn_Grabar.Enabled := True;
      Exit;

   end;

   pasando := False;

   CalcTotales;

   for i := 0 to SG1.RowCount - 1 do begin

      if ((SG1.Cells[6, i] = '') or (SG1.Cells[7, i] = '') or
        (SG1.Cells[8, i] = '') or (SG1.Cells[9, i] = '')) and
        (SG1.Cells[0, i] <> '') then
      begin

         ShowMessage('¡Complete los datos de los artículos!');
         btn_Grabar.Enabled := True;
         Exit;

      end;

   end;

   DescuentoPorcentaje := txtDescuentoTotal.Text;
   DescuentoPesos      := txtPesosTotal.Text;

   if   optPorcentaje.Checked
   then RecargoPorcentaje := txtRecargo.Text
   else RecargoPorcentaje := '';

   if   optPesos.Checked
   then RecargoPesos := txtRecargo.Text
   else RecargoPesos := '';

   editada := False;

   if (SG1.RowCount) <> (SG2.RowCount) then begin

      editada := True

   end
   else begin

      for i := 0 to SG1.RowCount - 1 do

      if Trim(SG1.Cells[0, i]) <> '' then begin

         if   Trim(SG1.Cells[0, i]) <> Trim(SG2.Cells[0, i])
         then editada := True;

         if   Trim(SG1.Cells[1, i]) <> Trim(SG2.Cells[1, i])
         then editada := True;

         if   Trim(SG1.Cells[4, i]) <> Trim(SG2.Cells[4, i])
         then editada := True;

         if   Trim(SG1.Cells[5, i]) <> Trim(SG2.Cells[5, i])
         then editada := True;

         if   SG2.Cells[6, i] = ''
         then SG2.Cells[6, i] := '0';

         if   StrToFloatdef(SG1.Cells[6, i], 0) <> StrToFloatdef(SG2.Cells[6, i], 0)
         then editada := True;

         if   SG2.Cells[7, i] = ''
         then SG2.Cells[7, i] := '0';

         if   StrToFloatdef(SG1.Cells[7, i], 0) <> StrToFloatdef(SG2.Cells[7, i], 0)
         then editada := True;

         if   SG2.Cells[8, i] = ''
         then SG2.Cells[8, i] := '0';

         if   StrToFloatdef(SG1.Cells[8, i], 0) <> StrToFloatdef(SG2.Cells[8, i], 0)
         then editada := True;

         if   SG2.Cells[9, i] = ''
         then SG2.Cells[9, i] := '0';

         if   StrToFloatdef(SG1.Cells[9, i], 0) <> StrToFloatdef(SG2.Cells[9, i], 0)
         then editada := True;

         if   SG2.Cells[10, i] = ''
         then SG2.Cells[10, i] := '0';

         if   StrToFloatdef(SG1.Cells[10, i], 0) <> StrToFloatdef(SG2.Cells[10, i], 0)
         then editada := True;

         if USA_FECHA_VENCIMIENTO then begin

           if   SG1.Cells[12, i] <> SG2.Cells[12, i]
           then editada := True;

         end;

      end;

   end;

   moduloBd.qSS_Q2.close;
   moduloBd.qSS_Q2.sql.Text := 'select id_guia from guia where nguia=' + QuotedStr(txt_NumeroGuia.Text);
   moduloBd.qSS_Q2.open;
   xidguia := moduloBd.qSS_Q2.fieldbyname('id_guia').AsInteger;

   memartborrar.First;

   while not memartborrar.Eof do begin

      s := 'delete from detalle_guia where id_guia=' + IntToStr(xidguia)
          +' and id_articulo=' + Trim(memartborrarcodart.AsString);

      PQueryADO(moduloBd.qSS_Q2, s, 'e', 'Borrando articulo Guia');

      memartborrar.Next;

   end;

   memartborrar.EmptyDataSet;

   if bimprimir then begin

      editada   := False;
      bimprimir := False;

   end;

   if editada = False then begin

      btn_Grabar.Enabled := True;
      close;
      Exit;

   end;

   Tflete.Caption := StringReplace(Tflete.Caption, ',', '', [rfReplaceAll]);
   Tflete.Caption := StringReplace(Tflete.Caption, '$', '', [rfReplaceAll]);
   Tflete.Caption := Trim(Tflete.Caption);

   ModuloBD.bd_sqlserver.BeginTrans;

   try

      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

      s := 'insert into movart (tipo,fecha,descripcion,id_comision,centralizado) values ('
         + '41,'
         + '''' + DateToStr(date) + ''','
         + '''Edita GUIA Nº ' + txt_NumeroGuia.Text + ''','
         +'''' + ID_COMISION_CENTRALIZADO + ''','
         +'1)';

      if   not(PQueryADO(moduloBd.qSS, s, 'e', 'Generando Movimiento en MovArt'))
      then Exit;

      s := 'SELECT SCOPE_IDENTITY() AS ultimo';

      if   not(PQueryADO(moduloBd.qSS, s, 'o', 'Generando Movimiento en MovArt'))
      then Exit;

      Id_MovEdicion := moduloBd.qSS.fieldbyname('ultimo').AsInteger;

      InserteEliminacion := False;

      RevisaArregloEliminacion;

      for i := 0 to SG1.RowCount - 1 do begin

         if Trim(SG1.rows[i].strings[0]) <> '' then begin

            IdMovGuia := StrToInt(eid_mov.Text);

            if (flag.Caption <> '-1') and Not(InserteEliminacion) then begin

               for fila := 0 to StrToInt(flag.Caption) - 1 do

               if A_ELIMINAR[fila].id_articulo <> 0 then begin

                  if VerificaNotaAjuste(A_ELIMINAR[fila].id_articulo, IdMovGuia) then begin

                     s := 'update DetMovArt set borigen=concat(''[E]-'',borigen) '
                         +'where id_mov = ' + IntToStr(IdMovGuia)
                         +' and id_articulo = ' + IntToStr(A_ELIMINAR[fila].id_articulo);

                     LogGuia(s, 'Edicion DetMovart');

                     if   not(PQueryADO(Q2, s, 'e', 'Linea en detmovart [E]'))
                     then Exit;

                  end
                  else begin

                     s := 'select id_bodega from articulo where id_articulo = '+IntToStr(A_ELIMINAR[fila].id_articulo);

                     if   not(PQueryADO(Q2, s, 'o', ''))
                     then Exit;

                     id_bodega := Q2.FieldByName('id_bodega').AsString;

                     s := 'select top 1 costounit from detmovart where id_articulo = ' + IntToStr(A_ELIMINAR[fila].id_articulo) + ' and id_bodega = ' + id_bodega + ' order by id_detmovart desc';

                     if   not(PQueryADO(Q2, s, 'o', ''))
                     then Exit;

                     CostoPP := Q2.FieldByName('costounit').AsFloat;

                     // buscamos la linea a eliminar en DetMovArt

                     s := 'select preciounit, costounitant, cant, id_bodorigen, id_boddestino, id_centroingreso, borigen, bdestino, id_bodega '
                        + 'from detmovart where id_articulo = ' + IntToStr(A_ELIMINAR[fila].id_articulo) + ' and id_mov = ' + IntToStr(IdMovGuia);

                     if   not(PQueryADO(Q2, s, 'o', ''))
                     then Exit;

                     precio_unit        := Q2.FieldByName('preciounit').AsFloat;
                     cpp_anterior       := Q2.FieldByName('costounitant').AsFloat;
                     cantidad_eliminada := Q2.FieldByName('cant').AsFloat;
                     bodega_origen      := Q2.FieldByName('id_bodorigen').AsInteger;
                     bodega_destino     := Q2.FieldByName('id_boddestino').AsInteger;
                     id_centro_ingreso  := Q2.FieldByName('id_centroingreso').AsInteger;
                     bod_origen         := Q2.FieldByName('borigen').AsString;
                     bod_destino        := Q2.FieldByName('bdestino').AsString;
                     id_bodega          := Q2.FieldByName('id_bodega').AsString;

                     s := 'select id_artpadre from articulo where id_articulo='+IntToStr(A_ELIMINAR[fila].id_articulo);

                     if   not(PQueryADO(Q2, s, 'o', 'Buscando ArtPadre en EliminaFactura'))
                     then Exit;

                     if Trim(Q2.fieldbyname('id_artpadre').AsString) <> '' then begin

                        id_articulo_eliminado := Q2.fieldbyname('id_artpadre').AsInteger;

                        s := 'select top 1 costounitant from detmovart where id_mov < ' + IntToStr(IdMovGuia)
                            +' and id_articulo=' + IntToStr(id_articulo_eliminado) + '';

                        if   not(PQueryADO(Q2, s, 'o', 'Busco Cpp anterior a la eliminacion del ARt.Padre'))
                        then Exit;

                        cpp_anterior := Q2.fieldbyname('costounitant').asFloat;

                     end;

                     s := 'SELECT SUM(cantidad) AS total_actual FROM stock_bodega WHERE id_bodega NOT IN (SELECT id_bodega FROM bodega WHERE merma = 1) and id_articulo = ' + IntToStr(A_ELIMINAR[fila].id_articulo);

                     if   not(PQueryADO(Q2, s, 'o', ''))
                     then Exit;

                     En_stock        := Q2.FieldByName('total_actual').AsFloat - cantidad_eliminada;
                     movimiento      := -1;
                     Saldo_en_bodega := FnSaldoArtBod(A_ELIMINAR[fila].id_articulo, StrToInt(id_bodega)) - cantidad_eliminada;
                     total_dma       := cantidad_eliminada * CostoPP;
                     CostoARt        := CostoPP;
                     CostoArtAnt     := CostoARt;
                     stock_ant       := Saldo_en_bodega;

                     s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo=' + SG1.Cells[0, i];

                     moduloBd.qSS4.sql.clear;
                     moduloBd.qSS4.sql.Add(s);
                     moduloBd.qSS4.open;

                     moduloBd.qSS4.First;

                     while not moduloBd.qSS4.Eof do begin

                        s := 'select RECETAXINV from conversion_unid where id_articulo=' + SG1.Cells[0, i];
                        moduloBd.qSS2.sql.clear;
                        moduloBd.qSS2.sql.Add(s);
                        moduloBd.qSS2.open;

                        cantunid := moduloBd.qSS4.fieldbyname('cantidad').asFloat / moduloBd.qSS2.fieldbyname('RECETAXINV').asFloat;
                        costoactual := CostoARt * cantunid;

                        moduloBd.qryexecute.close;
                        moduloBd.qryexecute.sql.Text := 'update receta_ingrediente set costo=' + N2BD(costoactual)
                                                       +' where id_articulo=' + SG1.Cells[0, i]
                                                       +' and id_receta=' + IntToStr(moduloBd.qSS4.fieldbyname('id_receta').AsInteger);
                        moduloBd.qryexecute.ExecSQL;

                        s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='
                            +IntToStr(moduloBd.qSS4.fieldbyname('id_receta').AsInteger);

                        moduloBd.qSS2.sql.clear;
                        moduloBd.qSS2.sql.Add(s);
                        moduloBd.qSS2.open;

                        moduloBd.qryexecute.close;
                        moduloBd.qryexecute.sql.Text := 'update receta set costoporcion=' + N2BD(moduloBd.qSS2.fieldbyname('elcostoporcion').asFloat)
                                                       +' where id_receta=' + IntToStr(moduloBd.qSS4.fieldbyname('id_receta').AsInteger);
                        moduloBd.qryexecute.ExecSQL;

                        moduloBd.qSS4.Next;

                     end;

                     squery := 'insert into detMovArt (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant, enstock, id_bodOrigen,'
                             + 'id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt, CostoUnit, StockAnt, id_bodega, '
                             + 'id_centroingreso, borigen, bdestino, id_comision, centralizado) '
                             + ' values ('
                             + IntToStr(Id_MovEdicion) + ','
                             + IntToStr(41) + ','
                             + txt_NumeroGuia.Text + ','
                             + IntToStr(A_ELIMINAR[fila].id_articulo) + ','
                             + N2BD(precio_unit) + ','
                             + N2BD(cantidad_eliminada) + ','
                             + N2BD(En_stock) + ','
                             + IntToStr(bodega_origen) + ','
                             + IntToStr(bodega_destino) +','
                             + IntToStr(movimiento) + ','
                             + FloatToStr(Saldo_en_bodega) + ','
                             + '0,'
                             + N2BD(cantidad_eliminada) + ','
                             + Format('%12.2f', [total_dma]) + ','
                             + Format('%12.2f', [cpp_anterior]) + ','
                             + Format('%12.2f', [CostoARt]) + ','
                             + Format('%12.2f', [stock_ant]) + ','
                             + id_bodega + ','
                             + IntToStr(id_centro_ingreso) +','
                             + '''[R]-Elim.Art #Guia: ' + txt_NumeroGuia.Text + ''','
                             + '''' + bod_destino + ''','
                             + '''' + ID_COMISION_CENTRALIZADO + ''','
                             + '1)';

                     if   not(PQueryADO(Q2, squery, 'e', ''))
                     then Exit;

                     s := 'update articulo set precio=' + Format('%12.2f', [CostoARt]) + ', subida_cloud=0 where id_articulo=' + IntToStr(A_ELIMINAR[fila].id_articulo);

                     if   not(PQueryADO(Q2, s, 'e', 'Actualiza valor del articulo'))
                     then Exit;

                     s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad - ' + N2BD(cantidad_eliminada)
                         +' where id_articulo = ' + IntToStr(A_ELIMINAR[fila].id_articulo)
                         +' and id_bodega = ' + id_bodega;

                     if   not(PQueryADO(Q2, s, 'e', ''))
                     then Exit;

                     s := 'update detmovart set cpp_recalculado = ' + Format('%12.2f', [CostoARt]) + ','
                         +' stock_total_oculto = ' + Format('%12.2f', [En_stock])
                         +' where id_mov = ' + IntToStr(Id_MovEdicion)
                         +' and id_articulo = ' + IntToStr(A_ELIMINAR[fila].id_articulo);

                     if   not(PQueryADO(Q2, s, 'e',''))
                     then Exit;

                  end;

               end;

               InserteEliminacion := True;

            end;

            if VerificaNotaAjuste(StrToInt(SG1.rows[i].strings[0]), IdMovGuia) then begin

               s := 'update DetMovArt set borigen=concat(''[E]-'',borigen)'
                   +' where id_mov = ' + IntToStr(IdMovGuia)
                   +' and id_articulo = '+SG1.rows[i].strings[0];

               LogGuia(s, 'Edicion DetMovart');

               if   not(PQueryADO(Q2, s, 'e', 'Linea en detmovart [E]'))
               then Exit;

            end
            else
            if EsNuevo(SG1.rows[i].strings[0]) then begin

               id_articulo := StrToInt(SG1.rows[i].strings[0]);

               s := 'select invxcompra from conversion_unid where id_articulo = ' + IntToStr(id_articulo);

               if   not(PQueryADO(Q2, s, 'o', ''))
               then Exit;

               invxcompra    := Q2.FieldByName('invxcompra').AsString;
               cant_articulo := StrToFloat(SG1.Rows[i].Strings[4]) * StrToFloat(invxcompra);
               SaldoArt      := FnSaldoArtBod(id_articulo, StrToInt(id_bodega)) + cant_articulo;
               STockArtAnt   := FnSaldoArtBod(id_articulo, StrToInt(id_bodega));
               CostoArtAnt   := FnCostoActualArt(id_articulo);
               TSaldoartAnt  := FnSaldoArt(id_articulo);
               enstock       := TSaldoartAnt + cant_articulo;

               if   (TSaldoartAnt < 0)
               then TSaldoartAnt := 0;

               TSaldoart := TSaldoartAnt + cant_articulo;
               Imp1 := 0;
               Imp2 := 0;

               s := 'select impuesto1,impuesto2,id_bodega,id_ArtPadre from articulo where id_articulo = ' + IntToStr(id_articulo);
               PQueryADO(moduloBd.qSS, s, 'o','');

               if moduloBd.qSS.RecordCount <> 0 then begin

                 Imp1 := moduloBd.qSS.fieldbyname('impuesto1').asFloat / 100;
                 Imp2 := moduloBd.qSS.fieldbyname('impuesto2').asFloat / 100;
                 Id_Bodega_Compra := moduloBd.qSS.fieldbyname('id_bodega').AsString;
                 Id_Articulo_Padre := moduloBd.qSS.fieldbyname('id_ArtPadre').AsString;

               end;

               ValorFlete  := StrToFloat(SG1.Rows[I].Strings[9]);
               PUnitCompra := StrToFloat(SG1.Rows[I].Strings[4]) * StrToFloat(SG1.Rows[I].Strings[5]);
               PUnitCompra := (PUnitCompra - StrToFloat(SG1.Rows[I].Strings[7])) + StrToFloat(SG1.Rows[I].Strings[8]);
               PUnitCompra := PUnitCompra / StrToFloat(SG1.Rows[I].Strings[4]);
               PUnitCompra := PUnitCompra / StrToFloat(invxcompra);

               CostoARt    := CalculaCPP(id_articulo, cant_articulo, ValorFlete + PUnitCompra);

               squery := 'insert into detMovArt (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant, enstock, id_bodOrigen,'
                        +'id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt, CostoUnit, StockAnt, id_bodega,'
                        +'id_centroingreso, borigen, bdestino, id_comision, centralizado) values ('
                        + IntToStr(Id_MovEdicion) + ','
                        + IntToStr(41) + ','
                        + txt_NumeroGuia.Text + ','
                        + IntToStr(id_articulo) + ','
                        + N2BD(PUnitCompra) + ','
                        + N2BD(cant_articulo) + ','
                        + N2BD(enstock) + ','
                        + '0,'
                        + id_bodega + ','
                        + '1,'
                        + Format('%12.2f', [SaldoArt]) + ','
                        + N2BD(cant_articulo) + ','
                        + '0,'
                        + Format('%12.2f', [SaldoArt * CostoARt]) + ','
                        + Format('%12.2f', [CostoArtAnt]) + ','
                        + Format('%12.2f', [CostoARt]) + ','
                        + Format('%12.2f', [STockArtAnt]) + ','
                        + id_bodega + ','
                        + StrOKOrNUll(id_centroingreso) + ','
                        + '''[R]-AgregaArt #Guia: ' + txt_NumeroGuia.Text + ''','
                        + '''' + vBDestino + ''','
                        + '''' + ID_COMISION_CENTRALIZADO + ''','
                        + '1)';

               if   not(PQueryADO(moduloBd.qSS3, squery, 'e', ''))
               then Exit;

               s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad + ' + FloatToStr(cant_articulo) +' where id_articulo = ' + IntToStr(id_articulo)
                   +' and id_bodega = ' + Id_Bodega_Compra;

               if   not(PQueryADO(moduloBd.qSS3, s, 'e', ''))
               then Exit;

               if   (Id_Articulo_Padre <> '') and (Id_Articulo_Padre <> '0')
               then RecalculaArtGenerico(IntToStr(id_articulo), Id_Articulo_Padre);

               s := 'UPDATE ARTICULO SET ultprecio=' + FloatToStr(StrToFloatdef(SG1.Cells[5, i], 0)) + ','
                   +' precio=' + Format('%12.2f', [CostoARt]) + ', subida_cloud=0 '
                   +' WHERE id_articulo = ' + SG1.Cells[0, i];

               if   not(PQueryADO(moduloBd.qSS3, s, 'e', ''))
               then Exit;

            end
            else begin

               if ExisteCambio(SG1.Rows[i].Strings[0]) then begin

                  IdArtModificado := StrToInt(SG1.Rows[i].Strings[0]);

                  if   SG1.Rows[i].Strings[0] = ''
                  then Exit;

                  s := 'select id_bodega from articulo where id_articulo='+IntToStr(IdArtModificado);

                  if   not(PQueryADO(Q2, s, 'o', ''))
                  then Exit;

                  id_bodega := Q2.FieldByName('id_bodega').AsString;

                  s := 'select top 1 costounit from detmovart where id_articulo = ' + IntToStr(IdArtModificado) + ' and id_bodega = ' + id_bodega + ' order by id_detmovart desc';

                  if   not(PQueryADO(Q2, s, 'o', ''))
                  then Exit;

                  CostoPP := Q2.FieldByName('costounit').AsFloat;

                  s := 'select CU.invxcompra, A.impuesto2, A.id_bodega, A.id_artpadre, B.nombre, CI.id_centroingreso '
                     + 'from conversion_unid CU, articulo A, cingreso_bodega CI, bodega B '
                     + 'where CU.id_articulo = ' + IntToStr(IdArtModificado)
                     + ' and CU.id_articulo= A.id_articulo '
                     + 'and CI.id_articulo = A.id_articulo and A.id_bodega=B.id_bodega '
                     + 'and A.id_bodega=CI.id_bodega';

                  if   not(PQueryADO(Q2, s, 'o', ''))
                  then Exit;

                  invxcompra        := Q2.FieldByName('invxcompra').AsString;
                  vBDestino         := Q2.FieldByName('nombre').AsString;
                  id_centroingreso  := Q2.FieldByName('id_centroingreso').AsString;
                  impuesto2         := (Q2.FieldByName('impuesto2').AsFloat / 100) + 1;
                  Imp2              := Q2.FieldByName('impuesto2').AsFloat / 100;
                  id_bodega         := Q2.FieldByName('id_bodega').AsString;
                  Id_Articulo_Padre := Q2.FieldByName('id_ArtPadre').AsString;

                  if (SG1.Rows[i].Strings[4] = '') then begin

                     ShowMessage('Falta una propiedad para el artículo: ' + Chr(13) +
                                  SG1.Rows[i].Strings[1] + Chr(13) +
                                 'Corriga el problema e intentelo nuevamente');

                     btn_Grabar.Enabled := True;

                     Exit;

                  end;

                  NuevaCantidad     := StrToFloat(SG1.Rows[i].Strings[4]) * StrToFloat(invxcompra);
                  PUnitCompra       := StrToFloat(SG1.Rows[i].Strings[4]) * StrToFloat(SG1.Rows[i].Strings[5]);
                  PUnitCompra       := PUnitCompra - StrToFloat(SG1.Rows[i].Strings[7]) + StrToFloat(SG1.Rows[i].Strings[8]);
                  impuesto_temporal := (StrToFloat(SG1.Rows[i].Strings[4]) * StrToFloat(SG1.Rows[i].Strings[5])) - StrToFloat(SG1.Rows[i].Strings[7]);
                  impuesto_temporal := impuesto_temporal * Imp2;
                  valorflete        := StrToFloat(SG1.Rows[i].Strings[9]);
                  PUnitCompra       := PUnitCompra / StrToFloat(SG1.Rows[i].Strings[4]);
                  PUnitCompra       := PUnitCompra / StrToFloat(invxcompra);

                  CantidadOriginalGuia := 0;

                  for idj := 0 to SG2.RowCount - 1 do

                  if SG2.Rows[idj].Strings[0] <> '' then

                  if   StrToInt(SG2.Rows[idj].Strings[0]) = IdArtModificado
                  then CantidadOriginalGuia := StrToFloat(SG2.Rows[idj].Strings[4]);

                  s := 'select sum(cantidad) as stock_total from stock_bodega where id_articulo = ' + IntToStr(IdArtModificado) + ' and id_bodega not in (select id_bodega from bodega where merma = 1)';

                  if   not(PQueryADO(Q2, s, 'o', ''))
                  then Exit;

                  En_stock         := Q2.FieldByName('stock_total').AsFloat;
                  StockRecalculado := En_stock + NuevaCantidad - CantidadOriginalGuia;
                  CostoArtAnt      := CostoPP;
                  STockArtAnt      := FnSaldoArtBod(IdArtModificado, StrToInt(id_bodega));
                  SaldoArt         := STockArtAnt - FnCantidadAnterior(IdArtModificado, invxcompra);
                  SaldoArt         := SaldoArt + NuevaCantidad; // Nuevo Saldo de la bodega
                  NuevoCPP         := CostoPP;

                  // DETMOVART

                  s := 'insert into detMovArt (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant,'
                      +'enstock, id_bodOrigen, id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt,'
                      +'CostoUnit, StockAnt, id_bodega, id_centroingreso, borigen, bdestino) '
                      +' values ('
                      + IntToStr(Id_MovEdicion) + ','
                      + IntToStr(41) + ','
                      + txt_NumeroGuia.Text + ','
                      + IntToStr(IdArtModificado) + ','
                      + n2bd(PUnitCompra + ValorFlete) + ','
                      + n2bd(NuevaCantidad) + ','
                      + n2bd(StockRecalculado) + ','
                      + '0,'
                      + id_bodega + ','
                      + '1,'
                      + Format('%12.2f', [SaldoArt]) + ','
                      + n2bd(NuevaCantidad) + ','
                      + '0,'
                      + Format('%12.2f', [SaldoArt * NuevoCPP]) + ','
                      + Format('%12.2f', [CostoArtAnt]) + ','
                      + Format('%12.2f', [NuevoCPP]) + ','
                      + Format('%12.2f', [STockArtAnt]) + ','
                      + id_bodega + ','
                      + StrOKOrNUll(id_centroingreso) + ', '
                      + '''[R]-EditaArt #Guia: ' + txt_NumeroGuia.Text + ''','
                      + '''' + vBDestino + ''''
                      + ')';

                  if   not(PQueryADO(Q2, s, 'e', ''))
                  then Exit;

                  s := 'update articulo set precio=' + Format('%12.2f', [NuevoCPP]) + ', ultprecio=' + SG1.Cells[5, i] + ', subida_cloud=0 '
                     + ' where id_articulo=' + IntToStr(IdArtModificado);

                  if   not(PQueryADO(Q2, s, 'e', ''))
                  then Exit;

                  s := 'update stock_bodega set subida_cloud = 0, cantidad = ' + n2bd(SaldoArt) + ' where id_articulo = ' + IntToStr(IdArtModificado) + ' and id_bodega = ' + id_bodega;

                  if   not(PQueryADO(Q2, s, 'e', ''))
                  then Exit;

                  s := 'update detmovart set cpp_recalculado = ' + Format('%12.2f', [NuevoCPP]) + ',subida_cloud=0, stock_total_oculto = ' + Format('%12.2f', [StockRecalculado])
                     + ' where id_mov = ' + IntToStr(Id_MovEdicion) + ' and id_articulo = ' + IntToStr(IdArtModificado);

                  if   not(PQueryADO(Q2, s, 'e', ''))
                  then Exit;

                  if   (Id_Articulo_Padre <> '') and (Id_Articulo_Padre <> '0')
                  then RecalculaArtGenerico(IntToStr(IdArtModificado), Id_Articulo_Padre);

               end
               else begin

                  // Sin cambios

                  id_articulo   := StrToInt(SG1.Rows[i].Strings[0]);

                  s := 'select CU.invxcompra, A.Precio, A.impuesto2, A.id_bodega, A.id_artpadre, A.flete, B.nombre, CI.id_centroingreso '
                     + 'from conversion_unid CU, articulo A, cingreso_bodega CI, bodega B '
                     + 'where CU.id_articulo = ' + IntToStr(id_articulo)
                     + ' and CU.id_articulo = A.id_articulo '
                     + 'and CI.id_articulo = A.id_articulo '
                     + 'and A.id_bodega = B.id_bodega '
                     + 'and A.id_bodega = CI.id_bodega';

                  if   not(PQueryADO(Q2, s, 'o', ''))
                  then Exit;

                  NuevoCPP          := Q2.FieldByName('precio').AsFloat;
                  invxcompra        := Q2.FieldByName('invxcompra').AsString;
                  vBDestino         := Q2.FieldByName('nombre').AsString;
                  id_centroingreso  := Q2.FieldByName('id_centroingreso').AsString;
                  impuesto2         := (Q2.FieldByName('impuesto2').AsFloat / 100) + 1;
                  Imp2              := Q2.FieldByName('impuesto2').AsFloat / 100;
                  id_bodega         := Q2.FieldByName('id_bodega').AsString;
                  Id_Articulo_Padre := Q2.FieldByName('id_ArtPadre').AsString;
                  ValorFlete        := Q2.FieldByName('flete').AsFloat;
                  cant_articulo     := StrToFloat(SG1.Rows[i].Strings[4]) * StrToFloat(invxcompra);
                  SaldoArt          := FnSaldoArtBod(id_articulo, StrToInt(id_bodega));
                  STockArtAnt       := FnSaldoArtBod(id_articulo, StrToInt(id_bodega));

                  // trae stock de la bodega indicada

                  CostoArtant  := FnCostoActualArt(id_articulo);

                  TSaldoartAnt := FnSaldoArt(id_articulo);

                  // trae stock de todas las bodegas

                  enstock := TSaldoartAnt;

                  if (SaldoArt = 0) and (EnStock = 0) then begin

                     SaldoArt := cant_articulo;

                     EnStock  := cant_articulo;

                  end;

                  if   (TSaldoartAnt < 0)
                  then TSaldoartAnt := 0;

                  TSaldoart := TSaldoartAnt + cant_articulo;

                  Imp1 := 0;
                  Imp2 := 0;

                  PUnitCompra := StrToFloat(SG1.Rows[i].Strings[4]) * StrToFloat(SG1.Rows[i].Strings[5]);
                  PUnitCompra := PUnitCompra - StrToFloat(SG1.Rows[i].Strings[7]) + StrToFloat(SG1.Rows[i].Strings[8]);
                  PUnitCompra := PUnitCompra / StrToFloat(SG1.Rows[i].Strings[4]);
                  PUnitCompra := PUnitCompra / StrToFloat(invxcompra);

                  CostoArt := CostoArtAnt;


                  s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo=' + SG1.Cells[0, i];
                  moduloBd.qSS4.sql.clear;
                  moduloBd.qSS4.sql.Add(s);
                  moduloBd.qSS4.open;

                  moduloBd.qSS4.First;

                  while not moduloBd.qSS4.Eof do begin

                    s := 'select RECETAXINV from conversion_unid where id_articulo=' + SG1.Cells[0, i];
                    moduloBd.qSS2.sql.clear;
                    moduloBd.qSS2.sql.Add(s);
                    moduloBd.qSS2.open;

                    cantunid    := moduloBd.qSS4.fieldbyname('cantidad').asFloat / moduloBd.qSS2.fieldbyname('RECETAXINV').asFloat;
                    costoactual := NuevoCPP * cantunid;

                    moduloBd.qryexecute.close;
                    moduloBd.qryexecute.sql.Text := 'update receta_ingrediente set costo=' + N2BD(costoactual)
                                                   +' where id_articulo=' + SG1.Cells[0, i]
                                                   +' and id_receta=' + IntToStr(moduloBd.qSS4.fieldbyname('id_receta').AsInteger);
                    moduloBd.qryexecute.ExecSQL;

                    s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta=' + IntToStr(moduloBd.qSS4.fieldbyname('id_receta').AsInteger);
                    moduloBd.qSS2.sql.clear;
                    moduloBd.qSS2.sql.Add(s);
                    moduloBd.qSS2.open;

                    moduloBd.qryexecute.close;
                    moduloBd.qryexecute.sql.Text := 'update receta set costoporcion=' + N2BD(moduloBd.qSS2.fieldbyname('elcostoporcion').asFloat)
                                                   +' where id_receta=' + IntToStr(moduloBd.qSS4.fieldbyname('id_receta').AsInteger);
                    moduloBd.qryexecute.ExecSQL;

                    moduloBd.qSS4.Next;

                  end;


                  s := 'insert into detMovArt (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant, enstock, id_bodOrigen, '
                     + 'id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt, CostoUnit, StockAnt, id_bodega, id_centroingreso, borigen, bdestino) values ('
                     + IntToStr(Id_MovEdicion) + ', '
                     + IntToStr(41) + ', '
                     + txt_NumeroGuia.Text + ', '
                     + IntToStr(id_articulo) + ', '
                     + n2bd(PUnitCompra + ValorFlete) + ', '
                     + n2bd(cant_articulo) + ', '
                     + n2bd(enstock) + ', '
                     + '0, '
                     + id_bodega + ', '
                     + '1, '
                     + Format('%12.2f', [SaldoArt]) + ', '
                     + n2bd(NuevaCantidad) + ', '
                     + '0, '
                     + Format('%12.2f', [SaldoArt*CostoArt]) + ', '
                     + Format('%12.2f', [CostoArtant]) + ', '
                     + Format('%12.2f', [CostoArt]) + ', '
                     + Format('%12.2f', [STockArtAnt]) + ', '
                     + id_bodega + ', '
                     + id_centroingreso + ', '
                     + '''[R]-EditaArt #Guia: ' + txt_NumeroGuia.Text + ''', '
                     + '''' + vBDestino + ''')';

                  if   not(PQueryADO(Q2, s, 'e', ''))
                  then Exit;

                  moduloBd.qSS_Query1.sql.Clear;
                  s := 'update folio_inventario set ID_MOV=' + IntToStr(Id_MovEdicion) +' where ID_DOCUMENTO=' + txt_Guia.Text + ' and id_tipo_registro=4';
                  moduloBd.qSS_Query1.sql.Text := s;
                  moduloBd.qSS_Query1.ExecSQL;

                  // Actualizar PRECIO y ULTPRECIO en articulo. by Alex - 01/02/2024

                  s := 'update articulo set precio = ' + Format('%12.2f', [CostoArt]) + ', ultprecio = ' + SG1.Rows[i].Strings[5] + ', subida_cloud = 0 where id_articulo = ' + IntToStr(id_articulo);

                  if   not(PQueryADO(Q2, s, 'e', ''))
                  then Exit;

               end;

            end;

         end;

      end;

      Q2.close;
      Q2.sql.clear;
      Q2.sql.Add('UPDATE guia SET estado2=1, desc_porcent=' + StrOKOrNUll(DescuentoPorcentaje) + ','
               + 'SUBIDA_CLOUD=0, desc_monto=' + StrOKOrNUll(DescuentoPesos) + ','
               + ' recargo_porcent=' + StrOKOrNUll(RecargoPorcentaje) + ','
               + ' recargo_monto=' + StrOKOrNUll(RecargoPesos) + ','
               + ' fletetotal=' + StrOKOrNUll(Tflete.Caption) + ','
               + ' id_mov=' + IntToStr(Id_MovEdicion) + ','
               + ' id_comision=''' + ID_COMISION_CENTRALIZADO + ''','
               + ' centralizado=1 '
               + ' WHERE id_guia=' + txt_Guia.Text);

      LogGuia(Q2.sql.Text, 'Edicion Guia');

      Q2.ExecSQL;

      Q2.close;
      Q2.sql.clear;
      Q2.sql.Add('DELETE FROM detalle_guia WHERE id_guia=' + Trim(txt_Guia.Text));
      Q2.ExecSQL;

      for i := 0 to SG1.RowCount - 1 do begin

         if Trim(SG1.Cells[0, i]) <> '' then begin

            if   (Trim(SG1.Cells[7, i]) <> '0.00')
            then desc := SG1.Cells[7, i]
            else desc := '0';

            if   (Trim(SG1.Cells[8, i]) <> '0.00')
            then reca := SG1.Cells[8, i]
            else reca := '0';


            Q2.close;
            Q2.sql.clear;

          //  FormatSettings.ShortDateFormat := 'YYYY-MM-DD';

            Fecha_venc := SG1.rows[i].strings[12];

            dia        := copy(Fecha_venc, 1, 2);
            mes        := copy(Fecha_venc, 4, 2);
            anno       := copy(Fecha_venc, 7, 4);
            Fecha_venc := trim(anno) + '-' + trim(mes)+ '-' +trim(dia);


           if  (trim(Fecha_venc) = '')  or (trim(Fecha_venc) = '- -')
           or  (trim(Fecha_venc) = '--') then
            Q2.sql.Add('INSERT INTO detalle_guia (ID_GUIA, SUBIDA_CLOUD, ID_ARTICULO, CANTIDAD, PRECIO, CANTIDAD2,'
                     + 'PRECIO2, DESC_MONTO, fleteunit, desc_porc, RECARGO_MONTO, id_comision, centralizado) '
                     + ' VALUES ('
                     + txt_Guia.Text + ','
                     + '0,'
                     + SG1.Cells[0, i] + ','
                     + SG1.Cells[2, i] + ','
                     + SG1.Cells[3, i] + ','
                     + SG1.Cells[4, i] + ','
                     + SG1.Cells[5, i] + ','
                     + StrOKOrNUll(desc) + ','
                     + SG1.Cells[9, i] + ','
                     + SG1.Cells[6, i] + ','
                     + StrOKOrNUll(reca) + ','
                     + '''' + ID_COMISION_CENTRALIZADO +''','
                     + '1)'
                     )


           else
            Q2.sql.Add('INSERT INTO detalle_guia (ID_GUIA, SUBIDA_CLOUD, ID_ARTICULO, CANTIDAD, PRECIO, CANTIDAD2,'
                     + 'PRECIO2, DESC_MONTO, fleteunit, desc_porc, RECARGO_MONTO, fecha_vencimiento, id_comision, centralizado) '
                     + ' VALUES ('
                     + txt_Guia.Text + ','
                     + '0,'
                     + SG1.Cells[0, i] + ','
                     + SG1.Cells[2, i] + ','
                     + SG1.Cells[3, i] + ','
                     + SG1.Cells[4, i] + ','
                     + SG1.Cells[5, i] + ','
                     + StrOKOrNUll(desc) + ','
                     + SG1.Cells[9, i] + ','
                     + SG1.Cells[6, i] + ','
                     + StrOKOrNUll(reca) + ','
                     + '''' + Fecha_venc + ''','
                     + '''' + ID_COMISION_CENTRALIZADO +''','
                     + '1)'
                     );

            LogGuia(s, 'Proceso: Inserta en la Edicion Detalle_Guia');

            Q2.ExecSQL;

         end;

      end;

      moduloBd.qSS_Q2.close;
      moduloBd.qSS_Q2.sql.clear;
      moduloBd.qSS_Q2.sql.Add('select id_operador from operador where login = ''' + mainform.login + '''');
      moduloBd.qSS_Q2.open;

      id_operador := moduloBd.qSS_Q2.fieldbyname('id_operador').AsString;

      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

      id_turno := FnSelectTurno;

      moduloBd.qSS_Q2.sql.clear;
      moduloBd.qSS_Q2.sql.Add('insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora, turno) '
                            + ' values('
                            + id_operador + ','
                            + '''' + mainform.login + ''','
                            + IntToStr(41) + ','
                            + txt_NumeroGuia.Text + ','
                            + '''' + FechaBD(date) + ''','
                            + '''' + ' Edita la GUIA N° ' + txt_NumeroGuia.Text + ' del proveedor ' + txt_nombre.Text + ''','
                            + '''' + TimeToStr(time) + ''','
                            + IntToStr(id_turno) + ')'
                            );

      moduloBd.qSS_Q2.ExecSQL;

      ModuloBD.bd_sqlserver.CommitTrans;

      if   editada
      then Imprimir.Click;

   except

      if ModuloBD.bd_sqlserver.InTransaction then begin

         ShowMessage('ADVERTENCIA: No se logro insertar la informaciòn en la base de datos.'
                     +chr(13)
                     +'Por favor, intente nuevamente.');

         ModuloBD.bd_sqlserver.RollbackTrans;

      end;

   end;

   btn_Grabar.Enabled := True;

   close;

end;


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

  PQueryADO(moduloBd.qSS, sql, 'o', 'Consulta detmovart');

  if (moduloBd.qSS.RecordCount = 1) then
  begin
    Q2 := cant;
    P2 := preciounit;
    Q1 := moduloBd.qSS.fieldbyname('enstock').asFloat;
    P1 := moduloBd.qSS.fieldbyname('costounit').asFloat;
  end
  else if (moduloBd.qSS.RecordCount = 0) then
  begin
    result := 0;
    Exit;
  end;

  PT := ((Q1 * P1) + (Q2 * P2));

  if (Q1 + Q2) = 0 then
    // result:=((P1 + P2)/2) --- solucion propuesta por jimmy,  Noviembre 2007, antes del viaje a RUSIA de POPOV
    result := P1
  else
    result := ((PT) / (Q1 + Q2));

end;

procedure TfrmGuias.FormShow(Sender: TObject);
begin
  _FrmGuias := True;
  pasando := True;
  Inicializa;
  primeraVez := True;
  CargaArticulos;
  //Application.ProcessMessages;
  primeraVez := False;
  memartborrar.close;
  memartborrar.open;
  memartborrar.EmptyDataSet;
end;

procedure TfrmGuias.btn_AgregaClick(Sender: TObject);
begin
  NuevoConBoton := True;
  Application.CreateForm(TFrmMArticulos, FrmMArticulos);
  FrmMArticulos.ShowModal;
end;

procedure TfrmGuias.btn_eliminaClick(Sender: TObject);
var

  i, id_articulo_eliminado, id_mov_modificado, id_articulo, NuevoId_Mov, xidguia, bodega_origen, 
  bodega_destino, movimiento, id_centro_ingreso, fila: integer;
  
  squery, s, bod_origen, bod_destino, valor1, valor2, id_bodega, id_operador: string;
  
  invxcompra, cpp_anterior, precio_unit, cantidad_eliminada, En_stock, Saldo_en_bodega, total_dma, stock_ant,
  impuesto2, CostoArtAnt, CostoARt: real;

begin

	FilPinta := -1;
	ColPinta := -1;
	SG1.Repaint;
	xidguia := 0;
	
	if   SG1.rows[SG1.row].strings[0] = '' 
	then Exit;

	if MANDA_A_ELIMINAR then begin
	
		if Trim(SG1.Cells[0, SG1.row]) <> '' then	begin
		
			for i := SG1.row to SG1.RowCount - 1 
			do  SG1.rows[i] := SG1.rows[i + 1];

			if   SG1.RowCount > 1 
			then SG1.RowCount := SG1.RowCount - 1;
		
		end;

		if (SG1.RowCount = 1) and (SG1.Cells[0, 1] = '') then begin
		
			lblT.Caption := '0';
			lbl_total.Caption := '0.00';
		
		end;
		
		CalcTotales;
		
		MANDA_A_ELIMINAR := False;
	
	end
	else begin
	
		VALOR_RESPUESTA := MessageDlg('Está seguro que quiere eliminar ' + SG1.rows[SG1.row].strings[1] + ' ?', mtConfirmation, [mbYes, mbNo], 0);

		if (VALOR_RESPUESTA = 1) or (VALOR_RESPUESTA = 6) then begin

			if not EsNuevo(SG1.rows[SG1.row].strings[0]) then begin

				if   flag.Caption = '-1' 
				then fila := 0
				else fila := StrToInt(flag.Caption);

				A_ELIMINAR[fila].id_articulo := StrToInt(SG1.rows[SG1.row].strings[0]);
				A_ELIMINAR[fila].id_mov := StrToInt(eid_mov.Text);

				fila := fila + 1;
				flag.Caption := IntToStr(fila);

				// BY HSB
				if not memartborrar.Locate('codart', SG1.rows[SG1.row].strings[0], []) then begin
				
					memartborrar.append;
					
					memartborrarcodart.AsString := SG1.rows[SG1.row].strings[0];
					memartborrarcant.asFloat    := StrToFloatdef(SG1.rows[SG1.row].strings[2], 0);

					memartborrar.Post;

				end;

			end;
			
			if Trim(SG1.Cells[0, SG1.row]) <> '' then begin

				for i := SG1.row to SG1.RowCount - 1 
				do  SG1.rows[i] := SG1.rows[i + 1];

				if   SG1.RowCount > 1 
				then SG1.RowCount := SG1.RowCount - 1;

			end;

			if (SG1.RowCount = 1) and (SG1.Cells[0, 1] = '') then	begin
			
				lblT.Caption      := '0';
				lbl_total.Caption := '0.00';
			
			end;
			
			CalcTotales;

		end		
	
	end;

end;

procedure TfrmGuias.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  _FrmGuias := False;
  bimprimir := False;
end;

procedure TfrmGuias.FormCreate(Sender: TObject);
begin
  If USA_FECHA_VENCIMIENTO = False Then
  Begin
    SG1.ColWidths[12] := -1;
    Label5.Visible := False;
  End;

end;

procedure TfrmGuias.ImprimirClick(Sender: TObject);
var
  s, dfechavenc: string;
begin

   bimprimir := True;

   s := 'SELECT gu.id_guia, gu.nguia, pr.nombre, gu.id_proveedor, pr.rut,pr.dv, gu.fecha, dg.id_articulo, ar.nombre'
      + ',dg.desc_monto,dg.recargo_monto, dg.cantidad2,dg.Fecha_Vencimiento, dg.precio2,(dg.cantidad2*dg.precio2)'
      + ' as total,dg.fleteunit as flete,gu.fletetotal as totalf,'
      + '((dg.cantidad2*dg.precio2)-dg.desc_monto)*(ar.IMPUESTO2/100) as Ila,'
      + '((dg.cantidad2*(dg.precio2+dg.fleteunit))+dg.recargo_monto-dg.desc_monto)*(ar.IMPUESTO1/100) as Iva '
      + ' FROM articulo ar,detalle_guia dg,guia gu, proveedor pr '
      + ' where pr.id_proveedor=gu.id_proveedor and pr.nombre=''' + txt_nombre.Text + ''''
      + ' and gu.nguia=''' + txt_NumeroGuia.Text + ''' and dg.id_guia=gu.id_guia and ar.id_articulo=dg.id_articulo';

   Application.CreateForm(TFrmRptGuiasD, FrmRptGuiasD);

   if USA_FLETE = False then begin

     FrmRptGuiasD.QRLabel14.Enabled := False;
     FrmRptGuiasD.QRLabel13.Enabled := False;
     FrmRptGuiasD.QRDBText16.Enabled := False;
     FrmRptGuiasD.QRExpr4.Enabled := False;
     FrmRptGuiasD.QRLabel15.Enabled := False;
     FrmRptGuiasD.QRExpr2.Enabled := False;

   end;


   FrmRptGuiasD.qrlabelidcd.Caption :=txt_Guia.Text;

   FrmRptGuiasD.ADOQuery1.close;
   FrmRptGuiasD.ADOQuery1.sql.clear;
   FrmRptGuiasD.ADOQuery1.sql.Add(s);
   FrmRptGuiasD.ADOQuery1.open;
   FrmRptGuiasD.ADOtable1.open;
   FrmRptGuiasD.quickrep1.preview;
   FrmRptGuiasD.free;

end;

procedure TfrmGuias.SG1SelectCell(Sender: TObject; ACol, ARow: integer;
  var CanSelect: Boolean);
begin
  if sTipo = 'EDICION' then
  begin
    case ACol of
      0, 1:
        begin
          if (SG1.Cells[ACol, ARow] <> '') then
          begin

            SG1.Options := [goVertLine, goHorzLine, goFixedHorzLine,
              goFixedVertLine, goTabs];
          end
          else
          begin
            SG1.Options := [goediting, goVertLine, goHorzLine, goFixedHorzLine,
              goFixedVertLine, goTabs];

          end;
        end
    else
      SG1.Options := [goediting, goVertLine, goHorzLine, goFixedHorzLine,
        goFixedVertLine, goTabs];
    end;
  end

end;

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
    txtCodigo.setfocus;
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

procedure TfrmGuias.txtCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Ord(Key) = 13 then
  begin
    btnEnterClick(Sender);
    txtCodigo.Text := '';
    txtCodigo.setfocus;
  end;
end;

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
    txtCodigo.setfocus;
    Exit;
  end;

  // BUSCAR EL CODIGO DE BARRA
  sql := 'SELECT id_articulo, nombre FROM articulo ' +
    'WHERE codigo_barra_ucompra=' + QuotedStr(Trim(txtCodigo.Text));
  PQueryADO(QBarra, sql, 'o', 'Consulta código de barra');
  if QBarra.Eof then
  begin
    Application.MessageBox('¡Código de barra no existe!', 'Error',
      MB_ICONERROR);
    cantidad := '';
    txtCodigo.Text := '';
    txtCodigo.setfocus;
    Exit;
  end;

  // SI ES QUE HAY QUE INGRESAR CANTIDAD AL TIRO
  if chkIngresarCantidad.Checked = True then
  begin
    Code := 1;
    NombreArticulo := QBarra.fieldbyname('nombre').AsString;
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
        txtCodigo.setfocus;
        Exit;
      end;
      // VALIDAR CANTIDAD
      if Code <> 0 then
        MessageDlg('¡Ingrese una cantidad válida!', mtError, [mbOk], 0);
    end;
  end;

  SG1.row := SG1.RowCount - 1;
  SG1.Col := 0;
  SG1.Cells[SG1.Col, SG1.row] := QBarra.fieldbyname('id_articulo').AsString;

  SG1.setfocus;
  SG1SetEditText(Sender, SG1.Col, SG1.row, '.');

  if cantidad <> '' then
    SG1.Cells[4, SG1.row] := Trim(cantidad);

  // RELLENAR CASILLAS NUEVAS
  SG1.Cells[6, SG1.row] := '0.00';
  SG1.Cells[7, SG1.row] := '0.00';
  SG1.Cells[8, SG1.row] := '0.00';

  // TabulaGrilla;

  CalcTotales;

  txtCodigo.Text := '';
  txtCodigo.setfocus;

end;

procedure TfrmGuias.FormActivate(Sender: TObject);
begin
  FilPinta := -1;
  ColPinta := -1;
  SG1.ColWidths[2] := -1;
  SG1.RowCount := SG1.RowCount + 1;
  SG1.row := SG1.RowCount - 1;
  SG1.Col := 0;
  SG1.setfocus;
end;

procedure TfrmGuias.chkIngresarCantidadClick(Sender: TObject);
begin
  txtCodigo.setfocus;
end;

procedure TfrmGuias.optDescuentoTotalClick(Sender: TObject);
begin
  txtDescuentoTotal.Enabled := True;
  txtDescuentoTotal.Color := clWhite;
  txtDescuentoTotal.Text := '';
  txtPesosTotal.Text := '';

  txtPesosTotal.Color := clBtnFace;
  txtPesosTotal.Enabled := False;

  // CalcTotales;
  txtDescuentoTotal.setfocus;
end;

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

procedure TfrmGuias.optPesosTotalClick(Sender: TObject);
begin
  txtPesosTotal.Enabled := True;
  txtPesosTotal.Color := clWhite;
  txtPesosTotal.Text := '';
  txtDescuentoTotal.Text := '';

  txtDescuentoTotal.Color := clBtnFace;
  txtDescuentoTotal.Enabled := False;

  // CalcTotales;

  txtPesosTotal.setfocus;
end;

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
  CalcTotales;
end;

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

procedure TfrmGuias.optPesosClick(Sender: TObject);
var
  i: integer;
begin
  txtRecargo.Enabled := True;
  txtRecargo.Color := clWhite;
  txtRecargo.Text := '';
  txtRecargo.setfocus;

  if txtRecargo.Text = '' then
    txtRecargo.Text := '0';

  for i := 0 to SG1.RowCount - 1 do
    if SG1.Cells[0, i] <> '' then
      SG1.Cells[8, i] := '0.00';

  CalcTotales;
end;

procedure TfrmGuias.optPorcentajeClick(Sender: TObject);
var
  i: integer;
begin
  txtRecargo.Enabled := True;
  txtRecargo.Color := clWhite;
  txtRecargo.Text := '';
  txtRecargo.setfocus;

  if txtRecargo.Text = '' then
    txtRecargo.Text := '0';

  for i := 0 to SG1.RowCount - 1 do
    if SG1.Cells[0, i] <> '' then
      SG1.Cells[8, i] := '0.00';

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

  CalcTotales;
end;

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
  CalcTotales;
end;

procedure TfrmGuias.CargaArticulos;
var
  i, j: integer;
  sql, s, abrev: string;
  ValorDeQ1: string;
label denuevo;
begin
  BorraCeldas;
  moduloBd.qSS_Q1.sql.clear;
  moduloBd.qSS_Q1.sql.Add
    ('SELECT d.ID_GUIA,d.ID_ARTICULO,d.CANTIDAD,d.PRECIO,d.CANTIDAD2,d.PRECIO2,'
    + 'a.Nombre,d.DESC_MONTO, d.RECARGO,d.fleteunit,d.fecha_vencimiento,a.dias_vencimiento,'
    + 'd.RECARGO_MONTO,d.desc_porc as porce_des ' +
    'FROM detalle_guia d,articulo a' + ' WHERE d.id_guia = ' + txt_Guia.Text +
    ' AND ' + ' a.id_articulo=d.id_articulo');

  // valorDeQ1:=Q1.Text;    Revisar con Alex
  moduloBd.qSS_Q1.open;

  SG1.RowCount := 0;

  // ** RECUPERAR DESCUENTOS Y RECARGOS DE LA GUIA
  sql := 'SELECT desc_porcent, desc_monto, recargo_porcent, recargo_monto FROM guia WHERE id_guia = '''
    + txt_Guia.Text + '''';
  PQueryADO(moduloBd.qSS, sql, 'o', 'Consulta descuento y recargo');
  if (moduloBd.qSS.fieldbyname('desc_porcent').AsString <> '') then
  begin
    optDescuentoTotal.Checked := True;
    txtDescuentoTotal.Text := moduloBd.qSS.fieldbyname('desc_porcent').AsString;
  end;
  if (moduloBd.qSS.fieldbyname('desc_monto').AsString <> '') then
  begin
    optPesosTotal.Checked := True;
    txtPesosTotal.Text := moduloBd.qSS.fieldbyname('desc_monto').AsString;
  end;
  if (moduloBd.qSS.fieldbyname('recargo_porcent').AsString <> '') then
  begin
    optPorcentaje.Checked := True;
    txtRecargo.Text := moduloBd.qSS.fieldbyname('recargo_porcent').AsString;
  end;
  if (moduloBd.qSS.fieldbyname('recargo_monto').AsString <> '') then
  begin
    optPesos.Checked := True;
    txtRecargo.Text := moduloBd.qSS.fieldbyname('recargo_monto').AsString;
  end;
  // ** fin recuperar descuentos

  j := 0;
  While not moduloBd.qSS_Q1.Eof do
  begin
    FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
    s := ' SELECT' + '  unidad . ABREV ' + ' FROM  articulo ' +
      ' Inner Join  conversion_unid  ON  articulo . ID_ARTICULO  =  conversion_unid . ID_ARTICULO '
      + ' Inner Join  unidad  ON  conversion_unid . ID_UNID_COMPRA  =  unidad . ID_UNIDAD '
      + ' WHERE' + '  articulo . ID_ARTICULO  =  ''' +
      Trim(moduloBd.qSS_Q1.fieldbyname('id_articulo').AsString) + '''';
    PQueryADO(moduloBd.qSS, s, 'o',
      'Edición Artículo:seleccionando max secuencia');
    abrev := '';
    if not moduloBd.qSS.Eof then
      abrev := moduloBd.qSS.fieldbyname('abrev').AsString;

    SG1.Cells[0, j] := Trim(moduloBd.qSS_Q1.fieldbyname('id_articulo')
      .AsString);
    SG1.Cells[1, j] := Trim(moduloBd.qSS_Q1.fieldbyname('Nombre').AsString) +
      ' [' + abrev + ']';
    SG1.Cells[2, j] := Format('%12.2f',
      [moduloBd.qSS_Q1.fieldbyname('Cantidad').asFloat]);
    SG1.Cells[3, j] := Format('%12.2f',
      [moduloBd.qSS_Q1.fieldbyname('Precio').asFloat]);
    SG1.Cells[4, j] := Format('%12.2f',
      [moduloBd.qSS_Q1.fieldbyname('Cantidad2').asFloat]);
    SG1.Cells[5, j] := Format('%12.2f',
      [moduloBd.qSS_Q1.fieldbyname('Precio2').asFloat]);
    SG1.Cells[6, j] := Format('%12.2f',
      [moduloBd.qSS_Q1.fieldbyname('porce_des').asFloat]);
    SG1.Cells[7, j] := Format('%12.2f',
      [moduloBd.qSS_Q1.fieldbyname('desc_monto').asFloat]);
    SG1.Cells[8, j] := Format('%12.2f',
      [moduloBd.qSS_Q1.fieldbyname('recargo_monto').asFloat]);
    SG1.Cells[9, j] := Format('%12.2f',
      [moduloBd.qSS_Q1.fieldbyname('fleteunit').asFloat]);
    SG1.Cells[10, j] := Format('%12.2f',
      [moduloBd.qSS_Q1.fieldbyname('fleteunit').asFloat *
      moduloBd.qSS_Q1.fieldbyname('Cantidad2').asFloat]);
    SG1.Cells[12, j] := moduloBd.qSS_Q1.fieldbyname
      ('fecha_vencimiento').AsString;


     if moduloBd.qSS_Q1.FieldByName('Fecha_vencimiento').IsNull then
     begin

       SG1.Cells[12, j] := '';

     end
     else
     begin

       SG1.Cells[12, j] := formatdatetime('dd-mm-yyyy',
         moduloBd.qSS_Q1.fieldbyname('Fecha_vencimiento').Asdatetime);

     end;

     moduloBd.qSS_Q1.Next;

     inc(j);

     If not moduloBd.qSS_Q1.Eof then
       SG1.RowCount := SG1.RowCount + 1;

   end;

   moduloBd.qSS_Q1.sql.clear;
   moduloBd.qSS_Q1.sql.Add
    (' SELECT p.id_proveedor, p.nombre, p.rut, p.dv, g.fecha, g.id_mov ' +
    ' FROM  guia g left join proveedor p on (g.id_proveedor=p.id_proveedor)' +
    ' WHERE g.id_guia = ' + txt_Guia.Text + '  ' + ' ');
  moduloBd.qSS_Q1.open;

  If not moduloBd.qSS_Q1.Eof then
  begin
    txt_nombre.Text := moduloBd.qSS_Q1.fieldbyname('nombre').AsString;
    txt_rut.Text := moduloBd.qSS_Q1.fieldbyname('rut').AsString;
    txt_dv.Text := moduloBd.qSS_Q1.fieldbyname('dv').AsString;
    cbx_fecha.date := moduloBd.qSS_Q1.fieldbyname('fecha').asdatetime;
    eid_mov.Text := moduloBd.qSS_Q1.fieldbyname('id_mov').AsString;
  end;

  // ------- copiar en sg2 el contenido de sg1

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
    SG2.Cells[12, i] := SG1.Cells[12, i];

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


procedure TfrmGuias.txtDescuentoTotalExit(Sender: TObject);
var
  i, Code: integer;
begin
  if txtDescuentoTotal.Text = '' then
    txtDescuentoTotal.Text := '0';

  if StrToInt(txtDescuentoTotal.Text) > 100 then
  begin
    Application.Title := 'Advertencia';
    ShowMessage(' El descuento no puede ser superior a 100 %');
    txtDescuentoTotal.Text := '0';
    Exit;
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
  CalcTotales;
end;

procedure TfrmGuias.txtPesosTotalExit(Sender: TObject);
var
  i: integer;
begin
  if txtPesosTotal.Text = '' then
    txtPesosTotal.Text := '0';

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
  CalcTotales;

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
  CalcTotales;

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
      PQueryADO(Q1, s, 'o', 'ID_LOCAL OC: WebService');

      ila := Q1.fieldbyname('impuesto2').AsString;
      Iva := Q1.fieldbyname('impuesto1').AsString;
      ult_precio := Q1.fieldbyname('precio').AsString;
      id := Q1.fieldbyname('id_articulo').AsString;

      s := 'select cu.INVXUTILIZABLE as usa,u.ABREV as unid,' +
        'u2.NOMBRE as compra,u3.nombre as receta ' +
        'from conversion_unid cu,unidad u,unidad u2, unidad u3 ' +
        'where cu.ID_UNID_INVENTARIO=u.ID_UNIDAD and cu.ID_UNID_COMPRA=u2.ID_UNIDAD '
        + 'and cu.ID_UNID_RECETA=u3.ID_UNIDAD ' + 'and cu.id_articulo=' +
        SG1.rows[SG1.row].strings[0];
      PQueryADO(Q1, s, 'o', 'ID_LOCAL OC: WebService');
      if Trim(SG1.rows[SG1.row].strings[4]) = '' then
        cantidad := 0
      Else
        cantidad := StrToFloatdef(SG1.rows[SG1.row].strings[4], 0);

      utilizable := Q1.fieldbyname('usa').asFloat * cantidad;
      ucompra := Q1.fieldbyname('compra').AsString;
      ureceta := Q1.fieldbyname('receta').AsString;
      SG1.ShowHint := True;
      SG1.Hint := 'Articulo : ' + id + chr(13) + 'Costo : ' + ult_precio +
        chr(13) + 'Iva : ' + Iva + chr(13) + 'Ila : ' + ila + chr(13) +
        'Unidad Inv : ' + Q1.fieldbyname('unid').AsString + chr(13) +
        'Utilizable : ' + FloatToStr(utilizable) + chr(13) + 'Unid. Compra : ' +
        ucompra + chr(13) + 'Unid. Receta : ' + ureceta;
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
    Value := '##-##-####';

end;

end.
