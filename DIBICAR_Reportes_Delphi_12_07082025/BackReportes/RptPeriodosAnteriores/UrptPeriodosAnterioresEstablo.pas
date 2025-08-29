unit UrptPeriodosAnterioresEstablo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, Grids,shared, OleServer, ExcelXP, Variants;

type
  TfrmPeriodosAnterioresEstablo = class(TForm)
    sg1: TStringGrid;
    Button1: TButton;
    Button2: TButton;
    Q1: TQuery;
    Button3: TButton;
    Excel2: TExcelApplication;
    SaveDialog1: TSaveDialog;
    GroupBox1: TGroupBox;
    rdb_menor_cero: TRadioButton;
    rdb_mayor_cero: TRadioButton;
    rdb_todos: TRadioButton;
    rdb_igual_cero: TRadioButton;
    Button4: TButton;
    Excel1: TExcelApplication;
    Button5: TButton;
    Q2: TQuery;
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPeriodosAnterioresEstablo: TfrmPeriodosAnterioresEstablo;

implementation

uses UFrmRptCierre, DmBD, UFrmRptCierreEstablo;

{$R *.DFM}

procedure TfrmPeriodosAnterioresEstablo.FormShow(Sender: TObject);
var i:integer;
begin
  Button5.Caption:='Recalcular Rebajes por'+CHR(13)+'Producción y Mermas en'+CHR(13)
                    +'Cierre de Periodo';
  sg1.rowcount:=2;
  i:=0;
  sg1.cells[0,i]:='Nº Período';
  sg1.cells[1,i]:='Inicio';
  sg1.cells[2,i]:='Final';
  inc(i);

  Q1.close;
  Q1.sql.clear;
  Q1.sql.add('select id_periodo, finicio, ftermino from periodo where (finicio is not null) and (ftermino is not null) and (estado is null or estado="T") order by id_periodo desc');
  Q1.open;

  While not Q1.eof do begin
    sg1.RowCount:=sg1.RowCount+1;
    sg1.cells[0,i]:=Q1.fieldbyname('id_periodo').asstring;
    sg1.cells[1,i]:=FormatDateTime('yyyy-mmm-dd',Q1.fieldbyname('finicio').asdatetime);
    sg1.cells[2,i]:=FormatDateTime('yyyy-mmm-dd',Q1.fieldbyname('ftermino').asdatetime);
    inc(i);
    Q1.next;
  end;
end;

procedure TfrmPeriodosAnterioresEstablo.Button1Click(Sender: TObject);
var
  s, id_periodo, mensaje:string;
  i, code:integer;
  FiltroDiferenciaCP,FiltroDiferenciaELAB:string;
  UsoIdealTotal,UsoRealUI,DiferenciaInventario:real;
begin
  s:='';
  mensaje:='';
  FiltroDiferenciaCP:='';
  FiltroDiferenciaELAB:='';

  Application.CreateForm(TFrmRptCierreEstablo, FrmRptCierreEstablo);
  FrmRptCierreEstablo.query1.active:=false;
  id_periodo:=sg1.cells[0,sg1.Row];

  val(id_periodo, i, code);

  if code <> 0 then exit;

  if Rdb_menor_cero.Checked then begin
     FiltroDiferenciaCP:=' and ROUND(((t.sventas+t.consumo_directo+t.rebaje_produccion)-(t.sinicial+t.scompras-t.sfinal)-t.merma),2) < 0 ';
     FiltroDiferenciaELAB:=' and ROUND(((a.inv_inicial + a.produccion) - a.inv_final) - (a.uso_ideal_receta + a.uso_ideal_produccion+a.consumos),2) < 0 ';
  end;

  if Rdb_mayor_cero.Checked then begin
     FiltroDiferenciaCP:=' and ROUND(((t.sventas+t.consumo_directo+t.rebaje_produccion)-(t.sinicial+t.scompras-t.sfinal)-t.merma),2) > 0 ';
     FiltroDiferenciaELAB:=' and ROUND(((a.inv_inicial + a.produccion) - a.inv_final) - (a.uso_ideal_receta + a.uso_ideal_produccion+a.consumos),2) > 0 ';
  end;

  if Rdb_igual_cero.Checked then begin
     FiltroDiferenciaCP:=' and ROUND(((t.sventas+t.consumo_directo+t.rebaje_produccion)-(t.sinicial+t.scompras-t.sfinal)-t.merma),2) = 0 ';
     FiltroDiferenciaELAB:=' and ROUND(((a.inv_inicial + a.produccion) - a.inv_final) - (a.uso_ideal_receta + a.uso_ideal_produccion+a.consumos),2) = 0 ';
  end;

  s:='Select d.id_articulo, d.nombre, sventas as sventas, t.sinicial,t.sfinal,'
        +'t.consumo_directo as consumo_directo,transferOut,u.abrev,t.rebaje_produccion,'
        +'t.costo_uso_produccion,c.invxcompra,c.recetaxinv,scompras,d.precio,'
        +'ga.nombre as grupo,ga.id_grupoMayor,gm.nombre as grupoMayor, d.impuesto2,'
        +'d.costoini_anterior,t.costo,t.costoini,t.merma,t.baja_rendimiento '
        +'from RptStockPer t, articulo d, conversion_unid c, unidad u, grupo_articulos ga, grupomayor gm '
        +'where t.id_periodo='+id_periodo+' and d.id_articulo=t.id_articulo and u.id_unidad=c.id_unid_inventario '
        +'and c.id_articulo=d.id_articulo and ga.id_grupo=d.id_grupo and gm.id_grupomayor=ga.id_grupoMayor '
        +FiltroDiferenciaCP
        +' and d.id_receta IS NULL'
        +' order by grupoMayor,grupo,nombre';
  FrmRptCierreEstablo.query1.sql.clear;
  FrmRptCierreEstablo.query1.sql.add(s);
  FrmRptCierreEstablo.query1.active:=true;

  FrmRptCierreEstablo.tipo_filtro.Caption:=mensaje;
  FrmRptCierreEstablo.Finicio.Caption:=sg1.Cells[1,sg1.Row];
  FrmRptCierreEstablo.Ftermino.Caption:=sg1.Cells[2,sg1.Row];

  if USA_BODEGA_EXTERNA then begin
     FrmRptCierreEstablo.QRLabel39.Caption:='Transfer OUT';
     FrmRptCierreEstablo.QRExpr31.Expression:='Query1.transferout';
     FrmRptCierreEstablo.QRLabel22.Caption:='Costo Transfer OUT';
     FrmRptCierreEstablo.QRExpr22.Expression:='Query1.costo * (Query1.transferout)';
     FrmRptCierreEstablo.QRExpr32.Expression:='Sum(Query1.costo * (Query1.transferout))';
     FrmRptCierreEstablo.QRExpr33.Expression:='Sum(Query1.costo * (Query1.transferout))';
     FrmRptCierreEstablo.QRExpr34.Expression:='Sum(Query1.costo * (Query1.transferout))';
  end;

  FormatSettings.DateSeparator:='-';
  FormatSettings.DateSeparator:='/';
  FormatSettings.ShortDateFormat:='dd/mm/yyyy';
  FrmRptCierreEstablo.qrcierre.preview;

  //REPORTE DE PRODUCCION, QUE SE EMITE AL CERRAR PERIODO ---
  //se comentará hasta que se libere este proceso
  s:='select valor from parametro where codigo = 45';
  PQuery(ModuloBD.qvacia,s,'o','consultando si usa rpt de produccion');
  if Modulobd.qvacia.FieldByName('valor').asstring = '1' then begin
      s:='select a.id_articulo, a.nombre_articulo, a.abrev, a.inv_inicial, a.produccion, '
            +'a.inv_final,a.uso_ideal_receta, a.uso_ideal_produccion,a.id_periodo,a.consumos,'
            +'a.costo, b.nombre as grupo, b.id_grupomayor, c.nombre as grupomayor, '
            +'ROUND(((a.inv_inicial+a.produccion)-a.inv_final)-(a.uso_ideal_receta+a.uso_ideal_produccion+a.consumos),2) AS dif_inv '
            +'from rptprodper a, grupo_articulos b, grupomayor c, articulo d '
            +'where a.id_articulo = d.id_articulo and d.id_grupo = b.id_grupo '
            +'and b.id_grupomayor = c.id_grupomayor and a.id_periodo = '+id_periodo
            +' order by grupomayor,grupo,a.nombre_articulo';
      PQuery(Q1,s,'o','');
      while Not(Q1.Eof) do begin
          UsoIdealTotal:=Q1.FieldByName('uso_ideal_receta').AsFloat + Q1.FieldByName('uso_ideal_produccion').AsFloat;
          UsoRealUI:=(Q1.FieldByName('inv_inicial').AsFloat + Q1.FieldByName('produccion').AsFloat)-Q1.FieldByName('inv_final').AsFloat;
          DiferenciaInventario:=Q1.FieldByName('dif_inv').AsFloat;
          if UsoIdealTotal > UsoRealUI then begin
            if DiferenciaInventario < 0 then
              DiferenciaInventario:=DiferenciaInventario*-1;
          end
          else begin
            if DiferenciaInventario > 0 then
                DiferenciaInventario:=DiferenciaInventario*-1;
          end;
          s:='update rptprodper set diferencia_inventario='+FloatToStr(DiferenciaInventario)
                +' where id_articulo='+Q1.FieldByName('id_articulo').AsString
                +' and id_periodo='+id_periodo;
          PQuery(Q2,s,'e','');

          Q1.Next;
      end;
      s:='select a.id_articulo, a.nombre_articulo, a.abrev, a.inv_inicial, a.produccion, '
          +'a.inv_final,a.uso_ideal_receta, a.uso_ideal_produccion,a.id_periodo,a.consumos,'
          +'a.costo, b.nombre as grupo, b.id_grupomayor, c.nombre as grupomayor, a.diferencia_inventario '
          +'from rptprodper a, grupo_articulos b, grupomayor c, articulo d '
          +'where a.id_articulo = d.id_articulo and d.id_grupo = b.id_grupo '
          +'and b.id_grupomayor = c.id_grupomayor and a.id_periodo = '+id_periodo
          +FiltroDiferenciaELAB
          +' order by grupomayor,grupo,a.nombre_articulo';
      FrmRptCierreEstablo.q_rpt_produccion.sql.clear;
      FrmRptCierreEstablo.q_rpt_produccion.sql.add(s);
      FrmRptCierreEstablo.q_rpt_produccion.active:=true;
      FrmRptCierreEstablo.finicio_prod.Caption:=sg1.Cells[1,sg1.Row];
      FrmRptCierreEstablo.ftermino_prod.Caption:=sg1.Cells[2,sg1.Row];

      FormatSettings.DateSeparator:='-';
      FormatSettings.DateSeparator:='/';
      FormatSettings.ShortDateFormat:='dd/mm/yyyy';
      FrmRptCierreEstablo.qrproduccion.preview;
  end;
  FrmRptCierreEstablo.Destroy;
