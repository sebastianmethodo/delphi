unit UFrmFiltroRptConsumoDirecto;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, ExtCtrls, ComCtrls, DB, OleServer,
  ExcelXP, Shared, Data.Win.ADODB, Excel2000, QuickRpt;

type
  TFrmFiltroRptConsumoDirecto = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Panel3: TPanel;
    Label2: TLabel;
    chk_bodega: TCheckBox;
    cbx_bodega: TDBLookupComboBox;
    Panel1: TPanel;
    Label1: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Chk_Fecha: TCheckBox;
    GroupBox1: TGroupBox;
    rd_actual: TRadioButton;
    rd_historico: TRadioButton;
    Panel2: TPanel;
    Label4: TLabel;
    chk_operador: TCheckBox;
    cbx_operador: TDBLookupComboBox;
    Panel4: TPanel;
    Label6: TLabel;
    chk_centroingreso: TCheckBox;
    cbx_centroingreso: TDBLookupComboBox;
    DBodega: TDataSource;
    DOperador: TDataSource;
    DCentroIngreso: TDataSource;
    Panel5: TPanel;
    chk_excel: TCheckBox;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    QBodega: TADOQuery;
    QOperador: TADOQuery;
    QCentroIngreso: TADOQuery;
    Panel6: TPanel;
    Label7: TLabel;
    chk_centrogasto: TCheckBox;
    cbx_centrogasto: TDBLookupComboBox;
    ds_centrogasto: TDataSource;
    qCentroGasto: TADOQuery;
    Panel7: TPanel;
    Label8: TLabel;
    Label9: TLabel;
    cbx_periodo: TDBLookupComboBox;
    Txt_NumPeriodo: TEdit;
    chk_periodo: TCheckBox;
    qPeriodo: TADOQuery;
    dsPeriodo: TDataSource;
    procedure Button2Click(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure Chk_FechaClick(Sender: TObject);
    procedure chk_bodegaClick(Sender: TObject);
    procedure chk_operadorClick(Sender: TObject);
    procedure chk_centroingresoClick(Sender: TObject);
    procedure chk_centrogastoClick(Sender: TObject);
    procedure cbx_periodoClick(Sender: TObject);
    procedure chk_periodoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroRptConsumoDirecto: TFrmFiltroRptConsumoDirecto;

implementation

uses UFrmAyuda, UfrmRepConsumo,UFrmFirma, DmBD, FuncionesGenericasMethodo;

{$R *.dfm}

procedure TFrmFiltroRptConsumoDirecto.Button2Click(Sender: TObject);
begin
   close;
end;

procedure TFrmFiltroRptConsumoDirecto.HolaClick(Sender: TObject);
begin
   try
      if not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;
   finally
      FrmAyuda.Free;
   end;
end;

procedure TFrmFiltroRptConsumoDirecto.Button1Click(Sender: TObject);
var

   s, consumo, FiltroFechas, FiltroBodega, FiltroCentroIngreso, FiltroOperador, sExcel,
   DestinoFile, Fechas, FiltroCentroGasto, FiltroPeriodo : string;

   Hoja : _WorkSheet;

   Fila, IdMovAnt, IdMovActual, IdPeriodoAnt : integer;

   color : OleVariant;

   Total, TotalCant : real;

   GeneroArchivo : Boolean;

   FInicio,FTermino : TDate;

begin

   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
   FormatSettings.DateSeparator   := '-';

   FiltroFechas        := ' ';
   FiltroBodega        := ' ';
   FiltroCentroIngreso := ' ';
   FiltroOperador      := ' ';
   FiltroCentroGasto   := ' ';
   FiltroPeriodo       := ' ';

   if   chk_fecha.Checked
   then FiltroFechas:=' and c.fecha >= '''+DateToStr(desde.DateTime)+''' and c.fecha <= '''+DateToStr(hasta.DateTime)+''' ';

   if   chk_bodega.Checked
   then begin

      if   cbx_bodega.Text = ''
      then begin

         ShowMessage('Debe seleccionar la bodega de su interés');

         Exit;

      end;

      FiltroBodega:=' and c.id_bodega = '''+IntToStr(cbx_bodega.KeyValue)+''' ';

   end;

   if   chk_centroingreso.Checked
   then begin

      if   cbx_centroingreso.Text = ''
      then begin

         ShowMessage('Debe seleccionar el centro de ingreso de su interés');

         Exit;

      end;

      FiltroCentroIngreso := ' and c.id_centroingreso = '''+IntToStr(cbx_centroingreso.KeyValue)+''' ';

   end;

   if   chk_operador.Checked
   then begin

      if   cbx_operador.Text = ''
      then begin

         ShowMessage('Debe seleccionar el operador de su interés');
         Exit;

      end;

      FiltroOperador := ' and c.id_operador = '''+IntToStr(cbx_operador.KeyValue)+''' ';

   end;

   if   chk_centrogasto.Checked
   then begin

      if   cbx_centrogasto.Text = ''
      then begin

         ShowMessage('Debe seleccionar un Centro de Gasto');
         Exit;

      end;

      FiltroCentroGasto:=' and g.id='+IntToStr(cbx_centrogasto.KeyValue);

   end;

   FiltroPeriodo := '';

   if   chk_periodo.Checked
   then begin

      if   Trim(Txt_NumPeriodo.Text) = ''
      then begin

         ShowMessage('Debe seleccionar un periodo.');
         Exit;

      end;

      s := 'select finicio, ftermino, id_mov from periodo where id_periodo='+Txt_NumPeriodo.Text;
      PQueryADO(ModuloBD.qSS, s, 'o', '');

      IdMovActual := ModuloBD.qSS.FieldByName('id_mov').AsInteger;
      FInicio     := ModuloBD.qSS.FieldByName('finicio').AsDateTime;
      FTermino    := ModuloBD.qSS.FieldByName('ftermino').AsDateTime;

      IdPeriodoAnt := StrToInt(Txt_NumPeriodo.Text)-1;
      {
          se corrige la validacion para incluir todos los ID_MOV desde el principio hasta el primer cierre de periodo
          19/04/2022
      }
      if   IdPeriodoAnt = 0
      then begin

         IdPeriodoAnt := 1;
         IdMovAnt     := 0;

      end
      else
      begin

         s := 'select id_mov from periodo where id_periodo='+IntToStr(IdPeriodoAnt);
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         IdMovAnt := ModuloBD.qSS.FieldByName('id_mov').AsInteger;

      end;

      FiltroPeriodo  := ' and c.id_mov>'+IntToStr(IdMovAnt)+' and c.id_mov<'+IntToStr(IdMovActual);
      Desde.DateTime := FInicio;
      Hasta.DateTime := FTermino;

   end;

   if   rd_actual.Checked
   then consumo := ' consumo_directo c inner join detalle_consumo_directo d ON c.id_consumodirecto=d.id_consumodirecto '
   else consumo := ' consumo_directo_hist c inner join detalle_consumo_directo_hist d ON c.id_consumodirecto=d.id_consumodirecto ';

   {
      Se cambia la query para obtener el folio a traves de la PK de la tabla de operacion
      24/05/2022
   }
   s := 'select c.id_consumodirecto as [NRO_FOLIO], c.id_mov,c.id_bodega, c.id_centroingreso, c.fecha, b.nombre as NomBodega, '
       +'i.nombre as NomCentroIngreso, d.id_articulo, a.nombre as NomArticulo, d.cantidad, '
       +'isnull((((d.costo/(1+(a.impuesto2/100)))*0.19)+d.costo),0) AS costo, d.nombre_unidad, '
       +'isnull((((d.total/(1+(a.impuesto2/100)))*0.19)+d.total),0) AS total, '
       +'convert(varchar,c.hora,8) as [hora], o.nombre as NomOperador, '
       +'g.NOMBRE as [NomCentroGasto], c.comentario '
       +'from '
       +consumo
       +'inner join bodega b ON c.id_bodega=b.id_bodega '
       +'inner join centro_ingreso i ON c.id_centroingreso=i.id_centroingreso '
       +'inner join articulo a ON d.id_articulo=a.id_articulo '
       +'inner join operador o ON c.id_operador=o.id_operador '
       +'inner join centro_gasto g ON c.ID_CENTROGASTO=g.ID '
       +'where d.ID_ARTICULO<>0 '
       +FiltroFechas
       +FiltroBodega
       +FiltroCentroIngreso
       +FiltroCentroGasto
       +FiltroOperador
       +FiltroPeriodo
       +' order by c.ID_CENTROGASTO, c.fecha';

   sExcel:=s;

   try

      if   not IsForm('TFrmRepConsumo')
      then Application.CreateForm(TFrmRepConsumo, FrmRepConsumo);

   finally

   end;

   FrmRepConsumo.ADOQuery1.sql.clear;
   FrmRepConsumo.ADOQuery1.sql.add(s);
   FrmRepConsumo.ADOQuery1.open;

   if   FrmRepConsumo.ADOQuery1.Eof
   then ShowMessage('No existen datos disponibles para mostrar')
   else
   begin

      FrmRepConsumo.ReporteConsumo.preview;

//      qrc_RepConsuDr.Preview;

   end;

   if   chk_excel.Checked
   then begin

      s := 'select nombre, direccion,telefono from conf_sistema';
      PQueryADO(ModuloBD.Q1,s,'o','');

      //Lo primero que hacemos antes de salir es guardarlo
      FormatSettings.ShortDateFormat := 'yyyymmdd';
      Fechas := DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);

      SaveDialog1.FileName := 'ConsumoDirecto_'+Fechas+'.xls';

      if   SaveDialog1.Execute
      then begin

         DestinoFile   := SaveDialog1.FileName;
         GeneroArchivo := True;

      end
      else GeneroArchivo:=False;

      if   GeneroArchivo
      then begin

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
         Hoja.Name := 'Consumo Directo';

         //Generar el encabezado del archivo excel
         Hoja.Cells.Item[1, 1] := ModuloBD.Q1.fieldbyname('nombre').asstring;
         Hoja.Range['A1','D1'].MergeCells := True;
         Hoja.Range['A1','D1'].Font.Bold := True;
         Hoja.Range['A1','D1'].Font.Color := clBlack;
         Hoja.Range['A1','D1'].Borders.Color := clBlack;
         Hoja.Range['A1','D1'].Interior.Color := clLime;

         Hoja.Cells.Item[2, 1] := 'Dirección: '+ModuloBD.Q1.fieldbyname('direccion').asstring;
         Hoja.Range['A2','D2'].MergeCells := True;
         Hoja.Range['A2','D2'].Font.Bold := True;
         Hoja.Range['A2','D2'].Font.Color := clBlack;
         Hoja.Range['A2','D2'].Borders.Color := clBlack;
         Hoja.Range['A2','D2'].Interior.Color := clLime;

         Hoja.Cells.Item[3, 1] := 'Telefono: '+ModuloBD.Q1.fieldbyname('telefono').asstring;
         Hoja.Range['A3','D3'].MergeCells := True;
         Hoja.Range['A3','D3'].Font.Bold := True;
         Hoja.Range['A3','D3'].Font.Color := clBlack;
         Hoja.Range['A3','D3'].Borders.Color := clBlack;
         Hoja.Range['A3','D3'].Interior.Color := clLime;

         Hoja.Cells.Item[4, 1] := 'Fechas: '+Fechas;
         Hoja.Range['A4','D4'].MergeCells := True;
         Hoja.Range['A4','D4'].Font.Bold := True;
         Hoja.Range['A4','D4'].Font.Color := clBlack;
         Hoja.Range['A4','D4'].Borders.Color := clBlack;
         Hoja.Range['A4','D4'].Interior.Color := clLime;

         //ENCABEZADOS DE LOS DATOS
         Hoja.Cells.Item[6, 1] := 'CODIGO';
         Hoja.Range['A6','A6'].Font.Bold := True;
         Hoja.Range['A6','A6'].Font.Color := clBlack;
         Hoja.Range['A6','A6'].Borders.Color := clBlack;
         Hoja.Range['A6','A6'].Interior.Color := clLime;
         Hoja.Range['A6','A6'].HorizontalAlignment := xlCenter;

         Hoja.Cells.Item[6, 2] := 'NOMBRE ARTICULO';
         Hoja.Range['B6','B6'].Font.Bold := True;
         Hoja.Range['B6','B6'].Font.Color := clBlack;
         Hoja.Range['B6','B6'].Borders.Color := clBlack;
         Hoja.Range['B6','B6'].Interior.Color := clLime;
         Hoja.Range['B6','B6'].HorizontalAlignment := xlCenter;

         Hoja.Cells.Item[6, 3] := 'UNIDAD';
         Hoja.Range['C6','C6'].Font.Bold := True;
         Hoja.Range['C6','C6'].Font.Color := clBlack;
         Hoja.Range['C6','C6'].Borders.Color := clBlack;
         Hoja.Range['C6','C6'].Interior.Color := clLime;
         Hoja.Range['C6','C6'].HorizontalAlignment := xlCenter;

         Hoja.Cells.Item[6, 4] := 'CANTIDAD';
         Hoja.Range['D6','D6'].Font.Bold := True;
         Hoja.Range['D6','D6'].Font.Color := clBlack;
         Hoja.Range['D6','D6'].Borders.Color := clBlack;
         Hoja.Range['D6','D6'].Interior.Color := clLime;
         Hoja.Range['D6','D6'].HorizontalAlignment := xlCenter;

         Hoja.Cells.Item[6, 5] := 'COSTO';
         Hoja.Range['E6','E6'].Font.Bold := True;
         Hoja.Range['E6','E6'].Font.Color := clBlack;
         Hoja.Range['E6','E6'].Borders.Color := clBlack;
         Hoja.Range['E6','E6'].Interior.Color := clLime;
         Hoja.Range['E6','E6'].HorizontalAlignment := xlCenter;

         Hoja.Cells.Item[6, 6] := 'SUBTOTAL';
         Hoja.Range['F6','F6'].Font.Bold := True;
         Hoja.Range['F6','F6'].Font.Color := clBlack;
         Hoja.Range['F6','F6'].Borders.Color := clBlack;
         Hoja.Range['F6','F6'].Interior.Color := clLime;
         Hoja.Range['F6','F6'].HorizontalAlignment := xlCenter;

         //Determinamos los anchos de columnas
         Hoja.Range['A1','A1'].ColumnWidth:= 9.14;
         Hoja.Range['B1','B1'].ColumnWidth:= 38;
         Hoja.Range['C1','C1'].ColumnWidth:= 8.71;
         Hoja.Range['D1','D1'].ColumnWidth:= 10.57;
         Hoja.Range['E1','E1'].ColumnWidth:= 9.86;
         Hoja.Range['F1','F1'].ColumnWidth:= 12.14;

         PQueryADO(ModuloBD.Q1,sExcel,'o','');

         Fila      := 7;
         Total     := 0;
         TotalCant := 0;

         while not(ModuloBD.Q1.Eof) do
         begin

            if   (fila mod 2)=0
            then color:=clWhite
            else color:=clSilver;

            Hoja.Cells.Item[fila, 1] := ModuloBD.Q1.FieldByName('id_articulo').AsString;
            Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

            Hoja.Cells.Item[fila, 2] := ModuloBD.Q1.FieldByName('NomArticulo').AsString;
            Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

            Hoja.Cells.Item[fila, 3] := ModuloBD.Q1.FieldByName('nombre_unidad').AsString;
            Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

            Hoja.Cells.Item[fila, 4] := ModuloBD.Q1.FieldByName('cantidad').AsString;
            Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

            Hoja.Cells.Item[fila, 5] := ModuloBD.Q1.FieldByName('costo').AsString;
            Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

            Hoja.Cells.Item[fila, 6] := ModuloBD.Q1.FieldByName('total').AsString;
            Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

            Total:=Total+ModuloBD.Q1.FieldByName('total').AsFloat;
            TotalCant:=TotalCant+ModuloBD.Q1.FieldByName('cantidad').AsFloat;

            ModuloBD.Q1.Next;
            Fila:=Fila+1;

         end;

         Fila:=Fila+1;
         Hoja.Cells.Item[Fila, 1] := 'TOTALES';
         Hoja.Cells.Item[fila, 4] := FloatToStr(TotalCant);
         Hoja.Cells.Item[fila, 6] := FloatToStr(Total);

         Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                      EmptyParam, EmptyParam, EmptyParam,
                                      EmptyParam, EmptyParam, xlNoChange,
                                      EmptyParam, EmptyParam, EmptyParam,
                                      EmptyParam, 0);


         Excel.Quit;
         Excel.Disconnect;

      end;

   end;

end;

procedure TFrmFiltroRptConsumoDirecto.FormActivate(Sender: TObject);
begin
    desde.DateTime:=Date;
    hasta.DateTime:=Date;
end;

procedure TFrmFiltroRptConsumoDirecto.hastaExit(Sender: TObject);
var

   fecha_1,fecha_2 : string;
   dia1, dia2 : TDateTime;

begin

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   Fecha_1 := DateToStr(Desde.DateTime);
   Fecha_2 := DateToStr(Hasta.DateTime);

   dia1 := EncodeDate(strtoint(copy(Fecha_1,1,4)),
                      strtoint(copy(Fecha_1,6,2)),
                      strtoint(copy(Fecha_1,9,2)));

   dia2 := EncodeDate(strtoint(copy(Fecha_2,1,4)),
                      strtoint(copy(Fecha_2,6,2)),
                      strtoint(copy(Fecha_2,9,2)));

   if   dia2<dia1
   then begin

      ShowMessage('La fecha ''Hasta'' debe ser mayor que la fecha ''Desde''');

      hasta.SetFocus;

   end;

