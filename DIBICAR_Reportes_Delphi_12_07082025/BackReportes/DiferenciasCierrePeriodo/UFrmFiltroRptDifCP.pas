unit UFrmFiltroRptDifCP;

interface

uses
   Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
   Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.OleServer, Shared,
   ExcelXP, Vcl.DBCtrls, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls, Data.Win.ADODB,
   QuickRpt, Excel2000;

type

  TFrmFiltroRptDifCP = class(TForm)
    Button2: TButton;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    dsGrupoMayor: TDataSource;
    qGrupoMayor: TADOQuery;
    DS_Articulo: TDataSource;
    qArticulo: TADOQuery;
    ds_GrupoArticulo: TDataSource;
    qGrupoArticulo: TADOQuery;
    dsPeriodo: TDataSource;
    qPeriodo: TADOQuery;
    ProgressBar1: TProgressBar;
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    cbx_grupomayor: TDBLookupComboBox;
    chk_grupomayor: TCheckBox;
    Panel1: TPanel;
    cbx_articulo: TDBLookupComboBox;
    chk_articulo: TCheckBox;
    Panel4: TPanel;
    cbx_grupo: TDBLookupComboBox;
    chk_grupo: TCheckBox;
    Button1: TButton;
    Panel5: TPanel;
    chk_excel: TCheckBox;
    Panel3: TPanel;
    Label5: TLabel;
    Label1: TLabel;
    cbx_periodo: TDBLookupComboBox;
    Txt_NumPeriodo: TEdit;
    Panel6: TPanel;
    chk_soloDif: TCheckBox;
    procedure cbx_periodoClick(Sender: TObject);
    procedure chk_articuloClick(Sender: TObject);
    procedure chk_grupoClick(Sender: TObject);
    procedure chk_grupomayorClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroRptDifCP: TFrmFiltroRptDifCP;

implementation

uses UFrmRptRptDifCP, DmBD, UFrmFirma;

{$R *.dfm}

procedure TFrmFiltroRptDifCP.Button1Click(Sender: TObject);
var

   s, FiltroArticulo, FiltroGrupo, FiltroGrupoMayor, FiltroDiferencia : string;

   // Variables para Exportacion
   Hoja: _WorkSheet;

   color: OleVariant;

   s_excel, NombreLocal, DireccionLocal, TelefonoLocal, DestinoFile, NombreFamilia, Fechas: string;

   Fila: Integer;

   GeneroArchivo: Boolean;

   Diferencia, CostoDif, UsoReal, RebajeVentasEventos, SumaDiferencia, SumaDifCosto : real;

