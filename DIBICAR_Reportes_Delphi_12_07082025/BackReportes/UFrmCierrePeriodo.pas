unit UFrmCierrePeriodo;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Grids, StdCtrls, ComCtrls, DMBD, Buttons, Db, DecGral, ExtCtrls,
   shared, System.IOUtils,
   qrextra, QRExport, qrprntr, quickrpt, DBCtrls, CheckLst, ufrmutilitarios,
   WinApi.ShellApi,
   DrLabel, ComObj, OleServer, Variants, FileCtrl, backup, jpeg,
   Vcl.Imaging.pngimage, ExcelXP, Excel2000, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Vcl.Menus, cxButtons, dxUIAClasses, dxGDIPlusClasses;

type
   TCierrePeriodo = class(TForm)
      sgrid: TStringGrid;
      Cancelar: TBitBtn;
      StatusBar1: TStatusBar;
      PBarPrincipal: TProgressBar;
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
      txt_idcierre: TEdit;
      titulo: TDRLabel;
      Button1: TButton;
      Bt_GeneraListado: TButton;
      Dialog1: TOpenDialog;
      txt_archivo: TEdit;
      GroupBox4: TGroupBox;
      ChkCodigoBarra: TCheckBox;
      lblCodigo: TLabel;
      txtCodigo: TEdit;
      Memo1: TMemo;
      fecha: TDateTimePicker;
      Label1: TLabel;
      GroupBox2: TGroupBox;
      Chk_a_cero: TCheckBox;
      bt_test: TButton;
      SaveDialog1: TSaveDialog;
      Image1: TImage;
      GrillaRptStockPer: TStringGrid;
      Excel: TExcelApplication;
    chk_excel: TCheckBox;
    chk_art_cero: TCheckBox;
    cxButton1: TcxButton;
      procedure FormActivate(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure sgridSelectCell(Sender: TObject; Col, Row: Integer;
       var CanSelect: Boolean);
      procedure CancelarClick(Sender: TObject);
      procedure AceptarClick(Sender: TObject);
      procedure Button1Click(Sender: TObject);
      function stotalarticulo(id: Integer): real;
      procedure FormCreate(Sender: TObject);
      procedure CbArtACtivoClick(Sender: TObject);
      procedure cbarticulo_exChange(Sender: TObject);
      Function LeTocaInventario(fecha: Tdate; articulo: Integer): Boolean;
      procedure Movimiento_DetMovArt(movi: string; i: Integer);
      procedure LimpiaGrilla(grilla: TStringGrid);
      procedure cbarticuloKeyPress(Sender: TObject; var Key: Char);
      procedure txt_barticuloChange(Sender: TObject);
      procedure sgridKeyPress(Sender: TObject; var Key: Char);
      procedure sgridKeyDown(Sender: TObject; var Key: Word;
       Shift: TShiftState);
      procedure Chk_a_ceroClick(Sender: TObject);
      procedure Bt_GeneraListadoClick(Sender: TObject);
      function EjecutaComando(ExecFile: PChar; TimeOut: Word;
       AllowKill: Boolean; Show: Boolean): Integer;
      Function FnExistenMovimientos: Integer;
      Function FnIdMov: Integer;
      procedure ChkCodigoBarraClick(Sender: TObject);
      procedure txtCodigoKeyPress(Sender: TObject; var Key: Char);
      Procedure GeneraArchivoMontanaCompras;
    procedure cxButton1Click(Sender: TObject);

   private
      { Private declarations }
   public
      { Public declarations }
      Parcial: Boolean;
      ExisteCierrePendiente: Boolean;
   end;

var
   CierrePeriodo: TCierrePeriodo;
   id_articulo, idx_art, gid_articulo, pagado: Integer;
   sfinal: real;

function VerificaDatos: Boolean;
procedure PListaArtInventario(Consulta: string);
function SaldoartAnt(id_articulo, fila: Integer): real;

implementation

uses UFrmRptCierre, ufrmmenu, Consts, Ufrmlogin, Udetmovarthist,
   FrmAlertaInvPausado, FrmAlertaPrimeraEtapa, UFrmFirma, UFrmArtNoPlanilla,
   FuncionesGenericasMethodo;

{$R *.DFM}



function TCierrePeriodo.stotalarticulo(id: Integer): real;
var
   j: Integer;
   total: real;
begin

   total := 0;

   for j := 1 to sgrid.RowCount - 2 do

   if   (strtoint(sgrid.cells[0, j]) = id)
   then total := total + strtofloat(sgrid.cells[6, j]);

   stotalarticulo := total;

end;

Function FnBuscaSInicialArtProducido(id_articulo, id_periodo: Integer): real;
Var
   s: string;
   SInicial: real;
begin

   s := 'select sinicial from rptstockper where id_articulo='+IntToStr(id_articulo)+' and id_periodo=' + IntToStr(id_periodo);
   PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando sinicial del periodo');

   if   ModuloBD.qSS2.Eof
   then SInicial := 0
   else SInicial := ModuloBD.qSS2.FieldByName('sinicial').AsFloat;

   Result := SInicial;

end;

Function FnBuscaUsoRecetaArtProducido(id_articulo, id_periodo: Integer): real;
Var
   s: string;
   Ventas: real;
begin

   s := 'select sventas from rptstockper where id_articulo='+IntToStr(id_articulo)+' and id_periodo=' + IntToStr(id_periodo);
   PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando sinicial del periodo');

   if   ModuloBD.qSS2.Eof
   then Ventas := 0
   else Ventas := ModuloBD.qSS2.FieldByName('sventas').AsFloat;

   Result := Ventas;

end;

Function FnBuscaConsumosArtProducido(id_articulo, id_periodo: Integer): real;
Var
   s: string;
   Consumos: real;
begin

   s := 'select consumo_directo from rptstockper where id_articulo='+IntToStr(id_articulo)+' and id_periodo=' + IntToStr(id_periodo);
   PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando sinicial del periodo');

   if   ModuloBD.qSS2.Eof
   then Consumos := 0
   else Consumos := ModuloBD.qSS2.FieldByName('consumo_directo').AsFloat;

   Result := Consumos;

end;

function TCierrePeriodo.EjecutaComando(ExecFile: PChar; TimeOut: Word;
 AllowKill: Boolean; Show: Boolean): Integer;
var
   PROCESSINFO: TProcessInformation;
   STARTUPINFO: TStartupInfo;
   lpExitCode: Cardinal;
   Msg: TMsg;
   sTime: TDateTime;
   hrs, mins, secs, msecs: Word;

begin

   sTime := SysUtils.Time;
   Result := 0;

   with STARTUPINFO do begin

      cb := SizeOf(STARTUPINFO);
      lpReserved := nil;
      lpDesktop := nil;
      lpTitle := nil;
      dwFlags := STARTF_USESHOWWINDOW;
      lpReserved := nil;
      cbReserved2 := 0;
      lpReserved2 := nil;

      if   Show
      then wShowWindow := SW_NORMAL
      else wShowWindow := SW_HIDE;

   end;

   if CreateProcess(nil, ExecFile, nil, nil, False, NORMAL_PRIORITY_CLASS, nil, nil, STARTUPINFO, PROCESSINFO) then begin

      repeat

         while PeekMessage(Msg, 0, 0, 0, PM_REMOVE) do begin

            if   Msg.message = WM_QUIT
            then Halt(Msg.wParam);

            TranslateMessage(Msg);
            DispatchMessage(Msg);

         end;

         GetExitCodeProcess(PROCESSINFO.hProcess, lpExitCode);
         decodetime(SysUtils.Time - sTime, hrs, mins, secs, msecs);
         hrs := hrs * 60 + mins;
         hrs := hrs * 60 + secs;

         if (TimeOut > 0) and (TimeOut < hrs) then begin

            Result := 1;

            if AllowKill then begin

               if   TerminateProcess(PROCESSINFO.hProcess, 0)
               then Result := 2
               else Result := 3;

            end;

            Break;

         end;

      until lpExitCode <> STILL_ACTIVE;

      with PROCESSINFO do begin

         CloseHandle(hThread);
         CloseHandle(hProcess);

      end;

      if   Result = 0
      then Result := lpExitCode;
   end
   else Result := GetLastError;

end;

function FnBuscaStockFinalArtProducido(id_articulo, id_periodo: Integer): real;
Var
   s: string;
   sfinal: real;
begin

   s := 'select sfinal from rptstockper where id_articulo=' + IntToStr(id_articulo) + ' and id_periodo=' + IntToStr(id_periodo);
   PQueryADO(ModuloBD.qSS2, s, 'o', 'Buscando sinicial del periodo');

   if   ModuloBD.qSS2.Eof
   then sfinal := 0
   else sfinal := ModuloBD.qSS2.FieldByName('sfinal').AsFloat;

   Result := sfinal;

end;

function TCierrePeriodo.LeTocaInventario(fecha: Tdate; articulo: Integer): Boolean;
var
   ano, mes, dia: Word;
   Encontre: Boolean;
begin

   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   ModuloBD.Q2.SQL.clear;
   ModuloBD.Q2.SQL.add('SELECT tipo_inventario,lapso FROM articulo_inventario WHERE id_articulo='''+IntToStr(articulo)+'''');
   ModuloBD.Q2.Open;

   Result := False;

   if not ModuloBD.Q2.Eof then begin

      if   ModuloBD.Q2.FieldByName('tipo_inventario').asinteger = 1
      then Result := true;

      if ModuloBD.Q2.FieldByName('tipo_inventario').asinteger = 2 then begin

         Encontre := False;

         while Not(ModuloBD.Q2.Eof) do begin

            if   DayOfWeek(fecha) = ModuloBD.Q2.FieldByName('lapso').asinteger
            then Encontre := true;

            ModuloBD.Q2.Next;

         end;

         if   Encontre
         then Result := true
         else Result := False;

      end;

      if ModuloBD.Q2.FieldByName('tipo_inventario').asinteger = 3 then begin

         DecodeDate(fecha, ano, mes, dia);

         if   trim(IntToStr(dia)) = trim(ModuloBD.Q2.FieldByName('lapso').asstring)
         then Result := true
         else Result := False;

      end;

   end;

end;

procedure TCierrePeriodo.FormActivate(Sender: TObject);
var

   i : Integer;

   fila, FilaDos : TStringList;

   MuestraActual, RPTCIERRETMP : Boolean;

   aux : TDateTime;

   s, revisa, NombreGrupo, boton_cierre: string;

begin

   if   (not VerificaDatos)
   then exit;

   for i := 1 to GrillaRptStockPer.RowCount - 1
   do  GrillaRptStockPer.Rows[i].clear;

   GrillaRptStockPer.RowCount := 0;

   sgrid.ColWidths[7] := -1;
   sgrid.ColWidths[8] := -1; // Nombre Grupo

   sgrid.Row := 1;

   sgrid.Col := 4;

   fecha.date := date;

   sgrid.RowCount := 2;

   sgrid.editormode := False;

   i := 1;

   fila := TStringList.Create;

   with fila do begin

      add('Cod');
      add('Nombre');
      add('Unidad');
      add('Cod');
      add('Bodega');
      add('S.Actual');
      add('S.Final');

   end;

   sgrid.Rows[0] := fila;

   fila.free;

   s := 'select * from rptcierretmp';
   PQueryADO(ModuloBD.qSS2, s, 'o', 'Cierre Periodo:Actualiza Stock Bodega');

   if   ModuloBD.qSS2.Eof
   then RPTCIERRETMP := true
   else RPTCIERRETMP := False;

   with ModuloBD.qSS do begin

      SQL.clear;
      SQL.add('select a.id_articulo, a.nombre as nombre,s.cantidad as sinicial, '
             +'u.nombre as unid, b.id_bodega, g.id_grupo, g.nombre as nom_grupo,b.nombre '
             +'bodega from  articulo a, conversion_unid c, unidad u, '
             +'grupo_articulos g, stock_bodega s,bodega b '
             +'where a.activo=1 and a.id_articulo=c.id_articulo and  s.id_bodega=b.id_bodega '
             +'and u.id_unidad=c.id_unid_inventario '
             +'and a.id_articulo=s.id_articulo  and g.id_grupo=a.id_grupo '
             +'and s.id_articulo=a.id_articulo and b.id_bodega <> 0 and b.merma <> 1 '
             +'and b.externa = 0 '
             +'order by b.id_bodega,g.nombre,a.nombre');

      revisa := SQL.Text;

      Open;

      ModuloBD.Q1.SQL.clear;
      ModuloBD.Q1.SQL.add('select valor FROM parametro WHERE codigo=8');
      ModuloBD.Q1.Open;

      MuestraActual := False;

      if not ModuloBD.Q1.Eof then begin

         if   ModuloBD.Q1.FieldByName('valor').asinteger = 1
         then MuestraActual := true;

      end;

      ModuloBD.Q1.SQL.clear;
      ModuloBD.Q1.SQL.add('select diafiscal FROM conf_sistema');
      ModuloBD.Q1.Open;

      aux := ModuloBD.Q1.FieldByName('diafiscal').asdatetime;

      if Parcial then begin
         // No habilitado para dibicar
      end
      else begin

         while not Eof do begin

            NombreGrupo := FieldByName('nom_grupo').asstring;

            fila := TStringList.Create;

            with fila do begin

               add(FieldByName('id_articulo').asstring);
               add(FieldByName('nombre').asstring);
               add(FieldByName('unid').asstring);
               add(FieldByName('Id_bodega').asstring);
               add(FieldByName('Bodega').asstring);

               if MuestraActual then begin

                  add(Format('%12.2f', [FieldByName('sinicial').AsFloat]));
                  add(Format('%12.2f', [FieldByName('sinicial').AsFloat]));
                  add(Format('%12.2f', [FieldByName('sinicial').AsFloat]));

               end
               else begin

                  add(' - ');
                  add('0.00');
                  add(Format('%12.2f', [FieldByName('sinicial').AsFloat]));

               end;

               add(NombreGrupo);

            end;

            sgrid.Rows[i] := fila;
            sgrid.RowCount := sgrid.RowCount + 1;

            FilaDos := TStringList.Create;

            with FilaDos do begin

               add(FieldByName('id_articulo').asstring);
               add(FieldByName('nombre').asstring);
               add(FieldByName('id_grupo').asstring);
               add(NombreGrupo);
               add(FieldByName('Id_bodega').asstring);
               add(FieldByName('Bodega').asstring);
               add(Format('%12.2f', [FieldByName('sinicial').AsFloat]));

            end;

            GrillaRptStockPer.Rows[i] := FilaDos;

            GrillaRptStockPer.RowCount := GrillaRptStockPer.RowCount + 1;

            if RPTCIERRETMP then begin

               // Aseguro la rptcierretmp llenandola de inmediato, despues sólo haga update
               s := 'insert into rptcierretmp (cod_art, nombre,unidad,cod_bod,Nom_bod,'
                   +'s_actual,s_final,nombre_grupo) '
                   +' values ('
                   +sgrid.cells[0, i] + ','
                   +'''' + sgrid.cells[1, i] + ''','
                   +'''' + sgrid.cells[2, i] + ''','
                   +sgrid.cells[3, i] + ','
                   +''''+ sgrid.cells[4, i] + ''','
                   +FloatToStr(strtofloat(sgrid.cells[7, i])) + ','
                   + sgrid.cells[6, i] + ','
                   +'''' + NombreGrupo + ''')';
               PQueryADO(ModuloBD.qSS2, s, 'e', 'Cierre Periodo:Actualiza Stock Bodega');

            end
            else begin

               s := 'select s_final from rptcierretmp where cod_art = '+sgrid.cells[0, i]
                   +' and cod_bod = ' + sgrid.cells[3, i];
               PQueryADO(ModuloBD.qSS2, s, 'o', 'Cierre Periodo:Actualiza Stock Bodega');

               if ModuloBD.qSS2.Eof then begin // No Existe en RptCierreTmp, se inserta

                  s := 'insert into rptcierretmp (cod_art, nombre,unidad,cod_bod,'
                      +'Nom_bod,s_actual,s_final,nombre_grupo) '
                      +' values ('
                      +sgrid.cells[0, i] + ','
                      +'''' + sgrid.cells[1, i] + ''','
                      +'''' + sgrid.cells[2, i] + ''','
                      + sgrid.cells[3, i] + ','
                      +'''' + sgrid.cells[4, i] + ''','
                      +FloatToStr(strtofloat(sgrid.cells[7, i])) + ','
                      + sgrid.cells[6, i] + ','
                      +'''' + NombreGrupo + ''')';
                  PQueryADO(ModuloBD.qSS2, s, 'e', 'Cierre Periodo:Actualiza Stock Bodega');

               end
               else sgrid.cells[6, i] := ModuloBD.qSS2.FieldByName('s_final').asstring;

            end;

            i := i + 1;

            fila.free;

            Next;

         end;

      end;

      close;

   end;

   // cheque si existe un cierre de periodo pendiente
   s := 'select id_periodo from periodo where upper(estado)=''P''';
   PQueryADO(ModuloBD.SS_Query1, s, 'o', 'ActualizaBD');

   if ModuloBD.SS_Query1.FieldByName('id_periodo').asinteger >= 1 then begin

      ExisteCierrePendiente := true;

      BtnCierre.caption := '&Ingresar Stock Cierre';

      if USA_PAUSA_INVENTARIO then begin

         UFrmAlertaInvPausado.Label2.caption := 'Acontinuación debe ingresar el stock final consolidado';
         UFrmAlertaInvPausado.Label4.caption := 'de todas las bodegas.';
         UFrmAlertaInvPausado.Label4.Left := 48;
         UFrmAlertaInvPausado.Label2.Visible := true;
         UFrmAlertaInvPausado.Label4.Visible := true;

         UFrmAlertaInvPausado.ShowModal;

      end;

   end
   else BtnCierre.caption := '&Cerrar Periodo';

   boton_cierre := BtnCierre.caption;

   if   boton_cierre = '&Ingresar Stock Cierre'
   then UFrmAlertaPrimeraEtapa.ShowModal;

   txt_barticulo.SetFocus;

end;

procedure TCierrePeriodo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   hide;
end;

procedure TCierrePeriodo.sgridSelectCell(Sender: TObject; Col, Row: Integer;
 var CanSelect: Boolean);
begin

   case Col of

      6:
         begin

            sgrid.options := [goediting, goFixedVertLine, goFixedHorzLine,
             goHorzLine, goVertLine];
            sgrid.ShowHint := true;

         end;

   else

      begin

         sgrid.options := [goFixedVertLine, goFixedHorzLine, goHorzLine,
          goVertLine];
         sgrid.ShowHint := False;

      end;

   end;

end;

procedure TCierrePeriodo.CancelarClick(Sender: TObject);
var

   s: string;

begin

   txt_barticulo.Text := '';

   if   MessageDlg('Desea grabar los datos antes de salir?', mtConfirmation,
                   [mbYes, mbNo], 0) = mrYes
   then Grabar.click;

   s := 'delete from rptcierretmp';
   PQueryADO(ModuloBD.qSS, s, 'e', '');

   hide;

   CierrePeriodo.close;

end;

procedure TCierrePeriodo.Movimiento_DetMovArt(movi: string; i: Integer);
var

   s, id_bodega, id_articulo, cantidad, PrecioUnit, id_centroingreso, nom_bodega,
   PrecioUnitAnt, enstockAnt, CostoUnit: string;

   Ult_Precio, Imp2: real;

