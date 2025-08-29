unit UFrmFiltroOperadorProducto;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DBCtrls, StdCtrls, ComCtrls, ExtCtrls, DB, DBTables, Vcl.OleServer,
  ExcelXP, Shared;

type
  TFrmFiltroOperadorProducto = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Panel2: TPanel;
    Label4: TLabel;
    chk_operador: TCheckBox;
    operador: TDBLookupComboBox;
    Panel1: TPanel;
    Label3: TLabel;
    chk_producto: TCheckBox;
    cbx_producto: TDBLookupComboBox;
    bt_procesar: TButton;
    bt_salir: TButton;
    bt_ayuda: TButton;
    DataSource1: TDataSource;
    Query1: TQuery;
    DataSource2: TDataSource;
    Query2: TQuery;
    chk_inactivos: TCheckBox;
    rdb_texto: TRadioButton;
    rdb_grafico: TRadioButton;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    Excel2: TExcelApplication;
    SaveDialog1: TSaveDialog;
    Q1: TQuery;
    procedure bt_ayudaClick(Sender: TObject);
    procedure bt_salirClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_productoClick(Sender: TObject);
    procedure chk_operadorClick(Sender: TObject);
    procedure chk_inactivosClick(Sender: TObject);
    procedure bt_procesarClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroOperadorProducto: TFrmFiltroOperadorProducto;

implementation

uses UFrmAyuda, UFrmRptOperadorProducto, UFrmRptGraficoOpXProd;

{$R *.dfm}

