unit Urptboletas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.ExtCtrls, Vcl.StdCtrls,
  Vcl.ComCtrls, Vcl.DBCtrls, Data.DB, Data.Win.ADODB, Vcl.OleServer, ExcelXP,
  QuickRpt, QRNewXLSXFilt, QRPDFFilt;

type
  TFrmFiltroBoletasD = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    chk_fecha: TCheckBox;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Label2: TLabel;
    Panel2: TPanel;
    chk_proveedor: TCheckBox;
    Panel3: TPanel;
    chk_clasificacion: TCheckBox;
    prove: TDBLookupComboBox;
    Dpro: TDataSource;
    Qpro: TADOQuery;
    Qcali: TADOQuery;
    Dcali: TDataSource;
    cali: TDBLookupComboBox;
    grp_orden: TGroupBox;
    rb_hist1: TRadioButton;
    rb_Act2: TRadioButton;
    ProgressBar1: TProgressBar;
    GroupBox1: TGroupBox;
    rb_orden1: TRadioButton;
    rb_orden2: TRadioButton;
    rb_orden3: TRadioButton;
    GroupBox2: TGroupBox;
    Button1: TButton;
    Button2: TButton;
    chk_excel: TCheckBox;
    QuickRep1: TQuickRep;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    QRPDFFilter1: TQRPDFFilter;
    procedure chk_proveedorClick(Sender: TObject);
    procedure chk_clasificacionClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);


  //private

  //public

  end;

var
  FrmFiltroBoletasD: TFrmFiltroBoletasD;

  d:integer;

implementation

uses DmBD, RptFormBoletas, shared;

{$R *.dfm}


procedure TFrmFiltroBoletasD.Button1Click(Sender: TObject);
var
  FiltroFecha, FiltroProveedor, FiltroClasificacion, orden, s: string;

  Hoja : _WorkSheet;
  color : OleVariant;
  NombreLocal, DireccionLocal, TelefonoLocal, DestinoFile, Fechas, s_excel : string;
  Fila : integer;
  GeneroArchivo : Boolean;
