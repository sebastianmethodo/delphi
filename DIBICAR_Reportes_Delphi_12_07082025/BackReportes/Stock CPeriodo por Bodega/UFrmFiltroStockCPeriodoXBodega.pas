unit UFrmFiltroStockCPeriodoXBodega;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.OleServer, ExcelXP, Shared,
  QuickRpt, Data.DB, Data.Win.ADODB, Vcl.StdCtrls, Vcl.DBCtrls, Vcl.ExtCtrls;

type
  TFrmStockCPeriodoXBodega = class(TForm)
    Panel3: TPanel;
    Label5: TLabel;
    Label1: TLabel;
    cbx_periodo: TDBLookupComboBox;
    Txt_NumPeriodo: TEdit;
    Panel5: TPanel;
    chk_excel: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    Panel4: TPanel;
    cbx_grupo: TDBLookupComboBox;
    chk_grupo: TCheckBox;
    Panel1: TPanel;
    cbx_articulo: TDBLookupComboBox;
    chk_articulo: TCheckBox;
    Panel2: TPanel;
    cbx_bodega: TDBLookupComboBox;
    chk_bodega: TCheckBox;
    qPeriodo: TADOQuery;
    dsPeriodo: TDataSource;
    qGrupoArticulo: TADOQuery;
    ds_GrupoArticulo: TDataSource;
    qArticulo: TADOQuery;
    DS_Articulo: TDataSource;
    qBdega: TADOQuery;
    dsBodega: TDataSource;
    SaveDialog1: TSaveDialog;
    Excel: TExcelApplication;
    StatusBar1: TStatusBar;
    ProgressBar1: TProgressBar;
    procedure Button2Click(Sender: TObject);
    procedure cbx_periodoClick(Sender: TObject);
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
  FrmStockCPeriodoXBodega: TFrmStockCPeriodoXBodega;

implementation

uses DmBD, UFrmFirma, UFrmRptSotckCPXBodega;

{$R *.dfm}

