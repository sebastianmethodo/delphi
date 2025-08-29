unit UFrmVtaOperadorXHoras;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DBCtrls, StdCtrls, ComCtrls, ExtCtrls, DB, DBTables, OleServer,
  ExcelXP;

type
  TFrmVtaOperadorXHoras = class(TForm)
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
    cbx_operador: TDBLookupComboBox;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    Label6: TLabel;
    chkHora: TCheckBox;
    cbHoraDesde: TComboBox;
    cbHoraHasta: TComboBox;
    GroupBox3: TGroupBox;
    chkFamilia: TCheckBox;
    cbx_familia: TDBLookupComboBox;
    GroupBox4: TGroupBox;
    chkProducto: TCheckBox;
    cbx_producto: TDBLookupComboBox;
    Button1: TButton;
    Button2: TButton;
    Query1: TQuery;
    DataSource1: TDataSource;
    Query2: TQuery;
    DataSource2: TDataSource;
    Query3: TQuery;
    DataSource3: TDataSource;
    ProgressBar1: TProgressBar;
    Query4: TQuery;
    Excel: TExcelApplication;
    Query5: TQuery;
    SaveDialog1: TSaveDialog;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chkHoraClick(Sender: TObject);
    procedure chk_operadorClick(Sender: TObject);
    procedure chkFamiliaClick(Sender: TObject);
    procedure chkProductoClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmVtaOperadorXHoras: TFrmVtaOperadorXHoras;

implementation

{$R *.dfm}

procedure TFrmVtaOperadorXHoras.Button1Click(Sender: TObject);
var
    s:string;
    FiltroHoras,FiltroOpe,FiltroFechas,FiltroFam,FiltroProd:string;
    Hoja:_WorkSheet;
    Fila:integer;
    color:OleVariant;
    Fechas,DestinoFile:string;

    GeneroArchivo:Boolean;
