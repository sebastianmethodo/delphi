unit UFrmCierrePeriodo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, ComCtrls,DMBD, Buttons, Db, DBTables,DecGral, ExtCtrls,shared,
  qrextra, QRExport, qrprntr,quickrpt, DBCtrls, CheckLst,ufrmutilitarios,
  DrLabel,ComObj, OleServer, Variants, FileCtrl, backup, jpeg, ExcelXP;

type
  TCierrePeriodo = class(TForm)
    sgrid: TStringGrid;
    Cancelar: TBitBtn;
    Query: TQuery;
    QVenta: TQuery;
    Qrep: TQuery;
    Qsource: TQuery;
    Qtarget: TQuery;
    Query1: TQuery;
    StatusBar1: TStatusBar;
    PBarPrincipal: TProgressBar;
    BtnCierre: TButton;
    rptcierre: TTable;
    Cargar: TButton;
    Grabar: TButton;
    rptcierreCod_art: TIntegerField;
    rptcierreNombre: TStringField;
    rptcierreUnidad: TStringField;
    rptcierreCod_bod: TIntegerField;
    rptcierreS_actual: TFloatField;
    rptcierreS_final: TFloatField;
    rptcierreNom_bod: TStringField;
    Label2: TLabel;
    clb: TListBox;
    CbArtACtivo: TCheckBox;
    fArticulo: TLabel;
    cbarticulo_ex: TComboBox;
    Siguiente: TBitBtn;
    GroupBox1: TGroupBox;
    rbmov: TRadioButton;
    rbventas: TRadioButton;
    Q2: TQuery;
    Q1: TQuery;
    cbarticulo: TDBLookupComboBox;
    Qcbarticulo: TQuery;
    dscdarticulo: TDataSource;
    Button2: TButton;
    txt_barticulo: TEdit;
    GroupBox3: TGroupBox;
    Q3: TQuery;
    txt_idcierre: TEdit;
    titulo: TDRLabel;
    Button1: TButton;
    Bt_GeneraListado: TButton;
    Bt_CargaListado: TButton;
    Dialog1: TOpenDialog;
    txt_archivo: TEdit;
    GroupBox4: TGroupBox;
    ChkCodigoBarra: TCheckBox;
    lblCodigo: TLabel;
    txtCodigo: TEdit;
    QBarra: TQuery;
    Image1: TImage;
    Memo1: TMemo;
    fecha: TDateTimePicker;
    Label1: TLabel;
    GroupBox2: TGroupBox;
    Chk_a_cero: TCheckBox;
    chk_excel: TCheckBox;
    bt_test: TButton;
    SaveDialog1: TSaveDialog;
    excel: TExcelApplication;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sgridSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure CancelarClick(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure GrabarClick(Sender: TObject);
    procedure CargarClick(Sender: TObject);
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
    Procedure ActualizaCorrelativos;
    Procedure NuevosCorrelativos;
    procedure Bt_GeneraListadoClick(Sender: TObject);
    procedure Bt_CargaListadoClick(Sender: TObject);
    Procedure ActualizaIdDetmovart;
    Procedure ActualizaIdMov;
    function EjecutaComando(ExecFile:PChar; TimeOut:Word; AllowKill:Boolean; Show:Boolean):Integer;
    Function FnExistenMovimientos:integer;
    Function FnIdMov:integer;
    procedure ChkCodigoBarraClick(Sender: TObject);
    procedure txtCodigoKeyPress(Sender: TObject; var Key: Char);
    Procedure GeneraArchivoMontanaCompras;
    procedure bt_testClick(Sender: TObject);
    
  private
    { Private declarations }
  public
    { Public declarations }
    Parcial:boolean;
    ExisteCierrePendiente:boolean;
  end;

var
  CierrePeriodo: TCierrePeriodo;
  id_articulo,idx_art,gid_articulo,pagado:integer;
  sfinal:real;


function VerificaDatos:boolean;
procedure PListaArtInventario(Consulta:string);
function SaldoartAnt(id_articulo,fila:integer):real;


implementation
uses UFrmRptCierre, ufrmmenu,Consts, Ufrmlogin, Udetmovarthist, FrmAlertaInvPausado;

{$R *.DFM}

function TCierrePeriodo.stotalarticulo(id:integer):real;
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

Function FnBuscaSInicialArtProducido(id_articulo,id_periodo:integer):real;
Var
    s:string;
    SInicial:real;
begin
    s:='select sinicial from rptstockper where id_articulo='+IntToStr(id_articulo)
       +' and id_periodo='+IntToStr(id_periodo);
    PQuery(ModuloBD.qVacia2,s,'o','Buscando sinicial del periodo');
    if ModuloBD.qVacia2.Eof then
        SInicial:=0
    else
        SInicial:=ModuloBD.qVacia2.FieldByName('sinicial').AsFloat;

    Result:=SInicial;

end;

Function FnBuscaUsoRecetaArtProducido(id_articulo,id_periodo:integer):real;
Var
    s:string;
    Ventas:real;
begin
    s:='select sventas from rptstockper where id_articulo='+IntToStr(id_articulo)
       +' and id_periodo='+IntToStr(id_periodo);
    PQuery(ModuloBD.qVacia2,s,'o','Buscando sinicial del periodo');
    if ModuloBD.qVacia2.Eof then
        Ventas:=0
    else
        Ventas:=ModuloBD.qVacia2.FieldByName('sventas').AsFloat;

    Result:=Ventas;

end;

Function FnBuscaConsumosArtProducido(id_articulo,id_periodo:integer):real;
Var
    s:string;
    Consumos:real;
begin
    s:='select consumo_directo from rptstockper where id_articulo='+IntToStr(id_articulo)
       +' and id_periodo='+IntToStr(id_periodo);
    PQuery(ModuloBD.qVacia2,s,'o','Buscando sinicial del periodo');
    if ModuloBD.qVacia2.Eof then
        Consumos:=0
    else
        Consumos:=ModuloBD.qVacia2.FieldByName('consumo_directo').AsFloat;

    Result:=Consumos;

end;


function TCierrePeriodo.EjecutaComando(ExecFile:PChar; TimeOut:Word; AllowKill:Boolean; Show:Boolean):Integer;
var
  PROCESSINFO : TProcessInformation;
  STARTUPINFO : TStartupInfo;
  lpExitCode  : Cardinal;
  Msg         : TMsg;
  sTime       : TDateTime;
  hrs,mins,secs,msecs: Word;

begin
  sTime:=SysUtils.Time;
  Result := 0;
  With STARTUPINFO do begin
    cb          := SizeOf(STARTUPINFO);
    lpReserved  := nil;
    lpDesktop   := nil;
    lpTitle     := nil;
    dwFlags     := STARTF_USESHOWWINDOW;
    lpReserved  := nil;
    cbReserved2 := 0;
    lpReserved2 := nil;
    If Show then
      wShowWindow := SW_NORMAL
    else
      wShowWindow := SW_HIDE;
  end;
  If CreateProcess(nil,ExecFile,nil,nil,False,NORMAL_PRIORITY_CLASS,nil,nil,
                   STARTUPINFO,PROCESSINFO) then begin
    Repeat
      While PeekMessage(Msg,0,0,0,PM_REMOVE) do begin
        If Msg.message = WM_QUIT then Halt(Msg.wParam);
        TranslateMessage(Msg);
        DispatchMessage(Msg);
      end;
      GetExitCodeProcess(PROCESSINFO.hProcess,lpExitCode);
      decodetime (sysutils.time-stime,hrs,mins,secs,msecs);
      hrs:=hrs*60+mins;
      hrs:=hrs*60+secs;
      If (TimeOut > 0) and (TimeOut < hrs) then begin
        Result := 1;
        If AllowKill then begin
          If TerminateProcess(PROCESSINFO.hProcess,0) then
            Result := 2
          else
            Result := 3;
        end;
        Break;
      end;
    Until lpExitCode <> STILL_ACTIVE;
    With PROCESSINFO do begin
      CloseHandle(hThread);
      CloseHandle(hProcess);
    end;
    If Result = 0 then Result := lpExitCode;
  end
  else Result := GetLastError;
end;

Function FnBuscaStockFinalArtProducido(id_articulo,id_periodo:integer):real;
Var
    s:string;
    SFinal:real;
begin
    s:='select sfinal from rptstockper where id_articulo='+IntToStr(id_articulo)
       +' and id_periodo='+IntToStr(id_periodo);
    PQuery(ModuloBD.qVacia2,s,'o','Buscando sinicial del periodo');
    if ModuloBD.qVacia2.Eof then
        SFinal:=0
    else
        SFinal:=ModuloBD.qVacia2.FieldByName('sfinal').AsFloat;

    Result:=SFinal;

end;


Function TCierrePeriodo.LeTocaInventario(fecha:Tdate; articulo:integer):boolean;
var
  ano,mes,dia:word;
  Encontre:Boolean;
begin
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  Q2.SQL.clear;
  Q2.SQL.add('SELECT tipo_inventario,lapso FROM articulo_inventario WHERE id_articulo="'+IntToStr(articulo)+'"');
  Q2.Open;

  result:=false;

  If not Q2.Eof then begin
    If Q2.FieldByName('tipo_inventario').asinteger=1 then result:=true;

    If Q2.FieldByName('tipo_inventario').asinteger=2 then begin
      Encontre:=False;
      while Not(Q2.Eof) do begin
          If DayOfWeek(fecha)=Q2.FieldByName('lapso').asinteger then
             Encontre:=True;

          Q2.Next;
      end;

      if Encontre then
         result:=True
      else
         result:=False;
    end;

    If Q2.FieldByName('tipo_inventario').asinteger=3 then begin
      DecodeDate(fecha, ano,mes,dia);
      If trim(IntToStr(dia))=trim(Q2.FieldByName('lapso').asstring) then
        result:=true
      else
        result:=false;
    end;
  end;

end;

procedure TCierrePeriodo.FormActivate(Sender: TObject);
var i:integer;
    fila:TStringList;
    MuestraActual:boolean;
    aux:TDateTime;
    s,revisa:string;
    RPTCIERRETMP:boolean;
    NombreGrupo:string;
begin
  if (Not VerificaDatos) then exit;

  sgrid.ColWidths[7]:=-1;
  sgrid.ColWidths[8]:=-1; //Nombre Grupo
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
  PQuery(ModuloBD.qvacia2,s,'o','Cierre Periodo:Actualiza Stock Bodega');
  if ModuloBD.qvacia2.Eof then
     RPTCIERRETMP:=true
  else
     RPTCIERRETMP:=false;

     with ModuloBD.qvacia do begin
         sql.clear;
         sql.add('select a.id_articulo, a.nombre as nombre,s.cantidad as sinicial, '
                 +'u.nombre as unid, b.id_bodega, g.nombre as nom_grupo,b.nombre '
                 +'bodega from  articulo a, conversion_unid c, unidad u, '
                 +'grupo_articulos g, stock_bodega s,bodega b '
                 +'where a.activo=1 and a.id_articulo=c.id_articulo and  s.id_bodega=b.id_bodega '
                 +'and u.id_unidad=c.id_unid_inventario '
                 +'and a.id_articulo=s.id_articulo  and g.id_grupo=a.id_grupo '
                 +'and s.id_articulo=a.id_articulo and b.id_bodega <> 0 and b.merma <> 1 '
                 +'and b.externa = 0 '
                 +'order by b.id_bodega,g.nombre,a.nombre');
         revisa:=Sql.Text;
         open;

         Q1.SQL.Clear;
         Q1.SQL.Add('select valor FROM parametro WHERE codigo=8');
         Q1.open;
         MuestraActual:=false;
         If not Q1.Eof then begin
              If Q1.FieldByName('valor').asinteger=1 then MuestraActual:=true;
         end;

         Q1.SQL.Clear;
         Q1.SQL.Add('select diafiscal FROM conf_sistema');
         Q1.open;
         aux:=Q1.FieldByName('diafiscal').asdatetime;

         If Parcial then begin
            while not eof do begin
                NombreGrupo:=Fieldbyname('nom_grupo').asstring;

                If LeTocaInventario(aux,ModuloBD.qvacia.fieldbyname('id_articulo').asinteger) then begin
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
                      Add(NombreGrupo);
                   end;

                   sgrid.Rows[i]:=fila;
                   sgrid.Rowcount:=sgrid.Rowcount+1;
                   if RPTCIERRETMP then begin
                       //Aseguro la rptcierretmp llenandola de inmediato, despues sólo haga update
                        s:='insert into rptcierretmp (cod_art, nombre,unidad,cod_bod,Nom_bod,'
                          +'s_actual,s_final,nombre_grupo)'
                          +' values ('
                          + sgrid.cells[0,i]+',"'
                          + sgrid.cells[1,i]+'","'
                          + sgrid.cells[2,i]+'",'
                          + sgrid.cells[3,i]+',"'
                          + sgrid.cells[4,i]+'",'
                          + FloatToStr(StrTofloat(sgrid.Cells[7,i]))+','
                          + sgrid.cells[6,i]+','
                          +'"'+NombreGrupo+'")';
                        PQuery(ModuloBD.qvacia2,s,'e','Cierre Periodo:Actualiza Stock Bodega');
                   end
                   else begin
                        s:='select s_final from rptcierretmp where cod_art = '+sgrid.cells[0,i]
                          +' and cod_bod = '+sgrid.cells[3,i];
                        PQuery(ModuloBD.qvacia2,s,'o','Cierre Periodo:Actualiza Stock Bodega');
                        if ModuloBD.qvacia2.Eof then begin //No Existe en RptCierreTmp, se inserta
                            s:='insert into rptcierretmp (cod_art, nombre,unidad,cod_bod,'
                              +'Nom_bod,s_actual,s_final,nombre_grupo)'
                              +' values ('
                              + sgrid.cells[0,i]+',"'
                              + sgrid.cells[1,i]+'","'
                              + sgrid.cells[2,i]+'",'
                              + sgrid.cells[3,i]+',"'
                              + sgrid.cells[4,i]+'",'
                              + FloatToStr(StrTofloat(sgrid.Cells[7,i]))+','
                              + sgrid.cells[6,i]+','
                              +'"'+NombreGrupo+'")';
                            PQuery(ModuloBD.qvacia2,s,'e','Cierre Periodo:Actualiza Stock Bodega');
                        end
                        else
                            sgrid.Cells[6,i]:=ModuloBD.qvacia2.fieldbyname('s_final').asstring;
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
                   Add(NombreGrupo);
               end;
               sgrid.Rows[i]:=fila;
               sgrid.Rowcount:=sgrid.Rowcount+1;


               if RPTCIERRETMP then begin
                     //Aseguro la rptcierretmp llenandola de inmediato, despues sólo haga update
                     s:='insert into rptcierretmp (cod_art, nombre,unidad,cod_bod,Nom_bod,'
                       +'s_actual,s_final,nombre_grupo)'
                       +' values ('
                       + sgrid.cells[0,i]+',"'
                       + sgrid.cells[1,i]+'","'
                       + sgrid.cells[2,i]+'",'
                       + sgrid.cells[3,i]+',"'
                       + sgrid.cells[4,i]+'",'
                       + FloatToStr(StrTofloat(sgrid.Cells[7,i]))+','
                       + sgrid.cells[6,i]+','
                       +'"'+NombreGrupo+'")';
                     PQuery(ModuloBD.qvacia2,s,'e','Cierre Periodo:Actualiza Stock Bodega');
               end
               else begin
                   s:='select s_final from rptcierretmp where cod_art = '+sgrid.cells[0,i]
                     +' and cod_bod = '+sgrid.cells[3,i];
                   PQuery(ModuloBD.qvacia2,s,'o','Cierre Periodo:Actualiza Stock Bodega');
                   if ModuloBD.qvacia2.Eof then begin //No Existe en RptCierreTmp, se inserta
                        s:='insert into rptcierretmp (cod_art, nombre,unidad,cod_bod,'
                          +'Nom_bod,s_actual,s_final,nombre_grupo)'
                          +' values ('
                          + sgrid.cells[0,i]+',"'
                          + sgrid.cells[1,i]+'","'
                          + sgrid.cells[2,i]+'",'
                          + sgrid.cells[3,i]+',"'
                          + sgrid.cells[4,i]+'",'
                          + FloatToStr(StrTofloat(sgrid.Cells[7,i]))+','
                          + sgrid.cells[6,i]+','
                          +'"'+NombreGrupo+'")';
                        PQuery(ModuloBD.qvacia2,s,'e','Cierre Periodo:Actualiza Stock Bodega');
                   end
                   else
                       sgrid.Cells[6,i]:=ModuloBD.qvacia2.fieldbyname('s_final').asstring;
               end;

               i:=i+1;
               fila.free;
               next;
            end;
         end;
         close;
     end;


  //cheque si existe un cierre de periodo pendiente
  s:='select id_periodo from periodo where upper(estado)="P"';
  PQuery(ModuloBD.QAdd,s,'o','ActualizaBD');
  if ModuloBD.QAdd.FieldByName('id_periodo').asInteger>=1 then begin
    ExisteCierrePendiente:=true;
    btnCierre.caption:='&Ingresar Stock Cierre';
    if USA_PAUSA_INVENTARIO then begin
        UFrmAlertaInvPausado.Label2.Caption:='Acontinuación debe ingresar el stock final consolidado';
        UFrmAlertaInvPausado.Label4.Caption:='de todas las bodegas.';
        UFrmAlertaInvPausado.Label4.Left:=48;
        UFrmAlertaInvPausado.Label2.Visible:=True;
        UFrmAlertaInvPausado.Label4.Visible:=True;
        UFrmAlertaInvPausado.ShowModal;
    end;
  end else
     btnCierre.caption:='&Cerrar Periodo';


  txt_barticulo.SetFocus; 
end;

procedure TCierrePeriodo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
hide;
end;

procedure TCierrePeriodo.sgridSelectCell(Sender: TObject; Col,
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

procedure TCierrePeriodo.CancelarClick(Sender: TObject);
var
  s:string;
begin

 txt_barticulo.Text:='';
 if MessageDlg('Desea grabar los datos antes de salir?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    Grabar.click;


 s:='delete from rptcierretmp';
 PQuery(ModuloBD.qVacia,s,'e','');
 
 rptcierre.close;
 hide;
 cierreperiodo.close;
end;

procedure TCierrePeriodo.Movimiento_DetMovArt(movi:string; i:integer);
{
 Se validad para que no inserte costos negativos en el inventario parcial
 By Alex
 Fecha: 10/05/2010
}
var
    s,id_bodega,id_articulo,cantidad,PrecioUnit,id_centroingreso:string;
    nom_bodega,PrecioUnitAnt,enstockAnt,CostoUnit:string;
    Ult_Precio, Imp2 : real;
begin

    id_bodega:=sgrid.cells[3,i];
    id_articulo:=sgrid.cells[0,i];
    cantidad:=sgrid.cells[6,i];

    s:='SELECT nombre FROM bodega WHERE id_bodega="'+id_bodega+'"';
    PQuery(MODULOBD.Qvacia,s,'o','Movimiento Art Inventario Parcial');
    nom_bodega:=MODULOBD.Qvacia.fieldbyname('nombre').asstring;

    s:='SELECT id_centroingreso FROM cingreso_bodega WHERE id_articulo="'+id_articulo+'" AND id_bodega="'+id_bodega+'"';
    PQuery(MODULOBD.Qvacia,s,'o','Movimiento Art Inventario Parcial');
    id_centroingreso:=MODULOBD.Qvacia.fieldbyname('id_centroingreso').asstring;

    s:='SELECT max(id_mov) as maximo FROM detmovart WHERE id_articulo="'+id_articulo+'"';
    PQuery(MODULOBD.Qvacia,s,'o','Movimiento Art Inventario Parcial');

    s:='SELECT PrecioUnit,enstock FROM detmovart WHERE id_mov="'+MODULOBD.Qvacia.fieldbyname('maximo').asstring+'" AND id_articulo="'+id_articulo+'"';
    PQuery(MODULOBD.Qvacia,s,'o','Movimiento Art Inventario Parcial');
    PrecioUnitAnt:=MODULOBD.Qvacia.fieldbyname('PrecioUnit').asstring;

    enstockAnt:=Format('%12.2f',[FnSaldoArt(StrToInt(id_articulo))]); //MODULOBD.Qvacia.fieldbyname('enstock').asstring;

    If USAR_ULTPRECIO then begin
      s:='SELECT ultprecio FROM articulo where id_articulo="'+id_articulo+'"';
      PQuery(MODULOBD.Qvacia,s,'o','Movimiento Art Inventario Parcial');
      PrecioUnit:=MODULOBD.Qvacia.fieldbyname('ultprecio').asstring;
    end else begin
      s:='SELECT precio, impuesto2 FROM articulo where id_articulo="'+id_articulo+'"';
      PQuery(MODULOBD.Qvacia,s,'o','Movimiento Art Inventario Parcial');
      CostoUnit:=MODULOBD.Qvacia.fieldbyname('precio').asstring;
      Imp2:=(ModuloBD.qVacia.FieldByName('impuesto2').AsFloat / 100) + 1;
      PrecioUnit:=Format('%12.2f',[ModuloBD.qVacia.FieldByName('precio').AsFloat / Imp2]);
    end;

    if StrToFloat(PrecioUnit) < 0 then begin
          s:='select a.impuesto2, a.ultprecio, c.invxcompra '
              +' from articulo a, conversion_unid c '
              +' where a.id_articulo = '+id_articulo
              +' and a.id_articulo = c.id_articulo';
          PQuery(ModuloBD.qVacia,s,'o','buscando ultprecio');
          Ult_Precio:=ModuloBD.qVacia.FieldByName('ultprecio').AsFloat / ModuloBD.qVacia.FieldByName('invxcompra').AsFloat;
          Imp2:=(ModuloBD.qVacia.FieldByName('impuesto2').AsFloat / 100) + 1;
          CostoUnit:=Format('%12.2f',[Ult_Precio * Imp2]);
          PrecioUnit:=Format('%12.2f',[Ult_Precio]);

          s:='update articulo set precio = '+CostoUnit
                +' where id_articulo = '+id_articulo;
          PQuery(ModuloBD.qVacia,s,'e','Actualizando PRECIO en Articulo - Inv.Parcial');
    end;



    s:=' insert into detMovArt (id_mov, id_tipo,nmov,'
      +' id_articulo,PrecioUnit,cant,'
      +' enstock,id_bodega,id_bodOrigen,'
      +' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit,id_centroingreso,BOrigen,Bdestino)'
      +' values ('
      + '"'+movi+'",'
      + '"8",' // usado en notas de ajuste
      + '"'+movi+'",'
      + '"'+id_articulo+'",'
      + '"'+PrecioUnit+'",'
      + '"'+cantidad+'",'
      + '"'+enstockAnt+'",'      //enstock
      + '"'+id_bodega+'",'
      + '0,'
      + '"'+id_bodega+'",'
      + '"-1",'
      + '"'+cantidad+'",' //saldo
      + '"0",' //debe
      + '"0",' //haber
      + '"'+Format('%12.2f',[StrToFloat(cantidad)*StrToFloat(CostoUnit)])+'",'
      + '"'+PrecioUnitAnt+'",'
      + '"'+enstockAnt+'",'
      + '"'+CostoUnit+'",'    // costo unitario
      + '"'+Id_centroIngreso+'",'
      + '"NA[Inventario Parcial]",'
      + '"'+nom_bodega+'"'
      +')';
    PQuery(MODULOBD.Qvacia,s,'e','Movimiento Art Inventario Parcial');

end;


function CierreAnteriorFinalizado:boolean;
var s:string;
begin
  s:=' select cierre_iniciado from conf_sistema';
  PQuery(ModuloBD.qvacia,s,'o','Movimiento Art');

  If trim(ModuloBD.qvacia.FieldByName('cierre_iniciado').asstring)='1' then
    result:=false
  else
    result:=true;
end;


//*****************************************************
Procedure TCierrePeriodo.NuevosCorrelativos;
Var
   s:string;
   Nuevo_Id:integer;
begin

  FormatSettings.DateSeparator:= '-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

         //Facturas.
         s:='Select max(id_factura) as maximo from facturahist';
         PQuery(Q1,s,'o','');
         if Q1.FieldByName('maximo').AsString = '' then
             Nuevo_Id:=1
         else
             Nuevo_Id:=Q1.FieldByName('maximo').ASinteger;
         s:='insert into factura (id_factura,fecha) values ('
              +IntTostr(Nuevo_Id)+','
              +'"'+DateToStr(date)+'")';
         PQuery(Q1,s,'e','');

         s:='delete from factura where id_factura = '+IntTostr(Nuevo_Id);
         PQuery(Q1,s,'e','');

         //Transferencias.
         s:='Select max(id_transferencia) as maximo from transferenciahist';
         PQuery(Q1,s,'o','');
         if Q1.FieldByName('maximo').AsString = '' then
             Nuevo_Id:=1
         else
             Nuevo_Id:=Q1.FieldByName('maximo').ASinteger;
         s:='insert into transferencia (id_transferencia,fecha) values ('
           +IntTostr(Nuevo_Id)+','
           +'"'+DateToStr(date)+'")';
         PQuery(Q1,s,'e','');

         s:='delete from transferencia where id_transferencia = '+IntTostr(Nuevo_Id);
         PQuery(Q1,s,'e','');

         //Guias.
         s:='Select max(id_guia) as maximo from guiahist';
         PQuery(Q1,s,'o','');
         if Q1.FieldByName('maximo').AsString = '' then
             Nuevo_Id:=1
         else
             Nuevo_Id:=Q1.FieldByName('maximo').ASinteger;
         s:='insert into Guia (id_guia,fecha) values ('
           +IntTostr(Nuevo_Id)+','
           +'"'+DateToStr(date)+'")';
         PQuery(Q1,s,'e','');

         s:='delete from guia where id_guia = '+IntTostr(Nuevo_Id);
         PQuery(Q1,s,'e','');

         //Produccion.
         s:='Select max(id_produccion) as maximo from produccion_hist';
         PQuery(Q1,s,'o','');
         if Q1.FieldByName('maximo').AsString = '' then
             Nuevo_Id:=1
         else
             Nuevo_Id:=Q1.FieldByName('maximo').ASinteger;
         s:='insert into Produccion (id_produccion,fecha) values ('
           +IntTostr(Nuevo_Id)+','
           +'"'+DateToStr(date)+'")';
         PQuery(Q1,s,'e','');

         s:='delete from produccion where id_produccion = '+IntTostr(Nuevo_Id);
         PQuery(Q1,s,'e','');

         //Consumo Directo.
         s:='Select max(id_consumodirecto) as maximo from consumo_directo_hist';
         PQuery(Q1,s,'o','');
         if Q1.FieldByName('maximo').AsString = '' then
             Nuevo_Id:=1
         else
             Nuevo_Id:=Q1.FieldByName('maximo').ASinteger;
         s:='insert into consumo_directo (id_consumodirecto,fecha) values ('
           +IntTostr(Nuevo_Id)+','
           +'"'+DateToStr(date)+'")';
         PQuery(Q1,s,'e','');

         s:='delete from consumo_directo where id_consumodirecto = '+IntTostr(Nuevo_Id);
         PQuery(Q1,s,'e','');

         //Notas Credito/Debito/Ajustes
         s:='Select max(id_notacredito) as maximo from nota_credito_hist';
         PQuery(Q1,s,'o','');
         if Q1.FieldByName('maximo').AsString = '' then
             Nuevo_Id:=1
         else
             Nuevo_Id:=Q1.FieldByName('maximo').ASinteger;
         s:='insert into nota_credito (id_notacredito,nc_fecha) values ('
           +IntTostr(Nuevo_Id)+','
           +'"'+DateToStr(date)+'")';
         PQuery(Q1,s,'e','');

         s:='delete from nota_credito where id_notacredito = '+IntTostr(Nuevo_Id);
         PQuery(Q1,s,'e','');
end;

//*****************************************************
Procedure TCierrePeriodo.ActualizaCorrelativos;
Var
  s,Id_FacturaHist,Id_Factura,Id_TransferenciaHist,Id_Transferencia:string;
  Id_GuiaHist,Id_Guia,Id_ProduccionHist,Id_Produccion,fecha,Id_CDHist:string;
  Id_NCHist:string;
  Nuevo_Id,Nuevo_Id2:integer;
  Corrige:boolean;
begin
  FormatSettings.DateSeparator:= '-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  //Facturas
  s:='select id_factura from facturahist order by id_factura limit 1';
  PQuery(Q1,s,'o','Actualizando FACTURAS');
  if not Q1.Eof then
     Id_FacturaHist:=Q1.FieldByName('id_factura').AsString
  else
     Id_FacturaHist:='';

  Corrige:=False;
  if Id_FacturaHist <> '' then begin
     s:='select id_factura from factura where id_factura = '+Id_FacturaHist;
     PQuery(Q1,s,'o','Actualizando FACTURAS');

     if Q1.Eof then begin
         s:='select id_factura from factura limit 1';
         PQuery(Q1,s,'o','Actualizando FACTURAS');
         s:='select id_factura from facturahist where id_factura = '+Q1.FieldByName('id_factura').AsString;
         PQuery(Q1,s,'o','Actualizando FACTURAS');
         if Q1.Eof then
             Corrige:=False
         else
             Corrige:=True;
     end
     else
        Corrige:=True;

     if Corrige then begin
         s:='select max(id_factura)+1 as nuevo_id from facturahist';
         PQuery(Q1,s,'o','Actualizando FACTURAS');
         Nuevo_Id:=Q1.FieldByName('nuevo_id').AsInteger;

         //Reviso ke el nuevo id sea mayor ke el maximo de la tabla del periodo
         s:='select max(id_factura) as nuevo_id from factura';
         PQuery(Q1,s,'o','Actualizando FACTURAS');
         Nuevo_Id2:=Q1.FieldByName('nuevo_id').AsInteger;

         if Nuevo_Id <= Nuevo_Id2 then
            Nuevo_Id:=Nuevo_Id2 + 1;

         s:='select id_factura from factura order by id_factura';
         PQuery(Q1,s,'o','Actualizando FACTURAS');
         While not Q1.Eof do begin
            Id_Factura:=Q1.FieldByName('id_factura').AsString;

            //Actualizando en Factura
            s:='update factura set id_factura = '+IntToStr(Nuevo_Id)
              +' where id_factura = '+Id_Factura;
            PQuery(Q2,s,'e','Actualizando FACTURAS');

            //Actualizando en Detalle_Factura
            s:='update detalle_factura set id_factura = '+IntToStr(Nuevo_Id)
              +' where id_factura = '+Id_Factura;
            PQuery(Q2,s,'e','Actualizando FACTURAS');

            Nuevo_Id:=Nuevo_Id + 1;
            Q1.Next;
         end;
     end;
  end;

  //Transferencias
  s:='select id_transferencia from transferenciahist order by id_transferencia limit 1';
  PQuery(Q1,s,'o','Actualizando TRANSFERENCIAS');
  if not Q1.Eof then
     Id_TransferenciaHist:=Q1.FieldByName('id_transferencia').AsString
  else
     Id_TransferenciaHist:='';

  Corrige:=False;
  if Id_TransferenciaHist <> '' then begin
     s:='select id_transferencia from transferencia where id_transferencia = '+Id_TransferenciaHist;
     PQuery(Q1,s,'o','Actualizando TRANSFERENCIAS');

     if Q1.Eof then begin
         s:='select id_transferencia from transferencia limit 1';
         PQuery(Q1,s,'o','Actualizando TRANSFERENCIAS');
         s:='select id_transferencia from transferenciahist where id_transferencia = '
             +Q1.FieldByName('id_transferencia').AsString;
         PQuery(Q1,s,'o','Actualizando TRANSFERENCIAS');
         if Q1.Eof then
             Corrige:=False
         else
             Corrige:=True;
     end
     else
        Corrige:=True;

     if Corrige then begin
         s:='select max(id_transferencia)+1 as nuevo_id from transferenciahist';
         PQuery(Q1,s,'o','Actualizando TRANSFERENCIAS');
         Nuevo_Id:=Q1.FieldByName('nuevo_id').AsInteger;

         //Reviso ke el nuevo id sea mayor ke el maximo de la tabla del periodo
         s:='select max(id_transferencia) as nuevo_id from transferencia';
         PQuery(Q1,s,'o','Actualizando TRANSFERENCIAS');
         Nuevo_Id2:=Q1.FieldByName('nuevo_id').AsInteger;

         if Nuevo_Id <= Nuevo_Id2 then
            Nuevo_Id:=Nuevo_Id2 + 1;

         s:='select id_transferencia,fecha from transferencia order by id_transferencia';
         PQuery(Q1,s,'o','Actualizando TRANSFERENCIAS');

         While not Q1.Eof do begin
            Id_Transferencia:=Q1.FieldByName('id_transferencia').AsString;
            fecha:=Q1.FieldByName('fecha').AsString;
            //Actualizando en Transferencia
            s:='update transferencia set id_transferencia = '+IntToStr(Nuevo_Id)
              +' where id_transferencia = '+Id_Transferencia;
            PQuery(Q2,s,'e','Actualizando TRANSFERENCIAS');

            //Actualizando en Detalle_Transferencia
            s:='update detalle_transferencia set id_transferencia = '+IntToStr(Nuevo_Id)
              +' where id_transferencia = '+Id_Transferencia;
            PQuery(Q2,s,'e','Actualizando TRANSFERENCIAS');

            //Corrigiendo los movimientos de los operadores...
            s:='update operador_transaccion set n_registro='+IntToStr(Nuevo_Id)
              +' where n_registro = '+Id_Transferencia+' and fecha = "'+fecha+'"';
            PQuery(Q2,s,'e','Actualizando TRANSFERENCIAS');

            Nuevo_Id:=Nuevo_Id + 1;
            Q1.Next;
         end;
    end;     
  end;

  //Guias
  s:='select id_guia from guiahist order by id_guia limit 1';
  PQuery(Q1,s,'o','Actualizando GUIAS');
  if not Q1.Eof then
     Id_GuiaHist:=Q1.FieldByName('id_guia').AsString
  else
     Id_GuiaHist:='';

  Corrige:=False;
  if Id_GuiaHist <> '' then begin
     s:='select id_guia from guia where id_guia = '+Id_GuiaHist;
     PQuery(Q1,s,'o','Actualizando GUIAS');

     if Q1.Eof then begin
         s:='select id_guia from guia limit 1';
         PQuery(Q1,s,'o','Actualizando GUIAS');
         s:='select id_guia from guiahist where id_guia = '+Q1.FieldByName('id_guia').AsString;
         PQuery(Q1,s,'o','Actualizando GUIAS');
         if Q1.Eof then
             Corrige:=False
         else
             Corrige:=True;
     end
     else
        Corrige:=True;

     if Corrige then begin
         s:='select max(id_Guia)+1 as nuevo_id from guiahist';
         PQuery(Q1,s,'o','Actualizando GUIAS');
         Nuevo_Id:=Q1.FieldByName('nuevo_id').AsInteger;

         //Reviso ke el nuevo id sea mayor ke el maximo de la tabla del periodo
         s:='select max(id_guia) as nuevo_id from guia';
         PQuery(Q1,s,'o','Actualizando GUIAS');
         Nuevo_Id2:=Q1.FieldByName('nuevo_id').AsInteger;

         if Nuevo_Id <= Nuevo_Id2 then
            Nuevo_Id:=Nuevo_Id2 + 1;


         s:='select id_guia from guia order by id_guia';
         PQuery(Q1,s,'o','Actualizando GUIAS');
         While not Q1.Eof do begin
            Id_Guia:=Q1.FieldByName('id_guia').AsString;

            //Actualizando en Guia
            s:='update guia set id_guia = '+IntToStr(Nuevo_Id)
              +' where id_guia = '+Id_Guia;
            PQuery(Q2,s,'e','Actualizando GUIAS');

            //Actualizando en Detalle_guia
            s:='update detalle_guia set id_guia = '+IntToStr(Nuevo_Id)
              +' where id_guia = '+Id_Guia;
            PQuery(Q2,s,'e','Actualizando GUIAS');

            Nuevo_Id:=Nuevo_Id + 1;
            Q1.Next;
         end;
     end;
  end;


  //Producciones
  s:='select id_produccion from produccion_hist order by id_produccion limit 1';
  PQuery(Q1,s,'o','Actualizando PRODUCCIONES');
  if not Q1.Eof then
     Id_ProduccionHist:=Q1.FieldByName('id_produccion').AsString
  else
     Id_ProduccionHist:='';

  Corrige:=False;
  if Id_ProduccionHist <> '' then begin
     s:='select id_produccion from produccion where id_produccion = '+Id_ProduccionHist;
     PQuery(Q1,s,'o','Actualizando PRODUCCIONES');

     if Q1.Eof then begin
         s:='select id_produccion from produccion limit 1';
         PQuery(Q1,s,'o','Actualizando PRODUCCIONES');
         s:='select id_produccion from produccion_hist where id_produccion = '
            +Q1.FieldByName('id_produccion').AsString;
         PQuery(Q1,s,'o','Actualizando PRODUCCIONES');
         if Q1.Eof then
             Corrige:=False
         else
             Corrige:=True;
     end
     else
        Corrige:=True;

     if Corrige then begin
         s:='select max(id_produccion)+1 as nuevo_id from produccion_hist';
         PQuery(Q1,s,'o','Actualizando PRODUCCIONES');
         Nuevo_Id:=Q1.FieldByName('nuevo_id').AsInteger;

         //Reviso ke el nuevo id sea mayor ke el maximo de la tabla del periodo
         s:='select max(id_produccion) as nuevo_id from produccion';
         PQuery(Q1,s,'o','Actualizando PRODUCCIONES');
         Nuevo_Id2:=Q1.FieldByName('nuevo_id').AsInteger;

         if Nuevo_Id <= Nuevo_Id2 then
            Nuevo_Id:=Nuevo_Id2 + 1;

         s:='select id_produccion from produccion order by id_produccion';
         PQuery(Q1,s,'o','Actualizando PRODUCCIONES');
         While not Q1.Eof do begin
            Id_Produccion:=Q1.FieldByName('id_produccion').AsString;

            //Actualizando en Produccion
            s:='update produccion set id_produccion = '+IntToStr(Nuevo_Id)
              +' where id_produccion = '+Id_Produccion;
            PQuery(Q2,s,'e','Actualizando PRODUCCIONES');

            //Actualizando en Detalle_Produccion
            s:='update detalle_produccion set id_produccion = '+IntToStr(Nuevo_Id)
              +' where id_produccion = '+Id_Produccion;
            PQuery(Q2,s,'e','Actualizando PRODUCCIONES');

            Nuevo_Id:=Nuevo_Id + 1;
            Q1.Next;
         end;
     end;
  end;


  //Consumos...
  s:='select id_consumodirecto from consumo_directo_hist order by id_consumodirecto limit 1';
  PQuery(Q1,s,'o','Actualizando CONSUMOS DIRECTOS');
  if not Q1.Eof then
     Id_CDHist:=Q1.FieldByName('id_consumodirecto').AsString
  else
     Id_CDHist:='';

  Corrige:=False;
  if Id_CDHist <> '' then begin
     s:='select id_consumodirecto from consumo_directo where id_consumodirecto = '+Id_CDHist;
     PQuery(Q1,s,'o','Actualizando CONSUMOS DIRECTOS');

     if Q1.Eof then begin
         s:='select id_consumodirecto from consumo_directo limit 1';
         PQuery(Q1,s,'o','Actualizando CONSUMOS DIRECTOS');
         s:='select id_consumodirecto from consumo_directo_hist where id_consumodirecto = '+Q1.FieldByName('id_consumodirecto').AsString;
         PQuery(Q1,s,'o','Actualizando CONSUMOS DIRECTOS');
         if Q1.Eof then
             Corrige:=False
         else
             Corrige:=True;
     end
     else
        Corrige:=True;

     if not Q1.Eof then begin
         s:='select max(id_consumodirecto)+1 as nuevo_id from consumo_directo_hist';
         PQuery(Q1,s,'o','Actualizando CONSUMOS DIRECTOS');
         Nuevo_Id:=Q1.FieldByName('nuevo_id').AsInteger;

         //Reviso ke el nuevo id sea mayor ke el maximo de la tabla del periodo
         s:='select max(id_consumodirecto) as nuevo_id from consumo_directo';
         PQuery(Q1,s,'o','Actualizando CONSUMOS DIRECTOS');
         Nuevo_Id2:=Q1.FieldByName('nuevo_id').AsInteger;

         if Nuevo_Id <= Nuevo_Id2 then
            Nuevo_Id:=Nuevo_Id2 + 1;

         s:='select id_consumodirecto from consumo_directo order by id_consumodirecto';
         PQuery(Q1,s,'o','Actualizando CONSUMOS DIRECTOS');
         While not Q1.Eof do begin
            Id_CDHist:=Q1.FieldByName('id_consumodirecto').AsString;

            //Actualizando en Consumos Directos
            s:='update consumo_directo set id_consumodirecto = '+IntToStr(Nuevo_Id)
              +' where id_consumodirecto = '+Id_CDHist;
            PQuery(Q2,s,'e','Actualizando CONSUMOS DIRECTOS');

            //Actualizando en Detalle_Produccion
            s:='update detalle_consumo_directo set id_consumodirecto = '+IntToStr(Nuevo_Id)
              +' where id_consumodirecto = '+Id_CDHist;
            PQuery(Q2,s,'e','Actualizando CONSUMOS DIRECTOS');

            Nuevo_Id:=Nuevo_Id + 1;
            Q1.Next;
         end;
     end;
  end;

  //Notas Credito/Debito/Ajustes...
  s:='select id_notacredito from nota_credito_hist order by id_notacredito limit 1';
  PQuery(Q1,s,'o','Actualizando NOTAS CREDITO/DEBITO/AJUSTES');
  if not Q1.Eof then
     Id_NCHist:=Q1.FieldByName('id_notacredito').AsString
  else
     Id_NCHist:='';

  Corrige:=False;
  if Id_NCHist <> '' then begin
     s:='select id_notacredito from nota_credito where id_notacredito = '+Id_NCHist;
     PQuery(Q1,s,'o','Actualizando NOTAS CREDITO/DEBITO/AJUSTES');

     if Q1.Eof then begin
         s:='select id_notacredito from nota_credito limit 1';
         PQuery(Q1,s,'o','Actualizando NOTAS CREDITO/DEBITO/AJUSTES');
         s:='select id_notacredito from nota_credito_hist where id_notacredito = '
             +Q1.FieldByName('id_notacredito').AsString;
         PQuery(Q1,s,'o','Actualizando NOTAS CREDITO/DEBITO/AJUSTES');
         if Q1.Eof then
             Corrige:=False
         else
             Corrige:=True;
     end
     else
        Corrige:=True;

     if Corrige then begin
         s:='select max(id_notacredito)+1 as nuevo_id from nota_credito_hist';
         PQuery(Q1,s,'o','Actualizando NOTAS CREDITO/DEBITO/AJUSTES');
         Nuevo_Id:=Q1.FieldByName('nuevo_id').AsInteger;

         //Reviso ke el nuevo id sea mayor ke el maximo de la tabla del periodo
         s:='select max(id_notacredito) as nuevo_id from nota_credito';
         PQuery(Q1,s,'o','Actualizando NOTAS CREDITO/DEBITO/AJUSTES');
         Nuevo_Id2:=Q1.FieldByName('nuevo_id').AsInteger;

         if Nuevo_Id <= Nuevo_Id2 then
            Nuevo_Id:=Nuevo_Id2 + 1;

         s:='select id_notacredito from nota_credito order by id_notacredito';
         PQuery(Q1,s,'o','Actualizando NOTAS CREDITO/DEBITO/AJUSTES');
         While not Q1.Eof do begin
            Id_NCHist:=Q1.FieldByName('id_notacredito').AsString;

            //Actualizando en Consumos Directos
            s:='update nota_credito set id_notacredito = '+IntToStr(Nuevo_Id)
              +' where id_notacredito = '+Id_NCHist;
            PQuery(Q2,s,'e','Actualizando NOTAS CREDITO/DEBITO/AJUSTES');

            //Actualizando en Detalle_Produccion
            s:='update detalle_nc set id_notacredito = '+IntToStr(Nuevo_Id)
              +' where id_notacredito = '+Id_NCHist;
            PQuery(Q2,s,'e','Actualizando NOTAS CREDITO/DEBITO/AJUSTES');

            Nuevo_Id:=Nuevo_Id + 1;
            Q1.Next;
         end;
     end;
  end;

end;

Procedure TCierrePeriodo.ActualizaIdMov;
var
    s:string;
    id_actual,id_historico:string;
    max_id_actual,NuevoId,OldId:integer;
begin
    FormatSettings.shortdateformat:='yyyy-mm-dd';

    s:='select id_mov from movart limit 1';
    PQuery(Q2,s,'o','Buscando Id_mov');
    id_actual:=Q2.FieldByName('id_mov').AsString;

    s:='select max(id_mov) as maximo from movart_hist';
    PQuery(Q2,s,'o','Buscando Id_mov');
    id_historico:=Q2.FieldByName('maximo').AsString;

    if trim(id_historico) <> '' then
        if trim(id_actual) <> '' then
            if StrToInt(id_historico) > StrToInt(id_actual) then begin
                 s:='select max(id_mov) as maximo from movart';
                 PQuery(Q2,s,'o','Buscando Id_mov');
                 max_id_actual:=Q2.FieldByName('maximo').asinteger;
                 if max_id_actual > StrToInt(id_historico) then
                     NuevoId:=max_id_actual + 1
                 else
                     NuevoId:=StrToInt(id_historico) + 1;

                 s:='select id_mov from movart order by id_mov';
                 PQuery(Q1,s,'o','Buscando Id_mov');
                 while not Q1.Eof do begin
                      OldId:=Q1.FieldByName('id_mov').asinteger;
                      s:='update movart set id_mov = '+IntToStr(NuevoId)
                          +' where id_mov = '+IntToStr(OldId);
                      PQuery(Q2,s,'e','Actualizando Id_Mov');

                      s:='update detmovart set id_mov = '+IntToStr(NuevoId)
                          +' where id_mov = '+IntToStr(OldId);
                      PQuery(Q2,s,'e','Actualizando Id_Mov');

                      NuevoId:=NuevoId + 1;

                      Q1.Next;
                 end;
                 s:='insert into movart (id_mov,descripcion,fecha,tipo) values ('
                      +IntToStr(NuevoId)+','
                      +'"AJUSTE DE CORRELATIVOS",'
                      +'"'+DateToStr(date)+'",'
                      +'-2)';
                 PQuery(Q2,s,'e','Actualizando Id_Detmovart');
            end;

end;


Procedure TCierrePeriodo.ActualizaIdDetmovart;
var
    s:string;
    id_actual,id_historico:string;
    max_id_actual,NuevoId,OldId:integer;
begin
    s:='select id_detmovart from detmovart limit 1';
    PQuery(Q2,s,'o','Buscando Id_Detmovart');
    id_actual:=Q2.FieldByName('id_detmovart').AsString;

    s:='select max(id_detmovart) as maximo from detmovart_hist';
    PQuery(Q2,s,'o','Buscando Id_Detmovart');
    id_historico:=Q2.FieldByName('maximo').AsString;

    if trim(id_historico) <> '' then
        if trim(id_actual) <> '' then
            if StrToInt(id_historico) > StrToInt(id_actual) then begin
                 s:='select max(id_detmovart) as maximo from detmovart';
                 PQuery(Q2,s,'o','Buscando Id_Detmovart');
                 max_id_actual:=Q2.FieldByName('maximo').asinteger;
                 if max_id_actual > StrToInt(id_historico) then
                     NuevoId:=max_id_actual + 1
                 else
                     NuevoId:=StrToInt(id_historico) + 1;

                 s:='select id_detmovart from detmovart order by id_mov';
                 PQuery(Q1,s,'o','Buscando Id_Detmovart');
                 while not Q1.Eof do begin
                      OldId:=Q1.FieldByName('id_detmovart').asinteger;
                       s:='update detmovart set id_detmovart = '+IntToStr(NuevoId)
                          +' where id_detmovart = '+IntToStr(OldId);
                      PQuery(Q2,s,'e','Actualizando Id_Detmovart');
                      NuevoId:=NuevoId + 1;

                      Q1.Next;
                 end;
                 s:='insert into detmovart (id_detmovart,borigen,bdestino) values ('
                      +IntToStr(NuevoId)+','
                      +'"AJUSTE DE CORRELATIVOS","AJUSTE DE CORRELATIVOS")';
                 PQuery(Q2,s,'e','Actualizando Id_Detmovart');
            end;

end;


//*********************************************************************************************************//
Function TCierrePeriodo.FnExistenMovimientos:integer;
var
   s : string;
begin
   s:='select count(id_mov) as cuantos from movart';
   PQuery(ModuloBD.qVacia,s,'o','Buscando si Existen Movimientos');

   FnExistenMovimientos:=ModuloBD.qVacia.FieldByName('cuantos').AsInteger;
end;

Function TCierrePeriodo.FnIdMov:integer;
var
   s : string;
begin
   s:='select max(id_mov) as maximo from movart_hist';
   PQuery(ModuloBD.qVacia,s,'o','Buscando si Existen Movimientos');

   FnIdMov:=ModuloBD.qVacia.FieldByName('maximo').AsInteger + 1;

end;



Procedure TCierrePeriodo.GeneraArchivoMontanaCompras;
const
  xlCellTypeLastCell = $0000000B;
  xlWBATWorksheet = -4167;

Var
    XLApp: OLEVariant;
    s,NomLocal:string;
    fila,i:integer;
    fecha:string;
    Anio,Periodo,Local,TipDoc:string;
    IVA,Afecto,TotIVA,Total:real;
    NDocto:string;
    LargoBol:integer;
    arch:textfile;
    Linea:string;
begin

     StatusBar1.SimpleText:=uppercase('Generando archivo plano de compras...');
     fecha:=DiaFiscalBD;
     //Generar el encabezado del archivo excel, para obtener el stock actual
     {
     XLApp := CreateOleObject('Excel.Application');
     XLApp.Visible := False;

     XLApp.Workbooks.Add(xlWBatWorkSheet);
     XLApp.Workbooks[1].SaveAs(ExtractFilePath(ParamStr(0)) + 'HVRContab_EasyPOS_COMPRAS_'+fecha+'.xls');
     XLApp.Workbooks.Open(ExtractFilePath(ParamStr(0)) + 'HVRContab_EasyPOS_COMPRAS_'+fecha+'.xls');
     XLApp.Cells.Item[1, 1] := 'ANO_MOV';
     XLApp.Cells.Item[1, 2] := 'PERIODO';
     XLApp.Cells.Item[1, 3] := 'LOCAL';
     XLApp.Cells.Item[1, 4] := 'CPRAVTA';
     XLApp.Cells.Item[1, 5] := 'TIP_DOC';
     XLApp.Cells.Item[1, 6] := 'NUMDOC';
     XLApp.Cells.Item[1, 7] := 'RUT';
     XLApp.Cells.Item[1, 8] := 'NOMBRE';
     XLApp.Cells.Item[1, 9] := 'FECHA_DOC';
     XLApp.Cells.Item[1, 10] := 'GLOSA';
     XLApp.Cells.Item[1, 11] := 'CORREL';
     XLApp.Cells.Item[1, 12] := 'VENCTO';
     XLApp.Cells.Item[1, 13] := 'AFECTO';
     XLApp.Cells.Item[1, 14] := 'EXENTO';
     XLApp.Cells.Item[1, 15] := 'IVA';
     XLApp.Cells.Item[1, 16] := 'ESPEC';
     XLApp.Cells.Item[1, 17] := 'TOTAL';

     //Selecciono el local
     s:='select id_local, iva from conf_sistema';
     PQuery(ModuloBD.qVacia,s,'o','');
     Local:=ModuloBD.qVacia.FieldByName('id_local').AsString;
     IVA:=(ModuloBD.qVacia.FieldByName('iva').AsFloat / 100) + 1;

     DateSeparator:= '-';
     ShortDateFormat:='yyyy-mm-dd';
     //Query para las compras:
     s:='select f.id_factura, f.nfactura, f.id_proveedor, f.fecha, f.fecha_vencimiento, f.imp1, '
          +'f.imp2, f.total, f.observacionusuario, p.rut,p.dv, p.nombre '
          +'from factura f left join proveedor p on f.id_proveedor = p.id_proveedor order by f.fecha';
     PQuery(ModuloBD.qVacia,s,'o','');

     DateSeparator:= '-';
     ShortDateFormat:='dd-mm-yyyy';
     fila:=2;
     while not ModuloBD.qVacia.Eof do begin
           Anio:=Copy(ModuloBD.qVacia.FieldByName('fecha').AsString,7,4);
           Periodo:=Copy(ModuloBD.qVacia.FieldByName('fecha').AsString,4,2);
           TipDoc:='1';
           Total:=ModuloBD.qVacia.FieldByName('total').AsFloat + ModuloBD.qVacia.FieldByName('imp1').AsFloat + ModuloBD.qVacia.FieldByName('imp2').AsFloat;

           XLApp.Cells.Item[fila, 1] := Anio;
           XLApp.Cells.Item[fila, 2] := Anio+Periodo;
           XLApp.Cells.Item[fila, 3] := Local;
           XLApp.Cells.Item[fila, 4] := 'C';
           XLApp.Cells.Item[fila, 5] := TipDoc;
           XLApp.Cells.Item[fila, 6] := ModuloBD.qVacia.FieldByName('nfactura').AsString;
           XLApp.Cells.Item[fila, 7] := ModuloBD.qVacia.FieldByName('rut').AsString+ModuloBD.qVacia.FieldByName('dv').AsString;
           XLApp.Cells.Item[fila, 8] := ModuloBD.qVacia.FieldByName('nombre').AsString;
           XLApp.Cells.Item[fila, 9] := ModuloBD.qVacia.FieldByName('fecha').AsString;
           XLApp.Cells.Item[fila, 10] := ModuloBD.qVacia.FieldByName('observacionusuario').AsString;
           XLApp.Cells.Item[fila, 11] := ModuloBD.qVacia.FieldByName('id_factura').AsString;
           XLApp.Cells.Item[fila, 12] := ModuloBD.qVacia.FieldByName('fecha_vencimiento').AsString;
           XLApp.Cells.Item[fila, 13] := RoundN(ModuloBD.qVacia.FieldByName('total').AsFloat);
           XLApp.Cells.Item[fila, 14] := '0';
           XLApp.Cells.Item[fila, 15] := RoundN(ModuloBD.qVacia.FieldByName('imp1').AsFloat);
           XLApp.Cells.Item[fila, 16] := RoundN(ModuloBD.qVacia.FieldByName('imp2').AsFloat);
           XLApp.Cells.Item[fila, 17] := RoundN(Total);

           ModuloBD.qVacia.Next;
           fila:=fila+1;
     end;


     XLApp.Visible := True;
     XLApp.Quit;
     }
     AssignFile(arch,'c:\Archivos de Programa\METHODO S.A.\EasyPOS\EasyPosCompras_'+fecha+'.txt');
        {$i-}
     append(arch);
        {$i+}
     if IOResult<>0 then
         Rewrite(arch);

     Linea:='ANO_MOV,PERIODO,LOCAL,CPRAVTA,TIP_DOC,NUMDOC,RUT,NOMBRE,FECHA_DOC,GLOSA,CORREL,VENCTO,AFECTO,EXENTO,IVA,ESPEC,TOTAL';
     Writeln(arch,Linea);


     //Selecciono el local
     s:='select id_local, iva from conf_sistema';
     PQuery(ModuloBD.qVacia,s,'o','');
     Local:=ModuloBD.qVacia.FieldByName('id_local').AsString;
     IVA:=(ModuloBD.qVacia.FieldByName('iva').AsFloat / 100) + 1;

     FormatSettings.DateSeparator:= '-';
     FormatSettings.ShortDateFormat:='yyyy-mm-dd';
     //Query para las compras:
     s:='select f.id_factura, f.nfactura, f.id_proveedor, f.fecha, f.fecha_vencimiento, f.imp1, '
          +'f.imp2, f.total, f.observacionusuario, p.rut,p.dv, p.nombre '
          +'from factura f left join proveedor p on f.id_proveedor = p.id_proveedor order by f.fecha';
     PQuery(ModuloBD.qVacia,s,'o','');

     FormatSettings.DateSeparator:= '-';
     FormatSettings.ShortDateFormat:='dd-mm-yyyy';
     Linea:='';
     while not ModuloBD.qVacia.Eof do begin
           Anio:=Copy(ModuloBD.qVacia.FieldByName('fecha').AsString,7,4);
           Periodo:=Copy(ModuloBD.qVacia.FieldByName('fecha').AsString,4,2);
           TipDoc:='1';
           Total:=ModuloBD.qVacia.FieldByName('total').AsFloat + ModuloBD.qVacia.FieldByName('imp1').AsFloat + ModuloBD.qVacia.FieldByName('imp2').AsFloat;

           Linea:=Anio+','+Anio+Periodo+','+Local+','+'C'+','+TipDoc+','
                  +ModuloBD.qVacia.FieldByName('nfactura').AsString+','
                  +ModuloBD.qVacia.FieldByName('rut').AsString+ModuloBD.qVacia.FieldByName('dv').AsString+','
                  +ModuloBD.qVacia.FieldByName('nombre').AsString+','
                  +ModuloBD.qVacia.FieldByName('fecha').AsString+','
                  +ModuloBD.qVacia.FieldByName('observacionusuario').AsString+','
                  +ModuloBD.qVacia.FieldByName('id_factura').AsString+','
                  +ModuloBD.qVacia.FieldByName('fecha_vencimiento').AsString+','
                  +FloatToStr(RoundN(ModuloBD.qVacia.FieldByName('total').AsFloat))+','
                  +'0'+','
                  +FloatToStr(RoundN(ModuloBD.qVacia.FieldByName('imp1').AsFloat))+','
                  +FloatToStr(RoundN(ModuloBD.qVacia.FieldByName('imp2').AsFloat))+','
                  +FloatToStr(RoundN(Total));

           Writeln(arch,Linea);
           
           ModuloBD.qVacia.Next;
     end;
     CloseFile(arch);  
end;



//*********************************************************************************************************//
procedure TCierrePeriodo.AceptarClick(Sender: TObject);
var id_articulo,id_centroingreso,borigen,id_bodega,i,periodo,CODE,Id_mov:integer;
    cant_ant,cant_rec,VALOR,sactual,scompras:real;
    c_compra,recetaxinv:real;
    p_compra,cant:real;
    FInicio,PrecioUnit,id_notacredito:string;
    EVta:boolean;
    squery,movi,aux_sinicial,id_proveedor:string;
    FechaIni,FechaFin:TDateTime;
    IpServer,interpreteCMD:string;
    ok,NuevoIdMov:boolean;
    artcostoini:string;
    total_cantidad, id_mov_periodo,IdBodExt:string;
    cant_nota_credito:real;
    hasta,desde,id_articulo_prod,nombre_articulo:string;
    abrev_prod,inv_inicial_prod,uso_ideal_recetas,inv_final_prod,consumos:string;
    total_prod,total_uso_ideal,Id_Operador,SFinalProduccion:string;
    costo_ini_rptstpr,precio_articulo_rptstpr,stock_final_rptstpr,consumos_directos:real;
    USA_RPT_PRODUCCION:boolean;
    Movimiento:integer;
    Id_Merma,Id_ArtHijo,Id_ArtPadre,ComprasArt,CostoArt:string;
    ARestar:Real;
    ano,mes,dia:word;
    aux, ArchBck, s : string;
    CostoIniRptProd:real;

    Hoja,Hoja2:_WorkSheet;
    color:OleVariant;
    NombreLocal,DireccionLocal,TelefonoLocal:string;
    Fila:integer;
    UsoReal,DiferenciaInventario,UsoIdealTotal,UsoRealUI:real;
    CostoInvInicial,CostoCompras,CostoConsumos:real;
    CostoInvFinal,CostoUso:real;
    SumaCosto,SumaInvInicial,SumaCompras,SumaConsumo:real;
    SumaInvFinal,SumaUso:real;
    DestinoFile:string;

    SumaCostoST,SumaInvInicialST,SumaComprasST:REAL;
    SumaConsumoST,SumaInvFinalST,SumaUsoST:REAL;

    NombreGrupo:string;
    DiaFiscalValidaCP:string;
    TipoCierreValidaCP:string;
    CierreDiario:Boolean;

    EtapaCierre:integer;

    CantidadRebajadaPendiente:real;
begin
  if Not(USA_CIERRE_PERIODO_SIN_CD) then begin
      s:='select count(id_mesa) as cuantos from mesa';
      PQuery(ModuloBD.qVacia,s,'o','');
      if ModuloBD.qVacia.FieldByName('cuantos').AsInteger > 0 then begin
            ShowMessage('Existen mesas abiertas. Por favor realize un CIERRE DIARIO,'+CHR(13)
                       +'antes de comenzar con el Cierre de Periodo.');
            Exit;
      end;
      DiaFiscalValidaCP:=diafiscalBD;
      s:='select tipo_cierre, hora_fin from log_cierre where fecha="'+DiaFiscalValidaCP+'"';
      PQuery(ModuloBD.qVacia,s,'o','');
      if ModuloBD.qVacia.FieldByName('tipo_cierre').AsString = '' then begin
          ShowMessage('Por favor debe realizar un CIERRE DIARIO,'+CHR(13)
                     +'antes de comenzar con el Cierre de Periodo.');
          Exit;
      end;

      CierreDiario:=False;
      while Not(ModuloBD.qVacia.Eof) do begin
          if ModuloBD.qVacia.FieldByName('tipo_cierre').AsString = 'DIARIO' then
              if ModuloBD.qVacia.FieldByName('hora_fin').AsString <> '' then
                 CierreDiario:=True
              else
                 CierreDiario:=False;

          ModuloBD.qVacia.Next
      end;

      if Not(CierreDiario) then begin
          ShowMessage('Por favor debe realizar un CIERRE DIARIO,'+CHR(13)
                     +'antes de comenzar con el Cierre de Periodo.');
          Exit;
      end;
  end;


  If Not CierrePeriodo.Parcial then begin   // ya se respaldó desde antes
        if not isBDIntegra then begin
              // finalizando validación de cierre--------------
              s:=' update conf_sistema set cierre_iniciado=0';
              PQuery(ModuloBD.qvacia,s,'e','Movimiento Art');
              //-----------------------------------------------
              exit;
        end;

        //respaldo inicio
        StatusBar1.SimpleText:=uppercase('Respaldando la Base de datos por favor Espere...');
        FormatSettings.DateSeparator:='-';
        aux:=Diafiscalcory;
        FormatSettings.DateSeparator:='/';

        ArchBck:='c:\respaldo\CPeriodo-'+aux+'-ANTES.txt';
        i:=1;
        while FileExists(ArchBck) do begin
             ArchBck:='c:\respaldo\CPeriodo-'+intToStr(i)+'-'+aux+'-ANTES.txt';
             inc(i);
        end;

        i:=1;
        while FileExists(ArchBck+'.gz') do begin
             ArchBck:='c:\respaldo\CPeriodo-'+intToStr(i)+'-'+aux+'-ANTES.txt';
             inc(i);
        end;

        StatusBar1.SimpleText:=uppercase('Realizando el Respaldo... Por Favor ESPERE');

        s:='SELECT valor_str FROM parametro WHERE codigo=2';
        PQuery(ModuloBD.qvacia,s,'o','Recupera IP servidor en cierre diario');
        If not ModuloBD.qvacia.eof then
             IpServer:=ModuloBD.qvacia.fieldbyname('valor_str').asstring
        else
             IpServer:='SERVER';

        s:='SELECT valor_str FROM parametro WHERE codigo=3';
        PQuery(ModuloBD.qvacia,s,'o','Recupera Interprete de Comandos');
        If not ModuloBD.qvacia.eof then
             interpreteCMD:=ModuloBD.qvacia.fieldbyname('valor_str').asstring
        else
             interpreteCMD:='CMD';


        s:=interpreteCMD+' /C C:\mysql\bin\mysqldump -e -h '+IpServer+' -u root -papolo532meth bdpos > '+ArchBck;
        //s:=interpreteCMD+' /C C:\mysql\bin\mysqldump -e -h '+IpServer+' -u root -phera532meth bdpos > '+ArchBck;
        //s:=interpreteCMD+' /C C:\mysql\bin\mysqldump -e -h '+IpServer+' -u root -pramses532meth bdpos > '+ArchBck;
        //s:=interpreteCMD+' /C C:\mysql\bin\mysqldump -e -h '+IpServer+' -u root -pares526meth bdpos > '+ArchBck;
        //s:=interpreteCMD+' /C C:\Archivos de programa\MySQL\MySQL Server 4.1\bin\mysqldump -e -h '+IpServer+' -u root -pclr526meth bdpos > '+ArchBck;
        //s:=interpreteCMD+' /C C:\mysql\bin\mysqldump -e -h '+IpServer+' -u root -p28alj34alx bdpos > '+ArchBck;
        //s:=interpreteCMD+' /C C:\mysql\bin\mysqldump -e -h '+IpServer+' -u root -pisc1163meth bdpos > '+ArchBck;
        //s:=interpreteCMD+' /C C:\mysql\bin\mysqldump -e -h '+IpServer+' -u root -pmth1163isc bdpos > '+ArchBck;
        //s:=interpreteCMD+' /C C:\mysql\bin\mysqldump -e -h '+IpServer+' -u root -pisc197545meth bdpos > '+ArchBck;
        //s:=interpreteCMD+' /C C:\mysql\bin\mysqldump -e -h '+IpServer+' -u root bdpos > '+ArchBck;

        MainForm.Progreso:=True;
        s:=IntToStr(EjecutaComando(PChar(s), 0, false, false));
        MainForm.Progreso:=false;

        If s<>'0' then begin
          if MessageDlg('EL RESPALDO NO SE REALIZÓ, COMUNIQUESE CON SOPORTE. '+CHR(13)+CHR(13)+'¿Desea continuar con el Cierre? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo  then begin
              if USA_PAUSA_INVENTARIO then begin
                 Exit;
              end
              else begin
                 // finalizando validación de cierre--------------
                 s:=' update conf_sistema set cierre_iniciado=0';
                 PQuery(ModuloBD.qvacia,s,'e','Movimiento Art');
                 //-----------------------------------------------
                 Exit;
              end;
          end;
        end
        else StatusBar1.SimpleText:=uppercase('COMPRIMIENDO EL RESPALDO... POR FAVOR ESPERE');

        s:=interpreteCMD+' /C C:\mysql\bin\gzip.exe '+ArchBck;

        MainForm.Progreso:=True;
        s:=IntToStr(EjecutaComando(PChar(s), 0, false, false));
        MainForm.Progreso:=false;

        If s<>'0' then begin
          if MessageDlg('EL RESPALDO NO SE COMPRIMIÓ, COMUNIQUESE CON SOPORTE. '+CHR(13)+CHR(13)+'¿Desea continuar con el Cierre? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo  then begin
              if USA_PAUSA_INVENTARIO then begin
                 Exit;
              end
              else begin
                  // finalizando validación de cierre--------------
                  s:=' update conf_sistema set cierre_iniciado=0';
                  PQuery(ModuloBD.qvacia,s,'e','Movimiento Art');
                  //-----------------------------------------------
                  Exit;
              end;
          end;
        end
        else StatusBar1.SimpleText:=uppercase('COMPRESIÓN TERMINADA... CONTINUANDO EL PROCESO DE CIERRE...');
  end;

  txt_barticulo.Enabled:=false;
  s:='select * from rptcierretmp';
  PListaArtInventario(s);

  //Obtengo el ID_OPERADOR
  s:='select id_operador from operador where login = "'+MainForm.login+'"';
  Q3.close;
  Q3.sql.clear;
  Q3.Sql.add(s);
  Q3.Open;
  Id_Operador:=q3.fieldbyname('id_operador').asstring;
  //----------------

  //Grabando inicio de cierre de periodo
  FormatSettings.shortdateformat:='yyyy-mm-dd';
  IF btnCierre.caption = '&Cerrar Periodo' then begin
        txt_idcierre.Text:=IntToStr(FnNuevoIdCierre);
        s:='insert into log_cierre (id_cierre,id_operador,fecha,hora_inicio,tipo_cierre) values ('
              +txt_idcierre.Text+','
              +Id_Operador+','
              +'"'+DateToStr(date)+'",'
              +'"'+TimeToStr(time)+'",'
              +'"PERIODO: 1ra. ETAPA")';
        EtapaCierre:=1;
  end
  else begin
        txt_idcierre.Text:=IntToStr(FnNuevoIdCierre);
        s:='insert into log_cierre (id_cierre,id_operador,fecha,hora_inicio,tipo_cierre) values ('
              +txt_idcierre.Text+','
              +Id_Operador+','
              +'"'+DateToStr(date)+'",'
              +'"'+TimeToStr(time)+'",'
              +'"PERIODO: 2da. ETAPA")';
        EtapaCierre:=2;
  end;

  Q3.Close;
  Q3.SQL.Clear;
  Q3.SQL.Add(s);
  Q3.ExecSQL;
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

  if Not(USA_PAUSA_INVENTARIO) then begin
      If (not CierreAnteriorFinalizado) and (Not CierrePeriodo.Parcial) then begin
          showmessage('Hay un Cierre anterior que no está finalizado.'+#13#13+'Llame a soporte de Methodo para solucionar esta situación');
          StatusBar1.SimpleText:=uppercase('Cierre anterior no finalizado... Llame a soporte de methodo.');
          exit;
      end;
  end;

  //AKI DEBE COMENZAR EL INICIO DEL BLOKE CON BEGIN
  //29/07/2010
  Q1.Close;
  Q1.SQL.Clear;
  Q1.SQL.Add('BEGIN');
  Q1.ExecSQL;

  {
    Aqui preguntar si esta el parametro de pausa, activado.
    porque el conteo de la grilla debe quedar para la segunda etapa.
    Esto porque se pasaran a historico las transacciones del periodo
    23/05/2019
    by A.N.
  }

  //Llevo a cero la bodega de MERMAS
  Q1.SQL.Clear;
  Q1.SQL.Add('select id_bodega FROM bodega WHERE merma = 1');
  Q1.open;
  Id_Merma:=Q1.FieldByName('id_bodega').AsString;
  if Id_Merma = '' then begin
      ShowMessage('No existe la bodega de MERMAS.'+chr(13)
                  +'Para trabajar con inventario es necesario crearla');
      Exit;
  end;
  s:='update stock_bodega set cantidad=0 where id_bodega='+Id_Merma;
  Q1.Close;
  Q1.SQL.Clear;
  Q1.SQL.Add(s);
  Q1.ExecSQL;
  //-------------


  //Llevo a cero las BODEGAS MARCADAS COMO EXTERNAS
  Q1.Close;
  Q1.SQL.Clear;
  Q1.SQL.Add('select id_bodega FROM bodega WHERE externa = 1');
  Q1.open;
  IdBodExt:=Q1.FieldByName('id_bodega').AsString;
  while not Q1.Eof do begin
        s:='update stock_bodega set cantidad=0 where id_bodega='+IdBodExt;
        Q2.Close;
        Q2.SQL.Clear;
        Q2.SQL.Add(s);
        Q2.ExecSQL;

        Q1.Next;
  end;
  //----------------------------------------------------------------------

  {
    Este campo servira tambien para saber si esta en pausa el inventario
    conjuntamente con el otro
    23/05/2019
    by A.N.
  }
  // iniciando validación de inicio de cierre
    s:=' update conf_sistema set cierre_iniciado=1';
    PQuery(ModuloBD.qvacia,s,'e','Movimiento Art');
  //-------------------


  //verifico si usa reporte de produccion
  s:='select valor from parametro where codigo = 45';
  PQuery(ModuloBD.qvacia,s,'o','consultando si usa rpt de produccion');
  if Modulobd.qvacia.FieldByName('valor').asstring = '1' then
     USA_RPT_PRODUCCION:=true
  else
     USA_RPT_PRODUCCION:=false;

  // Agrega a tabla inventario_parcial----------------
  If CierrePeriodo.Parcial then begin
        aux:=diafiscalBD;
        StatusBar1.SimpleText:=uppercase('REALIZANDO INVENTARIO PARCIAL...');
        //Ajuste para Log_Cierre
        s:='Update Log_Cierre set tipo_Cierre="INV.PARCIAL", fecha="'+aux+'" where id_cierre='+txt_idcierre.Text;
        Pquery(Modulobd.qvacia,s,'e','Actualizando LogCierre x InvParcial');

        //Marco el inicio del bloque para ser grabado con commit.
        //el commit sera cuando retorne el cierre diario.
        Q1.close;
        Q1.SQL.Clear;
        Q1.SQL.Add('BEGIN');
        Q1.ExecSQL;

        If sgrid.RowCount>1 then begin
            Q1.sql.clear;
            Q1.SQL.add('DELETE FROM inventario_parcial WHERE fecha="'+aux+'"');
            Q1.ExecSQL;

            for i:=1 to sgrid.rowcount-1 do begin
                If trim(sgrid.cells[0,i])<>'' then begin
                      //Inserto en Inventario_Parcial
                      Q1.sql.clear;
                      Q1.SQL.add('INSERT INTO inventario_parcial (id_articulo,id_bodega,fecha,stock_actual,stock_real) VALUES ('
                      +'"'+sgrid.cells[0,i]+'",'
                      +'"'+sgrid.cells[3,i]+'",'
                      +'"'+aux+'",'
                      +'"'+sgrid.cells[7,i]+'",'
                      +'"'+sgrid.cells[6,i]+'")'
                      );
                      Q1.ExecSQL;

                      //Actualizo en Stock_bodega - 26/05/2009
                      {Cuando se realiza un Inventario Parcial, es necesario que se actualice
                       la bodega tb, ya que se esta forzando el stock al real que se esta ingresando}
                      s:='update stock_bodega set cantidad='+sgrid.cells[6,i]
                        +' where id_bodega = '+sgrid.cells[3,i]
                        +' and id_articulo = '+sgrid.cells[0,i];
                      Q1.SQL.Clear;
                      Q1.SQL.Add(s);
                      Q1.ExecSQL;
                end;
            end;

            //--------------- realizar movimiento MovArt  -------
            //Nuevo estilo para obtener el ID_MOV. 23/12/2008
            //By Alex.
            FormatSettings.ShortDateFormat:='YYYY-MM-DD';
            s:='insert into movart (tipo,fecha,descripcion,borigen,bdestino) values ('
                +'8,'
                +'"'+DateToStr(date)+'",'
                +'"NOTA DE AJUSTE (Inventario Parcial)",'
                +'"NOTA AJUSTE",'
                +'"VARIAS")';
            Pquery(Modulobd.qvacia,s,'e','Generando Movimiento en MovArt');

            s:='select last_insert_id() as ultimo';
            Pquery(Modulobd.qvacia,s,'o','Generando Movimiento en MovArt');
            movi:=IntToStr(Modulobd.qvacia.fieldbyname('ultimo').asinteger);
            //------------------------------------------------

            //--------------- detalle movimientos Detmovart.
            for i:=1 to sgrid.rowcount-1 do begin
                If trim(sgrid.cells[0,i])<>'' then begin
                    Movimiento_DetMovArt(movi,i);
                end;
            end;

            s:=' SELECT max(id_guia) as maximo FROM guia';
            PQuery(ModuloBD.qvacia,s,'o','Movimiento Art');

            s:=' SELECT id_proveedor FROM guia WHERE id_guia="'+ModuloBD.qvacia.fieldbyname('maximo').asstring+'"';
            PQuery(ModuloBD.qvacia,s,'o','Movimiento Art');
            id_proveedor:=ModuloBD.qvacia.fieldbyname('id_proveedor').asstring;

            s:=' INSERT INTO nota_credito (NC_FECHA, NC_NDOCTO, NC_ESTADO, NC_TIPO, NC_CLASE, ID_PROVEEDOR, ID_MOV) VALUES ('
                  +' "'+FechaBD(date)+'",'
                  +' "0",'
                  +' "0",'
                  +' "0",'
                  +' "8",'
                  +' "'+id_proveedor+'",'
                  +' "'+movi+'")';
            PQuery(ModuloBD.qvacia,s,'e','Movimiento Art');

            s:='select max(id_notacredito) as maxima FROM nota_credito';
            PQuery(ModuloBD.qvacia,s,'o','Movimiento Art');
            id_notacredito:=ModuloBD.qvacia.fieldbyname('maxima').asstring;

            for i:=1 to sgrid.rowcount-1 do begin
                If trim(sgrid.cells[0,i])<>'' then begin
                    If USAR_ULTPRECIO then begin
                        s:='SELECT ultprecio FROM articulo where id_articulo="'+sgrid.cells[0,i]+'"';
                        PQuery(MODULOBD.Qvacia,s,'o','Movimiento Art Inventario Parcial');
                        PrecioUnit:=MODULOBD.Qvacia.fieldbyname('ultprecio').asstring;
                    end
                    else begin
                          s:='SELECT precio FROM articulo where id_articulo="'+sgrid.cells[0,i]+'"';
                          PQuery(MODULOBD.Qvacia,s,'o','Movimiento Art Inventario Parcial');
                          PrecioUnit:=MODULOBD.Qvacia.fieldbyname('precio').asstring;
                    end;

                    s:=' INSERT INTO detalle_nc (ID_NOTACREDITO, ID_ARTICULO, DNC_PRECIOUNIT, DNC_CANTIDAD, ID_PROVEEDOR) VALUES ('
                          +' "'+Id_Notacredito+'",'
                          +' "'+sgrid.cells[0,i]+'",'
                          +' "'+PrecioUnit+'",'
                          +' "'+sgrid.cells[6,i]+'",'
                          +' "'+id_proveedor+'")';  //antes de dic182004 era siempre 0
                    PQuery(ModuloBD.qvacia,s,'e','Movimiento Art');
                end;
            end;
        end;

        //Ajuste para Log_Cierre
        s:='Update Log_Cierre set hora_fin="'+TimeToStr(time)+'" where id_cierre='+txt_idcierre.Text;
        Pquery(Modulobd.qvacia,s,'e','Actualizando LogCierre x InvParcial');

        //------------------------------------------------------
        MainForm.INVPARCIAL_REALIZADO:=true;
        CierrePeriodo.close;

        // finalizando validación de cierre--------------
        s:=' update conf_sistema set cierre_iniciado=0';
        PQuery(ModuloBD.qvacia,s,'e','Movimiento Art');
        //-----------------------------------------------

        exit;
  end;
  //-----------------------FIN inventario parcial -------------------------------

  //---------------------------------------------------------
  Application.CreateForm(TFrmRptCierre,FrmRptCierre);
  FrmRptCierre.query1.active:=false;

  if not(ExisteCierrePendiente) then begin
      //-------respaldo detmovart ----------------------------------
      StatusBar1.SimpleText:=uppercase('MOVIENDO DETALLE DE MOVIMIENTOS DE MAS DE '+IntToStr(MESES_DETMOVART)+' MESES');
      Application.CreateForm(TfrmDetmovarthist,frmDetmovarthist);
      application.ProcessMessages;
      DecodeDate(incMonth(date,-MESES_DETMOVART), ano, mes, dia); // meses a dejar activos
      dia:=1; //debe estar en 1
      //mes:=1; //solo para probar
      ActualizaIdMov;
      ActualizaIdDetmovart;
      frmDetmovarthist.Fecha.date:=encodedate(ano,mes,dia);
      frmDetmovarthist.btn_modo2.Click;
      frmDetmovarthist.destroy;
      //------------------------------------------------------------

      Evta:=false;
      s:='select max(id_periodo) as periodoActual from periodo';
      PQuery(ModuloBD.qVacia,s,'o','');
      periodo:=ModuloBD.qVacia.FieldByName('periodoactual').asinteger;
      PBarPrincipal.position:=0;
      PBarPrincipal.StepBy(1);
      PBarPrincipal.Max:=Sgrid.Rowcount-2;
      StatusBar1.SimpleText:='Actualizando Stock articulos...';

      //DETALLE MOVIMIENTO - tabla MOVART
      FormatSettings.ShortDateFormat:='YYYY-MM-DD';
      if FnExistenMovimientos > 0 then begin
            NuevoIdMov:=False;
            s:='insert into movart (tipo,fecha,descripcion) values ('
                  +'0,' //Cierre de Periodo
                  +'"'+DateToStr(date)+'",'
                  +'"Cierre Periodo: '+DateToStr(date)+'")';
            Pquery(Modulobd.qVacia,s,'e','Generando Movimiento en MovArt');
      end
      else begin
            NuevoIdMov:=True;

            s:='insert into movart (id_mov,tipo,fecha,descripcion) values ('
                  +IntToStr(FnIdMov)+','
                  +'0,' //Cierre de Periodo
                  +'"'+DateToStr(date)+'",'
                  +'"Cierre Periodo: '+DateToStr(date)+'")';
            Pquery(Modulobd.qVacia,s,'e','Generando Movimiento en MovArt');
      end;

      if NuevoIdMov then
          Id_Mov:=FnIdMov
      else
          begin
               s:='select last_insert_id() as ultimo';
               Pquery(Modulobd.qvacia,s,'o','Generando Movimiento en MovArt');
               Id_Mov:=Modulobd.qVacia.fieldbyname('ultimo').asinteger;
          end;

      if USA_PAUSA_INVENTARIO then begin
          StatusBar1.SimpleText:='Preparando tabla de cierre para pausa de inventario...';
          for i:=1 to Sgrid.Rowcount-2 do begin
             PBarPrincipal.Stepit;
             application.processMessages;

             BOrigen:=StrToInt(sgrid.rows[i].strings[3]); //bodega Rebaje
             id_articulo:=StrToInt(sgrid.rows[i].strings[0]);
             id_centroIngreso:=1; //Centro costo

             //DETALLE MOVIMIENTO DE ARTICULOS
             PActMovArt(borigen,id_centroIngreso,1,id_mov,
                        id_articulo,StrToFloat(sgrid.rows[i].strings[6]),
                        StrToFloat(sgrid.rows[i].strings[6])+SaldoArtAnt(id_articulo,i));

             //Agrego articulos a RptStockPer y obtengo el stock final periodo anterior
             squery:='select sfinal from RptStockPer where id_articulo='+sgrid.rows[i].strings[0]
                       +' and id_periodo='+IntToStr(periodo-1);
             PQuery(ModuloBD.qvacia,squery,'o','veo si existe');
             aux_sinicial:=ModuloBD.qvacia.fieldbyname('sfinal').asString;
             if aux_sinicial='' then
               aux_sinicial:='0';

             squery:='select id_periodo from RptStockPer where id_articulo='+sgrid.rows[i].strings[0]
                            +' and id_periodo='+IntToStr(periodo);
             PQuery(ModuloBD.qvacia,squery,'o','veo si existe');
             if  ModuloBD.qvacia.Eof then begin
                   squery:='insert into RptStockPer (id_articulo,sinicial,id_periodo) values ('
                             +sgrid.rows[i].strings[0]+','
                             +aux_sinicial+','
                             +IntToStr(periodo)+')';
                   PQuery(ModuloBD.qvacia,squery,'e','Cierre Periodo:Reporte temporal RptStockPer');
             end;
          end;
          //se termina el periodo
          s:='update periodo set '
               +' ftermino="'+fechabd(Date)+'",'
               +' id_periodo='+IntToStr(periodo) +','
               +' id_mov='+ IntToStr(id_mov) +','
               +' estado="P"'
               +' where id_periodo=' +IntToStr(periodo);
          PQuery(ModuloBD.qVacia,s,'e','');

      end
      else begin
             for i:=1 to Sgrid.Rowcount-2 do begin
                  PBarPrincipal.Stepit;
                  application.processMessages;
                  //ACTUALIZO STOCK BODEGA
                  StatusBar1.SimpleText:='Actualizando Stock articulos...'+sgrid.rows[i].strings[0];
                  squery:='select costounit from detmovart where id_articulo = '+sgrid.rows[i].strings[0]+' order by id_detmovart desc limit 1';
                  PQuery(ModuloBD.qvacia,squery,'o','Cierre Periodo:Actualiza Stock Bodega');
                  if not(ModuloBD.qVacia.eof) then
                      artcostoini:=ModuloBD.qvacia.fieldbyname('costounit').asstring
                  else begin
                        squery:='select precio from articulo where id_articulo = '+sgrid.rows[i].strings[0];
                        PQuery(ModuloBD.qvacia,squery,'o','Cierre Periodo:Actualiza Stock Bodega');
                        if not(ModuloBD.qvacia.eof) then
                            artcostoini:=ModuloBD.qvacia.fieldbyname('precio').asstring
                        else
                            artcostoini:='0';
                  end;
                  squery:='update Stock_Bodega set '
                             +' cantidad='+ sgrid.rows[i].strings[6]+','
                             +' stockini='+ sgrid.rows[i].strings[6]+''
                             +' where id_articulo=' +sgrid.rows[i].strings[0]
                             +' and id_bodega='+ sgrid.rows[i].strings[3];
                  PQuery(ModuloBD.qvacia,squery,'e','Cierre Periodo:Actualiza Stock Bodega');

                  //--- sumar total stock y ponerlo en articulo.sinicial
                  squery:=' select sum(cantidad) as suma from Stock_Bodega '
                             +' where id_articulo=' +sgrid.rows[i].strings[0];
                  PQuery(ModuloBD.qvacia,squery,'o','Cierre Periodo:Actualiza Stock Bodega');
                  total_cantidad:=ModuloBD.qvacia.fieldbyname('suma').asstring;
                  squery:=' update articulo set sinicial="'+total_cantidad+'" '
                             +' where id_articulo=' +sgrid.rows[i].strings[0];
                  PQuery(ModuloBD.qvacia,squery,'e','Cierre Periodo:Actualiza Stock Bodega');
                  //----

                  squery:='update articulo set '
                              +' precio='+ artcostoini
                              +' where id_articulo=' +sgrid.rows[i].strings[0];
                  PQuery(ModuloBD.qvacia,squery,'e','Cierre Periodo:Actualiza Articulo, ppp ini');

                  BOrigen:=StrToInt(sgrid.rows[i].strings[3]); //bodega Rebaje
                  id_articulo:=StrToInt(sgrid.rows[i].strings[0]);
                  id_centroIngreso:=1; //Centro costo

                  //DETALLE MOVIMIENTO DE ARTICULOS
                  PActMovArt(borigen,id_centroIngreso,1,id_mov,
                             id_articulo,StrToFloat(sgrid.rows[i].strings[6]),
                             StrToFloat(sgrid.rows[i].strings[6])+SaldoArtAnt(id_articulo,i));

                  //Agrego articulos a RptStockPer y obtengo el stock final periodo anterior
                  squery:='select sfinal from RptStockPer'
                            +' where id_articulo='+sgrid.rows[i].strings[0]
                            +' and id_periodo='+IntToStr(periodo-1);
                  PQuery(ModuloBD.qvacia,squery,'o','veo si existe');
                  aux_sinicial:=ModuloBD.qvacia.fieldbyname('sfinal').asString;
                  if aux_sinicial='' then
                    aux_sinicial:='0';

                  squery:='select id_periodo from RptStockPer'
                            +' where id_articulo='+sgrid.rows[i].strings[0]
                            +' and id_periodo='+IntToStr(periodo);
                  PQuery(ModuloBD.qvacia,squery,'o','veo si existe');
                  if  ModuloBD.qvacia.Eof then begin
                        squery:='insert into ArtDetHist (id_articulo,sinicial,sfinal,periodo) values ('
                                    +sgrid.rows[i].strings[0]+','
                                    +aux_sinicial+','
                                    +Format('%12.2f',[STotalArticulo(strtoint(sgrid.rows[i].strings[0]))])+','
                                    +IntToStr(periodo)+')';
                        PQuery(query1,squery,'e','Cierre Periodo:Actualiza Stock Bodega');

                        squery:='insert into RptStockPer (id_articulo,sinicial,sfinal,id_periodo) values ('
                                    +sgrid.rows[i].strings[0]+','
                                    +aux_sinicial+','
                                    +Format('%12.2f',[(STotalArticulo(strtoint(sgrid.rows[i].strings[0])))])+','
                                    +IntToStr(periodo)+')';
                        PQuery(ModuloBD.qvacia,squery,'e','Cierre Periodo:Reporte temporal RptStockPer');
                  end;
             end;
             squery:='update Stock_Bodega set stockini = cantidad';
             PQuery(ModuloBD.qvacia,squery,'e','Cierre Periodo:Actualiza Stock Bodega');

             //se termina el periodo
             s:='update periodo set '
                   +' ftermino="'+fechabd(Date)+'",'
                   +' id_periodo='+IntToStr(periodo) +','
                   +' id_mov='+ IntToStr(id_mov) +','
                   +' estado="P"'
                   +' where id_periodo=' +IntToStr(periodo);
             PQuery(ModuloBD.qVacia,s,'e','');

             //se abre el nuevo periodo
             s:='insert into periodo (id_periodo,finicio) '
                   +' values ('
                   + IntToStr(periodo+1)+',"'
                   +fechabd(Date)+'")';
             PQuery(ModuloBD.qVacia,s,'e','');

      end;

      PBarPrincipal.Position:=0;
      //VENTA HISTORICA agregado el 2006-02-01  ------
      squery:='select finicio, ftermino from periodo where id_periodo="'+IntToStr(periodo)+'"';
      PQuery(ModuloBD.qVacia2,squery,'o','Cierre Periodo:Recopilando Venta Historica');
      If not(ModuloBD.qVacia2.eof) then begin
          FechaIni:=ModuloBD.qVacia2.fieldbyname('finicio').asdatetime;
          fechaFin:=ModuloBD.qVacia2.fieldbyname('ftermino').asdatetime;
      end;
      StatusBar1.SimpleText:='Recopilando Ventas de productos...';
      squery:='select id_articulo,sum(cant) as cant from detmovart d, movart m where m.id_mov=d.id_mov'
                +' and m.tipo=10 and m.fecha>="'+FechaBD(FechaIni) +'" and fecha<="'+FechaBD(fechaFin)+'"'
                +' group by id_articulo';
      PQuery(ModuloBD.qVacia2,squery,'o','Cierre Periodo:Recopilando Venta Historica');
      while (not ModuloBD.qVacia2.eof) and (ModuloBD.qVacia2.fieldbyname('id_articulo').asstring<>'') do begin
           PBarPrincipal.Stepit;
           cant_rec:=ModuloBD.qVacia2.fieldbyname('cant').asFloat;
           squery:='select * from rptstockper where id_articulo='
                      +ModuloBD.qVacia2.fieldbyname('id_articulo').asString
                      +' and id_periodo='+IntToStr(periodo);
           PQuery(query,squery,'o','Cierre Periodo:Agregando Consumos Directos');
           if not(query.eof) then begin
               squery:='update RptStockPer set SVentas='+ n2bd(cant_rec)
                          +' where id_articulo='+ModuloBD.qVacia2.fieldbyname('id_articulo').asString
                          +' and id_periodo='+IntToStr(periodo);
           end
           else begin
                  squery:='insert into RptStockPer (id_articulo,SVentas,id_periodo) values ('
                            + ModuloBD.qVacia2.fieldbyname('id_articulo').asstring+',"'
                            +n2bd(cant_rec)+'",'
                            +IntToStr(periodo)+')';
           end;
           PQuery(query,squery,'e','Cierre Periodo:Agregando Consumos Directos');
           ModuloBD.qVacia2.next;
      end;
      //---------------- SCOMPRAS --------------
      squery:='update rptstockper set scompras = 0 where id_periodo='+IntToStr(periodo);
      PQuery(qrep,squery,'e','Cierre Periodo:Compras...');

      //FACTURAS ---- agregado despues de oh salad 2007-04-02
      if (periodo-1) = 0 then
        squery:='select id_mov from movart where tipo=0 order by id_mov desc'
      else
         squery:='select id_mov from periodo where id_periodo = '+IntToStr(periodo - 1);

      PQuery(ModuloBD.qvacia,squery,'o','Cierre Periodo:Facturas sin guia');
      If not(ModuloBD.qvacia.eof) then begin
          ModuloBD.qvacia.next; // periodo anterior
          id_mov_periodo:=ModuloBD.qvacia.fieldbyname('id_mov').asstring
      end
      else
          id_mov_periodo:='1';

      squery:='select d.id_articulo, a.precio, sum(d.cant) as cantidad, a.id_artpadre '
                +' from movart m, detmovart d, articulo a '
                +' where m.id_mov >= '+id_mov_periodo+' and '
                +' m.id_mov=d.id_mov and '
                +' (m.tipo=9 or m.tipo=1) and '
                +' d.id_articulo=a.id_articulo '
                +' and d.borigen not like "[E]%" '
                +' group by d.id_articulo, a.precio';
      PQuery(ModuloBD.qvacia,squery,'o','Cierre Periodo:Facturas sin guia');
      while not(ModuloBD.qvacia.eof) do begin
           Id_ArtHijo:=ModuloBD.qvacia.fieldbyname('id_articulo').asstring;
           Id_ArtPadre:=ModuloBD.qvacia.fieldbyname('id_artpadre').asstring;
           ComprasArt:=ModuloBD.qvacia.fieldbyname('cantidad').asstring;
           CostoArt:=ModuloBD.qvacia.fieldbyname('precio').asstring;

           if Trim(Id_ArtPadre) = '' then begin
               squery:='update rptstockper set '
                          +' scompras = "'+ComprasArt+'", '
                          +' costo = "'+CostoArt+'" '
                          +' where id_articulo="'+Id_ArtHijo+'" and '
                          +' id_periodo="'+IntToStr(periodo)+'"';
               PQuery(qrep,squery,'e','Cierre Periodo:Compras...Facturas sin guia');
           end
           else begin
                  squery:='update rptstockper set '
                            +' scompras = scompras + "'+ComprasArt+'", '
                            +' costo = "'+CostoArt+'" '
                            +' where id_articulo="'+Id_ArtPadre+'" and '
                            +' id_periodo="'+IntToStr(periodo)+'"';
                  PQuery(qrep,squery,'e','Cierre Periodo:Compras...Facturas sin guia');

                  squery:='update rptstockper set '
                             +' scompras = "0", '
                             +' costo = "'+CostoArt+'" '
                             +' where id_articulo="'+Id_ArtHijo+'" and '
                             +' id_periodo="'+IntToStr(periodo)+'"';
                  PQuery(qrep,squery,'e','Cierre Periodo:Compras...Facturas sin guia');
           end;

           ModuloBD.qvacia.next;
      end;

      //COMPRAS GUIAS -------------------------------------------------
      squery:='select d.id_articulo, a.precio, sum(d.cant) as cantidad, a.id_artpadre '
                 +' from movart m, detmovart d, articulo a '
                 +' where m.id_mov >= '+id_mov_periodo+' and '
                 +' m.id_mov=d.id_mov and '
                 +' (m.tipo=4 or m.tipo=41) and '
                 +' d.id_articulo=a.id_articulo '
                 +' and d.borigen not like "[E]%" '
                 +' group by d.id_articulo, a.precio';
      PQuery(ModuloBD.qvacia,squery,'o','Cierre Periodo:Facturas sin guia');
      while not(ModuloBD.qvacia.eof) do begin
           Id_ArtHijo:=ModuloBD.qvacia.fieldbyname('id_articulo').asstring;
           Id_ArtPadre:=ModuloBD.qvacia.fieldbyname('id_artpadre').asstring;
           ComprasArt:=ModuloBD.qvacia.fieldbyname('cantidad').asstring;
           CostoArt:=ModuloBD.qvacia.fieldbyname('precio').asstring;

           if Trim(Id_ArtPadre) = '' then begin
               squery:='update rptstockper set '
                         +' scompras = scompras + "'+ComprasArt+'", '
                         +' costo = "'+CostoArt+'" '
                         +' where id_articulo="'+Id_ArtHijo+'" and '
                         +' id_periodo="'+IntToStr(periodo)+'"';
               PQuery(qrep,squery,'e','Cierre Periodo:Compras...Facturas sin guia');
           end
           else begin
                  squery:='update rptstockper set '
                            +' scompras = scompras + "'+ComprasArt+'", '
                            +' costo = "'+CostoArt+'" '
                            +' where id_articulo="'+Id_ArtPadre+'" and '
                            +' id_periodo="'+IntToStr(periodo)+'"';
                  PQuery(qrep,squery,'e','Cierre Periodo:Compras...Facturas sin guia');

                  squery:='update rptstockper set '
                            +' scompras = "0", '
                            +' costo = "'+CostoArt+'" '
                            +' where id_articulo="'+Id_ArtHijo+'" and '
                            +' id_periodo="'+IntToStr(periodo)+'"';
                  PQuery(qrep,squery,'e','Cierre Periodo:Compras...Facturas sin guia');
           end;

           ModuloBD.qvacia.next;
      end;

      //------- notas de credito ----------------------------------------------
      squery:='select id_articulo from rptstockper '
                  +' where id_periodo='+IntToStr(periodo);
      PQuery(ModuloBD.qvacia,squery,'o','Cierre Periodo:Facturas sin guia');
      while not(ModuloBD.qvacia.eof) do begin
           squery:='select  b.id_articulo, sum(b.dnc_cantidad) as suma, c.invxcompra '
                     +' from nota_credito a, detalle_nc b, conversion_unid c '
                     +' where a.nc_clase=5 '
                     +' and a.id_notacredito=b.id_notacredito '
                     +' and b.id_articulo=c.id_articulo '
                     +' and b.id_articulo='+ModuloBD.qvacia.fieldbyname('id_articulo').asstring
                     +' group by b.id_articulo';
           PQuery(ModuloBD.qvacia2,squery,'o','Cierre Periodo:Facturas sin guia');

           if not ModuloBD.qvacia2.eof then begin
             if trim(ModuloBD.qvacia2.fieldbyname('suma').asstring)<>'' then begin
                 ARestar:=ModuloBD.qvacia2.fieldbyname('suma').AsFloat * ModuloBD.qVacia2.fieldByName('invxcompra').AsFloat;
                 squery:='update RptStockPer set scompras= (scompras - '+FloatToStr(ARestar)+')'
                            +' where id_articulo='+ ModuloBD.qvacia.fieldbyname('id_articulo').asstring
                            +' and id_periodo='+IntToStr(periodo);
                 PQuery(ModuloBD.qvacia3,squery,'e','Cierre Periodo:Facturas sin guia');
             end;
           end;

           ModuloBD.qvacia.next;
      end;

      //******** CONSUMOS DIRECTOS **********************//
      s:='select  id_articulo,sum(cantidad) as consumos '
           +' from detalle_consumo_directo group by id_articulo';
      PQuery(ModuloBD.qvacia,s,'o','Cierre Periodo:obteniendo la suma de los consumos del periodo');
      while not ModuloBD.qvacia.Eof do begin
           id_articulo:=ModuloBD.qVacia.fieldbyname('id_articulo').asinteger;
           consumos_directos:=ModuloBD.qVacia.fieldbyname('consumos').asfloat;
           s:='update rptstockper set consumo_directo = '+Format('%12.2f', [consumos_directos])
                +' where id_articulo = '+IntToStr(id_articulo)+' and id_periodo = '+IntToStr(periodo);
           PQuery(ModuloBD.qVacia3,s,'e','Cierre Periodo: updateando los consumos del periodo');
           ModuloBD.qVacia.Next;
      end;
      {
        Aqui mover el proceso de generar la tabla RptProdper 17/07/09
        proceso para rptprodper - by Alex 12/12/2007 - REPORTE DE PRODUCCION
        este módulo aun no se libera. asi que se comentará hasta nuevo aviso
      }
      if USA_RPT_PRODUCCION then begin
          {
             Sacamos los articulos que se elaboraron en el periodo y/o los
             elaborados que se ocuparon para producir otros elaborados
          }
          s:='select DP.id_articulo,sum(DP.cantidad) as total_produccion,DP.movimiento,'
               +'A.nombre,CU.id_unid_inventario, U.abrev '
               +'from detalle_produccion DP,articulo A, conversion_unid CU, unidad U '
               +'where DP.id_articulo=A.id_articulo and '
               +'DP.id_articulo=CU.id_articulo and '
               +'CU.id_unid_inventario=U.id_unidad and '
               +'A.id_receta is not null group by DP.id_articulo, DP.movimiento';
          PQuery(ModuloBD.qvacia,s,'o','buscando las producciones del periodo');
          while not ModuloBD.qvacia.Eof do begin
               id_articulo_prod:=ModuloBD.qvacia.fieldbyname('id_articulo').asstring;
               nombre_articulo:=ModuloBD.qvacia.fieldbyname('nombre').asstring;
               abrev_prod:=ModuloBD.qvacia.fieldbyname('abrev').asstring;
               inv_inicial_prod:=FloatToStr(FnBuscaSInicialArtProducido(StrToInt(id_articulo_prod),periodo));
               uso_ideal_recetas:=FloatToStr(FnBuscaUsoRecetaArtProducido(StrToInt(id_articulo_prod),periodo));
               consumos:=FloatToStr(FnBuscaConsumosArtProducido(StrToInt(id_articulo_prod),periodo));
               Movimiento:=ModuloBD.qvacia.fieldbyname('movimiento').asinteger;

               if Movimiento > 0 then begin //Uso_ideal_recetas
                  if ModuloBD.qvacia.fieldbyname('total_produccion').asstring = '' then
                     total_prod:='0'
                  else
                     total_prod:=ModuloBD.qvacia.fieldbyname('total_produccion').asstring;

                  total_uso_ideal:='0';
               end
               else begin //Uso_ideal_produccion
                     if ModuloBD.qvacia.fieldbyname('total_produccion').asstring = '' then
                        total_uso_ideal:='0'
                     else
                        total_uso_ideal:=ModuloBD.qvacia.fieldbyname('total_produccion').asstring;

                     total_prod:='0';
               end;

               s:='select id_articulo from rptprodper where id_articulo = '+id_articulo_prod
                     +' and id_periodo = '+IntToStr(periodo);
               PQuery(ModuloBD.qvacia3,s,'o','Buscando articulo elaborado en RptProdPer');
               if ModuloBD.qvacia3.Eof then
                   s:='INSERT INTO rptprodper (ID_ARTICULO,NOMBRE_ARTICULO,ABREV,INV_INICIAL,PRODUCCION,'
                        +'USO_IDEAL_RECETA,USO_IDEAL_PRODUCCION,ID_PERIODO,CONSUMOS) VALUES ('
                        +id_articulo_prod+',"'
                        +nombre_articulo+'","'
                        +abrev_prod+'",'
                        +inv_inicial_prod+','
                        +total_prod+','
                        +uso_ideal_recetas+','
                        +total_uso_ideal+','
                        +InttoStr(periodo)+','
                        +consumos+')'
               else
                   if Movimiento > 0 then
                      s:='update rptprodper set produccion='+total_prod
                           +' where id_articulo = '+id_articulo_prod
                           +' and id_periodo = '+IntToStr(periodo)
                   else
                      s:='update rptprodper set uso_ideal_produccion='+total_uso_ideal
                           +' where id_articulo = '+id_articulo_prod
                           +' and id_periodo = '+IntToStr(periodo);

               PQuery(ModuloBD.qvacia3,s,'e','insertando registros en rptprodper');

               ModuloBD.qvacia.Next;
          end;
      end;

      //Fin tabla RPTPRODPER - Reporte de produccion
      ActualizaCorrelativos;

      //Genero Archivo excel para MONTANA: parametro 77
      s:='select valor from parametro where codigo=77';
      PQuery(ModuloBD.qVacia,s,'o','');
      if ModuloBD.qVacia.FieldByName('valor').AsInteger = 1 then
        GeneraArchivoMontanaCompras;

      //--------------- TRASPASO A HISTORICOS (facturas)-----------------------
      s:='select * from factura order by id_factura';
      PQuery(QSource,s,'o','');
      PBarPrincipal.Position:=0;
      PBarPrincipal.max:=Qsource.RecordCount;
      StatusBar1.SimpleText:='Traspasando Facturas a Registros Historicos (Datos)...';
      while not(Qsource.EOF) do begin
              PBarPrincipal.StepIt;
              Pagado:=QSource.fieldbyname('Pagado').asInteger;
              squery:='Insert into FActuraHist  '
                         +' (id_factura,nfactura,id_proveedor,fecha,Fecha_Sistema,Observacion, '
                         +' ObservacionUsuario,Total,id_periodo,pagado,imp1,imp2, desc_porcent, '
                         +' desc_monto,recargo_porcent,recargo_monto,fecha_vencimiento, '
                         +' id_clasificacioncompra,id_orden,id_facturacentralizador,estadocentralizador)'
                         +' values ('
                         +'"'+ QSource.fieldbyname('id_factura').asString+'",'
                         +'"'+ QSource.fieldbyname('nfactura').asString+'",'
                         +'"'+ QSource.fieldbyname('id_proveedor').asString+'",'
                         +'"'+ FechaBD(QSource.fieldbyname('Fecha').asDateTime)+'",'
                         +'"'+ FechaBD(QSource.fieldbyname('Fecha_Sistema').asDateTime)+'",'
                         +'"'+ QSource.fieldbyname('Observacion').asString+'",'
                         +'"'+ QSource.fieldbyname('ObservacionUsuario').asString+'",'
                         +'"'+ QSource.fieldbyname('Total').asString+'",'
                         +'"'+ IntToStr(periodo)+'",'
                         +''+ IntToStr(Pagado)+','
                         +'"'+ QSource.fieldbyname('imp1').asString+'",'
                         +'"'+ QSource.fieldbyname('imp2').asString+'",'
                         +  StrOkOrNull(QSource.fieldbyname('DESC_PORCENT').asString) +','
                         +  StrOkOrNull(QSource.fieldbyname('DESC_MONTO').asString) +','
                         +  StrOkOrNull(QSource.fieldbyname('RECARGO_PORCENT').asString)+','
                         +  StrOkOrNull(QSource.fieldbyname('RECARGO_MONTO').asString)+','
                         +'"'+ FechaBD(QSource.fieldbyname('fecha_vencimiento').asDateTime)+'",'
                         +  StrOkOrNull(QSource.fieldbyname('id_clasificacioncompra').asString)+','
                         +  StrOkOrNull(QSource.fieldbyname('id_orden').asString)+','
                         +  StrOkOrNull(QSource.fieldbyname('id_facturacentralizador').asString)+','
                         +  StrOkOrNull(QSource.fieldbyname('estadocentralizador').asString)+')';
              PQuery(Qtarget,squery,'e','Cierre Periodo:Traspasando Facturas...');

              QSource.next;
      end;

      //////////////////////////// Lleno detalle_facturahist/////////////////////////
      s:='select * from detalle_factura order by id_factura';
      PQuery(QSource,s,'o','');
      PBarPrincipal.Position:=0;
      PBarPrincipal.max:=Qsource.RecordCount;
      StatusBar1.SimpleText:='Traspasando Facturas a Registros Historicos (Detalles)...';
      while not(Qsource.EOF) do begin
             PBarPrincipal.StepIt;
             QTarget.Sql.Clear;
             squery:='Insert into detalle_FacturaHist  '
                         +' (id_factura,id_articulo,cantidad,precio,imp1,imp2,desc_monto,recargo_monto)'
                         +' values ('
                         + '"'+ QSource.fieldbyname('id_factura').asString +'",'
                         + '"'+ QSource.fieldbyname('id_Articulo').asString +'",'
                         + '"'+ QSource.fieldbyname('cantidad').asString + '",'
                         + '"'+ QSource.fieldbyname('precio').asString + '",'
                         + '"'+ QSource.fieldbyname('Imp1').asString   + '",'
                         + '"'+ QSource.fieldbyname('imp2').asString   + '",'
                         +  StrOkOrNull(QSource.fieldbyname('DESC_MONTO').asString) +','
                         +  StrOkOrNull(QSource.fieldbyname('RECARGO_MONTO').asString) +')';
             PQuery(Qtarget,squery,'e','Cierre Periodo:Traspasando Detalle Facturas...');

             QSource.next;
      end;

      ////////////////////////////////Llena guiahist/////////////////////////////////
      s:='select * from guia where id_factura is not null';
      PQuery(QSource,s,'o','');
      PBarPrincipal.Position:=0;
      PBarPrincipal.max:=Qsource.RecordCount;
      StatusBar1.SimpleText:='Traspasando Guias de Despacho a Registros Historicos...';
      while not(Qsource.EOF) do begin
              PBarPrincipal.StepIt;
              QTarget.Sql.Clear;
              squery:='Insert into guiaHist  '
                       +' (id_guia,nguia,id_orden,fecha,estado,id_factura,id_proveedor,estado2,'
                       +' fecha_sistema,id_periodo,desc_porcent, desc_monto, recargo_porcent,'
                       +' recargo_monto, id_guiacentralizador,estadocentralizador)'
                       +' values ('
                       +'"'+ QSource.fieldbyname('id_guia').asString+'",'
                       +'"'+ QSource.fieldbyname('nguia').asString+'",'
                       + StrOkOrNull(QSource.fieldbyname('id_orden').asString)+','
                       +'"'+ FechaBD(QSource.fieldbyname('fecha').asDateTime)+'",'
                       +'"'+ QSource.fieldbyname('estado').asString+'",'
                       +'"'+ QSource.fieldbyname('id_factura').asString+'",'
                       +'"'+ QSource.fieldbyname('id_proveedor').asString+'",'
                       +'"'+ QSource.fieldbyname('estado2').asString+'",'
                       +'"'+ FechaBD(QSource.fieldbyname('fecha_sistema').asdatetime)+'",'
                       +'"'+ IntToStr(periodo) + '",'
                       +  StrOkOrNull(QSource.fieldbyname('DESC_PORCENT').asString) +','
                       +  StrOkOrNull(QSource.fieldbyname('DESC_MONTO').asString) +','
                       +  StrOkOrNull(QSource.fieldbyname('RECARGO_PORCENT').asString) +','
                       +  StrOkOrNull(QSource.fieldbyname('RECARGO_MONTO').asString) +','
                       +  StrOkOrNull(QSource.fieldbyname('id_guiacentralizador').asString) +','
                       +  StrOkOrNull(QSource.fieldbyname('estadocentralizador').asString) +')';
              if QSource.fieldbyname('id_factura').AsInteger >= 0 then begin
                  PQuery(Qtarget,squery,'e','Cierre Periodo:Traspasando Guia de Despacho...');

                  // detalle de la guia
                  PQuery(ModuloBd.qVacia,'SELECT * FROM detalle_guia WHERE id_guia="'+QSource.fieldbyname('id_guia').asString+'"','o','Traspasando detalle guias');
                  While not(ModuloBd.qVacia.Eof) do begin
                      s:= ' INSERT INTO detalle_guiahist (ID_GUIA,ID_ARTICULO,CANTIDAD,PRECIO,CANTIDAD2,PRECIO2,DESC_MONTO,RECARGO_MONTO) VALUES ('
                             +'"'+ ModuloBd.qVacia.fieldbyname('id_guia').asString+'",'
                             +'"'+ ModuloBd.qVacia.fieldbyname('id_articulo').asString+'",'
                             +'"'+ ModuloBd.qVacia.fieldbyname('cantidad').asString+'",'
                             +'"'+ ModuloBd.qVacia.fieldbyname('precio').asString+'",'
                             +'"'+ ModuloBd.qVacia.fieldbyname('cantidad2').asString+'",'
                             +'"'+ ModuloBd.qVacia.fieldbyname('precio2').asString+'",'
                             + StrOkOrNull(ModuloBd.qVacia.fieldbyname('DESC_MONTO').asString)+','
                             + StrOkOrNull(ModuloBd.qVacia.fieldbyname('RECARGO_MONTO').asString)+')';
                      PQuery(ModuloBd.qVacia2,s,'e','Traspasando detalle guias');

                      ModuloBd.qVacia.Next;
                  end;
              end;

              QSource.next;
      end;

      //--------------- TRASPADO A HISTORICOS (NOTAS DE CREDITO)----------------------------------
      s:='select * from nota_credito';
      PQuery(QSource,s,'o','');
      PBarPrincipal.Position:=0;
      PBarPrincipal.max:=Qsource.RecordCount;
      StatusBar1.SimpleText:='Traspasando Notas de Credito a Registros Historicos (Datos)...';
      while not(Qsource.EOF) do begin
              PBarPrincipal.StepIt;
              squery:='Insert into nota_credito_hist  '
                         +'(ID_NOTACREDITO,NC_FECHA,NC_NDOCTO,NC_ESTADO,NC_TIPO,'
                         +'NC_CLASE,ID_PROVEEDOR,ID_MOV,id_periodo)'
                         +'values ('
                         +'"'+ QSource.fieldbyname('id_notacredito').asString+'",'
                         +'"'+ FechaBD(QSource.fieldbyname('nc_fecha').asDateTime)+'",'
                         +'"'+ QSource.fieldbyname('nc_ndocto').asString+'",'
                         +'"'+ QSource.fieldbyname('nc_estado').asstring+'",'
                         +'"'+ QSource.fieldbyname('nc_tipo').asString+'",'
                         +'"'+ QSource.fieldbyname('nc_clase').asString+'",'
                         +'"'+ QSource.fieldbyname('id_proveedor').asString+'",'
                         +'"'+ QSource.fieldbyname('id_mov').asString+'",'
                         +'"'+ IntToStr(periodo)+'")';
              PQuery(Qtarget,squery,'e','Cierre Periodo:Traspasando Facturas...');

              QSource.next;
      end;

      ///////////////////////////// Lleno detalle_nota_creditohist/////////////////////////
      s:='select * from detalle_nc';
      PQuery(QSource,s,'o','');
      PBarPrincipal.Position:=0;
      PBarPrincipal.max:=Qsource.RecordCount;
      StatusBar1.SimpleText:='Traspasando detalle notas credito a Registros Historicos (Detalles)...';
      while not(Qsource.EOF) do begin
             PBarPrincipal.StepIt;
             squery:='Insert into detalle_nc_hist  '
                         +'(ID_NOTACREDITO,id_articulo,DNC_PRECIOUNIT,DNC_CANTIDAD,ID_PROVEEDOR)'
                         +' values ('
                         + StrOkOrNull(QSource.fieldbyname('id_notacredito').asString) +','
                         + StrOkOrNull(QSource.fieldbyname('id_Articulo').asString) +','
                         + StrOkOrNull(QSource.fieldbyname('dnc_preciounit').asString) + ','
                         + StrOkOrNull(QSource.fieldbyname('dnc_cantidad').asString) + ','
                         + StrOkOrNull(QSource.fieldbyname('id_proveedor').asString)   + ')';
             PQuery(Qtarget,squery,'e','Cierre Periodo:Traspasando Detalle Facturas...');

             QSource.next;
      end;

      //////////////////////Datos de mod_guia a detalle_ordenhist////////////////////
      s:='select * from guia g, modguia m where m.id_guia=g.id_guia and g.id_factura<>-1';
      PQuery(QSource,s,'o','');
      PBarPrincipal.Position:=0;
      PBarPrincipal.max:=Qsource.RecordCount;
      StatusBar1.SimpleText:='Traspasando Ordenes de Compra a Registros Historicos (Detalles)...';
      while not(Qsource.EOF) do begin
             PBarPrincipal.StepIt;
             QTarget.Sql.Clear;
             squery:='update detalle_orden set '
                       + 'cantidad=' + Qsource.fieldbyname('cfinal').AsString + ','
                       + 'precio=' + Qsource.fieldbyname('pfinal').AsString
                       + ' where id_orden = ' + Qsource.fieldbyname('id_orden').AsString
                       + ' and id_articulo =' + Qsource.fieldbyname('id_articulo').AsString ;
             PQuery(Qtarget,squery,'e','Cierre Periodo:Traspasando Ordenes de Compra...');

             Qsource.Next;
      end;

      ///////////////////////////// Lleno detalle_ordenhist/////////////////////////
      s:='select * from detalle_orden d, orden o,guia g where d.id_orden = o.id_orden and g.id_orden=o.id_orden and g.id_factura<>-1 and d.id_orden=g.id_orden';
      PQuery(QSource,s,'o','');
      PBarPrincipal.Position:=0;
      PBarPrincipal.max:=Qsource.RecordCount;
      StatusBar1.SimpleText:='Traspasando Modificaciones Ordenes de Compra a Registros Historicos (Detalles)...';
      while not(Qsource.EOF) do begin
              squery:='Insert into detalle_ordenHist  '
                         +' (id_orden,id_articulo,cantidad,precio,periodo)'
                         +' values ('
                         + QSource.fieldbyname('id_orden').asString +','
                         + QSource.fieldbyname('id_Articulo').asString +','
                         + QSource.fieldbyname('cantidad').asString + ','
                         + QSource.fieldbyname('precio').asString + ','
                         + IntToStr(periodo) + ')';
              if Qsource.FieldByName('guia').AsString ='S' then begin
                    PQuery(Qtarget,squery,'e','Cierre Periodo:Traspasando Modificaciones Ordenes de Compra...');
              end;

              QSource.next;
      end;

      ////////////////////////////////Llena Ordenhist/////////////////////////////////
      s:='select * from orden o,guia g where g.id_orden=o.id_orden and g.id_factura<>-1';
      PQuery(QSource,s,'o','');
      PBarPrincipal.Position:=0;
      PBarPrincipal.max:=Qsource.RecordCount;
      StatusBar1.SimpleText:='Traspasando Ordenes de Compra a Registros Historicos (Datos)...';
      while not(Qsource.EOF) do begin
          PBarPrincipal.StepIt;
          squery:='Insert into ordenHist  '
                         +' (id_orden,norden,id_proveedor,fecha_creacion,fecha_modificacion,estado,total_orden,guia,Observacion,id_periodo)'
                         +' values ('
                         + QSource.fieldbyname('id_orden').asString+','
                         + QSource.fieldbyname('norden').asString+','
                         + QSource.fieldbyname('id_proveedor').asString+','
                         +'"'+ FechaBD(QSource.fieldbyname('fecha_creacion').asDateTime)+'",'
                         +'"'+ FechaBD(QSource.fieldbyname('fecha_creacion').asDateTime)+'",'
                         +'"'+ QSource.fieldbyname('estado').asString+'",'
                         + QSource.fieldbyname('total_orden').asString+','
                         +'"'+ QSource.fieldbyname('guia').asString+'",'
                         +'"'+ QSource.fieldbyname('Observacion').asString+'",'
                         + IntToStr(periodo) + ')';
          if QSource.fieldbyname('guia').asString = 'S' then
              PQuery(Qtarget,squery,'e','Cierre Periodo:Traspasando Ordenes de Compra...');


          QSource.next;
      end;

      //Transferencias...
      s:='select * from Transferencia';
      PQuery(QSource,s,'o','');
      PBarPrincipal.Position:=0;
      PBarPrincipal.max:=Qsource.RecordCount;
      StatusBar1.SimpleText:='Traspasando Transferencias a Registros Historicos (Datos)...';
      while not(Qsource.EOF) do begin
          PBarPrincipal.StepIt;
          squery:='Insert into TransferenciaHist  '
                         +' (id_Transferencia,fecha,descripcion,id_borigen,'
                         +' id_bdestino,id_mov,externa_estado,ndocto,id_merma,comentario)'
                         +' values ('
                         + QSource.fieldbyname('id_Transferencia').asString+','
                         +'"'+FechaBD(QSource.fieldbyname('fecha').asDateTime)+'",'
                         +'"'+QSource.fieldbyname('descripcion').asString+'",'
                         + QSource.fieldbyname('id_borigen').asString+','
                         + QSource.fieldbyname('id_bdestino').asString+','
                         + QSource.fieldbyname('id_mov').asString+','
                         + QSource.fieldbyname('externa_estado').asString+','
                         +'"'+QSource.fieldbyname('ndocto').asString + '",'
                         + QSource.fieldbyname('id_merma').asString+','
                         +'"'+QSource.fieldbyname('comentario').asString+ '")';
          PQuery(Qtarget,squery,'e','Cierre Periodo:Traspasando Transferencias...');

          Qsource.Next;
      end;

      //detalle transferencias
      s:='select * from Detalle_Transferencia';
      PQuery(QSource,s,'o','');
      PBarPrincipal.Position:=0;
      PBarPrincipal.max:=Qsource.RecordCount;
      StatusBar1.SimpleText:='Traspasando Tranferencias a Registros Historicos (Detalles)...';
      while not(Qsource.EOF) do begin
             PBarPrincipal.StepIt;
             QTarget.Sql.Clear;
             squery:='Insert into Det_TransferHist  '
                       +' (id_Transferencia,id_articulo,cantidad,unid)'
                       +' values ('
                       + QSource.fieldbyname('id_Transferencia').asString+','
                       + QSource.fieldbyname('id_articulo').asString+','
                       +QSource.fieldbyname('cantidad').asString+','
                       +'"'+ QSource.fieldbyname('unid').asString+'")';
             PQuery(Qtarget,squery,'e','Cierre Periodo:Traspasando Transferencias a Historicos...');

             Qsource.Next;
      end;

      //************** Traspaso de Produccion ----> Produccion_Hist
      s:='select * from Produccion';
      PQuery(QSource,s,'o','');
      PBarPrincipal.Position:=0;
      PBarPrincipal.max:=Qsource.RecordCount;
      StatusBar1.SimpleText:='Traspasando Producción Articulos Elaborados a Registros Historicos (Datos)...';
      while not(Qsource.EOF) do begin
             PBarPrincipal.StepIt;
             squery:='Insert into Produccion_Hist  '
                       +' (id_produccion,id_mov,id_bodega,fecha,id_periodo)'
                       +' values ('
                       + StrOkOrNull(QSource.fieldbyname('id_produccion').asString)+','
                       + StrOkOrNull(QSource.fieldbyname('id_mov').asString)+','
                       + StrOkOrNull(QSource.fieldbyname('id_bodega').asString)+','
                       +'"'+ FechaBD(QSource.fieldbyname('fecha').asDateTime)+'",'
                       + IntToStr(periodo) + ')';
             PQuery(Qtarget,squery,'e','Cierre Periodo:Traspasando Producciones...');

             Qsource.Next;
      end;

      //************** Traspaso de Detalle_Produccion ----> Detalle_ProduccionHist
      s:='select * from Detalle_Produccion';
      PQuery(QSource,s,'o','');
      PBarPrincipal.Position:=0;
      PBarPrincipal.max:=Qsource.RecordCount;
      StatusBar1.SimpleText:='Traspasando Detalle Producción Articulos a Registros Historicos (Datos)...';
      while not Qsource.EOF do begin
             PBarPrincipal.StepIt;
             squery:='Insert into Detalle_ProduccionHist  '
                   +' (id_produccion,id_articulo,cantidad,id_receta,movimiento,id_articuloproducido,rendimiento,'
                   +' porcentaje_rendimiento,costo,saldo,stock) values ('
                   + StrOkOrNull(QSource.fieldbyname('id_produccion').asString)+','
                   + StrOkOrNull(QSource.fieldbyname('id_articulo').asString)+','
                   + StrOkOrNull(QSource.fieldbyname('cantidad').asString)+','
                   + StrOkOrNull(QSource.fieldbyname('id_receta').asString)+','
                   + StrOkOrNull(QSource.fieldbyname('movimiento').asString)+','
                   + StrOkOrNull(QSource.fieldbyname('id_articuloproducido').asString)+','
                   + StrOkOrNull(QSource.fieldbyname('rendimiento').asString)+','
                   + StrOkOrNull(QSource.fieldbyname('porcentaje_rendimiento').asString)+','
                   + StrOkOrNull(QSource.fieldbyname('costo').asString)+','
                   + StrOkOrNull(QSource.fieldbyname('saldo').asString)+','
                   + StrOkOrNull(QSource.fieldbyname('stock').asString)+')';
             PQuery(Qtarget,squery,'e','Cierre Periodo:Traspasando Producciones...');

             Qsource.Next;
      end;

      //************** Traspaso de Consumos Directos  ----> Consumo_Directo_Hist
      s:='select * from consumo_directo';
      PQuery(QSource,s,'o','');
      PBarPrincipal.Position:=0;
      PBarPrincipal.max:=Qsource.RecordCount;
      StatusBar1.SimpleText:='Traspasando Consumos Directos a Registros Historicos (Datos)...';
      while not(Qsource.EOF) do begin
             PBarPrincipal.StepIt;
             squery:='Insert into consumo_directo_hist  '
                       +' (id_consumodirecto,id_mov,id_bodega,id_centroingreso,fecha,id_periodo)'
                       +' values ('
                       + StrOkOrNull(QSource.fieldbyname('id_consumodirecto').asString)+','
                       + StrOkOrNull(QSource.fieldbyname('id_mov').asString)+','
                       + StrOkOrNull(QSource.fieldbyname('id_bodega').asString)+','
                       + StrOkOrNull(QSource.fieldbyname('id_centroingreso').asString)+','
                       +'"'+ FechaBD(QSource.fieldbyname('fecha').asDateTime)+'",'
                       + IntToStr(periodo) + ')';
             PQuery(Qtarget,squery,'e','Cierre Periodo:Traspasando Consumos Directos');

             Qsource.Next;
      end;

      //************** Traspaso de Detalle Consumos Directos ----> Detalle_Consumo_Directo_Hist
      s:='select * from detalle_consumo_directo';
      PQuery(QSource,s,'o','');
      PBarPrincipal.Position:=0;
      PBarPrincipal.max:=Qsource.RecordCount;
      StatusBar1.SimpleText:='Traspasando Detalle Consumos Directos a Registros Historicos (Datos)...';
      while not(Qsource.EOF) do begin
             PBarPrincipal.StepIt;
             squery:='Insert into detalle_consumo_directo_hist  '
                       +' (id_consumodirecto,id_articulo,cantidad,total,costo,nombre_unidad)'
                       +' values ('
                       + StrOkOrNull(QSource.fieldbyname('id_consumodirecto').asString)+','
                       + StrOkOrNull(QSource.fieldbyname('id_articulo').asString)+','
                       + StrOkOrNull(QSource.fieldbyname('cantidad').asString)+','
                       + StrOkOrNull(QSource.fieldbyname('total').asString)+','
                       + StrOkOrNull(QSource.fieldbyname('costo').asString)+','
                       + StrOkOrNull(QSource.fieldbyname('nombre_unidad').asString)+')';
             PQuery(Qtarget,squery,'e','Cierre Periodo: Traspasando Detalle Consumos Directos');

             Qsource.Next;
      end;

      //TRANSFERENCIAS EXTERNAS
      squery:='select id_articulo,sum(cantidad) as cant from Detalle_transferencia D, Transferencia T '
                +'where d.id_transferencia=t.id_transferencia and t.externa_estado=1 group by d.id_articulo';
      PQuery(QSource,squery,'o','Cierre Periodo:Transferencia Externas...');
      if (QSource.fieldbyname('Cant').asString<>'') then
        while not Qsource.EOF do begin
                   PBarPrincipal.StepIt;
                   QTarget.Sql.Clear;
                   squery:='update RptStockPer set TransferOut='
                             +QSource.fieldbyname('cant').asString
                             +' where id_articulo='
                             +QSource.fieldbyname('id_articulo').asString
                             +' and id_periodo='+IntToStr(periodo);
                   PQuery(Qtarget,squery,'e','Cierre Periodo:Traspasando Transferencias a Historicos...');

                   Qsource.Next;
        end;

      {
          Traspaso a historicos de NOTAS DE PEDIDO
          25-09-2018
          by A.N.
      }
      //************** Traspaso de nota_pedido ----> nota_pedido_hist

      FormatSettings.ShortDateFormat:='yyyy-mm-dd';
      FormatSettings.DateSeparator:='-';

      PBarPrincipal.Position:=0;
      PBarPrincipal.max:=Qsource.RecordCount;
      StatusBar1.SimpleText:='Traspasando Notas de Pedido a Registros Historicos (Datos)...';
      s:='select id_pedido,bodega_origen,bodega_destino,descripcion,fecha_ingreso,fecha_aceptacion,'
          +'op_ingresa,op_autoriza,id_mov,estado from nota_pedido';
      qsource.sql.clear;
      Qsource.sql.add(s);
      QSource.open;
      while not(Qsource.EOF) do begin
          s:='insert into nota_pedido_hist (id_pedido,bodega_origen,bodega_destino,descripcion,'
                +'fecha_ingreso,fecha_aceptacion,op_ingresa,op_autoriza,id_mov,estado) values ('
                +qSource.FieldByName('id_pedido').AsString+','
                +'"'+qSource.FieldByName('bodega_origen').AsString+'",'
                +'"'+qSource.FieldByName('bodega_destino').AsString+'",'
                +'"'+qSource.FieldByName('descripcion').AsString+'",'
                +'"'+FormatDateTime('yyyy-mm-dd',qSource.FieldByName('fecha_ingreso').AsDateTime)+'",'
                +'"'+FormatDateTime('yyyy-mm-dd',qSource.FieldByName('fecha_aceptacion').AsDateTime)+'",'
                +qSource.FieldByName('op_ingresa').AsString+','
                +qSource.FieldByName('op_autoriza').AsString+','
                +qSource.FieldByName('id_mov').AsString+','
                +qSource.FieldByName('estado').AsString+')';
          PQuery(Qtarget,s,'e','');

          PBarPrincipal.StepIt;
          Qsource.Next;
      end;

      //************** Traspaso de Detalle Notas Pedido ----> nota_pedido_detalle_hist
      PBarPrincipal.Position:=0;
      PBarPrincipal.max:=Qsource.RecordCount;
      StatusBar1.SimpleText:='Traspasando Detalle Notas de Pedido a Registros Historicos (Datos)...';
      s:='select id_nota_pedido, id_pedido, id_articulo, cantidad from nota_pedido_detalle';
      qsource.sql.clear;
      Qsource.sql.add(s);
      QSource.open;
      while not(Qsource.EOF) do begin
          s:='insert into nota_pedido_detalle_hist (id_nota_pedido, id_pedido, id_articulo, cantidad) values ('
               +qSource.FieldByName('id_nota_pedido').AsString+','
               +qSource.FieldByName('id_pedido').AsString+','
               +qSource.FieldByName('id_articulo').AsString+','
               +qSource.FieldByName('cantidad').AsString+')';
          PQuery(Qtarget,s,'e','');

          PBarPrincipal.StepIt;
          Qsource.Next;
      end;

      {.........................LIMPIO LA TABLA NOTA_PEDIDO......................}
      s:='delete from nota_pedido';
      PQuery(QSource,s,'e','');

      {..................LIMPIO LA TABLA NOTA_PEDIDO_DETALLE.....................}
      s:='delete from nota_pedido_detalle';
      PQuery(QSource,s,'e','');

      ////////////////////////////// Borro Detalle_factura////////////////////////////
      s:='delete from detalle_factura';
      PQuery(QSource,s,'e','');

      /////////////////////////////Borro Facturas////////////////////////////////////
      s:='delete  from factura';
      PQuery(QSource,s,'e','');

      /////////////////////////////Borro detalle_guia/////////////////////////////////////////
      s:='SELECT id_guia FROM guia WHERE id_factura is not null';
      PQuery(ModuloBd.qVacia,s,'o','Traspasando detalle guias');
      While not(ModuloBd.qVacia.eof) do begin
          s:='DELETE FROM detalle_guia WHERE id_guia='
              +ModuloBd.qVacia.fieldbyname('id_guia').asstring;
          PQuery(ModuloBd.qVacia2,s,'e','Traspasando detalle guias');
          ModuloBd.qVacia.Next;
      end;

      /////////////////////////////Borro guia/////////////////////////////////////////
      s:='delete  from guia where id_factura is not null';
      PQuery(QSource,s,'e','');

      /////////////////////////////Borro nota_credito/////////////////////////////////////////
      s:='delete  from nota_credito';
      PQuery(QSource,s,'e','');

      ////////////////////////////Borro detalle_nota_credito/////////////////////////////////////////
      s:='delete  from detalle_nc';
      PQuery(QSource,s,'e','');

      /////////////////////////////Borro modguia//////////////////////////////////////
      s:='delete from modguia where id_guia > 0';
      PQuery(QSource,s,'e','');

      /////////////////////////////Borro detalle_orden////////////////////////////////
      s:='Select o.id_orden from detalle_orden d, orden o,guia g where o.guia= "S" '
           +'and d.id_orden=o.id_orden and g.id_orden=o.id_orden and g.id_orden=d.id_orden '
           +'and g.id_factura<>-1';
      PQuery(QTarget,s,'e','');
      while Not(QTarget.Eof) do begin
         squery:='delete from detalle_orden where id_orden='+Qtarget.FieldByName('id_orden').AsString;
         if Qtarget.FieldByName('id_orden').AsString <> '' then
             PQuery(Qsource,squery,'e','Cierre Periodo:Traspasando Transferencias...');

          QTarget.Next;
      end;

      /////////////////////////////Borro orden////////////////////////////////////////
      s:='Select o.id_orden from detalle_orden d, orden o,guia g where o.guia= "S" '
           +'and d.id_orden=o.id_orden and g.id_orden=o.id_orden and g.id_orden=d.id_orden '
           +'and g.id_factura<>-1';
      PQuery(QTarget,s,'e','');
      while Not(QTarget.Eof) do begin
         s:='delete from orden where id_orden='+QTarget.FieldByName('id_orden').AsString;
         if QTarget.FieldByName('id_orden').AsString <> '' then
           PQuery(QSource,s,'e','');

         QTarget.Next;
      end;

      /////////////////////////////Borro transferencias y Borro Detalle Transferencias//////////////
      s:='delete from Detalle_Transferencia';
      PQuery(QSource,s,'e','');

      s:='delete from Transferencia';
      PQuery(QSource,s,'e','');

      //******************** Limpio la tabla Produccion ***********************
      s:='delete from Produccion';
      PQuery(QSource,s,'e','');

      //******************** Limpio la tabla Detalle_Produccion ***************
      s:='delete from Detalle_Produccion';
      PQuery(QSource,s,'e','');

      //******************** Limpio la tabla Consumos Directos *****************
      s:='delete from consumo_directo';
      PQuery(QSource,s,'e','');

      //******************** Limpio la tabla Detalle_Consumo_Directo ************
      s:='delete from detalle_consumo_directo';
      PQuery(QSource,s,'e','');

      //Actualizo Nuevos Correlativos.-
      NuevosCorrelativos;

      if USA_PAUSA_INVENTARIO then begin
          UFrmAlertaInvPausado.ShowModal;
          Close;
      end
      else begin
            BtnCierre.caption:='&Ingresar Stock final';
            Statusbar1.SimpleText:='Puede proceder a ingresar el Stock Final';
            ExisteCierrePendiente:=true;

            // finalizando validación de cierre--------------
            s:=' update conf_sistema set cierre_iniciado=0';
            PQuery(ModuloBD.qvacia,s,'e','Movimiento Art');
            //-----------------------------------------------

      end;
      //HAGO LA CONSOLIDACION CON EL COMMIT
      Q1.Close;
      Q1.SQL.Clear;
      Q1.SQL.Add('COMMIT');
      Q1.ExecSQL;

      //Finalizo el log_cierre
      s:='update log_cierre set hora_fin = "'+TimeToStr(time)+'"'
            +' where id_cierre = '+txt_idcierre.Text;
      Q3.Close;
      Q3.SQL.Clear;
      Q3.SQL.Add(s);
      Q3.ExecSQL;
      //-----------
  end
  else begin //PROCESAMIENTO DEL INGRESO DE STOCK_FINAL
        //MARCO EL SEGUNDO BLOQUE
        Q1.Close;
        Q1.SQL.Clear;
        Q1.SQL.Add('BEGIN');
        Q1.ExecSQL;

        {
           Este proceso se mantiene, ya que esta correcto
        }
        FormatSettings.DateSeparator:='-';
        aux:=DateToStr(date);
        FormatSettings.DateSeparator:='/';
        FormatSettings.ShortdateFormat:='dd/mm/yyyy';
        squery:='select id_periodo,id_mov,finicio,ftermino from periodo where estado="P" ';
        PQuery(ModuloBD.qvacia,squery,'o','Cierre Periodo:Actualiza Articulo');
        periodo:=ModuloBD.qvacia.FieldByName('id_periodo').ASInteger;
        id_mov:=ModuloBD.qvacia.FieldByName('id_mov').ASInteger;

        FrmRptCierre.finicio.caption:=FechaCH(ModuloBD.qvacia.fieldbyname('Finicio').asDatetime);
        FrmRptCierre.ftermino.caption:=FechaCH(ModuloBD.qvacia.fieldbyname('FTermino').asDatetime);;

        squery:='update periodo set estado="T" where estado="P"';
        PQuery(ModuloBD.qvacia,squery,'e','Cierre Periodo:Actualiza Stock Bodega');
        squery:='Delete from rptcierretmp';
        PQuery(ModuloBD.qvacia,squery,'e','Cierre Periodo:Actualiza Stock Bodega');


        if USA_PAUSA_INVENTARIO then begin
            {
               Se procesan los rebajes x venta pendientes
               y se finaliza el periodo
            }
            //se abre el nuevo periodo
            s:='insert into periodo (id_periodo,finicio) '
                   +' values ('
                   + IntToStr(periodo+1)+',"'
                   +fechabd(Date)+'")';
            PQuery(ModuloBD.qVacia,s,'e','');

            s:='select id_articulo, sum(cantidad*-1) as cant '
                  +' from detmovart_tmp where fecha<"'+FechaBD(Date)+'"'
                  +' group by id_articulo';
            PQuery(ModuloBD.qVacia,s,'o','');
            while Not(ModuloBD.qVacia.Eof) do begin
                CantidadRebajadaPendiente:=ModuloBD.qVacia.FieldByName('cant').AsFloat;
                id_articulo:=ModuloBD.qVacia.FieldByName('id_articulo').AsInteger;
                s:='update rptstockper set sventas=sventas+'+FloatToStr(CantidadRebajadaPendiente)
                      +' where id_articulo='+IntToStr(id_articulo)
                      +' and id_periodo='+IntToStr(periodo);
                PQuery(ModuloBD.qVacia2,s,'e','');

                ModuloBD.qVacia.Next;
            end;
            s:='delete from detmovart_tmp where fecha<"'+FechaBD(Date)+'"';
            PQuery(ModuloBD.qVacia,s,'e','');

            s:='delete from consolida_mermas';
            PQuery(ModuloBD.qVacia,s,'e','');
        end;



        PBarPrincipal.Position:=0;
        PBarPrincipal.max:=0;
        StatusBar1.SimpleText:='';
        //RESUMEN PERIODO

        ///ACTUALIZO ARTICULO y RECALCULO STOCK////
        PBarPrincipal.position:=0;
        PBarPrincipal.StepBy(1);
        PBarPrincipal.Max:=Sgrid.Rowcount-2;
        StatusBar1.SimpleText:='Actualizando Stock final...';

        //1º ACTUALIZO SÓLO EL COSTOINI_ANTERIOR, CON EL ÚLTIMO COSTOINI
        s:='update articulo set costoini_anterior=costoini'; //ahora grabara el costo_anterior
        PQuery(ModuloBD.qvacia,s,'e','Cierre Periodo:Actualiza Articulo');

        for i:=1 to Sgrid.Rowcount-2 do begin
              id_articulo:=StrToInt(sgrid.rows[i].strings[0]);
              sfinal:=StrToFloat(sgrid.rows[i].strings[6]);
              id_bodega:=StrToInt(sgrid.rows[i].strings[3]);
              Cant:= Sfinal;
              PBarPrincipal.Stepit;

              //ACTUALIZO ARTIUCLO
              squery:='update articulo set '
                         +' sinicial='+n2bd(STotalArticulo(strtoint(sgrid.rows[i].strings[0])))
                         +', periodo='+IntToStr(periodo)
                         +', costoIni=Precio' // EL COSTO DEL PERIODO ANTERIOR LO DEJO EN COSTO INICIAL
                         +' where id_articulo=' +IntToStr(id_articulo);
              PQuery(ModuloBD.qvacia,squery,'e','Cierre Periodo:Actualiza Articulo');

              squery:='update DetMovArt set '
                         +' Cant='+n2bd(cant)+','
                         +' saldo='+n2bd(cant)+','
                         +' enStock='+n2bd(cant+SaldoArtAnt(id_articulo,i))
                         +' where id_articulo=' +IntToStr(id_articulo)
                         +' and id_mov='+IntToStr(id_mov)
                         +' and id_bodega='+IntToStr(id_bodega);
              PQuery(ModuloBD.qvacia,squery,'e','Cierre Periodo:Actualiza Articulo');

              squery:='update Stock_Bodega set '
                         +' cantidad='+n2bd(sfinal)+','
                         +' stockini='+n2bd(sfinal)+''
                         +' where id_articulo='+IntToStr(id_articulo)
                         +' and id_bodega='+IntToStr(id_bodega);
              PQuery(ModuloBD.qvacia,squery,'e','Cierre Periodo:Actualiza Stock Bodega');

              //SACO EL COSTOINI Y COSTOINI_ANT DE LA TABLA ARTICULO PARA
              //ACTUALIZAR LA TABLA RPTSTOCKPER - by Alex 31/12/2007
              s:='select precio,costoini_anterior from articulo where id_articulo ='+IntToStr(id_articulo);
              PQuery(ModuloBD.qvacia,s,'o','Cierre Periodo:obteniendo el costo y costoini para rptstockper');
              precio_articulo_rptstpr:=ModuloBD.qvacia.fieldbyname('precio').asfloat;
              costo_ini_rptstpr:=ModuloBD.qvacia.fieldbyname('costoini_anterior').asfloat;
              //------------------------------------------------------------------------------

              squery:='update rptStockPer set '
                         +' sfinal='+n2bd(cant+SaldoArtAnt(id_articulo,i))
                         +', costo='+FloatToStr(precio_articulo_rptstpr)
                         +', costoini='+FloatToStr(costo_ini_rptstpr)
                         +' where id_articulo='+IntToStr(id_articulo)
                         +' and id_periodo='+IntToStr(periodo);
              PQuery(ModuloBD.qvacia,squery,'e','Cierre Periodo:Actualiza Articulo');

              ModuloBD.qvacia.close;
        end;

        // finalizando validación de cierre--------------
        s:=' update conf_sistema set cierre_iniciado=0';
        PQuery(ModuloBD.qvacia,s,'e','Movimiento Art');
        //-----------------------------------------------

        {
          La variable de los rebajes, se debe volver a False
          28/05/2019
          by A.N.
        }
        NO_HACER_REBAJES_VENTA:=False;


        //HAGO LA CONSOLIDACION CON EL COMMIT
        Q1.Close;
        Q1.SQL.Clear;
        Q1.SQL.Add('COMMIT');
        Q1.ExecSQL;

        //Finalizo el log_cierre
        s:='update log_cierre set hora_fin = "'+TimeToStr(time)+'"'
             +' where id_cierre = '+txt_idcierre.Text;
        Q3.Close;
        Q3.SQL.Clear;
        Q3.SQL.Add(s);
        Q3.ExecSQL;
        //-----------

        {
          Sólo se mostraran los articulos normales en el Cierre de Periodo,
          se excluiran los articulos elaborados, pq se consolidaran en la segunda hoja
          Fecha: 16/05/2014
        }
        squery:='Select d.id_articulo, d.nombre, sventas, t.sinicial,t.sfinal, '
                   +' t.consumo_directo,transferOut,u.abrev, '
                   +' c.invxcompra,c.recetaxinv, scompras,d.precio, '
                   +' ga.nombre as grupo,ga.id_grupoMayor, '
                   +' gm.nombre as grupoMayor, d.impuesto2, d.costoini_anterior,t.costo,t.costoini '
                   +' from RptStockPer t, articulo d, conversion_unid c, unidad u, '
                   +' grupo_articulos ga, '
                   +' grupomayor gm '
                   +' where '
                   +' d.id_articulo=t.id_articulo and u.id_unidad=c.id_unid_inventario and '
                   +' c.id_articulo=d.id_articulo and ga.id_grupo=d.id_grupo and '
                   +' gm.id_grupomayor=ga.id_grupoMayor '
                   +' and t.id_periodo='+InttoStr(periodo)
                   +' and d.id_receta IS NULL '
                   +' order by grupoMayor,grupo,nombre';
        FrmRptCierre.Query1.sql.clear;
        FrmRptCierre.Query1.sql.add(squery);
        FrmRptCierre.Query1.open;

        txt_barticulo.Enabled:=true;
        txt_barticulo.Text:='';

        if USA_BODEGA_EXTERNA then begin
             FrmRptCierre.QRLabel39.Caption:='Transfer OUT';
             FrmRptCierre.QRExpr31.Expression:='Query1.transferout';
             FrmRptCierre.QRLabel22.Caption:='Costo Transfer OUT';
             FrmRptCierre.QRExpr22.Expression:='Query1.costo * (Query1.transferout)';
             FrmRptCierre.QRExpr32.Expression:='Sum(Query1.costo * (Query1.transferout))';
             FrmRptCierre.QRExpr33.Expression:='Sum(Query1.costo * (Query1.transferout))';
             FrmRptCierre.QRExpr34.Expression:='Sum(Query1.costo * (Query1.transferout))';
        end;

        FrmRptCierre.qrcierre.preview;

        //REPORTE DE PRODUCCION, QUE SE EMITE AL CERRAR PERIODO---- comentado hasta que se libere
        if USA_RPT_PRODUCCION then begin
              //Finalizo RPTPRODPER con el stock_final del periodo para los articulos elaborados
              s:='select id_articulo from rptprodper where id_periodo='+InttoStr(periodo);
              PQuery(ModuloBD.qvacia,s,'o','Finalizando RptProdPer SFinal');
              While not ModuloBD.qvacia.Eof do begin
                  id_articulo_prod:=ModuloBD.qvacia.fieldbyname('id_articulo').asstring;
                  SFinalProduccion:=FloatToStr(FnBuscaStockFinalArtProducido(StrToInt(id_articulo_prod),periodo));

                  s:='update rptprodper set inv_final='+SFinalProduccion
                       +' where id_articulo = '+id_articulo_prod
                       +' and id_periodo = '+InttoStr(periodo);
                  PQuery(ModuloBD.qvacia3,s,'e','Actualizando SFinal en RptProdPer');

                  //Actualizo el COSTO_INI en la tabla RPTPRODPER
                  s:='select costoini_anterior from articulo where id_articulo='+id_articulo_prod;
                  PQuery(ModuloBD.qVacia3,s,'o','');
                  CostoIniRptProd:=ModuloBD.qVacia3.FieldByName('costoini_anterior').AsFloat;

                  s:='update rptprodper set costo='+FloatToStr(CostoIniRptProd)
                        +' where id_articulo='+id_articulo_prod
                        +' and id_periodo='+IntToStr(periodo);
                  PQuery(ModuloBD.qVacia3,s,'e','');

                  ModuloBD.qvacia.Next;
              end;

              s:='select a.id_articulo,a.nombre_articulo,a.abrev,a.inv_inicial,a.produccion,a.inv_final,'
                   +'a.uso_ideal_receta,a.uso_ideal_produccion,a.id_periodo,a.consumos,a.costo,'
                   +'b.nombre as grupo, b.id_grupomayor, c.nombre as grupomayor '
                   +'from rptprodper a, '
                   +'grupo_articulos b, '
                   +'grupomayor c, '
                   +'articulo d '
                   +'where a.id_articulo = d.id_articulo and d.id_grupo = b.id_grupo '
                   +'and b.id_grupomayor = c.id_grupomayor and a.id_periodo = '+InttoStr(periodo)
                   +' order by grupomayor,grupo,a.nombre_articulo';
              FrmRptCierre.q_rpt_produccion.sql.clear;
              FrmRptCierre.q_rpt_produccion.sql.add(s);
              FrmRptCierre.q_rpt_produccion.open;

              FrmRptCierre.qrproduccion.preview;
        end;

        {
            Aqui generar el reporte de cierre de periodo en excel
            23/11/2015
        }
        if chk_excel.Checked then begin
            s:='select nombre, direccion,telefono from conf_sistema';
            PQuery(Q1,s,'o','seleccionando datos del local');
            NombreLocal:=Q1.fieldbyname('nombre').asstring;
            DireccionLocal:=Q1.fieldbyname('direccion').asstring;
            TelefonoLocal:=Q1.fieldbyname('telefono').asstring;

            // Abrimos excel
            Excel.Connect;

            // Creamos un nuevo libro con tres hojas (predeterminado)
            Excel.Workbooks.Add( NULL, 0 );

            // Apuntamos a la primera hoja y le cambiamos el nombre
            Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
            Hoja.Name := 'Ventas';

            //Generar el encabezado del archivo excel y determino propiedades gráficas
            Hoja.Cells.Item[1, 1] := NombreLocal;
            Hoja.Range['A1','B1'].MergeCells := True;
            Hoja.Range['A1','B1'].Font.Bold := True;
            Hoja.Range['A1','B1'].Font.Color := clBlack;
            Hoja.Range['A1','B1'].Borders.Color := clBlack;
            Hoja.Range['A1','B1'].Interior.Color := clMoneyGreen;//clLime;

            Hoja.Cells.Item[2, 1] := 'Dirección: '+DireccionLocal;
            Hoja.Range['A2','B2'].MergeCells := True;
            Hoja.Range['A2','B2'].Font.Bold := True;
            Hoja.Range['A2','B2'].Font.Color := clBlack;
            Hoja.Range['A2','B2'].Borders.Color := clBlack;
            Hoja.Range['A2','B2'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[3, 1] := 'Telefono: '+TelefonoLocal;
            Hoja.Range['A3','B3'].MergeCells := True;
            Hoja.Range['A3','B3'].Font.Bold := True;
            Hoja.Range['A3','B3'].Font.Color := clBlack;
            Hoja.Range['A3','B3'].Borders.Color := clBlack;
            Hoja.Range['A3','B3'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[4, 1] := 'Fecha: '+DatetoStr(Date);
            Hoja.Range['A4','B4'].MergeCells := True;
            Hoja.Range['A4','B4'].Font.Bold := True;
            Hoja.Range['A4','B4'].Font.Color := clBlack;
            Hoja.Range['A4','B4'].Borders.Color := clBlack;
            Hoja.Range['A4','B4'].Interior.Color := clMoneyGreen;

            //ENCABEZADOS DE LOS DATOS
            Hoja.Cells.Item[6, 1] := 'Código';
            Hoja.Range['A6','A6'].Font.Bold := True;
            Hoja.Range['A6','A6'].Font.Color := clBlack;
            Hoja.Range['A6','A6'].Borders.Color := clBlack;
            Hoja.Range['A6','A6'].Interior.Color := clMoneyGreen;
            Hoja.Range['A6','A6'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[6, 2] := 'Nombre Articulo';
            Hoja.Range['B6','B6'].Font.Bold := True;
            Hoja.Range['B6','B6'].Font.Color := clBlack;
            Hoja.Range['B6','B6'].Borders.Color := clBlack;
            Hoja.Range['B6','B6'].Interior.Color := clMoneyGreen;
            Hoja.Range['B6','B6'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[6, 3] := 'Nombre Grupo';
            Hoja.Range['C6','C6'].Font.Bold := True;
            Hoja.Range['C6','C6'].Font.Color := clBlack;
            Hoja.Range['C6','C6'].Borders.Color := clBlack;
            Hoja.Range['C6','C6'].Interior.Color := clMoneyGreen;
            Hoja.Range['C6','C6'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[6, 4] := 'Unidad Inv';
            Hoja.Range['D6','D6'].Font.Bold := True;
            Hoja.Range['D6','D6'].Font.Color := clBlack;
            Hoja.Range['D6','D6'].Borders.Color := clBlack;
            Hoja.Range['D6','D6'].Interior.Color := clMoneyGreen;
            Hoja.Range['D6','D6'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[6, 5] := 'Inv Inicial';
            Hoja.Range['E6','E6'].Font.Bold := True;
            Hoja.Range['E6','E6'].Font.Color := clBlack;
            Hoja.Range['E6','E6'].Borders.Color := clBlack;
            Hoja.Range['E6','E6'].Interior.Color := clMoneyGreen;
            Hoja.Range['E6','E6'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[6, 6] := 'Compras (Unid Inv)';
            Hoja.Range['F6','F6'].Font.Bold := True;
            Hoja.Range['F6','F6'].Font.Color := clBlack;
            Hoja.Range['F6','F6'].Borders.Color := clBlack;
            Hoja.Range['F6','F6'].Interior.Color := clMoneyGreen;
            Hoja.Range['F6','F6'].HorizontalAlignment := xlCenter;
            Hoja.Range['F6','F6'].WrapText := True;

            Hoja.Cells.Item[6, 7] := 'Consumos';
            Hoja.Range['G6','G6'].Font.Bold := True;
            Hoja.Range['G6','G6'].Font.Color := clBlack;
            Hoja.Range['G6','G6'].Borders.Color := clBlack;
            Hoja.Range['G6','G6'].Interior.Color := clMoneyGreen;
            Hoja.Range['G6','G6'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[6, 8] := 'Inv Final';
            Hoja.Range['H6','H6'].Font.Bold := True;
            Hoja.Range['H6','H6'].Font.Color := clBlack;
            Hoja.Range['H6','H6'].Borders.Color := clBlack;
            Hoja.Range['H6','H6'].Interior.Color := clMoneyGreen;
            Hoja.Range['H6','H6'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[6, 9] := 'Uso Ideal (Unid Inv)';
            Hoja.Range['I6','I6'].Font.Bold := True;
            Hoja.Range['I6','I6'].Font.Color := clBlack;
            Hoja.Range['I6','I6'].Borders.Color := clBlack;
            Hoja.Range['I6','I6'].Interior.Color := clMoneyGreen;
            Hoja.Range['I6','I6'].HorizontalAlignment := xlCenter;
            Hoja.Range['I6','I6'].WrapText := True;

            Hoja.Cells.Item[6, 10] := 'Uso Real (Unid Inv)';
            Hoja.Range['J6','J6'].Font.Bold := True;
            Hoja.Range['J6','J6'].Font.Color := clBlack;
            Hoja.Range['J6','J6'].Borders.Color := clBlack;
            Hoja.Range['J6','J6'].Interior.Color := clMoneyGreen;
            Hoja.Range['J6','J6'].HorizontalAlignment := xlCenter;
            Hoja.Range['J6','J6'].WrapText := True;

            Hoja.Cells.Item[6, 11] := 'Diferencia Inventario';
            Hoja.Range['K6','K6'].Font.Bold := True;
            Hoja.Range['K6','K6'].Font.Color := clBlack;
            Hoja.Range['K6','K6'].Borders.Color := clBlack;
            Hoja.Range['K6','K6'].Interior.Color := clMoneyGreen;
            Hoja.Range['K6','K6'].HorizontalAlignment := xlCenter;
            Hoja.Range['K6','K6'].WrapText := True;

            Hoja.Cells.Item[6, 12] := 'Costo Unitario';
            Hoja.Range['L6','L6'].Font.Bold := True;
            Hoja.Range['L6','L6'].Font.Color := clBlack;
            Hoja.Range['L6','L6'].Borders.Color := clBlack;
            Hoja.Range['L6','L6'].Interior.Color := clMoneyGreen;
            Hoja.Range['L6','L6'].HorizontalAlignment := xlCenter;
            Hoja.Range['L6','L6'].WrapText := True;

            Hoja.Cells.Item[6, 13] := 'Costo Inv Inicial';
            Hoja.Range['M6','M6'].Font.Bold := True;
            Hoja.Range['M6','M6'].Font.Color := clBlack;
            Hoja.Range['M6','M6'].Borders.Color := clBlack;
            Hoja.Range['M6','M6'].Interior.Color := clMoneyGreen;
            Hoja.Range['M6','M6'].HorizontalAlignment := xlCenter;
            Hoja.Range['M6','M6'].WrapText := True;

            Hoja.Cells.Item[6, 14] := 'Costo Compras';
            Hoja.Range['N6','N6'].Font.Bold := True;
            Hoja.Range['N6','N6'].Font.Color := clBlack;
            Hoja.Range['N6','N6'].Borders.Color := clBlack;
            Hoja.Range['N6','N6'].Interior.Color := clMoneyGreen;
            Hoja.Range['N6','N6'].HorizontalAlignment := xlCenter;
            Hoja.Range['N6','N6'].WrapText := True;

            Hoja.Cells.Item[6, 15] := 'Costo Consumo';
            Hoja.Range['O6','O6'].Font.Bold := True;
            Hoja.Range['O6','O6'].Font.Color := clBlack;
            Hoja.Range['O6','O6'].Borders.Color := clBlack;
            Hoja.Range['O6','O6'].Interior.Color := clMoneyGreen;
            Hoja.Range['O6','O6'].HorizontalAlignment := xlCenter;
            Hoja.Range['O6','O6'].WrapText := True;

            Hoja.Cells.Item[6, 16] := 'Costo Inv Final';
            Hoja.Range['P6','P6'].Font.Bold := True;
            Hoja.Range['P6','P6'].Font.Color := clBlack;
            Hoja.Range['P6','P6'].Borders.Color := clBlack;
            Hoja.Range['P6','P6'].Interior.Color := clMoneyGreen;
            Hoja.Range['P6','P6'].HorizontalAlignment := xlCenter;
            Hoja.Range['P6','P6'].WrapText := True;

            Hoja.Cells.Item[6, 17] := 'Costo Uso';
            Hoja.Range['Q6','Q6'].Font.Bold := True;
            Hoja.Range['Q6','Q6'].Font.Color := clBlack;
            Hoja.Range['Q6','Q6'].Borders.Color := clBlack;
            Hoja.Range['Q6','Q6'].Interior.Color := clMoneyGreen;
            Hoja.Range['Q6','Q6'].HorizontalAlignment := xlCenter;


            //Determinamos los anchos de columnas
            Hoja.Range['A1','A1'].ColumnWidth:= 10;
            Hoja.Range['B1','B1'].ColumnWidth:= 40;
            Hoja.Range['C1','C1'].ColumnWidth:= 30;
            Hoja.Range['D1','D1'].ColumnWidth:= 12;
            Hoja.Range['E1','E1'].ColumnWidth:= 10;
            Hoja.Range['F1','F1'].ColumnWidth:= 12;
            Hoja.Range['G1','G1'].ColumnWidth:= 12;
            Hoja.Range['H1','H1'].ColumnWidth:= 12;
            Hoja.Range['I1','I1'].ColumnWidth:= 12;
            Hoja.Range['J1','J1'].ColumnWidth:= 12;
            Hoja.Range['K1','K1'].ColumnWidth:= 12;
            Hoja.Range['L1','L1'].ColumnWidth:= 12;
            Hoja.Range['M1','M1'].ColumnWidth:= 12;
            Hoja.Range['N1','N1'].ColumnWidth:= 12;
            Hoja.Range['O1','O1'].ColumnWidth:= 12;
            Hoja.Range['P1','P1'].ColumnWidth:= 12;
            Hoja.Range['Q1','Q1'].ColumnWidth:= 12;

            s:='Select d.id_articulo, d.nombre, sventas, t.sinicial,t.sfinal,t.consumo_directo,transferOut,u.abrev, '
                  +'c.invxcompra,c.recetaxinv, scompras,d.precio,ga.nombre as grupo,ga.id_grupoMayor,gm.nombre as grupoMayor, '
                  +'d.impuesto2, d.costoini_anterior,t.costo,t.costoini '
                  +'from RptStockPer t, articulo d, conversion_unid c, unidad u, grupo_articulos ga, grupomayor gm '
                  +'where d.id_articulo=t.id_articulo and u.id_unidad=c.id_unid_inventario and '
                  +'c.id_articulo=d.id_articulo and ga.id_grupo=d.id_grupo and '
                  +'gm.id_grupomayor=ga.id_grupoMayor '
                  +'and t.id_periodo='+InttoStr(periodo)
                  +' and d.id_receta IS NULL '
                  +'order by grupoMayor,grupo,nombre';
            PQuery(Q1,s,'o','');
            Fila:=7;
            SumaCosto:=0;
            SumaInvInicial:=0;
            SumaCompras:=0;
            SumaConsumo:=0;
            SumaInvFinal:=0;
            SumaUso:=0;

            SumaCostoST:=0;
            SumaInvInicialST:=0;
            SumaComprasST:=0;
            SumaConsumoST:=0;
            SumaInvFinalST:=0;
            SumaUsoST:=0;
            NombreGrupo:=Q1.FieldByName('grupo').AsString;
            while Not(Q1.Eof) do begin
                  if NombreGrupo <> Q1.FieldByName('grupo').AsString then begin
                      Hoja.Cells.Item[fila, 1] := 'SUBTOTALES';
                      Hoja.Cells.Item[fila, 12] := Format('%12.2f', [SumaCostoST]);
                      Hoja.Cells.Item[fila, 13] := Format('%12.2f', [SumaInvInicialST]);
                      Hoja.Cells.Item[fila, 14] := Format('%12.2f', [SumaComprasST]);
                      Hoja.Cells.Item[fila, 15] := Format('%12.2f', [SumaConsumoST]);
                      Hoja.Cells.Item[fila, 16] := Format('%12.2f', [SumaInvFinalST]);
                      Hoja.Cells.Item[fila, 17] := Format('%12.2f', [SumaUsoST]);

                      SumaCostoST:=0;
                      SumaInvInicialST:=0;
                      SumaComprasST:=0;
                      SumaConsumoST:=0;
                      SumaInvFinalST:=0;
                      SumaUsoST:=0;
                      NombreGrupo:=Q1.FieldByName('grupo').AsString;
                      Fila:=Fila+2;
                  end;


                  UsoReal:=Q1.FieldByName('sinicial').AsFloat + Q1.FieldByName('scompras').AsFloat - Q1.FieldByName('sfinal').AsFloat - Q1.FieldByName('consumo_directo').AsFloat;
                  DiferenciaInventario:=Q1.FieldByName('sventas').AsFloat - UsoReal;

                  CostoInvInicial:=Q1.FieldByName('costoini').AsFloat * Q1.FieldByName('sinicial').AsFloat;{Query1.costoini * Query1.sinicial}
                  CostoCompras:=Q1.FieldByName('costo').AsFloat * Q1.FieldByName('scompras').AsFloat;{Query1.costo * (Query1.scompras)}
                  CostoConsumos:=Q1.FieldByName('costo').AsFloat * Q1.FieldByName('consumo_directo').AsFloat;{Query1.costo * (Query1.consumo_directo)}
                  CostoInvFinal:=Q1.FieldByName('costo').AsFloat * Q1.FieldByName('sfinal').AsFloat;{Query1.costo * Query1.sfinal}
                  CostoUso:=Q1.FieldByName('costo').AsFloat * (Q1.FieldByName('sinicial').AsFloat + Q1.FieldByName('scompras').AsFloat - Q1.FieldByName('sfinal').AsFloat);{Query1.costo * (Query1.sinicial + Query1.scompras - Query1.sfinal)}

                  SumaCosto:=Q1.FieldByName('costo').AsFloat + SumaCosto;
                  SumaInvInicial:=CostoInvInicial + SumaInvInicial;
                  SumaCompras:=CostoCompras + SumaCompras;
                  SumaConsumo:=CostoConsumos + SumaConsumo;
                  SumaInvFinal:=CostoInvFinal + SumaInvFinal;
                  SumaUso:=CostoUso + SumaUso;

                  SumaCostoST:=Q1.FieldByName('costo').AsFloat + SumaCostoST;
                  SumaInvInicialST:=CostoInvInicial + SumaInvInicialST;
                  SumaComprasST:=CostoCompras + SumaComprasST;
                  SumaConsumoST:=CostoConsumos + SumaConsumoST;
                  SumaInvFinalST:=CostoInvFinal + SumaInvFinalST;
                  SumaUsoST:=CostoUso + SumaUsoST;

                  if (fila mod 2)=0 then
                      color:=clWhite
                  else
                      color:=clSilver;

                  Hoja.Cells.Item[fila, 1] := Q1.FieldByName('id_articulo').AsString;
                  Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 2] := Q1.FieldByName('nombre').AsString;
                  Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 3] := Q1.FieldByName('grupo').AsString;
                  Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 4] := Q1.FieldByName('abrev').AsString;
                  Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 5] := Q1.FieldByName('sinicial').AsString;
                  Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 6] := Q1.FieldByName('scompras').AsString;
                  Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 7] := Q1.FieldByName('consumo_directo').AsString;
                  Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 8] := Q1.FieldByName('sfinal').AsString;
                  Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 9] := Q1.FieldByName('sventas').AsString;
                  Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 10] := FloatToStr(UsoReal);
                  Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 11] := DiferenciaInventario;
                  Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 12] := Format('%12.2f', [Q1.FieldByName('costo').AsFloat]);
                  Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 13] :=Format('%12.2f', [CostoInvInicial]);
                  Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 14] := Format('%12.2f', [CostoCompras]);
                  Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 15] := Format('%12.2f', [CostoConsumos]);
                  Hoja.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 16] := Format('%12.2f', [CostoInvFinal]);
                  Hoja.Range['P'+inttostr(fila),'P'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 17] := Format('%12.2f', [CostoUso]);
                  Hoja.Range['Q'+inttostr(fila),'Q'+inttostr(fila)].Interior.Color := color;


                  Q1.Next;
                  Fila:=Fila+1;
            end;
            Hoja.Cells.Item[fila, 1] := 'SUBTOTALES';
            Hoja.Cells.Item[fila, 12] := Format('%12.2f', [SumaCostoST]);
            Hoja.Cells.Item[fila, 13] := Format('%12.2f', [SumaInvInicialST]);
            Hoja.Cells.Item[fila, 14] := Format('%12.2f', [SumaComprasST]);
            Hoja.Cells.Item[fila, 15] := Format('%12.2f', [SumaConsumoST]);
            Hoja.Cells.Item[fila, 16] := Format('%12.2f', [SumaInvFinalST]);
            Hoja.Cells.Item[fila, 17] := Format('%12.2f', [SumaUsoST]);
            Fila:=Fila+2;

            Hoja.Cells.Item[fila, 1] := 'TOTALES';
            Hoja.Cells.Item[fila, 12] := Format('%12.2f', [SumaCosto]);
            Hoja.Cells.Item[fila, 13] := Format('%12.2f', [SumaInvInicial]);
            Hoja.Cells.Item[fila, 14] := Format('%12.2f', [SumaCompras]);
            Hoja.Cells.Item[fila, 15] := Format('%12.2f', [SumaConsumo]);
            Hoja.Cells.Item[fila, 16] := Format('%12.2f', [SumaInvFinal]);
            Hoja.Cells.Item[fila, 17] := Format('%12.2f', [SumaUso]);

            //Lo primero que hacemos antes de salir es guardarlo
            SaveDialog1.FileName:='Cierre_de_Periodo_'+DatetoStr(Date)+'.xls';
            FormatSettings.ShortDateFormat:='yyyymmdd';
            if SaveDialog1.Execute then
                  DestinoFile:=SaveDialog1.FileName;

            //Excel.ActiveWorkbook.SaveAs( ExtractFilePath( Application.ExeName ) + 'Cierre_de_Periodo_'+DatetoStr(Date)+'.xls',
            Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                         EmptyParam, EmptyParam, EmptyParam,
                                         EmptyParam, EmptyParam, xlNoChange,
                                         EmptyParam, EmptyParam, EmptyParam,
                                         EmptyParam, EmptyParam, 0);

            Excel.Quit;
            Excel.Disconnect;

            if USA_RPT_PRODUCCION then begin
                // Abrimos excel
                Excel.Connect;

                // Creamos un nuevo libro con tres hojas (predeterminado)
                Excel.Workbooks.Add( NULL, 0 );

                // Apuntamos a la primera hoja y le cambiamos el nombre
                Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
                Hoja.Name := 'Producción Art.Elaborados';

                //Generar el encabezado del archivo excel y determino propiedades gráficas
                Hoja.Cells.Item[1, 1] := NombreLocal;
                Hoja.Range['A1','B1'].MergeCells := True;
                Hoja.Range['A1','B1'].Font.Bold := True;
                Hoja.Range['A1','B1'].Font.Color := clBlack;
                Hoja.Range['A1','B1'].Borders.Color := clBlack;
                Hoja.Range['A1','B1'].Interior.Color := clMoneyGreen;//clLime;

                Hoja.Cells.Item[2, 1] := 'Dirección: '+DireccionLocal;
                Hoja.Range['A2','B2'].MergeCells := True;
                Hoja.Range['A2','B2'].Font.Bold := True;
                Hoja.Range['A2','B2'].Font.Color := clBlack;
                Hoja.Range['A2','B2'].Borders.Color := clBlack;
                Hoja.Range['A2','B2'].Interior.Color := clMoneyGreen;

                Hoja.Cells.Item[3, 1] := 'Telefono: '+TelefonoLocal;
                Hoja.Range['A3','B3'].MergeCells := True;
                Hoja.Range['A3','B3'].Font.Bold := True;
                Hoja.Range['A3','B3'].Font.Color := clBlack;
                Hoja.Range['A3','B3'].Borders.Color := clBlack;
                Hoja.Range['A3','B3'].Interior.Color := clMoneyGreen;

                Hoja.Cells.Item[4, 1] := 'Fecha: '+DatetoStr(Date);
                Hoja.Range['A4','B4'].MergeCells := True;
                Hoja.Range['A4','B4'].Font.Bold := True;
                Hoja.Range['A4','B4'].Font.Color := clBlack;
                Hoja.Range['A4','B4'].Borders.Color := clBlack;
                Hoja.Range['A4','B4'].Interior.Color := clMoneyGreen;

                //ENCABEZADOS DE LOS DATOS
                Hoja.Cells.Item[6, 1] := 'Código';
                Hoja.Range['A6','A6'].Font.Bold := True;
                Hoja.Range['A6','A6'].Font.Color := clBlack;
                Hoja.Range['A6','A6'].Borders.Color := clBlack;
                Hoja.Range['A6','A6'].Interior.Color := clMoneyGreen;
                Hoja.Range['A6','A6'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[6, 2] := 'Nombre Articulo';
                Hoja.Range['B6','B6'].Font.Bold := True;
                Hoja.Range['B6','B6'].Font.Color := clBlack;
                Hoja.Range['B6','B6'].Borders.Color := clBlack;
                Hoja.Range['B6','B6'].Interior.Color := clMoneyGreen;
                Hoja.Range['B6','B6'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[6, 3] := 'Nombre Grupo';
                Hoja.Range['C6','C6'].Font.Bold := True;
                Hoja.Range['C6','C6'].Font.Color := clBlack;
                Hoja.Range['C6','C6'].Borders.Color := clBlack;
                Hoja.Range['C6','C6'].Interior.Color := clMoneyGreen;
                Hoja.Range['C6','C6'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[6, 4] := 'Unidad Inv';
                Hoja.Range['D6','D6'].Font.Bold := True;
                Hoja.Range['D6','D6'].Font.Color := clBlack;
                Hoja.Range['D6','D6'].Borders.Color := clBlack;
                Hoja.Range['D6','D6'].Interior.Color := clMoneyGreen;
                Hoja.Range['D6','D6'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[6, 5] := 'Inv Inicial';
                Hoja.Range['E6','E6'].Font.Bold := True;
                Hoja.Range['E6','E6'].Font.Color := clBlack;
                Hoja.Range['E6','E6'].Borders.Color := clBlack;
                Hoja.Range['E6','E6'].Interior.Color := clMoneyGreen;
                Hoja.Range['E6','E6'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[6, 6] := 'Consumos (U.I.)';
                Hoja.Range['F6','F6'].Font.Bold := True;
                Hoja.Range['F6','F6'].Font.Color := clBlack;
                Hoja.Range['F6','F6'].Borders.Color := clBlack;
                Hoja.Range['F6','F6'].Interior.Color := clMoneyGreen;
                Hoja.Range['F6','F6'].HorizontalAlignment := xlCenter;
                Hoja.Range['F6','F6'].WrapText := True;

                Hoja.Cells.Item[6, 7] := 'Producción (U.I.)';
                Hoja.Range['G6','G6'].Font.Bold := True;
                Hoja.Range['G6','G6'].Font.Color := clBlack;
                Hoja.Range['G6','G6'].Borders.Color := clBlack;
                Hoja.Range['G6','G6'].Interior.Color := clMoneyGreen;
                Hoja.Range['G6','G6'].HorizontalAlignment := xlCenter;
                Hoja.Range['G6','G6'].WrapText := True;

                Hoja.Cells.Item[6, 8] := 'Inv Final';
                Hoja.Range['H6','H6'].Font.Bold := True;
                Hoja.Range['H6','H6'].Font.Color := clBlack;
                Hoja.Range['H6','H6'].Borders.Color := clBlack;
                Hoja.Range['H6','H6'].Interior.Color := clMoneyGreen;
                Hoja.Range['H6','H6'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[6, 9] := 'Uso Ideal Recetas';
                Hoja.Range['I6','I6'].Font.Bold := True;
                Hoja.Range['I6','I6'].Font.Color := clBlack;
                Hoja.Range['I6','I6'].Borders.Color := clBlack;
                Hoja.Range['I6','I6'].Interior.Color := clMoneyGreen;
                Hoja.Range['I6','I6'].HorizontalAlignment := xlCenter;
                Hoja.Range['I6','I6'].WrapText := True;

                Hoja.Cells.Item[6, 10] := 'Uso Ideal Producción';
                Hoja.Range['J6','J6'].Font.Bold := True;
                Hoja.Range['J6','J6'].Font.Color := clBlack;
                Hoja.Range['J6','J6'].Borders.Color := clBlack;
                Hoja.Range['J6','J6'].Interior.Color := clMoneyGreen;
                Hoja.Range['J6','J6'].HorizontalAlignment := xlCenter;
                Hoja.Range['J6','J6'].WrapText := True;

                Hoja.Cells.Item[6, 11] := 'Uso Ideal Total';
                Hoja.Range['K6','K6'].Font.Bold := True;
                Hoja.Range['K6','K6'].Font.Color := clBlack;
                Hoja.Range['K6','K6'].Borders.Color := clBlack;
                Hoja.Range['K6','K6'].Interior.Color := clMoneyGreen;
                Hoja.Range['K6','K6'].HorizontalAlignment := xlCenter;
                Hoja.Range['K6','K6'].WrapText := True;

                Hoja.Cells.Item[6, 12] := 'Uso Real (U.I.)';
                Hoja.Range['L6','L6'].Font.Bold := True;
                Hoja.Range['L6','L6'].Font.Color := clBlack;
                Hoja.Range['L6','L6'].Borders.Color := clBlack;
                Hoja.Range['L6','L6'].Interior.Color := clMoneyGreen;
                Hoja.Range['L6','L6'].HorizontalAlignment := xlCenter;
                Hoja.Range['L6','L6'].WrapText := True;

                Hoja.Cells.Item[6, 13] := 'Diferencia Inventario';
                Hoja.Range['M6','M6'].Font.Bold := True;
                Hoja.Range['M6','M6'].Font.Color := clBlack;
                Hoja.Range['M6','M6'].Borders.Color := clBlack;
                Hoja.Range['M6','M6'].Interior.Color := clMoneyGreen;
                Hoja.Range['M6','M6'].HorizontalAlignment := xlCenter;
                Hoja.Range['M6','M6'].WrapText := True;

                Hoja.Cells.Item[6, 14] := 'Costo Unitario';
                Hoja.Range['N6','N6'].Font.Bold := True;
                Hoja.Range['N6','N6'].Font.Color := clBlack;
                Hoja.Range['N6','N6'].Borders.Color := clBlack;
                Hoja.Range['N6','N6'].Interior.Color := clMoneyGreen;
                Hoja.Range['N6','N6'].HorizontalAlignment := xlCenter;
                Hoja.Range['N6','N6'].WrapText := True;

                Hoja.Cells.Item[6, 15] := 'Costo Inv Inicial';
                Hoja.Range['O6','O6'].Font.Bold := True;
                Hoja.Range['O6','O6'].Font.Color := clBlack;
                Hoja.Range['O6','O6'].Borders.Color := clBlack;
                Hoja.Range['O6','O6'].Interior.Color := clMoneyGreen;
                Hoja.Range['O6','O6'].HorizontalAlignment := xlCenter;
                Hoja.Range['O6','O6'].WrapText := True;

                Hoja.Cells.Item[6, 16] := 'Costo Inv Final';
                Hoja.Range['P6','P6'].Font.Bold := True;
                Hoja.Range['P6','P6'].Font.Color := clBlack;
                Hoja.Range['P6','P6'].Borders.Color := clBlack;
                Hoja.Range['P6','P6'].Interior.Color := clMoneyGreen;
                Hoja.Range['P6','P6'].HorizontalAlignment := xlCenter;
                Hoja.Range['P6','P6'].WrapText := True;


                //Determinamos los anchos de columnas
                Hoja.Range['A1','A1'].ColumnWidth:= 10;
                Hoja.Range['B1','B1'].ColumnWidth:= 40;
                Hoja.Range['C1','C1'].ColumnWidth:= 30;
                Hoja.Range['D1','D1'].ColumnWidth:= 12;
                Hoja.Range['E1','E1'].ColumnWidth:= 10;
                Hoja.Range['F1','F1'].ColumnWidth:= 12;
                Hoja.Range['G1','G1'].ColumnWidth:= 12;
                Hoja.Range['H1','H1'].ColumnWidth:= 12;
                Hoja.Range['I1','I1'].ColumnWidth:= 12;
                Hoja.Range['J1','J1'].ColumnWidth:= 12;
                Hoja.Range['K1','K1'].ColumnWidth:= 12;
                Hoja.Range['L1','L1'].ColumnWidth:= 12;
                Hoja.Range['M1','M1'].ColumnWidth:= 12;
                Hoja.Range['N1','N1'].ColumnWidth:= 12;
                Hoja.Range['O1','O1'].ColumnWidth:= 12;
                Hoja.Range['P1','P1'].ColumnWidth:= 12;

                s:='select a.id_articulo,a.nombre_articulo,a.abrev,a.inv_inicial,a.produccion,a.inv_final,'
                     +'a.uso_ideal_receta,a.uso_ideal_produccion,a.id_periodo,a.consumos,a.costo,'
                     +'b.nombre as grupo, b.id_grupomayor, c.nombre as grupomayor '
                     +'from rptprodper a, '
                     +'grupo_articulos b, '
                     +'grupomayor c, '
                     +'articulo d '
                     +'where a.id_articulo = d.id_articulo and d.id_grupo = b.id_grupo '
                     +'and b.id_grupomayor = c.id_grupomayor and a.id_periodo = '+InttoStr(periodo)
                     +' order by grupomayor,grupo,a.nombre_articulo';
                PQuery(Q1,s,'o','');
                Fila:=7;
                SumaInvInicial:=0;
                SumaInvFinal:=0;

                SumaInvInicialST:=0;
                SumaInvFinalST:=0;
                NombreGrupo:=Q1.FieldByName('grupo').AsString;
                while Not(Q1.Eof) do begin
                    if NombreGrupo <> Q1.FieldByName('grupo').AsString then begin
                        Hoja.Cells.Item[fila, 1] := 'SUBTOTALES';
                        Hoja.Cells.Item[fila, 15] := Format('%12.2f', [SumaInvInicialST]);
                        Hoja.Cells.Item[fila, 16] := Format('%12.2f', [SumaInvFinalST]);

                        SumaInvInicialST:=0;
                        SumaInvFinalST:=0;
                        NombreGrupo:=Q1.FieldByName('grupo').AsString;
                        Fila:=Fila+2;
                    end;

                    UsoIdealTotal:=Q1.FieldByName('uso_ideal_receta').AsFloat + Q1.FieldByName('uso_ideal_produccion').AsFloat;
                    UsoRealUI:=(Q1.FieldByName('inv_inicial').AsFloat + Q1.FieldByName('produccion').AsFloat)-Q1.FieldByName('inv_final').AsFloat;
                    DiferenciaInventario:=((Q1.FieldByName('inv_inicial').AsFloat + Q1.FieldByName('produccion').AsFloat)-Q1.FieldByName('inv_final').AsFloat) -(Q1.FieldByName('uso_ideal_receta').AsFloat + Q1.FieldByName('uso_ideal_produccion').AsFloat);
                    CostoInvInicial:=Q1.FieldByName('costo').AsFloat * Q1.FieldByName('inv_inicial').AsFloat;
                    CostoInvFinal:=Q1.FieldByName('costo').AsFloat * Q1.FieldByName('inv_final').AsFloat;

                    SumaInvInicial:=CostoInvInicial + SumaInvInicial;
                    SumaInvFinal:=CostoInvFinal + SumaInvFinal;

                    SumaInvInicialST:=CostoInvInicial + SumaInvInicialST;
                    SumaInvFinalST:=CostoInvFinal + SumaInvFinalST;
                    if (fila mod 2)=0 then
                        color:=clWhite
                    else
                        color:=clSilver;

                    Hoja.Cells.Item[fila, 1] := Q1.FieldByName('id_articulo').AsString;
                    Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 2] := Q1.FieldByName('nombre_articulo').AsString;
                    Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 3] := Q1.FieldByName('grupo').AsString;
                    Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 4] := Q1.FieldByName('abrev').AsString;
                    Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 5] := Q1.FieldByName('inv_inicial').AsString;
                    Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 6] := Q1.FieldByName('consumos').AsString;
                    Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 7] := Q1.FieldByName('produccion').AsString;
                    Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 8] := Q1.FieldByName('inv_final').AsString;
                    Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 9] := Q1.FieldByName('uso_ideal_receta').AsString;
                    Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 10] := Q1.FieldByName('uso_ideal_produccion').AsString;
                    Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 11] := FloatToStr(UsoIdealTotal);
                    Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 12] := FloatToStr(UsoRealUI);
                    Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 13] := FloatToStr(DiferenciaInventario);

                    Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 14] := Format('%12.2f', [Q1.FieldByName('costo').AsFloat]);
                    Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 15] := Format('%12.2f', [CostoInvInicial]);
                    Hoja.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 16] := Format('%12.2f', [CostoInvFinal]);
                    Hoja.Range['P'+inttostr(fila),'P'+inttostr(fila)].Interior.Color := color;

                    Q1.Next;
                    Fila:=Fila+1;
                end;
                Hoja.Cells.Item[fila, 1] := 'SUBTOTALES';
                Hoja.Cells.Item[fila, 15] := Format('%12.2f', [SumaInvInicialST]);
                Hoja.Cells.Item[fila, 16] := Format('%12.2f', [SumaInvFinalST]);
                Fila:=Fila+2;

                Hoja.Cells.Item[fila, 1] := 'TOTALES';
                Hoja.Cells.Item[fila, 15] := Format('%12.2f', [SumaInvInicial]);
                Hoja.Cells.Item[fila, 16] := Format('%12.2f', [SumaInvFinal]);

                //Lo primero que hacemos antes de salir es guardarlo
                SaveDialog1.FileName:='Cierre_de_Produccion_'+DatetoStr(Date)+'.xls';
                FormatSettings.ShortDateFormat:='yyyymmdd';
                if SaveDialog1.Execute then
                    DestinoFile:=SaveDialog1.FileName;

                //Excel.ActiveWorkbook.SaveAs( ExtractFilePath( Application.ExeName ) + 'Cierre_de_Periodo_'+DatetoStr(Date)+'.xls',
                Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                               EmptyParam, EmptyParam, EmptyParam,
                                               EmptyParam, EmptyParam, xlNoChange,
                                               EmptyParam, EmptyParam, EmptyParam,
                                               EmptyParam, EmptyParam, 0);

                Excel.Quit;
                Excel.Disconnect;
            end;


            showmessage('Archivo Creado Exitosamente');
        end;

        close;
  end;
