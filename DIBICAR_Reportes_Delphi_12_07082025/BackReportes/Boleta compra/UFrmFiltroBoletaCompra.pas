unit UFrmFiltroBoletaCompra;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QuickRpt, Data.DB, Data.Win.ADODB, shared,
  Vcl.StdCtrls, Vcl.DBCtrls, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.OleServer, ExcelXP;

type
  TFrmFiltroBoletaCompra = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Panel5: TPanel;
    Label7: TLabel;
    chk_proveedor: TCheckBox;
    Provee: TDBLookupComboBox;
    Button1: TButton;
    Button2: TButton;
    Panel6: TPanel;
    chk_clasificacion: TCheckBox;
    Cbx_Clasificacion: TDBLookupComboBox;
    Dprov: TDataSource;
    DS_clasificacion: TDataSource;
    Qprov: TADOQuery;
    QClasificacion: TADOQuery;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    procedure Button2Click(Sender: TObject);
    procedure chk_proveedorClick(Sender: TObject);
    procedure chk_clasificacionClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroBoletaCompra: TFrmFiltroBoletaCompra;

implementation

uses UFrmRptBoletaCompra, DmBD;

{$R *.dfm}

procedure TFrmFiltroBoletaCompra.Button1Click(Sender: TObject);
var

   s, NombreLocal, DireccionLocal, TelefonoLocal, FiltroFecha, FiltroProveedor, FiltroClasificacion, DestinoFile,
   NombreFamilia, Fechas : string;

   Hoja : _WorkSheet;

   color : OleVariant;

   Fila : integer;

   Total : real;

   GeneroArchivo : boolean;

