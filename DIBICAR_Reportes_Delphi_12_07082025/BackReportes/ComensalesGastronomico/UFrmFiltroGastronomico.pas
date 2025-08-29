unit UFrmFiltroGastronomico;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.OleServer, ExcelXP,
  Vcl.ComCtrls, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB, Vcl.DBCtrls, Excel2000,
  dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons, cxControls, cxContainer, cxEdit,
  cxGeometry, dxFramedControl, dxPanel, dxWheelPicker, dxNumericWheelPicker,
  dxDateTimeWheelPicker, cxLabel, cxCheckBox, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxRadioGroup,
  dxCore, cxDateUtils, cxCalendar, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxProgressBar;

type
  TFrmFiltroComensales = class(TForm)
    SaveDialog1: TSaveDialog;
    ds_Grado: TDataSource;
    qGrado: TADOQuery;
    excel1: TExcelApplication;
    cxbt_salir: TcxButton;
    cxbt_procesar: TcxButton;
    dxPanel1: TdxPanel;
    chk_fecha: TcxCheckBox;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    dxPanel2: TdxPanel;
    chk_funcionario: TcxCheckBox;
    rdb_invitado: TcxRadioButton;
    rdb_funcionario: TcxRadioButton;
    rdb_todos: TcxRadioButton;
    dxPanel3: TdxPanel;
    chk_grado: TcxCheckBox;
    cbx_grado: TcxLookupComboBox;
    cxLabel4: TcxLabel;
    dxPanel4: TdxPanel;
    chk_nivel: TcxCheckBox;
    cxLabel5: TcxLabel;
    cb_nivel: TcxComboBox;
    dxPanel5: TdxPanel;
    chk_excel: TcxCheckBox;
    desde_nuevo: TdxDateTimeWheelPicker;
    hasta_nuevo: TdxDateTimeWheelPicker;
    desde: TcxDateEdit;
    hasta: TcxDateEdit;
    cxp_barra: TcxProgressBar;
    procedure Button2Click(Sender: TObject);
    procedure chk_funcionarioClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_gradoClick(Sender: TObject);
    procedure chk_nivelClick(Sender: TObject);
    procedure cxbt_salirClick(Sender: TObject);
    procedure cxbt_procesarClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroComensales: TFrmFiltroComensales;

implementation

uses UFrmRptComensales, DmBD, Shared;

{$R *.dfm}

procedure TFrmFiltroComensales.Button2Click(Sender: TObject);
begin

   Close;

end;


procedure TFrmFiltroComensales.chk_funcionarioClick(Sender: TObject);
begin

   if   chk_funcionario.Checked
   then begin

      rdb_invitado.Enabled := True;
      rdb_funcionario.Enabled := True;
      rdb_todos.Enabled := True;

      rdb_todos.Checked := True;

   end
   else begin

      rdb_invitado.Enabled := False;
      rdb_funcionario.Enabled := False;
      rdb_todos.Enabled := False;

   end;

end;

procedure TFrmFiltroComensales.chk_gradoClick(Sender: TObject);
begin

   if   chk_grado.Checked
   then cbx_grado.Enabled := True
   else cbx_grado.Enabled := False;

end;

procedure TFrmFiltroComensales.chk_nivelClick(Sender: TObject);
begin

   if   chk_nivel.Checked
   then cb_nivel.Enabled := True
   else cb_nivel.Enabled := False;

end;

procedure TFrmFiltroComensales.cxbt_procesarClick(Sender: TObject);
var

   s, FiltroFecha, FiltroFuncionario, NombreLocal, DireccionLocal, Qrl_Grado, FiltroNivel,
   Qrl_Nivel, TelefonoLocal, DestinoFile, NombreFamilia, Fechas, s_excel, s_margen,
   FiltroGrado, FiltroFechaRebaje : string;

   TotalComensales, ConsumoPromedio, TotalCosto, TotalMargen, SumaMargen, CostoCIVA,
   TotalCIVA, PorcenMargen, TotalFinalMargen, TotalNinos, TotalAdultos, TotalFMargenPesos,
   TotalFMargenPorcen, TotalConsProm, TotalVta : real;

   Hoja : _WorkSheet;

   color : OleVariant;

   Fila, NumGradosInosoft, NumGradoMeth, Cont, MaxReg : integer;

   GeneroArchivo : Boolean;

