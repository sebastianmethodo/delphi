 unit UFrmPreCierrePeriodo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, ComCtrls,DMBD, Buttons, Db, DecGral, ExtCtrls,shared,
  qrextra, QRExport, qrprntr,quickrpt, DBCtrls, CheckLst,ufrmutilitarios,
  DrLabel,ComObj, OleServer, Variants, FileCtrl, backup, jpeg,
  Vcl.Imaging.pngimage, ExcelXP, Data.Win.ADODB;

type
  TPreCierrePeriodo = class(TForm)
    sgrid: TStringGrid;
    Cancelar: TBitBtn;
    StatusBar1: TStatusBar;
    PBarPrincipal: TProgressBar;
    Button1: TButton;
    BtnCierre: TButton;
    Cargar: TButton;
    Grabar: TButton;
    Label2: TLabel;
    clb: TListBox;
    CbArtACtivo: TCheckBox;
    fArticulo: TLabel;
    cbarticulo_ex: TComboBox;
    Siguiente: TBitBtn;
    GroupBox1: TGroupBox;
    rbmov: TRadioButton;
    rbventas: TRadioButton;
    cbarticulo: TDBLookupComboBox;
    Button2: TButton;
    txt_barticulo: TEdit;
    GroupBox3: TGroupBox;
    Memo1: TMemo;
    Chk_a_cero: TCheckBox;
    txt_idcierre: TEdit;
    titulo: TDRLabel;
    GroupBox4: TGroupBox;
    lblCodigo: TLabel;
    ChkCodigoBarra: TCheckBox;
    txtCodigo: TEdit;
    Bt_CargaListado: TButton;
    Bt_GeneraListado: TButton;
    Dialog1: TOpenDialog;
    Txt_Archivo: TEdit;
    Image1: TImage;
    fecha: TDateTimePicker;
    Label1: TLabel;
    rptcierre: TADOTable;
    rptcierreCOD_ART: TIntegerField;
    rptcierreNOMBRE: TWideStringField;
    rptcierreUNIDAD: TWideStringField;
    rptcierreCOD_BOD: TIntegerField;
    rptcierreS_ACTUAL: TFloatField;
    rptcierreS_FINAL: TFloatField;
    rptcierreNOM_BOD: TWideStringField;
    SaveDialog1: TSaveDialog;
    Excel: TExcelApplication;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sgridSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure CancelarClick(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure GrabarClick(Sender: TObject);
    procedure CargarClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    function stotalarticulo(id:integer):real;
    procedure FormCreate(Sender: TObject);
    procedure CbArtACtivoClick(Sender: TObject);
    procedure rptcierreAfterCancel(DataSet: TDataSet);
    procedure cbarticulo_exChange(Sender: TObject);
    procedure SiguienteClick(Sender: TObject);
    Function LeTocaInventario(fecha:Tdate; articulo:integer):boolean;
    procedure Movimiento_DetMovArt(movi:string;i:integer);
    procedure LimpiaGrilla(grilla:TStringGrid);
    procedure cbarticuloKeyPress(Sender: TObject; var Key: Char);
    procedure Button2Click(Sender: TObject);
    procedure txt_barticuloChange(Sender: TObject);
    procedure sgridKeyPress(Sender: TObject; var Key: Char);
    procedure sgridKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Chk_a_ceroClick(Sender: TObject);
    procedure ChkCodigoBarraClick(Sender: TObject);
    procedure txtCodigoKeyPress(Sender: TObject; var Key: Char);
    procedure Bt_GeneraListadoClick(Sender: TObject);
    procedure Bt_CargaListadoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Parcial:boolean;
    ExisteCierrePendiente:boolean;
    Procedure Traspasa_CostoIni_CostoIniArticulo; 
  end;

var
  PreCierrePeriodo: TPreCierrePeriodo;
  id_articulo,idx_art,gid_articulo,pagado:integer;
  sfinal:real;


function VerificaDatos:boolean;
procedure PListaArtInventario(Consulta:string);
function SaldoartAnt(id_articulo,fila:integer):real;


implementation

uses UFrmRptCierre, ufrmmenu, Ufrmlogin, UFrmRptPreCierre, FrmAlertaPrimeraEtapa, FuncionesGenericasMethodo;

{$R *.DFM}

function TPreCierrePeriodo.stotalarticulo(id:integer):real;
var
i:integer;
total:real;
begin
 total:=0;
 for i:=1 to sgrid.RowCount-2 do
    if (strtoint(sgrid.cells[0,i])=id) then
        total:=total+strtofloat(sgrid.cells[6,i]);
 stotalarticulo:=total;
end;

Function TPreCierrePeriodo.LeTocaInventario(fecha:Tdate; articulo:integer):boolean;
var
  ano,mes,dia:word;
  Encontre:Boolean;
begin

  FormatSettings.ShortDateFormat:='yyyy-mm-dd';
  ModuloBD.Q2.SQL.clear;
  ModuloBD.Q2.SQL.add('SELECT tipo_inventario,lapso FROM articulo_inventario WHERE id_articulo='''+IntToStr(articulo)+'''');
  ModuloBD.Q2.Open;

  result:=false;

  If not ModuloBD.Q2.Eof then begin
    If ModuloBD.Q2.FieldByName('tipo_inventario').asinteger=1 then result:=true;

    If ModuloBD.Q2.FieldByName('tipo_inventario').asinteger=2 then begin
      Encontre:=False;
      while Not(ModuloBD.Q2.Eof) do begin
          If DayOfWeek(fecha)=ModuloBD.Q2.FieldByName('lapso').asinteger then
             Encontre:=True;

          ModuloBD.Q2.Next;
      end;

      if Encontre then
         result:=True
      else
         result:=False;
    end;

    If ModuloBD.Q2.FieldByName('tipo_inventario').asinteger=3 then begin
      DecodeDate(fecha, ano,mes,dia);
      If trim(IntToStr(dia))=trim(ModuloBD.Q2.FieldByName('lapso').asstring) then
        result:=true
      else
        result:=false;
    end;
  end;
end;

procedure TPreCierrePeriodo.FormActivate(Sender: TObject);
var i:integer;
    fila:TStringList;
    MuestraActual:boolean;
    aux:TDateTime;
    s,NombreGrupo:string;
    RPTCIERRETMP:boolean;
begin
  if (Not VerificaDatos) then exit;

  sgrid.ColWidths[7]:=-1;
  sgrid.Row:=1;
  sgrid.Col:=4;
  fecha.date:=date;
  sgrid.Rowcount:=2;
  sgrid.editormode:=false;
  i:=1;
  fila := TStringList.Create;
  with fila do begin
        Add('Cod');
        Add('Nombre');
        Add('Unidad');
        Add('Cod');
        Add('Bodega');
        Add('S.Actual');
        Add('S.Final');
  end;
  sgrid.Rows[0]:=fila;
  fila.free;

  s:='select * from rptcierretmp';
  PQueryADO(ModuloBD.qSS2,s,'o','Cierre Periodo:Actualiza Stock Bodega');
  if ModuloBD.qSS2.Eof then
     RPTCIERRETMP:=true
  else
     RPTCIERRETMP:=false;


     with ModuloBD.qSS do begin
         sql.clear;
         sql.add('select a.id_articulo, a.nombre as nombre,s.cantidad as sinicial, '
                 +'u.nombre as unid, b.id_bodega, g.nombre as nom_grupo, b.nombre '
                 +'bodega from  articulo a, conversion_unid c, unidad u, '
                 +'grupo_articulos g, stock_bodega s, bodega b '
                 +'where a.activo=1 and a.id_articulo=c.id_articulo and  s.id_bodega=b.id_bodega '
                 +'and u.id_unidad=c.id_unid_inventario '
                 +'and a.id_articulo=s.id_articulo  and g.id_grupo=a.id_grupo '
                 +'and s.id_articulo=a.id_articulo and b.id_bodega <> 0 and b.merma <> 1 '
                 +'order by b.id_bodega,g.nombre,a.nombre');
         Sql.Text;
         open;

         ModuloBD.Q1.SQL.Clear;
         ModuloBD.Q1.SQL.Add('select valor FROM parametro WHERE codigo=8');
         ModuloBD.Q1.open;
         MuestraActual:=false;
         If not ModuloBD.Q1.Eof then begin
              If ModuloBD.Q1.FieldByName('valor').asinteger=1 then MuestraActual:=true;
         end;

         ModuloBD.Q1.SQL.Clear;
         ModuloBD.Q1.SQL.Add('select diafiscal FROM conf_sistema');
         ModuloBD.Q1.open;
         aux:=ModuloBD.Q1.FieldByName('diafiscal').asdatetime;

         If Parcial then begin
            while not eof do begin
                NombreGrupo:=Fieldbyname('nom_grupo').asstring;

                If LeTocaInventario(aux,ModuloBD.qSS.fieldbyname('id_articulo').asinteger) then begin
                   fila := TStringList.Create;
                   with fila do begin
                      Add(Fieldbyname('id_articulo').asstring);
                      Add(Fieldbyname('nombre').asstring);
                      Add(Fieldbyname('unid').asstring);
                      Add(Fieldbyname('Id_bodega').asstring);
                      Add(Fieldbyname('Bodega').asstring);

                      If MuestraActual then begin
                          Add(Format('%12.2f', [Fieldbyname('sinicial').asfloat]));
                          Add(Format('%12.2f', [Fieldbyname('sinicial').asfloat]));
                          Add(Format('%12.2f', [Fieldbyname('sinicial').asfloat]));
                      end else begin
                          Add(' - ');
                          Add('0.00');
                          Add(Format('%12.2f', [Fieldbyname('sinicial').asfloat]));
                      end;
                   end;

                   sgrid.Rows[i]:=fila;
                   sgrid.Rowcount:=sgrid.Rowcount+1;
                   if RPTCIERRETMP then begin
                       //Aseguro la rptcierretmp llenandola de inmediato, despues sólo haga update
                        s:='insert into rptcierretmp (cod_art, nombre,unidad,cod_bod,'
                          +'Nom_bod,s_actual,s_final,nombre_grupo)'
                          +' values ('
                          + sgrid.cells[0,i]+','''
                          + sgrid.cells[1,i]+''','''
                          + sgrid.cells[2,i]+''','
                          + sgrid.cells[3,i]+','''
                          + sgrid.cells[4,i]+''','
                          + FloatToStr(StrTofloat(sgrid.Cells[7,i]))+','
                          + sgrid.cells[6,i]+','
                          +''''+NombreGrupo+''')';
                        PQueryADO(ModuloBD.qSS2,s,'e','Cierre Periodo:Actualiza Stock Bodega');
                   end
                   else begin
                        s:='select s_final from rptcierretmp where cod_art = '+sgrid.cells[0,i]
                          +' and cod_bod = '+sgrid.cells[3,i];
                        PQueryADO(ModuloBD.qSS2,s,'o','Cierre Periodo:Actualiza Stock Bodega');
                        if ModuloBD.qSS2.Eof then begin //No Existe en RptCierreTmp, se inserta
                            s:='insert into rptcierretmp (cod_art, nombre,unidad,cod_bod,Nom_bod,'
                              +'s_actual,s_final,nombre_grupo)'
                              +' values ('
                              + sgrid.cells[0,i]+','''
                              + sgrid.cells[1,i]+''','''
                              + sgrid.cells[2,i]+''','
                              + sgrid.cells[3,i]+','''
                              + sgrid.cells[4,i]+''','
                              + FloatToStr(StrTofloat(sgrid.Cells[7,i]))+','
                              + sgrid.cells[6,i]+','
                              +''''+NombreGrupo+''')';
                            PQueryADO(ModuloBD.qSS2,s,'e','Cierre Periodo:Actualiza Stock Bodega');
                        end
                        else
                            sgrid.Cells[6,i]:=ModuloBD.qSS2.fieldbyname('s_final').asstring;
                   end;
                   i:=i+1;
                   fila.free;
                end;
                next;
            end;
         end else begin
            while not eof do begin
               NombreGrupo:=Fieldbyname('nom_grupo').asstring;

               fila := TStringList.Create;
               with fila do begin
                   Add(Fieldbyname('id_articulo').asstring);
                   Add(Fieldbyname('nombre').asstring);
                   Add(Fieldbyname('unid').asstring);
                   Add(Fieldbyname('Id_bodega').asstring);
                   Add(Fieldbyname('Bodega').asstring);
                   If MuestraActual then begin
                       Add(Format('%12.2f', [Fieldbyname('sinicial').asfloat]));
                       Add(Format('%12.2f', [Fieldbyname('sinicial').asfloat]));
                       Add(Format('%12.2f', [Fieldbyname('sinicial').asfloat]));
                   end else begin
                       Add(' - ');
                       Add('0.00');
                       Add(Format('%12.2f', [Fieldbyname('sinicial').asfloat]));
                   end;
               end;
               sgrid.Rows[i]:=fila;
               sgrid.Rowcount:=sgrid.Rowcount+1;

               if RPTCIERRETMP then begin
                     //Aseguro la rptcierretmp llenandola de inmediato, despues sólo haga update
                     s:='insert into rptcierretmp (cod_art, nombre,unidad,cod_bod,Nom_bod,'
                       +'s_actual,s_final,nombre_grupo)'
                       +' values ('
                       + sgrid.cells[0,i]+','''
                       + sgrid.cells[1,i]+''','''
                       + sgrid.cells[2,i]+''','
                       + sgrid.cells[3,i]+','''
                       + sgrid.cells[4,i]+''','
                       + FloatToStr(StrTofloat(sgrid.Cells[7,i]))+','
                       + sgrid.cells[6,i]+','
                       +''''+NombreGrupo+''')';
                     PQueryADO(ModuloBD.qSS2,s,'e','Cierre Periodo:Actualiza Stock Bodega');
               end
               else begin
                   s:='select s_final from rptcierretmp where cod_art = '+sgrid.cells[0,i]
                     +' and cod_bod = '+sgrid.cells[3,i];
                   PQueryADO(ModuloBD.qSS2,s,'o','Cierre Periodo:Actualiza Stock Bodega');
                   if ModuloBD.qSS2.Eof then begin //No Existe en RptCierreTmp, se inserta
                        s:='insert into rptcierretmp (cod_art, nombre,unidad,cod_bod,Nom_bod,'
                          +'s_actual,s_final,nombre_grupo)'
                          +' values ('
                          + sgrid.cells[0,i]+','''
                          + sgrid.cells[1,i]+''','''
                          + sgrid.cells[2,i]+''','
                          + sgrid.cells[3,i]+','''
                          + sgrid.cells[4,i]+''','
                          + FloatToStr(StrTofloat(sgrid.Cells[7,i]))+','
                          + sgrid.cells[6,i]+','
                          +''''+NombreGrupo+''')';
                        PQueryADO(ModuloBD.qSS2,s,'e','Cierre Periodo:Actualiza Stock Bodega');
                   end
                   else
                       sgrid.Cells[6,i]:=ModuloBD.qSS2.fieldbyname('s_final').asstring;
               end;

               i:=i+1;
               fila.free;
               next;
            end;
         end;
         close;
     end;


  //cheque si existe un pre-cierre pendiente
  s:='select top 1 id_periodo from RptStockPer_Tmp';
  PQueryADO(ModuloBD.qSS5,s,'o','ActualizaBD');
  if not ModuloBD.qSS5.Eof then  begin
    ExisteCierrePendiente:=true;
    btnCierre.caption:='&Ingresar Stock Pre-Cierre';
  end else
     btnCierre.caption:='&Pre-Cierre Periodo';

  txt_barticulo.SetFocus; 