begin

   id_bodega   := sgrid.cells[3, i];
   id_articulo := sgrid.cells[0, i];
   cantidad    := sgrid.cells[6, i];

   s := 'SELECT nombre FROM bodega WHERE id_bodega='+id_bodega;
   PQueryADO(ModuloBD.qSS, s, 'o', 'Movimiento Art Inventario Parcial');

   nom_bodega := ModuloBD.qSS.FieldByName('nombre').asstring;

   s := 'SELECT id_centroingreso FROM cingreso_bodega WHERE id_articulo='+id_articulo
       +' AND id_bodega='+id_bodega;
   PQueryADO(ModuloBD.qSS, s, 'o', 'Movimiento Art Inventario Parcial');

   id_centroingreso := ModuloBD.qSS.FieldByName('id_centroingreso').asstring;

   s := 'SELECT max(id_mov) as maximo FROM detmovart WHERE id_articulo='+id_articulo;
   PQueryADO(ModuloBD.qSS, s, 'o', 'Movimiento Art Inventario Parcial');

   s := 'SELECT PrecioUnit,enstock FROM detmovart WHERE id_mov='+ModuloBD.qSS.FieldByName('maximo').asstring
       +' AND id_articulo='+id_articulo;
   PQueryADO(ModuloBD.qSS, s, 'o', 'Movimiento Art Inventario Parcial');

   PrecioUnitAnt := ModuloBD.qSS.FieldByName('PrecioUnit').asstring;

   enstockAnt := Format('%12.2f', [FnSaldoArt(strtoint(id_articulo))]);
   // ModuloBD.qSS.fieldbyname('enstock').asstring;

   if USAR_ULTPRECIO then begin

      s := 'SELECT ultprecio FROM articulo where id_articulo='+id_articulo;
      PQueryADO(ModuloBD.qSS, s, 'o', 'Movimiento Art Inventario Parcial');

      PrecioUnit := ModuloBD.qSS.FieldByName('ultprecio').asstring;

   end
   else begin

      s := 'SELECT precio, impuesto2 FROM articulo where id_articulo='+id_articulo;
      PQueryADO(ModuloBD.qSS, s, 'o', 'Movimiento Art Inventario Parcial');

      CostoUnit := ModuloBD.qSS.FieldByName('precio').asstring;
      Imp2 := (ModuloBD.qSS.FieldByName('impuesto2').AsFloat / 100) + 1;
      PrecioUnit := Format('%12.2f', [ModuloBD.qSS.FieldByName('precio').AsFloat / Imp2]);

   end;

   if strtofloat(PrecioUnit) < 0 then begin

      s := 'select a.impuesto2, a.ultprecio, c.invxcompra from articulo a, conversion_unid c '
          +' where a.id_articulo='+id_articulo+' and a.id_articulo = c.id_articulo';
      PQueryADO(ModuloBD.qSS, s, 'o', 'buscando ultprecio');

      Ult_Precio := ModuloBD.qSS.FieldByName('ultprecio').AsFloat / ModuloBD.qSS.FieldByName('invxcompra').AsFloat;
      Imp2 := (ModuloBD.qSS.FieldByName('impuesto2').AsFloat / 100) + 1;
      CostoUnit := Format('%12.2f', [Ult_Precio * Imp2]);
      PrecioUnit := Format('%12.2f', [Ult_Precio]);

      s := 'update articulo set precio = ' + CostoUnit + ' where id_articulo='+id_articulo;
      PQueryADO(ModuloBD.qSS, s, 'e', 'Actualizando PRECIO en Articulo - Inv.Parcial');

   end;

   s := ' insert into detMovArt (id_mov, id_tipo,nmov,id_articulo,PrecioUnit,cant,'
       +' enstock,id_bodega,id_bodOrigen, id_bodDestino,mov,saldo,debe,haber,total,'
       +'CostoUnitAnt,StockAnt,costoUnit,id_centroingreso,BOrigen,Bdestino) '
       +' values ('
       + '''' + movi + ''','
       + '''8'',' // usado en notas de ajuste
       + '''' + movi + ''','
       + '''' + id_articulo + ''','
       + '''' + PrecioUnit + ''','
       + '''' + cantidad + ''','
       + '''' + enstockAnt + ''',' // enstock
       + '''' + id_bodega + ''','
       + '0,' + ''''
       + id_bodega + ''','
       + '''-1'','
       + '''' + cantidad + ''',' // saldo
       + '''0'',' // debe
       + '''0'',' // haber
       + '''' + Format('%12.2f', [strtofloat(cantidad) * strtofloat(CostoUnit)]) + ''','
       + '''' + PrecioUnitAnt + ''','
       + '''' + enstockAnt + ''','
       + '''' + CostoUnit + ''',' // costo unitario
       + '''' + id_centroingreso + ''','
       + '''NA[Inventario Parcial]'','
       + '''' + nom_bodega + ''''
       + ')';
   PQueryADO(ModuloBD.qSS, s, 'e', 'Movimiento Art Inventario Parcial');

end;

function CierreAnteriorFinalizado: Boolean;
var

   s: string;

begin

   s := ' select cierre_iniciado from conf_sistema';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Movimiento Art');

   if   trim(ModuloBD.qSS.FieldByName('cierre_iniciado').asstring) = '1'
   then Result := False
   else Result := true;

end;

function TCierrePeriodo.FnExistenMovimientos: Integer;
var
   s: string;
begin

   s := 'select count(id_mov) as cuantos from movart';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Movimientos');

   FnExistenMovimientos := ModuloBD.qSS.FieldByName('cuantos').asinteger;

end;

function TCierrePeriodo.FnIdMov: Integer;
var
   s: string;
begin

   s := 'select max(id_mov) as maximo from movart_hist';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando si Existen Movimientos');

   FnIdMov := ModuloBD.qSS.FieldByName('maximo').asinteger + 1;

end;

procedure TCierrePeriodo.GeneraArchivoMontanaCompras;
const
   xlCellTypeLastCell = $0000000B;
   xlWBATWorksheet = -4167;

var
   XLApp: OLEVariant;
   s, NomLocal: string;
   fila, i: Integer;
   fecha: string;
   Anio, Periodo, Local, TipDoc: string;
   IVA, Afecto, TotIVA, total: real;
   NDocto: string;
   LargoBol: Integer;
   arch: textfile;
   Linea: string;
begin

   StatusBar1.SimpleText := uppercase('Generando archivo plano de compras...');

   fecha := DiaFiscalBD;

   AssignFile(arch, 'c:\Archivos de Programa\METHODO S.A.\EasyPOS\EasyPosCompras_' + fecha  + '.txt');
      {$I-}
   append(arch);
      {$I+}

   if   IOResult <> 0
   then Rewrite(arch);

   Linea := 'ANO_MOV,PERIODO,LOCAL,CPRAVTA,TIP_DOC,NUMDOC,RUT,NOMBRE,FECHA_DOC,GLOSA,CORREL,VENCTO,AFECTO,EXENTO,IVA,ESPEC,TOTAL';
   Writeln(arch, Linea);

   // Selecciono el local
   s := 'select id_local, iva from conf_sistema';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   Local := ModuloBD.qSS.FieldByName('id_local').asstring;
   IVA   := (ModuloBD.qSS.FieldByName('iva').AsFloat / 100) + 1;

   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   // Query para las compras:
   s := 'select f.id_factura, f.nfactura, f.id_proveedor, f.fecha, f.fecha_vencimiento, f.imp1, '
    + 'f.imp2, f.total, f.observacionusuario, p.rut,p.dv, p.nombre ' +
    'from factura f left join proveedor p on f.id_proveedor = p.id_proveedor order by f.fecha';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
   Linea := '';

   while not ModuloBD.qSS.Eof do begin

      Anio := Copy(ModuloBD.qSS.FieldByName('fecha').asstring, 7, 4);
      Periodo := Copy(ModuloBD.qSS.FieldByName('fecha').asstring, 4, 2);
      TipDoc := '1';
      total := ModuloBD.qSS.FieldByName('total').AsFloat +
       ModuloBD.qSS.FieldByName('imp1').AsFloat + ModuloBD.qSS.FieldByName
       ('imp2').AsFloat;

      Linea := Anio + ',' + Anio + Periodo + ',' + Local + ',' + 'C' + ',' +
       TipDoc + ',' + ModuloBD.qSS.FieldByName('nfactura').asstring + ',' +
       ModuloBD.qSS.FieldByName('rut').asstring + ModuloBD.qSS.FieldByName('dv')
       .asstring + ',' + ModuloBD.qSS.FieldByName('nombre').asstring + ',' +
       ModuloBD.qSS.FieldByName('fecha').asstring + ',' +
       ModuloBD.qSS.FieldByName('observacionusuario').asstring + ',' +
       ModuloBD.qSS.FieldByName('id_factura').asstring + ',' +
       ModuloBD.qSS.FieldByName('fecha_vencimiento').asstring + ',' +
       FloatToStr(RoundN(ModuloBD.qSS.FieldByName('total').AsFloat)) + ',' + '0'
       + ',' + FloatToStr(RoundN(ModuloBD.qSS.FieldByName('imp1').AsFloat)) +
       ',' + FloatToStr(RoundN(ModuloBD.qSS.FieldByName('imp2').AsFloat)) + ','
       + FloatToStr(RoundN(total));

      Writeln(arch, Linea);

      ModuloBD.qSS.Next;

   end;

   CloseFile(arch);

end;

procedure TCierrePeriodo.AceptarClick(Sender: TObject);
var

   id_articulo, id_centroingreso, borigen, id_bodega, i, Periodo, CODE, Id_mov, Movimiento, fila, EtapaCierre,
   IdMovAnterior, IdClienteCD, subida_cloud, NumeroFolioCP, IdArticulo: Integer;

   cant_ant, cant_rec, VALOR, sactual, scompras, c_compra, recetaxinv, p_compra, cant, cant_nota_credito,
   costo_ini_rptstpr, precio_articulo_rptstpr, stock_final_rptstpr, CostoInvFinal, CostoUso, consumos_directos,
   ARestar, CostoIniRptProd, UsoReal, DiferenciaInventario, UsoIdealTotal, UsoRealUI, CostoInvInicial, CostoCompras,
   CostoConsumos, SumaCosto, SumaInvInicial, SumaCompras, SumaConsumo, SumaInvFinal, SumaUso, SumaCostoST,
   SumaInvInicialST, SumaComprasST, SumaConsumoST, SumaInvFinalST, SumaUsoST, CantidadRebajadaPendiente, SubTotal,
   Rebaje, Merma, CostoInvFinalReal, CostoARTRespaldo, ValorImp2Resp, PrecioUnitAjuste, CostoUnitAjuste,
   SaldoAjuste, PrecioUnitAnt, CostoUnitAnt, SaldoAnt, CostoAjuste, Imp1G, Imp2G, DesctoG, SubTImp1, SubTImp2,
   CostoUnitOLD, CostoUnitNEW, CantOLD, CantNEW, ValorizaDiferencia, DifernciaCantidad, UCompras, TotalFacturas,
   TotalGuias, TotalNC, TotalBoletasCompra, CantMerma, CostoMerma, TotalNeto, TotalImp1, TotalImp2,
   TotalDescto, TotalRecargo: real;

   FInicio, FTermino, PrecioUnit, id_notacredito, squery, movi, aux_sinicial, id_proveedor, IpServer, interpreteCMD,
   artcostoini, total_cantidad, id_mov_periodo, IdBodExt, hasta, desde, id_articulo_prod, nombre_articulo,
   abrev_prod, inv_inicial_prod, uso_ideal_recetas, inv_final_prod, Consumos, total_prod, total_uso_ideal,
   Id_Operador, SFinalProduccion, Id_Merma, Id_ArtHijo, Id_ArtPadre, ComprasArt, CostoArt, aux, ArchBck, s, boton_cierre,
   NombreLocal, DireccionLocal, TelefonoLocal, DestinoFile, NombreGrupo, DiaFiscalValidaCP, TipoCierreValidaCP,
   FechaPagoFactura, IdMovFactura, IdMovGuia, FechaAjuste, IdMovAjuste, IdBodegaAjuste, IdArticuloAjuste, IdOpNC,
   FolioAjusteBodega, FolioNotaCredito, IdRazonAjusteBodega, IdBodegaAjusteNC, IdOpSolicitaNC, FacturaExenta,
   IdOpAutorizaNC, FiltroArticulosCero, TotalFleteFactura, ID_COMISION, CENTRALIZADO, FleteUnitFactura : string;

   EVta, ok, NuevoIdMov, USA_RPT_PRODUCCION, GeneroArchivo, CierreDiario, ContinuarCierre: boolean;

   FechaIni, FechaFin, dia1, dia2: TDateTime;

   ano, mes, dia: Word;

   Hoja, Hoja2: _WorkSheet;

   color: OLEVariant;

   arch : textfile;

begin

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   Cancelar.Enabled := False;

   BtnCierre.Enabled := False;

   s := 'select id_comision from conf_sistema';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   ID_COMISION := ModuloBD.qSS.FieldByName('id_comision').AsString;

   if   USA_FECHA_SISTEMA
   then DiaFiscal := DateToStr(date)
   else DiaFiscal := DiaFiscalBD;

   if not(USA_CIERRE_PERIODO_SIN_CD) then begin

      s := 'select count(id_mesa) as cuantos from mesa';
      PQueryADO(ModuloBD.qSS, s, 'o', '');

      if ModuloBD.qSS.FieldByName('cuantos').asinteger > 0 then begin

         ShowMessage('Existen mesas abiertas. Por favor realize un CIERRE DIARIO,'
                    +CHR(13)
                    +'antes de comenzar con el Cierre de Periodo.');

         Cancelar.Enabled := true;

         BtnCierre.Enabled := True;

         exit;

      end;

      if   USA_FECHA_SISTEMA
      then DiaFiscalValidaCP := DateToStr(date)
      else DiaFiscalValidaCP := DiaFiscalBD;

      s := 'select top 5 id_cierre, fecha, tipo_cierre, convert(varchar,hora_fin,8) as [hora_fin] '
          +'from log_cierre where fecha<=''' + DiaFiscalValidaCP + ''' order by id_cierre desc';
      PQueryADO(ModuloBD.qSS, s, 'o', '');

      CierreDiario := False;

      while not(ModuloBD.qSS.Eof) do begin

         dia1 := EncodeDate(strtoint(Copy(ModuloBD.qSS.FieldByName('fecha').asstring, 1, 4)),
                            strtoint(Copy(ModuloBD.qSS.FieldByName('fecha').asstring, 6, 2)),
                            strtoint(Copy(ModuloBD.qSS.FieldByName('fecha').asstring, 9, 2)));

         dia2 := EncodeDate(strtoint(Copy(DiaFiscalValidaCP, 1, 4)),
                            strtoint(Copy(DiaFiscalValidaCP, 6, 2)),
                            strtoint(Copy(DiaFiscalValidaCP, 9, 2)));

         if dia1 = dia2 then begin

            if ModuloBD.qSS.FieldByName('tipo_cierre').asstring = 'DIARIO' then

            if   ModuloBD.qSS.FieldByName('hora_fin').asstring <> ''
            then CierreDiario := true
            else CierreDiario := False;

         end
         else CierreDiario := true;

         ModuloBD.qSS.Next;

      end;

      if not(CierreDiario) then begin

         ShowMessage('Por favor debe realizar un CIERRE DIARIO,'
                    +CHR(13)
                    +'antes de comenzar con el Cierre de Periodo.');

         Cancelar.Enabled := true;

         BtnCierre.Enabled := True;

         exit;

      end;

   end;

   s := 'select count(id_produccion) as cuantos from produccion where estado=0';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   if ModuloBD.qSS.FieldByName('cuantos').asinteger > 0 then begin

      if MessageDlg('Existen producciones pendientes. ¿Desea continuar con el Cierre? ',
                    mtConfirmation, [mbYes, mbNo], 0) = mrNo then begin

         Cancelar.Enabled := true;

         BtnCierre.Enabled := True;

         exit;

      end;

   end;

   if not CierrePeriodo.Parcial then begin

      if not isBDIntegra then begin

         s := 'update conf_sistema set cierre_iniciado=0';
         PQueryADO(ModuloBD.qSS, s, 'e', 'Movimiento Art');

         Cancelar.Enabled := True;

         BtnCierre.Enabled := True;

         exit;

      end;

      if BtnCierre.caption = '&Cerrar Periodo' then begin

         s := 'update conf_sistema set cierre_iniciado=1';
         PQueryADO(ModuloBD.qSS, s, 'e', 'Movimiento Art');

      end;

      if directoryexists('c:\respaldo') then begin

         s := 'select ubicacion_archivo_bat from conf_sistema';
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         try

            ShellExecute(FrmLogin.Handle, nil,
             PChar(ModuloBD.qSS.FieldByName('ubicacion_archivo_bat').asstring),
             nil, nil, SW_HIDE);
            s := '0';

         except

            s := '1';

         end;

      end
      else s := '1';

      ContinuarCierre := False;

      if s <> '0' then

      if MessageDlg('EL RESPALDO NO SE REALIZÓ, COMUNIQUESE CON SOPORTE. '
                   +CHR(13)
                   +CHR(13)
                   +'¿Desea continuar con el Cierre? ', mtConfirmation, [mbYes, mbNo], 0) = mrNo
      then begin

         Cancelar.Enabled := true;

         BtnCierre.Enabled := True;

         Exit;

      end
      else ContinuarCierre := true;

      if   not(ContinuarCierre)
      then ShowMessage('RESPALDO GENERADO');

   end;

   txt_barticulo.Enabled := False;

   s := 'select * from rptcierretmp';

   PListaArtInventario(s);

   s := 'select id_operador from operador where login = ''' + MainForm.login + '''';

   ModuloBD.Q3.close;
   ModuloBD.Q3.SQL.clear;
   ModuloBD.Q3.SQL.add(s);
   ModuloBD.Q3.Open;

   Id_Operador := ModuloBD.Q3.FieldByName('id_operador').asstring;

   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   if BtnCierre.caption = '&Cerrar Periodo' then begin

      s := 'insert into log_cierre (id_operador,fecha,hora_inicio,tipo_cierre) values ('
          +Id_Operador + ','
          +'''' + DiaFiscal + ''','
          +'''' + TimeToStr(Time) + ''','
          +'''PERIODO: 1ra. ETAPA'')';

      EtapaCierre := 1;

   end
   else begin

      s := 'insert into log_cierre (id_operador,fecha,hora_inicio,tipo_cierre) values ('
           +Id_Operador + ','
           +'''' + DiaFiscal + ''','
           +'''' + TimeToStr(Time) + ''','
           +'''PERIODO: 2da. ETAPA'')';
      EtapaCierre := 2;

   end;

   ModuloBD.Q3.close;
   ModuloBD.Q3.SQL.clear;
   ModuloBD.Q3.SQL.add(s);
   ModuloBD.Q3.ExecSQL;

   s := 'SELECT @@IDENTITY AS ultimo';
   PQueryADO(ModuloBD.qSS1, s, 'o', '');

   txt_idcierre.Text := ModuloBD.qSS1.FieldByName('ultimo').asstring;

   for i := 1 to sgrid.RowCount - 2 do begin

      Val(sgrid.cells[6, i], VALOR, CODE);

      if (CODE <> 0) then begin

         MessageDlg('Debe ingresar un valor numérico (NNNN.DD) como Stock final para '
                   +CHR(VK_RETURN)
                   +sgrid.cells[0, i] + ' '
                   +sgrid.cells[1, i], mtwarning, [mbOk], 0);

         sgrid.Col := 6;
         sgrid.Row := i;

         Cancelar.Enabled := True;

         BtnCierre.Enabled := True;

         exit;

      end;

   end;

   // VERIFICANDO CONSISTENCIA DE INFORMACIÓN
   for i := 1 to sgrid.RowCount - 2 do begin

      if (sgrid.cells[6, i] = '') then begin

         MessageDlg('Debe ingresar un valor no nulo como Stock final para '
                   +CHR(VK_RETURN)
                   +sgrid.cells[0, i] + ' '
                   +sgrid.cells[1, i], mtwarning, [mbOk], 0);

         sgrid.Col := 6;
         sgrid.Row := i;

         Cancelar.Enabled := True;

         BtnCierre.Enabled := True;

         exit;

      end;

   end;

   ok := False;

   for i := 1 to sgrid.RowCount - 1 do begin

      if trim(sgrid.cells[0, i]) <> '' then

      if (trim(sgrid.cells[6, i]) <> '') and
         (trim(sgrid.cells[6, i]) <> '0') and
         (trim(sgrid.cells[6, i]) <> '0.0') and
         (trim(sgrid.cells[6, i]) <> '0.00')
      then ok := true;

   end;

   if BtnCierre.caption = '&Cerrar Periodo' then begin

      // iniciando validación de inicio de cierre
      s := ' update conf_sistema set cierre_iniciado=0';
      PQueryADO(ModuloBD.qSS, s, 'e', 'Movimiento Art');

   end;

   if not ok then

   if MessageDlg('TODOS LOS REGISTROS EN CERO.  ¿SEGURO DESEA REALIZAR EL CIERRE?',
                 mtConfirmation, [mbYes, mbNo], 0) = mrNo then begin

      Cancelar.Enabled := True;

      BtnCierre.Enabled := True;

      exit;

   end;

   if not(USA_PAUSA_INVENTARIO) then begin

      if (not CierreAnteriorFinalizado) and (not CierrePeriodo.Parcial) then begin

         ShowMessage('Hay un Cierre anterior que no está finalizado.'
                    +#13#13
                    +'Llame a soporte de Methodo para solucionar esta situación');

         StatusBar1.SimpleText := uppercase('Cierre anterior no finalizado... Llame a soporte de methodo.');

         Cancelar.Enabled := True;

         BtnCierre.Enabled := True;

         exit;

      end;

   end;

   ModuloBD.Q1.SQL.clear;
   ModuloBD.Q1.SQL.add('select id_bodega FROM bodega WHERE merma = 1');
   ModuloBD.Q1.Open;

   Id_Merma := ModuloBD.Q1.FieldByName('id_bodega').asstring;

   if Id_Merma = '' then begin

      ShowMessage('No existe la bodega de MERMAS.'
                 +CHR(13)
                 +'Para trabajar con inventario es necesario crearla');

      Cancelar.Enabled := true;

      BtnCierre.Enabled := True;

      exit;

   end;

   // aqui poner el starttransaction de sqlserver - 04/10/2024

   s := 'update stock_bodega set cantidad=0, subida_cloud=0 where id_bodega=' + Id_Merma;

   ModuloBD.Q1.close;
   ModuloBD.Q1.SQL.clear;
   ModuloBD.Q1.SQL.add(s);
   ModuloBD.Q1.ExecSQL;

   ModuloBD.Q1.close;
   ModuloBD.Q1.SQL.clear;
   ModuloBD.Q1.SQL.add('select id_bodega FROM bodega WHERE externa = 1');
   ModuloBD.Q1.Open;

   IdBodExt := ModuloBD.Q1.FieldByName('id_bodega').asstring;

   while not ModuloBD.Q1.Eof do begin

      s := 'update stock_bodega set cantidad=0, subida_cloud=0 where id_bodega=' + IdBodExt;

      ModuloBD.Q2.close;
      ModuloBD.Q2.SQL.clear;
      ModuloBD.Q2.SQL.add(s);
      ModuloBD.Q2.ExecSQL;

      ModuloBD.Q1.Next;

   end;

   s := ' update conf_sistema set cierre_iniciado=1';
   PQueryADO(ModuloBD.qSS, s, 'e', 'Movimiento Art');

   s := 'select valor from parametro where codigo = 45';
   PQueryADO(ModuloBD.qSS, s, 'o', 'consultando si usa rpt de produccion');

   if   ModuloBD.qSS.FieldByName('valor').asstring = '1'
   then USA_RPT_PRODUCCION := true
   else USA_RPT_PRODUCCION := False;

   Application.CreateForm(TFrmRptCierre, FrmRptCierre);

   ModuloBD.SS_Query1.active := False;

   if not(ExisteCierrePendiente) then begin

      ModuloBD.bd_sqlserver.BeginTrans;

      try

         StatusBar1.SimpleText := uppercase('MOVIENDO DETALLE DE MOVIMIENTOS DE MAS DE ' + IntToStr(MESES_DETMOVART) + ' MESES');

         Application.CreateForm(TfrmDetmovarthist, FrmDetmovarthist);

         DecodeDate(incMonth(date, -MESES_DETMOVART), ano, mes, dia);
         // meses a dejar activos

         dia := 1; // debe estar en 1

         FrmDetmovarthist.fecha.date := EncodeDate(ano, mes, dia);
         FrmDetmovarthist.btn_modo2.click;

         FrmDetmovarthist.Release;

         EVta := False;

         s := 'select max(id_periodo) as periodoActual from periodo';
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         Periodo := ModuloBD.qSS.FieldByName('periodoactual').asinteger;

         PBarPrincipal.position := 0;

         PBarPrincipal.StepBy(1);

         PBarPrincipal.Max := sgrid.RowCount - 2;

         StatusBar1.SimpleText := 'Actualizando Stock articulos...';

         // DETALLE MOVIMIENTO - tabla MOVART
         FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

         // Cierre de Periodo
         s := 'insert into movart (tipo,fecha,descripcion,id_comision,centralizado) values ('
             +'0,'
             +'''' + DiaFiscal + ''','
             +'''Cierre Periodo: '
             + DateToStr(date) + ''','
             +''''+ID_COMISION+''', 1)';
         PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

         s := 'SELECT @@IDENTITY AS ultimo';
         PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');

         Id_mov := ModuloBD.qSS.FieldByName('ultimo').asinteger;

         if USA_PAUSA_INVENTARIO then begin

            StatusBar1.SimpleText := 'Preparando tabla de cierre para pausa de inventario...';

            for i := 1 to sgrid.RowCount - 2 do begin

               PBarPrincipal.Stepit;
               Application.ProcessMessages;

               borigen          := strtoint(sgrid.Rows[i].strings[3]); // bodega Rebaje
               id_articulo      := strtoint(sgrid.Rows[i].strings[0]);
               id_centroingreso := 1; // Centro costo

               // DETALLE MOVIMIENTO DE ARTICULOS
               PActMovArt(borigen,
                          id_centroingreso,
                          1,
                          Id_mov,
                          id_articulo,
                          strtofloat(sgrid.Rows[i].strings[6]),
                          strtofloat(sgrid.Rows[i].strings[6]) + SaldoartAnt(id_articulo, i)
                          );

               squery := 'select sfinal from RptStockPer where id_articulo=' + sgrid.Rows[i].strings[0]
                        +' and id_periodo=' + IntToStr(Periodo - 1);
               PQueryADO(ModuloBD.qSS, squery, 'o', 'veo si existe');

               aux_sinicial := ModuloBD.qSS.FieldByName('sfinal').asstring;

               if   aux_sinicial = ''
               then aux_sinicial := '0';

               squery := 'select id_periodo from RptStockPer where id_articulo=' + sgrid.Rows[i].strings[0]
                        +' and id_periodo=' + IntToStr(Periodo);
               PQueryADO(ModuloBD.qSS, squery, 'o', 'veo si existe');

               if ModuloBD.qSS.Eof then begin

                  squery := 'insert into RptStockPer (id_articulo, sinicial, id_periodo, id_comision, centralizado) values ('
                           + sgrid.Rows[i].strings[0] + ','
                           + aux_sinicial + ','
                           + IntToStr(Periodo) + ','
                           + '''' + ID_COMISION + ''', 1)';
                  PQueryADO(ModuloBD.qSS, squery, 'e', 'Cierre Periodo:Reporte temporal RptStockPer');

               end;

            end;

            s := 'update periodo set ftermino=''' + DiaFiscal + ''',' + ' id_periodo=' + IntToStr(Periodo) + ','
                +' id_mov=' + IntToStr(Id_mov) + ',' + ' estado=''P'''
                +' where id_periodo=' + IntToStr(Periodo);
            PQueryADO(ModuloBD.qSS, s, 'e', '');

         end
         else begin

            s := 'delete from rptstockper_bodega where id_periodo=' + IntToStr(Periodo);
            PQueryADO(ModuloBD.qSS, s, 'e', '');

            for i := 1 to sgrid.RowCount - 2 do begin

               PBarPrincipal.Stepit;
               Application.ProcessMessages;

               // ACTUALIZO STOCK BODEGA
               StatusBar1.SimpleText := 'Actualizando Stock articulos...' + sgrid.Rows[i].strings[0];

               squery := 'select top 1 costounit from detmovart where id_articulo = ' + sgrid.Rows[i].strings[0] + ' order by id_detmovart desc';
               PQueryADO(ModuloBD.qSS, squery, 'o', 'Cierre Periodo:Actualiza Stock Bodega');

               if   not(ModuloBD.qSS.Eof)
               then artcostoini := ModuloBD.qSS.FieldByName('costounit').asstring
               else begin

                  squery := 'select precio from articulo where id_articulo = ' + sgrid.Rows[i].strings[0];
                  PQueryADO(ModuloBD.qSS, squery, 'o', 'Cierre Periodo:Actualiza Stock Bodega');

                  if   not(ModuloBD.qSS.Eof)
                  then artcostoini := ModuloBD.qSS.FieldByName('precio').asstring
                  else artcostoini := '0';

               end;

               squery := 'update Stock_Bodega set cantidad=' + sgrid.Rows[i].strings[6] + ', stockini=' + sgrid.Rows[i].strings[6]
                        +', subida_cloud=0 where id_articulo=' + sgrid.Rows[i].strings[0] + ' and id_bodega=' + sgrid.Rows[i].strings[3];
               PQueryADO(ModuloBD.qSS, squery, 'e', 'Cierre Periodo:Actualiza Stock Bodega');

               s := 'insert into rptstockper_bodega (id_periodo, id_articulo, id_bodega, id_grupo, nombre_articulo, nombre_grupo,'
                   +'nombre_bodega, fecha, stock_sistema, id_comision, centralizado) values ('
                   +IntToStr(Periodo) + ','
                   +GrillaRptStockPer.Rows[i].strings[0] + ',' { id_articulo }
                   +GrillaRptStockPer.Rows[i].strings[4] + ',' { id_bodega }
                   +GrillaRptStockPer.Rows[i].strings[2] + ',' { id_grupo }
                   +'''' + GrillaRptStockPer.Rows[i].strings[1] + ''',' { nombre articulo }
                   +'''' + GrillaRptStockPer.Rows[i].strings[3] + ''',' { nombre grupo }
                   +'''' + GrillaRptStockPer.Rows[i].strings[5] + ''',' { nombre_bodega }
                   +'''' + DiaFiscal + ''','
                   + GrillaRptStockPer.Rows[i].strings[6] + ','
                   +'''' + ID_COMISION + ''', 1)';
               PQueryADO(ModuloBD.qSS, s, 'e', '');

               squery := ' select sum(cantidad) as suma from Stock_Bodega where id_articulo=' + sgrid.Rows[i].strings[0];
               PQueryADO(ModuloBD.qSS, squery, 'o', 'Cierre Periodo:Actualiza Stock Bodega');

               total_cantidad := ModuloBD.qSS.FieldByName('suma').asstring;

               if   total_cantidad = ''
               then total_cantidad := '0';

               squery := ' update articulo set sinicial='+total_cantidad+ ' where id_articulo=' + sgrid.Rows[i].strings[0];
               PQueryADO(ModuloBD.qSS, squery, 'e', 'Cierre Periodo:Actualiza Stock Bodega');

               squery := 'update articulo set precio=' + artcostoini + ' where id_articulo=' + sgrid.Rows[i].strings[0];
               PQueryADO(ModuloBD.qSS, squery, 'e', 'Cierre Periodo:Actualiza Articulo, ppp ini');

               borigen := strtoint(sgrid.Rows[i].strings[3]); // bodega Rebaje
               id_articulo := strtoint(sgrid.Rows[i].strings[0]);
               id_centroingreso := 1; // Centro costo

               PActMovArt(borigen,
                          id_centroingreso,
                          1,
                          Id_mov,
                          id_articulo,
                          strtofloat(sgrid.Rows[i].strings[6]),
                          strtofloat(sgrid.Rows[i].strings[6]) + SaldoartAnt(id_articulo, i)
                          );

               squery := 'select sfinal from RptStockPer where id_articulo=' + sgrid.Rows[i].strings[0]
                        +' and id_periodo=' + IntToStr(Periodo - 1);
               PQueryADO(ModuloBD.qSS, squery, 'o', 'veo si existe');

               aux_sinicial := ModuloBD.qSS.FieldByName('sfinal').asstring;

               if   aux_sinicial = ''
               then aux_sinicial := '0';

               squery := 'select id_periodo from RptStockPer where id_articulo=' + sgrid.Rows[i].strings[0]
                        +' and id_periodo=' + IntToStr(Periodo);
               PQueryADO(ModuloBD.qSS, squery, 'o', 'veo si existe');

               if ModuloBD.qSS.Eof then begin

                  squery := 'insert into ArtDetHist (id_articulo,sinicial,sfinal,periodo,costoini) values ('
                           +sgrid.Rows[i].strings[0] + ','
                           +aux_sinicial + ','
                           +Format('%12.2f', [stotalarticulo(strtoint(sgrid.Rows[i].strings[0]))]) + ','
                           +IntToStr(Periodo) + ','
                           +artcostoini + ')';
                  PQueryADO(ModuloBD.SS_Query1, squery, 'e', 'Cierre Periodo:Actualiza Stock Bodega');

                  squery := 'insert into RptStockPer (id_articulo, sinicial, sfinal, id_periodo, costo, '
                           +'id_comision, centralizado) values ('
                           +sgrid.Rows[i].strings[0] + ','
                           +aux_sinicial + ','
                           +Format('%12.2f', [(stotalarticulo(strtoint(sgrid.Rows[i].strings[0])))]) + ','
                           +IntToStr(Periodo) + ','
                           +artcostoini + ','
                           +'''' + ID_COMISION + ''', 1)';
                  PQueryADO(ModuloBD.qSS, squery, 'e', 'Cierre Periodo:Reporte temporal RptStockPer');

               end;

            end;

            squery := 'update Stock_Bodega set stockini=cantidad, subida_cloud=0 ';
            PQueryADO(ModuloBD.qSS, squery, 'e', 'Cierre Periodo:Actualiza Stock Bodega');

            s := 'update periodo set ftermino=''' + DiaFiscal + ''','
                +' id_periodo=' + IntToStr(Periodo) + ','
                +' id_mov=' + IntToStr(Id_mov) + ','
                +' estado=''P'','
                +' id_comision='''+ ID_COMISION + ''','
                +' centralizado=1 '
                +' where id_periodo=' + IntToStr(Periodo);
            PQueryADO(ModuloBD.qSS, s, 'e', '');

            s := 'insert into periodo (id_periodo, finicio, id_comision, centralizado) '
                +' values ('
                +IntToStr(Periodo + 1) + ','''
                +fechabd(date) + ''','
                +''''+ ID_COMISION + ''', 1)';
            PQueryADO(ModuloBD.qSS, s, 'e', '');

         end;

         PBarPrincipal.position := 0;

         s := 'select id_mov from periodo where id_periodo=' + IntToStr(Periodo - 1);
         PQueryADO(ModuloBD.qSS2, s, 'o', 'Cierre Periodo:Recopilando Venta Historica');

         IdMovAnterior         := ModuloBD.qSS2.FieldByName('id_mov').asinteger;
         StatusBar1.SimpleText := 'Recopilando Ventas de productos...';

         s := 'select id_articulo, sum(cant) as rebajes_ventas from detmovart '
             +'where id_mov in (select id_mov from movart where id_mov>' + IntToStr(IdMovAnterior)
             +' and id_mov<' + IntToStr(Id_mov) + ' and tipo=10) group by id_articulo';
         PQueryADO(ModuloBD.qSS2, s, 'o', 'Cierre Periodo:Recopilando Venta Historica');

         while not(ModuloBD.qSS2.Eof) do begin

            PBarPrincipal.Stepit;

            cant_rec := ModuloBD.qSS2.FieldByName('rebajes_ventas').AsFloat;

            s := 'select id_articulo from rptstockper where id_articulo='
                +ModuloBD.qSS2.FieldByName('id_articulo').asstring + ' and id_periodo=' + IntToStr(Periodo);
            PQueryADO(ModuloBD.SS_Query, s, 'o', '');

            if ModuloBD.SS_Query.FieldByName('id_articulo').asstring <> '' then begin

               s := 'update RptStockPer set SVentas=' + n2bd(cant_rec)
                   +' where id_articulo=' + ModuloBD.qSS2.FieldByName('id_articulo').asstring
                   +' and id_periodo=' + IntToStr(Periodo);

               PQueryADO(ModuloBD.SS_Query, s, 'e', '');

            end
            else begin

               s := 'insert into RptStockPer (id_articulo,SVentas,id_periodo) values ('
                   +ModuloBD.qSS2.FieldByName('id_articulo').asstring + ','
                   +n2bd(cant_rec) + ',' + IntToStr(Periodo) + ')';

               PQueryADO(ModuloBD.SS_Query, s, 'e', '');

               s := 'select d.id_articulo, d.id_bodega, a.nombre as [NombreArticulo], a.id_grupo, '
                   +'g.nombre as [NombreGrupo], b.nombre  as [NombreBodega] '
                   +'from detmovart d inner join articulo a on d.id_articulo=a.id_articulo '
                   +'inner join grupo_articulos g on a.ID_GRUPO=g.ID_GRUPO '
                   +'inner join bodega b on d.id_bodega=b.id_bodega '
                   +'where d.id_mov in (select id_mov from movart where id_mov>'+IntToStr(IdMovAnterior)
                   +' and id_mov<'+IntToStr(Id_mov)+' and tipo=10) '
                   +'and d.id_articulo='+ModuloBD.qSS2.FieldByName('id_articulo').asstring
                   +' group by d.id_articulo, d.id_bodega, a.nombre, a.ID_GRUPO, g.nombre, d.id_bodega, b.nombre '
                   +'order by d.id_articulo';
               PQueryADO(ModuloBD.qSS5, s, 'o', '');

               while not(ModuloBD.qSS5.Eof) do begin

                  s := 'insert into rptstockper_bodega (id_periodo,id_articulo,id_bodega,id_grupo,nombre_articulo,nombre_grupo,'
                      +'nombre_bodega,fecha,stock_sistema,stock_digitado,costo_al_cierre) values ('
                      +IntToStr(Periodo)+','
                      +ModuloBD.qSS5.FieldByName('id_articulo').asstring+','
                      +ModuloBD.qSS5.FieldByName('id_bodega').AsString+','
                      +ModuloBD.qSS5.FieldByName('id_grupo').AsString+','
                      +''''+ModuloBD.qSS5.FieldByName('NombreArticulo').AsString+''','
                      +''''+ModuloBD.qSS5.FieldByName('NombreGrupo').AsString+''','
                      +''''+ModuloBD.qSS5.FieldByName('NombreBodega').AsString+''','
                      +''''+DiaFiscal+''','
                      +'0,0,0)';
                  PQueryADO(ModuloBD.qSS4, s, 'e', '');

                  ModuloBD.qSS5.Next;

               end;

            end;

            ModuloBD.qSS2.Next;

         end;

         s := 'select id_articulo, sum(cant) as rebaje_eventos from detmovart '
             +'where id_mov in (select id_mov from movart where id_mov>' + IntToStr(IdMovAnterior)
             +' and id_mov<' + IntToStr(Id_mov) + ' and tipo=86) group by id_articulo';
         PQueryADO(ModuloBD.qSS2, s, 'o', '');

         while not(ModuloBD.qSS2.Eof) do begin

            PBarPrincipal.Stepit;

            IdArticulo := ModuloBD.qSS2.FieldByName('id_articulo').asinteger;
            cant_rec := ModuloBD.qSS2.FieldByName('rebaje_eventos').AsFloat;

            s := 'select id_articulo from rptstockper where id_articulo=' + ModuloBD.qSS2.FieldByName('id_articulo').asstring
                +' and id_periodo=' + IntToStr(Periodo);
            PQueryADO(ModuloBD.SS_Query, s, 'o', '');

            if ModuloBD.SS_Query.FieldByName('id_articulo').asstring <> '' then begin

               s := 'update RptStockPer set rebaje_eventos=isnull(rebaje_eventos,0)+' + n2bd(cant_rec)
                   +' where id_articulo=' + ModuloBD.qSS2.FieldByName('id_articulo').asstring
                   +' and id_periodo=' + IntToStr(Periodo);

               PQueryADO(ModuloBD.SS_Query, s, 'e', '');

            end
            else begin

               s := 'insert into RptStockPer (id_articulo,rebaje_eventos,id_periodo) values ('
                   +ModuloBD.qSS2.FieldByName('id_articulo').asstring + ','
                   +n2bd(cant_rec) + ','
                   +IntToStr(Periodo) + ')';

               PQueryADO(ModuloBD.SS_Query, s, 'e', '');

               // insertar en rptsotckper_bodega 19/07/2023
               s := 'select d.id_articulo, d.id_bodega, a.nombre as [NombreArticulo], a.id_grupo, '
                   +'g.nombre as [NombreGrupo], b.nombre  as [NombreBodega] '
                   +'from detmovart d inner join articulo a on d.id_articulo=a.id_articulo '
                   +'inner join grupo_articulos g on a.ID_GRUPO=g.ID_GRUPO '
                   +'inner join bodega b on d.id_bodega=b.id_bodega '
                   +'where d.id_mov in (select id_mov from movart where id_mov>'+IntToStr(IdMovAnterior)
                   +' and id_mov<'+IntToStr(Id_mov)+' and tipo=86) '
                   +'and d.id_articulo='+ModuloBD.qSS2.FieldByName('id_articulo').asstring
                   +' group by d.id_articulo, d.id_bodega, a.nombre, a.ID_GRUPO, g.nombre, d.id_bodega, b.nombre '
                   +'order by d.id_articulo';
               PQueryADO(ModuloBD.qSS5, s, 'o', '');

               s := 'insert into rptstockper_bodega (id_periodo, id_articulo, id_bodega, id_grupo, nombre_articulo, nombre_grupo,'
                   +'nombre_bodega, fecha, stock_sistema, stock_digitado, costo_al_cierre, id_comision, centralizado) values ('
                   +IntToStr(Periodo)+','
                   +ModuloBD.qSS5.FieldByName('id_articulo').asstring+','
                   +ModuloBD.qSS5.FieldByName('id_bodega').AsString+','
                   +ModuloBD.qSS5.FieldByName('id_grupo').AsString+','
                   +''''+ModuloBD.qSS5.FieldByName('NombreArticulo').AsString+''','
                   +''''+ModuloBD.qSS5.FieldByName('NombreGrupo').AsString+''','
                   +''''+ModuloBD.qSS5.FieldByName('NombreBodega').AsString+''','
                   +''''+DiaFiscal+''','
                   +'0,0,0,'
                   +''''+ ID_COMISION + ''', 1)';
               PQueryADO(ModuloBD.qSS4, s, 'e', '');

            end;

            ModuloBD.qSS2.Next;

         end;

         s := 'select m.id_mov, m.tipo, d.ID_articulo, (((d.costounit/(1+(a.impuesto2/100)))*0.19)+d.costounit) as costounit, '
             +'d.cant, a.impuesto2 from movart m, detmovart d, articulo a '
             +'where m.tipo=10 and m.id_mov=d.id_mov and d.id_articulo=a.id_articulo '
             +'and m.id_mov>' + IntToStr(IdMovAnterior)
             +' and m.id_mov<' + IntToStr(Id_mov) + ' order by m.id_mov';
         PQueryADO(ModuloBD.qSS2, s, 'o', '');

         while not(ModuloBD.qSS2.Eof) do begin

            PBarPrincipal.Stepit;

            IdArticulo := ModuloBD.qSS2.FieldByName('id_articulo').asinteger;
            Rebaje := ModuloBD.qSS2.FieldByName('costounit').AsFloat * ModuloBD.qSS2.FieldByName('cant').AsFloat;

            s := 'update rptstockper set costo_rebaje_ventas=isnull(costo_rebaje_ventas,0)+'
                +FloatToStr(Rebaje) + ' where id_articulo=' + IntToStr(IdArticulo)
                +' and id_periodo=' + IntToStr(Periodo);
            PQueryADO(ModuloBD.SS_Query, s, 'e', '');

            ModuloBD.qSS2.Next;

         end;

         s := 'select m.id_mov, m.tipo, d.ID_articulo, (((d.costounit/(1+(a.impuesto2/100)))*0.19)+d.costounit) as costounit, '
             +'d.cant, a.impuesto2 from movart m, detmovart d, articulo a '
             +'where m.tipo=86 and m.id_mov=d.id_mov and d.id_articulo=a.id_articulo '
             +'and m.id_mov>' + IntToStr(IdMovAnterior) + ' and m.id_mov<' + IntToStr(Id_mov)
             +' order by m.id_mov';
         PQueryADO(ModuloBD.qSS2, s, 'o', '');

         while not(ModuloBD.qSS2.Eof) do begin

            PBarPrincipal.Stepit;

            IdArticulo := ModuloBD.qSS2.FieldByName('id_articulo').asinteger;
            Rebaje := ModuloBD.qSS2.FieldByName('costounit').AsFloat * ModuloBD.qSS2.FieldByName('cant').AsFloat;

            s := 'update rptstockper set costo_rebaje_eventos=isnull(costo_rebaje_eventos,0)+'
                +FloatToStr(Rebaje)
                +' where id_articulo=' + IntToStr(IdArticulo)
                +' and id_periodo=' + IntToStr(Periodo);
            PQueryADO(ModuloBD.SS_Query, s, 'e', '');

            ModuloBD.qSS2.Next;

         end;

         FormatSettings.DateSeparator   := '-';
         FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

         s := 'select finicio,ftermino from periodo where id_periodo=' + IntToStr(Periodo);
         PQueryADO(ModuloBD.qSS1, s, 'o', '');

         FInicio  := ModuloBD.qSS1.FieldByName('finicio').asstring;
         FTermino := ModuloBD.qSS1.FieldByName('ftermino').asstring;

         s := 'select id_bodega from bodega where merma=1';
         PQueryADO(ModuloBD.qSS1, s, 'o', '');

         s := 'select T.id_transferencia, DT.cantidad as Cant, DT.id_articulo, '
             +'isnull(round(((DM.costounit/(1+(A.impuesto2/100)))*0.19)+DM.costounit,2),0) as costounit '
             +'from transferencia T inner join detalle_transferencia DT on DT.id_transferencia = T.id_transferencia '
             +'inner join detmovart DM on T.id_mov = DM.id_mov '
             +'inner join articulo A on DM.id_articulo = A.id_articulo '
             +'Where DM.mov=-1 and t.ID_BDESTINO=' + ModuloBD.qSS1.FieldByName('id_bodega').asstring
             +' and DT.id_articulo = DM.id_articulo';
         PQueryADO(ModuloBD.qSS1, s, 'o', '');

         while not(ModuloBD.qSS1.Eof) do begin

            IdArticulo := ModuloBD.qSS1.FieldByName('id_articulo').asinteger;
            CantMerma := ModuloBD.qSS1.FieldByName('Cant').AsFloat;
            CostoMerma := ModuloBD.qSS1.FieldByName('Cant').AsFloat * ModuloBD.qSS1.FieldByName('costounit').AsFloat;

            // se debe validar si el articulo no fue cargado en la planilla de stock_actual - 19/07/2023
            s := 'select id_articulo from rptstockper where id_periodo='+IntToStr(Periodo)
                +' and id_articulo='+IntToStr(IdArticulo);
            PQueryADO(ModuloBD.qSS2, s, 'o', '');

            if ModuloBD.qSS2.FieldByName('id_articulo').AsString <> '' then begin

               s := 'update rptstockper set merma=isnull(merma,0)+' + FloatToStr(CantMerma)
                   +',costo_mermas=isnull(costo_mermas,0)+' + FloatToStr(CostoMerma)
                   +' where id_articulo=' + IntToStr(IdArticulo) + ' and id_periodo=' + IntToStr(Periodo);
               PQueryADO(ModuloBD.qSS2, s, 'e', '');

            end
            else begin

               s := 'insert into RptStockPer (id_articulo,merma,id_periodo) values ('
                   +IntToStr(IdArticulo)+','
                   +FloatToStr(CantMerma)+','
                   +IntToStr(Periodo)+')';
               PQueryADO(ModuloBD.qSS2, s, 'e', '');

            end;

            ModuloBD.qSS1.Next;

         end;

         // SCOMPRAS
         squery := 'update rptstockper set scompras = 0 where id_periodo=' + IntToStr(Periodo);
         PQueryADO(ModuloBD.SS_Query3, squery, 'e', 'Cierre Periodo:Compras...');

         // probando haciendo un round(Num,2) - 04/08/2023

         s := 'select f.id_factura, d.id_articulo, round(sum(d.cantidad),2) as cantidad, c.invxcompra '
             +'from factura f, detalle_factura d, conversion_unid c '
             +'where f.id_factura=d.id_factura and d.id_articulo=c.id_articulo and f.fecha_guia is NULL '
             +'group by f.id_factura, d.id_articulo, c.invxcompra '
             +' UNION '
             +'select f.id_factura, d.id_articulo, round(sum(d.cantidad),2) as cantidad, c.invxcompra '
             +'from factura f '
             +'inner join detalle_factura d ON f.ID_FACTURA=d.ID_FACTURA '
             +'INNER JOIN conversion_unid c ON d.id_articulo=c.id_articulo '
             +'where f.fecha_guia IS NOT NULL AND f.ID_FACTURA IN (SELECT id_factura FROM guia WHERE id_mov>'
             +'(SELECT TOP 1 id_mov FROM (SELECT TOP 2 * FROM periodo where id_mov is not NULL ORDER BY id_periodo DESC) tmp order by id_periodo )) '
             +' group by f.id_factura, d.id_articulo, c.invxcompra';
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         while not(ModuloBD.qSS.Eof) do begin

            UCompras := ModuloBD.qSS.FieldByName('cantidad').AsFloat * ModuloBD.qSS.FieldByName('invxcompra').AsFloat;

            s := 'select id_articulo from rptstockper where id_periodo='+IntToStr(Periodo)
                +' and id_articulo='+ModuloBD.qSS.FieldByName('id_articulo').asstring;
            PQueryADO(ModuloBD.qSS2, s, 'o', '');

            if ModuloBD.qSS2.FieldByName('id_articulo').AsString <> '' then begin

               s := 'update rptstockper set scompras=isnull(scompras,0)+' + FloatToStr(UCompras)
                   +' where id_articulo=' + ModuloBD.qSS.FieldByName('id_articulo').asstring
                   +' and id_periodo=' + IntToStr(Periodo);
               PQueryADO(ModuloBD.qSS2, s, 'e', '');

            end
            else begin

               s := 'insert into RptStockPer (id_articulo,scompras,id_periodo) values ('
                   +ModuloBD.qSS.FieldByName('id_articulo').asstring+','
                   +FloatToStr(UCompras)+','
                   +IntToStr(Periodo)+')';
               PQueryADO(ModuloBD.qSS2, s, 'e', '');

            end;

            ModuloBD.qSS.Next;

         end;

         s := 'select g.id_guia, d.id_articulo, round(d.CANTIDAD2,2) as cantidad2, c.invxcompra from guia g, detalle_guia d, conversion_unid c '
             +'where g.id_guia=d.id_guia and g.estado <> ''A'' '
             +'and d.ID_ARTICULO=c.ID_ARTICULO and g.id_mov>' + IntToStr(IdMovAnterior)
             +' and g.id_mov<' + IntToStr(Id_mov);
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         while not(ModuloBD.qSS.Eof) do begin

            UCompras := ModuloBD.qSS.FieldByName('cantidad2').AsFloat * ModuloBD.qSS.FieldByName('invxcompra').AsFloat;

            s := 'select id_articulo from rptstockper where id_periodo='+IntToStr(Periodo)
                +' and id_articulo='+ModuloBD.qSS.FieldByName('id_articulo').asstring;
            PQueryADO(ModuloBD.qSS2, s, 'o', '');

            if ModuloBD.qSS2.FieldByName('id_articulo').AsString <> '' then begin

               s := 'update rptstockper set scompras=isnull(scompras,0)+' + FloatToStr(UCompras)
                   +' where id_articulo=' + ModuloBD.qSS.FieldByName('id_articulo').asstring
                   +' and id_periodo=' + IntToStr(Periodo);
               PQueryADO(ModuloBD.qSS2, s, 'e', '');

            end
            else begin

               s := 'insert into RptStockPer (id_articulo,scompras,id_periodo) values ('
                   +ModuloBD.qSS.FieldByName('id_articulo').asstring+','
                   +FloatToStr(UCompras)+','
                   +IntToStr(Periodo)+')';
               PQueryADO(ModuloBD.qSS2, s, 'e', '');

            end;

            ModuloBD.qSS.Next;

         end;

         s := 'select b.id_boletacompra, d.id_articulo, d.cantidad, c.invxcompra '
             +'from boleta_compra b, detalle_boleta_compra d, conversion_unid c '
             +'where b.id_boletacompra=d.id_boletacompra and d.id_articulo=c.id_articulo';
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         while not(ModuloBD.qSS.Eof) do begin

            UCompras := ModuloBD.qSS.FieldByName('cantidad').AsFloat * ModuloBD.qSS.FieldByName('invxcompra').AsFloat;

            s := 'select id_articulo from rptstockper where id_periodo='+IntToStr(Periodo)
                +' and id_articulo='+ModuloBD.qSS.FieldByName('id_articulo').asstring;
            PQueryADO(ModuloBD.qSS2, s, 'o', '');

            if ModuloBD.qSS2.FieldByName('id_articulo').AsString <> '' then begin

               s := 'update rptstockper set scompras=isnull(scompras,0)+' + FloatToStr(UCompras)
                   +' where id_articulo=' + ModuloBD.qSS.FieldByName('id_articulo').asstring
                   +' and id_periodo=' + IntToStr(Periodo);
               PQueryADO(ModuloBD.qSS2, s, 'e', '');

            end
            else begin

               s := 'insert into RptStockPer (id_articulo,scompras,id_periodo) values ('
                   +ModuloBD.qSS.FieldByName('id_articulo').asstring+','
                   +FloatToStr(UCompras)+','
                   +IntToStr(Periodo)+')';
               PQueryADO(ModuloBD.qSS2, s, 'e', '');

            end;

            ModuloBD.qSS.Next;

         end;

         squery := 'select id_articulo from rptstockper  where id_periodo=' + IntToStr(Periodo);
         PQueryADO(ModuloBD.qSS, squery, 'o', 'Cierre Periodo:Facturas sin guia');

         while not(ModuloBD.qSS.Eof) do begin

            squery := 'select  b.id_articulo, round(sum(b.dnc_cantidad), 2) as suma, c.invxcompra '
                     +' from nota_credito a, detalle_nc b, conversion_unid c '
                     +' where a.nc_clase in (5,95) '
                     +' and a.id_notacredito=b.id_notacredito '
                     +' and b.id_articulo=c.id_articulo '
                     +' and b.id_articulo=' + ModuloBD.qSS.FieldByName('id_articulo').asstring
                     +' group by b.id_articulo, c.invxcompra';
            PQueryADO(ModuloBD.qSS2, squery, 'o', 'Cierre Periodo:Facturas sin guia');

            if not ModuloBD.qSS2.Eof then begin

               if trim(ModuloBD.qSS2.FieldByName('suma').asstring) <> '' then begin

                  ARestar := ModuloBD.qSS2.FieldByName('suma').AsFloat * ModuloBD.qSS2.FieldByName('invxcompra').AsFloat;

                  squery := 'update RptStockPer set scompras=(isnull(scompras,0) - ' + FloatToStr(ARestar) + ')'
                           +' where id_articulo=' + ModuloBD.qSS.FieldByName('id_articulo').asstring
                           +' and id_periodo=' + IntToStr(Periodo);
                  PQueryADO(ModuloBD.qSS3, squery, 'e', 'Cierre Periodo:Facturas sin guia');

               end;

            end;

            ModuloBD.qSS.Next;

         end;

         s := 'update rptstockper set compras=0 where id_periodo=' + IntToStr(Periodo);
         PQueryADO(ModuloBD.qSS2, s, 'e', '');

         s := 'select d.id_articulo, round(sum(d.precio*d.cantidad),2) as total, round(sum(d.imp1),2) as imp1, '
             +'round(sum(d.imp2),2) as imp2, round(sum(d.desc_monto),2) as descto, round(sum(d.recargo_monto),2) as recargo '
             +'from factura f, detalle_factura d '
             +'where f.ID_FACTURA=d.ID_FACTURA and f.fecha_guia is NULL '
             +'group by d.id_articulo '
             +' UNION '
             +'select d.id_articulo, round(sum(d.precio*d.cantidad),2) as total, round(sum(d.imp1),2) as imp1, '
             +'round(sum(d.imp2),2) as imp2, round(sum(d.desc_monto),2) as descto, round(sum(d.recargo_monto),2) as recargo '
             +'from factura f '
             +'inner join detalle_factura d ON f.ID_FACTURA=d.ID_FACTURA '
             +'where f.fecha_guia IS NOT NULL AND f.ID_FACTURA IN (SELECT id_factura FROM guia WHERE id_mov>'
             +'(SELECT TOP 1 id_mov FROM (SELECT TOP 2 * FROM periodo where id_mov is not NULL ORDER BY id_periodo DESC) tmp order by id_periodo )) '
             +' group by d.id_articulo';
         PQueryADO(ModuloBD.qSS2, s, 'o', '');

         TotalFacturas := 0;

         AssignFile(arch,'Variables_COMPRAS_RptStockPer.txt');
            {$i-}
         append(arch);
            {$i+}

         if   IOResult<>0
         then Rewrite(arch);

         Writeln(arch,'************************************************');
         Writeln(arch,'DETALLE FACTURAS - FECHA: '+DateTimeToStr(Now));

         while not(ModuloBD.qSS2.Eof) do begin

            IdArticulo := ModuloBD.qSS2.FieldByName('id_articulo').asinteger;
            SubTotal := ModuloBD.qSS2.FieldByName('total').AsFloat
                        + ModuloBD.qSS2.FieldByName('imp1').AsFloat
                        + ModuloBD.qSS2.FieldByName('imp2').AsFloat
                        - ModuloBD.qSS2.FieldByName('descto').AsFloat
                        + ModuloBD.qSS2.FieldByName('recargo').AsFloat;

            Writeln(arch,'id_articulo: '+IntToStr(IdArticulo));
            Writeln(arch,'P*Q: '+FloatToStr(ModuloBD.qSS2.FieldByName('total').AsFloat));
            Writeln(arch,'imp1: '+FloatToStr(ModuloBD.qSS2.FieldByName('imp1').AsFloat));
            Writeln(arch,'imp2: '+FloatToStr(ModuloBD.qSS2.FieldByName('imp2').AsFloat));
            Writeln(arch,'descto: '+FloatToStr(ModuloBD.qSS2.FieldByName('descto').AsFloat));
            Writeln(arch,'recargo: '+FloatToStr(ModuloBD.qSS2.FieldByName('recargo').AsFloat));
            Writeln(arch,'Subtotal: '+FloatToStr(SubTotal));

            TotalFacturas := TotalFacturas + SubTotal;

            s := 'update rptstockper set compras=isnull(compras,0) + ' + FloatToStr(SubTotal)
                +' where id_articulo=' + IntToStr(IdArticulo)
                +' and id_periodo=' + IntToStr(Periodo);
            PQueryADO(ModuloBD.qSS3, s, 'e', '');

            ModuloBD.qSS2.Next;

         end;


         Writeln(arch,'************************************************');
         Writeln(arch,'');
         CloseFile(arch);

         // Actualizo la tabla de FACTURAS segun su detalle, para evitar diferencias de pesos - 27/10/2022
         s := 'select id_factura, nfactura, fecha, observacion, total, imp1, imp2, id_mov from factura';
         PQueryADO(ModuloBD.qSS2, s, 'o', '');

         while not(ModuloBD.qSS2.Eof) do begin

            s := 'select id_articulo, round(sum(precio*cantidad),2) as total, round(sum(imp1),2) as imp1, '
                +'round(sum(imp2),2) as imp2, round(sum(desc_monto),2) as descto, round(sum(recargo_monto),2) as recargo '
                +'from detalle_factura where ID_FACTURA = '+ModuloBD.qSS2.FieldByName('id_factura').asstring
                +' group by id_articulo';
            PQueryADO(ModuloBD.qSS3, s, 'o', '');

            TotalNeto    := 0;
            TotalImp1    := 0;
            TotalImp2    := 0;
            TotalDescto  := 0;
            TotalRecargo := 0;

            while not(ModuloBD.qSS3.Eof) do begin

               TotalNeto    := TotalNeto + ModuloBD.qSS3.FieldByName('total').AsFloat;
               TotalImp1    := TotalImp1 + ModuloBD.qSS3.FieldByName('imp1').AsFloat;
               TotalImp2    := TotalImp2 + ModuloBD.qSS3.FieldByName('imp2').AsFloat;
               TotalDescto  := TotalDescto + ModuloBD.qSS3.FieldByName('descto').AsFloat;
               TotalRecargo := TotalRecargo + ModuloBD.qSS3.FieldByName('recargo').AsFloat;

               ModuloBD.qSS3.Next;

            end;

            s := 'update factura set total=' + FloatToStr(TotalNeto - TotalDescto + TotalRecargo)
                +', imp1=' + FloatToStr(TotalImp1) + ', imp2=' + FloatToStr(TotalImp2)
                +', desc_monto=' + FloatToStr(TotalDescto)
                +', recargo_monto=' + FloatToStr(TotalRecargo)
                +' where id_factura=' + ModuloBD.qSS2.FieldByName('id_factura').asstring;
            PQueryADO(ModuloBD.qSS4, s, 'e', '');

            ModuloBD.qSS2.Next;

         end;

         s := 'select dg.id_articulo, round(sum(dg.precio2*dg.cantidad2),2) as total, round(sum(dg.desc_monto),2) as Descto, '
             +'round(sum(dg.recargo_monto),2) as recargo '
             +'from guia g, detalle_guia dg '
             +'where g.id_guia=dg.ID_GUIA and g.estado <> ''A'' '
             +'and g.id_mov>' + IntToStr(IdMovAnterior) + ' and g.id_mov<' + IntToStr(Id_mov)
             +' group by dg.id_articulo';
         PQueryADO(ModuloBD.qSS2, s, 'o', '');

         TotalGuias := 0;

         // se greban variables guias - 21/08/2023
         AssignFile(arch,'Variables_COMPRAS_RptStockPer.txt');
            {$i-}
         append(arch);
            {$i+}

         if   IOResult<>0
         then Rewrite(arch);

         Writeln(arch,'************************************************');
         Writeln(arch,'DETALLE GUIAS - FECHA: '+DateTimeToStr(Now));

         while not(ModuloBD.qSS2.Eof) do begin

            IdArticulo := ModuloBD.qSS2.FieldByName('id_articulo').asinteger;
            SubTotal := ModuloBD.qSS2.FieldByName('total').AsFloat
                        - ModuloBD.qSS2.FieldByName('descto').AsFloat
                        + ModuloBD.qSS2.FieldByName('recargo').AsFloat;

            s := 'select impuesto1, impuesto2 from articulo where id_articulo=' + IntToStr(IdArticulo);
            PQueryADO(ModuloBD.qSS3, s, 'o', '');

            Imp1G := ModuloBD.qSS3.FieldByName('impuesto1').AsFloat / 100;
            Imp2G := ModuloBD.qSS3.FieldByName('impuesto2').AsFloat / 100;

            SubTImp1 := SubTotal * Imp1G;
            SubTImp2 := SubTotal * Imp2G;

            SubTotal := SubTotal + SubTImp1 + SubTImp2;
            TotalGuias := TotalGuias + SubTotal;


            Writeln(arch,'id_articulo: '+IntToStr(IdArticulo));
            Writeln(arch,'P*Q: '+FloatToStr(ModuloBD.qSS2.FieldByName('total').AsFloat));
            Writeln(arch,'imp1: '+FloatToStr(SubTImp1));
            Writeln(arch,'imp2: '+FloatToStr(SubTImp2));
            Writeln(arch,'descto: '+FloatToStr(ModuloBD.qSS2.FieldByName('descto').AsFloat));
            Writeln(arch,'recargo: '+FloatToStr(ModuloBD.qSS2.FieldByName('recargo').AsFloat));
            Writeln(arch,'Subtotal: '+FloatToStr(SubTotal));

            s := 'update rptstockper set compras=isnull(compras,0) + ' + FloatToStr(SubTotal)
                +' where id_articulo=' + IntToStr(IdArticulo)
                +' and id_periodo=' + IntToStr(Periodo);
            PQueryADO(ModuloBD.qSS3, s, 'e', '');

            ModuloBD.qSS2.Next;

         end;

         Writeln(arch,'************************************************');
         Writeln(arch,'');
         CloseFile(arch);

         s := 'select d.id_articulo, sum(d.precio*d.cantidad) as total, sum(d.imp1) as imp1, '
             +'sum(d.imp2) as imp2, sum(d.descuento) as descto '
             +'from boleta_compra b, detalle_boleta_compra d where b.id_boletacompra=d.id_boletacompra '
             +'group by d.id_articulo';
         PQueryADO(ModuloBD.qSS2, s, 'o', '');

         TotalBoletasCompra := 0;

         AssignFile(arch,'Variables_COMPRAS_RptStockPer.txt');
            {$i-}
         append(arch);
            {$i+}

         if   IOResult<>0
         then Rewrite(arch);

         Writeln(arch,'************************************************');
         Writeln(arch,'DETALLE BOLETAS - FECHA: '+DateTimeToStr(Now));

         while not(ModuloBD.qSS2.Eof) do begin

            IdArticulo := ModuloBD.qSS2.FieldByName('id_articulo').asinteger;
            SubTotal := ModuloBD.qSS2.FieldByName('total').AsFloat
                        + ModuloBD.qSS2.FieldByName('imp1').AsFloat
                        + ModuloBD.qSS2.FieldByName('imp2').AsFloat
                        - ModuloBD.qSS2.FieldByName('descto').AsFloat;

            Writeln(arch,'id_articulo: '+IntToStr(IdArticulo));
            Writeln(arch,'P*Q: '+FloatToStr(ModuloBD.qSS2.FieldByName('total').AsFloat));
            Writeln(arch,'imp1: '+FloatToStr(ModuloBD.qSS2.FieldByName('imp1').AsFloat));
            Writeln(arch,'imp2: '+FloatToStr(ModuloBD.qSS2.FieldByName('imp2').AsFloat));
            Writeln(arch,'descto: '+FloatToStr(ModuloBD.qSS2.FieldByName('descto').AsFloat));
            Writeln(arch,'Subtotal: '+FloatToStr(SubTotal));


            TotalBoletasCompra := TotalBoletasCompra + SubTotal;

            s := 'update rptstockper set compras=isnull(compras,0) + ' + FloatToStr(SubTotal)
                +' where id_articulo=' + IntToStr(IdArticulo)
                +' and id_periodo=' + IntToStr(Periodo);
            PQueryADO(ModuloBD.qSS3, s, 'e', '');

            ModuloBD.qSS2.Next;

         end;

         Writeln(arch,'************************************************');
         Writeln(arch,'');
         CloseFile(arch);

         s := 'select n.id_notacredito, d.id_articulo, d.dnc_preciounit, (d.dnc_cantidad * cu.invxcompra) as cantidad, '
             +'a.IMPUESTO1, a.IMPUESTO2 '
             +'from nota_credito n, detalle_nc d, conversion_unid cu, articulo a '
             +'where n.id_notacredito=d.id_notacredito and d.id_articulo=cu.id_articulo and (n.nc_clase=5 or n.nc_clase=95) '
             +'and d.id_articulo=a.ID_ARTICULO order by d.id_articulo';
         PQueryADO(ModuloBD.qSS2, s, 'o', '');

         TotalNC := 0;

         while not(ModuloBD.qSS2.Eof) do begin

            IdArticulo := ModuloBD.qSS2.FieldByName('id_articulo').asinteger;
            SubTotal := (ModuloBD.qSS2.FieldByName('dnc_preciounit').AsFloat
                         + (ModuloBD.qSS2.FieldByName('dnc_preciounit').AsFloat * (ModuloBD.qSS2.FieldByName('IMPUESTO2').AsFloat / 100))
                         + (ModuloBD.qSS2.FieldByName('dnc_preciounit').AsFloat * (ModuloBD.qSS2.FieldByName('IMPUESTO1').AsFloat / 100)))
                         * ModuloBD.qSS2.FieldByName('cantidad').AsFloat;

            TotalNC := TotalNC + SubTotal;

            s := 'update rptstockper set compras=isnull(compras,0) - ' + FloatToStr(SubTotal)
                +' where id_articulo=' + IntToStr(IdArticulo)
                +' and id_periodo=' + IntToStr(Periodo);
            PQueryADO(ModuloBD.qSS3, s, 'e', '');

            ModuloBD.qSS2.Next;

         end;

         s := 'update rptstockper set consumo_directo=0 where id_periodo=' + IntToStr(Periodo);
         PQueryADO(ModuloBD.qSS, s, 'e', '');

         s := 'select  id_articulo,sum(cantidad) as consumos from detalle_consumo_directo group by id_articulo';
         PQueryADO(ModuloBD.qSS, s, 'o', 'Cierre Periodo:obteniendo la suma de los consumos del periodo');

         while not ModuloBD.qSS.Eof do begin

            id_articulo       := ModuloBD.qSS.FieldByName('id_articulo').asinteger;
            consumos_directos := ModuloBD.qSS.FieldByName('consumos').AsFloat;

            s := 'select id_articulo from rptstockper where id_periodo='+IntToStr(Periodo)
                +' and id_articulo='+ModuloBD.qSS.FieldByName('id_articulo').asstring;
            PQueryADO(ModuloBD.qSS2, s, 'o', '');

            if ModuloBD.qSS2.FieldByName('id_articulo').AsString <> '' then begin

               s := 'update rptstockper set consumo_directo = ' + Format('%12.2f', [consumos_directos])
                   +' where id_articulo = ' + IntToStr(id_articulo)
                   +' and id_periodo = ' + IntToStr(Periodo);
               PQueryADO(ModuloBD.qSS3, s, 'e', 'Cierre Periodo: updateando los consumos del periodo');

            end
            else begin

               s := 'insert into RptStockPer (id_articulo,consumo_directo,id_periodo) values ('
                   +ModuloBD.qSS.FieldByName('id_articulo').asstring+','
                   +Format('%12.2f', [consumos_directos])+','
                   +IntToStr(Periodo)+')';
               PQueryADO(ModuloBD.qSS3, s, 'e', '');

            end;

            ModuloBD.qSS.Next;

         end;

         s := 'update rptstockper set costo_consumo_directo=0 where id_periodo=' + IntToStr(Periodo);
         PQueryADO(ModuloBD.qSS, s, 'e', '');

         s := 'select d.id_articulo, d.total, a.impuesto2 from consumo_directo c, detalle_consumo_directo d, articulo a '
             +'where c.ID_CONSUMODIRECTO=d.ID_CONSUMODIRECTO and d.id_articulo=a.id_articulo';
         PQueryADO(ModuloBD.qSS2, s, 'o', '');

         while not(ModuloBD.qSS2.Eof) do begin

            IdArticulo := ModuloBD.qSS2.FieldByName('id_articulo').asinteger;
            SubTotal   := (ModuloBD.qSS2.FieldByName('total').AsFloat / (1 + (ModuloBD.qSS2.FieldByName('impuesto2').AsFloat / 100))) * 0.19
                          + ModuloBD.qSS2.FieldByName('total').AsFloat;

            s := 'update rptstockper set costo_consumo_directo=isnull(costo_consumo_directo,0)+' + FloatToStr(SubTotal)
                +' where id_articulo=' + IntToStr(IdArticulo)
                +' and id_periodo=' + IntToStr(Periodo);
            PQueryADO(ModuloBD.qSS3, s, 'e', '');

            ModuloBD.qSS2.Next;

         end;

         if USA_RPT_PRODUCCION then begin

            s := 'select DP.id_articulo, sum(DP.rendimiento) as total_produccion, DP.movimiento,'
                +'A.nombre, CU.id_unid_inventario, U.abrev '
                +'from detalle_produccion DP,articulo A, conversion_unid CU, unidad U '
                +'where DP.id_articulo=A.id_articulo and '
                +'DP.id_articulo=CU.id_articulo and '
                +'CU.id_unid_inventario=U.id_unidad and '
                +'A.id_receta is not null '
                +'group by DP.id_articulo, DP.movimiento, A.nombre,CU.id_unid_inventario, U.abrev';
            PQueryADO(ModuloBD.qSS, s, 'o', 'buscando las producciones del periodo');

            while not ModuloBD.qSS.Eof do begin

               id_articulo_prod  := ModuloBD.qSS.FieldByName('id_articulo').asstring;
               nombre_articulo   := ModuloBD.qSS.FieldByName('nombre').asstring;
               abrev_prod        := ModuloBD.qSS.FieldByName('abrev').asstring;
               inv_inicial_prod  := FloatToStr(FnBuscaSInicialArtProducido(strtoint(id_articulo_prod), Periodo));
               uso_ideal_recetas := FloatToStr(FnBuscaUsoRecetaArtProducido(strtoint(id_articulo_prod), Periodo));
               Consumos          := FloatToStr(FnBuscaConsumosArtProducido(strtoint(id_articulo_prod), Periodo));
               Movimiento        := ModuloBD.qSS.FieldByName('movimiento').asinteger;

               if Movimiento > 0 then begin

                  if   ModuloBD.qSS.FieldByName('total_produccion').asstring = ''
                  then total_prod := '0'
                  else total_prod := ModuloBD.qSS.FieldByName('total_produccion').asstring;

                  total_uso_ideal := '0';

               end
               else begin

                  if   ModuloBD.qSS.FieldByName('total_produccion').asstring = ''
                  then total_uso_ideal := '0'
                  else total_uso_ideal := ModuloBD.qSS.FieldByName('total_produccion').asstring;

                  total_prod := '0';

               end;

               s := 'select id_articulo from rptprodper where id_articulo = ' + id_articulo_prod
                   +' and id_periodo = ' + IntToStr(Periodo);
               PQueryADO(ModuloBD.qSS3, s, 'o', 'Buscando articulo elaborado en RptProdPer');

               if ModuloBD.qSS3.Eof then
                  s := 'INSERT INTO rptprodper (ID_ARTICULO,NOMBRE_ARTICULO,ABREV,INV_INICIAL,PRODUCCION,'
                      +'USO_IDEAL_RECETA,USO_IDEAL_PRODUCCION,ID_PERIODO,CONSUMOS) VALUES ('
                      +id_articulo_prod + ',''' + nombre_articulo + ''','''
                      +abrev_prod + ''','
                      +inv_inicial_prod + ','
                      +total_prod + ','
                      +uso_ideal_recetas + ','
                      +total_uso_ideal + ','
                      +IntToStr(Periodo) + ','
                      +Consumos + ')'
               else
               if Movimiento > 0
               then s := 'update rptprodper set produccion=' + total_prod
                        +' where id_articulo = ' + id_articulo_prod
                        +' and id_periodo = ' + IntToStr(Periodo)
               else s := 'update rptprodper set uso_ideal_produccion=' + total_uso_ideal
                        +' where id_articulo = ' + id_articulo_prod
                        +' and id_periodo = ' + IntToStr(Periodo);

               PQueryADO(ModuloBD.qSS3, s, 'e', 'insertando registros en rptprodper');

               s := 'update rptstockper set produccion_stock=' + total_prod
                   +' where id_articulo = ' + id_articulo_prod + ' and id_periodo=' + IntToStr(Periodo);
               PQueryADO(ModuloBD.qSS3, s, 'e', '');

               ModuloBD.qSS.Next;

            end;

            // Aqui se insertaran los rebajes por produccion - 22/11/2021
            s := 'select id_articulo,sum(cantidad) as cant_rebaje from detalle_produccion where movimiento=-1 '
                +'group by id_articulo order by id_articulo';
            PQueryADO(ModuloBD.qSS, s, 'o', 'buscando las producciones del periodo');

            while not ModuloBD.qSS.Eof do begin

               s := 'update rptstockper set rebaje_produccion=' + FloatToStr(ModuloBD.qSS.FieldByName('cant_rebaje').AsFloat)
                   +' where id_articulo=' + ModuloBD.qSS.FieldByName('id_articulo').asstring
                   +' and id_periodo=' + IntToStr(Periodo);
               PQueryADO(ModuloBD.qSS3, s, 'e', '');

               ModuloBD.qSS.Next;

            end;

            // Actualizado el costo de los rebajes por produccion - se cambia la query, para incluir el IVA al costo - 27/01/2022
            s := 'select sum(dp.cantidad*(((dp.costo/(1+(a.impuesto2/100)))*0.19)+dp.costo)) as costo_rebaje_produccion, dp.id_articulo '
                +'from detalle_produccion dp, articulo a where dp.movimiento=-1 and dp.ID_ARTICULO=a.ID_ARTICULO group by dp.id_articulo';
            PQueryADO(ModuloBD.qSS, s, 'o', '');

            while not ModuloBD.qSS.Eof do begin

               s := 'update rptstockper set costo_rebaje_produccion=' + FloatToStr(ModuloBD.qSS.FieldByName('costo_rebaje_produccion').AsFloat)
                   +' where id_articulo=' + ModuloBD.qSS.FieldByName('id_articulo').asstring
                   +' and id_periodo=' + IntToStr(Periodo);
               PQueryADO(ModuloBD.qSS3, s, 'e', '');

               ModuloBD.qSS.Next;

            end;

            // Actualizo el costo de las alzas de produccion - se cambia la query, para incluir el IVA en el costo - 27/01/2022
            s := 'select sum(dp.cantidad*(((dp.costo/(1+(a.impuesto2/100)))*0.19)+dp.costo)) as costo_produccion, dp.id_articulo '
                +'from detalle_produccion dp, articulo a where dp.movimiento=1 and dp.ID_ARTICULO=a.ID_ARTICULO group by dp.id_articulo';
            PQueryADO(ModuloBD.qSS, s, 'o', '');

            while not ModuloBD.qSS.Eof do begin

               s := 'update rptstockper set costo_produccion=' + FloatToStr(ModuloBD.qSS.FieldByName('costo_produccion').AsFloat)
                   +' where id_articulo=' + ModuloBD.qSS.FieldByName('id_articulo').asstring
                   +' and id_periodo=' + IntToStr(Periodo);
               PQueryADO(ModuloBD.qSS3, s, 'e', '');

               ModuloBD.qSS.Next;

            end;

         end;

         s := 'update rptstockper set costo_ajuste_bodega=0, cantidad_ajuste_bodega=0 where id_periodo=' + IntToStr(Periodo);
         PQueryADO(ModuloBD.qSS4, s, 'e', '');

         FormatSettings.DateSeparator := '-';
         FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

         s := 'select n.id_notacredito, n.id_mov, dnc.id_articulo, dnc.DNC_PRECIOUNIT, dnc.DNC_CANTIDAD, dnc.DNC_CANTIDAD_NUEVA, '
             +'dnc.DNC_PRECIOUNIT_MODIFICADO, a.IMPUESTO2 '
             +'from nota_credito n, detalle_nc dnc, articulo a '
             +'where n.nc_clase=8 and n.id_mov>' + IntToStr(IdMovAnterior)
             +' and n.ID_MOV<' + IntToStr(Id_mov) + ' and n.id_notacredito=dnc.ID_NOTACREDITO and dnc.id_articulo=a.ID_ARTICULO '
             +'order by id_notacredito';
         PQueryADO(ModuloBD.qSS2, s, 'o', '');

         while not(ModuloBD.qSS2.Eof) do begin

            if   ModuloBD.qSS2.FieldByName('DNC_CANTIDAD_NUEVA').asstring <> ''
            then CantNEW := ModuloBD.qSS2.FieldByName('DNC_CANTIDAD_NUEVA').AsFloat
            else CantNEW := 0;

            if   ModuloBD.qSS2.FieldByName('DNC_CANTIDAD').asstring <> ''
            then CantOLD := ModuloBD.qSS2.FieldByName('DNC_CANTIDAD').AsFloat
            else CantOLD := 0;

            if   ModuloBD.qSS2.FieldByName('DNC_PRECIOUNIT').asstring <> ''
            then CostoUnitOLD := ModuloBD.qSS2.FieldByName('DNC_PRECIOUNIT').AsFloat
            else CostoUnitOLD := 0;

            if   ModuloBD.qSS2.FieldByName('DNC_PRECIOUNIT_MODIFICADO').asstring <> ''
            then CostoUnitNEW := ModuloBD.qSS2.FieldByName('DNC_PRECIOUNIT_MODIFICADO').AsFloat
            else CostoUnitNEW := 0;

            DifernciaCantidad := CantNEW - CantOLD;
            ValorizaDiferencia := (CantNEW - CantOLD) * CostoUnitOLD + (CostoUnitNEW - CostoUnitOLD) * CantNEW;
            IVA := ValorizaDiferencia / (1 + (ModuloBD.qSS2.FieldByName('impuesto2').AsFloat / 100)) * 0.19;

            s := 'update rptstockper set costo_ajuste_bodega=isnull(costo_ajuste_bodega,0)+' + Format('%12.2f', [(ValorizaDiferencia + IVA)])
                +',cantidad_ajuste_bodega=cantidad_ajuste_bodega+' + FloatToStr(DifernciaCantidad)
                +' where id_articulo=' + ModuloBD.qSS2.FieldByName('id_articulo').asstring
                +' and id_periodo=' + IntToStr(Periodo);
            PQueryADO(ModuloBD.qSS4, s, 'e', '');

            ModuloBD.qSS2.Next;

         end;

         s := 'select id_articulo, costo, isnull(round(sfinal,2),0) as sfinal '
             +'from RptStockPer where id_periodo=' + IntToStr(Periodo - 1)
             +' order by id_articulo ';
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         while not(ModuloBD.qSS.Eof) do begin

            CostoInvFinalReal := ModuloBD.qSS.FieldByName('costo').AsFloat * ModuloBD.qSS.FieldByName('sfinal').AsFloat;

            s := 'update rptstockper set costo_inv_inicial=' + FloatToStr(CostoInvFinalReal)
                +' where id_articulo=' + ModuloBD.qSS.FieldByName('id_articulo').asstring
                +' and id_periodo=' + IntToStr(Periodo);
            PQueryADO(ModuloBD.qSS3, s, 'e', '');

            ModuloBD.qSS.Next;

         end;

         // TRASPASO A HISTORICOS (facturas)
         s := 'update factura set subida_cloud=0 where subida_cloud is NULL';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         s := 'select * from factura order by id_factura';
         PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Facturas a Registros Historicos (Datos)...';

         while not(ModuloBD.qSS_Source.Eof) do begin

            if   ModuloBD.qSS_Source.FieldByName('fecha_pago').asstring = ''
            then FechaPagoFactura := '1900-01-01'
            else FechaPagoFactura := fechabd(ModuloBD.qSS_Source.FieldByName('fecha_pago').asdatetime);

            if   ModuloBD.qSS_Source.FieldByName('id_mov').asstring = ''
            then IdMovFactura := '0'
            else IdMovFactura := ModuloBD.qSS_Source.FieldByName('id_mov').asstring;

            if   ModuloBD.qSS_Source.FieldByName('exenta').asstring = ''
            then FacturaExenta := '0'
            else FacturaExenta := ModuloBD.qSS_Source.FieldByName('exenta').asstring;

            if   ModuloBD.qSS_Source.FieldByName('totalflete').asstring = ''
            then TotalFleteFactura := '0'
            else TotalFleteFactura := ModuloBD.qSS_Source.FieldByName('totalflete').asstring;

            PBarPrincipal.Stepit;

            pagado := ModuloBD.qSS_Source.FieldByName('Pagado').asinteger;

            if   ModuloBD.qSS_Source.FieldByName('centralizado').asstring = ''
            then CENTRALIZADO := '1'
            else CENTRALIZADO := ModuloBD.qSS_Source.FieldByName('centralizado').asstring;


            squery := 'Insert into FActuraHist (id_factura, nfactura, id_proveedor, fecha, Fecha_Sistema, Observacion, '
                     +'ObservacionUsuario,Total, id_periodo, pagado, imp1, imp2, desc_porcent, desc_monto, recargo_porcent,'
                     +'recargo_monto, fecha_vencimiento, id_clasificacioncompra, id_orden, id_facturacentralizador, '
                     +'estadocentralizador, banco, numero_cuenta, numero_documento, fecha_pago, totalflete, reduce_imp, '
                     +'id_mov, subida_cloud, fecha_guia, exenta, id_comision, centralizado) '
                     +' values ('
                     + '''' + ModuloBD.qSS_Source.FieldByName('id_factura').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('nfactura').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('id_proveedor').asstring + ''','
                     + '''' + fechabd(ModuloBD.qSS_Source.FieldByName('Fecha').asdatetime) + ''','
                     + '''' + fechabd(ModuloBD.qSS_Source.FieldByName('Fecha_Sistema').asdatetime) + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('Observacion').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('ObservacionUsuario').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('Total').asstring + ''','
                     + '''' + IntToStr(Periodo) + ''',' + IntToStr(pagado) + ','
                     + '''' + ModuloBD.qSS_Source.FieldByName('imp1').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('imp2').asstring + ''','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('DESC_PORCENT').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('DESC_MONTO').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('RECARGO_PORCENT').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('RECARGO_MONTO').asstring) + ','
                     + '''' + fechabd(ModuloBD.qSS_Source.FieldByName('fecha_vencimiento').asdatetime) + ''','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_clasificacioncompra').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_orden').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_facturacentralizador').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('estadocentralizador').asstring) + ','
                     + '''' + ModuloBD.qSS_Source.FieldByName('banco').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('numero_cuenta').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('numero_documento').asstring + ''','
                     + '''' + FechaPagoFactura + ''','
                     + TotalFleteFactura + ','
                     + ModuloBD.qSS_Source.FieldByName('reduce_imp').asstring + ','
                     + IdMovFactura + ','
                     + ModuloBD.qSS_Source.FieldByName('subida_cloud').asstring + ','
                     + '''' + fechabd(ModuloBD.qSS_Source.FieldByName('fecha_guia').asdatetime) + ''','
                     + FacturaExenta + ','
                     + '''' + ID_COMISION + ''','
                     + CENTRALIZADO + ')';
            PQueryADO(ModuloBD.qSS_Target, squery, 'e', '');

            ModuloBD.qSS_Source.Next;

         end;

         // Lleno detalle_facturahist
         s := 'select * from detalle_factura order by id_factura';
         PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Facturas a Registros Historicos (Detalles)...';

         while not(ModuloBD.qSS_Source.Eof) do begin

            PBarPrincipal.Stepit;

            if   ModuloBD.qSS_Source.FieldByName('centralizado').asstring = ''
            then CENTRALIZADO := '1'
            else CENTRALIZADO := ModuloBD.qSS_Source.FieldByName('centralizado').asstring;

            if   ModuloBD.qSS_Source.FieldByName('fleteunit').asstring = ''
            then FleteUnitFactura := '0'
            else FleteUnitFactura := ModuloBD.qSS_Source.FieldByName('fleteunit').asstring;




            ModuloBD.qSS_Target.SQL.clear;

            squery := 'Insert into detalle_FacturaHist (id_factura, id_articulo, cantidad, precio, imp1, imp2, desc_monto, '
                     +'recargo_monto, fleteunit, subida_cloud, id_detalle_factura, id_comision, centralizado) '
                     +' values ('
                     + '''' + ModuloBD.qSS_Source.FieldByName('id_factura').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('id_Articulo').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('cantidad').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('precio').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('Imp1').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('imp2').asstring + ''','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('DESC_MONTO').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('RECARGO_MONTO').asstring) + ','
                     + FleteUnitFactura + ','
                     + ModuloBD.qSS_Source.FieldByName('subida_cloud').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('id_detalle_factura').asstring + ','
                     + '''' + ID_COMISION + ''','
                     + CENTRALIZADO + ')';
            PQueryADO(ModuloBD.qSS_Target, squery, 'e', '');

            ModuloBD.qSS_Source.Next;

         end;

         // Llena guiahist
         s := 'select * from guia where id_factura is not null';
         PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Guias de Despacho a Registros Historicos...';

         while not(ModuloBD.qSS_Source.Eof) do begin

            PBarPrincipal.Stepit;
            ModuloBD.qSS_Target.SQL.clear;

            if   ModuloBD.qSS_Source.FieldByName('id_mov').asstring = ''
            then IdMovGuia := '0'
            else IdMovGuia := ModuloBD.qSS_Source.FieldByName('id_mov').asstring;

            if   ModuloBD.qSS_Source.FieldByName('centralizado').asstring = ''
            then CENTRALIZADO := '1'
            else CENTRALIZADO := ModuloBD.qSS_Source.FieldByName('centralizado').asstring;

            squery := 'Insert into guiaHist (id_guia, nguia, id_orden, fecha, estado, id_factura, id_proveedor, estado2, '
                     +'fecha_sistema, id_periodo, desc_porcent, desc_monto, recargo_porcent, recargo_monto, '
                     +'id_guiacentralizador, estadocentralizador, fletetotal, id_mov, subida_cloud, id_comision, '
                     +'centralizado) values ('
                     + ModuloBD.qSS_Source.FieldByName('id_guia').asstring + ','
                     + '''' + ModuloBD.qSS_Source.FieldByName('nguia').asstring + ''','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_orden').asstring) + ','
                     + '''' + fechabd(ModuloBD.qSS_Source.FieldByName('fecha').asdatetime) + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('estado').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('id_factura').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('id_proveedor').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('estado2').asstring + ''','
                     + '''' + fechabd(ModuloBD.qSS_Source.FieldByName('fecha_sistema').asdatetime) + ''','
                     + '''' + IntToStr(Periodo) + ''','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('DESC_PORCENT').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('DESC_MONTO').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('RECARGO_PORCENT').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('RECARGO_MONTO').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_guiacentralizador').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('estadocentralizador').asstring) + ','
                     + ModuloBD.qSS_Source.FieldByName('fletetotal').asstring + ','
                     + IdMovGuia + ','
                     + ModuloBD.qSS_Source.FieldByName('subida_cloud').asstring + ','
                     + '''' + ID_COMISION + ''','
                     + CENTRALIZADO + ')';

            if ModuloBD.qSS_Source.FieldByName('id_factura').asinteger >= 0 then begin

               PQueryADO(ModuloBD.qSS_Target, squery, 'e', '');

               PQueryADO(ModuloBD.qSS, 'SELECT * FROM detalle_guia WHERE id_guia='+ModuloBD.qSS_Source.FieldByName('id_guia').asstring, 'o', 'Traspasando detalle guias');

               while not(ModuloBD.qSS.Eof) do begin

                  if   ModuloBD.qSS.FieldByName('centralizado').asstring = ''
                  then CENTRALIZADO := '1'
                  else CENTRALIZADO := ModuloBD.qSS.FieldByName('centralizado').asstring;


                  s := 'INSERT INTO detalle_guiahist (ID_GUIA, ID_ARTICULO, CANTIDAD, PRECIO, CANTIDAD2, PRECIO2, DESC_MONTO, '
                      +'RECARGO_MONTO, fleteunit, subida_cloud, id_detalle_guia, id_comision, centralizado) VALUES ('
                      + ModuloBD.qSS.FieldByName('id_guia').asstring + ','
                      + ModuloBD.qSS.FieldByName('id_articulo').asstring + ','
                      + ModuloBD.qSS.FieldByName('cantidad').asstring + ','
                      + ModuloBD.qSS.FieldByName('precio').asstring + ','
                      + ModuloBD.qSS.FieldByName('cantidad2').asstring + ','
                      + ModuloBD.qSS.FieldByName('precio2').asstring + ','
                      + StrOkOrNull(ModuloBD.qSS.FieldByName('DESC_MONTO').asstring) + ','
                      + StrOkOrNull(ModuloBD.qSS.FieldByName('RECARGO_MONTO').asstring) + ','
                      + ModuloBD.qSS.FieldByName('fleteunit').asstring + ','
                      + ModuloBD.qSS.FieldByName('subida_cloud').asstring + ','
                      + ModuloBD.qSS.FieldByName('id_detalle_guia').asstring + ','
                      + '''' + ID_COMISION + ''','
                      + CENTRALIZADO + ')';
                  PQueryADO(ModuloBD.qSS2, s, 'e', '');

                  ModuloBD.qSS.Next;

               end;

            end;

            ModuloBD.qSS_Source.Next;

         end;

         // Traspaso a historicos BOLETAS COMPRAS - 11/04/2022
         s := 'update boleta_compra set descuento_monto=0 where descuento_monto is NULL';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         s := 'select * from boleta_compra order by id_boletacompra';
         PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Boletas de Compra a Registros Historicos (Datos)...';

         // se aagrega esta opcion para traspasar a historicos - 12/04/2022
         s := 'SET IDENTITY_INSERT boleta_compra_hist ON';
         PQueryADO(ModuloBD.qSS_Target, s, 'e', '');

         while not(ModuloBD.qSS_Source.Eof) do begin

            if   ModuloBD.qSS_Source.FieldByName('id_mov').asstring = ''
            then IdMovFactura := '0'
            else IdMovFactura := ModuloBD.qSS_Source.FieldByName('id_mov').asstring;

            if   ModuloBD.qSS_Source.FieldByName('centralizado').asstring = ''
            then CENTRALIZADO := '1'
            else CENTRALIZADO := ModuloBD.qSS_Source.FieldByName('centralizado').asstring;

            PBarPrincipal.Stepit;

            squery := 'Insert into boleta_compra_hist (id_boletacompra, numero_boleta, id_proveedor, fecha_compra, total, '
                    + 'imp1, imp2, descuento_monto, fecha_sistema, id_clasificacioncompra, id_mov, subida_cloud, '
                    + 'id_comision, centralizado) VALUES ('
                    + ModuloBD.qSS_Source.FieldByName('id_boletacompra').asstring + ','
                    + '''' + ModuloBD.qSS_Source.FieldByName('numero_boleta').asstring + ''','
                    + ModuloBD.qSS_Source.FieldByName('id_proveedor').asstring + ','
                    + '''' + fechabd(ModuloBD.qSS_Source.FieldByName('fecha_compra').asdatetime) + ''','
                    + ModuloBD.qSS_Source.FieldByName('total').asstring + ','
                    + ModuloBD.qSS_Source.FieldByName('imp1').asstring + ','
                    + ModuloBD.qSS_Source.FieldByName('imp2').asstring + ','
                    + ModuloBD.qSS_Source.FieldByName('descuento_monto').asstring + ','
                    + '''' + fechabd(ModuloBD.qSS_Source.FieldByName('fecha_sistema').asdatetime) + ''','
                    + ModuloBD.qSS_Source.FieldByName('id_clasificacioncompra').asstring + ','
                    + ModuloBD.qSS_Source.FieldByName('id_mov').asstring + ','
                    + ModuloBD.qSS_Source.FieldByName('subida_cloud').asstring + ','
                    + '''' + ID_COMISION + ''','
                    + CENTRALIZADO + ')';
            PQueryADO(ModuloBD.qSS_Target, squery, 'e', '');


            ModuloBD.qSS_Source.Next;

         end;

         s := 'SET IDENTITY_INSERT boleta_compra_hist OFF';
         PQueryADO(ModuloBD.qSS_Target, s, 'e', '');

         // Lleno detalle de boletas de compra
         s := 'select * from detalle_boleta_compra order by id_boletacompra';
         PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Boletas de Compra a Registros Historicos (Detalles)...';

         while not(ModuloBD.qSS_Source.Eof) do begin

            PBarPrincipal.Stepit;

            if   ModuloBD.qSS_Source.FieldByName('centralizado').asstring = ''
            then CENTRALIZADO := '1'
            else CENTRALIZADO := ModuloBD.qSS_Source.FieldByName('centralizado').asstring;

            ModuloBD.qSS_Target.SQL.clear;

            squery := 'Insert into detalle_boleta_compra_hist (id_boletacompra, id_articulo, cantidad, precio, imp1, '
                     +'imp2, descuento, subida_cloud, id_comision, centralizado) values ('
                     + ModuloBD.qSS_Source.FieldByName('id_boletacompra').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('id_articulo').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('cantidad').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('precio').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('imp1').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('imp2').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('descuento').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('subida_cloud').asstring + ','
                     + '''' + ID_COMISION + ''','
                     + CENTRALIZADO + ')';
            PQueryADO(ModuloBD.qSS_Target, squery, 'e', '');

            ModuloBD.qSS_Source.Next;

         end;

         // TRASPADO A HISTORICOS (NOTAS DE CREDITO)
         s := 'select id_notacredito, nc_fecha, nc_ndocto, nc_estado, nc_tipo, nc_clase, id_proveedor, id_mov,'
            + 'id_factura, id_nc_centralizador, estado_centralizador, subida_cloud, descripcion, id_operador,'
            + 'convert(varchar,hora,8) as [hora], folio_ajuste_bodega, folio_nota_credito, id_razonajustebodega, '
            + 'estado_ajuste_bodega, id_bodega_ajuste, id_operador_solicita, id_operador_autoriza, centralizado '
            + 'from nota_credito';
         PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Notas de Credito a Registros Historicos (Datos)...';

         while not(ModuloBD.qSS_Source.Eof) do begin

            if   ModuloBD.qSS_Source.FieldByName('centralizado').asstring = ''
            then CENTRALIZADO := '1'
            else CENTRALIZADO := ModuloBD.qSS_Source.FieldByName('centralizado').asstring;

            if ModuloBD.qSS_Source.FieldByName('id_operador').asstring = '' then begin

               s := 'select id_operador from operador_transaccion '
                   +'where fecha=''' + fechabd(ModuloBD.qSS_Source.FieldByName('nc_fecha').asdatetime) + ''' '
                   +' and id_tipo_registro=14 and n_registro=' + ModuloBD.qSS_Source.FieldByName('nc_ndocto').asstring;
               PQueryADO(ModuloBD.qSS_Target, s, 'o', '');

               if   ModuloBD.qSS_Target.FieldByName('id_operador').asstring = ''
               then IdOpNC := '1'
               else IdOpNC := ModuloBD.qSS_Target.FieldByName('id_operador').asstring;

            end
            else IdOpNC := ModuloBD.qSS_Source.FieldByName('id_operador').asstring;

            if   ModuloBD.qSS_Source.FieldByName('folio_ajuste_bodega').asstring = ''
            then FolioAjusteBodega := '0'
            else FolioAjusteBodega := ModuloBD.qSS_Source.FieldByName('folio_ajuste_bodega').asstring;

            if   ModuloBD.qSS_Source.FieldByName('folio_nota_credito').asstring = ''
            then FolioNotaCredito := '0'
            else FolioNotaCredito := ModuloBD.qSS_Source.FieldByName('folio_nota_credito').asstring;

            if   ModuloBD.qSS_Source.FieldByName('id_razonajustebodega').asstring = ''
            then IdRazonAjusteBodega := '0'
            else IdRazonAjusteBodega := ModuloBD.qSS_Source.FieldByName('id_razonajustebodega').asstring;

            if   ModuloBD.qSS_Source.FieldByName('id_bodega_ajuste').asstring = ''
            then IdBodegaAjusteNC := '0'
            else IdBodegaAjusteNC := ModuloBD.qSS_Source.FieldByName('id_bodega_ajuste').asstring;

            if   ModuloBD.qSS_Source.FieldByName('id_operador_solicita').asstring = ''
            then IdOpSolicitaNC := '0'
            else IdOpSolicitaNC := ModuloBD.qSS_Source.FieldByName('id_operador_solicita').asstring;

            if   ModuloBD.qSS_Source.FieldByName('id_operador_autoriza').asstring = ''
            then IdOpAutorizaNC := '0'
            else IdOpAutorizaNC := ModuloBD.qSS_Source.FieldByName('id_operador_autoriza').asstring;

            PBarPrincipal.Stepit;

            squery := 'Insert into nota_credito_hist (ID_NOTACREDITO, NC_FECHA, NC_NDOCTO, NC_ESTADO, NC_TIPO, '
                     +'NC_CLASE, ID_PROVEEDOR, ID_MOV, id_periodo, id_factura, subida_cloud, id_operador, '
                     +'descripcion, hora, folio_ajuste_bodega, folio_nota_credito, id_razonajustebodega, '
                     +'estado_ajuste_bodega, id_bodega_ajuste, id_operador_solicita, id_operador_autoriza,'
                     +'id_comision, centralizado) values ('
                     + ModuloBD.qSS_Source.FieldByName('id_notacredito').asstring + ','
                     + '''' + fechabd(ModuloBD.qSS_Source.FieldByName('nc_fecha').asdatetime) + ''','
                     + ModuloBD.qSS_Source.FieldByName('nc_ndocto').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('nc_estado').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('nc_tipo').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('nc_clase').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('id_proveedor').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('id_mov').asstring + ','
                     + IntToStr(Periodo) + ','
                     + ModuloBD.qSS_Source.FieldByName('id_factura').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('subida_cloud').asstring + ','
                     + IdOpNC + ','
                     + '''' + ModuloBD.qSS_Source.FieldByName('descripcion').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('hora').asstring + ''','
                     + FolioAjusteBodega + ','
                     + FolioNotaCredito + ','
                     + IdRazonAjusteBodega + ','
                     + '''' + ModuloBD.qSS_Source.FieldByName('estado_ajuste_bodega').asstring + ''','
                     + IdBodegaAjusteNC + ','
                     + IdOpSolicitaNC + ','
                     + IdOpAutorizaNC + ','
                     + '''' + ID_COMISION + ''','
                     + CENTRALIZADO + ')';
            PQueryADO(ModuloBD.qSS_Target, squery, 'e', '');

            ModuloBD.qSS_Source.Next;

         end;

         // Lleno detalle_nota_creditohist
         s := 'select * from detalle_nc';
         PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando detalle notas credito a Registros Historicos (Detalles)...';

         while not(ModuloBD.qSS_Source.Eof) do begin

            PBarPrincipal.Stepit;

            if   ModuloBD.qSS_Source.FieldByName('centralizado').asstring = ''
            then CENTRALIZADO := '1'
            else CENTRALIZADO := ModuloBD.qSS_Source.FieldByName('centralizado').asstring;

            if   ModuloBD.qSS_Source.FieldByName('subida_cloud').asstring = ''
            then subida_cloud := 0
            else subida_cloud := 1;

            squery := 'Insert into detalle_nc_hist (ID_NOTACREDITO, id_articulo, DNC_PRECIOUNIT, DNC_CANTIDAD, ID_PROVEEDOR, '
                     +'subida_cloud, id_detallenc, dnc_diferencia, dnc_preciounit_modificado, dnc_cantidad_nueva, '
                     +'id_comision, centralizado) values ('
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_notacredito').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_Articulo').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('dnc_preciounit').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('dnc_cantidad').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_proveedor').asstring) + ','
                     + IntToStr(subida_cloud) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_detallenc').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('dnc_diferencia').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('dnc_preciounit_modificado').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('dnc_cantidad_nueva').asstring) + ','
                     + '''' + ID_COMISION + ''','
                     + CENTRALIZADO + ')';
            PQueryADO(ModuloBD.qSS_Target, squery, 'e', '');

            ModuloBD.qSS_Source.Next;

         end;

         // Datos de mod_guia a detalle_ordenhist
         s := 'select * from guia g, modguia m where m.id_guia=g.id_guia and g.id_factura<>-1';
         PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Ordenes de Compra a Registros Historicos (Detalles)...';

         while not(ModuloBD.qSS_Source.Eof) do begin

            PBarPrincipal.Stepit;

            ModuloBD.qSS_Target.SQL.clear;
            squery := 'update detalle_orden set '
                     +'cantidad=' + ModuloBD.qSS_Source.FieldByName('cfinal').asstring + ','
                     +'precio=' + ModuloBD.qSS_Source.FieldByName('pfinal').asstring
                     +' where id_orden = ' + ModuloBD.qSS_Source.FieldByName('id_orden').asstring
                     +' and id_articulo =' + ModuloBD.qSS_Source.FieldByName('id_articulo').asstring;
            PQueryADO(ModuloBD.qSS_Target, squery, 'e', 'Cierre Periodo:Traspasando Ordenes de Compra...');

            ModuloBD.qSS_Source.Next;

         end;

         // Lleno detalle_ordenhist
         s := 'select * from detalle_orden d, orden o,guia g where d.id_orden = o.id_orden and g.id_orden=o.id_orden and g.id_factura<>-1 and d.id_orden=g.id_orden';
         PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Modificaciones Ordenes de Compra a Registros Historicos (Detalles)...';

         while not(ModuloBD.qSS_Source.Eof) do begin

            squery := 'Insert into detalle_ordenHist  '
                     +' (id_orden,id_articulo,cantidad,precio,periodo)'
                     +' values ('
                     + ModuloBD.qSS_Source.FieldByName('id_orden').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('id_Articulo').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('cantidad').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('precio').asstring + ','
                     + IntToStr(Periodo) + ')';

            if   ModuloBD.qSS_Source.FieldByName('guia').asstring = 'S'
            then PQueryADO(ModuloBD.qSS_Target, squery, 'e', 'Cierre Periodo:Traspasando Modificaciones Ordenes de Compra...');

            ModuloBD.qSS_Source.Next;

         end;

         // Llena Ordenhist
         s := 'select * from orden o,guia g where g.id_orden=o.id_orden and g.id_factura<>-1';
         PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Ordenes de Compra a Registros Historicos (Datos)...';

         while not(ModuloBD.qSS_Source.Eof) do begin

            PBarPrincipal.Stepit;

            squery := 'Insert into ordenHist  '
                     +' (id_orden,norden,id_proveedor,fecha_creacion,fecha_modificacion,estado,total_orden,guia,Observacion,id_periodo) '
                     +' values ('
                     + ModuloBD.qSS_Source.FieldByName('id_orden').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('norden').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('id_proveedor').asstring + ','
                     + '''' + fechabd(ModuloBD.qSS_Source.FieldByName('fecha_creacion').asdatetime) + ''','
                     + '''' + fechabd(ModuloBD.qSS_Source.FieldByName('fecha_creacion').asdatetime) + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('estado').asstring + ''','
                     + ModuloBD.qSS_Source.FieldByName('total_orden').asstring + ','
                     + '''' + ModuloBD.qSS_Source.FieldByName('guia').asstring + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('Observacion').asstring + ''','
                     + IntToStr(Periodo) + ')';

            if   ModuloBD.qSS_Source.FieldByName('guia').asstring = 'S'
            then PQueryADO(ModuloBD.qSS_Target, squery, 'e', 'Cierre Periodo:Traspasando Ordenes de Compra...');

            ModuloBD.qSS_Source.Next;

         end;

         // Transferencias...
         s := 'select id_transferencia, fecha, descripcion, id_borigen, id_bdestino, aceptada, id_mov, '
             +'externa_estado, ndocto,id_merma, comentario, subida_cloud, id_operador, '
             +'convert(varchar, hora, 8) as [hora], centralizado from transferencia';
         PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Transferencias a Registros Historicos (Datos)...';

         while not(ModuloBD.qSS_Source.Eof) do begin

            PBarPrincipal.Stepit;

            if   ModuloBD.qSS_Source.FieldByName('centralizado').asstring = ''
            then CENTRALIZADO := '1'
            else CENTRALIZADO := ModuloBD.qSS_Source.FieldByName('centralizado').asstring;

            squery := 'Insert into TransferenciaHist (id_Transferencia, fecha,descripcion, id_borigen, id_bdestino, '
                     +'id_mov, externa_estado, ndocto, id_merma, comentario, subida_cloud, id_operador, hora, '
                     +'id_comision, centralizado) values ('
                     + ModuloBD.qSS_Source.FieldByName('id_Transferencia').asstring + ','
                     + '''' + fechabd(ModuloBD.qSS_Source.FieldByName('fecha').asdatetime) + ''','
                     + '''' + ModuloBD.qSS_Source.FieldByName('descripcion').asstring + ''','
                     + ModuloBD.qSS_Source.FieldByName('id_borigen').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('id_bdestino').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('id_mov').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('externa_estado').asstring + ','
                     + '''' + ModuloBD.qSS_Source.FieldByName('ndocto').asstring + ''','
                     + ModuloBD.qSS_Source.FieldByName('id_merma').asstring + ','
                     + '''' + ModuloBD.qSS_Source.FieldByName('comentario').asstring + ''','
                     + ModuloBD.qSS_Source.FieldByName('subida_cloud').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('id_operador').asstring + ','
                     + '''' + ModuloBD.qSS_Source.FieldByName('hora').asstring + ''','
                     + '''' + ID_COMISION + ''','
                     + CENTRALIZADO + ')';
            PQueryADO(ModuloBD.qSS_Target, squery, 'e', '');

            ModuloBD.qSS_Source.Next;

         end;

         // detalle transferencias
         s := 'select * from Detalle_Transferencia';
         PQueryADO(ModuloBD.qSS_Source, s, 'o', '');
         PBarPrincipal.position := 0;

         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Tranferencias a Registros Historicos (Detalles)...';

         while not(ModuloBD.qSS_Source.Eof) do begin

            PBarPrincipal.Stepit;

            if   ModuloBD.qSS_Source.FieldByName('centralizado').asstring = ''
            then CENTRALIZADO := '1'
            else CENTRALIZADO := ModuloBD.qSS_Source.FieldByName('centralizado').asstring;

            ModuloBD.qSS_Target.SQL.clear;
            squery := 'Insert into Det_TransferHist (id_Transferencia, id_articulo, cantidad, unid, subida_cloud, '
                     +'id_detalle_transferencia, id_comision, centralizado) values ('
                     + ModuloBD.qSS_Source.FieldByName('id_Transferencia').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('id_articulo').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('cantidad').asstring + ','
                     + '''' + ModuloBD.qSS_Source.FieldByName('unid').asstring + ''','
                     + ModuloBD.qSS_Source.FieldByName('subida_cloud').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('id_detalle_transferencia').asstring + ','
                     + '''' + ID_COMISION + ''','
                     + CENTRALIZADO + ')';
            PQueryADO(ModuloBD.qSS_Target, squery, 'e', '');

            ModuloBD.qSS_Source.Next;

         end;

         // Traspaso de Produccion ----> Produccion_Hist
         s := 'select id_produccion, id_mov, id_bodega, fecha, estado, subida_cloud, id_operador, '
             +'convert(varchar, hora, 8) as [hora], centralizado from produccion';
         PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Producción Articulos Elaborados a Registros Historicos (Datos)...';

         while not(ModuloBD.qSS_Source.Eof) do begin

            PBarPrincipal.Stepit;

            if   ModuloBD.qSS_Source.FieldByName('centralizado').asstring = ''
            then CENTRALIZADO := '1'
            else CENTRALIZADO := ModuloBD.qSS_Source.FieldByName('centralizado').asstring;

            squery := 'Insert into Produccion_Hist (id_produccion, id_mov, id_bodega, fecha, id_periodo, subida_cloud, '
                     +'id_operador, hora, id_comision, centralizado) values ('
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_produccion').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_mov').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_bodega').asstring) + ','
                     + '''' + fechabd(ModuloBD.qSS_Source.FieldByName('fecha').asdatetime) + ''','
                     + IntToStr(Periodo) + ','
                     + ModuloBD.qSS_Source.FieldByName('subida_cloud').asstring + ','
                     + ModuloBD.qSS_Source.FieldByName('id_operador').asstring + ','
                     + '''' + ModuloBD.qSS_Source.FieldByName('hora').asstring + ''','
                     + '''' + ID_COMISION + ''','
                     + CENTRALIZADO + ')';
            PQueryADO(ModuloBD.qSS_Target, squery, 'e', '');

            ModuloBD.qSS_Source.Next;

         end;

         // Traspaso de Detalle_Produccion ----> Detalle_ProduccionHist
         s := 'select * from Detalle_Produccion';
         PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Detalle Producción Articulos a Registros Historicos (Datos)...';

         while not ModuloBD.qSS_Source.Eof do begin

            PBarPrincipal.Stepit;

            if   ModuloBD.qSS_Source.FieldByName('centralizado').asstring = ''
            then CENTRALIZADO := '1'
            else CENTRALIZADO := ModuloBD.qSS_Source.FieldByName('centralizado').asstring;

            squery := 'Insert into Detalle_ProduccionHist (id_produccion, id_articulo, cantidad, id_receta, movimiento, '
                     +'id_articuloproducido, rendimiento, porcentaje_rendimiento, costo, saldo, stock, subida_cloud, '
                     +'id_comision, centralizado) values ('
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_produccion').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_articulo').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('cantidad').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_receta').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('movimiento').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_articuloproducido').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('rendimiento').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('porcentaje_rendimiento').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('costo').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('saldo').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('stock').asstring) + ','
                     + ModuloBD.qSS_Source.FieldByName('subida_cloud').asstring + ','
                     + '''' + ID_COMISION + ''','
                     + CENTRALIZADO + ')';
            PQueryADO(ModuloBD.qSS_Target, squery, 'e', '');

            ModuloBD.qSS_Source.Next;

         end;

         // Traspaso de Consumos Directos  ----> Consumo_Directo_Hist
         s := 'select id_consumodirecto, id_mov, id_bodega, id_centroingreso, fecha, comentario, id_cliente, '
             +'id_centrogasto, id_operador, convert(varchar, hora, 8) as [hora], centralizado from consumo_directo';
         PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Consumos Directos a Registros Historicos (Datos)...';

         while not(ModuloBD.qSS_Source.Eof) do begin

            PBarPrincipal.Stepit;

            if   ModuloBD.qSS_Source.FieldByName('id_cliente').asstring = ''
            then IdClienteCD := 0
            else IdClienteCD := ModuloBD.qSS_Source.FieldByName('id_cliente').asinteger;

            if   ModuloBD.qSS_Source.FieldByName('centralizado').asstring = ''
            then CENTRALIZADO := '1'
            else CENTRALIZADO := ModuloBD.qSS_Source.FieldByName('centralizado').asstring;

            squery := 'Insert into consumo_directo_hist (id_consumodirecto, id_mov, id_bodega, id_centroingreso, fecha, '
                     +'id_periodo, comentario, id_cliente, id_centrogasto, id_operador, hora, id_comision, centralizado) '
                     +'values ('
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_consumodirecto').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_mov').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_bodega').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_centroingreso').asstring) + ','
                     + '''' + fechabd(ModuloBD.qSS_Source.FieldByName('fecha').asdatetime) + ''','
                     + IntToStr(Periodo) + ','
                     + '''' + ModuloBD.qSS_Source.FieldByName('comentario').asstring + ''','
                     + IntToStr(IdClienteCD) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_centrogasto').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_operador').asstring) + ','
                     + '''' + ModuloBD.qSS_Source.FieldByName('hora').asstring + ''','
                     + '''' + ID_COMISION + ''','
                     + CENTRALIZADO + ')';
            PQueryADO(ModuloBD.qSS_Target, squery, 'e', '');

            ModuloBD.qSS_Source.Next;

         end;

         // Traspaso de Detalle Consumos Directos ----> Detalle_Consumo_Directo_Hist
         s := 'select * from detalle_consumo_directo';
         PQueryADO(ModuloBD.qSS_Source, s, 'o', '');

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Detalle Consumos Directos a Registros Historicos (Datos)...';

         while not(ModuloBD.qSS_Source.Eof) do begin

            PBarPrincipal.Stepit;

            if   ModuloBD.qSS_Source.FieldByName('centralizado').asstring = ''
            then CENTRALIZADO := '1'
            else CENTRALIZADO := ModuloBD.qSS_Source.FieldByName('centralizado').asstring;

            squery := 'Insert into detalle_consumo_directo_hist (id_consumodirecto, id_articulo, cantidad, total, costo, '
                     +'nombre_unidad, id_comision, centralizado) values ('
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_consumodirecto').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('id_articulo').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('cantidad').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('total').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('costo').asstring) + ','
                     + StrOkOrNull(ModuloBD.qSS_Source.FieldByName('nombre_unidad').asstring) + ','
                     + '''' + ID_COMISION + ''','
                     + CENTRALIZADO + ')';
                    PQueryADO(ModuloBD.qSS_Target, squery, 'e', '');

            ModuloBD.qSS_Source.Next;

         end;

         // TRANSFERENCIAS EXTERNAS
         squery := 'select id_articulo,sum(cantidad) as cant from Detalle_transferencia D, Transferencia T '
                  +'where d.id_transferencia=t.id_transferencia and t.externa_estado=1 '
                  +'group by d.id_articulo';
         PQueryADO(ModuloBD.qSS_Source, squery, 'o', 'Cierre Periodo:Transferencia Externas...');

         if (ModuloBD.qSS_Source.FieldByName('Cant').asstring <> '') then

            while not ModuloBD.qSS_Source.Eof do begin

               PBarPrincipal.Stepit;

               ModuloBD.qSS_Target.SQL.clear;
               squery := 'update RptStockPer set TransferOut='
                        +ModuloBD.qSS_Source.FieldByName('cant').asstring
                        +' where id_articulo=' + ModuloBD.qSS_Source.FieldByName('id_articulo').asstring
                        +' and id_periodo=' + IntToStr(Periodo);
               PQueryADO(ModuloBD.qSS_Target, squery, 'e', 'Cierre Periodo:Traspasando Transferencias a Historicos...');

               ModuloBD.qSS_Source.Next;

            end;

         // Traspaso de nota_pedido ----> nota_pedido_hist
         FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
         FormatSettings.DateSeparator := '-';

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Notas de Pedido a Registros Historicos (Datos)...';

         s := 'select id_pedido,bodega_origen,bodega_destino,descripcion,fecha_ingreso,fecha_aceptacion,'
            + 'op_ingresa,op_autoriza,id_mov,estado,convert(varchar,hora_ingreso,8) as [hora_ingreso],'
            + 'convert(varchar,hora_autorizacion,8) as [hora_autorizacion],observacion,subida_cloud, centralizado '
            + 'from nota_pedido where estado<>0';
         ModuloBD.qSS_Source.SQL.clear;
         ModuloBD.qSS_Source.SQL.add(s);
         ModuloBD.qSS_Source.Open;

         while not(ModuloBD.qSS_Source.Eof) do begin

            if   ModuloBD.qSS_Source.FieldByName('subida_cloud').asstring = ''
            then subida_cloud := 0
            else subida_cloud := 1;

            s := 'insert into nota_pedido_hist (id_pedido, bodega_origen, bodega_destino, descripcion, fecha_ingreso, '
                +'fecha_aceptacion, op_ingresa, op_autoriza, id_mov, estado, hora_ingreso, hora_autorizacion, '
                +'observacion, subida_cloud, id_comision, centralizado) values ('
                + ModuloBD.qSS_Source.FieldByName('id_pedido').asstring + ','
                + ModuloBD.qSS_Source.FieldByName('bodega_origen').asstring + ','
                + ModuloBD.qSS_Source.FieldByName('bodega_destino').asstring + ','
                + '''' + ModuloBD.qSS_Source.FieldByName('descripcion').asstring + ''','
                + '''' + FormatDateTime('yyyy-mm-dd', ModuloBD.qSS_Source.FieldByName('fecha_ingreso').asdatetime) + ''','
                + '''' + FormatDateTime('yyyy-mm-dd', ModuloBD.qSS_Source.FieldByName('fecha_aceptacion').asdatetime) + ''','
                + ModuloBD.qSS_Source.FieldByName('op_ingresa').asstring + ','
                + ModuloBD.qSS_Source.FieldByName('op_autoriza').asstring + ','
                + ModuloBD.qSS_Source.FieldByName('id_mov').asstring + ','
                + ModuloBD.qSS_Source.FieldByName('estado').asstring + ','
                + '''' + ModuloBD.qSS_Source.FieldByName('hora_ingreso').asstring + ''','
                + '''' + ModuloBD.qSS_Source.FieldByName('hora_autorizacion').asstring + ''','
                + '''' + ModuloBD.qSS_Source.FieldByName('observacion').asstring + ''','
                + IntToStr(subida_cloud) + ','
                + '''' + ID_COMISION + ''','
                + CENTRALIZADO + ')';
            PQueryADO(ModuloBD.qSS_Target, s, 'e', '');

            PBarPrincipal.Stepit;

            ModuloBD.qSS_Source.Next;

         end;

         // Traspaso de Detalle Notas Pedido ----> nota_pedido_detalle_hist
         PBarPrincipal.position := 0;
         PBarPrincipal.Max := ModuloBD.qSS_Source.RecordCount;
         StatusBar1.SimpleText := 'Traspasando Detalle Notas de Pedido a Registros Historicos (Datos)...';

         s := 'select dp.id_nota_pedido, dp.id_pedido, dp.id_articulo, dp.cantidad, dp.costo, dp.subida_cloud, dp.centralizado '
             +'from nota_pedido_detalle dp, nota_pedido np '
             +'where dp.id_pedido=np.id_pedido and np.estado <> 0';
         ModuloBD.qSS_Source.SQL.clear;
         ModuloBD.qSS_Source.SQL.add(s);
         ModuloBD.qSS_Source.Open;

         while not(ModuloBD.qSS_Source.Eof) do begin

            if   ModuloBD.qSS_Source.FieldByName('subida_cloud').asstring = ''
            then subida_cloud := 0
            else subida_cloud := 1;

            if   ModuloBD.qSS_Source.FieldByName('centralizado').asstring = ''
            then CENTRALIZADO := '1'
            else CENTRALIZADO := ModuloBD.qSS_Source.FieldByName('centralizado').asstring;

            s := 'insert into nota_pedido_detalle_hist (id_nota_pedido, id_pedido, id_articulo, cantidad, costo, '
                +'subida_cloud, id_comision, centralizado) values ('
                + ModuloBD.qSS_Source.FieldByName('id_nota_pedido').asstring + ','
                + ModuloBD.qSS_Source.FieldByName('id_pedido').asstring + ','
                + ModuloBD.qSS_Source.FieldByName('id_articulo').asstring + ','
                + ModuloBD.qSS_Source.FieldByName('cantidad').asstring + ','
                + ModuloBD.qSS_Source.FieldByName('costo').asstring + ','
                + IntToStr(subida_cloud) + ','
                + '''' + ID_COMISION + ''','
                + CENTRALIZADO + ')';
            PQueryADO(ModuloBD.qSS_Target, s, 'e', '');

            PBarPrincipal.Stepit;

            ModuloBD.qSS_Source.Next;

         end;

         // LIMPIO LA TABLA NOTA_PEDIDO_DETALLE
         s := 'delete from nota_pedido_detalle where id_pedido in (select id_pedido from nota_pedido where estado<>0)';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         // LIMPIO LA TABLA NOTA_PEDIDO
         s := 'delete from nota_pedido where estado <>0';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         // Borro Detalle_factura
         s := 'delete from detalle_factura';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         // Borro Facturas
         s := 'delete from factura';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         // Borro Detalle_Boleta_Compra
         s := 'delete from detalle_boleta_compra';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         // Borro Boleta_Compra
         s := 'delete from boleta_compra';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         // Borro detalle_guia
         s := 'SELECT id_guia FROM guia WHERE id_factura is not null';
         PQueryADO(ModuloBD.qSS, s, 'o', 'Traspasando detalle guias');

         while not(ModuloBD.qSS.Eof) do begin

            s := 'DELETE FROM detalle_guia WHERE id_guia=' + ModuloBD.qSS.FieldByName('id_guia').asstring;
            PQueryADO(ModuloBD.qSS2, s, 'e', 'Traspasando detalle guias');

            ModuloBD.qSS.Next;

         end;

         // Borro guia
         s := 'delete  from guia where id_factura is not null';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         // Borro nota_credito
         s := 'delete  from nota_credito';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         // Borro detalle_nota_credito
         s := 'delete  from detalle_nc';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         // Borro modguia
         s := 'delete from modguia where id_guia > 0';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         // Borro detalle_orden
         s := 'Select o.id_orden from detalle_orden d, orden o,guia g where o.guia= ''S'' '
             +'and d.id_orden=o.id_orden and g.id_orden=o.id_orden and g.id_orden=d.id_orden '
             +'and g.id_factura<>-1';
         PQueryADO(ModuloBD.qSS_Target, s, 'e', '');

         while not(ModuloBD.qSS_Target.Eof) do begin

            squery := 'delete from detalle_orden where id_orden=' + ModuloBD.qSS_Target.FieldByName('id_orden').asstring;

            if   ModuloBD.qSS_Target.FieldByName('id_orden').asstring <> ''
            then PQueryADO(ModuloBD.qSS_Source, squery, 'e', 'Cierre Periodo:Traspasando Transferencias...');

            ModuloBD.qSS_Target.Next;

         end;

         // Borro orden
         s := 'Select o.id_orden from detalle_orden d, orden o,guia g where o.guia= ''S'' '
             +'and d.id_orden=o.id_orden and g.id_orden=o.id_orden and g.id_orden=d.id_orden '
             +'and g.id_factura<>-1';
         PQueryADO(ModuloBD.qSS_Target, s, 'e', '');

         while not(ModuloBD.qSS_Target.Eof) do begin

            s := 'delete from orden where id_orden=' + ModuloBD.qSS_Target.FieldByName('id_orden').asstring;

            if   ModuloBD.qSS_Target.FieldByName('id_orden').asstring <> ''
            then PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

            ModuloBD.qSS_Target.Next;

         end;

         // Borro transferencias y Borro Detalle Transferencias
         s := 'delete from Detalle_Transferencia';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         s := 'delete from Transferencia';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         // Limpio la tabla Produccion
         s := 'delete from Produccion';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         // Limpio la tabla Detalle_Produccion
         s := 'delete from Detalle_Produccion';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         // Limpio la tabla Consumos Directos
         s := 'delete from consumo_directo';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');

         // Limpio la tabla Detalle_Consumo_Directo
         s := 'delete from detalle_consumo_directo';
         PQueryADO(ModuloBD.qSS_Source, s, 'e', '');


         BtnCierre.Enabled := True;

         BtnCierre.caption := '&Ingresar Stock final';

         StatusBar1.SimpleText := 'Puede proceder a ingresar el Stock Final';

         ExisteCierrePendiente := true;

         // finalizando validación de cierre
         s := ' update conf_sistema set cierre_iniciado=0';
         PQueryADO(ModuloBD.qSS, s, 'e', 'Movimiento Art');

         boton_cierre := BtnCierre.caption;

         if boton_cierre = '&Ingresar Stock final' then begin

            UFrmAlertaPrimeraEtapa.ShowModal;
            UFrmAlertaPrimeraEtapa.BringToFront;

         end;

         // Finalizo el log_cierre
         s := 'update log_cierre set hora_fin = ''' + TimeToStr(Time)
             +''', subida_cloud=0 '
             +' where id_cierre = ' + txt_idcierre.Text;
         ModuloBD.Q3.close;
         ModuloBD.Q3.SQL.clear;
         ModuloBD.Q3.SQL.add(s);
         ModuloBD.Q3.ExecSQL;

         if   ModuloBD.bd_sqlserver.InTransaction
         then ModuloBD.bd_sqlserver.CommitTrans;

      except

         if ModuloBD.bd_sqlserver.InTransaction then begin

            ModuloBD.bd_sqlserver.RollbackTrans;

            showmessage('Error al grabar datos!');

            Exit;

         end;

      end;

   end
   else begin // PROCESAMIENTO DEL INGRESO DE STOCK_FINAL

      ModuloBD.bd_sqlserver.BeginTrans;

      try

         FormatSettings.DateSeparator := '-';

         aux := DateToStr(date);

         FormatSettings.DateSeparator   := '/';
         FormatSettings.ShortDateFormat := 'dd/mm/yyyy';

         squery := 'select id_periodo,id_mov,finicio,ftermino from periodo where estado=''P'' ';
         PQueryADO(ModuloBD.qSS, squery, 'o', 'Cierre Periodo:Actualiza Articulo');

         Periodo := ModuloBD.qSS.FieldByName('id_periodo').asinteger;
         Id_mov  := ModuloBD.qSS.FieldByName('id_mov').asinteger;

         FrmRptCierre.FInicio.caption  := FechaCH(ModuloBD.qSS.FieldByName('Finicio').asdatetime);
         FrmRptCierre.FTermino.caption := FechaCH(ModuloBD.qSS.FieldByName('FTermino').asdatetime);

         FrmRptCierre.QRLabel52.caption := FechaCH(ModuloBD.qSS.FieldByName('Finicio').asdatetime);
         FrmRptCierre.QRLabel54.caption := FechaCH(ModuloBD.qSS.FieldByName('FTermino').asdatetime);

         FrmRptCierre.finicio_prod.caption  := FechaCH(ModuloBD.qSS.FieldByName('Finicio').asdatetime);
         FrmRptCierre.ftermino_prod.caption := FechaCH(ModuloBD.qSS.FieldByName('FTermino').asdatetime);

         squery := 'update periodo set estado=''T'' where estado=''P''';
         PQueryADO(ModuloBD.qSS, squery, 'e', 'Cierre Periodo:Actualiza Stock Bodega');

         squery := 'Delete from rptcierretmp';
         PQueryADO(ModuloBD.qSS, squery, 'e', 'Cierre Periodo:Actualiza Stock Bodega');

         PBarPrincipal.position := 0;
         PBarPrincipal.Max := 0;
         StatusBar1.SimpleText := '';

         // ACTUALIZO ARTICULO y RECALCULO STOCK////
         PBarPrincipal.position := 0;
         PBarPrincipal.StepBy(1);
         PBarPrincipal.Max := sgrid.RowCount - 2;
         StatusBar1.SimpleText := 'Actualizando Stock final...';

         // 1º ACTUALIZO SÓLO EL COSTOINI_ANTERIOR, CON EL ÚLTIMO COSTOINI
         s := 'update articulo set costoini_anterior=costoini';
         PQueryADO(ModuloBD.qSS, s, 'e', 'Cierre Periodo:Actualiza Articulo');

         for i := 1 to sgrid.RowCount - 2 do begin

            if sgrid.Rows[i].strings[0] <> '' then begin

               id_articulo := strtoint(sgrid.Rows[i].strings[0]);
               sfinal      := strtofloat(sgrid.Rows[i].strings[6]);
               id_bodega   := strtoint(sgrid.Rows[i].strings[3]);
               cant        := sfinal;

               PBarPrincipal.Stepit;

               // Actualizando tabla RPTSTOCKPER_BODEGA - 25/11/2021
               s := 'update rptstockper_bodega set stock_digitado='
                   +n2bd(cant)
                   +' where id_articulo=' + IntToStr(id_articulo)
                   +' and id_bodega=' + IntToStr(id_bodega)
                   +' and id_periodo=' + IntToStr(Periodo);
               PQueryADO(ModuloBD.qSS, s, 'e', 'Cierre Periodo:Actualiza rptstockper_bodega');

               squery := 'update articulo set sinicial=' + n2bd(stotalarticulo(strtoint(sgrid.Rows[i].strings[0])))
                        +', periodo=' + IntToStr(Periodo)
                        +', costoIni=Precio' // EL COSTO DEL PERIODO ANTERIOR LO DEJO EN COSTO INICIAL
                        +' where id_articulo=' + IntToStr(id_articulo);
               PQueryADO(ModuloBD.qSS, squery, 'e', 'Cierre Periodo:Actualiza Articulo');

               squery := 'update DetMovArt set Cant=' + n2bd(cant) + ','
                        +' saldo=' + n2bd(cant) + ','
                        +' enStock=' + n2bd(cant + SaldoartAnt(id_articulo, i))
                        +' where id_articulo=' + IntToStr(id_articulo)
                        +' and id_mov=' + IntToStr(Id_mov)
                        +' and id_bodega=' + IntToStr(id_bodega);
               PQueryADO(ModuloBD.qSS, squery, 'e', 'Cierre Periodo:Actualiza Articulo');

               squery := 'update Stock_Bodega set cantidad=' + n2bd(sfinal)
                        +', stockini=' + n2bd(sfinal) + ', subida_cloud=0 '
                        +' where id_articulo=' + IntToStr(id_articulo)
                        +' and id_bodega=' + IntToStr(id_bodega);
               PQueryADO(ModuloBD.qSS, squery, 'e', 'Cierre Periodo:Actualiza Stock Bodega');

               s := 'select precio,costoini_anterior from articulo where id_articulo =' + IntToStr(id_articulo);
               PQueryADO(ModuloBD.qSS, s, 'o', 'Cierre Periodo:obteniendo el costo y costoini para rptstockper');

               precio_articulo_rptstpr := ModuloBD.qSS.FieldByName('precio').AsFloat;
               costo_ini_rptstpr       := ModuloBD.qSS.FieldByName('costoini_anterior').AsFloat;

               squery := 'update rptStockPer set sfinal=' + n2bd(cant + SaldoartAnt(id_articulo, i))
                        +', costo=' + FloatToStr(precio_articulo_rptstpr)
                        +', costoini=' + FloatToStr(costo_ini_rptstpr)
                        +' where id_articulo=' + IntToStr(id_articulo)
                        +' and id_periodo=' + IntToStr(Periodo);
               PQueryADO(ModuloBD.qSS, squery, 'e', 'Cierre Periodo:Actualiza Articulo');

               s := 'update rptstockper_bodega set costo_al_cierre=' + FloatToStr(precio_articulo_rptstpr)
                   +' where id_articulo=' + IntToStr(id_articulo)
                   +' and id_periodo=' + IntToStr(Periodo);
               PQueryADO(ModuloBD.qSS, s, 'e', '');

            end;

         end;

         s := 'select id_articulo, costo_al_cierre, '
             +'(select precio from articulo where id_articulo=rptstockper_bodega.id_articulo) as precio '
             +'from rptstockper_bodega where id_periodo='+IntToStr(Periodo)+' and (costo_al_cierre=0 or costo_al_cierre is NULL)';
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         while not(ModuloBD.qSS.Eof) do begin

            s := 'update rptstockper_bodega set costo_al_cierre='+ModuloBD.qSS.FieldByName('precio').AsString
                +' where id_articulo='+ModuloBD.qSS.FieldByName('id_articulo').AsString
                +' and id_periodo='+IntToStr(Periodo);
            PQueryADO(ModuloBD.qSS3, s, 'e', '');

            ModuloBD.qSS.Next;

         end;

         s := 'select r.id_articulo, '
             +'isnull(round(((r.costo/(1+(a.impuesto2/100)))*0.19)+r.costo,2),0) as costo, '
             +'isnull(round(r.sfinal,2),0) as sfinal, a.impuesto2 '
             +'from RptStockPer r, articulo a '
             +'where r.id_periodo=' + IntToStr(Periodo)
             +' and r.id_articulo=a.id_articulo'
             +' order by r.id_articulo';
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         while not(ModuloBD.qSS.Eof) do begin

            CostoInvFinal := ModuloBD.qSS.FieldByName('id_articulo').AsFloat
                             * ModuloBD.qSS.FieldByName('sfinal').AsFloat;

            s := 'update rptstockper set costo_inv_final=' + FloatToStr(CostoInvFinal)
                +' where id_articulo=' + ModuloBD.qSS.FieldByName('id_articulo').asstring
                +' and id_periodo=' + IntToStr(Periodo);
            PQueryADO(ModuloBD.qSS3, s, 'e', '');

            ModuloBD.qSS.Next;

         end;

         s := ' update conf_sistema set cierre_iniciado=0';
         PQueryADO(ModuloBD.qSS, s, 'e', 'Movimiento Art');

         NO_HACER_REBAJES_VENTA := False;

         s := 'select max(numero_folio) as maximo from folio_cierre where upper(tipo_cierre)=''PERIODO''';
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         NumeroFolioCP := ModuloBD.qSS.FieldByName('maximo').asinteger + 1;

         s := 'insert into folio_cierre (tipo_cierre,numero_folio,fecha,subida_cloud) values ('
             +'''PERIODO'',' + IntToStr(NumeroFolioCP) + ',' + '''' + DiaFiscalBD
             +''',0)';
         PQueryADO(ModuloBD.qSS, s, 'e', '');

         s := 'update log_cierre set hora_fin = ''' + TimeToStr(Time) + ''', subida_cloud=0, '
             +'numero_folio=' + IntToStr(NumeroFolioCP)
             +' where id_cierre = ' + txt_idcierre.Text;

         ModuloBD.Q3.close;
         ModuloBD.Q3.SQL.clear;
         ModuloBD.Q3.SQL.add(s);
         ModuloBD.Q3.ExecSQL;

         s := 'update periodo set numero_folio=' + IntToStr(NumeroFolioCP) +
              ' where id_periodo=' + IntToStr(Periodo);
         ModuloBD.Q3.close;
         ModuloBD.Q3.SQL.clear;
         ModuloBD.Q3.SQL.add(s);
         ModuloBD.Q3.ExecSQL;

         FiltroArticulosCero := '';

         if   ModuloBD.bd_sqlserver.InTransaction
         then ModuloBD.bd_sqlserver.CommitTrans;

         if   not(chk_art_cero.Checked)
         then FiltroArticulosCero := ' and t.costo <> 0 ';

         s := 'Select d.id_articulo, d.nombre, isnull(round(t.sventas,2),0) as sventas, isnull(round(t.sinicial,2),0) as sinicial, isnull(round(t.sfinal,2),0) as sfinal,'
            + 'isnull(round(((t.costo_inv_inicial/(1+(d.impuesto2/100)))*0.19)+t.costo_inv_inicial,2),0) as costo_inv_inicial,isnull(round(t.consumo_directo,2),0) as consumo_directo,'
            + 'isnull(round(transferOut,2),0) as transferout,isnull(round(t.cantidad_ajuste_bodega,2),0) as CantAjusteBodega,'
            + 'u.abrev, c.invxcompra, c.recetaxinv,isnull(round(t.scompras,2),0) as scompras, isnull(round(d.precio,2,1),0) as precio, ga.nombre as grupo, ga.id_grupoMayor,'
            + 'gm.nombre as grupoMayor,isnull(round(d.impuesto2,2),0) as impuesto2, isnull(round(d.costoini_anterior,2),0) as costoini_anterior,'
            + 'isnull(round(((t.costo/(1+(d.impuesto2/100)))*0.19)+t.costo,2),0) as costo,'
            + 'isnull(round(t.costoini,2),0) as costoini, isnull(round(t.costo,2),0) as costosiniva,'
            + 'isnull(round(((t.costoini/(1+(d.impuesto2/100)))*0.19)+t.costoini,2),0)*isnull(round(t.sinicial,2),0) as CostoInvInicial,'
            + '(isnull(round(t.costo_rebaje_ventas,2),0))+(isnull(round(t.costo_rebaje_eventos,2),0)) as CostoVentas, isnull(round(t.compras,2),0) as Compras,'
            + 'isnull(round(t.rebaje_produccion,2),0) as RebajeProduccion,'
            + 'isnull(round(t.produccion_stock,2),0) as ProduccionSTock,'
            + 'isnull(round(t.costo_consumo_directo,2),0) as CostoConsumoDirecto,'
            + '(isnull(round(t.costo_diferencia_inventario,2),0)+isnull(round(((t.costo/(1+(d.impuesto2/100)))*0.19)+t.costo,2),0)*isnull(round(t.merma,2),0)) as CostoDiferenciaInventario,'
            + 'isnull(round(t.merma,2),0) as mermas,isnull(round(t.rebaje_eventos,2),0) as rebaje_eventos, '
            + 'isnull(round(t.costo_rebaje_produccion,2),0) as CostoRebajeProduccion, '
            + 'isnull(round(t.costo_produccion,2),0) as CostoProduccion, '
            + '(isnull(round(t.costo_inv_inicial,2),0) + isnull(round(t.compras,2),0) - (isnull(round(t.costo_rebaje_ventas,2),0)+isnull(round(t.costo_rebaje_eventos,2),0)+'
            + '(isnull(round(((t.costo/(1+(d.impuesto2/100)))*0.19)+t.costo,2),0)*isnull(round(t.merma,2),0)))- (isnull(round(t.costo_consumo_directo,2),0)) + (isnull(round(t.costo_diferencia_inventario,2),0))) as CostoInvFinal '
            + 'from RptStockPer t, articulo d, conversion_unid c, unidad u, grupo_articulos ga, grupomayor gm '
            + 'where t.id_periodo=' + IntToStr(Periodo)
            + ' and d.id_articulo=t.id_articulo and u.id_unidad=c.id_unid_inventario and c.id_articulo=d.id_articulo '
            + 'and ga.id_grupo=d.id_grupo and gm.id_grupomayor=ga.id_grupoMayor '
            + 'AND (isnull(t.sventas,0) <> 0 or isnull(t.sinicial,0) <> 0 or isnull(t.sfinal,0) <> 0 or isnull(t.consumo_directo,0) <> 0 '
            + 'or isnull(t.CANTIDAD_AJUSTE_BODEGA,0) <> 0 or isnull(t.SCOMPRAS,0) <> 0 or isnull(t.compras,0) <> 0 or isnull(t.REBAJE_PRODUCCION,0) <> 0 '
            + 'or isnull(t.PRODUCCION_STOCK,0) <> 0 or isnull(t.MERMA,0) <> 0 or isnull(t.REBAJE_EVENTOS,0) <> 0) '
            + ' order by grupoMayor,grupo,nombre';


         FrmRptCierre.ADOTable1.Active := True;

         FrmRptCierre.ADOQuery1.close;
         FrmRptCierre.ADOQuery1.SQL.clear;
         FrmRptCierre.ADOQuery1.SQL.add(s);
         FrmRptCierre.ADOQuery1.Open;


         txt_barticulo.Enabled := true;
         txt_barticulo.Text := '';

         FrmRptCierre.QRLabel59.caption := IntToStr(NumeroFolioCP);

         // Se muestra el reporte con la firma - 29/09/2021
         //qrc_cierreA4.Preview;

         FrmRptCierre.Cierre_A4.Preview;

         close;

      except

         if ModuloBD.bd_sqlserver.InTransaction then begin

            ModuloBD.bd_sqlserver.RollbackTrans;

            showmessage('Error al grabar registro!');

         end;

      end;

   end;

   Cancelar.Enabled := true;

end;

procedure TCierrePeriodo.Button1Click(Sender: TObject);
begin

   Application.HelpJump('cierre_periodo');

end;

function VerificaDatos: Boolean;
begin

   VerificaDatos := true;

   with ModuloBD.qSS do
   begin

      SQL.clear;
      SQL.add(lowercase('select nombre from articulo A, conversion_unid C '
                       +'where a.id_articulo= c.id_articulo '
                       +'and (c.invxcompra is null or '
                       +'c.invxcompra=0 or c.recetaxinv is null or ' + 'c.recetaxinv=0)'));
      Open;

      while not Eof do
      begin

         ShowMessage(uppercase(FieldByName('nombre').asstring) + ' '
                    +'presenta problemas en conversion de unidades');

         Next;

         VerificaDatos := False;

      end;

      close;

      exit;

   end;

end;

procedure TCierrePeriodo.LimpiaGrilla(grilla: TStringGrid);
var

   i: Integer;

begin

   for i := 0 to grilla.RowCount - 1 do
      grilla.Rows[i].clear;

   grilla.RowCount := 0;

end;

procedure TCierrePeriodo.FormCreate(Sender: TObject);
begin
   {
     Ajuste de Columnas
   }
   sgrid.ColWidths[0] := 53;
   sgrid.ColWidths[1] := 265;
   sgrid.ColWidths[2] := 144;
   sgrid.ColWidths[3] := 34;
   sgrid.ColWidths[4] := 108;
   sgrid.ColWidths[5] := 70;
   sgrid.ColWidths[6] := 71;
   sgrid.ColWidths[7] := -1;

   Image1.Align := AlClient;

   CierrePeriodo.ClientHeight := 689;
   CierrePeriodo.ClientWidth := 922;

end;

procedure TCierrePeriodo.CbArtACtivoClick(Sender: TObject);
var
   fila: TStringList;
   s, i: Integer;
   vConsulta: string;
begin

   if   (CbArtACtivo.checked)
   then vConsulta := 'select a.id_articulo, a.nombre as nombre,s.cantidad as sinicial, '
                    +'u.nombre as unid, b.id_bodega, g.nombre,b.nombre bodega '
                    +'from articulo a, conversion_unid c, unidad u, Grupo_articulos G, '
                    +'Stock_Bodega S,Bodega B where a.id_articulo=c.id_articulo and '
                    +'s.id_bodega=b.id_bodega and u.id_unidad=c.id_unid_inventario and a.id_articulo=s.id_articulo '
                    +'and g.id_grupo=a.id_grupo and s.id_articulo=a.id_articulo '
                    +'and a.activo=1 order by b.id_bodega,g.nombre,a.nombre'
   else vConsulta := 'select a.id_articulo, a.nombre as nombre,s.cantidad as sinicial, '
                    +'u.nombre as unid, b.id_bodega, g.nombre,b.nombre bodega '
                    +'from articulo a, conversion_unid c, unidad u, Grupo_articulos G, '
                    +'Stock_Bodega S,Bodega B where a.nombre like ''' + cbarticulo.Text + '%'' and '
                    +'a.id_articulo=c.id_articulo and s.id_bodega=b.id_bodega '
                    +'and u.id_unidad=c.id_unid_inventario and a.id_articulo=s.id_articulo '
                    +'and g.id_grupo=a.id_grupo and s.id_articulo=a.id_articulo '
                    +'order by b.id_bodega,g.nombre,a.nombre';

   PListaArtInventario(vConsulta)

