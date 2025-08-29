unit UFrmFiltroTotalesTrans;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, UFrmRptTotalTrans,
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
    Operadorid_operador: TAutoIncField;
    Operadornombre: TWideStringField;
    QRXLSXFilter1: TQRXLSXFilter;
    Panel2: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    cbx_periodo: TDBLookupComboBox;
    Txt_NumPeriodo: TEdit;
    chk_periodo: TCheckBox;
    dsPeriodo: TDataSource;
    qPeriodo: TADOQuery;
    ProgressBar1: TProgressBar;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure CheckBox3Click(Sender: TObject);
    procedure Chk_operadorClick(Sender: TObject);
    procedure chk_EntreBodegasClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure chk_pdfClick(Sender: TObject);
    procedure cbx_periodoClick(Sender: TObject);
    procedure chk_periodoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroTotalesTrans: TFrmFiltroTotalesTrans;
  d: Integer;

implementation

uses DmBD, shared, UFrmFirma, UFrmAyuda, FuncionesGenericasMethodo;

{$R *.DFM}

procedure TFrmFiltroTotalesTrans.Button1Click(Sender: TObject);
var

   Fila : Integer;

   Fechas, s, s1, BDestino, BOrigen, filtro, filtro2, filtro3, PdfFile, ExcelFile, s2, s3, s4, s5, s6, IdBodegaMerma,
   NombreLog, FiltroPeriodo, FiltroFechaT, FiltroFechaNP : string;

   XLSfilter : TQRExcelFilter;

   Hoja: _WorkSheet;

   SubTotal, Total : real;

   Arch:TextFile;

   IdMovAnt, IdMovActual, IdPeriodoAnt : integer;

   FInicio,FTermino:TDate;