end;

procedure TPreCierrePeriodo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
hide;
end;

procedure TPreCierrePeriodo.sgridSelectCell(Sender: TObject; Col,
  Row: Integer; var CanSelect: Boolean);
begin

  case col of
    6:
      begin
      sgrid.options:=[goediting,goFixedVertLine,goFixedHorzLine,
                     goHorzLine,goVertLine];
      sgrid.ShowHint:=true;
      end;
    else begin
      sgrid.options:=[goFixedVertLine,goFixedHorzLine,
                  goHorzLine,goVertLine];
      sgrid.ShowHint:=false;
    end;
  end;
end;

procedure TPreCierrePeriodo.CancelarClick(Sender: TObject);
var
  s:string;
begin

  txt_barticulo.Text:='';
  if MessageDlg('Desea grabar los datos antes de salir?',
     mtConfirmation, [mbYes, mbNo], 0) = mrYes then
           Grabar.click;

  s:='delete from rptcierretmp';
  PQueryADO(ModuloBD.qSS,s,'e','');
  
  //rptcierre.close;
  hide;
  PreCierrePeriodo.close;
end;

procedure TPreCierrePeriodo.Movimiento_DetMovArt(movi:string; i:integer);
var s,id_bodega,id_articulo,cantidad,PrecioUnit,id_centroingreso:string;
    nom_bodega,PrecioUnitAnt,enstockAnt:string;
