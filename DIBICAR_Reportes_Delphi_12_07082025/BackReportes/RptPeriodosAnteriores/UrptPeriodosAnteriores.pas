unit UrptPeriodosAnteriores;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, StdCtrls, Grids,shared, Vcl.OleServer, Variants, QuickRpt, ExcelXP,
  Vcl.ComCtrls, Data.Win.ADODB, Excel2000;


type
  TfrmPeriodosAnteriores = class(TForm)
    sg1: TStringGrid;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    SaveDialog1: TSaveDialog;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    RadioButton4: TRadioButton;
    RadioButton5: TRadioButton;
    RadioButton6: TRadioButton;
    Button4: TButton;
    Excel: TExcelApplication;
    ProgressBar1: TProgressBar;
    Q1: TADOQuery;
    chk_art_cero: TCheckBox;
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure RadioButton4Click(Sender: TObject);
    procedure RadioButton6Click(Sender: TObject);
    procedure RadioButton5Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPeriodosAnteriores: TfrmPeriodosAnteriores;

implementation

uses UFrmRptCierre, DmBD, UFrmFirma, FuncionesGenericasMethodo;

{$R *.DFM}

procedure TfrmPeriodosAnteriores.FormShow(Sender: TObject);
var i:integer;
begin

   sg1.rowcount:=2;
   i:=0;
   sg1.cells[0,i]:='Nº Período';
   sg1.cells[1,i]:='Inicio';
   sg1.cells[2,i]:='Final';
   inc(i);

   ModuloBD.Q1.close;
   ModuloBD.Q1.sql.clear;
   ModuloBD.Q1.sql.add('select id_periodo, finicio, ftermino from periodo where (finicio is not null) and (ftermino is not null) and (estado is null or estado=''T'') order by id_periodo desc');
   ModuloBD.Q1.open;

   While not ModuloBD.Q1.eof do begin

      sg1.RowCount:=sg1.RowCount+1;

      sg1.cells[0,i]:=ModuloBD.Q1.fieldbyname('id_periodo').asstring;
      sg1.cells[1,i]:=FormatDateTime('yyyy-mmm-dd',ModuloBD.Q1.fieldbyname('finicio').asdatetime);
      sg1.cells[2,i]:=FormatDateTime('yyyy-mmm-dd',ModuloBD.Q1.fieldbyname('ftermino').asdatetime);

      inc(i);

      ModuloBD.Q1.next;

   end;

end;

procedure TfrmPeriodosAnteriores.RadioButton1Click(Sender: TObject);
begin
  RadioButton1.Checked:=True;
  RadioButton2.Checked:=False;
  RadioButton3.Checked:=False;
  RadioButton4.Checked:=False;
  RadioButton5.Checked:=False;
  RadioButton6.Checked:=False;
end;

procedure TfrmPeriodosAnteriores.RadioButton2Click(Sender: TObject);
begin
  RadioButton1.Checked:=False;
  RadioButton2.Checked:=True;
  RadioButton3.Checked:=False;
  RadioButton4.Checked:=False;
  RadioButton5.Checked:=False;
  RadioButton6.Checked:=False;
end;

procedure TfrmPeriodosAnteriores.RadioButton3Click(Sender: TObject);
begin
  RadioButton1.Checked:=False;
  RadioButton2.Checked:=False;
  RadioButton3.Checked:=True;
  RadioButton4.Checked:=False;
  RadioButton5.Checked:=False;
  RadioButton6.Checked:=False;
end;
procedure TfrmPeriodosAnteriores.RadioButton4Click(Sender: TObject);
begin
  RadioButton1.Checked:=False;
  RadioButton2.Checked:=False;
  RadioButton3.Checked:=False;
  RadioButton4.Checked:=True;
  RadioButton5.Checked:=False;
  RadioButton6.Checked:=False;
end;
procedure TfrmPeriodosAnteriores.RadioButton5Click(Sender: TObject);
begin
  RadioButton1.Checked:=False;
  RadioButton2.Checked:=False;
  RadioButton3.Checked:=False;
  RadioButton4.Checked:=False;
  RadioButton5.Checked:=True;
  RadioButton6.Checked:=False;
end;
procedure TfrmPeriodosAnteriores.RadioButton6Click(Sender: TObject);
begin
  RadioButton1.Checked:=False;
  RadioButton2.Checked:=False;
  RadioButton3.Checked:=False;
  RadioButton4.Checked:=False;
  RadioButton5.Checked:=False;
  RadioButton6.Checked:=True;
end;

procedure TfrmPeriodosAnteriores.Button1Click(Sender: TObject);
var

   FiltroArticulosCero, s, id_periodo, diferencia, mensaje, Id_Comision,
   FiltroDetmovart : string;

   i, code, IdMovAnterior, IdMovActual, IdPeriodo : integer;