end;

procedure PListaArtInventario(Consulta: string);
var

   fila, FilaDos: TStringList;
   s, i: Integer;
   SelGrArt: string;
   MuestraActual: Boolean;
   sq, IdGrupo, IdBodega: string;
   StockActual: real;

begin

   for i := 1 to CierrePeriodo.GrillaRptStockPer.RowCount - 1 do
      CierrePeriodo.GrillaRptStockPer.Rows[i].clear;

   CierrePeriodo.GrillaRptStockPer.RowCount := 0;

   CierrePeriodo.sgrid.Row := 1;
   CierrePeriodo.sgrid.Col := 4;

   CierrePeriodo.fecha.date := date;

   CierrePeriodo.sgrid.RowCount := 2;
   CierrePeriodo.sgrid.editormode := False;

   s := 1;
   i := 1;
   fila := TStringList.Create;

   with fila do
   begin

      add('Cod');
      add('Nombre');
      add('Unidad');
      add('Cod');
      add('Bodega');
      add('S.Actual');
      add('S.Final');

   end;

   CierrePeriodo.sgrid.Rows[0] := fila;

   fila.free;

   ModuloBD.Q1.SQL.clear;
   ModuloBD.Q1.SQL.add('select valor FROM parametro WHERE codigo=8');
   ModuloBD.Q1.Open;

   MuestraActual := False;
   if   not ModuloBD.Q1.Eof
   then begin

      if   ModuloBD.Q1.FieldByName('valor').asinteger = 1
      then MuestraActual := true;

   end;

   ModuloBD.qSS.SQL.clear;
   ModuloBD.qSS.SQL.add(Consulta);
   ModuloBD.qSS.Open;

   while not ModuloBD.qSS.Eof do
   begin

      fila := TStringList.Create;

      with fila do
      begin

         add(ModuloBD.qSS.FieldByName('cod_art').asstring);
         add(ModuloBD.qSS.FieldByName('Nombre').asstring);
         add(ModuloBD.qSS.FieldByName('Unidad').asstring);
         add(ModuloBD.qSS.FieldByName('Cod_bod').asstring);
         add(ModuloBD.qSS.FieldByName('Nom_bod').asstring);

         if   MuestraActual
         then add(Format('%12.2f', [ModuloBD.qSS.FieldByName('S_actual').AsFloat]))
         else add('-');

         add(ModuloBD.qSS.FieldByName('S_final').asstring);
         add(ModuloBD.qSS.FieldByName('S_actual').asstring);

      end;

      CierrePeriodo.sgrid.Rows[i] := fila;
      CierrePeriodo.sgrid.RowCount := CierrePeriodo.sgrid.RowCount + 1;
      fila.free;

      {
        aqui insertar en la grilla 2
        06/12/2021
        by A.N.
      }
      sq := 'select id_grupo from grupo_articulos where upper(nombre)='
           +''''+ModuloBD.qSS.FieldByName('nombre_grupo').asstring+''' ';
      PQueryADO(ModuloBD.qSS1, sq, 'o', '');

      IdGrupo := ModuloBD.qSS1.FieldByName('id_grupo').asstring;

      sq := 'select id_bodega from bodega where upper(nombre)='
           +''''+ModuloBD.qSS.FieldByName('nom_bod').asstring+''' ';
      PQueryADO(ModuloBD.qSS1, sq, 'o', '');

      IdBodega := ModuloBD.qSS1.FieldByName('id_bodega').asstring;

      sq := 'select cantidad from stock_bodega where id_bodega=' + IdBodega
           +' and id_articulo=' + ModuloBD.qSS.FieldByName('cod_art').asstring;
      PQueryADO(ModuloBD.qSS1, sq, 'o', '');

      StockActual := ModuloBD.qSS1.FieldByName('cantidad').AsFloat;

      FilaDos := TStringList.Create;

      with FilaDos do
      begin

         add(ModuloBD.qSS.FieldByName('cod_art').asstring);
         add(ModuloBD.qSS.FieldByName('nombre').asstring);
         add(IdGrupo);
         add(ModuloBD.qSS.FieldByName('nombre_grupo').asstring);
         add(IdBodega);
         add(ModuloBD.qSS.FieldByName('nom_bod').asstring);
         add(Format('%12.2f', [StockActual]));

      end;

      CierrePeriodo.GrillaRptStockPer.Rows[i] := FilaDos;

      CierrePeriodo.GrillaRptStockPer.RowCount := CierrePeriodo.GrillaRptStockPer.RowCount + 1;

      i := i + 1;

      ModuloBD.qSS.Next;

   end;

