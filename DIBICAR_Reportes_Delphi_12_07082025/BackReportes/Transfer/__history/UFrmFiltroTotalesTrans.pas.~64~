unit UFrmFiltroTotalesTrans;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, DBTables, UFrmRptTotalTrans,
  UFrmRptTransAgrupada,
  ExtCtrls, DBCtrls, Calendar, System.Variants,
  Mask, ComCtrls, decgral, QRExport, Vcl.OleServer, ExcelXP, Data.Win.ADODB,
  QuickRpt, Excel2000, QRNewXLSXFilt;

type
  TFrmFiltroTotalesTrans = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Panel3: TPanel;
    Button2: TButton;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    cbxoperador: TDBLookupComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Chk_operador: TCheckBox;
    CheckBox3: TCheckBox;
    Hola: TButton;
    Panel5: TPanel;
    chk_EntreBodegas: TCheckBox;
    cbx_BDestino: TDBLookupComboBox;
    cbx_Borigen: TDBLookupComboBox;
    Label7: TLabel;
    Label8: TLabel;
    DataSource3: TDataSource;
    DataSource4: TDataSource;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    Operador: TADOQuery;
    qBodega: TADOQuery;
    qBOrigen: TADOQuery;
    qBOrigenid_bodega: TIntegerField;
    qBOrigennombre: TWideStringField;
    qBDestino: TADOQuery;
    IntegerField2: TIntegerField;
    WideStringField1: TWideStringField;
    qrc_RepTransf: TQRCompositeReport;
    Operadorid_operador: TAutoIncField;
    Operadornombre: TWideStringField;
    QRXLSXFilter1: TQRXLSXFilter;
    chk_pdf: TCheckBox;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure qrc_RepTransfAddReports(Sender: TObject);
    procedure CheckBox3Click(Sender: TObject);
    procedure Chk_operadorClick(Sender: TObject);
    procedure chk_EntreBodegasClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure chk_excelClick(Sender: TObject);
    procedure chk_pdfClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroTotalesTrans: TFrmFiltroTotalesTrans;
  d: Integer;

implementation

uses DmBD, shared, UFrmFirma, UFrmAyuda;

{$R *.DFM}

procedure TFrmFiltroTotalesTrans.Button1Click(Sender: TObject);
var
  Fila: Integer;
  Fechas, s, s1, BDestino, BOrigen, filtro, filtro2, filtro3: string;
  PdfFile, ExcelFile: string;
  XLSfilter: TQRExcelFilter;
  Hoja: _WorkSheet;
  SubTotal, Total: real;
begin

  Application.CreateForm(TFrmRptTotalTransfer, FrmRptTotalTransfer);

  FrmRptTotalTransfer.fecha.caption := '';

  if cbxoperador.Text = '' then
    filtro3 := ''
  else
    filtro3 := ' and p.NOMBRE=' + quotedstr(cbxoperador.Text);

  FrmRptTotalTransfer.ADOQuery1.SQL.Clear;

  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    (' select t.id_transferencia, t.fecha as [fecha], t.id_borigen AS bodorigen, t.id_bdestino as boddestino,');

