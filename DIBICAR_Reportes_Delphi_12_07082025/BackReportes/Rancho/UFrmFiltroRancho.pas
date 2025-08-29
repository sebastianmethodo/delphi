unit UFrmFiltroRancho;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls, Shared,
  Vcl.OleServer, ExcelXP, Vcl.DBCtrls, Data.DB, Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroRancho = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Chk_Fecha: TCheckBox;
    Panel1: TPanel;
    ChkDepto: TCheckBox;
    cbx_depto: TDBLookupComboBox;
    Panel2: TPanel;
    cbx_funcionario: TDBLookupComboBox;
    ChkFuncionario: TCheckBox;
    Panel5: TPanel;
    chk_excel: TCheckBox;
    SaveDialog1: TSaveDialog;
    Excel: TExcelApplication;
    Button2: TButton;
    Button1: TButton;
    qFuncionario: TADOQuery;
    DS_Funcionario: TDataSource;
    qDepto: TADOQuery;
    DS_depto: TDataSource;
    qSS: TADOQuery;
    procedure Button2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure ChkFuncionarioClick(Sender: TObject);
    procedure ChkDeptoClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroRancho: TFrmFiltroRancho;

implementation

uses UFrmRptRancho, UFrmFirma, DmBD, FuncionesGenericasMethodo;

{$R *.dfm}

procedure TFrmFiltroRancho.Button1Click(Sender: TObject);
var

   FiltroFecha, FiltroFuncionario, FiltroDepto, s, CaptionRpt, NombreLocal, DireccionLocal, TelefonoLocal,
   DestinoFile, NombreFamilia, Fechas : string;

   Hoja:_WorkSheet;

   color:OleVariant;

   Fila:integer;

   Total:real;

   GeneroArchivo:Boolean;

