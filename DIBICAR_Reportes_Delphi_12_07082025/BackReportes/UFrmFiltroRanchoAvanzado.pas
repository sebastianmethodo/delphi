unit UFrmFiltroRanchoAvanzado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.DBCtrls, Shared,
  Vcl.ExtCtrls, Vcl.OleServer, ExcelXP, Data.DB, QuickRpt, Data.Win.ADODB;

type
  TFrmFiltroRanchoAvanzado = class(TForm)
    Button1: TButton;
    qSS: TADOQuery;
    DS_depto: TDataSource;
    qDepto: TADOQuery;
    DS_Funcionario: TDataSource;
    qFuncionario: TADOQuery;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    Button2: TButton;
    Panel5: TPanel;
    chk_excel: TCheckBox;
    Panel2: TPanel;
    cbx_funcionario: TDBLookupComboBox;
    ChkFuncionario: TCheckBox;
    Panel1: TPanel;
    ChkDepto: TCheckBox;
    cbx_depto: TDBLookupComboBox;
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Chk_Fecha: TCheckBox;
    Panel6: TPanel;
    Label8: TLabel;
    rdb_detalle: TRadioButton;
    rdb_resumen: TRadioButton;
    procedure ChkFuncionarioClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure ChkDeptoClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroRanchoAvanzado: TFrmFiltroRanchoAvanzado;

implementation

uses UFrmFirma, DmBD, UFrmRptRanchoAvanzado, FuncionesGenericasMethodo;

{$R *.dfm}