end;

procedure TfrmPeriodosAnterioresEstablo.Button2Click(Sender: TObject);
begin
  close;
end;

procedure TfrmPeriodosAnterioresEstablo.Button3Click(Sender: TObject);
Var
    Hoja,Hoja2:_WorkSheet;
    color:OleVariant;
    NombreLocal,DireccionLocal,TelefonoLocal:string;
    Fila:integer;
    UsoReal,UsoIdeal,DiferenciaInventario:real;
    CostoInvInicial,CostoCompras,CostoConsumos:real;
    CostoInvFinal,CostoUso,CostoBajaRendimiento:real;
    ConsumoDirecto,Ventas,CostoProduccion:real;
    SumaCosto,SumaInvInicial,SumaCompras,SumaConsumo:real;
    SumaInvFinal,SumaUso:real;
    DestinoFile,s:string;
    Periodo:integer;
    UsoIdealTotal,UsoRealUI,CostoRealProduccion:real;
    GeneroArchivo:Boolean;

    SumaCostoST,SumaInvInicialST,SumaComprasST:REAL;
    SumaConsumoST,SumaInvFinalST,SumaUsoST:REAL;
    CostoDifInventario,CostoUsoIdealTotal:real;
    CostoUsoIdeal,Merma,BajaRendimiento:real;

    NombreGrupo:string;
    FiltroDiferenciaCP,FiltroDiferenciaELAB:string;
