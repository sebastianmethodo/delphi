unit uFiltroRebajeProduccion;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, ComCtrls, DBCtrls, Vcl.OleServer, ExcelXP, Variants,
  Vcl.ExtCtrls, shared, Data.Win.ADODB, QuickRpt;

type
  TfrmFiltroRebajeProduccion = class(TForm)
    GroupBox1: TGroupBox;
    Button1: TButton;
    Button2: TButton;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    cbx_bodega: TDBLookupComboBox;
    chk_fecha: TCheckBox;
    chk_bodega: TCheckBox;
    D1: TDataSource;
    chk_articulo: TCheckBox;
    cbx_articulo: TDBLookupComboBox;
    D2: TDataSource;
    chk_historico: TCheckBox;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    ADOQuery1: TADOQuery;
    ADOQuery2: TADOQuery;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFiltroRebajeProduccion: TfrmFiltroRebajeProduccion;

implementation

uses uRptProduccion, uRptRebajeProduccion, DmBD, UFrmFirma;


{$R *.DFM}

procedure TfrmFiltroRebajeProduccion.Button2Click(Sender: TObject);
var
   s, filtro_fecha, filtro_bodega, filtro_articulo, detmovart, movart:string;
   prod, det_prod:string;

   {Variables para Exportacion}
    Hoja:_WorkSheet;
    color:OleVariant;
    NombreLocal,DireccionLocal,TelefonoLocal:string;
    Fila:integer;
    DestinoFile,NombreFamilia,Fechas:string;
    s_excel:string;
    TotalCantElab,CostoTotal:real;
    GeneroArchivo:Boolean;
   {-}
