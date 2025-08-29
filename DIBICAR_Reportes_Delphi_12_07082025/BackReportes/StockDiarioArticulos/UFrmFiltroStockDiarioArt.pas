unit UFrmFiltroStockDiarioArt;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls, Shared,
  Vcl.DBCtrls, Vcl.OleServer, ExcelXP, Data.DB, Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroStockDiarioArt = class(TForm)
    Panel3: TPanel;
    Fecha: TDateTimePicker;
    Panel2: TPanel;
    chk_articulo: TCheckBox;
    cbx_articulo: TDBLookupComboBox;
    Button2: TButton;
    Button1: TButton;
    Panel5: TPanel;
    chk_excel: TCheckBox;
    Panel1: TPanel;
    cbx_bodega: TDBLookupComboBox;
    chk_bodega: TCheckBox;
    Panel4: TPanel;
    cbx_grupo: TDBLookupComboBox;
    chk_grupo: TCheckBox;
    SaveDialog1: TSaveDialog;
    Q1: TADOQuery;
    Excel: TExcelApplication;
    dsArt: TDataSource;
    qArt: TADOQuery;
    dsGrpArt: TDataSource;
    qGrpArt: TADOQuery;
    dsBod: TDataSource;
    qBod: TADOQuery;
    Label5: TLabel;
    StatusBar1: TStatusBar;
    ProgressBar1: TProgressBar;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_articuloClick(Sender: TObject);
    procedure chk_grupoClick(Sender: TObject);
    procedure chk_bodegaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroStockDiarioArt: TFrmFiltroStockDiarioArt;

implementation

uses DmBD, UFrmRptStockDiarioArt, UFrmFirma;

{$R *.dfm}

procedure TFrmFiltroStockDiarioArt.Button1Click(Sender: TObject);
var
  s:string;
  FiltroFecha,FiltroArticulo:string;
  FiltroGrupo,FiltroBodega:string;
  MinIdMov,MaxIdMov:integer;

  { Variables para Exportacion }
  Hoja: _WorkSheet;
  color: OleVariant;
  NombreLocal, DireccionLocal, TelefonoLocal: string;
  Fila: Integer;
  DestinoFile, NombreFamilia, Fechas: string;
  GeneroArchivo: Boolean;
  SumaTotal, Diferencia,subTotal:real;
  s_excel:string;
  { - }