begin

    id_bodega:=sgrid.cells[3,i];
    id_articulo:=sgrid.cells[0,i];
    cantidad:=sgrid.cells[6,i];

    s:='SELECT nombre FROM bodega WHERE id_bodega='''+id_bodega+'''';
    PQueryADO(ModuloBD.qSS,s,'o','Movimiento Art Inventario Parcial');
    nom_bodega:=ModuloBD.qSS.fieldbyname('nombre').asstring;

    s:='SELECT id_centroingreso FROM cingreso_bodega WHERE id_articulo='''+id_articulo+''' AND id_bodega='''+id_bodega+'''';
    PQueryADO(ModuloBD.qSS,s,'o','Movimiento Art Inventario Parcial');
    id_centroingreso:=ModuloBD.qSS.fieldbyname('id_centroingreso').asstring;

    s:='SELECT max(id_mov) as maximo FROM detmovart WHERE id_articulo='''+id_articulo+'''';
    PQueryADO(ModuloBD.qSS,s,'o','Movimiento Art Inventario Parcial');
    s:='SELECT PrecioUnit,enstock FROM detmovart WHERE id_mov='''+ModuloBD.qSS.fieldbyname('maximo').asstring+''' AND id_articulo='''+id_articulo+'''';
    PQueryADO(ModuloBD.qSS,s,'o','Movimiento Art Inventario Parcial');
    PrecioUnitAnt:=ModuloBD.qSS.fieldbyname('PrecioUnit').asstring;
    enstockAnt:=ModuloBD.qSS.fieldbyname('enstock').asstring;

    If USAR_ULTPRECIO then begin
      s:='SELECT ultprecio FROM articulo where id_articulo='''+id_articulo+'''';
      PQueryADO(ModuloBD.qSS,s,'o','Movimiento Art Inventario Parcial');
      PrecioUnit:=ModuloBD.qSS.fieldbyname('ultprecio').asstring;
    end else begin
      s:='SELECT precio FROM articulo where id_articulo='''+id_articulo+'''';
      PQueryADO(ModuloBD.qSS,s,'o','Movimiento Art Inventario Parcial');
      PrecioUnit:=ModuloBD.qSS.fieldbyname('precio').asstring;
    end;

    s:=' insert into detMovArt (id_mov, id_tipo,nmov,'
      +' id_articulo,PrecioUnit,cant,'
      +' enstock,id_bodega,id_bodOrigen,'
      +' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit,id_centroingreso,BOrigen,Bdestino)'
      +' values ('
      + ''''+movi+''','
      + '''8'',' // usado en notas de ajuste
      + ''''+movi+''','
      + ''''+id_articulo+''','
      + ''''+PrecioUnit+''','
      + ''''+cantidad+''','
      + ''''+cantidad+''','      //enstock
      + ''''+id_bodega+''','
      + '0,'
      + ''''+id_bodega+''','
      + '''-1'','
      + ''''+cantidad+''',' //saldo
      + ''''+cantidad+''',' //debe
      + ''''+cantidad+''',' //haber
      + ''''+Format('%12.2f',[StrToFloat(cantidad)*StrToFloat(PrecioUnit)])+''','
      + ''''+PrecioUnitAnt+''','
      + ''''+enstockAnt+''','
      + ''''+PrecioUnit+''','    // costo unitario
      + ''''+Id_centroIngreso+''','
      + '''NOTA AJUSTE (Inventario Parcial)'','
      + ''''+nom_bodega+''''
      +')';
    PQueryADO(ModuloBD.qSS,s,'e','Movimiento Art Inventario Parcial');

end;

function CierreAnteriorFinalizado:boolean;
var s:string;
begin
  s:=' select cierre_iniciado from conf_sistema';
  PQueryADO(ModuloBD.qSS,s,'o','Movimiento Art');

  If trim(ModuloBD.qSS.FieldByName('cierre_iniciado').asstring)='1' then
    result:=false
  else
    result:=true;
end;


Procedure TPreCierrePeriodo.Traspasa_CostoIni_CostoIniArticulo;
Var
   s,id_articulo:string;
   costoini:real;
Begin
   s:='delete from costoini_articulo';
   PQueryADO(ModuloBD.qSS,s,'e','Limpiando CostoIni_Articulo');

   s:='select id_articulo,costoini from articulo';
   PQueryADO(ModuloBD.qSS,s,'o','Buscando CostoIni de Articulos');
   While not ModuloBD.qSS.Eof do begin
      id_articulo:=ModuloBD.qSS.FieldByName('id_articulo').asstring;
      costoini:=ModuloBD.qSS.FieldByName('costoini').asfloat;

      s:='insert into costoini_articulo values ('
         +id_articulo+','
         +Format('%8.2f',[costoini])+')';
      PQueryADO(ModuloBD.qSS3,s,'e','Llenando CostoIni_Articulo');
      ModuloBD.qSS.Next;
   end;
end;

//*********************************************************************************************************//
procedure TPreCierrePeriodo.AceptarClick(Sender: TObject);
var id_articulo,id_centroingreso,borigen,id_bodega,i,periodo,CODE,Id_mov:integer;
    cant_ant,cant_rec,VALOR,sactual,scompras:real;
//    id_orden:integer;
    c_compra,recetaxinv:real;
    p_compra,cant:real;
    FInicio,FTermino,PrecioUnit,id_notacredito:string;
    EVta:boolean;
    archbck,aux,squery,s,aux_sinicial,movi,id_proveedor:string;
    FechaIni,FechaFin:TDateTime;
    IpServer,interpreteCMD:string;
    ok:boolean;
    artcostoini:string;
    total_cantidad, id_mov_periodo:string;
    cant_nota_credito,ARestar:real;
    hasta,desde,id_articulo_prod,nombre_articulo:string;
    abrev_prod,inv_inicial_prod,uso_ideal_recetas,inv_final_prod:string;
    total_prod,total_uso_ideal_prod,Id_Operador:string;
    costo_ini_rptstpr,precio_articulo_rptstpr,stock_final_rptstpr,consumos_directos:real;
    USA_RPT_PRODUCCION:boolean;
    Id_ArtHijo,Id_ArtPadre,ComprasArt,CostoArt:string;
    IdMerma,IdTransferencias:string;

    IdMovAnterior:integer;
    IdArticulo:INTEGER;
    Rebaje,Merma:real;
    SubTotal:REAL;
    Imp1G,Imp2G,DesctoG:real;
    SubTImp1,SubTImp2:real;
    CstoInvInicial:real;
    UCompras:real;

    CostoUnitOLD,CostoUnitNEW:real;
    CantOLD, CantNEW, ValorizaDiferencia:real;
    DifernciaCantidad:real;
begin

  FormatSettings.DateSeparator:='-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  txt_barticulo.Enabled:=false;
  s:='select * from rptcierretmp';
  PListaArtInventario(s);


  {
    Validar si existen producciones por finalizar
    22/04/2020
    by A.N.
  }
  s:='select count(id_produccion) as cuantos from produccion where estado=0';
  PQueryADO(ModuloBD.qSS,s,'o','');
  if ModuloBD.qSS.FieldByName('cuantos').AsInteger > 0 then begin
     if MessageDlg('Existen producciones pendientes. ¿Desea continuar con el PRE-Cierre? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo  then begin
          Cancelar.Enabled:=True;
          Exit;
     end;
  end;

  //Obtengo el ID_OPERADOR
  s:='select id_operador from operador where login = '''+MainForm.login+'''';
  ModuloBD.Q3.close;
  ModuloBD.Q3.sql.clear;
  ModuloBD.Q3.Sql.add(s);
  ModuloBD.Q3.Open;
  Id_Operador:=ModuloBD.Q3.fieldbyname('id_operador').asstring;
  //----------------

  //Grabando inicio de cierre de periodo
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';
  s:='insert into log_cierre (id_operador,fecha,hora_inicio,tipo_cierre) values ('
    +Id_Operador+','
    +''''+DateToStr(date)+''','
    +''''+TimeToStr(time)+''','
    +'''PRE-CIERRE PERIODO'')';

  ModuloBD.Q3.Close;
  ModuloBD.Q3.SQL.Clear;
  ModuloBD.Q3.SQL.Add(s);
  ModuloBD.Q3.ExecSQL;
  //----------------------------

  s:='SELECT @@IDENTITY AS ultimo';
  PQueryADO(ModuloBD.qSS1,s,'o','');
  txt_idcierre.Text:=ModuloBD.qSS1.FieldbyName('ultimo').AsString;
  txt_idcierre.Text:=IntToStr(FnNuevoIdCierre);
  //----------------------------

  //VERIFICANDO CONSISTENCIA DE INFORMACIÓN (NUMEROS)
  for i:=1 to sgrid.RowCount-2 do begin
      Val(sgrid.cells[6,i], VALOR, Code);
      if (CODE<>0) then begin
         MessageDlg('Debe ingresar un valor numérico (NNNN.DD) como Stock final para '
                    +chr(VK_RETURN)+ sgrid.cells[0,i]+' '+sgrid.cells[1,i], mtwarning,[mbOk], 0);
         sgrid.col:=6;
         sgrid.row:=i;
         exit;
      end;
  end;

  //VERIFICANDO CONSISTENCIA DE INFORMACIÓN
  for i:=1 to sgrid.RowCount-2 do begin
      if (sgrid.cells[6,i]='') then begin
           MessageDlg('Debe ingresar un valor no nulo como Stock final para '
                     +chr(VK_RETURN)+ sgrid.cells[0,i]+' '+sgrid.cells[1,i], mtwarning,[mbOk], 0);
           sgrid.col:=6;
           sgrid.row:=i;
           exit;
      end;
  end;

  ok:=false;
  for i:=1 to sgrid.RowCount-1 do begin
    if trim(sgrid.cells[0,i])<>'' then begin
       if (trim(sgrid.cells[6,i])<>'') and (trim(sgrid.cells[6,i])<>'0') and (trim(sgrid.cells[6,i])<>'0.0') and (trim(sgrid.cells[6,i])<>'0.00') then
         ok:=true;
    end;
  end;

  if not ok then
     if messagedlg('TODOS LOS REGISTROS EN CERO.  ¿SEGURO DESEA REALIZAR EL CIERRE?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then exit;

  // iniciando validación de inicio de cierre
  s:='update conf_sistema set precierre=1';
  PQueryADO(ModuloBD.qSS,s,'e','Movimiento Art');
  //-------------------

  //verifico si usa reporte de produccion
  s:='select valor from parametro where codigo = 45';
  PQueryADO(ModuloBD.qSS,s,'o','consultando si usa rpt de produccion');
  if ModuloBD.qSS.FieldByName('valor').asstring = '1' then
     USA_RPT_PRODUCCION:=true
  else
     USA_RPT_PRODUCCION:=false;

  Application.CreateForm(TFrmRptPreCierre,FrmRptPreCierre);

if not ExisteCierrePendiente then begin
  Evta:=false;
  with ModuloBD.qSS do
  begin
     sql.clear;
     sql.add('select max(id_periodo) as periodoActual from periodo ');
     open;
     periodo:=fieldbyname('periodoactual').asinteger;
     close;

     PBarPrincipal.position:=0;
     PBarPrincipal.StepBy(1);
     PBarPrincipal.Max:=Sgrid.Rowcount-2;
     StatusBar1.SimpleText:='Actualizando Stock articulos...';

     for i:=1 to Sgrid.Rowcount-2 do
     begin
        PBarPrincipal.Stepit;
        application.processMessages;
        sql.clear;
        ModuloBD.qSS.close;

        //Agrego articulos a RptStockPer
        sql.clear;
        //obtengo el stock final periodo anterior
        squery:='select sfinal from RptStockPer where id_articulo='+sgrid.rows[i].strings[0]
                +' and id_periodo='+IntToStr(periodo-1);
        PQueryADO(ModuloBD.qSS,squery,'o','veo si existe');
        aux_sinicial:=ModuloBD.qSS.fieldbyname('sfinal').asString;
        if aux_sinicial='' then aux_sinicial:='0';

        squery:='select id_articulo from RptStockPer_Tmp'
                  +' where id_articulo='+sgrid.rows[i].strings[0]
                  +' and id_periodo='+IntToStr(periodo);
        PQueryADO(ModuloBD.qSS,squery,'o','veo si existe');
        if  ModuloBD.qSS.Eof then begin
            squery:='insert into RptStockPer_tmp (id_articulo,sinicial,sfinal,id_periodo) values ('
                    +sgrid.rows[i].strings[0]+','
                    +aux_sinicial+','
                    +Format('%12.2f',[(STotalArticulo(strtoint(sgrid.rows[i].strings[0])))])+','
                    +IntToStr(periodo)
                    +')';
            PQueryADO(ModuloBD.qSS,squery,'e','Cierre Periodo:Reporte temporal RptStockPer');
        end;
     end;

     //--------------------
     PBarPrincipal.Position:=0;

         s:='select id_mov from periodo where id_periodo='+IntToStr(periodo-1);
         PQueryADO(ModuloBD.qSS2,s,'o','Cierre Periodo:Recopilando Venta Historica');
         IdMovAnterior:=ModuloBD.qSS2.FieldByName('id_mov').AsInteger;
         StatusBar1.SimpleText:='Recopilando Ventas de productos...';


         {
           Rebajes de venta: UNIDADES DE INVENTARIO
         }
         s:='select id_articulo, sum(cant) as rebajes_ventas from detmovart '
              +'where id_mov in (select id_mov from movart where id_mov>'+IntToStr(IdMovAnterior)
              +' and tipo=10) group by id_articulo';
         PQueryADO(ModuloBD.qSS2,s,'o','Cierre Periodo:Recopilando Venta Historica');
         while Not(ModuloBD.qSS2.Eof) do begin
              PBarPrincipal.Stepit;
              cant_rec:=ModuloBD.qSS2.fieldbyname('rebajes_ventas').asFloat;
              s:='select id_articulo from RptStockPer_Tmp where id_articulo='+ModuloBD.qSS2.fieldbyname('id_articulo').asString
                          +' and id_periodo='+IntToStr(periodo);
              PQueryADO(ModuloBD.SS_Query,s,'o','');
              if ModuloBD.SS_Query.FieldByName('id_articulo').AsString <> '' then begin
                     s:='update RptStockPer_Tmp set SVentas='+n2bd(cant_rec)
                                 +' where id_articulo='+ModuloBD.qSS2.fieldbyname('id_articulo').asString
                                 +' and id_periodo='+IntToStr(periodo);
              end
              else begin
                       s:='insert into RptStockPer_Tmp (id_articulo,SVentas,id_periodo) values ('
                                    +ModuloBD.qSS2.fieldbyname('id_articulo').asstring+','
                                    +n2bd(cant_rec)+','
                                    +IntToStr(periodo)+')';
              end;
              PQueryADO(ModuloBD.SS_Query,s,'e','');

              ModuloBD.qSS2.next;
         end;

         {
           Rebajes de eventos: UNIDADES DE INVENTARIO
         }
         s:='select id_articulo, sum(cant) as rebaje_eventos from detmovart '
              +'where id_mov in (select id_mov from movart where id_mov>'+IntToStr(IdMovAnterior)
              +' and tipo=86) group by id_articulo';
         PQueryADO(ModuloBD.qSS2,s,'o','');
         while Not(ModuloBD.qSS2.Eof) do begin
            PBarPrincipal.Stepit;
            IdArticulo:=ModuloBD.qSS2.FieldByName('id_articulo').AsInteger;
            cant_rec:=ModuloBD.qSS2.FieldByName('rebaje_eventos').AsFloat;

            s:='select id_articulo from RptStockPer_Tmp where id_articulo='+ModuloBD.qSS2.fieldbyname('id_articulo').asString
                          +' and id_periodo='+IntToStr(periodo);
            PQueryADO(ModuloBD.SS_Query,s,'o','');
            if ModuloBD.SS_Query.FieldByName('id_articulo').AsString <> '' then begin
                 s:='update RptStockPer_Tmp set rebaje_eventos=isnull(rebaje_eventos,0)+'+n2bd(cant_rec)
                        +' where id_articulo='+ModuloBD.qSS2.fieldbyname('id_articulo').asString
                        +' and id_periodo='+IntToStr(periodo);
            end
            else begin
                   s:='insert into RptStockPer_Tmp (id_articulo,rebaje_eventos,id_periodo) values ('
                          +ModuloBD.qSS2.fieldbyname('id_articulo').asstring+','
                          +n2bd(cant_rec)+','
                          +IntToStr(periodo)+')';
            end;
            PQueryADO(ModuloBD.SS_Query,s,'e','');

            ModuloBD.qSS2.Next;
         end;

         {
           COSTOS DE LOS REBAJES
           24/09/2021
           by A.N.
         }
         s:='select m.id_mov, m.tipo, d.ID_articulo, (((d.costounit/(1+(a.impuesto2/100)))*0.19)+d.costounit) as costounit, '
              +'d.cant, a.impuesto2 from movart m, detmovart d, articulo a '
              +'where m.tipo=10 and m.id_mov=d.id_mov and d.id_articulo=a.id_articulo '
              +'and m.id_mov>'+IntToStr(IdMovAnterior)
              +' order by m.id_mov';
         PQueryADO(ModuloBD.qSS2,s,'o','');
         while Not(ModuloBD.qSS2.Eof) do begin
            PBarPrincipal.Stepit;
            IdArticulo:=ModuloBD.qSS2.FieldByName('id_articulo').AsInteger;
            Rebaje:=ModuloBD.qSS2.FieldByName('costounit').AsFloat*ModuloBD.qSS2.FieldByName('cant').AsFloat;

            s:='update rptstockper_tmp set costo_rebaje_ventas=isnull(costo_rebaje_ventas,0)+'+FloatToStr(Rebaje)
                   +' where id_articulo='+IntToStr(IdArticulo)+' and id_periodo='+IntToStr(periodo);
            PQueryADO(ModuloBD.SS_Query,s,'e','');

            ModuloBD.qSS2.Next;
         end;

         s:='select m.id_mov, m.tipo, d.ID_articulo, (((d.costounit/(1+(a.impuesto2/100)))*0.19)+d.costounit) as costounit, '
              +'d.cant, a.impuesto2 from movart m, detmovart d, articulo a '
              +'where m.tipo=86 and m.id_mov=d.id_mov and d.id_articulo=a.id_articulo '
              +'and m.id_mov>'+IntToStr(IdMovAnterior)
              +' order by m.id_mov';
         PQueryADO(ModuloBD.qSS2,s,'o','');
         while Not(ModuloBD.qSS2.Eof) do begin
            PBarPrincipal.Stepit;
            IdArticulo:=ModuloBD.qSS2.FieldByName('id_articulo').AsInteger;
            Rebaje:=ModuloBD.qSS2.FieldByName('costounit').AsFloat*ModuloBD.qSS2.FieldByName('cant').AsFloat;

            s:='update rptstockper_tmp set costo_rebaje_eventos=isnull(costo_rebaje_eventos,0)+'+FloatToStr(Rebaje)
                   +' where id_articulo='+IntToStr(IdArticulo)+' and id_periodo='+IntToStr(periodo);
            PQueryADO(ModuloBD.SS_Query,s,'e','');

            ModuloBD.qSS2.Next;
         end;


      {
          MERMAS
          24/09/2021
          by A.N.
      }
      FormatSettings.DateSeparator:='-';
      FormatSettings.ShortDateFormat:='yyyy-mm-dd';

      s:='select finicio,ftermino from periodo where id_periodo='+IntToStr(periodo);
      PQueryADO(ModuloBD.qSS1,s,'o','');
      FInicio:=ModuloBD.qSS1.FieldByName('finicio').AsString;
      FTermino:=ModuloBD.qSS1.FieldByName('ftermino').AsString;


      s:='select id_bodega from bodega where merma=1';
      PQueryADO(ModuloBD.qSS1,s,'o','');

      s:='select t.id_transferencia, d.id_articulo, d.cantidad from transferencia t, detalle_transferencia d '
           +'where t.ID_TRANSFERENCIA=d.ID_TRANSFERENCIA and t.ID_BDESTINO='+ModuloBD.qSS1.FieldByName('id_bodega').AsString;
      PQueryADO(ModuloBD.qSS1,s,'o','');
      while Not(ModuloBD.qSS1.Eof) do begin
          IdArticulo:=ModuloBD.qSS1.FieldByName('id_articulo').AsInteger;
          Merma:=ModuloBD.qSS1.FieldByName('cantidad').AsFloat;

          s:='update rptstockper_tmp set merma=isnull(merma,0)+'+FloatToStr(merma)
                 +' where id_articulo='+IntToStr(IdArticulo)+' and id_periodo='+IntToStr(periodo);
          PQueryADO(ModuloBD.qSS2,s,'e','');

          ModuloBD.qSS1.Next;
      end;


      //---------------- SCOMPRAS --------------
      squery:='update rptstockper_tmp set scompras = 0 where id_periodo='+IntToStr(periodo);
      PQueryADO(ModuloBD.SS_Query3,squery,'e','Cierre Periodo:Compras...');

      {
         Nueva forma de OBTENER LAS COMPRAS
         23/09/2021
         by A.N.

         Se agrega la unidad de compra, pq no estaba multiplicando. Para las facturas y las guias
         30/12/2021

         se detecta error en produccion, cuando se asocian varias guias a una factura. se modifica la query
         02/05/2022

         se modifica el group by y se agrega un SUM()
         02/06/2022
      }
      s:='select f.id_factura, d.id_articulo, sum(d.cantidad) as cantidad, c.invxcompra from factura f, detalle_factura d, conversion_unid c '
           +'where f.id_factura=d.id_factura and d.id_articulo=c.id_articulo and f.fecha_guia is NULL '
           +'group by f.id_factura, d.id_articulo, c.invxcompra '
           +' UNION '
           +'select f.id_factura, d.id_articulo, sum(d.cantidad) as cantidad, c.invxcompra '
           +'from factura f '
           +'inner join detalle_factura d ON f.ID_FACTURA=d.ID_FACTURA '
           +'INNER JOIN conversion_unid c ON d.id_articulo=c.id_articulo '
           +'where f.fecha_guia IS NOT NULL AND f.ID_FACTURA IN (SELECT id_factura FROM guia WHERE id_mov>'
           +'(SELECT TOP 1 id_mov FROM (SELECT TOP 2 * FROM periodo where id_mov is not NULL ORDER BY id_periodo DESC) tmp order by id_periodo )) '
           +' group by f.id_factura, d.id_articulo, c.invxcompra';
      PQueryADO(ModuloBD.qSS, s, 'o', '');
      while Not(ModuloBD.qSS.Eof) do  begin
          UCompras:=ModuloBD.qSS.Fieldbyname('cantidad').AsFloat*ModuloBD.qSS.Fieldbyname('invxcompra').AsFloat;

          s:='update rptstockper_tmp set scompras=isnull(scompras,0)+'+FloatToStr(UCompras)
               +' where id_articulo='+ModuloBD.qSS.Fieldbyname('id_articulo').asstring
               +' and id_periodo='+IntToStr(periodo);
          PQueryADO(ModuloBD.qSS1, s, 'e', '');

          ModuloBD.qSS.Next;
      end;

      {
        se agrega un and entre el articulo de la guia y la conversion_unid
        25/01/2022

        se modifica el filtro de las guias, ya que estaba en fecha, se cambia por id_mov
        19/04/2022
      }
      s:='select g.id_guia, d.id_articulo, d.CANTIDAD2, c.invxcompra from guia g, detalle_guia d, conversion_unid c '
            +'where g.id_guia=d.id_guia and g.estado <> ''A'' '
            +'and d.ID_ARTICULO=c.ID_ARTICULO '
            +'and g.id_mov>'+IntToStr(IdMovAnterior);
      PQueryADO(ModuloBD.qSS, s, 'o', '');
      while Not(ModuloBD.qSS.Eof) do begin
          UCompras:=ModuloBD.qSS.Fieldbyname('cantidad2').AsFloat*ModuloBD.qSS.Fieldbyname('invxcompra').AsFloat;

          s:='update rptstockper_tmp set scompras=isnull(scompras,0)+'+FloatToStr(UCompras)
                +' where id_articulo='+ModuloBD.qSS.Fieldbyname('id_articulo').asstring
                +' and id_periodo='+IntToStr(periodo);
          PQueryADO(ModuloBD.qSS1, s, 'e', '');

          ModuloBD.qSS.Next;
      end;


      {
        AGREGAR LAS BOLETAS DE COMPRA EN U.I
        11/04/2022
      }
      s:='select b.id_boletacompra, d.id_articulo, d.cantidad, c.invxcompra '
          +'from boleta_compra b, detalle_boleta_compra d, conversion_unid c '
          +'where b.id_boletacompra=d.id_boletacompra and d.id_articulo=c.id_articulo';
      PQueryADO(ModuloBD.qSS, s, 'o', '');
      while Not(ModuloBD.qSS.Eof) do  begin
          UCompras:=ModuloBD.qSS.Fieldbyname('cantidad').AsFloat*ModuloBD.qSS.Fieldbyname('invxcompra').AsFloat;

          s:='update rptstockper_tmp set scompras=isnull(scompras,0)+'+FloatToStr(UCompras)
               +' where id_articulo='+ModuloBD.qSS.Fieldbyname('id_articulo').asstring
               +' and id_periodo='+IntToStr(periodo);
          PQueryADO(ModuloBD.qSS1, s, 'e', '');

          ModuloBD.qSS.Next;
      end;

      //------- notas de credito ----------------------------------------------
      squery:='select id_articulo from RptStockPer_Tmp '
                  +' where id_periodo='+IntToStr(periodo);
      PQueryADO(ModuloBD.qSS,squery,'o','');
      while not(ModuloBD.qSS.eof) do begin
           squery:='select  b.id_articulo, sum(b.dnc_cantidad) as suma, c.invxcompra '
                     +' from nota_credito a, detalle_nc b, conversion_unid c '
                     +' where a.nc_clase in (5,95) '
                     +' and a.id_notacredito=b.id_notacredito '
                     +' and b.id_articulo=c.id_articulo '
                     +' and b.id_articulo='+ModuloBD.qSS.fieldbyname('id_articulo').asstring
                     +' group by b.id_articulo, c.invxcompra';
           PQueryADO(ModuloBD.qSS2,squery,'o','Cierre Periodo:Facturas sin guia');

           if not ModuloBD.qSS2.eof then begin
             if trim(ModuloBD.qSS2.fieldbyname('suma').asstring)<>'' then begin
                 ARestar:=ModuloBD.qSS2.fieldbyname('suma').AsFloat * ModuloBD.qSS2.fieldByName('invxcompra').AsFloat;
                 squery:='update RptStockPer_Tmp set scompras=(isnull(scompras,0) - '+FloatToStr(ARestar)+')'
                            +' where id_articulo='+ ModuloBD.qSS.fieldbyname('id_articulo').asstring
                            +' and id_periodo='+IntToStr(periodo);
                 PQueryADO(ModuloBD.qSS3,squery,'e','Cierre Periodo:Facturas sin guia');
             end;
           end;

           ModuloBD.qSS.next;
      end;

      {***************** AJUSTAR COLUMNA "COMPRAS" QUE ES EL TOTAL EN $$$ ************************}
      {
         se detecta error en produccion, cuando se asocian varias guias a una factura. se modifica la query
         02/05/2022
      }
      s:='select d.id_articulo, sum(d.precio*d.cantidad) as total, sum(d.imp1) as imp1, '
          +'sum(d.imp2) as imp2, sum(d.desc_monto) as descto, sum(d.recargo_monto) as recargo '
          +'from factura f, detalle_factura d '
          +'where f.ID_FACTURA=d.ID_FACTURA and f.fecha_guia is NULL '
          +'group by d.id_articulo '
          +' UNION '
          +'select d.id_articulo, sum(d.precio*d.cantidad) as total, sum(d.imp1) as imp1, '
          +'sum(d.imp2) as imp2, sum(d.desc_monto) as descto, sum(d.recargo_monto) as recargo '
          +'from factura f '
          +'inner join detalle_factura d ON f.ID_FACTURA=d.ID_FACTURA '
          +'where f.fecha_guia IS NOT NULL AND f.ID_FACTURA IN (SELECT id_factura FROM guia WHERE id_mov>'
          +'(SELECT TOP 1 id_mov FROM (SELECT TOP 2 * FROM periodo where id_mov is not NULL ORDER BY id_periodo DESC) tmp order by id_periodo )) '
          +' group by d.id_articulo';
      PQueryADO(ModuloBD.qSS2,s,'o','');
      while Not(ModuloBD.qSS2.Eof) do begin
          IdArticulo:=ModuloBD.qSS2.FieldByName('id_articulo').AsInteger;
          SubTotal:=ModuloBD.qSS2.FieldByName('total').AsFloat+ModuloBD.qSS2.FieldByName('imp1').AsFloat+ModuloBD.qSS2.FieldByName('imp2').AsFloat
                    -ModuloBD.qSS2.FieldByName('descto').AsFloat+ModuloBD.qSS2.FieldByName('recargo').AsFloat;

          s:='update RptStockPer_Tmp set compras=(isnull(compras,0))+'+FloatToStr(SubTotal)
                +' where id_articulo='+IntToStr(IdArticulo)+' and id_periodo='+IntToStr(periodo);
          PQueryADO(ModuloBD.qSS3,s,'e','');

          ModuloBD.qSS2.Next;
      end;

      {Compras de Guias 26/11/2021}
      s:='select dg.id_articulo, sum(dg.precio2*dg.cantidad2) as total, sum(dg.desc_monto) as Descto '
          +'from guia g, detalle_guia dg '
          +'where g.id_guia=dg.ID_GUIA and g.estado <> ''A'' '
          +'and g.id_mov>'+IntToStr(IdMovAnterior)
          +' group by dg.id_articulo';
      PQueryADO(ModuloBD.qSS2,s,'o','');
      while Not(ModuloBD.qSS2.Eof) do begin
          IdArticulo:=ModuloBD.qSS2.FieldByName('id_articulo').AsInteger;
          SubTotal:=ModuloBD.qSS2.FieldByName('total').AsFloat-ModuloBD.qSS2.FieldByName('descto').AsFloat;

          {Debo obtener los impuesto para que la suma sea real 29/11/2021}
          s:='select impuesto1, impuesto2 from articulo where id_articulo='+IntToStr(IdArticulo);
          PQueryADO(ModuloBD.qSS3,s,'o','');
          Imp1G:=ModuloBD.qSS3.FieldByName('impuesto1').AsFloat/100;
+          Imp2G:=ModuloBD.qSS3.FieldByName('impuesto2').AsFloat/100;
          SubTImp1:=SubTotal*Imp1G;
          SubTImp2:=SubTotal*Imp2G;

          SubTotal:=Subtotal+SubTImp1+SubTImp2;

          s:='update RptStockPer_Tmp set compras=(isnull(compras,0))+'+FloatToStr(SubTotal)
                +' where id_articulo='+IntToStr(IdArticulo)+' and id_periodo='''+IntToStr(periodo)+'''';
          PQueryADO(ModuloBD.qSS3,s,'e','');

          ModuloBD.qSS2.Next;
      end;

      {
         Se agrega el monto en $$$ de las boletas de compra
         11/04/2022
      }
      s:='select d.id_articulo, sum(d.precio*d.cantidad) as total, sum(d.imp1) as imp1, '
           +'sum(d.imp2) as imp2, sum(d.descuento) as descto '
           +'from boleta_compra b, detalle_boleta_compra d where b.id_boletacompra=d.id_boletacompra '
           +'group by d.id_articulo';
      PQueryADO(ModuloBD.qSS2,s,'o','');
      while Not(ModuloBD.qSS2.Eof) do begin
          IdArticulo:=ModuloBD.qSS2.FieldByName('id_articulo').AsInteger;
          SubTotal:=ModuloBD.qSS2.FieldByName('total').AsFloat+ModuloBD.qSS2.FieldByName('imp1').AsFloat+ModuloBD.qSS2.FieldByName('imp2').AsFloat
                    -ModuloBD.qSS2.FieldByName('descto').AsFloat;

          s:='update rptstockper_tmp set compras=(isnull(compras,0))+'+FloatToStr(SubTotal)
                +' where id_articulo='+IntToStr(IdArticulo)+' and id_periodo='+IntToStr(periodo);
          PQueryADO(ModuloBD.qSS3,s,'e','');

          ModuloBD.qSS2.Next;
      end;


      {
         Aqui se debe restar las notas de credito
         28/09/2021
         by A.N.

         se detecto una falla en esta query. Se corrige segun el reporte de notas de credito
         30/09/2021
      }
      s:='select n.id_notacredito, d.id_articulo, d.dnc_preciounit,'
          +'(d.dnc_cantidad * cu.invxcompra) as cantidad, a.IMPUESTO1, a.IMPUESTO2 '
          +'from nota_credito n, detalle_nc d, conversion_unid cu, articulo a '
          +'where n.id_notacredito=d.id_notacredito and d.id_articulo=cu.id_articulo and (n.nc_clase=5 or n.nc_clase=95) '
          +'and d.id_articulo=a.ID_ARTICULO order by d.id_articulo';
      PQueryADO(ModuloBD.qSS2,s,'o','');
      while Not(ModuloBD.qSS2.Eof) do begin
          IdArticulo:=ModuloBD.qSS2.FieldByName('id_articulo').AsInteger;
          SubTotal:=(ModuloBD.qSS2.FieldByName('dnc_preciounit').AsFloat
                     +(ModuloBD.qSS2.FieldByName('dnc_preciounit').AsFloat*(ModuloBD.qSS2.FieldByName('IMPUESTO2').AsFloat/100))
                     +(ModuloBD.qSS2.FieldByName('dnc_preciounit').AsFloat*(ModuloBD.qSS2.FieldByName('IMPUESTO1').AsFloat/100)))
                     *ModuloBD.qSS2.FieldByName('cantidad').AsFloat;

          s:='update RptStockPer_Tmp set compras=isnull(compras,0) - '+FloatToStr(SubTotal)
                +' where id_articulo='+IntToStr(IdArticulo)+' and id_periodo='''+IntToStr(periodo)+'''';
          PQueryADO(ModuloBD.qSS3,s,'e','');

          ModuloBD.qSS2.Next;
      end;

      //******** CONSUMOS DIRECTOS **********************//
      s:='select  id_articulo,sum(cantidad) as consumos '
           +' from detalle_consumo_directo group by id_articulo';
      PQueryADO(ModuloBD.qSS,s,'o','Cierre Periodo:obteniendo la suma de los consumos del periodo');
      while not ModuloBD.qSS.Eof do begin
           id_articulo:=ModuloBD.qSS.fieldbyname('id_articulo').asinteger;
           consumos_directos:=ModuloBD.qSS.fieldbyname('consumos').asfloat;
           s:='update RptStockPer_Tmp set consumo_directo = '+Format('%12.2f', [consumos_directos])
                +' where id_articulo = '+IntToStr(id_articulo)+' and id_periodo = '+IntToStr(periodo);
           PQueryADO(ModuloBD.qSS3,s,'e','Cierre Periodo: updateando los consumos del periodo');
           ModuloBD.qSS.Next;
      end;


      {***************** AJUSTAR COLUMNA "COSTO_CONSUMO_DIRECTO" QUE ES EL TOTAL EN $$$ ************************}
      s:='select d.id_articulo, d.total, a.impuesto2  from consumo_directo c, detalle_consumo_directo d, articulo a '
           +'where c.ID_CONSUMODIRECTO=d.ID_CONSUMODIRECTO and d.id_articulo=a.id_articulo';
      PQueryADO( ModuloBD.qSS2,s,'o','');
      while Not( ModuloBD.qSS2.Eof) do begin
          IdArticulo:= ModuloBD.qSS2.FieldByName('id_articulo').AsInteger;
          SubTotal:=(ModuloBD.qSS2.FieldByName('total').AsFloat/(1+(ModuloBD.qSS2.FieldByName('impuesto2').AsFloat/100)))*0.19
                    +ModuloBD.qSS2.FieldByName('total').AsFloat;
          s:='update RptStockPer_Tmp set costo_consumo_directo=isnull(costo_consumo_directo,0)+'+FloatToStr(SubTotal)
               +' where id_articulo='+IntToStr(IdArticulo)+' and id_periodo='''+IntToStr(periodo)+'''';
          PQueryADO( ModuloBD.qSS3,s,'e','');

           ModuloBD.qSS2.Next;
      end;

      {********************* PROCESAR ARTICULOS ELABORADOS ******************************************}
      s:='select DP.id_articulo,sum(DP.cantidad) as total_produccion,DP.movimiento,A.nombre,CU.id_unid_inventario, U.abrev '
           +'from detalle_produccion DP,articulo A, conversion_unid CU, unidad U '
           +'where DP.id_articulo=A.id_articulo and DP.id_articulo=CU.id_articulo and CU.id_unid_inventario=U.id_unidad '
           +'and A.id_receta is not null '
           +'group by DP.id_articulo, DP.movimiento, A.nombre,CU.id_unid_inventario, U.abrev';
      PQueryADO(ModuloBD.qSS,s,'o','buscando las producciones del periodo');
      while not ModuloBD.qSS.Eof do begin
          id_articulo_prod:=ModuloBD.qSS.fieldbyname('id_articulo').asstring;

          if ModuloBD.qSS.fieldbyname('movimiento').asinteger > 0 then begin //Uso_ideal_recetas
            if ModuloBD.qSS.fieldbyname('total_produccion').asstring = '' then
               total_prod:='0'
            else
               total_prod:=ModuloBD.qSS.fieldbyname('total_produccion').asstring;
          end;

          s:='update RptStockPer_Tmp set produccion_stock='+total_prod
                +' where id_articulo = '+id_articulo_prod
                +' and id_periodo='+IntToStr(periodo);
          PQueryADO(ModuloBD.qSS3,s,'e','');

          ModuloBD.qSS.Next;
      end;

      s:='select id_articulo,sum(cantidad) as cant_rebaje from detalle_produccion where movimiento=-1 '
                +'group by id_articulo order by id_articulo';
      PQueryADO(ModuloBD.qSS,s,'o','buscando las producciones del periodo');
      while not ModuloBD.qSS.Eof do begin
          s:='update RptStockPer_Tmp set rebaje_produccion='+FloatToStr(ModuloBD.qSS.FieldByName('cant_rebaje').AsFloat)
                +' where id_articulo='+ModuloBD.qSS.FieldByName('id_articulo').AsString
                +' and id_periodo='+IntToStr(periodo);
          PQueryADO(ModuloBD.qSS3,s,'e','');

          ModuloBD.qSS.Next;
      end;

      {
        Actualizado el costo de los rebajes por produccion
      }
      s:='select sum(dp.cantidad*(((dp.costo/(1+(a.impuesto2/100)))*0.19)+dp.costo)) as costo_rebaje_produccion, dp.id_articulo '
           +'from detalle_produccion dp, articulo a where dp.movimiento=-1 and dp.ID_ARTICULO=a.ID_ARTICULO group by dp.id_articulo';
      PQueryADO(ModuloBD.qSS,s,'o','');
      PQueryADO(ModuloBD.qSS,s,'o','');
      while not ModuloBD.qSS.Eof do begin
          s:='update RptStockPer_Tmp set costo_rebaje_produccion='+FloatToStr(ModuloBD.qSS.FieldByName('costo_rebaje_produccion').AsFloat)
                +' where id_articulo='+ModuloBD.qSS.FieldByName('id_articulo').AsString
                +' and id_periodo='+IntToStr(periodo);
          PQueryADO(ModuloBD.qSS3,s,'e','');

          ModuloBD.qSS.Next;
      end;

      {
            Actualizo el costo de las alzas de produccion
      }
      s:='select sum(dp.cantidad*(((dp.costo/(1+(a.impuesto2/100)))*0.19)+dp.costo)) as costo_produccion, dp.id_articulo '
           +'from detalle_produccion dp, articulo a where dp.movimiento=1 and dp.ID_ARTICULO=a.ID_ARTICULO group by dp.id_articulo';
      PQueryADO(ModuloBD.qSS,s,'o','');
      while not ModuloBD.qSS.Eof do begin
          s:='update RptStockPer_Tmp set costo_produccion='+FloatToStr(ModuloBD.qSS.FieldByName('costo_produccion').AsFloat)
                +' where id_articulo='+ModuloBD.qSS.FieldByName('id_articulo').AsString
                +' and id_periodo='+IntToStr(periodo);
          PQueryADO(ModuloBD.qSS3,s,'e','');

          ModuloBD.qSS.Next;
      end;

      {
          Costo de asjutes de bodega en el precierre
          27/01/2022
      }
      s:='update rptstockper_tmp set costo_ajuste_bodega=0, cantidad_ajuste_bodega=0 where id_periodo='+IntToStr(periodo);
      PQueryADO(ModuloBD.qSS4,s,'e','');

      FormatSettings.DateSeparator:='-';
      FormatSettings.ShortDateFormat:='yyyy-mm-dd';
      s:='select n.id_notacredito, n.id_mov, dnc.id_articulo, dnc.DNC_PRECIOUNIT, dnc.DNC_CANTIDAD, dnc.DNC_CANTIDAD_NUEVA, '
           +'dnc.DNC_PRECIOUNIT_MODIFICADO, a.IMPUESTO2 '
           +'from nota_credito n, detalle_nc dnc, articulo a '
           +'where n.nc_clase=8 and n.id_mov>'+IntToStr(IdMovAnterior)
           +' and n.id_notacredito=dnc.ID_NOTACREDITO and dnc.id_articulo=a.ID_ARTICULO '
           +'order by id_notacredito';
      PQueryADO(ModuloBD.qSS2,s,'o','');
      while Not(ModuloBD.qSS2.Eof) do begin
           if ModuloBD.qSS2.FieldByName('DNC_CANTIDAD_NUEVA').AsString <> '' then
              CantNEW:=ModuloBD.qSS2.FieldByName('DNC_CANTIDAD_NUEVA').AsFloat
           else
              CantNEW:=0;

           if ModuloBD.qSS2.FieldByName('DNC_CANTIDAD').AsString <> '' then
              CantOLD:=ModuloBD.qSS2.FieldByName('DNC_CANTIDAD').AsFloat
           else
              CantOLD:=0;

           if ModuloBD.qSS2.FieldByName('DNC_PRECIOUNIT').AsString <> '' then
              CostoUnitOLD:=ModuloBD.qSS2.FieldByName('DNC_PRECIOUNIT').AsFloat
           else
              CostoUnitOLD:=0;

           if ModuloBD.qSS2.FieldByName('DNC_PRECIOUNIT_MODIFICADO').AsString <> '' then
              CostoUnitNEW:=ModuloBD.qSS2.FieldByName('DNC_PRECIOUNIT_MODIFICADO').AsFloat
           else
              CostoUnitNEW:=0;

           DifernciaCantidad:=CantNEW-CantOLD;
           ValorizaDiferencia:=(CantNEW-CantOLD)*CostoUnitOLD + (CostoUnitNEW-CostoUnitOLD)*CantNEW;
           IVA:=ValorizaDiferencia/(1+(ModuloBD.qSS2.FieldByName('impuesto2').AsFloat/100))*0.19;

           s:='update rptstockper_tmp set costo_ajuste_bodega=isnull(costo_ajuste_bodega,0)+'+Format('%12.2f', [(ValorizaDiferencia+IVA)])
                +',cantidad_ajuste_bodega=cantidad_ajuste_bodega+'+FloatToStr(DifernciaCantidad)
                +' where id_articulo='+ModuloBD.qSS2.FieldByName('id_articulo').AsString
                +' and id_periodo='+IntToStr(periodo);
           PQueryADO(ModuloBD.qSS4,s,'e','');


           ModuloBD.qSS2.Next;
      end;

      {
        Actualizo el campo COSTO_INV_INICIAL en la tabla de RptStockPer_Tmp
        23/12/2021
      }
      s:='Select d.id_articulo, isnull(round(t.sfinal,2),0) as sfinal, '
           +'isnull(round(t.costo,2),0) as CostoSinImpuesto '
           +'from RptStockPer t, articulo d '
           +'where t.id_periodo='+IntToStr(periodo-1)
           +' and d.id_articulo=t.id_articulo and (t.costo <> 0 or t.costoini <> 0) '
           +'order by d.id_articulo';
      PQueryADO(ModuloBD.qSS,s,'o','');
      while Not(ModuloBD.qSS.Eof) do begin
          CstoInvInicial:=ModuloBD.qSS.FieldByName('CostoSinImpuesto').AsFloat*ModuloBD.qSS.FieldByName('sfinal').AsFloat;
          s:='update RptStockPer_Tmp set costo_inv_inicial='+FloatToStr(CstoInvInicial)
               +' where id_articulo='+ModuloBD.qSS.FieldByName('id_articulo').AsString
               +' and id_periodo='+IntToStr(periodo);
          PQueryADO(ModuloBD.qSS3,s,'e','');

          ModuloBD.qSS.Next;
      end;
  end;

  PreCierrePeriodo.SendToBack;
  try
      if not IsForm('UfrmAlertaPrimeraEtapa')
      then Application.CreateForm(TUfrmAlertaPrimeraEtapa, UfrmAlertaPrimeraEtapa);

      UFrmAlertaPrimeraEtapa.BringToFront;
      UFrmAlertaPrimeraEtapa.ShowModal;
      PreCierrePeriodo.BringToFront;
  finally
      UFrmAlertaPrimeraEtapa.Free;
  end;

  BtnCierre.caption:='&Ingresar Stock final';
  Statusbar1.SimpleText:='Puede proceder a ingresar el Stock Final';
  ExisteCierrePendiente:=true;
  // finalizando validación de cierre--------------
  s:=' update conf_sistema set precierre=0';
  PQueryADO(ModuloBD.qSS,s,'e','Movimiento Art');
  //-----------------------------------------------
end
else begin //PROCESAMIENTO DEL INGRESO DE STOCK_FINAL
       //VARIABLES DEL REPORTE DE PRE-CIERRE
       FormatSettings.DateSeparator:='-';
       aux:=DateToStr(date);
       FormatSettings.DateSeparator:='/';
       FormatSettings.ShortDateFormat:='dd/mm/yyyy';
       squery:='select id_periodo,finicio from periodo where ftermino is NULL';
       PQueryADO(ModuloBD.qSS,squery,'o','Cierre Periodo:Actualiza Articulo');
       periodo:=ModuloBD.qSS.FieldByName('id_periodo').ASInteger;

       FrmRptPreCierre.QRLabel52.caption:=FechaCH(ModuloBD.qSS.fieldbyname('finicio').asDatetime);
       FrmRptPreCierre.QRLabel54.caption:=FechaCH(Date);;

       PBarPrincipal.Position:=0;
       PBarPrincipal.max:=0;
       StatusBar1.SimpleText:='';
       //RESUMEN PERIODO

       PBarPrincipal.position:=0;
       PBarPrincipal.StepBy(1);
       PBarPrincipal.Max:=Sgrid.Rowcount-2;
       StatusBar1.SimpleText:='Actualizando Stock final...';

       //1º TRASPASO EL COSTOINI (ORIGINAL) A LA TABLA COSTOINI_ARTICULO
       Traspasa_CostoIni_CostoIniArticulo;

       for i:=1 to Sgrid.Rowcount-2 do begin
          id_articulo:=StrToInt(sgrid.rows[i].strings[0]);
          sfinal:=StrToFloat(sgrid.rows[i].strings[6]);
          id_bodega:=StrToInt(sgrid.rows[i].strings[3]);
          Cant:= Sfinal;
          PBarPrincipal.Stepit;

          //SACO EL COSTOINI Y COSTOINI_ANT DE LA TABLA ARTICULO PARA
          //ACTUALIZAR LA TABLA RPTSTOCKPER - by Alex 31/12/2007
          s:='select A.precio, CA.costoini from articulo A, costoini_articulo CA '
                +'where A.id_articulo = CA.id_articulo and A.id_articulo = '+IntToStr(id_articulo);
          PQueryADO(ModuloBD.qSS,s,'o','Cierre Periodo:obteniendo el costo y costoini para rptstockper');
          precio_articulo_rptstpr:=ModuloBD.qSS.fieldbyname('precio').asfloat;
          costo_ini_rptstpr:=ModuloBD.qSS.fieldbyname('costoini').asfloat;
          //------------------------------------------------------------------------------

          squery:='update rptStockPer_Tmp set '
                   +' sfinal='+n2bd(cant+SaldoArtAnt(id_articulo,i))
                   +', costo='+FloatToStr(precio_articulo_rptstpr)
                   +', costoini='+FloatToStr(costo_ini_rptstpr)
                   +' where id_articulo=' +IntToStr(id_articulo)
                   +' and id_periodo='+IntToStr(periodo);
          PQueryADO(ModuloBD.qSS,squery,'e','Cierre Periodo:Actualiza Articulo');

          ModuloBD.qSS.close;
       end;

       //Finalizo el log_cierre
       s:='update log_cierre set hora_fin = '''+TimeToStr(time)+''', subida_cloud=0 '
              +' where id_cierre = '+txt_idcierre.Text;
       ModuloBD.Q3.Close;
       ModuloBD.Q3.SQL.Clear;
       ModuloBD.Q3.SQL.Add(s);
       ModuloBD.Q3.ExecSQL;
       //-----------


       s:='Select d.id_articulo, d.nombre, isnull(round(t.sventas,2),0) as sventas, isnull(round(t.sinicial,2),0) as sinicial, isnull(round(t.sfinal,2),0) as sfinal,'
             +'isnull(round(((t.costo_inv_inicial/(1+(d.impuesto2/100)))*0.19)+t.costo_inv_inicial,2),0) as costo_inv_inicial,isnull(round(t.consumo_directo,2),0) as consumo_directo,'
             +'isnull(round(transferOut,2),0) as transferout,isnull(round(t.cantidad_ajuste_bodega,2),0) as CantAjusteBodega,'
             +'u.abrev, c.invxcompra, c.recetaxinv,isnull(round(t.scompras,2),0) as scompras, isnull(round(d.precio,2,1),0) as precio, ga.nombre as grupo, ga.id_grupoMayor,'
             +'gm.nombre as grupoMayor,isnull(round(d.impuesto2,2),0) as impuesto2, isnull(round(d.costoini_anterior,2),0) as costoini_anterior,'
             +'isnull(round(((t.costo/(1+(d.impuesto2/100)))*0.19)+t.costo,2),0) as costo,'
             +'isnull(round(t.costoini,2),0) as costoini, isnull(round(t.costo,2),0) as costosiniva,'
             +'isnull(round(((t.costoini/(1+(d.impuesto2/100)))*0.19)+t.costoini,2),0)*isnull(round(t.sinicial,2),0) as CostoInvInicial,'
             +'(isnull(round(t.costo_rebaje_ventas,2),0))+(isnull(round(t.costo_rebaje_eventos,2),0)) as CostoVentas, isnull(round(t.compras,2),0) as Compras,'
             +'isnull(round(t.rebaje_produccion,2),0) as RebajeProduccion,'
             +'isnull(round(t.produccion_stock,2),0) as ProduccionSTock,'
             +'isnull(round(t.costo_consumo_directo,2),0) as CostoConsumoDirecto,'
             +'(isnull(round(t.costo_diferencia_inventario,2),0)+isnull(round(((t.costo/(1+(d.impuesto2/100)))*0.19)+t.costo,2),0)*isnull(round(t.merma,2),0)) as CostoDiferenciaInventario,'
             +'isnull(round(t.merma,2),0) as mermas,isnull(round(t.rebaje_eventos,2),0) as rebaje_eventos, '
             +'isnull(round(t.costo_rebaje_produccion,2),0) as CostoRebajeProduccion, '
             +'isnull(round(t.costo_produccion,2),0) as CostoProduccion, '
             +'(isnull(round(t.costo_inv_inicial,2),0) + isnull(round(t.compras,2),0) - (isnull(round(t.costo_rebaje_ventas,2),0)+isnull(round(t.costo_rebaje_eventos,2),0)+'
             +'(isnull(round(((t.costo/(1+(d.impuesto2/100)))*0.19)+t.costo,2),0)*isnull(round(t.merma,2),0)))- (isnull(round(t.costo_consumo_directo,2),0)) + (isnull(round(t.costo_diferencia_inventario,2),0))) as CostoInvFinal '
             +'from rptStockPer_Tmp t, articulo d, conversion_unid c, unidad u, grupo_articulos ga, grupomayor gm '
             +'where t.id_periodo='+IntToStr(periodo)+' and d.id_articulo=t.id_articulo and u.id_unidad=c.id_unid_inventario and c.id_articulo=d.id_articulo '
             +'and ga.id_grupo=d.id_grupo and gm.id_grupomayor=ga.id_grupoMayor '

             +' AND (isnull(t.sventas,0) <> 0 or isnull(t.sinicial,0) <> 0 or isnull(t.sfinal,0) <> 0 or isnull(t.consumo_directo,0) <> 0 '
             +'or isnull(t.CANTIDAD_AJUSTE_BODEGA,0) <> 0 or isnull(t.SCOMPRAS,0) <> 0 or isnull(t.compras,0) <> 0 or isnull(t.REBAJE_PRODUCCION,0) <> 0 '
             +'or isnull(t.PRODUCCION_STOCK,0) <> 0 or isnull(t.MERMA,0) <> 0 or isnull(t.REBAJE_EVENTOS,0) <> 0) '

             +' order by grupoMayor,grupo,nombre';

       txt_barticulo.Enabled:=true;
       txt_barticulo.Text:='';

       FrmRptPreCierre.ADOQuery1.sql.clear;
       FrmRptPreCierre.ADOQuery1.sql.add(s);
       FrmRptPreCierre.ADOQuery1.open;


       FrmRptPreCierre.Cierre_A4.preview;

       //Limpio la tabla RptStockPer_Tmp
       s:='delete from rptstockper_tmp';
       PQueryADO(ModuloBD.qSS3,s,'e','Limpiando RptStockPer_Tmp');
       close;

end;

end;


procedure TPreCierrePeriodo.Button1Click(Sender: TObject);
begin
Application.HelpJump('precierre_periodo');
end;

function VerificaDatos:boolean;
begin
  VerificaDatos:=true;
  with ModuloBD.qSS do begin
     sql.clear;
     sql.add(lowercase('select nombre from articulo A, conversion_unid C '
       +'where a.id_articulo= c.id_articulo '
       +'and (c.invxcompra is null or '
       +'c.invxcompra=0 or c.recetaxinv is null or '
       +'c.recetaxinv=0)')
     );
     open;
     while not eof do begin
       showmessage(uppercase(Fieldbyname('nombre').asString)+' '
         +'presenta problemas en conversion de unidades');
       next;
       VerificaDatos:=false;
     end;
     close;
     exit;
  end;
end;


procedure TPreCierrePeriodo.GrabarClick(Sender: TObject);
var
i,code:integer;
Valor:real;
s:string;
begin
 //VERIFICANDO CONSISTENCIA DE INFORMACIÓN (NUMEROS)
 for i:=1 to sgrid.RowCount-2 do begin
     Val(sgrid.cells[6,i], VALOR, Code);
    if (CODE<>0) then begin
      MessageDlg('Debe ingresar un valor numérico (NNNN.DD) como Stock final para '
      +chr(VK_RETURN)+ sgrid.cells[0,i]+' '+sgrid.cells[1,i], mtwarning,[mbOk], 0);
      sgrid.col:=6;
      sgrid.row:=i;
      exit;
    end;
 end;


        with ModuloBD.SS_Query do begin
            sql.clear;
            sql.add('delete from RptCierreTmp');
            execsql;
        end;

        for i:=1 to sgrid.rowcount -2 do
        begin
                s:='insert into rptcierretmp (cod_art, nombre,unidad,cod_bod,Nom_bod,s_actual,s_final)'
                +' values ('
                + sgrid.cells[0,i]+','''
                + sgrid.cells[1,i]+''','''
                + sgrid.cells[2,i]+''','
                + sgrid.cells[3,i]+','''
                + sgrid.cells[4,i]+''','
                + FloatToStr(StrTofloat(sgrid.Cells[7,i]))+','
                + sgrid.cells[6,i]+')';
                PQueryADO(ModuloBD.qSS2,s,'e','Cierre Periodo:Actualiza Stock Bodega');
        end;
        //ShowMessage('Registros Guardados...');
  rptcierre.close;
  hide;
  PreCierrePeriodo.close;
end;

procedure TPreCierrePeriodo.LimpiaGrilla(grilla:TStringGrid);
var i:integer;
Begin

  For i:=0 to grilla.rowcount-1 do
   grilla.Rows[i].clear;

  grilla.RowCount:=0;
end;


procedure TPreCierrePeriodo.CargarClick(Sender: TObject);
var MuestraActual:boolean; stock, s:string;
begin
  if rptcierre.Recordcount>1 then begin
     LimpiaGrilla(sgrid);

     sgrid.cells[0,0]:='Cod';
     sgrid.cells[1,0]:='Nombre';
     sgrid.cells[2,0]:='Unidad';
     sgrid.cells[3,0]:='Cod';
     sgrid.cells[4,0]:='Bodega';
     sgrid.cells[5,0]:='S.Actual';
     sgrid.cells[6,0]:='S.Final';
     sgrid.RowCount:=2;
     sgrid.FixedRows:=1;

     ModuloBD.Q1.SQL.Clear;
     ModuloBD.Q1.SQL.Add('select valor FROM parametro WHERE codigo=8');
     ModuloBD.Q1.open;

     MuestraActual:=false;
     If not ModuloBD.Q1.Eof then begin
       If ModuloBD.Q1.FieldByName('valor').asinteger=1 then MuestraActual:=true;
     end;


        rptcierre.close;
        rptcierre.open;
        rptcierre.First;

        while not rptcierre.Eof do
        begin
                sgrid.Cells[0,sgrid.RowCount-1]:=rptcierreCod_art.AsString;
                sgrid.Cells[1,sgrid.RowCount-1]:=rptcierreNombre.AsString;
                sgrid.Cells[2,sgrid.RowCount-1]:=rptcierreUnidad.AsString;
                sgrid.Cells[3,sgrid.RowCount-1]:=rptcierreCod_bod.AsString;
                sgrid.Cells[4,sgrid.RowCount-1]:=rptcierreNom_bod.AsString;
                If MuestraActual then
                  sgrid.Cells[5,sgrid.RowCount-1]:=rptcierreS_actual.AsString
                else
                  sgrid.Cells[5,sgrid.RowCount-1]:='-';

                sgrid.Cells[6,sgrid.RowCount-1]:=rptcierreS_final.AsString;
                sgrid.Cells[7,sgrid.RowCount-1]:=rptcierreS_actual.AsString;

                rptcierre.Next;
                sgrid.RowCount:=sgrid.RowCount+1;
        end;

  end;
end;

procedure TPreCierrePeriodo.Button3Click(Sender: TObject);
begin
  FormatSettings.DateSeparator:='-';

  FormatSettings.DateSeparator:='/';
  FrmRptCierre.qrcierre.preview;
  PBarPrincipal.Position:=0;
  PBarPrincipal.max:=0;
  StatusBar1.SimpleText:='';

end;


procedure TPreCierrePeriodo.FormCreate(Sender: TObject);
begin
//    rptcierre.open;
  {
    Ajuste de Columnas
  }
  sgrid.ColWidths[0]:=53;
  sgrid.ColWidths[1]:=265;
  sgrid.ColWidths[2]:=144;
  sgrid.ColWidths[3]:=34;
  sgrid.ColWidths[4]:=108;
  sgrid.ColWidths[5]:=70;
  sgrid.ColWidths[6]:=71;
  sgrid.ColWidths[7]:=-1;
  Image1.Align:=AlClient;
  PreCierrePeriodo.ClientHeight:=689;
  PreCierrePeriodo.ClientWidth:=922;

end;

procedure TPreCierrePeriodo.CbArtACtivoClick(Sender: TObject);
var fila:TStringlIST;
    s,i:integer;
    vConsulta:string;
begin
if (CbArtActivo.checked) then
  vConsulta:=lowercase('select a.id_articulo, a.nombre as nombre,s.cantidad as sinicial, '
        +' u.nombre as unid, b.id_bodega, g.nombre,b.nombre bodega from '
        +' Articulo a, conversion_unid c, unidad u, Grupo_articulos G, '
        +' Stock_Bodega S,Bodega B where a.id_articulo=c.id_articulo and '
        +' s.id_bodega=b.id_bodega and u.id_unidad=c.id_unid_inventario and a.id_articulo=s.id_articulo '
        +' and g.id_grupo=a.id_grupo and s.id_articulo=a.id_articulo'
        +' and a.activo=1 '
        +' order by b.id_bodega,g.nombre,a.nombre')
else
  vConsulta:=lowercase('select a.id_articulo, a.nombre as nombre,s.cantidad as sinicial, '
        +' u.nombre as unid, b.id_bodega, g.nombre,b.nombre bodega from '
        +' Articulo a, conversion_unid c, unidad u, Grupo_articulos G, '
        +' Stock_Bodega S,Bodega B where a.nombre like '''+cbarticulo.Text+'%'' and '
        +' a.id_articulo=c.id_articulo and '
        +' s.id_bodega=b.id_bodega and u.id_unidad=c.id_unid_inventario and a.id_articulo=s.id_articulo '
        +' and g.id_grupo=a.id_grupo and s.id_articulo=a.id_articulo'
        +' order by b.id_bodega,g.nombre,a.nombre');

   PListaArtInventario(vConsulta)