begin

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   //Application.CreateForm(TFrmRptTotalTransfer, FrmRptTotalTransfer);

   FrmRptTotalTransfer.fecha.caption := '';

   if   cbxoperador.Text = ''
   then filtro3 := ''
   else filtro3 := ' and p.NOMBRE=' + quotedstr(cbxoperador.Text);


   FiltroFechaT  := '';
   FiltroFechaNP := '';

   if CheckBox3.Checked then begin

      FiltroFechaT  := ' and t.fecha>='+quotedstr(FechaBD(desde.Date))+' and t.fecha<='+quotedstr(FechaBD(hasta.Date))+' ';
      FiltroFechaNP := ' and t.fecha_aceptacion>='+quotedstr(FechaBD(desde.Date))+' and t.fecha_aceptacion<='+quotedstr(FechaBD(hasta.Date))+' ';

   end;

   FiltroPeriodo := '';

   if chk_periodo.Checked then begin

      if Trim(Txt_NumPeriodo.Text) = '' then begin

         ShowMessage('Debe seleccionar un periodo.');
         Exit;

      end;

      s := 'select finicio, ftermino, id_mov from periodo where id_periodo='+Txt_NumPeriodo.Text;

      PQueryADO(ModuloBD.qSS, s, 'o', '');

      IdMovActual  := ModuloBD.qSS.FieldByName('id_mov').AsInteger;
      FInicio      := ModuloBD.qSS.FieldByName('finicio').AsDateTime;
      FTermino     := ModuloBD.qSS.FieldByName('ftermino').AsDateTime;
      IdPeriodoAnt := StrToInt(Txt_NumPeriodo.Text)-1;

      if IdPeriodoAnt = 0 then begin

         IdPeriodoAnt := 1;
         IdMovAnt     := 0;

      end
      else begin

         s := 'select id_mov from periodo where id_periodo='+IntToStr(IdPeriodoAnt);

         PQueryADO(ModuloBD.qSS, s, 'o', '');

         IdMovAnt := ModuloBD.qSS.FieldByName('id_mov').AsInteger;

      end;

      FiltroPeriodo  := ' and t.id_mov>'+IntToStr(IdMovAnt)+' and t.id_mov<'+IntToStr(IdMovActual);
      Desde.DateTime := FInicio;
      Hasta.DateTime := FTermino;

   end;

   s := 'select id_bodega from bodega where merma=1';

   PQueryADO(ModuloBD.qSS1,s,'o','');

   IdBodegaMerma := ModuloBD.qSS1.FieldByName('id_bodega').AsString;

   // TransferenciaHist

   s := 'select t.id_transferencia as [NroFolio], t.fecha as [fecha], t.id_borigen AS bodorigen, t.id_bdestino as boddestino, '
      + 't.id_mov, SUM(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL, b.NOMBRE as [BOrigen], '
      + 'b2.NOMBRE as [BDestino], p.NOMBRE,  CONCAT(t.DESCRIPCION, '+quotedstr(' - ')
      + ', t.COMENTARIO) as [descrip_traspaso] '
      + 'from transferenciahist t, detmovart d, bodega b, bodega b2, operador p '
      + 'where t.id_mov=d.ID_mov '
      + FiltroFechaT
      + FiltroPeriodo
      + ' and d.Mov=1 and t.ID_BORIGEN=b.ID_BODEGA and t.ID_BDESTINO=b2.ID_BODEGA and t.ID_OPERADOR=p.ID_OPERADOR '
      + 'group by t.id_transferencia, t.fecha, t.id_mov, b.NOMBRE, b2.NOMBRE, p.NOMBRE, t.DESCRIPCION, '
      + 't.COMENTARIO,t.id_borigen, t.id_bdestino ';

   // TransferenciaHist

   s1 := 'select t.id_transferencia as [NroFolio], t.fecha as [fecha], t.id_borigen AS bodorigen, '
       + 't.id_bdestino as boddestino, t.id_mov,SUM(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL, '
       + 'b.NOMBRE as [BOrigen], b2.NOMBRE as [BDestino], p.NOMBRE, CONCAT(t.DESCRIPCION, '+quotedstr(' - ')
       + ', t.COMENTARIO) as [descrip_traspaso] '
       + 'from transferenciahist t, detmovart d, bodega b, bodega b2, operador p '
       + 'where t.id_mov=d.ID_mov '
       + FiltroFechaT
       + FiltroPeriodo
       + ' and d.Mov=-1 and t.ID_BORIGEN=b.ID_BODEGA and t.ID_BDESTINO=b2.ID_BODEGA '
       + 'and t.ID_OPERADOR=p.ID_OPERADOR and t.ID_BDESTINO='+IdBodegaMerma
       + ' group by t.id_transferencia, t.fecha, t.id_mov, b.NOMBRE, b2.NOMBRE, '
       + 'p.NOMBRE, t.DESCRIPCION, t.COMENTARIO,t.id_borigen, t.id_bdestino ';

   // Nota_Pedido_Hist
   s2 := 'select t.id_pedido as [NroFolio], t.fecha_aceptacion as [fecha], t.bodega_origen AS bodorigen, '
       + 't.bodega_destino as boddestino, t.id_mov, SUM(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL, '
       + 'b.NOMBRE as [BOrigen],  b2.NOMBRE as [BDestino], p.nombre, CONCAT(t.DESCRIPCION, '+quotedstr(' - ')
       + ', t.observacion) '
       + 'from nota_pedido_hist t, detmovart d, bodega b, bodega b2, operador p '
       + 'where t.id_mov=d.ID_mov and d.Mov=1 '
       + FiltroFechaNP
       + FiltroPeriodo
       + ' and t.bodega_origen=b.ID_BODEGA and t.bodega_destino=b2.ID_BODEGA and t.op_autoriza=p.ID_OPERADOR '
       + 'group by t.id_pedido, t.fecha_aceptacion, t.bodega_origen, t.bodega_destino, t.id_mov, b.NOMBRE, '
       + 'b2.NOMBRE, p.NOMBRE, t.OBSERVACION, t.descripcion ';

   s3 := 'select t.id_transferencia as [NroFolio], t.fecha as [fecha], t.id_borigen AS bodorigen, t.id_bdestino as boddestino, '
       + 't.id_mov, SUM(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL, b.NOMBRE as [BOrigen], '
       + 'b2.NOMBRE as [BDestino], p.NOMBRE,  CONCAT(t.DESCRIPCION, '+quotedstr(' - ')
       + ', t.COMENTARIO) as [descrip_traspaso] '
       + 'from transferencia t, detmovart d, bodega b, bodega b2, operador p '
       + 'where t.id_mov=d.ID_mov '
       + FiltroFechaT
       + FiltroPeriodo
       + 'and d.Mov=1 and t.ID_BORIGEN=b.ID_BODEGA and t.ID_BDESTINO=b2.ID_BODEGA and t.ID_OPERADOR=p.ID_OPERADOR '
       + 'group by t.id_transferencia, t.fecha, t.id_mov, b.NOMBRE, b2.NOMBRE, p.NOMBRE, '
       + 't.DESCRIPCION, t.COMENTARIO, t.id_borigen, t.id_bdestino ';

   s4 := 'select t.id_transferencia as [NroFolio], t.fecha as [fecha], t.id_borigen AS bodorigen, '
       + 't.id_bdestino as boddestino, t.id_mov,SUM(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL, '
       + 'b.NOMBRE as [BOrigen], b2.NOMBRE as [BDestino], p.NOMBRE, CONCAT(t.DESCRIPCION, '+quotedstr(' - ')
       + ', t.COMENTARIO) as [descrip_traspaso] '
       + 'from transferencia t, detmovart d, bodega b, bodega b2, operador p '
       + 'where t.id_mov=d.ID_mov '
       + FiltroFechaT
       + FiltroPeriodo
       + ' and d.Mov=-1 and t.ID_BORIGEN=b.ID_BODEGA and t.ID_BDESTINO=b2.ID_BODEGA '
       + 'and t.ID_OPERADOR=p.ID_OPERADOR and t.ID_BDESTINO='+IdBodegaMerma
       + ' group by t.id_transferencia, t.fecha, t.id_mov, b.NOMBRE, b2.NOMBRE, p.NOMBRE,t.DESCRIPCION, '
       +' t.COMENTARIO, t.id_borigen, t.id_bdestino ';

   // Nota_Pedido

   s5 := 'select t.id_pedido as [NroFolio], t.fecha_aceptacion as [fecha], t.bodega_origen AS bodorigen, '
       + 't.bodega_destino as boddestino, t.id_mov, SUM(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL, '
       + 'b.NOMBRE as [BOrigen],  b2.NOMBRE as [BDestino], p.nombre, CONCAT(t.DESCRIPCION, '+quotedstr(' - ')
       + ', t.observacion) as [descrip_traspaso] '
       + 'from nota_pedido t, detmovart d, bodega b, bodega b2, operador p '
       + 'where t.id_mov=d.ID_mov and d.Mov=1 '
       + FiltroFechaNP
       + FiltroPeriodo
       + ' and t.bodega_origen=b.ID_BODEGA and t.bodega_destino=b2.ID_BODEGA and t.op_autoriza=p.ID_OPERADOR '
       + 'group by t.id_pedido, t.fecha_aceptacion, t.bodega_origen, t.bodega_destino, t.id_mov, '
       + 'b.NOMBRE, b2.NOMBRE, p.NOMBRE, t.OBSERVACION, t.descripcion '
       + 'order by bodorigen, boddestino, fecha';

   s6 := s + ' UNION ' + s1 + ' UNION ' + s2 + ' UNION ' + s3 + ' UNION ' + s4 + ' UNION ' + s5;

   FrmRptTotalTransfer.ADOQuery1.SQL.Clear;
   FrmRptTotalTransfer.ADOQuery1.SQL.Add(s6);

   NombreLog:=ExtractFilePath(ParamStr(0))+'QueryRptTraspasos.txt';

   AssignFile(Arch,NombreLog);
     {$i-}
   system.append(Arch);
     {$i+}

   if IOResult<>0 then
   Rewrite(Arch);

   Writeln(Arch,s6);
   CloseFile(Arch);

   FrmRptTotalTransfer.ADOQuery1.open;

   FrmRptTotalTransfer.ADOTable1.open;

   FrmRptTotalTransfer.FechaP.caption := 'Desde ' + FormatDateTime('dd-mm-yyyy', desde.Date) + ' Hasta ' + FormatDateTime('dd-mm-yyyy', hasta.Date);


   if FrmRptTotalTransfer.ADOQuery1.Eof then begin

      ShowMessage('No existen datos para mostrar');

      Exit;

   end;

   s := FrmRptTotalTransfer.ADOQuery1.SQL.Text;

   if chk_excel.Checked then begin

      Fechas := DatetoStr(desde.DateTime) + '_' + DatetoStr(hasta.DateTime);

      SaveDialog1.FileName := 'Resumen_Traspasos_' + Fechas + '.xls';

      if SaveDialog1.Execute then begin

         ExcelFile := SaveDialog1.FileName;

         Excel.Connect;

         Excel.Workbooks.Add(NULL, 0);

         Excel.Visible[0] := false;

         Hoja := Excel.Worksheets.Item[1] as _WorkSheet;

         Hoja.Name := 'Informe de Traspasos';

         Hoja.Cells.Item[1, 1] := FrmRptTotalTransfer.ADOTable1.FieldByName('nombre').AsString;
         Hoja.Range['A1', 'C1'].MergeCells := True;
         Hoja.Range['A1', 'C1'].Font.Bold := True;
         Hoja.Range['A1', 'C1'].Font.Color := clBlack;
         Hoja.Range['A1', 'C1'].Borders.Color := clBlack;
         Hoja.Range['A1', 'C1'].Interior.Color := clMoneyGreen; // clLime;

         Hoja.Cells.Item[2, 1] := 'Dirección: ' + FrmRptTotalTransfer.ADOTable1.FieldByName('direccion').AsString;
         Hoja.Range['A2', 'C2'].MergeCells := True;
         Hoja.Range['A2', 'C2'].Font.Bold := True;
         Hoja.Range['A2', 'C2'].Font.Color := clBlack;
         Hoja.Range['A2', 'C2'].Borders.Color := clBlack;
         Hoja.Range['A2', 'C2'].Interior.Color := clMoneyGreen;

         Hoja.Cells.Item[3, 1] := 'Teléfono: ' + FrmRptTotalTransfer.ADOTable1.FieldByName('telefono').AsString;;
         Hoja.Range['A3', 'C3'].MergeCells := True;
         Hoja.Range['A3', 'C3'].Font.Bold := True;
         Hoja.Range['A3', 'C3'].Font.Color := clBlack;
         Hoja.Range['A3', 'C3'].Borders.Color := clBlack;
         Hoja.Range['A3', 'C3'].Interior.Color := clMoneyGreen;

         Hoja.Cells.Item[4, 1] := 'Rango de Fechas:  desde ' + FormatDateTime(' dd - mm - yyyy ', desde.Date) + ' hasta ' + FormatDateTime(' dd - mm - yyyy ', hasta.Date);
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

         Fila     := 8;
         SubTotal := 0;
         Total    := 0;

         ModuloBD.Q1.DisableControls;

         ProgressBar1.Min      := 0;
         ProgressBar1.Position := 0;
         ProgressBar1.Max      := ModuloBD.Q1.RecordCount;

         while not(ModuloBD.Q1.Eof) do begin

            if   (Fila mod 2) = 0
            then Color := clWhite
            else Color := clSilver;

            SubTotal := ModuloBD.Q1.FieldByName('Total').AsFloat;
            Total    := Total + SubTotal;

            Hoja.Cells.Item[Fila, 1] := ModuloBD.Q1.FieldByName('BOrigen').AsString;
            Hoja.Range['A' + IntToStr(Fila), 'A' + IntToStr(Fila)].Interior.Color := Color;

            Hoja.Cells.Item[Fila, 2] := ModuloBD.Q1.FieldByName('BDestino').AsString;
            Hoja.Range['B' + IntToStr(Fila), 'B' + IntToStr(Fila)].Interior.Color := Color;

            Hoja.Cells.Item[Fila, 3] := ModuloBD.Q1.FieldByName('NroFolio').AsString;
            Hoja.Range['C' + IntToStr(Fila), 'C' + IntToStr(Fila)].Interior.Color := Color;

            Hoja.Range['D' + IntToStr(Fila), 'D' + IntToStr(Fila)].NumberFormat := '@';
            Hoja.Cells.Item[Fila, 4] := FormatDateTime('dd-mm-yyyy', ModuloBD.Q1.FieldByName('fecha').AsDateTime);
            Hoja.Range['D' + IntToStr(Fila), 'D' + IntToStr(Fila)].Interior.Color := Color;

            Hoja.Cells.Item[Fila, 5] := ModuloBD.Q1.FieldByName('NOMBRE').AsString;
            Hoja.Range['E' + IntToStr(Fila), 'E' + IntToStr(Fila)].Interior.Color := Color;

            Hoja.Cells.Item[Fila, 6] := ModuloBD.Q1.FieldByName('descrip_traspaso').AsString;
            Hoja.Range['F' + IntToStr(Fila), 'F' + IntToStr(Fila)].Interior.Color := Color;

            Hoja.Cells.Item[Fila, 7] := FormatFloat('0.000', ModuloBD.Q1.FieldByName('total').AsFloat);
            Hoja.Range['G' + IntToStr(Fila), 'G' + IntToStr(Fila)].Interior.Color := Color;

            ModuloBD.Q1.Next;

            ProgressBar1.StepBy(1);

            Fila := Fila + 1;

         end;

         ProgressBar1.Position := 0;

         Hoja.Cells.Item[fila+2, 1] := 'TOTALES';
         Hoja.Cells.Item[fila+2, 7] := Format('%12.2f', [Total]);

         ModuloBD.Q1.EnableControls;

         Excel.ActiveWorkbook.SaveAs(ExcelFile,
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
                                     0);

         Excel.Quit;

         Excel.Disconnect;

         FrmRptTotalTransfer.QuickRep1.Preview;

      end;

   end
   else FrmRptTotalTransfer.QuickRep1.Preview;

   FrmRptTotalTransfer.ADOTable1.Close;