end;

procedure TFrmFiltroRptConsumoDirecto.Chk_FechaClick(Sender: TObject);
begin

   if chk_fecha.Checked
   then begin

      chk_periodo.Checked:=False;
      desde.Enabled:=True;
      hasta.Enabled:=True;

   end
   else
   begin

      desde.Enabled:=False;
      hasta.Enabled:=False;

   end;

end;

procedure TFrmFiltroRptConsumoDirecto.cbx_periodoClick(Sender: TObject);
begin

   Txt_NumPeriodo.Text:=IntToStr(cbx_periodo.KeyValue);

end;

procedure TFrmFiltroRptConsumoDirecto.chk_bodegaClick(Sender: TObject);
begin

   if chk_bodega.Checked
   then begin

      QBodega.Active:=True;
      cbx_bodega.Enabled:=True;

   end
   else
   begin

      cbx_bodega.Enabled:=False;
      QBodega.Active:=False;

   end;

end;

procedure TFrmFiltroRptConsumoDirecto.chk_operadorClick(Sender: TObject);
begin
     if chk_operador.Checked then begin
         QOperador.Active:=True;
         cbx_operador.Enabled:=True;
     end
     else begin
         cbx_operador.Enabled:=False;
         QOperador.Active:=False;
     end;
end;

procedure TFrmFiltroRptConsumoDirecto.chk_periodoClick(Sender: TObject);
begin
   if chk_periodo.Checked then begin
       chk_fecha.Checked:=false;
       desde.Enabled := False;
       hasta.Enabled := False;
       cbx_periodo.Enabled:=True;
       rd_historico.Checked:=True;
   end
   else begin
       rd_actual.Checked:=True;
       chk_fecha.Checked:=True;
       cbx_periodo.Enabled:=False;
   end;
end;

procedure TFrmFiltroRptConsumoDirecto.chk_centrogastoClick(Sender: TObject);
begin
  if chk_centrogasto.Checked then
     cbx_centrogasto.Enabled:=True
  else
     cbx_centrogasto.Enabled:=False;
end;

procedure TFrmFiltroRptConsumoDirecto.chk_centroingresoClick(
  Sender: TObject);
begin
     if chk_centroingreso.Checked then begin
         QCentroIngreso.Active:=True;
         cbx_centroingreso.Enabled:=True;
     end
     else begin
         cbx_centroingreso.Enabled:=False;
         QCentroIngreso.Active:=False;
     end;
end;

end.