begin
  FiltroFecha := '';
  FiltroProveedor := '';
  FiltroClasificacion := '';

  FrmRptBoletas.fecha.Caption := '';
  FrmRptBoletas.cl_compra.Caption := '';

  FormatSettings.DateSeparator := '-';
  FormatSettings.ShortDateFormat := 'DD-MM-YYYY';

  if chk_fecha.Checked then
  begin
    FiltroFecha := ' AND bc.fecha_compra >= ''' + DateToStr(desde.Date) +
                   ''' AND bc.fecha_compra <= ''' + DateToStr(hasta.Date) + ''' ';
    FrmRptBoletas.fecha.Caption := 'Desde: ' + FechaCh(desde.Date) +
                                   ' - Hasta: ' + FechaCh(hasta.Date);
  end
  else
  begin
    FiltroFecha := ' AND bc.fecha_sistema >= ''' + DateToStr(desde.Date) +
                   ''' AND bc.fecha_sistema <= ''' + DateToStr(hasta.Date) + ''' ';
    FrmRptBoletas.fecha.Caption := 'Desde: ' + FechaCh(desde.Date) +
                                   ' - Hasta: ' + FechaCh(hasta.Date);
  end;

  if chk_proveedor.Checked then
    FiltroProveedor := ' AND p.id_proveedor = ' + IntToStr(prove.KeyValue) + ' ';

  if chk_clasificacion.Checked then
  begin
    if cali.Text <> '' then
    begin
      FiltroClasificacion := ' AND bc.id_clasificacioncompra = ' + IntToStr(cali.KeyValue) + ' ';
      FrmRptBoletas.cl_compra.Caption := 'CLASIFICACION DE LA COMPRA: ' + cali.Text;
    end;
  end;

  orden := '';
  if rb_orden1.Checked then orden := ' ORDER BY numero_boleta'
  else if rb_orden2.Checked then orden := ' ORDER BY fecha_compra,numero_boleta'
  else if rb_orden3.Checked then orden := ' ORDER BY fecha_sistema,id_proveedor';

  FrmRptBoletas.ADOQuery1.Close;
  FrmRptBoletas.ADOQuery1.SQL.Clear;

  if rb_Act2.Checked then
  begin
    s := 'SELECT p.id_proveedor,' +
         'p.NOMBRE AS proveedor, ' +
         'p.RUT AS rut, ' +
         'p.DV  AS dv, ' +
         'bc.id_boletacompra, ' +
         'bc.numero_boleta, ' +
         'bc.fecha_compra AS fecha_documento, ' +
         'bc.fecha_sistema AS fecha_registro, ' +
         'bc.total, ' +
         'bc.imp1 AS IVAS,' +
         'bc.imp2, ' +
         'bc.descuento_monto, ' +
         'bc.id_clasificacioncompra, ' +
         'bc.id_mov, ' +
         'a.ID_ARTICULO AS cod, ' +
         'a.NOMBRE AS Articulo, ' +
         'dbc.cantidad, ' +
         'cp.descripcion AS Clasificacion, ' +
         'u.ABREV AS unidad, ' +
         'dbc.precio AS precio_unit, ' +
         '(dbc.cantidad * dbc.precio) AS neto, ' +
         'dbc.imp1 AS IVA, ' +
         'dbc.descuento, ' +
         'ROUND(dbc.cantidad * dbc.precio + dbc.imp1,0) AS total_detalle ' +
         'FROM boleta_compra bc ' +
         'INNER JOIN proveedor p ON bc.id_proveedor = p.id_proveedor ' +
         'INNER JOIN detalle_boleta_compra dbc ON bc.id_boletacompra = dbc.id_boletacompra ' +
         'INNER JOIN articulo a ON dbc.id_articulo = a.ID_ARTICULO ' +
         'INNER JOIN conversion_unid cu ON a.id_articulo = cu.id_articulo ' +
         'INNER JOIN unidad u ON cu.ID_UNID_COMPRA = u.ID_UNIDAD ' +
         'INNER JOIN clasificacion_compra cp ON bc.id_clasificacioncompra = cp.id_clasificacioncompra ' +
         FiltroFecha + FiltroProveedor + FiltroClasificacion + orden;
  end

  else if rb_hist1.Checked then
  begin
    s := 'SELECT p.id_proveedor,' +
         'p.NOMBRE AS proveedor, ' +
         'p.RUT AS rut, ' +
         'p.DV  AS dv, ' +
         'bc.id_boletacompra, ' +
         'bc.numero_boleta, ' +
         'bc.fecha_compra AS fecha_documento, ' +
         'bc.fecha_sistema AS fecha_registro, ' +
         'bc.total, ' +
         'bc.imp1 AS IVAS,' +
         'bc.imp2, ' +
         'bc.descuento_monto, ' +
         'bc.id_clasificacioncompra, ' +
         'bc.id_mov, ' +
         'a.ID_ARTICULO AS cod, ' +
         'a.NOMBRE AS Articulo, ' +
         'dbc.cantidad, ' +
         'cp.descripcion AS Clasificacion, ' +
         'u.ABREV AS unidad, ' +
         'dbc.precio AS precio_unit, ' +
         '(dbc.cantidad * dbc.precio) AS neto, ' +
         'dbc.imp1 AS IVA, ' +
         'dbc.descuento, ' +
         'ROUND(dbc.cantidad * dbc.precio + dbc.imp1,0) AS total_detalle ' +
         'FROM boleta_compra_hist bc ' +
         'INNER JOIN proveedor p ON bc.id_proveedor = p.id_proveedor ' +
         'INNER JOIN detalle_boleta_compra_hist dbc ON bc.id_boletacompra = dbc.id_boletacompra ' +
         'INNER JOIN articulo a ON dbc.id_articulo = a.ID_ARTICULO ' +
         'INNER JOIN conversion_unid cu ON a.id_articulo = cu.id_articulo ' +
         'INNER JOIN unidad u ON cu.ID_UNID_COMPRA = u.ID_UNIDAD ' +
         'INNER JOIN clasificacion_compra cp ON bc.id_clasificacioncompra = cp.id_clasificacioncompra ' +
         FiltroFecha + FiltroProveedor + FiltroClasificacion + orden;
  end;

  s_excel := s;

  FrmRptBoletas.ADOQuery1.SQL.Add(s);
  FrmRptBoletas.ADOQuery1.Open;

  if not FrmRptBoletas.ADOQuery1.EOF then
  begin
  if chk_excel.Checked then
    begin
      // Obtener datos del local/sistema
      s := 'select nombre, direccion, telefono from conf_sistema';

       ModuloBD.Q1.Close;
       ModuloBD.Q1.SQL.Clear;
       ModuloBD.Q1.SQL.Add(s);
       ModuloBD.Q1.Open;

      NombreLocal := ModuloBD.Q1.fieldbyname('nombre').asstring;
      DireccionLocal := ModuloBD.Q1.fieldbyname('direccion').asstring;
      TelefonoLocal := ModuloBD.Q1.fieldbyname('telefono').asstring;

      FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
      Fechas := DatetoStr(desde.Date) + '_' + DatetoStr(hasta.Date);
      SaveDialog1.FileName := 'ReporteBoletas_' + Fechas + '.xlsx';

      if SaveDialog1.Execute then
      begin
        DestinoFile := SaveDialog1.FileName;
        GeneroArchivo := True;
      end
      else
        GeneroArchivo := False;

      if GeneroArchivo then
      begin
        FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
        Fechas := DatetoStr(desde.Date) + ' al ' + DatetoStr(hasta.Date);

        // Abrimos excel
        Excel.Connect;

        // Creamos un nuevo libro
        Excel.Workbooks.Add(NULL, 0);

        // Ocultamos Excel durante la generación
        Excel.Visible[0] := False;

        // Apuntamos a la primera hoja y le cambiamos el nombre
        Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
        Hoja.Name := 'Reporte de Boletas';

        // Encabezado del archivo excel
        Hoja.Cells.Item[1, 1] := NombreLocal;
        Hoja.Range['A1','D1'].MergeCells := True;
        Hoja.Range['A1','D1'].Font.Bold := True;
        Hoja.Range['A1','D1'].Font.Color := clBlack;
        Hoja.Range['A1','D1'].Borders.Color := clBlack;
        Hoja.Range['A1','D1'].Interior.Color := clMoneyGreen;

        Hoja.Cells.Item[2, 1] := 'Dirección: ' + DireccionLocal;
        Hoja.Range['A2','D2'].MergeCells := True;
        Hoja.Range['A2','D2'].Font.Bold := True;
        Hoja.Range['A2','D2'].Font.Color := clBlack;
        Hoja.Range['A2','D2'].Borders.Color := clBlack;
        Hoja.Range['A2','D2'].Interior.Color := clMoneyGreen;

        Hoja.Cells.Item[3, 1] := 'Teléfono: ' + TelefonoLocal;
        Hoja.Range['A3','D3'].MergeCells := True;
        Hoja.Range['A3','D3'].Font.Bold := True;
        Hoja.Range['A3','D3'].Font.Color := clBlack;
        Hoja.Range['A3','D3'].Borders.Color := clBlack;
        Hoja.Range['A3','D3'].Interior.Color := clMoneyGreen;

        Hoja.Cells.Item[4, 1] := 'Fechas: ' + Fechas;
        Hoja.Range['A4','D4'].MergeCells := True;
        Hoja.Range['A4','D4'].Font.Bold := True;
        Hoja.Range['A4','D4'].Font.Color := clBlack;
        Hoja.Range['A4','D4'].Borders.Color := clBlack;
        Hoja.Range['A4','D4'].Interior.Color := clMoneyGreen;

        // TITULO DEL REPORTE
        Hoja.Cells.Item[6, 1] := 'REPORTE DE BOLETAS DE COMPRA';
        Hoja.Range['A6','L6'].Font.Bold := True;
        Hoja.Range['A6','L6'].Font.Color := clBlack;
        Hoja.Range['A6','L6'].MergeCells := True;
        Hoja.Range['A6','L6'].Borders.Color := clBlack;
        Hoja.Range['A6','L6'].Interior.Color := clMoneyGreen;
        Hoja.Range['A6','L6'].HorizontalAlignment := xlCenter;

        // ENCABEZADOS DE LAS COLUMNAS
        Hoja.Cells.Item[7, 1] := 'Proveedor';
        Hoja.Range['A7','A7'].Font.Bold := True;
        Hoja.Range['A7','A7'].Font.Color := clBlack;
        Hoja.Range['A7','A7'].Borders.Color := clBlack;
        Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
        Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;

        Hoja.Cells.Item[7, 2] := 'RUT';
        Hoja.Range['B7','B7'].Font.Bold := True;
        Hoja.Range['B7','B7'].Font.Color := clBlack;
        Hoja.Range['B7','B7'].Borders.Color := clBlack;
        Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
        Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;

        Hoja.Cells.Item[7, 3] := 'N° Boleta';
        Hoja.Range['C7','C7'].Font.Bold := True;
        Hoja.Range['C7','C7'].Font.Color := clBlack;
        Hoja.Range['C7','C7'].Borders.Color := clBlack;
        Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
        Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

        Hoja.Cells.Item[7, 4] := 'Fecha Doc.';
        Hoja.Range['D7','D7'].Font.Bold := True;
        Hoja.Range['D7','D7'].Font.Color := clBlack;
        Hoja.Range['D7','D7'].Borders.Color := clBlack;
        Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
        Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;

        Hoja.Cells.Item[7, 5] := 'Fecha Reg.';
        Hoja.Range['E7','E7'].Font.Bold := True;
        Hoja.Range['E7','E7'].Font.Color := clBlack;
        Hoja.Range['E7','E7'].Borders.Color := clBlack;
        Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
        Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;

        Hoja.Cells.Item[7, 6] := 'Artículo';
        Hoja.Range['F7','F7'].Font.Bold := True;
        Hoja.Range['F7','F7'].Font.Color := clBlack;
        Hoja.Range['F7','F7'].Borders.Color := clBlack;
        Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
        Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;

        Hoja.Cells.Item[7, 7] := 'Cantidad';
        Hoja.Range['G7','G7'].Font.Bold := True;
        Hoja.Range['G7','G7'].Font.Color := clBlack;
        Hoja.Range['G7','G7'].Borders.Color := clBlack;
        Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
        Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;

        Hoja.Cells.Item[7, 8] := 'Precio Unit.';
        Hoja.Range['H7','H7'].Font.Bold := True;
        Hoja.Range['H7','H7'].Font.Color := clBlack;
        Hoja.Range['H7','H7'].Borders.Color := clBlack;
        Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
        Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;

        Hoja.Cells.Item[7, 9] := 'Neto';
        Hoja.Range['I7','I7'].Font.Bold := True;
        Hoja.Range['I7','I7'].Font.Color := clBlack;
        Hoja.Range['I7','I7'].Borders.Color := clBlack;
        Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
        Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;

        Hoja.Cells.Item[7, 10] := 'IVA';
        Hoja.Range['J7','J7'].Font.Bold := True;
        Hoja.Range['J7','J7'].Font.Color := clBlack;
        Hoja.Range['J7','J7'].Borders.Color := clBlack;
        Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
        Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;

        Hoja.Cells.Item[7, 11] := 'Descuento';
        Hoja.Range['K7','K7'].Font.Bold := True;
        Hoja.Range['K7','K7'].Font.Color := clBlack;
        Hoja.Range['K7','K7'].Borders.Color := clBlack;
        Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
        Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;

        Hoja.Cells.Item[7, 12] := 'Total';
        Hoja.Range['L7','L7'].Font.Bold := True;
        Hoja.Range['L7','L7'].Font.Color := clBlack;
        Hoja.Range['L7','L7'].Borders.Color := clBlack;
        Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
        Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;

        // Determinamos los anchos de columnas
        Hoja.Range['A1','A1'].ColumnWidth := 25;  // Proveedor
        Hoja.Range['B1','B1'].ColumnWidth := 12;  // RUT
        Hoja.Range['C1','C1'].ColumnWidth := 12;  // N° Boleta
        Hoja.Range['D1','D1'].ColumnWidth := 12;  // Fecha Doc
        Hoja.Range['E1','E1'].ColumnWidth := 12;  // Fecha Reg
        Hoja.Range['F1','F1'].ColumnWidth := 30;  // Artículo
        Hoja.Range['G1','G1'].ColumnWidth := 10;  // Cantidad
        Hoja.Range['H1','H1'].ColumnWidth := 12;  // Precio Unit
        Hoja.Range['I1','I1'].ColumnWidth := 15;  // Neto
        Hoja.Range['J1','J1'].ColumnWidth := 12;  // IVA
        Hoja.Range['K1','K1'].ColumnWidth := 12;  // Descuento
        Hoja.Range['L1','L1'].ColumnWidth := 15;  // Total

        // Llenar datos desde la consulta original
        Fila := 8;

        while not FrmRptBoletas.ADOQuery1.Eof do
        begin
          if (fila mod 2) = 0 then
            color := clWhite
          else
            color := clSilver;

          Hoja.Cells.Item[fila, 1] := FrmRptBoletas.ADOQuery1.FieldByName('proveedor').AsString;
          Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 2] := FrmRptBoletas.ADOQuery1.FieldByName('rut').AsString + '-' +
                                      FrmRptBoletas.ADOQuery1.FieldByName('dv').AsString;
          Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 3] := FrmRptBoletas.ADOQuery1.FieldByName('numero_boleta').AsString;
          Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 4] := FrmRptBoletas.ADOQuery1.FieldByName('fecha_documento').AsDateTime;
          Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 5] := FrmRptBoletas.ADOQuery1.FieldByName('fecha_registro').AsDateTime;
          Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 6] := FrmRptBoletas.ADOQuery1.FieldByName('Articulo').AsString;
          Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 7] := Format('%12.2f',[FrmRptBoletas.ADOQuery1.FieldByName('cantidad').AsFloat]);
          Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 8] := Format('%12.2f',[FrmRptBoletas.ADOQuery1.FieldByName('precio_unit').AsFloat]);
          Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 9] := Format('%12.2f',[FrmRptBoletas.ADOQuery1.FieldByName('neto').AsFloat]);
          Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 10] := Format('%12.2f',[FrmRptBoletas.ADOQuery1.FieldByName('IVA').AsFloat]);
          Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 11] := Format('%12.2f',[FrmRptBoletas.ADOQuery1.FieldByName('descuento').AsFloat]);
          Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

          Hoja.Cells.Item[fila, 12] := Format('%12.2f',[FrmRptBoletas.ADOQuery1.FieldByName('total_detalle').AsFloat]);
          Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

          FrmRptBoletas.ADOQuery1.Next;
          Fila := Fila + 1;
        end;


        // Guardar el archivo Excel
        Excel.ActiveWorkbook.SaveAs(DestinoFile,
                                   EmptyParam, EmptyParam, EmptyParam,
                                   EmptyParam, EmptyParam, xlNoChange,
                                   EmptyParam, EmptyParam, EmptyParam,
                                   EmptyParam, EmptyParam, 0);

        Excel.Quit;
        Excel.Disconnect;

        ShowMessage('Archivo Excel generado exitosamente: ' + DestinoFile);


      end;


    end;

    // Mostrar el reporte normal
    FrmRptBoletas.QuickRep1.Preview;
  end
  else
    ShowMessage('No hay Datos Disponibles!!!');

  FrmRptBoletas.ADOQuery1.Close;

  Button1.Visible := True;
  ProgressBar1.Position := 0;
end;

procedure TFrmFiltroBoletasD.Button2Click(Sender: TObject);
begin
  close;
end;





procedure TFrmFiltroBoletasD.chk_clasificacionClick(Sender: TObject);
begin
  if chk_clasificacion.Checked then
    cali.Enabled := True
  else
    cali.Enabled := False;
end;

procedure TFrmFiltroBoletasD.chk_proveedorClick(Sender: TObject);
begin
  if chk_proveedor.Checked then
    prove.Enabled := True
  else
    prove.Enabled := False;
end;

procedure TFrmFiltroBoletasD.FormActivate(Sender: TObject);
begin
  ProgressBar1.Position := 0;
  FrmRptboletas.ADOTable1.open;
  FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
end;

procedure TFrmFiltroBoletasD.FormCreate(Sender: TObject);
begin
  desde.date := date;
  hasta.date := date;
  qpro.Active := true;
  qcali.Active := true;
end;


end.