//  FrmRptTotalTransfer.ADOQuery1.SQL.Add
//    ('t.id_mov, SUM(d.Cant*(d.costounit*1.19)) AS TOTAL, b.NOMBRE as [BOrigen],');

  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('t.id_mov, SUM(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL, b.NOMBRE as [BOrigen],');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('b2.NOMBRE as [BDestino], p.NOMBRE,  CONCAT(t.DESCRIPCION, ' +
    quotedstr(' - ') + ', t.COMENTARIO) as [descrip_traspaso]');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('from transferenciahist t, detmovart d, bodega b, bodega b2, operador_transaccion o, operador p');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add('where t.id_mov=d.ID_mov and t.fecha>='
    + quotedstr(FechaBD(desde.Date)) + ' and t.fecha<=' +
    quotedstr(FechaBD(hasta.Date)) + '  ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('and d.Mov=1 and t.ID_BORIGEN=b.ID_BODEGA and t.ID_BDESTINO=b2.ID_BODEGA and o.ID_OPERADOR=p.ID_OPERADOR');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add('and o.N_REGISTRO=t.ID_TRANSFERENCIA');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('group by t.id_transferencia, t.fecha,  t.id_mov, b.NOMBRE, b2.NOMBRE, p.NOMBRE,');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('t.DESCRIPCION, t.COMENTARIO,t.id_borigen, t.id_bdestino');

  FrmRptTotalTransfer.ADOQuery1.SQL.Add('UNION ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('select t.id_transferencia, t.fecha as [fecha], t.id_borigen AS bodorigen,');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('t.id_bdestino as boddestino, t.id_mov,SUM(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL,');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('b.NOMBRE as [BOrigen], b2.NOMBRE as [BDestino], p.NOMBRE, CONCAT(t.DESCRIPCION, '
    + quotedstr(' - ') + ', t.COMENTARIO) as [descrip_traspaso]');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('from transferenciahist t, detmovart d, bodega b, bodega b2, operador_transaccion o, operador p');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add('where t.id_mov=d.ID_mov and t.fecha>='
    + quotedstr(FechaBD(desde.Date)) + ' and t.fecha<=' +
    quotedstr(FechaBD(hasta.Date)) + ' ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('and d.Mov=-1 and t.ID_BORIGEN=b.ID_BODEGA and t.ID_BDESTINO=b2.ID_BODEGA and o.ID_OPERADOR=p.ID_OPERADOR');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('and o.N_REGISTRO=t.ID_TRANSFERENCIA and t.ID_BDESTINO=2                           ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('group by t.id_transferencia, t.fecha,  t.id_mov, b.NOMBRE, b2.NOMBRE, p.NOMBRE,');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('t.DESCRIPCION, t.COMENTARIO,t.id_borigen, t.id_bdestino');

  FrmRptTotalTransfer.ADOQuery1.SQL.Add('UNION');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('select t.id_pedido, t.fecha_aceptacion as [fecha], t.bodega_origen AS bodorigen, ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('t.bodega_destino as boddestino, t.id_mov, SUM(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL,');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('b.NOMBRE as [BOrigen],  b2.NOMBRE as [BDestino], p.nombre, CONCAT(t.DESCRIPCION, '
    + quotedstr(' - ') + ', t.observacion)');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('from nota_pedido_hist t, detmovart d, bodega b, bodega b2, operador p  ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('where t.id_mov=d.ID_mov and t.fecha_aceptacion>=' +
    quotedstr(FechaBD(desde.Date)) + ' ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add('and t.fecha_aceptacion<=' +
    quotedstr(FechaBD(hasta.Date)) + ' and d.Mov=1    ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('and t.bodega_origen=b.ID_BODEGA and t.bodega_destino=b2.ID_BODEGA');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('and t.op_autoriza=p.ID_OPERADOR       ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('group by t.id_pedido, t.fecha_aceptacion, t.bodega_origen, t.bodega_destino,');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('t.id_mov, b.NOMBRE, b2.NOMBRE, p.NOMBRE, t.OBSERVACION, t.descripcion');

  FrmRptTotalTransfer.ADOQuery1.SQL.Add('UNION');

  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('select t.id_transferencia, t.fecha as [fecha], t.id_borigen AS bodorigen, t.id_bdestino as boddestino,');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('t.id_mov, SUM(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL, b.NOMBRE as [BOrigen],                            ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('b2.NOMBRE as [BDestino], p.NOMBRE,  CONCAT(t.DESCRIPCION, ' +
    quotedstr(' - ') + ', t.COMENTARIO) as [descrip_traspaso]');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('from transferencia t, detmovart d, bodega b, bodega b2, operador_transaccion o, operador p');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add('where t.id_mov=d.ID_mov and t.fecha>='
    + quotedstr(FechaBD(desde.Date)) + ' and t.fecha<=' +
    quotedstr(FechaBD(hasta.Date)) + '  ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('and d.Mov=1 and t.ID_BORIGEN=b.ID_BODEGA and t.ID_BDESTINO=b2.ID_BODEGA and o.ID_OPERADOR=p.ID_OPERADOR');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('and o.N_REGISTRO=t.ID_TRANSFERENCIA  ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('group by t.id_transferencia, t.fecha,  t.id_mov, b.NOMBRE, b2.NOMBRE, p.NOMBRE,');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('t.DESCRIPCION, t.COMENTARIO, t.id_borigen, t.id_bdestino');

  FrmRptTotalTransfer.ADOQuery1.SQL.Add('UNION');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('select t.id_transferencia, t.fecha as [fecha], t.id_borigen AS bodorigen,       ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('t.id_bdestino as boddestino, t.id_mov,SUM(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL,  ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('b.NOMBRE as [BOrigen], b2.NOMBRE as [BDestino], p.NOMBRE, CONCAT(t.DESCRIPCION, '
    + quotedstr(' - ') + ', t.COMENTARIO) as [descrip_traspaso]');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('from transferencia t, detmovart d, bodega b, bodega b2, operador_transaccion o, operador p');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add('where t.id_mov=d.ID_mov and t.fecha>='
    + quotedstr(FechaBD(desde.Date)) + ' and t.fecha<=' +
    quotedstr(FechaBD(hasta.Date)) + '  ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('and d.Mov=-1 and t.ID_BORIGEN=b.ID_BODEGA and t.ID_BDESTINO=b2.ID_BODEGA and o.ID_OPERADOR=p.ID_OPERADOR');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('and o.N_REGISTRO=t.ID_TRANSFERENCIA and t.ID_BDESTINO=2                         ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('group by t.id_transferencia, t.fecha,  t.id_mov, b.NOMBRE, b2.NOMBRE, p.NOMBRE,');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('t.DESCRIPCION, t.COMENTARIO, t.id_borigen, t.id_bdestino');

  FrmRptTotalTransfer.ADOQuery1.SQL.Add('UNION');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('select t.id_pedido, t.fecha_aceptacion as [fecha], t.bodega_origen AS bodorigen,                                            ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('t.bodega_destino as boddestino, t.id_mov, SUM(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL,                                          ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('b.NOMBRE as [BOrigen],  b2.NOMBRE as [BDestino], p.nombre, CONCAT(t.DESCRIPCION, '
    + quotedstr(' - ') + ', t.observacion) as [descrip_traspaso]');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('from nota_pedido t, detmovart d, bodega b, bodega b2, operador p                ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('where t.id_mov=d.ID_mov and t.fecha_aceptacion>=' +
    quotedstr(FechaBD(desde.Date)) + '                    ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add('and t.fecha_aceptacion<=' +
    quotedstr(FechaBD(hasta.Date)) +
    ' and d.Mov=1                                ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('and t.bodega_origen=b.ID_BODEGA and t.bodega_destino=b2.ID_BODEGA              ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('and t.op_autoriza=p.ID_OPERADOR                                                ');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('group by t.id_pedido, t.fecha_aceptacion, t.bodega_origen, t.bodega_destino,');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('t.id_mov, b.NOMBRE, b2.NOMBRE, p.NOMBRE, t.OBSERVACION, t.descripcion');
  FrmRptTotalTransfer.ADOQuery1.SQL.Add
    ('order by bodorigen, boddestino, fecha');


  FrmRptTotalTransfer.ADOQuery1.open;
  FrmRptTotalTransfer.ADOTable1.open;
  FrmRptTotalTransfer.FechaP.caption := 'Desde ' + FormatDateTime('dd-mm-yyyy',
    desde.Date) + ' Hasta ' + FormatDateTime('dd-mm-yyyy', hasta.Date);


  s:=FrmRptTotalTransfer.ADOQuery1.SQL.Text;
  if chk_pdf.Checked then
  begin

    PdfFile := ExtractFilePath(Application.ExeName) + 'Informetraspaso_' +
      FormatDateTime('yyyymmdd', Date) + '_' + FormatDateTime('hhnnss', time);
    FrmRptTotalTransfer.gtPDFEngine1.FileName := PdfFile;
    FrmRptTotalTransfer.gtPDFEngine1.Preferences.ShowSetupDialog := false;
    FrmRptTotalTransfer.gtQRExportInterface2.Engine :=
      FrmRptTotalTransfer.gtPDFEngine1;
    FrmRptTotalTransfer.gtQRExportInterface2.RenderDocument
      (FrmRptTotalTransfer.QuickRep1, false);
    ShowMessage('Se Genero el Archivo: ' + PdfFile + '.pdf');

  end
  else if chk_excel.Checked then
  begin

    { ExcelFile := ExtractFilePath(Application.ExeName) + 'Informetraspaso_' +
      FormatDateTime('yyyymmdd', Date) + '_' + FormatDateTime('hhnnss', time);
      FrmRptTotalTransfer.gtExcelEngine1.FileName := ExcelFile;
      FrmRptTotalTransfer.gtExcelEngine1.Preferences.ShowSetupDialog := false;
      FrmRptTotalTransfer.gtQRExportInterface1.Engine :=
      FrmRptTotalTransfer.gtExcelEngine1;
      FrmRptTotalTransfer.gtQRExportInterface1.RenderDocument
      (FrmRptTotalTransfer.QuickRep1, false);
      ShowMessage('Se Genero el Archivo: ' + ExcelFile + '.xls'); }

    Fechas := DatetoStr(desde.DateTime) + '_' + DatetoStr(hasta.DateTime);
    SaveDialog1.FileName := 'Resumen_Traspasos_' + Fechas + '.xls';

    if SaveDialog1.Execute then
    begin
      ExcelFile := SaveDialog1.FileName;
      // Abrimos excel
      Excel.Connect;

      // Creamos un nuevo libro con tres hojas (predeterminado)
      Excel.Workbooks.Add(NULL, 0);

      {
        Con esto oculto el archivo que se esta generando
        01/04/2020
        by A.N.
      }
      Excel.Visible[0] := false;

      // Apuntamos a la primera hoja y le cambiamos el nombre
      Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
      Hoja.Name := 'Informe de Traspasos';

      // Generar el encabezado del archivo excel y determino propiedades gráficas
      Hoja.Cells.Item[1, 1] := FrmRptTotalTransfer.ADOTable1.FieldByName
        ('nombre').AsString;
      Hoja.Range['A1', 'C1'].MergeCells := True;
      Hoja.Range['A1', 'C1'].Font.Bold := True;
      Hoja.Range['A1', 'C1'].Font.Color := clBlack;
      Hoja.Range['A1', 'C1'].Borders.Color := clBlack;
      Hoja.Range['A1', 'C1'].Interior.Color := clMoneyGreen; // clLime;

      Hoja.Cells.Item[2, 1] := 'Dirección: ' +
        FrmRptTotalTransfer.ADOTable1.FieldByName('direccion').AsString;
      Hoja.Range['A2', 'C2'].MergeCells := True;
      Hoja.Range['A2', 'C2'].Font.Bold := True;
      Hoja.Range['A2', 'C2'].Font.Color := clBlack;
      Hoja.Range['A2', 'C2'].Borders.Color := clBlack;
      Hoja.Range['A2', 'C2'].Interior.Color := clMoneyGreen;

      Hoja.Cells.Item[3, 1] := 'Teléfono: ' +
        FrmRptTotalTransfer.ADOTable1.FieldByName('telefono').AsString;;
      Hoja.Range['A3', 'C3'].MergeCells := True;
      Hoja.Range['A3', 'C3'].Font.Bold := True;
      Hoja.Range['A3', 'C3'].Font.Color := clBlack;
      Hoja.Range['A3', 'C3'].Borders.Color := clBlack;
      Hoja.Range['A3', 'C3'].Interior.Color := clMoneyGreen;

      Hoja.Cells.Item[4, 1] := 'Rango de Fechas:  desde ' +
        FormatDateTime(' dd - mm - yyyy ', desde.Date) + ' hasta ' +
        FormatDateTime(' dd - mm - yyyy ', hasta.Date);
      Hoja.Range[' A4 ', 'C4'].MergeCells := True;
      Hoja.Range['A4', 'C4'].Font.Bold := True;
      Hoja.Range['A4', 'C4'].Font.Color := clBlack;
      Hoja.Range['A4', 'C4'].Borders.Color := clBlack;
      Hoja.Range['A4', 'C4'].Interior.Color := clMoneyGreen;

      // TITULO DEL REPORTE
      Hoja.Cells.Item[6, 1] := 'INFORME DE TRASPASOS';
      Hoja.Range['A6', 'G6'].Font.Bold := True;
      Hoja.Range['A6', 'G6'].Font.Color := clBlack;
      Hoja.Range['A6', 'G6'].MergeCells := True;
      Hoja.Range['A6', 'G6'].Borders.Color := clBlack;
      Hoja.Range['A6', 'G6'].Interior.Color := clMoneyGreen;
      Hoja.Range['A6', 'G6'].HorizontalAlignment := xlCenter;

      // ENCABEZADOS DE LOS DATOS
      Hoja.Cells.Item[7, 1] := 'Bodega Origen';
      Hoja.Range['A7', 'A7'].Font.Bold := True;
      Hoja.Range['A7', 'A7'].Font.Color := clBlack;
      Hoja.Range['A7', 'A7'].Borders.Color := clBlack;
      Hoja.Range['A7', 'A7'].Interior.Color := clMoneyGreen;
      Hoja.Range['A7', 'A7'].HorizontalAlignment := xlCenter;
      Hoja.Range['A7', 'A7'].WrapText := True;

      Hoja.Cells.Item[7, 2] := 'Bodega Destino';
      Hoja.Range['B7', 'B7'].Font.Bold := True;
      Hoja.Range['B7', 'B7'].Font.Color := clBlack;
      Hoja.Range['B7', 'B7'].Borders.Color := clBlack;
      Hoja.Range['B7', 'B7'].Interior.Color := clMoneyGreen;
      Hoja.Range['B7', 'B7'].HorizontalAlignment := xlCenter;
      Hoja.Range['B7', 'B7'].WrapText := True;

      Hoja.Cells.Item[7, 3] := 'Nº Transacción';
      Hoja.Range['C7', 'C7'].Font.Bold := True;
      Hoja.Range['C7', 'C7'].Font.Color := clBlack;
      Hoja.Range['C7', 'C7'].Borders.Color := clBlack;
      Hoja.Range['C7', 'C7'].Interior.Color := clMoneyGreen;
      Hoja.Range['C7', 'C7'].HorizontalAlignment := xlCenter;
      Hoja.Range['C7', 'C7'].WrapText := True;

      Hoja.Cells.Item[7, 4] := 'Fecha';
      Hoja.Range['D7', 'D7'].Font.Bold := True;
      Hoja.Range['D7', 'D7'].Font.Color := clBlack;
      Hoja.Range['D7', 'D7'].Borders.Color := clBlack;
      Hoja.Range['D7', 'D7'].Interior.Color := clMoneyGreen;
      Hoja.Range['D7', 'D7'].HorizontalAlignment := xlCenter;
      Hoja.Range['D7', 'D7'].WrapText := True;

      Hoja.Cells.Item[7, 5] := 'Operador';
      Hoja.Range['E7', 'E7'].Font.Bold := True;
      Hoja.Range['E7', 'E7'].Font.Color := clBlack;
      Hoja.Range['E7', 'E7'].Borders.Color := clBlack;
      Hoja.Range['E7', 'E7'].Interior.Color := clMoneyGreen;
      Hoja.Range['E7', 'E7'].HorizontalAlignment := xlCenter;
      Hoja.Range['E7', 'E7'].WrapText := True;

      Hoja.Cells.Item[7, 6] := 'Comentario';
      Hoja.Range['F7', 'F7'].Font.Bold := True;
      Hoja.Range['F7', 'F7'].Font.Color := clBlack;
      Hoja.Range['F7', 'F7'].Borders.Color := clBlack;
      Hoja.Range['F7', 'F7'].Interior.Color := clMoneyGreen;
      Hoja.Range['F7', 'F7'].HorizontalAlignment := xlCenter;
      Hoja.Range['F7', 'F7'].WrapText := True;

      Hoja.Cells.Item[7, 7] := 'Total c/IVA';
      Hoja.Range['G7', 'G7'].Font.Bold := True;
      Hoja.Range['G7', 'G7'].Font.Color := clBlack;
      Hoja.Range['G7', 'G7'].Borders.Color := clBlack;
      Hoja.Range['G7', 'G7'].Interior.Color := clMoneyGreen;
      Hoja.Range['G7', 'G7'].HorizontalAlignment := xlCenter;
      Hoja.Range['G7', 'G7'].WrapText := True;

      // Determinamos los anchos de columnas
      Hoja.Range['A1', 'A1'].ColumnWidth := 20; { 1 }
      Hoja.Range['B1', 'B1'].ColumnWidth := 20; { 2 }
      Hoja.Range['C1', 'C1'].ColumnWidth := 19; { 3 }
      Hoja.Range['D1', 'D1'].ColumnWidth := 11; { 4 }
      Hoja.Range['E1', 'E1'].ColumnWidth := 20; { 5 }
      Hoja.Range['F1', 'F1'].ColumnWidth := 50; { 6 }
      Hoja.Range['G1', 'G1'].ColumnWidth := 17; { 7 }

      ModuloBD.Q1.Close;
      ModuloBD.Q1.SQL.Clear;
      ModuloBD.Q1.SQL.Add(s);
      ModuloBD.Q1.open;

      Fila := 8;
      SubTotal := 0;
      Total := 0;
      ModuloBD.Q1.DisableControls;
      while Not(ModuloBD.Q1.Eof) do
      begin
        if (Fila mod 2) = 0 then
          Color := clWhite
        else
          Color := clSilver;

         SubTotal := ModuloBD.Q1.FieldByName('Total').AsFloat;
         Total := Total + SubTotal;

        Hoja.Cells.Item[Fila, 1] := ModuloBD.Q1.FieldByName('BOrigen').AsString;
        Hoja.Range['A' + IntToStr(Fila), 'A' + IntToStr(Fila)
          ].Interior.Color := Color;

        Hoja.Cells.Item[Fila, 2] := ModuloBD.Q1.FieldByName('BDestino')
          .AsString;
        Hoja.Range['B' + IntToStr(Fila), 'B' + IntToStr(Fila)
          ].Interior.Color := Color;

        Hoja.Cells.Item[Fila, 3] := ModuloBD.Q1.FieldByName
          ('id_transferencia').AsString;
        Hoja.Range['C' + IntToStr(Fila), 'C' + IntToStr(Fila)
          ].Interior.Color := Color;

        Hoja.Range['D' + IntToStr(Fila), 'D' + IntToStr(Fila)
          ].NumberFormat := '@';
        Hoja.Cells.Item[Fila, 4] := FormatDateTime('dd-mm-yyyy',
          ModuloBD.Q1.FieldByName('fecha').AsDateTime);
        Hoja.Range['D' + IntToStr(Fila), 'D' + IntToStr(Fila)
          ].Interior.Color := Color;

        Hoja.Cells.Item[Fila, 5] := ModuloBD.Q1.FieldByName('NOMBRE').AsString;
        Hoja.Range['E' + IntToStr(Fila), 'E' + IntToStr(Fila)
          ].Interior.Color := Color;

        Hoja.Cells.Item[Fila, 6] := ModuloBD.Q1.FieldByName
          ('descrip_traspaso').AsString;
        Hoja.Range['F' + IntToStr(Fila), 'F' + IntToStr(Fila)
          ].Interior.Color := Color;

        Hoja.Cells.Item[Fila, 7] := FormatFloat('0.000',
          ModuloBD.Q1.FieldByName('total').AsFloat);
        Hoja.Range['G' + IntToStr(Fila), 'G' + IntToStr(Fila)
          ].Interior.Color := Color;

        ModuloBD.Q1.Next;
        Fila := Fila + 1;
      end;

      Hoja.Cells.Item[fila+2, 1] := 'TOTALES';
      Hoja.Cells.Item[fila+2, 7] := Format('%12.2f', [Total]);

      ModuloBD.Q1.EnableControls;

      Excel.ActiveWorkbook.SaveAs(ExcelFile, EmptyParam, EmptyParam, EmptyParam,
        EmptyParam, EmptyParam, xlNoChange, EmptyParam, EmptyParam, EmptyParam,
        EmptyParam, 0);

      Excel.Quit;
      Excel.Disconnect;
      //ShowMessage('Se Genero el Archivo: ' + ExcelFile);
      qrc_RepTransf.Preview;
    end;

  end
  else
  begin
    qrc_RepTransf.Preview;

  end;

  FrmRptTotalTransfer.ADOTable1.Close;

end;

procedure TFrmFiltroTotalesTrans.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroTotalesTrans.CheckBox3Click(Sender: TObject);
begin
  if CheckBox3.Checked then
  begin
    Chk_operador.Checked := false;
    chk_EntreBodegas.Checked := false;
    cbxoperador.Enabled := false;
    cbx_Borigen.Enabled := false;
    cbx_BDestino.Enabled := false;
    desde.Enabled := True;
    hasta.Enabled := True;
  end;
end;

procedure TFrmFiltroTotalesTrans.chk_EntreBodegasClick(Sender: TObject);
begin

  if chk_EntreBodegas.Checked then
  begin
    Chk_operador.Checked := false;
    CheckBox3.Checked := false;
    desde.Enabled := false;
    hasta.Enabled := false;
    cbxoperador.Enabled := false;
    cbx_Borigen.Enabled := True;
    cbx_BDestino.Enabled := True;
  end;

end;

procedure TFrmFiltroTotalesTrans.chk_excelClick(Sender: TObject);
begin
  chk_pdf.Checked := false;
end;

procedure TFrmFiltroTotalesTrans.Chk_operadorClick(Sender: TObject);
begin
  if Chk_operador.Checked then
  begin
    CheckBox3.Checked := false;
    chk_EntreBodegas.Checked := false;
    cbxoperador.Enabled := True;
    desde.Enabled := false;
    hasta.Enabled := false;
    cbx_Borigen.Enabled := false;
    cbx_BDestino.Enabled := false;
  end;

end;

procedure TFrmFiltroTotalesTrans.chk_pdfClick(Sender: TObject);
begin
  chk_excel.Checked := false;

end;

procedure TFrmFiltroTotalesTrans.FormActivate(Sender: TObject);
var
  i: Integer;
begin
  d := 4;
  FormatSettings.ShortDateFormat := 'DD/MM/YYYY';

end;

procedure TFrmFiltroTotalesTrans.FormCreate(Sender: TObject);
begin
  Application.CreateForm(TFrmRptTotalTransfer, FrmRptTotalTransfer);
  desde.Date := Date;
  hasta.Date := Date;

end;

procedure TFrmFiltroTotalesTrans.FormShow(Sender: TObject);
begin
  if not Operador.Active then
    Operador.Active := True;

  if not qBodega.Active then
    qBodega.Active := True;

  if not qBOrigen.Active then
    qBOrigen.Active := True;

  if not qBDestino.Active then
    qBDestino.Active := True;

end;

procedure TFrmFiltroTotalesTrans.hastaExit(Sender: TObject);
Var
  fecha1, fecha2: string;
  dia1, dia2: TDateTime;
begin
  FormatSettings.DateSeparator := '-';
  FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

  fecha1 := DatetoStr(desde.DateTime);
  fecha2 := DatetoStr(hasta.DateTime);
  dia1 := EncodeDate(strtoint(copy(fecha1, 1, 4)), strtoint(copy(fecha1, 6, 2)),
    strtoint(copy(fecha1, 9, 2)));
  dia2 := EncodeDate(strtoint(copy(fecha2, 1, 4)), strtoint(copy(fecha2, 6, 2)),
    strtoint(copy(fecha2, 9, 2)));

  if dia2 < dia1 then
  begin
    ShowMessage('La fecha ''hasta'' no puede ser menor que la fecha ''desde''');
    hasta.SetFocus;
  end;
end;

procedure TFrmFiltroTotalesTrans.HolaClick(Sender: TObject);
begin
  // Application.HelpJump('reporte_transferencias');
  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFrmFiltroTotalesTrans.qrc_RepTransfAddReports(Sender: TObject);
begin
  qrc_RepTransf.Reports.Add(FrmRptTotalTransfer.QuickRep1);
  qrc_RepTransf.Reports.Add(FrmFirma.qrp_Firma);

end;

end.