begin
  FormatSettings.DateSeparator := '-';
  FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

  FiltroFecha:='';
  FiltroArticulo:='';
  FiltroGrupo:='';
  FiltroBodega:='';

  Application.CreateForm(TFrmRptStockDiarioArt, FrmRptStockDiarioArt);

  if chk_articulo.Checked then begin
    if cbx_articulo.Text = '' then begin
      ShowMessage('No se ha seleccionado ningun artículo.');
      Exit;
    end;

    FiltroArticulo:=' and id_articulo='+IntToStr(cbx_articulo.KeyValue);
  end;

  if chk_grupo.Checked then begin
    if cbx_grupo.Text = '' then begin
      ShowMessage('No se ha seleccionado ningun grupo.');
      Exit;
    end;

    FiltroGrupo:=' and id_grupo='+IntToStr(cbx_grupo.KeyValue);
  end;

  if chk_bodega.Checked then begin
    if cbx_bodega.Text = '' then begin
      ShowMessage('No se ha seleccionado ninguna bodega.');
      Exit;
    end;

    FiltroBodega:=' and id_bodega='+IntToStr(cbx_bodega.KeyValue);
  end;

  StatusBar1.SimpleText:='PROCESANDO MOVIMIENTOS PARA EL DÍA...'+DateToStr(Fecha.DateTime);
  s:='delete from rptstock_diario_bodega';
  PQueryADO(ModuloBD.qSS1,s,'e','');

  s:='select min(id_mov) as min, max(id_mov) as max from movart where fecha='''+DateToStr(Fecha.DateTime)+'''';
  PQueryADO(ModuloBD.qSS1,s,'o','');
  MinIdMov:=ModuloBD.qSS1.FieldByName('min').AsInteger;
  MaxIdMov:=ModuloBD.qSS1.FieldByName('max').AsInteger;

  s:='select id_articulo, id_bodega, max(id_mov) as id_mov from detmovart where id_mov>='+IntToStr(MinIdMov)
        +' and id_mov<='+IntToStr(MaxIdMov)
        +FiltroArticulo
        +FiltroBodega
        +' group by id_articulo, id_bodega';
  PQueryADO(ModuloBD.qSS1,s,'o','');
  while Not(ModuloBD.qSS1.Eof) do begin
    s:='insert into rptstock_diario_bodega(id_articulo, id_bodega, id_mov, fecha) values ('
          +ModuloBD.qSS1.FieldByName('id_articulo').AsString+','
          +ModuloBD.qSS1.FieldByName('id_bodega').AsString+','
          +ModuloBD.qSS1.FieldByName('id_mov').AsString+','
          +''''+DateToStr(Fecha.DateTime)+''')';
    PQueryADO(ModuloBD.qSS2,s,'e','');

    ModuloBD.qSS1.Next;
  end;

  s:='select id, id_articulo, id_bodega, id_mov from rptstock_diario_bodega';
  PQueryADO(ModuloBD.qSS1,s,'o','');
  while Not(ModuloBD.qSS1.Eof) do begin
      s:='select d.id_articulo, a.nombre, u.ABREV, g.id_grupo, g.NOMBRE as [Nombre_Grupo], b.nombre as [NomBodega], '
           +'round(d.saldo,2) as [Stock_Bodega], round(d.enStock,2) as [Stock_Total], '
           +'round(((d.costounit/(1+(a.impuesto2/100)))*0.19)+ d.costounit,2) as costo, d.id_bodega '
           +'from detmovart d, articulo a, grupo_articulos g, conversion_unid c, unidad u, bodega b '
           +'where d.id_articulo=a.id_articulo and a.id_grupo=g.id_grupo and d.id_articulo=c.id_articulo '
           +'and c.ID_UNID_INVENTARIO=u.ID_UNIDAD and d.id_bodega=b.id_bodega '
           +'and d.id_articulo='+ModuloBD.qSS1.FieldByName('id_articulo').AsString
           +' and d.id_mov='+ModuloBD.qSS1.FieldByName('id_mov').AsString
           +' and d.id_bodega='+ModuloBD.qSS1.FieldByName('id_bodega').AsString;
      PQueryADO(ModuloBD.qSS2,s,'o','');

      s:='update rptstock_diario_bodega set id_grupo='+ModuloBD.qSS2.FieldByName('id_grupo').AsString
            +', nombre_articulo='''+ModuloBD.qSS2.FieldByName('nombre').AsString+''','
            +' nombre_grupo='''+ModuloBD.qSS2.FieldByName('Nombre_Grupo').AsString+''','
            +' nombre_bodega='''+ModuloBD.qSS2.FieldByName('NomBodega').AsString+''','
            +' nombre_unidad_inventario='''+ModuloBD.qSS2.FieldByName('abrev').AsString+''','
            +' stock_bodega='+ModuloBD.qSS2.FieldByName('stock_bodega').AsString
            +', costo='+ModuloBD.qSS2.FieldByName('costo').AsString
            +', stock_total='+ModuloBD.qSS2.FieldByName('stock_total').AsString
            +' where id='+ModuloBD.qSS1.FieldByName('id').AsString;
      PQueryADO(ModuloBD.qSS2,s,'e','');

      ModuloBD.qSS1.Next;
  end;

  s:='select id_mov, id_articulo, id_bodega, id_grupo, nombre_articulo, nombre_grupo,'
      +'nombre_bodega, nombre_unidad_inventario, fecha, stock_bodega, stock_total, costo '
      +'from rptstock_diario_bodega '
      +'where fecha='''+DateToStr(Fecha.DateTime)+''' '
      +FiltroArticulo
      +FiltroGrupo
      +FiltroBodega
      +' order by id_bodega, id_grupo, nombre_articulo';
  s_excel:=s;
  FrmRptStockDiarioArt.ADOQuery1.Close;
  FrmRptStockDiarioArt.ADOQuery1.SQL.Clear;
  FrmRptStockDiarioArt.ADOQuery1.SQL.Add(s);
  FrmRptStockDiarioArt.ADOQuery1.Open;

  if FrmRptStockDiarioArt.ADOQuery1.Eof then
      ShowMessage('No existen datos para mostrar.')
  else begin
       FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
       FrmRptStockDiarioArt.fecha.Caption:='Fecha: '+DateToStr(Date);
       if chk_excel.Checked then begin
          s := 'select nombre, direccion,telefono from conf_sistema';
          PQueryADO(ModuloBD.Q3, s, 'o', 'seleccionando datos del local');
          NombreLocal := ModuloBD.Q3.fieldbyname('nombre').asstring;
          DireccionLocal := ModuloBD.Q3.fieldbyname('direccion').asstring;
          TelefonoLocal := ModuloBD.Q3.fieldbyname('telefono').asstring;

          // Lo primero que hacemos antes de salir es guardarlo
          FormatSettings.ShortDateFormat := 'yyyymmdd';
          Fechas := DatetoStr(Fecha.DateTime);
          SaveDialog1.FileName := 'Stock_Diario_Bodega_' + Fechas + '.xlsx';
          if SaveDialog1.Execute then begin
            DestinoFile := SaveDialog1.FileName;
            GeneroArchivo := true;
          end
          else
            GeneroArchivo := False;

          if GeneroArchivo then begin
              FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
              PQueryADO(ModuloBD.Q3, s_excel, 'o', '');

              // Abrimos excel
              Excel.Connect;

              // Creamos un nuevo libro con tres hojas (predeterminado)
              Excel.Workbooks.add(NULL, 0);

              Excel.Visible[0] := False;

              // Apuntamos a la primera hoja y le cambiamos el nombre
              Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
              Hoja.Name := 'Stock por Fecha';

              // Generar el encabezado del archivo excel y determino propiedades gráficas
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

              // TITULO DEL REPORTE
              Hoja.Cells.Item[6, 1] := 'STOCK DIARIO POR FECHA / BODEGA';
              Hoja.Range['A6', 'J6'].Font.Bold := true;
              Hoja.Range['A6', 'J6'].Font.color := clBlack;
              Hoja.Range['A6', 'J6'].MergeCells := true;
              Hoja.Range['A6', 'J6'].Borders.color := clBlack;
              Hoja.Range['A6', 'J6'].Interior.color := clMoneyGreen;
              Hoja.Range['A6', 'J6'].HorizontalAlignment := xlCenter;

              // ENCABEZADOS DE LOS DATOS
              Hoja.Cells.Item[7, 1] := 'Código artículo';
              Hoja.Range['A7','A7'].Font.Bold := True;
              Hoja.Range['A7','A7'].Font.Color := clBlack;
              Hoja.Range['A7','A7'].Borders.Color := clBlack;
              Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
              Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
              Hoja.Range['A7','A7'].MergeCells := True;
              Hoja.Range['A7','A7'].WrapText := True;

              Hoja.Cells.Item[7, 2] := 'Nombre articulo';
              Hoja.Range['B7','B7'].Font.Bold := True;
              Hoja.Range['B7','B7'].Font.Color := clBlack;
              Hoja.Range['B7','B7'].Borders.Color := clBlack;
              Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
              Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
              Hoja.Range['B7','B7'].MergeCells := True;
              Hoja.Range['B7','B7'].WrapText := True;

              Hoja.Cells.Item[7, 3] := 'Unidad inventario';
              Hoja.Range['C7','C7'].Font.Bold := True;
              Hoja.Range['C7','C7'].Font.Color := clBlack;
              Hoja.Range['C7','C7'].Borders.Color := clBlack;
              Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
              Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;
              Hoja.Range['C7','C7'].MergeCells := True;
              Hoja.Range['C7','C7'].WrapText := True;

              Hoja.Cells.Item[7, 4] := 'Nombre bodega';
              Hoja.Range['D7','D7'].Font.Bold := True;
              Hoja.Range['D7','D7'].Font.Color := clBlack;
              Hoja.Range['D7','D7'].Borders.Color := clBlack;
              Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
              Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
              Hoja.Range['D7','D7'].WrapText := True;
              Hoja.Range['D7','D7'].MergeCells := True;

              Hoja.Cells.Item[7, 5] := 'Nombre grupo';
              Hoja.Range['E7', 'E7'].Font.Bold := true;
              Hoja.Range['E7', 'E7'].Font.color := clBlack;
              Hoja.Range['E7', 'E7'].Borders.color := clBlack;
              Hoja.Range['E7', 'E7'].Interior.color := clMoneyGreen;
              Hoja.Range['E7', 'E7'].HorizontalAlignment := xlCenter;
              Hoja.Range['E7', 'E7'].WrapText := true;

              Hoja.Cells.Item[7, 6] := 'Fecha consulta';
              Hoja.Range['F7', 'F7'].Font.Bold := true;
              Hoja.Range['F7', 'F7'].Font.color := clBlack;
              Hoja.Range['F7', 'F7'].Borders.color := clBlack;
              Hoja.Range['F7', 'F7'].Interior.color := clMoneyGreen;
              Hoja.Range['F7', 'F7'].HorizontalAlignment := xlCenter;
              Hoja.Range['F7', 'F7'].WrapText := true;

              Hoja.Cells.Item[7, 7] := 'Stock bodega';
              Hoja.Range['G7', 'G7'].Font.Bold := true;
              Hoja.Range['G7', 'G7'].Font.color := clBlack;
              Hoja.Range['G7', 'G7'].Borders.color := clBlack;
              Hoja.Range['G7', 'G7'].Interior.color := clMoneyGreen;
              Hoja.Range['G7', 'G7'].HorizontalAlignment := xlCenter;
              Hoja.Range['G7', 'G7'].WrapText := true;

              Hoja.Cells.Item[7, 8] := 'Stock total';
              Hoja.Range['H7', 'H7'].Font.Bold := true;
              Hoja.Range['H7', 'H7'].Font.color := clBlack;
              Hoja.Range['H7', 'H7'].Borders.color := clBlack;
              Hoja.Range['H7', 'H7'].Interior.color := clMoneyGreen;
              Hoja.Range['H7', 'H7'].HorizontalAlignment := xlCenter;
              Hoja.Range['H7', 'H7'].WrapText := true;

              Hoja.Cells.Item[7, 9] := 'Costo del día';
              Hoja.Range['I7', 'I7'].Font.Bold := true;
              Hoja.Range['I7', 'I7'].Font.color := clBlack;
              Hoja.Range['I7', 'I7'].Borders.color := clBlack;
              Hoja.Range['I7', 'I7'].Interior.color := clMoneyGreen;
              Hoja.Range['I7', 'I7'].HorizontalAlignment := xlCenter;
              Hoja.Range['I7', 'I7'].WrapText := true;

              Hoja.Cells.Item[7, 10] := 'Valorización bodega';
              Hoja.Range['J7', 'J7'].Font.Bold := true;
              Hoja.Range['J7', 'J7'].Font.color := clBlack;
              Hoja.Range['J7', 'J7'].Borders.color := clBlack;
              Hoja.Range['J7', 'J7'].Interior.color := clMoneyGreen;
              Hoja.Range['J7', 'J7'].HorizontalAlignment := xlCenter;
              Hoja.Range['J7', 'J7'].WrapText := true;

              //Determinamos los anchos de columnas
              Hoja.Range['A1','A1'].ColumnWidth:= 9;
              Hoja.Range['B1','B1'].ColumnWidth:= 40;
              Hoja.Range['C1','C1'].ColumnWidth:= 10;
              Hoja.Range['D1','D1'].ColumnWidth:= 30;
              Hoja.Range['E1','E1'].ColumnWidth:= 30;
              Hoja.Range['F1','F1'].ColumnWidth:= 12;
              Hoja.Range['G1','G1'].ColumnWidth:= 12;
              Hoja.Range['H1','H1'].ColumnWidth:= 12;
              Hoja.Range['I1','I1'].ColumnWidth:= 12;
              Hoja.Range['J1','J1'].ColumnWidth:= 12;

              StatusBar1.SimpleText:=uppercase('GENERANDO ARCHIVO EXCEL...');

              ProgressBar1.max:=ModuloBD.Q3.RecordCount;
              ProgressBar1.Position:=0;

              SumaTotal:=0;

              Fila := 8;
              while Not(ModuloBD.Q3.eof) do begin
                  if (Fila mod 2) = 0 then
                    color := clWhite
                  else
                    color := clSilver;

                  SubTotal:=ModuloBD.Q3.FieldByName('costo').AsFloat * ModuloBD.Q3.FieldByName('stock_bodega').AsFloat;
                  SumaTotal:=SumaTotal + SubTotal;

                  Hoja.Cells.Item[fila, 1] := ModuloBD.Q3.FieldByName('id_articulo').AsString;
                  Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 2] := ModuloBD.Q3.FieldByName('nombre_articulo').AsString;
                  Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 3] := ModuloBD.Q3.FieldByName('nombre_unidad_inventario').AsString;
                  Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 4] := ModuloBD.Q3.FieldByName('nombre_bodega').AsString;
                  Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 5] := ModuloBD.Q3.FieldByName('nombre_grupo').AsString;
                  Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                  Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].NumberFormat:='@';
                  Hoja.Cells.Item[fila, 6] := ModuloBD.Q3.FieldByName('fecha').AsString;
                  Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 7] := Format('%12.2f', [ModuloBD.Q3.FieldByName('stock_bodega').AsFloat]);
                  Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 8] := Format('%12.2f', [ModuloBD.Q3.FieldByName('stock_total').AsFloat]);
                  Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 9] := Format('%12.2f', [ModuloBD.Q3.FieldByName('costo').AsFloat]);
                  Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 10] := Format('%12.2f', [SubTotal]);
                  Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;


                  ModuloBD.Q3.next;

                  Fila := Fila + 1;
                  ProgressBar1.StepIt;
              end;
              Fila:=Fila+1;

              Hoja.Cells.Item[fila, 1] := 'TOTALES';
              Hoja.Cells.Item[fila, 10] := Format('%12.2f', [SumaTotal]);
              StatusBar1.SimpleText:=uppercase('ARCHIVO GENERADO!');

              Excel.ActiveWorkbook.SaveAs(DestinoFile,
                                          EmptyParam, EmptyParam,
                                          EmptyParam, EmptyParam, EmptyParam, xlNoChange,
                                          EmptyParam, EmptyParam, EmptyParam, EmptyParam, EmptyParam, 0);
              Excel.Quit;
              Excel.Disconnect;
          end;
       end;

       FrmRptStockDiarioArt.RptStockDiarioBod.Preview;

  end;



end;

procedure TFrmFiltroStockDiarioArt.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroStockDiarioArt.chk_articuloClick(Sender: TObject);
begin
  if chk_articulo.Checked then
     cbx_articulo.Enabled:=True
  else
     cbx_articulo.Enabled:=False;

end;

procedure TFrmFiltroStockDiarioArt.chk_bodegaClick(Sender: TObject);
begin
   if chk_bodega.Checked then
      cbx_bodega.Enabled:=True
   else
      cbx_bodega.Enabled:=False;
end;

procedure TFrmFiltroStockDiarioArt.chk_grupoClick(Sender: TObject);
begin
  if chk_grupo.Checked then
     cbx_grupo.Enabled:=True
  else
     cbx_grupo.Enabled:=False;
end;

procedure TFrmFiltroStockDiarioArt.FormCreate(Sender: TObject);
begin
  Fecha.DateTime:=Date;
end;

end.