end;


procedure TCierrePeriodo.Button1Click(Sender: TObject);
begin
Application.HelpJump('cierre_periodo');
end;

function VerificaDatos:boolean;
begin
  VerificaDatos:=true;
  with ModuloBD.qvacia do begin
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




procedure TCierrePeriodo.GrabarClick(Sender: TObject);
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

     
        with Query do begin
            sql.clear;
            sql.add('delete from RptCierreTmp');
            execsql;
        end;

        for i:=1 to sgrid.rowcount -2 do
        begin
                s:='insert into rptcierretmp (cod_art, nombre,unidad,cod_bod,Nom_bod,s_actual,s_final,nombre_grupo)'
                +' values ('
                + sgrid.cells[0,i]+',"'
                + sgrid.cells[1,i]+'","'
                + sgrid.cells[2,i]+'",'
                + sgrid.cells[3,i]+',"'
                + sgrid.cells[4,i]+'",'
                + FloatToStr(StrTofloat(sgrid.Cells[7,i]))+','
                + sgrid.cells[6,i]+','
                +'"'+sgrid.cells[8,i]+'")';
                PQuery(ModuloBD.qvacia2,s,'e','Cierre Periodo:Actualiza Stock Bodega');
        end;
        //ShowMessage('Registros Guardados...');
  rptcierre.close;
  hide;
  cierreperiodo.close;
