unit Ufrmfiltroformapago;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, ExtCtrls,ufrmrptformapago, DBCtrls, Db, DBTables,decgral,
  Vcl.OleServer, ExcelXP, Shared, System.Variants;

type
  TFrmFiltroFormaPago = class(TForm)
    Panel1: TPanel;
    CheckBox1: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    GroupBox1: TGroupBox;
    Historicos: TRadioButton;
    Actuales: TRadioButton;
    Label1: TLabel;
    Label2: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Panel4: TPanel;
    Label4: TLabel;
    CheckBox2: TCheckBox;
    DBTipo: TDBLookupComboBox;
    DataSource1: TDataSource;
    TipoPago: TTable;
    TipoPagoId_TipoPago: TIntegerField;
    TipoPagoNombre: TStringField;
    TipoPagoDescripcion: TStringField;
    TipoPagoValor: TFloatField;
    TipoPagoPrioridad: TIntegerField;
    TipoPagoFactor: TSmallintField;
    TipoPagoId_Propina: TIntegerField;
    GroupBox2: TGroupBox;
    rbExtendido: TRadioButton;
    rbResumen: TRadioButton;
    Panel2: TPanel;
    cbx_turno: TDBLookupComboBox;
    chk_turno: TCheckBox;
    Query1: TQuery;
    DataSource2: TDataSource;
    Panel3: TPanel;
    Label3: TLabel;
    chk_caja: TCheckBox;
    cbx_caja: TDBLookupComboBox;
    qCajas: TQuery;
    dsCajas: TDataSource;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    Q2: TQuery;
    Excel: TExcelApplication;
    Q1: TQuery;
    SaveDialog1: TSaveDialog;
    procedure Button2Click(Sender: TObject);
    procedure ActualesClick(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure HistoricosClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure chk_turnoClick(Sender: TObject);
    procedure chk_cajaClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroFormaPago: TFrmFiltroFormaPago;
implementation

uses UfrmrptFormaPagoResumen;

{$R *.DFM}

procedure TFrmFiltroFormaPago.Button2Click(Sender: TObject);
begin
  close;
end;

procedure TFrmFiltroFormaPago.ActualesClick(Sender: TObject);
begin
  desde.Enabled:=false;
  hasta.Enabled:=false;
  CheckBox1.Enabled:=false;
  CheckBox1.Checked:=false;
end;

procedure TFrmFiltroFormaPago.CheckBox1Click(Sender: TObject);
begin
  desde.Enabled:=CheckBox1.Checked;
  hasta.Enabled:=CheckBox1.Checked;
end;

procedure TFrmFiltroFormaPago.HistoricosClick(Sender: TObject);
begin
  CheckBox1.Enabled:=true;
end;

procedure TFrmFiltroFormaPago.Button1Click(Sender: TObject);
var
    fecha,sql,Check2,Check:string;
    turno:string;
    FiltroCaja:string;
    s,s_resumen,s_extendido:string;

    {Variables para Exportacion}
    Hoja:_WorkSheet;
    color:OleVariant;
    NombreLocal,DireccionLocal,TelefonoLocal:string;
    Fila:integer;
    DestinoFile,NombreFamilia,Fechas:string;
    ExisteExportacion:Boolean;
    GeneroArchivo:Boolean;
   {-}
begin
  Application.CreateForm(TfrmRptFormaPagoResumen,frmRptFormaPagoResumen);
  turno:='';

  if chk_turno.Checked then begin
     if cbx_turno.text = '' then begin
       ShowMessage('Debe seleccionar el turno.');
       Exit;
     end;


      turno:=' and f.id_turno='+IntToStr(cbx_turno.KeyValue)+' ';
      frmRptFormaPagoResumen.Lbl_Turno.Caption:='Turno: '+IntToStr(cbx_turno.KeyValue);
      frmRptFormaPago.Lbl_Turno.Caption:='Turno: '+IntToStr(cbx_turno.KeyValue);
   end
   else begin
          frmRptFormaPagoResumen.Lbl_Turno.Caption:='Turno: TODOS';
          frmRptFormaPago.Lbl_Turno.Caption:='Turno: TODOS';
   end;

   FiltroCaja:='';
   if chk_caja.Checked then begin
      if Trim(cbx_caja.Text) = '' then begin
         ShowMessage('Debe seleccionar un nombre de Caja');
         Exit;
      end;

      FiltroCaja:=' and upper(nombre_caja)="'+UpperCase(cbx_caja.Text)+'" ';
   end;

   if CheckBox2.Checked then begin
     if DbTipo.Text = '' then begin
        ShowMessage('Debe seleccionar una forma de pago');
        Exit;
     end;
   end;

  ExisteExportacion:=False;

  If rbExtendido.Checked then begin
             fecha:='';
             sql:='';
             Check2:='';
             Check:='';
             frmRptFormaPago.periodo.caption:='';
             if CheckBox1.Checked then begin
                  FormatSettings.ShortDateFormat:='MM/DD/YYYY';
                  fecha:=' and fecha>="'+FechaBD(desde.Date)+'" and fecha<="'+FechaBD(hasta.Date)+'" ';
                  FormatSettings.ShortDateFormat:='DD/MM/YYYY';
                  frmRptFormaPago.periodo.caption:='Periodo: '+FechaCH(desde.Date)+' - '+FEchaCH(hasta.Date);
             end;

             if (Checkbox2.Checked=True) then
                 Check2:=' and  t.Id_TipoPago='+IntToStr(TipoPagoId_TipoPago.Value)+ ' ';

             if Historicos.Checked then begin
                  if Check2='' then
                      sql:='select * '+
                               'from fpago_mesahist f, Tipo_Pago t '+
                               'where f.Id_TipoPago=t.Id_TipoPago'
                               +fecha
                               +turno
                               +FiltroCaja
                               +' order by f.fecha,f.id_tipopago'
                  else
                      sql:='select * '+
                               'from fpago_mesahist f, Tipo_Pago t '+
                               'where f.Id_TipoPago=t.Id_TipoPago'
                               + fecha
                               + check2
                               +turno
                               +FiltroCaja
                               +' order by f.fecha,f.id_tipopago';

                  frmRptFormaPago.Fecha.Enabled:=true;
                  frmRptFormaPago.LFecha.Enabled:=true;
             end
             else begin
                    if Check2='' then
                         sql:='select * '+
                                 'from fpago_mesa f, Tipo_Pago t '+
                                 'where f.Id_TipoPago=t.Id_TipoPago'
                                 + fecha
                                 +FiltroCaja
                                 +' order by f.id_tipopago'
                    else
                         sql:='select * '+
                                 'from fpago_mesa f, Tipo_Pago t '+
                                 'where f.Id_TipoPago=t.Id_TipoPago'
                                 + fecha
                                 + check2
                                 +FiltroCaja
                                 +' order by f.id_tipopago';

                    frmRptFormaPago.Fecha.Enabled:=false;
                    frmRptFormaPago.LFecha.Enabled:=false;
             end;


             s_extendido:=sql;
             frmRptFormaPago.Query1.sql.Clear;
             frmRptFormaPago.Query1.sql.Add(sql);
             frmRptFormaPago.Query1.open;

             if frmRptFormaPago.Query1.Eof then
                 ShowMessage('No hay Datos')
             else begin
                    frmRptFormaPago.QuickRep1.Preview;
                    ExisteExportacion:=True;
             end;

  end
  else begin // arriba es extendido.. abajo es resumen.
         fecha:='';
         sql:='';
         Check2:='';
         Check:='';
         frmRptFormaPagoResumen.periodo.caption:='';

         if CheckBox1.Checked then begin
                   FormatSettings.ShortDateFormat:='MM/DD/YYYY';
                   fecha:=' and fecha>="'+FechaBD(desde.Date)+'" and fecha<="'+FechaBD(hasta.Date)+'" ';
                   FormatSettings.ShortDateFormat:='DD/MM/YYYY';
                   frmRptFormaPagoResumen.periodo.caption:='Periodo: '+FechaCH(desde.Date)+' - '+FEchaCH(hasta.Date);
         end;

         if (Checkbox2.Checked=True) then
            Check2:=' and  t.Id_TipoPago='+IntToStr(TipoPagoId_TipoPago.Value)+ ' ';

         if Historicos.Checked then begin
             if Check2='' then
                sql:='select nombre,tipo_pago,sum(monto) as suma, f.infopago  '
                       +'from fpago_mesahist f, Tipo_Pago t '
                       +'where f.Id_TipoPago=t.Id_TipoPago '
                       +fecha
                       +turno
                       +FiltroCaja
                       +' group by nombre,tipo_pago,infopago '
                       +' order by nombre '
             else
                sql:='select nombre,tipo_pago,sum(monto) as suma, f.infopago  '
                       +'from fpago_mesahist f, Tipo_Pago t '
                       +'where f.Id_TipoPago=t.Id_TipoPago '
                       +fecha
                       +check2
                       +turno
                       +FiltroCaja
                       +' group by nombre,tipo_pago,infopago '
                       +' order by nombre ';
         end
         else begin
                if Check2='' then
                   sql:='select nombre,tipo_pago,sum(monto) as suma, f.infopago  '
                          +'from fpago_mesa f, Tipo_Pago t '
                          +'where f.Id_TipoPago=t.Id_TipoPago '
                          +fecha
                          +turno
                          +FiltroCaja
                          +' group by nombre,tipo_pago,infopago '
                          +' order by nombre '
                else
                   sql:='select nombre,tipo_pago,sum(monto) as suma, f.infopago  '
                          +'from fpago_mesa f, Tipo_Pago t '
                          +'where f.Id_TipoPago=t.Id_TipoPago '
                          +fecha
                          +check2
                          +turno
                          +FiltroCaja
                          +' group by nombre,tipo_pago,infopago '
                          +' order by nombre ';
         end;

         s_resumen:=sql;
         frmRptFormaPagoResumen.Query1.sql.Clear;
         frmRptFormaPagoResumen.Query1.sql.Add(sql);
         frmRptFormaPagoResumen.Query1.open;
         if frmRptFormaPagoResumen.Query1.Eof then
            ShowMessage('No hay Datos')
         else begin
               frmRptFormaPagoResumen.QR1.Preview;
               ExisteExportacion:=True;
         end;

         frmRptFormaPagoResumen.Destroy;
  end;

  if (chk_excel.Checked) and (ExisteExportacion) then begin
      s:='select nombre, direccion,telefono from conf_sistema';
      PQuery(Q1,s,'o','seleccionando datos del local');
      NombreLocal:=Q1.fieldbyname('nombre').asstring;
      DireccionLocal:=Q1.fieldbyname('direccion').asstring;
      TelefonoLocal:=Q1.fieldbyname('telefono').asstring;

      //Lo primero que hacemos antes de salir es guardarlo
      FormatSettings.ShortDateFormat:='yyyymmdd';
      Fechas:=DatetoStr(Desde.DateTime)+'_'+DateToStr(Hasta.DateTime);
      SaveDialog1.FileName:='FormasPago_'+Fechas+'.xls';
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
            Hoja.Name := 'Formas de Pago';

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

            {
              Aqui ver si es extendido o resumen
            }
            If rbExtendido.Checked then begin
              //TITULO DEL REPORTE
              Hoja.Cells.Item[6, 1] := 'FORMAS DE PAGO EXTENDIDO';
              Hoja.Range['A6','E6'].Font.Bold := True;
              Hoja.Range['A6','E6'].Font.Color := clBlack;
              Hoja.Range['A6','E6'].MergeCells := True;
              Hoja.Range['A6','E6'].Borders.Color := clBlack;
              Hoja.Range['A6','E6'].Interior.Color := clMoneyGreen;
              Hoja.Range['A6','E6'].HorizontalAlignment := xlCenter;

              //ENCABEZADOS DE LOS DATOS
              Hoja.Cells.Item[7, 1] := 'Nº CUENTA';
              Hoja.Range['A7','A7'].Font.Bold := True;
              Hoja.Range['A7','A7'].Font.Color := clBlack;
              Hoja.Range['A7','A7'].Borders.Color := clBlack;
              Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
              Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
              Hoja.Range['A7','A7'].WrapText := True;

              Hoja.Cells.Item[7, 2] := 'FECHA';
              Hoja.Range['B7','B7'].Font.Bold := True;
              Hoja.Range['B7','B7'].Font.Color := clBlack;
              Hoja.Range['B7','B7'].Borders.Color := clBlack;
              Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
              Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
              Hoja.Range['B7','B7'].WrapText := True;

              Hoja.Cells.Item[7, 3] := 'FORMA DE PAGO';
              Hoja.Range['C7','C7'].Font.Bold := True;
              Hoja.Range['C7','C7'].Font.Color := clBlack;
              Hoja.Range['C7','C7'].Borders.Color := clBlack;
              Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
              Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

              Hoja.Cells.Item[7, 4] := 'BOTON DEL PDV';
              Hoja.Range['D7','D7'].Font.Bold := True;
              Hoja.Range['D7','D7'].Font.Color := clBlack;
              Hoja.Range['D7','D7'].Borders.Color := clBlack;
              Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
              Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
              Hoja.Range['D7','D7'].WrapText := True;

              Hoja.Cells.Item[7, 5] := 'MONTO';
              Hoja.Range['E7','E7'].Font.Bold := True;
              Hoja.Range['E7','E7'].Font.Color := clBlack;
              Hoja.Range['E7','E7'].Borders.Color := clBlack;
              Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
              Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
              Hoja.Range['E7','E7'].WrapText := True;

              //Determinamos los anchos de columnas
              Hoja.Range['A1','A1'].ColumnWidth:= 10;   {1}
              Hoja.Range['B1','B1'].ColumnWidth:= 11;   {2}
              Hoja.Range['C1','C1'].ColumnWidth:= 20;   {3}
              Hoja.Range['D1','D1'].ColumnWidth:= 25;   {4}
              Hoja.Range['E1','E1'].ColumnWidth:= 12;   {5}


              PQuery(Q1,s_extendido,'o','');
              Fila:=8;
              while Not(Q1.Eof) do begin
                 if (fila mod 2)=0 then
                    color:=clWhite
                 else
                    color:=clSilver;

                 Hoja.Cells.Item[fila, 1] := Q1.FieldByName('id_mesa').AsString;
                 Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                 Hoja.Cells.Item[fila, 2] := Q1.FieldByName('fecha').AsString;
                 Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                 Hoja.Cells.Item[fila, 3] := Q1.FieldByName('nombre').AsString;
                 Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                 Hoja.Cells.Item[fila, 4] := Q1.FieldByName('tipo_pago').AsString;
                 Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                 Hoja.Cells.Item[fila, 5] := Q1.FieldByName('monto').AsString;
                 Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;


                 Q1.Next;
                 Fila:=Fila+1;
              end;
            end
            else begin
              //TITULO DEL REPORTE
              Hoja.Cells.Item[6, 1] := 'FORMAS DE PAGO RESUMEN';
              Hoja.Range['A6','D6'].Font.Bold := True;
              Hoja.Range['A6','D6'].Font.Color := clBlack;
              Hoja.Range['A6','D6'].MergeCells := True;
              Hoja.Range['A6','D6'].Borders.Color := clBlack;
              Hoja.Range['A6','D6'].Interior.Color := clMoneyGreen;
              Hoja.Range['A6','D6'].HorizontalAlignment := xlCenter;

              //ENCABEZADOS DE LOS DATOS
              Hoja.Cells.Item[7, 1] := 'FORMA DE PAGO';
              Hoja.Range['A7','A7'].Font.Bold := True;
              Hoja.Range['A7','A7'].Font.Color := clBlack;
              Hoja.Range['A7','A7'].Borders.Color := clBlack;
              Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
              Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
              Hoja.Range['A7','A7'].WrapText := True;

              Hoja.Cells.Item[7, 2] := 'BOTON DEL PDV';
              Hoja.Range['B7','B7'].Font.Bold := True;
              Hoja.Range['B7','B7'].Font.Color := clBlack;
              Hoja.Range['B7','B7'].Borders.Color := clBlack;
              Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
              Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
              Hoja.Range['B7','B7'].WrapText := True;

              Hoja.Cells.Item[7, 3] := 'MONTO';
              Hoja.Range['C7','C7'].Font.Bold := True;
              Hoja.Range['C7','C7'].Font.Color := clBlack;
              Hoja.Range['C7','C7'].Borders.Color := clBlack;
              Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
              Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

              Hoja.Cells.Item[7, 4] := 'DESCRIPCION';
              Hoja.Range['D7','D7'].Font.Bold := True;
              Hoja.Range['D7','D7'].Font.Color := clBlack;
              Hoja.Range['D7','D7'].Borders.Color := clBlack;
              Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
              Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
              Hoja.Range['D7','D7'].WrapText := True;

              //Determinamos los anchos de columnas
              Hoja.Range['A1','A1'].ColumnWidth:= 20;   {1}
              Hoja.Range['B1','B1'].ColumnWidth:= 25;   {2}
              Hoja.Range['C1','C1'].ColumnWidth:= 12;   {3}
              Hoja.Range['D1','D1'].ColumnWidth:= 40;   {4}


              PQuery(Q1,s_resumen,'o','');
              Fila:=8;
              while Not(Q1.Eof) do begin
                 if (fila mod 2)=0 then
                    color:=clWhite
                 else
                    color:=clSilver;

                 Hoja.Cells.Item[fila, 1] := Q1.FieldByName('nombre').AsString;
                 Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                 Hoja.Cells.Item[fila, 2] := Q1.FieldByName('tipo_pago').AsString;
                 Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                 Hoja.Cells.Item[fila, 3] := Q1.FieldByName('suma').AsString;
                 Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                 Hoja.Cells.Item[fila, 4] := Q1.FieldByName('infopago').AsString;
                 Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;


                 Q1.Next;
                 Fila:=Fila+1;
              end;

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


end;

procedure TFrmFiltroFormaPago.FormShow(Sender: TObject);
begin
   Application.CreateForm(TFrmrptFormapago,FrmrptFormapago);
   TipoPago.Open;
   Desde.Date:=Date;
   Hasta.Date:=Date;
end;

procedure TFrmFiltroFormaPago.hastaExit(Sender: TObject);
var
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

procedure TFrmFiltroFormaPago.CheckBox2Click(Sender: TObject);
begin
  if CheckBox2.Checked then
    DBTipo.Enabled:=True
  else
    DBTipo.Enabled:=False;
end;

procedure TFrmFiltroFormaPago.chk_cajaClick(Sender: TObject);
begin
  if chk_caja.Checked then
     cbx_caja.Enabled:=True
  else
     cbx_caja.Enabled:=False;
end;

procedure TFrmFiltroFormaPago.chk_turnoClick(Sender: TObject);
begin
    if chk_turno.Checked then
        cbx_turno.Enabled:=True
    else
        cbx_turno.Enabled:=False;
end;

end.