end;
procedure   PListaArtInventario(Consulta:string);
var fila:TStringlIST;
    s,i:integer;
    SelGrArt:string;
    MuestraActual:boolean;
begin
     //TCierrePeriodo.LimpiaGrilla(CierrePeriodo.sgrid);

     PreCierrePeriodo.sgrid.Row:=1;
     PreCierrePeriodo.sgrid.Col:=4;
     PreCierrePeriodo.fecha.date:=date;
     PreCierrePeriodo.sgrid.Rowcount:=2;
     PreCierrePeriodo.sgrid.editormode:=false;
     s:=1;
     i:=1;
     fila := TStringList.Create;
     with fila do begin
        Add('Cod');
        Add('Nombre');
        Add('Unidad');
        Add('Cod');
        Add('Bodega');
        Add('S.Actual');
        Add('S.Final');
     end;
     PreCierrePeriodo.sgrid.Rows[0]:=fila;
     fila.free;


     ModuloBD.Q1.SQL.Clear;
     ModuloBD.Q1.SQL.Add('select valor FROM parametro WHERE codigo=8');
     ModuloBD.Q1.open;

     MuestraActual:=false;
     If not ModuloBD.Q1.Eof then begin
       If ModuloBD.Q1.FieldByName('valor').asinteger=1 then MuestraActual:=true;
     end;

     ModuloBD.qSS.sql.clear;
     ModuloBD.qSS.sql.add(Consulta);
     ModuloBD.qSS.open;

     while not ModuloBD.qSS.Eof do begin
           fila := TStringList.Create;
           with fila do begin
             Add(ModuloBD.qSS.fieldbyname('cod_art').AsString);
             Add(ModuloBD.qSS.fieldbyname('Nombre').AsString);
             Add(ModuloBD.qSS.fieldbyname('Unidad').AsString);
             Add(ModuloBD.qSS.fieldbyname('Cod_bod').AsString);
             Add(ModuloBD.qSS.fieldbyname('Nom_bod').AsString);
             If MuestraActual then
               Add(Format('%12.2f', [ModuloBD.qSS.fieldbyname('S_actual').Asfloat]))
             else
               Add('-');
             Add(ModuloBD.qSS.fieldbyname('S_final').AsString);
             Add(ModuloBD.qSS.fieldbyname('S_actual').AsString);

           end;
           PreCierrePeriodo.sgrid.Rows[i]:=fila;
           PreCierrePeriodo.sgrid.Rowcount:=PreCierrePeriodo.sgrid.Rowcount+1;
           i:=i+1;
           fila.free;

           ModuloBD.qSS.Next;

     end;

