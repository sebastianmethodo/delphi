unit UFrmFiltroRepartidores;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, ComCtrls, ExtCtrls, DB, DBTables, Vcl.OleServer,
  ExcelXP, Shared;

type
  TFrmFiltroRepartidores = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fechas: TCheckBox;
    Panel7: TPanel;
    Label9: TLabel;
    chk_operador: TCheckBox;
    cbx_operador: TDBLookupComboBox;
    Button1: TButton;
    Button2: TButton;
    DataSource1: TDataSource;
    Query1: TQuery;
    Panel1: TPanel;
    Label3: TLabel;
    chk_comuna: TCheckBox;
    cbx_comuna: TDBLookupComboBox;
    Query2: TQuery;
    DataSource2: TDataSource;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    SaveDialog1: TSaveDialog;
    Excel2: TExcelApplication;
    Q1: TQuery;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_operadorClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure chk_comunaClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroRepartidores: TFrmFiltroRepartidores;

implementation

uses UFrmRptRepartidores;

{$R *.dfm}

procedure TFrmFiltroRepartidores.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroRepartidores.FormCreate(Sender: TObject);
begin
    desde.Date:=Date;
    hasta.Date:=Date;
end;

procedure TFrmFiltroRepartidores.hastaExit(Sender: TObject);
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

procedure TFrmFiltroRepartidores.chk_comunaClick(Sender: TObject);
begin
   if chk_comuna.Checked then
      cbx_comuna.Enabled:=True
   else
      cbx_comuna.Enabled:=False;
end;

procedure TFrmFiltroRepartidores.chk_operadorClick(Sender: TObject);
begin
  if chk_operador.Checked then
      cbx_operador.Enabled:=True
  else
      cbx_operador.Enabled:=False;
end;

procedure TFrmFiltroRepartidores.Button1Click(Sender: TObject);
Var
   FiltroFechas,FiltroOp:string;
   FiltroComuna:string;
   s:string;

   {Variables para Exportacion}
   Hoja:_WorkSheet;
   color:OleVariant;
   NombreLocal,DireccionLocal,TelefonoLocal:string;
   Fila:integer;
   DestinoFile,NombreFamilia,Fechas:string;
   TotalVenta,TotalCosto:real;
   TotalCostoProducto,TotalVentaProducto:real;
   PorcenVtaTotal,PorcenCostoTotal,PorcenMargen:real;
   SumaCostos,SumaCantVenta:real;
   SumaTotalCosto,SumaTotalVenta:real;
   SumaPorcentVenta,SumaPorcentCosto:real;
   TotalFinalCosto,TotalFinalCantVenta:real;
   TotalFinalTotCosto,TotalFinalTotVenta:real;
   TotalFinalPorcentVenta,TotalFinalPorcentCosto:real;
   GeneroArchivo:Boolean;
   TotalMargen,SumaMargen:real;
   {-}

