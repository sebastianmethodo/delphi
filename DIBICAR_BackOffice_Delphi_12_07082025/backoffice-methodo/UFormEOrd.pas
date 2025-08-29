unit UFormEOrd;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Grids, DBGrids, StdCtrls, ComCtrls, math, Vcl.ExtCtrls, Data.Win.ADODB, Vcl.OleServer, Excel2000, ExcelXP,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFormEOrd = class(TForm)
    GroupBox1: TGroupBox;
    LTitulo: TLabel;
    LSubTi: TLabel;
    DArt: TDataSource;
    DMod: TDataSource;
    Label2: TLabel;
    Marca: TEdit;
    Orden: TEdit;
    Prov: TEdit;
    Provee: TEdit;
    Guia: TEdit;
    Label1: TLabel;
    Eorden: TEdit;
    Lorden: TLabel;
    BFalta: TcxButton;
    BAceptar: TcxButton;
    Fecha: TLabel;
    MFecha: TDateTimePicker;
    Label9: TLabel;
    Label6: TLabel;
    Rut: TEdit;
    Label7: TLabel;
    Dv: TEdit;
    Label3: TLabel;
    Codigo: TEdit;
    Label4: TLabel;
    Button2: TcxButton;
    Button1: TcxButton;
    Panel1: TPanel;
    Label29: TLabel;
    DBArt: TDBGrid;
    DBMod: TDBGrid;
    GroupBox2: TGroupBox;
    Btn_Eliminar: TcxButton;
    qSS_QArt: TADOQuery;
    qSS_QMod: TADOQuery;
    qSS_NGuia: TADOQuery;
    qSS_QLee: TADOQuery;
    qSS_QSel: TADOQuery;
    qSS_QArtid_articulo: TIntegerField;
    qSS_QArtid_proveedor: TIntegerField;
    qSS_QArtnombre: TWideStringField;
    qSS_QArtflete: TBCDField;
    qSS_QArtprecio: TFloatField;
    qSS_QArtcantidad: TFloatField;
    qSS_QArtfecha_vencimiento: TDateTimeField;
    qSS_QArtUnidad: TWideStringField;
    qSS_QModID_MODIFICA: TIntegerField;
    qSS_QModID_GUIA: TIntegerField;
    qSS_QModID_PROVEEDOR: TIntegerField;
    qSS_QModID_ARTICULO: TIntegerField;
    qSS_QModGUI_ID_GUIA: TIntegerField;
    qSS_QModNOMBRE: TWideStringField;
    qSS_QModPINICIAL: TWideStringField;
    qSS_QModPFINAL: TWideStringField;
    qSS_QModCINICIAL: TWideStringField;
    qSS_QModCFINAL: TWideStringField;
    qSS_QModUCOMPRA: TWideStringField;
    qSS_QModMARCA: TIntegerField;
    qSS_QModFECHA: TWideStringField;
    qSS_QLeeID_BODEGA: TIntegerField;
    qSS_QLeeID_ARTICULO: TIntegerField;
    qSS_QLeecantidad: TBCDField;
    qSS_QLeeUNID: TWideStringField;
    qSS_QLeeNOMBRE: TWideStringField;
    qSS_QLeeSECUENCIA: TIntegerField;
    qSS_QLeeID_SUBRECETA: TIntegerField;
    qSS_QLeestockini: TBCDField;
    qSS_QLeecostoini: TBCDField;
    qSS_QLeeSUBIDA_CLOUD: TIntegerField;
    qSS_QLeeSMIN: TFloatField;
    qSS_QLeeSMAX: TFloatField;
    qSS_QLeeSQUIEBRE: TFloatField;
    qSS_QSelid_proveedor: TAutoIncField;
    qSS_QSelRUT: TIntegerField;
    qSS_QSelDV: TWideStringField;
    qSS_QSelNOMBRE: TWideStringField;
    qSS_QSelGIRO: TWideStringField;
    qSS_QSelDIRECCION: TWideStringField;
    qSS_QSelCOMUNA: TWideStringField;
    qSS_QSelCIUDAD: TWideStringField;
    qSS_QSelTELEFONO_OP1: TWideStringField;
    qSS_QSelTELEFONO_OP2: TWideStringField;
    qSS_QSelFECHA_INGRESO: TWideStringField;
    qSS_QSelFECHA_MOD: TDateField;
    qSS_QSelid_local: TIntegerField;
    qSS_QSelSUBIDA_CLOUD: TIntegerField;
    qSS_NGuiaID_GUIA: TAutoIncField;
    qSS_NGuiaNGUIA: TWideStringField;
    qSS_NGuiaID_ORDEN: TIntegerField;
    qSS_NGuiaFECHA: TDateField;
    qSS_NGuiaESTADO: TWideStringField;
    qSS_NGuiaID_FACTURA: TIntegerField;
    qSS_NGuiaID_PROVEEDOR: TIntegerField;
    qSS_NGuiaID_NOTACREDITO: TIntegerField;
    qSS_NGuiaid_mov: TIntegerField;
    qSS_NGuiaestado2: TIntegerField;
    qSS_NGuiaFECHA_SISTEMA: TDateField;
    qSS_NGuiaDESC_PORCENT: TIntegerField;
    qSS_NGuiaDESC_MONTO: TIntegerField;
    qSS_NGuiaRECARGO_PORCENT: TIntegerField;
    qSS_NGuiaRECARGO_MONTO: TIntegerField;
    qSS_NGuiaID_GUIA_ORIGEN: TIntegerField;
    qSS_NGuiaID_GUIACENTRALIZADOR: TIntegerField;
    qSS_NGuiaESTADOCENTRALIZADOR: TWideStringField;
    qSS_NGuiaFLETETOTAL: TBCDField;
    qSS_NGuiaSUBIDA_CLOUD: TIntegerField;
    edobservacion: TEdit;
    ExcelApplication1: TExcelApplication;
    procedure BAceptarClick(Sender: TObject);
    procedure BFaltaClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    Procedure RecalculaArtGenerico(Const Id_Art_Hijo: string;
      Id_Art_Padre: string);
    procedure Btn_EliminarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function LogGuiCOrden(squery, detalle: string): Boolean;

  end;