begin
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';
    FormatSettings.DateSeparator:= '-';

    FiltroHoras:='';
    FiltroOpe:='';
    FiltroFechas:='';
    FiltroFam:='';
    FiltroProd:='';

    if chk_fecha.Checked then
        FiltroFechas:=' and v.fecha>="'+DateToStr(desde.DateTime)+'" and v.fecha<="'+DateToStr(hasta.DateTime)+'" ';

    if chkhora.Checked then
        FiltroHoras:=' and v.hora>="'+cbHoraDesde.Text+'" and v.hora<="'+cbHoraHasta.Text+'" ';

    if chk_operador.Checked then
        FiltroOpe:=' and v.id_operador='+IntToStr(cbx_operador.KeyValue)+' ';

    if chkfamilia.Checked then
        FiltroFam:=' and v.id_familia='+IntToStr(cbx_familia.KeyValue)+' ';

    if chkproducto.Checked then
        FiltroProd:=' and v.id_producto='+IntToStr(cbx_producto.KeyValue)+'  ';

    s:='select v.id_mesa,v.id_operador,v.id_familia,v.id_producto,v.desc_prod,v.preciounit,SUM(v.cantidad) AS suma,'
          +'v.hora,hour(v.hora) as hh, minute(v.hora) as minuto,v.fecha, o.nombre, f.descripcion '
          +'from ventahist v, operador o, familia f '
          +'where v.id_operador=o.id_operador and v.id_familia=f.id_familia '
          +FiltroFechas
          +FiltroHoras
          +FiltroOpe
          +FiltroFam
          +FiltroProd
          +' GROUP BY v.id_operador,v.id_producto,v.fecha, hour(v.hora), minute(v.hora) '
          +'order by v.fecha, v.hora';
     Query4.Close;
     Query4.SQL.Clear;
     Query4.SQL.Add(s);
     Query4.Open;

     if Query4.Eof then begin
         ShowMessage('No existen datos para mostrar');
         Exit;
     end;


     //Lo primero que hacemos antes de salir es guardarlo
     FormatSettings.ShortDateFormat:='yyyymmdd';
     Fechas:=DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);
     SaveDialog1.FileName:='Detalle_Venta_Productos_'+Fechas+'.xls';
     if SaveDialog1.Execute then begin
       DestinoFile:=SaveDialog1.FileName;
       GeneroArchivo:=True;
     end
     else
        GeneroArchivo:=False;

     if GeneroArchivo then begin
          FormatSettings.ShortDateFormat:='dd-mm-yyyy';
          Fechas:=DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

          //Consultamos los datos del encabezado del reporte: informacion del local
          s:='select nombre, direccion,telefono from conf_sistema';
          Query5.Close;
          Query5.SQL.Clear;
          Query5.SQL.Add(s);
          Query5.Open;

          // Abrimos excel
          Excel.Connect;

          // Creamos un nuevo libro con tres hojas (predeterminado)
          Excel.Workbooks.Add( NULL, 0 );

          {
              Con esto oculto el archivo que se esta generando
              01/04/2020
              by A.N.
          }
          Excel.Visible[0]:=False;

          // Apuntamos a la primera hoja y le cambiamos el nombre
          Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
          Hoja.Name := 'Ventas Operador';

          //Generar el encabezado del archivo excel
          Hoja.Cells.Item[1, 1] := Query5.fieldbyname('nombre').asstring;
          Hoja.Range['A1','B1'].MergeCells := True;
          Hoja.Range['A1','B1'].Font.Bold := True;
          Hoja.Range['A1','B1'].Font.Color := clBlack;
          Hoja.Range['A1','B1'].Borders.Color := clBlack;
          Hoja.Range['A1','B1'].Interior.Color := clMoneyGreen;

          Hoja.Cells.Item[2, 1] := 'Dirección: '+Query5.fieldbyname('direccion').asstring;
          Hoja.Range['A2','B2'].MergeCells := True;
          Hoja.Range['A2','B2'].Font.Bold := True;
          Hoja.Range['A2','B2'].Font.Color := clBlack;
          Hoja.Range['A2','B2'].Borders.Color := clBlack;
          Hoja.Range['A2','B2'].Interior.Color := clMoneyGreen;

          Hoja.Cells.Item[3, 1] := 'Telefono: '+Query5.fieldbyname('telefono').asstring;
          Hoja.Range['A3','B3'].MergeCells := True;
          Hoja.Range['A3','B3'].Font.Bold := True;
          Hoja.Range['A3','B3'].Font.Color := clBlack;
          Hoja.Range['A3','B3'].Borders.Color := clBlack;
          Hoja.Range['A3','B3'].Interior.Color := clMoneyGreen;

          Hoja.Cells.Item[4, 1] := 'Fechas: '+Fechas;
          Hoja.Range['A4','B4'].MergeCells := True;
          Hoja.Range['A4','B4'].Font.Bold := True;
          Hoja.Range['A4','B4'].Font.Color := clBlack;
          Hoja.Range['A4','B4'].Borders.Color := clBlack;
          Hoja.Range['A4','B4'].Interior.Color := clMoneyGreen;

          //TITULO DEL REPORTE
          Hoja.Cells.Item[6, 1] := 'VENTA OPERADORES POR HORAS';
          Hoja.Range['A6','J6'].Font.Bold := True;
          Hoja.Range['A6','J6'].Font.Color := clBlack;
          Hoja.Range['A6','J6'].MergeCells := True;
          Hoja.Range['A6','J6'].Borders.Color := clBlack;
          Hoja.Range['A6','J6'].Interior.Color := clMoneyGreen;
          Hoja.Range['A6','J6'].HorizontalAlignment := xlCenter;

          //ENCABEZADOS DE LOS DATOS
          Hoja.Cells.Item[7, 1] := 'CODIGO OPERADOR';
          Hoja.Range['A7','A7'].Font.Bold := True;
          Hoja.Range['A7','A7'].Font.Color := clBlack;
          Hoja.Range['A7','A7'].Borders.Color := clBlack;
          Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
          Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;

          Hoja.Cells.Item[7, 2] := 'NOMBRE OPERADOR';
          Hoja.Range['B7','B7'].Font.Bold := True;
          Hoja.Range['B7','B7'].Font.Color := clBlack;
          Hoja.Range['B7','B7'].Borders.Color := clBlack;
          Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
          Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;

          Hoja.Cells.Item[7, 3] := 'NOMBRE FAMILIA';
          Hoja.Range['C7','C7'].Font.Bold := True;
          Hoja.Range['C7','C7'].Font.Color := clBlack;
          Hoja.Range['C7','C7'].Borders.Color := clBlack;
          Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
          Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

          Hoja.Cells.Item[7, 4] := 'NOMBRE PRODUCTO';
          Hoja.Range['D7','D7'].Font.Bold := True;
          Hoja.Range['D7','D7'].Font.Color := clBlack;
          Hoja.Range['D7','D7'].Borders.Color := clBlack;
          Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
          Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;

          Hoja.Cells.Item[7, 5] := 'CANTIDAD';
          Hoja.Range['E7','E7'].Font.Bold := True;
          Hoja.Range['E7','E7'].Font.Color := clBlack;
          Hoja.Range['E7','E7'].Borders.Color := clBlack;
          Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
          Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;

          Hoja.Cells.Item[7, 6] := 'PRECIO';
          Hoja.Range['F7','F7'].Font.Bold := True;
          Hoja.Range['F7','F7'].Font.Color := clBlack;
          Hoja.Range['F7','F7'].Borders.Color := clBlack;
          Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
          Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;

          Hoja.Cells.Item[7, 7] := 'FECHA';
          Hoja.Range['G7','G7'].Font.Bold := True;
          Hoja.Range['G7','G7'].Font.Color := clBlack;
          Hoja.Range['G7','G7'].Borders.Color := clBlack;
          Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
          Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;

          Hoja.Cells.Item[7, 8] := 'HORA';
          Hoja.Range['H7','H7'].Font.Bold := True;
          Hoja.Range['H7','H7'].Font.Color := clBlack;
          Hoja.Range['H7','H7'].Borders.Color := clBlack;
          Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
          Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;

          Hoja.Cells.Item[7, 9] := 'HH';
          Hoja.Range['I7','I7'].Font.Bold := True;
          Hoja.Range['I7','I7'].Font.Color := clBlack;
          Hoja.Range['I7','I7'].Borders.Color := clBlack;
          Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
          Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;

          Hoja.Cells.Item[7, 10] := 'MINUTOS';
          Hoja.Range['J7','J7'].Font.Bold := True;
          Hoja.Range['J7','J7'].Font.Color := clBlack;
          Hoja.Range['J7','J7'].Borders.Color := clBlack;
          Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
          Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;


          //Determinamos los anchos de columnas
          Hoja.Range['A1','A1'].ColumnWidth:= 18;
          Hoja.Range['B1','B1'].ColumnWidth:= 38;
          Hoja.Range['C1','C1'].ColumnWidth:= 35;
          Hoja.Range['D1','D1'].ColumnWidth:= 38;
          Hoja.Range['E1','E1'].ColumnWidth:= 10;
          Hoja.Range['F1','F1'].ColumnWidth:= 10;
          Hoja.Range['G1','G1'].ColumnWidth:= 11;
          Hoja.Range['H1','H1'].ColumnWidth:= 8;
          Hoja.Range['I1','I1'].ColumnWidth:= 6;
          Hoja.Range['J1','J1'].ColumnWidth:= 8.57;


          Fila:=8;
          while not Query4.Eof do begin

              if (fila mod 2)=0 then
                  color:=clWhite
              else
                  color:=clSilver;

              Hoja.Cells.Item[fila, 1] := Query4.FieldByName('id_operador').AsString;
              Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

              Hoja.Cells.Item[fila, 2] := Query4.FieldByName('nombre').AsString;
              Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

              Hoja.Cells.Item[fila, 3] := Query4.FieldByName('descripcion').AsString;
              Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

              Hoja.Cells.Item[fila, 4] := Query4.FieldByName('desc_prod').AsString;
              Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

              Hoja.Cells.Item[fila, 5] := Query4.FieldByName('suma').AsString;
              Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

              Hoja.Cells.Item[fila, 6] := Query4.FieldByName('preciounit').AsString;
              Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

              Hoja.Cells.Item[fila, 7] := Query4.FieldByName('fecha').AsString;
              Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

              Hoja.Cells.Item[fila, 8] := Query4.FieldByName('hora').AsString;
              Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

              Hoja.Cells.Item[fila, 9] := Query4.FieldByName('hh').AsString;
              Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

              Hoja.Cells.Item[fila, 10] := Query4.FieldByName('minuto').AsString;
              Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

              Query4.Next;
              Fila:=Fila+1;
          end;

          // Lo primero que hacemos antes de salir es guardar el archivo
          //Excel.ActiveWorkbook.SaveAs( ExtractFilePath( Application.ExeName ) + 'Detalle_Venta_Productos_'+DatetoStr(Date)+'.xls',
          {
          Excel.ActiveWorkbook.SaveAs('C:\Archivos de Programa\Methodo S.A.\EasyPOS\' + 'Detalle_Venta_Productos_'+DatetoStr(Date)+'.xls',
          EmptyParam, EmptyParam, EmptyParam,
          EmptyParam, EmptyParam, xlNoChange,
          EmptyParam, EmptyParam, EmptyParam,
          EmptyParam, EmptyParam, 0);
          }

        Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                      EmptyParam, EmptyParam, EmptyParam,
                                      EmptyParam, EmptyParam, xlNoChange,
                                      EmptyParam, EmptyParam, EmptyParam,
                                      EmptyParam, EmptyParam, 0);


        Excel.Quit;
        Excel.Disconnect;
     end;