end;

procedure TCierrePeriodo.LimpiaGrilla(grilla:TStringGrid);
var i:integer;
Begin

  For i:=0 to grilla.rowcount-1 do
   grilla.Rows[i].clear;

  grilla.RowCount:=0;
end;


procedure TCierrePeriodo.CargarClick(Sender: TObject);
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

     Q1.SQL.Clear;
     Q1.SQL.Add('select valor FROM parametro WHERE codigo=8');
     Q1.open;

     MuestraActual:=false;
     If not Q1.Eof then begin
       If Q1.FieldByName('valor').asinteger=1 then MuestraActual:=true;
     end;

     { //comentado ... se cambio la estructura   09/04/2008

        sgrid.RowCount:=2;
        sgrid.Cells[0,1]:='';
        sgrid.Cells[1,1]:='';
        sgrid.Cells[2,1]:='';
        sgrid.Cells[3,1]:='';
        sgrid.Cells[4,1]:='';
        sgrid.Cells[5,1]:='';
        sgrid.Cells[6,1]:='';
        sgrid.Cells[7,1]:='';

        Q1.sql.clear;
        s:=' SELECT `articulo`.`ID_ARTICULO` AS `id_articulo`, `articulo`.`NOMBRE` AS `nombre_art`, `unidad`.`NOMBRE` AS `nombre_unidad`,'
          +' `stock_bodega`.`ID_BODEGA` AS `id_bodega`, `bodega`.`NOMBRE` AS `nombre_bodega` '
          +' FROM `articulo` ,  `unidad` Inner Join `conversion_unid` ON `conversion_unid`.`ID_UNID_INVENTARIO` = `unidad`.`ID_UNIDAD` AND `articulo`.`ID_ARTICULO` = `conversion_unid`.`ID_ARTICULO`'
          +' Inner Join `stock_bodega` ON `articulo`.`ID_ARTICULO` = `stock_bodega`.`ID_ARTICULO`'
          +'  Inner Join `bodega` ON `stock_bodega`.`ID_BODEGA` = `bodega`.`ID_BODEGA`'
          +' WHERE `articulo`.`activo` =  1 ORDER BY `nombre_art` ASC';
        Q1.sql.Add(s);
        Q1.Open;

        While not Q1.eof do begin
          Q2.sql.clear;
          s:=' SELECT cod_art, cod_bod from rptcierretmp '
            +' WHERE cod_art = '+Q1.fieldbyname('id_articulo').asstring+' and '
            +' cod_bod='+Q1.fieldbyname('id_bodega').asstring;
          Q2.sql.Add(s);
          Q2.Open;

          If Q2.eof then begin  // no existe el articulo

            Q2.sql.clear;
            s:=' SELECT cantidad as stock from stock_bodega '
              +' WHERE id_articulo = '+Q1.fieldbyname('id_articulo').asstring+' and '
              +' id_bodega ='+Q1.fieldbyname('id_bodega').asstring;
            Q2.sql.Add(s);
            Q2.Open;

            If not Q2.eof then
              If trim(Q2.fieldbyname('stock').asstring)<> '' then
                stock:=Q2.fieldbyname('stock').asstring
              else
                stock:='0'
            else
              stock:='0';


            Q2.sql.clear;
            s:=' insert into rptcierretmp (cod_art, nombre, unidad, cod_bod, s_actual, s_final, nom_bod) '
              +' VALUES ('
              +Q1.fieldbyname('id_articulo').asstring+','
              +'"'+Q1.fieldbyname('nombre_art').asstring+'",'
              +'"'+Q1.fieldbyname('nombre_unidad').asstring+'",'
              +Q1.fieldbyname('id_bodega').asstring+','
              +'0,'
              +'"'+stock+'",'
              +'"'+Q1.fieldbyname('nombre_bodega').asstring+'")';

            Q2.sql.Add(s);
            Q2.execsql;
          end;

          Q1.next;
        end;

        }//Fin comentario 09/04/2008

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
       // ShowMessage('Registros Cargados...');
  end;