end;

procedure TPreCierrePeriodo.rptcierreAfterCancel(DataSet: TDataSet);
begin
rptcierre.open;
end;

function SaldoartAnt(id_articulo,fila:integer):real;
var
i:integer;
total:real;
begin
 total:=0;
 for i:=1 to fila-1 do
    if (strtoint(PreCierrePeriodo.sgrid.cells[0,i])=id_articulo) then
        total:=total+strtofloat(PreCierrePeriodo.sgrid.cells[6,i]);
 SaldoArtAnt:=total;
end;

procedure TPreCierrePeriodo.cbarticulo_exChange(Sender: TObject);
var s:string;
    id_articulo:integer;
    found:boolean;
begin
  s:='select * from articulo where nombre='''+cbarticulo.text+'''';
  PQueryADO(ModuloBD.qSS,s,'o','Cierre Periodo:Actualiza Articulo');
  if not ModuloBD.qSS.eof then begin
    id_articulo:=ModuloBD.qSS.fieldbyname('id_articulo').asInteger;
    idx_art:=1;
    found:=false;
    while  (idx_art<=sgrid.RowCount-1) and not Found do begin
     if (sgrid.cells[0,idx_art]<>'') then
     if (id_articulo=StrToInt(sgrid.cells[0,idx_art])) then begin
      sgrid.col:=6;
      sgrid.row:=idx_art;
      gid_articulo:=id_articulo;
      found:=true;
    end;
    inc(idx_art);
    end;
  end;

end;

procedure TPreCierrePeriodo.SiguienteClick(Sender: TObject);
var i:integer;
    found:boolean;
begin
 if trim(cbarticulo.Text)='' then exit;

 //idx_art:=1;
 found:=false;
 while  (idx_art<=sgrid.RowCount-1) and not Found do begin
     if (sgrid.cells[0,idx_art]<>'') then
     if (gid_articulo=StrToInt(sgrid.cells[0,idx_art])) then begin
      sgrid.col:=6;
      sgrid.row:=idx_art;
      found:=true;
     end;
     inc(idx_art);
     if idx_art=sgrid.RowCount then idx_art:=1;
 end;

end;

procedure TPreCierrePeriodo.cbarticuloKeyPress(Sender: TObject;
  var Key: Char);
var  s:string;
    id_articulo:integer;
    found:boolean;
begin
  s:='select * from articulo where nombre='''+cbarticulo.text+'''';
  PQueryADO(ModuloBD.qSS,s,'o','Cierre Periodo:Actualiza Articulo');
  if not ModuloBD.qSS.eof then begin
    id_articulo:=ModuloBD.qSS.fieldbyname('id_articulo').asInteger;
    idx_art:=1;
    found:=false;
    while  (idx_art<=sgrid.RowCount-1) and not Found do begin
     if (sgrid.cells[0,idx_art]<>'') then
     if (id_articulo=StrToInt(sgrid.cells[0,idx_art])) then begin
      sgrid.col:=6;
      sgrid.row:=idx_art;
      gid_articulo:=id_articulo;
      found:=true;
    end;
    inc(idx_art);
    end;
  end;
end;

procedure TPreCierrePeriodo.Button2Click(Sender: TObject);
var
   s,hasta,desde,id_articulo_prod,nombre_articulo:string;
   abrev_prod,inv_inicial_prod,uso_ideal_recetas,inv_final_prod:string;
   total_prod,total_uso_ideal_prod:string;
   id_articulo,periodo:integer;
   consumos_directos:real;

begin
      periodo:=37;
     //Actualizo los consumos en la rptstockper by Alex - 04/04/2008
     s:='select a.id_articulo,b.tipo,sum(c.cant) as consumos '
       +'from  rptstockper a, '
       +'movart b, '
       +'detmovart c '
       +'where id_periodo = '+IntToStr(periodo)
       +' and a.id_articulo = c.id_articulo and b.id_mov=c.id_mov and b.tipo=3 '
       +'group by id_articulo, b.tipo ';
     PQueryADO(ModuloBD.qSS,s,'o','Cierre Periodo:obteniendo la suma de los consumos del periodo');
     while not ModuloBD.qSS.Eof do begin
        id_articulo:=ModuloBD.qSS.fieldbyname('id_articulo').asinteger;
        consumos_directos:=ModuloBD.qSS.fieldbyname('consumos').asfloat;
        s:='update rptstockper set consumo_directo = '+Format('%12.2f', [consumos_directos])
          +' where id_articulo = '+IntToStr(id_articulo)+' and id_periodo = '+IntToStr(periodo);
        PQueryADO(ModuloBD.qSS3,s,'e','Cierre Periodo: updateando los consumos del periodo');
        ModuloBD.qSS.Next;
     end;



//-------primero saco el rango de id_mov desde la tabla periodo
s:='select id_mov from periodo where id_periodo = 38'; //+InttoStr(periodo);
PQueryADO(ModuloBD.qSS,s,'o','buscando id_mov en periodo');
hasta:=ModuloBD.qSS.fieldbyname('id_mov').asstring;
s:='select id_mov from periodo where id_periodo = 37';//+InttoStr(periodo-1);
PQueryADO(ModuloBD.qSS,s,'o','buscando id_mov en periodo');
if ModuloBD.qSS.Eof then
  desde:='0'
else
  desde:=ModuloBD.qSS.fieldbyname('id_mov').asstring;

//query para llenar la tabla RPTPRODPER
s:='select a.id_articulo, b.nombre,a.sinicial,a.sventas,a.sfinal,u.abrev '
  +'from   rptstockper a,'
  +'       articulo b,'
  +'       conversion_unid c,'
  +'       unidad u '
  +'where b.id_receta is not null and b.id_receta > 0 and  b.id_articulo = a.id_articulo '
  +'and  b.id_articulo = c.id_articulo and u.id_unidad=c.id_unid_inventario '
  +'and a.id_periodo = 38 '
  +'group by b.nombre, a.id_articulo, a.sinicial, a.sventas, a.sfinal, u.abrev ';

PQueryADO(ModuloBD.qSS,s,'o','query para llenar tabla rptprodper');
while not ModuloBD.qSS.Eof do begin
   id_articulo_prod:=ModuloBD.qSS.fieldbyname('id_articulo').asstring;
   nombre_articulo:=ModuloBD.qSS.fieldbyname('nombre').asstring;
   abrev_prod:=ModuloBD.qSS.fieldbyname('abrev').asstring;
   inv_inicial_prod:=ModuloBD.qSS.fieldbyname('sinicial').asstring;
   inv_final_prod:=ModuloBD.qSS.fieldbyname('sfinal').asstring;
   uso_ideal_recetas:=ModuloBD.qSS.fieldbyname('sventas').asstring;

   //validando variables o resultados ----
   if inv_inicial_prod = '' then
      inv_inicial_prod:='0';
   if inv_final_prod = '' then
      inv_final_prod:='0';
   if uso_ideal_recetas = '' then
      uso_ideal_recetas:='0';
   //fin validaciones

   //query para obtener la suma del articulo producido
   s:='select sum(cant) as total_produccion from detmovart where id_articulo = '+id_articulo_prod
     +' and id_tipo = 21 and borigen like ''PROD%'' and id_mov >= '+desde+' and id_mov <= '+hasta;
   PQueryADO(ModuloBD.qSS3,s,'o','obteniendo la suma del art.producido');
   total_prod:=ModuloBD.qSS3.fieldbyname('total_produccion').asstring;
   if total_prod = '' then
      total_prod:='0';

   //query para obtener la suma del uso ideal produccion
   s:='select sum(cant) as total_produccion from detmovart where id_articulo = '+id_articulo_prod
     +' and id_tipo = 21 and borigen like ''REB%'' and id_mov >= '+desde+' and id_mov <= '+hasta;
   PQueryADO(ModuloBD.qSS3,s,'o','obteniendo la suma del uso ideal produccion');
   total_uso_ideal_prod:=ModuloBD.qSS3.fieldbyname('total_produccion').asstring;
   if total_uso_ideal_prod = '' then
      total_uso_ideal_prod:='0';


   s:='INSERT INTO rptprodper (ID_ARTICULO,NOMBRE_ARTICULO,ABREV,INV_INICIAL,PRODUCCION,'
     +'INV_FINAL,USO_IDEAL_RECETA,USO_IDEAL_PRODUCCION,ID_PERIODO) VALUES ('
     +id_articulo_prod+','''
     +nombre_articulo+''','''
     +abrev_prod+''','
     +inv_inicial_prod+','
     +total_prod+','
     +inv_final_prod+','
     +uso_ideal_recetas+','
     +total_uso_ideal_prod+','
     //     +InttoStr(periodo)+')';
     +'38)';
   PQueryADO(ModuloBD.qSS3,s,'e','insertando registros en rptprodper');

   ModuloBD.qSS.Next;
end;
  showmessage('proceso terminado');
end;

procedure TPreCierrePeriodo.txt_barticuloChange(Sender: TObject);
var
   vConsulta:string;
begin
  vConsulta:='select * from rptcierretmp where nombre like '''+txt_barticulo.Text+'%''';
  PListaArtInventario(vConsulta);