procedure TFrmFiltroOperadorProducto.bt_ayudaClick(Sender: TObject);
begin
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFrmFiltroOperadorProducto.bt_salirClick(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroOperadorProducto.FormCreate(Sender: TObject);
begin
    Desde.DateTime:=date;
    Hasta.DateTime:=date;
end;

procedure TFrmFiltroOperadorProducto.chk_productoClick(Sender: TObject);
var
  filtro, s: string;
begin
   if chk_producto.Checked then begin
      if chk_inactivos.Checked then
         filtro:=' where activo in(1,0) '
      else
         filtro:=' where activo=1 ';

      s:='select id_producto, descripcion from producto '
            +filtro
            +' order by descripcion';

      Query2.Close;
      Query2.SQL.Clear;
      Query2.SQL.Add(s);
      Query2.Open;
      Query2.Active:=True;

      datasource2.DataSet:=Query2;

      cbx_producto.Enabled:=True;

      rdb_texto.Enabled:=True;
      rdb_grafico.Enabled:=True;
   end
   else begin
      cbx_producto.Enabled:=False;
      chk_inactivos.Checked:=False;

      rdb_texto.Enabled:=False;
      rdb_grafico.Enabled:=False;

   end;

end;

procedure TFrmFiltroOperadorProducto.chk_operadorClick(Sender: TObject);
begin
    if chk_operador.Checked then
        operador.Enabled:=True
    else
        operador.Enabled:=False;
end;

procedure TFrmFiltroOperadorProducto.chk_inactivosClick(Sender: TObject);
begin
     if (chk_producto.Checked) and (chk_inactivos.Checked) then  begin
        showmessage('Debe primero seleccionar el filtro de "inactivos", y luego el de "productos".'+chr(13)
                     +'Esto para actualizar la consulta.');
      end;

      cbx_producto.Enabled:=False;
      chk_producto.Checked:=False;
end;

procedure TFrmFiltroOperadorProducto.bt_procesarClick(Sender: TObject);
var
    s:string;
    FiltroOperador,FiltroProducto,FiltroFecha:string;

   {Variables para Exportacion}
    Hoja:_WorkSheet;
    color:OleVariant;
    NombreLocal,DireccionLocal,TelefonoLocal:string;
    Fila:integer;
    DestinoFile,NombreFamilia,Fechas:string;
    TotalVenta,TotalCosto:real;
    PorcentReceta,PorcentFamilia:real;
    PorcentMixVenta,PorcentCostoTotal:real;
    GeneroArchivo:Boolean;
   {-}
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   FiltroOperador:='';
   FiltroProducto:='';
   FiltroFecha:='';

   Application.CreateForm(TFrmRptOperadorProducto,FrmRptOperadorProducto);
   Application.CreateForm(TFrmRptGraficoOpXProd,FrmRptGraficoOpXProd);

   if chk_fecha.Checked then begin
      FiltroFecha:=' and v.fecha>="'+DateToStr(desde.DateTime)+'" '
                     +' and v.fecha <="'+DateToStr(hasta.DateTime)+'" ';
      FormatSettings.ShortDateFormat:='dd-mm-yyyy';
      FrmRptOperadorProducto.QRLabel9.Caption:='Fecha: '+DateToStr(desde.DateTime)+' hasta '+DateToStr(hasta.DateTime);
      FrmRptGraficoOpXProd.QRLabel9.Caption:='Fecha: '+DateToStr(desde.DateTime)+' hasta '+DateToStr(hasta.DateTime);
   end;

   if chk_operador.Checked then
      FiltroOperador:=' and v.id_operador='+IntToStr(operador.KeyValue)+' ';

   if chk_producto.Checked then
      FiltroProducto:=' and v.id_producto='+IntToStr(cbx_producto.KeyValue)+' ';

   s:='select v.id_mesa,v.id_operador, v.id_producto, v.desc_prod, v.preciounit, '
        +'o.nombre, v.fecha,sum(v.cantidad) as tot_prod, sum(v.cantidad*v.preciounit) as total, '
        +'f.descripcion '
        +'from ventahist v, operador o, familia f '
        +'where v.id_operador=o.id_operador and v.id_familia=f.id_familia '
        +FiltroFecha
        +FiltroOperador
        +FiltroProducto
        +' group by v.fecha, v.id_operador, v.desc_prod '
        +' order by v.fecha, v.id_operador, v.desc_prod';


   if rdb_texto.Checked then begin

       FrmRptOperadorProducto.Query1.Close;
       FrmRptOperadorProducto.Query1.SQL.Clear;
       FrmRptOperadorProducto.Query1.SQL.Add(s);
       FrmRptOperadorProducto.Query1.Open;

       if not(FrmRptOperadorProducto.Query1.Eof) then begin
          if chk_excel.Checked then begin
              s:='select nombre, direccion,telefono from conf_sistema';
              PQuery(Q1,s,'o','seleccionando datos del local');
              NombreLocal:=Q1.fieldbyname('nombre').asstring;
              DireccionLocal:=Q1.fieldbyname('direccion').asstring;
              TelefonoLocal:=Q1.fieldbyname('telefono').asstring;

              Q1.Close;
              Q1.SQL.Clear;
              Q1.SQL.Add(FrmRptOperadorProducto.Query1.Text);
              Q1.Open;

              //Lo primero que hacemos antes de salir es guardarlo
              FormatSettings.ShortDateFormat:='yyyymmdd';
              SaveDialog1.FileName:='Venta_Operador_Producto_'+DatetoStr(Date)+'.xls';
              if SaveDialog1.Execute then begin
                DestinoFile:=SaveDialog1.FileName;
                GeneroArchivo:=True;
              end
              else
                 GeneroArchivo:=False;

              if GeneroArchivo then begin
                    FormatSettings.ShortDateFormat:='dd-mm-yyyy';
                    Fechas:=DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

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

                    // Apuntamos a la primera hoja y le cambiamos el nombre
                    Hoja := Excel2.Worksheets.Item[1] as _WorkSheet;
                    Hoja.Name := 'Venta Operador por Producto';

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

                    Hoja.Cells.Item[4, 1] := 'Fecha: '+Fechas;
                    Hoja.Range['A4','B4'].MergeCells := True;
                    Hoja.Range['A4','B4'].Font.Bold := True;
                    Hoja.Range['A4','B4'].Font.Color := clBlack;
                    Hoja.Range['A4','B4'].Borders.Color := clBlack;
                    Hoja.Range['A4','B4'].Interior.Color := clMoneyGreen;

                    //TITULO DEL REPORTE
                    Hoja.Cells.Item[6, 1] := 'VENTA OPERADOR POR PRODUCTO';
                    Hoja.Range['A6','H6'].Font.Bold := True;
                    Hoja.Range['A6','H6'].Font.Color := clBlack;
                    Hoja.Range['A6','H6'].MergeCells := True;
                    Hoja.Range['A6','H6'].Borders.Color := clBlack;
                    Hoja.Range['A6','H6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A6','H6'].HorizontalAlignment := xlCenter;

                    //ENCABEZADOS DE LOS DATOS
                    Hoja.Cells.Item[7, 1] := '#CUENTA';
                    Hoja.Range['A7','A7'].Font.Bold := True;
                    Hoja.Range['A7','A7'].Font.Color := clBlack;
                    Hoja.Range['A7','A7'].Borders.Color := clBlack;
                    Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['A7','A7'].WrapText := True;

                    Hoja.Cells.Item[7, 2] := 'OPERADOR';
                    Hoja.Range['B7','B7'].Font.Bold := True;
                    Hoja.Range['B7','B7'].Font.Color := clBlack;
                    Hoja.Range['B7','B7'].Borders.Color := clBlack;
                    Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['B7','B7'].WrapText := True;

                    Hoja.Cells.Item[7, 3] := 'FAMILIA';
                    Hoja.Range['C7','C7'].Font.Bold := True;
                    Hoja.Range['C7','C7'].Font.Color := clBlack;
                    Hoja.Range['C7','C7'].Borders.Color := clBlack;
                    Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[7, 4] := 'CODIGO';
                    Hoja.Range['D7','D7'].Font.Bold := True;
                    Hoja.Range['D7','D7'].Font.Color := clBlack;
                    Hoja.Range['D7','D7'].Borders.Color := clBlack;
                    Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['D7','D7'].WrapText := True;

                    Hoja.Cells.Item[7, 5] := 'PRODUCTO';
                    Hoja.Range['E7','E7'].Font.Bold := True;
                    Hoja.Range['E7','E7'].Font.Color := clBlack;
                    Hoja.Range['E7','E7'].Borders.Color := clBlack;
                    Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['E7','E7'].WrapText := True;

                    Hoja.Cells.Item[7, 6] := '#CANTIDAD';
                    Hoja.Range['F7','F7'].Font.Bold := True;
                    Hoja.Range['F7','F7'].Font.Color := clBlack;
                    Hoja.Range['F7','F7'].Borders.Color := clBlack;
                    Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['F7','F7'].WrapText := True;

                    Hoja.Cells.Item[7, 7] := 'PRECIO';
                    Hoja.Range['G7','G7'].Font.Bold := True;
                    Hoja.Range['G7','G7'].Font.Color := clBlack;
                    Hoja.Range['G7','G7'].Borders.Color := clBlack;
                    Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['G7','G7'].WrapText := True;

                    Hoja.Cells.Item[7, 8] := 'TOTAL';
                    Hoja.Range['H7','H7'].Font.Bold := True;
                    Hoja.Range['H7','H7'].Font.Color := clBlack;
                    Hoja.Range['H7','H7'].Borders.Color := clBlack;
                    Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['H7','H7'].WrapText := True;


                    //Determinamos los anchos de columnas
                    Hoja.Range['A1','A1'].ColumnWidth:= 9; {1}
                    Hoja.Range['B1','B1'].ColumnWidth:= 20;{2}
                    Hoja.Range['C1','C1'].ColumnWidth:= 30;{3}
                    Hoja.Range['D1','D1'].ColumnWidth:= 8; {4}
                    Hoja.Range['E1','E1'].ColumnWidth:= 35;{5}
                    Hoja.Range['F1','F1'].ColumnWidth:= 13;{6}
                    Hoja.Range['G1','G1'].ColumnWidth:= 12;{7}
                    Hoja.Range['H1','H1'].ColumnWidth:= 12;{7}

                    Fila:=8;
                    while Not(Q1.Eof) do begin
                       if (fila mod 2)=0 then
                          color:=clWhite
                       else
                          color:=clSilver;


                       Hoja.Cells.Item[fila, 1] := Q1.FieldByName('id_mesa').AsString;
                       Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 2] := Q1.FieldByName('nombre').AsString;
                       Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 3] := Q1.FieldByName('descripcion').AsString;
                       Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 4] := Q1.FieldByName('id_producto').AsString;
                       Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 5] := Q1.FieldByName('desc_prod').AsString;
                       Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 6] := Q1.FieldByName('tot_prod').AsString;
                       Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 7] := Q1.FieldByName('preciounit').AsString;
                       Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 8] := Q1.FieldByName('total').AsString;
                       Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;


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

          FrmRptOperadorProducto.VtaOperador.Preview;
       end
       else
            ShowMessage('No existe información que procesar');
   end;

   if rdb_grafico.Checked then begin
      FrmRptGraficoOpXProd.Query1.Close;
      FrmRptGraficoOpXProd.Query1.SQL.Clear;
      FrmRptGraficoOpXProd.Query1.SQL.Add(s);
      FrmRptGraficoOpXProd.Query1.Open;
      FrmRptGraficoOpXProd.Query1.Active:=True;

      if Not(FrmRptGraficoOpXProd.Query1.Eof) then begin
          FrmRptGraficoOpXProd.Producto.Caption:=FrmRptGraficoOpXProd.Query1.FieldByName('desc_prod').AsString;
          FrmRptGraficoOpXProd.OpXProdGrafico.Preview
      end
      else
          ShowMessage('No existe información que procesar');
   end;

end;

procedure TFrmFiltroOperadorProducto.hastaExit(Sender: TObject);
Var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha1:=DateToStr(desde.DateTime);
   Fecha2:=DateToStr(hasta.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha1,1,4)),
                                    strtoint(copy(Fecha1,6,2)),
                                    strtoint(copy(Fecha1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha2,1,4)),
                                    strtoint(copy(Fecha2,6,2)),
                                    strtoint(copy(Fecha2,9,2)));

   if dia2<dia1 then begin
       Showmessage('La fecha "hasta" no puede ser menor que la fecha "desde"');
       hasta.SetFocus;
   end;
end;

end.