end;

function SaldoartAnt(id_articulo, fila: Integer): real;
var
   j: Integer;
   total: real;
begin
   total := 0;
   for j := 1 to fila - 1 do
      if (strtoint(CierrePeriodo.sgrid.cells[0, j]) = id_articulo) then
         total := total + strtofloat(CierrePeriodo.sgrid.cells[6, j]);
   SaldoartAnt := total;
end;

procedure TCierrePeriodo.cbarticulo_exChange(Sender: TObject);
var
   s: string;
   id_articulo: Integer;
   found: Boolean;
begin
   s := 'select * from articulo where nombre=''' + cbarticulo.Text + '''';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Cierre Periodo:Actualiza Articulo');
   if not ModuloBD.qSS.Eof then
   begin
      id_articulo := ModuloBD.qSS.FieldByName('id_articulo').asinteger;
      idx_art := 1;
      found := False;
      while (idx_art <= sgrid.RowCount - 1) and not found do
      begin
         if (sgrid.cells[0, idx_art] <> '') then
            if (id_articulo = strtoint(sgrid.cells[0, idx_art])) then
            begin
               sgrid.Col := 6;
               sgrid.Row := idx_art;
               gid_articulo := id_articulo;
               found := true;
            end;
         inc(idx_art);
      end;
   end;

end;

procedure TCierrePeriodo.cbarticuloKeyPress(Sender: TObject; var Key: Char);
var
   s: string;
   id_articulo: Integer;
   found: Boolean;
begin
   s := 'select * from articulo where nombre=''' + cbarticulo.Text + '''';
   PQueryADO(ModuloBD.qSS, s, 'o', 'Cierre Periodo:Actualiza Articulo');
   if not ModuloBD.qSS.Eof then
   begin
      id_articulo := ModuloBD.qSS.FieldByName('id_articulo').asinteger;
      idx_art := 1;
      found := False;
      while (idx_art <= sgrid.RowCount - 1) and not found do
      begin
         if (sgrid.cells[0, idx_art] <> '') then
            if (id_articulo = strtoint(sgrid.cells[0, idx_art])) then
            begin
               sgrid.Col := 6;
               sgrid.Row := idx_art;
               gid_articulo := id_articulo;
               found := true;
            end;
         inc(idx_art);
      end;
   end;
end;

procedure TCierrePeriodo.txt_barticuloChange(Sender: TObject);
var
   vConsulta: string;
begin
   vConsulta := 'select * from rptcierretmp where nombre like ''' +
    txt_barticulo.Text + '%''';
   PListaArtInventario(vConsulta);

