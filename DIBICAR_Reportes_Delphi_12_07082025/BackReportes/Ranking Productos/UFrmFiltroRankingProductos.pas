unit UFrmFiltroRankingProductos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, ExtCtrls, DB, Shared, Data.Win.ADODB,
  QuickRpt, Vcl.OleServer, ExcelXP;

type
  TFrmFiltroRankingProd = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fechas: TCheckBox;
    GroupBox2: TGroupBox;
    rbHistoricos: TRadioButton;
    rbOnline: TRadioButton;
    Button1: TButton;
    Button2: TButton;
    Panel4: TPanel;
    Label6: TLabel;
    Chk_Todos: TCheckBox;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure rbOnlineClick(Sender: TObject);
    procedure Chk_TodosClick(Sender: TObject);
  private

  public
    { Public declarations }
  end;

var
  FrmFiltroRankingProd: TFrmFiltroRankingProd;

implementation

uses UFrmRptRankingProductos, DmBD, UFrmFirma;

{$R *.dfm}

procedure TFrmFiltroRankingProd.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroRankingProd.Chk_TodosClick(Sender: TObject);
begin

   if   chk_Todos.Checked
   then chk_fechas.Checked := False
   else chk_fechas.Checked := True;

end;

procedure TFrmFiltroRankingProd.FormCreate(Sender: TObject);
begin
    Desde.DateTime:=Date;
    Hasta.DateTime:=Date;
end;

procedure TFrmFiltroRankingProd.Button1Click(Sender: TObject);
var

   s, FiltroFechas : string;

   Contador : integer;

   TotalFinal, PorcentParticipacion, PorcentAcumulado : real;

   // Variables para Exportacion
   Hoja : _WorkSheet;

   color : OleVariant;

   NombreLocal, DireccionLocal, TelefonoLocal, DestinoFile, NombreFamilia, Fechas, s_excel : string;

   Fila : integer;

   Total, TotalCostoUnit : real;

   GeneroArchivo : Boolean;

