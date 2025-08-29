unit UFrmFiltroCostoTeorico;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.DBCtrls,
  Vcl.StdCtrls, Vcl.ExtCtrls, QuickRpt, Vcl.OleServer, ExcelXP, Shared,
  Vcl.ComCtrls;


type
  TFrmFiltroCostoTeorico = class(TForm)
    Panel3: TPanel;
    Label5: TLabel;
    cbx_periodo: TDBLookupComboBox;
    qPeriodo: TADOQuery;
    dsPeriodo: TDataSource;
    Panel5: TPanel;
    chk_excel: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    qGrupoArticulo: TADOQuery;
    ds_GrupoArticulo: TDataSource;
    qArticulo: TADOQuery;
    DS_Articulo: TDataSource;
    Panel4: TPanel;
    cbx_grupo: TDBLookupComboBox;
    chk_grupo: TCheckBox;
    Panel1: TPanel;
    cbx_articulo: TDBLookupComboBox;
    chk_articulo: TCheckBox;
    qGrupoMayor: TADOQuery;
    dsGrupoMayor: TDataSource;
    Panel2: TPanel;
    cbx_grupomayor: TDBLookupComboBox;
    chk_grupomayor: TCheckBox;
    Label1: TLabel;
    Txt_NumPeriodo: TEdit;
    SaveDialog1: TSaveDialog;
    Excel: TExcelApplication;
    StatusBar1: TStatusBar;
    ProgressBar1: TProgressBar;
    procedure Button2Click(Sender: TObject);
    procedure chk_articuloClick(Sender: TObject);
    procedure chk_grupoClick(Sender: TObject);
    procedure chk_grupomayorClick(Sender: TObject);
    procedure cbx_periodoClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroCostoTeorico: TFrmFiltroCostoTeorico;

implementation

uses DmBD, UFrmFirma, UFrmRptCostoTeorico;

{$R *.dfm}

procedure TFrmFiltroCostoTeorico.Button1Click(Sender: TObject);
var
  s:String;
  FiltroArticulo,FiltroGrupo:string;
  FiltroGrupoMayor:string;

  { Variables para Exportacion }
  Hoja: _WorkSheet;
  color: OleVariant;
  NombreLocal, DireccionLocal, TelefonoLocal: string;
  Fila: Integer;
  DestinoFile, NombreFamilia, Fechas: string;
  GeneroArchivo: Boolean;
  SumaCostoInvFinal:real;
  s_excel:string;
  { - }