end;

procedure TPreCierrePeriodo.sgridKeyPress(Sender: TObject; var Key: Char);
var
    s:string;
    i,code:integer;
begin


     If not (key in ['0'..'9',chr(8),chr(46),chr(13)]) then
        key:=chr(0);

     If key = chr(13) then begin
          s:='update rptcierretmp set s_final = '
                +sgrid.Cells[6,sgrid.Row]
                +' where cod_art = '
                +sgrid.Cells[0,sgrid.Row]
                +' and cod_bod = '
                +sgrid.Cells[3,sgrid.Row];
          PQueryADO(ModuloBD.qSS3,s,'e','Update rptcierretmp');
          if ChkCodigoBarra.Checked then
              TxtCodigo.SetFocus;
     end;




end;

procedure TPreCierrePeriodo.sgridKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
Var
   s:string;
     
begin
    //showmessage(IntToStr(ord(key)));
    //Se graba lo que esta en la celda en tiempo de ejecución by Alex 10/06/2008
    if (Ord(key) = 40) or (Ord(key) = 38) then begin
       //showmessage('Valor para la celda: '+sgrid.Cells[6,sgrid.Row]);
        s:='update rptcierretmp set s_final = '
          +sgrid.Cells[6,sgrid.Row]
          +' where cod_art = '
          +sgrid.Cells[0,sgrid.Row]
          +' and cod_bod = '
          +sgrid.Cells[3,sgrid.Row];
        PQueryADO(ModuloBD.qSS3,s,'e','Update rptcierretmp');
    end;