begin

  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  if chk_fecha.checked then begin
    filtro_fecha:=' and p.fecha >= '''+DateToStr(desde.date)+''' and p.fecha <='''+DateToStr(hasta.date)+''' ';
    frmRebajeProduccion.desde.caption:=DateToStr(desde.date);
    frmRebajeProduccion.hasta.caption:=DateToStr(hasta.date);
  end else begin
    filtro_fecha:='';
    frmRebajeProduccion.desde.caption:='-';
    frmRebajeProduccion.hasta.caption:='-';
  end;

  if chk_bodega.checked then begin
    if trim(cbx_bodega.text)='' then begin
      showmessage('Seleccione alguna bodega.');
      exit;
    end;
    filtro_bodega:=' and p.id_bodega = '''+IntToStr(cbx_bodega.KeyValue)+ ''' ';
    frmRebajeProduccion.bodega.caption:=cbx_bodega.text;
  end else begin
    filtro_bodega:='';
    frmRebajeProduccion.bodega.caption:='Todas';
  end;
  FormatSettings.ShortDateFormat:='dd-mm-yyyy';
  Fechas:=DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);


  if chk_articulo.checked then begin
    if trim(cbx_articulo.text)='' then begin
      showmessage('Seleccione algun artículo.');
      exit;
    end;

    filtro_articulo:=' and dp.id_articulo = '''+IntTostr(cbx_articulo.keyvalue)+''' ';
    frmRebajeProduccion.articulo.caption:=cbx_articulo.text;
  end else begin
    filtro_articulo:='';
    frmRebajeProduccion.articulo.caption:='Todos';
  end;

  if chk_historico.Checked then begin
    prod:='produccion_hist p, ';
    det_prod:='detalle_produccionhist dp, ';
  end else begin
    prod:='produccion p, ';
    det_prod:='detalle_produccion dp, ';
  end;

  s:='select p.id_mov,p.fecha, p.id_bodega, b.nombre as NomBodega, dp.id_articulo as Codigo, '
      +'a.nombre as NomArticulo, dp.cantidad as Cantidad, dp.costo as Costo, dp.id_articuloproducido, '
      +'aa.nombre as NomElaborado,dp.saldo as Saldo, dp.stock as Stock, '
      +'(dp.cantidad * dp.costo) as ''Costo Total'', u.abrev as Unidad, o.login as Operador '
      +'from '
      +prod
      +det_prod
      +'bodega b, articulo a, unidad u, conversion_unid c, operador_transaccion o, articulo aa '
      +'where p.id_produccion = dp.id_produccion and dp.id_articulo = a.id_articulo '
      +'and p.id_bodega = b.id_bodega and dp.movimiento = -1 '
      +'and dp.id_articulo = c.id_articulo and c.id_unid_inventario = u.id_unidad '
      +'and p.id_mov = o.n_registro and o.id_tipo_registro=21 '
      +'and dp.id_articuloproducido = aa.id_articulo '
      + filtro_fecha
      + filtro_bodega
      + filtro_articulo
      +'order by p.id_mov,dp.id_articuloproducido';

  s_excel:='select p.id_mov,p.fecha, p.id_bodega, b.nombre as NomBodega, dp.id_articulo as Codigo, '
      +'a.nombre as NomArticulo, dp.cantidad as Cantidad, dp.costo as Costo, dp.id_articuloproducido, '
      +'aa.nombre as NomElaborado,dp.saldo as Saldo, dp.stock as Stock, '
      +'(dp.cantidad * dp.costo) as ''costo_total'', u.abrev as Unidad, o.login as Operador '
      +'from '
      +prod
      +det_prod
      +'bodega b, articulo a, unidad u, conversion_unid c, operador_transaccion o, articulo aa '
      +'where p.id_produccion = dp.id_produccion and dp.id_articulo = a.id_articulo '
      +'and p.id_bodega = b.id_bodega and dp.movimiento = -1 '
      +'and dp.id_articulo = c.id_articulo and c.id_unid_inventario = u.id_unidad '
      +'and p.id_mov = o.n_registro and o.id_tipo_registro=21 '
      +'and dp.id_articuloproducido = aa.id_articulo '
      + filtro_fecha
      + filtro_bodega
      + filtro_articulo
      +'order by p.id_mov,dp.id_articuloproducido';

  frmRebajeProduccion.Q1.SQL.clear;
  frmRebajeProduccion.Q1.SQL.add(s);
  frmRebajeProduccion.Q1.open;

  if   frmRebajeProduccion.Q1.Eof
  then ShowMessage('No existen datos para mostrar')
  else begin
          if chk_excel.Checked then begin
              s:='select nombre, direccion,telefono from conf_sistema';
              PQueryADO(ModuloBD.Q3,s,'o','seleccionando datos del local');
              NombreLocal:=ModuloBD.Q3.fieldbyname('nombre').asstring;
              DireccionLocal:=ModuloBD.Q3.fieldbyname('direccion').asstring;
              TelefonoLocal:=ModuloBD.Q3.fieldbyname('telefono').asstring;

              //Lo primero que hacemos antes de salir es guardarlo
              FormatSettings.ShortDateFormat:='yyyymmdd';
              Fechas:=DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);
              SaveDialog1.FileName:='Rebaje_Produccion_'+Fechas+'.xls';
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
                    Hoja.Name := 'Rebaje Produccion';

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
                    Hoja.Cells.Item[6, 1] := 'REPORTE REBAJE DE ARTICULOS POR PRODUCCION';
                    Hoja.Range['A6','L6'].Font.Bold := True;
                    Hoja.Range['A6','L6'].Font.Color := clBlack;
                    Hoja.Range['A6','L6'].MergeCells := True;
                    Hoja.Range['A6','L6'].Borders.Color := clBlack;
                    Hoja.Range['A6','L6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A6','L6'].HorizontalAlignment := xlCenter;

                    //ENCABEZADOS DE LOS DATOS
                    Hoja.Cells.Item[7, 1] := 'Fecha';
                    Hoja.Range['A7','A7'].Font.Bold := True;
                    Hoja.Range['A7','A7'].Font.Color := clBlack;
                    Hoja.Range['A7','A7'].Borders.Color := clBlack;
                    Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[7, 2] := 'Bodega';
                    Hoja.Range['B7','B7'].Font.Bold := True;
                    Hoja.Range['B7','B7'].Font.Color := clBlack;
                    Hoja.Range['B7','B7'].Borders.Color := clBlack;
                    Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['B7','B7'].WrapText := True;

                    Hoja.Cells.Item[7, 3] := 'Código Artículo';
                    Hoja.Range['C7','C7'].Font.Bold := True;
                    Hoja.Range['C7','C7'].Font.Color := clBlack;
                    Hoja.Range['C7','C7'].Borders.Color := clBlack;
                    Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['C7','C7'].WrapText := True;

                    Hoja.Cells.Item[7, 4] := 'Nombre Artículo Elaborado';
                    Hoja.Range['D7','D7'].Font.Bold := True;
                    Hoja.Range['D7','D7'].Font.Color := clBlack;
                    Hoja.Range['D7','D7'].Borders.Color := clBlack;
                    Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['D7','D7'].WrapText := True;


                    Hoja.Cells.Item[7, 5] := 'Nombre Artículo Base';
                    Hoja.Range['E7','E7'].Font.Bold := True;
                    Hoja.Range['E7','E7'].Font.Color := clBlack;
                    Hoja.Range['E7','E7'].Borders.Color := clBlack;
                    Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['E7','E7'].WrapText := True;

                    Hoja.Cells.Item[7, 6] := 'Cantidad';
                    Hoja.Range['F7','F7'].Font.Bold := True;
                    Hoja.Range['F7','F7'].Font.Color := clBlack;
                    Hoja.Range['F7','F7'].Borders.Color := clBlack;
                    Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['F7','F7'].WrapText := True;

                    Hoja.Cells.Item[7, 7] := 'Unidad';
                    Hoja.Range['G7','G7'].Font.Bold := True;
                    Hoja.Range['G7','G7'].Font.Color := clBlack;
                    Hoja.Range['G7','G7'].Borders.Color := clBlack;
                    Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['G7','G7'].WrapText := True;

                    Hoja.Cells.Item[7, 8] := 'Costo';
                    Hoja.Range['H7','H7'].Font.Bold := True;
                    Hoja.Range['H7','H7'].Font.Color := clBlack;
                    Hoja.Range['H7','H7'].Borders.Color := clBlack;
                    Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['H7','H7'].WrapText := True;

                    Hoja.Cells.Item[7, 9] := 'Saldo';
                    Hoja.Range['I7','I7'].Font.Bold := True;
                    Hoja.Range['I7','I7'].Font.Color := clBlack;
                    Hoja.Range['I7','I7'].Borders.Color := clBlack;
                    Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['I7','I7'].WrapText := True;

                    Hoja.Cells.Item[7, 10] := 'Stock';
                    Hoja.Range['J7','J7'].Font.Bold := True;
                    Hoja.Range['J7','J7'].Font.Color := clBlack;
                    Hoja.Range['J7','J7'].Borders.Color := clBlack;
                    Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['J7','J7'].WrapText := True;

                    Hoja.Cells.Item[7, 11] := 'Costo Total';
                    Hoja.Range['K7','K7'].Font.Bold := True;
                    Hoja.Range['K7','K7'].Font.Color := clBlack;
                    Hoja.Range['K7','K7'].Borders.Color := clBlack;
                    Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['K7','K7'].WrapText := True;

                    Hoja.Cells.Item[7, 12] := 'Operador';
                    Hoja.Range['L7','L7'].Font.Bold := True;
                    Hoja.Range['L7','L7'].Font.Color := clBlack;
                    Hoja.Range['L7','L7'].Borders.Color := clBlack;
                    Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['L7','L7'].WrapText := True;

                    //Determinamos los anchos de columnas
                    Hoja.Range['A1','A1'].ColumnWidth:= 11; {1}
                    Hoja.Range['B1','B1'].ColumnWidth:= 23; {2}
                    Hoja.Range['C1','C1'].ColumnWidth:= 11; {3}
                    Hoja.Range['D1','D1'].ColumnWidth:= 38; {4}
                    Hoja.Range['E1','E1'].ColumnWidth:= 38; {5}
                    Hoja.Range['F1','F1'].ColumnWidth:= 12; {6}
                    Hoja.Range['G1','G1'].ColumnWidth:= 9;  {7}
                    Hoja.Range['H1','H1'].ColumnWidth:= 12; {8}
                    Hoja.Range['I1','I1'].ColumnWidth:= 12; {9}
                    Hoja.Range['J1','J1'].ColumnWidth:= 12; {10}
                    Hoja.Range['K1','K1'].ColumnWidth:= 12; {11}
                    Hoja.Range['L1','L1'].ColumnWidth:= 12; {11}

                    ModuloBD.Q3.Close;
                    ModuloBD.Q3.SQL.Clear;
                    ModuloBD.Q3.SQL.Add(s_excel);
                    ModuloBD.Q3.Open;

                    Fila:=8;
                    TotalCantElab:=0;
                    while Not(ModuloBD.Q3.Eof) do begin
                       if (fila mod 2)=0 then
                          color:=clWhite
                       else
                          color:=clSilver;

                       TotalCantElab:=TotalCantElab+ModuloBD.Q3.FieldByName('cantidad').AsFloat;
                       CostoTotal:=ModuloBD.Q3.FieldByName('costo_total').AsFloat;

                       Hoja.Cells.Item[fila, 1] := ModuloBD.Q3.FieldByName('fecha').AsString;
                       Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 2] := ModuloBD.Q3.FieldByName('nombodega').AsString;
                       Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 3] := ModuloBD.Q3.FieldByName('codigo').AsString;
                       Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 4] := ModuloBD.Q3.FieldByName('nomarticulo').AsString;
                       Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 5] := ModuloBD.Q3.FieldByName('nomelaborado').AsString;
                       Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 6] := ModuloBD.Q3.FieldByName('cantidad').AsString;
                       Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 7] := ModuloBD.Q3.FieldByName('unidad').AsString;
                       Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 8] := ModuloBD.Q3.FieldByName('costo').AsString;
                       Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 9] := ModuloBD.Q3.FieldByName('saldo').AsString;
                       Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 10] := ModuloBD.Q3.FieldByName('stock').AsString;
                       Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 11] := Format('%12.0f', [CostoTotal]);
                       Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 12] :=  ModuloBD.Q3.FieldByName('operador').AsString;
                       Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

                       ModuloBD.Q3.Next;
                       Fila:=Fila+1;
                    end;

                    Hoja.Cells.Item[fila, 1] := 'TOTALES';
                    Hoja.Cells.Item[fila, 6] := Format('%12.2f', [TotalCantElab]);

                    Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, xlNoChange,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, 0);

                    Excel.Quit;
                    Excel.Disconnect;

              end;


          end;

          frmRebajeProduccion.Rpt.Preview;

  end;

end;

procedure TfrmFiltroRebajeProduccion.Button1Click(Sender: TObject);
begin
  close;
end;

procedure TfrmFiltroRebajeProduccion.FormShow(Sender: TObject);
begin
  //desde.date:=date-30;
  desde.date:=date;
  hasta.date:=date;
end;

end.