end;

procedure TCierrePeriodo.FormCreate(Sender: TObject);
begin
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
  CierrePeriodo.ClientHeight:=689;
  CierrePeriodo.ClientWidth:=922;

end;

procedure TCierrePeriodo.CbArtACtivoClick(Sender: TObject);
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
        +' Stock_Bodega S,Bodega B where a.nombre like "'+cbarticulo.Text+'%" and '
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

     CierrePeriodo.sgrid.Row:=1;
     CierrePeriodo.sgrid.Col:=4;
     CierrePeriodo.fecha.date:=date;
     CierrePeriodo.sgrid.Rowcount:=2;
     CierrePeriodo.sgrid.editormode:=false;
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
     CierrePeriodo.sgrid.Rows[0]:=fila;
     fila.free;


     CierrePeriodo.Q1.SQL.Clear;
     CierrePeriodo.Q1.SQL.Add('select valor FROM parametro WHERE codigo=8');
     CierrePeriodo.Q1.open;

     MuestraActual:=false;
     If not CierrePeriodo.Q1.Eof then begin
       If CierrePeriodo.Q1.FieldByName('valor').asinteger=1 then MuestraActual:=true;
     end;

     ModuloBD.qvacia.sql.clear;
     ModuloBD.qvacia.sql.add(Consulta);
     ModuloBD.qvacia.open;

     while not ModuloBD.qvacia.Eof do begin
           fila := TStringList.Create;
           with fila do begin
             Add(ModuloBD.qvacia.fieldbyname('cod_art').AsString);
             Add(ModuloBD.qvacia.fieldbyname('Nombre').AsString);
             Add(ModuloBD.qvacia.fieldbyname('Unidad').AsString);
             Add(ModuloBD.qvacia.fieldbyname('Cod_bod').AsString);
             Add(ModuloBD.qvacia.fieldbyname('Nom_bod').AsString);
             If MuestraActual then
               Add(Format('%12.2f', [ModuloBD.qvacia.fieldbyname('S_actual').Asfloat]))
             else
               Add('-');
             Add(ModuloBD.qvacia.fieldbyname('S_final').AsString);
             Add(ModuloBD.qvacia.fieldbyname('S_actual').AsString);

           end;
           CierrePeriodo.sgrid.Rows[i]:=fila;
           CierrePeriodo.sgrid.Rowcount:=CierrePeriodo.sgrid.Rowcount+1;
           i:=i+1;
           fila.free;

           ModuloBD.qvacia.Next;

     end;