begin
  if Rdb_menor_cero.Checked then begin
     {
        Filtros Originales - modificados por Roberto Hasbun 31/01/2018
     FiltroDiferenciaCP:=' and ROUND(t.sventas - (t.sinicial + t.scompras - t.sfinal - t.consumo_directo),2) < 0 ';
     FiltroDiferenciaELAB:=' and ROUND(((a.inv_inicial + a.produccion) - a.inv_final) - (a.uso_ideal_receta + a.uso_ideal_produccion),2) < 0';
     }
     FiltroDiferenciaCP:=' and ROUND(((t.sventas+t.consumo_directo+t.rebaje_produccion)-(t.sinicial+t.scompras-t.sfinal)-t.merma),2) < 0 ';
     FiltroDiferenciaELAB:=' and ROUND(((a.inv_inicial + a.produccion) - a.inv_final) - (a.uso_ideal_receta + a.uso_ideal_produccion+a.consumos),2) < 0 ';
  end;

  if Rdb_mayor_cero.Checked then begin
     FiltroDiferenciaCP:=' and ROUND(((t.sventas+t.consumo_directo+t.rebaje_produccion)-(t.sinicial+t.scompras-t.sfinal)-t.merma),2) > 0 ';
     FiltroDiferenciaELAB:=' and ROUND(((a.inv_inicial + a.produccion) - a.inv_final) - (a.uso_ideal_receta + a.uso_ideal_produccion+a.consumos),2) > 0 ';
  end;

  if Rdb_igual_cero.Checked then begin
     FiltroDiferenciaCP:=' and ROUND(((t.sventas+t.consumo_directo+t.rebaje_produccion)-(t.sinicial+t.scompras-t.sfinal)-t.merma),2) = 0 ';
     FiltroDiferenciaELAB:=' and ROUND(((a.inv_inicial + a.produccion) - a.inv_final) - (a.uso_ideal_receta + a.uso_ideal_produccion+a.consumos),2) = 0 ';
  end;

  {
    Aqui generar el reporte de cierre de periodo en excel
    23/11/2015
  }

  Periodo:=StrToInt(SG1.Rows[SG1.Row].Strings[0]);

  s:='select nombre, direccion,telefono from conf_sistema';
  PQuery(Q1,s,'o','seleccionando datos del local');
  NombreLocal:=Q1.fieldbyname('nombre').asstring;
  DireccionLocal:=Q1.fieldbyname('direccion').asstring;
  TelefonoLocal:=Q1.fieldbyname('telefono').asstring;

  //Lo primero que hacemos antes de salir es guardarlo
  FormatSettings.ShortDateFormat:='yyyymmdd';
  SaveDialog1.FileName:='Cierre_de_Periodo_'+DatetoStr(Date)+'.xls';
  if SaveDialog1.Execute then begin
      DestinoFile:=SaveDialog1.FileName;
      GeneroArchivo:=True;
  end
  else
     GeneroArchivo:=False;

  if GeneroArchivo then begin
        // Abrimos excel
        Excel2.Connect;

        // Creamos un nuevo libro con tres hojas (predeterminado)
        Excel2.Workbooks.Add( NULL, 0 );

        {
          Con esto oculto el archivo que se esta generando
          01/04/2020
          by A.N.
        }
        Excel2.Visible[0]:=False;

        Excel2.Sheets.Add(NULL,Excel2.Sheets[Excel2.Sheets.Count] as _WorkSheet,NULL, NULL, 0);

        // Apuntamos a la primera hoja y le cambiamos el nombre
        Hoja := Excel2.Worksheets.Item[1] as _WorkSheet;
        Hoja.Name := 'Art. Normales';

        Hoja2 := Excel2.Worksheets.Item[2] as _WorkSheet;
        Hoja2.Name := 'Art. Elaborados';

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
        Hoja.Range['D6','D6'].WrapText := True;

        Hoja.Cells.Item[6, 5] := 'Costo Unitario';
        Hoja.Range['E6','E6'].Font.Bold := True;
        Hoja.Range['E6','E6'].Font.Color := clBlack;
        Hoja.Range['E6','E6'].Borders.Color := clBlack;
        Hoja.Range['E6','E6'].Interior.Color := clMoneyGreen;
        Hoja.Range['E6','E6'].HorizontalAlignment := xlCenter;
        Hoja.Range['E6','E6'].WrapText := True;

        Hoja.Cells.Item[6, 6] := 'Inv Inicial';
        Hoja.Range['F6','F6'].Font.Bold := True;
        Hoja.Range['F6','F6'].Font.Color := clBlack;
        Hoja.Range['F6','F6'].Borders.Color := clBlack;
        Hoja.Range['F6','F6'].Interior.Color := clMoneyGreen;
        Hoja.Range['F6','F6'].HorizontalAlignment := xlCenter;
        Hoja.Range['F6','F6'].WrapText := True;

        Hoja.Cells.Item[6, 7] := 'Compras (Unid Inv)';
        Hoja.Range['G6','G6'].Font.Bold := True;
        Hoja.Range['G6','G6'].Font.Color := clBlack;
        Hoja.Range['G6','G6'].Borders.Color := clBlack;
        Hoja.Range['G6','G6'].Interior.Color := clMoneyGreen;
        Hoja.Range['G6','G6'].HorizontalAlignment := xlCenter;
        Hoja.Range['G6','G6'].WrapText := True;

        Hoja.Cells.Item[6, 8] := 'Consumos Directos';
        Hoja.Range['H6','H6'].Font.Bold := True;
        Hoja.Range['H6','H6'].Font.Color := clBlack;
        Hoja.Range['H6','H6'].Borders.Color := clBlack;
        Hoja.Range['H6','H6'].Interior.Color := clMoneyGreen;
        Hoja.Range['H6','H6'].HorizontalAlignment := xlCenter;
        Hoja.Range['H6','H6'].WrapText := True;

        Hoja.Cells.Item[6, 9] := 'Rebajes Producción';
        Hoja.Range['I6','I6'].Font.Bold := True;
        Hoja.Range['I6','I6'].Font.Color := clBlack;
        Hoja.Range['I6','I6'].Borders.Color := clBlack;
        Hoja.Range['I6','I6'].Interior.Color := clMoneyGreen;
        Hoja.Range['I6','I6'].HorizontalAlignment := xlCenter;
        Hoja.Range['I6','I6'].WrapText := True;

        Hoja.Cells.Item[6, 10] := 'Rebajes Recetas';
        Hoja.Range['J6','J6'].Font.Bold := True;
        Hoja.Range['J6','J6'].Font.Color := clBlack;
        Hoja.Range['J6','J6'].Borders.Color := clBlack;
        Hoja.Range['J6','J6'].Interior.Color := clMoneyGreen;
        Hoja.Range['J6','J6'].HorizontalAlignment := xlCenter;
        Hoja.Range['J6','J6'].WrapText := True;

        Hoja.Cells.Item[6, 11] := 'Inv Final';
        Hoja.Range['K6','K6'].Font.Bold := True;
        Hoja.Range['K6','K6'].Font.Color := clBlack;
        Hoja.Range['K6','K6'].Borders.Color := clBlack;
        Hoja.Range['K6','K6'].Interior.Color := clMoneyGreen;
        Hoja.Range['K6','K6'].HorizontalAlignment := xlCenter;
        Hoja.Range['K6','K6'].WrapText := True;

        Hoja.Cells.Item[6, 12] := 'Uso Ideal (Unid Inv)';
        Hoja.Range['L6','L6'].Font.Bold := True;
        Hoja.Range['L6','L6'].Font.Color := clBlack;
        Hoja.Range['L6','L6'].Borders.Color := clBlack;
        Hoja.Range['L6','L6'].Interior.Color := clMoneyGreen;
        Hoja.Range['L6','L6'].HorizontalAlignment := xlCenter;
        Hoja.Range['L6','L6'].WrapText := True;

        Hoja.Cells.Item[6, 13] := 'Uso Real (Unid Inv)';
        Hoja.Range['M6','M6'].Font.Bold := True;
        Hoja.Range['M6','M6'].Font.Color := clBlack;
        Hoja.Range['M6','M6'].Borders.Color := clBlack;
        Hoja.Range['M6','M6'].Interior.Color := clMoneyGreen;
        Hoja.Range['M6','M6'].HorizontalAlignment := xlCenter;
        Hoja.Range['M6','M6'].WrapText := True;

        Hoja.Cells.Item[6, 14] := 'Mermas';
        Hoja.Range['N6','N6'].Font.Bold := True;
        Hoja.Range['N6','N6'].Font.Color := clBlack;
        Hoja.Range['N6','N6'].Borders.Color := clBlack;
        Hoja.Range['N6','N6'].Interior.Color := clMoneyGreen;
        Hoja.Range['N6','N6'].HorizontalAlignment := xlCenter;
        Hoja.Range['N6','N6'].WrapText := True;

        Hoja.Cells.Item[6, 15] := 'Bajas de Rendimiento';
        Hoja.Range['O6','O6'].Font.Bold := True;
        Hoja.Range['O6','O6'].Font.Color := clBlack;
        Hoja.Range['O6','O6'].Borders.Color := clBlack;
        Hoja.Range['O6','O6'].Interior.Color := clMoneyGreen;
        Hoja.Range['O6','O6'].HorizontalAlignment := xlCenter;
        Hoja.Range['O6','O6'].WrapText := True;

        Hoja.Cells.Item[6, 16] := 'Costo Inv Inicial';
        Hoja.Range['P6','P6'].Font.Bold := True;
        Hoja.Range['P6','P6'].Font.Color := clBlack;
        Hoja.Range['P6','P6'].Borders.Color := clBlack;
        Hoja.Range['P6','P6'].Interior.Color := clMoneyGreen;
        Hoja.Range['P6','P6'].HorizontalAlignment := xlCenter;
        Hoja.Range['P6','P6'].WrapText := True;

        Hoja.Cells.Item[6, 17] := 'Costo Compras';
        Hoja.Range['Q6','Q6'].Font.Bold := True;
        Hoja.Range['Q6','Q6'].Font.Color := clBlack;
        Hoja.Range['Q6','Q6'].Borders.Color := clBlack;
        Hoja.Range['Q6','Q6'].Interior.Color := clMoneyGreen;
        Hoja.Range['Q6','Q6'].HorizontalAlignment := xlCenter;
        Hoja.Range['Q6','Q6'].WrapText := True;

        Hoja.Cells.Item[6, 18] := 'Costo Consumo Directo';
        Hoja.Range['R6','R6'].Font.Bold := True;
        Hoja.Range['R6','R6'].Font.Color := clBlack;
        Hoja.Range['R6','R6'].Borders.Color := clBlack;
        Hoja.Range['R6','R6'].Interior.Color := clMoneyGreen;
        Hoja.Range['R6','R6'].HorizontalAlignment := xlCenter;
        Hoja.Range['R6','R6'].WrapText := True;

        Hoja.Cells.Item[6, 19] := 'Costo Producción';
        Hoja.Range['S6','S6'].Font.Bold := True;
        Hoja.Range['S6','S6'].Font.Color := clBlack;
        Hoja.Range['S6','S6'].Borders.Color := clBlack;
        Hoja.Range['S6','S6'].Interior.Color := clMoneyGreen;
        Hoja.Range['S6','S6'].HorizontalAlignment := xlCenter;
        Hoja.Range['S6','S6'].WrapText := True;

        Hoja.Cells.Item[6, 20] := 'Costo Inventario Final';
        Hoja.Range['T6','T6'].Font.Bold := True;
        Hoja.Range['T6','T6'].Font.Color := clBlack;
        Hoja.Range['T6','T6'].Borders.Color := clBlack;
        Hoja.Range['T6','T6'].Interior.Color := clMoneyGreen;
        Hoja.Range['T6','T6'].HorizontalAlignment := xlCenter;
        Hoja.Range['T6','T6'].WrapText := True;

        Hoja.Cells.Item[6, 21] := 'Costo Uso Real';
        Hoja.Range['U6','U6'].Font.Bold := True;
        Hoja.Range['U6','U6'].Font.Color := clBlack;
        Hoja.Range['U6','U6'].Borders.Color := clBlack;
        Hoja.Range['U6','U6'].Interior.Color := clMoneyGreen;
        Hoja.Range['U6','U6'].HorizontalAlignment := xlCenter;
        Hoja.Range['U6','U6'].WrapText := True;

        Hoja.Cells.Item[6, 22] := 'Costo Uso Ideal TOTAL';
        Hoja.Range['V6','V6'].Font.Bold := True;
        Hoja.Range['V6','V6'].Font.Color := clBlack;
        Hoja.Range['V6','V6'].Borders.Color := clBlack;
        Hoja.Range['V6','V6'].Interior.Color := clMoneyGreen;
        Hoja.Range['V6','V6'].HorizontalAlignment := xlCenter;
        Hoja.Range['V6','V6'].WrapText := True;

        Hoja.Cells.Item[6, 23] := 'Costo Uso Ideal Receta';
        Hoja.Range['W6','W6'].Font.Bold := True;
        Hoja.Range['W6','W6'].Font.Color := clBlack;
        Hoja.Range['W6','W6'].Borders.Color := clBlack;
        Hoja.Range['W6','W6'].Interior.Color := clMoneyGreen;
        Hoja.Range['W6','W6'].HorizontalAlignment := xlCenter;
        Hoja.Range['W6','W6'].WrapText := True;

        Hoja.Cells.Item[6, 24] := 'Costo Uso Ideal Consumo';
        Hoja.Range['X6','X6'].Font.Bold := True;
        Hoja.Range['X6','X6'].Font.Color := clBlack;
        Hoja.Range['X6','X6'].Borders.Color := clBlack;
        Hoja.Range['X6','X6'].Interior.Color := clMoneyGreen;
        Hoja.Range['X6','X6'].HorizontalAlignment := xlCenter;
        Hoja.Range['X6','X6'].WrapText := True;

        Hoja.Cells.Item[6, 25] := 'Diferencia Inventario';
        Hoja.Range['Y6','Y6'].Font.Bold := True;
        Hoja.Range['Y6','Y6'].Font.Color := clBlack;
        Hoja.Range['Y6','Y6'].Borders.Color := clBlack;
        Hoja.Range['Y6','Y6'].Interior.Color := clMoneyGreen;
        Hoja.Range['Y6','Y6'].HorizontalAlignment := xlCenter;
        Hoja.Range['Y6','Y6'].WrapText := True;

        Hoja.Cells.Item[6, 26] := 'Costo Diferencia Inventario';
        Hoja.Range['Z6','Z6'].Font.Bold := True;
        Hoja.Range['Z6','Z6'].Font.Color := clBlack;
        Hoja.Range['Z6','Z6'].Borders.Color := clBlack;
        Hoja.Range['Z6','Z6'].Interior.Color := clMoneyGreen;
        Hoja.Range['Z6','Z6'].HorizontalAlignment := xlCenter;
        Hoja.Range['Z6','Z6'].WrapText := True;

        Hoja.Cells.Item[6, 27] := 'Costo Bajas de Rendimiento';
        Hoja.Range['AA6','AA6'].Font.Bold := True;
        Hoja.Range['AA6','AA6'].Font.Color := clBlack;
        Hoja.Range['AA6','AA6'].Borders.Color := clBlack;
        Hoja.Range['AA6','AA6'].Interior.Color := clMoneyGreen;
        Hoja.Range['AA6','AA6'].HorizontalAlignment := xlCenter;
        Hoja.Range['AA6','AA6'].WrapText := True;

        Hoja.Cells.Item[6, 28] := 'Costo Real Producción';
        Hoja.Range['AB6','AB6'].Font.Bold := True;
        Hoja.Range['AB6','AB6'].Font.Color := clBlack;
        Hoja.Range['AB6','AB6'].Borders.Color := clBlack;
        Hoja.Range['AB6','AB6'].Interior.Color := clMoneyGreen;
        Hoja.Range['AB6','AB6'].HorizontalAlignment := xlCenter;
        Hoja.Range['AB6','AB6'].WrapText := True;

        Hoja.Cells.Item[6, 29] := 'Perdida Real por Diferencia';
        Hoja.Range['AC6','AC6'].Font.Bold := True;
        Hoja.Range['AC6','AC6'].Font.Color := clBlack;
        Hoja.Range['AC6','AC6'].Borders.Color := clBlack;
        Hoja.Range['AC6','AC6'].Interior.Color := clMoneyGreen;
        Hoja.Range['AC6','AC6'].HorizontalAlignment := xlCenter;
        Hoja.Range['AC6','AC6'].WrapText := True;

        Hoja.Cells.Item[6, 30] := 'Perdida Real por Diferencia (+)';
        Hoja.Range['AD6','AD6'].Font.Bold := True;
        Hoja.Range['AD6','AD6'].Font.Color := clBlack;
        Hoja.Range['AD6','AD6'].Borders.Color := clBlack;
        Hoja.Range['AD6','AD6'].Interior.Color := clMoneyGreen;
        Hoja.Range['AD6','AD6'].HorizontalAlignment := xlCenter;
        Hoja.Range['AD6','AD6'].WrapText := True;

        Hoja.Cells.Item[6, 31] := 'Perdida Real por Diferencia (-)';
        Hoja.Range['AE6','AE6'].Font.Bold := True;
        Hoja.Range['AE6','AE6'].Font.Color := clBlack;
        Hoja.Range['AE6','AE6'].Borders.Color := clBlack;
        Hoja.Range['AE6','AE6'].Interior.Color := clMoneyGreen;
        Hoja.Range['AE6','AE6'].HorizontalAlignment := xlCenter;
        Hoja.Range['AE6','AE6'].WrapText := True;


        //Determinamos los anchos de columnas
        Hoja.Range['A1','A1'].ColumnWidth:= 10;  {1}
        Hoja.Range['B1','B1'].ColumnWidth:= 40;  {2}
        Hoja.Range['C1','C1'].ColumnWidth:= 30;  {3}
        Hoja.Range['D1','D1'].ColumnWidth:= 7;   {4}
        Hoja.Range['E1','E1'].ColumnWidth:= 8;
        Hoja.Range['F1','F1'].ColumnWidth:= 9;
        Hoja.Range['G1','G1'].ColumnWidth:= 10;
        Hoja.Range['H1','H1'].ColumnWidth:= 10;
        Hoja.Range['I1','I1'].ColumnWidth:= 11;
        Hoja.Range['J1','J1'].ColumnWidth:= 8;
        Hoja.Range['K1','K1'].ColumnWidth:= 8;
        Hoja.Range['L1','L1'].ColumnWidth:= 10;
        Hoja.Range['M1','M1'].ColumnWidth:= 10;
        Hoja.Range['N1','N1'].ColumnWidth:= 8;
        Hoja.Range['O1','O1'].ColumnWidth:= 12;
        Hoja.Range['P1','P1'].ColumnWidth:= 15;
        Hoja.Range['Q1','Q1'].ColumnWidth:= 14;
        Hoja.Range['R1','R1'].ColumnWidth:= 14;
        Hoja.Range['S1','S1'].ColumnWidth:= 11;
        Hoja.Range['T1','T1'].ColumnWidth:= 15;
        Hoja.Range['U1','U1'].ColumnWidth:= 10;
        Hoja.Range['V1','V1'].ColumnWidth:= 14;
        Hoja.Range['W1','W1'].ColumnWidth:= 14;
        Hoja.Range['X1','X1'].ColumnWidth:= 14;
        Hoja.Range['Y1','Y1'].ColumnWidth:= 12;
        Hoja.Range['Z1','Z1'].ColumnWidth:= 15;
        Hoja.Range['AA1','AA1'].ColumnWidth:= 14;
        Hoja.Range['AB1','AB1'].ColumnWidth:= 14;
        Hoja.Range['AC1','AC1'].ColumnWidth:= 15;
        Hoja.Range['AD1','AD1'].ColumnWidth:= 15;
        Hoja.Range['AE1','AE1'].ColumnWidth:= 15;

        s:='Select d.id_articulo, d.nombre, sventas as sventas, t.sinicial,t.sfinal,'
              +'t.consumo_directo as consumo_directo,transferOut,u.abrev,t.rebaje_produccion,'
              +'t.costo_uso_produccion,c.invxcompra,c.recetaxinv,scompras,d.precio,'
              +'ga.nombre as grupo,ga.id_grupoMayor,gm.nombre as grupoMayor, d.impuesto2,'
              +'d.costoini_anterior,t.costo,t.costoini,t.merma,t.baja_rendimiento '
              +'from RptStockPer t, articulo d, conversion_unid c, unidad u, grupo_articulos ga, grupomayor gm '
              +'where t.id_periodo='+InttoStr(periodo)+' and d.id_articulo=t.id_articulo and u.id_unidad=c.id_unid_inventario '
              +'and c.id_articulo=d.id_articulo and ga.id_grupo=d.id_grupo and gm.id_grupomayor=ga.id_grupoMayor '
              +FiltroDiferenciaCP
              +' and d.id_receta IS NULL'
              +' order by grupoMayor,grupo,nombre';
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
        UsoIdeal:=0;
        UsoReal:=0;
        Merma:=0;
        NombreGrupo:=Q1.FieldByName('grupo').AsString;
        while Not(Q1.Eof) do begin
           if NombreGrupo <> Q1.FieldByName('grupo').AsString then
             NombreGrupo:=Q1.FieldByName('grupo').AsString;

           UsoReal:=(Q1.FieldByName('sinicial').AsFloat
                    +Q1.FieldByName('scompras').AsFloat)
                    -Q1.FieldByName('sfinal').AsFloat;
           Merma:=Q1.FieldByName('merma').AsFloat;
           if Q1.FieldByName('consumo_directo').AsString = '' then
              ConsumoDirecto:=0
           else
              ConsumoDirecto:=Q1.FieldByName('consumo_directo').AsFloat;

           if Q1.FieldByName('sventas').AsString = '' then
              Ventas:=0
           else
              Ventas:=Q1.FieldByName('sventas').AsFloat;

           if Q1.FieldByName('baja_rendimiento').AsString = '' then
              BajaRendimiento:=0
           else
              BajaRendimiento:=Q1.FieldByName('baja_rendimiento').AsFloat;

           UsoIdeal:=Ventas+ConsumoDirecto+Q1.FieldByName('rebaje_produccion').AsFloat;
           DiferenciaInventario:=UsoIdeal-UsoReal-Merma;

           CostoCompras:=Q1.FieldByName('costo').AsFloat * Q1.FieldByName('scompras').AsFloat;
           CostoConsumos:=Q1.FieldByName('costo').AsFloat * Q1.FieldByName('consumo_directo').AsFloat;
           CostoInvFinal:=Q1.FieldByName('costo').AsFloat * Q1.FieldByName('sfinal').AsFloat;
           CostoUso:=Q1.FieldByName('costo').AsFloat * UsoReal;
           CostoProduccion:=Q1.FieldByName('costo_uso_produccion').AsFloat;
           CostoInvInicial:=Q1.FieldByName('costo').AsFloat * Q1.FieldByName('sinicial').AsFloat;
           CostoBajaRendimiento:=Q1.FieldByName('costo').AsFloat * BajaRendimiento;
           CostoRealProduccion:=CostoProduccion + CostoBajaRendimiento;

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

           CostoDifInventario:=DiferenciaInventario*Q1.FieldByName('costo').AsFloat;
           CostoUsoIdealTotal:=Q1.FieldByName('costo').AsFloat*UsoIdeal;
           CostoUsoIdeal:=Q1.FieldByName('costo').AsFloat*Ventas;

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

           Hoja.Cells.Item[fila, 5] := Format('%12.2f', [Q1.FieldByName('costo').AsFloat]);
           Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 6] := Q1.FieldByName('sinicial').AsString;
           Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 7] := Q1.FieldByName('scompras').AsString;
           Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 8] := Format('%12.2f', [ConsumoDirecto]);
           Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 9] := Q1.FieldByName('rebaje_produccion').AsString;
           Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 10] := Ventas;
           Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 11] := Q1.FieldByName('sfinal').AsString;
           Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 12] := Format('%12.2f', [UsoIdeal]);
           Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 13] := FloatToStr(UsoReal);
           Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 14] := Format('%12.2f',[Merma]);
           Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 15] := Format('%12.2f', [BajaRendimiento]);
           Hoja.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 16] := Format('%12.2f', [CostoInvInicial]);
           Hoja.Range['P'+inttostr(fila),'P'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 17] := Format('%12.2f', [CostoCompras]);
           Hoja.Range['Q'+inttostr(fila),'Q'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 18] := Format('%12.2f', [CostoConsumos]);
           Hoja.Range['R'+inttostr(fila),'R'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 19] := Format('%12.2f', [CostoProduccion]);
           Hoja.Range['S'+inttostr(fila),'S'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 20] := Format('%12.2f', [CostoInvFinal]);
           Hoja.Range['T'+inttostr(fila),'T'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 21] := Format('%12.2f', [CostoUso]);
           Hoja.Range['U'+inttostr(fila),'U'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 22] := Format('%12.2f', [CostoUsoIdealTotal]);
           Hoja.Range['V'+inttostr(fila),'V'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 23] := Format('%12.2f', [CostoUsoIdeal]);
           Hoja.Range['W'+inttostr(fila),'W'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 24] := Format('%12.2f', [CostoConsumos]);
           Hoja.Range['X'+inttostr(fila),'X'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 25] := Format('%12.2f', [DiferenciaInventario]);
           Hoja.Range['Y'+inttostr(fila),'Y'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 26] := Format('%12.2f',[CostoDifInventario]);
           Hoja.Range['Z'+inttostr(fila),'Z'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 27] := Format('%12.2f',[CostoBajaRendimiento]);
           Hoja.Range['AA'+inttostr(fila),'AA'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 28] := Format('%12.2f',[CostoRealProduccion]);
           Hoja.Range['AB'+inttostr(fila),'AB'+inttostr(fila)].Interior.Color := color;

           Hoja.Cells.Item[fila, 29] := Format('%12.2f',[CostoDifInventario]);
           Hoja.Range['AC'+inttostr(fila),'AC'+inttostr(fila)].Interior.Color := color;

           if CostoDifInventario > 0 then begin
              Hoja.Cells.Item[fila, 30] := Format('%12.2f', [CostoDifInventario]);
              Hoja.Range['AD'+inttostr(fila),'AD'+inttostr(fila)].Interior.Color := color;

              Hoja.Cells.Item[fila, 31] := '0';
              Hoja.Range['AE'+inttostr(fila),'AE'+inttostr(fila)].Interior.Color := color;
           end
           else begin
              Hoja.Cells.Item[fila, 30] := '0';
              Hoja.Range['AD'+inttostr(fila),'AD'+inttostr(fila)].Interior.Color := color;

              Hoja.Cells.Item[fila, 31] := Format('%12.2f', [CostoDifInventario]);
              Hoja.Range['AE'+inttostr(fila),'AE'+inttostr(fila)].Interior.Color := color;
           end;

           Q1.Next;
           Fila:=Fila+1;
        end;

        {HOJA 2}
        //Generar el encabezado del archivo excel y determino propiedades gráficas
        Hoja2.Cells.Item[1, 1] := NombreLocal;
        Hoja2.Range['A1','B1'].MergeCells := True;
        Hoja2.Range['A1','B1'].Font.Bold := True;
        Hoja2.Range['A1','B1'].Font.Color := clBlack;
        Hoja2.Range['A1','B1'].Borders.Color := clBlack;
        Hoja2.Range['A1','B1'].Interior.Color := clMoneyGreen;//clLime;

        Hoja2.Cells.Item[2, 1] := 'Dirección: '+DireccionLocal;
        Hoja2.Range['A2','B2'].MergeCells := True;
        Hoja2.Range['A2','B2'].Font.Bold := True;
        Hoja2.Range['A2','B2'].Font.Color := clBlack;
        Hoja2.Range['A2','B2'].Borders.Color := clBlack;
        Hoja2.Range['A2','B2'].Interior.Color := clMoneyGreen;

        Hoja2.Cells.Item[3, 1] := 'Telefono: '+TelefonoLocal;
        Hoja2.Range['A3','B3'].MergeCells := True;
        Hoja2.Range['A3','B3'].Font.Bold := True;
        Hoja2.Range['A3','B3'].Font.Color := clBlack;
        Hoja2.Range['A3','B3'].Borders.Color := clBlack;
        Hoja2.Range['A3','B3'].Interior.Color := clMoneyGreen;

        Hoja2.Cells.Item[4, 1] := 'Fecha: '+DatetoStr(Date);
        Hoja2.Range['A4','B4'].MergeCells := True;
        Hoja2.Range['A4','B4'].Font.Bold := True;
        Hoja2.Range['A4','B4'].Font.Color := clBlack;
        Hoja2.Range['A4','B4'].Borders.Color := clBlack;
        Hoja2.Range['A4','B4'].Interior.Color := clMoneyGreen;

        //ENCABEZADOS DE LOS DATOS
        Hoja2.Cells.Item[6, 1] := 'Código';
        Hoja2.Range['A6','A6'].Font.Bold := True;
        Hoja2.Range['A6','A6'].Font.Color := clBlack;
        Hoja2.Range['A6','A6'].Borders.Color := clBlack;
        Hoja2.Range['A6','A6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['A6','A6'].HorizontalAlignment := xlCenter;

        Hoja2.Cells.Item[6, 2] := 'Nombre Articulo';
        Hoja2.Range['B6','B6'].Font.Bold := True;
        Hoja2.Range['B6','B6'].Font.Color := clBlack;
        Hoja2.Range['B6','B6'].Borders.Color := clBlack;
        Hoja2.Range['B6','B6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['B6','B6'].HorizontalAlignment := xlCenter;

        Hoja2.Cells.Item[6, 3] := 'Nombre Grupo';
        Hoja2.Range['C6','C6'].Font.Bold := True;
        Hoja2.Range['C6','C6'].Font.Color := clBlack;
        Hoja2.Range['C6','C6'].Borders.Color := clBlack;
        Hoja2.Range['C6','C6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['C6','C6'].HorizontalAlignment := xlCenter;

        Hoja2.Cells.Item[6, 4] := 'Unidad Inv';
        Hoja2.Range['D6','D6'].Font.Bold := True;
        Hoja2.Range['D6','D6'].Font.Color := clBlack;
        Hoja2.Range['D6','D6'].Borders.Color := clBlack;
        Hoja2.Range['D6','D6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['D6','D6'].HorizontalAlignment := xlCenter;
        Hoja2.Range['D6','D6'].WrapText := True;

        Hoja2.Cells.Item[6, 5] := 'Inv Inicial';
        Hoja2.Range['E6','E6'].Font.Bold := True;
        Hoja2.Range['E6','E6'].Font.Color := clBlack;
        Hoja2.Range['E6','E6'].Borders.Color := clBlack;
        Hoja2.Range['E6','E6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['E6','E6'].HorizontalAlignment := xlCenter;

        Hoja2.Cells.Item[6, 6] := 'Consumos (U.I.)';
        Hoja2.Range['F6','F6'].Font.Bold := True;
        Hoja2.Range['F6','F6'].Font.Color := clBlack;
        Hoja2.Range['F6','F6'].Borders.Color := clBlack;
        Hoja2.Range['F6','F6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['F6','F6'].HorizontalAlignment := xlCenter;
        Hoja2.Range['F6','F6'].WrapText := True;

        Hoja2.Cells.Item[6, 7] := 'Producción (U.I.)';
        Hoja2.Range['G6','G6'].Font.Bold := True;
        Hoja2.Range['G6','G6'].Font.Color := clBlack;
        Hoja2.Range['G6','G6'].Borders.Color := clBlack;
        Hoja2.Range['G6','G6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['G6','G6'].HorizontalAlignment := xlCenter;
        Hoja2.Range['G6','G6'].WrapText := True;

        Hoja2.Cells.Item[6, 8] := 'Inv Final';
        Hoja2.Range['H6','H6'].Font.Bold := True;
        Hoja2.Range['H6','H6'].Font.Color := clBlack;
        Hoja2.Range['H6','H6'].Borders.Color := clBlack;
        Hoja2.Range['H6','H6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['H6','H6'].HorizontalAlignment := xlCenter;

        Hoja2.Cells.Item[6, 9] := 'Uso Ideal Recetas';
        Hoja2.Range['I6','I6'].Font.Bold := True;
        Hoja2.Range['I6','I6'].Font.Color := clBlack;
        Hoja2.Range['I6','I6'].Borders.Color := clBlack;
        Hoja2.Range['I6','I6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['I6','I6'].HorizontalAlignment := xlCenter;
        Hoja2.Range['I6','I6'].WrapText := True;

        Hoja2.Cells.Item[6, 10] := 'Uso Ideal Producción';
        Hoja2.Range['J6','J6'].Font.Bold := True;
        Hoja2.Range['J6','J6'].Font.Color := clBlack;
        Hoja2.Range['J6','J6'].Borders.Color := clBlack;
        Hoja2.Range['J6','J6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['J6','J6'].HorizontalAlignment := xlCenter;
        Hoja2.Range['J6','J6'].WrapText := True;

        Hoja2.Cells.Item[6, 11] := 'Uso Ideal Total';
        Hoja2.Range['K6','K6'].Font.Bold := True;
        Hoja2.Range['K6','K6'].Font.Color := clBlack;
        Hoja2.Range['K6','K6'].Borders.Color := clBlack;
        Hoja2.Range['K6','K6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['K6','K6'].HorizontalAlignment := xlCenter;
        Hoja2.Range['K6','K6'].WrapText := True;

        Hoja2.Cells.Item[6, 12] := 'Uso Real (U.I.)';
        Hoja2.Range['L6','L6'].Font.Bold := True;
        Hoja2.Range['L6','L6'].Font.Color := clBlack;
        Hoja2.Range['L6','L6'].Borders.Color := clBlack;
        Hoja2.Range['L6','L6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['L6','L6'].HorizontalAlignment := xlCenter;
        Hoja2.Range['L6','L6'].WrapText := True;

        Hoja2.Cells.Item[6, 13] := 'Diferencia Inventario';
        Hoja2.Range['M6','M6'].Font.Bold := True;
        Hoja2.Range['M6','M6'].Font.Color := clBlack;
        Hoja2.Range['M6','M6'].Borders.Color := clBlack;
        Hoja2.Range['M6','M6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['M6','M6'].HorizontalAlignment := xlCenter;
        Hoja2.Range['M6','M6'].WrapText := True;

        Hoja2.Cells.Item[6, 14] := 'Costo Unitario';
        Hoja2.Range['N6','N6'].Font.Bold := True;
        Hoja2.Range['N6','N6'].Font.Color := clBlack;
        Hoja2.Range['N6','N6'].Borders.Color := clBlack;
        Hoja2.Range['N6','N6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['N6','N6'].HorizontalAlignment := xlCenter;
        Hoja2.Range['N6','N6'].WrapText := True;

        Hoja2.Cells.Item[6, 15] := 'Costo Inv Inicial';
        Hoja2.Range['O6','O6'].Font.Bold := True;
        Hoja2.Range['O6','O6'].Font.Color := clBlack;
        Hoja2.Range['O6','O6'].Borders.Color := clBlack;
        Hoja2.Range['O6','O6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['O6','O6'].HorizontalAlignment := xlCenter;
        Hoja2.Range['O6','O6'].WrapText := True;

        Hoja2.Cells.Item[6, 16] := 'Costo Inv Final';
        Hoja2.Range['P6','P6'].Font.Bold := True;
        Hoja2.Range['P6','P6'].Font.Color := clBlack;
        Hoja2.Range['P6','P6'].Borders.Color := clBlack;
        Hoja2.Range['P6','P6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['P6','P6'].HorizontalAlignment := xlCenter;
        Hoja2.Range['P6','P6'].WrapText := True;

        Hoja2.Cells.Item[6, 17] := 'Costo Diferencia Inventario';
        Hoja2.Range['Q6','Q6'].Font.Bold := True;
        Hoja2.Range['Q6','Q6'].Font.Color := clBlack;
        Hoja2.Range['Q6','Q6'].Borders.Color := clBlack;
        Hoja2.Range['Q6','Q6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['Q6','Q6'].HorizontalAlignment := xlCenter;
        Hoja2.Range['Q6','Q6'].WrapText := True;

        Hoja2.Cells.Item[6, 18] := 'Costo Diferencia Positiva (+)';
        Hoja2.Range['R6','R6'].Font.Bold := True;
        Hoja2.Range['R6','R6'].Font.Color := clBlack;
        Hoja2.Range['R6','R6'].Borders.Color := clBlack;
        Hoja2.Range['R6','R6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['R6','R6'].HorizontalAlignment := xlCenter;
        Hoja2.Range['R6','R6'].WrapText := True;

        Hoja2.Cells.Item[6, 19] := 'Costo Diferencia Negativa (-)';
        Hoja2.Range['S6','S6'].Font.Bold := True;
        Hoja2.Range['S6','S6'].Font.Color := clBlack;
        Hoja2.Range['S6','S6'].Borders.Color := clBlack;
        Hoja2.Range['S6','S6'].Interior.Color := clMoneyGreen;
        Hoja2.Range['S6','S6'].HorizontalAlignment := xlCenter;
        Hoja2.Range['S6','S6'].WrapText := True;

        //Determinamos los anchos de columnas
        Hoja2.Range['A1','A1'].ColumnWidth:= 10;
        Hoja2.Range['B1','B1'].ColumnWidth:= 40;
        Hoja2.Range['C1','C1'].ColumnWidth:= 30;
        Hoja2.Range['D1','D1'].ColumnWidth:= 7;
        Hoja2.Range['E1','E1'].ColumnWidth:= 9;
        Hoja2.Range['F1','F1'].ColumnWidth:= 10;
        Hoja2.Range['G1','G1'].ColumnWidth:= 11;
        Hoja2.Range['H1','H1'].ColumnWidth:= 8;
        Hoja2.Range['I1','I1'].ColumnWidth:= 9;
        Hoja2.Range['J1','J1'].ColumnWidth:= 11;
        Hoja2.Range['K1','K1'].ColumnWidth:= 9;
        Hoja2.Range['L1','L1'].ColumnWidth:= 8;
        Hoja2.Range['M1','M1'].ColumnWidth:= 10;
        Hoja2.Range['N1','N1'].ColumnWidth:= 9;
        Hoja2.Range['O1','O1'].ColumnWidth:= 10;
        Hoja2.Range['P1','P1'].ColumnWidth:= 10;
        Hoja2.Range['Q1','Q1'].ColumnWidth:= 15;
        Hoja2.Range['R1','R1'].ColumnWidth:= 15;
        Hoja2.Range['S1','S1'].ColumnWidth:= 15;

        s:='select a.id_articulo, a.nombre_articulo, a.abrev, a.inv_inicial, a.produccion, '
            +'a.inv_final,a.uso_ideal_receta, a.uso_ideal_produccion,a.id_periodo,a.consumos,'
            +'a.costo, b.nombre as grupo, b.id_grupomayor, c.nombre as grupomayor, '
            +'ROUND(((a.inv_inicial+a.produccion)-a.inv_final)-(a.uso_ideal_receta+a.uso_ideal_produccion+a.consumos),2) AS dif_inv '
            +'from rptprodper a, grupo_articulos b, grupomayor c, articulo d '
            +'where a.id_articulo = d.id_articulo and d.id_grupo = b.id_grupo '
            +'and b.id_grupomayor = c.id_grupomayor and a.id_periodo = '+InttoStr(periodo)
            +FiltroDiferenciaELAB
            +' order by grupomayor,grupo,a.nombre_articulo';
        PQuery(Q1,s,'o','');
        Fila:=7;
        SumaInvInicial:=0;
        SumaInvFinal:=0;

        SumaInvInicialST:=0;
        SumaInvFinalST:=0;
        NombreGrupo:=Q1.FieldByName('grupo').AsString;
        while Not(Q1.Eof) do begin
            if NombreGrupo <> Q1.FieldByName('grupo').AsString then
                NombreGrupo:=Q1.FieldByName('grupo').AsString;

            UsoIdealTotal:=Q1.FieldByName('uso_ideal_receta').AsFloat + Q1.FieldByName('uso_ideal_produccion').AsFloat;
            UsoRealUI:=(Q1.FieldByName('inv_inicial').AsFloat + Q1.FieldByName('produccion').AsFloat)-Q1.FieldByName('inv_final').AsFloat;
            {DiferenciaInventario:=((Q1.FieldByName('inv_inicial').AsFloat
                                    + Q1.FieldByName('produccion').AsFloat)
                                    - Q1.FieldByName('inv_final').AsFloat)
                                    - (Q1.FieldByName('uso_ideal_receta').AsFloat
                                    + Q1.FieldByName('uso_ideal_produccion').AsFloat);}
            DiferenciaInventario:=((Q1.FieldByName('inv_inicial').AsFloat
                                    + Q1.FieldByName('produccion').AsFloat)
                                    - Q1.FieldByName('inv_final').AsFloat)
                                    - (Q1.FieldByName('uso_ideal_receta').AsFloat
                                    + Q1.FieldByName('uso_ideal_produccion').AsFloat
                                    + Q1.FieldByName('consumos').AsFloat);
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

            Hoja2.Cells.Item[fila, 1] := Q1.FieldByName('id_articulo').AsString;
            Hoja2.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

            Hoja2.Cells.Item[fila, 2] := Q1.FieldByName('nombre_articulo').AsString;
            Hoja2.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

            Hoja2.Cells.Item[fila, 3] := Q1.FieldByName('grupo').AsString;
            Hoja2.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

            Hoja2.Cells.Item[fila, 4] := Q1.FieldByName('abrev').AsString;
            Hoja2.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

            Hoja2.Cells.Item[fila, 5] := Q1.FieldByName('inv_inicial').AsString;
            Hoja2.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

            Hoja2.Cells.Item[fila, 6] := Q1.FieldByName('consumos').AsString;
            Hoja2.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

            Hoja2.Cells.Item[fila, 7] := Q1.FieldByName('produccion').AsString;
            Hoja2.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

            Hoja2.Cells.Item[fila, 8] := Q1.FieldByName('inv_final').AsString;
            Hoja2.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

            Hoja2.Cells.Item[fila, 9] := Q1.FieldByName('uso_ideal_receta').AsString;
            Hoja2.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

            Hoja2.Cells.Item[fila, 10] := Q1.FieldByName('uso_ideal_produccion').AsString;
            Hoja2.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

            Hoja2.Cells.Item[fila, 11] := FloatToStr(UsoIdealTotal);
            Hoja2.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

            Hoja2.Cells.Item[fila, 12] := FloatToStr(UsoRealUI);
            Hoja2.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

            if UsoIdealTotal > UsoRealUI then begin
              if DiferenciaInventario < 0 then
                DiferenciaInventario:=DiferenciaInventario*-1;

              Hoja2.Cells.Item[fila, 13] := FloatToStr(DiferenciaInventario);
              Hoja2.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;
            end
            else begin
              if DiferenciaInventario > 0 then
                DiferenciaInventario:=DiferenciaInventario*-1;

              Hoja2.Cells.Item[fila, 13] := FloatToStr(DiferenciaInventario);
              Hoja2.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;
            end;
            CostoDifInventario:=Q1.FieldByName('costo').AsFloat * DiferenciaInventario;

            Hoja2.Cells.Item[fila, 14] := Format('%12.2f', [Q1.FieldByName('costo').AsFloat]);
            Hoja2.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;

            Hoja2.Cells.Item[fila, 15] := Format('%12.2f', [CostoInvInicial]);
            Hoja2.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color := color;

            Hoja2.Cells.Item[fila, 16] := Format('%12.2f', [CostoInvFinal]);
            Hoja2.Range['P'+inttostr(fila),'P'+inttostr(fila)].Interior.Color := color;

            Hoja2.Cells.Item[fila, 17] := Format('%12.2f', [CostoDifInventario]);
            Hoja2.Range['Q'+inttostr(fila),'Q'+inttostr(fila)].Interior.Color := color;

            if CostoDifInventario > 0 then begin
              Hoja2.Cells.Item[fila, 18] := Format('%12.2f', [CostoDifInventario]);
              Hoja2.Range['R'+inttostr(fila),'R'+inttostr(fila)].Interior.Color := color;

              Hoja2.Cells.Item[fila, 19] := '0';
              Hoja2.Range['S'+inttostr(fila),'S'+inttostr(fila)].Interior.Color := color;
            end
            else begin
              Hoja2.Cells.Item[fila, 18] := '0';
              Hoja2.Range['R'+inttostr(fila),'R'+inttostr(fila)].Interior.Color := color;

              Hoja2.Cells.Item[fila, 19] := Format('%12.2f', [CostoDifInventario]);
              Hoja2.Range['S'+inttostr(fila),'S'+inttostr(fila)].Interior.Color := color;
            end;

            Q1.Next;
            Fila:=Fila+1;
        end;

        Excel2.ActiveWorkbook.SaveAs( DestinoFile,
                                      EmptyParam, EmptyParam, EmptyParam,
                                      EmptyParam, EmptyParam, xlNoChange,
                                      EmptyParam, EmptyParam, EmptyParam,
                                      EmptyParam, EmptyParam, 0);

        Excel2.Quit;
        Excel2.Disconnect;
  end;
end;

procedure TfrmPeriodosAnterioresEstablo.Button4Click(Sender: TObject);
var
  s, id_periodo, diferencia,mensaje:string;
  i, code:integer;
  FiltroDiferenciaELAB:string;
  UsoIdealTotal,UsoRealUI,DiferenciaInventario:real;
begin
  Application.CreateForm(TFrmRptCierreEstablo, FrmRptCierreEstablo);
  FrmRptCierreEstablo.query1.active:=false;
  id_periodo:=sg1.cells[0,sg1.Row];
  val(id_periodo, i, code);

  FiltroDiferenciaELAB:='';
  if Rdb_menor_cero.Checked then
    FiltroDiferenciaELAB:=' and ROUND(((a.inv_inicial + a.produccion) - a.inv_final) - (a.uso_ideal_receta + a.uso_ideal_produccion+a.consumos),2) < 0 ';

  if Rdb_mayor_cero.Checked then
    FiltroDiferenciaELAB:=' and ROUND(((a.inv_inicial + a.produccion) - a.inv_final) - (a.uso_ideal_receta + a.uso_ideal_produccion+a.consumos),2) > 0 ';

  if Rdb_igual_cero.Checked then
    FiltroDiferenciaELAB:=' and ROUND(((a.inv_inicial + a.produccion) - a.inv_final) - (a.uso_ideal_receta + a.uso_ideal_produccion+a.consumos),2) = 0 ';

  s:='select valor from parametro where codigo = 45';
  PQuery(ModuloBD.qvacia,s,'o','consultando si usa rpt de produccion');
  if Modulobd.qvacia.FieldByName('valor').asstring = '1' then begin
      s:='select a.id_articulo, a.nombre_articulo, a.abrev, a.inv_inicial, a.produccion, '
            +'a.inv_final,a.uso_ideal_receta, a.uso_ideal_produccion,a.id_periodo,a.consumos,'
            +'a.costo, b.nombre as grupo, b.id_grupomayor, c.nombre as grupomayor, '
            +'ROUND(((a.inv_inicial+a.produccion)-a.inv_final)-(a.uso_ideal_receta+a.uso_ideal_produccion+a.consumos),2) AS dif_inv '
            +'from rptprodper a, grupo_articulos b, grupomayor c, articulo d '
            +'where a.id_articulo = d.id_articulo and d.id_grupo = b.id_grupo '
            +'and b.id_grupomayor = c.id_grupomayor and a.id_periodo = '+id_periodo
            +' order by grupomayor,grupo,a.nombre_articulo';
      PQuery(Q1,s,'o','');
      while Not(Q1.Eof) do begin
          UsoIdealTotal:=Q1.FieldByName('uso_ideal_receta').AsFloat + Q1.FieldByName('uso_ideal_produccion').AsFloat;
          UsoRealUI:=(Q1.FieldByName('inv_inicial').AsFloat + Q1.FieldByName('produccion').AsFloat)-Q1.FieldByName('inv_final').AsFloat;
          DiferenciaInventario:=Q1.FieldByName('dif_inv').AsFloat;
          if UsoIdealTotal > UsoRealUI then begin
            if DiferenciaInventario < 0 then
              DiferenciaInventario:=DiferenciaInventario*-1;
          end
          else begin
            if DiferenciaInventario > 0 then
                DiferenciaInventario:=DiferenciaInventario*-1;
          end;
          s:='update rptprodper set diferencia_inventario='+FloatToStr(DiferenciaInventario)
                +' where id_articulo='+Q1.FieldByName('id_articulo').AsString
                +' and id_periodo='+id_periodo;
          PQuery(Q2,s,'e','');

          Q1.Next;
      end;
      s:='select a.id_articulo, a.nombre_articulo, a.abrev, a.inv_inicial, a.produccion, '
          +'a.inv_final,a.uso_ideal_receta, a.uso_ideal_produccion,a.id_periodo,a.consumos,'
          +'a.costo, b.nombre as grupo, b.id_grupomayor, c.nombre as grupomayor, a.diferencia_inventario '
          +'from rptprodper a, grupo_articulos b, grupomayor c, articulo d '
          +'where a.id_articulo = d.id_articulo and d.id_grupo = b.id_grupo '
          +'and b.id_grupomayor = c.id_grupomayor and a.id_periodo = '+id_periodo
          +FiltroDiferenciaELAB
          +' order by grupomayor,grupo,a.nombre_articulo';
      FrmRptCierreEstablo.q_rpt_produccion.sql.clear;
      FrmRptCierreEstablo.q_rpt_produccion.sql.add(s);
      FrmRptCierreEstablo.q_rpt_produccion.active:=true;
      FrmRptCierreEstablo.finicio_prod.Caption:=sg1.Cells[1,sg1.Row];
      FrmRptCierreEstablo.ftermino_prod.Caption:=sg1.Cells[2,sg1.Row];

      FormatSettings.DateSeparator:='-';
      FormatSettings.DateSeparator:='/';
      FormatSettings.ShortDateFormat:='dd/mm/yyyy';
      FrmRptCierreEstablo.qrproduccion.preview;
  end;
end;


procedure TfrmPeriodosAnterioresEstablo.Button5Click(Sender: TObject);
var
  s,Periodo:string;
  Min,Max:string;
  FechaIni,FechaFin:string;
  IdMerma,IdTransferencias:string;
begin
    Periodo:=SG1.Rows[SG1.Row].Strings[0];
    s:='select MIN(id_produccion) as minimo, MAX(id_produccion) as maximo from produccion_hist '
        +'where id_periodo='+Periodo;
    PQuery(ModuloBD.qVacia,s,'o','');
    Min:=ModuloBD.qVacia.FieldByName('minimo').AsString;
    Max:=ModuloBD.qVacia.FieldByName('maximo').AsString;
    s:='select id_articulo, sum(cantidad) as total_rebaje_produccion '
        +'from detalle_produccionhist where movimiento=-1 '
        +'and id_produccion>='+Min
        +' and id_produccion<='+Max
        +' GROUP BY id_articulo';
    PQuery(ModuloBD.qVacia,s,'o','');
    while Not(ModuloBD.qVacia.Eof) do begin
       s:='update rptstockper set rebaje_produccion='
            +Format('%12.2f',[ModuloBD.qVacia.FieldByName('total_rebaje_produccion').AsFloat])
            +' where id_articulo='+ModuloBD.qVacia.FieldByName('id_articulo').AsString
            +' and id_periodo = '+periodo;
       PQuery(ModuloBD.qVacia3,s,'e','');

       ModuloBD.qVacia.Next
    end;

    s:='update rptstockper set costo_uso_produccion=costo*rebaje_produccion where id_periodo='+Periodo;
    PQuery(ModuloBD.qVacia3,s,'e','');

    FormatSettings.DateSeparator:='-';
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';
    s:='select finicio, ftermino from periodo where id_periodo='+Periodo;
    PQuery(ModuloBD.qVacia,s,'o','');
    FechaIni:=ModuloBD.qVacia.FieldByName('finicio').AsString;
    FechaFin:=ModuloBD.qVacia.FieldByName('ftermino').AsString;

    {AJUSTES TABLA DE MERMAS}
    s:='select id_merma from merma where tipo="MERMA X PRODUCCION"';
    PQuery(ModuloBD.qVacia,s,'o','');
    if ModuloBD.qVacia.FieldByName('id_merma').AsString='' then
       IdMerma:='0'
    else
       IdMerma:=ModuloBD.qVacia.FieldByName('id_merma').AsString;

    s:='delete from merma_x_periodo where id_periodo='+Periodo;
    PQuery(ModuloBD.qVacia,s,'e','');

    s:='update rptstockper set merma=0, baja_rendimiento=0 where id_periodo='+Periodo;
    PQuery(ModuloBD.qVacia,s,'e','');

    s:='select id_transferencia from transferenciahist where id_merma<>0 '
          +' and id_merma<>'+IdMerma
          +' and fecha>="'+FechaIni+'" and fecha<="'+FechaFin+'"';
    PQuery(ModuloBD.qVacia,s,'o','');
    IdTransferencias:='(0,';
    while Not(ModuloBD.qVacia.Eof) do begin
      IdTransferencias:=IdTransferencias+ModuloBD.qVacia.FieldByName('id_transferencia').AsString+',';
      ModuloBD.qVacia.Next
    end;
    IdTransferencias:=copy(IdTransferencias,1,length(IdTransferencias)-1)+') ';

    s:='SELECT id_articulo, sum(cantidad) as total FROM det_transferhist '
        +'where id_transferencia in '+IdTransferencias
        +' GROUP BY id_articulo';
    PQuery(ModuloBD.qVacia,s,'o','');
    while Not(ModuloBD.qVacia.Eof) do begin
       s:='Insert into merma_x_periodo (id_periodo,id_articulo,cantidad,tipo_merma) values ('
            +Periodo+','
            +ModuloBD.qVacia.FieldByName('id_articulo').AsString+','
            +ModuloBD.qVacia.FieldByName('total').AsString+','
            +'"NORMAL")';
       PQuery(ModuloBD.qVacia2,s,'e','');

       s:='update rptstockper set merma='+ModuloBD.qVacia.FieldByName('total').AsString
            +' where id_periodo='+Periodo
            +' and id_articulo='+ModuloBD.qVacia.FieldByName('id_articulo').AsString;
       PQuery(ModuloBD.qVacia2,s,'e','');

       ModuloBD.qVacia.Next;
    end;

    {
      Actualizar el campo BAJA_RENDIMIENTO
    }
    s:='select id_transferencia from transferenciahist where id_merma='+IdMerma
        +' and fecha>="'+FechaIni+'" and fecha<="'+FechaFin+'"';
    PQuery(ModuloBD.qVacia,s,'o','');
    IdTransferencias:='(0,';
    while Not(ModuloBD.qVacia.Eof) do begin
      IdTransferencias:=IdTransferencias+ModuloBD.qVacia.FieldByName('id_transferencia').AsString+',';
      ModuloBD.qVacia.Next
    end;
    IdTransferencias:=copy(IdTransferencias,1,length(IdTransferencias)-1)+') ';

    s:='SELECT id_articulo, sum(cantidad) as total FROM det_transferhist '
        +'where id_transferencia in '+IdTransferencias
        +' GROUP BY id_articulo';
    PQuery(ModuloBD.qVacia,s,'o','');
    while Not(ModuloBD.qVacia.Eof) do begin
       s:='Insert into merma_x_periodo (id_periodo,id_articulo,cantidad,tipo_merma) values ('
            +Periodo+','
            +ModuloBD.qVacia.FieldByName('id_articulo').AsString+','
            +ModuloBD.qVacia.FieldByName('total').AsString+','
            +'"BAJAS RENDIMIENTO")';
       PQuery(ModuloBD.qVacia2,s,'e','');

       s:='update rptstockper set baja_rendimiento='+ModuloBD.qVacia.FieldByName('total').AsString
            +' where id_periodo='+Periodo
            +' and id_articulo='+ModuloBD.qVacia.FieldByName('id_articulo').AsString;
       PQuery(ModuloBD.qVacia2,s,'e','');

       ModuloBD.qVacia.Next;
    end;

   ShowMessage('Recalculos efectuados!');
end;

end.
