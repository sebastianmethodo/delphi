unit UFrmFiltroRebajesVenta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, QuickRpt, Data.DB, Data.Win.ADODB, Shared,
  Vcl.OleServer, ExcelXP, Vcl.StdCtrls, Vcl.DBCtrls, Vcl.ComCtrls, Vcl.ExtCtrls;

type
  TFrmRebajesVenta = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Panel2: TPanel;
    Label3: TLabel;
    chk_articulo: TCheckBox;
    cbx_articulo: TDBLookupComboBox;
    Button1: TButton;
    Button2: TButton;
    Panel1: TPanel;
    Label4: TLabel;
    chk_bodega: TCheckBox;
    cbx_bodega: TDBLookupComboBox;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    DSarticulo: TDataSource;
    ds_Bodega: TDataSource;
    SaveDialog1: TSaveDialog;
    Excel: TExcelApplication;
    Q1: TADOQuery;
    Q2: TADOQuery;
    qSS: TADOQuery;
    Panel4: TPanel;
    chk_elaborados: TCheckBox;
    Panel5: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    cbx_periodo: TDBLookupComboBox;
    Txt_NumPeriodo: TEdit;
    chk_periodo: TCheckBox;
    dsPeriodo: TDataSource;
    qPeriodo: TADOQuery;
    procedure FormCreate(Sender: TObject);
    procedure chk_articuloClick(Sender: TObject);
    procedure chk_bodegaClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure chk_fechaClick(Sender: TObject);
    procedure chk_periodoClick(Sender: TObject);
    procedure cbx_periodoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRebajesVenta: TFrmRebajesVenta;

implementation

uses DmBD, UFrmFirma, UFrmRptRebajesVenta;


{$R *.dfm}

procedure TFrmRebajesVenta.Button1Click(Sender: TObject);
var

   s, FiltroArticulo, FiltroBodega, FiltroFecha, FiltroElab, NombreLocal, DireccionLocal, TelefonoLocal,
   DestinoFile, NombreFamilia, Fechas, FiltroPeriodo : string;

   Hoja:_WorkSheet;

   color:OleVariant;

   Fila, IdMovAnt, IdMovActual, IdPeriodoAnt : integer;

   CostoTotal:real;

   GeneroArchivo:Boolean;

   FInicio,FTermino:TDate;

