unit UFrmFiltroAnulaEliminaProd;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  Vcl.DBCtrls, Data.DB, Shared, Vcl.OleServer, ExcelXP,
  Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroAnulaEliminaProd = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Panel5: TPanel;
    Label7: TLabel;
    chk_operador: TCheckBox;
    cbx_operador: TDBLookupComboBox;
    Panel1: TPanel;
    Label3: TLabel;
    chk_accion: TCheckBox;
    Button2: TButton;
    Button1: TButton;
    cbx_accion: TComboBox;
    dsOp: TDataSource;
    Panel2: TPanel;
    Label4: TLabel;
    chk_turno: TCheckBox;
    cb_turno: TComboBox;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    SaveDialog1: TSaveDialog;
    Excel: TExcelApplication;
    Panel4: TPanel;
    Label6: TLabel;
    chk_ope_ejecuta: TCheckBox;
    cbx_op_ejecuta: TDBLookupComboBox;
    dsOpAcciona: TDataSource;
    qOp: TADOQuery;
    qOpAcciona: TADOQuery;
    procedure FormCreate(Sender: TObject);
    procedure chk_operadorClick(Sender: TObject);
    procedure chk_accionClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure chk_turnoClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure chk_ope_ejecutaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroAnulaEliminaProd: TFrmFiltroAnulaEliminaProd;

implementation

uses UFrmRptAnulaEliminaProd, DmBD, UfrmFirma;

{$R *.dfm}

procedure TFrmFiltroAnulaEliminaProd.Button1Click(Sender: TObject);
var
  FiltroFechas,FiltroOperador,FiltroAccion:string;
  s:String;
  Observacion,IdMesa,IdTurno,IdOperador,IdOpe:string;
  NombreOp,OrigenData:string;
  Fecha:string;
  FiltroTipoAccion,FiltroTurno:string;
  FiltroOperadorEjecuta:string;

  {Variables para Exportacion}
  Hoja:_WorkSheet;
  color:OleVariant;
  NombreLocal,DireccionLocal,TelefonoLocal:string;
  Fila:integer;
  DestinoFile,NombreFamilia,Fechas:string;
  s_excel:string;
  GeneroArchivo:Boolean;
  TotalCant,TotalFinal:real;
  {-}