end;

procedure TCierrePeriodo.sgridKeyPress(Sender: TObject; var Key: Char);
var
   s: string;
   i, CODE: Integer;
begin

   If not(Key in ['0' .. '9', CHR(8), CHR(46), CHR(13)]) then
      Key := CHR(0);

   If Key = CHR(13) then
   begin
      s := 'update rptcierretmp set s_final = ' + sgrid.cells[6, sgrid.Row] +
       ' where cod_art = ' + sgrid.cells[0, sgrid.Row] + ' and cod_bod = ' +
       sgrid.cells[3, sgrid.Row];
      PQueryADO(ModuloBD.qSS3, s, 'e', 'Update rptcierretmp');

      if ChkCodigoBarra.checked then
         txtCodigo.SetFocus;
   end;

end;

procedure TCierrePeriodo.sgridKeyDown(Sender: TObject; var Key: Word;
 Shift: TShiftState);
Var
   s: string;

begin
   // showmessage(IntToStr(ord(key)));
   // Se graba lo que esta en la celda en tiempo de ejecución by Alex 10/06/2008
   if (Ord(Key) = 40) or (Ord(Key) = 38) then
   begin
      // showmessage('Valor para la celda: '+sgrid.Cells[6,sgrid.Row]);
      s := 'update rptcierretmp set s_final = ' + sgrid.cells[6, sgrid.Row] +
       ' where cod_art = ' + sgrid.cells[0, sgrid.Row] + ' and cod_bod = ' +
       sgrid.cells[3, sgrid.Row];
      PQueryADO(ModuloBD.qSS3, s, 'e', 'Update rptcierretmp');
   end;