end;

procedure TPreCierrePeriodo.Chk_a_ceroClick(Sender: TObject);
Var
  Operador,Id_operador,s:string;

begin

  FormatSettings.ShortDateFormat:='yyyy-mm-dd';
  if Chk_a_cero.Checked then begin
      Operador:=FrmLogin.Edit1.Text;
      s:='select a.id_operador '
        +'from operador a, '
        +'perfil b, '
        +'perfil_privilegio c '
        +'where a.login = '''+Trim(Operador)+''' and a.id_perfil = b.id_perfil '
        +'and b.id_perfil = c.id_perfil  and c.id_privilegio = 150';
      PQueryADO(ModuloBD.qSS,s,'o','Consulta id_perfil');
      if not ModuloBD.qSS.Eof then begin
          if MessageDlg('Esta seguro que desea dejar el Stock Final en 0?',
                         mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
                 Id_operador:=ModuloBD.qSS.FieldbyName('id_operador').asstring;
                 s:='update rptcierretmp set s_final=0';
                 PQueryADO(ModuloBD.qSS,s,'e','Llevando los Stock Final a Cero, en el CP');

                  if GetIP(Host, IP, Err) then
                     IP:=IP
                  else
                     IP:='';
                 s:='Insert Into Operador_Transaccion (id_operador,login,id_tipo_registro,fecha,observacion,hora,NUMERO_IP) '
                   +'Values ('
                   +Id_operador+','''
                   +Operador+''',30,'''
                   +DateToStr(date())+''','
                   +'''Lleva el Stock Final del Cierre de Periodo a Cero'','''
                   +TimeToStr(time())+''','
                   +''''+IP+''')';
                 PQueryADO(ModuloBD.qSS,s,'e','Registrando en Operador Transaccion');
                 txt_barticulo.Text:='';
                 s:='select * from rptcierretmp';
                 PListaArtInventario(s)
          end;
      end
      else begin
          Showmessage('Error, usted no tiene privilegios para realizar esta operación');
          chk_a_cero.Checked:=false;
          exit;
      end;
  end;