begin


   s := '';
   diferencia := '';
   mensaje := '';

   s := 'select id_comision from conf_sistema';
   PQueryADO(Q1,s,'o','');

   Id_Comision := Q1.FieldByName('id_comision').AsString;

   FiltroArticulosCero := '';

   if RadioButton1.Checked then begin //Diferecia mayor a 0

      diferencia := '(if (sventas is null ,0,sventas)- (t.sinicial+scompras+t.sfinal- if '
                   +'(t.consumo_directo is null ,0,t.consumo_directo)) )>0.00 and ';

      mensaje := 'Dif. Mayor a 0';

   end;

   if RadioButton2.Checked then begin //Diferecia menor a 0

      diferencia := '(if (sventas is null ,0,sventas)- (t.sinicial+scompras+t.sfinal- if '
                   +'(t.consumo_directo is null ,0,t.consumo_directo)) )<0.00 and ';

      mensaje := 'Dif. Menor a 0';

   end;

   if RadioButton3.Checked then begin //Diferecia <= 0

      diferencia := '(if (sventas is null ,0,sventas)- (t.sinicial+scompras+t.sfinal- if '
                   +'(t.consumo_directo is null ,0,t.consumo_directo)) )<=0.00 and ';

      mensaje := 'Dif. Menor igual a 0';

   end;

   if RadioButton4.Checked then begin //Diferecia >=0

      diferencia := '(if (sventas is null ,0,sventas)- (t.sinicial+scompras+t.sfinal- if '
                   +'(t.consumo_directo is null ,0,t.consumo_directo)) )>=0.00 and ';

      mensaje := 'Dif. Mayor igual 0';

   end;

   if RadioButton5.Checked then begin //Todos los registros

      diferencia := ' ';

      mensaje := 'Todos los registros';

   end;

   if RadioButton6.Checked then begin //Diferecia =0

      diferencia := '(if (sventas is null ,0,sventas)- (t.sinicial+scompras+t.sfinal- if '
                   +'(t.consumo_directo is null ,0,t.consumo_directo)) )=0.00 and ';

      mensaje := 'Iguales a 0';

   end;

   Application.CreateForm(TFrmRptCierre, FrmRptCierre);

   FrmRptCierre.ADOQuery1.active := false;
   id_periodo := sg1.cells[0,sg1.Row];

   val(id_periodo, i, code);

   if   code <> 0
   then exit;

   IdPeriodo := StrToInt(id_periodo);


   s := 'select numero_folio, id_mov from periodo where id_periodo='+id_periodo;
   PQueryADO(ModuloBD.qSS1,s,'o','');

   FrmRptCierre.Qlbl_NumFolio.Caption := ModuloBD.qSS1.FieldByName('numero_folio').AsString;
   FrmRptCierre.QRLabel59.Caption := ModuloBD.qSS1.FieldByName('numero_folio').AsString;
   FrmRptCierre.QRLabel48.Caption := ModuloBD.qSS1.FieldByName('numero_folio').AsString;

   IdMovActual := ModuloBD.qSS1.FieldByName('id_mov').AsInteger;

   s := 'select id_mov from periodo where id_periodo='+IntToStr(IdPeriodo-1);
   PQueryADO(ModuloBD.qSS1,s,'o','');

   IdMovAnterior := ModuloBD.qSS1.FieldByName('id_mov').AsInteger;

   FiltroDetmovart := '';

   if   chk_art_cero.Checked
   then FiltroDetmovart := ' and (t.id_articulo not in (select distinct(id_articulo) as articulo from detmovart where id_mov>'+IntToStr(IdMovAnterior)
                          +' and id_mov<'+IntToStr(IdMovActual)+') or t.sfinal <> 0) ';


   FrmRptCierre.Finicio.Caption := sg1.Cells[1,sg1.Row];
   FrmRptCierre.QRLabel52.Caption := sg1.Cells[1,sg1.Row];
   FrmRptCierre.Ftermino.Caption := sg1.Cells[2,sg1.Row];
   FrmRptCierre.QRLabel54.Caption := sg1.Cells[2,sg1.Row];


   s := 'Select d.id_articulo, d.nombre, isnull(round(t.sventas,2),0) as sventas, isnull(round(t.sinicial,2),0) as sinicial, isnull(round(t.sfinal,2),0) as sfinal,'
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
       +'from RptStockPer t, articulo d, conversion_unid c, unidad u, grupo_articulos ga, grupomayor gm '
       +'where t.id_periodo='+id_periodo+' and d.id_articulo=t.id_articulo and u.id_unidad=c.id_unid_inventario and c.id_articulo=d.id_articulo '
       +'and ga.id_grupo=d.id_grupo and gm.id_grupomayor=ga.id_grupoMayor '

       +' AND (isnull(t.sventas,0) <> 0 or isnull(t.sinicial,0) <> 0 or isnull(t.sfinal,0) <> 0 or isnull(t.consumo_directo,0) <> 0 '
       +'or isnull(t.CANTIDAD_AJUSTE_BODEGA,0) <> 0 or isnull(t.SCOMPRAS,0) <> 0 or isnull(t.compras,0) <> 0 or isnull(t.REBAJE_PRODUCCION,0) <> 0 '
       +'or isnull(t.PRODUCCION_STOCK,0) <> 0 or isnull(t.MERMA,0) <> 0 or isnull(t.REBAJE_EVENTOS,0) <> 0) '
       //+FiltroDetmovart

       +' order by grupoMayor,grupo,nombre';

   FrmRptCierre.ADOquery1.sql.clear;
   FrmRptCierre.ADOquery1.sql.add(s);
   FrmRptCierre.ADOquery1.Open;

   FrmRptCierre.ADOTable1.Active := True;

   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat := 'dd-mm-yyyy';


   //qrc_cierreA4.Preview;

   FrmRptCierre.Cierre_A4.Preview;

   if USA_BODEGA_EXTERNA then begin

      FrmRptCierre.QRLabel39.Caption := 'Transfer OUT';
      FrmRptCierre.QRExpr31.Expression := 'Query1.transferout';
      FrmRptCierre.QRLabel22.Caption := 'Costo Transfer OUT';
      FrmRptCierre.QRExpr22.Expression := 'Query1.costo * (Query1.transferout)';
      FrmRptCierre.QRExpr32.Expression := 'Sum(Query1.costo * (Query1.transferout))';
      FrmRptCierre.QRExpr33.Expression := 'Sum(Query1.costo * (Query1.transferout))';
      FrmRptCierre.QRExpr34.Expression := 'Sum(Query1.costo * (Query1.transferout))';

   end;

   if IsForm('TFrmRptCierre') then begin

      FreeAndNil(FrmRptCierre.Qrcierre);
      FreeAndNil(FrmRptCierre.Cierre_A4);
      FreeAndNil(FrmRptCierre.qrproduccion);
      FreeAndNil(FrmRptCierre);

   end;