var
  FormEOrd: TFormEOrd;
  guiaN: integer;
  cantunid, costoactual: real;

procedure SetProveedor;

implementation

uses dmbd, UFormMGuia, UFormCambiOrden, UFormNuevaGuia, MAIN, DecGral, shared, UFrmAyuda;

{$R *.DFM}

Procedure TFormEOrd.RecalculaArtGenerico(Const Id_Art_Hijo: string;
  Id_Art_Padre: string);
var
  s, Cant_a_Transferir, id_bodega_Tmp, squery, Costo_ArtAnt: string;
  Costo_Art, Saldo_Art, Saldo_en_bodegas, Stock_ArtAnt: string;
  PUnitCompra, en_stock, Nombre_Bodega, Id_Bodega_Compra: string;
  id_mov: integer;
begin
  // ---
  formatsettings.ShortDateFormat := 'YYYY-MM-DD';
  s := 'insert into movart (tipo,fecha,descripcion) values (' + '29,'
  // Transformación de Articulo Generico
    + '''' + DateToStr(date) + ''',' + '''Traspaso de A.Hijo Guía.C/OC#' +
    Eorden.Text + 'A.Padre ' + Id_Art_Padre + ''')';
  PqueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

  s := 'SELECT SCOPE_IDENTITY() AS ultimo';
  PqueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');
  id_mov := ModuloBD.qSS.fieldbyname('ultimo').asinteger;
  // ------------------------------------------------

  s := 'select id_bodega, cantidad from stock_bodega where id_articulo = ' +
    Id_Art_Hijo + ' and cantidad > 0';
  PqueryADO(ModuloBD.qSS, s, 'o', 'buscando bodegas donde este el art. hijo');
  while not ModuloBD.qSS.Eof do
  begin
    Cant_a_Transferir := ModuloBD.qSS.fieldbyname('cantidad').asstring;
    id_bodega_Tmp := ModuloBD.qSS.fieldbyname('id_bodega').asstring;

    // Nombre Bodega Tmp
    s := 'select nombre from bodega where id_bodega = ' + id_bodega_Tmp;
    PqueryADO(ModuloBD.qSS3, s, 'o', 'Nombre Bodega');
    Nombre_Bodega := ModuloBD.qSS3.fieldbyname('nombre').asstring;

    // Calculos Art.Hijo
    // Costo_Articulo
    squery := 'select max(id_mov) as maximo from detmovart where id_articulo='''
      + Id_Art_Hijo + '''';
    PqueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    If trim(ModuloBD.qSS3.fieldbyname('maximo').asstring) <> '' then
    begin
      squery := 'select CostoUnit from detmovart where id_mov=''' +
        trim(ModuloBD.qSS3.fieldbyname('maximo').asstring) +
        ''' and id_articulo = ''' + Id_Art_Hijo + '''';
      PqueryADO(ModuloBD.qSS3, squery, 'o',
        'Edición Artículo:seleccionando max secuencia');
      if (ModuloBD.qSS3.fieldbyname('CostoUnit').asFloat <> 0) then
        Costo_Art := ModuloBD.qSS3.fieldbyname('CostoUnit').asstring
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
    PqueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_Art := ModuloBD.qSS3.fieldbyname('saldo').asstring
    else
      Saldo_Art := '0';

    // Saldo total en bodegas
    squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Hijo;
    PqueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_en_bodegas := ModuloBD.qSS3.fieldbyname('saldo').asstring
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
      + Id_Art_Hijo;
    ModuloBD.qSS4.sql.clear;
    ModuloBD.qSS4.sql.add(s);
    ModuloBD.qSS4.open;

    ModuloBD.qSS4.First;
    While not ModuloBD.qSS4.Eof do
    begin

      s := 'select RECETAXINV from conversion_unid where id_articulo=' +
        Id_Art_Hijo;
      ModuloBD.qSS2.sql.clear;
      ModuloBD.qSS2.sql.add(s);
      ModuloBD.qSS2.open;

      cantunid := ModuloBD.qSS4.fieldbyname('cantidad').asFloat /
        ModuloBD.qSS2.fieldbyname('RECETAXINV').asFloat;
      costoactual := StrToFloat(Costo_Art) * cantunid;

      ModuloBD.qryexecute.Close;
      ModuloBD.qryexecute.sql.Text := 'update receta_ingrediente set costo=' +
        n2bd(costoactual) + ' where id_articulo=' + Id_Art_Hijo +
        ' and id_receta=' + intToStr(ModuloBD.qSS4.fieldbyname('id_receta')
        .asinteger);
      ModuloBD.qryexecute.ExecSQL;

      s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='
        + intToStr(ModuloBD.qSS4.fieldbyname('id_receta').asinteger);
      ModuloBD.qSS2.sql.clear;
      ModuloBD.qSS2.sql.add(s);
      ModuloBD.qSS2.open;

      ModuloBD.qryexecute.Close;
      ModuloBD.qryexecute.sql.Text := 'update receta set costoporcion=' +
        n2bd(ModuloBD.qSS2.fieldbyname('elcostoporcion').asFloat) +
        ' where id_receta=' + intToStr(ModuloBD.qSS4.fieldbyname('id_receta')
        .asinteger);
      ModuloBD.qryexecute.ExecSQL;

      ModuloBD.qSS4.Next;
    end;

    /// ////////////////////////////////////////////

    // Inserto en DetMovArt - Art.Hijo (-)
    squery := 'insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,'
      + 'enstock,id_bodega,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,'
      + 'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino)' +
      ' values (' + intToStr(id_mov) + ',' + '29,'
    // Transformación de Articulo Generico
      + intToStr(id_mov) + ',' + Id_Art_Hijo + ',' + PUnitCompra + ',' +
      Cant_a_Transferir + ',' + en_stock + ',' // enstock
      + id_bodega_Tmp + ',' + id_bodega_Tmp + ',' + id_bodega_Tmp + ',' + '-1,'
      + Saldo_Art + ',' + '0,' // DEBE
      + Cant_a_Transferir + ',' // HABER
      + Format('%12.2f', [StrToFloat(Saldo_Art) * StrToFloat(Costo_Art)]) + ','
      + Format('%12.2f', [StrToFloat(Costo_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Stock_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Costo_Art)]) + ',1,"TRANSF.ART.GENERICO",'''
      + Nombre_Bodega + ''')';
    PqueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');
    // Fin DetMovArt

    // Actualizamos Stock en Stock_bodega del Art.Hijo
    s := 'update stock_bodega set cantidad = ' + Saldo_Art +
      ', subida_cloud=0 where id_articulo = ' + Id_Art_Hijo +
      ' and id_bodega = ' + id_bodega_Tmp;
    PqueryADO(ModuloBD.qSS3, s, 'e',
      'updateando los stock bodega del articulo hijo');

    // -------------------------------------------------------------------------------

    // Calculos Art.Padre
    // updateo los stock bodega del Art.Padre
    s := 'select id_bodega from articulo where id_articulo = ' + Id_Art_Padre;
    PqueryADO(ModuloBD.qSS3, s, 'o', 'buscando bodega compra articulo padre');
    Id_Bodega_Compra := ModuloBD.qSS3.fieldbyname('id_bodega').asstring;
    // Bodega compra Art.Padre

    // Nombre Bodega Compra
    s := 'select nombre from bodega where id_bodega = ' + Id_Bodega_Compra;
    PqueryADO(ModuloBD.qSS3, s, 'o', 'Nombre Bodega');
    Nombre_Bodega := ModuloBD.qSS3.fieldbyname('nombre').asstring;

    // Costo_Articulo
    squery := 'select max(id_mov) as maximo from detmovart where id_articulo='''
      + Id_Art_Padre + '''';
    PqueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');

    If trim(ModuloBD.qSS3.fieldbyname('maximo').asstring) <> '' then
    begin
      squery := 'select CostoUnit from detmovart where id_mov=''' +
        trim(ModuloBD.qSS3.fieldbyname('maximo').asstring) +
        ''' and id_articulo = ''' + Id_Art_Padre + '''';
      PqueryADO(ModuloBD.qSS3, squery, 'o',
        'Edición Artículo:seleccionando max secuencia');
      if (ModuloBD.qSS3.fieldbyname('CostoUnit').asFloat <> 0) then
        Costo_Art := ModuloBD.qSS3.fieldbyname('CostoUnit').asstring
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
    PqueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_Art := ModuloBD.qSS3.fieldbyname('saldo').asstring
    else
      Saldo_Art := '0';

    // Saldo total en bodegas
    squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Padre;
    PqueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_en_bodegas := ModuloBD.qSS3.fieldbyname('saldo').asstring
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

    // BY HSB se actualiza costocpp en receta_ingrediente  y receta
    s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo='
      + Id_Art_Padre;
    ModuloBD.qSS4.sql.clear;
    ModuloBD.qSS4.sql.add(s);
    ModuloBD.qSS4.open;

    ModuloBD.qSS4.First;
    While not ModuloBD.qSS4.Eof do
    begin

      s := 'select RECETAXINV from conversion_unid where id_articulo=' +
        Id_Art_Padre;
      ModuloBD.qSS2.sql.clear;
      ModuloBD.qSS2.sql.add(s);
      ModuloBD.qSS2.open;

      cantunid := ModuloBD.qSS4.fieldbyname('cantidad').asFloat /
        ModuloBD.qSS2.fieldbyname('RECETAXINV').asFloat;
      costoactual := StrToFloat(Costo_Art) * cantunid;

      ModuloBD.qryexecute.Close;
      ModuloBD.qryexecute.sql.Text := 'update receta_ingrediente set costo=' +
        n2bd(costoactual) + ' where id_articulo=' + Id_Art_Padre +
        ' and id_receta=' + intToStr(ModuloBD.qSS4.fieldbyname('id_receta')
        .asinteger);
      ModuloBD.qryexecute.ExecSQL;

      s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='
        + intToStr(ModuloBD.qSS4.fieldbyname('id_receta').asinteger);
      ModuloBD.qSS2.sql.clear;
      ModuloBD.qSS2.sql.add(s);
      ModuloBD.qSS2.open;

      ModuloBD.qryexecute.Close;
      ModuloBD.qryexecute.sql.Text := 'update receta set costoporcion=' +
        n2bd(ModuloBD.qSS2.fieldbyname('elcostoporcion').asFloat) +
        ' where id_receta=' + intToStr(ModuloBD.qSS4.fieldbyname('id_receta')
        .asinteger);
      ModuloBD.qryexecute.ExecSQL;

      ModuloBD.qSS4.Next;
    end;

    /// ////////////////////////////////////////////

    // Inserto en DetMovArt - Art.Padre (+)
    squery := 'insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,'
      + 'enstock,id_bodega,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,'
      + 'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino)' +
      ' values (' + intToStr(id_mov) + ',' + '29,'
    // Transformación de Articulo Generico
      + intToStr(id_mov) + ',' + Id_Art_Padre + ',' + PUnitCompra + ',' +
      Cant_a_Transferir + ',' + en_stock + ',' // enstock
      + Id_Bodega_Compra + ',' + Id_Bodega_Compra + ',' + Id_Bodega_Compra + ','
      + '1,' + Saldo_Art + ',' + Cant_a_Transferir + ',' // DEBE
      + '0,' // HABER
      + Format('%12.2f', [StrToFloat(Saldo_Art) * StrToFloat(Costo_Art)]) + ','
      + Format('%12.2f', [StrToFloat(Costo_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Stock_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Costo_Art)]) + ',1,"TRANSF.ART.GENERICO",'''
      + Nombre_Bodega + ''')';
    PqueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');
    // Fin DetMovArt

    // Actualizamos los Stock en Art.Padre
    s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad + ' +
      Cant_a_Transferir + ' where id_articulo = ' + Id_Art_Padre +
      ' and id_bodega = ' + Id_Bodega_Compra;
    PqueryADO(ModuloBD.qSS3, s, 'e', 'actualizando bodega compra Art.Padre');

    ModuloBD.qSS.Next;
  end;

  // ----
end;

procedure TFormEOrd.BAceptarClick(Sender: TObject);
var

  vBDestino, squery, coma, id_bodega, id_centroIngreso, invxcompra, id_operador, unidad, s, IdComision,
  Id_Articulo_Padre, sobserva : string;

  i, id_mov, id_articulo, id_turno : integer;

  costoArt, saldoart, impuesto2, TSaldoArtAnt, enstock, Tsaldoart, PUnitCompra, costoartant,
  cant_articulo, stockArtAnt, nmov, ValorFlete, CPPflete, imp2 : real;

  lafecha: tdatetime;

begin

   formatsettings.ShortDateFormat := VSDFBD;

   s := 'select codigo, valor, activo from parametro where codigo=248';

   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.sql.clear;
   ModuloBD.qSS_Query1.sql.add(s);
   ModuloBD.qSS_Query1.open;

   if ModuloBD.qSS_Query1.fieldbyname('valor').asinteger = 1 then begin

      s := 'select diafiscal from conf_sistema ';

      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.sql.clear;
      ModuloBD.qSS_Query1.sql.add(s);
      ModuloBD.qSS_Query1.open;

      lafecha := ModuloBD.qSS_Query1.fieldbyname('diafiscal').Asdatetime;

   end
   else lafecha := date();

   ModuloBD.bd_sqlserver.BeginTrans;

   try

      formatsettings.ShortDateFormat := 'yyyy-mm-dd';

      s := 'insert into guia (nguia, id_orden, fecha, estado, id_proveedor, estado2) values ('
          +trim(Guia.Text)+','
          +trim(Eorden.Text)+','
          +''''+DateToStr(lafecha)+''','
          +''''+trim(Marca.Text)+''','
          +formnuevaguia.qSS_SinGuiaId_proveedor.asstring + ','
          +'0)';

      if   not(PqueryADO(ModuloBD.qSS_QEstado, s, 'e', 'Insertando Guia CON OC'))
      then Exit;

      s := 'SELECT SCOPE_IDENTITY() AS ultimo';

      if   not(PqueryADO(ModuloBD.qSS, s, 'o', 'Obteniendo ultimo ID_GUIA'))
      then Exit;

      guiaN := ModuloBD.qSS.fieldbyname('ultimo').asinteger;

      s := 'update orden set Guia = ''S'' where id_orden = ' + trim(Eorden.Text);

      if   not(PqueryADO(ModuloBD.qSS_QEstado, s, 'e', ''))
      then Exit;

      s := 'SELECT dt.ID_ORDEN, dt.ID_ARTICULO, dt.CANTIDAD, dt.PRECIO, a.flete, dt.fecha_vencimiento '
         + 'FROM detalle_orden dt, articulo a WHERE dt.id_orden = ' + Eorden.Text + ' and a.id_articulo=dt.ID_ARTICULO';

      if   not(PqueryADO(ModuloBD.qSS, s, 'o', ''))
      then Exit;

      while not ModuloBD.qSS.Eof do begin

         if ModuloBD.qSS.fieldbyname('fecha_vencimiento').asstring = '' then begin

            s := 'INSERT INTO detalle_guia (id_guia, ID_ARTICULO, CANTIDAD, PRECIO, fleteunit, CANTIDAD2, PRECIO2,'
               + 'DESC_MONTO, RECARGO_MONTO, RECARGO) VALUES ('
               + intToStr(guiaN) + ','
               + ModuloBD.qSS.fieldbyname('id_articulo').asstring + ','
               + ModuloBD.qSS.fieldbyname('cantidad').asstring + ','
               + ModuloBD.qSS.fieldbyname('precio').asstring + ','
               + ModuloBD.qSS.fieldbyname('flete').asstring + ','
               + ModuloBD.qSS.fieldbyname('cantidad').asstring + ','
               + ModuloBD.qSS.fieldbyname('precio').asstring + ','
               + '0' + ','
               + '0' + ','
               + '0' + ')';

         end
         else begin

            s := 'INSERT INTO detalle_guia (id_guia, ID_ARTICULO, CANTIDAD, PRECIO, fleteunit, fecha_vencimiento, CANTIDAD2, PRECIO2,'
               + 'DESC_MONTO, RECARGO_MONTO, RECARGO) VALUES ('
               + intToStr(guiaN) + ','
               + ModuloBD.qSS.fieldbyname('id_articulo').asstring + ','
               + ModuloBD.qSS.fieldbyname('cantidad').asstring + ','
               + ModuloBD.qSS.fieldbyname('precio').asstring + ','
               + ModuloBD.qSS.fieldbyname('flete').asstring + ','
               + '''' + ModuloBD.qSS.fieldbyname('fecha_vencimiento').asstring + ''','
               + ModuloBD.qSS.fieldbyname('cantidad').asstring + ','
               + ModuloBD.qSS.fieldbyname('precio').asstring + ','
               + '0' + ','
               + '0' + ','
               + '0' + ')';

         end;

         if   not(PqueryADO(ModuloBD.qSS2, s, 'e', 'Insertando Detalle Guia'))
         then Exit;

         ModuloBD.qSS.Next;

      end;

      qSS_QArt.Close;
      qSS_QArt.open;
      qSS_QArt.First;

      i := 0;

      formatsettings.ShortDateFormat := 'yyyy-mm-dd';

      s := 'insert into movart (tipo, fecha, descripcion) values ('
         + intToStr(TMA_GUIA) + ','
         + '''' + DateToStr(lafecha) + ''','
         + '''Guia despacho Nº' + Guia.Text + 'Proveedor Nº' + formnuevaguia.qSS_SinGuiaId_proveedor.asstring + ''')';

      if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt'))
      then Exit;

      s := 'SELECT SCOPE_IDENTITY() AS ultimo';

      if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt'))
      then Exit;

      id_mov := ModuloBD.qSS.fieldbyname('ultimo').asinteger;

      insertofolioinventario := False;

      repeat

         ModuloBD.qSS_Query1.Close;

         s := 'insert into folio_inventario (ID_DOCUMENTO, ID_MOV, ID_TIPO_REGISTRO, DESCRIPCION, FECHA) values ('
            + intToStr(guiaN) + ','
            + intToStr(id_mov) + ','
            + '4,'
            + QuotedStr('Guia CON OC') + ','
            + QuotedStr(fechabd(lafecha))
            + ')';
         ModuloBD.qSS_Query1.sql.Text := s;
         ModuloBD.qSS_Query1.ExecSQL;

         ModuloBD.qryexecute.Close;
         ModuloBD.qryexecute.sql.Text := 'select ID_DOCUMENTO from folio_inventario where ID_DOCUMENTO='+intToStr(guiaN);
         ModuloBD.qryexecute.open;

         if   ModuloBD.qryexecute.recordcount > 0
         then insertofolioinventario := true;

      until insertofolioinventario;

      while i < qSS_QArt.recordcount do begin


         s := 'select id_bodega,impuesto2,id_artpadre from articulo where id_articulo = ' + qSS_QArtid_articulo.asstring;

         if   not(PQueryADO(ModuloBD.qSS_QEstado, s, 'o', 'Buscando Art'))
         then Exit;

         id_bodega         := ModuloBD.qSS_QEstado.fieldbyname('id_bodega').asstring;
         impuesto2         := ModuloBD.qSS_QEstado.fieldbyname('impuesto2').asFloat;
         Id_Articulo_Padre := ModuloBD.qSS_QEstado.fieldbyname('id_artpadre').asstring;
         imp2              := impuesto2 / 100;

         s := 'select nombre from Bodega where id_bodega = ' + id_bodega;

         if   not(PQueryADO(ModuloBD.qSS_QEstado, s, 'o', 'Buscando Art'))
         then Exit;

         vBDestino := ModuloBD.qSS_QEstado.fieldbyname('nombre').asstring;

         s := 'select id_centroIngreso from cingreso_bodega where id_articulo = ' + qSS_QArtid_articulo.asstring + ' and id_bodega = ' + id_bodega;

         if   not(PQueryADO(ModuloBD.qSS_QEstado, s, 'o', ''))
         then Exit;

         if   ModuloBD.qSS_QEstado.fieldbyname('id_centroIngreso').asstring <> ''
         then id_centroIngreso := ModuloBD.qSS_QEstado.fieldbyname('id_centroIngreso').asstring
         else id_centroIngreso := '1';

         s := 'select invxcompra,id_unid_inventario from conversion_unid where id_articulo='+qSS_QArtid_articulo.asstring;

         if   not(PQueryADO(ModuloBD.qSS_QEstado, s, 'o', ''))
         then Exit;

         invxcompra := ModuloBD.qSS_QEstado.fieldbyname('invxcompra').asstring;
         unidad     := ModuloBD.qSS_QEstado.fieldbyname('id_unid_inventario').asstring;
         CPPflete   := StrToFloat(ModuloBD.qSS_QEstado.fieldbyname('invxcompra').asstring);
         ValorFlete := (qSS_QArtflete.asFloat) / CPPflete;
         ValorFlete := ValorFlete / (1 + imp2);

         nmov          := StrToFloat(Guia.Text);
         id_articulo   := strToint(qSS_QArtid_articulo.asstring);
         cant_articulo := StrToFloat(qSS_QArtcantidad.asstring) * StrToFloat(invxcompra);
         saldoart      := FnSaldoArtBod(id_articulo, strToint(id_bodega)) + cant_articulo;
         stockArtAnt   := FnSaldoArtBod(id_articulo, strToint(id_bodega));
         costoartant   := FnCostoActualArt(id_articulo);
         TSaldoArtAnt  := FnSaldoArt(id_articulo);
         enstock       := TSaldoArtAnt + cant_articulo;

         if   TSaldoArtAnt < 0
         then TSaldoArtAnt := 0;

         Tsaldoart   := TSaldoArtAnt + cant_articulo;
         PUnitCompra := (StrToFloat(qSS_QArtprecio.asstring) / StrToFloat(invxcompra));

         case TIPOCOSTEO OF

            CLIFO : costoArt := PUnitCompra;
            CPP   : costoArt := CalculaCPP(id_articulo, cant_articulo, PUnitCompra + ValorFlete);
            CPM   : costoArt := (TSaldoArtAnt * costoartant + cant_articulo * PUnitCompra) / Tsaldoart;

         else

            costoArt := (TSaldoArtAnt * costoartant + cant_articulo * (PUnitCompra + ValorFlete)) / Tsaldoart;

         end;

         s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo='+intToStr(id_articulo);

         ModuloBD.qSS4.sql.clear;
         ModuloBD.qSS4.sql.add(s);
         ModuloBD.qSS4.open;

         ModuloBD.qSS4.First;

         while not ModuloBD.qSS4.Eof do begin

            s := 'select RECETAXINV from conversion_unid where id_articulo='+intToStr(id_articulo);

            ModuloBD.qSS2.sql.clear;
            ModuloBD.qSS2.sql.add(s);
            ModuloBD.qSS2.open;

            cantunid := ModuloBD.qSS4.fieldbyname('cantidad').asFloat / ModuloBD.qSS2.fieldbyname('RECETAXINV').asFloat;
            costoactual := costoArt * cantunid;

            ModuloBD.qryexecute.Close;
            ModuloBD.qryexecute.sql.Text := 'update receta_ingrediente set costo='+n2bd(costoactual)
                                           +' where id_articulo='+intToStr(id_articulo)
                                           +' and id_receta='+intToStr(ModuloBD.qSS4.fieldbyname('id_receta').asinteger);
            ModuloBD.qryexecute.ExecSQL;

            s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='+intToStr(ModuloBD.qSS4.fieldbyname('id_receta').asinteger);

            ModuloBD.qSS2.sql.clear;
            ModuloBD.qSS2.sql.add(s);
            ModuloBD.qSS2.open;

            ModuloBD.qryexecute.Close;
            ModuloBD.qryexecute.sql.Text := 'update receta set costoporcion='+n2bd(ModuloBD.qSS2.fieldbyname('elcostoporcion').asFloat)
                                           +' where id_receta='+intToStr(ModuloBD.qSS4.fieldbyname('id_receta').asinteger);
            ModuloBD.qryexecute.ExecSQL;

            ModuloBD.qSS4.Next;

         end;

         squery := 'insert into detMovArt (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant, enstock, id_bodOrigen,'
                  +'id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt, CostoUnit, StockAnt, id_bodega,'
                  +'id_centroingreso,borigen,bdestino) '
                  +' values ('
                  + intToStr(id_mov) + ','
                  + '1,'
                  + FloatToStr(nmov) + ','
                  + intToStr(id_articulo) + ','
                  + n2bd(PUnitCompra + ValorFlete) + ','
                  + n2bd(cant_articulo) + ','
                  + n2bd(enstock) + ','
                  + '0,'
                  + id_bodega + ','
                  + '1,'
                  + Format('%12.2f', [saldoart]) + ','
                  + n2bd(cant_articulo) + ','
                  + '0,'
                  + Format('%12.2f', [saldoart * costoArt]) + ','
                  + Format('%12.2f', [costoartant]) + ','
                  + Format('%12.2f', [costoArt]) + ','
                  + Format('%12.2f', [stockArtAnt]) + ','
                  + id_bodega + ','
                  + id_centroIngreso + ',''' + Prov.Text
                  + ' [G]' + ''','''
                  + vBDestino + ''''
                  + ')';

         if   not(PQueryADO(ModuloBD.qSS3, squery, 'e', ''))
         then Exit;

         squery := 'update articulo set precio=' + n2bd(costoArt)
                  +', ultprecio= ' + n2bd(PUnitCompra * StrToFloat(invxcompra)) + ','
                  +'subida_cloud=0 where id_articulo=' + intToStr(id_articulo);

         if   not(PqueryADO(ModuloBD.qSS3, squery, 'e', ''))
         then Exit;

         s := 'select * from stock_bodega where id_articulo = ' + qSS_QArtid_articulo.asstring + ' AND id_bodega = ' + id_bodega;

         if   not(PqueryADO(qSS_QLee, s, 'o', 'Buscando Art'))
         then Exit;

         if qSS_QLee.recordcount > 0 then begin

            s := 'update stock_bodega set Cantidad =' + qSS_QArtcantidad.asstring + '*' + invxcompra + ' + ' + qSS_QLeecantidad.asstring + ', subida_cloud=0 '
               + ' where id_articulo =' + qSS_QArtid_articulo.asstring
               + ' and id_bodega = ' + id_bodega;

            if   not(PQueryADO(ModuloBD.qSS_QEstado, s, 'e', ''))
            then Exit;

         end
         else begin

            s := 'insert into Stock_bodega (nombre, id_bodega, id_articulo,unid, cantidad)'
               + ' values ('
               + '''' + qSS_QArtnombre.asstring + ''','
               + id_bodega + ','
               + qSS_QArtid_articulo.asstring + ','
               + '''' + unidad + ''','
               + qSS_QArtcantidad.asstring + '*' + invxcompra + ')';

            if   not(PQueryADO(ModuloBD.qSS_QEstado, s, 'e', 'Actualizando StockBodega'))
            then Exit;

         end;

         if   (Id_Articulo_Padre <> '') and (Id_Articulo_Padre <> '0')
         then RecalculaArtGenerico(intToStr(id_articulo), Id_Articulo_Padre);

         s := 'update articulo set marca=0, subida_cloud=0 where id_articulo =' + qSS_QArtid_articulo.asstring;

         if   not(PQueryADO(ModuloBD.qSS_QEstado, s, 'e', 'Actualizando StockBodega'))
         then Exit;

         s := 'update Artprov set Precio =' + qSS_QArtprecio.asstring
             +' where id_articulo = ' + qSS_QArtid_articulo.asstring
             +' and id_proveedor = ' + qSS_QArtid_proveedor.asstring;

         if   not(PQueryADO(ModuloBD.qSS_QEstado, s, 'e', 'Actualizando StockBodega'))
         then Exit;

         qSS_QArt.Next;

         i := i + 1;

      end;

      s := 'select sum(fleteunit*cantidad) as flete from detalle_guia where id_guia='+intToStr(guiaN);

      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.sql.clear;
      ModuloBD.qSS_Query1.sql.add(s);
      ModuloBD.qSS_Query1.open;

      s := 'update guia set id_mov = ' + intToStr(id_mov) + ', fecha_sistema = ''' + fechabd(date) + ''', fletetotal='
          +ModuloBD.qSS_Query1.fieldbyname('flete').asstring + ' where id_guia = ' + intToStr(guiaN);

      if   not(PQueryADO(ModuloBD.qSS_QEstado, s, 'e', 'Actualizando StockBodega'))
      then Exit;

      if Marca.Text = 'M' then begin

         qSS_QMod.Close;
         qSS_QMod.open;
         qSS_QMod.First;

         i := 0;

         while i < qSS_QMod.recordcount do begin

            s := 'Select id_bodega from articulo where id_articulo=' + qSS_QModID_ARTICULO.asstring;

            if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
            then Exit;

            id_bodega := ModuloBD.qSS.fieldbyname('id_bodega').asstring;

            s := 'Select invxcompra from conversion_unid where id_articulo='+qSS_QModID_ARTICULO.asstring;

            if   not(PqueryADO(ModuloBD.qSS, s, 'o', ''))
            then Exit;

            invxcompra := ModuloBD.qSS.fieldbyname('invxcompra').asstring;

            s := 'Select * from stock_bodega where id_articulo='+qSS_QModID_ARTICULO.asstring + ' AND id_bodega=' + id_bodega;

            if   not(PQueryADO(ModuloBD.qSS_QLee, s, 'o', 'Buscando StockBodega'))
            then Exit;

            s := 'Update Stock_bodega set subida_cloud=0, cantidad = cantidad + (('
                +qSS_QModCFINAL.asstring + ' - ' + qSS_QModCINICIAL.asstring + ') * '
                +invxcompra + ') '
                +' where id_articulo='+qSS_QModID_ARTICULO.asstring
                +' and id_bodega='+id_bodega;

            if   not(PQueryADO(ModuloBD.qSS_QEstado, s, 'e', ''))
            then Exit;

            s := 'update articulo set marca = 0, Precio =' + qSS_QModPFINAL.asstring
                +', subida_cloud=0 where id_articulo =' + qSS_QModID_ARTICULO.asstring;

            if   not(PQueryADO(ModuloBD.qSS_QEstado, s, 'e', ''))
            then Exit;

            s := 'update Artprov set Precio =' + qSS_QModPFINAL.asstring
                +' where id_articulo =' + qSS_QModID_ARTICULO.asstring
                +' and id_proveedor = ' + qSS_QArtid_proveedor.asstring;

            if   not(PQueryADO(ModuloBD.qSS_QEstado, s, 'e', 'Actualizando ArtProv'))
            then Exit;

            i := i + 1;

            qSS_QMod.Next;

         end;

      end;

      s := 'select id_operador from operador where login = ''' + mainform.login + '''';

      if   not(PQueryADO(ModuloBD.qSS_QLee1, s, 'o', 'Buscando Operador'))
      then Exit;

      id_operador := ModuloBD.qSS_QLee1.fieldbyname('id_operador').asstring;

      formatsettings.ShortDateFormat := 'yyyy-mm-dd';

      id_turno := FnSelectTurno;

      if   GetIP(Host, IP, Err)
      then IP := IP
      else IP := '';

      if   edobservacion.Text = ''
      then sobserva := '''Ingreso la guia N° ' + Guia.Text + ' asociada a orden N° ' + Eorden.Text + ' del proveedor ' + Provee.Text
      else sobserva := edobservacion.Text;

      s := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora, turno, numero_ip)'
          +' values('
          + id_operador + ','
          + '''' + mainform.login + ''','
          + intToStr(4) + ','
          + Guia.Text + ','
          + '''' + DateToStr(date) + ''','
          + sobserva + ''','''
          + TimeToStr(time) + ''','
          + intToStr(id_turno) + ','
          + '''' + IP + ''')';

      if   not(PQueryADO(ModuloBD.qSS_QLee1, s, 'e', 'Insertando Op.Transaccion'))
      then Exit;

      formnuevaguia.Guia.clear;

      Marca.Text  := 'A';
      modalresult := 1;

      // aqui update a los campos para el centralizado. 02/09/2024

      s := 'update factura set id_comision='''+ID_COMISION_CENTRALIZADO+''', centralizado=1 where id_factura='+IntToStr(guiaN);

      if   not(PQueryADO(ModuloBD.qSS1, s, 'e', ''))
      then Exit;

      s := 'update detalle_factura set id_comision='''+ID_COMISION_CENTRALIZADO+''', centralizado=1 where id_factura='+IntToStr(guiaN);

      if   not(PQueryADO(ModuloBD.qSS1, s, 'e', ''))
      then Exit;

      ModuloBD.bd_sqlserver.CommitTrans;

   except

      if ModuloBD.bd_sqlserver.InTransaction then begin

         ShowMessage('ADVERTENCIA: No se logro insertar la informaciòn en la base de datos.'
                     +chr(13)
                     +'Por favor, intente nuevamente.');

         ModuloBD.bd_sqlserver.RollbackTrans;

      end;

   end;

  formnuevaguia.qSS_SinGuia.Close;
  formnuevaguia.qSS_SinGuia.open;

  qSS_QArt.Close;
  qSS_QSel.Close;
  qSS_NGuia.Close;
  qSS_QMod.Close;

end;

procedure TFormEOrd.BFaltaClick(Sender: TObject);
var
  coma, id_operador, s, sobserva: string;
  i: integer;
  id_turno: integer;
begin
  coma := char(39);

  if MessageDlg('Desea cancelar el pedido y no asociar la OC a la Guía',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin

    s := 'select id_operador from operador where login = ''' +
      mainform.login + '''';
    PqueryADO(ModuloBD.qSS_QLee1, s, 'o', 'Buscando Operador');
    id_operador := ModuloBD.qSS_QLee1.fieldbyname('id_operador').asstring;
    formatsettings.ShortDateFormat := 'MM/DD/YYYY';
    id_turno := FnSelectTurno;
    if GetIP(Host, IP, Err) then
      IP := IP
    ELSE
      IP := '';

    // BY HSB el campo observacion no se usaba para nada, ahora si
    if edobservacion.Text = '' then
      sobserva := '''Cancelo la asociación de la orden de compra N°' +
        Eorden.Text + ' del proveedor ' + Provee.Text + ' a la Guía Nº' +
        Guia.Text
    else
      sobserva := edobservacion.Text;

    s := 'insert into operador_transaccion (id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,numero_ip)'
      + ' values(' + id_operador + ',' + '''' + mainform.login + ''',' +
      intToStr(7) + ',' + Guia.Text + ',' + '''' + DateToStr(date) + ''',' +
      sobserva + ''',' + '''' + TimeToStr(time) + ''',' + intToStr(id_turno) +
      ',' + '''' + IP + ''')';
    PqueryADO(ModuloBD.qSS_QLee1, s, 'e', 'Insertando Op.Transaccion');

    modalresult := 1;
    formnuevaguia.Guia.clear;
    formnuevaguia.EBus.clear;
    formnuevaguia.qSS_SinGuia.Filter := '';
    formnuevaguia.qSS_SinGuia.Close;
    formnuevaguia.qSS_SinGuia.open;
  end;
  // QArt.close;
  qSS_QSel.Close;
  ModuloBD.qSS_QEstado.Close;
  qSS_QLee.Close;
  qSS_NGuia.Close;
  qSS_QMod.Close;
  Close;