end;

procedure TFrmFiltroTotalesTrans.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroTotalesTrans.cbx_periodoClick(Sender: TObject);
begin
    Txt_NumPeriodo.Text:=IntToStr(cbx_periodo.KeyValue);
end;

procedure TFrmFiltroTotalesTrans.CheckBox3Click(Sender: TObject);
begin

   if CheckBox3.Checked then begin

      chk_periodo.Checked      :=False;
      Chk_operador.Checked     := false;
      chk_EntreBodegas.Checked := false;
      cbxoperador.Enabled      := false;
      cbx_Borigen.Enabled      := false;
      cbx_BDestino.Enabled     := false;

      desde.Enabled := True;
      hasta.Enabled := True;

   end;

end;

procedure TFrmFiltroTotalesTrans.chk_EntreBodegasClick(Sender: TObject);
begin

   if chk_EntreBodegas.Checked then begin

      Chk_operador.Checked := false;
      CheckBox3.Checked    := false;
      desde.Enabled        := false;
      hasta.Enabled        := false;
      cbxoperador.Enabled  := false;
      cbx_Borigen.Enabled  := True;
      cbx_BDestino.Enabled := True;

   end;

end;

procedure TFrmFiltroTotalesTrans.Chk_operadorClick(Sender: TObject);
begin

   if Chk_operador.Checked then begin

      CheckBox3.Checked        := false;
      chk_EntreBodegas.Checked := false;
      cbxoperador.Enabled      := True;
      desde.Enabled            := false;
      hasta.Enabled            := false;
      cbx_Borigen.Enabled      := false;
      cbx_BDestino.Enabled     := false;

   end;