end;


procedure TFrmVtaOperadorXHoras.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmVtaOperadorXHoras.FormCreate(Sender: TObject);
begin
    Desde.DateTime:=Date;
    Hasta.DateTime:=Date;
end;

procedure TFrmVtaOperadorXHoras.hastaExit(Sender: TObject);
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

procedure TFrmVtaOperadorXHoras.chkHoraClick(Sender: TObject);
begin
    if chkhora.Checked then begin
        cbhoradesde.Enabled:=True;
        cbhorahasta.Enabled:=True;
    end
    else begin
        cbhoradesde.Enabled:=False;
        cbhorahasta.Enabled:=False;
    end;
end;

procedure TFrmVtaOperadorXHoras.chk_operadorClick(Sender: TObject);
begin
    if chk_operador.Checked then
        cbx_operador.Enabled:=True
    else
        cbx_operador.Enabled:=False;
end;

procedure TFrmVtaOperadorXHoras.chkFamiliaClick(Sender: TObject);
begin
    if chkfamilia.Checked then
        cbx_familia.Enabled:=True
    else
        cbx_familia.Enabled:=False;
end;

procedure TFrmVtaOperadorXHoras.chkProductoClick(Sender: TObject);
var
    s:string;
begin
    if chkfamilia.Checked then begin
        if cbx_familia.Text <> '' then begin
            s:='select id_producto, descripcion from producto where id_familia = '+IntToStr(cbx_familia.KeyValue)
                +' order by descripcion';

            Query3.Close;
            Query3.SQL.Clear;
            Query3.SQL.Add(s);
            Query3.Open;
            Query3.Active:=True;
            if chkproducto.Checked then
                cbx_producto.Enabled:=True
            else
                cbx_producto.Enabled:=False;
        end;
    end
    else begin
        s:='select id_producto, descripcion from producto order by descripcion';
        Query3.Close;
        Query3.SQL.Clear;
        Query3.SQL.Add(s);
        Query3.Open;
        Query3.Active:=True;
        if chkproducto.Checked then
            cbx_producto.Enabled:=True
        else
            cbx_producto.Enabled:=False;
    end;
end;

end.