end;

procedure TFormEOrd.Btn_EliminarClick(Sender: TObject);
var
  s: String;
begin
  if DBArt.Columns[0].ToString <> '' then
  begin
    if MessageDlg('¿Seguro de quitar ' + DBArt.Fields[0].asstring + '?' +
      chr(13) + 'De la Orden N°' + Eorden.Text, mtConfirmation, [mbYes, mbNo],
      0) = mrNo then
      Exit;

    s := 'Select id_articulo from articulo where nombre=''' + DBArt.Fields[0]
      .asstring + '''';
    ModuloBD.qSS_Query1.Close;
    ModuloBD.qSS_Query1.sql.clear;
    ModuloBD.qSS_Query1.sql.add(s);
    ModuloBD.qSS_Query1.open;

    if Not ModuloBD.qSS_Query1.Eof then
    begin
      s := 'Delete from detalle_orden where id_articulo=' +
        ModuloBD.qSS_Query1.fieldbyname('id_articulo').asstring +
        ' and id_orden=' + Eorden.Text;
      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.sql.clear;
      ModuloBD.qSS_Query1.sql.add(s);
      ModuloBD.qSS_Query1.ExecSQL;
    end;
  end;

  qSS_QArt.Close;
  qSS_QArt.open;

end;

procedure TFormEOrd.FormActivate(Sender: TObject);
var
  nga, ngh: integer;
  coma, s: string;
begin

  qSS_NGuia.sql.clear;
  // BY HSB
  s := 'select codigo,valor,activo from parametro where codigo=248';
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.sql.clear;
  ModuloBD.qSS_Query1.sql.add(s);
  ModuloBD.qSS_Query1.open;

  if ModuloBD.qSS_Query1.fieldbyname('valor').asinteger = 1 then
  begin
    s := 'select diafiscal from conf_sistema ';
    ModuloBD.qSS_Query1.Close;
    ModuloBD.qSS_Query1.sql.clear;
    ModuloBD.qSS_Query1.sql.add(s);
    ModuloBD.qSS_Query1.open;

    MFecha.date := ModuloBD.qSS_Query1.fieldbyname('diafiscal').Asdatetime;

  end
  else
  begin
    MFecha.date := date;
  end;

  qSS_QArt.Close;
  qSS_QSel.sql.clear;
  qSS_QSel.sql.add('Select * from proveedor where Id_proveedor =' +
    formnuevaguia.qSS_SinGuiaId_proveedor.asstring);
  qSS_QSel.open;
  SetProveedor;

  qSS_QArt.open;
  LTitulo.Caption := 'Nombre Proveedor';
  Provee.Text := qSS_QSelNOMBRE.asstring;
  Provee.Enabled := False;
  Codigo.Text := qSS_QSelid_proveedor.asstring;
  Lorden.Caption := 'De La Orden N°';
  Eorden.Text := formnuevaguia.qSS_SinGuiaid_orden.asstring;
  Eorden.Enabled := False;
  Orden.Text := formnuevaguia.Guia.Text;
  Prov.Text := qSS_QSelNOMBRE.asstring;
  LSubTi.Caption := 'Guía N° ';
  Guia.Text := formnuevaguia.Guia.Text;
  Guia.Enabled := False;
  qSS_QMod.open;
end;

function TFormEOrd.LogGuiCOrden(squery, detalle: string): Boolean;
Var
  ArchLog: TextFile;
  NombreLog: String;
begin

  NombreLog := ExtractFilePath(ParamStr(0)) + 'LogGUICONORDEN.txt';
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

procedure SetProveedor;
var
  RutAux: String;
  vRut, dvRut: array [0 .. 9] of char;
begin
  with FormEOrd do
  begin
    Prov.Text := qSS_QSel.fieldbyname('id_proveedor').asstring;
    Provee.Text := qSS_QSel.fieldbyname('nombre').asstring;
    Rut.Text := qSS_QSel.fieldbyname('Rut').asstring;
    Rut.Enabled := False;
    Dv.Text := qSS_QSel.fieldbyname('dv').asstring;
    Dv.Enabled := False;
  end;
end;

procedure TFormEOrd.Button2Click(Sender: TObject);
begin
  // Application.HelpJump('orden_de_compra');
  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFormEOrd.Button1Click(Sender: TObject);
begin
  modalresult := 1;

end;

end.