end;

procedure TFrmFiltroTotalesTrans.chk_pdfClick(Sender: TObject);
begin

  chk_excel.Checked := false;

end;

procedure TFrmFiltroTotalesTrans.chk_periodoClick(Sender: TObject);
begin

   if chk_periodo.Checked then begin

      CheckBox3.Checked   := false;
      desde.Enabled       := False;
      hasta.Enabled       := False;
      cbx_periodo.Enabled := True;

   end
   else begin

      CheckBox3.Checked   := True;
      cbx_periodo.Enabled := False;

   end;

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

  if   not Operador.Active
  then Operador.Active := True;

  if   not qBodega.Active
  then qBodega.Active := True;

  if   not qBOrigen.Active
  then qBOrigen.Active := True;

  if   not qBDestino.Active
  then qBDestino.Active := True;

end;

procedure TFrmFiltroTotalesTrans.hastaExit(Sender: TObject);
var

  fecha1, fecha2: string;
  dia1, dia2: TDateTime;

begin

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   fecha1 := DatetoStr(desde.DateTime);
   fecha2 := DatetoStr(hasta.DateTime);

   dia1 := EncodeDate(strtoint(copy(fecha1, 1, 4)),
                      strtoint(copy(fecha1, 6, 2)),
                      strtoint(copy(fecha1, 9, 2)));

   dia2 := EncodeDate(strtoint(copy(fecha2, 1, 4)),
                      strtoint(copy(fecha2, 6, 2)),
                      strtoint(copy(fecha2, 9, 2)));

   if dia2 < dia1 then begin

      ShowMessage('La fecha ''hasta'' no puede ser menor que la fecha ''desde''');
      hasta.SetFocus;

   end;

end;

procedure TFrmFiltroTotalesTrans.HolaClick(Sender: TObject);
begin

   try

      if not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;

   finally

      FrmAyuda.Free;

   end;

end;

end.