begin

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   FiltroFecha       := '';
   FiltroFuncionario := '';
   FiltroDepto       := '';
   CaptionRpt        := '';

   if chk_fecha.Checked then begin

      FiltroFecha := ' and cr.FECHA>='''+DateToStr(Desde.DateTime)+''' and cr.fecha<='''+DateToStr(Hasta.DateTime)+''' ';

      FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
      CaptionRpt := 'Desde: '+DateToStr(Desde.DateTime)+' hasta: '+DateToStr(Hasta.DateTime);

   end;

   if chkfuncionario.Checked then begin

      FiltroFuncionario := ' and cr.ID_CLIENTE='+IntToStr(cbx_funcionario.KeyValue);
      CaptionRpt := CaptionRpt+' Funcionario: '+cbx_funcionario.Text;

   end;

   if chkdepto.Checked then begin

      FiltroDepto := ' and cc.ID_CENTROCOSTO='+IntToStr(cbx_depto.KeyValue);
      CaptionRpt  := CaptionRpt+' Departamento: '+cbx_depto.Text;

   end;

   s := 'select cr.id_cliente, cr.fecha, cr.monto, cr.id_centrocosto, c.RUT, c.DV, c.NOMBRE as [NombreFuncionario], '
      + 'cc.NOMBRE as [NombreCentroCosto], m.NUMERO_FOLIO, f.codigo '
      + 'from credito_cliente cr, clientes c, centro_costo cc, mesa m, funcionario f '
      + 'where cr.rancho=1 and cr.ID_CLIENTE=c.id_cliente and cr.ID_CENTROCOSTO=cc.ID_CENTROCOSTo and cr.id_mesa=m.id_mesa '
      + 'and c.ID_FUNCIONARIO=f.ID_FUNCIONARIO '
      + FiltroFecha
      + FiltroFuncionario
      + FiltroDepto
      + ' group by cr.ID_CLIENTE, cr.FECHA, cr.MONTO, cr.ID_CENTROCOSTO, c.RUT, c.DV, c.NOMBRE, cc.NOMBRE, m.NUMERO_FOLIO, f.codigo '
      + 'UNION ALL '
      + 'select cr.id_cliente, cr.fecha, cr.monto, cr.id_centrocosto, c.RUT, c.DV, c.NOMBRE as [NombreFuncionario], '
      + 'cc.NOMBRE as [NombreCentroCosto], m.NUMERO_FOLIO, f.codigo '
      + 'from credito_cliente cr, clientes c, centro_costo cc, mesahist m, funcionario f '
      + 'where cr.rancho=1 and cr.ID_CLIENTE=c.id_cliente and cr.ID_CENTROCOSTO=cc.ID_CENTROCOSTo and cr.id_mesa=m.id_mesa '
      + 'and c.ID_FUNCIONARIO=f.ID_FUNCIONARIO '
      + FiltroFecha
      + FiltroFuncionario
      + FiltroDepto
      + ' group by cr.ID_CLIENTE, cr.FECHA, cr.MONTO, cr.ID_CENTROCOSTO, c.RUT, c.DV, c.NOMBRE, cc.NOMBRE, m.NUMERO_FOLIO, f.codigo '
      + 'order by cr.id_cliente, cr.FECHA';

   PQueryADO(qSS, s, 'o', '');

   FrmRptRancho.Query1.Close;
   FrmRptRancho.Query1.SQL.Clear;
   FrmRptRancho.Query1.SQL.Add(s);
   FrmRptRancho.Query1.Open;

   FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

   FrmRptRancho.fecha.Caption  := DateToStr(Date);
   FrmRptRancho.filtro.Caption := CaptionRpt;

   if   FrmRptRancho.Query1.Eof
   then ShowMessage('No existen datos para mostrar')
   else begin

      if chk_excel.Checked then begin

         s := 'select nombre, direccion,telefono from conf_sistema';
         PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');

         NombreLocal    := ModuloBD.Q1.fieldbyname('nombre').asstring;
         DireccionLocal := ModuloBD.Q1.fieldbyname('direccion').asstring;
         TelefonoLocal  := ModuloBD.Q1.fieldbyname('telefono').asstring;

         FormatSettings.ShortDateFormat := 'yyyymmdd';

         SaveDialog1.FileName := 'Rancho_'+DatetoStr(Date)+'.xls';

         if SaveDialog1.Execute then begin

            DestinoFile   := SaveDialog1.FileName;
            GeneroArchivo := True;

         end
         else GeneroArchivo:=False;

         if GeneroArchivo then begin

            FormatSettings.ShortDateFormat:='dd-mm-yyyy';
            Fechas:=DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

            Excel.Connect;

            Excel.Workbooks.Add( NULL, 0 );

            Excel.Visible[0]:=False;

            Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
            Hoja.Name := 'Ranchos';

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

            Hoja.Cells.Item[4, 1] := 'Fechas: '+Fechas;
            Hoja.Range['A4','B4'].MergeCells := True;
            Hoja.Range['A4','B4'].Font.Bold := True;
            Hoja.Range['A4','B4'].Font.Color := clBlack;
            Hoja.Range['A4','B4'].Borders.Color := clBlack;
            Hoja.Range['A4','B4'].Interior.Color := clMoneyGreen;

            // TITULO DEL REPORTE
            Hoja.Cells.Item[6, 1] := 'REPORTE DE RANCHOS';
            Hoja.Range['A6', 'H6'].Font.Bold := true;
            Hoja.Range['A6', 'H6'].Font.color := clBlack;
            Hoja.Range['A6', 'H6'].MergeCells := true;
            Hoja.Range['A6', 'H6'].Borders.color := clBlack;
            Hoja.Range['A6', 'H6'].Interior.color := clMoneyGreen;
            Hoja.Range['A6', 'H6'].HorizontalAlignment := xlCenter;

            //ENCABEZADOS DE LOS DATOS
            Hoja.Cells.Item[7, 1] := 'Nombre Departamento';
            Hoja.Range['A7','A7'].Font.Bold := True;
            Hoja.Range['A7','A7'].Font.Color := clBlack;
            Hoja.Range['A7','A7'].Borders.Color := clBlack;
            Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
            Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 2] := 'Código Funcionario';
            Hoja.Range['B7','B7'].Font.Bold := True;
            Hoja.Range['B7','B7'].Font.Color := clBlack;
            Hoja.Range['B7','B7'].Borders.Color := clBlack;
            Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
            Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 3] := 'Nombre Funcionario';
            Hoja.Range['C7','C7'].Font.Bold := True;
            Hoja.Range['C7','C7'].Font.Color := clBlack;
            Hoja.Range['C7','C7'].Borders.Color := clBlack;
            Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
            Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 4] := 'RUT';
            Hoja.Range['D7','D7'].Font.Bold := True;
            Hoja.Range['D7','D7'].Font.Color := clBlack;
            Hoja.Range['D7','D7'].Borders.Color := clBlack;
            Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
            Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 5] := 'DV';
            Hoja.Range['E7','E7'].Font.Bold := True;
            Hoja.Range['E7','E7'].Font.Color := clBlack;
            Hoja.Range['E7','E7'].Borders.Color := clBlack;
            Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
            Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 6] := 'Fecha';
            Hoja.Range['F7','F7'].Font.Bold := True;
            Hoja.Range['F7','F7'].Font.Color := clBlack;
            Hoja.Range['F7','F7'].Borders.Color := clBlack;
            Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
            Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 7] := 'Nº Ticket';
            Hoja.Range['G7','G7'].Font.Bold := True;
            Hoja.Range['G7','G7'].Font.Color := clBlack;
            Hoja.Range['G7','G7'].Borders.Color := clBlack;
            Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
            Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
            Hoja.Range['G7','G7'].WrapText := True;

            Hoja.Cells.Item[7, 8] := 'Total';
            Hoja.Range['H7','H7'].Font.Bold := True;
            Hoja.Range['H7','H7'].Font.Color := clBlack;
            Hoja.Range['H7','H7'].Borders.Color := clBlack;
            Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
            Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;

            //Determinamos los anchos de columnas
            Hoja.Range['A1','A1'].ColumnWidth:= 34; {1}
            Hoja.Range['B1','B1'].ColumnWidth:= 20; {2}
            Hoja.Range['C1','C1'].ColumnWidth:= 40; {3}
            Hoja.Range['D1','D1'].ColumnWidth:= 12; {4}
            Hoja.Range['E1','E1'].ColumnWidth:= 5;  {5}
            Hoja.Range['F1','F1'].ColumnWidth:= 14; {6}
            Hoja.Range['G1','G1'].ColumnWidth:= 12; {7}
            Hoja.Range['H1','H1'].ColumnWidth:= 12; {8}

            Fila := 8;

            while not(qSS.Eof) do begin

               if   (fila mod 2)=0
               then color:=clWhite
               else color:=clSilver;

               Hoja.Cells.Item[fila, 1] := qSS.FieldByName('NombreCentroCosto').AsString;
               Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 2] := qSS.FieldByName('codigo').AsString;
               Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 3] := qSS.FieldByName('NombreFuncionario').AsString;
               Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 4] := qSS.FieldByName('rut').AsString;
               Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 5] := qSS.FieldByName('dv').AsString;
               Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

               Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].NumberFormat:='@';
               Hoja.Cells.Item[fila, 6] := qSS.FieldByName('fecha').AsString;
               Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 7] := qSS.FieldByName('numero_folio').AsString;
               Hoja.Range['F'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 8] := Format('%12.2f', [qSS.FieldByName('monto').AsFloat]);
               Hoja.Range['G'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

               qSS.Next;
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
                                        0
                                        );

            Excel.Quit;
            Excel.Disconnect;

         end;

      end;

      FrmRptRancho.QR_Rancho.Preview;

   end;

end;

procedure TFrmFiltroRancho.Button2Click(Sender: TObject);
begin

   if IsForm('TFrmRptRancho') then begin

      FreeAndNil(FrmRptRancho.QR_Rancho);
      FreeAndNil(FrmRptRancho);

   end;

  Close;

end;

procedure TFrmFiltroRancho.ChkDeptoClick(Sender: TObject);
begin
    if ChkDepto.Checked then
       cbx_depto.Enabled:=True
    else
       cbx_depto.Enabled:=False;
end;

procedure TFrmFiltroRancho.ChkFuncionarioClick(Sender: TObject);
begin
    if ChkFuncionario.Checked then
       cbx_funcionario.Enabled:=True
    else
       cbx_funcionario.Enabled:=False;
end;

procedure TFrmFiltroRancho.FormActivate(Sender: TObject);
begin
   desde.DateTime:=Date;
   hasta.DateTime:=date;
end;

procedure TFrmFiltroRancho.hastaExit(Sender: TObject);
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