end;

procedure TCierrePeriodo.rptcierreAfterCancel(DataSet: TDataSet);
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
    if (strtoint(Cierreperiodo.sgrid.cells[0,i])=id_articulo) then
        total:=total+strtofloat(Cierreperiodo.sgrid.cells[6,i]);
 SaldoArtAnt:=total;
end;

procedure TCierrePeriodo.cbarticulo_exChange(Sender: TObject);
var s:string;
    id_articulo:integer;
    found:boolean;
begin
  s:='select * from articulo where nombre="'+cbarticulo.text+'"';
  PQuery(ModuloBD.qvacia,s,'o','Cierre Periodo:Actualiza Articulo');
  if not ModuloBD.qvacia.eof then begin
    id_articulo:=ModuloBD.qvacia.fieldbyname('id_articulo').asInteger;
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

procedure TCierrePeriodo.SiguienteClick(Sender: TObject);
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

procedure TCierrePeriodo.cbarticuloKeyPress(Sender: TObject;
  var Key: Char);
var  s:string;
    id_articulo:integer;
    found:boolean;
begin
  s:='select * from articulo where nombre="'+cbarticulo.text+'"';
  PQuery(ModuloBD.qvacia,s,'o','Cierre Periodo:Actualiza Articulo');
  if not ModuloBD.qvacia.eof then begin
    id_articulo:=ModuloBD.qvacia.fieldbyname('id_articulo').asInteger;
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