begin

   cxbt_procesar.Enabled := False;

   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
   FormatSettings.DateSeparator   := '-';

   if chk_fecha.Checked then begin

      FiltroFecha       := ' and m.fecha>='''+DateToStr(desde.Date)+''' and m.fecha<='''+DateToStr(hasta.Date)+''' ';
      FiltroFechaRebaje := ' and d.fecha>='''+DateToStr(desde.Date)+''' and d.fecha<='''+DateToStr(hasta.Date)+''' ';

   end
   else begin

      FiltroFecha       := '';
      FiltroFechaRebaje := '';

   end;

   if chk_funcionario.Checked then begin

      if   rdb_invitado.Checked
      then FiltroFuncionario := ' and (m.id_funcionario=''I'' or m.id_funcionario='''') ';

      if   rdb_funcionario.Checked
      then FiltroFuncionario := ' and m.id_funcionario<>''I'' and m.id_cliente<>0 ';

      if   rdb_todos.Checked
      then FiltroFuncionario := '';

   end;

   Qrl_Grado := 'Grado : Todos';

   if chk_grado.Checked then begin

      if cbx_grado.Text = '' then begin

         ShowMessage('Debe seleccionar el grado');

         cxbt_procesar.Enabled := True;

         Exit;

      end;

      FiltroGrado := ' AND f.NOMBRE_GRADO IN (SELECT nombre FROM categoria_grado WHERE id='+IntToStr(cbx_grado.EditValue)+')';

      Qrl_Grado := 'Grado: '+cbx_grado.Text;

   end;

   Qrl_Nivel := 'Nivel: Todos';

   if chk_nivel.Checked then begin

      if cb_nivel.Text = '' then begin

         ShowMessage('Debe seleccionar el nivel');

         cxbt_procesar.Enabled := True;

         Exit;

      end;

      if   cb_nivel.Text = '3'
      then FiltroNivel := ' and (f.NIVEL='+cb_nivel.Text+' or m.id_funcionario='''') '
      else FiltroNivel := ' and f.NIVEL='+cb_nivel.Text;

      Qrl_Nivel := 'Nivel: '+cb_nivel.Text;

   end;

   s := 'delete from rptcomensales';

   PQueryADO(ModuloBD.qSS1,s,'e','');

   s := 'select sum(m.invitados) as TotalInvitados, sum(m.numero_ninos) TotalNinos, '
       +'sum(m.consumo) as TotalConsumo, m.fecha '
       +'from mesahist m left join funcionario f ON m.ID_FUNCIONARIO=f.id_funcionario '
       +'where m.id_mesa<>0 '
       +FiltroFecha
       +FiltroFuncionario
       +FiltroGrado
       +FiltroNivel
       +' group by m.fecha order by m.fecha';
   PQueryADO(ModuloBD.qSS1,s,'o','');

   MaxReg := ModuloBD.qSS1.RecordCount;

   cxp_barra.Position            := 0;
   cxp_barra.Properties.Min      := 0;
   cxp_barra.Properties.Max      := MaxReg;
   cxp_barra.Properties.ShowText := True;

   Cont := 0;

   while not(ModuloBD.qSS1.Eof) do begin

      Cont := Cont + 1;

      TotalComensales := ModuloBD.qSS1.FieldByName('totalinvitados').AsFloat + ModuloBD.qSS1.FieldByName('totalninos').AsFloat;

      if   TotalComensales = 0
      then ConsumoPromedio := 0
      else ConsumoPromedio := ModuloBD.qSS1.FieldByName('totalconsumo').AsFloat / TotalComensales;

      s := 'insert into rptcomensales (fecha,cant_adultos,cant_ninos,total_comensales,consumo_promedio,'
          +'total_venta) values ('
          +''''+ModuloBD.qSS1.FieldByName('fecha').AsString+''','
          +ModuloBD.qSS1.FieldByName('totalinvitados').AsString+','
          +ModuloBD.qSS1.FieldByName('totalninos').AsString+','
          +FloatToStr(TotalComensales)+','
          +FloatToStr(ConsumoPromedio)+','
          +FloatToStr(ModuloBD.qSS1.FieldByName('totalconsumo').AsFloat)+')';
      PQueryADO(ModuloBD.qSS2,s,'e','');

      cxp_barra.Position := Round(Cont / MaxReg * 100);

      cxp_barra.Update;


      ModuloBD.qSS1.Next;

   end;

   // Proceso los costos
   s := 'select d.fecha, d.id_articulo, sum(d.cantidad) as Cant, d.costo, (((d.costo/(1+(a.impuesto2/100)))*0.19)+d.costo) as CostoConIVA '
       +'from detmovart_tmphist d inner join articulo a on d.ID_ARTICULO=a.ID_ARTICULO '
       +'where d.id_mesa <> 0 '
       +FiltroFechaRebaje
       +' and d.id_mesa in (select id_mesa from mesahist m left join funcionario f ON m.ID_FUNCIONARIO=f.id_funcionario where m.id_mesa<>0 '
       +FiltroFecha
       +FiltroFuncionario
       +FiltroGrado
       +FiltroNivel
       +' )'
       +' group by d.fecha, d.id_articulo, d.costo, a.impuesto2 '
       +'order by d.fecha';

   PQueryADO(ModuloBD.qSS1, s, 'o', '');

   MaxReg := ModuloBD.qSS1.RecordCount;

   cxp_barra.Position            := 0;
   cxp_barra.Properties.Min      := 0;
   cxp_barra.Properties.Max      := MaxReg;
   cxp_barra.Properties.ShowText := True;

   Cont := 0;

   while not(ModuloBD.qSS1.Eof) do begin

      Cont := Cont + 1;

      TotalCosto := (ModuloBD.qSS1.FieldByName('cant').AsFloat * -1) * ModuloBD.qSS1.FieldByName('CostoConIVA').AsFloat;

      s := 'update rptcomensales set total_costo=total_costo + '+FloatToStr(TotalCosto)
          +' where fecha='''+ModuloBD.qSS1.FieldByName('fecha').AsString+'''';
      PQueryADO(ModuloBD.qSS2,s,'e','');

      cxp_barra.Position := Round(Cont / MaxReg * 100);

      cxp_barra.Update;

      ModuloBD.qSS1.Next;

   end;

   s := 'select sum(total_venta-total_costo) as totalmargen from rptcomensales';

   s_margen := s;

   FrmRptComensales.qSS_Total.Close;
   FrmRptComensales.qSS_Total.SQL.Clear;
   FrmRptComensales.qSS_Total.SQL.Add(s);
   FrmRptComensales.qSS_Total.Open;

   s := 'select fecha, cant_adultos, cant_ninos, total_comensales, consumo_promedio, total_venta, total_costo from rptcomensales';

   s_excel := s;

   FrmRptComensales.qSS_Query1.Close;
   FrmRptComensales.qSS_Query1.SQL.Clear;
   FrmRptComensales.qSS_Query1.SQL.Add(s);
   FrmRptComensales.qSS_Query1.Open;

   // Seteo la fecha del reporte
   FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
   FrmRptComensales.fecha.Caption := 'Desde: '+DatetoStr(Desde.Date)+' Hasta: '+DatetoStr(Hasta.Date);

   FrmRptComensales.qrl_Filtro.Caption := Qrl_Grado;
   FrmRptComensales.qrl_nivel.Caption  := Qrl_Nivel;

   if   FrmRptComensales.qSS_Query1.Eof
   then ShowMessage('No existen datos para mostrar')
   else
   begin

      if chk_excel.Checked then begin

         s := 'select nombre, direccion,telefono from conf_sistema';

         PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');

         NombreLocal    := ModuloBD.Q1.fieldbyname('nombre').asstring;
         DireccionLocal := ModuloBD.Q1.fieldbyname('direccion').asstring;
         TelefonoLocal  := ModuloBD.Q1.fieldbyname('telefono').asstring;

         PQueryADO(ModuloBD.Q1,s_excel,'o','');

         PQueryADO(ModuloBD.SS_Query2,s_margen,'o','');

         TotalFinalMargen:=ModuloBD.SS_Query2.FieldByName('totalmargen').AsFloat;

         // Lo primero que hacemos antes de salir es guardarlo
         FormatSettings.ShortDateFormat := 'yyyymmdd';
         Fechas := DatetoStr(Desde.Date)+'_'+DatetoStr(Hasta.Date);
         SaveDialog1.FileName := 'Comensales_Gastronomicos_'+Fechas+'.xls';

         if SaveDialog1.Execute then begin

            DestinoFile:=SaveDialog1.FileName;

            GeneroArchivo:=True;

         end
         else GeneroArchivo:=False;

         if GeneroArchivo then begin

            FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
            Fechas := DatetoStr(Desde.Date)+' al '+DatetoStr(Hasta.Date);

            // Abrimos excel
            Excel1.Connect;

            // Creamos un nuevo libro con tres hojas (predeterminado)
            Excel1.Workbooks.Add( NULL, 0 );

            // Con esto oculto el archivo que se esta generando - 01/04/2020
            Excel1.Visible[0]:=False;

            // Apuntamos a la primera hoja y le cambiamos el nombre
            Hoja := Excel1.Worksheets.Item[1] as _WorkSheet;
            Hoja.Name := 'Comensales Gastronomico';

            // Generar el encabezado del archivo excel y determino propiedades gráficas
            Hoja.Cells.Item[1, 1] := NombreLocal;
            Hoja.Range['A1','D1'].MergeCells := True;
            Hoja.Range['A1','D1'].Font.Bold := True;
            Hoja.Range['A1','D1'].Font.Color := clBlack;
            Hoja.Range['A1','D1'].Borders.Color := clBlack;
            Hoja.Range['A1','D1'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[2, 1] := 'Dirección: '+DireccionLocal;
            Hoja.Range['A2','D2'].MergeCells := True;
            Hoja.Range['A2','D2'].Font.Bold := True;
            Hoja.Range['A2','D2'].Font.Color := clBlack;
            Hoja.Range['A2','D2'].Borders.Color := clBlack;
            Hoja.Range['A2','D2'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[3, 1] := 'Telefono: '+TelefonoLocal;
            Hoja.Range['A3','D3'].MergeCells := True;
            Hoja.Range['A3','D3'].Font.Bold := True;
            Hoja.Range['A3','D3'].Font.Color := clBlack;
            Hoja.Range['A3','D3'].Borders.Color := clBlack;
            Hoja.Range['A3','D3'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[4, 1] := 'Fecha: '+Fechas;
            Hoja.Range['A4','D4'].MergeCells := True;
            Hoja.Range['A4','D4'].Font.Bold := True;
            Hoja.Range['A4','D4'].Font.Color := clBlack;
            Hoja.Range['A4','D4'].Borders.Color := clBlack;
            Hoja.Range['A4','D4'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[5, 1] := 'Filtros: '+Qrl_Grado+' - '+Qrl_Nivel;
            Hoja.Range['A5','D5'].MergeCells := True;
            Hoja.Range['A5','D5'].Font.Bold := True;
            Hoja.Range['A5','D5'].Font.Color := clBlack;
            Hoja.Range['A5','D5'].Borders.Color := clBlack;
            Hoja.Range['A5','D5'].Interior.Color := clMoneyGreen;


            // TITULO DEL REPORTE
            Hoja.Cells.Item[7, 1] := 'COMENSALES GASTRONOMICO';
            Hoja.Range['A7','I7'].Font.Bold := True;
            Hoja.Range['A7','I7'].Font.Color := clBlack;
            Hoja.Range['A7','I7'].MergeCells := True;
            Hoja.Range['A7','I7'].Borders.Color := clBlack;
            Hoja.Range['A7','I7'].Interior.Color := clMoneyGreen;
            Hoja.Range['A7','I7'].HorizontalAlignment := xlCenter;

            //ENCABEZADOS DE LOS DATOS
            Hoja.Cells.Item[8, 1] := 'Fecha';
            Hoja.Range['A8','A8'].Font.Bold := True;
            Hoja.Range['A8','A8'].Font.Color := clBlack;
            Hoja.Range['A8','A8'].Borders.Color := clBlack;
            Hoja.Range['A8','A8'].Interior.Color := clMoneyGreen;
            Hoja.Range['A8','A8'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[8, 2] := 'Adultos';
            Hoja.Range['B8','B8'].Font.Bold := True;
            Hoja.Range['B8','B8'].Font.Color := clBlack;
            Hoja.Range['B8','B8'].Borders.Color := clBlack;
            Hoja.Range['B8','B8'].Interior.Color := clMoneyGreen;
            Hoja.Range['B8','B8'].HorizontalAlignment := xlCenter;
            Hoja.Range['B8','B8'].WrapText := True;

            Hoja.Cells.Item[8, 3] := 'Niños';
            Hoja.Range['C8','C8'].Font.Bold := True;
            Hoja.Range['C8','C8'].Font.Color := clBlack;
            Hoja.Range['C8','C8'].Borders.Color := clBlack;
            Hoja.Range['C8','C8'].Interior.Color := clMoneyGreen;
            Hoja.Range['C8','C8'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[8, 4] := 'Total comensales';
            Hoja.Range['D8','D8'].Font.Bold := True;
            Hoja.Range['D8','D8'].Font.Color := clBlack;
            Hoja.Range['D8','D8'].Borders.Color := clBlack;
            Hoja.Range['D8','D8'].Interior.Color := clMoneyGreen;
            Hoja.Range['D8','D8'].HorizontalAlignment := xlCenter;
            Hoja.Range['D8','D8'].WrapText := True;

            Hoja.Cells.Item[8, 5] := 'Consumo promedio por persona';
            Hoja.Range['E8','E8'].Font.Bold := True;
            Hoja.Range['E8','E8'].Font.Color := clBlack;
            Hoja.Range['E8','E8'].Borders.Color := clBlack;
            Hoja.Range['E8','E8'].Interior.Color := clMoneyGreen;
            Hoja.Range['E8','E8'].HorizontalAlignment := xlCenter;
            Hoja.Range['E8','E8'].WrapText := True;

            Hoja.Cells.Item[8, 6] := 'Total venta';
            Hoja.Range['F8','F8'].Font.Bold := True;
            Hoja.Range['F8','F8'].Font.Color := clBlack;
            Hoja.Range['F8','F8'].Borders.Color := clBlack;
            Hoja.Range['F8','F8'].Interior.Color := clMoneyGreen;
            Hoja.Range['F8','F8'].HorizontalAlignment := xlCenter;
            Hoja.Range['F8','F8'].WrapText := True;

            Hoja.Cells.Item[8, 7] := 'Total Costo c/IVA';
            Hoja.Range['G8','G8'].Font.Bold := True;
            Hoja.Range['G8','G8'].Font.Color := clBlack;
            Hoja.Range['G8','G8'].Borders.Color := clBlack;
            Hoja.Range['G8','G8'].Interior.Color := clMoneyGreen;
            Hoja.Range['G8','G8'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[8, 8] := 'Margen en pesos';
            Hoja.Range['H8','H8'].Font.Bold := True;
            Hoja.Range['H8','H8'].Font.Color := clBlack;
            Hoja.Range['H8','H8'].Borders.Color := clBlack;
            Hoja.Range['H8','H8'].Interior.Color := clMoneyGreen;
            Hoja.Range['H8','H8'].HorizontalAlignment := xlCenter;
            Hoja.Range['H8','H8'].WrapText := True;

            Hoja.Cells.Item[8, 9] := 'Margen en porcentaje';
            Hoja.Range['I8','I8'].Font.Bold := True;
            Hoja.Range['I8','I8'].Font.Color := clBlack;
            Hoja.Range['I8','I8'].Borders.Color := clBlack;
            Hoja.Range['I8','I8'].Interior.Color := clMoneyGreen;
            Hoja.Range['I8','I8'].HorizontalAlignment := xlCenter;
            Hoja.Range['I8','I8'].WrapText := True;

            // Determinamos los anchos de columnas
            Hoja.Range['A1','A1'].ColumnWidth :=  12; {1}
            Hoja.Range['B1','B1'].ColumnWidth :=   9; {2}
            Hoja.Range['C1','C1'].ColumnWidth :=   9; {3}
            Hoja.Range['D1','D1'].ColumnWidth :=  12; {4}
            Hoja.Range['E1','E1'].ColumnWidth :=  15; {5}
            Hoja.Range['F1','F1'].ColumnWidth :=  15; {6}
            Hoja.Range['G1','G1'].ColumnWidth :=  15; {7}
            Hoja.Range['H1','H1'].ColumnWidth :=  13; {8}
            Hoja.Range['I1','I1'].ColumnWidth :=  13; {9}

            Fila := 9;
            TotalNinos := 0;
            TotalMargen := 0;
            TotalAdultos := 0;
            TotalComensales := 0;
            TotalConsProm := 0;
            TotalVta := 0;
            TotalCIVA := 0;
            TotalFMargenPesos := 0;
            TotalFMargenPorcen := 0;

            while not(ModuloBD.Q1.Eof) do begin

               if   (fila mod 2) = 0
               then color := clWhite
               else color := clSilver;

               TotalMargen := ModuloBD.Q1.FieldByName('total_venta').AsFloat - ModuloBD.Q1.FieldByName('total_costo').AsFloat;

               PorcenMargen := (TotalMargen * 100) / TotalFinalMargen;

               TotalNinos := TotalNinos + ModuloBD.Q1.FieldByName('cant_ninos').AsFloat;

               TotalAdultos := TotalAdultos + ModuloBD.Q1.FieldByName('cant_adultos').AsFloat;

               TotalComensales := TotalComensales + ModuloBD.Q1.FieldByName('total_comensales').AsFloat;

               TotalConsProm := TotalConsProm + ModuloBD.Q1.FieldByName('consumo_promedio').AsFloat;

               TotalVta := TotalVta + ModuloBD.Q1.FieldByName('total_venta').AsFloat;

               TotalCIVA := TotalCIVA + ModuloBD.Q1.FieldByName('total_costo').AsFloat;

               TotalFMargenPesos := TotalFMargenPesos + TotalMargen;

               TotalFMargenPorcen := TotalFMargenPorcen + PorcenMargen;

               Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].NumberFormat := '@';
               Hoja.Cells.Item[fila, 1] := ModuloBD.Q1.FieldByName('fecha').AsString;
               Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 2] := ModuloBD.Q1.FieldByName('cant_adultos').AsString;
               Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 3] := ModuloBD.Q1.FieldByName('cant_ninos').AsString;
               Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 4] := ModuloBD.Q1.FieldByName('total_comensales').AsString;
               Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 5] := Format('%12.2f',[ModuloBD.Q1.FieldByName('consumo_promedio').AsFloat]);
               Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 6] := Format('%12.2f',[ModuloBD.Q1.FieldByName('total_venta').AsFloat]);
               Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 7] := Format('%12.2f',[ModuloBD.Q1.FieldByName('total_costo').AsFloat]);
               Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 8] := Format('%12.2f', [TotalMargen]);
               Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 9] := Format('%12.2f', [PorcenMargen]);
               Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

               ModuloBD.Q1.Next;

               Fila:=Fila+1;

            end;

            Hoja.Cells.Item[fila, 1] := 'TOTALES';
            Hoja.Cells.Item[fila, 2] := Format('%12.2f', [TotalAdultos]);
            Hoja.Cells.Item[fila, 3] := Format('%12.2f', [TotalNinos]);
            Hoja.Cells.Item[fila, 4] := Format('%12.2f', [TotalComensales]);
            Hoja.Cells.Item[fila, 5] := Format('%12.2f', [TotalConsProm]);
            Hoja.Cells.Item[fila, 6] := Format('%12.2f', [TotalVta]);
            Hoja.Cells.Item[fila, 7] := Format('%12.2f', [TotalCIVA]);
            Hoja.Cells.Item[fila, 8] := Format('%12.2f', [TotalFMargenPesos]);
            Hoja.Cells.Item[fila, 9] := Format('%12.2f', [TotalFMargenPorcen]);


            Excel1.ActiveWorkbook.SaveAs( DestinoFile,
                                         EmptyParam, EmptyParam, EmptyParam,
                                         EmptyParam, EmptyParam, xlNoChange,
                                         EmptyParam, EmptyParam, EmptyParam,
                                         EmptyParam, 0);

            Excel1.Quit;

            Excel1.Disconnect;

         end;

      end;

      //qrc_vtafamilia.Preview;

      FrmRptComensales.QuickRep1.Preview

   end;

   cxp_barra.Position    := 0;
   cxbt_procesar.Enabled := True;

end;

procedure TFrmFiltroComensales.cxbt_salirClick(Sender: TObject);
begin

   Close;

end;

procedure TFrmFiltroComensales.hastaExit(Sender: TObject);
var

   fecha1,fecha2 : string;
   dia1,dia2 : TDateTime;

begin

   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   Fecha1 := DateToStr(desde.Date);
   Fecha2 := DateToStr(hasta.Date);

   dia1 := EncodeDate(strtoint(copy(Fecha1,1,4)),
                      strtoint(copy(Fecha1,6,2)),
                      strtoint(copy(Fecha1,9,2)));

   dia2 := EncodeDate(strtoint(copy(Fecha2,1,4)),
                      strtoint(copy(Fecha2,6,2)),
                      strtoint(copy(Fecha2,9,2)));

   if   dia2<dia1
   then begin

      Showmessage('La fecha "hasta" no puede ser menor que la fecha "desde"');
      hasta.SetFocus;

   end;

end;

procedure TFrmFiltroComensales.FormCreate(Sender: TObject);
begin

   desde.Date := Date;
   hasta.Date := Date;

end;

end.