procedure TFrmStockCPeriodoXBodega.Button1Click(Sender: TObject);
var
  s:string;
  FiltroArticulo, FiltroGrupo, FiltroBodega:string;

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
  FiltroArticulo:='';
  FiltroGrupo:='';
  FiltroBodega:='';

  Application.CreateForm(TFrmRptSotckCPXBodega, FrmRptSotckCPXBodega);


  if Trim(Txt_NumPeriodo.Text) = '' then begin
     ShowMessage('Debe seleccionar un periodo.');
     Exit;
  end;

  if chk_articulo.Checked then begin
    if cbx_articulo.Text = '' then begin
      ShowMessage('Debe seleccionar un articulo.');
      Exit;
    end;

    FiltroArticulo:=' and r.ID_ARTICULO='+IntToStr(cbx_articulo.KeyValue);
  end;

  if chk_grupo.Checked then begin
    if cbx_grupo.Text = '' then begin
      ShowMessage('Debe seleccionar un grupo articulo.');
      Exit;
    end;

    FiltroGrupo:=' and r.ID_GRUPO='+IntToStr(cbx_grupo.KeyValue);
  end;

  if chk_bodega.Checked then begin
    if cbx_bodega.Text = '' then begin
      ShowMessage('Debe seleccionar una bodega.');
      Exit;
    end;

    FiltroBodega:=' and r.id_bodega='+IntToStr(cbx_bodega.KeyValue);
  end;

  FormatSettings.ShortDateFormat:='dd-mm-yyyy';
  s:='select top 1 fecha from rptstockper_bodega where id_periodo='+Txt_NumPeriodo.Text;
  PQueryADO(ModuloBD.qSS,s,'o','');

  FrmRptSotckCPXBodega.fecha.Caption:='Fecha de cierre: '+ModuloBD.qSS.FieldByName('fecha').AsString;

  s:='select r.id_articulo, a.nombre as [NomArticulo], u.ABREV, a.impuesto2, r.ID_GRUPO, '
        +'g.NOMBRE as [NomGrupo], r.ID_BODEGA, b.nombre as [NomBodega], r.FECHA, '
        +'sum(r.stock_sistema) as [CantidadSistema], sum(r.stock_digitado) as [CantidadDeclarada], '
        +'isnull(round(((r.costo_al_cierre/(1+(a.impuesto2/100)))*0.19)+r.costo_al_cierre,2),0) as costo '
        +'from rptstockper_bodega r, articulo a, grupo_articulos g, bodega b, conversion_unid c, unidad u '
        +'where r.id_articulo=a.id_articulo and r.ID_GRUPO=g.ID_GRUPO '
        +'and r.ID_ARTICULO=c.ID_ARTICULO and c.ID_UNID_INVENTARIO=u.ID_UNIDAD '
        +'and r.ID_BODEGA=b.ID_BODEGA and (r.costo_al_cierre <> 0) '
        +FiltroArticulo
        +FiltroGrupo
        +FiltroBodega
        +' and r.id_periodo='+Txt_NumPeriodo.Text
        +' group by r.id_articulo, r.id_bodega, r.id_grupo, a.nombre, r.fecha, r.COSTO_AL_CIERRE, a.impuesto2, b.nombre, g.nombre, u.ABREV '
        +'order by b.nombre, g.nombre, a.nombre';
  FrmRptSotckCPXBodega.ADOQuery1.Close;
  FrmRptSotckCPXBodega.ADOQuery1.SQL.Clear;
  FrmRptSotckCPXBodega.ADOQuery1.SQL.Add(s);
  FrmRptSotckCPXBodega.ADOQuery1.Open;
  s_excel:=s;

   if FrmRptSotckCPXBodega.ADOQuery1.Eof then
      ShowMessage('No existen datos para mostrar.')
   else begin

    if chk_excel.checked then begin
      s := 'select nombre, direccion,telefono from conf_sistema';
      PQueryADO(ModuloBD.Q3, s, 'o', 'seleccionando datos del local');
      NombreLocal := ModuloBD.Q3.fieldbyname('nombre').asstring;
      DireccionLocal := ModuloBD.Q3.fieldbyname('direccion').asstring;
      TelefonoLocal := ModuloBD.Q3.fieldbyname('telefono').asstring;

      // Lo primero que hacemos antes de salir es guardarlo
      FormatSettings.ShortDateFormat := 'yyyymmdd';
      Fechas := DatetoStr(Date);
      SaveDialog1.FileName := 'Stock_Cierre_Periodo_Bodega' + Fechas + '.xlsx';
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
        Hoja.Name := 'Stock Cierre Periodo por Bodega';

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
        Hoja.Cells.Item[6, 1] := 'STOCK CIERRE DE PERIODO POR BODEGA';
        Hoja.Range['A6', 'K6'].Font.Bold := true;
        Hoja.Range['A6', 'K6'].Font.color := clBlack;
        Hoja.Range['A6', 'K6'].MergeCells := true;
        Hoja.Range['A6', 'K6'].Borders.color := clBlack;
        Hoja.Range['A6', 'K6'].Interior.color := clMoneyGreen;
        Hoja.Range['A6', 'K6'].HorizontalAlignment := xlCenter;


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

        Hoja.Cells.Item[7, 6] := 'Fecha cierre periodo';
        Hoja.Range['F7', 'F7'].Font.Bold := true;
        Hoja.Range['F7', 'F7'].Font.color := clBlack;
        Hoja.Range['F7', 'F7'].Borders.color := clBlack;
        Hoja.Range['F7', 'F7'].Interior.color := clMoneyGreen;
        Hoja.Range['F7', 'F7'].HorizontalAlignment := xlCenter;
        Hoja.Range['F7', 'F7'].WrapText := true;

        Hoja.Cells.Item[7, 7] := 'Cantidad sistema';
        Hoja.Range['G7', 'G7'].Font.Bold := true;
        Hoja.Range['G7', 'G7'].Font.color := clBlack;
        Hoja.Range['G7', 'G7'].Borders.color := clBlack;
        Hoja.Range['G7', 'G7'].Interior.color := clMoneyGreen;
        Hoja.Range['G7', 'G7'].HorizontalAlignment := xlCenter;
        Hoja.Range['G7', 'G7'].WrapText := true;

        Hoja.Cells.Item[7, 8] := 'Cantidad declarada';
        Hoja.Range['H7', 'H7'].Font.Bold := true;
        Hoja.Range['H7', 'H7'].Font.color := clBlack;
        Hoja.Range['H7', 'H7'].Borders.color := clBlack;
        Hoja.Range['H7', 'H7'].Interior.color := clMoneyGreen;
        Hoja.Range['H7', 'H7'].HorizontalAlignment := xlCenter;
        Hoja.Range['H7', 'H7'].WrapText := true;

        Hoja.Cells.Item[7, 9] := 'Diferencia';
        Hoja.Range['I7', 'I7'].Font.Bold := true;
        Hoja.Range['I7', 'I7'].Font.color := clBlack;
        Hoja.Range['I7', 'I7'].Borders.color := clBlack;
        Hoja.Range['I7', 'I7'].Interior.color := clMoneyGreen;
        Hoja.Range['I7', 'I7'].HorizontalAlignment := xlCenter;
        Hoja.Range['I7', 'I7'].WrapText := true;

        Hoja.Cells.Item[7, 10] := 'Costo al cierre';
        Hoja.Range['J7', 'J7'].Font.Bold := true;
        Hoja.Range['J7', 'J7'].Font.color := clBlack;
        Hoja.Range['J7', 'J7'].Borders.color := clBlack;
        Hoja.Range['J7', 'J7'].Interior.color := clMoneyGreen;
        Hoja.Range['J7', 'J7'].HorizontalAlignment := xlCenter;
        Hoja.Range['J7', 'J7'].WrapText := true;

        Hoja.Cells.Item[7, 11] := 'Total al cierre';
        Hoja.Range['K7', 'K7'].Font.Bold := true;
        Hoja.Range['K7', 'K7'].Font.color := clBlack;
        Hoja.Range['K7', 'K7'].Borders.color := clBlack;
        Hoja.Range['K7', 'K7'].Interior.color := clMoneyGreen;
        Hoja.Range['K7', 'K7'].HorizontalAlignment := xlCenter;
        Hoja.Range['K7', 'K7'].WrapText := true;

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
        Hoja.Range['K1','K1'].ColumnWidth:= 12;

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

          SubTotal:=ModuloBD.Q3.FieldByName('costo').AsFloat * ModuloBD.Q3.FieldByName('CantidadDeclarada').AsFloat;
          SumaTotal:=SumaTotal + SubTotal;
          Diferencia:=ModuloBD.Q3.FieldByName('CantidadDeclarada').AsFloat - ModuloBD.Q3.FieldByName('CantidadSistema').AsFloat;

          Hoja.Cells.Item[fila, 1] := ModuloBD.Q3.FieldByName('id_articulo').AsString;
          Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 2] := ModuloBD.Q3.FieldByName('NomArticulo').AsString;
          Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 3] := ModuloBD.Q3.FieldByName('abrev').AsString;
          Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 4] := ModuloBD.Q3.FieldByName('NomBodega').AsString;
          Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 5] := ModuloBD.Q3.FieldByName('NomGrupo').AsString;
          Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

          Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].NumberFormat:='@';
          Hoja.Cells.Item[fila, 6] := ModuloBD.Q3.FieldByName('fecha').AsString;
          Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 7] := Format('%12.2f', [ModuloBD.Q3.FieldByName('CantidadSistema').AsFloat]);
          Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 8] := Format('%12.2f', [ModuloBD.Q3.FieldByName('CantidadDeclarada').AsFloat]);
          Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 9] := Format('%12.2f', [Diferencia]);
          Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 10] := Format('%12.2f', [ModuloBD.Q3.FieldByName('costo').AsFloat]);
          Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 11] := Format('%12.2f', [SubTotal]);
          Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

          ModuloBD.Q3.next;
          Fila := Fila + 1;
          ProgressBar1.StepIt;
        end;
        Fila:=Fila+1;

        Hoja.Cells.Item[fila, 1] := 'TOTALES';
        Hoja.Cells.Item[fila, 11] := Format('%12.2f', [SumaTotal]);
        StatusBar1.SimpleText:=uppercase('ARCHIVO GENERADO!');

        Excel.ActiveWorkbook.SaveAs(DestinoFile,
                                    EmptyParam, EmptyParam,
                                    EmptyParam, EmptyParam, EmptyParam, xlNoChange,
                                    EmptyParam, EmptyParam, EmptyParam, EmptyParam, EmptyParam, 0);
        Excel.Quit;
        Excel.Disconnect;
      end;
    end;

      FrmRptSotckCPXBodega.RptStockBodega.Preview;

   end;


end;

procedure TFrmStockCPeriodoXBodega.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmStockCPeriodoXBodega.cbx_periodoClick(Sender: TObject);
begin
  Txt_NumPeriodo.Text:=IntToStr(cbx_periodo.KeyValue);
end;

procedure TFrmStockCPeriodoXBodega.chk_articuloClick(Sender: TObject);
begin
  if chk_articulo.Checked then
     cbx_articulo.Enabled:=True
  else
     cbx_articulo.Enabled:=False;

end;

procedure TFrmStockCPeriodoXBodega.chk_bodegaClick(Sender: TObject);
begin
    if chk_bodega.Checked then
       cbx_bodega.Enabled:=True
    else
       cbx_bodega.Enabled:=False;

end;

procedure TFrmStockCPeriodoXBodega.chk_grupoClick(Sender: TObject);
begin
  if chk_grupo.Checked then
     cbx_grupo.Enabled:=True
  else
     cbx_grupo.Enabled:=False;
end;

end.