procedure TCierrePeriodo.Button2Click(Sender: TObject);
var
   s,hasta,desde,id_articulo_prod,nombre_articulo:string;
   abrev_prod,inv_inicial_prod,uso_ideal_recetas,inv_final_prod:string;
   total_prod,total_uso_ideal_prod:string;
   id_articulo,periodo:integer;
   consumos_directos:real;

begin
  s:='SELECT valor FROM parametro WHERE codigo=75';
  PQuery(modulobd.qVacia,s,'o','SetParametros');
  If not modulobd.qVacia.Eof then
    If modulobd.qVacia.FieldByName('valor').asinteger=1 then
         USA_BODEGA_EXTERNA:=True
    else
         USA_BODEGA_EXTERNA:=False;

Application.CreateForm(TFrmRptCierre,FrmRptCierre);
FrmRptCierre.Query1.Active:=true;

if USA_BODEGA_EXTERNA then begin
   FrmRptCierre.QRLabel39.Caption:='Transfer OUT';
   FrmRptCierre.QRExpr31.Expression:='Query1.transferout';
   FrmRptCierre.QRLabel22.Caption:='Costo Transfer OUT';
   FrmRptCierre.QRExpr22.Expression:='Query1.costo * (Query1.transferout)';
   FrmRptCierre.QRExpr32.Expression:='Sum(Query1.costo * (Query1.transferout))';
   FrmRptCierre.QRExpr33.Expression:='Sum(Query1.costo * (Query1.transferout))';
   FrmRptCierre.QRExpr34.Expression:='Sum(Query1.costo * (Query1.transferout))';