begin

  FiltroArticulo:='';
  FiltroGrupo:='';
  FiltroGrupoMayor:='';

  Application.CreateForm(TFrmRptCostoTeorico, FrmRptCostoTeorico);

  if Trim(Txt_NumPeriodo.Text) = '' then begin
     ShowMessage('Debe seleccionar un periodo.');
     Exit;
  end;

  FormatSettings.ShortDateFormat:='dd-mm-yyyy';
  s:='select finicio, ftermino from periodo where id_periodo='+Txt_NumPeriodo.Text;
  PQueryADO(ModuloBD.qSS1, s, 'o', '');
  FrmRptCostoTeorico.QRLabel52.Caption:=ModuloBD.qSS1.FieldByName('finicio').AsString;
  FrmRptCostoTeorico.QRLabel54.Caption:=ModuloBD.qSS1.FieldByName('ftermino').AsString;

  FormatSettings.DateSeparator:='-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  if chk_articulo.Checked then begin
    if cbx_articulo.Text = '' then begin
      ShowMessage('Debe seleccionar un articulo.');
      Exit;
    end;

    FiltroArticulo:=' and t.id_articulo='+IntToStr(cbx_articulo.KeyValue);
  end;

  if chk_grupo.Checked then begin
    if cbx_grupo.Text = '' then begin
      ShowMessage('Debe seleccionar un grupo articulo.');
      Exit;
    end;

    FiltroGrupo:=' and ga.ID_GRUPO='+IntToStr(cbx_grupo.KeyValue);
  end;

  if chk_grupomayor.Checked then begin
    if cbx_grupomayor.Text = '' then begin
       ShowMessage('Debe seleccionar un grupo mayor.');
       Exit;
    end;

    FiltroGrupoMayor:=' and gm.ID_GRUPOMAYOR='+IntToStr(cbx_grupomayor.KeyValue);
  end;

  {
     Se modifica la query para incluir los costos de mermas
     20/01/2022
     by A.N.
  }
  s:='select d.id_articulo, d.nombre, u.abrev, ga.nombre as grupo, ga.id_grupoMayor,gm.nombre as grupoMayor, isnull(round(t.sinicial,2),0) as sinicial,'
       +'isnull(round(t.sfinal,2),0) as sfinal, isnull(round(((t.costo/(1+(d.impuesto2/100)))*0.19)+t.costo,2),0) as costo, '
       +'isnull(round(((t.costo_inv_inicial/(1+(d.impuesto2/100)))*0.19)+t.costo_inv_inicial,2),0) as costo_inv_inicial, '
       +'(isnull(round(t.costo_rebaje_ventas,2),0))+(isnull(round(t.costo_rebaje_eventos,2),0)) as CostoVentas, '
       +'isnull(round(t.compras,2),0) as CostoCompras, isnull(round(t.costo_consumo_directo,2),0) as CostoConsumoDirecto, '
       +'isnull(round(t.costo_mermas,2),0) as CostoMermas, '
       +'isnull(round(t.costo_rebaje_produccion,2),0) as CostoRebajeProduccion, '
       +'isnull(round(t.costo_produccion,2),0) as CostoProduccion, '
       +'isnull(round(t.costo_ajuste_bodega,2),0) as CostoAjusteBodega, '
       +'(isnull(round(((t.costo_inv_inicial/(1+(d.impuesto2/100)))*0.19)+t.costo_inv_inicial,2),0)+isnull(round(t.compras,2),0)+ '
       +'isnull(round(t.costo_produccion,2),0))-(isnull(round(t.costo_rebaje_ventas,2),0)+isnull(round(t.costo_rebaje_eventos,2),0)+isnull(round(t.costo_diferencia_inventario,2),0)+ '
       +'isnull(round(((t.costo/(1+(d.impuesto2/100)))*0.19)+t.costo,2),0)*isnull(round(t.merma,2),0)+isnull(round(t.costo_consumo_directo,2),0)+isnull(round(t.costo_rebaje_produccion,2),0))+ '
       +'isnull(round(t.costo_ajuste_bodega,2),0) as CostoInvFinal '
       +'from RptStockPer t, articulo d, conversion_unid c, unidad u, grupo_articulos ga, grupomayor gm '
       +'where t.id_periodo='+Txt_NumPeriodo.Text
       +' and d.id_articulo=t.id_articulo and u.id_unidad=c.id_unid_inventario and c.id_articulo=d.id_articulo '
       +'and ga.id_grupo=d.id_grupo and gm.id_grupomayor=ga.id_grupoMayor '
       +'and (t.costo <> 0 or t.costoini <> 0) '
       +FiltroArticulo
       +FiltroGrupo
       +FiltroGrupoMayor
       +' order by grupoMayor,grupo,nombre ';
   s_excel:=s;
   FrmRptCostoTeorico.ADOQuery1.Close;
   FrmRptCostoTeorico.ADOQuery1.SQL.Clear;
   FrmRptCostoTeorico.ADOQuery1.SQL.Add(s);
   FrmRptCostoTeorico.ADOQuery1.Open;

   if FrmRptCostoTeorico.ADOQuery1.Eof then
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
      SaveDialog1.FileName := 'Informe_Costo_Inv_Teorico_' + Fechas + '.xlsx';
      if SaveDialog1.Execute then begin
        DestinoFile := SaveDialog1.FileName;
        GeneroArchivo := true;
      end
      else
        GeneroArchivo := False;

      if GeneroArchivo then begin
        PQueryADO(ModuloBD.Q3, s_excel, 'o', '');

        // Abrimos excel
        Excel.Connect;

        // Creamos un nuevo libro con tres hojas (predeterminado)
        Excel.Workbooks.add(NULL, 0);

        Excel.Visible[0] := False;

        // Apuntamos a la primera hoja y le cambiamos el nombre
        Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
        Hoja.Name := 'Costo Inv.Final Teorico';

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
        Hoja.Cells.Item[6, 1] := 'COSTO INVENTARIO FINAL TEORICO';
        Hoja.Range['A6', 'N6'].Font.Bold := true;
        Hoja.Range['A6', 'N6'].Font.color := clBlack;
        Hoja.Range['A6', 'N6'].MergeCells := true;
        Hoja.Range['A6', 'N6'].Borders.color := clBlack;
        Hoja.Range['A6', 'N6'].Interior.color := clMoneyGreen;
        Hoja.Range['A6', 'N6'].HorizontalAlignment := xlCenter;

        // ENCABEZADOS DE LOS DATOS
        Hoja.Cells.Item[7, 1] := 'Código';
        Hoja.Range['A7','A8'].Font.Bold := True;
        Hoja.Range['A7','A8'].Font.Color := clBlack;
        Hoja.Range['A7','A8'].Borders.Color := clBlack;
        Hoja.Range['A7','A8'].Interior.Color := clMoneyGreen;
        Hoja.Range['A7','A8'].HorizontalAlignment := xlCenter;
        Hoja.Range['A7','A8'].MergeCells := True;


        Hoja.Cells.Item[7, 2] := 'Nombre articulo';
        Hoja.Range['B7','B8'].Font.Bold := True;
        Hoja.Range['B7','B8'].Font.Color := clBlack;
        Hoja.Range['B7','B8'].Borders.Color := clBlack;
        Hoja.Range['B7','B8'].Interior.Color := clMoneyGreen;
        Hoja.Range['B7','B8'].HorizontalAlignment := xlCenter;
        Hoja.Range['B7','B8'].MergeCells := True;

        Hoja.Cells.Item[7, 3] := 'Nombre grupo';
        Hoja.Range['C7','C8'].Font.Bold := True;
        Hoja.Range['C7','C8'].Font.Color := clBlack;
        Hoja.Range['C7','C8'].Borders.Color := clBlack;
        Hoja.Range['C7','C8'].Interior.Color := clMoneyGreen;
        Hoja.Range['C7','C8'].HorizontalAlignment := xlCenter;
        Hoja.Range['C7','C8'].MergeCells := True;

        Hoja.Cells.Item[7, 4] := 'Unidad inventario';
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


        Hoja.Cells.Item[8, 5] := 'Costo unitario real';
        Hoja.Range['E7', 'E8'].Font.Bold := true;
        Hoja.Range['E7', 'E8'].Font.color := clBlack;
        Hoja.Range['E7', 'E8'].Borders.color := clBlack;
        Hoja.Range['E7', 'E8'].Interior.color := clMoneyGreen;
        Hoja.Range['E7', 'E8'].HorizontalAlignment := xlCenter;
        Hoja.Range['E7', 'E8'].WrapText := true;

        Hoja.Cells.Item[7, 6] := 'B';
        Hoja.Range['F7','F7'].Font.Bold := True;
        Hoja.Range['F7','F7'].Font.Color := clBlack;
        Hoja.Range['F7','F7'].Borders.Color := clBlack;
        Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
        Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
        Hoja.Range['F7','F7'].WrapText := True;

        Hoja.Cells.Item[8, 6] := 'Costo inventario inicial real';
        Hoja.Range['F7', 'F8'].Font.Bold := true;
        Hoja.Range['F7', 'F8'].Font.color := clBlack;
        Hoja.Range['F7', 'F8'].Borders.color := clBlack;
        Hoja.Range['F7', 'F8'].Interior.color := clMoneyGreen;
        Hoja.Range['F7', 'F8'].HorizontalAlignment := xlCenter;
        Hoja.Range['F7', 'F8'].WrapText := true;

        Hoja.Cells.Item[7, 7] := 'C';
        Hoja.Range['G7','G7'].Font.Bold := True;
        Hoja.Range['G7','G7'].Font.Color := clBlack;
        Hoja.Range['G7','G7'].Borders.Color := clBlack;
        Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
        Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
        Hoja.Range['G7','G7'].WrapText := True;

        Hoja.Cells.Item[8, 7] := 'Total compras';
        Hoja.Range['G7', 'G8'].Font.Bold := true;
        Hoja.Range['G7', 'G8'].Font.color := clBlack;
        Hoja.Range['G7', 'G8'].Borders.color := clBlack;
        Hoja.Range['G7', 'G8'].Interior.color := clMoneyGreen;
        Hoja.Range['G7', 'G8'].HorizontalAlignment := xlCenter;
        Hoja.Range['G7', 'G8'].WrapText := true;

        Hoja.Cells.Item[7, 8] := 'D';
        Hoja.Range['H7','H7'].Font.Bold := True;
        Hoja.Range['H7','H7'].Font.Color := clBlack;
        Hoja.Range['H7','H7'].Borders.Color := clBlack;
        Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
        Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
        Hoja.Range['H7','H7'].WrapText := True;

        Hoja.Cells.Item[8, 8] := 'Total producción';
        Hoja.Range['H7', 'H8'].Font.Bold := true;
        Hoja.Range['H7', 'H8'].Font.color := clBlack;
        Hoja.Range['H7', 'H8'].Borders.color := clBlack;
        Hoja.Range['H7', 'H8'].Interior.color := clMoneyGreen;
        Hoja.Range['H7', 'H8'].HorizontalAlignment := xlCenter;
        Hoja.Range['H7', 'H8'].WrapText := true;

        Hoja.Cells.Item[7, 9] := 'E';
        Hoja.Range['I7','I7'].Font.Bold := True;
        Hoja.Range['I7','I7'].Font.Color := clBlack;
        Hoja.Range['I7','I7'].Borders.Color := clBlack;
        Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
        Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
        Hoja.Range['I7','I7'].WrapText := True;

        Hoja.Cells.Item[8, 9] := 'Costo consumos directos';
        Hoja.Range['I7', 'I8'].Font.Bold := true;
        Hoja.Range['I7', 'I8'].Font.color := clBlack;
        Hoja.Range['I7', 'I8'].Borders.color := clBlack;
        Hoja.Range['I7', 'I8'].Interior.color := clMoneyGreen;
        Hoja.Range['I7', 'I8'].HorizontalAlignment := xlCenter;
        Hoja.Range['I7', 'I8'].WrapText := true;

        Hoja.Cells.Item[7, 10] := 'F';
        Hoja.Range['J7','J7'].Font.Bold := True;
        Hoja.Range['J7','J7'].Font.Color := clBlack;
        Hoja.Range['J7','J7'].Borders.Color := clBlack;
        Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
        Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
        Hoja.Range['J7','J7'].WrapText := True;

        Hoja.Cells.Item[8, 10] := 'Costo rebajes para producir AE';
        Hoja.Range['J7', 'J8'].Font.Bold := true;
        Hoja.Range['J7', 'J8'].Font.color := clBlack;
        Hoja.Range['J7', 'J8'].Borders.color := clBlack;
        Hoja.Range['J7', 'J8'].Interior.color := clMoneyGreen;
        Hoja.Range['J7', 'J8'].HorizontalAlignment := xlCenter;
        Hoja.Range['J7', 'J8'].WrapText := true;

        Hoja.Cells.Item[7, 11] := 'G';
        Hoja.Range['K7','K7'].Font.Bold := True;
        Hoja.Range['K7','K7'].Font.Color := clBlack;
        Hoja.Range['K7','K7'].Borders.Color := clBlack;
        Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
        Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
        Hoja.Range['K7','K7'].WrapText := True;

        Hoja.Cells.Item[8, 11] := 'Costo venta y eventos';
        Hoja.Range['K7', 'K8'].Font.Bold := true;
        Hoja.Range['K7', 'K8'].Font.color := clBlack;
        Hoja.Range['K7', 'K8'].Borders.color := clBlack;
        Hoja.Range['K7', 'K8'].Interior.color := clMoneyGreen;
        Hoja.Range['K7', 'K8'].HorizontalAlignment := xlCenter;
        Hoja.Range['K7', 'K8'].WrapText := true;

        Hoja.Cells.Item[7, 12] := 'H';
        Hoja.Range['L7','L7'].Font.Bold := True;
        Hoja.Range['L7','L7'].Font.Color := clBlack;
        Hoja.Range['L7','L7'].Borders.Color := clBlack;
        Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
        Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;
        Hoja.Range['L7','L7'].WrapText := True;

        Hoja.Cells.Item[8, 12] := 'Costo mermas y diferencias';
        Hoja.Range['L7', 'L8'].Font.Bold := true;
        Hoja.Range['L7', 'L8'].Font.color := clBlack;
        Hoja.Range['L7', 'L8'].Borders.color := clBlack;
        Hoja.Range['L7', 'L8'].Interior.color := clMoneyGreen;
        Hoja.Range['L7', 'L8'].HorizontalAlignment := xlCenter;
        Hoja.Range['L7', 'L8'].WrapText := true;

        Hoja.Cells.Item[7, 13] := 'I';
        Hoja.Range['M7','M7'].Font.Bold := True;
        Hoja.Range['M7','M7'].Font.Color := clBlack;
        Hoja.Range['M7','M7'].Borders.Color := clBlack;
        Hoja.Range['M7','M7'].Interior.Color := clMoneyGreen;
        Hoja.Range['M7','M7'].HorizontalAlignment := xlCenter;
        Hoja.Range['M7','M7'].WrapText := True;

        Hoja.Cells.Item[8, 13] := 'Valorización ajustes de bodega';
        Hoja.Range['M7', 'M8'].Font.Bold := true;
        Hoja.Range['M7', 'M8'].Font.color := clBlack;
        Hoja.Range['M7', 'M8'].Borders.color := clBlack;
        Hoja.Range['M7', 'M8'].Interior.color := clMoneyGreen;
        Hoja.Range['M7', 'M8'].HorizontalAlignment := xlCenter;
        Hoja.Range['M7', 'M8'].WrapText := true;

        Hoja.Cells.Item[7, 14] := 'Costo inventario final teorico (B+C+D-E-F-G-H+I)';
        Hoja.Range['N7', 'N8'].Font.Bold := true;
        Hoja.Range['N7', 'N8'].Font.color := clBlack;
        Hoja.Range['N7', 'N8'].Borders.color := clBlack;
        Hoja.Range['N7', 'N8'].Interior.color := clMoneyGreen;
        Hoja.Range['N7', 'N8'].HorizontalAlignment := xlCenter;
        Hoja.Range['N7', 'N8'].WrapText := true;
        Hoja.Range['N7', 'N8'].MergeCells := True;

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
        Hoja.Range['N1','N1'].ColumnWidth:= 14;

        StatusBar1.SimpleText:=uppercase('GENERANDO ARCHIVO EXCEL...');
        ProgressBar1.max:=ModuloBD.Q3.RecordCount;
        ProgressBar1.Position:=0;

        SumaCostoInvFinal:=0;

        Fila := 9;
        while Not(ModuloBD.Q3.eof) do begin
          if (Fila mod 2) = 0 then
            color := clWhite
          else
            color := clSilver;

          SumaCostoInvFinal:=SumaCostoInvFinal+ModuloBD.Q3.FieldByName('CostoInvFinal').AsFloat;

          Hoja.Cells.Item[fila, 1] := ModuloBD.Q3.FieldByName('id_articulo').AsString;
          Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 2] := ModuloBD.Q3.FieldByName('nombre').AsString;
          Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 3] := ModuloBD.Q3.FieldByName('grupo').AsString;
          Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 4] := ModuloBD.Q3.FieldByName('abrev').AsString;
          Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 5] := Format('%12.2f', [ModuloBD.Q3.FieldByName('costo').AsFloat]);
          Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 6] := Format('%12.2f', [ModuloBD.Q3.FieldByName('costo_inv_inicial').AsFloat]);
          Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 7] := Format('%12.2f', [ModuloBD.Q3.FieldByName('CostoCompras').AsFloat]);
          Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 8] := Format('%12.2f', [ModuloBD.Q3.FieldByName('CostoProduccion').AsFloat]);
          Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 9] := Format('%12.2f', [ModuloBD.Q3.FieldByName('CostoConsumoDirecto').AsFloat]);
          Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 10] := Format('%12.2f', [ModuloBD.Q3.FieldByName('CostoRebajeProduccion').AsFloat]);
          Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 11] := Format('%12.2f', [ModuloBD.Q3.FieldByName('CostoVentas').AsFloat]);
          Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 12] := Format('%12.2f', [ModuloBD.Q3.FieldByName('CostoMermas').AsFloat]);
          Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 13] := Format('%12.2f', [ModuloBD.Q3.FieldByName('CostoAjusteBodega').AsFloat]);
          Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 14] := Format('%12.2f', [ModuloBD.Q3.FieldByName('CostoInvFinal').AsFloat]);
          Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;


          ModuloBD.Q3.next;
          Fila := Fila + 1;
          ProgressBar1.StepIt;
        end;
        Fila:=Fila+1;

        Hoja.Cells.Item[fila, 1] := 'TOTALES';
        Hoja.Cells.Item[fila, 14] := Format('%12.2f', [SumaCostoInvFinal]);
        StatusBar1.SimpleText:=uppercase('ARCHIVO GENERADO!');

        Excel.ActiveWorkbook.SaveAs(DestinoFile,
                                    EmptyParam, EmptyParam,
                                    EmptyParam, EmptyParam, EmptyParam, xlNoChange,
                                    EmptyParam, EmptyParam, EmptyParam, EmptyParam, EmptyParam, 0);
        Excel.Quit;
        Excel.Disconnect;
      end;
    end;

      FrmRptCostoTeorico.RptCostoTeorico.Preview;

   end;



end;

procedure TFrmFiltroCostoTeorico.Button2Click(Sender: TObject);
begin
    Close;
end;


procedure TFrmFiltroCostoTeorico.cbx_periodoClick(Sender: TObject);
begin
   Txt_NumPeriodo.Text:=IntToStr(cbx_periodo.KeyValue);
end;

procedure TFrmFiltroCostoTeorico.chk_articuloClick(Sender: TObject);
begin
    if chk_articulo.Checked then
      cbx_articulo.Enabled:=True
    else
      cbx_articulo.Enabled:=False;
end;

procedure TFrmFiltroCostoTeorico.chk_grupoClick(Sender: TObject);
begin
   if chk_grupo.Checked then
     cbx_grupo.Enabled:=True
   else
      cbx_grupo.Enabled:=False;

end;

procedure TFrmFiltroCostoTeorico.chk_grupomayorClick(Sender: TObject);
begin
  if chk_grupomayor.Checked then
    cbx_grupomayor.Enabled:=True
  else
     cbx_grupomayor.Enabled:=False;
end;

end.