end;

procedure TPreCierrePeriodo.ChkCodigoBarraClick(Sender: TObject);
var
    s:string;
begin
    if ChkCodigoBarra.Checked then begin
        LblCodigo.Enabled:=True;
        TxtCodigo.Enabled:=True;
        TxtCodigo.SetFocus;
    end
    else begin
        LblCodigo.Enabled:=False;
        TxtCodigo.Enabled:=False;
        s:='select * from rptcierretmp';
        PListaArtInventario(s);
    end;
end;

procedure TPreCierrePeriodo.txtCodigoKeyPress(Sender: TObject;
  var Key: Char);
var
    s:string;
begin
   if key = chr(13) then begin
      s:='select nombre from articulo where codigo_barra_uinventario = '''+TxtCodigo.Text+'''';
      PQueryADO(ModuloBD.SS_Query3,s,'o','');

      if ModuloBD.SS_Query3.FieldByName('nombre').AsString <> '' then begin
          s:='select * from rptcierretmp where nombre like '''+ModuloBD.SS_Query3.FieldByName('nombre').AsString+'%''';
          PListaArtInventario(s);
      end
      else begin
          Application.Title:='REPORTES: PRE-Cierre de Periodo';
          ShowMessage('No Existe el código de barra en la base de datos.');
      end;
      sgrid.Col:=6;
      TxtCodigo.Text:='';
      TxtCodigo.SetFocus;
   end;
end;

procedure TPreCierrePeriodo.Bt_GeneraListadoClick(Sender: TObject);
Var
    s,MaxPeriodo,NomLocal,linea:string;
    fila:integer;
    Fecha:string;
    DestinoFile:string;
    GeneroArchivo:Boolean;
    Hoja: _WorkSheet;
begin

      //Periodo Actual
      s:='select max(id_periodo) as maximo from periodo';
      PQueryADO(ModuloBD.Q1,s,'o','Max Periodo');
      MaxPeriodo:=ModuloBD.Q1.FieldByName('maximo').AsString;

      FormatSettings.ShortDateFormat := 'yyyymmdd';
      s:='select finicio from periodo where id_periodo='+MaxPeriodo;
      PQueryADO(ModuloBD.Q1,s,'o','');
      Fecha:=ModuloBD.Q1.FieldByName('finicio').AsString;

      //Nombre Local
      s:='select nombre from conf_sistema';
      PQueryADO(ModuloBD.Q1,s,'o','Nombre del Local');
      NomLocal:=ModuloBD.Q1.FieldByName('nombre').AsString;

      //s:='select cod_art, nombre, unidad, cod_bod, nom_bod, s_final from rptcierretmp order by cod_art, nom_bod';
      //SE MANTIENE EL ORDEN DE LA GRILLA QUE APARECE EN PANTALLA, PARA GENERAR EL EXCEL
      s:='select cod_art, nombre, unidad, cod_bod, nom_bod, s_final,nombre_grupo from rptcierretmp order by nom_bod,nombre_grupo,nombre';
      PQueryADO(ModuloBD.Q1,s,'o','Generando Excel para Toma de Inventario');
      if ModuloBD.Q1.RecordCount > 0 then begin
           //Generar el encabezado del archivo excel, para obtener el stock actual
           SaveDialog1.FileName := 'StockActual_'+Fecha+'.xls';
           if SaveDialog1.Execute then begin
               DestinoFile := SaveDialog1.FileName;
               GeneroArchivo := true;
           end
           else
             GeneroArchivo := False;


           StatusBar1.SimpleText:=uppercase('GENERANDO ARCHIVO DE STOCK ACTUAL: StockActual_'+Fecha+'.xls...');
           Excel.Connect;
           Excel.Workbooks.add(NULL, 0);
           Excel.Visible[0] := False;
           Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
           Hoja.Name := 'Listado Stock Actual';

           Hoja.Cells.Item[1, 1] := 'LISTADO TOMA DE INVENTARIO';
           Hoja.Cells.Item[2, 1] := NomLocal;
           Hoja.Cells.Item[3, 1] := 'Periodo Actual:'+MaxPeriodo;
           Hoja.Cells.Item[4, 1] := 'Fecha: '+Fecha;

           Hoja.Cells.Item[6, 1] := 'CODIGO ARTICULO';
           Hoja.Cells.Item[6, 2] := 'NOMBRE ARTICULO';
           Hoja.Cells.Item[6, 3] := 'UNIDAD';
           Hoja.Cells.Item[6, 4] := 'NOMBRE GRUPO';
           Hoja.Cells.Item[6, 5] := 'CODIGO BODEGA';
           Hoja.Cells.Item[6, 6] := 'NOMBRE BODEGA';
           Hoja.Cells.Item[6, 7] := 'STOCK FINAL';


      end
      else begin
          ShowMessage('No hay datos para generar el archivo excel');
          Exit;
      end;
      fila:=8;
      While not ModuloBD.Q1.Eof do begin
           Hoja.Cells.Item[fila, 1] := ModuloBD.Q1.FieldByName('cod_art').AsString;
           Hoja.Cells.Item[fila, 2] := ModuloBD.Q1.FieldByName('nombre').AsString;
           Hoja.Cells.Item[fila, 3] := ModuloBD.Q1.FieldByName('unidad').AsString;
           Hoja.Cells.Item[fila, 4] := ModuloBD.Q1.FieldByName('nombre_grupo').AsString;
           Hoja.Cells.Item[fila, 5] := ModuloBD.Q1.FieldByName('cod_bod').AsString;
           Hoja.Cells.Item[fila, 6] := ModuloBD.Q1.FieldByName('nom_bod').AsString;
           Hoja.Cells.Item[fila, 7] := ModuloBD.Q1.FieldByName('s_final').AsFloat;

           ModuloBD.Q1.Next;
           PBarPrincipal.StepIt;
           fila:=fila+1;
      end;

      StatusBar1.SimpleText:=uppercase('ARCHIVO DE STOCK ACTUAL, GENERADO OK!');
      ShowMessage('Archivo generado');

                    Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, xlNoChange,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, 0);
      Excel.Quit;
      Excel.Disconnect;

end;

procedure TPreCierrePeriodo.Bt_CargaListadoClick(Sender: TObject);
const
  xlCellTypeLastCell = $0000000B;

var
    s,si,EmptyParam:string;
    i,Filas:integer;
    XLApp: OLEVariant;
    //XLApp: Variant;
    id_articulo,nombre_articulo,unidad,id_bodega,nombre_bodega,stock_final:string;
    Inserta:Boolean;
    nombre_grupo:string;
begin
  if Dialog1.execute then begin
       txt_archivo.text:=Dialog1.filename;

       //Elimino la RptCierreTmp
       s:='delete from rptcierretmp';
       PQueryADO(ModuloBD.Q1,s,'e','Eliminando la tabla RptCierreTmp');

       Statusbar1.SimpleText:='LEYENDO ARCHIVO DE TOMA DE INVENTARIO....';
       Inserta:=True;

       XLApp := CreateOleObject('Excel.Application');
       XLApp.Visible := False;
       XLApp.Workbooks.Open(txt_archivo.text);
       Filas:=XLApp.ActiveCell.Row;
       Pbarprincipal.Max:=Filas;
       i:=8;
       Repeat
          pbarprincipal.StepIt;
          id_articulo:=XLApp.worksheets[1].Cells.Item[i,1];
          nombre_articulo:=XLApp.worksheets[1].Cells.Item[i,2];
          unidad:=XLApp.worksheets[1].Cells.Item[i,3];
          nombre_grupo:=XLApp.worksheets[1].Cells.Item[i,4];
          id_bodega:=XLApp.worksheets[1].Cells.Item[i,5];
          nombre_bodega:=XLApp.worksheets[1].Cells.Item[i,6];
          stock_final:=XLApp.worksheets[1].Cells.Item[i,7];

          if id_articulo = '' then
             Inserta:=False
          else begin
                s:='insert into rptcierretmp (cod_art,nombre,unidad,cod_bod,nom_bod,s_actual,s_final,nombre_grupo) '
                     +' values ('
                     +id_articulo+','
                     +''''+nombre_articulo+''','
                     +''''+unidad+''','
                     +id_bodega+','
                     +''''+nombre_bodega+''','
                     +stock_final+','
                     +stock_final+','
                     +''''+nombre_grupo+''')';
                PQueryADO(ModuloBD.Q1,s,'e','Insertando en RptCierreTmp');
                Inserta:=True;
          end;

          i:=i+1;
       //Until VarType(XLApp.worksheets[1].Cells.Item[i,1]) = varEmpty;
       Until Not(Inserta);

       XLApp.Quit;
       Statusbar1.SimpleText:='RECONSTRUYENDO GRILLA DE ARTICULOS...';
       Pbarprincipal.Position:=0;
       s:='select * from rptcierretmp';
       PListaArtInventario(s);
       Statusbar1.SimpleText:='GRILLA ACTUALIZADA.';
       sleep(4000);
       Statusbar1.SimpleText:='';
  end;
end;

end.