begin

   FormatSettings.DateSeparator :=  '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   s := 'delete from rptrankingproductos';

   ModuloBD.qSS.Close;
   ModuloBD.qSS.SQL.Clear;
   ModuloBD.qSS.SQL.Add(s);
   ModuloBD.qSS.ExecSQL;

   if   chk_fechas.Checked
   then begin

      FiltroFechas := ' where fecha >='''+DateToStr(Desde.DateTime)+''' and fecha <='''+DateToStr(Hasta.DateTime)+''' ';
      FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
      FrmRptRankingProd.desde.Caption := DateToStr(Desde.DateTime);
      FrmRptRankingProd.hasta.Caption := DateToStr(Hasta.DateTime);

   end;

   if   rbHistoricos.Checked
   then begin

      s := 'select id_producto, desc_prod as [descripcion], preciounit, sum(cantidad) as [Tot_Cantidad], sum(cantidad*preciounit) as [Tot_Venta] '
          +'from ventahist '
          +Filtrofechas
          +' group by id_producto, desc_prod, preciounit '
          +' order by Tot_Venta DESC';

   end
   else begin

      FrmRptRankingProd.desde.Caption := DiaFiscalBD;
      FrmRptRankingProd.hasta.Caption := DiaFiscalBD;

      s := 'select p.id_producto, p.preciounit, sum(p.cantidad) as [Tot_Cantidad], '
          +'sum(p.cantidad*p.preciounit) as [Tot_Venta], pr.descripcion '
          +'from pedido p, producto pr '
          +'where p.id_producto=pr.id_producto '
          +'group by p.id_producto, p.preciounit, pr.descripcion order by Tot_Venta DESC';

   end;

   if   Chk_Todos.Checked
   then begin

      s  :=  'select min(fecha) as FechaMin, max(fecha) as MaxFecha from ventahist';
      PQueryADO(ModuloBD.qSS1, s, 'o', '');

      FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
      FrmRptRankingProd.desde.Caption := DateToStr(ModuloBD.qSS1.FieldByName('FechaMin').AsDateTime);
      FrmRptRankingProd.hasta.Caption := DateToStr(ModuloBD.qSS1.FieldByName('MaxFecha').AsDateTime);

      s := 'select id_producto, desc_prod as [descripcion], preciounit, sum(cantidad) as [Tot_Cantidad], sum(cantidad*preciounit) as [Tot_Venta] '
         +'from ventahist group by id_producto, desc_prod, preciounit order by Tot_Venta DESC';

   end;

   ModuloBD.qSS.Close;
   ModuloBD.qSS.SQL.Clear;
   ModuloBD.qSS.SQL.Add(s);
   ModuloBD.qSS.Open;

   Contador := 1;

   while not(ModuloBD.qSS.Eof) do begin

      s := 'INSERT INTO rptrankingproductos (numero_ranking,id_producto,descripcion,'
          +'cantidad_vendidas,total_venta)'
          +' VALUES ('
          +IntToStr(Contador)+','
          +ModuloBD.qSS.FieldByName('id_producto').AsString+','
          +''''+ModuloBD.qSS.FieldByName('descripcion').AsString+''','
          +ModuloBD.qSS.FieldByName('tot_cantidad').AsString+','
          +ModuloBD.qSS.FieldByName('tot_venta').AsString+')';

      ModuloBD.qSS2.Close;
      ModuloBD.qSS2.SQL.Clear;
      ModuloBD.qSS2.SQL.Add(s);
      ModuloBD.qSS2.ExecSQL;

      ModuloBD.qSS.Next;

      Contador := Contador+1;

   end;

   // Obtengo el total final
   s := 'select sum(total_venta) as total_final from rptrankingproductos';

   ModuloBD.qSS.Close;
   ModuloBD.qSS.SQL.Clear;
   ModuloBD.qSS.SQL.Add(s);
   ModuloBD.qSS.Open;

   TotalFinal := ModuloBD.qSS.FieldByName('total_final').AsFloat;

   s := 'select numero_ranking, total_venta from rptrankingproductos';

   ModuloBD.qSS.Close;
   ModuloBD.qSS.SQL.Clear;
   ModuloBD.qSS.SQL.Add(s);
   ModuloBD.qSS.Open;

   PorcentAcumulado := 0;

   while not(ModuloBD.qSS.Eof) do begin

      PorcentParticipacion := (ModuloBD.qSS.FieldByName('total_venta').AsFloat*100) / TotalFinal;
      PorcentAcumulado := PorcentAcumulado + PorcentParticipacion;

      s := 'UPDATE rptrankingproductos set porcent_participacion='+Format('%12.2f',[PorcentParticipacion])
          +',porcent_acumulado='+Format('%12.2f',[PorcentAcumulado])
          +' where numero_ranking='+ModuloBD.qSS.FieldByName('numero_ranking').AsString;

      ModuloBD.qSS2.Close;
      ModuloBD.qSS2.SQL.Clear;
      ModuloBD.qSS2.SQL.Add(s);
      ModuloBD.qSS2.ExecSQL;


      ModuloBD.qSS.Next;

   end;



   FrmRptRankingProd.QRanking.Close;
   FrmRptRankingProd.QRanking.SQL.Clear;

   s := 'select * from rptrankingproductos order by numero_ranking';
   s_excel := s;

   FrmRptRankingProd.QRanking.SQL.Add(s);
   FrmRptRankingProd.QRanking.Open;

   if   FrmRptRankingProd.QRanking.Eof
   then ShowMessage('No Existen datos para mostrar!!')
   else begin


      if   chk_excel.Checked
      then begin

         s:='select nombre, direccion,telefono from conf_sistema';
         PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');

         NombreLocal:=ModuloBD.Q1.fieldbyname('nombre').asstring;
         DireccionLocal:=ModuloBD.Q1.fieldbyname('direccion').asstring;
         TelefonoLocal:=ModuloBD.Q1.fieldbyname('telefono').asstring;

         FormatSettings.ShortDateFormat:='ddmmyyyy';
         Fechas:=DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);
         SaveDialog1.FileName:='RankingProductos_'+Fechas+'.xlsx';

         if   SaveDialog1.Execute
         then begin

            DestinoFile:=SaveDialog1.FileName;
            GeneroArchivo:=True;

         end
         else GeneroArchivo:=False;

         if   GeneroArchivo
         then begin

            FormatSettings.ShortDateFormat:='dd-mm-yyyy';
            Fechas:=DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

            // Abrimos excel
            Excel.Connect;

            // Creamos un nuevo libro con tres hojas (predeterminado)
            Excel.Workbooks.Add( NULL, 0 );

            // Con esto oculto el archivo que se esta generando
            Excel.Visible[0]:=False;

            // Apuntamos a la primera hoja y le cambiamos el nombre
            Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
            Hoja.Name := 'Ranking de productos';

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
            Hoja.Range['A2','C2'].Font.Color := clBlack;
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
            Hoja.Cells.Item[6, 1] := 'RANKING DE PRODUCTOS MAS VENDIDOS';
            Hoja.Range['A6','G6'].Font.Bold := True;
            Hoja.Range['A6','G6'].Font.Color := clBlack;
            Hoja.Range['A6','G6'].MergeCells := True;
            Hoja.Range['A6','G6'].Borders.Color := clBlack;
            Hoja.Range['A6','G6'].Interior.Color := clMoneyGreen;
            Hoja.Range['A6','G6'].HorizontalAlignment := xlCenter;

            //ENCABEZADOS DE LOS DATOS
            Hoja.Cells.Item[7, 1] := 'Ranking';
            Hoja.Range['A7','A7'].Font.Bold := True;
            Hoja.Range['A7','A7'].Font.Color := clBlack;
            Hoja.Range['A7','A7'].Borders.Color := clBlack;
            Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
            Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
            Hoja.Range['A7','A7'].WrapText := True;

            Hoja.Cells.Item[7, 2] := 'Código';
            Hoja.Range['B7','B7'].Font.Bold := True;
            Hoja.Range['B7','B7'].Font.Color := clBlack;
            Hoja.Range['B7','B7'].Borders.Color := clBlack;
            Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
            Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
            Hoja.Range['B7','B7'].WrapText := True;

            Hoja.Cells.Item[7, 3] := 'Descripción';
            Hoja.Range['C7','C7'].Font.Bold := True;
            Hoja.Range['C7','C7'].Font.Color := clBlack;
            Hoja.Range['C7','C7'].Borders.Color := clBlack;
            Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
            Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;
            Hoja.Range['C7','C7'].WrapText := True;

            Hoja.Cells.Item[7, 4] := 'Cantidad vendida';
            Hoja.Range['D7','D7'].Font.Bold := True;
            Hoja.Range['D7','D7'].Font.Color := clBlack;
            Hoja.Range['D7','D7'].Borders.Color := clBlack;
            Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
            Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
            Hoja.Range['D7','D7'].WrapText := True;

            Hoja.Cells.Item[7, 5] := 'Total venta';
            Hoja.Range['E7','E7'].Font.Bold := True;
            Hoja.Range['E7','E7'].Font.Color := clBlack;
            Hoja.Range['E7','E7'].Borders.Color := clBlack;
            Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
            Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
            Hoja.Range['E7','E7'].WrapText := True;

            Hoja.Cells.Item[7, 6] := 'Porcentaje participación';
            Hoja.Range['F7','F7'].Font.Bold := True;
            Hoja.Range['F7','F7'].Font.Color := clBlack;
            Hoja.Range['F7','F7'].Borders.Color := clBlack;
            Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
            Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
            Hoja.Range['F7','F7'].WrapText := True;

            Hoja.Cells.Item[7, 7] := 'Porcentaje acumulado';
            Hoja.Range['G7','G7'].Font.Bold := True;
            Hoja.Range['G7','G7'].Font.Color := clBlack;
            Hoja.Range['G7','G7'].Borders.Color := clBlack;
            Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
            Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
            Hoja.Range['G7','G7'].WrapText := True;

            // Determinamos los anchos de columnas
            Hoja.Range['A1','A1'].ColumnWidth := 10;
            Hoja.Range['B1','B1'].ColumnWidth := 10;
            Hoja.Range['C1','C1'].ColumnWidth := 40;
            Hoja.Range['D1','D1'].ColumnWidth := 12;
            Hoja.Range['E1','E1'].ColumnWidth := 15;
            Hoja.Range['F1','F1'].ColumnWidth := 12;
            Hoja.Range['G1','G1'].ColumnWidth := 12;

            ModuloBD.Q3.Close;
            ModuloBD.Q3.SQL.Clear;
            ModuloBD.Q3.SQL.Add(s_excel);
            ModuloBD.Q3.Open;

            Fila:=8;
            TotalCostoUnit:=0;
            Total:=0;

            while not(ModuloBD.Q3.Eof) do begin

               if   (fila mod 2) = 0
               then color:=clWhite
               else color:=clSilver;

               Hoja.Cells.Item[fila, 1] := ModuloBD.Q3.FieldByName('numero_ranking').AsString;
               Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 2] := ModuloBD.Q3.FieldByName('id_producto').AsString;
               Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 3] := ModuloBD.Q3.FieldByName('descripcion').AsString;
               Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 4] := Format('%12.2f',[ModuloBD.Q3.FieldByName('cantidad_vendidas').AsFloat]);
               Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 5] := Format('%12.2f',[ModuloBD.Q3.FieldByName('total_venta').AsFloat]);
               Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 6] := Format('%12.2f',[ModuloBD.Q3.FieldByName('porcent_participacion').AsFloat])+'%';
               Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 7] := Format('%12.2f',[ModuloBD.Q3.FieldByName('porcent_acumulado').AsFloat])+'%';
               Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

               ModuloBD.Q3.Next;

               Fila:=Fila+1;

            end;

            Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                         EmptyParam, EmptyParam, EmptyParam,
                                         EmptyParam, EmptyParam, xlNoChange,
                                         EmptyParam, EmptyParam, EmptyParam,
                                         EmptyParam, EmptyParam, 0);

            Excel.Quit;

            Excel.Disconnect;

         end;

      end;

      FrmRptRankingProd.ListadoProd.Preview;

    end;

end;

procedure TFrmFiltroRankingProd.rbOnlineClick(Sender: TObject);
begin
   if rbOnLine.Checked then begin
       chk_fechas.Checked:=False;
       chk_todos.Checked:=False;
   end;
end;

end.