begin
    FormatSettings.DateSeparator:='-';
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    FiltroFechas:='';
    FiltroOp:='';
    FiltroComuna:='';

    Application.CreateForm(TFrmRptRepartidores,FrmRptRepartidores);
    if chk_fechas.Checked then begin
        FormatSettings.ShortDateFormat:='dd-mm-yyyy';
        FrmRptRepartidores.Qrl_Fecha.Caption:='DE: '+DateToStr(desde.DateTime)+' HASTA: '+DateToStr(hasta.DateTime);
    end
    else begin
          ShowMessage('Debe seleccionar un rango de fechas');
          Exit;
    end;
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    if chk_operador.Checked then begin
        if cbx_operador.KeyValue = -1 then begin
            showMessage('Debe selecionar un operador');
            Exit;
        end;

        FiltroOp:=' and do.repartidor='+IntToStr(cbx_operador.KeyValue);
    end;

    if chk_comuna.Checked then begin
       if cbx_comuna.Text = '' then begin
          ShowMessage('Debe seleccionar una comuna');
          Exit;
       end;

       s:='select ciu_sec_codigo from ciudad where id='+IntToStr(cbx_comuna.KeyValue);
       PQuery(Q1,s,'o','');

       FiltroComuna:=' and dd.CIU_SEC_CODIGO="'+Q1.FieldByName('ciu_sec_codigo').AsString+'" ';
    end;

    {
       se modifica la quuery, ya que estaba basada en las tablas mesahist y fpago_mesahist
       eso estaba incorrecto.

       09/06/2020
       by A.N.
    }
    {s:='select do.id_destino, do.fecha, do.repartidor, do.hora, do.reparto, do.finalizada, o.nombre, dd.calle, dd.numero, '
        +'dd.depto, dd.block, do.id_mesa, m.abierta, m.tdocto, do.id_cliente, c.nombre as "nom_cliente", f.tipo_pago, '
        +'TIMEDIFF(do.finalizada, do.hora) as diferencia, dd.ciu_sec_codigo, cd.ciu_sec_nombre as "NombreComuna" '
        +'from mesahist m, clientes c, fpago_mesahist f, '
        +'deli_orden do LEFT JOIN operador o ON do.repartidor = o.id_operador '
        +'INNER JOIN deli_destino dd ON do.id_destino = dd.id_destino '
        +'INNER JOIN ciudad cd ON dd.ciu_sec_codigo = cd.ciu_sec_codigo '
        +'where m.id_mesa=do.id_mesa and do.id_cliente=c.id_cliente and do.id_mesa=f.id_mesa '
        +FiltroComuna
        +FiltroFechas
        +FiltroOp
        +' GROUP BY f.id_mesa '
        +' ORDER BY f.id_mesa,f.id_tipopago';
    }
    s:='select do.id_cliente, do.id_destino, do.id_mesa, do.fecha, do.hora, do.repartidor, do.reparto, do.finalizada, do.consumo, '
         +'TIMEDIFF(do.finalizada, do.hora) as diferencia, o.nombre as "nombre_repartidor", c.nombre as "cliente", dd.calle, dd.numero, '
         +'dd.depto, dd.ciu_sec_codigo, cd.ciu_sec_nombre '
         +'from deli_orden do LEFT JOIN operador o ON do.repartidor=o.id_operador '
         +'INNER JOIN clientes c ON do.id_cliente=c.id_cliente '
         +'INNER JOIN deli_destino dd ON do.id_destino=dd.id_destino '
         +'LEFT JOIN ciudad cd ON dd.ciu_sec_codigo = cd.ciu_sec_codigo '
         +'where do.fecha>="'+DateToStr(desde.DateTime)+'" '
         +'and do.fecha<="'+DateToStr(hasta.DateTime)+'" '
         +FiltroComuna
         +FiltroOp
         +' order by do.fecha, do.id_mesa';
    FrmRptRepartidores.Query1.Close;
    FrmRptRepartidores.Query1.SQL.Clear;
    FrmRptRepartidores.Query1.SQL.Add(s);
    FrmRptRepartidores.Query1.Open;

    If FrmRptRepartidores.Query1.Eof then
        ShowMessage('No existen datos que mostrar')
    else begin
          if chk_excel.Checked then begin
              s:='select nombre, direccion,telefono from conf_sistema';
              PQuery(Q1,s,'o','seleccionando datos del local');
              NombreLocal:=Q1.fieldbyname('nombre').asstring;
              DireccionLocal:=Q1.fieldbyname('direccion').asstring;
              TelefonoLocal:=Q1.fieldbyname('telefono').asstring;

              Q1.Close;
              Q1.SQL.Clear;
              Q1.SQL.Add(FrmRptRepartidores.query1.sql.text);
              Q1.Open;

              //Lo primero que hacemos antes de salir es guardarlo
              FormatSettings.ShortDateFormat:='yyyymmdd';
              Fechas:=DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);
              SaveDialog1.FileName:='Repartidores_Delivery_'+Fechas+'.xls';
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
                    Hoja.Name := 'Repartidores';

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

                    Hoja.Cells.Item[4, 1] := 'Fecha: '+Fechas;
                    Hoja.Range['A4','C4'].MergeCells := True;
                    Hoja.Range['A4','C4'].Font.Bold := True;
                    Hoja.Range['A4','C4'].Font.Color := clBlack;
                    Hoja.Range['A4','C4'].Borders.Color := clBlack;
                    Hoja.Range['A4','C4'].Interior.Color := clMoneyGreen;

                    //TITULO DEL REPORTE
                    Hoja.Cells.Item[6, 1] := 'REPARTIDORES DELIVERY';
                    Hoja.Range['A6','L6'].Font.Bold := True;
                    Hoja.Range['A6','L6'].Font.Color := clBlack;
                    Hoja.Range['A6','L6'].MergeCells := True;
                    Hoja.Range['A6','L6'].Borders.Color := clBlack;
                    Hoja.Range['A6','L6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A6','L6'].HorizontalAlignment := xlCenter;

                    //ENCABEZADOS DE LOS DATOS
                    Hoja.Cells.Item[7, 1] := 'Nombre Repartidor';
                    Hoja.Range['A7','A7'].Font.Bold := True;
                    Hoja.Range['A7','A7'].Font.Color := clBlack;
                    Hoja.Range['A7','A7'].Borders.Color := clBlack;
                    Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[7, 2] := 'Fecha';
                    Hoja.Range['B7','B7'].Font.Bold := True;
                    Hoja.Range['B7','B7'].Font.Color := clBlack;
                    Hoja.Range['B7','B7'].Borders.Color := clBlack;
                    Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['B7','B7'].WrapText := True;

                    Hoja.Cells.Item[7, 3] := 'Hora Apertura';
                    Hoja.Range['C7','C7'].Font.Bold := True;
                    Hoja.Range['C7','C7'].Font.Color := clBlack;
                    Hoja.Range['C7','C7'].Borders.Color := clBlack;
                    Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['C7','C7'].WrapText := True;

                    Hoja.Cells.Item[7, 4] := 'Hora Reparto';
                    Hoja.Range['D7','D7'].Font.Bold := True;
                    Hoja.Range['D7','D7'].Font.Color := clBlack;
                    Hoja.Range['D7','D7'].Borders.Color := clBlack;
                    Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['D7','D7'].WrapText := True;

                    Hoja.Cells.Item[7, 5] := 'Tiempo Total';
                    Hoja.Range['E7','E7'].Font.Bold := True;
                    Hoja.Range['E7','E7'].Font.Color := clBlack;
                    Hoja.Range['E7','E7'].Borders.Color := clBlack;
                    Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['E7','E7'].WrapText := True;

                    Hoja.Cells.Item[7, 6] := 'Destino';
                    Hoja.Range['F7','F7'].Font.Bold := True;
                    Hoja.Range['F7','F7'].Font.Color := clBlack;
                    Hoja.Range['F7','F7'].Borders.Color := clBlack;
                    Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['F7','F7'].WrapText := True;

                    Hoja.Cells.Item[7, 7] := 'Nº';
                    Hoja.Range['G7','G7'].Font.Bold := True;
                    Hoja.Range['G7','G7'].Font.Color := clBlack;
                    Hoja.Range['G7','G7'].Borders.Color := clBlack;
                    Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[7, 8] := 'Depto.';
                    Hoja.Range['H7','H7'].Font.Bold := True;
                    Hoja.Range['H7','H7'].Font.Color := clBlack;
                    Hoja.Range['H7','H7'].Borders.Color := clBlack;
                    Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['H7','H7'].WrapText := True;

                    Hoja.Cells.Item[7, 9] := 'Comuna';
                    Hoja.Range['I7','I7'].Font.Bold := True;
                    Hoja.Range['I7','I7'].Font.Color := clBlack;
                    Hoja.Range['I7','I7'].Borders.Color := clBlack;
                    Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['I7','I7'].WrapText := True;

                    Hoja.Cells.Item[7, 10] := 'Nombre Cliente';
                    Hoja.Range['J7','J7'].Font.Bold := True;
                    Hoja.Range['J7','J7'].Font.Color := clBlack;
                    Hoja.Range['J7','J7'].Borders.Color := clBlack;
                    Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['J7','J7'].WrapText := True;

                    Hoja.Cells.Item[7, 11] := 'Número Cuenta';
                    Hoja.Range['K7','K7'].Font.Bold := True;
                    Hoja.Range['K7','K7'].Font.Color := clBlack;
                    Hoja.Range['K7','K7'].Borders.Color := clBlack;
                    Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['K7','K7'].WrapText := True;
                    Hoja.Range['K7','K7'].WrapText := True;

                    Hoja.Cells.Item[7, 12] := 'Total';
                    Hoja.Range['L7','L7'].Font.Bold := True;
                    Hoja.Range['L7','L7'].Font.Color := clBlack;
                    Hoja.Range['L7','L7'].Borders.Color := clBlack;
                    Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['L7','L7'].WrapText := True;
                    Hoja.Range['L7','L7'].WrapText := True;


                    //Determinamos los anchos de columnas
                    Hoja.Range['A1','A1'].ColumnWidth:= 24; {1}
                    Hoja.Range['B1','B1'].ColumnWidth:= 11; {2}
                    Hoja.Range['C1','C1'].ColumnWidth:= 10; {3}
                    Hoja.Range['D1','D1'].ColumnWidth:= 10; {4}
                    Hoja.Range['E1','E1'].ColumnWidth:= 10; {5}
                    Hoja.Range['F1','F1'].ColumnWidth:= 23; {6}
                    Hoja.Range['G1','G1'].ColumnWidth:= 8;  {7}
                    Hoja.Range['H1','H1'].ColumnWidth:= 10; {8}
                    Hoja.Range['I1','I1'].ColumnWidth:= 17; {9}
                    Hoja.Range['J1','J1'].ColumnWidth:= 25; {10}
                    Hoja.Range['K1','K1'].ColumnWidth:= 12; {11}
                    Hoja.Range['L1','L1'].ColumnWidth:= 12; {11}

                    Fila:=8;
                    TotalMargen:=0;
                    while Not(Q1.Eof) do begin
                       if (fila mod 2)=0 then
                          color:=clWhite
                       else
                          color:=clSilver;

                       Hoja.Cells.Item[fila, 1] := Q1.FieldByName('nombre_repartidor').AsString;
                       Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 2] := Q1.FieldByName('fecha').AsString;
                       Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 3] := Q1.FieldByName('hora').AsString;
                       Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 4] := Q1.FieldByName('reparto').AsString;
                       Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 5] := Q1.FieldByName('diferencia').AsString;
                       Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 6] := Q1.FieldByName('calle').AsString;
                       Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 7] := Q1.FieldByName('numero').AsString;
                       Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 8] := Q1.FieldByName('depto').AsString;
                       Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 9] := Q1.FieldByName('ciu_sec_nombre').AsString;
                       Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 10] := Q1.FieldByName('cliente').AsString;
                       Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 11] := Q1.FieldByName('id_mesa').AsString;
                       Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 12] := Q1.FieldByName('consumo').AsString;
                       Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

                       Q1.Next;
                       Fila:=Fila+1;
                    end;

                    {Hoja.Cells.Item[fila, 1] := 'TOTALES';}


                    Excel2.ActiveWorkbook.SaveAs( DestinoFile,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, xlNoChange,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, 0);

                    Excel2.Quit;
                    Excel2.Disconnect;
              end;
          end;

        FrmRptRepartidores.Rpt.Preview;
    end;
end;

end.