begin

   FiltroArticulo := '';
   FiltroGrupo := '';
   FiltroGrupoMayor := '';
   FiltroDiferencia := '';

   Application.CreateForm(TFrmRptRptDifCP, FrmRptRptDifCP);

   if   Trim(Txt_NumPeriodo.Text) = ''
   then begin

      ShowMessage('Debe seleccionar un periodo.');
      Exit;

   end;

   FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

   s := 'select finicio, ftermino from periodo where id_periodo='+Txt_NumPeriodo.Text;
   PQueryADO(ModuloBD.qSS1, s, 'o', '');

   FrmRptRptDifCP.QRLabel52.Caption := ModuloBD.qSS1.FieldByName('finicio').AsString;
   FrmRptRptDifCP.QRLabel54.Caption := ModuloBD.qSS1.FieldByName('ftermino').AsString;
   Fechas := ModuloBD.qSS1.FieldByName('finicio').AsString+' al '+ModuloBD.qSS1.FieldByName('ftermino').AsString;

   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   if   chk_articulo.Checked
   then begin

      if   cbx_articulo.Text = ''
      then begin

         ShowMessage('Debe seleccionar un articulo.');
         Exit;

      end;

      FiltroArticulo := ' and t.id_articulo='+IntToStr(cbx_articulo.KeyValue);

   end;

   if   chk_grupo.Checked
   then begin

      if   cbx_grupo.Text = ''
      then begin

         ShowMessage('Debe seleccionar un grupo articulo.');
         Exit;

      end;

      FiltroGrupo := ' and ga.ID_GRUPO='+IntToStr(cbx_grupo.KeyValue);

   end;

   if   chk_grupomayor.Checked
   then begin

      if   cbx_grupomayor.Text = ''
      then begin

         ShowMessage('Debe seleccionar un grupo mayor.');
         Exit;

      end;

      FiltroGrupoMayor := ' and gm.ID_GRUPOMAYOR='+IntToStr(cbx_grupomayor.KeyValue);

   end;

   if   chk_soloDif.Checked
   then FiltroDiferencia := ' and ROUND(isnull(round(t.sinicial,2),0)+isnull(round(t.scompras,2),0)+isnull(round(t.produccion_stock,2),0)-'
                           +'isnull(round(t.consumo_directo,2),0)-isnull(round(t.rebaje_produccion,2),0)-'
                           +'(isnull(round(t.sventas,2),0)+isnull(round(t.rebaje_eventos,2),0))-isnull(round(t.sfinal,2),0),2) <> 0 ';

   s := 'select d.id_articulo, d.nombre, isnull(round(t.sventas,2),0) as sventas, isnull(round(t.sinicial,2),0) as sinicial,isnull(round(t.sfinal,2),0) as sfinal, '
       +'isnull(round(((t.costo_inv_inicial/(1+(d.impuesto2/100)))*0.19)+t.costo_inv_inicial,2),0)as costo_inv_inicial,isnull(round(t.consumo_directo,2),0) as consumo_directo, '
       +'isnull(round(transferOut,2),0) as transferout,isnull(round(t.cantidad_ajuste_bodega,2),0) as CantAjusteBodega,u.abrev, c.invxcompra, c.recetaxinv, '
       +'isnull(round(t.scompras,2),0) as scompras, isnull(round(d.precio,2,1),0) as precio,ga.nombre as grupo, ga.id_grupoMayor,gm.nombre as grupoMayor, '
       +'isnull(round(d.impuesto2,2),0) as impuesto2,isnull(round(d.costoini_anterior,2),0) as costoini_anterior,isnull(round(((t.costo/(1+(d.impuesto2/100)))*0.19)+t.costo,2),0) as costo, '
       +'isnull(round(t.costoini,2),0) as costoini, isnull(round(t.costo,2),0) as costosiniva, '
       +'isnull(round(((t.costoini/(1+(d.impuesto2/100)))*0.19)+t.costoini,2),0)*isnull(round(t.sinicial,2),0) as CostoInvInicial, '
       +'(isnull(round(t.costo_rebaje_ventas,2),0))+(isnull(round(t.costo_rebaje_eventos,2),0)) as CostoVentas,isnull(round(t.compras,2),0) as Compras, '
       +'isnull(round(t.rebaje_produccion,2),0) as RebajeProduccion,isnull(round(t.produccion_stock,2),0) as ProduccionSTock,isnull(round(t.costo_consumo_directo,2),0) as CostoConsumoDirecto, '
       +'(isnull(round(t.costo_diferencia_inventario,2),0)+isnull(round(((t.costo/(1+(d.impuesto2/100)))*0.19)+t.costo,2),0)*isnull(round(t.merma,2),0)) as CostoDiferenciaInventario, '
       +'isnull(round(t.merma,2),0) as mermas,isnull(round(t.rebaje_eventos,2),0) as rebaje_eventos, isnull(round(t.costo_rebaje_produccion,2),0) as CostoRebajeProduccion, '
       +'isnull(round(t.costo_produccion,2),0) as CostoProduccion, ROUND((isnull(round(t.sfinal,2),0)*isnull(round(((t.costo/(1+(d.impuesto2/100)))*0.19)+t.costo,2),0)),2) as CostoInvFinalReal, '
       +'ROUND((isnull(round(((t.costo_inv_inicial/(1+(d.impuesto2/100)))*0.19)+t.costo_inv_inicial,2),0)+isnull(round(t.compras,2),0)+ '
       +'isnull(round(t.costo_produccion,2),0))-(isnull(round(t.costo_rebaje_ventas,2),0)+isnull(round(t.costo_rebaje_eventos,2),0)+isnull(round(t.costo_diferencia_inventario,2),0)+ '
       +'isnull(round(((t.costo/(1+(d.impuesto2/100)))*0.19)+t.costo,2),0)*isnull(round(t.merma,2),0)+isnull(round(t.costo_consumo_directo,2),0)+isnull(round(t.costo_rebaje_produccion,2),0))+ '
       +'isnull(round(t.costo_ajuste_bodega,2),0),2) as CostoInvFinalTeorico, '
       +'ROUND(isnull(round(t.sinicial,2),0)+isnull(round(t.scompras,2),0)+isnull(round(t.produccion_stock,2),0)-isnull(round(t.costo_consumo_directo,2),0)-isnull(round(t.rebaje_produccion,2),0)- '
       +'(isnull(round(t.sventas,2),0)+isnull(round(t.rebaje_eventos,2),0))-isnull(round(t.sfinal,2),0),2) as DIFERENCIA '
       +'from RptStockPer t, articulo d, conversion_unid c, unidad u, grupo_articulos ga, grupomayor gm '
       +'where t.id_periodo='+Txt_NumPeriodo.Text
       +' and d.id_articulo=t.id_articulo and u.id_unidad=c.id_unid_inventario and c.id_articulo=d.id_articulo '
       +'and ga.id_grupo=d.id_grupo and gm.id_grupomayor=ga.id_grupoMayor '
       +'and (t.costo <> 0 or t.costoini <> 0) '
       +FiltroArticulo
       +FiltroGrupo
       +FiltroGrupoMayor
       +FiltroDiferencia
       +' order by grupoMayor,grupo,nombre';

   FrmRptRptDifCP.ADOQuery1.Close;
   FrmRptRptDifCP.ADOQuery1.SQL.Clear;
   FrmRptRptDifCP.ADOQuery1.SQL.Add(s);
   FrmRptRptDifCP.ADOQuery1.Open;

   s_excel := s;

   if   FrmRptRptDifCP.ADOQuery1.Eof
   then ShowMessage('No existen datos que mostrar')
   else begin

      if   chk_excel.Checked
      then begin

         s := 'select nombre, direccion,telefono from conf_sistema';
         PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');
         NombreLocal := ModuloBD.Q1.fieldbyname('nombre').asstring;
         DireccionLocal := ModuloBD.Q1.fieldbyname('direccion').asstring;
         TelefonoLocal := ModuloBD.Q1.fieldbyname('telefono').asstring;

         //Lo primero que hacemos antes de salir es guardarlo
         FormatSettings.ShortDateFormat := 'yyyymmdd';
         SaveDialog1.FileName := 'Diferencia_Cierre_Periodo_'+Txt_NumPeriodo.Text+'.xlsx';

         if   SaveDialog1.Execute
         then begin

            DestinoFile := SaveDialog1.FileName;
            GeneroArchivo := True;

         end
         else GeneroArchivo := False;

         if   GeneroArchivo
         then begin

            // Abrimos excel
            Excel.Connect;

            // Creamos un nuevo libro con tres hojas (predeterminado)
            Excel.Workbooks.Add( NULL, 0 );

            Excel.Visible[0] := False;

            // Apuntamos a la primera hoja y le cambiamos el nombre
            Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
            Hoja.Name := 'Diferencia Cierre de Periodo';

            //Generar el encabezado del archivo excel y determino propiedades gráficas
            Hoja.Cells.Item[1, 1] := NombreLocal;
            Hoja.Range['A1','C1'].MergeCells := True;
            Hoja.Range['A1','C1'].Font.Bold := True;
            Hoja.Range['A1','C1'].Font.Color := clBlack;
            Hoja.Range['A1','C1'].Borders.Color := clBlack;
            Hoja.Range['A1','C1'].Interior.Color := clMoneyGreen;//clLime;

            Hoja.Cells.Item[2, 1] := 'Dirección: '+DireccionLocal;
            Hoja.Range['A2','C2'].MergeCells := True;
            Hoja.Range['A2','C2'].Font.Bold := True;
            Hoja.Range['A2','C2'].Font.Color :=  clBlack;
            Hoja.Range['A2','C2'].Borders.Color := clBlack;
            Hoja.Range['A2','C2'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[3, 1] := 'Telefono: '+TelefonoLocal;
            Hoja.Range['A3','C3'].MergeCells := True;
            Hoja.Range['A3','C3'].Font.Bold := True;
            Hoja.Range['A3','C3'].Font.Color := clBlack;
            Hoja.Range['A3','C3'].Borders.Color := clBlack;
            Hoja.Range['A3','C3'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[4, 1] := 'Fechas: '+Fechas;
            Hoja.Range['A4','C4'].MergeCells := True;
            Hoja.Range['A4','C4'].Font.Bold := True;
            Hoja.Range['A4','C4'].Font.Color := clBlack;
            Hoja.Range['A4','C4'].Borders.Color := clBlack;
            Hoja.Range['A4','C4'].Interior.Color := clMoneyGreen;

            //TITULO DEL REPORTE
            Hoja.Cells.Item[6, 1] := 'COSTO DIFERENCIAS CIERRE DE PERIODO';
            Hoja.Range['A6','R6'].Font.Bold := True;
            Hoja.Range['A6','R6'].Font.Color := clBlack;
            Hoja.Range['A6','R6'].MergeCells := True;
            Hoja.Range['A6','R6'].Borders.Color := clBlack;
            Hoja.Range['A6','R6'].Interior.Color := clMoneyGreen;
            Hoja.Range['A6','R6'].HorizontalAlignment := xlCenter;

            //ENCABEZADOS DE LOS DATOS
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

            Hoja.Cells.Item[8, 13] := 'Ajuste bodega';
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

            Hoja.Cells.Item[8, 14] := 'Stock Final Sistema (A+B+C-D-E-G+I)';
            Hoja.Range['N7','N8'].Font.Bold := True;
            Hoja.Range['N7','N8'].Font.Color := clBlack;
            Hoja.Range['N7','N8'].Borders.Color := clBlack;
            Hoja.Range['N7','N8'].Interior.Color := clMoneyGreen;
            Hoja.Range['N7','N8'].HorizontalAlignment := xlCenter;
            Hoja.Range['N7','N8'].WrapText := True;

            Hoja.Cells.Item[8, 15] := 'Diferencia (F-J)';
            Hoja.Range['O7','O8'].Font.Bold := True;
            Hoja.Range['O7','O8'].Font.Color := clBlack;
            Hoja.Range['O7','O8'].Borders.Color := clBlack;
            Hoja.Range['O7','O8'].Interior.Color := clMoneyGreen;
            Hoja.Range['O7','O8'].HorizontalAlignment := xlCenter;
            Hoja.Range['O7','O8'].WrapText := True;
            Hoja.Range['O7','O8'].MergeCells := True;

            Hoja.Cells.Item[8, 16] := 'Diferencias en Costo (Costo Real - Costo Teorico)';
            Hoja.Range['P7','P8'].Font.Bold := True;
            Hoja.Range['P7','P8'].Font.Color := clBlack;
            Hoja.Range['P7','P8'].Borders.Color := clBlack;
            Hoja.Range['P7','P8'].Interior.Color := clMoneyGreen;
            Hoja.Range['P7','P8'].HorizontalAlignment := xlCenter;
            Hoja.Range['P7','P8'].WrapText := True;
            Hoja.Range['P7','P8'].MergeCells := True;

            Hoja.Cells.Item[8, 17] := 'Costo Unitario Final';
            Hoja.Range['Q7','Q8'].Font.Bold := True;
            Hoja.Range['Q7','Q8'].Font.Color := clBlack;
            Hoja.Range['Q7','Q8'].Borders.Color := clBlack;
            Hoja.Range['Q7','Q8'].Interior.Color := clMoneyGreen;
            Hoja.Range['Q7','Q8'].HorizontalAlignment := xlCenter;
            Hoja.Range['Q7','Q8'].WrapText := True;
            Hoja.Range['Q7','Q8'].MergeCells := True;

            Hoja.Cells.Item[8, 18] := 'Costo Diferencia';
            Hoja.Range['R7','R8'].Font.Bold := True;
            Hoja.Range['R7','R8'].Font.Color := clBlack;
            Hoja.Range['R7','R8'].Borders.Color := clBlack;
            Hoja.Range['R7','R8'].Interior.Color := clMoneyGreen;
            Hoja.Range['R7','R8'].HorizontalAlignment := xlCenter;
            Hoja.Range['R7','R8'].WrapText := True;
            Hoja.Range['R7','R8'].MergeCells := True;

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

            ModuloBD.Q1.Close;
            ModuloBD.Q1.SQL.Clear;
            ModuloBD.Q1.SQL.Add(s_excel);
            ModuloBD.Q1.Open;

            Fila := 9;
            SumaDiferencia := 0;
            SumaDifCosto := 0;

            while not(ModuloBD.Q1.Eof) do begin

               if   (fila mod 2) = 0
               then color := clWhite
               else color := clSilver;

               UsoReal := ModuloBD.Q1.FieldByName('sinicial').AsFloat
                         +ModuloBD.Q1.FieldByName('scompras').AsFloat
                         +ModuloBD.Q1.FieldByName('ProduccionSTock').AsFloat
                         -ModuloBD.Q1.FieldByName('consumo_directo').AsFloat
                         -ModuloBD.Q1.FieldByName('RebajeProduccion').AsFloat
                         -(ModuloBD.Q1.FieldByName('sventas').AsFloat+ModuloBD.Q1.FieldByName('rebaje_eventos').AsFloat)
                         -ModuloBD.Q1.FieldByName('mermas').AsFloat
                         +ModuloBD.Q1.FieldByName('CantAjusteBodega').AsFloat;

               Diferencia := ModuloBD.Q1.FieldByName('sfinal').AsFloat-UsoReal;
               RebajeVentasEventos := ModuloBD.Q1.FieldByName('sventas').AsFloat+ModuloBD.Q1.FieldByName('rebaje_eventos').AsFloat;

               CostoDif := Diferencia*ModuloBD.Q1.FieldByName('costo').AsFloat;
               SumaDiferencia := CostoDif+SumaDiferencia;

               SumaDifCosto := SumaDifCosto + (ModuloBD.Q1.FieldByName('CostoInvFinalReal').AsFloat-ModuloBD.Q1.FieldByName('CostoInvFinalTeorico').AsFloat);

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

               Hoja.Cells.Item[fila, 12] := Format('%12.2f', [ModuloBD.Q1.FieldByName('mermas').AsFloat]);
               Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 13] := Format('%12.2f', [ModuloBD.Q1.FieldByName('CantAjusteBodega').AsFloat]);
               Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 14] := Format('%12.2f', [UsoReal]);
               Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 15] := Format('%12.2f', [Diferencia]);
               Hoja.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 16] := Format('%12.2f', [ModuloBD.Q1.FieldByName('CostoInvFinalReal').AsFloat-
                                                              ModuloBD.Q1.FieldByName('CostoInvFinalTeorico').AsFloat]);
               Hoja.Range['P'+inttostr(fila),'P'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 17] := Format('%12.2f', [ModuloBD.Q1.FieldByName('costo').AsFloat]);
               Hoja.Range['Q'+inttostr(fila),'Q'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 18] := Format('%12.2f', [CostoDif]);
               Hoja.Range['R'+inttostr(fila),'R'+inttostr(fila)].Interior.Color := color;

               ModuloBD.Q1.Next;
               Fila := Fila+1;

            end;

            Hoja.Cells.Item[fila, 1] := 'TOTALES';

            Hoja.Cells.Item[fila, 16] := Format('%12.2f', [SumaDifCosto]);
            Hoja.Cells.Item[fila, 18] := Format('%12.2f', [SumaDiferencia]);

            Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                        EmptyParam, EmptyParam, EmptyParam,
                                        EmptyParam, EmptyParam, xlNoChange,
                                        EmptyParam, EmptyParam, EmptyParam,
                                        EmptyParam, 0);
            Excel.Quit;
            Excel.Disconnect;

         end;

      end;

      FrmRptRptDifCP.Cierre_A4.Preview;

   end;


end;

procedure TFrmFiltroRptDifCP.Button2Click(Sender: TObject);
begin

   Close;

end;

procedure TFrmFiltroRptDifCP.cbx_periodoClick(Sender: TObject);
begin

   Txt_NumPeriodo.Text := IntToStr(cbx_periodo.KeyValue);

end;

procedure TFrmFiltroRptDifCP.chk_articuloClick(Sender: TObject);
begin

   if   chk_articulo.Checked
   then cbx_articulo.Enabled := True
   else cbx_articulo.Enabled := False;

end;

procedure TFrmFiltroRptDifCP.chk_grupoClick(Sender: TObject);
begin

   if   chk_grupo.Checked
   then cbx_grupo.Enabled := True
   else cbx_grupo.Enabled := False;

end;

procedure TFrmFiltroRptDifCP.chk_grupomayorClick(Sender: TObject);
begin

   if   chk_grupomayor.Checked
   then cbx_grupomayor.Enabled := True
   else cbx_grupomayor.Enabled := False;

end;

end.