begin

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   FiltroFecha         := '';
   FiltroProveedor     := '';
   FiltroClasificacion := '';

   if   chk_fecha.Checked
   then FiltroFecha := ' and b.fecha_compra>='''+DateToStr(Desde.DateTime)+''' and b.fecha_compra<='''+DateToStr(Hasta.DateTime)+''' ';

   if chk_proveedor.Checked then begin

      if provee.Text = '' then begin

         ShowMessage('ERROR: Debe seleccionar un proveedor.');

         Exit;

      end;

      FiltroProveedor:=' and p.id_proveedor='+IntToStr(Provee.KeyValue);

   end;

   if chk_clasificacion.Checked then begin

      if cbx_clasificacion.Text = '' then begin

         ShowMessage('ERROR: Debe seleccionar una clasificacion de compra.');

         Exit;

      end;

      FiltroClasificacion:=' and c.id_clasificacioncompra='+IntToStr(cbx_clasificacion.KeyValue);

   end;

   s := 'select p.id_proveedor,p.nombre,b.id_boletacompra,b.numero_boleta,b.fecha_compra,p.rut,p.dv,b.total,'
      + 'b.imp1,b.imp2,b.descuento_monto,b.id_clasificacioncompra, c.DESCRIPCION '
      + 'from boleta_compra b, proveedor p, clasificacion_compra c '
      + 'where p.id_proveedor=b.id_proveedor and b.id_clasificacioncompra=c.ID_CLASIFICACIONCOMPRA '
      + FiltroFecha
      + FiltroProveedor
      + FiltroClasificacion
      + ' UNION ALL '
      + 'select p.id_proveedor,p.nombre,b.id_boletacompra,b.numero_boleta,b.fecha_compra,p.rut,p.dv,b.total,'
      + 'b.imp1,b.imp2,b.descuento_monto,b.id_clasificacioncompra, c.DESCRIPCION '
      + 'from boleta_compra_hist b, proveedor p, clasificacion_compra c '
      + 'where p.id_proveedor=b.id_proveedor and b.id_clasificacioncompra=c.ID_CLASIFICACIONCOMPRA '
      + FiltroFecha
      + FiltroProveedor
      + FiltroClasificacion
      + ' order by id_proveedor, id_boletacompra, fecha_compra ';

    FormatSettings.ShortDateFormat   := 'dd-mm-yyyy';
    FrmRptBoletaCompra.fecha.Caption := 'Desde: '+DateToStr(Desde.DateTime)+' - Hasta: '+DateToStr(Hasta.DateTime);

    FrmRptBoletaCompra.qrl_fechaimpresion.Caption := 'Fecha impresión: '+DateToStr(Date);

    FrmRptBoletaCompra.ADOQuery1.sql.clear;
    FrmRptBoletaCompra.ADOQuery1.sql.add(s);
    FrmRptBoletaCompra.ADOQuery1.open;

    if   FrmRptBoletaCompra.ADOQuery1.Eof
    then ShowMessage('No existen datos disponibles para mostrar')
    else begin

       if chk_excel.Checked then begin

          s := 'select nombre, direccion,telefono from conf_sistema';
          PQueryADO(ModuloBD.Q3,s,'o','seleccionando datos del local');

          NombreLocal    := ModuloBD.Q3.fieldbyname('nombre').asstring;
          DireccionLocal := ModuloBD.Q3.fieldbyname('direccion').asstring;
          TelefonoLocal  := ModuloBD.Q3.fieldbyname('telefono').asstring;

          //Lo primero que hacemos antes de salir es guardarlo
          FormatSettings.ShortDateFormat := 'yyyymmdd';
          Fechas := DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);
          SaveDialog1.FileName := 'Boletas_Compra'+Fechas+'.xls';

          if SaveDialog1.Execute then begin

             DestinoFile := SaveDialog1.FileName;

             GeneroArchivo := True;

          end
          else GeneroArchivo:=False;

          if GeneroArchivo then begin

             s := FrmRptBoletaCompra.ADOQuery1.SQL.Text;
             PQueryADO(ModuloBD.Q3,s,'o','');

             FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
             Fechas := DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

             Excel.Connect;

             Excel.Workbooks.Add( NULL, 0 );

             Excel.Visible[0]:=False;

             Hoja      := Excel.Worksheets.Item[1] as _WorkSheet;
             Hoja.Name := 'Boletas Compra';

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
             Hoja.Cells.Item[6, 1] := 'RESUMEN BOLETAS DE COMPRA';
             Hoja.Range['A6','K6'].Font.Bold := True;
             Hoja.Range['A6','K6'].Font.Color := clBlack;
             Hoja.Range['A6','K6'].MergeCells := True;
             Hoja.Range['A6','K6'].Borders.Color := clBlack;
             Hoja.Range['A6','K6'].Interior.Color := clMoneyGreen;
             Hoja.Range['A6','K6'].HorizontalAlignment := xlCenter;

             //ENCABEZADOS DE LOS DATOS
             Hoja.Cells.Item[7, 1] := 'Nº BOLETA';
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

             Hoja.Cells.Item[7, 3] := 'NOMBRE PROVEEDOR';
             Hoja.Range['C7','C7'].Font.Bold := True;
             Hoja.Range['C7','C7'].Font.Color := clBlack;
             Hoja.Range['C7','C7'].Borders.Color := clBlack;
             Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
             Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;
             Hoja.Range['C7','C7'].WrapText := True;

             Hoja.Cells.Item[7, 4] := 'RUT';
             Hoja.Range['D7','D7'].Font.Bold := True;
             Hoja.Range['D7','D7'].Font.Color := clBlack;
             Hoja.Range['D7','D7'].Borders.Color := clBlack;
             Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
             Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
             Hoja.Range['D7','D7'].WrapText := True;

             Hoja.Cells.Item[7, 5] := 'DV';
             Hoja.Range['E7','E7'].Font.Bold := True;
             Hoja.Range['E7','E7'].Font.Color := clBlack;
             Hoja.Range['E7','E7'].Borders.Color := clBlack;
             Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
             Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
             Hoja.Range['E7','E7'].WrapText := True;

             Hoja.Cells.Item[7, 6] := 'CLASIFICACION COMPRA';
             Hoja.Range['F7','F7'].Font.Bold := True;
             Hoja.Range['F7','F7'].Font.Color := clBlack;
             Hoja.Range['F7','F7'].Borders.Color := clBlack;
             Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
             Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
             Hoja.Range['F7','F7'].WrapText := True;

             Hoja.Cells.Item[7, 7] := 'SUBTOTAL';
             Hoja.Range['G7','G7'].Font.Bold := True;
             Hoja.Range['G7','G7'].Font.Color := clBlack;
             Hoja.Range['G7','G7'].Borders.Color := clBlack;
             Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
             Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
             Hoja.Range['G7','G7'].WrapText := True;

             Hoja.Cells.Item[7, 8] := 'DESCUENTO';
             Hoja.Range['H7','H7'].Font.Bold := True;
             Hoja.Range['H7','H7'].Font.Color := clBlack;
             Hoja.Range['H7','H7'].Borders.Color := clBlack;
             Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
             Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
             Hoja.Range['H7','H7'].WrapText := True;

             Hoja.Cells.Item[7, 9] := 'IVA';
             Hoja.Range['I7','I7'].Font.Bold := True;
             Hoja.Range['I7','I7'].Font.Color := clBlack;
             Hoja.Range['I7','I7'].Borders.Color := clBlack;
             Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
             Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
             Hoja.Range['I7','I7'].WrapText := True;

             Hoja.Cells.Item[7, 10] := 'IMP2';
             Hoja.Range['J7','J7'].Font.Bold := True;
             Hoja.Range['J7','J7'].Font.Color := clBlack;
             Hoja.Range['J7','J7'].Borders.Color := clBlack;
             Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
             Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
             Hoja.Range['J7','J7'].WrapText := True;

             Hoja.Cells.Item[7, 11] := 'TOTAL';
             Hoja.Range['K7','K7'].Font.Bold := True;
             Hoja.Range['K7','K7'].Font.Color := clBlack;
             Hoja.Range['K7','K7'].Borders.Color := clBlack;
             Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
             Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
             Hoja.Range['K7','K7'].WrapText := True;


             //Determinamos los anchos de columnas
             Hoja.Range['A1','A1'].ColumnWidth:= 40; {1}
             Hoja.Range['B1','B1'].ColumnWidth:= 12; {2}
             Hoja.Range['C1','C1'].ColumnWidth:= 50; {3}
             Hoja.Range['D1','D1'].ColumnWidth:= 12; {4}
             Hoja.Range['E1','E1'].ColumnWidth:= 5;  {5}
             Hoja.Range['F1','F1'].ColumnWidth:= 30; {6}
             Hoja.Range['G1','G1'].ColumnWidth:= 12; {7}
             Hoja.Range['H1','H1'].ColumnWidth:= 12; {8}
             Hoja.Range['I1','I1'].ColumnWidth:= 12; {9}
             Hoja.Range['J1','J1'].ColumnWidth:= 12; {10}
             Hoja.Range['K1','K1'].ColumnWidth:= 12; {11}

             Fila := 8;

             while not(ModuloBD.Q3.Eof) do begin

                if   (fila mod 2) = 0
                then color := clWhite
                else color := clSilver;

                Total := ModuloBD.Q3.FieldByName('total').AsFloat
                        +ModuloBD.Q3.FieldByName('imp1').AsFloat
                        +ModuloBD.Q3.FieldByName('imp2').AsFloat
                        -ModuloBD.Q3.FieldByName('descuento_monto').AsFloat;

                Hoja.Cells.Item[fila, 1] := ModuloBD.Q3.FieldByName('numero_boleta').AsString;
                Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].NumberFormat:='@';
                Hoja.Cells.Item[fila, 2] := ModuloBD.Q3.FieldByName('fecha_compra').AsString;
                Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 3] := ModuloBD.Q3.FieldByName('nombre').AsString;
                Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 4] := ModuloBD.Q3.FieldByName('rut').AsString;
                Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 5] := ModuloBD.Q3.FieldByName('dv').AsString;
                Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 6] := ModuloBD.Q3.FieldByName('descripcion').AsString;
                Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 7] := ModuloBD.Q3.FieldByName('total').AsString;
                Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 8] := ModuloBD.Q3.FieldByName('descuento_monto').AsString;
                Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 9] := ModuloBD.Q3.FieldByName('imp1').AsString;
                Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 10] := ModuloBD.Q3.FieldByName('imp2').AsString;
                Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 11] := FloatToStr(Total);
                Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;


                ModuloBD.Q3.Next;
                Fila:=Fila+1;

             end;

             Excel.ActiveWorkbook.SaveAs(DestinoFile,
                                         EmptyParam,
                                         EmptyParam,
                                         EmptyParam,
                                         EmptyParam,
                                         EmptyParam,
                                         xlNoChange,
                                         EmptyParam,
                                         EmptyParam,
                                         EmptyParam,
                                         EmptyParam,
                                         EmptyParam,
                                         0);

             Excel.Quit;

             Excel.Disconnect;

          end;

       end;

       FrmRptBoletaCompra.RptBoletas.Preview;

    end;

end;

procedure TFrmFiltroBoletaCompra.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroBoletaCompra.chk_clasificacionClick(Sender: TObject);
begin
    if chk_clasificacion.Checked then
       cbx_clasificacion.Enabled:=True
    else
       cbx_clasificacion.Enabled:=False;
end;

procedure TFrmFiltroBoletaCompra.chk_proveedorClick(Sender: TObject);
begin
    if chk_proveedor.Checked then
      Provee.Enabled:=True
    else
      Provee.Enabled:=False;
end;

procedure TFrmFiltroBoletaCompra.FormCreate(Sender: TObject);
begin
   desde.DateTime:=Date;
   hasta.DateTime:=date;
end;

procedure TFrmFiltroBoletaCompra.hastaExit(Sender: TObject);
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