end;

procedure TCierrePeriodo.Chk_a_ceroClick(Sender: TObject);
Var
   Operador, Id_Operador, s: string;

begin

   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
   if Chk_a_cero.checked then
   begin
      Operador := FrmLogin.Edit1.Text;
      s := 'select a.id_operador ' + 'from operador a, ' + 'perfil b, ' +
       'perfil_privilegio c ' + 'where a.login = ''' + trim(Operador) +
       ''' and a.id_perfil = b.id_perfil ' +
       'and b.id_perfil = c.id_perfil  and c.id_privilegio = 150';
      PQueryADO(ModuloBD.qSS, s, 'o', 'Consulta id_perfil');
      if not ModuloBD.qSS.Eof then
      begin
         if MessageDlg('Esta seguro que desea dejar el Stock Final en 0?',
          mtConfirmation, [mbYes, mbNo], 0) = mrYes then
         begin
            Id_Operador := ModuloBD.qSS.FieldByName('id_operador').asstring;
            s := 'update rptcierretmp set s_final=0';
            PQueryADO(ModuloBD.qSS, s, 'e',
             'Llevando los Stock Final a Cero, en el CP');

            if GetIP(Host, IP, Err) then
               IP := IP
            else
               IP := '';

            s := 'Insert Into Operador_Transaccion (id_operador,login,id_tipo_registro,fecha,observacion,hora,NUMERO_IP) '
             + 'Values (' + Id_Operador + ',''' + Operador + ''',30,''' +
             DateToStr(date()) + ''',' +
             '''Lleva el Stock Final del Cierre de Periodo a Cero'',''' +
             TimeToStr(Time()) + ''',' + '''' + IP + ''')';
            PQueryADO(ModuloBD.qSS, s, 'e',
             'Registrando en Operador Transaccion');
            txt_barticulo.Text := '';
            s := 'select * from rptcierretmp';
            PListaArtInventario(s)
         end;
      end
      else
      begin
         ShowMessage
          ('Error, usted no tiene privilegios para realizar esta operación');
         Chk_a_cero.checked := False;
         exit;
      end;
   end;