end;


FrmRptCierre.qrcierre.preview;

end;

procedure TCierrePeriodo.txt_barticuloChange(Sender: TObject);
var
   vConsulta:string;
begin
  vConsulta:='select * from rptcierretmp where nombre like "'+txt_barticulo.Text+'%"';
  PListaArtInventario(vConsulta);

end;

procedure TCierrePeriodo.sgridKeyPress(Sender: TObject; var Key: Char);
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
            PQuery(ModuloBD.qvacia3,s,'e','Update rptcierretmp');

            if ChkCodigoBarra.Checked then
                TxtCodigo.SetFocus;
     end;


end;

procedure TCierrePeriodo.sgridKeyDown(Sender: TObject; var Key: Word;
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
        PQuery(ModuloBD.qvacia3,s,'e','Update rptcierretmp');
    end;

end;

procedure TCierrePeriodo.Chk_a_ceroClick(Sender: TObject);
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
        +'where a.login = "'+Trim(Operador)+'" and a.id_perfil = b.id_perfil '
        +'and b.id_perfil = c.id_perfil  and c.id_privilegio = 150';
      PQuery(ModuloBd.QVacia,s,'o','Consulta id_perfil');
      if not ModuloBD.qVacia.Eof then begin
          if MessageDlg('Esta seguro que desea dejar el Stock Final en 0?',
                         mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
                 Id_operador:=ModuloBD.qVacia.FieldbyName('id_operador').asstring;
                 s:='update rptcierretmp set s_final=0';
                 PQuery(ModuloBd.QVacia,s,'e','Llevando los Stock Final a Cero, en el CP');

                 s:='Insert Into Operador_Transaccion (id_operador,login,id_tipo_registro,fecha,observacion,hora) '
                   +'Values ('
                   +Id_operador+',"'
                   +Operador+'",30,"'
                   +DateToStr(date())+'",'
                   +'"Lleva el Stock Final del Cierre de Periodo a Cero","'
                   +TimeToStr(time())+'")';
                 PQuery(ModuloBd.QVacia,s,'e','Registrando en Operador Transaccion');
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

procedure TCierrePeriodo.Bt_GeneraListadoClick(Sender: TObject);
const
  xlCellTypeLastCell = $0000000B;

Var
    XLApp: OLEVariant;
    s,MaxPeriodo,NomLocal,linea:string;
    fila:integer;
begin

{
       GeneraArchivoMontanaCompras;
       ShowMessage('Listo');
       Exit;
}
      //Periodo Actual
      s:='select max(id_periodo) as maximo from periodo';
      PQuery(Q1,s,'o','Max Periodo');
      MaxPeriodo:=Q1.FieldByName('maximo').AsString;

      //Nombre Local
      s:='select nombre from conf_sistema';
      PQuery(Q1,s,'o','Nombre del Local');
      NomLocal:=Q1.FieldByName('nombre').AsString;

      //s:='select cod_art, nombre, unidad, cod_bod, nom_bod, s_final from rptcierretmp order by cod_art, nom_bod';
      //SE MANTIENE EL ORDEN DE LA GRILLA QUE APARECE EN PANTALLA, PARA GENERAR EL EXCEL
      s:='select cod_art, nombre, unidad, cod_bod, nom_bod, s_final,nombre_grupo from rptcierretmp';
      PQuery(Q1,s,'o','Generando Excel para Toma de Inventario');
      if Q1.RecordCount > 0 then begin
           //Generar el encabezado del archivo excel, para obtener el stock actual
           XLApp := CreateOleObject('Excel.Application');
           XLApp.Visible := False;
           XLApp.Workbooks.Open(ExtractFilePath(ParamStr(0)) + 'StockActual.xls');

           XLApp.Cells.Item[1, 1] := 'LISTADO TOMA DE INVENTARIO';
           XLApp.Cells.Item[2, 1] := UpperCase(NomLocal);
           XLApp.Cells.Item[3, 1] := 'Periodo Actual:'+MaxPeriodo;
           XLApp.Cells.Item[4, 1] := 'Fecha: '+ DateToStr(date);

           XLApp.Cells.Item[6, 1] := 'CODIGO ARTICULO';
           XLApp.Cells.Item[6, 2] := 'NOMBRE ARTICULO';
           XLApp.Cells.Item[6, 3] := 'UNIDAD';
           XLApp.Cells.Item[6, 4] := 'NOMBRE GRUPO';
           XLApp.Cells.Item[6, 5] := 'CODIGO BODEGA';
           XLApp.Cells.Item[6, 6] := 'NOMBRE BODEGA';
           XLApp.Cells.Item[6, 7] := 'STOCK FINAL';



           linea := '---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
           XLApp.Cells.Item[7, 1] := linea;

      end
      else begin
          ShowMessage('No hay datos para generar el archivo excel');
          Exit;
      end;
      fila:=8;
      While not Q1.Eof do begin
           XLApp.Cells.Item[fila, 1] := Q1.FieldByName('cod_art').AsString;
           XLApp.Cells.Item[fila, 2] := Q1.FieldByName('nombre').AsString;
           XLApp.Cells.Item[fila, 3] := Q1.FieldByName('unidad').AsString;
           XLApp.Cells.Item[fila, 4] := Q1.FieldByName('nombre_grupo').AsString;
           XLApp.Cells.Item[fila, 5] := Q1.FieldByName('cod_bod').AsString;
           XLApp.Cells.Item[fila, 6] := Q1.FieldByName('nom_bod').AsString;
           XLApp.Cells.Item[fila, 7] := Q1.FieldByName('s_final').AsFloat;

           Q1.Next;
           fila:=fila+1;
      end;
      XLApp.Visible := True;

      XLApp.Quit;
end;

procedure TCierrePeriodo.bt_testClick(Sender: TObject);
var
    Hoja,Hoja2:_WorkSheet;
    color:OleVariant;
    NombreLocal,DireccionLocal,TelefonoLocal:string;
    Fila:integer;
    UsoReal,DiferenciaInventario,UsoIdealTotal,UsoRealUI:real;
    CostoInvInicial,CostoCompras,CostoConsumos:real;
    CostoInvFinal,CostoUso:real;
    SumaCosto,SumaInvInicial,SumaCompras,SumaConsumo:real;
    SumaInvFinal,SumaUso:real;
    DestinoFile,s:string;
    periodo:integer;
begin

periodo:=11;
            s:='select nombre, direccion,telefono from conf_sistema';
            PQuery(Q1,s,'o','seleccionando datos del local');
            NombreLocal:=Q1.fieldbyname('nombre').asstring;
            DireccionLocal:=Q1.fieldbyname('direccion').asstring;
            TelefonoLocal:=Q1.fieldbyname('telefono').asstring;

            // Abrimos excel
            Excel.Connect;

            // Creamos un nuevo libro con tres hojas (predeterminado)
            Excel.Workbooks.Add( NULL, 0 );

            // Apuntamos a la primera hoja y le cambiamos el nombre
            Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
            Hoja.Name := 'Ventas';

            //Generar el encabezado del archivo excel y determino propiedades gráficas
            Hoja.Cells.Item[1, 1] := NombreLocal;
            Hoja.Range['A1','B1'].MergeCells := True;
            Hoja.Range['A1','B1'].Font.Bold := True;
            Hoja.Range['A1','B1'].Font.Color := clBlack;
            Hoja.Range['A1','B1'].Borders.Color := clBlack;
            Hoja.Range['A1','B1'].Interior.Color := clMoneyGreen;//clLime;

            Hoja.Cells.Item[2, 1] := 'Dirección: '+DireccionLocal;
            Hoja.Range['A2','B2'].MergeCells := True;
            Hoja.Range['A2','B2'].Font.Bold := True;
            Hoja.Range['A2','B2'].Font.Color := clBlack;
            Hoja.Range['A2','B2'].Borders.Color := clBlack;
            Hoja.Range['A2','B2'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[3, 1] := 'Telefono: '+TelefonoLocal;
            Hoja.Range['A3','B3'].MergeCells := True;
            Hoja.Range['A3','B3'].Font.Bold := True;
            Hoja.Range['A3','B3'].Font.Color := clBlack;
            Hoja.Range['A3','B3'].Borders.Color := clBlack;
            Hoja.Range['A3','B3'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[4, 1] := 'Fecha: '+DatetoStr(Date);
            Hoja.Range['A4','B4'].MergeCells := True;
            Hoja.Range['A4','B4'].Font.Bold := True;
            Hoja.Range['A4','B4'].Font.Color := clBlack;
            Hoja.Range['A4','B4'].Borders.Color := clBlack;
            Hoja.Range['A4','B4'].Interior.Color := clMoneyGreen;

            //ENCABEZADOS DE LOS DATOS
            Hoja.Cells.Item[6, 1] := 'Código';
            Hoja.Range['A6','A6'].Font.Bold := True;
            Hoja.Range['A6','A6'].Font.Color := clBlack;
            Hoja.Range['A6','A6'].Borders.Color := clBlack;
            Hoja.Range['A6','A6'].Interior.Color := clMoneyGreen;
            Hoja.Range['A6','A6'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[6, 2] := 'Nombre Articulo';
            Hoja.Range['B6','B6'].Font.Bold := True;
            Hoja.Range['B6','B6'].Font.Color := clBlack;
            Hoja.Range['B6','B6'].Borders.Color := clBlack;
            Hoja.Range['B6','B6'].Interior.Color := clMoneyGreen;
            Hoja.Range['B6','B6'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[6, 3] := 'Nombre Grupo';
            Hoja.Range['C6','C6'].Font.Bold := True;
            Hoja.Range['C6','C6'].Font.Color := clBlack;
            Hoja.Range['C6','C6'].Borders.Color := clBlack;
            Hoja.Range['C6','C6'].Interior.Color := clMoneyGreen;
            Hoja.Range['C6','C6'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[6, 4] := 'Unidad Inv';
            Hoja.Range['D6','D6'].Font.Bold := True;
            Hoja.Range['D6','D6'].Font.Color := clBlack;
            Hoja.Range['D6','D6'].Borders.Color := clBlack;
            Hoja.Range['D6','D6'].Interior.Color := clMoneyGreen;
            Hoja.Range['D6','D6'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[6, 5] := 'Inv Inicial';
            Hoja.Range['E6','E6'].Font.Bold := True;
            Hoja.Range['E6','E6'].Font.Color := clBlack;
            Hoja.Range['E6','E6'].Borders.Color := clBlack;
            Hoja.Range['E6','E6'].Interior.Color := clMoneyGreen;
            Hoja.Range['E6','E6'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[6, 6] := 'Compras (Unid Inv)';
            Hoja.Range['F6','F6'].Font.Bold := True;
            Hoja.Range['F6','F6'].Font.Color := clBlack;
            Hoja.Range['F6','F6'].Borders.Color := clBlack;
            Hoja.Range['F6','F6'].Interior.Color := clMoneyGreen;
            Hoja.Range['F6','F6'].HorizontalAlignment := xlCenter;
            Hoja.Range['F6','F6'].WrapText := True;

            Hoja.Cells.Item[6, 7] := 'Consumos';
            Hoja.Range['G6','G6'].Font.Bold := True;
            Hoja.Range['G6','G6'].Font.Color := clBlack;
            Hoja.Range['G6','G6'].Borders.Color := clBlack;
            Hoja.Range['G6','G6'].Interior.Color := clMoneyGreen;
            Hoja.Range['G6','G6'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[6, 8] := 'Inv Final';
            Hoja.Range['H6','H6'].Font.Bold := True;
            Hoja.Range['H6','H6'].Font.Color := clBlack;
            Hoja.Range['H6','H6'].Borders.Color := clBlack;
            Hoja.Range['H6','H6'].Interior.Color := clMoneyGreen;
            Hoja.Range['H6','H6'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[6, 9] := 'Uso Ideal (Unid Inv)';
            Hoja.Range['I6','I6'].Font.Bold := True;
            Hoja.Range['I6','I6'].Font.Color := clBlack;
            Hoja.Range['I6','I6'].Borders.Color := clBlack;
            Hoja.Range['I6','I6'].Interior.Color := clMoneyGreen;
            Hoja.Range['I6','I6'].HorizontalAlignment := xlCenter;
            Hoja.Range['I6','I6'].WrapText := True;

            Hoja.Cells.Item[6, 10] := 'Uso Real (Unid Inv)';
            Hoja.Range['J6','J6'].Font.Bold := True;
            Hoja.Range['J6','J6'].Font.Color := clBlack;
            Hoja.Range['J6','J6'].Borders.Color := clBlack;
            Hoja.Range['J6','J6'].Interior.Color := clMoneyGreen;
            Hoja.Range['J6','J6'].HorizontalAlignment := xlCenter;
            Hoja.Range['J6','J6'].WrapText := True;

            Hoja.Cells.Item[6, 11] := 'Diferencia Inventario';
            Hoja.Range['K6','K6'].Font.Bold := True;
            Hoja.Range['K6','K6'].Font.Color := clBlack;
            Hoja.Range['K6','K6'].Borders.Color := clBlack;
            Hoja.Range['K6','K6'].Interior.Color := clMoneyGreen;
            Hoja.Range['K6','K6'].HorizontalAlignment := xlCenter;
            Hoja.Range['K6','K6'].WrapText := True;

            Hoja.Cells.Item[6, 12] := 'Costo Unitario';
            Hoja.Range['L6','L6'].Font.Bold := True;
            Hoja.Range['L6','L6'].Font.Color := clBlack;
            Hoja.Range['L6','L6'].Borders.Color := clBlack;
            Hoja.Range['L6','L6'].Interior.Color := clMoneyGreen;
            Hoja.Range['L6','L6'].HorizontalAlignment := xlCenter;
            Hoja.Range['L6','L6'].WrapText := True;

            Hoja.Cells.Item[6, 13] := 'Costo Inv Inicial';
            Hoja.Range['M6','M6'].Font.Bold := True;
            Hoja.Range['M6','M6'].Font.Color := clBlack;
            Hoja.Range['M6','M6'].Borders.Color := clBlack;
            Hoja.Range['M6','M6'].Interior.Color := clMoneyGreen;
            Hoja.Range['M6','M6'].HorizontalAlignment := xlCenter;
            Hoja.Range['M6','M6'].WrapText := True;

            Hoja.Cells.Item[6, 14] := 'Costo Compras';
            Hoja.Range['N6','N6'].Font.Bold := True;
            Hoja.Range['N6','N6'].Font.Color := clBlack;
            Hoja.Range['N6','N6'].Borders.Color := clBlack;
            Hoja.Range['N6','N6'].Interior.Color := clMoneyGreen;
            Hoja.Range['N6','N6'].HorizontalAlignment := xlCenter;
            Hoja.Range['N6','N6'].WrapText := True;

            Hoja.Cells.Item[6, 15] := 'Costo Consumo';
            Hoja.Range['O6','O6'].Font.Bold := True;
            Hoja.Range['O6','O6'].Font.Color := clBlack;
            Hoja.Range['O6','O6'].Borders.Color := clBlack;
            Hoja.Range['O6','O6'].Interior.Color := clMoneyGreen;
            Hoja.Range['O6','O6'].HorizontalAlignment := xlCenter;
            Hoja.Range['O6','O6'].WrapText := True;

            Hoja.Cells.Item[6, 16] := 'Costo Inv Final';
            Hoja.Range['P6','P6'].Font.Bold := True;
            Hoja.Range['P6','P6'].Font.Color := clBlack;
            Hoja.Range['P6','P6'].Borders.Color := clBlack;
            Hoja.Range['P6','P6'].Interior.Color := clMoneyGreen;
            Hoja.Range['P6','P6'].HorizontalAlignment := xlCenter;
            Hoja.Range['P6','P6'].WrapText := True;

            Hoja.Cells.Item[6, 17] := 'Costo Uso';
            Hoja.Range['Q6','Q6'].Font.Bold := True;
            Hoja.Range['Q6','Q6'].Font.Color := clBlack;
            Hoja.Range['Q6','Q6'].Borders.Color := clBlack;
            Hoja.Range['Q6','Q6'].Interior.Color := clMoneyGreen;
            Hoja.Range['Q6','Q6'].HorizontalAlignment := xlCenter;


            //Determinamos los anchos de columnas
            Hoja.Range['A1','A1'].ColumnWidth:= 10;
            Hoja.Range['B1','B1'].ColumnWidth:= 40;
            Hoja.Range['C1','C1'].ColumnWidth:= 30;
            Hoja.Range['D1','D1'].ColumnWidth:= 12;
            Hoja.Range['E1','E1'].ColumnWidth:= 10;
            Hoja.Range['F1','F1'].ColumnWidth:= 12;
            Hoja.Range['G1','G1'].ColumnWidth:= 12;
            Hoja.Range['H1','H1'].ColumnWidth:= 12;
            Hoja.Range['I1','I1'].ColumnWidth:= 12;
            Hoja.Range['J1','J1'].ColumnWidth:= 12;
            Hoja.Range['K1','K1'].ColumnWidth:= 12;
            Hoja.Range['L1','L1'].ColumnWidth:= 12;
            Hoja.Range['M1','M1'].ColumnWidth:= 12;
            Hoja.Range['N1','N1'].ColumnWidth:= 12;
            Hoja.Range['O1','O1'].ColumnWidth:= 12;
            Hoja.Range['P1','P1'].ColumnWidth:= 12;
            Hoja.Range['Q1','Q1'].ColumnWidth:= 12;

            s:='Select d.id_articulo, d.nombre, sventas, t.sinicial,t.sfinal,t.consumo_directo,transferOut,u.abrev, '
                  +'c.invxcompra,c.recetaxinv, scompras,d.precio,ga.nombre as grupo,ga.id_grupoMayor,gm.nombre as grupoMayor, '
                  +'d.impuesto2, d.costoini_anterior,t.costo,t.costoini '
                  +'from RptStockPer t, articulo d, conversion_unid c, unidad u, grupo_articulos ga, grupomayor gm '
                  +'where d.id_articulo=t.id_articulo and u.id_unidad=c.id_unid_inventario and '
                  +'c.id_articulo=d.id_articulo and ga.id_grupo=d.id_grupo and '
                  +'gm.id_grupomayor=ga.id_grupoMayor '
                  +'and t.id_periodo='+InttoStr(periodo)
                  +' and d.id_receta IS NULL '
                  +'order by grupoMayor,grupo,nombre';
            PQuery(Q1,s,'o','');
            Fila:=7;
            SumaCosto:=0;
            SumaInvInicial:=0;
            SumaCompras:=0;
            SumaConsumo:=0;
            SumaInvFinal:=0;
            SumaUso:=0;
            while Not(Q1.Eof) do begin

                  UsoReal:=Q1.FieldByName('sinicial').AsFloat + Q1.FieldByName('scompras').AsFloat - Q1.FieldByName('sfinal').AsFloat - Q1.FieldByName('consumo_directo').AsFloat;
                  DiferenciaInventario:=Q1.FieldByName('sventas').AsFloat - UsoReal;

                  CostoInvInicial:=Q1.FieldByName('costoini').AsFloat * Q1.FieldByName('sinicial').AsFloat;{Query1.costoini * Query1.sinicial}
                  CostoCompras:=Q1.FieldByName('costo').AsFloat * Q1.FieldByName('scompras').AsFloat;{Query1.costo * (Query1.scompras)}
                  CostoConsumos:=Q1.FieldByName('costo').AsFloat * Q1.FieldByName('consumo_directo').AsFloat;{Query1.costo * (Query1.consumo_directo)}
                  CostoInvFinal:=Q1.FieldByName('costo').AsFloat * Q1.FieldByName('sfinal').AsFloat;{Query1.costo * Query1.sfinal}
                  CostoUso:=Q1.FieldByName('costo').AsFloat * (Q1.FieldByName('sinicial').AsFloat + Q1.FieldByName('scompras').AsFloat - Q1.FieldByName('sfinal').AsFloat);{Query1.costo * (Query1.sinicial + Query1.scompras - Query1.sfinal)}

                  SumaCosto:=Q1.FieldByName('costo').AsFloat + SumaCosto;
                  SumaInvInicial:=CostoInvInicial + SumaInvInicial;
                  SumaCompras:=CostoCompras + SumaCompras;
                  SumaConsumo:=CostoConsumos + SumaConsumo;
                  SumaInvFinal:=CostoInvFinal + SumaInvFinal;
                  SumaUso:=CostoUso + SumaUso;

                  if (fila mod 2)=0 then
                      color:=clWhite
                  else
                      color:=clSilver;

                  Hoja.Cells.Item[fila, 1] := Q1.FieldByName('id_articulo').AsString;
                  Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 2] := Q1.FieldByName('nombre').AsString;
                  Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 3] := Q1.FieldByName('grupo').AsString;
                  Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 4] := Q1.FieldByName('abrev').AsString;
                  Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 5] := Q1.FieldByName('sinicial').AsString;
                  Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 6] := Q1.FieldByName('scompras').AsString;
                  Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 7] := Q1.FieldByName('consumo_directo').AsString;
                  Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 8] := Q1.FieldByName('sfinal').AsString;
                  Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 9] := Q1.FieldByName('sventas').AsString;
                  Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 10] := FloatToStr(UsoReal);
                  Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 11] := DiferenciaInventario;
                  Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 12] := Format('%12.2f', [Q1.FieldByName('costo').AsFloat]);
                  Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 13] :=Format('%12.2f', [CostoInvInicial]);
                  Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 14] := Format('%12.2f', [CostoCompras]);
                  Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 15] := Format('%12.2f', [CostoConsumos]);
                  Hoja.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 16] := Format('%12.2f', [CostoInvFinal]);
                  Hoja.Range['P'+inttostr(fila),'P'+inttostr(fila)].Interior.Color := color;
                  Hoja.Cells.Item[fila, 17] := Format('%12.2f', [CostoUso]);
                  Hoja.Range['Q'+inttostr(fila),'Q'+inttostr(fila)].Interior.Color := color;


                  Q1.Next;
                  Fila:=Fila+1;
            end;

            Fila:=Fila+1;
            Hoja.Cells.Item[fila, 1] := 'TOTALES';
            Hoja.Cells.Item[fila, 12] := Format('%12.2f', [SumaCosto]);
            Hoja.Cells.Item[fila, 13] := Format('%12.2f', [SumaInvInicial]);
            Hoja.Cells.Item[fila, 14] := Format('%12.2f', [SumaCompras]);
            Hoja.Cells.Item[fila, 15] := Format('%12.2f', [SumaConsumo]);
            Hoja.Cells.Item[fila, 16] := Format('%12.2f', [SumaInvFinal]);
            Hoja.Cells.Item[fila, 17] := Format('%12.2f', [SumaUso]);

            //Lo primero que hacemos antes de salir es guardarlo
            SaveDialog1.FileName:='Cierre_de_Periodo_'+DatetoStr(Date)+'.xls';
            FormatSettings.ShortDateFormat:='yyyymmdd';
            if SaveDialog1.Execute then
                  DestinoFile:=SaveDialog1.FileName;

            //Excel.ActiveWorkbook.SaveAs( ExtractFilePath( Application.ExeName ) + 'Cierre_de_Periodo_'+DatetoStr(Date)+'.xls',
            Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                         EmptyParam, EmptyParam, EmptyParam,
                                         EmptyParam, EmptyParam, xlNoChange,
                                         EmptyParam, EmptyParam, EmptyParam,
                                         EmptyParam, EmptyParam, 0);

            Excel.Quit;
            Excel.Disconnect;


                // Abrimos excel
                Excel.Connect;

                // Creamos un nuevo libro con tres hojas (predeterminado)
                Excel.Workbooks.Add( NULL, 0 );

                // Apuntamos a la primera hoja y le cambiamos el nombre
                Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
                Hoja.Name := 'Producción Art.Elaborados';

                //Generar el encabezado del archivo excel y determino propiedades gráficas
                Hoja.Cells.Item[1, 1] := NombreLocal;
                Hoja.Range['A1','B1'].MergeCells := True;
                Hoja.Range['A1','B1'].Font.Bold := True;
                Hoja.Range['A1','B1'].Font.Color := clBlack;
                Hoja.Range['A1','B1'].Borders.Color := clBlack;
                Hoja.Range['A1','B1'].Interior.Color := clMoneyGreen;//clLime;

                Hoja.Cells.Item[2, 1] := 'Dirección: '+DireccionLocal;
                Hoja.Range['A2','B2'].MergeCells := True;
                Hoja.Range['A2','B2'].Font.Bold := True;
                Hoja.Range['A2','B2'].Font.Color := clBlack;
                Hoja.Range['A2','B2'].Borders.Color := clBlack;
                Hoja.Range['A2','B2'].Interior.Color := clMoneyGreen;

                Hoja.Cells.Item[3, 1] := 'Telefono: '+TelefonoLocal;
                Hoja.Range['A3','B3'].MergeCells := True;
                Hoja.Range['A3','B3'].Font.Bold := True;
                Hoja.Range['A3','B3'].Font.Color := clBlack;
                Hoja.Range['A3','B3'].Borders.Color := clBlack;
                Hoja.Range['A3','B3'].Interior.Color := clMoneyGreen;

                Hoja.Cells.Item[4, 1] := 'Fecha: '+DatetoStr(Date);
                Hoja.Range['A4','B4'].MergeCells := True;
                Hoja.Range['A4','B4'].Font.Bold := True;
                Hoja.Range['A4','B4'].Font.Color := clBlack;
                Hoja.Range['A4','B4'].Borders.Color := clBlack;
                Hoja.Range['A4','B4'].Interior.Color := clMoneyGreen;

                //ENCABEZADOS DE LOS DATOS
                Hoja.Cells.Item[6, 1] := 'Código';
                Hoja.Range['A6','A6'].Font.Bold := True;
                Hoja.Range['A6','A6'].Font.Color := clBlack;
                Hoja.Range['A6','A6'].Borders.Color := clBlack;
                Hoja.Range['A6','A6'].Interior.Color := clMoneyGreen;
                Hoja.Range['A6','A6'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[6, 2] := 'Nombre Articulo';
                Hoja.Range['B6','B6'].Font.Bold := True;
                Hoja.Range['B6','B6'].Font.Color := clBlack;
                Hoja.Range['B6','B6'].Borders.Color := clBlack;
                Hoja.Range['B6','B6'].Interior.Color := clMoneyGreen;
                Hoja.Range['B6','B6'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[6, 3] := 'Nombre Grupo';
                Hoja.Range['C6','C6'].Font.Bold := True;
                Hoja.Range['C6','C6'].Font.Color := clBlack;
                Hoja.Range['C6','C6'].Borders.Color := clBlack;
                Hoja.Range['C6','C6'].Interior.Color := clMoneyGreen;
                Hoja.Range['C6','C6'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[6, 4] := 'Unidad Inv';
                Hoja.Range['D6','D6'].Font.Bold := True;
                Hoja.Range['D6','D6'].Font.Color := clBlack;
                Hoja.Range['D6','D6'].Borders.Color := clBlack;
                Hoja.Range['D6','D6'].Interior.Color := clMoneyGreen;
                Hoja.Range['D6','D6'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[6, 5] := 'Inv Inicial';
                Hoja.Range['E6','E6'].Font.Bold := True;
                Hoja.Range['E6','E6'].Font.Color := clBlack;
                Hoja.Range['E6','E6'].Borders.Color := clBlack;
                Hoja.Range['E6','E6'].Interior.Color := clMoneyGreen;
                Hoja.Range['E6','E6'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[6, 6] := 'Consumos (U.I.)';
                Hoja.Range['F6','F6'].Font.Bold := True;
                Hoja.Range['F6','F6'].Font.Color := clBlack;
                Hoja.Range['F6','F6'].Borders.Color := clBlack;
                Hoja.Range['F6','F6'].Interior.Color := clMoneyGreen;
                Hoja.Range['F6','F6'].HorizontalAlignment := xlCenter;
                Hoja.Range['F6','F6'].WrapText := True;

                Hoja.Cells.Item[6, 7] := 'Producción (U.I.)';
                Hoja.Range['G6','G6'].Font.Bold := True;
                Hoja.Range['G6','G6'].Font.Color := clBlack;
                Hoja.Range['G6','G6'].Borders.Color := clBlack;
                Hoja.Range['G6','G6'].Interior.Color := clMoneyGreen;
                Hoja.Range['G6','G6'].HorizontalAlignment := xlCenter;
                Hoja.Range['G6','G6'].WrapText := True;

                Hoja.Cells.Item[6, 8] := 'Inv Final';
                Hoja.Range['H6','H6'].Font.Bold := True;
                Hoja.Range['H6','H6'].Font.Color := clBlack;
                Hoja.Range['H6','H6'].Borders.Color := clBlack;
                Hoja.Range['H6','H6'].Interior.Color := clMoneyGreen;
                Hoja.Range['H6','H6'].HorizontalAlignment := xlCenter;

                Hoja.Cells.Item[6, 9] := 'Uso Ideal Recetas';
                Hoja.Range['I6','I6'].Font.Bold := True;
                Hoja.Range['I6','I6'].Font.Color := clBlack;
                Hoja.Range['I6','I6'].Borders.Color := clBlack;
                Hoja.Range['I6','I6'].Interior.Color := clMoneyGreen;
                Hoja.Range['I6','I6'].HorizontalAlignment := xlCenter;
                Hoja.Range['I6','I6'].WrapText := True;

                Hoja.Cells.Item[6, 10] := 'Uso Ideal Producción';
                Hoja.Range['J6','J6'].Font.Bold := True;
                Hoja.Range['J6','J6'].Font.Color := clBlack;
                Hoja.Range['J6','J6'].Borders.Color := clBlack;
                Hoja.Range['J6','J6'].Interior.Color := clMoneyGreen;
                Hoja.Range['J6','J6'].HorizontalAlignment := xlCenter;
                Hoja.Range['J6','J6'].WrapText := True;

                Hoja.Cells.Item[6, 11] := 'Uso Ideal Total';
                Hoja.Range['K6','K6'].Font.Bold := True;
                Hoja.Range['K6','K6'].Font.Color := clBlack;
                Hoja.Range['K6','K6'].Borders.Color := clBlack;
                Hoja.Range['K6','K6'].Interior.Color := clMoneyGreen;
                Hoja.Range['K6','K6'].HorizontalAlignment := xlCenter;
                Hoja.Range['K6','K6'].WrapText := True;

                Hoja.Cells.Item[6, 12] := 'Uso Real (U.I.)';
                Hoja.Range['L6','L6'].Font.Bold := True;
                Hoja.Range['L6','L6'].Font.Color := clBlack;
                Hoja.Range['L6','L6'].Borders.Color := clBlack;
                Hoja.Range['L6','L6'].Interior.Color := clMoneyGreen;
                Hoja.Range['L6','L6'].HorizontalAlignment := xlCenter;
                Hoja.Range['L6','L6'].WrapText := True;

                Hoja.Cells.Item[6, 13] := 'Diferencia Inventario';
                Hoja.Range['M6','M6'].Font.Bold := True;
                Hoja.Range['M6','M6'].Font.Color := clBlack;
                Hoja.Range['M6','M6'].Borders.Color := clBlack;
                Hoja.Range['M6','M6'].Interior.Color := clMoneyGreen;
                Hoja.Range['M6','M6'].HorizontalAlignment := xlCenter;
                Hoja.Range['M6','M6'].WrapText := True;

                Hoja.Cells.Item[6, 14] := 'Costo Unitario';
                Hoja.Range['N6','N6'].Font.Bold := True;
                Hoja.Range['N6','N6'].Font.Color := clBlack;
                Hoja.Range['N6','N6'].Borders.Color := clBlack;
                Hoja.Range['N6','N6'].Interior.Color := clMoneyGreen;
                Hoja.Range['N6','N6'].HorizontalAlignment := xlCenter;
                Hoja.Range['N6','N6'].WrapText := True;

                Hoja.Cells.Item[6, 15] := 'Costo Inv Inicial';
                Hoja.Range['O6','O6'].Font.Bold := True;
                Hoja.Range['O6','O6'].Font.Color := clBlack;
                Hoja.Range['O6','O6'].Borders.Color := clBlack;
                Hoja.Range['O6','O6'].Interior.Color := clMoneyGreen;
                Hoja.Range['O6','O6'].HorizontalAlignment := xlCenter;
                Hoja.Range['O6','O6'].WrapText := True;

                Hoja.Cells.Item[6, 16] := 'Costo Inv Final';
                Hoja.Range['P6','P6'].Font.Bold := True;
                Hoja.Range['P6','P6'].Font.Color := clBlack;
                Hoja.Range['P6','P6'].Borders.Color := clBlack;
                Hoja.Range['P6','P6'].Interior.Color := clMoneyGreen;
                Hoja.Range['P6','P6'].HorizontalAlignment := xlCenter;
                Hoja.Range['P6','P6'].WrapText := True;


                //Determinamos los anchos de columnas
                Hoja.Range['A1','A1'].ColumnWidth:= 10;
                Hoja.Range['B1','B1'].ColumnWidth:= 40;
                Hoja.Range['C1','C1'].ColumnWidth:= 30;
                Hoja.Range['D1','D1'].ColumnWidth:= 12;
                Hoja.Range['E1','E1'].ColumnWidth:= 10;
                Hoja.Range['F1','F1'].ColumnWidth:= 12;
                Hoja.Range['G1','G1'].ColumnWidth:= 12;
                Hoja.Range['H1','H1'].ColumnWidth:= 12;
                Hoja.Range['I1','I1'].ColumnWidth:= 12;
                Hoja.Range['J1','J1'].ColumnWidth:= 12;
                Hoja.Range['K1','K1'].ColumnWidth:= 12;
                Hoja.Range['L1','L1'].ColumnWidth:= 12;
                Hoja.Range['M1','M1'].ColumnWidth:= 12;
                Hoja.Range['N1','N1'].ColumnWidth:= 12;
                Hoja.Range['O1','O1'].ColumnWidth:= 12;
                Hoja.Range['P1','P1'].ColumnWidth:= 12;

                s:='select a.id_articulo,a.nombre_articulo,a.abrev,a.inv_inicial,a.produccion,a.inv_final,'
                     +'a.uso_ideal_receta,a.uso_ideal_produccion,a.id_periodo,a.consumos,a.costo,'
                     +'b.nombre as grupo, b.id_grupomayor, c.nombre as grupomayor '
                     +'from rptprodper a, '
                     +'grupo_articulos b, '
                     +'grupomayor c, '
                     +'articulo d '
                     +'where a.id_articulo = d.id_articulo and d.id_grupo = b.id_grupo '
                     +'and b.id_grupomayor = c.id_grupomayor and a.id_periodo = '+InttoStr(periodo)
                     +' order by grupomayor,grupo,a.nombre_articulo';
                PQuery(Q1,s,'o','');
                Fila:=7;
                SumaInvInicial:=0;
                SumaInvFinal:=0;
                while Not(Q1.Eof) do begin
                    UsoIdealTotal:=Q1.FieldByName('uso_ideal_receta').AsFloat + Q1.FieldByName('uso_ideal_produccion').AsFloat;
                    UsoRealUI:=(Q1.FieldByName('inv_inicial').AsFloat + Q1.FieldByName('produccion').AsFloat)-Q1.FieldByName('inv_final').AsFloat;
                    DiferenciaInventario:=((Q1.FieldByName('inv_inicial').AsFloat + Q1.FieldByName('produccion').AsFloat)-Q1.FieldByName('inv_final').AsFloat) -(Q1.FieldByName('uso_ideal_receta').AsFloat + Q1.FieldByName('uso_ideal_produccion').AsFloat);
                    CostoInvInicial:=Q1.FieldByName('costo').AsFloat * Q1.FieldByName('inv_inicial').AsFloat;
                    CostoInvFinal:=Q1.FieldByName('costo').AsFloat * Q1.FieldByName('inv_final').AsFloat;

                    SumaInvInicial:=CostoInvInicial + SumaInvInicial;
                    SumaInvFinal:=CostoInvFinal + SumaInvFinal;

                    if (fila mod 2)=0 then
                        color:=clWhite
                    else
                        color:=clSilver;

                    Hoja.Cells.Item[fila, 1] := Q1.FieldByName('id_articulo').AsString;
                    Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 2] := Q1.FieldByName('nombre_articulo').AsString;
                    Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 3] := Q1.FieldByName('grupo').AsString;
                    Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 4] := Q1.FieldByName('abrev').AsString;
                    Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 5] := Q1.FieldByName('inv_inicial').AsString;
                    Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 6] := Q1.FieldByName('consumos').AsString;
                    Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 7] := Q1.FieldByName('produccion').AsString;
                    Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 8] := Q1.FieldByName('inv_final').AsString;
                    Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 9] := Q1.FieldByName('uso_ideal_receta').AsString;
                    Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 10] := Q1.FieldByName('uso_ideal_produccion').AsString;
                    Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 11] := FloatToStr(UsoIdealTotal);
                    Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 12] := FloatToStr(UsoRealUI);
                    Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 13] := FloatToStr(DiferenciaInventario);

                    Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 14] := Format('%12.2f', [Q1.FieldByName('costo').AsFloat]);
                    Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 15] := Format('%12.2f', [CostoInvInicial]);
                    Hoja.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color := color;
                    Hoja.Cells.Item[fila, 16] := Format('%12.2f', [CostoInvFinal]);
                    Hoja.Range['P'+inttostr(fila),'P'+inttostr(fila)].Interior.Color := color;

                    Q1.Next;
                    Fila:=Fila+1;
                end;
                Fila:=Fila+1;
                Hoja.Cells.Item[fila, 1] := 'TOTALES';
                Hoja.Cells.Item[fila, 15] := Format('%12.2f', [SumaInvInicial]);
                Hoja.Cells.Item[fila, 16] := Format('%12.2f', [SumaInvFinal]);

                //Lo primero que hacemos antes de salir es guardarlo
                SaveDialog1.FileName:='Cierre_de_Produccion_'+DatetoStr(Date)+'.xls';
                FormatSettings.ShortDateFormat:='yyyymmdd';
                if SaveDialog1.Execute then
                    DestinoFile:=SaveDialog1.FileName;

                //Excel.ActiveWorkbook.SaveAs( ExtractFilePath( Application.ExeName ) + 'Cierre_de_Periodo_'+DatetoStr(Date)+'.xls',
                Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                               EmptyParam, EmptyParam, EmptyParam,
                                               EmptyParam, EmptyParam, xlNoChange,
                                               EmptyParam, EmptyParam, EmptyParam,
                                               EmptyParam, EmptyParam, 0);

                Excel.Quit;
                Excel.Disconnect;

            showmessage('Archivo Creado Exitosamente');