end;

procedure TfrmPeriodosAnteriores.Button2Click(Sender: TObject);
begin
  close;
end;

procedure TfrmPeriodosAnteriores.Button3Click(Sender: TObject);
var

   Hoja, Hoja2 : _WorkSheet;

   color : OleVariant;

   NombreLocal, DireccionLocal, TelefonoLocal, DestinoFile, s, NombreGrupo, FiltroArticulosCero, FiltroDetmovart : string;

   Fila, Periodo,  IdMovAnterior, IdMovActual : integer;

   UsoReal, DiferenciaInventario, CostoInvInicial, CostoCompras, CostoConsumos, CostoInvFinal, CostoUso,
   SumaCosto, SumaInvInicial, SumaCompras, SumaConsumo, SumaInvFinal, SumaUso, UsoIdealTotal, UsoRealUI,
   SumaCostoInvIni, SumaProd, SumaCostoConsDirec, SumaCostoRebProd, SumaCostoVentas, SumaInvFinalReal,
   RebajeVentasEventos, Diferencia : real;

   GeneroArchivo : boolean;

begin

   FiltroArticulosCero := '';

   Periodo := StrToInt(SG1.Rows[SG1.Row].Strings[0]);

   s := 'select id_mov from periodo where id_periodo='+IntToStr(Periodo);
   PQueryADO(ModuloBD.qSS1,s,'o','');

   IdMovActual := ModuloBD.qSS1.FieldByName('id_mov').AsInteger;

   s := 'select id_mov from periodo where id_periodo='+IntToStr(Periodo-1);
   PQueryADO(ModuloBD.qSS1,s,'o','');

   IdMovAnterior := ModuloBD.qSS1.FieldByName('id_mov').AsInteger;

   FiltroDetmovart := '';

   if   chk_art_cero.Checked
   then FiltroDetmovart := ' AND (isnull(t.sventas,0) <> 0 or isnull(t.sinicial,0) <> 0 or isnull(t.sfinal,0) <> 0 or isnull(t.consumo_directo,0) <> 0 '
                         + ' or isnull(t.CANTIDAD_AJUSTE_BODEGA,0) <> 0 or isnull(t.SCOMPRAS,0) <> 0 or isnull(t.compras,0) <> 0 or isnull(t.REBAJE_PRODUCCION,0) <> 0 '
                         + ' or isnull(t.PRODUCCION_STOCK,0) <> 0 or isnull(t.MERMA,0) <> 0 or isnull(t.REBAJE_EVENTOS,0) <> 0) ';

   s := 'select nombre, direccion,telefono from conf_sistema';
   PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');

   NombreLocal    := ModuloBD.Q1.fieldbyname('nombre').asstring;
   DireccionLocal := ModuloBD.Q1.fieldbyname('direccion').asstring;
   TelefonoLocal  := ModuloBD.Q1.fieldbyname('telefono').asstring;

   //Lo primero que hacemos antes de salir es guardarlo
   FormatSettings.ShortDateFormat := 'yyyymmdd';

   SaveDialog1.FileName := 'Cierre_de_Periodo_'+DatetoStr(Date)+'.xlsx';

   if SaveDialog1.Execute then begin

      DestinoFile   := SaveDialog1.FileName;
      GeneroArchivo := True;

   end
   else GeneroArchivo := False;

   if GeneroArchivo then begin

      Excel.Connect;

      Excel.Workbooks.Add( NULL, 0 );

      Excel.Visible[0] := False;

      Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
      Hoja.Name := 'Cierre de Periodo';

      Hoja.Cells.Item[1, 1] := NombreLocal;
      Hoja.Range['A1', 'B1'].MergeCells := true;
      Hoja.Range['A1', 'B1'].Font.Bold := true;
      Hoja.Range['A1', 'B1'].Font.color := clBlack;
      Hoja.Range['A1', 'B1'].Borders.color := clBlack;
      Hoja.Range['A1', 'B1'].Interior.color := clMoneyGreen; // clLime;

      Hoja.Cells.Item[2, 1] := 'Dirección: ' + DireccionLocal;
      Hoja.Range['A2', 'B2'].MergeCells := true;
      Hoja.Range['A2', 'B2'].Font.Bold := true;
      Hoja.Range['A2', 'B2'].Font.color := clBlack;
      Hoja.Range['A2', 'B2'].Borders.color := clBlack;
      Hoja.Range['A2', 'B2'].Interior.color := clMoneyGreen;

      Hoja.Cells.Item[3, 1] := 'Telefono: ' + TelefonoLocal;
      Hoja.Range['A3', 'B3'].MergeCells := true;
      Hoja.Range['A3', 'B3'].Font.Bold := true;
      Hoja.Range['A3', 'B3'].Font.color := clBlack;
      Hoja.Range['A3', 'B3'].Borders.color := clBlack;
      Hoja.Range['A3', 'B3'].Interior.color := clMoneyGreen;

      Hoja.Cells.Item[4, 1] := 'Fecha: ' + DatetoStr(Date);
      Hoja.Range['A4', 'B4'].MergeCells := true;
      Hoja.Range['A4', 'B4'].Font.Bold := true;
      Hoja.Range['A4', 'B4'].Font.color := clBlack;
      Hoja.Range['A4', 'B4'].Borders.color := clBlack;
      Hoja.Range['A4', 'B4'].Interior.color := clMoneyGreen;

      Hoja.Cells.Item[6, 1] := 'CIERRE DE PERIODO';
      Hoja.Range['A6', 'V6'].Font.Bold := true;
      Hoja.Range['A6', 'V6'].Font.color := clBlack;
      Hoja.Range['A6', 'V6'].MergeCells := true;
      Hoja.Range['A6', 'V6'].Borders.color := clBlack;
      Hoja.Range['A6', 'V6'].Interior.color := clMoneyGreen;
      Hoja.Range['A6', 'V6'].HorizontalAlignment := xlCenter;

      Hoja.Cells.Item[8, 1] := 'Código';
      Hoja.Range['A7','A8'].Font.Bold := True;
      Hoja.Range['A7','A8'].Font.Color := clBlack;
      Hoja.Range['A7','A8'].Borders.Color := clBlack;
      Hoja.Range['A7','A8'].Interior.Color := clMoneyGreen;
      Hoja.Range['A7','A8'].HorizontalAlignment := xlCenter;
      Hoja.Range['A7','A8'].MergeCells := True;

      Hoja.Cells.Item[8, 2] := 'Nombre Articulo';
      Hoja.Range['B7','B8'].Font.Bold := True;
      Hoja.Range['B7','B8'].Font.Color := clBlack;
      Hoja.Range['B7','B8'].Borders.Color := clBlack;
      Hoja.Range['B7','B8'].Interior.Color := clMoneyGreen;
      Hoja.Range['B7','B8'].HorizontalAlignment := xlCenter;
      Hoja.Range['B7','B8'].MergeCells := True;

      Hoja.Cells.Item[8, 3] := 'Nombre Grupo';
      Hoja.Range['C7','C8'].Font.Bold := True;
      Hoja.Range['C7','C8'].Font.Color := clBlack;
      Hoja.Range['C7','C8'].Borders.Color := clBlack;
      Hoja.Range['C7','C8'].Interior.Color := clMoneyGreen;
      Hoja.Range['C7','C8'].HorizontalAlignment := xlCenter;
      Hoja.Range['C7','C8'].MergeCells := True;

      Hoja.Cells.Item[8, 4] := 'Unidad Inventario';
      Hoja.Range['D7','D8'].Font.Bold := True;
      Hoja.Range['D7','D8'].Font.Color := clBlack;
      Hoja.Range['D7','D8'].Borders.Color := clBlack;
      Hoja.Range['D7','D8'].Interior.Color := clMoneyGreen;
      Hoja.Range['D7','D8'].HorizontalAlignment := xlCenter;
      Hoja.Range['D7','D8'].WrapText := True;
      Hoja.Range['D7','D8'].MergeCells := True;

      Hoja.Cells.Item[7, 5] := 'A';
      Hoja.Range['E7','E7'].Font.Bold := True;
      Hoja.Range['E7','E7'].Font.Color := clBlack;
      Hoja.Range['E7','E7'].Borders.Color := clBlack;
      Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
      Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
      Hoja.Range['E7','E7'].WrapText := True;

      Hoja.Cells.Item[8, 5] := 'Inventario Inicial Real';
      Hoja.Range['E7','E8'].Font.Bold := True;
      Hoja.Range['E7','E8'].Font.Color := clBlack;
      Hoja.Range['E7','E8'].Borders.Color := clBlack;
      Hoja.Range['E7','E8'].Interior.Color := clMoneyGreen;
      Hoja.Range['E7','E8'].HorizontalAlignment := xlCenter;
      Hoja.Range['E7','E8'].WrapText := True;

      Hoja.Cells.Item[7, 6] := 'B';
      Hoja.Range['F7','F7'].Font.Bold := True;
      Hoja.Range['F7','F7'].Font.Color := clBlack;
      Hoja.Range['F7','F7'].Borders.Color := clBlack;
      Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
      Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
      Hoja.Range['F7','F7'].WrapText := True;


      Hoja.Cells.Item[8, 6] := 'Compras (Unidades Inventario)';
      Hoja.Range['F7','F8'].Font.Bold := True;
      Hoja.Range['F7','F8'].Font.Color := clBlack;
      Hoja.Range['F7','F8'].Borders.Color := clBlack;
      Hoja.Range['F7','F8'].Interior.Color := clMoneyGreen;
      Hoja.Range['F7','F8'].HorizontalAlignment := xlCenter;
      Hoja.Range['F7','F8'].WrapText := True;

      Hoja.Cells.Item[7, 7] := 'C';
      Hoja.Range['G7','G7'].Font.Bold := True;
      Hoja.Range['G7','G7'].Font.Color := clBlack;
      Hoja.Range['G7','G7'].Borders.Color := clBlack;
      Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
      Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
      Hoja.Range['G7','G7'].WrapText := True;

      Hoja.Cells.Item[8, 7] := 'Producción Stock (AE)';
      Hoja.Range['G7','G8'].Font.Bold := True;
      Hoja.Range['G7','G8'].Font.Color := clBlack;
      Hoja.Range['G7','G8'].Borders.Color := clBlack;
      Hoja.Range['G7','G8'].Interior.Color := clMoneyGreen;
      Hoja.Range['G7','G8'].HorizontalAlignment := xlCenter;
      Hoja.Range['G7','G8'].WrapText := True;

      Hoja.Cells.Item[7, 8] := 'D';
      Hoja.Range['H7','H7'].Font.Bold := True;
      Hoja.Range['H7','H7'].Font.Color := clBlack;
      Hoja.Range['H7','H7'].Borders.Color := clBlack;
      Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
      Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
      Hoja.Range['H7','H7'].WrapText := True;

      Hoja.Cells.Item[8, 8] := 'Rebajes para producir AE (Unid.Inv)';
      Hoja.Range['H7','H8'].Font.Bold := True;
      Hoja.Range['H7','H8'].Font.Color := clBlack;
      Hoja.Range['H7','H8'].Borders.Color := clBlack;
      Hoja.Range['H7','H8'].Interior.Color := clMoneyGreen;
      Hoja.Range['H7','H8'].HorizontalAlignment := xlCenter;
      Hoja.Range['H7','H8'].WrapText := True;

      Hoja.Cells.Item[7, 9] := 'E';
      Hoja.Range['I7','I7'].Font.Bold := True;
      Hoja.Range['I7','I7'].Font.Color := clBlack;
      Hoja.Range['I7','I7'].Borders.Color := clBlack;
      Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
      Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
      Hoja.Range['I7','I7'].WrapText := True;

      Hoja.Cells.Item[8, 9] := 'Consumos Directos';
      Hoja.Range['I7','I8'].Font.Bold := True;
      Hoja.Range['I7','I8'].Font.Color := clBlack;
      Hoja.Range['I7','I8'].Borders.Color := clBlack;
      Hoja.Range['I7','I8'].Interior.Color := clMoneyGreen;
      Hoja.Range['I7','I8'].HorizontalAlignment := xlCenter;
      Hoja.Range['I7','I8'].WrapText := True;

      Hoja.Cells.Item[7, 10] := 'F';
      Hoja.Range['J7','J7'].Font.Bold := True;
      Hoja.Range['J7','J7'].Font.Color := clBlack;
      Hoja.Range['J7','J7'].Borders.Color := clBlack;
      Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
      Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
      Hoja.Range['J7','J7'].WrapText := True;

      Hoja.Cells.Item[8, 10] := 'Inventario Final Declarado';
      Hoja.Range['J7','J8'].Font.Bold := True;
      Hoja.Range['J7','J8'].Font.Color := clBlack;
      Hoja.Range['J7','J8'].Borders.Color := clBlack;
      Hoja.Range['J7','J8'].Interior.Color := clMoneyGreen;
      Hoja.Range['J7','J8'].HorizontalAlignment := xlCenter;
      Hoja.Range['J7','J8'].WrapText := True;

      Hoja.Cells.Item[7, 11] := 'G';
      Hoja.Range['K7','K7'].Font.Bold := True;
      Hoja.Range['K7','K7'].Font.Color := clBlack;
      Hoja.Range['K7','K7'].Borders.Color := clBlack;
      Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
      Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
      Hoja.Range['K7','K7'].WrapText := True;

      Hoja.Cells.Item[8, 11] := 'Uso Ideal (Rebaje de Eventos y Ventas)';
      Hoja.Range['K7','K8'].Font.Bold := True;
      Hoja.Range['K7','K8'].Font.Color := clBlack;
      Hoja.Range['K7','K8'].Borders.Color := clBlack;
      Hoja.Range['K7','K8'].Interior.Color := clMoneyGreen;
      Hoja.Range['K7','K8'].HorizontalAlignment := xlCenter;
      Hoja.Range['K7','K8'].WrapText := True;

      Hoja.Cells.Item[7, 12] := 'H';
      Hoja.Range['L7','L7'].Font.Bold := True;
      Hoja.Range['L7','L7'].Font.Color := clBlack;
      Hoja.Range['L7','L7'].Borders.Color := clBlack;
      Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
      Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;
      Hoja.Range['L7','L7'].WrapText := True;

      Hoja.Cells.Item[8, 12] := 'Mermas';
      Hoja.Range['L7','L8'].Font.Bold := True;
      Hoja.Range['L7','L8'].Font.Color := clBlack;
      Hoja.Range['L7','L8'].Borders.Color := clBlack;
      Hoja.Range['L7','L8'].Interior.Color := clMoneyGreen;
      Hoja.Range['L7','L8'].HorizontalAlignment := xlCenter;
      Hoja.Range['L7','L8'].WrapText := True;

      Hoja.Cells.Item[7, 13] := 'I';
      Hoja.Range['M7','M7'].Font.Bold := True;
      Hoja.Range['M7','M7'].Font.Color := clBlack;
      Hoja.Range['M7','M7'].Borders.Color := clBlack;
      Hoja.Range['M7','M7'].Interior.Color := clMoneyGreen;
      Hoja.Range['M7','M7'].HorizontalAlignment := xlCenter;
      Hoja.Range['M7','M7'].WrapText := True;

      Hoja.Cells.Item[8, 13] := 'Ajustes Bodega';
      Hoja.Range['M7','M8'].Font.Bold := True;
      Hoja.Range['M7','M8'].Font.Color := clBlack;
      Hoja.Range['M7','M8'].Borders.Color := clBlack;
      Hoja.Range['M7','M8'].Interior.Color := clMoneyGreen;
      Hoja.Range['M7','M8'].HorizontalAlignment := xlCenter;
      Hoja.Range['M7','M8'].WrapText := True;

      Hoja.Cells.Item[7, 14] := 'J';
      Hoja.Range['N7','N7'].Font.Bold := True;
      Hoja.Range['N7','N7'].Font.Color := clBlack;
      Hoja.Range['N7','N7'].Borders.Color := clBlack;
      Hoja.Range['N7','N7'].Interior.Color := clMoneyGreen;
      Hoja.Range['N7','N7'].HorizontalAlignment := xlCenter;
      Hoja.Range['N7','N7'].WrapText := True;

      Hoja.Cells.Item[8, 14] := 'Stock final sistema (A+B+C-D-E-G-H+I)';
      Hoja.Range['N7','N8'].Font.Bold := True;
      Hoja.Range['N7','N8'].Font.Color := clBlack;
      Hoja.Range['N7','N8'].Borders.Color := clBlack;
      Hoja.Range['N7','N8'].Interior.Color := clMoneyGreen;
      Hoja.Range['N7','N8'].HorizontalAlignment := xlCenter;
      Hoja.Range['N7','N8'].WrapText := True;

      Hoja.Cells.Item[8, 15] := 'Diferencia (J-F)';
      Hoja.Range['O7','O8'].Font.Bold := True;
      Hoja.Range['O7','O8'].Font.Color := clBlack;
      Hoja.Range['O7','O8'].Borders.Color := clBlack;
      Hoja.Range['O7','O8'].Interior.Color := clMoneyGreen;
      Hoja.Range['O7','O8'].HorizontalAlignment := xlCenter;
      Hoja.Range['O7','O8'].WrapText := True;
      Hoja.Range['O7','O8'].MergeCells := True;

      Hoja.Cells.Item[8, 16] := 'Costo Unitario Final';
      Hoja.Range['P7','P8'].Font.Bold := True;
      Hoja.Range['P7','P8'].Font.Color := clBlack;
      Hoja.Range['P7','P8'].Borders.Color := clBlack;
      Hoja.Range['P7','P8'].Interior.Color := clMoneyGreen;
      Hoja.Range['P7','P8'].HorizontalAlignment := xlCenter;
      Hoja.Range['P7','P8'].WrapText := True;
      Hoja.Range['P7','P8'].MergeCells := True;

      Hoja.Cells.Item[8, 17] := 'Costo Inventario Inicial';
      Hoja.Range['Q7','Q8'].Font.Bold := True;
      Hoja.Range['Q7','Q8'].Font.Color := clBlack;
      Hoja.Range['Q7','Q8'].Borders.Color := clBlack;
      Hoja.Range['Q7','Q8'].Interior.Color := clMoneyGreen;
      Hoja.Range['Q7','Q8'].HorizontalAlignment := xlCenter;
      Hoja.Range['Q7','Q8'].WrapText := True;
      Hoja.Range['Q7','Q8'].MergeCells := True;

      Hoja.Cells.Item[8, 18] := 'Total Compras';
      Hoja.Range['R7','R8'].Font.Bold := True;
      Hoja.Range['R7','R8'].Font.Color := clBlack;
      Hoja.Range['R7','R8'].Borders.Color := clBlack;
      Hoja.Range['R7','R8'].Interior.Color := clMoneyGreen;
      Hoja.Range['R7','R8'].HorizontalAlignment := xlCenter;
      Hoja.Range['R7','R8'].WrapText := True;
      Hoja.Range['R7','R8'].MergeCells := True;

      Hoja.Cells.Item[8, 19] := 'Costo Consumos Directos';
      Hoja.Range['S7','S8'].Font.Bold := True;
      Hoja.Range['S7','S8'].Font.Color := clBlack;
      Hoja.Range['S7','S8'].Borders.Color := clBlack;
      Hoja.Range['S7','S8'].Interior.Color := clMoneyGreen;
      Hoja.Range['S7','S8'].HorizontalAlignment := xlCenter;
      Hoja.Range['S7','S8'].WrapText := True;
      Hoja.Range['S7','S8'].MergeCells := True;

      Hoja.Cells.Item[8, 20] := 'Costo Rebajes para producir AE';
      Hoja.Range['T7','T8'].Font.Bold := True;
      Hoja.Range['T7','T8'].Font.Color := clBlack;
      Hoja.Range['T7','T8'].Borders.Color := clBlack;
      Hoja.Range['T7','T8'].Interior.Color := clMoneyGreen;
      Hoja.Range['T7','T8'].HorizontalAlignment := xlCenter;
      Hoja.Range['T7','T8'].WrapText := True;
      Hoja.Range['T7','T8'].MergeCells := True;

      Hoja.Cells.Item[8, 21] := 'Costo Ventas y Eventos';
      Hoja.Range['U7','U8'].Font.Bold := True;
      Hoja.Range['U7','U8'].Font.Color := clBlack;
      Hoja.Range['U7','U8'].Borders.Color := clBlack;
      Hoja.Range['U7','U8'].Interior.Color := clMoneyGreen;
      Hoja.Range['U7','U8'].HorizontalAlignment := xlCenter;
      Hoja.Range['U7','U8'].WrapText := True;
      Hoja.Range['U7','U8'].MergeCells := True;

      Hoja.Cells.Item[8, 22] := 'Costo Inventario Final Real';
      Hoja.Range['V7','V8'].Font.Bold := True;
      Hoja.Range['V7','V8'].Font.Color := clBlack;
      Hoja.Range['V7','V8'].Borders.Color := clBlack;
      Hoja.Range['V7','V8'].Interior.Color := clMoneyGreen;
      Hoja.Range['V7','V8'].HorizontalAlignment := xlCenter;
      Hoja.Range['V7','V8'].WrapText := True;
      Hoja.Range['V7','V8'].MergeCells := True;

      //Determinamos los anchos de columnas
      Hoja.Range['A1','A1'].ColumnWidth := 10;
      Hoja.Range['B1','B1'].ColumnWidth := 40;
      Hoja.Range['C1','C1'].ColumnWidth := 30;
      Hoja.Range['D1','D1'].ColumnWidth := 12;
      Hoja.Range['E1','E1'].ColumnWidth := 10;
      Hoja.Range['F1','F1'].ColumnWidth := 12;
      Hoja.Range['G1','G1'].ColumnWidth := 12;
      Hoja.Range['H1','H1'].ColumnWidth := 12;
      Hoja.Range['I1','I1'].ColumnWidth := 12;
      Hoja.Range['J1','J1'].ColumnWidth := 12;
      Hoja.Range['K1','K1'].ColumnWidth := 12;
      Hoja.Range['L1','L1'].ColumnWidth := 12;
      Hoja.Range['M1','M1'].ColumnWidth := 12;
      Hoja.Range['N1','N1'].ColumnWidth := 12;
      Hoja.Range['O1','O1'].ColumnWidth := 12;
      Hoja.Range['P1','P1'].ColumnWidth := 12;
      Hoja.Range['Q1','Q1'].ColumnWidth := 12;
      Hoja.Range['R1','R1'].ColumnWidth := 12;
      Hoja.Range['S1','S1'].ColumnWidth := 12;
      Hoja.Range['T1','T1'].ColumnWidth := 12;
      Hoja.Range['U1','U1'].ColumnWidth := 12;
      Hoja.Range['V1','V1'].ColumnWidth := 12;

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
         + 'where t.id_periodo='+IntToStr(periodo)+' and d.id_articulo=t.id_articulo and u.id_unidad=c.id_unid_inventario and c.id_articulo=d.id_articulo '
         + 'and ga.id_grupo=d.id_grupo and gm.id_grupomayor=ga.id_grupoMayor '
         + FiltroDetmovart
         + ' order by grupoMayor,grupo,nombre';

      PQueryADO(ModuloBD.Q1,s,'o','');

      Fila               := 9;
      SumaCostoInvIni    := 0;
      SumaCompras        := 0;
      SumaProd           := 0;
      SumaCostoConsDirec := 0;
      SumaCostoRebProd   := 0;
      SumaCostoVentas    := 0;
      SumaInvFinalReal   := 0;

      Progressbar1.Position := 0;
      Progressbar1.Min      := 0;
      Progressbar1.Max      := ModuloBD.Q1.RecordCount;
      NombreGrupo           := ModuloBD.Q1.FieldByName('grupo').AsString;


      while not(ModuloBD.Q1.Eof) do begin

         UsoReal := ModuloBD.Q1.FieldByName('sinicial').AsFloat
                   +ModuloBD.Q1.FieldByName('scompras').AsFloat
                   +ModuloBD.Q1.FieldByName('ProduccionSTock').AsFloat
                   -ModuloBD.Q1.FieldByName('consumo_directo').AsFloat
                   -ModuloBD.Q1.FieldByName('RebajeProduccion').AsFloat
                   -(ModuloBD.Q1.FieldByName('sventas').AsFloat+ModuloBD.Q1.FieldByName('rebaje_eventos').AsFloat)
                   -ModuloBD.Q1.FieldByName('mermas').AsFloat
                   +ModuloBD.Q1.FieldByName('CantAjusteBodega').AsFloat;

         Diferencia           := UsoReal-ModuloBD.Q1.FieldByName('sfinal').AsFloat;
         DiferenciaInventario := ModuloBD.Q1.FieldByName('sventas').AsFloat - UsoReal;
         RebajeVentasEventos  := ModuloBD.Q1.FieldByName('sventas').AsFloat+ModuloBD.Q1.FieldByName('rebaje_eventos').AsFloat;
         SumaCostoInvIni      := SumaCostoInvIni+ModuloBD.Q1.FieldByName('costo_inv_inicial').AsFloat;
         SumaCompras          := SumaCompras+ModuloBD.Q1.FieldByName('compras').AsFloat;
         SumaProd             := SumaProd+ModuloBD.Q1.FieldByName('costoproduccion').AsFloat;
         SumaCostoConsDirec   := SumaCostoConsDirec+ModuloBD.Q1.FieldByName('CostoConsumoDirecto').AsFloat;
         SumaCostoRebProd     := SumaCostoRebProd+ModuloBD.Q1.FieldByName('CostoRebajeProduccion').AsFloat;
         SumaCostoVentas      := SumaCostoVentas+ModuloBD.Q1.FieldByName('CostoVentas').AsFloat;
         SumaInvFinalReal     := SumaInvFinalReal+(ModuloBD.Q1.FieldByName('sfinal').AsFloat*ModuloBD.Q1.FieldByName('costo').AsFloat);

         if   (fila mod 2)=0
         then color := clWhite
         else color := clSilver;

         Hoja.Cells.Item[fila, 1] := ModuloBD.Q1.FieldByName('id_articulo').AsString;
         Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 2] := ModuloBD.Q1.FieldByName('nombre').AsString;
         Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 3] := ModuloBD.Q1.FieldByName('grupo').AsString;
         Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 4] := ModuloBD.Q1.FieldByName('abrev').AsString;
         Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 5] := ModuloBD.Q1.FieldByName('sinicial').AsString;
         Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 6] := ModuloBD.Q1.FieldByName('scompras').AsString;
         Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 7] := ModuloBD.Q1.FieldByName('ProduccionStock').AsString;
         Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 8] := ModuloBD.Q1.FieldByName('RebajeProduccion').AsString;
         Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 9] := ModuloBD.Q1.FieldByName('consumo_directo').AsString;
         Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 10] := ModuloBD.Q1.FieldByName('sfinal').AsString;
         Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 11] := FloatToStr(RebajeVentasEventos);
         Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 12] := Format('%12.2f', [ModuloBD.Q1.FieldByName('mermas').AsFloat]); //Format('%12.2f', );
         Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 13] := Format('%12.2f', [ModuloBD.Q1.FieldByName('CantAjusteBodega').AsFloat]); //[]);
         Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 14] := Format('%12.2f', [UsoReal]);
         Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 15] := Format('%12.2f', [Diferencia]);
         Hoja.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 16] := Format('%12.2f', [ModuloBD.Q1.FieldByName('costo').AsFloat]);
         Hoja.Range['P'+inttostr(fila),'P'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 17] := Format('%12.2f', [ModuloBD.Q1.FieldByName('costo_inv_inicial').AsFloat]);
         Hoja.Range['Q'+inttostr(fila),'Q'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 18] := Format('%12.2f', [ModuloBD.Q1.FieldByName('compras').AsFloat]);
         Hoja.Range['R'+inttostr(fila),'R'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 19] := Format('%12.2f', [ModuloBD.Q1.FieldByName('CostoConsumoDirecto').AsFloat]);
         Hoja.Range['S'+inttostr(fila),'S'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 20] := Format('%12.2f', [ModuloBD.Q1.FieldByName('CostoRebajeProduccion').AsFloat]);
         Hoja.Range['T'+inttostr(fila),'T'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 21] := Format('%12.2f', [ModuloBD.Q1.FieldByName('CostoVentas').AsFloat]);
         Hoja.Range['U'+inttostr(fila),'U'+inttostr(fila)].Interior.Color := color;

         Hoja.Cells.Item[fila, 22] := Format('%12.2f', [ModuloBD.Q1.FieldByName('sfinal').AsFloat*ModuloBD.Q1.FieldByName('costo').AsFloat]);
         Hoja.Range['V'+inttostr(fila),'V'+inttostr(fila)].Interior.Color := color;

         ModuloBD.Q1.Next;

         Progressbar1.StepBy(1);

         Fila := Fila+1;

      end;

      Progressbar1.Position := 0;

      Fila := Fila+1;

      Hoja.Cells.Item[fila, 1] := 'TOTALES';

      Hoja.Cells.Item[fila, 17] := Format('%12.2f', [SumaCostoInvIni]);
      Hoja.Cells.Item[fila, 18] := Format('%12.2f', [SumaCompras]);
      Hoja.Cells.Item[fila, 19] := Format('%12.2f', [SumaCostoConsDirec]);

      Hoja.Cells.Item[fila, 21] := Format('%12.2f', [SumaCostoVentas]);
      Hoja.Cells.Item[fila, 22] := Format('%12.2f', [SumaInvFinalReal]);

      Excel.ActiveWorkbook.SaveAs(DestinoFile,
                                  EmptyParam,
                                  EmptyParam,
                                  EmptyParam,
                                  EmptyParam,
                                  EmptyParam,
                                  xlNoChange,
                                  EmptyParam,
                                  EmptyParam,
                                  EmptyParam,
                                  EmptyParam,
                                  0);

      Excel.Quit;

      Excel.Disconnect;

   end;

   ShowMessage('Proceso Terminado');