end;

procedure TCierrePeriodo.cxButton1Click(Sender: TObject);
const
   xlCellTypeLastCell = $0000000B;

var

   s, si, EmptyParam, NombreLog, nombre_grupo, id_articulo, nombre_articulo,
   unidad, id_bodega, nombre_bodega, stock_final, FInicio, FTermino, DetLinea,
   NombreArchivoRespaldo : string;

   i, Filas, ErrorAlCopy, CuentaRegistros, j : Integer;

   XLApp: OLEVariant;

   Inserta: Boolean;

   ArchLog: textfile;

   fila : TStringList;

begin

   try

      if   not IsForm('TFrmArtNoPlanilla')
      then Application.CreateForm(TFrmArtNoPlanilla, FrmArtNoPlanilla);

      s := 'select finicio from periodo where ftermino is null';
      PQueryADO(ModuloBD.Q1, s, 'o', '');

      FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
      FormatSettings.DateSeparator := '-';

      FInicio := DateToStr(ModuloBD.Q1.FieldByName('finicio').AsDateTime);
      FTermino := DateToStr(Date);

      if   Dialog1.Execute
      then begin

         txt_archivo.Text := Dialog1.FileName;
         NombreArchivoRespaldo := ExtractFileName(txt_archivo.Text);
         ErrorAlCopy := 0;

         if MessageDlg('Esta seguro que el archivo de carga de stock es: '
                      +txt_archivo.Text + '?',
                      mtConfirmation, [mbYes, mbNo], 0) = mrNo
         then exit;

         // Elimino la RptCierreTmp
         s := 'delete from rptcierretmp';
         PQueryADO(ModuloBD.Q1, s, 'e', 'Eliminando la tabla RptCierreTmp');

         StatusBar1.SimpleText := 'LEYENDO ARCHIVO DE TOMA DE INVENTARIO....';
         Inserta := true;

         XLApp := CreateOleObject('Excel.Application');

         XLApp.Visible := False;
         XLApp.Workbooks.Open(txt_archivo.Text);

         Filas := XLApp.ActiveCell.Row;

         PBarPrincipal.Max := Filas;

         i := 8;

         repeat

            PBarPrincipal.Stepit;

            id_articulo     := XLApp.Worksheets[1].cells.Item[i, 1];
            nombre_articulo := XLApp.Worksheets[1].cells.Item[i, 2];
            unidad          := XLApp.Worksheets[1].cells.Item[i, 3];
            nombre_grupo    := XLApp.Worksheets[1].cells.Item[i, 4];
            id_bodega       := XLApp.Worksheets[1].cells.Item[i, 5];
            nombre_bodega   := XLApp.Worksheets[1].cells.Item[i, 6];
            stock_final     := XLApp.Worksheets[1].cells.Item[i, 7];

            if   stock_final = ''
            then stock_final := '0';

            if   id_articulo = ''
            then Inserta := False
            else
            begin
               s := 'insert into rptcierretmp (cod_art, nombre, unidad, cod_bod, nom_bod, s_actual, s_final, nombre_grupo) '
                   +' values ('
                   + id_articulo + ','
                   + '''' + nombre_articulo + ''','
                   + '''' + unidad + ''','
                   + id_bodega + ','
                   + '''' + nombre_bodega + ''','
                   + stock_final + ','
                   + stock_final + ','
                   + '''' + nombre_grupo + ''')';
               PQueryADO(ModuloBD.Q1, s, 'e', 'Insertando en RptCierreTmp');

               Inserta := true;

            end;

            i := i + 1;

         until not(Inserta);

         XLApp.Quit;
         StatusBar1.SimpleText := 'RECONSTRUYENDO GRILLA DE ARTICULOS...';
         PBarPrincipal.position := 0;

         // Aqui se debe comparar el archivo que se leyo versus la tabla, se debe validar por bodega - 20/07/2023
         s := 'select distinct(cod_bod) as id_bodega, nom_bod from rptcierretmp order by cod_bod';
         PQueryADO(ModuloBD.Q1, s, 'o', '');

         // Archivo Log con articulos que no estaban en la planilla excel - 26/09/2023
         NombreLog := ExtractFilePath(ParamStr(0)) + 'ArticulosNoInluidosEnCargaPeriodo_'+Finicio+'_'+FTermino+'.txt';

         AssignFile(ArchLog, NombreLog);
            {$I-}
         append(ArchLog);
            {$I+}

         if   IOResult <> 0
         then Rewrite(ArchLog);

         Writeln(ArchLog, DateToStr(date) + ' - ' + TimeToStr(Time));
         Writeln(ArchLog, '');
         Writeln(ArchLog, '         LISTA DE ARTICULOS QUE NO VENIAN EN LA PLANILLA DE CARGA DE CIERRE DE PERIODO          ');
         Writeln(ArchLog, '------------------------------------------------------------------------------------------------');
         Writeln(ArchLog, 'COD. ART.  NOMBRE ARTICULO                       NOMBRE BODEGA            S.ACTUAL  S.FINAL     ');

         DetLinea := '%-10s %-37s %-24S %8.2f %8.2f';

         CuentaRegistros := 0;

         j := 1;

         while not ModuloBD.Q1.Eof do
         begin

            Id_Bodega := ModuloBD.Q1.FieldByName('id_bodega').AsString;
            nombre_bodega := ModuloBD.Q1.FieldByName('nom_bod').AsString;

            s := 'select s.id_Articulo, s.cantidad, a.nombre from stock_bodega s inner join articulo a on s.id_articulo=a.id_articulo '
                +'where a.activo=1 and s.id_bodega='+Id_Bodega
                +' and cantidad <> 0 and s.id_articulo not in (select cod_art from rptcierretmp where cod_bod='+Id_Bodega+') '
                +'order by s.id_articulo';
            PQueryADO(ModuloBD.Q2, s, 'o', '');

            while not ModuloBD.Q2.Eof do
            begin

               id_articulo     := ModuloBD.Q2.FieldByName('id_articulo').AsString;
               nombre_articulo := ModuloBD.Q2.FieldByName('nombre').AsString;
               stock_final     := ModuloBD.Q2.FieldByName('cantidad').AsString;

               s := 'select a.id_grupo, g.nombre as [NombreGrupo] from articulo a, grupo_articulos g '
                   +'where id_articulo='+id_articulo
                   +' and a.ID_GRUPO=g.ID_GRUPO';
               PQueryADO(ModuloBD.Q3, s, 'o', '');

               nombre_grupo := ModuloBD.Q3.FieldByName('NombreGrupo').AsString;

               s := 'select cu.id_unid_inventario, u.NOMBRE as [NombreUnidad] from conversion_unid cu, unidad u '
                   +'where id_articulo='+id_articulo
                   +' and cu.ID_UNID_INVENTARIO=u.ID_UNIDAD';
               PQueryADO(ModuloBD.Q3, s, 'o', '');

               unidad := ModuloBD.Q3.FieldByName('NombreUnidad').AsString;

               s := 'insert into rptcierretmp (cod_art, nombre, unidad, cod_bod, nom_bod, s_actual, s_final, nombre_grupo) '
                   +' values ('
                   +id_articulo + ','
                   +'''' + nombre_articulo + ''','
                   +'''' + unidad + ''','
                   +id_bodega + ','
                   +'''' + nombre_bodega + ''','
                   +stock_final + ','
                   +stock_final + ','
                   +'''' + nombre_grupo + ''')';
               PQueryADO(ModuloBD.Q3, s, 'e', '');

               Writeln(ArchLog, Format(DetLinea,[id_articulo,nombre_articulo,nombre_bodega,StrToFloat(stock_final),StrToFloat(stock_final)]));

               fila := TStringList.Create;

               with fila do
               begin

                  add(id_articulo);
                  add(nombre_articulo);
                  add(nombre_bodega);
                  add(nombre_grupo);
                  add(Format('%12.2f', [StrToFloat(stock_final)]));

               end;

               FrmArtNoPlanilla.GrillaArt.Rows[j] := fila;

               FrmArtNoPlanilla.GrillaArt.RowCount := FrmArtNoPlanilla.GrillaArt.RowCount + 1;

               j := j + 1;

               fila.free;

               CuentaRegistros := CuentaRegistros + 1;

               ModuloBD.Q2.Next;

            end;

            ModuloBD.Q1.Next;

         end;

         CloseFile(ArchLog);

         if   CuentaRegistros > 0
         then begin

            ShowMessage('INFORMACION: Se agregaron a la grilla de cierre de periodo '+IntToStr(CuentaRegistros)
                       +' artículos que no se encontraban en la planilla de stock actual.'
                       +CHR(13)
                       +'Y si tenian stock en la tabla de bodega.'
                       +CHR(13)
                       +'Ahora, se abrirá una ventana, con la lista de artículos faltantes, para que pueda actualizar su stock,'
                       +CHR(13)
                       +'ya que éste fue obtenido de los datos que se encontraban en la base de datos.'
                       );

            FrmArtNoPlanilla.ShowModal;

            FrmArtNoPlanilla.BringToFront;

         end;

         s := 'select * from rptcierretmp';

         PListaArtInventario(s);

         StatusBar1.SimpleText := 'GRILLA ACTUALIZADA.';

         sleep(4000);

         StatusBar1.SimpleText := '';

         {
           se obtiene la ruta de la carpeta donde se dejaran los respaldos de los archivos de carga, para los cierres de periodo
           04/05/2022
         }
         s := 'select carpeta_archivo_respaldo_listado_cierreperiodo from conf_sistema';
         PQueryADO(ModuloBD.Q1, s, 'o', '');

         try

           //TFile.Copy(txt_archivo.Text, ModuloBD.Q1.FieldByName('carpeta_archivo_respaldo_listado_cierreperiodo').asstring);
           CopyFile(PChar(txt_archivo.Text), PChar(ModuloBD.Q1.FieldByName('carpeta_archivo_respaldo_listado_cierreperiodo').asstring
                                                   +'\'
                                                   +NombreArchivoRespaldo), False);

         except

            ErrorAlCopy := GetLastError;

            {
              Se graba el error en un archivo plano
              16/05/2022
            }
            NombreLog := ExtractFilePath(ParamStr(0)) + 'LogCopiaArchivo.txt';
            AssignFile(ArchLog, NombreLog);
               {$I-}
            append(ArchLog);
               {$I+}

            if IOResult <> 0 then
               Rewrite(ArchLog);

            Writeln(ArchLog, DateToStr(date) + ' - ' + TimeToStr(Time));

            Writeln(ArchLog, 'Mensaje de error devuelto: ' + IntToStr(ErrorAlCopy));
            CloseFile(ArchLog);

         end;

      end;

   finally

      FrmArtNoPlanilla.Release;

   end;