end;

procedure TCierrePeriodo.Bt_CargaListadoClick(Sender: TObject);
const
  xlCellTypeLastCell = $0000000B;

var
    s,si,EmptyParam:string;
    i,Filas:integer;
    XLApp: OLEVariant;
    id_articulo,nombre_articulo,unidad,id_bodega,nombre_bodega,stock_final:string;
    Inserta:Boolean;
    nombre_grupo:string;
begin
  if Dialog1.execute then begin
       txt_archivo.text:=Dialog1.filename;

       //Elimino la RptCierreTmp
       s:='delete from rptcierretmp';
       PQuery(Q1,s,'e','Eliminando la tabla RptCierreTmp');

       //LimpiaGrilla(sgrid);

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
                     +'"'+nombre_articulo+'",'
                     +'"'+unidad+'",'
                     +id_bodega+','
                     +'"'+nombre_bodega+'",'
                     +stock_final+','
                     +stock_final+','
                     +'"'+nombre_grupo+'")';
                PQuery(Q1,s,'e','Insertando en RptCierreTmp');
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

procedure TCierrePeriodo.ChkCodigoBarraClick(Sender: TObject);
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

procedure TCierrePeriodo.txtCodigoKeyPress(Sender: TObject; var Key: Char);
var
    s:string;
begin
   if key = chr(13) then begin
      s:='select nombre from articulo where codigo_barra_uinventario = "'+TxtCodigo.Text+'"';
      PQuery(QBarra,s,'o','');

      if QBarra.FieldByName('nombre').AsString <> '' then begin
          s:='select * from rptcierretmp where nombre like "'+QBarra.FieldByName('nombre').AsString+'%"';
          PListaArtInventario(s);
      end
      else begin
          Application.Title:='REPORTES: Cierre de Periodo';
          ShowMessage('No Existe el código de barra en la base de datos.');
      end;
      Sgrid.Col:=6;
      TxtCodigo.Text:='';
      TxtCodigo.SetFocus;
   end;
end;


end.