begin

   FiltroArticulo := '';
   FiltroBodega   := '';
   FiltroFecha    := '';
   FiltroElab     := '';
   FiltroPeriodo  := '';

   Application.CreateForm(TFrmRptRebajesVenta, FrmRptRebajesVenta);

   if chk_fecha.Checked then begin

      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
      FiltroFecha := ' and m.fecha >='''+DateToStr(desde.DateTime)+''' and m.fecha <='''+DateToStr(hasta.DateTime)+''' ';

      FormatSettings.ShortDateFormat   := 'dd-mm-yyyy';
      FrmRptRebajesVenta.fecha.Caption := 'Desde: '+DateToStr(desde.DateTime)+' Hasta: '+DateToStr(hasta.DateTime);

   end;

   if chk_articulo.Checked then begin

      if cbx_articulo.Text = '' then begin

         ShowMessage('Debe seleccionar un articulo');

         Exit;

      end;

      FiltroArticulo := ' and d.id_articulo='+IntToStr(cbx_articulo.KeyValue);

   end;

   if chk_bodega.Checked then begin

      if cbx_bodega.Text = '' then begin

         ShowMessage('Debe seleccionar una bodega');

         Exit;

      end;

      FiltroBodega := ' and d.id_bodorigen='+IntToStr(cbx_bodega.KeyValue);

   end;

   FiltroPeriodo := '';

   if chk_periodo.Checked then begin

      if Trim(Txt_NumPeriodo.Text) = '' then begin

         ShowMessage('Debe seleccionar un periodo.');

         Exit;

      end;

      s := 'select finicio, ftermino, id_mov from periodo where id_periodo='+Txt_NumPeriodo.Text;
      PQueryADO(ModuloBD.qSS, s, 'o', '');

      IdMovActual := ModuloBD.qSS.FieldByName('id_mov').AsInteger;
      FInicio     := ModuloBD.qSS.FieldByName('finicio').AsDateTime;
      FTermino    := ModuloBD.qSS.FieldByName('ftermino').AsDateTime;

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

      FiltroPeriodo  := ' and m.id_mov>'+IntToStr(IdMovAnt)+' and m.id_mov<'+IntToStr(IdMovActual);
      Desde.DateTime := FInicio;
      Hasta.DateTime := FTermino;

      FormatSettings.ShortDateFormat   := 'dd-mm-yyyy';
      FrmRptRebajesVenta.fecha.Caption := 'Desde: '+DateToStr(desde.DateTime)+' Hasta: '+DateToStr(hasta.DateTime);

   end;

   s := 'select m.id_mov, m.fecha, m.tipo, d.ID_articulo, d.Cant, ((d.costounit/(1+(a.impuesto2/100)))*0.19)+d.costounit as costounit, '
       +'d.ID_bodOrigen, a.NOMBRE as [NomArticulo], b.NOMBRE as [NomBodega], c.ID_UNID_INVENTARIO, u.ABREV '
       +'from movart m, detmovart d, articulo a, bodega b, unidad u, conversion_unid c '
       +'where m.id_mov=d.id_mov and d.ID_articulo=a.ID_ARTICULO and d.id_bodorigen=b.id_bodega '
       +'and d.ID_articulo=c.ID_ARTICULO and c.ID_UNID_INVENTARIO=u.ID_UNIDAD '
       +FiltroFecha
       +FiltroPeriodo
       +FiltroArticulo
       +FiltroBodega
       +FiltroElab
       +' and m.tipo in(10,86) '
       +'order by id_bodorigen, m.fecha';

   FrmRptRebajesVenta.Query1.Close;
   FrmRptRebajesVenta.Query1.SQL.Clear;
   FrmRptRebajesVenta.Query1.SQL.Add(s);
   FrmRptRebajesVenta.Query1.Open;

   if   FrmRptRebajesVenta.Query1.Eof
   then ShowMessage('No existen datos disponibles')
   else begin

      if chk_excel.Checked then begin

         s := 'select nombre, direccion,telefono from conf_sistema';
         PQueryADO(qSS,s,'o','seleccionando datos del local');

         NombreLocal    := qSS.fieldbyname('nombre').asstring;
         DireccionLocal := qSS.fieldbyname('direccion').asstring;
         TelefonoLocal  := qSS.fieldbyname('telefono').asstring;

         s := FrmRptRebajesVenta.Query1.SQL.Text;
         PQueryADO(qSS,s,'o','');

         FormatSettings.ShortDateFormat := 'yyyymmdd';
         Fechas := DatetoStr(Date);

         SaveDialog1.FileName := 'Rebajes_'+Fechas+'.xls';

         if SaveDialog1.Execute then begin

            DestinoFile := SaveDialog1.FileName;

            GeneroArchivo := True;

         end
         else GeneroArchivo := False;

         if GeneroArchivo then begin

            FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
            Fechas := DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

            Excel.Connect;

            Excel.Workbooks.Add( NULL, 0 );

            Excel.Visible[0]:=False;

            Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
            Hoja.Name := 'Rebajes';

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

            //TITULO DEL REPORTE
            Hoja.Cells.Item[6, 1] := 'REBAJES POR VENTAS';
            Hoja.Range['A6','E6'].Font.Bold := True;
            Hoja.Range['A6','E6'].Font.Color := clBlack;
            Hoja.Range['A6','E6'].MergeCells := True;
            Hoja.Range['A6','E6'].Borders.Color := clBlack;
            Hoja.Range['A6','E6'].Interior.Color := clMoneyGreen;
            Hoja.Range['A6','E6'].HorizontalAlignment := xlCenter;

            //ENCABEZADOS DE LOS DATOS
            Hoja.Cells.Item[7, 1] := 'NOMBRE BODEGA';
            Hoja.Range['A7','A7'].Font.Bold := True;
            Hoja.Range['A7','A7'].Font.Color := clBlack;
            Hoja.Range['A7','A7'].Borders.Color := clBlack;
            Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
            Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
            Hoja.Range['A7','A7'].WrapText := True;

            Hoja.Cells.Item[7, 2] := 'NOMBRE ARTICULO';
            Hoja.Range['B7','B7'].Font.Bold := True;
            Hoja.Range['B7','B7'].Font.Color := clBlack;
            Hoja.Range['B7','B7'].Borders.Color := clBlack;
            Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
            Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
            Hoja.Range['B7','B7'].WrapText := True;

            Hoja.Cells.Item[7, 3] := 'NOMBRE UNIDAD';
            Hoja.Range['C7','C7'].Font.Bold := True;
            Hoja.Range['C7','C7'].Font.Color := clBlack;
            Hoja.Range['C7','C7'].Borders.Color := clBlack;
            Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
            Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;
            Hoja.Range['C7','C7'].WrapText := True;

            Hoja.Cells.Item[7, 4] := 'FECHA';
            Hoja.Range['D7','D7'].Font.Bold := True;
            Hoja.Range['D7','D7'].Font.Color := clBlack;
            Hoja.Range['D7','D7'].Borders.Color := clBlack;
            Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
            Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
            Hoja.Range['D7','D7'].WrapText := True;

            Hoja.Cells.Item[7, 5] := 'COSTO TOTAL C/IVA';
            Hoja.Range['E7','E7'].Font.Bold := True;
            Hoja.Range['E7','E7'].Font.Color := clBlack;
            Hoja.Range['E7','E7'].Borders.Color := clBlack;
            Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
            Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
            Hoja.Range['E7','E7'].WrapText := True;

            //Determinamos los anchos de columnas
            Hoja.Range['A1','A1'].ColumnWidth:= 28; {1}
            Hoja.Range['B1','B1'].ColumnWidth:= 50; {2}
            Hoja.Range['C1','C1'].ColumnWidth:= 14; {3}
            Hoja.Range['D1','D1'].ColumnWidth:= 12; {4}
            Hoja.Range['E1','E1'].ColumnWidth:= 14; {5}

            Fila:=8;

            while not(qSS.Eof) do begin

               if   (fila mod 2)=0
               then color:=clWhite
               else color:=clSilver;

               CostoTotal := qSS.FieldByName('cant').AsFloat*(qSS.FieldByName('costounit').AsFloat*1.19);

               Hoja.Cells.Item[fila, 1] := qSS.FieldByName('NomBodega').AsString;
               Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 2] := qSS.FieldByName('NomArticulo').AsString;
               Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 3] := qSS.FieldByName('ABREV').AsString;
               Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

               Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].NumberFormat:='@';
               Hoja.Cells.Item[fila, 4] := qSS.FieldByName('fecha').AsString;
               Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 5] := Format('%12.2f', [CostoTotal]);
               Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;


               qSS.Next;

               Fila:=Fila+1;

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

      FrmRptRebajesVenta.qr_rebajes.Preview;

   end;

end;

procedure TFrmRebajesVenta.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmRebajesVenta.cbx_periodoClick(Sender: TObject);
begin
   Txt_NumPeriodo.Text:=IntToStr(cbx_periodo.KeyValue);
end;

procedure TFrmRebajesVenta.chk_articuloClick(Sender: TObject);
begin
  if chk_articulo.Checked then
     cbx_articulo.Enabled:=True
  else
     cbx_articulo.Enabled:=False;
end;

procedure TFrmRebajesVenta.chk_bodegaClick(Sender: TObject);
begin
  if chk_bodega.Checked then
     cbx_bodega.Enabled:=True
  else
     cbx_bodega.Enabled:=False;
end;

procedure TFrmRebajesVenta.chk_fechaClick(Sender: TObject);
begin
  if chk_fecha.Checked then begin
    chk_periodo.Checked:=False;
    desde.Enabled := True;
    hasta.Enabled := True;
  end
  else begin
    desde.Enabled := False;
    hasta.Enabled := False;
  end;
end;

procedure TFrmRebajesVenta.chk_periodoClick(Sender: TObject);
begin
   if chk_periodo.Checked then begin
       chk_fecha.Checked:=false;
       desde.Enabled := False;
       hasta.Enabled := False;
       cbx_periodo.Enabled:=True;
   end
   else begin
       chk_fecha.Checked:=True;
       cbx_periodo.Enabled:=False;
   end;
end;

procedure TFrmRebajesVenta.FormCreate(Sender: TObject);
begin
  Desde.DateTime:=Date;
  Hasta.DateTime:=Date;
end;

end.