end;

procedure TCierrePeriodo.Bt_GeneraListadoClick(Sender: TObject);
const
   xlCellTypeLastCell = $0000000B;

Var
   // XLApp: OLEVariant;
   s, MaxPeriodo, NomLocal, Linea: string;
   fila: Integer;
   fecha: string;
   DestinoFile: string;
   GeneroArchivo: Boolean;
   Hoja: _WorkSheet;
begin

   // Periodo Actual
   s := 'select max(id_periodo) as maximo from periodo';
   PQueryADO(ModuloBD.Q1, s, 'o', 'Max Periodo');
   MaxPeriodo := ModuloBD.Q1.FieldByName('maximo').asstring;

   FormatSettings.ShortDateFormat := 'yyyymmdd';
   s := 'select finicio from periodo where id_periodo=' + MaxPeriodo;
   PQueryADO(ModuloBD.Q1, s, 'o', '');
   fecha := ModuloBD.Q1.FieldByName('finicio').asstring;

   // Nombre Local
   s := 'select nombre from conf_sistema';
   PQueryADO(ModuloBD.Q1, s, 'o', 'Nombre del Local');
   NomLocal := ModuloBD.Q1.FieldByName('nombre').asstring;

   // s := 'select cod_art, nombre, unidad, cod_bod, nom_bod, s_final from rptcierretmp order by cod_art, nom_bod';
   // SE MANTIENE EL ORDEN DE LA GRILLA QUE APARECE EN PANTALLA, PARA GENERAR EL EXCEL
   s := 'select cod_art, nombre, unidad, cod_bod, nom_bod, s_final,nombre_grupo from rptcierretmp order by nom_bod,nombre_grupo,nombre';
   PQueryADO(ModuloBD.Q1, s, 'o', 'Generando Excel para Toma de Inventario');
   if ModuloBD.Q1.RecordCount > 0 then
   begin
      // Generar el encabezado del archivo excel, para obtener el stock actual
      {
        XLApp  :=  CreateOleObject('Excel.Application');
        XLApp.Visible  :=  False;
      }
      SaveDialog1.FileName := 'StockActual_' + fecha + '.xls';
      if SaveDialog1.Execute then
      begin
         DestinoFile := SaveDialog1.FileName;
         GeneroArchivo := true;
      end
      else
         GeneroArchivo := False;

      StatusBar1.SimpleText :=
       uppercase('GENERANDO ARCHIVO DE STOCK ACTUAL: StockActual_' + fecha +
       '.xls...');
      Excel.Connect;
      Excel.Workbooks.add(NULL, 0);
      Excel.Visible[0] := False;
      Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
      Hoja.Name := 'Listado Stock Actual';

      Hoja.cells.Item[1, 1] := 'LISTADO TOMA DE INVENTARIO';
      Hoja.cells.Item[2, 1] := NomLocal;
      Hoja.cells.Item[3, 1] := 'Periodo Actual:' + MaxPeriodo;
      Hoja.cells.Item[4, 1] := 'Fecha: ' + fecha;

      Hoja.cells.Item[6, 1] := 'CODIGO ARTICULO';
      Hoja.cells.Item[6, 2] := 'NOMBRE ARTICULO';
      Hoja.cells.Item[6, 3] := 'UNIDAD';
      Hoja.cells.Item[6, 4] := 'NOMBRE GRUPO';
      Hoja.cells.Item[6, 5] := 'CODIGO BODEGA';
      Hoja.cells.Item[6, 6] := 'NOMBRE BODEGA';
      Hoja.cells.Item[6, 7] := 'STOCK FINAL';

      {
        //XLApp.Workbooks.Open(ExtractFilePath(ParamStr(0)) + 'StockActual.xls');
        XLApp.Workbooks.Open(DestinoFile);

        XLApp.Cells.Item[1, 1]  :=  'LISTADO TOMA DE INVENTARIO';
        XLApp.Cells.Item[2, 1]  :=  UpperCase(NomLocal);
        XLApp.Cells.Item[3, 1]  :=  'Periodo Actual:'+MaxPeriodo;
        XLApp.Cells.Item[4, 1]  :=  'Fecha: '+Fecha;

        XLApp.Cells.Item[6, 1]  :=  'CODIGO ARTICULO';
        XLApp.Cells.Item[6, 2]  :=  'NOMBRE ARTICULO';
        XLApp.Cells.Item[6, 3]  :=  'UNIDAD';
        XLApp.Cells.Item[6, 4]  :=  'NOMBRE GRUPO';
        XLApp.Cells.Item[6, 5]  :=  'CODIGO BODEGA';
        XLApp.Cells.Item[6, 6]  :=  'NOMBRE BODEGA';
        XLApp.Cells.Item[6, 7]  :=  'STOCK FINAL';



        linea  :=  '---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
        XLApp.Cells.Item[7, 1]  :=  linea;
      }
   end
   else
   begin
      ShowMessage('No hay datos para generar el archivo excel');
      exit;
   end;
   fila := 8;
   While not ModuloBD.Q1.Eof do
   begin
      Hoja.cells.Item[fila, 1] := ModuloBD.Q1.FieldByName('cod_art').asstring;
      Hoja.cells.Item[fila, 2] := ModuloBD.Q1.FieldByName('nombre').asstring;
      Hoja.cells.Item[fila, 3] := ModuloBD.Q1.FieldByName('unidad').asstring;
      Hoja.cells.Item[fila, 4] := ModuloBD.Q1.FieldByName
       ('nombre_grupo').asstring;
      Hoja.cells.Item[fila, 5] := ModuloBD.Q1.FieldByName('cod_bod').asstring;
      Hoja.cells.Item[fila, 6] := ModuloBD.Q1.FieldByName('nom_bod').asstring;
      Hoja.cells.Item[fila, 7] := ModuloBD.Q1.FieldByName('s_final').AsFloat;

      ModuloBD.Q1.Next;
      PBarPrincipal.Stepit;
      fila := fila + 1;
   end;

   StatusBar1.SimpleText := uppercase('ARCHIVO DE STOCK ACTUAL, GENERADO OK!');
   ShowMessage('Archivo generado');
   {
     XLApp.Visible  :=  True;
     XLApp.Quit;
   }           {
     Excel.ActiveWorkbook.SaveAs( DestinoFile,
     EmptyParam, EmptyParam, EmptyParam,
     EmptyParam, EmptyParam, xlNoChange,
     EmptyParam, EmptyParam, EmptyParam,
     EmptyParam, EmptyParam, 0);
   }

   Excel.ActiveWorkbook.SaveAs(DestinoFile, EmptyParam, EmptyParam, EmptyParam,
    EmptyParam, EmptyParam, xlNoChange, EmptyParam, EmptyParam, EmptyParam,
    EmptyParam, 0);
   Excel.Quit;
   Excel.Disconnect;
end;

procedure TCierrePeriodo.ChkCodigoBarraClick(Sender: TObject);
var
   s: string;
begin
   if ChkCodigoBarra.checked then
   begin
      lblCodigo.Enabled := true;
      txtCodigo.Enabled := true;
      txtCodigo.SetFocus;
   end
   else
   begin
      lblCodigo.Enabled := False;
      txtCodigo.Enabled := False;
      s := 'select * from rptcierretmp';
      PListaArtInventario(s);
   end;
end;

procedure TCierrePeriodo.txtCodigoKeyPress(Sender: TObject; var Key: Char);
var
   s: string;
begin
   if Key = CHR(13) then
   begin
      s := 'select nombre from articulo where codigo_barra_uinventario = ''' +
       txtCodigo.Text + '''';
      PQueryADO(ModuloBD.SS_Query3, s, 'o', '');

      if ModuloBD.SS_Query3.FieldByName('nombre').asstring <> '' then
      begin
         s := 'select * from rptcierretmp where nombre like ''' +
          ModuloBD.SS_Query3.FieldByName('nombre').asstring + '%''';
         PListaArtInventario(s);
      end
      else
      begin
         Application.Title := 'REPORTES: Cierre de Periodo';
         ShowMessage('No Existe el código de barra en la base de datos.');
      end;
      sgrid.Col := 6;
      txtCodigo.Text := '';
      txtCodigo.SetFocus;
   end;
end;

end.