procedure TFrmFiltroRanchoAvanzado.Button1Click(Sender: TObject);
var

   FiltroFecha, FiltroFuncionario, FiltroDepto, s, CaptionRpt, NombreLocal, DireccionLocal,
   TelefonoLocal, DestinoFile, NombreFamilia, Fechas, s_excel : string;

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
      CaptionRpt        := CaptionRpt+' Funcionario: '+cbx_funcionario.Text;

   end;

   if chkdepto.Checked then begin

      FiltroDepto := ' and cc.ID_CENTROCOSTO='+IntToStr(cbx_depto.KeyValue);
      CaptionRpt  := CaptionRpt+' Departamento: '+cbx_depto.Text;

   end;

   if rdb_detalle.Checked then begin

      s := 'select cr.fecha as [fecha], cr.monto, cr.id_cliente, cr.id_centrocosto as [id_centrocosto], c.NOMBRE as [NombreFuncionario], '
          +'cc.NOMBRE as [NombreDepto], v.DESC_PROD, v.cantidad '
          +'from credito_cliente cr inner join clientes c on cr.id_cliente=c.id_cliente '
          +'inner join centro_costo cc on cc.ID_CENTROCOSTO=cr.ID_CENTROCOSTO '
          +'inner join ventahist v on cr.ID_MESA=v.ID_MESA '
          +'inner join producto p on v.ID_PRODUCTO=p.ID_PRODUCTO '
          +'where cr.RANCHO=1 and (p.RANCHO_HIPOCALORICO=1 or p.RANCHO_NORMAL=1) '
          +FiltroFecha
          +FiltroFuncionario
          +FiltroDepto
          +' UNION '
          +'select cr.fecha as [fecha], cr.monto, cr.id_cliente, c.id_centrocosto as [id_centrocosto], c.NOMBRE as [NombreFuncionario], '
          +'cc.NOMBRE as [NombreDepto], CONCAT(''NO CONSUMIDO: '',cr.TIPO_RANCHO) as desc_prod, cr.CANTIDAD '
          +'from ranchos_no_consumidos cr inner join clientes c on cr.ID_CLIENTE=c.id_cliente '
          +'inner join centro_costo cc on c.id_centrocosto=cc.id_centrocosto '
          +FiltroFecha
          +FiltroFuncionario
          +FiltroDepto
          +' order by id_centrocosto, fecha';

   end
   else begin

      s := 'select cr.fecha, cr.id_centrocosto as [id_centrocosto], cc.NOMBRE as [NombreDepto], v.DESC_PROD as desc_prod, '
          +'SUM(v.cantidad) as cantidad, sum(v.cantidad*v.preciounit) as monto '
          +'from credito_cliente cr inner join clientes c on cr.id_cliente=c.id_cliente '
          +'inner join centro_costo cc on cc.ID_CENTROCOSTO=cr.ID_CENTROCOSTO '
          +'inner join ventahist v on cr.ID_MESA=v.ID_MESA '
          +'inner join producto p on v.ID_PRODUCTO=p.ID_PRODUCTO where cr.RANCHO=1 '
          +'and (p.RANCHO_HIPOCALORICO=1 or p.RANCHO_NORMAL=1) '
          +FiltroFecha
          +FiltroFuncionario
          +FiltroDepto
          +' GROUP BY cr.ID_CENTROCOSTO, cr.fecha, cc.NOMBRE, DESC_PROD, cr.monto '
          +' UNION '
          +'select cr.fecha, c.id_centrocosto as [id_centrocosto], cc.NOMBRE as [NombreDepto], '
          +'CONCAT(''NO CONSUMIDO: '',cr.TIPO_RANCHO) as DESC_PROD, SUM(cr.CANTIDAD) as cantidad, '
          +'sum(cr.monto*cr.cantidad) as monto '
          +'from ranchos_no_consumidos cr inner join clientes c on cr.ID_CLIENTE=c.id_cliente '
          +'inner join centro_costo cc on c.id_centrocosto=cc.id_centrocosto '
          +FiltroFecha
          +FiltroFuncionario
          +FiltroDepto
          +' GROUP BY c.ID_CENTROCOSTO, cr.fecha, cc.NOMBRE, cr.TIPO_RANCHO, cr.monto '
          +'order by id_centrocosto, fecha';

   end;

   s_excel := s;

   FrmRptRanchoAvanzado.Query1.Close;
   FrmRptRanchoAvanzado.Query1.SQL.Clear;
   FrmRptRanchoAvanzado.Query1.SQL.Add(s);
   FrmRptRanchoAvanzado.Query1.Open;

   FormatSettings.ShortDateFormat      := 'dd-mm-yyyy';
   FrmRptRanchoAvanzado.fecha.Caption  := 'Fecha actual: '+DateToStr(Date);
   FrmRptRanchoAvanzado.filtro.Caption := CaptionRpt;

   FrmRptRanchoAvanzado.QRLabel11.Caption := CaptionRpt;
   FrmRptRanchoAvanzado.QRLabel10.Caption := 'Fecha actual: '+DateToStr(Date);


   if   FrmRptRanchoAvanzado.Query1.Eof
   then ShowMessage('No existen datos para mostrar')
   else begin

      if chk_excel.Checked then begin

         s := 'select nombre, direccion,telefono from conf_sistema';
         PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');

         NombreLocal    := ModuloBD.Q1.fieldbyname('nombre').asstring;
         DireccionLocal := ModuloBD.Q1.fieldbyname('direccion').asstring;
         TelefonoLocal  := ModuloBD.Q1.fieldbyname('telefono').asstring;

         FormatSettings.ShortDateFormat := 'yyyymmdd';
         SaveDialog1.FileName           := 'Rancho_Avanzado'+DatetoStr(Date)+'.xls';

         if SaveDialog1.Execute then begin

            DestinoFile   := SaveDialog1.FileName;
            GeneroArchivo := True;

         end
         else GeneroArchivo := False;

         if GeneroArchivo then begin

            FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

            Fechas := DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

            Excel.Connect;

            Excel.Workbooks.Add( NULL, 0 );

            Excel.Visible[0] := False;

            Hoja      := Excel.Worksheets.Item[1] as _WorkSheet;
            Hoja.Name := 'Ranchos';

            Hoja.Cells.Item[1, 1] := NombreLocal;

            Hoja.Range['A1','B1'].MergeCells     := True;
            Hoja.Range['A1','B1'].Font.Bold      := True;
            Hoja.Range['A1','B1'].Font.Color     := clBlack;
            Hoja.Range['A1','B1'].Borders.Color  := clBlack;
            Hoja.Range['A1','B1'].Interior.Color := clMoneyGreen;//clLime;

            Hoja.Cells.Item[2, 1] := 'Dirección: '+DireccionLocal;

            Hoja.Range['A2','B2'].MergeCells     := True;
            Hoja.Range['A2','B2'].Font.Bold      := True;
            Hoja.Range['A2','B2'].Font.Color     := clBlack;
            Hoja.Range['A2','B2'].Borders.Color  := clBlack;
            Hoja.Range['A2','B2'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[3, 1] := 'Telefono: '+TelefonoLocal;

            Hoja.Range['A3','B3'].MergeCells     := True;
            Hoja.Range['A3','B3'].Font.Bold      := True;
            Hoja.Range['A3','B3'].Font.Color     := clBlack;
            Hoja.Range['A3','B3'].Borders.Color  := clBlack;
            Hoja.Range['A3','B3'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[4, 1] := 'Fechas: '+Fechas;

            Hoja.Range['A4','B4'].MergeCells     := True;
            Hoja.Range['A4','B4'].Font.Bold      := True;
            Hoja.Range['A4','B4'].Font.Color     := clBlack;
            Hoja.Range['A4','B4'].Borders.Color  := clBlack;
            Hoja.Range['A4','B4'].Interior.Color := clMoneyGreen;

            if rdb_detalle.Checked then begin

               Hoja.Cells.Item[6, 1] := 'REPORTE DE RANCHOS AVANZADO';
               Hoja.Range['A6', 'F6'].Font.Bold := true;
               Hoja.Range['A6', 'F6'].Font.color := clBlack;
               Hoja.Range['A6', 'F6'].MergeCells := true;
               Hoja.Range['A6', 'F6'].Borders.color := clBlack;
               Hoja.Range['A6', 'F6'].Interior.color := clMoneyGreen;
               Hoja.Range['A6', 'F6'].HorizontalAlignment := xlCenter;

               //ENCABEZADOS DE LOS DATOS
               Hoja.Cells.Item[7, 1] := 'Nombre Departamento';
               Hoja.Range['A7','A7'].Font.Bold := True;
               Hoja.Range['A7','A7'].Font.Color := clBlack;
               Hoja.Range['A7','A7'].Borders.Color := clBlack;
               Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
               Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;

               Hoja.Cells.Item[7, 2] := 'Nombre Funcionario';
               Hoja.Range['B7','B7'].Font.Bold := True;
               Hoja.Range['B7','B7'].Font.Color := clBlack;
               Hoja.Range['B7','B7'].Borders.Color := clBlack;
               Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
               Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;

               Hoja.Cells.Item[7, 3] :='Fecha';
               Hoja.Range['C7','C7'].Font.Bold := True;
               Hoja.Range['C7','C7'].Font.Color := clBlack;
               Hoja.Range['C7','C7'].Borders.Color := clBlack;
               Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
               Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

               Hoja.Cells.Item[7, 4] := 'Tipo Rancho';
               Hoja.Range['D7','D7'].Font.Bold := True;
               Hoja.Range['D7','D7'].Font.Color := clBlack;
               Hoja.Range['D7','D7'].Borders.Color := clBlack;
               Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
               Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;

               Hoja.Cells.Item[7, 5] := 'Cantidad';
               Hoja.Range['E7','E7'].Font.Bold := True;
               Hoja.Range['E7','E7'].Font.Color := clBlack;
               Hoja.Range['E7','E7'].Borders.Color := clBlack;
               Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
               Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;

               Hoja.Cells.Item[7, 6] := 'Total';
               Hoja.Range['F7','F7'].Font.Bold := True;
               Hoja.Range['F7','F7'].Font.Color := clBlack;
               Hoja.Range['F7','F7'].Borders.Color := clBlack;
               Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
               Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;

               //Determinamos los anchos de columnas
               Hoja.Range['A1','A1'].ColumnWidth:= 30; {1}
               Hoja.Range['B1','B1'].ColumnWidth:= 45; {2}
               Hoja.Range['C1','C1'].ColumnWidth:= 13; {3}
               Hoja.Range['D1','D1'].ColumnWidth:= 30; {4}
               Hoja.Range['E1','E1'].ColumnWidth:= 12; {5}
               Hoja.Range['F1','F1'].ColumnWidth:= 15; {6}

               PQueryADO(qSS,s_excel,'o','');

               Fila:=8;

               while Not(qSS.Eof) do begin

                  if   (fila mod 2)=0
                  then color:=clWhite
                  else color:=clSilver;

                  Hoja.Cells.Item[fila, 1] := qSS.FieldByName('NombreDepto').AsString;
                  Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 2] := qSS.FieldByName('NombreFuncionario').AsString;
                  Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                  Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].NumberFormat:='@';
                  Hoja.Cells.Item[fila, 3] := qSS.FieldByName('fecha').AsString;
                  Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 4] := qSS.FieldByName('desc_prod').AsString;
                  Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 5] := qSS.FieldByName('cantidad').AsString;
                  Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 6] := qSS.FieldByName('monto').AsString;
                  Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                  qSS.Next;

                  Fila:=Fila+1;

               end;

            end
            else begin

               // TITULO DEL REPORTE
               Hoja.Cells.Item[6, 1] := 'REPORTE DE RANCHOS AVANZADO (resumen)';

               Hoja.Range['A6', 'E6'].Font.Bold := true;
               Hoja.Range['A6', 'E6'].Font.color := clBlack;
               Hoja.Range['A6', 'E6'].MergeCells := true;
               Hoja.Range['A6', 'E6'].Borders.color := clBlack;
               Hoja.Range['A6', 'E6'].Interior.color := clMoneyGreen;
               Hoja.Range['A6', 'E6'].HorizontalAlignment := xlCenter;

               //ENCABEZADOS DE LOS DATOS
               Hoja.Cells.Item[7, 1] := 'Nombre Departamento';

               Hoja.Range['A7','A7'].Font.Bold := True;
               Hoja.Range['A7','A7'].Font.Color := clBlack;
               Hoja.Range['A7','A7'].Borders.Color := clBlack;
               Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
               Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;

               Hoja.Cells.Item[7, 2] :='Fecha';

               Hoja.Range['B7','B7'].Font.Bold := True;
               Hoja.Range['B7','B7'].Font.Color := clBlack;
               Hoja.Range['B7','B7'].Borders.Color := clBlack;
               Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
               Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;

               Hoja.Cells.Item[7, 3] := 'Tipo Rancho';

               Hoja.Range['C7','C7'].Font.Bold := True;
               Hoja.Range['C7','C7'].Font.Color := clBlack;
               Hoja.Range['C7','C7'].Borders.Color := clBlack;
               Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
               Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

               Hoja.Cells.Item[7, 4] := 'Cantidad';

               Hoja.Range['D7','D7'].Font.Bold := True;
               Hoja.Range['D7','D7'].Font.Color := clBlack;
               Hoja.Range['D7','D7'].Borders.Color := clBlack;
               Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
               Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;

               Hoja.Cells.Item[7, 5] := 'Total';

               Hoja.Range['E7','E7'].Font.Bold := True;
               Hoja.Range['E7','E7'].Font.Color := clBlack;
               Hoja.Range['E7','E7'].Borders.Color := clBlack;
               Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
               Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;

               //Determinamos los anchos de columnas
               Hoja.Range['A1','A1'].ColumnWidth:= 30; {1}
               Hoja.Range['B1','B1'].ColumnWidth:= 12; {2}
               Hoja.Range['C1','C1'].ColumnWidth:= 40; {3}
               Hoja.Range['D1','D1'].ColumnWidth:= 12; {4}
               Hoja.Range['E1','E1'].ColumnWidth:= 15; {5}

               PQueryADO(qSS,s_excel,'o','');

               Fila:=8;

               while not(qSS.Eof) do begin

                  if   (fila mod 2)=0
                  then color:=clWhite
                  else color:=clSilver;

                  Hoja.Cells.Item[fila, 1] := qSS.FieldByName('NombreDepto').AsString;
                  Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                  Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].NumberFormat:='@';
                  Hoja.Cells.Item[fila, 2] := qSS.FieldByName('fecha').AsString;
                  Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 3] := qSS.FieldByName('desc_prod').AsString;
                  Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 4] := qSS.FieldByName('cantidad').AsString;
                  Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 5] := qSS.FieldByName('monto').AsString;
                  Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                  qSS.Next;

                  Fila:=Fila+1;

               end;

            end;

            Excel.ActiveWorkbook.SaveAs( DestinoFile,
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

      FrmRptRanchoAvanzado.QR_Rancho.Preview;

   end;

end;

procedure TFrmFiltroRanchoAvanzado.Button2Click(Sender: TObject);
begin

   if IsForm('TFrmRptRanchoAvanzado') then begin

      FreeAndNil(FrmRptRanchoAvanzado.QR_Rancho);
      FreeAndNil(FrmRptRanchoAvanzado);

   end;

  Close;


end;

procedure TFrmFiltroRanchoAvanzado.ChkDeptoClick(Sender: TObject);
begin
    if ChkDepto.Checked then
       cbx_depto.Enabled:=True
    else
       cbx_depto.Enabled:=False;
end;

procedure TFrmFiltroRanchoAvanzado.ChkFuncionarioClick(Sender: TObject);
begin
    if ChkFuncionario.Checked then
       cbx_funcionario.Enabled:=True
    else
       cbx_funcionario.Enabled:=False;
end;

procedure TFrmFiltroRanchoAvanzado.FormActivate(Sender: TObject);
begin
   desde.DateTime:=Date;
   hasta.DateTime:=date;
end;

procedure TFrmFiltroRanchoAvanzado.FormClose(Sender: TObject; var Action: TCloseAction);
begin

   if IsForm('TFrmRptRanchoAvanzado') then begin

      FreeAndNil(FrmRptRanchoAvanzado.QR_Rancho);
      FreeAndNil(FrmRptRanchoAvanzado);

   end;

end;

procedure TFrmFiltroRanchoAvanzado.hastaExit(Sender: TObject);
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