end;

procedure TfrmPeriodosAnteriores.Button4Click(Sender: TObject);
var
  s, id_periodo, diferencia,mensaje:string;
  i, code:integer;

begin


  Application.CreateForm(TFrmRptCierre, FrmRptCierre);
  FrmRptCierre.ADOquery1.active:=false;
  id_periodo:=sg1.cells[0,sg1.Row];

  val(id_periodo, i, code);



s:='select valor from parametro where codigo = 45';
PQueryADO(ModuloBD.qSS,s,'o','consultando si usa rpt de produccion');
if ModuloBD.qSS.FieldByName('valor').asstring = '1' then begin

  s:='select numero_folio from periodo where id_periodo='+id_periodo;
  PQueryADO(ModuloBD.qSS1,s,'o','');
  FrmRptCierre.QRLabel48.Caption:=ModuloBD.qSS1.FieldByName('numero_folio').AsString;

  s:='select a.*, b.nombre as grupo, b.id_grupomayor, c.nombre as grupomayor '
    +'from rptprodper a, '
    +'grupo_articulos b, '
    +'grupomayor c, '
    +'articulo d '
    +'where a.id_articulo = d.id_articulo and d.id_grupo = b.id_grupo '
    +'and b.id_grupomayor = c.id_grupomayor and a.id_periodo = '+id_periodo
    +' order by grupomayor,grupo,a.nombre_articulo';


  {
     FALTA MIGRAR LA COMPONENTE DEL QUICKREPORT
     24/11/2020
     by A.N.
  }
  FrmRptCierre.q_rpt_produccion.sql.clear;
  FrmRptCierre.q_rpt_produccion.sql.add(s);
  FrmRptCierre.q_rpt_produccion.active:=true;
  FrmRptCierre.finicio_prod.Caption:=sg1.Cells[1,sg1.Row];
  FrmRptCierre.ftermino_prod.Caption:=sg1.Cells[2,sg1.Row];

  FormatSettings.DateSeparator:='-';
  FormatSettings.DateSeparator:='/';
  FormatSettings.ShortDateFormat:='dd/mm/yyyy';
  FrmRptCierre.qrproduccion.preview;

end;
end;

end.