begin
  {
     Se modifica todo este reporte, ya que se totalizara, segun reuion de
     prioridades

     08/06/2020
     by A.N.
  }
  FormatSettings.DateSeparator := '-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  Application.CreateForm(TFrmRptAnulaEliminaProd,FrmRptAnulaEliminaProd);

  FiltroFechas:='';
  FiltroOperador:='';
  FiltroTipoAccion:='';
  FiltroTurno:='';
  FiltroOperadorEjecuta:='';

  if chk_fecha.Checked then begin
    FiltroFechas:=' and pa.fecha>='''+DateToStr(Desde.DateTime)+''' and pa.fecha<='''+DateToStr(Hasta.DateTime)+''' ';
    FormatSettings.ShortDateFormat:='dd-mm-yyyy';
    FrmRptAnulaEliminaProd.desde.Caption:=DateToStr(Desde.DateTime);
    FrmRptAnulaEliminaProd.hasta.Caption:=DateToStr(Hasta.DateTime);
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';
  end;

  if chk_turno.Checked then begin
    if cb_turno.Text = '' then begin
       ShowMessage('Debe seleccioanar el turno');
       Exit;
    end;

    FiltroTurno:=' and pa.id_turno='+cb_turno.Text;
    FrmRptAnulaEliminaProd.Turno.Caption:='Turno: '+cb_turno.Text;
  end;

  if chk_operador.Checked then begin
    if cbx_operador.Text = '' then begin
       ShowMessage('Debe seleccioanar un operador');
       Exit;
    end;

    FiltroOperador:=' and pa.id_operador='+IntToStr(cbx_operador.KeyValue);
  end;

  if chk_ope_ejecuta.Checked then begin
    if cbx_op_ejecuta.Text = '' then begin
       ShowMessage('Debe seleccioanar un operador');
       Exit;
    end;

    FiltroOperadorEjecuta:=' and pa.id_operador_autoriza='+IntToStr(cbx_op_ejecuta.KeyValue);
  end;

  if chk_accion.Checked then begin
    if cbx_accion.Text = '' then begin
       ShowMessage('Debe seleccioanar el tipo de acción');
       Exit;
    end;

    FiltroTipoAccion:=' and pa.tipo_accion='''+cbx_accion.Text+''' ';
  end;

  s:='select pa.id_mesa, pa.id_producto, p.descripcion as [NombreProducto], pa.tipo_accion, pa.id_razon,'
      +'r.descripcion as [Razon], pa.id_operador, o.nombre as [Selecciona], pa.id_operador_autoriza,'
      +'b.nombre as [Autoriza], pa.NMESA, convert(varchar,pa.hora_digitado,8) as [hora_digitado], convert(varchar,pa.hora,8) as [HoraAccion], pa.cantidad,'
      +'pa.preciounit, pa.id_turno, (pa.cantidad*pa.preciounit) as total '
      +'from pedido_anul pa, producto p, razones r, operador o, operador b '
      +'where pa.id_producto=p.id_producto and pa.id_razon=r.id_razon '
      +'and pa.id_operador=o.id_operador and pa.id_operador_autoriza=b.id_operador '
      +FiltroFechas
      +FiltroTipoAccion
      +FiltroTurno
      +FiltroOperador
      +FiltroOperadorEjecuta
      +' order by id_mesa,tipo_accion';

  s_excel:=s;
  FrmRptAnulaEliminaProd.ADOQuery1.Close;
  FrmRptAnulaEliminaProd.ADOQuery1.SQL.Clear;
  FrmRptAnulaEliminaProd.ADOQuery1.SQL.Add(s);
  FrmRptAnulaEliminaProd.ADOQuery1.Open;

  if FrmRptAnulaEliminaProd.ADOQuery1.Eof then
      ShowMessage('No existen datos para mostrar')
  else begin
        if chk_excel.Checked then begin
            s:='select nombre, direccion,telefono from conf_sistema';
            PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');
            NombreLocal:=ModuloBD.Q1.fieldbyname('nombre').asstring;
            DireccionLocal:=ModuloBD.Q1.fieldbyname('direccion').asstring;
            TelefonoLocal:=ModuloBD.Q1.fieldbyname('telefono').asstring;

            //Lo primero que hacemos antes de salir es guardarlo
            FormatSettings.ShortDateFormat:='yyyymmdd';
            Fechas:=DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);
            SaveDialog1.FileName:='AnulacionEliminacionProductos'+Fechas+'.xls';
            if SaveDialog1.Execute then begin
              DestinoFile:=SaveDialog1.FileName;
              GeneroArchivo:=True;
            end
            else
               GeneroArchivo:=False;

            if GeneroArchivo then begin
                FormatSettings.ShortDateFormat:='dd-mm-yyyy';
                Fechas:=DateToStr(desde.DateTime)+' al '+DateToStr(hasta.DateTime);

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
                Hoja.Name := 'Anulacion y Eliminacion';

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
                Hoja.Cells.Item[6, 1] := 'REPORTE ANULACION / ELIMINACION DE PRODUCTOS';
                Hoja.Range['A6','M6'].Font.Bold := True;
                Hoja.Range['A6','M6'].Font.Color := clBlack;
                Hoja.Range['A6','M6'].MergeCells := True;
                Hoja.Range['A6','M6'].Borders.Color := clBlack;
                Hoja.Range['A6','M6'].Interior.Color := clMoneyGreen;
                Hoja.Range['A6','M6'].HorizontalAlignment := xlCenter;

                //ENCABEZADOS DE LOS DATOS
                Hoja.Cells.Item[7, 1] := 'Nº Cta';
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

                Hoja.Cells.Item[7, 3] := 'Producto';
                Hoja.Range['C7','C7'].Font.Bold := True;
                Hoja.Range['C7','C7'].Font.Color := clBlack;
                Hoja.Range['C7','C7'].Borders.Color := clBlack;
                Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
                Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;
                Hoja.Range['C7','C7'].WrapText := True;

                Hoja.Cells.Item[7, 4] := 'Tipo acción';
                Hoja.Range['D7','D7'].Font.Bold := True;
                Hoja.Range['D7','D7'].Font.Color := clBlack;
                Hoja.Range['D7','D7'].Borders.Color := clBlack;
                Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
                Hoja.Range['D7','D7'].WrapText := True;

                Hoja.Cells.Item[7, 5] := 'Razón';
                Hoja.Range['E7','E7'].Font.Bold := True;
                Hoja.Range['E7','E7'].Font.Color := clBlack;
                Hoja.Range['E7','E7'].Borders.Color := clBlack;
                Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
                Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
                Hoja.Range['E7','E7'].WrapText := True;

                Hoja.Cells.Item[7, 6] := 'Digitado por:';
                Hoja.Range['F7','F7'].Font.Bold := True;
                Hoja.Range['F7','F7'].Font.Color := clBlack;
                Hoja.Range['F7','F7'].Borders.Color := clBlack;
                Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
                Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
                Hoja.Range['F7','F7'].WrapText := True;

                Hoja.Cells.Item[7, 7] := 'Anulado por:';
                Hoja.Range['G7','G7'].Font.Bold := True;
                Hoja.Range['G7','G7'].Font.Color := clBlack;
                Hoja.Range['G7','G7'].Borders.Color := clBlack;
                Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
                Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
                Hoja.Range['G7','G7'].WrapText := True;

                Hoja.Cells.Item[7, 8] := 'Nº Mesa';
                Hoja.Range['H7','H7'].Font.Bold := True;
                Hoja.Range['H7','H7'].Font.Color := clBlack;
                Hoja.Range['H7','H7'].Borders.Color := clBlack;
                Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
                Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
                Hoja.Range['H7','H7'].WrapText := True;

                Hoja.Cells.Item[7, 9] := 'Hora digitado';
                Hoja.Range['I7','I7'].Font.Bold := True;
                Hoja.Range['I7','I7'].Font.Color := clBlack;
                Hoja.Range['I7','I7'].Borders.Color := clBlack;
                Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
                Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
                Hoja.Range['I7','I7'].WrapText := True;

                Hoja.Cells.Item[7, 10] := 'Hora acción';
                Hoja.Range['J7','J7'].Font.Bold := True;
                Hoja.Range['J7','J7'].Font.Color := clBlack;
                Hoja.Range['J7','J7'].Borders.Color := clBlack;
                Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
                Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
                Hoja.Range['J7','J7'].WrapText := True;

                Hoja.Cells.Item[7, 11] := 'Cantidad';
                Hoja.Range['K7','K7'].Font.Bold := True;
                Hoja.Range['K7','K7'].Font.Color := clBlack;
                Hoja.Range['K7','K7'].Borders.Color := clBlack;
                Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
                Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
                Hoja.Range['K7','K7'].WrapText := True;

                Hoja.Cells.Item[7, 12] := 'Precio Unitario';
                Hoja.Range['L7','L7'].Font.Bold := True;
                Hoja.Range['L7','L7'].Font.Color := clBlack;
                Hoja.Range['L7','L7'].Borders.Color := clBlack;
                Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
                Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;
                Hoja.Range['L7','L7'].WrapText := True;

                Hoja.Cells.Item[7, 13] := 'Total';
                Hoja.Range['M7','M7'].Font.Bold := True;
                Hoja.Range['M7','M7'].Font.Color := clBlack;
                Hoja.Range['M7','M7'].Borders.Color := clBlack;
                Hoja.Range['M7','M7'].Interior.Color := clMoneyGreen;
                Hoja.Range['M7','M7'].HorizontalAlignment := xlCenter;
                Hoja.Range['M7','M7'].WrapText := True;


                //Determinamos los anchos de columnas
                Hoja.Range['A1','A1'].ColumnWidth:=  8;  {1}
                Hoja.Range['B1','B1'].ColumnWidth:=  9; {2}
                Hoja.Range['C1','C1'].ColumnWidth:= 40; {3}
                Hoja.Range['D1','D1'].ColumnWidth:= 11; {4}
                Hoja.Range['E1','E1'].ColumnWidth:= 30; {5}
                Hoja.Range['F1','F1'].ColumnWidth:= 35; {6}
                Hoja.Range['G1','G1'].ColumnWidth:= 35; {7}
                Hoja.Range['H1','H1'].ColumnWidth:=  9; {8}
                Hoja.Range['I1','I1'].ColumnWidth:=  9; {9}
                Hoja.Range['J1','J1'].ColumnWidth:=  9; {10}
                Hoja.Range['K1','K1'].ColumnWidth:=  9;  {11}
                Hoja.Range['L1','L1'].ColumnWidth:= 10; {12}
                Hoja.Range['M1','M1'].ColumnWidth:= 10; {13}

                ModuloBD.Q1.Close;
                ModuloBD.Q1.SQL.Clear;
                ModuloBD.Q1.SQL.Add(s_excel);
                ModuloBD.Q1.Open;

                Fila:=8;
                TotalCant:=0;
                TotalFinal:=0;
                while Not(ModuloBD.Q1.Eof) do begin
                   if (fila mod 2)=0 then
                      color:=clWhite
                   else
                      color:=clSilver;

                   TotalCant:=ModuloBD.Q1.FieldByName('cantidad').AsFloat + TotalCant;
                   TotalFinal:=ModuloBD.Q1.FieldByName('total').AsFloat + TotalFinal;

                   Hoja.Cells.Item[fila, 1] := ModuloBD.Q1.FieldByName('id_mesa').AsString;
                   Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 2] := ModuloBD.Q1.FieldByName('id_producto').AsString;
                   Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 3] := ModuloBD.Q1.FieldByName('nombreproducto').AsString;
                   Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 4] := ModuloBD.Q1.FieldByName('tipo_accion').AsString;
                   Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 5] := ModuloBD.Q1.FieldByName('razon').AsString;
                   Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 6] := ModuloBD.Q1.FieldByName('selecciona').AsString;
                   Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 7] := ModuloBD.Q1.FieldByName('autoriza').AsString;
                   Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 8] := ModuloBD.Q1.FieldByName('nmesa').AsString;
                   Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 9] := ModuloBD.Q1.FieldByName('hora_digitado').AsString;
                   Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 10] := ModuloBD.Q1.FieldByName('horaaccion').AsString;
                   Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 11] := ModuloBD.Q1.FieldByName('cantidad').AsString;
                   Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 12] := ModuloBD.Q1.FieldByName('preciounit').AsString;
                   Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 13] := ModuloBD.Q1.FieldByName('total').AsString;
                   Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;

                   ModuloBD.Q1.Next;
                   Fila:=Fila+1;
                end;
                Hoja.Cells.Item[fila, 8] := 'TOTALES';
                Hoja.Range['H'+inttostr(fila),'J'+inttostr(fila)].MergeCells := True;
                Hoja.Range['H'+inttostr(fila),'J'+inttostr(fila)].HorizontalAlignment:=xlLeft;
                Hoja.Cells.Item[fila, 11] := FloatToStr(TotalCant);
                Hoja.Cells.Item[fila, 13] := FloatToStr(TotalFinal);

                Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                             EmptyParam, EmptyParam, EmptyParam,
                                             EmptyParam, EmptyParam, xlNoChange,
                                             EmptyParam, EmptyParam, EmptyParam,
                                             EmptyParam, EmptyParam, 0);
                Excel.Quit;
                Excel.Disconnect;
            end;
        end;

        FrmRptAnulaEliminaProd.qrpt_AnulaElimina.Preview;

//        qrc_AnuEliProd.Preview;

  end;

end;

procedure TFrmFiltroAnulaEliminaProd.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroAnulaEliminaProd.chk_accionClick(Sender: TObject);
begin
  if chk_accion.Checked then
      cbx_accion.Enabled:=True
  else
      cbx_accion.Enabled:=False;
end;

procedure TFrmFiltroAnulaEliminaProd.chk_operadorClick(Sender: TObject);
begin
  if chk_operador.Checked then
      cbx_operador.Enabled:=True
  else
      cbx_operador.Enabled:=False;
end;

procedure TFrmFiltroAnulaEliminaProd.chk_ope_ejecutaClick(Sender: TObject);
begin
  if chk_ope_ejecuta.Checked then
     cbx_op_ejecuta.Enabled:=True
  else
     cbx_op_ejecuta.Enabled:=False;
end;

procedure TFrmFiltroAnulaEliminaProd.chk_turnoClick(Sender: TObject);
begin
  if chk_turno.Checked then
     cb_turno.Enabled:=True
  else
     cb_turno.Enabled:=False;
end;

procedure TFrmFiltroAnulaEliminaProd.FormCreate(Sender: TObject);
begin
    Desde.DateTime:=Date;
    Hasta.DateTime:=Date;
end;

procedure TFrmFiltroAnulaEliminaProd.hastaExit(Sender: TObject);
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
       Showmessage('La fecha ''hasta'' no puede ser menor que la fecha ''desde''');
       hasta.SetFocus;
   end;
end;

end.
